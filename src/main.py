#!/usr/bin/env python3

# Juniperium
# Cross-platform Python Web Browser
# Copyright (C) Juniperium Contributors

import sys

from PySide6.QtWidgets import QApplication

from browser import BrowserWindow

APP_NAME = "Juniperium"
VERSION = "0.1.0-r0"
ORGANIZATION = "Juniperium"

def main():
    app = QApplication(sys.argv)

    app.setApplicationName(APP_NAME)
    app.setApplicationVersion(VERSION)
    app.setOrganizationName(ORGANIZATION)

    window = BrowserWindow()
    window.show()

    sys.exit(app.exec())

if __name__ == "__main__":
    main()