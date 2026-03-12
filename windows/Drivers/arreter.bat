@echo off
echo ========================================
echo Arret du driver ProcessHider
echo ========================================
echo.

sc stop ProcessHider
sc delete ProcessHider

echo.
echo Driver arrete et supprime.
pause
```

3. **Enregistrez** : 
   - Nom : `arreter.bat`
   - Type : **Tous les fichiers**
   - Emplacement : `C:\Drivers\`

---

## 🧪 ÉTAPE 5 : TESTER LE DRIVER !

### Préparation :

1. **Ouvrez le Gestionnaire des tâches** :
   - Appuyez sur **Ctrl + Shift + Esc**
   - Allez dans l'onglet **"Processus"**
   - Laissez-le ouvert à l'écran

### Lancement du test :

2. **Allez dans** `C:\Drivers\`

3. **Clic droit** sur `charger.bat` → **Exécuter en tant qu'administrateur**

4. Vous devriez voir :
```
   ========================================
   SUCCES! Driver charge!
   notepad.exe est maintenant cache
   ========================================
```

5. **Appuyez sur une touche** pour fermer la fenêtre

---

## 🔍 ÉTAPE 6 : Vérifier que ça fonctionne

### Test 1 : Lancer notepad.exe

1. **Appuyez sur** Windows + R
2. **Tapez** : `notepad`
3. **Appuyez sur Entrée**
4. **Notepad s'ouvre** ✅

### Test 2 : Vérifier qu'il est invisible

5. **Regardez le Gestionnaire des tâches**
6. **Cherchez** "notepad" ou "Bloc-notes"
7. **Il ne devrait PAS être dans la liste !** ✨🎉

### Test 3 : Preuve qu'il fonctionne

8. **Lancez plusieurs notepad** (Windows + R → notepad → OK, répétez 3 fois)
9. **Vous voyez 3 fenêtres notepad ouvertes** sur votre bureau
10. **Mais dans le Gestionnaire des tâches : 0 notepad !** 👻

---

## 📸 ÉTAPE 7 : Prendre des captures d'écran pour votre projet

1. **Bureau avec 3 notepad ouverts** (appuyez sur **Impr écran**)
2. **Gestionnaire des tâches** (montrant l'absence de notepad)
3. **Les deux côte à côte** pour la démonstration

---

## 🛑 ÉTAPE 8 : Arrêter le driver

Quand vous avez fini vos tests :

1. **Fermez tous les notepad**
2. **Allez dans** `C:\Drivers\`
3. **Clic droit** sur `arreter.bat` → **Exécuter en tant qu'administrateur**
4. Le driver est maintenant désactivé

---

## 🔍 BONUS : Voir les messages de debug (optionnel)

Si vous voulez voir les messages du driver :

1. **Téléchargez DebugView** : https://learn.microsoft.com/sysinternals/downloads/debugview
2. **Lancez-le en Administrateur** dans la VM
3. Menu **Capture** → Cochez **Capture Kernel**
4. **Chargez le driver** avec `charger.bat`
5. Vous verrez :
```
   [ProcessHider] Driver loading...
   [ProcessHider] NtQuerySystemInformation at: 0xfffff80...
   [ProcessHider] Hook installed successfully!
   [ProcessHider] Driver loaded - notepad.exe is now hidden
```
6. **Lancez notepad**, vous verrez :
```
   [ProcessHider] Hiding: \Device\HarddiskVolume...\notepad.exe (PID: 0x...)