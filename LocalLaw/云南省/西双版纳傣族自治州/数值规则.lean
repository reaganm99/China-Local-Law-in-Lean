import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文
第十九条　违反本条例规定，有下列行为之一的单位和个人，由自然保护区管理机构责令其改正，并可以根据不同情节处100元以上5000元以下罚款：
（一）损坏自然保护区设施的；
（二）未经批准进入自然保护区或者在自然保护区不服从自然保护区管理机构管理的；
（三）经批准在自然保护区的缓冲区内从事科学研究、教学实习和标本采集活动的单位和个人，不向自然保护区管理机构提交活动成果副本的。
罚款区间 · 「100元以上5000元以下罚款」
-/
def fine_ff8081818180a12d018194fe4dc1327d := inBand 10000 500000
theorem rule_ff8081818180a12d018194fe4dc1327d (fen : Nat) :
    fine_ff8081818180a12d018194fe4dc1327d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (fine_ff8081818180a12d018194fe4dc1327d 9999, fine_ff8081818180a12d018194fe4dc1327d 10000, fine_ff8081818180a12d018194fe4dc1327d 500000, fine_ff8081818180a12d018194fe4dc1327d 500001) =
    (false, true, true, false) := by decide

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
原文
第四十一条　自治州人民代表大会及其常务委员会通过的法规，自通过之日起30日内，由常务委员会报请省人民代表大会常务委员会批准。报请批准时应当提交报请批准的书面报告、法规文本以及草案的说明、审议意见报告、审议结果报告。
期限余量 · 「自通过之日起30日内」
-/
def left_ff808181927f0e7b01965c3dc1d37370 := remaining .day 30
theorem rule_ff808181927f0e7b01965c3dc1d37370 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01965c3dc1d37370 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b01965c3dc1d37370 .day 29, left_ff808181927f0e7b01965c3dc1d37370 .day 30, left_ff808181927f0e7b01965c3dc1d37370 .day 31, left_ff808181927f0e7b01965c3dc1d37370 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
