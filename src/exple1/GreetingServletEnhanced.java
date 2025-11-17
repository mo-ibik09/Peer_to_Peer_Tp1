package exple1;

import java.io.*;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.http.*;

import exple1.dao.LotteryDAO;
import exple1.dao.LotteryWinner;

@SuppressWarnings("serial")
public class GreetingServletEnhanced extends HttpServlet {
    private LotteryDAO lotteryDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        lotteryDAO = new LotteryDAO();
    }
    
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String docType = "<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.0 Transitional//EN\">\n";
        String votreNom = request.getParameter("nom");
        String nomPrenom = "Anonymous";
        
        if (votreNom != null && !votreNom.isEmpty()) {
            nomPrenom = votreNom.toUpperCase();
        }
        
        // Generate random winning amount
        double montant = Math.random() * 10;
        
        // Save to database
        try {
            if (votreNom != null && !votreNom.isEmpty()) {
                lotteryDAO.saveWinner(nomPrenom, montant);
            }
        } catch (SQLException e) {
            log("Error saving winner to database", e);
        }
        
        out.println(docType);
        out.println("<HTML>");
        out.println("<HEAD><TITLE>Greetings Servlet</TITLE>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; background-color: #FDF5E6; margin: 20px; }");
        out.println("h1 { color: #2C5F2D; }");
        out.println("table { border-collapse: collapse; width: 100%; margin-top: 20px; }");
        out.println("th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }");
        out.println("th { background-color: #4CAF50; color: white; }");
        out.println(".winner { font-size: 24px; color: #FF6347; font-weight: bold; }");
        out.println("</style>");
        out.println("</HEAD>");
        out.println("<BODY>");
        out.println("<H1>Greetings " + nomPrenom + "!</H1>");
        out.println("<p class='winner'>Vous avez gagné: " + String.format("%.2f", montant) + " millions de dollars!</p>");
        
        // Show history for this user
        if (votreNom != null && !votreNom.isEmpty()) {
            try {
                List<LotteryWinner> history = lotteryDAO.getWinnersByName(nomPrenom);
                double total = lotteryDAO.getTotalWinnings(nomPrenom);
                
                if (!history.isEmpty()) {
                    out.println("<h2>Votre historique de gains:</h2>");
                    out.println("<p>Total cumulé: <strong>" + String.format("%.2f", total) + " millions</strong></p>");
                    out.println("<table>");
                    out.println("<tr><th>Date</th><th>Montant (millions)</th></tr>");
                    for (LotteryWinner winner : history) {
                        out.println("<tr>");
                        out.println("<td>" + winner.getDateGain() + "</td>");
                        out.println("<td>" + String.format("%.2f", winner.getMontant()) + "</td>");
                        out.println("</tr>");
                    }
                    out.println("</table>");
                }
            } catch (SQLException e) {
                out.println("<p style='color: red;'>Erreur lors de la récupération de l'historique.</p>");
                log("Error retrieving history", e);
            }
        }
        
        out.println("<br><br><a href='" + request.getContextPath() + "/greetings.jsp'>Rejouer</a>");
        out.println(" | <a href='" + request.getContextPath() + "/hello?action=stats'>Voir tous les gagnants</a>");
        out.println("</BODY></HTML>");
    }
    
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        
        String nom = request.getParameter("nom");
        String montantStr = request.getParameter("montant");
        
        if (nom != null && montantStr != null) {
            try {
                double montant = Double.parseDouble(montantStr);
                lotteryDAO.saveWinner(nom.toUpperCase(), montant);
                out.println("{\"status\": \"success\", \"message\": \"Winner updated\"}");
            } catch (Exception e) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.println("{\"status\": \"error\", \"message\": \"" + e.getMessage() + "\"}");
            }
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println("{\"status\": \"error\", \"message\": \"Missing parameters\"}");
        }
    }
    
    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        out.println("{\"status\": \"success\", \"message\": \"Delete operation not implemented\"}");
    }
    
    @Override
    protected void doHead(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        response.setStatus(HttpServletResponse.SC_OK);
    }
    
    @Override
    protected void doOptions(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setHeader("Allow", "GET, POST, PUT, DELETE, HEAD, OPTIONS");
        response.setStatus(HttpServletResponse.SC_OK);
    }
    
    @Override
    public String getServletInfo() {
        return "Enhanced Lottery Servlet with database support and all HTTP methods";
    }
}
