import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文
第六十一条　常务委员会办事机构应当在常务委员会审查表决地方性法规、自治条例和单行条例的决定通过之日起十五日内，将表决结果书面告知报请机关。
常务委员会批准的地方性法规、自治条例和单行条例，分别由设区的市、自治州、自治县的人民代表大会常务委员会发布公告予以公布。
常务委员会会议有修改意见的，应当建议报请机关修改后予以公布。
期限余量 · 「自治条例和单行条例的决定通过之日起十五日内」
-/
def left_ff8081819e48b493019eb51618dd5f28 := remaining .day 15
theorem rule_ff8081819e48b493019eb51618dd5f28 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019eb51618dd5f28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819e48b493019eb51618dd5f28 .day 14, left_ff8081819e48b493019eb51618dd5f28 .day 15, left_ff8081819e48b493019eb51618dd5f28 .day 16, left_ff8081819e48b493019eb51618dd5f28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文
第三十条　违反本条例第十一条第二、三款、第十七条、第十八条第二、三款、第二十三条第一项规定的，由自治区通信管理机构责令限期改正；逾期不改的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8080816eea6bee016f0de7c64f6522 := inBand 2000000 10000000
theorem rule_ff8080816eea6bee016f0de7c64f6522 (fen : Nat) :
    fine_ff8080816eea6bee016f0de7c64f6522 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816eea6bee016f0de7c64f6522 1999999, fine_ff8080816eea6bee016f0de7c64f6522 2000000, fine_ff8080816eea6bee016f0de7c64f6522 10000000, fine_ff8080816eea6bee016f0de7c64f6522 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
