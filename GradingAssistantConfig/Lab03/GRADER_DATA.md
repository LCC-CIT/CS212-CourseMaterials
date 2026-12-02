Lab 3's Part 2 programs each read one dataset per version. Download
them once into grader_data/ beside lab03_config.json (not in git).
Every student's run uses them, so students needn't upload data or
fetch_data.py. In a terminal, in GradingAssistantConfig/Lab03:

  T=../../docs/Tutorials/scikit-learn-1.7/text_analytics/data
  mkdir -p grader_data/languages grader_data/movie_reviews grader_data/scale

A (54 MB, from Wikipedia) -> grader_data/languages/paragraphs
  cp $T/languages/fetch_data.py grader_data/languages/
  uv run --with lxml --with numpy grader_data/languages/fetch_data.py

B (11 MB) -> grader_data/movie_reviews/txt_sentoken
  cp $T/movie_reviews/fetch_data.py grader_data/movie_reviews/
  python3 grader_data/movie_reviews/fetch_data.py

C (15 MB) -> grader_data/scale/scaledata
  cd grader_data/scale
  curl -LO https://www.cs.cornell.edu/people/pabo/movie-review-data/scale_data.tar.gz
  tar -xzf scale_data.tar.gz
