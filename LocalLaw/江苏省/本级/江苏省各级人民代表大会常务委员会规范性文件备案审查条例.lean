import Std

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
-/

namespace LocalLaw.«江苏省».«本级».«江苏省各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第十六条　国家机关、社会团体、企业事业组织和公民对本条例第十条、第十一条所列规范性文件，可以向接收备案的人民代表大会常务委员会提出审查建议。
审查建议应当包括建议审查的规范性文件名称、建议审查的事项和理由。
审查建议应当书面提出，注明审查建议提出人的基本信息、联系方式。审查建议可以以公文、信函等方式提出，也可以通过备案审查信息平台提出。
-/

/- 审查建议的书面材料。书面建议须载明文件名称、审查事项、理由、提出人基本信息和联系方式。 -/
def completeReviewSuggestion (written namesDocument statesIssue givesReasons identifiesProposer providesContact : Bool) : Bool :=
  written && namesDocument && statesIssue && givesReasons && identifiesProposer && providesContact

theorem reviewSuggestionWithoutReasons (written namesDocument statesIssue identifiesProposer providesContact : Bool) :
    completeReviewSuggestion written namesDocument statesIssue false identifiesProposer providesContact = false := by
  simp [completeReviewSuggestion]

example : completeReviewSuggestion true true true true true true = true := rfl
example : completeReviewSuggestion true true true true true false = false := rfl

/- 原文
第三十六条　对备案登记的规范性文件和接收登记的审查建议，应当自登记之日起三个月内完成审查研究工作，提出审查研究意见；有特殊情况的，经备案审查工作机构负责人同意，可以延长一个月。
-/

/- 审查研究期限。登记后通常为三个月，特殊情况经备案审查工作机构负责人同意可延长一个月。 -/
def permittedReviewMonths (specialCircumstances headAgrees : Bool) : Nat :=
  if specialCircumstances && headAgrees then 4 else 3

theorem reviewPeriodWithoutApproval (specialCircumstances : Bool) :
    permittedReviewMonths specialCircumstances false = 3 := by
  simp [permittedReviewMonths]

example : permittedReviewMonths true true = 4 := rfl
example : permittedReviewMonths false true = 3 := rfl

end LocalLaw.«江苏省».«本级».«江苏省各级人民代表大会常务委员会规范性文件备案审查条例»
