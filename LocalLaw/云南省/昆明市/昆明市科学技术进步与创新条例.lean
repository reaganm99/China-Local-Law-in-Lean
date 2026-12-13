import Std

/- 《昆明市科学技术进步与创新条例》
昆明市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市科学技术进步与创新条例»

/- 原文
第十九条　探索赋予科学技术人员职务科技成果所有权或者长期使用权制度。支持科学技术研究开发机构、高等学校、医疗卫生机构、企业依法依规建立本单位科技成果转化管理及收益分配制度。
-/

/- 第二句。支持所列机构依规建立成果转化管理与收益分配制度。 -/
def innovationTransferInstitutions19 (researchInstitute university healthcareInstitution business lawfulSystem transferManagement revenueDistribution : Bool) : Bool := (researchInstitute || university || healthcareInstitution || business) && lawfulSystem && transferManagement && revenueDistribution
theorem innovationTransferInstitutions19Positive : innovationTransferInstitutions19 false false false true true true true = true := rfl
example : innovationTransferInstitutions19 false false false true true true true = true := rfl
example : innovationTransferInstitutions19 false false false true false true true = false := rfl

/- 原文
第四十六条　利用财政性资金设立的科学技术研究开发机构、高等学校和企业，在推进科技管理改革、开展科学技术研究开发、实施科技成果转化活动过程中，相关负责人锐意创新探索，出现决策失误、偏差，但尽到合理注意义务和监督管理职责，未牟取非法利益的，依法免除其决策责任。
-/

/- 全文。财政资金设立主体的负责人创新决策失误但尽注意监察义务且无非法利益，依法免责。 -/
def researchDecisionExemption46 (publiclyFundedInstitution coveredInnovationActivity responsiblePerson mistakeOrDeviation reasonableCare oversightPerformed illegalBenefit : Bool) : Bool := publiclyFundedInstitution && coveredInnovationActivity && responsiblePerson && mistakeOrDeviation && reasonableCare && oversightPerformed && !illegalBenefit
theorem researchDecisionExemption46Positive : researchDecisionExemption46 true true true true true true false = true := rfl
example : researchDecisionExemption46 true true true true true true false = true := rfl
example : researchDecisionExemption46 true true true true true true true = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市科学技术进步与创新条例»
