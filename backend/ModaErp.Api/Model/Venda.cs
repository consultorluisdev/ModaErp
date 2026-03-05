namespace ModaErp.Api.Models;

public class Venda
{
  public int Id { get; set; }
  public DateTime Data { get; set; } = DateTime.UtcNow;

  public int ClienteId { get; set; }
  public Cliente Cliente { get; set; } = null!;

  public decimal Total { get; set; }
  public bool Crediario { get; set; }
  public bool Quitado { get; set; }

  public List<VendaItem> Itens { get; set; } = new();
}