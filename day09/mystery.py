# Starts a small server on a random port. Don't read this file: find the port with commands.
import hashlib, http.server, random

class Handler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        port = self.server.server_address[1]
        word = hashlib.md5(f"day09-{port}".encode()).hexdigest()[:8]
        body = f"port={port} word={word}\n".encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)
    def log_message(self, *args):
        pass

while True:
    try:
        server = http.server.HTTPServer(("127.0.0.1", random.randint(8100, 8999)), Handler)
        break
    except OSError:
        pass
print("mystery server: running on a secret port", flush=True)
server.serve_forever()
