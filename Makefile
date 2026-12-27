CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4844-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4844 demo
grafico:
	./bin/ara4844 grafico assets/grafico.svg
serve:
	./bin/ara4844 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4844 demo
	./bin/ara4844 grafico /tmp/ara4844-grafico.svg
	diff assets/grafico.svg /tmp/ara4844-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4844-bin
clean:
	rm -f bin/ara4844-bin
