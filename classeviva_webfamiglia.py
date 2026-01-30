import os
import sys

os.environ["QTWEBENGINE_DISABLE_GPU"] = "1"

from PySide6.QtWidgets import QApplication
from PySide6.QtWebEngineWidgets import QWebEngineView
from PySide6.QtWebEngineCore import QWebEngineProfile, QWebEnginePage
from PySide6.QtCore import QUrl

app = QApplication(sys.argv)

profile = QWebEngineProfile("spaggiari-profile", app)
profile.setPersistentStoragePath("spaggiari-data")
profile.setHttpCacheType(QWebEngineProfile.DiskHttpCache)

profile.setHttpUserAgent(
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
    "AppleWebKit/537.36 (KHTML, like Gecko) "
    "Chrome/120.0.0.0 Safari/537.36"
)

view = QWebEngineView()
page = QWebEnginePage(profile, view)
view.setPage(page)

view.setWindowTitle("Classeviva Web Famiglia")
view.load(QUrl("https://web.spaggiari.eu/home/app/default/login.php?target=cvv"))
view.showMaximized()

sys.exit(app.exec())
