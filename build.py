import typst
try:
    typst.compile("paper/pulse.typ", output="paper/pulse.pdf")
except typst.TypstError as error:
    print(error.diagnostic[:1800])
    raise
