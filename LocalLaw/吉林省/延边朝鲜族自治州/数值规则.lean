import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文
第三十六条　代表大会或者常务委员会会议表决通过的法规的制定、修改和废止决定，常务委员会应当在会议闭会后三十日内，向省人大常委会报请批准。
期限余量 · 「三十日内」
-/
def left_ff80818190734f1d0190c90166c31267 := remaining .day 30
theorem rule_ff80818190734f1d0190c90166c31267 (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0190c90166c31267 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818190734f1d0190c90166c31267 .day 29, left_ff80818190734f1d0190c90166c31267 .day 30, left_ff80818190734f1d0190c90166c31267 .day 31, left_ff80818190734f1d0190c90166c31267 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
