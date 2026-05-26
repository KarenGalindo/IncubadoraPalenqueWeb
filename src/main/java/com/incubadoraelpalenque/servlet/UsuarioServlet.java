package com.incubadoraelpalenque.servlet;

import com.incubadoraelpalenque.dao.UsuarioDAO;
import com.incubadoraelpalenque.modelo.Usuario;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/usuarios")
public class UsuarioServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");

        if (accion == null) {
            accion = "listar";
        }

        try {
            switch (accion) {
                case "nuevo":
                    mostrarFormularioNuevo(request, response);
                    break;
                case "editar":
                    mostrarFormularioEditar(request, response);
                    break;
                case "eliminar":
                    eliminarUsuario(request, response);
                    break;
                default:
                    listarUsuarios(request, response);
                    break;
            }
        } catch (RuntimeException e) {
            e.printStackTrace();
            request.setAttribute("mensajeError", e.getMessage());
            listarUsuarios(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");

        try {
            if ("actualizar".equals(accion)) {
                actualizarUsuario(request);
            } else {
                insertarUsuario(request);
            }

            response.sendRedirect(request.getContextPath() + "/usuarios");
        } catch (RuntimeException e) {
            e.printStackTrace();
            request.setAttribute("mensajeError", e.getMessage());
            request.getRequestDispatcher("/usuario-form.jsp").forward(request, response);
        }
    }

    private void listarUsuarios(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("usuarios", usuarioDAO.listarUsuarios());
        request.getRequestDispatcher("/usuarios.jsp").forward(request, response);
    }

    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("accionFormulario", "insertar");
        request.getRequestDispatcher("/usuario-form.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int idUsuario = Integer.parseInt(request.getParameter("id"));
        Usuario usuario = usuarioDAO.obtenerPorId(idUsuario);
        request.setAttribute("usuario", usuario);
        request.setAttribute("accionFormulario", "actualizar");
        request.getRequestDispatcher("/usuario-form.jsp").forward(request, response);
    }

    private void insertarUsuario(HttpServletRequest request) {
        Usuario usuario = construirUsuario(request);
        usuarioDAO.insertarUsuario(usuario);
    }

    private void actualizarUsuario(HttpServletRequest request) {
        Usuario usuario = construirUsuario(request);
        usuario.setIdUsuario(Integer.parseInt(request.getParameter("idUsuario")));
        usuarioDAO.actualizarUsuario(usuario);
    }

    private void eliminarUsuario(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int idUsuario = Integer.parseInt(request.getParameter("id"));
        usuarioDAO.eliminarUsuario(idUsuario);
        response.sendRedirect(request.getContextPath() + "/usuarios");
    }

    private Usuario construirUsuario(HttpServletRequest request) {
        Usuario usuario = new Usuario();
        usuario.setIdRol(Integer.parseInt(request.getParameter("idRol")));
        usuario.setNombreUsuario(request.getParameter("nombreUsuario"));
        usuario.setCorreo(request.getParameter("correo"));
        usuario.setContrasena(request.getParameter("contrasena"));
        return usuario;
    }
}
