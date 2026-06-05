SWIFT = swiftc
SOURCES = Sources/SleepManager.swift Sources/AppDelegate.swift Sources/main.swift
FRAMEWORKS = -framework AppKit -framework IOKit
APP = NotSleep.app
BINARY = $(APP)/Contents/MacOS/NotSleep

.PHONY: all clean run

all: $(APP)

$(APP): $(SOURCES) Info.plist
	@mkdir -p $(APP)/Contents/MacOS
	@mkdir -p $(APP)/Contents/Resources
	$(SWIFT) $(SOURCES) $(FRAMEWORKS) -o $(BINARY)
	@cp Info.plist $(APP)/Contents/Info.plist
	@echo "✅ Build complete: $(APP)"

run: $(APP)
	open $(APP)

clean:
	rm -rf $(APP)
