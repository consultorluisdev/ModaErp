using Microsoft.AspNetCore.Mvc;
using ModaErp.Api.Data;
using ModaErp.Api.DTOs;
using ModaErp.Api.Models;
using BCrypt.Net;

namespace ModaErp.Api.Controllers;

[ApiController]
[Route("api/auth")]
public class AuthController : ControllerBase
{
    private readonly AppDbContext _context;

    public AuthController(AppDbContext context)
    {
        _context = context;
    }

    [HttpPost("register")]
    public IActionResult Register([FromBody] RegisterDto dto)
    {
        if (_context.Usuarios.Any(u => u.Email == dto.Email))
            return BadRequest("Usuário já existe");

        var user = new Usuario
        {
            Email = dto.Email,
            Password = dto.Password
        };

        _context.Usuarios.Add(user);
        _context.SaveChanges();

        return Ok(new { message = "Usuário criado com sucesso" });
    }


    // LOGIN
    [HttpPost("login")]
    public IActionResult Login(LoginDto dto)
    {
        var email = dto.Email.Trim().ToLower();

        var user = _context.Usuarios
            .FirstOrDefault(u => u.Email == email);

        if (user == null)
            return Unauthorized("Login inválido");

        if (user.Password != dto.Password)
            return Unauthorized("Login inválido");

        return Ok(new
        {
            user.Id,
            user.Email
        });
    }
}
