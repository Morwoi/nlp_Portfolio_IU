# NLP Portfolio – DLBDSEDA02_D

## Projekt: Data Analysis · IU Internationale Hochschule

Analyse des öffentlich zugänglichen **CFPB Consumer Complaints Datensatzes**
(~2,5 Mio. Bürgerbeschwerden über Finanzprodukte) mit NLP-Techniken in Python.
Ziel: Extraktion der 7 häufigsten Themen mittels LDA und BERTopic.

---

## Ergebnisse auf einen Blick

| Thema | Benennung |
| --- | --- |
| 0 | Kundenkommunikation & Erreichbarkeit |
| 1 | Kreditkarte & Fahrzeugfinanzierung |
| 2 | Zahlungsrückstand & Mahnverfahren |
| 3 | Kreditauskunft & Dispute |
| 4 | Girokonto & Banking |
| 5 | Hypothek & Immobilienkredit |
| 6 | Inkasso & Verbraucherrecht |

**Bevorzugtes Modell:** LDA (vollständiger Datensatz, pyLDAvis-Visualisierung)  
**Optimale Themenanzahl:** k=7 (entspricht den 7 Hauptprodukt­kategorien des Datensatzes)

---

## Modellvergleich

| Kriterium | LDA (gensim) | BERTopic |
| --- | --- | --- |
| Vektorisierung | Bag-of-Words | Sentence-BERT (`all-MiniLM-L6-v2`) |
| Trainingsdaten | 645.588 Dok. (vollständig) | 50.000 Dok. (Sample) |
| Coherence C\_v | **0.4707** | 0.4696 |
| NMI vs. Produktkategorien | 0.29 | **0.34** |
| Empfehlung | ✅ Primärmodell | Ergänzend |

---

## Projektstruktur

```
nlp_portfolio/
│
├── data/
│   ├── raw/
│   │   └── complaints.csv                   ← Originaldatensatz (Kaggle, nicht in Git)
│   └── processed/
│       ├── 01_narratives_filtered.parquet   ← Nach EDA-Filter (748.939 Zeilen)
│       ├── 02_narratives_clean.parquet      ← Nach Preprocessing (645.588 Zeilen)
│       └── 03_topic_assignments.parquet     ← Mit LDA Topic-Zuweisungen
│
├── notebooks/
│   ├── 01_data_exploration.ipynb            ← EDA, Textlängen, Word Cloud, Dubletten
│   ├── 02_preprocessing.ipynb               ← Cleaning, Lemmatisierung, Stoppwörter
│   └── 03_topic_modeling.ipynb              ← LDA, BERTopic, Coherence, Visualisierung
│
├── outputs/
│   ├── models/
│   │   ├── lda_k7.model                     ← Gensim LDA-Modell
│   │   └── tfidf_vectorizer.pkl             ← TF-IDF (Referenz)
│   └── plots/
│       ├── 01_wordcloud_raw.png
│       ├── 02_wordcloud_vergleich.png
│       ├── 02_wortanzahl_vergleich.png
│       ├── 03_lda_coherence.png
│       ├── 03_lda_topic_distribution.png
│       ├── 03_lda_vis.html                  ← Interaktive pyLDAvis-Visualisierung
│       └── 03_bertopic_barchart.html        ← Interaktive BERTopic-Visualisierung
│
├── environment.yml                          ← Conda-Umgebung
├── setup_env.sh                             ← Automatisches Setup-Script
└── README.md
```

---

## Datensatz

**Quelle:** [CFPB Consumer Complaints – Kaggle](https://www.kaggle.com/datasets/meetnagadia/consumer-complaint-finance)

Die Rohdatei `data/raw/complaints.csv` ist nicht im Repository enthalten (>1 GB).
Bitte von Kaggle herunterladen und unter `data/raw/complaints.csv` ablegen.

---

## Installation & Ausführung

```bash
conda env create -f environment.yml
conda activate nlp-portfolio
jupyter notebook notebooks/
```

Die Notebooks müssen **in Reihenfolge** ausgeführt werden:

```
01_data_exploration.ipynb  →  02_preprocessing.ipynb  →  03_topic_modeling.ipynb
```

---

## Technischer Überblick

| Schritt | Methode | Bibliothek |
| --- | --- | --- |
| Datenladen | Chunk-basiert (100k/Chunk) | pandas |
| Preprocessing | Regex, Stoppwörter (215), Lemmatisierung | NLTK, spaCy |
| Vektorisierung | BoW (LDA) · TF-IDF (Referenz) · Sentence-BERT (BERTopic) | gensim, scikit-learn, sentence-transformers |
| Topic Modeling | LDA k=7 · BERTopic (UMAP + HDBSCAN) | gensim, bertopic |
| Validierung | Coherence Score C\_v · NMI vs. Produktkategorien | gensim, scikit-learn |
| Visualisierung | pyLDAvis, BERTopic Barchart, Word Clouds | pyLDAvis, bertopic, matplotlib |

**Python-Version:** 3.12 · **Datensatzgröße:** ~2,5 Mio. Rohdaten → 645.588 bereinigte Texte
