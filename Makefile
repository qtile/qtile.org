.PHONY: public
public: qtail content/default_config.py
	hugo --gc --minify

.PHONY: qtail
qtail:
	(cd themes/qtail/ && npm run build-qtail)

content/default_config.py:
	curl --fail --output $@ https://raw.githubusercontent.com/qtile/qtile/master/libqtile/resources/default_config.py

.PHONY: update-release
update-release:
	./scripts/update-release.sh

deps:
	(cd themes/qtail/ && npm install @tailwindcss/typography)

clean:
	rm -rf public resources themes/qtail/assets/style.css content/default_config.py
