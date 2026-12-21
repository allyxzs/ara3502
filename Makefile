CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3502-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3502 demo
grafico:
	./bin/ara3502 grafico assets/grafico.svg
serve:
	./bin/ara3502 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3502 demo
	./bin/ara3502 grafico /tmp/ara3502-grafico.svg
	diff assets/grafico.svg /tmp/ara3502-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3502-bin
clean:
	rm -f bin/ara3502-bin
