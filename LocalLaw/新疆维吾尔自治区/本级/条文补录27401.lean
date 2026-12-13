import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第七十六条（节选）　本办法自2025年9月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b08f83b555a_76 := reached 20250901
theorem rule_6b08f83b555a_76 (d : Nat) (h : check_6b08f83b555a_76 d) (later : Nat) (le : d ≤ later) :
    check_6b08f83b555a_76 later := reached_later h le
example : ¬ check_6b08f83b555a_76 20250831 ∧ check_6b08f83b555a_76 20250901 := by
  unfold check_6b08f83b555a_76 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十八条（节选）　本办法自２００３年１０月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f78c1d920c4d_38 := reached 20031001
theorem rule_f78c1d920c4d_38 (d : Nat) (h : check_f78c1d920c4d_38 d) (later : Nat) (le : d ≤ later) :
    check_f78c1d920c4d_38 later := reached_later h le
example : ¬ check_f78c1d920c4d_38 20030930 ∧ check_f78c1d920c4d_38 20031001 := by
  unfold check_f78c1d920c4d_38 reached
  decide

end LocalLaw.Supplement
