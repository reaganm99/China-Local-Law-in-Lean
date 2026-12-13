import Std

/- 《济南市农村公路条例》
济南市人民代表大会常务委员会 · 索引公布日 2014-09-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
-/

namespace LocalLaw.«山东省».«济南市».«济南市农村公路条例»

/- 原文
第十一条　县道建设不得低于三级公路技术标准，乡道、村道建设不得低于四级公路技术标准。
农村公路防护、排水、交通标志等交通安全设施和其他附属设施应当与主体工程同步设计、同步施工、同步交付使用。
-/

/- 全文。县道不得低于三级，乡村道路不得低于四级，附属设施须同步设计施工交付。 -/
inductive RuralRoad11 where
  | county | township | village
def roadGradeMet11 (road : RuralRoad11) (grade : Nat) : Bool :=
  decide (1 ≤ grade ∧ grade ≤ (match road with | .county => 3 | .township | .village => 4))
def accessoryWorkSynchronized11 (designed built delivered : Bool) : Bool :=
  designed && built && delivered
theorem countyStandard11 : roadGradeMet11 .county 3 = true := by decide
example : roadGradeMet11 .township 4 = true := by decide
example : roadGradeMet11 .county 4 = false := by decide
example : accessoryWorkSynchronized11 true true true = true := rfl
example : accessoryWorkSynchronized11 false true true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市农村公路条例»
