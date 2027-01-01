.PHONY: preview

# Local server with live reload, drafts visible
preview:
	git submodule update --init --remote
	quarto preview --profile drafts --render all
