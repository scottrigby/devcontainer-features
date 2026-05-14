.PHONY: help bump-patch bump-minor bump-major

# Use FEATURE=kots to target a single feature, otherwise all
_FEATURE_JSONS := $(if $(FEATURE),$(wildcard src/$(FEATURE)/devcontainer-feature.json),$(wildcard src/*/devcontainer-feature.json))

help:
	@echo "Version bumping for devcontainer features"
	@echo ""
	@echo "  make bump-patch [FEATURE=kots]     Bump patch version for one or all features"
	@echo "  make bump-minor [FEATURE=kots]     Bump minor version for one or all features"
	@echo "  make bump-major [FEATURE=kots]     Bump major version for one or all features"
	@echo ""
	@echo "Without FEATURE=, bumps all src/*/devcontainer-feature.json files."

bump-patch:
	@for f in $(_FEATURE_JSONS); do \
		current=$$(jq -r '.version' "$$f"); \
		major=$$(echo "$$current" | cut -d. -f1); \
		minor=$$(echo "$$current" | cut -d. -f2); \
		patch=$$(echo "$$current" | cut -d. -f3); \
		new="$$major.$$minor.$$((patch + 1))"; \
		jq --arg v "$$new" '.version = $$v' "$$f" > "$$f.tmp" && mv "$$f.tmp" "$$f"; \
		echo "$$f: $$current -> $$new"; \
	done
	@echo "Run 'git diff' to review, then commit."

bump-minor:
	@for f in $(_FEATURE_JSONS); do \
		current=$$(jq -r '.version' "$$f"); \
		major=$$(echo "$$current" | cut -d. -f1); \
		minor=$$(echo "$$current" | cut -d. -f2); \
		new="$$major.$$((minor + 1)).0"; \
		jq --arg v "$$new" '.version = $$v' "$$f" > "$$f.tmp" && mv "$$f.tmp" "$$f"; \
		echo "$$f: $$current -> $$new"; \
	done
	@echo "Run 'git diff' to review, then commit."

bump-major:
	@for f in $(_FEATURE_JSONS); do \
		current=$$(jq -r '.version' "$$f"); \
		major=$$(echo "$$current" | cut -d. -f1); \
		new="$$((major + 1)).0.0"; \
		jq --arg v "$$new" '.version = $$v' "$$f" > "$$f.tmp" && mv "$$f.tmp" "$$f"; \
		echo "$$f: $$current -> $$new"; \
	done
	@echo "Run 'git diff' to review, then commit."
