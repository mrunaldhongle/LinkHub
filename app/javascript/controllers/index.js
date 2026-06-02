import { application } from "controllers/application"

// Import and register all Stimulus controllers
import SortableController from "controllers/sortable_controller"
import ThemeController from "controllers/theme_controller"
import SidebarController from "controllers/sidebar_controller"
import CopyUrlController from "controllers/copy_url_controller"
import FlashController from "controllers/flash_controller"
import SearchController from "controllers/search_controller"

application.register("sortable", SortableController)
application.register("theme", ThemeController)
application.register("sidebar", SidebarController)
application.register("copy-url", CopyUrlController)
application.register("flash", FlashController)
application.register("search", SearchController)
