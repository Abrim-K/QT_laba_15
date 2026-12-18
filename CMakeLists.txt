cmake_minimum_required(VERSION 3.21)

project(ValidationDemo VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(Qt6 6.5 REQUIRED COMPONENTS Core Gui Widgets)

qt_standard_project_setup()

qt_add_executable(ValidationDemo
    src/main.cpp
    src/mainwindow.cpp
    src/mainwindow.h
    src/logger.cpp
    src/logger.h
    src/codevalidator.cpp
    src/codevalidator.h
    src/statistics.cpp
    src/statistics.h
)

target_link_libraries(ValidationDemo PRIVATE Qt6::Widgets)

# Сохраняем контекст сообщений (файл, строку, функцию) и в итоговой сборке.
# Без этого макроса в Release вместо места события в журнале будут прочерки.
target_compile_definitions(ValidationDemo PRIVATE QT_MESSAGELOGCONTEXT)

if(MSVC)
    # Исходники в UTF-8: иначе кириллица в строковых литералах испортится.
    target_compile_options(ValidationDemo PRIVATE /utf-8)
endif()

install(TARGETS ValidationDemo
    BUNDLE DESTINATION .
    RUNTIME DESTINATION bin
)
