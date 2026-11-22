package com.jlearn.controller;

import com.jlearn.service.MediaService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.nio.file.Files;
import java.nio.file.Path;

/**
 * Phục vụ video (/media/video/*) và ảnh đại diện (/media/thumbnail/*).
 * Hỗ trợ HTTP 206 Partial Content Range request để trình phát HTML5 tua video mượt mà.
 */
@WebServlet(name = "MediaServlet", urlPatterns = {"/media/video/*", "/media/thumbnail/*"})
public class MediaServlet extends HttpServlet {
    private final MediaService mediaService = new MediaService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String servletPath = req.getServletPath();
        String info = req.getPathInfo();
        String filename = (info != null && info.length() > 1) ? info.substring(1) : null;

        if (filename == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        if ("/media/thumbnail".equals(servletPath)) {
            serveThumbnail(resp, filename);
        } else {
            serveVideo(req, resp, filename);
        }
    }

    private void serveThumbnail(HttpServletResponse resp, String filename) throws IOException {
        Path p = mediaService.resolveThumbnail(filename);
        if (p == null || !Files.isRegularFile(p)) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String mime = Files.probeContentType(p);
        if (mime == null) mime = "image/png";
        resp.setContentType(mime);
        resp.setHeader("X-Content-Type-Options", "nosniff");
        resp.setHeader("Cache-Control", "public, max-age=86400");
        resp.setContentLengthLong(Files.size(p));
        Files.copy(p, resp.getOutputStream());
    }

    private void serveVideo(HttpServletRequest req, HttpServletResponse resp, String filename) throws IOException {
        Path p = mediaService.resolveVideo(filename);
        if (p == null || !Files.isRegularFile(p)) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        long length = Files.size(p);
        String range = req.getHeader("Range");

        resp.setHeader("Accept-Ranges", "bytes");
        resp.setHeader("X-Content-Type-Options", "nosniff");

        String mime = filename.endsWith(".webm") ? "video/webm" : "video/mp4";
        resp.setContentType(mime);

        if (range == null) {
            resp.setHeader("Content-Length", String.valueOf(length));
            Files.copy(p, resp.getOutputStream());
            return;
        }

        // Parse range: bytes=start-end
        long start = 0;
        long end = length - 1;

        if (range.startsWith("bytes=")) {
            String[] parts = range.substring(6).split("-");
            try {
                if (!parts[0].isEmpty()) {
                    start = Long.parseLong(parts[0]);
                }
                if (parts.length > 1 && !parts[1].isEmpty()) {
                    end = Long.parseLong(parts[1]);
                }
            } catch (NumberFormatException ignored) {
            }
        }

        if (start > end || start >= length) {
            resp.setStatus(HttpServletResponse.SC_REQUESTED_RANGE_NOT_SATISFIABLE);
            resp.setHeader("Content-Range", "bytes */" + length);
            return;
        }

        long contentLength = end - start + 1;
        resp.setStatus(HttpServletResponse.SC_PARTIAL_CONTENT);
        resp.setHeader("Content-Range", "bytes " + start + "-" + end + "/" + length);
        resp.setHeader("Content-Length", String.valueOf(contentLength));

        try (RandomAccessFile raf = new RandomAccessFile(p.toFile(), "r");
             OutputStream os = resp.getOutputStream()) {
            raf.seek(start);
            byte[] buf = new byte[16384];
            long toRead = contentLength;
            while (toRead > 0) {
                int read = raf.read(buf, 0, (int) Math.min(buf.length, toRead));
                if (read == -1) break;
                os.write(buf, 0, read);
                toRead -= read;
            }
        }
    }
}
