package com.jlearn.service;

import com.jlearn.config.AppConfig;
import com.jlearn.exception.ValidationException;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Pattern;

public class MediaService {
    public static final long MAX_IMAGE_BYTES = 10L * 1024 * 1024; // 10MB
    public static final long MAX_VIDEO_BYTES = 250L * 1024 * 1024; // 250MB

    private static final Set<String> ALLOWED_IMAGE_EXTS = new HashSet<>(Arrays.asList("jpg", "jpeg", "png", "webp", "gif"));
    private static final Set<String> ALLOWED_VIDEO_EXTS = new HashSet<>(Arrays.asList("mp4", "webm", "ogg"));

    public static final Pattern STORED_NAME = Pattern.compile("^[0-9a-f]{32}\\.(png|jpg|jpeg|webp|gif|mp4|webm|ogg)$");
    private static final SecureRandom RNG = new SecureRandom();

    private String randomHex32() {
        byte[] rnd = new byte[16];
        RNG.nextBytes(rnd);
        StringBuilder sb = new StringBuilder();
        for (byte b : rnd) sb.append(String.format("%02x", b));
        return sb.toString();
    }

    private String getExt(String originalFilename) {
        if (originalFilename == null) return "";
        int dot = originalFilename.lastIndexOf('.');
        return dot >= 0 ? originalFilename.substring(dot + 1).toLowerCase(Locale.ROOT) : "";
    }

    /** Lưu ảnh đại diện bài học hoặc khóa học. Trả về tên file đã lưu. */
    public String storeImage(InputStream in, String originalFilename) throws IOException {
        String ext = getExt(originalFilename);
        if (!ALLOWED_IMAGE_EXTS.contains(ext)) {
            ext = "png";
        }
        String filename = randomHex32() + "." + ext;

        Path dir = AppConfig.uploadDir().resolve("thumbnails");
        Files.createDirectories(dir);

        Path dest = dir.resolve(filename);
        Files.copy(in, dest, StandardCopyOption.REPLACE_EXISTING);
        return filename;
    }

    /** Lưu video bài học tải lên từ máy. Trả về tên file đã lưu. */
    public String storeVideo(InputStream in, String originalFilename) throws IOException {
        String ext = getExt(originalFilename);
        if (!ALLOWED_VIDEO_EXTS.contains(ext)) {
            ext = "mp4";
        }
        String filename = randomHex32() + "." + ext;

        Path dir = AppConfig.uploadDir().resolve("videos");
        Files.createDirectories(dir);

        Path dest = dir.resolve(filename);
        Files.copy(in, dest, StandardCopyOption.REPLACE_EXISTING);
        return filename;
    }

    public Path resolveThumbnail(String filename) {
        if (filename == null || !STORED_NAME.matcher(filename).matches()) return null;
        return AppConfig.uploadDir().resolve("thumbnails").resolve(filename);
    }

    public Path resolveVideo(String filename) {
        if (filename == null || !STORED_NAME.matcher(filename).matches()) return null;
        return AppConfig.uploadDir().resolve("videos").resolve(filename);
    }
}
