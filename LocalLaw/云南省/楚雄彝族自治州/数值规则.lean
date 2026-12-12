import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文
第四十五条　自治州人民代表大会及其常务委员会通过的法规，由常务委员会自通过之日起30日内报请省人民代表大会常务委员会批准。
法规的报批工作，由民族与外事侨务委员会和法制委员会按照职责分工负责，有关委员会配合。
法规报请批准时，应当提交报请批准的报告、法规文本以及草案的说明、审议意见的报告、审议结果的报告。
期限余量 · 「自通过之日起30日内」
-/
def left_ff808181927f12760196578894c46a3d := remaining .day 30
theorem rule_ff808181927f12760196578894c46a3d (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196578894c46a3d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760196578894c46a3d .day 29, left_ff808181927f12760196578894c46a3d .day 30, left_ff808181927f12760196578894c46a3d .day 31, left_ff808181927f12760196578894c46a3d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
