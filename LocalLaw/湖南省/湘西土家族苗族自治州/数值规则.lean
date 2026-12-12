import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文
第三十四条　州人民代表大会及其常务委员会表决通过的地方性法规，应当自通过之日起三十日内由常务委员会报请省人民代表大会常务委员会批准，未经批准，不得施行。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff80808175265dd40176a77b323c25f3 := remaining .day 30
theorem rule_ff80808175265dd40176a77b323c25f3 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176a77b323c25f3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd40176a77b323c25f3 .day 29, left_ff80808175265dd40176a77b323c25f3 .day 30, left_ff80808175265dd40176a77b323c25f3 .day 31, left_ff80808175265dd40176a77b323c25f3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
