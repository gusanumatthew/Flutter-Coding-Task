auto_generate:
	dart run build_runner build --delete-conflicting-outputs

flutter_gen:
	flutter gen-l10n --arb-dir="lib/l10n/arb"

