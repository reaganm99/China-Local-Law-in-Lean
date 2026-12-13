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

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第三十一条（节选）　本条例于2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edde271e7cee_31 := reached 20251101
theorem rule_edde271e7cee_31 (d : Nat) (h : check_edde271e7cee_31 d) (later : Nat) (le : d ≤ later) :
    check_edde271e7cee_31 later := reached_later h le
example : ¬ check_edde271e7cee_31 20251031 ∧ check_edde271e7cee_31 20251101 := by
  unfold check_edde271e7cee_31 reached
  decide

end LocalLaw.Supplement
