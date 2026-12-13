import Std

/- 《济南市森林资源保护管理办法》
济南市人民代表大会常务委员会 · 索引公布日 2012-05-31
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
-/

namespace LocalLaw.«山东省».«济南市».«济南市森林资源保护管理办法»

/- 原文
第七条　国家所有和集体所有的林地、森林、林木，个人使用的林地和所有的林木，由所在地县（市、区）人民政府登记造册，确认所有权或者使用权，发放林权证书。跨县（市、区）行政区域的林地和林木，由市人民政府确权发证。
-/

/- 全条。所列林权通常由所在地县级政府登记确认并发证；跨县级行政区域的林地、林木由市政府确权发证。 -/
inductive ForestProperty where
  | forestLand | forest | trees
  deriving DecidableEq

inductive CertifyingGovernment where
  | localCountyLevel | municipal
  deriving DecidableEq

def certifyingGovernment (property : ForestProperty) (crossesCountyBoundary : Bool) :
    CertifyingGovernment :=
  match property with
  | .forestLand | .trees => if crossesCountyBoundary then .municipal else .localCountyLevel
  | .forest => .localCountyLevel

theorem crossCountyLandAndTreesCertifiedByCity :
    certifyingGovernment .forestLand true = .municipal ∧
    certifyingGovernment .trees true = .municipal := by decide

example : certifyingGovernment .forestLand false = .localCountyLevel := by decide
example : certifyingGovernment .forest true ≠ .municipal := by decide

/- 原文
第二十三条　森林、林木发生森林检疫病虫害或大面积森林疫情时，市人民政府应划定疫区、保护区，采取紧急除治措施，防止疫情蔓延，做好救灾工作。
-/

/- 市人民政府划定区域的职责。出现条文所述任一情形时，市人民政府须划定疫区和保护区。 -/
def satisfiesAreaDesignationRequirement
    (quarantineIncident widespreadIncident affectedAreaDesignated protectionAreaDesignated : Bool) :
    Bool :=
  !(quarantineIncident || widespreadIncident) ||
    (affectedAreaDesignated && protectionAreaDesignated)

theorem eitherForestEmergencyTriggersBothDesignations
    (quarantineIncident widespreadIncident affectedArea protectionArea : Bool)
    (trigger : (quarantineIncident || widespreadIncident) = true) :
    satisfiesAreaDesignationRequirement quarantineIncident widespreadIncident affectedArea
      protectionArea = (affectedArea && protectionArea) := by
  simp [satisfiesAreaDesignationRequirement, trigger]

example : satisfiesAreaDesignationRequirement false true true true = true := by decide
example : satisfiesAreaDesignationRequirement true false true false = false := by decide

end LocalLaw.«山东省».«济南市».«济南市森林资源保护管理办法»
