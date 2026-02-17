import argparse
import duckdb
import pandas as pd
import os

def classify(row):
    """
    Simple, explainable GTM rules.
    Tuned to produce a believable tier split (not mostly P1).
    """

    # P1: expansion-ready (very strong usage + integrations)
    if (
        row["account_health"] == "healthy"
        and row["integrations_28d"] >= 12
        and row["build_actions_28d"] >= 90
        and row["logins_28d"] >= 40
    ):
        return "P1", "Push expansion / multi-seat rollout"

    # P2: strong usage, likely needs enablement to unlock value
    if (
        row["logins_28d"] >= 25
        and row["build_actions_28d"] >= 20
    ):
        return "P2", "Book enablement, unblock deploys"

    # P3: activated but shallow usage
    if row["logins_28d"] >= 10:
        return "P3", "Nurture, track activation"

    # P4: low usage
    return "P4", "Low intent, automate follow-ups"


def main(db_path: str, out_csv: str):
    con = duckdb.connect(db_path)

    df = con.execute("select * from dim_account").df()

    tiers = df.apply(lambda r: classify(r), axis=1, result_type="expand")
    df["lead_tier"] = tiers[0]
    df["recommended_next_action"] = tiers[1]

    cols = [
        "account_id","account_name","segment","country",
        "account_health","current_mrr_usd","contracted_seats",
        "logins_28d","build_actions_28d","integrations_28d","invites_28d",
        "lead_tier","recommended_next_action"
    ]

    df_out = df[cols].sort_values(
        ["lead_tier","integrations_28d","build_actions_28d"],
        ascending=[True, False, False]
    )

    os.makedirs(os.path.dirname(out_csv), exist_ok=True)
    df_out.to_csv(out_csv, index=False)

    print(f"\nWrote {out_csv} with {len(df_out)} rows\n")
    print("Lead tier distribution:")
    print(df_out["lead_tier"].value_counts().sort_index())
    print("\nAccount health distribution:")
    print(df_out["account_health"].value_counts())


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--db-path", default="lovable_gtm_poc.duckdb")
    p.add_argument("--out", default="outputs/enriched_leads.csv")
    args = p.parse_args()

    main(args.db_path, args.out)
