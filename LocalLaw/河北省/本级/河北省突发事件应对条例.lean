import Std

/- 《河北省突发事件应对条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a8cc35b8c
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
-/

namespace LocalLaw.«河北省».«本级».«河北省突发事件应对条例»

/- 原文
第八条　本省对突发事件应对工作实行行政领导负责制和责任追究制，并将突发事件应对工作纳入县级以上人民政府对有关部门和下级人民政府的年度绩效考核范围。
-/

/- 年度绩效考核的主体和对象。县级以上人民政府对有关部门和下级人民政府作年度绩效考核时，将突发事件应对工作纳入考核范围 -/
inductive AssessmentTarget where
  | relevantDepartment
  | lowerGovernment
  | other
  deriving DecidableEq

def includesEmergencyResponse (atLeastCounty annual : Bool) (target : AssessmentTarget) : Bool :=
  atLeastCounty && annual &&
    (decide (target = .relevantDepartment) || decide (target = .lowerGovernment))

theorem assessmentIncludesBothTargets :
    includesEmergencyResponse true true .relevantDepartment = true ∧
    includesEmergencyResponse true true .lowerGovernment = true := by decide

example : includesEmergencyResponse true true .lowerGovernment = true := by decide
example : includesEmergencyResponse true false .relevantDepartment = false := by decide

/- 原文
第四十五条　公民参加应急救援工作或者受指派协助维护社会秩序期间，其在本单位的工资和福利待遇不变。没有工作单位的，由突发事件发生地人民政府或者有关部门给予食宿安排或者适当补助。
-/

/- 参加或受指派人员的待遇。公民参加应急救援或者受指派协助维护秩序期间，有工作单位的保留工资福利，无工作单位的由事发地人民政府或者有关部门安排食宿或者给予适当补助 -/
inductive ParticipantBenefit where
  | retainedPayAndBenefits
  | lodgingAndMealsOrAppropriateSubsidy
  deriving DecidableEq

def participantBenefit (inRescue assignedToAssist hasEmployer : Bool) :
    Option ParticipantBenefit :=
  if inRescue || assignedToAssist then
    if hasEmployer then some .retainedPayAndBenefits
    else some .lodgingAndMealsOrAppropriateSubsidy
  else none

theorem participationBenefitsByEmployment (inRescue assignedToAssist : Bool)
    (h : (inRescue || assignedToAssist) = true) :
    participantBenefit inRescue assignedToAssist true = some .retainedPayAndBenefits ∧
    participantBenefit inRescue assignedToAssist false = some .lodgingAndMealsOrAppropriateSubsidy := by
  simp [participantBenefit, h]

example : participantBenefit false true false = some .lodgingAndMealsOrAppropriateSubsidy := by decide
example : participantBenefit false false true = none := by decide

end LocalLaw.«河北省».«本级».«河北省突发事件应对条例»
