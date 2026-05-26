package com.incubadoraelpalenque.servlet;

import com.incubadoraelpalenque.dao.UsuarioDAO;
import com.incubadoraelpalenque.modelo.Usuario;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (request.getSession(false) != null && request.getSession(false).getAttribute("usuarioSesion") != null) {
            response.sendRedirect(request.getContextPath() + "/menu");
            return;
        }
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String correo = request.getParameter("correo");
        String contrasena = request.getParameter("contrasena");

        try {
            Usuario usuario = usuarioDAO.validarLogin(correo, contrasena);

            if (usuario != null) {
                // La sesion permite conservar el usuario autenticado entre pantallas.
                HttpSession sesion = request.getSession();
                sesion.setAttribute("usuarioSesion", usuario);
                response.sendRedirect(request.getContextPath() + "/menu");
            } else {
                request.setAttribute("mensajeError", "Correo o password incorrectos.");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }
        } catch (RuntimeException e) {
            e.printStackTrace();
            request.setAttribute("mensajeError", e.getMessage());
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
