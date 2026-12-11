using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using System.ComponentModel.DataAnnotations;

namespace BigBoss.Pages;

public class RegisterModel : PageModel
{
    [BindProperty, Required, StringLength(80)]
    public string Name { get; set; } = "";

    [BindProperty, Required, EmailAddress]
    public string Email { get; set; } = "";

    public string? Message { get; set; }

    public void OnGet() { }

    public void OnPost()
    {
        if (!ModelState.IsValid) return;
        Message = $"Thanks, {Name}! The demo form was submitted. No account has been created.";
    }
}
