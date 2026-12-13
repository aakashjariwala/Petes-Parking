package com.petesparkingmgt;

import com.petesparkingmgt.ctl.AdminCtl;
import com.petesparkingmgt.dao.parking.ParkingDAO;
import com.petesparkingmgt.dao.reports.ExpReportDAO;
import com.petesparkingmgt.dao.reports.PoorParkReportDAO;
import com.petesparkingmgt.dao.users.UserDAO;
import com.petesparkingmgt.dto.BookingDTO;
import com.petesparkingmgt.dto.parking.ParkingDTO;
import com.petesparkingmgt.dto.reports.ExpReportDTO;
import com.petesparkingmgt.dto.reports.PoorParkReportDTO;
import com.petesparkingmgt.dto.user.PendingUserDTO;
import com.petesparkingmgt.dto.user.UserDTO;
import com.petesparkingmgt.service.*;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.Mockito;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.ui.Model;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import org.springframework.web.servlet.ModelAndView;

import java.util.Arrays;
import java.util.List;

import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

@ExtendWith(MockitoExtension.class)
public class AdminControllerTest {

    @InjectMocks
    private AdminCtl adminCtl;

    @Mock
    private UserService userService;

    @Mock
    private PendingUserService pendingUserService;

    @Mock
    private PermissionService permissionService;

    @Mock
    private BookingService bookingService;

    @Mock
    private UserDAO userDAO;

    @Mock
    private ExpReportDAO expReportDAO;

    @Mock
    private PoorParkReportDAO poorParkReportDAO;

    @Mock
    private ParkingDAO parkingDAO;

    @Mock
    private NotificationService notificationService;

    @Mock
    private Model model;

    private MockMvc mockMvc;

    @BeforeEach
    public void setUp() {
        mockMvc = MockMvcBuilders.standaloneSetup(adminCtl)
                .setViewResolvers(new InternalResourceViewResolver("/WEB-INF/bodyfragments/", ".jsp"))
                .build();
    }

    @Test
    public void testAdminPage() throws Exception {
        List<UserDTO> userList = Arrays.asList(new UserDTO(), new UserDTO());

        when(userDAO.findAll()).thenReturn(userList);

        mockMvc.perform(get("/adminview"))
                .andExpect(status().isOk())
                .andExpect(view().name("adminview"));

        verify(userDAO, times(1)).findAll();
    }



}
