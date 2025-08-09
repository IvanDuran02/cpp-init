#include <CLI/CLI.hpp>
#include <fmt/core.h>

int main(int argc, char** argv) {
    CLI::App app{"cpp-init demo (Bzlmod)"};
    std::string name = "World";
    app.add_option("-n,--name", name, "Name");
    CLI11_PARSE(app, argc, argv);
    fmt::print("Hello, {}!\n", name);
    return 0;
}

