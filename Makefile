.PHONY: render clean

BUILD_DIR ?= build

render:
	@test -f index.bs || { echo "index.bs has not been added yet"; exit 1; }
	mkdir -p $(BUILD_DIR)
	bikeshed spec index.bs $(BUILD_DIR)/index.html

clean:
	rm -rf $(BUILD_DIR)
