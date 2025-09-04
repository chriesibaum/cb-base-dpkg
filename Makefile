BUILD_DIR = cb-base_0.1.0_all


all: dpkg

create_build:
	mkdir -p $(BUILD_DIR)
	cp -r ./DEBIAN $(BUILD_DIR)


dpkg: create_build
	dpkg-deb --build $(BUILD_DIR)


clean:
	rm -rf $(BUILD_DIR)

mrpropper: clean
	rm -f $(BUILD_DIR).deb
