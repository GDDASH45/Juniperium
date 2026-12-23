#!/usr/bin/env python3

# Juniperium
# Cross-platform Python Web Browser
# Copyright (C) Juniperium Contributors

from PySide6.QtCore import QUrl
from PySide6.QtWidgets import (
    QMainWindow,
    QToolBar,
    QLineEdit,
)
from PySide6.QtGui import QAction
from PySide6.QtWebEngineWidgets import QWebEngineView

APP_NAME = "Juniperium"
VERSION = "0.1.0-r0"

DEFAULT_URL = "https://www.google.com"

class BrowserWindow(QMainWindow):

    def __init__(self):
        super().__init__()

        self.setWindowTitle(f"{APP_NAME} {VERSION}")
        self.resize(1200, 800)

        self.browser = QWebEngineView()
        self.setCentralWidget(self.browser)

        self.create_toolbar()

        self.browser.setUrl(QUrl(DEFAULT_URL))

    def create_toolbar(self):
        toolbar = QToolBar("Navigation")
        toolbar.setMovable(False)

        self.addToolBar(toolbar)

        back_action = QAction("Back", self)
        back_action.triggered.connect(self.browser.back)
        toolbar.addAction(back_action)

        forward_action = QAction("Forward", self)
        forward_action.triggered.connect(self.browser.forward)
        toolbar.addAction(forward_action)

        reload_action = QAction("Reload", self)
        reload_action.triggered.connect(self.browser.reload)
        toolbar.addAction(reload_action)

        home_action = QAction("Home", self)
        home_action.triggered.connect(
            lambda: self.browser.setUrl(QUrl(DEFAULT_URL))
        )
        toolbar.addAction(home_action)

        self.url_bar = QLineEdit()
        self.url_bar.setPlaceholderText("Search or enter address")

        self.url_bar.returnPressed.connect(self.navigate)

        toolbar.addWidget(self.url_bar)

        self.browser.urlChanged.connect(self.update_url)

    def navigate(self):
        text = self.url_bar.text().strip()

        if not text:
            return

        if "://" not in text:
            if "." in text and " " not in text:
                text = "https://" + text
            else:
                text = "https://www.google.com/search?q=" + text.replace(" ", "+")

        self.browser.setUrl(QUrl(text))

    def update_url(self, url):
        self.url_bar.setText(url.toString())