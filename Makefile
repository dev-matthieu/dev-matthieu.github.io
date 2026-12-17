CHROME ?= /Applications/Google Chrome.app/Contents/MacOS/Google Chrome
PDF = "$(CHROME)" --headless --disable-gpu --no-pdf-header-footer --virtual-time-budget=5000

# Version publique (publiée sur le site) et version complète (adresse, date de naissance)
cv: cv-public cv-complet

cv-public:
	$(PDF) --print-to-pdf="$(CURDIR)/cv-matthieu-bart.pdf" "file://$(CURDIR)/cv.html"

# .cv-prive.html (non versionné) remplace la ville par l'adresse complète
cv-complet: .cv-prive.html
	sed -e '/<b>Ville<\/b>/d' -e '/<!-- prive -->/r .cv-prive.html' -e '/<!-- prive -->/d' cv.html > .cv-complet.html
	$(PDF) --print-to-pdf="$(CURDIR)/cv-matthieu-bart-complet.pdf" "file://$(CURDIR)/.cv-complet.html"
	rm .cv-complet.html

.PHONY: cv cv-public cv-complet
