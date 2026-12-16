# Compare a roast with its control

**Coffee roasting** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3208) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#compare-a-roast-with-its-control)

**How far did the recipe move?** A roaster tests two timings against the same reference. Writing the control once keeps each comparison anchored to a particular trial.

Imagine placing a reference stopwatch beside each experiment. The same stopwatch can appear in several comparisons.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-compare-a-roast-with-its-control.git
cd example-compare-a-roast-with-its-control
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | sample | seconds |
| --- | --- | --- |
| Base | NULL | 600 |
| Light | Base | 540 |
| Dark | Base | 690 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.roasts` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, seconds
FROM unishop.roasts
ORDER BY seconds;
```

Read the three timings. Base lasts six hundred seconds. Light finishes sooner and Dark finishes later.

### 2. Answer the question

```sql
SELECT a.id, a.seconds, b.seconds
FROM unishop.roasts a
JOIN unishop.roasts b ON a.sample = b.id
ORDER BY a.id;
```

Join each trial to its control. Dark takes ninety seconds longer. Light finishes sixty seconds earlier.

```json
[
  {
    "a.id": "Dark",
    "a.seconds": 690,
    "b.seconds": 600
  },
  {
    "a.id": "Light",
    "a.seconds": 540,
    "b.seconds": 600
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

If a new control is introduced, give it a new code so old trials keep their original comparison.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
