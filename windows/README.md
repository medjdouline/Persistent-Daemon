Version Windows - Processus Invisible Résident
🔧 Prérequis

MinGW-w64 ou GCC pour Windows
Make pour Windows
Droits administrateur pour certaines opérations

📦 Installation des Outils

Télécharger et installer MinGW-w64
Ajouter MinGW au PATH système

🏗️ Compilation

bash make

Pour nettoyer les fichiers compilés :

bash make clean

▶️ Exécution

bash# Exécuter en tant qu'administrateur
invisible_process.exe

Note : Clic droit → "Exécuter en tant qu'administrateur" pour les opérations système.

🔍 Fonctionnalités Windows
1. Création de Processus

Utilisation de CreateProcess() API Windows

2. Affichage du PCB

Utilisation de Windows API :

GetProcessInformation()
NtQueryInformationProcess()


Affichage : PID, Handle, priorité, mémoire, etc.

3. Rendre le Processus Invisible

Techniques possibles :

Processus sans fenêtre (CreateProcess avec CREATE_NO_WINDOW)
Masquage de la console
Injection de DLL (avancé)
Rootkit techniques (très avancé)



4. Rendre le Processus Résident

Ajout dans le Registre Windows :

HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run
HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run


Création d'un service Windows
Utilisation du Task Scheduler

📝 Fichiers Importants

src/main.c : Point d'entrée du programme
src/process.c : Gestion des processus Windows
src/pcb.c : Manipulation du PCB
src/hide.c : Fonctions pour cacher le processus
src/resident.c : Fonctions pour rendre résident
include/process.h : Déclarations des fonctions

🐛 Débogage
Pour tester si le processus est invisible :

Ouvrir le Gestionnaire des tâches (Ctrl+Shift+Esc)
Vérifier l'onglet "Processus" et "Détails"

Pour vérifier si le processus est résident :
bash# Redémarrer Windows et vérifier dans le Gestionnaire des tâches

📚 Ressources Utiles

Windows Process API Documentation
CreateProcess Documentation
Windows Registry Documentation