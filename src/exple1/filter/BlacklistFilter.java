package exple1.filter;

import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class BlacklistFilter implements Filter {
    private Set<String> blacklist;
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialize blacklist from context parameter
        String blacklistParam = filterConfig.getInitParameter("blacklist");
        if (blacklistParam != null && !blacklistParam.isEmpty()) {
            String[] names = blacklistParam.split(",");
            blacklist = new HashSet<>();
            for (String name : names) {
                blacklist.add(name.trim().toUpperCase());
            }
        } else {
            // Default blacklist
            blacklist = new HashSet<>(Arrays.asList("HACKER", "ADMIN", "ROOT", "TERRORIST", "FRAUDEUR"));
        }
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        String nom = request.getParameter("nom");
        
        if (nom != null && !nom.isEmpty()) {
            String nomUpper = nom.trim().toUpperCase();
            if (blacklist.contains(nomUpper)) {
                httpResponse.setContentType("text/html; charset=UTF-8");
                httpResponse.setStatus(HttpServletResponse.SC_FORBIDDEN);
                httpResponse.getWriter().println(
                    "<!DOCTYPE html><html><head><title>Accès Refusé</title></head><body>" +
                    "<h1>Accès Refusé</h1>" +
                    "<p>Désolé, le nom <strong>" + nom + "</strong> figure dans la liste noire.</p>" +
                    "<p>Vous n'êtes pas autorisé à accéder à cette application.</p>" +
                    "<p><a href='" + httpRequest.getContextPath() + "/greetings.html'>Retour</a></p>" +
                    "</body></html>"
                );
                return;
            }
        }
        
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        blacklist = null;
    }
}
