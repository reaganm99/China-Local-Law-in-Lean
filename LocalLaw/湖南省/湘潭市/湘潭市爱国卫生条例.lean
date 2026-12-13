import Std

/- 《湘潭市爱国卫生条例》
湘潭市人民代表大会常务委员会 · 索引公布日 2019-08-05，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市爱国卫生条例»

/- 原文
第二十六条　市、县（市、区）爱卫会应当根据本辖区人口分布、病媒生物密度、传染病流行等情况确定病媒生物重点预防控制地区、场所，并提出具体的预防控制目标和要求。
-/

/- 市、县（市、区）爱卫会的行政职责。爱卫会根据本辖区有关情况确定重点预防控制地区和场所，并提出具体目标和要求 -/
def article26DutiesCompleted (localConditionsConsidered priorityAreasIdentified
    prioritySitesIdentified specificGoalsSet specificRequirementsSet : Bool) : Bool :=
  localConditionsConsidered && priorityAreasIdentified && prioritySitesIdentified &&
    specificGoalsSet && specificRequirementsSet

theorem article26_missingRequirements (localConditionsConsidered priorityAreasIdentified
    prioritySitesIdentified specificGoalsSet : Bool) :
    article26DutiesCompleted localConditionsConsidered priorityAreasIdentified
      prioritySitesIdentified specificGoalsSet false = false := by
  simp [article26DutiesCompleted]

example : article26DutiesCompleted true true true true true = true := by decide
example : article26DutiesCompleted false true true true true = false := by decide
example : article26DutiesCompleted true true false true true = false := by decide

/- 原文
第三十条　市、县（市、区）疾病预防控制机构应当制定病媒生物控制应急处置机制，建立专门的应急队伍，储备相应的应急物资，应对病媒生物的突发事件。
-/

/- 市、县（市、区）疾病预防控制机构的应急准备职责。为应对突发事件，该机构应制定应急处置机制、建立专门应急队伍并储备相应应急物资 -/
def article30PreparationCompleted (mechanismEstablished dedicatedTeamEstablished
    correspondingSuppliesStocked : Bool) : Bool :=
  mechanismEstablished && dedicatedTeamEstablished && correspondingSuppliesStocked

theorem article30_missingDedicatedTeam (mechanismEstablished
    correspondingSuppliesStocked : Bool) :
    article30PreparationCompleted mechanismEstablished false
      correspondingSuppliesStocked = false := by
  simp [article30PreparationCompleted]

example : article30PreparationCompleted true true true = true := by decide
example : article30PreparationCompleted true true false = false := by decide
example : article30PreparationCompleted false true true = false := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市爱国卫生条例»
