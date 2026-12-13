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

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第五十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68710c08cc61_52 := reached 20200101
theorem rule_68710c08cc61_52 (d : Nat) (h : check_68710c08cc61_52 d) (later : Nat) (le : d ≤ later) :
    check_68710c08cc61_52 later := reached_later h le
example : ¬ check_68710c08cc61_52 20191231 ∧ check_68710c08cc61_52 20200101 := by
  unfold check_68710c08cc61_52 reached
  decide

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第三十九条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1613ce2759a8_39 := reached 20200301
theorem rule_1613ce2759a8_39 (d : Nat) (h : check_1613ce2759a8_39 d) (later : Nat) (le : d ≤ later) :
    check_1613ce2759a8_39 later := reached_later h le
example : ¬ check_1613ce2759a8_39 20200229 ∧ check_1613ce2759a8_39 20200301 := by
  unfold check_1613ce2759a8_39 reached
  decide

end LocalLaw.Supplement
