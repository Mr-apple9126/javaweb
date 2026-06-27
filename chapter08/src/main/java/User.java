
import java.io.Serializable;

public class User implements Serializable {
    private static final long serialVersionUID = 1L;
    // 字段改成 username
    private String username;
    private String password;

    public User(String username, String password) {
        this.username = username;
        this.password = password;
    }

    // 关键：提供 getUsername() 给JSP调用
    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}