# ZONE — Cache-cache GPS (MVP Android)

Prototype React/Vite + Capacitor + Supabase. L'interface est en français et le projet peut être emballé en application Android.

## Ce qui est inclus
- Création/rejoindre un salon par code à 5 caractères.
- Lobby et attribution aléatoire des rôles par l'hôte.
- Carte OpenStreetMap, position GPS en direct en premier plan.
- Zone circulaire qui rétrécit par paliers de 2 minutes.
- Flash des dernières positions des joueurs cachés (snapshot figé).
- Déclaration « J'ai été attrapé », chronomètre et résultat.

## 1. Préparer le multijoueur (obligatoire)
1. Créer un projet sur https://supabase.com.
2. Dans SQL Editor, exécuter `supabase/schema.sql`.
3. Dans Project Settings > API, copier Project URL et anon/public key.
4. Copier `.env.example` en `.env`, puis renseigner `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY`.
5. Ne jamais mettre la `service_role` key dans l'application.

> Le schéma fourni est volontairement permissif pour un test privé. Il ne convient pas à une publication publique : les positions et rôles ne sont pas protégés contre la triche. Avant diffusion large, il faut ajouter authentification, validation serveur des transitions de partie, contrôle d'accès par joueur et protection anti-usurpation.

## 2. Lancer et préparer Android
Prérequis : Node.js 20+, Android Studio, Android SDK et un JDK compatible avec la version Gradle/Android choisie.

```bash
npm install
npm run build
npx cap add android       # une seule fois
npx cap sync android
npx cap open android
```

Dans Android Studio : attendre la synchronisation Gradle, sélectionner un téléphone/émulateur, puis Run. Pour produire un APK : **Build > Build Bundle(s) / APK(s) > Build APK(s)**. Le fichier de test se trouve normalement dans `android/app/build/outputs/apk/debug/app-debug.apk`.

## 3. Permissions et limites importantes
- Autoriser la localisation précise. Le prototype suit la position pendant que la partie est affichée au premier plan.
- Android peut suspendre le GPS si l'application passe en arrière-plan ou si l'écran se verrouille. Pour une vraie partie fiable écran éteint, il faut implémenter un service de localisation en arrière-plan Android, sa notification persistante et les permissions correspondantes.
- L'hôte doit garder l'application ouverte : le calcul de durée, de rétrécissement et de flash est actuellement piloté par son téléphone. Une version de production doit déplacer ces règles dans une fonction serveur planifiée afin que la partie continue si l'hôte perd le réseau.
- Le rayon initial est un réglage de l'hôte. La zone est centrée sur sa position au lancement.
- Les tuiles OpenStreetMap nécessitent une connexion Internet et doivent respecter leur politique d'utilisation.

## Notes de conception
Application originale nommée **Zone**. Les mécaniques sont inspirées du cache-cache géolocalisé, sans reprendre les assets, le nom ou l'interface d'une application tierce.
