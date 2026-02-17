# Red-OSINT Toolkit Makefile
# For systems without CMake or for quick compilation

CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -Wpedantic -I./include
LDFLAGS = -lcurl -lpthread
DEBUG_FLAGS = -g -O0 -DDEBUG
RELEASE_FLAGS = -O3 -DNDEBUG

# Directories
SRC_DIR = src
OBJ_DIR = obj
BIN_DIR = bin

# Target
TARGET = $(BIN_DIR)/red-osint

# Source files
SOURCES = $(SRC_DIR)/main.cpp \
          $(SRC_DIR)/security_toolkit.cpp \
          $(SRC_DIR)/osint_module.cpp \
          $(SRC_DIR)/network_scanner.cpp \
          $(SRC_DIR)/vulnerability_scanner.cpp \
          $(SRC_DIR)/report_generator.cpp

# Object files
OBJECTS = $(SOURCES:$(SRC_DIR)/%.cpp=$(OBJ_DIR)/%.o)

# Default target
all: release

# Release build
release: CXXFLAGS += $(RELEASE_FLAGS)
release: $(TARGET)

# Debug build
debug: CXXFLAGS += $(DEBUG_FLAGS)
debug: $(TARGET)

# Create directories
$(BIN_DIR) $(OBJ_DIR):
	mkdir -p $@

# Link
$(TARGET): $(OBJECTS) | $(BIN_DIR)
	@echo "Linking $(TARGET)..."
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)
	@echo "Build complete: $(TARGET)"

# Compile
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp | $(OBJ_DIR)
	@echo "Compiling $<..."
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Install
install: $(TARGET)
	@echo "Installing Red-OSINT..."
	install -m 755 $(TARGET) /usr/local/bin/
	mkdir -p /etc/red-osint
	cp -r config/* /etc/red-osint/ 2>/dev/null || true
	@echo "Installation complete"

# Uninstall
uninstall:
	@echo "Uninstalling Red-OSINT..."
	rm -f /usr/local/bin/red-osint
	rm -rf /etc/red-osint
	@echo "Uninstall complete"

# Clean
clean:
	@echo "Cleaning build files..."
	rm -rf $(OBJ_DIR) $(BIN_DIR)
	@echo "Clean complete"

# Help
help:
	@echo "Red-OSINT Toolkit - Build System"
	@echo ""
	@echo "Targets:"
	@echo "  all       - Build release version (default)"
	@echo "  release   - Build optimized release version"
	@echo "  debug     - Build debug version with symbols"
	@echo "  install   - Install to /usr/local/bin"
	@echo "  uninstall - Remove installed files"
	@echo "  clean     - Remove build artifacts"
	@echo "  help      - Show this help message"
	@echo ""
	@echo "Dependencies:"
	@echo "  - libcurl (libcurl4-openssl-dev on Debian/Ubuntu)"
	@echo "  - nlohmann-json (nlohmann-json3-dev)"
	@echo "  - pthread (usually included with GCC)"

.PHONY: all release debug install uninstall clean help
