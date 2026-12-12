import Std

/- 《上海市街道办事处条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
-/

namespace LocalLaw.«上海市».«上海市街道办事处条例»

/- 原文
第四条　街道办事处的设立、变更或者撤销，应当根据地域条件和居民分布状况，符合便于联系群众、有效服务和管理的原则。街道办事处的设立、变更或者撤销，由区人民政府提出，经市民政局审核后，报市人民政府批准。
-/

/- 街道办事处设立、变更或撤销的报批程序。应先由区人民政府提出，经市民政局审核后报市人民政府批准。 -/
def approvalStepsMet (districtProposal civilAffairsReviewedBeforeSubmission
    municipalApproval : Bool) : Bool :=
  districtProposal && civilAffairsReviewedBeforeSubmission && municipalApproval

theorem municipal_review_required :
    approvalStepsMet true false true = false := by decide

example : approvalStepsMet true true true = true := by decide
example : approvalStepsMet true true false = false := by decide

end LocalLaw.«上海市».«上海市街道办事处条例»
