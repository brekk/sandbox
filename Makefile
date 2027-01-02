BUILD_DIR := ./build
SRC_DIR := ./src
EXEC := sandbox

$(BUILD_DIR)/$(EXEC): $(SRC_DIR)/*.mad
	mkdir -p $(dir $@)
	echo "compiling! - sandbox"
	madlib compile -i src/Cli.mad -t llvm -v --O3 -o $@
	echo "built! - sandbox"

version.lock: madlib.json
	madlib install

$(SRC_DIR)/Version.mad: madlib.json
	cat madlib.json | jq ".version" | sed '1s@^@// automatically generated, do not edit manually\nexport VERSION = @' > src/Version.mad

README.md: madlib.json
	pilcrow -i README.md --repo brekk/sandbox --auto

.PHONY: clean
clean:
	rm -r $(BUILD_DIR)
