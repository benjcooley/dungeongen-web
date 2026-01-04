# WSGI entry point for production deployment
from dungeongen.webview.app import app as application

if __name__ == "__main__":
    application.run()

