import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文
第二十三条　农用薄膜生产者、销售者、使用者未按照规定及时回收废旧的不可降解农用薄膜的，由州、县（市）人民政府农牧、林业和草原部门责令改正，处一万元以上十万元以下的罚款；农用薄膜使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80818188c8adb80189438497ca3005 := inBand 1000000 10000000
theorem rule_ff80818188c8adb80189438497ca3005 (fen : Nat) :
    fine_ff80818188c8adb80189438497ca3005 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818188c8adb80189438497ca3005 999999, fine_ff80818188c8adb80189438497ca3005 1000000, fine_ff80818188c8adb80189438497ca3005 10000000, fine_ff80818188c8adb80189438497ca3005 10000001) =
    (false, true, true, false) := by decide

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文
第五十六条　自治州人民代表大会及其常务委员会通过的自治条例、单行条例、地方性法规，应当在通过之后的三十日内，将自治条例、单行条例、地方性法规文本及说明报省人大常委会。
期限余量 · 「三十日内」
-/
def left_ff8081819150415e0191b56bd8a126a6 := remaining .day 30
theorem rule_ff8081819150415e0191b56bd8a126a6 (used : Nat) :
    (∃ r : Int, left_ff8081819150415e0191b56bd8a126a6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819150415e0191b56bd8a126a6 .day 29, left_ff8081819150415e0191b56bd8a126a6 .day 30, left_ff8081819150415e0191b56bd8a126a6 .day 31, left_ff8081819150415e0191b56bd8a126a6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
