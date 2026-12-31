import csv
import os
import tempfile
from pathlib import Path


PROJECT_DIR = Path(__file__).resolve().parent.parent
CSV_PATH = PROJECT_DIR / "exports" / "dim_customer.csv"
REGION_TRANSLATIONS = {
    "Norte": "North",
    "Nordeste": "Northeast",
    "Centro-Oeste": "Central-West",
    "Sudeste": "Southeast",
    "Sul": "South",
    "North": "North",
    "Northeast": "Northeast",
    "Central-West": "Central-West",
    "Southeast": "Southeast",
    "South": "South",
}


def main():
    temporary_path = None
    try:
        with CSV_PATH.open("r", encoding="utf-8-sig", newline="") as source:
            reader = csv.DictReader(source)
            if reader.fieldnames is None or "region" not in reader.fieldnames:
                raise ValueError(f"{CSV_PATH} must contain a 'region' column")

            with tempfile.NamedTemporaryFile(
                mode="w",
                encoding="utf-8",
                newline="",
                dir=CSV_PATH.parent,
                delete=False,
            ) as output:
                temporary_path = Path(output.name)
                writer = csv.DictWriter(output, fieldnames=reader.fieldnames)
                writer.writeheader()
                for line_number, row in enumerate(reader, start=2):
                    region = row["region"]
                    if region not in REGION_TRANSLATIONS:
                        raise ValueError(
                            f"Unrecognized region on CSV line {line_number}: {region!r}"
                        )
                    row["region"] = REGION_TRANSLATIONS[region]
                    writer.writerow(row)

        os.replace(temporary_path, CSV_PATH)
    finally:
        if temporary_path is not None and temporary_path.exists():
            temporary_path.unlink()


if __name__ == "__main__":
    main()