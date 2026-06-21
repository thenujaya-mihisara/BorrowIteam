package servlet;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import dao.BorrowDAO;
import jakarta.servlet.annotation.WebServlet;
import model.BorrowRecord;
import util.LocalDateAdapter;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/BorrowServlet")
public class BorrowServlet extends HttpServlet {

    private BorrowDAO dao = new BorrowDAO();
    private Gson gson = new GsonBuilder().registerTypeAdapter(LocalDate.class, new LocalDateAdapter()).create();

    // LocalDateAdapter converts LocalDate to/from JSON (below)
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("application/json");
        try {
            String action = req.getParameter("action");

            if ("list".equals(action)) {
                List<BorrowRecord> all = dao.getAll();
                resp.getWriter().write(gson.toJson(all));
            } else if ("get".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                BorrowRecord r = dao.get(id);
                resp.getWriter().write(gson.toJson(r));
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                dao.delete(id);
                resp.getWriter().write("{\"status\":\"ok\"}");
            } else {
                resp.getWriter().write("{\"error\":\"unknown action\"}");
            }
        } catch (Exception e) {
            e.printStackTrace(); // <-- prints full stack trace in GlassFish logs
            resp.setStatus(500);
            resp.getWriter().write("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }

    // Accepts JSON body for add/update/toggle-return
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String action = req.getParameter("action");
        String body = new BufferedReader(req.getReader()).lines().collect(Collectors.joining(System.lineSeparator()));
        resp.setContentType("application/json");
        try {
            if ("add".equals(action) || "update".equals(action)) {
                BorrowRecord r = gson.fromJson(body, BorrowRecord.class);
                // server-side minimal validation
                if (r.getStudentName() == null || r.getStudentName().trim().isEmpty()) {
                    resp.setStatus(400);
                    resp.getWriter().write("{\"error\":\"Student name required\"}");
                    return;
                }
                if (r.getItemName() == null || r.getItemName().trim().isEmpty()) {
                    resp.setStatus(400);
                    resp.getWriter().write("{\"error\":\"Item name required\"}");
                    return;
                }
                if (r.getBorrowDate() == null) r.setBorrowDate(LocalDate.now());
                if (r.getStatus() == null) r.setStatus("Borrowed");
                dao.save(r);
                resp.getWriter().write("{\"status\":\"ok\"}");
            } else if ("toggleReturn".equals(action)) {
                // expects {"id":1}
                class IdObj { public int id; }
                IdObj idObj = gson.fromJson(body, IdObj.class);
                BorrowRecord r = dao.get(idObj.id);
                if (r != null) {
                    if ("Borrowed".equals(r.getStatus())) {
                        r.setStatus("Returned");
                        r.setReturnDate(LocalDate.now());
                    } else {
                        r.setStatus("Borrowed");
                        r.setReturnDate(null);
                    }
                    dao.save(r);
                    resp.getWriter().write("{\"status\":\"ok\"}");
                } else {
                    resp.setStatus(404);
                    resp.getWriter().write("{\"error\":\"not found\"}");
                }
            } else {
                resp.getWriter().write("{\"error\":\"unknown action\"}");
            }
        } catch (Exception e) {
            e.printStackTrace(); // <-- prints full stack trace in GlassFish logs
            resp.setStatus(500);
            resp.getWriter().write("{\"error\":\"" + e.getMessage() + "\"}");
        }

    }
}
