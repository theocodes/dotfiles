all: link

.PHONY: link
link:
	stow -v -R -t ~ .

