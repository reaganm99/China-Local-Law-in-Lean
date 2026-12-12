import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文
第五十一条　自治州人民政府的规章应当自公布之日起三十日内报送常务委员会备案。
报送备案的规章，应当包括备案报告、规章正式文本和说明，以及制定规章的法律、行政法规、地方性法规依据等材料。
期限余量 · 「自治州人民政府的规章应当自公布之日起三十日内」
-/
def left_2c90e5bb6200722a016435fd957774ff := remaining .day 30
theorem rule_2c90e5bb6200722a016435fd957774ff (used : Nat) :
    (∃ r : Int, left_2c90e5bb6200722a016435fd957774ff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb6200722a016435fd957774ff .day 29, left_2c90e5bb6200722a016435fd957774ff .day 30, left_2c90e5bb6200722a016435fd957774ff .day 31, left_2c90e5bb6200722a016435fd957774ff .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
