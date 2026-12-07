using GLib;
using Sit;
using Gee;
using Singularity;
using Peas;

[ModuleInit]
public void peas_register_types(TypeModule module) {
    var objmodule = module as Peas.ObjectModule;
    objmodule.register_extension_type(typeof(Singularity.Plugin), typeof(WallpapersBingPlugin));
}

namespace WallpapersBing {

    public class Provider : WallpaperHelperProvider, WallpaperProvider {
        // Set by choices() from the helper's own answer, never re-derived
        // from the config file -- see WallpaperBing.CONSOLIDATED_ID. False
        // until the first choices() call, so the name starts as plain "Bing"
        // and the browser refreshes the label once the helper has replied.
        private bool combined = false;
        public string id { get { return WallpaperBing.PROVIDER_ID; } }
        // Matches the collection label the rotator helper writes for the
        // same de-duplicated view, so the online browser and the wallpaper
        // theme picker name one thing one way.
        public string display_name {
            owned get { return combined ? _("Bing (Combined, All Markets)") : _("Bing"); }
        }
        public bool requires_credentials { get { return false; } }
        public bool supports_search { get { return false; } }
        public Provider() { base("singularity-wallpaper-bing"); }
        public async ArrayList<WallpaperProviderChoice> choices(string index, Cancellable? cancel) throws Error {
            var loaded = WallpaperBing.markets(yield command({helper, "markets"}, cancel, 30));
            // The helper is expected to always advertise the combined view
            // (it fetches every market), so this should unconditionally be
            // the only browsing axis -- per-market browsing is no longer
            // reachable through the picker.
            var only = WallpaperBing.combined_view(loaded);
            combined = only != null;
            if (!combined) {
                warning("wallpapers-bing: helper did not advertise the consolidated view " +
                    "(got %d raw market choices) -- the deployed helper may predate the " +
                    "always-combine contract change", loaded.size);
            }
            return only ?? loaded;
        }
        public async WallpaperProviderResult browse(string market, string query, int page,
                bool refresh, Cancellable? cancel) throws Error {
            var result = new WallpaperProviderResult();
            string selector = market == WallpaperBing.CONSOLIDATED_ID ? "--consolidated" : market;
            result.items = WallpaperBing.items(yield command({helper, "list", selector}, cancel, 60, refresh));
            return result;
        }
        public async string import_item(WallpaperItem item, Cancellable? cancel) throws Error {
            throw new IOError.NOT_SUPPORTED("Bing wallpapers are already installed locally.");
        }
    }
}

public class WallpapersBingPlugin : Object, Singularity.Plugin {
    private PluginContext context;
    private WallpapersBing.Provider? provider;

    public void activate(PluginContext ctx) {
        this.context = ctx;
        provider = new WallpapersBing.Provider();
        context.add_wallpaper_provider(provider);
    }

    public void deactivate() {
        if (provider != null) {
            context.remove_wallpaper_provider(provider);
            provider = null;
        }
    }

    public Sit.Widget? get_settings_widget() {
        var box = new Box(Orientation.VERTICAL, 8);
        var lbl = new Label(_("Adds Bing's daily wallpaper images to the wallpaper browser. Requires the singularity-wallpaper-bing helper."));
        lbl.wrap = true;
        lbl.xalign = 0;
        box.append(lbl);
        return box;
    }
}
