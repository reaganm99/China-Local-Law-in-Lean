import Std

/- 《青岛市预算审查监督条例》
青岛市人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市预算审查监督条例»

/- 原文
第二十四条　市人民代表大会主席团会议通过的审查结果报告印发市人民代表大会会议。关于批准预算的决议草案，提请市人民代表大会全体会议进行表决。
-/

/- 全文。审查结果经主席团通过印发，预算批准决议草案交全体会议表决。 -/
def budgetReviewProcedure24 (presidiumPassedReport distributedToCongress approvalDraft fullCongressVote : Bool) : Bool := presidiumPassedReport && distributedToCongress && approvalDraft && fullCongressVote
theorem budgetReviewProcedure24Positive : budgetReviewProcedure24 true true true true = true := rfl
example : budgetReviewProcedure24 true true true true = true := rfl
example : budgetReviewProcedure24 true true true false = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市预算审查监督条例»
