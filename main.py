import sys
from pathlib import Path
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtQuickControls2 import QQuickStyle

app = QGuiApplication(sys.argv)

QQuickStyle.setStyle("Basic")

engine = QQmlApplicationEngine()
engine.load(str(Path(__file__).parent / "Main.qml"))

if not engine.rootObjects():
    sys.exit(1)

sys.exit(app.exec())
