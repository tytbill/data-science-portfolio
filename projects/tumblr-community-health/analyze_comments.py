"""Run the course scoring approach on a CSV with community and comment columns."""
import argparse
from pathlib import Path
import re

from nltk.sentiment import SentimentIntensityAnalyzer
import pandas as pd
from sklearn.feature_extraction.text import TfidfVectorizer
from textblob import TextBlob


TOXIC_WORDS = (
    "hate", "stupid", "idiot", "dumb", "ugly", "trash", "fuck", "bitch", "loser",
    "moron", "annoying", "kill yourself", "shut up",
)
SUPPORT_WORDS = (
    "love", "amazing", "great", "cute", "beautiful", "nice", "awesome", "smart",
    "funny", "helpful", "proud", "happy", "best", "wonderful",
)


def clean_text(text):
    without_urls = re.sub(r"http\S+", "", text.lower())
    return re.sub(r"[^a-z0-9\s!?]", "", without_urls).strip()


def score_comments(comments):
    comments = comments[["community", "comment"]].dropna().copy()
    comments["comment"] = comments["comment"].astype(str).str.strip()
    comments = comments[comments["comment"].ne("")]
    comments = comments.drop_duplicates(["community", "comment"]).copy()
    if comments.empty:
        raise ValueError("Input must contain at least one non-empty comment.")

    comments["clean_comment"] = comments["comment"].map(clean_text)
    vader = SentimentIntensityAnalyzer()
    comments["sentiment"] = comments["clean_comment"].map(
        lambda s: vader.polarity_scores(s)["compound"]
    )
    textblob_scores = comments["comment"].map(lambda s: TextBlob(s).sentiment)
    comments["polarity"] = textblob_scores.map(lambda s: s.polarity)
    comments["subjectivity"] = textblob_scores.map(lambda s: s.subjectivity)
    comments["toxicity_score"] = comments["clean_comment"].map(
        lambda s: sum(word in s for word in TOXIC_WORDS)
    )
    comments["support_score"] = comments["clean_comment"].map(
        lambda s: sum(word in s for word in SUPPORT_WORDS)
    )
    lengths = comments["comment"].str.split().str.len()
    comments["engagement_score"] = 10 * lengths / lengths.max()
    comments["emotion_score"] = comments["comment"].str.count(r"[!?]")
    sentiment_0_to_1 = (comments["sentiment"] + 1) / 2
    max_toxicity = comments["toxicity_score"].max()
    comments["civility_score"] = (
        5 * (1 - comments["toxicity_score"] / (max_toxicity + 1)) + 5 * sentiment_0_to_1
    )
    comments["health_score"] = (
        25 * sentiment_0_to_1
        + 8 * comments["support_score"]
        + 2 * comments["engagement_score"]
        + 4 * comments["civility_score"]
        - 10 * comments["toxicity_score"]
    ).clip(0, 100)
    return comments


def summarize_topics(comments):
    records = []
    for community, rows in comments.groupby("community"):
        vectorizer = TfidfVectorizer(stop_words="english", max_features=15)
        if not any(vectorizer.build_analyzer()(text) for text in rows["clean_comment"]):
            continue
        matrix = vectorizer.fit_transform(rows["clean_comment"])
        scores = matrix.mean(axis=0).A1
        ranked = sorted(zip(vectorizer.get_feature_names_out(), scores), key=lambda item: -item[1])
        records.extend((community, term, score) for term, score in ranked[:10])
    return pd.DataFrame(records, columns=["community", "term", "mean_tfidf"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input_csv", type=Path)
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    comments = pd.read_csv(args.input_csv, dtype={"community": str, "comment": str})
    missing = {"community", "comment"} - set(comments.columns)
    if missing:
        parser.error(f"Input CSV is missing columns: {', '.join(sorted(missing))}")
    scores = score_comments(comments)
    args.output_dir.mkdir(parents=True, exist_ok=True)
    summary = scores.groupby("community").agg(
        reply_count=("comment", "size"),
        mean_sentiment=("sentiment", "mean"),
        mean_toxicity=("toxicity_score", "mean"),
        mean_supportiveness=("support_score", "mean"),
        mean_health_score=("health_score", "mean"),
    )
    summary.to_csv(args.output_dir / "community_summary.csv", float_format="%.6f")
    summarize_topics(scores).to_csv(args.output_dir / "topics.csv", index=False)


if __name__ == "__main__":
    main()
