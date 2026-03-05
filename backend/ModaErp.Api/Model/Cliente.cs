namespace ModaErp.Api.Models;

public class Cliente
{
  public int Id { get; set; }
  public string Nome { get; set; } = string.Empty;
  public string? Telefone { get; set; }
  public decimal LimiteCredito { get; set; }
}