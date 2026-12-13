import Std

/- 《青岛市城乡规划条例》
青岛市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市城乡规划条例»

/- 原文
第五十九条　历史建筑所有权人无力承担维护和修缮责任时，经双方协商同意，市人民政府可以委托专门机构按照市场评估价格，置换或者收购历史建筑，并依法实施保护。
-/

/- 历史建筑置换或收购。所有权人无力维护修缮且双方协商同意时，可由市政府委托专门机构按市场评估价置换或收购。 -/
def HistoricTransactionAllowed (ownerUnable mutualConsent : Bool)
    (transactionPrice appraisal : Nat) : Prop :=
  ownerUnable = true ∧ mutualConsent = true ∧ transactionPrice = appraisal

theorem consent_for_historic_acquisition (unable consent : Bool) (price appraisal : Nat)
    (h : HistoricTransactionAllowed unable consent price appraisal) : consent = true :=
  h.2.1

example : HistoricTransactionAllowed true true 120 120 := ⟨rfl, rfl, rfl⟩
example : ¬ HistoricTransactionAllowed true true 119 120 := by
  unfold HistoricTransactionAllowed; decide

/- 原文
第七十条　任何单位和个人有权就涉及其利害关系的建设活动是否符合规划要求，向城乡规划主管部门查询或者查阅经批准的城乡规划。依法不得公开的内容除外。
-/

/- 利害关系人的规划查询。查询建设活动是否符合规划或查阅批准规划，须与本人有利害关系且内容可以依法公开。 -/
def MayAccessPlanning (interested relevantRequest legallyConfidential : Bool) : Prop :=
  interested = true ∧ relevantRequest = true ∧ legallyConfidential = false

theorem nondisclosure_exception (interested relevantRequest : Bool) :
    ¬ MayAccessPlanning interested relevantRequest true := fun h => Bool.noConfusion h.2.2

example : MayAccessPlanning true true false := ⟨rfl, rfl, rfl⟩
example : ¬ MayAccessPlanning false true false := by unfold MayAccessPlanning; decide

/- 原文
第七十七条　建设单位向城乡规划主管部门报审的建设项目设计，不符合规划条件以及相关规划要求的，责令改正；仍不改正的，由城乡规划主管部门处设计费百分之二十以上百分之五十以下罚款。
-/

/- 报审设计违规后的罚款。设计不合规划且责令后仍不改，罚款为设计费百分之二十至百分之五十。 -/
def DesignFineAllowed (noncompliant ordered stillUncorrected : Bool)
    (fee fine : Nat) : Prop :=
  noncompliant = true ∧ ordered = true ∧ stillUncorrected = true ∧
    fee ≤ 5 * fine ∧ 2 * fine ≤ fee

theorem design_fine_ceiling (noncompliant ordered stillUncorrected : Bool) (fee fine : Nat)
    (h : DesignFineAllowed noncompliant ordered stillUncorrected fee fine) :
    2 * fine ≤ fee := h.2.2.2.2

example : DesignFineAllowed true true true 100 50 := by unfold DesignFineAllowed; decide
example : ¬ DesignFineAllowed true true true 100 19 := by unfold DesignFineAllowed; decide

end LocalLaw.«山东省».«青岛市».«青岛市城乡规划条例»


/- 《青岛市城乡规划条例》
青岛市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市城乡规划条例».Extra14

/- 原文
第十四条　在城市总体规划确定的中心城区范围内的镇，不再单独编制镇总体规划。
在城市、镇总体规划确定的规划区范围内的村庄，不再单独编制村庄规划。
-/

/- 镇村规划归入上位总体规划。中心城区内镇不单编总体规划，城市镇规划区内村不单编村庄规划 -/
def separatePlanningElimination (town insideDesignatedCentralCity village insideCityOrTownPlanningArea : Bool) : Bool :=
  (town && insideDesignatedCentralCity) || (village && insideCityOrTownPlanningArea)

theorem separatePlanningEliminationBoundary :
    separatePlanningElimination true true true true = true ∧ separatePlanningElimination true false true false = false := by decide

example : separatePlanningElimination true true true true = true := by decide
example : separatePlanningElimination true false true false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市城乡规划条例».Extra14
