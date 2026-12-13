import Std

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市废弃食用菌菌包污染防治和综合利用条例»

/- 原文
第一条　为了加强废弃食用菌菌包污染防治，促进废弃食用菌菌包综合利用，保障食用菌产业可持续发展，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 第一条立法目的。列出法条明示的四项立法目的。 -/
inductive LegislativeGoal where
  | pollutionPrevention | comprehensiveUse | sustainableIndustry | ecologicalCivilization
  deriving DecidableEq

def legislativeGoals : List LegislativeGoal :=
  [.pollutionPrevention, .comprehensiveUse, .sustainableIndustry, .ecologicalCivilization]

theorem ecologyAndSustainabilityArePurposes :
    LegislativeGoal.ecologicalCivilization ∈ legislativeGoals ∧
    LegislativeGoal.sustainableIndustry ∈ legislativeGoals := by decide

example : LegislativeGoal.pollutionPrevention ∈ legislativeGoals := by decide
example : legislativeGoals ≠ [LegislativeGoal.comprehensiveUse] := by decide

/- 原文
第三条　废弃食用菌菌包污染防治坚持减量化、资源化和无害化的原则，加强产生、收集、贮存、运输、利用、处置等全过程管控。
-/

/- 第三条前段原则。列出法条明示的三项原则。 -/
inductive PreventionPrinciple where
  | reduction | resourceUtilization | harmlessness
  deriving DecidableEq

def preventionPrinciples : List PreventionPrinciple :=
  [.reduction, .resourceUtilization, .harmlessness]

theorem reductionAndHarmlessnessArePrinciples :
    PreventionPrinciple.reduction ∈ preventionPrinciples ∧
    PreventionPrinciple.harmlessness ∈ preventionPrinciples := by decide

example : PreventionPrinciple.resourceUtilization ∈ preventionPrinciples := by decide
example : preventionPrinciples ≠ [PreventionPrinciple.resourceUtilization] := by decide

/- 原文
第六条　市人民政府生态环境主管部门对本市行政区域废弃食用菌菌包污染防治工作实施统一监督管理。
市、县（市）区人民政府农业农村主管部门负责指导废弃食用菌菌包回收利用体系建设，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置废弃食用菌菌包，加强监督管理，防止污染环境。
市、县（市）区人民政府发展改革、财政、工业和信息化、自然资源、林业草原、水务、公安等有关部门，在各自职责范围内对废弃食用菌菌包污染防治工作实施监督管理。
-/

/- 第六条第一款及第三款。统一监督管理限于本市行政区域，由市政府生态环境主管部门负责。有关部门按各自职责监督管理。 -/
inductive OversightAssignment where
  | unified | withinAssignedDuties | noneUnderTheseParagraphs
  deriving DecidableEq

def oversightAssignment (withinCity municipalEnvironment otherDepartmentInScope : Bool) :
    OversightAssignment :=
  if !withinCity then .noneUnderTheseParagraphs
  else if municipalEnvironment then .unified
  else if otherDepartmentInScope then .withinAssignedDuties
  else .noneUnderTheseParagraphs

theorem municipalEnvironmentDepartmentHasUnifiedOversight (otherDepartmentInScope : Bool) :
    oversightAssignment true true otherDepartmentInScope = .unified := by
  rfl

example : oversightAssignment true false true = .withinAssignedDuties := by decide
example : oversightAssignment false true true ≠ .unified := by decide

/- 原文
第十五条　鼓励、支持社会资本参与废弃食用菌菌包污染防治和综合利用。
鼓励行业协会结合当地实际设立食用菌产业发展、废弃食用菌菌包污染防治和综合利用等专项基金。
鼓励、支持生产食用菌菌包的企业集中回收利用、处置废弃食用菌菌包。
-/

/- 第十五条第一款及第二款。鼓励、支持社会资本参与条例所涉工作，鼓励行业协会结合当地实际设立相关专项基金。 -/
inductive ParticipationPolicy where
  | encourageSocialCapital | supportSocialCapital | encourageLocallyInformedAssociationFund
  deriving DecidableEq

def participationPolicies : List ParticipationPolicy :=
  [.encourageSocialCapital, .supportSocialCapital, .encourageLocallyInformedAssociationFund]

theorem localAssociationFundIsEncouraged :
    ParticipationPolicy.encourageLocallyInformedAssociationFund ∈ participationPolicies := by decide

example : ParticipationPolicy.supportSocialCapital ∈ participationPolicies := by decide
example : participationPolicies ≠ [ParticipationPolicy.encourageSocialCapital] := by decide

/- 原文
第十六条　对符合国家和省贷款贴息补助、税收优惠、资金补贴等政策支持的废弃食用菌菌包污染防治和综合利用项目，生态环境、农业农村、发展改革、工业和信息化等主管部门应当为有关单位和其他生产经营者提供享受政策的指导和帮助。
-/

/- 第十六条政策指导和帮助。有关主管部门须向符合国家和省有关政策支持条件的项目所涉单位和其他生产经营者提供享受政策的指导和帮助。 -/
def policyAssistanceRequired (competentDepartment eligibleProject relevantRecipient : Bool) : Bool :=
  competentDepartment && eligibleProject && relevantRecipient

theorem eligibleProjectReceivesPolicyAssistance :
    policyAssistanceRequired true true true = true := by decide

example : policyAssistanceRequired true true false = false := by decide
example : policyAssistanceRequired true false true = false := by decide

/- 原文
第二十二条　生产食用菌菌包的企业和其他生产经营者，应当建立食用菌菌包生产经营台账，如实载明生产销售食用菌菌包的时间、数量、流向等信息。
产生、贮存、利用、处置废弃食用菌菌包的单位和其他生产经营者，应当建立废弃食用菌菌包管理台账，如实载明废弃食用菌菌包产生、贮存、利用或者处置的时间、数量、方式等信息。
村民委员会可以根据需要为在本村种植的食用菌种植户代建废弃食用菌菌包管理台账。
-/

/- 第二十二条第三款村民委员会代建权限。村民委员会可以根据需要，为在本村种植的食用菌种植户代建相关管理台账。 -/
def committeeMayKeepLedger (villageCommittee needed growerInVillage : Bool) : Bool :=
  villageCommittee && needed && growerInVillage

theorem committeeMayKeepLocalGrowerLedgerWhenNeeded :
    committeeMayKeepLedger true true true = true := by decide

example : committeeMayKeepLedger true false true = false := by decide
example : committeeMayKeepLedger true true false = false := by decide

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市废弃食用菌菌包污染防治和综合利用条例»
