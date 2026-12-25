#include "uiManager.hpp"

namespace OM {

UiManager::UiManager() : ui(OpenMoxyUI::create()) {

    if (!ui.has_value()) {
        ui = OpenMoxyUI::create();
    }

    if (ui.has_value()) {
        slint::ComponentWeakHandle<OpenMoxyUI> ui_weak(*ui);

        (*ui)->global<OM_Globals>().on_set_page([ui_weak](const int pageIndex) {
            if (auto ui_strong = ui_weak.lock()) {
                auto& globals = (*ui_strong)->global<OM_Globals>();
                globals.set_current_page(pageIndex);
            }
        });
    }
}

void UiManager::run() {
    if (!ui.has_value()) {
        ui = OpenMoxyUI::create();
    }
    if (ui.has_value()) {
        (*ui)->run();
        ui.reset();
    }
}

}
