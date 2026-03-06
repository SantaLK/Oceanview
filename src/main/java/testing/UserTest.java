package testing;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import org.junit.jupiter.api.Test;
import models.User;

public class UserTest {

    @Test
    public void testUserCreation() {
        User user = new User("testuser", "password123", "Test User", "GUEST");
        
        assertNotNull(user);
        assertEquals("testuser", user.getUsername());
        assertEquals("password123", user.getPassword());
        assertEquals("Test User", user.getFullName());
        assertEquals("GUEST", user.getRole());
    }

    @Test
    public void testSetters() {
        User user = new User("olduser", "oldpass", "Old Name", "GUEST");
        
        user.setUsername("newuser");
        user.setPassword("newpass");
        user.setFullName("New Name");
        user.setRole("ADMIN");
        
        assertEquals("newuser", user.getUsername());
        assertEquals("newpass", user.getPassword());
        assertEquals("New Name", user.getFullName());
        assertEquals("ADMIN", user.getRole());
    }
}
