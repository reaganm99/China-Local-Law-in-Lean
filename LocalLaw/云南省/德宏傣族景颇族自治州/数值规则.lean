import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文
第四十三条　自治州人民代表大会及其常务委员会通过的法规，自通过之日起30日内，由常务委员会报请省人民代表大会常务委员会批准。报请批准时应当提交报请批准的书面报告、法规文本以及草案的说明、审议意见报告、审议结果报告。
法规的报批工作，由法制和监察司法委员会负责。
期限余量 · 「自通过之日起30日内」
-/
def left_ff808181927f0e7b0196602a760f0a42 := remaining .day 30
theorem rule_ff808181927f0e7b0196602a760f0a42 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196602a760f0a42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0196602a760f0a42 .day 29, left_ff808181927f0e7b0196602a760f0a42 .day 30, left_ff808181927f0e7b0196602a760f0a42 .day 31, left_ff808181927f0e7b0196602a760f0a42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
