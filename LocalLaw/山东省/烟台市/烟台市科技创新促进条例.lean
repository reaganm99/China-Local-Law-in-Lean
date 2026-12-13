import Std

/- 《烟台市科技创新促进条例》
烟台市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市科技创新促进条例»

/- 原文
第二十一条　支持利用财政性资金设立的科学技术研究开发机构、高等学校等对本单位的职务科技成果实行单列管理，符合规定条件的可以不纳入国有资产保值增值考核范围。
-/

/- 职务科技成果可不纳入国有资产保值增值考核的条件。财政性资金设立的适用单位的本单位职务科技成果须符合规定条件，才可适用不纳入考核的规定。 -/
def assessmentExclusionComplete (eligiblePubliclyFundedEntity ownOfficialResearchResult prescribedConditionsMet : Bool) : Bool :=
  eligiblePubliclyFundedEntity && ownOfficialResearchResult && prescribedConditionsMet

theorem assessmentExclusionRequiresPrescribedConditionsMet (eligiblePubliclyFundedEntity ownOfficialResearchResult prescribedConditionsMet : Bool)
    (h : assessmentExclusionComplete eligiblePubliclyFundedEntity ownOfficialResearchResult prescribedConditionsMet = true) : prescribedConditionsMet = true := by
  cases prescribedConditionsMet <;> simp [assessmentExclusionComplete] at *

example : assessmentExclusionComplete true true true = true := by decide
example : assessmentExclusionComplete true true false = false := by decide

/- 原文
第三十二条　市、区（市）人民政府应当统筹加强实验室体系建设，支持和推动全国重点实验室、省实验室、省重点实验室建设，高水平建设市重点实验室。
市人民政府及其有关部门应当积极争取、支持国家实验室（基地）在本市布局建设。
全国重点实验室、省实验室、省重点实验室、市重点实验室应当强化任务导向，创新管理与运营机制，开展高水平基础研究和关键核心技术攻关，产出重大科技创新成果。
-/

/- 市、区（市）人民政府实验室建设职责。政府应统筹加强实验室体系建设，并高水平建设市重点实验室。 -/
def labPlanningComplete (systemPlanningStrengthened municipalKeyLabsBuiltToHighStandard : Bool) : Bool :=
  systemPlanningStrengthened && municipalKeyLabsBuiltToHighStandard

theorem labPlanningRequiresMunicipalKeyLabsBuiltToHighStandard (systemPlanningStrengthened municipalKeyLabsBuiltToHighStandard : Bool)
    (h : labPlanningComplete systemPlanningStrengthened municipalKeyLabsBuiltToHighStandard = true) : municipalKeyLabsBuiltToHighStandard = true := by
  cases municipalKeyLabsBuiltToHighStandard <;> simp [labPlanningComplete] at *

example : labPlanningComplete true true = true := by decide
example : labPlanningComplete true false = false := by decide

/- 原文
第六十九条　对探索性强、研究风险高的科技项目，原始科研记录等证明科技人员已经履行勤勉尽责义务仍不能完成的，予以免责，不影响其继续申请利用财政性资金设立的科技项目。
利用财政性资金设立的科学技术研究开发机构、高等学校和企业，在推进科技管理改革、开展科学技术研究开发、实施科技成果转化活动过程中，相关负责人锐意创新探索，出现决策失误、偏差，但尽到合理注意义务和监督管理职责，未牟取非法利益的，免除其决策责任。
-/

/- 探索性强且研究风险高的科技项目未完成时的免责。项目未完成时，原始科研记录等须证明科技人员已经勤勉尽责，方适用本款免责。 -/
def researchExemptionComplete (highlyExploratory highResearchRisk incomplete documentedDueDiligence : Bool) : Bool :=
  highlyExploratory && highResearchRisk && incomplete && documentedDueDiligence

theorem researchExemptionRequiresDocumentedDueDiligence (highlyExploratory highResearchRisk incomplete documentedDueDiligence : Bool)
    (h : researchExemptionComplete highlyExploratory highResearchRisk incomplete documentedDueDiligence = true) : documentedDueDiligence = true := by
  cases documentedDueDiligence <;> simp [researchExemptionComplete] at *

example : researchExemptionComplete true true true true = true := by decide
example : researchExemptionComplete true true true false = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市科技创新促进条例»
