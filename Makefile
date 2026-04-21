CXX := g++-13
CXXFLAGS := -std=gnu++17 -O2 -pipe -static -s
LDFLAGS := -static -s

# Build target executable named 'code' at repo root
all: code

code: main.cpp
	$(CXX) $(CXXFLAGS) $< -o $@ $(LDFLAGS)

clean:
	rm -f code *.o

.PHONY: all clean
