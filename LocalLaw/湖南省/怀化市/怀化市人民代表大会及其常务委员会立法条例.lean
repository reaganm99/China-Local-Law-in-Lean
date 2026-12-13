import Std

/- 《怀化市人民代表大会及其常务委员会立法条例》
怀化市人民代表大会 · 索引公布日 2018-04-18，施行日 2018-04-18
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市人民代表大会及其常务委员会立法条例»

/- 原文
第四条　规定本行政区域特别重大事项的地方性法规，应当由市人民代表大会制定。
市人民代表大会常务委员会制定除应当由市人民代表大会制定的地方性法规以外的其他地方性法规;在市人民代表大会闭会期间，可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
-/

/- 常委会部分补充修改市人大制定的地方性法规。市人大闭会时可作部分补充修改，且不得抵触该法规基本原则。 -/
def permitsPartialChange (assemblyInRecess conflictsWithPrinciples : Bool) : Bool :=
  assemblyInRecess && !conflictsWithPrinciples
theorem conflictBarsPartialChange (assemblyInRecess : Bool) :
    permitsPartialChange assemblyInRecess true = false := by
  cases assemblyInRecess <;> decide
example : permitsPartialChange true false = true := by decide
example : permitsPartialChange false false = false := by decide

end LocalLaw.«湖南省».«怀化市».«怀化市人民代表大会及其常务委员会立法条例»
