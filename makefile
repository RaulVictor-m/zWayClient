
build: main.zig
	zig build-exe main.zig
	mkdir -p build/
	mv ./main ./build

clean: build
	rm build/*
