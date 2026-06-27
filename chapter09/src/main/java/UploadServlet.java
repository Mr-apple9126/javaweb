import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "UploadServlet", urlPatterns = "/UploadServlet")
@MultipartConfig
public class UploadServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String[] ALLOWED_EXTENSIONS = {".jpg", ".png"};
    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            DiskFileItemFactory factory = new DiskFileItemFactory();
            String uploadPath = getServletContext().getRealPath("/") + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }

            factory.setRepository(new File(System.getProperty("java.io.tmpdir")));
            ServletFileUpload upload = new ServletFileUpload(factory);
            upload.setHeaderEncoding("UTF-8");

            List<FileItem> items = upload.parseRequest(request);
            FileItem uploadedFile = null;

            for (FileItem item : items) {
                if (!item.isFormField() && item.getName() != null && !item.getName().trim().isEmpty()) {
                    uploadedFile = item;
                    break;
                }
            }

            if (uploadedFile == null) {
                request.setAttribute("error", "请选择要上传的文件！");
                request.getRequestDispatcher("/upload.jsp").forward(request, response);
                return;
            }

            String fileName = new File(uploadedFile.getName()).getName();
            String fileExtension = getFileExtension(fileName).toLowerCase();

            boolean isAllowed = false;
            for (String ext : ALLOWED_EXTENSIONS) {
                if (fileExtension.equals(ext)) {
                    isAllowed = true;
                    break;
                }
            }

            if (!isAllowed) {
                request.setAttribute("error", "文件类型不允许！仅支持 .jpg 和 .png 格式的图片文件。");
                request.getRequestDispatcher("/upload.jsp").forward(request, response);
                return;
            }

            String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
            String filePath = uploadPath + File.separator + uniqueFileName;
            File storeFile = new File(filePath);

            uploadedFile.write(storeFile);

            long fileSizeKB = storeFile.length() / 1024;

            request.setAttribute("fileName", fileName);
            request.setAttribute("fileSize", fileSizeKB);
            request.setAttribute("filePath", request.getContextPath() + "/" + UPLOAD_DIR + "/" + uniqueFileName);
            request.getRequestDispatcher("/upload.jsp").forward(request, response);

        } catch (Exception e) {
            request.setAttribute("error", "文件上传失败：" + e.getMessage());
            request.getRequestDispatcher("/upload.jsp").forward(request, response);
        } finally {
            out.close();
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    private String getFileExtension(String fileName) {
        int lastDotIndex = fileName.lastIndexOf(".");
        if (lastDotIndex > 0 && lastDotIndex < fileName.length() - 1) {
            return fileName.substring(lastDotIndex);
        }
        return "";
    }
}