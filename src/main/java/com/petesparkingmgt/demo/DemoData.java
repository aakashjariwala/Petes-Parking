package com.petesparkingmgt.demo;

import java.util.Calendar;
import java.util.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Component;

import com.petesparkingmgt.dao.users.HistoryDAO;
import com.petesparkingmgt.dao.users.UserDAO;
import com.petesparkingmgt.dao.users.VehicleDAO;
import com.petesparkingmgt.dao.parking.SlotDAO;
import com.petesparkingmgt.dto.BookingDTO;
import com.petesparkingmgt.points.PointsManager;
import com.petesparkingmgt.dto.carpools.CarpoolDTO;
import com.petesparkingmgt.dto.carpools.CarpoolUserDTO;
import com.petesparkingmgt.service.CarpoolService;
import com.petesparkingmgt.dao.carpools.CarpoolDAO;
import com.petesparkingmgt.service.CarpoolUsersService;
import com.petesparkingmgt.dao.users.FriendDAO;
import com.petesparkingmgt.dto.user.FriendDTO;
import com.petesparkingmgt.service.FriendService;
import com.petesparkingmgt.dao.users.FavoriteDAO;
import com.petesparkingmgt.dto.user.FavoriteDTO;
import com.petesparkingmgt.dto.parking.ParkingDTO;
import com.petesparkingmgt.dto.parking.SlotDTO;
import com.petesparkingmgt.dto.user.HistoryDTO;
import com.petesparkingmgt.dto.user.UserDTO;
import com.petesparkingmgt.dto.user.VehicleDTO;
import com.petesparkingmgt.service.BookingService;
import com.petesparkingmgt.service.NotificationService;
import com.petesparkingmgt.service.ParkingService;

/**
 * Demo profile only: fills the in-memory database with made-up drivers, the six campus lots the main
 * page expects (same as data_entry.txt) and a few bookings. Log in as driver@example.com / demo123 (or admin@example.com / demo123). Priya (priya@example.com) is not in a carpool.
 */
@Component
@Profile("demo")
public class DemoData implements CommandLineRunner {

	@Autowired private UserDAO users;
	@Autowired private VehicleDAO vehicles;
	@Autowired private HistoryDAO history;
	@Autowired private FavoriteDAO favorites;
	@Autowired private FriendDAO friends;
	@Autowired private FriendService friendService;
	@Autowired private CarpoolService carpools;
	@Autowired private CarpoolDAO carpoolDAO;
	@Autowired private CarpoolUsersService carpoolMembers;
	@Autowired private SlotDAO slots;
	@Autowired private ParkingService parking;
	@Autowired private BookingService bookings;
	@Autowired private NotificationService notifications;

	// name, address, slots, permits A B C D CG R
	private static final Object[][] LOTS = {
		{ "Corec Parking Lot", "Martin Jischke Dr, West Lafayette, IN 47906", 10, "on", "on", "on", "off", "off", "off" },
		{ "McCutcheon Drive Parking Garage", "McCutcheon Dr, West Lafayette, IN 47906", 9, "off", "off", "off", "off", "off", "on" },
		{ "University St. Parking Garage", "University St, West Lafayette, IN 47906", 9, "on", "off", "off", "off", "on", "off" },
		{ "Ross-Ade Stadium Parking Lot", "Steven Beering Dr, West Lafayette, IN 47906", 5, "on", "on", "on", "off", "off", "off" },
		{ "Northwestern St. Parking Garage", "Northwestern Ave, West Lafayette, IN 47906", 7, "on", "off", "off", "off", "on", "off" },
		{ "Grant St. Parking Garage", "Grant St, West Lafayette, IN 47906", 5, "off", "off", "off", "off", "off", "off" },
	};

