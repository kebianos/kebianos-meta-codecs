.PHONY: build clean build-clean

build:
	mkdir -p build
	cp -r debian build/
	cd build && debuild -us -uc -b

clean:
	rm -rf build *.build* *.changes *.deb

build-clean:
	rm -rf build *.build* *.changes *.deb
	mkdir -p build
	cp -r debian build/
	cd build && debuild -us -uc -b