package util;

import config.AppConfig;

import javax.servlet.http.HttpServletRequest;
import java.net.InetAddress;

public final class ClientIp {
    private ClientIp() { }

    
    public static String of(HttpServletRequest req) {
        if (AppConfig.getBool("security.trustProxy", false)) {
            String xff = req.getHeader("X-Forwarded-For");
            if (xff != null && !xff.trim().isEmpty()) {
                String first = xff.split(",")[0].trim();
                if (first.matches("^[0-9a-fA-F:.]{3,45}$")) return first;
            }
        }
        return req.getRemoteAddr() == null ? "0.0.0.0" : req.getRemoteAddr();
    }

    
    public static byte[] bytes(String ip) {
        try {
            if (ip == null || !ip.matches("^[0-9a-fA-F:.]{3,45}$")) return null;   
            return InetAddress.getByName(ip).getAddress();
        } catch (Exception e) {
            return null;
        }
    }
}
