# Swipe to Gift

**First place, Walmart Case Competition · Team Aisle 10 · December 2026**

Our eight-person team prototyped a way for shoppers to narrow down gift ideas by swiping through eligible products. The shopper specifies recipient interests, a budget, and a delivery deadline. A Gift Link lets the recipient choose one of three options with prices hidden.

## Recommendation prototype

1. Filter products by relevance, budget, rating, and simulated stock and delivery eligibility.
2. Score eligible products using semantic similarity between recipient interests and product embeddings, along with ratings, value, and popularity.
3. Use a Beta–Bernoulli model to update category preferences after each like or pass. Rerank eligible products that the shopper has yet to see.

The team demonstrated the ranking on public e-commerce product metadata and ten scripted swipes. Gardening products moved up and a coffee maker dropped from third to fifth. The five products stayed in the shortlist. This demonstrates how the prototype responds to feedback. Our proposed A/B test used gift purchases per eligible session as its primary metric and tracked returns and on-time delivery as guardrails.

I was a member of Team Aisle 10. The prototype and pilot plan were team deliverables. The demo used simulated availability, shipping, and checkout. We did not measure conversion in production.

[Back to portfolio](../../README.md)
