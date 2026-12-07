sources = src/main.cpp src/mer.cpp src/utils.cpp
headers = src/mer.h src/utils.h
includes = -Ivendor/doctest/doctest -Ivendor/logging/src

release: $(sources) $(headers) bin
	$(CXX) $(includes) '$(CPPFLAGS)' $(sources) -std=c++20 -o bin/mer -O3

debug: $(sources) $(headers) bin
	$(CXX) $(includes) '$(CPPFLAGS)' $(sources) -std=c++20 -o bin/mer-debug -O0 -g

bin:
	mkdir bin
