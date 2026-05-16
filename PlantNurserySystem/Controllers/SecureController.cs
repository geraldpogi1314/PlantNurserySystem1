using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Filters;
using Microsoft.AspNetCore.Http;

namespace PlantNurserySystem.Controllers
{
    public class SecureController : Controller
    {
        public override void OnActionExecuting(ActionExecutingContext filterContext)
        {
            // CRITICAL: This must use "Username" (lowercase 'n') 
            // to match the keys used in LoginController and _Layout.cshtml
            var sessionUser = HttpContext.Session.GetString("Username");

            if (string.IsNullOrEmpty(sessionUser))
            {
                // If the session is empty, redirect the user to the Login page
                filterContext.Result = new RedirectToActionResult("Index", "Login", null);
            }

            base.OnActionExecuting(filterContext);
        }
    }
}