import Std

/- 《山西省整沟治理促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-12-09，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
-/

namespace LocalLaw.«山西省».«本级».«山西省整沟治理促进条例»

/- 原文
第八条　整沟治理可以通过开展全域土地综合整治，实施农用地整理、建设用地整理、生态保护修复、土地复垦等，促进耕地保护和土地集约节约利用，改善生态环境。
-/

/- 全域土地综合整治路径。列举四种可用于整沟治理的整治活动 -/
inductive LandMeasure where
  | farmland | constructionLand | ecologicalRestoration | reclamation | other
  deriving DecidableEq

def listedLandMeasure (measure : LandMeasure) : Bool :=
  measure == .farmland || measure == .constructionLand ||
    measure == .ecologicalRestoration || measure == .reclamation

theorem listedLandMeasures :
    listedLandMeasure .farmland = true ∧ listedLandMeasure .constructionLand = true ∧
      listedLandMeasure .ecologicalRestoration = true ∧ listedLandMeasure .reclamation = true := by
  decide

example : listedLandMeasure .reclamation = true := by decide
example : listedLandMeasure .other = false := by decide

/- 原文
第二十一条　县级以上人民政府及其有关部门在整沟治理促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任；对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 整沟治理职责追究。适用主体在整沟治理促进工作中不履职或不正确履职，触发依法追责 -/
def accountabilityApplies (coveredAuthority promotionWork omitted improper : Bool) : Bool :=
  coveredAuthority && promotionWork && (omitted || improper)

theorem improperPerformanceTriggersAccountability (omitted : Bool) :
    accountabilityApplies true true omitted true = true := by
  cases omitted <;> decide

example : accountabilityApplies true true true false = true := by decide
example : accountabilityApplies true false true false = false := by decide
example : accountabilityApplies true true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省整沟治理促进条例»
