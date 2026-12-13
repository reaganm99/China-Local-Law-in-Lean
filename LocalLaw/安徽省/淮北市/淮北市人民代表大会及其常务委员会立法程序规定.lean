import Std

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
淮北市人民代表大会 · 索引公布日 2019-04-12，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市人民代表大会及其常务委员会立法程序规定»

/- 原文
第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及其相关活动。
-/

/- 适用范围。识别市人大或其常委会开展的地方性法规制定、修改、废止、解释及相关活动。 -/
def cityLegislativeScopeRule (designatedBody enacts amends repeals interprets related : Bool) : Bool :=
  designatedBody && (enacts || amends || repeals || interprets || related)

theorem cityLegislativeScope : cityLegislativeScopeRule false true false false false false = false := rfl

example : cityLegislativeScopeRule true false false true false false = true := by decide
example : cityLegislativeScopeRule true false false false false false = false := by decide

/- 原文
第三十四条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
-/

/- 闭会期间的修改权限。常委会闭会期间部分修改或补充市人大制定的法规不得抵触基本原则。 -/
def principlesLimitAmendmentRule (assemblyInRecess assemblyEnacted partialChange conflictsWithPrinciples : Bool) : Bool :=
  assemblyInRecess && assemblyEnacted && partialChange && !conflictsWithPrinciples

theorem principlesLimitAmendment : principlesLimitAmendmentRule true true true true = false := rfl

example : principlesLimitAmendmentRule true true true false = true := by decide
example : principlesLimitAmendmentRule false true true false = false := by decide

/- 原文
第三十七条　本规定自2019年5月1日起施行。
PAGE
— 1 —
-/

/- 施行日。用公历日期的年月日顺序编码表示施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsOnEncodedDate (date : Nat) : Bool :=
  decide (20190501 ≤ date)

theorem effectiveBoundary37 :
    startsOnEncodedDate 20190501 = true ∧ startsOnEncodedDate 20190430 = false := by decide

example : startsOnEncodedDate 20190501 = true := by decide
example : startsOnEncodedDate 20190430 = false := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市人民代表大会及其常务委员会立法程序规定»
