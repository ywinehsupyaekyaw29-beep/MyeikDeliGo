using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(Deligo.Startup))]
namespace Deligo
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
