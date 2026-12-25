#include <iostream>

// Project Includes
#include "uiManager.hpp"

int main() {
    {
        OM::UiManager uiManager;
        uiManager.run();
    } // all stack destructors are called

    return 0; // program ends safely
}
