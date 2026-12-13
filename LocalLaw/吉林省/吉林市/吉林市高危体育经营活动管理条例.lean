import Std

/- 《吉林市高危体育经营活动管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2023-06-28，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市高危体育经营活动管理条例»

/- 原文
第十三条　违反第九条第三款、第十条第（一）项、第（二）项规定的，由公安、卫生健康、生态环境等部门按照有关规定予以处罚。
-/

/- 列举违法的处罚衔接。违反第九条第三款、第十条第一项或第二项的，由公安、卫生健康、生态环境等部门按有关规定处罚 -/
def referForPenaltyUnderRelevantRules (article9Paragraph3 article10Item1 article10Item2 : Bool) :
    Bool :=
  article9Paragraph3 || article10Item1 || article10Item2

theorem enumeratedPenaltyRequiresListedViolation (a b c : Bool) :
    referForPenaltyUnderRelevantRules a b c = true ↔ a = true ∨ b = true ∨ c = true := by
  cases a <;> cases b <;> cases c <;> decide

example : referForPenaltyUnderRelevantRules false true false = true := by decide
example : referForPenaltyUnderRelevantRules false false false = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市高危体育经营活动管理条例»
