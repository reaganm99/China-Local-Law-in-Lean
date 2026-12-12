import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文
第五十六条　州人民代表大会及其常务委员会通过的自治条例、单行条例、地方性法规，应当自审议通过之日起三十日内，将自治条例、单行条例、地方性法规文本及说明报省人大常委会。
期限余量 · 「自审议通过之日起三十日内」
-/
def left_ff8081818f19d612018f2d3a045335aa := remaining .day 30
theorem rule_ff8081818f19d612018f2d3a045335aa (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f2d3a045335aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d612018f2d3a045335aa .day 29, left_ff8081818f19d612018f2d3a045335aa .day 30, left_ff8081818f19d612018f2d3a045335aa .day 31, left_ff8081818f19d612018f2d3a045335aa .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文
第四十四条　违反本条例规定，非法利用、占用河道、湖泊水域和岸线的，由州、县人民政府水行政、自然资源主管部门按照职责分工，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担；没收违法所得，并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081818a22132f018a833159fa6e91 := inBand 5000000 50000000
theorem rule_ff8081818a22132f018a833159fa6e91 (fen : Nat) :
    fine_ff8081818a22132f018a833159fa6e91 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081818a22132f018a833159fa6e91 4999999, fine_ff8081818a22132f018a833159fa6e91 5000000, fine_ff8081818a22132f018a833159fa6e91 50000000, fine_ff8081818a22132f018a833159fa6e91 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
