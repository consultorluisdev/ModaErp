using System.ComponentModel.DataAnnotations;

namespace ModaErp.Api.DTOs;

public record LoginDto(
    [Required] string Email,
    [Required] string Password
);
