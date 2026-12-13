import Std

/- 《江门市户外广告设施和招牌设置管理条例》
江门市人民代表大会常务委员会 · 索引公布日 2018-10-10，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
-/

namespace LocalLaw.«广东省».«江门市».«江门市户外广告设施和招牌设置管理条例»

/- 原文
第六条　本条例规定的行政处罚以及相关的行政强制措施，在实行城市管理综合执法的区域，依法由城市管理综合执法部门实施。
-/

/- 实行城市管理综合执法的区域。本条例规定的行政处罚及相关行政强制措施依法由城市管理综合执法部门实施。 -/
inductive EnforcementMeasure where
  | penaltyUnderOrdinance
  | relatedCompulsoryMeasure
  | other

def integratedDepartmentAssigned
    (integratedArea : Bool) (measure : EnforcementMeasure) : Bool :=
  match measure with
  | .penaltyUnderOrdinance | .relatedCompulsoryMeasure => integratedArea
  | .other => false

theorem coveredMeasuresInIntegratedArea :
    integratedDepartmentAssigned true .penaltyUnderOrdinance = true ∧
    integratedDepartmentAssigned true .relatedCompulsoryMeasure = true := by
  decide

example : integratedDepartmentAssigned true .relatedCompulsoryMeasure = true := by decide
example : integratedDepartmentAssigned false .penaltyUnderOrdinance = false := by decide
example : integratedDepartmentAssigned true .other = false := by decide

end LocalLaw.«广东省».«江门市».«江门市户外广告设施和招牌设置管理条例»
