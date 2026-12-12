import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文
第三十三条　自治州人民代表大会通过的自治条例、单行条例和地方性法规，应当自通过之日起三十日内，报请甘肃省人大常委会审查批准；经批准后，由自治州人民代表大会常务委员会发布公告予以公布。并在公布后的十五日内，将公告、法规文本、法规说明和批准决定等有关备案材料送甘肃省人大常委会。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff8081818f19d3bc018f6f96f135093e := remaining .day 30
theorem rule_ff8081818f19d3bc018f6f96f135093e (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f6f96f135093e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d3bc018f6f96f135093e .day 29, left_ff8081818f19d3bc018f6f96f135093e .day 30, left_ff8081818f19d3bc018f6f96f135093e .day 31, left_ff8081818f19d3bc018f6f96f135093e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
