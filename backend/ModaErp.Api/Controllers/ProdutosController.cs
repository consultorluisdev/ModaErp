using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ModaErp.Api.Data;
using ModaErp.Api.DTOs;
using ModaErp.Api.Models;

namespace ModaErp.Api.Controllers;

[ApiController]
[Route("api/produtos")]
public class ProdutoController : ControllerBase
{
  private readonly AppDbContext _context;
  public ProdutoController(AppDbContext context) => _context = context;

  [HttpGet]
  public IActionResult Get() => Ok(_context.Produtos.ToList());

  [HttpPost]
  public IActionResult Post(ProdutoDTO dto)
  {
    var produto = new Produto
    {
      Nome = dto.Nome,
      Preco = dto.Preco,
      Estoque = dto.Estoque
    };
    _context.Produtos.Add(produto);
    _context.SaveChanges();

    return Ok(produto);
  }
}