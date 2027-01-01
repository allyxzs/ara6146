CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6146
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6146 demo
grafico:
	./bin/ara6146 grafico assets/grafico.svg
serve:
	./bin/ara6146 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6146 demo
	./bin/ara6146 grafico /tmp/ara6146-grafico.svg
	diff assets/grafico.svg /tmp/ara6146-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6146-bin
clean:
	rm -f bin/ara6146
