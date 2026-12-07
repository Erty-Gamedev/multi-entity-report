sources = src/main.cpp src/mer.cpp src/utils.cpp
headers = src/mer.h src/utils.h vendor/doctest/doctest/doctest.h vendors/logging/src/logging.h

release: $(sources) $(headers) bin
	$(CXX) '$(CPPFLAGS)' $(sources) -std=c++20 -o bin/bte -O3

debug: $(sources) $(headers) bin
	$(CXX) '$(CPPFLAGS)' $(sources) -std=c++20 -o bin/bte-debug -O0 -g

bin:
	mkdir bin
