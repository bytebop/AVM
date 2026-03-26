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

  static const _t = <String, Map<AppLang, String>>{
    // App / menu
    'app_title': {
      AppLang.en: 'Anaesthesia Volume Manager',
      AppLang.de: 'Anaesthesia Volume Manager',
      AppLang.fr: 'Anaesthesia Volume Manager',
      AppLang.es: 'Anaesthesia Volume Manager',
    },
    'menu_language': {
      AppLang.en: 'Language',
      AppLang.de: 'Sprache',
      AppLang.fr: 'Langue',
      AppLang.es: 'Idioma',
    },
    'app_info_dialog_title': {
      AppLang.en: 'About this app',
      AppLang.de: 'Ueber diese App',
      AppLang.fr: 'A propos de cette application',
      AppLang.es: 'Sobre esta aplicacion',
    },
    'app_info_about_heading': {
      AppLang.en: 'About this app',
      AppLang.de: 'Ueber diese App',
      AppLang.fr: 'A propos de cette application',
      AppLang.es: 'Sobre esta aplicacion',
    },
    'app_info_about_body': {
      AppLang.en:
          'This application supports intraoperative fluid balance management. It allows structured recording of fluid intake (for example crystalloids, colloids and blood products), output (for example urine and drains) and blood loss, and displays target, actual and delta values in a clear overview. In addition, time-based trends and summaries can be shown to support clinical orientation.',
      AppLang.de:
          'Diese Anwendung dient der Unterstuetzung bei der intraoperativen Fluessigkeitsbilanzierung. Sie ermoeglicht die strukturierte Erfassung von Fluessigkeitszufuhr (z. B. Kristalloide, Kolloide, Blutprodukte), Ausfuhr (z. B. Urin, Drainagen) sowie Blutverlust und stellt daraus uebersichtlich Ziel-, Ist- und Differenzwerte dar. Ergaenzend koennen zeitbasierte Verlaeufe und Uebersichten zur besseren klinischen Orientierung angezeigt werden.',
      AppLang.fr:
          'Cette application aide a la gestion peroperatoire du bilan hydrique. Elle permet la saisie structuree des apports hydriques (par exemple cristalloides, colloides et produits sanguins), des pertes (par exemple urines et drainages) ainsi que des pertes sanguines, et affiche de maniere claire les valeurs cibles, reelles et les ecarts. En complement, des courbes et apercus bases sur le temps peuvent etre affiches pour faciliter l orientation clinique.',
      AppLang.es:
          'Esta aplicacion sirve de apoyo para el balance hidrico intraoperatorio. Permite el registro estructurado de la entrada de liquidos (por ejemplo cristaloides, coloides y productos sanguineos), de la salida (por ejemplo orina y drenajes) y de la perdida sanguinea, y muestra de forma clara los valores objetivo, reales y la diferencia. Ademas, pueden mostrarse tendencias y resumenes basados en el tiempo para mejorar la orientacion clinica.',
    },
    'app_info_disclaimer_heading': {
      AppLang.en: 'Important notice / disclaimer',
      AppLang.de: 'Wichtiger Hinweis / Haftungsausschluss',
      AppLang.fr: 'Avis important / clause de non-responsabilite',
      AppLang.es: 'Aviso importante / exencion de responsabilidad',
    },
    'app_info_disclaimer_body': {
      AppLang.en:
          'This app is intended solely as a supporting tool and does not replace clinical assessment, medical judgment or established guidelines. All calculated values and visualizations are for orientation only and may be incomplete or incorrect.\n\nResponsibility for diagnosis, therapy and all clinical decisions always remains with the treating medical professional. Use of the app is at your own responsibility.\n\nThe developer accepts no liability for direct or indirect damages resulting from use of the app.',
      AppLang.de:
          'Diese App ist ausschliesslich als unterstuetzendes Hilfsmittel gedacht und ersetzt keine klinische Beurteilung, keine aerztliche Entscheidung und keine etablierten Leitlinien. Alle berechneten Werte und Darstellungen dienen lediglich der Orientierung und koennen unvollstaendig oder fehlerhaft sein.\n\nDie Verantwortung fuer Diagnostik, Therapie und saemtliche klinischen Entscheidungen liegt jederzeit bei der behandelnden medizinischen Fachperson. Die Nutzung der App erfolgt auf eigene Verantwortung.\n\nDer Entwickler uebernimmt keine Haftung fuer direkte oder indirekte Schaeden, die aus der Nutzung der App entstehen.',
      AppLang.fr:
          'Cette application est uniquement un outil d aide et ne remplace ni l evaluation clinique, ni la decision medicale, ni les recommandations etablies. Toutes les valeurs calculees et les representations servent uniquement d orientation et peuvent etre incompletes ou erronees.\n\nLa responsabilite du diagnostic, du traitement et de toutes les decisions cliniques incombe a tout moment au professionnel de sante en charge. L utilisation de l application se fait sous votre propre responsabilite.\n\nLe developpeur decline toute responsabilite pour les dommages directs ou indirects resultant de l utilisation de l application.',
      AppLang.es:
          'Esta aplicacion esta pensada exclusivamente como herramienta de apoyo y no sustituye la valoracion clinica, la decision medica ni las guias establecidas. Todos los valores calculados y las visualizaciones son solo orientativos y pueden ser incompletos o incorrectos.\n\nLa responsabilidad del diagnostico, del tratamiento y de todas las decisiones clinicas recae en todo momento en el profesional sanitario responsable. El uso de la aplicacion es bajo la propia responsabilidad del usuario.\n\nEl desarrollador no asume ninguna responsabilidad por danos directos o indirectos derivados del uso de la aplicacion.',
    },
    'app_info_not_medical_heading': {
      AppLang.en: 'Not a medical device',
      AppLang.de: 'Kein Medizinprodukt',
      AppLang.fr: 'Pas un dispositif medical',
      AppLang.es: 'No es un producto sanitario',
    },
    'app_info_not_medical_body': {
      AppLang.en:
          'This application is not classified as a medical device under applicable regulatory requirements (for example the EU Medical Device Regulation, MDR) and is not intended for the diagnosis, monitoring or treatment of patients. It must not be used as the sole basis for medical decisions.',
      AppLang.de:
          'Diese Anwendung ist nicht als Medizinprodukt im Sinne geltender regulatorischer Vorgaben (z. B. EU-Medizinprodukteverordnung, MDR) klassifiziert und ist nicht zur Diagnose, Ueberwachung oder Behandlung von Patienten bestimmt. Sie darf nicht als alleinige Grundlage fuer medizinische Entscheidungen verwendet werden.',
      AppLang.fr:
          'Cette application n est pas classee comme dispositif medical au sens des exigences reglementaires applicables (par exemple le reglement europeen relatif aux dispositifs medicaux, MDR) et n est pas destinee au diagnostic, a la surveillance ou au traitement des patients. Elle ne doit pas etre utilisee comme seule base pour des decisions medicales.',
      AppLang.es:
          'Esta aplicacion no esta clasificada como producto sanitario segun la normativa regulatoria aplicable (por ejemplo el Reglamento europeo de productos sanitarios, MDR) y no esta destinada al diagnostico, la monitorizacion ni al tratamiento de pacientes. No debe utilizarse como unica base para tomar decisiones medicas.',
    },
    'app_info_privacy_heading': {
      AppLang.en: 'Privacy',
      AppLang.de: 'Datenschutz',
      AppLang.fr: 'Protection des donnees',
      AppLang.es: 'Proteccion de datos',
    },
    'app_info_privacy_body': {
      AppLang.en:
          'This application stores data locally on the device only, unless configured otherwise. No automatic transfer of personal data to third parties takes place.\n\nNo personal patient data are collected. Only general parameters such as body weight and height are used for calculation and serve solely the functional use of the app.',
      AppLang.de:
          'Diese Anwendung speichert Daten ausschliesslich lokal auf dem Geraet, sofern nicht anders konfiguriert. Es erfolgt keine automatische Uebertragung personenbezogener Daten an Dritte.\n\nEs werden keine personenbezogenen Patientendaten erfasst. Lediglich allgemeine Parameter wie Koerpergewicht und Koerpergroesse werden zur Berechnung verwendet und dienen ausschliesslich der funktionalen Nutzung der App.',
      AppLang.fr:
          'Cette application stocke les donnees uniquement localement sur l appareil, sauf configuration contraire. Aucune transmission automatique de donnees personnelles a des tiers n est effectuee.\n\nAucune donnee patient nominative n est collectee. Seuls des parametres generaux tels que le poids et la taille sont utilises pour les calculs et servent uniquement a l usage fonctionnel de l application.',
      AppLang.es:
          'Esta aplicacion almacena los datos exclusivamente de forma local en el dispositivo, salvo que se configure de otro modo. No se realiza ninguna transferencia automatica de datos personales a terceros.\n\nNo se recogen datos personales del paciente. Solo se utilizan parametros generales como el peso corporal y la talla para los calculos y exclusivamente para el uso funcional de la aplicacion.',
    },
    'app_info_feedback_heading': {
      AppLang.en: 'Feedback',
      AppLang.de: 'Feedback',
      AppLang.fr: 'Feedback',
      AppLang.es: 'Feedback',
    },
    'app_info_feedback_body': {
      AppLang.en:
          'For feedback, bug reports or suggestions for improvement, please contact:\nxxx@xxx.com',
      AppLang.de:
          'Fuer Rueckmeldungen, Fehlerberichte oder Verbesserungsvorschlaege wenden Sie sich bitte an:\nxxx@xxx.com',
      AppLang.fr:
          'Pour vos retours, signalements d erreurs ou suggestions d amelioration, veuillez contacter :\nxxx@xxx.com',
      AppLang.es:
          'Para comentarios, avisos de errores o sugerencias de mejora, ponte en contacto con:\nxxx@xxx.com',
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
    'patient_data': {
      AppLang.en: 'Patient data',
      AppLang.de: 'Patientendaten',
      AppLang.fr: 'Donnees patient',
      AppLang.es: 'Datos del paciente',
    },
    'create_new_case': {
      AppLang.en: 'Create new case',
      AppLang.de: 'Neuen Fall erstellen',
      AppLang.fr: 'Creer un nouveau cas',
      AppLang.es: 'Crear nuevo caso',
    },
    'start_case': {
      AppLang.en: 'Start case',
      AppLang.de: 'Fall starten',
      AppLang.fr: 'Demarrer le cas',
      AppLang.es: 'Iniciar caso',
    },
    'no_active_case': {
      AppLang.en: 'No active case. Create a case first.',
      AppLang.de: 'Kein aktiver Fall. Bitte zuerst einen Fall erstellen.',
      AppLang.fr: 'Aucun cas actif. Creez dabord un cas.',
      AppLang.es: 'No hay caso activo. Cree un caso primero.',
    },
    'reset_all': {
      AppLang.en: 'Reset all',
      AppLang.de: 'Alles zuruecksetzen',
      AppLang.fr: 'Tout reinitialiser',
      AppLang.es: 'Restablecer todo',
    },
    'save_protocol': {
      AppLang.en: 'Save',
      AppLang.de: 'Speichern',
      AppLang.fr: 'Enregistrer',
      AppLang.es: 'Guardar',
    },
    'load_protocol': {
      AppLang.en: 'Load',
      AppLang.de: 'Load',
      AppLang.fr: 'Load',
      AppLang.es: 'Load',
    },
    'reset_all_title': {
      AppLang.en: 'Reset all data?',
      AppLang.de: 'Alle Daten loeschen?',
      AppLang.fr: 'Supprimer toutes les donnees?',
      AppLang.es: 'Borrar todos los datos?',
    },
    'reset_all_message': {
      AppLang.en:
          'This deletes all case settings and all recorded measurements.',
      AppLang.de:
          'Dadurch werden alle Fall-Einstellungen und Messungen geloescht.',
      AppLang.fr:
          'Cela supprime tous les reglages du cas et toutes les mesures.',
      AppLang.es:
          'Esto elimina toda la configuracion del caso y todas las mediciones.',
    },
    'confirm': {
      AppLang.en: 'Confirm',
      AppLang.de: 'Bestaetigen',
      AppLang.fr: 'Confirmer',
      AppLang.es: 'Confirmar',
    },
    'saved_to': {
      AppLang.en: 'Saved to',
      AppLang.de: 'Gespeichert unter',
      AppLang.fr: 'Enregistre dans',
      AppLang.es: 'Guardado en',
    },
    'save_failed': {
      AppLang.en: 'Save failed',
      AppLang.de: 'Speichern fehlgeschlagen',
      AppLang.fr: 'Echec de lenregistrement',
      AppLang.es: 'Error al guardar',
    },
    'select_saved_protocol': {
      AppLang.en: 'Select saved protocol',
      AppLang.de: 'Gespeichertes Protokoll waehlen',
      AppLang.fr: 'Selectionner un protocole enregistre',
      AppLang.es: 'Seleccionar protocolo guardado',
    },
    'load_protocol_title': {
      AppLang.en: 'Load saved protocol?',
      AppLang.de: 'Gespeichertes Protokoll laden?',
      AppLang.fr: 'Charger le protocole enregistre?',
      AppLang.es: 'Cargar protocolo guardado?',
    },
    'load_protocol_message': {
      AppLang.en:
          'Loading replaces the current case data and all recorded measurements.',
      AppLang.de:
          'Beim Laden werden die aktuellen Falldaten und alle Messungen ersetzt.',
      AppLang.fr:
          'Le chargement remplace les donnees du cas actuel et toutes les mesures.',
      AppLang.es:
          'La carga reemplaza los datos del caso actual y todas las mediciones.',
    },
    'no_saved_protocols': {
      AppLang.en: 'No saved protocols found',
      AppLang.de: 'Keine gespeicherten Protokolle gefunden',
      AppLang.fr: 'Aucun protocole enregistre trouve',
      AppLang.es: 'No se encontraron protocolos guardados',
    },
    'loaded_from': {
      AppLang.en: 'Loaded from',
      AppLang.de: 'Geladen aus',
      AppLang.fr: 'Charge depuis',
      AppLang.es: 'Cargado desde',
    },
    'load_failed': {
      AppLang.en: 'Load failed',
      AppLang.de: 'Laden fehlgeschlagen',
      AppLang.fr: 'Chargement echoue',
      AppLang.es: 'Error al cargar',
    },
    'browser_storage': {
      AppLang.en: 'Browser storage',
      AppLang.de: 'Browserspeicher',
      AppLang.fr: 'Stockage du navigateur',
      AppLang.es: 'Almacenamiento del navegador',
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
      AppLang.de: 'Groesse',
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
      AppLang.de: 'Maennlich',
      AppLang.fr: 'Homme',
      AppLang.es: 'Hombre',
    },

    // Settings
    'settings': {
      AppLang.en: 'Settings',
      AppLang.de: 'Einstellungen',
      AppLang.fr: 'Parametres',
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
      AppLang.fr: 'Entretien (personnalise)',
      AppLang.es: 'Mantenimiento (personalizado)',
    },
    'surgical_need': {
      AppLang.en: 'Surgical need (mL/kg/h)',
      AppLang.de: 'OP-Bedarf (mL/kg/h)',
      AppLang.fr: 'Besoin chirurgical (mL/kg/h)',
      AppLang.es: 'Necesidad quirurgica (mL/kg/h)',
    },
    'blood_replacement_mode': {
      AppLang.en: 'Blood loss replacement mode',
      AppLang.de: 'Blutverlust-Ersatz Modus',
      AppLang.fr: 'Mode compensation pertes sanguines',
      AppLang.es: 'Modo reposicion perdida sanguinea',
    },
    'diuresis_mode': {
      AppLang.en: 'Diuresis replacement mode',
      AppLang.de: 'Diurese-Ersatz Modus',
      AppLang.fr: 'Mode compensation diurese',
      AppLang.es: 'Modo reposicion diuresis',
    },
    'auto_calculations': {
      AppLang.en: 'Auto calculations',
      AppLang.de: 'Automatische Berechnungen',
      AppLang.fr: 'Calculs automatiques',
      AppLang.es: 'Calculos automaticos',
    },
    'auto_ibw': {
      AppLang.en: 'IBW',
      AppLang.de: 'IBW',
      AppLang.fr: 'IBW',
      AppLang.es: 'IBW',
    },
    'auto_calc_weight': {
      AppLang.en: 'Calculation weight',
      AppLang.de: 'Berechnungsgewicht',
      AppLang.fr: 'Poids de calcul',
      AppLang.es: 'Peso de calculo',
    },
    'auto_maintenance': {
      AppLang.en: 'Maintenance',
      AppLang.de: 'Erhaltungsbedarf',
      AppLang.fr: 'Entretien',
      AppLang.es: 'Mantenimiento',
    },
    'auto_ebv': {
      AppLang.en: 'EBV',
      AppLang.de: 'EBV',
      AppLang.fr: 'EBV',
      AppLang.es: 'EBV',
    },
    'case_start': {
      AppLang.en: 'Case start',
      AppLang.de: 'Fallstart',
      AppLang.fr: 'Debut du cas',
      AppLang.es: 'Inicio del caso',
    },
    'maintenance_current': {
      AppLang.en: 'Current maintenance',
      AppLang.de: 'Aktueller Erhaltungsbedarf',
      AppLang.fr: 'Entretien actuel',
      AppLang.es: 'Mantenimiento actual',
    },
    'surgical_need_mode': {
      AppLang.en: 'Surgical need',
      AppLang.de: 'Chirurgischer Bedarf',
      AppLang.fr: 'Besoin chirurgical',
      AppLang.es: 'Necesidad quirurgica',
    },
    'standard_2_mlkg': {
      AppLang.en: 'Standard (2.0 mL/kg/h)',
      AppLang.de: 'Standard (2.0 mL/kg/h)',
      AppLang.fr: 'Standard (2.0 mL/kg/h)',
      AppLang.es: 'Estandar (2.0 mL/kg/h)',
    },
    'custom_value': {
      AppLang.en: 'Custom value',
      AppLang.de: 'Benutzerwert',
      AppLang.fr: 'Valeur personnalisee',
      AppLang.es: 'Valor personalizado',
    },
    'blood_replacement': {
      AppLang.en: 'Blood loss replacement',
      AppLang.de: 'Blutverlust-Ersatz',
      AppLang.fr: 'Remplacement pertes sanguines',
      AppLang.es: 'Reposicion de perdida sanguinea',
    },
    'diuresis_replacement': {
      AppLang.en: 'Diuresis replacement',
      AppLang.de: 'Diurese-Ersatz',
      AppLang.fr: 'Remplacement diurese',
      AppLang.es: 'Reposicion de diuresis',
    },
    'none_ratio': {
      AppLang.en: 'None (0:1)',
      AppLang.de: 'Kein Ersatz (0:1)',
      AppLang.fr: 'Aucun (0:1)',
      AppLang.es: 'Ninguno (0:1)',
    },
    'drain_name': {
      AppLang.en: 'Drain name',
      AppLang.de: 'Drain Name',
      AppLang.fr: 'Nom du drain',
      AppLang.es: 'Nombre de drenaje',
    },
    'add_drain': {
      AppLang.en: 'Add drain',
      AppLang.de: 'Drain hinzufuegen',
      AppLang.fr: 'Ajouter drain',
      AppLang.es: 'Agregar drenaje',
    },
    'calc_mode_actual': {
      AppLang.en: 'Actual',
      AppLang.de: 'Aktuell',
      AppLang.fr: 'Actuel',
      AppLang.es: 'Actual',
    },
    'calc_mode_ideal': {
      AppLang.en: 'Ideal',
      AppLang.de: 'Ideal',
      AppLang.fr: 'Ideal',
      AppLang.es: 'Ideal',
    },
    'calc_mode_adjusted': {
      AppLang.en: 'Adjusted',
      AppLang.de: 'Korrigiert',
      AppLang.fr: 'Ajuste',
      AppLang.es: 'Ajustado',
    },

    // Baseline
    'baseline_at_start': {
      AppLang.en: 'Baseline at start',
      AppLang.de: 'Startwerte',
      AppLang.fr: 'Valeurs de depart',
      AppLang.es: 'Valores iniciales',
    },
    'urine_foley_start': {
      AppLang.en: 'Urine in Foley catheter at start',
      AppLang.de: 'Urin im DK bei Start',
      AppLang.fr: 'Urines dans la sonde au depart',
      AppLang.es: 'Orina en sonda al inicio',
    },
    'blood_loss_start': {
      AppLang.en: 'Blood loss at start',
      AppLang.de: 'Blutverlust bei Start',
      AppLang.fr: 'Pertes sanguines au depart',
      AppLang.es: 'Perdida sanguinea al inicio',
    },
    'drains_start': {
      AppLang.en: 'Drains at start',
      AppLang.de: 'Drainagen bei Start',
      AppLang.fr: 'Drains au depart',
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
    'close': {
      AppLang.en: 'Close',
      AppLang.de: 'Schliessen',
      AppLang.fr: 'Fermer',
      AppLang.es: 'Cerrar',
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
      AppLang.fr: 'Entree reelle',
      AppLang.es: 'Entrada real',
    },
    'delta_actual_minus_target': {
      AppLang.en: 'Delta (Actual - Target)',
      AppLang.de: 'Differenz (Ist - Soll)',
      AppLang.fr: 'Delta (Reel - Cible)',
      AppLang.es: 'Delta (Real - Objetivo)',
    },
    'intake': {
      AppLang.en: 'Intake',
      AppLang.de: 'Einfuhr',
      AppLang.fr: 'Entree',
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
      AppLang.es: 'Perdida sanguinea',
    },
    'category': {
      AppLang.en: 'Category',
      AppLang.de: 'Kategorie',
      AppLang.fr: 'Categorie',
      AppLang.es: 'Categoria',
    },
    'method': {
      AppLang.en: 'Method',
      AppLang.de: 'Methode',
      AppLang.fr: 'Methode',
      AppLang.es: 'Metodo',
    },
    'custom': {
      AppLang.en: 'Custom',
      AppLang.de: 'Frei',
      AppLang.fr: 'Personnalise',
      AppLang.es: 'Personalizado',
    },
    'add': {
      AppLang.en: 'Add',
      AppLang.de: 'Hinzufuegen',
      AppLang.fr: 'Ajouter',
      AppLang.es: 'Agregar',
    },
    'cumulative_balance': {
      AppLang.en: 'Cumulative balance',
      AppLang.de: 'Kumulativer Verlauf',
      AppLang.fr: 'Bilan cumulatif',
      AppLang.es: 'Balance acumulado',
    },
    'volume_subtab_overview': {
      AppLang.en: 'Overview',
      AppLang.de: 'Uebersicht',
      AppLang.fr: 'Vue d ensemble',
      AppLang.es: 'Resumen',
    },
    'volume_subtab_further_changes': {
      AppLang.en: 'Volume Changes',
      AppLang.de: 'Volumenaenderungen',
      AppLang.fr: 'Modifications de volume',
      AppLang.es: 'Cambios de volumen',
    },
    'elapsed': {
      AppLang.en: 'Elapsed',
      AppLang.de: 'Verstrichen',
      AppLang.fr: 'Ecoule',
      AppLang.es: 'Transcurrido',
    },
    'drains': {
      AppLang.en: 'Drains',
      AppLang.de: 'Drainagen',
      AppLang.fr: 'Drains',
      AppLang.es: 'Drenajes',
    },
    'drain': {
      AppLang.en: 'Drain',
      AppLang.de: 'Drain',
      AppLang.fr: 'Drain',
      AppLang.es: 'Drenaje',
    },
    'start_short': {
      AppLang.en: 'start',
      AppLang.de: 'Start',
      AppLang.fr: 'depart',
      AppLang.es: 'inicio',
    },
    'no_baseline_drains': {
      AppLang.en: 'No baseline drains configured. Add drains in Edit baseline.',
      AppLang.de:
          'Keine Start-Drainagen konfiguriert. Bitte in Startwerte bearbeiten hinzufuegen.',
      AppLang.fr:
          'Aucun drain initial configure. Ajoutez les drains dans Modifier valeurs initiales.',
      AppLang.es:
          'No hay drenajes iniciales configurados. Agreguelos en Editar valores iniciales.',
    },
    'input_positive_whole_ml': {
      AppLang.en: 'Enter a positive whole number (mL).',
      AppLang.de: 'Bitte eine positive ganze Zahl (mL) eingeben.',
      AppLang.fr: 'Entrez un nombre entier positif (mL).',
      AppLang.es: 'Introduzca un numero entero positivo (mL).',
    },
    'hourly_overview': {
      AppLang.en: 'Hourly overview',
      AppLang.de: 'Stuendliche Uebersicht',
      AppLang.fr: 'Vue horaire',
      AppLang.es: 'Resumen por hora',
    },
    'open_full_table': {
      AppLang.en: 'Open full table',
      AppLang.de: 'Ganze Tabelle oeffnen',
      AppLang.fr: 'Ouvrir le tableau complet',
      AppLang.es: 'Abrir tabla completa',
    },
    'hourly_table': {
      AppLang.en: 'Hourly table',
      AppLang.de: 'Stundentabelle',
      AppLang.fr: 'Tableau horaire',
      AppLang.es: 'Tabla por hora',
    },
    'baseline': {
      AppLang.en: 'Baseline',
      AppLang.de: 'Startwert',
      AppLang.fr: 'Valeur initiale',
      AppLang.es: 'Valor inicial',
    },
    'baseline_time': {
      AppLang.en: 'Baseline time',
      AppLang.de: 'Startzeit',
      AppLang.fr: 'Heure initiale',
      AppLang.es: 'Hora inicial',
    },
    'source': {
      AppLang.en: 'Source',
      AppLang.de: 'Quelle',
      AppLang.fr: 'Source',
      AppLang.es: 'Fuente',
    },
    'start_volume': {
      AppLang.en: 'Start volume',
      AppLang.de: 'Startvolumen',
      AppLang.fr: 'Volume initial',
      AppLang.es: 'Volumen inicial',
    },
    'current_volume': {
      AppLang.en: 'Current volume',
      AppLang.de: 'Aktuelles Volumen',
      AppLang.fr: 'Volume actuel',
      AppLang.es: 'Volumen actual',
    },
    'difference': {
      AppLang.en: 'Difference',
      AppLang.de: 'Differenz',
      AppLang.fr: 'Difference',
      AppLang.es: 'Diferencia',
    },
    'foley_catheter_urine': {
      AppLang.en: 'Foley catheter (urine)',
      AppLang.de: 'DK (Urin)',
      AppLang.fr: 'Sonde urinaire (urine)',
      AppLang.es: 'Sonda Foley (orina)',
    },
    'blood_loss_baseline': {
      AppLang.en: 'Blood loss baseline',
      AppLang.de: 'Blutverlust Startwert',
      AppLang.fr: 'Perte sanguine initiale',
      AppLang.es: 'Perdida sanguinea inicial',
    },
    'hour': {
      AppLang.en: 'Hour',
      AppLang.de: 'Stunde',
      AppLang.fr: 'Heure',
      AppLang.es: 'Hora',
    },
    'time_log': {
      AppLang.en: 'Time log',
      AppLang.de: 'Zeitprotokoll',
      AppLang.fr: 'Journal temporel',
      AppLang.es: 'Registro temporal',
    },
    'time': {
      AppLang.en: 'Time',
      AppLang.de: 'Zeit',
      AppLang.fr: 'Heure',
      AppLang.es: 'Hora',
    },
    'type': {
      AppLang.en: 'Type',
      AppLang.de: 'Typ',
      AppLang.fr: 'Type',
      AppLang.es: 'Tipo',
    },
    'amount': {
      AppLang.en: 'Amount',
      AppLang.de: 'Menge',
      AppLang.fr: 'Quantite',
      AppLang.es: 'Cantidad',
    },
    'urine_foley': {
      AppLang.en: 'Urine/Foley',
      AppLang.de: 'Urin/DK',
      AppLang.fr: 'Urine/Sonde',
      AppLang.es: 'Orina/Foley',
    },
    'urine_cum': {
      AppLang.en: 'Urine cum.',
      AppLang.de: 'Urin kum.',
      AppLang.fr: 'Urine cum.',
      AppLang.es: 'Orina acum.',
    },
    'blood_loss_cum': {
      AppLang.en: 'Blood loss cum.',
      AppLang.de: 'Blutverlust kum.',
      AppLang.fr: 'Pertes sanguines cum.',
      AppLang.es: 'Perdida sanguinea acum.',
    },
    'drains_cum': {
      AppLang.en: 'Drains cum.',
      AppLang.de: 'Drainagen kum.',
      AppLang.fr: 'Drains cum.',
      AppLang.es: 'Drenajes acum.',
    },
    'cumulative_short': {
      AppLang.en: 'cum.',
      AppLang.de: 'kum.',
      AppLang.fr: 'cum.',
      AppLang.es: 'acum.',
    },
    'running_total': {
      AppLang.en: 'Running total',
      AppLang.de: 'Laufende Summe',
      AppLang.fr: 'Total cumule',
      AppLang.es: 'Total acumulado',
    },
    'other_output': {
      AppLang.en: 'Other output',
      AppLang.de: 'Andere Ausfuhr',
      AppLang.fr: 'Autre sortie',
      AppLang.es: 'Otra salida',
    },
    'output_cat_gastric': {
      AppLang.en: 'Gastric',
      AppLang.de: 'Gastral',
      AppLang.fr: 'Gastrique',
      AppLang.es: 'Gastrico',
    },
    'output_cat_unspecified': {
      AppLang.en: 'Unspecified',
      AppLang.de: 'Nicht spezifiziert',
      AppLang.fr: 'Non specifie',
      AppLang.es: 'No especificado',
    },
    'blood_method_unspecified': {
      AppLang.en: 'Unspecified',
      AppLang.de: 'Nicht spezifiziert',
      AppLang.fr: 'Non specifie',
      AppLang.es: 'No especificado',
    },
    'blood_method_measured': {
      AppLang.en: 'Measured',
      AppLang.de: 'Gemessen',
      AppLang.fr: 'Mesure',
      AppLang.es: 'Medido',
    },
    'blood_method_estimated': {
      AppLang.en: 'Estimated',
      AppLang.de: 'Geschaetzt',
      AppLang.fr: 'Estime',
      AppLang.es: 'Estimado',
    },
    'intake_cat_crystalloid': {
      AppLang.en: 'Crystalloid',
      AppLang.de: 'Kristalloid',
      AppLang.fr: 'Cristalloide',
      AppLang.es: 'Cristaloide',
    },
    'intake_cat_colloid': {
      AppLang.en: 'Colloid',
      AppLang.de: 'Kolloid',
      AppLang.fr: 'Colloide',
      AppLang.es: 'Coloide',
    },
    'intake_cat_blood_product': {
      AppLang.en: 'Blood product',
      AppLang.de: 'Blutprodukt',
      AppLang.fr: 'Produit sanguin',
      AppLang.es: 'Producto sanguineo',
    },
    'intake_cat_medication': {
      AppLang.en: 'Medication',
      AppLang.de: 'Medikation',
      AppLang.fr: 'Medicament',
      AppLang.es: 'Medicacion',
    },
    'intake_cat_other': {
      AppLang.en: 'Other',
      AppLang.de: 'Andere',
      AppLang.fr: 'Autre',
      AppLang.es: 'Otro',
    },
    'intake_cat_unspecified': {
      AppLang.en: 'Unspecified',
      AppLang.de: 'Nicht spezifiziert',
      AppLang.fr: 'Non specifie',
      AppLang.es: 'No especificado',
    },
    'hourly_change_by_category': {
      AppLang.en: 'Hourly change by category',
      AppLang.de: 'Stuendliche Aenderung nach Kategorie',
      AppLang.fr: 'Variation horaire par categorie',
      AppLang.es: 'Cambio por hora por categoria',
    },
    'previous_hour': {
      AppLang.en: 'Previous hour',
      AppLang.de: 'Vorherige Stunde',
      AppLang.fr: 'Heure precedente',
      AppLang.es: 'Hora anterior',
    },
    'current_hour': {
      AppLang.en: 'Current hour',
      AppLang.de: 'Aktuelle Stunde',
      AppLang.fr: 'Heure actuelle',
      AppLang.es: 'Hora actual',
    },
    'hourly_change_comparison_pending': {
      AppLang.en: 'Comparison table becomes available after 2 recorded hours.',
      AppLang.de:
          'Die Vergleichstabelle ist ab 2 erfassten Stunden verfuegbar.',
      AppLang.fr:
          'Le tableau de comparaison est disponible apres 2 heures enregistrees.',
      AppLang.es:
          'La tabla de comparacion esta disponible despues de 2 horas registradas.',
    },
    'new_value': {
      AppLang.en: 'new',
      AppLang.de: 'neu',
      AppLang.fr: 'nouveau',
      AppLang.es: 'nuevo',
    },
    'versus_short': {
      AppLang.en: 'vs',
      AppLang.de: 'vs',
      AppLang.fr: 'vs',
      AppLang.es: 'vs',
    },
    'hours_short': {
      AppLang.en: 'h',
      AppLang.de: 'h',
      AppLang.fr: 'h',
      AppLang.es: 'h',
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
      AppLang.de: 'Geschaetztes Blutvolumen (EBV)',
      AppLang.fr: 'Volume sanguin estime (EBV)',
      AppLang.es: 'Volumen sanguineo estimado (EBV)',
    },
    'abl_title': {
      AppLang.en: 'Allowable blood loss (ABL)',
      AppLang.de: 'Erlaubter Blutverlust (ABL)',
      AppLang.fr: 'Pertes sanguines admissibles (ABL)',
      AppLang.es: 'Perdida sanguinea permisible (ABL)',
    },
    'hb_start': {
      AppLang.en: 'Hb start',
      AppLang.de: 'Hb Start',
      AppLang.fr: 'Hb depart',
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
      AppLang.es: 'Rapido % EBV',
    },

    // Lock screen
    'lock_mode': {
      AppLang.en: 'Lock mode',
      AppLang.de: 'Sperrmodus',
      AppLang.fr: 'Mode verrouille',
      AppLang.es: 'Modo bloqueado',
    },
    'quick_intake_add': {
      AppLang.en: 'Quick intake add',
      AppLang.de: 'Schnell Einfuhr',
      AppLang.fr: 'Ajout rapide entree',
      AppLang.es: 'Anadir rapido entrada',
    },
  };

  static String tr(BuildContext context, String key, AppLang lang) {
    final entry = _t[key];
    if (entry == null) return key;
    return entry[lang] ?? entry[AppLang.en] ?? key;
  }
}
