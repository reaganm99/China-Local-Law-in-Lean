import Std

/- 《百色市德保矮马遗传资源保护与利用条例》
百色市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市德保矮马遗传资源保护与利用条例»

/- 原文
第一条　为了加强德保矮马遗传资源保护与利用，根据《中华人民共和国畜牧法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的与依据。立法目的涵盖保护和利用，并以畜牧法等法律法规为依据、结合本市实际。 -/
def ponyEnactmentBasisRule (protectResources useResources statutoryBasis localConditions : Bool) : Bool := protectResources && useResources && statutoryBasis && localConditions

theorem ponyEnactmentBasis (protectResources useResources statutoryBasis localConditions : Bool) (h : ponyEnactmentBasisRule protectResources useResources statutoryBasis localConditions = true) : localConditions = true := by
  cases localConditions <;> simp_all [ponyEnactmentBasisRule]

example : ponyEnactmentBasisRule true true true true = true := by decide
example : ponyEnactmentBasisRule true true true false = false := by decide

/- 原文
第三条　德保矮马遗传资源的保护与利用应当坚持政府主导、多元参与、保护优先、合理利用、可持续发展的原则。
-/

/- 保护与利用的原则。实行政府主导、多元参与、保护优先、合理利用、可持续发展。 -/
def ponyGovernancePrinciplesRule (governmentLed diverseParticipation conservationFirst reasonableUse sustainableDevelopment : Bool) : Bool := governmentLed && diverseParticipation && conservationFirst && reasonableUse && sustainableDevelopment

theorem ponyGovernancePrinciples (governmentLed diverseParticipation conservationFirst reasonableUse sustainableDevelopment : Bool) (h : ponyGovernancePrinciplesRule governmentLed diverseParticipation conservationFirst reasonableUse sustainableDevelopment = true) : sustainableDevelopment = true := by
  cases sustainableDevelopment <;> simp_all [ponyGovernancePrinciplesRule]

example : ponyGovernancePrinciplesRule true true true true true = true := by decide
example : ponyGovernancePrinciplesRule true true true true false = false := by decide

/- 原文
第六条　百色市、德保县人民政府应当严格实行畜禽遗传资源保护制度，采取活体保种与遗传材料保存相结合的方式，加强德保矮马遗传资源保护。
-/

/- 市县政府施行制度义务。百色市和德保县人民政府应严格实行畜禽遗传资源保护制度。 -/
def ponyProtectionSystemRule (isBaiseGovernment isDebaoGovernment implementsProtectionSystem : Bool) : Bool := !(isBaiseGovernment || isDebaoGovernment) || implementsProtectionSystem

theorem ponyProtectionSystem (isBaiseGovernment isDebaoGovernment implementsProtectionSystem : Bool) (h : isDebaoGovernment = true) : ponyProtectionSystemRule isBaiseGovernment isDebaoGovernment implementsProtectionSystem = implementsProtectionSystem := by
  simp [ponyProtectionSystemRule, h]

example : ponyProtectionSystemRule true false true = true := by decide
example : ponyProtectionSystemRule false true false = false := by decide

/- 原文
第七条　百色市、德保县人民政府农业农村主管部门应当加强德保矮马遗传资源登记管理，定期组织开展德保矮马遗传资源调查与统计工作，掌握德保矮马种群规模、质量、结构、分布等基础信息。
-/

/- 农业农村主管部门登记调查职责。加强登记管理，定期组织调查和统计。 -/
def ponyRegistrationSurveyRule (registrationManaged periodicSurvey periodicStatistics : Bool) : Bool := registrationManaged && periodicSurvey && periodicStatistics

theorem ponyRegistrationSurvey (registrationManaged periodicSurvey periodicStatistics : Bool) (h : ponyRegistrationSurveyRule registrationManaged periodicSurvey periodicStatistics = true) : periodicStatistics = true := by
  cases periodicStatistics <;> simp_all [ponyRegistrationSurveyRule]

example : ponyRegistrationSurveyRule true true true = true := by decide
example : ponyRegistrationSurveyRule true true false = false := by decide

/- 原文
第十三条　鼓励和支持高等学校、科研机构、企业加强德保矮马遗传资源保护与利用的研究，推动研究成果的转化应用。
-/

/- 成果转化的政策支持。鼓励和支持高校、科研机构、企业开展有关研究并推动成果转化应用。 -/
def ponyResearchSupportRule (encouraged supported promotesApplication : Bool) : Bool := encouraged && supported && promotesApplication

theorem ponyResearchSupport (encouraged supported promotesApplication : Bool) (h : ponyResearchSupportRule encouraged supported promotesApplication = true) : promotesApplication = true := by
  cases promotesApplication <;> simp_all [ponyResearchSupportRule]

example : ponyResearchSupportRule true true true = true := by decide
example : ponyResearchSupportRule true true false = false := by decide

/- 原文
第十六条　鼓励和支持涉马行业协会依法参与德保矮马遗传资源保护与利用，发挥其在行业服务、行业自律和行业协调等方面的作用。
-/

/- 涉马行业协会参与的政策支持。鼓励和支持涉马行业协会依法参与保护与利用。 -/
def ponyAssociationParticipationRule (isEquineAssociation encouraged supported lawfulParticipation : Bool) : Bool := isEquineAssociation && encouraged && supported && lawfulParticipation

theorem ponyAssociationParticipation (isEquineAssociation encouraged supported lawfulParticipation : Bool) (h : ponyAssociationParticipationRule isEquineAssociation encouraged supported lawfulParticipation = true) : lawfulParticipation = true := by
  cases lawfulParticipation <;> simp_all [ponyAssociationParticipationRule]

example : ponyAssociationParticipationRule true true true true = true := by decide
example : ponyAssociationParticipationRule true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市德保矮马遗传资源保护与利用条例»
