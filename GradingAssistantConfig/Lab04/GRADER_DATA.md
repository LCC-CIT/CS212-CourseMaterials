Lab 4's programs each read one dataset per version. Download them
once into grader_data/ beside lab04_config.json (not in git). Every
student's run uses them, so students needn't upload data. Each
version's fetch_data.py is in its instructions (Set up your project).
In a terminal, in GradingAssistantConfig/Lab04:

  mkdir -p grader_data/hc3 grader_data/banking77 grader_data/disaster

A (HC3, 5 MB) -> grader_data/hc3/data/{wiki_csai,open_qa}.jsonl
  save Group A's fetch_data.py in grader_data/hc3, then
  cd grader_data/hc3 && python3 fetch_data.py

B (Banking77) -> grader_data/banking77/data/{train,test}.csv
  save Group B's fetch_data.py in grader_data/banking77, then
  cd grader_data/banking77 && python3 fetch_data.py

C (disaster messages, 7 MB) -> grader_data/disaster/disaster_messages.csv
  save Group C's fetch_data.py in grader_data/disaster, then
  cd grader_data/disaster && python3 fetch_data.py
