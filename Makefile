.PHONY: setup brew brew-update

setup:
	mise dot apply

brew:
	brew bundle install --file=Brewfile

brew-update:
	brew bundle dump
