import json
import subprocess
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

HOST = "127.0.0.1"
PORT = 8000

HTML_FILE = Path(__file__).with_name("index.html")


class PrintRescueHandler(BaseHTTPRequestHandler):

    def send_json(self, status_code, data):
        response = json.dumps(data).encode("utf-8")

        self.send_response(status_code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(response)))
        self.end_headers()
        self.wfile.write(response)

    def do_GET(self):
        if self.path != "/":
            self.send_json(404, {"error": "Page not found"})
            return

        if not HTML_FILE.exists():
            self.send_json(404, {"error": "index.html not found"})
            return

        content = HTML_FILE.read_bytes()

        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(content)))
        self.end_headers()
        self.wfile.write(content)

    def do_POST(self):
        if self.path != "/calculate":
            self.send_json(404, {"error": "Endpoint not found"})
            return

        try:
            length = int(self.headers.get("Content-Length", 0))

            if length <= 0 or length > 4096:
                raise ValueError("Invalid request size")

            data = json.loads(self.rfile.read(length))

            pages = float(data["pages"])
            speed = float(data["printer_speed"])
            jobs = float(data["jobs_ahead"])
            minutes = float(data["minutes_until_class"])

            if not all(map(lambda x: x >= 0 and x < float("inf"),
                           [pages, speed, jobs, minutes])):
                raise ValueError("Values must be finite and non-negative")

            if speed <= 0:
                raise ValueError("Printer speed must be greater than zero")

            values = f"{pages}\n{speed}\n{jobs}\n{minutes}\n"

            result = subprocess.run(
                ["docker", "run", "--rm", "-i", "print-rescue"],
                input=values,
                capture_output=True,
                text=True,
                timeout=30
            )

            if result.returncode != 0:
                raise RuntimeError("Docker calculation failed")

            output = result.stdout

            total_line = next(
                line for line in output.splitlines()
                if "Estimated total time:" in line
            )

            status_line = next(
                line for line in output.splitlines()
                if line.startswith("STATUS:")
            )

            total_time = float(total_line.split(":")[1].split()[0])
            status = status_line.split(" - ")[0].replace("STATUS: ", "")

            self.send_json(200, {
                "total_time": total_time,
                "status": status
            })

        except (ValueError, KeyError, json.JSONDecodeError,
                StopIteration) as error:
            self.send_json(400, {"error": str(error)})

        except subprocess.TimeoutExpired:
            self.send_json(500, {"error": "Docker calculation timed out"})

        except (OSError, RuntimeError) as error:
            self.send_json(500, {"error": str(error)})


if __name__ == "__main__":
    server = ThreadingHTTPServer((HOST, PORT), PrintRescueHandler)

    print(f"Print Rescue server running at http://{HOST}:{PORT}")
    print("Press Ctrl+C to stop the server.")

    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nServer stopped.")
    finally:
        server.server_close()