import Std

/- 《常德市住宅小区电动车充电安全管理规定》
常德市人民代表大会常务委员会 · 索引公布日 2022-08-23，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef3ca444afc
-/

namespace LocalLaw.«湖南省».«常德市».«常德市住宅小区电动车充电安全管理规定»

/- 原文
第五条　本规定所称电动车，包括电动自行车、电动摩托车、电动三轮汽车、四轮低速电动汽车。
本规定自2022年10月1日起施行。
-/

/- 施行日。原文以2022年10月1日为本规定施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (date : Nat) : Bool := decide (20221001 ≤ date)

theorem effectiveDateBoundary : effectiveFrom 20221001 = true ∧ effectiveFrom 20220930 = false := by decide

example : effectiveFrom 20221001 = true := by decide
example : effectiveFrom 20220930 = false := by decide

end LocalLaw.«湖南省».«常德市».«常德市住宅小区电动车充电安全管理规定»
