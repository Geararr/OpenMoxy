#include "uiManager.hpp"

namespace OM {

UiManager::UiManager() : ui(OpenMoxyUI::create()) {

}

void UiManager::run() {
    if (!ui.has_value()) {
        ui = OpenMoxyUI::create();
    }
    (*ui)->run();
    ui.reset();
}

}
