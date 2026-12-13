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

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第五十二条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63b72d68c5c6_52 := reached 20181001
theorem rule_63b72d68c5c6_52 (d : Nat) (h : check_63b72d68c5c6_52 d) (later : Nat) (le : d ≤ later) :
    check_63b72d68c5c6_52 later := reached_later h le
example : ¬ check_63b72d68c5c6_52 20180930 ∧ check_63b72d68c5c6_52 20181001 := by
  unfold check_63b72d68c5c6_52 reached
  decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66c67b599b06_66 (published day : Nat) := reached published day
theorem rule_66c67b599b06_66 (published d later : Nat) (h : check_66c67b599b06_66 published d) (le : d ≤ later) :
    check_66c67b599b06_66 published later := reached_later h le
example : ¬ check_66c67b599b06_66 20240229 20240228 := by
  unfold check_66c67b599b06_66 reached
  decide
example : check_66c67b599b06_66 20240229 20240229 ∧ check_66c67b599b06_66 20240229 20240301 := by
  unfold check_66c67b599b06_66 reached
  decide

end LocalLaw.Supplement
