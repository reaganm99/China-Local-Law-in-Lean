import Std

/- 《石家庄市城市园林绿化管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-07-31
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市园林绿化管理条例»

/- 原文
第四十五条　砍伐树木应当向园林部门提出申请，并提交下列材料：
（一）载明拟砍伐树木的品种、数量、规格、位置等内容的申请书；
（二）权属人意见；
（三）树木补植计划或者补救措施。
-/

/- 砍伐申请材料。园林部门申请材料包括载明品种、数量、规格和位置的申请书、权属人意见，以及补植计划或补救措施 -/
def fellingMaterialsComplete (species quantity dimensions location ownerOpinion replantingPlan remedy : Bool) : Bool :=
  species && quantity && dimensions && location && ownerOpinion && (replantingPlan || remedy)

theorem one_remedial_document_suffices (plan remedy : Bool) (h : plan || remedy) :
    fellingMaterialsComplete true true true true true plan remedy = true := by
  simpa [fellingMaterialsComplete] using h

example : fellingMaterialsComplete true true true true true false true = true := by decide
example : fellingMaterialsComplete true true true true false true true = false := by decide

/- 原文
第六十五条　古树是指树龄在百年以上的树木，不包括人工培育、以生产木材为主要目的的商品林中的树木。名木是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木。
本条例中古树后备资源是指树龄在五十年以上不足一百年的树木或者胸径五十公分以上的树木。
-/

/- 古树后备资源年龄和胸径。后备资源满足树龄五十年以上不足一百年，或者胸径五十公分以上，模型输入为整数年及整数公分 -/
def ancientTreeReserve (ageYears diameterCm : Nat) : Prop :=
  (50 ≤ ageYears ∧ ageYears < 100) ∨ 50 ≤ diameterCm

theorem centenarian_reserve_requires_diameter (diameterCm : Nat) :
    ancientTreeReserve 100 diameterCm ↔ 50 ≤ diameterCm := by
  simp [ancientTreeReserve]

example : ancientTreeReserve 50 49 := by unfold ancientTreeReserve; decide
example : ¬ ancientTreeReserve 100 49 := by unfold ancientTreeReserve; decide
example : ancientTreeReserve 100 50 := by unfold ancientTreeReserve; decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市园林绿化管理条例»


/- 《石家庄市城市园林绿化管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-07-31
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市园林绿化管理条例».Extra63

/- 原文
第六十三条　井陉矿区的园林绿化管理适用本条例对县（市）的规定。
-/

/- 井陉矿区适用县市园林规则。井陉矿区园林绿化管理适用条例对县市的规定 -/
def jingxingLandscapingCountyRules (jingxingMiningDistrict urbanLandscapingAdministration : Bool) : Bool :=
  jingxingMiningDistrict && urbanLandscapingAdministration

theorem jingxingLandscapingCountyRulesBoundary :
    jingxingLandscapingCountyRules true true = true ∧ jingxingLandscapingCountyRules true false = false := by decide

example : jingxingLandscapingCountyRules true true = true := by decide
example : jingxingLandscapingCountyRules true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市园林绿化管理条例».Extra63
