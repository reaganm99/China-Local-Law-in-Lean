import Std

/- 《辽宁沿海经济带发展促进条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2010-05-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁沿海经济带发展促进条例»

/- 原文
第二条　沿海经济带范围包括大连、丹东、锦州、营口、盘锦、葫芦岛六个沿海城市所辖的行政区域。
-/

/- 六市行政区域。依所属市判断沿海经济带地域范围 -/
inductive City
  | dalian | dandong | jinzhou | yingkou | panjin | huludao | other

def coastalArea : City → Bool
  | .dalian | .dandong | .jinzhou | .yingkou | .panjin | .huludao => true
  | .other => false

theorem coastalArea_byCity (city : City) :
    coastalArea city = true ↔
      city = .dalian ∨ city = .dandong ∨ city = .jinzhou ∨
      city = .yingkou ∨ city = .panjin ∨ city = .huludao := by
  cases city <;> simp [coastalArea]

example : coastalArea .panjin = true := rfl
example : coastalArea .other = false := rfl

/- 原文
第五条　沿海经济带实行统一规划、分级负责、统筹协调、运转灵活的管理体制。
-/

/- 管理体制。核对统一规划、分级负责、统筹协调、运转灵活四项 -/
def managementFeatures (unifiedPlanning tieredResponsibility
    coordinatedAdministration flexibleOperation : Bool) : Bool :=
  unifiedPlanning && tieredResponsibility && coordinatedAdministration && flexibleOperation

theorem managementFeatures_iff (planning responsibility coordination operation : Bool) :
    managementFeatures planning responsibility coordination operation = true ↔
      planning = true ∧ responsibility = true ∧ coordination = true ∧ operation = true := by
  simp [managementFeatures, Bool.and_eq_true, and_assoc]

example : managementFeatures true true true true = true := rfl
example : managementFeatures true false true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁沿海经济带发展促进条例»
