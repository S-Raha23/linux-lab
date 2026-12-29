#include "util/config.h"
#include "net/server.h"

int main() {
    int port = parsePort("8080");
    startServer(port);
}
