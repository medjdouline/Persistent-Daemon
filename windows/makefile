# Compilateur
CC = gcc

# Flags de compilation
CFLAGS = -Wall -Wextra -I./include

# Nom de l'exécutable
TARGET = invisible_process.exe

# Répertoires
SRC_DIR = src
INCLUDE_DIR = include

# Fichiers source
SOURCES = $(SRC_DIR)/main.c $(SRC_DIR)/process.c

# Fichiers objets
OBJECTS = $(SOURCES:.c=.o)

# Règle par défaut
all: $(TARGET)

# Compilation de l'exécutable
$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) $(OBJECTS) -o $(TARGET)
	@echo "Compilation reussie! Executable: $(TARGET)"

# Compilation des fichiers objets
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Nettoyage des fichiers compilés
clean:
	del /Q $(OBJECTS) $(TARGET) 2>nul || echo "Fichiers nettoyes"

# Exécution (nécessite droits administrateur)
run: $(TARGET)
	$(TARGET)

# Règles phony
.PHONY: all clean run