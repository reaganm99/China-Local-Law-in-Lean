import Std

/- 《黑龙江省体育场所管理条例》
黑龙江省人民代表大会常务委员会 · 索引公布日 2018-04-26，施行日 2018-04-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省体育场所管理条例»

/- 原文
第八条　城市、村镇新建的居住区，应当按人均不低于０．２平方米的用地标准规划建设公共体育场所。\
-/

/- 新建居住区公共体育场所规划。以整数平方米计用地，每五人至少一平方米。 -/
def adequateSportsLand (residents squareMeters : Nat) : Prop :=
  residents ≤ 5 * squareMeters

theorem insufficientSportsLand {residents squareMeters : Nat}
    (shortfall : 5 * squareMeters < residents) :
    ¬ adequateSportsLand residents squareMeters :=
  Nat.not_le_of_lt shortfall

example : adequateSportsLand 125 25 := by unfold adequateSportsLand; decide
example : ¬ adequateSportsLand 126 25 := by unfold adequateSportsLand; decide

/- 原文
第十七条　临时占用公共体育场所的辅助设施开展非体育活动的，应当经县级以上体育行政部门同意，并不得影响公共体育场所的开放和使用。临时占用期满后，应当限定时间恢复公共体育场所辅助设施的原有功能，保证体育场所完好。\
-/

/- 临时占用公共体育场所辅助设施开展非体育活动。须取得县级以上体育行政部门同意，且不影响场所开放和使用。 -/
def meetsTemporaryUseConditions
    (approved preservesOpening preservesUse : Bool) : Bool :=
  approved && preservesOpening && preservesUse

theorem consentDoesNotAllowDisruption (preservesOpening : Bool) :
    meetsTemporaryUseConditions true preservesOpening false = false := by
  cases preservesOpening <;> rfl

example : meetsTemporaryUseConditions true true true = true := rfl
example : meetsTemporaryUseConditions true false true = false := rfl

end LocalLaw.«黑龙江省».«本级».«黑龙江省体育场所管理条例»
