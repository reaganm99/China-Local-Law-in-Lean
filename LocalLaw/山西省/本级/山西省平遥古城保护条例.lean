import Std

/- 《山西省平遥古城保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-12-03
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
-/

namespace LocalLaw.«山西省».«本级».«山西省平遥古城保护条例»

/- 原文
第十三条　古城区内除下列情形外，不得新增加建筑物，不得改建、扩建二层以上建筑物，不得建设地下空间：
（一）古城保护规划确定为改造片区；
（二）基础设施和公共服务设施建设需要；
（三）原址曾有传统建筑，经论证可以复原，且不影响相邻关系。
-/

/- 古城区内列举建设行为的复原例外。在没有改造片区和设施建设事由时，传统建筑复原须满足原址、论证和相邻关系三个条件 -/
def constructionException (renewalArea facilityNeed priorTraditionalBuilding
    assessedRestorable preservesNeighborRelations : Bool) : Bool :=
  renewalArea || facilityNeed ||
    (priorTraditionalBuilding && assessedRestorable && preservesNeighborRelations)

theorem neighborImpactBlocksRestorationException (prior assessed : Bool) :
    constructionException false false prior assessed false = false := by
  cases prior <;> cases assessed <;> decide

example : constructionException false false true true true = true := by decide
example : constructionException false false true false true = false := by decide
example : constructionException true false false false false = true := by decide

/- 原文
第三十一条　公民、法人和其他组织自愿投资保护和修缮市、县级文物保护单位、未定级的不可移动文物、历史建筑的，在不改变所有权的前提下，可以依法享有一定期限的使用权。
-/

/- 社会投资保护修缮的使用权。合格主体自愿投资保护和修缮列举对象并维持所有权时，可以依法享有一定期限的使用权 -/
inductive HeritageObject where
  | municipalOrCountyProtected
  | ungradedImmovableRelic
  | historicBuilding
  | other

def eligibleForTermUse (object : HeritageObject)
    (voluntaryProtectionAndRepairInvestment ownershipUnchanged : Bool) : Bool :=
  match object with
  | .municipalOrCountyProtected | .ungradedImmovableRelic | .historicBuilding =>
    voluntaryProtectionAndRepairInvestment && ownershipUnchanged
  | .other => false

theorem changedOwnershipBarsConditionalUse (object : HeritageObject) :
    eligibleForTermUse object true false = false := by
  cases object <;> decide

example : eligibleForTermUse .historicBuilding true true = true := by decide
example : eligibleForTermUse .other true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省平遥古城保护条例»
