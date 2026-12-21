module
public import VersoManual
public import Book

open Verso.Genre Manual

def config : RenderConfig where
  emitTeX := false
  emitHtmlSingle := .no
  emitHtmlMulti := .immediately
  htmlDepth := 2
  sourceLink := some "https://github.com/Xuanmizhen/probability"
  issueLink := some "https://github.com/Xuanmizhen/probability/issues"

public def main := manualMain (%doc Book) (config := config)
