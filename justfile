generate:
  lake exe generate-book

serve:
  lake exe generate-book && lake exe verso-serve --port 8000 _out/html-multi
