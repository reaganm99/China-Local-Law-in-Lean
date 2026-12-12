import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文
第六十五条　州人民代表大会及其常务委员会制定的法规，应当自公布之日起七日内，由常务委员会将有关备案材料报省人民代表大会常务委员会。
期限余量 · 「自公布之日起七日内」
-/
def left_ff808181927f12760196767457bf6d2d := remaining .day 7
theorem rule_ff808181927f12760196767457bf6d2d (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196767457bf6d2d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f12760196767457bf6d2d .day 6, left_ff808181927f12760196767457bf6d2d .day 7, left_ff808181927f12760196767457bf6d2d .day 8, left_ff808181927f12760196767457bf6d2d .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
