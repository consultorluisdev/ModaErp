using Microsoft.AspNetCore.Mvc;
using ModaErp.Api.Data;
using ModaErp.Api.DTOs;
using ModaErp.Api.Models;

namespace ModaErp.Api.Controllers;

[ApiController]
[Route("api/clientes")]
public class ClientesController : ControllerBase
{
  private readonly AppDbContext _context;
  public ClientesController(AppDbContext context) => _context = context;

  [HttpGet]
  public IActionResult Get() => Ok(_context.Clientes.ToList());

  [HttpPost]
  public IActionResult Post(ClienteDTO dto)
  {
    var cliente = new Cliente
    {
      Nome = dto.Nome,
      Telefone = dto.Telefone,
      LimiteCredito = dto.LimiteCredito
    };
    _context.Clientes.Add(cliente);
    _context.SaveChanges();

    return Ok(cliente);
  }
}