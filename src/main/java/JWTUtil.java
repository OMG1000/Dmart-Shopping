import com.auth0.jwt.JWT;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.exceptions.JWTVerificationException;
import com.auth0.jwt.interfaces.DecodedJWT;
import com.auth0.jwt.interfaces.JWTVerifier;

import java.util.Date;

public class JWTUtil {

    // Example secret key (in real projects, keep in config or env var)
    private static final String SECRET = "MySuperSecretKey123!@#";
    private static final Algorithm algorithm = Algorithm.HMAC256(SECRET);

    // Token validity time (1 hour)
    private static final long TOKEN_VALIDITY_MS = 60 * 60 * 1000;

    // Generate token
    public static String generateToken(String username) {
        return JWT.create()
                .withSubject(username)
                .withIssuedAt(new Date())
                .withExpiresAt(new Date(System.currentTimeMillis() + TOKEN_VALIDITY_MS))
                .sign(algorithm);
    }

    // Verify token
    public static DecodedJWT verifyToken(String token) throws JWTVerificationException {
        JWTVerifier verifier = JWT.require(algorithm).build();
        return verifier.verify(token);
    }

    // Extract username from token
    public static String getUsernameFromToken(String token) {
        DecodedJWT decoded = verifyToken(token);
        return decoded.getSubject();
    }
}
