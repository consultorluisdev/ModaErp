using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ModaErp.Api.Data;
using ModaErp.Api.DTOs;
using ModaErp.Api.Models;

namespace ModaErp.Api.Controllers;

[ApiController]
[Route("api/vendas")]
public class VendasController : ControllerBase
{
  private readonly AppDbContext _context;
  public VendasController(AppDbContext context) => _context = context;

  [HttpPost]
  public IActionResult Criar(VendaDTO dto)
  {
    var cliente = _context.Clientes.Find(dto.ClienteId);
    if (cliente == null) return NotFound("Cliente não encontrado");

    decimal total = 0;
    var itens = new List<VendaItem>();

    foreach (var i in dto.Itens)
    {
      var produto = _context.Produtos.Find(i.ProdutoId);
      if (produto == null) return NotFound("Produto inválido");

      total += produto.Preco * i.Quantidade;

      itens.Add(new VendaItem
      {
        ProdutoId = produto.Id,
        Quantidade = i.Quantidade,
        PrecoUnitario = produto.Preco
      });
    }
    if (dto.Crediario && total > cliente.LimiteCredito)
      return BadRequest("Limite de Crédito exedido");

    var venda = new Venda
    {
      ClienteId = cliente.Id,
      Total = total,
      Crediario = dto.Crediario,
      Quitado = !dto.Crediario,
      Itens = itens
    };
    _context.Vendas.Add(venda);
    _context.SaveChanges();

    return Ok(venda);
  }
}