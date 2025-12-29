///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsTr = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final TranslationsCommonTr common = TranslationsCommonTr.internal(_root);
	late final TranslationsErrorsTr errors = TranslationsErrorsTr.internal(_root);
}

// Path: common
class TranslationsCommonTr {
	TranslationsCommonTr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// tr: 'Hata oluştu'
	String get error => 'Hata oluştu';

	/// tr: 'Başarılı'
	String get success => 'Başarılı';

	/// tr: 'Boby AI Movie App'
	String get appTitle => 'Boby AI Movie App';
}

// Path: errors
class TranslationsErrorsTr {
	TranslationsErrorsTr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsErrorsTextFieldsTr textFields = TranslationsErrorsTextFieldsTr.internal(_root);
}

// Path: errors.textFields
class TranslationsErrorsTextFieldsTr {
	TranslationsErrorsTextFieldsTr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// tr: 'Bu alan zorunludur'
	String get required => 'Bu alan zorunludur';

	/// tr: 'Geçerli bir email giriniz'
	String get email => 'Geçerli bir email giriniz';

	/// tr: 'Şifreler uyuşmuyor'
	String get passwordMismatch => 'Şifreler uyuşmuyor';

	/// tr: 'En az $minLength karakter olmalı'
	String minLength({required Object minLength}) => 'En az ${minLength} karakter olmalı';

	/// tr: 'En fazla $maxLength karakter olmalı'
	String maxLength({required Object maxLength}) => 'En fazla ${maxLength} karakter olmalı';
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.error' => 'Hata oluştu',
			'common.success' => 'Başarılı',
			'common.appTitle' => 'Boby AI Movie App',
			'errors.textFields.required' => 'Bu alan zorunludur',
			'errors.textFields.email' => 'Geçerli bir email giriniz',
			'errors.textFields.passwordMismatch' => 'Şifreler uyuşmuyor',
			'errors.textFields.minLength' => ({required Object minLength}) => 'En az ${minLength} karakter olmalı',
			'errors.textFields.maxLength' => ({required Object maxLength}) => 'En fazla ${maxLength} karakter olmalı',
			_ => null,
		};
	}
}
