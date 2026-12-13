import Std

/- 《湘西土家族苗族自治州生物多样性保护条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州生物多样性保护条例»

/- 原文
第七条　州、县（市）人民政府应当将生物多样性保护内容纳入国民经济社会发展规划和国土空间规划，组织相关部门编制生物多样性保护规划或者行动计划，并公布实施。
-/

/- 州、县（市）人民政府的保护规划职责。保护内容纳入两类规划，组织编制保护规划或行动计划，并公布实施。 -/
def planningDutyMet (inDevelopmentPlan inSpatialPlan protectionPlan actionPlan publishedImplemented : Bool) : Bool :=
  inDevelopmentPlan && inSpatialPlan && (protectionPlan || actionPlan) && publishedImplemented

theorem actionPlanSatisfiesPlanningDuty :
    planningDutyMet true true false true true = true := by decide

example : planningDutyMet true true true false true = true := by decide
example : planningDutyMet true false true true true = false := by decide
example : planningDutyMet true true true false false = false := by decide

/- 原文
第十九条　州人民政府应当按照权限和程序划定生物多样性保护优先区域、生态保护红线，并向社会公布。
生物多样性保护优先区域、生态保护红线的调整应当以加强保护为目的，并按规定报批。
-/

/- 保护优先区域和生态保护红线的调整。调整以加强保护为目的，并按规定报批。 -/
def adjustmentRequirementsMet (strengthensProtection submittedForApproval : Bool) : Bool :=
  strengthensProtection && submittedForApproval

theorem adjustmentRequiresSubmissionForApproval (strengthensProtection : Bool) :
    adjustmentRequirementsMet strengthensProtection false = false := by
  cases strengthensProtection <;> rfl

example : adjustmentRequirementsMet true true = true := by decide
example : adjustmentRequirementsMet false true = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州生物多样性保护条例»


/- 《湘西土家族苗族自治州生物多样性保护条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州生物多样性保护条例».Extra18

/- 原文
第十八条　州人民政府鼓励对重要的原产或者特有的具有重大价值潜力的野生生物遗传资源、农业遗传资源和相关传统知识进行开发研究和可持续利用。
-/

/- 传统知识行政政策。州政府鼓励重要原产或特有资源相关传统知识的可持续利用。 -/
def traditionalKnowledgeSupport18 (prefectureGovernment valuableNativeOrEndemicResource associatedTraditionalKnowledge sustainableUse : Bool) : Bool := prefectureGovernment && valuableNativeOrEndemicResource && associatedTraditionalKnowledge && sustainableUse
theorem traditionalKnowledgeSupport18Positive : traditionalKnowledgeSupport18 true true true true = true := rfl
example : traditionalKnowledgeSupport18 true true true true = true := rfl
example : traditionalKnowledgeSupport18 true false true true = false := rfl

/- 原文
第二十六条　本条例所称生物遗传资源，是指具有遗传功能的生物材料，包括动物、植物和微生物种，以及种以下的分类单元，包括亚种、变种、品种、种质材料，以及生物体的器官、组织、细胞、基因及DNA片段。
本条例所称生物遗传资源相关传统知识，是指在长期的传统生产生活实践中创造、传承和发展的，有利于生物遗传资源保护和可持续利用的知识、技术创新和做法。
本条例所称惠益分享，是指生物遗传资源以及相关传统知识的提供者与使用者遵循事先知情同意原则和共同商定原则，公平公正地分享因利用生物遗传资源以及相关传统知识所产生的惠益。惠益有货币和非货币两种形式。
本条例所称可持续利用，是指依照可持续方式开发利用生物遗传资源以及相关传统知识，并产生经济产品和生态服务，包括生物遗传基因表达和自然代谢衍生的生物化学化合物。
-/

/- 第二、三款。依据事先知情同意与共同商定公平分享货币或非货币惠益。 -/
def benefitSharing26 (provider user benefitsFromUse priorInformedConsent mutuallyAgreed fair equitable cashBenefit noncashBenefit : Bool) : Bool := provider && user && benefitsFromUse && priorInformedConsent && mutuallyAgreed && fair && equitable && (cashBenefit || noncashBenefit)
theorem benefitSharing26Positive : benefitSharing26 true true true true true true true false true = true := rfl
example : benefitSharing26 true true true true true true true false true = true := rfl
example : benefitSharing26 true true true false true true true true false = false := rfl
def relatedTraditionalKnowledge26 (traditionalPractice developedAndTransmitted aidsProtection supportsSustainableUse : Bool) : Bool :=
  traditionalPractice && developedAndTransmitted && aidsProtection && supportsSustainableUse
example : relatedTraditionalKnowledge26 true true true true = true := rfl
example : relatedTraditionalKnowledge26 false true true true = false := rfl

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州生物多样性保护条例».Extra18
