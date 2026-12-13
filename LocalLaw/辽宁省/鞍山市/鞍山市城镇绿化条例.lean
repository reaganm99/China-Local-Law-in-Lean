import Std

/- 《鞍山市城镇绿化条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2018-12-05，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市城镇绿化条例»

/- 原文
第三十条　符合下列条件之一的树木，经城镇绿化行政主管部门批准，树木所有者应当及时砍伐、更新、移植；按照有关规定需要缴纳补偿费的，还应当缴纳补偿费：
（一）树木发生严重病虫害，已无法挽救或者自然枯死的；
（二）树木严重倾斜，妨碍交通或者危及人身、建筑物或其他设施安全的；
（三）树龄、树貌已达到更新期的；
（四）发生检疫性病虫害，可能危及其他植物的；
（五）因树木生长抚育需要的；
（六）建设工程用地范围内无法保留的；
（七）法律、法规规定的其他情形。
-/

/- 符合列举情形并经主管部门批准的树木及其所有者。严重病虫害无法挽救或自然枯死、严重倾斜且有法定影响、达到更新期、检疫性病虫害可能危及其他植物、抚育需要、工程用地内无法保留或法律法规规定的其他情形，任一项可满足情形门槛。经批准后触发及时处置义务，按有关规定需缴费的还须缴费。 -/
structure TreeConditionFacts where
  severeUnrecoverablePestOrDisease : Bool
  naturallyDead : Bool
  severelyLeaning : Bool
  obstructsTrafficOrEndangersSafety : Bool
  dueForRenewal : Bool
  quarantinePestOrDisease : Bool
  mayEndangerOtherPlants : Bool
  cultivationNeeds : Bool
  cannotRetainOnProjectSite : Bool
  otherStatutoryCondition : Bool

def treeEligibleForAction (facts : TreeConditionFacts) : Bool :=
  facts.severeUnrecoverablePestOrDisease || facts.naturallyDead ||
    (facts.severelyLeaning && facts.obstructsTrafficOrEndangersSafety) ||
    facts.dueForRenewal || (facts.quarantinePestOrDisease && facts.mayEndangerOtherPlants) ||
    facts.cultivationNeeds || facts.cannotRetainOnProjectSite || facts.otherStatutoryCondition

def treeOwnerActionRequired (facts : TreeConditionFacts) (approved : Bool) : Bool :=
  treeEligibleForAction facts && approved

def treeOwnerFeeRequired (facts : TreeConditionFacts) (approved feeRequiredByRules : Bool) : Bool :=
  treeOwnerActionRequired facts approved && feeRequiredByRules

theorem approvedEligibleTreeRequiresBothWhenFeeApplicable (facts : TreeConditionFacts)
    (eligible : treeEligibleForAction facts = true) :
    treeOwnerActionRequired facts true = true ∧ treeOwnerFeeRequired facts true true = true := by
  simp [treeOwnerFeeRequired, treeOwnerActionRequired, eligible]

example : treeOwnerFeeRequired
    ⟨false, true, false, false, false, false, false, false, false, false⟩ true true = true := by decide
example : treeOwnerActionRequired
    ⟨false, false, true, false, false, false, false, false, false, false⟩ true = false := by decide
example : treeOwnerFeeRequired
    ⟨false, true, false, false, false, false, false, false, false, false⟩ false true = false := by decide

/- 原文
第三十七条　城镇绿地管理单位，必须加强责任区的护林防火工作，落实安全防范措施，及时发现和消除隐患，杜绝火灾事故的发生。
-/

/- 城镇绿地管理单位及其责任区。管理单位须在责任区加强护林防火、落实防范措施并及时发现和消除隐患，以防止火灾事故。 -/
def greenSpaceFirePreventionCompliance
    (forestFireWorkStrengthened precautionsImplemented
      hazardsIdentifiedPromptly hazardsRemovedPromptly : Bool) : Bool :=
  forestFireWorkStrengthened && precautionsImplemented &&
    hazardsIdentifiedPromptly && hazardsRemovedPromptly

theorem failureToRemoveHazardsDefeatsFirePreventionCompliance
    (forestFireWorkStrengthened precautionsImplemented : Bool) :
    greenSpaceFirePreventionCompliance forestFireWorkStrengthened precautionsImplemented true false =
      false := by
  simp [greenSpaceFirePreventionCompliance]

example : greenSpaceFirePreventionCompliance true true true true = true := by decide
example : greenSpaceFirePreventionCompliance true true true false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市城镇绿化条例»
