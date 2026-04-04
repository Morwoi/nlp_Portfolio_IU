#!/bin/bash

# ============================================================
# Setup-Script für NLP Portfolio (DLBDSEDA02_D)
# Ausführen mit: bash setup_env.sh
# ============================================================

echo ">>> Conda-Umgebung aus environment.yml erstellen..."
conda env create -f environment.yml

echo ">>> Umgebung aktivieren..."
conda activate nlp-portfolio

echo ">>> spaCy Sprachmodell herunterladen..."
python -m spacy download en_core_web_sm

echo ">>> NLTK Daten herunterladen..."
python -c "
import nltk
nltk.download('punkt')
nltk.download('stopwords')
nltk.download('wordnet')
nltk.download('omw-1.4')
nltk.download('averaged_perceptron_tagger')
"

echo ""
echo "============================================"
echo " Setup abgeschlossen!"
echo " Umgebung aktivieren: conda activate nlp-portfolio"
echo " Jupyter starten:     jupyter notebook"
echo "============================================"
