import Std

/- 《辽宁省突发事件应对条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省突发事件应对条例»

/- 原文
第十条　市、县人民政府突发事件总体应急预案、专项应急预案以及乡镇人民政府的应急预案，经本级人民政府批准，报上一级人民政府备案；部门应急预案报本级人民政府备案；街道办事处的应急预案报区人民政府备案；直接涉及公共安全的企业事业单位的应急预案，分别报当地人民政府和上级主管部门备案。
-/

/- 预案的批准与备案机关。市、县人民政府总体及专项预案、乡镇政府预案先经本级政府批准，再报上一级政府备案。部门预案报本级政府备案，街道办事处预案报区政府备案，直接涉及公共安全的企业事业单位预案报当地政府及上级主管部门备案。 -/
inductive FilingPlan where
  | cityOrCountyOverallOrSpecial | township | department | streetOffice | directPublicSafetyUnit
  deriving DecidableEq

inductive FilingAuthority where
  | nextHigherGovernment | sameLevelGovernment | districtGovernment
  | localGovernment | supervisingDepartment
  deriving DecidableEq

def requiresSameLevelApproval : FilingPlan → Bool
  | .cityOrCountyOverallOrSpecial | .township => true
  | _ => false

def filingAuthorities : FilingPlan → List FilingAuthority
  | .cityOrCountyOverallOrSpecial | .township => [.nextHigherGovernment]
  | .department => [.sameLevelGovernment]
  | .streetOffice => [.districtGovernment]
  | .directPublicSafetyUnit => [.localGovernment, .supervisingDepartment]

theorem publicSafetyUnitFilesWithBothAuthorities :
    FilingAuthority.localGovernment ∈ filingAuthorities .directPublicSafetyUnit ∧
    FilingAuthority.supervisingDepartment ∈ filingAuthorities .directPublicSafetyUnit := by decide

example : requiresSameLevelApproval .township = true ∧
    FilingAuthority.nextHigherGovernment ∈ filingAuthorities .township := by decide
example : FilingAuthority.nextHigherGovernment ∉ filingAuthorities .streetOffice := by decide

/- 原文
第四十三条　公民作为志愿者参加应急救援工作或者受指派协助维护社会秩序期间，其在本单位的工资和福利待遇不变。没有工作单位的，由突发事件发生地人民政府或者其有关部门给予食宿安排或者适当补助。
-/

/- 志愿者和受指派公民的待遇。公民以志愿者身份参加应急救援或者受指派协助维持社会秩序期间，有工作单位的保持工资福利，无工作单位的由事发地政府或者有关部门安排食宿或者给予适当补助。 -/
inductive ParticipantTreatment where
  | wageAndBenefitsPreserved | mealsAndLodgingOrAppropriateSubsidy
  deriving DecidableEq

def participantTreatment (volunteer assigned hasWorkUnit : Bool) :
    Option ParticipantTreatment :=
  if volunteer || assigned then
    if hasWorkUnit then some .wageAndBenefitsPreserved
    else some .mealsAndLodgingOrAppropriateSubsidy
  else none

theorem unaffiliatedParticipantGetsSupport (volunteer assigned : Bool)
    (eligible : volunteer = true ∨ assigned = true) :
    participantTreatment volunteer assigned false =
      some .mealsAndLodgingOrAppropriateSubsidy := by
  rcases eligible with h | h
  · simp [participantTreatment, h]
  · simp [participantTreatment, h]

example : participantTreatment false true true = some .wageAndBenefitsPreserved := rfl
example : participantTreatment true false false = some .mealsAndLodgingOrAppropriateSubsidy := rfl
example : participantTreatment false false false = none := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省突发事件应对条例»
