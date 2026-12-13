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

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第三十五条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8db319d20e08_35 := reached 20180901
theorem rule_8db319d20e08_35 (d : Nat) (h : check_8db319d20e08_35 d) (later : Nat) (le : d ≤ later) :
    check_8db319d20e08_35 later := reached_later h le
example : ¬ check_8db319d20e08_35 20180831 ∧ check_8db319d20e08_35 20180901 := by
  unfold check_8db319d20e08_35 reached
  decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第八十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_321b9ca12ad7_80 (published day : Nat) := reached published day
theorem rule_321b9ca12ad7_80 (published d later : Nat) (h : check_321b9ca12ad7_80 published d) (le : d ≤ later) :
    check_321b9ca12ad7_80 published later := reached_later h le
example : ¬ check_321b9ca12ad7_80 20240229 20240228 := by
  unfold check_321b9ca12ad7_80 reached
  decide
example : check_321b9ca12ad7_80 20240229 20240229 ∧ check_321b9ca12ad7_80 20240229 20240301 := by
  unfold check_321b9ca12ad7_80 reached
  decide

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第三十六条（节选）　本条例自2018年12月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ac48433caf4_36 := reached 20181230
theorem rule_8ac48433caf4_36 (d : Nat) (h : check_8ac48433caf4_36 d) (later : Nat) (le : d ≤ later) :
    check_8ac48433caf4_36 later := reached_later h le
example : ¬ check_8ac48433caf4_36 20181229 ∧ check_8ac48433caf4_36 20181230 := by
  unfold check_8ac48433caf4_36 reached
  decide

end LocalLaw.Supplement
