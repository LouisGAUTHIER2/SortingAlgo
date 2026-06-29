cmake_minimum_required(VERSION 3.10.0)
project(SortingAlgo VERSION 0.1.0 LANGUAGES C CXX CUDA)

include(CTest)

add_library(algoLib STATIC 
    Algo.h
    Algo.cu
)

target_compile_features(algoLib PUBLIC cxx_std_11)

set_target_properties(algoLib PROPERTIES CUDA_SEPARABLE_COMPILATION ON)

add_executable(testAlgo main.cu)

set_property(TARGET testAlgo PROPERTY CUDA_SEPARABLE_COMPILATION ON)
target_link_libraries(testAlgo algoLib)