import Std

/- 《伊春市废弃食用菌包污染环境防治条例》
伊春市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
-/

namespace LocalLaw.«黑龙江省».«伊春市».«伊春市废弃食用菌包污染环境防治条例»

/- 原文
第一条　为了保护和改善生态环境，防治废弃食用菌包污染环境，促进全市食用菌产业可持续发展，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的生态环境目标。保护生态环境、改善生态环境和推进生态文明建设均为条文明示的立法目的 -/
inductive EcologicalPurpose where
  | protectEnvironment | improveEnvironment | advanceEcologicalCivilization
  | expandTransportCapacity
  deriving DecidableEq

def isStatedEcologicalPurpose : EcologicalPurpose → Bool
  | .protectEnvironment | .improveEnvironment | .advanceEcologicalCivilization => true
  | .expandTransportCapacity => false

theorem protectionAndImprovementArePurposes :
    isStatedEcologicalPurpose .protectEnvironment = true ∧
    isStatedEcologicalPurpose .improveEnvironment = true := by decide

example : isStatedEcologicalPurpose .advanceEcologicalCivilization = true := rfl
example : isStatedEcologicalPurpose .expandTransportCapacity = false := rfl

/- 原文
第八条　市、县（市）区人民政府对在废弃食用菌包污染环境防治工作以及相关的综合利用活动中取得显著成绩的单位和个人，按照国家有关规定给予表彰、奖励。
-/

/- 表彰奖励的行政主体、对象和依据。市、县（市）区人民政府对相关活动中取得显著成绩的单位或个人按照国家有关规定给予表彰奖励 -/
inductive GovernmentLevel where
  | city | county | countyLevelCity | district | township

inductive RecognitionRecipient where
  | organization | individual

def localGovernmentCovered : GovernmentLevel → Bool
  | .city | .county | .countyLevelCity | .district => true
  | .township => false

def recognitionUnderNationalRules (government : GovernmentLevel)
    (_recipient : RecognitionRecipient) (distinguishedAchievementInCoveredWork : Bool) : Bool :=
  localGovernmentCovered government && distinguishedAchievementInCoveredWork

theorem listedGovernmentsRecognizeDistinguishedUnits
    (government : GovernmentLevel) (covered : localGovernmentCovered government = true) :
    recognitionUnderNationalRules government .organization true = true := by
  simp [recognitionUnderNationalRules, covered]

example : recognitionUnderNationalRules .countyLevelCity .individual true = true := rfl
example : recognitionUnderNationalRules .district .individual false = false := rfl
example : recognitionUnderNationalRules .township .organization true = false := rfl

/- 原文
第十条　市、县（市）区人民政府应当将废弃食用菌包污染环境防治工作纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。
-/

/- 年度报告及其受报机关。列明层级的政府须将有关工作纳入环境状况和环境保护目标完成情况年度报告，并向本级人大或其常委会报告 -/
inductive AnnualReportRecipient where
  | peoplesCongress | standingCommittee | otherBody

def satisfiesAnnualReportingRule (government : GovernmentLevel)
    (includesWork inEnvironmentalAnnualReport sameLevel : Bool)
    (recipient : AnnualReportRecipient) : Bool :=
  localGovernmentCovered government && includesWork && inEnvironmentalAnnualReport &&
    sameLevel && (match recipient with
      | .peoplesCongress | .standingCommittee => true
      | .otherBody => false)

theorem annualReportToSameLevelStandingCommittee
    (government : GovernmentLevel) (covered : localGovernmentCovered government = true) :
    satisfiesAnnualReportingRule government true true true .standingCommittee = true := by
  simp [satisfiesAnnualReportingRule, covered]

example : satisfiesAnnualReportingRule .city true true true .peoplesCongress = true := rfl
example : satisfiesAnnualReportingRule .district true true false .standingCommittee = false := rfl

/- 原文
第二十条　违反本条例第十六条、第十七条规定的，由生态环境主管部门、公安机关依照有关法律法规的规定处罚。
-/

/- 转引条号、处罚机关和依据。违反第十六条或第十七条的，由生态环境主管部门、公安机关依有关法律法规处罚 -/
inductive PenaltyAuthority where
  | ecologyAndEnvironment | publicSecurity | other
  deriving DecidableEq

def listedPenaltyAuthorities (violatedArticle : Nat) : List PenaltyAuthority :=
  if violatedArticle = 16 ∨ violatedArticle = 17 then
    [.ecologyAndEnvironment, .publicSecurity]
  else []

def penaltyGovernedByRelevantLaws (violatedArticle : Nat) : Bool :=
  !(listedPenaltyAuthorities violatedArticle).isEmpty

theorem bothReferencedArticlesTriggerPenaltyRule :
    penaltyGovernedByRelevantLaws 16 = true ∧ penaltyGovernedByRelevantLaws 17 = true := by decide

example : listedPenaltyAuthorities 17 = [.ecologyAndEnvironment, .publicSecurity] := by decide
example : penaltyGovernedByRelevantLaws 15 = false := by decide

end LocalLaw.«黑龙江省».«伊春市».«伊春市废弃食用菌包污染环境防治条例»
