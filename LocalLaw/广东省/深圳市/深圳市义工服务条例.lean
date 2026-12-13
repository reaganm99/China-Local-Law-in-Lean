import Std

/- 《深圳市义工服务条例》
深圳市人民代表大会常务委员会 · 索引公布日 2005-04-13
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市义工服务条例»

/- 原文
第三十五条　本条例自2005年7月1日起施行。
-/

/- 施行日。原文自2005年7月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def volunteerRegulationEffective (date : Nat) : Bool :=
  decide (20050701 ≤ date)

theorem volunteerRegulationEffectiveBoundary :
    volunteerRegulationEffective 20050701 = true ∧ volunteerRegulationEffective 20050630 = false := by decide

example : volunteerRegulationEffective 20050701 = true := by decide
example : volunteerRegulationEffective 20050630 = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市义工服务条例»
