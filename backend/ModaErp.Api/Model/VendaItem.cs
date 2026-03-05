namespace ModaErp.Api.Models;

public class VendaItem
{
  public int Id { get; set; }

  public int ProdutoId { get; set; }
  public Produto Produto { get; set; } = null!;

  public int Quantidade { get; set; }
  public decimal PrecoUnitario { get; set; }
}