#include "civetweb.h"

int requestHandler(struct mg_connection *conn, void *cbdata) {
    const char *response =
        "<html>"
        "<head><title>Local C++ Website</title></head>"
        "<body><h1>Hello from C++!</h1></body>"
        "</html>";

    mg_printf(conn,
              "HTTP/1.1 200 OK\r\n"
              "Content-Type: text/html\r\n"
              "Content-Length: %lu\r\n"
              "\r\n%s",
              strlen(response), response);
    return 200;
}

int main() {
    const char *options[] = {
        "document_root", ".",
        "listening_ports", "8080",
        nullptr
    };

    struct mg_callbacks callbacks;
    memset(&callbacks, 0, sizeof(callbacks));

    struct mg_context *ctx = mg_start(&callbacks, nullptr, options);
    if (ctx == nullptr) {
        std::cerr << "Failed to start CivetWeb server.\n";
        return 1;
    }

    mg_set_request_handler(ctx, "/", requestHandler, nullptr);

    std::cout << "Server running on http://localhost:8080\n";
    std::cout << "Press Enter to stop...\n";
    std::cin.get();

    mg_stop(ctx);
    return 0;
}
