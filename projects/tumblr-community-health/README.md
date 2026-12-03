# Tumblr Community Health Analytics

*University of Rochester · CIS 245 · Team project*

## Question

What can a creator learn from the tone and substance of replies that engagement counts alone cannot capture?

## Approach

The team collected replies from six public Tumblr communities and deduplicated them before analysis. The Python prototype scored sentiment, toxicity, supportiveness, and other measures. It summarized the scores for 3,355 replies and used TF-IDF to identify representative terms.

## Validation

The team manually labeled a random sample of 300 replies and compared those labels with the prototype's threshold-based classifications.

| Task | Threshold | Precision | Recall | F1 |
| --- | ---: | ---: | ---: | ---: |
| Toxicity | 0.50 | 86.7% | 68.4% | 76.5% |
| Supportiveness | 0.50 | 54.5% | 32.4% | 40.7% |
| Conversation health | 60 / 100 | 93.5% | 10.9% | 19.5% |

The toxicity flag can help prioritize replies for manual review. The conversation-health threshold captured few of the comments labeled healthy by reviewers, so a comparison of community scores should be read with that limitation in mind.

The sample covers six creator communities. Short replies and slang can affect scores, and performance on other communities would need separate validation.

## Results and data

![Mean health score across the six anonymized communities](figures/community-health.png)

- [Community summary CSV](data/community_summary.csv) contains reply counts and mean scores calculated from the course analysis output. Community labels are anonymized.
- [Manual validation CSV](data/manual_validation.csv) contains the thresholds and results reported by the team.
- [Synthetic replies](data/synthetic_comments.csv) exercise the public scoring script. The course inputs and predictions contain original replies and account identifiers. The public CSVs contain group statistics only.

## Run the scoring demonstration

From this directory, use Python 3.13 and run:

```sh
python -m pip install -r requirements.txt
python -m nltk.downloader vader_lexicon
python analyze_comments.py data/synthetic_comments.csv demo-output
```

The [portfolio adaptation](analyze_comments.py) accepts a single CSV, preserves the course scoring approach, and writes aggregate scores and TF-IDF terms. The demonstration yields two communities with three unique replies each. Its results describe the synthetic sample. Reproducing the reported validation would require the original labeled sample.

[Back to portfolio](../../README.md)
