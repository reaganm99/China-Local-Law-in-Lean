import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文
第五十八条　自治州人民代表大会制定的自治条例、单行条例、地方性法规以及常务委员会制定的地方性法规，由常务委员会在会议通过后三十日内，将自治条例、单行条例、地方性法规文本及说明报省人大常委会。
期限余量 · 「三十日内」
-/
def left_ff8081818f19d3bc018f2d4945bc42c6 := remaining .day 30
theorem rule_ff8081818f19d3bc018f2d4945bc42c6 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f2d4945bc42c6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d3bc018f2d4945bc42c6 .day 29, left_ff8081818f19d3bc018f2d4945bc42c6 .day 30, left_ff8081818f19d3bc018f2d4945bc42c6 .day 31, left_ff8081818f19d3bc018f2d4945bc42c6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
