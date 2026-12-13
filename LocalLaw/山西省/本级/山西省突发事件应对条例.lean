import Std

/- 《山西省突发事件应对条例》
山西省人民代表大会常务委员会 · 索引公布日 2012-03-28，施行日 2012-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
-/

namespace LocalLaw.«山西省».«本级».«山西省突发事件应对条例»

/- 原文
第四十二条　县级以上人民政府因应对突发事件采取措施造成公民、法人和其他组织财产损失的，应当按照国家规定给予补偿;国家没有规定的，省人民政府应当制定补偿办法。
-/

/- 应对措施所致财产损失。县级以上政府的应对措施造成财产损失时按国家规定补偿，国家无规定时由省政府制定补偿办法 -/
inductive CompensationRoute where
  | underNationalRules | provincialRulesToBeMade | outsideScope
  deriving DecidableEq

def compensationRoute (coveredGovernment responseMeasure causedPropertyLoss nationalRules : Bool) :
    CompensationRoute :=
  if coveredGovernment && responseMeasure && causedPropertyLoss then
    if nationalRules then .underNationalRules else .provincialRulesToBeMade
  else .outsideScope

theorem provinceSetsCompensationRules :
    compensationRoute true true true false = .provincialRulesToBeMade := by decide

example : compensationRoute true true true true = .underNationalRules := by decide
example : compensationRoute true true false false = .outsideScope := by decide

/- 原文
第四十三条　突发事件发生地受灾人员需要过渡性安置的，县级以上人民政府应当根据实际情况，做好安置工作。
过渡性安置点应当设置在交通便利、方便受灾人员恢复生产和生活的区域，并采取相应的防灾、防疫措施，建设必要的配套基础设施和公共服务设施，保障受灾人员的安全和基本生活需要。
-/

/- 受灾人员过渡性安置。突发事件发生地受灾人员需要过渡性安置时，县级以上政府应结合实际做好安置 -/
def placementDuty (inAffectedLocation disasterAffected needsPlacement : Bool) : Bool :=
  inAffectedLocation && disasterAffected && needsPlacement

theorem affectedPeopleNeedingPlacement (inAffectedLocation disasterAffected needsPlacement : Bool) :
    placementDuty inAffectedLocation disasterAffected needsPlacement = true ↔
      inAffectedLocation = true ∧ disasterAffected = true ∧ needsPlacement = true := by
  cases inAffectedLocation <;> cases disasterAffected <;> cases needsPlacement <;> decide

example : placementDuty true true true = true := by decide
example : placementDuty true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省突发事件应对条例»
