import Std

/- 《宁夏回族自治区地名条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2013-07-31，施行日 2013-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区地名条例»

/- 原文
第八条　设区的市、县（市、区）地名主管部门应当会同有关部门编制本行政区域地名规划，报本级人民政府批准后组织实施。
经批准的地名规划，任何单位和个人不得擅自变更；确需变更的，应当报原批准机关批准。
编制城乡规划和专项规划涉及地名的，应当征求地名主管部门的意见。
-/

/- 第八条第二、三款。确需变更已批准地名规划的，报原批准机关批准。城乡规划和专项规划涉及地名的，征求地名主管部门意见。 -/
def approvedPlanChangeAllowed (necessary originalApproval : Bool) : Bool :=
  necessary && originalApproval

def namingAuthorityConsultationRequired (urbanRuralPlan specialPlan involvesPlaceNames : Bool) : Bool :=
  (urbanRuralPlan || specialPlan) && involvesPlaceNames

theorem approved_plan_change_requires_original_approval (necessary originalApproval : Bool) :
    approvedPlanChangeAllowed necessary originalApproval = true →
      necessary = true ∧ originalApproval = true := by
  cases necessary <;> cases originalApproval <;> simp [approvedPlanChangeAllowed]

example : approvedPlanChangeAllowed true true = true := by decide
example : approvedPlanChangeAllowed true false = false := by decide
example : namingAuthorityConsultationRequired false true true = true := by decide
example : namingAuthorityConsultationRequired true false false = false := by decide

/- 原文
第十三条　下列地名在命名、更名前，应当予以公示，并组织论证或者听证：
（一）有重大影响的地名；
（二）列入历史地名保护名录的地名；
（三）历史文化名城、名镇、名村；
（四）风景名胜、文物保护单位；
（五）公众争议较大的地名。
-/

/- 第十三条。五类地名之一命名、更名前，先公示并组织论证或者听证。 -/
def priorPlaceNameProcedureRequired
    (majorImpact protectedHistorical historicSettlement scenicOrCulturalSite disputed : Bool) : Bool :=
  majorImpact || protectedHistorical || historicSettlement || scenicOrCulturalSite || disputed

def priorPlaceNameProcedureSatisfied (required publicized reviewed heard : Bool) : Bool :=
  !required || (publicized && (reviewed || heard))

theorem covered_name_requires_publicity_and_review (publicized reviewed heard : Bool) :
    priorPlaceNameProcedureSatisfied true publicized reviewed heard = true ↔
      publicized = true ∧ (reviewed = true ∨ heard = true) := by
  cases publicized <;> cases reviewed <;> cases heard <;> decide

example : priorPlaceNameProcedureRequired false true false false false = true := by decide
example : priorPlaceNameProcedureSatisfied true true false true = true := by decide
example : priorPlaceNameProcedureSatisfied true false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区地名条例»
