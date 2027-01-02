BUILDS_ROOT=builds
BUILD_DIR=${BUILDS_ROOT}/build

.PHONY: build
build:
	cmake -S . -B ${BUILD_DIR} -DDEV=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.10
	cmake --build ${BUILD_DIR} 

.PHONY: test
test:
	cmake -S . -B ${BUILD_DIR} -DDEV=ON -DBUILD_TESTING=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.10
	cmake --build ${BUILD_DIR} --target check-dialects

.PHONY: fmt
fmt:
	find . \
		\( -iname 'vcpkg' -o -iname 'builds' \) -prune \
		-o -type f \( -iname '*.h' -o -iname '*.cpp' -o -iname '*.hpp' \) -print \
		| clang-format --style=Microsoft -i --files=/dev/stdin
	find . -name '*.td' -exec clang-format -i --style=file {} +

.PHONY: clean
clean:
	rm -rf ${BUILDS_ROOT} .cache
	rm -f compile_commands.json tablegen_compile_commands.yml
