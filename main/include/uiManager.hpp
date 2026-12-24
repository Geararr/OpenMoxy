#pragma once

#include "openmoxy_slint.h"
#include <slint/slint.h>

#include <optional>

namespace OM {

class UiManager {
    private:
        std::optional<slint::ComponentHandle<OpenMoxyUI>> ui;

    public:
        UiManager();

        void run();
};

}
