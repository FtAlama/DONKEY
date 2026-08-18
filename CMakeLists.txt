cmake_minimum_required(VERSION 3.22)
project(emulator_8bit CXX)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

find_package(SDL2 REQUIRED CONFIG REQUIRED COMPONENTS SDL2)

add_executable(donkey
	src/main.cpp

)

target_include_directories(donkey PRIVATE include)
target_include_directories(donkey SYSTEM PRIVATE ~/sdl)
target_compile_options(donkey PRIVATE -Wall -Wextra -Werror)
