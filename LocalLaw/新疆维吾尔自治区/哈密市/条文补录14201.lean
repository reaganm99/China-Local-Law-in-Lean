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

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第六十六条（节选）　本条例自2018年6月6日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e16491dc8bb_66 := reached 20180606
theorem rule_0e16491dc8bb_66 (d : Nat) (h : check_0e16491dc8bb_66 d) (later : Nat) (le : d ≤ later) :
    check_0e16491dc8bb_66 later := reached_later h le
example : ¬ check_0e16491dc8bb_66 20180605 ∧ check_0e16491dc8bb_66 20180606 := by
  unfold check_0e16491dc8bb_66 reached
  decide

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第三十条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_982e49a788dd_30 := reached 20200201
theorem rule_982e49a788dd_30 (d : Nat) (h : check_982e49a788dd_30 d) (later : Nat) (le : d ≤ later) :
    check_982e49a788dd_30 later := reached_later h le
example : ¬ check_982e49a788dd_30 20200131 ∧ check_982e49a788dd_30 20200201 := by
  unfold check_982e49a788dd_30 reached
  decide

end LocalLaw.Supplement
