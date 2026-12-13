import Std

/- 《抚顺市制定地方性法规条例》
抚顺市人民代表大会 · 索引公布日 2018-10-11，施行日 2018-10-11
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市制定地方性法规条例»

/- 原文
第五十条　市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
-/

/- 闭会期间部分补充和修改。市人民代表大会闭会期间，常委会修订该大会制定的法规仅可作部分补充和修改，并须符合基本原则 -/
def partialLegislativeAmendment (assemblyInRecess enactedByCityAssembly partialChange conflictsWithBasicPrinciples : Bool) : Bool :=
  assemblyInRecess && enactedByCityAssembly && partialChange && !conflictsWithBasicPrinciples

theorem partialLegislativeAmendment_requirements (assemblyInRecess enactedByCityAssembly partialChange conflictsWithBasicPrinciples : Bool)
    (h : conflictsWithBasicPrinciples = true) : partialLegislativeAmendment assemblyInRecess enactedByCityAssembly partialChange conflictsWithBasicPrinciples = false := by
  simp [partialLegislativeAmendment, h]

example : partialLegislativeAmendment true true true false = true := by decide
example : partialLegislativeAmendment true true true true = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市制定地方性法规条例»
