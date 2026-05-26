package com.incubadoraelpalenque.dao;

import com.incubadoraelpalenque.conexion.ConexionBD;
import com.incubadoraelpalenque.modelo.Usuario;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    // Operaciones CRUD del modulo usuarios usando consultas preparadas JDBC.
    public boolean insertarUsuario(Usuario usuario) {
        String sql = "INSERT INTO Usuario (id_rol, nombre_usuario, correo, password_hash) VALUES (?, ?, ?, ?)";

        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement statement = conexion.prepareStatement(sql)) {
            statement.setInt(1, usuario.getIdRol());
            statement.setString(2, usuario.getNombreUsuario());
            statement.setString(3, usuario.getCorreo());
            statement.setString(4, usuario.getContrasena());
            return statement.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error al insertar usuario", e);
        }
    }

    public List<Usuario> listarUsuarios() {
        List<Usuario> usuarios = new ArrayList<>();
        String sql = "SELECT id_usuario, id_rol, nombre_usuario, correo, password_hash FROM Usuario ORDER BY id_usuario";

        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement statement = conexion.prepareStatement(sql);
             ResultSet resultado = statement.executeQuery()) {
            while (resultado.next()) {
                usuarios.add(mapearUsuario(resultado));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error al listar usuarios", e);
        }

        return usuarios;
    }

    public Usuario obtenerPorId(int idUsuario) {
        String sql = "SELECT id_usuario, id_rol, nombre_usuario, correo, password_hash FROM Usuario WHERE id_usuario = ?";

        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement statement = conexion.prepareStatement(sql)) {
            statement.setInt(1, idUsuario);

            try (ResultSet resultado = statement.executeQuery()) {
                if (resultado.next()) {
                    return mapearUsuario(resultado);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error al consultar usuario", e);
        }

        return null;
    }

    public boolean actualizarUsuario(Usuario usuario) {
        String sql = "UPDATE Usuario SET id_rol = ?, nombre_usuario = ?, correo = ?, password_hash = ? WHERE id_usuario = ?";

        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement statement = conexion.prepareStatement(sql)) {
            statement.setInt(1, usuario.getIdRol());
            statement.setString(2, usuario.getNombreUsuario());
            statement.setString(3, usuario.getCorreo());
            statement.setString(4, usuario.getContrasena());
            statement.setInt(5, usuario.getIdUsuario());
            return statement.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error al actualizar usuario", e);
        }
    }

    public boolean eliminarUsuario(int idUsuario) {
        String sql = "DELETE FROM Usuario WHERE id_usuario = ?";

        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement statement = conexion.prepareStatement(sql)) {
            statement.setInt(1, idUsuario);
            return statement.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error al eliminar usuario", e);
        }
    }

    public Usuario validarLogin(String correo, String contrasena) {
        String sql = "SELECT id_usuario, id_rol, nombre_usuario, correo, password_hash FROM Usuario WHERE correo = ? AND password_hash = ?";

        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement statement = conexion.prepareStatement(sql)) {
            statement.setString(1, correo);
            statement.setString(2, contrasena);

            try (ResultSet resultado = statement.executeQuery()) {
                if (resultado.next()) {
                    return mapearUsuario(resultado);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error al validar inicio de sesion", e);
        }

        return null;
    }

    // Convierte una fila de la tabla Usuario en un objeto del modelo.
    private Usuario mapearUsuario(ResultSet resultado) throws SQLException {
        Usuario usuario = new Usuario();
        usuario.setIdUsuario(resultado.getInt("id_usuario"));
        usuario.setIdRol(resultado.getInt("id_rol"));
        usuario.setNombreUsuario(resultado.getString("nombre_usuario"));
        usuario.setCorreo(resultado.getString("correo"));
        usuario.setContrasena(resultado.getString("password_hash"));
        return usuario;
    }
}
