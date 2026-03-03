import 'package:flutter/material.dart';

enum AppLang { en, de, fr, es }

class L10n {
  static const supportedLocales = [
    Locale('en'),
    Locale('de'),
    Locale('fr'),
    Locale('es'),
  ];

  static AppLang langFromLocale(Locale locale) {
    switch (locale.languageCode) {
      case 'de':
        return AppLang.de;
      case 'fr':
        return AppLang.fr;
      case 'es':
        return AppLang.es;
      default:
        return AppLang.en;
    }
  }

  static Locale localeFromLang(AppLang lang) {
    switch (lang) {
      case AppLang.de:
        return const Locale('de');
      case AppLang.fr:
        return const Locale('fr');
      case AppLang.es:
        return const Locale('es');
      case AppLang.en:
        return const Locale('en');
    }
  }

  // Translation keys
  static const _t = <String, Map<AppLang, String>>{
    // App / menu
    'app_title': {
      AppLang.en: 'Anesthesia Volume Manager',
      AppLang.de: 'Volumenmanager Anästhesie',
      AppLang.fr: 'Gestion des volumes (Anesthésie)',
      AppLang.es: 'Gestión de volumen (Anestesia)',
    },
    'menu_language': {
      AppLang.en: 'Language',
      AppLang.de: 'Sprache',
      AppLang.fr: 'Langue',
      AppLang.es: 'Idioma',
    },

    // Tabs
    'tab_case': {
      AppLang.en: 'Case',
      AppLang.de: 'Fall',
      AppLang.fr: 'Cas',
      AppLang.es: 'Caso',
    },
    'tab_volume': {
      AppLang.en: 'Volume',
      AppLang.de: 'Volumen',
      AppLang.fr: 'Volume',
      AppLang.es: 'Volumen',
    },
    'tab_blood': {
      AppLang.en: 'Blood',
      AppLang.de: 'Blut',
      AppLang.fr: 'Sang',
      AppLang.es: 'Sangre',
    },

    // Case setup
    'case_setup_title': {
      AppLang.en: 'Case setup',
      AppLang.de: 'Fall einrichten',
      AppLang.fr: 'Configuration du cas',
      AppLang.es: 'Configurar caso',
    },
    'create_new_case': {
      AppLang.en: 'Create new case',
      AppLang.de: 'Neuen Fall erstellen',
      AppLang.fr: 'Créer un nouveau cas',
      AppLang.es: 'Crear nuevo caso',
    },
    'start_case': {
      AppLang.en: 'Start case',
      AppLang.de: 'Fall starten',
      AppLang.fr: 'Démarrer le cas',
      AppLang.es: 'Iniciar caso',
    },
    'no_active_case': {
      AppLang.en: 'No active case. Create a case first.',
      AppLang.de: 'Kein aktiver Fall. Bitte zuerst einen Fall erstellen.',
      AppLang.fr: 'Aucun cas actif. Créez d’abord un cas.',
      AppLang.es: 'No hay caso activo. Cree un caso primero.',
    },

    // Fields
    'weight': {
      AppLang.en: 'Weight',
      AppLang.de: 'Gewicht',
      AppLang.fr: 'Poids',
      AppLang.es: 'Peso',
    },
    'height': {
      AppLang.en: 'Height',
      AppLang.de: 'Grösse',
      AppLang.fr: 'Taille',
      AppLang.es: 'Altura',
    },
    'sex': {
      AppLang.en: 'Sex',
      AppLang.de: 'Geschlecht',
      AppLang.fr: 'Sexe',
      AppLang.es: 'Sexo',
    },
    'female': {
      AppLang.en: 'Female',
      AppLang.de: 'Weiblich',
      AppLang.fr: 'Femme',
      AppLang.es: 'Mujer',
    },
    'male': {
      AppLang.en: 'Male',
      AppLang.de: 'Männlich',
      AppLang.fr: 'Homme',
      AppLang.es: 'Hombre',
    },

    // Settings
    'settings': {
      AppLang.en: 'Settings',
      AppLang.de: 'Einstellungen',
      AppLang.fr: 'Paramètres',
      AppLang.es: 'Ajustes',
    },
    'maintenance_mode': {
      AppLang.en: 'Maintenance mode',
      AppLang.de: 'Grundbedarf-Modus',
      AppLang.fr: 'Mode entretien',
      AppLang.es: 'Modo mantenimiento',
    },
    'maintenance_custom': {
      AppLang.en: 'Custom maintenance',
      AppLang.de: 'Grundbedarf (frei)',
      AppLang.fr: 'Entretien (personnalisé)',
      AppLang.es: 'Mantenimiento (personalizado)',
    },
    'surgical_need': {
      AppLang.en: 'Surgical need (mL/kg/h)',
      AppLang.de: 'OP-Bedarf (ml/kg/h)',
      AppLang.fr: 'Besoin chirurgical (mL/kg/h)',
      AppLang.es: 'Necesidad quirúrgica (mL/kg/h)',
    },
    'blood_replacement_mode': {
      AppLang.en: 'Blood loss replacement mode',
      AppLang.de: 'Blutverlust-Ersatz Modus',
      AppLang.fr: 'Mode compensation pertes sanguines',
      AppLang.es: 'Modo reposición pérdida sanguínea',
    },
    'diuresis_mode': {
      AppLang.en: 'Diuresis replacement mode',
      AppLang.de: 'Diurese-Ersatz Modus',
      AppLang.fr: 'Mode compensation diurèse',
      AppLang.es: 'Modo reposición diuresis',
    },

    // Baseline
    'baseline_at_start': {
      AppLang.en: 'Baseline at start',
      AppLang.de: 'Startwerte',
      AppLang.fr: 'Valeurs de départ',
      AppLang.es: 'Valores iniciales',
    },
    'urine_foley_start': {
      AppLang.en: 'Urine in Foley catheter at start',
      AppLang.de: 'Urin im DK bei Start',
      AppLang.fr: 'Urines dans la sonde au départ',
      AppLang.es: 'Orina en sonda al inicio',
    },
    'blood_loss_start': {
      AppLang.en: 'Blood loss at start',
      AppLang.de: 'Blutverlust bei Start',
      AppLang.fr: 'Pertes sanguines au départ',
      AppLang.es: 'Pérdida sanguínea al inicio',
    },
    'drains_start': {
      AppLang.en: 'Drains at start',
      AppLang.de: 'Drainagen bei Start',
      AppLang.fr: 'Drains au départ',
      AppLang.es: 'Drenajes al inicio',
    },
    'save_baseline': {
      AppLang.en: 'Save baseline',
      AppLang.de: 'Startwerte speichern',
      AppLang.fr: 'Enregistrer',
      AppLang.es: 'Guardar',
    },
    'cancel': {
      AppLang.en: 'Cancel',
      AppLang.de: 'Abbrechen',
      AppLang.fr: 'Annuler',
      AppLang.es: 'Cancelar',
    },

    // Volume screen
    'volume_title': {
      AppLang.en: 'Volume',
      AppLang.de: 'Volumen',
      AppLang.fr: 'Volume',
      AppLang.es: 'Volumen',
    },
    'target_total': {
      AppLang.en: 'Target total',
      AppLang.de: 'Soll gesamt',
      AppLang.fr: 'Cible totale',
      AppLang.es: 'Objetivo total',
    },
    'actual_intake': {
      AppLang.en: 'Actual intake',
      AppLang.de: 'Ist Einfuhr',
      AppLang.fr: 'Entrée réelle',
      AppLang.es: 'Entrada real',
    },
    'delta_actual_minus_target': {
      AppLang.en: 'Delta (Actual - Target)',
      AppLang.de: 'Differenz (Ist - Soll)',
      AppLang.fr: 'Delta (Réel - Cible)',
      AppLang.es: 'Delta (Real - Objetivo)',
    },
    'intake': {
      AppLang.en: 'Intake',
      AppLang.de: 'Einfuhr',
      AppLang.fr: 'Entrée',
      AppLang.es: 'Entrada',
    },
    'output': {
      AppLang.en: 'Output',
      AppLang.de: 'Ausfuhr',
      AppLang.fr: 'Sortie',
      AppLang.es: 'Salida',
    },
    'blood_loss': {
      AppLang.en: 'Blood loss',
      AppLang.de: 'Blutverlust',
      AppLang.fr: 'Pertes sanguines',
      AppLang.es: 'Pérdida sanguínea',
    },
    'category': {
      AppLang.en: 'Category',
      AppLang.de: 'Kategorie',
      AppLang.fr: 'Catégorie',
      AppLang.es: 'Categoría',
    },
    'method': {
      AppLang.en: 'Method',
      AppLang.de: 'Methode',
      AppLang.fr: 'Méthode',
      AppLang.es: 'Método',
    },
    'custom': {
      AppLang.en: 'Custom',
      AppLang.de: 'Frei',
      AppLang.fr: 'Personnalisé',
      AppLang.es: 'Personalizado',
    },
    'add': {
      AppLang.en: 'Add',
      AppLang.de: 'Hinzufügen',
      AppLang.fr: 'Ajouter',
      AppLang.es: 'Agregar',
    },
    'cumulative_balance': {
      AppLang.en: 'Cumulative balance',
      AppLang.de: 'Kumulativer Verlauf',
      AppLang.fr: 'Bilan cumulatif',
      AppLang.es: 'Balance acumulado',
    },

    // Blood screen
    'blood_title': {
      AppLang.en: 'Blood',
      AppLang.de: 'Blut',
      AppLang.fr: 'Sang',
      AppLang.es: 'Sangre',
    },
    'ebv_title': {
      AppLang.en: 'Estimated blood volume (EBV)',
      AppLang.de: 'Geschätztes Blutvolumen (EBV)',
      AppLang.fr: 'Volume sanguin estimé (EBV)',
      AppLang.es: 'Volumen sanguíneo estimado (EBV)',
    },
    'abl_title': {
      AppLang.en: 'Allowable blood loss (ABL)',
      AppLang.de: 'Erlaubter Blutverlust (ABL)',
      AppLang.fr: 'Pertes sanguines admissibles (ABL)',
      AppLang.es: 'Pérdida sanguínea permisible (ABL)',
    },
    'hb_start': {
      AppLang.en: 'Hb start',
      AppLang.de: 'Hb Start',
      AppLang.fr: 'Hb départ',
      AppLang.es: 'Hb inicial',
    },
    'hb_target': {
      AppLang.en: 'Hb target',
      AppLang.de: 'Hb Ziel',
      AppLang.fr: 'Hb cible',
      AppLang.es: 'Hb objetivo',
    },
    'quick_percent_ebv': {
      AppLang.en: 'Quick % EBV',
      AppLang.de: 'Schnell % EBV',
      AppLang.fr: 'Rapide % EBV',
      AppLang.es: 'Rápido % EBV',
    },

    // Lock screen
    'lock_mode': {
      AppLang.en: 'Lock mode',
      AppLang.de: 'Sperrmodus',
      AppLang.fr: 'Mode verrouillé',
      AppLang.es: 'Modo bloqueado',
    },
    'quick_intake_add': {
      AppLang.en: 'Quick intake add',
      AppLang.de: 'Schnell Einfuhr',
      AppLang.fr: 'Ajout rapide entrée',
      AppLang.es: 'Añadir rápido entrada',
    },
  };

  static String tr(BuildContext context, String key, AppLang lang) {
    final entry = _t[key];
    if (entry == null) return key;
    return entry[lang] ?? entry[AppLang.en] ?? key;
  }
}