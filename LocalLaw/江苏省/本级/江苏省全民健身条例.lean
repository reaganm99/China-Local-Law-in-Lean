import Std

/- 《江苏省全民健身条例》
江苏省人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
-/

namespace LocalLaw.«江苏省».«本级».«江苏省全民健身条例»

/- 原文
第十七条　全民健身设施应当全年向社会开放，并公布开放时间。在法定节假日和学校寒暑假期间应当延长开放时间，并增设适应学生特点的全民健身项目。
不需要增加投入和专门服务的公益性全民健身设施，应当免费开放；需要消耗水、电、气或者器材有损耗的，可以适当收费，但不得以营利为目的。收费标准由省物价部门会同有关部门共同制定。
收费的全民健身设施应当对学生、老年人、残疾人、军人实行优惠。
-/

/- 公益性全民健身设施免费开放。公益性设施不需增加投入且不需专门服务的，应当免费开放。 -/
def FreeOpeningRequired (publicBenefit extraInvestment specializedService : Bool) : Prop :=
  publicBenefit = true ∧ extraInvestment = false ∧ specializedService = false

theorem freeOpeningConditions {publicBenefit extraInvestment specializedService : Bool}
    (h : FreeOpeningRequired publicBenefit extraInvestment specializedService) :
    extraInvestment = false ∧ specializedService = false := h.2

example : FreeOpeningRequired true false false := by
  unfold FreeOpeningRequired
  decide
example : ¬ FreeOpeningRequired true false true := by
  unfold FreeOpeningRequired
  decide

/- 原文
第十九条　学校的体育健身场地应当在法定节假日和学校寒暑假期间向学生开放。在不影响教学和学校安全的情况下，学校的体育健身场地应当向社会开放。
-/

/- 学校体育健身场地对学生的开放。学校体育健身场地应在法定节假日或学校寒暑假期间向学生开放。 -/
def StudentOpeningRequired (schoolFitnessSite statutoryHoliday winterBreak summerBreak : Bool) : Prop :=
  schoolFitnessSite = true ∧
    (statutoryHoliday = true ∨ winterBreak = true ∨ summerBreak = true)

theorem winterBreakRequiresOpening :
    StudentOpeningRequired true false true false :=
  ⟨rfl, Or.inr (Or.inl rfl)⟩

example : StudentOpeningRequired true true false false := by
  unfold StudentOpeningRequired
  decide
example : ¬ StudentOpeningRequired true false false false := by
  unfold StudentOpeningRequired
  decide

end LocalLaw.«江苏省».«本级».«江苏省全民健身条例»
