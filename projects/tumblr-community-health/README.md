# Tumblr Community Health Analytics

*University of Rochester · CIS 245 · Team project*

## Question

What can a creator learn from the tone and substance of replies that engagement counts alone cannot capture?

## Approach

The team collected replies from six public Tumblr communities and deduplicated them before analysis. The Python prototype scored several aspects of each reply, including sentiment, toxicity, and supportiveness. It summarized scores at the community level and used TF-IDF to identify representative terms. This produced two views: scores for individual replies and aggregate comparisons across communities.

## Validation

The team manually labeled a random sample of 300 replies and compared those labels with the prototype's threshold-based classifications.

| Task | Threshold | Precision | Recall | F1 |
| --- | ---: | ---: | ---: | ---: |
| Toxicity | 0.50 | 86.7% | 68.4% | 76.5% |
| Supportiveness | 0.50 | 54.5% | 32.4% | 40.7% |
| Conversation health | 60 / 100 | 93.5% | 10.9% | 19.5% |

The toxicity flag can help prioritize replies for manual review. The conversation-health threshold captured few of the comments labeled healthy by reviewers, so a comparison of community scores should be read with that limitation in mind.

The sample covers six creator communities. Short replies and slang can affect scores, and performance on other communities would need separate validation.

[Back to portfolio](../../README.md)
