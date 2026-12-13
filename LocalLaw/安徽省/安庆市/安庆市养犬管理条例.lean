import Std

/- 《安庆市养犬管理条例》
安庆市人民代表大会常务委员会 · 索引公布日 2021-12-24，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市养犬管理条例»

/- 原文
第九条　限养区内每户限养一只犬，盲人饲养导盲犬和肢体重残人饲养扶助犬的除外。
限养区内禁止个人饲养烈性犬。禁养犬的品种名录，由市公安机关会同农业农村部门确定，报市人民政府批准后向社会公布。
-/

/- 第一款普通家庭限额。限养区内非导盲犬或扶助犬例外情形的家庭限养一只犬 -/
def householdLimitMet
    (restrictedArea blindPersonKeepsGuideDog severelyDisabledPersonKeepsAssistanceDog : Bool)
    (dogCount : Nat) : Prop :=
  restrictedArea = true →
    blindPersonKeepsGuideDog = false →
    severelyDisabledPersonKeepsAssistanceDog = false →
    dogCount ≤ 1

theorem nonExemptHouseholdHasAtMostOneDog
    (dogCount : Nat) (compliant : householdLimitMet true false false dogCount) :
    dogCount ≤ 1 :=
  compliant rfl rfl rfl

example : householdLimitMet true false false 1 := by unfold householdLimitMet; decide
example : ¬ householdLimitMet true false false 2 := by unfold householdLimitMet; decide

end LocalLaw.«安徽省».«安庆市».«安庆市养犬管理条例»
