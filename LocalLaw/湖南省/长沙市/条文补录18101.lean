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

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第二十八条（节选）　本条例自二○○五年五月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5d0d0730aab_28 := reached 20050501
theorem rule_d5d0d0730aab_28 (d : Nat) (h : check_d5d0d0730aab_28 d) (later : Nat) (le : d ≤ later) :
    check_d5d0d0730aab_28 later := reached_later h le
example : ¬ check_d5d0d0730aab_28 20050430 ∧ check_d5d0d0730aab_28 20050501 := by
  unfold check_d5d0d0730aab_28 reached
  decide

end LocalLaw.Supplement
