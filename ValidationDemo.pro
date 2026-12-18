QT += widgets

TEMPLATE = app
TARGET = ValidationDemo
CONFIG += c++17 console

SOURCES += \
    src/main.cpp \
    src/mainwindow.cpp \
    src/logger.cpp \
    src/codevalidator.cpp \
    src/statistics.cpp

HEADERS += \
    src/mainwindow.h \
    src/logger.h \
    src/codevalidator.h \
    src/statistics.h

# Сохраняем контекст сообщений (файл, строку, функцию) и в итоговой сборке.
DEFINES += QT_MESSAGELOGCONTEXT

# Исходники в UTF-8: иначе кириллица в строковых литералах испортится.
win32-msvc*: QMAKE_CXXFLAGS += /utf-8
