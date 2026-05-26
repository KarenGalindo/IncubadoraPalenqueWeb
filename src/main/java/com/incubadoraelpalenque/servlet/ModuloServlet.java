package com.incubadoraelpalenque.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/ventas", "/inventario", "/proveedores"})
public class ModuloServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (request.getSession(false) == null || request.getSession(false).getAttribute("usuarioSesion") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String ruta = request.getServletPath();
        String nombreModulo = obtenerNombreModulo(ruta);
        request.setAttribute("nombreModulo", nombreModulo);
        request.getRequestDispatcher("/modulo.jsp").forward(request, response);
    }

    private String obtenerNombreModulo(String ruta) {
        switch (ruta) {
            case "/ventas":
                return "Ventas";
            case "/inventario":
                return "Inventario";
            case "/proveedores":
                return "Proveedores";
            default:
                return "Modulo";
        }
    }
}