	@Override
	public void run(String... args) {
		UserDTO driver = user("Alex", "Rivera", "driver@example.com", "Student", 340, 3);
		UserDTO sam = user("Sam", "Okafor", "sam@example.com", "Student", 520, 5);
		UserDTO priya = user("Priya", "Patel", "priya@example.com", "Student", 180, 2);
		user("Jordan", "Ellis", "jordan@example.com", "Student", 90, 1);
		user("Pete", "Admin", "admin@example.com", "Admin", 0, 1);

		VehicleDTO car = new VehicleDTO();
		car.setUserId(driver.getId());
		car.setMake1("Honda");
		car.setModel1("Civic");
		car.setColor1("Blue");
		car.setLicense1("DEMO 123");
		car.setPermitA("on");
		vehicles.save(car);

		for (Object[] l : LOTS) {
			ParkingDTO p = new ParkingDTO();
			p.setParkingName((String) l[0]);
			p.setAddress((String) l[1]);
			p.setNumberOfSlot((Integer) l[2]);
			p.setPermitA((String) l[3]);
			p.setPermitB((String) l[4]);
			p.setPermitC((String) l[5]);
			p.setPermitD((String) l[6]);
			p.setPermitCG((String) l[7]);
			p.setPermitR((String) l[8]);
			p = parking.Add(p);
			parking.creatSlots(p.getId());
		}

		book(driver, "Corec Parking Lot", 3, 0, "08:00", "12:00", 8);
		book(driver, "University St. Parking Garage", 1, 1, "09:30", "17:00", 15);
		book(driver, "Ross-Ade Stadium Parking Lot", 2, 3, "18:00", "22:00", 10);

		String[] areas = { "Corec Parking Lot", "University St. Parking Garage", "Corec Parking Lot", "Northwestern St. Parking Garage" };
		for (int i = 0; i < areas.length; i++) {
			HistoryDTO h = new HistoryDTO();
			h.setUserId(driver.getId());
			h.setArea(areas[i]);
			h.setDate(String.format("%tF", day(-(i * 3 + 2))));
			history.save(h);
		}

		for (String lot : new String[] { "Corec Parking Lot", "University St. Parking Garage" }) {
			FavoriteDTO f = new FavoriteDTO();
			f.setUserId(driver.getId());
			f.setArea(lot);
			favorites.save(f);
		}

		// Sam is already a Parking Pal; Priya's request is waiting for an answer.
		invite(sam, driver);
		friendService.acceptInvite(driver.getEmail(), sam.getEmail());
		invite(priya, driver);

		// Alex leads a carpool that Sam has joined.
		CarpoolDTO pool = new CarpoolDTO();
		pool.setCarPoolName("Lawson Lab Commute");
		pool.setLeaderId(driver.getId());
		carpools.add(pool);
		long poolId = carpoolDAO.getCarpoolDTOByLeaderId(driver.getId()).getId(); // as CarpoolCtl does after saving
		for (UserDTO member : new UserDTO[] { driver, sam }) {
			CarpoolUserDTO m = new CarpoolUserDTO();
			m.setCarpoolId(poolId);
			m.setUserId(member.getId());
			m.setStatus(1);
			carpoolMembers.add(m);
		}

		notifications.addNotificationFor(driver.getId(), "Your booking at Corec Parking Lot starts at 8:00 AM", "bookinglist");
		notifications.addNotificationFor(driver.getId(), "Sam Okafor added you as a Parking Pal", "parkingpals");
	}

	private void invite(UserDTO from, UserDTO to) {
		FriendDTO f = new FriendDTO();
		f.setSenderEmail(from.getEmail());
		f.setSenderFirstName(from.getFirstName());
		f.setSenderLastName(from.getLastName());
		f.setRecipientEmail(to.getEmail());
		f.setRecipientFirstName(to.getFirstName());
		f.setRecipientLastName(to.getLastName());
		f.setStatus(0);
		friends.save(f);
	}

	private UserDTO user(String first, String last, String email, String role, int points, int level) {
		UserDTO u = new UserDTO();
		u.setFirstName(first);
		u.setLastName(last);
		u.setEmail(email);
		u.setPassword("demo123");
		u.setPassword2("demo123");
		u.setPhoneNumber("555-555-01" + (10 + (int) users.count()));
		u.setDob("2002-04-15");
		u.setGender("Other");
		u.setUserRole(role);
		u.setStatus("Active");
		u.setPoints(points);
		u.setLevel(PointsManager.getLevel(points).getLevel()); // the app's own formula
		return users.save(u);
	}

	private void book(UserDTO u, String lot, long slotNumber, int inDays, String from, String to, long price) {
		ParkingDTO p = parking.findParkingByName(lot);
		SlotDTO slot = slots.findByParkingId(p.getId()).stream().filter(s -> s.getSlot() == slotNumber).findFirst().orElseThrow();
		BookingDTO b = new BookingDTO();
		b.setFirstName(u.getFirstName());
		b.setLastName(u.getLastName());
		b.setEmail(u.getEmail());
		b.setPhoneNumber(u.getPhoneNumber());
		b.setParkingName(lot);
		b.setSlot(slotNumber);
		b.setSlotId(slot.getId());
		b.setFromBookingDate(day(inDays));
		b.setToBookingDate(day(inDays));
		b.setFromTime(from);
		b.setToTime(to);
		b.setStatus("Booked");
		b.setTotalPrice(price);
		b.setUserId(u.getId());
		b.setPaymentStatus("Paid");
		b.setReqstatus("Approved");
		b.setTaken(true);
		bookings.Add(b);
	}

	private static Date day(int offset) {
		Calendar c = Calendar.getInstance();
		c.add(Calendar.DAY_OF_MONTH, offset);
		c.set(Calendar.HOUR_OF_DAY, 0);
		c.set(Calendar.MINUTE, 0);
		c.set(Calendar.SECOND, 0);
		c.set(Calendar.MILLISECOND, 0);
		return c.getTime();
	}
}
