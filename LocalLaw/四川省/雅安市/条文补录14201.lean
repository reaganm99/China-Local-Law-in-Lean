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

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第七十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a796ffe9ec2_75 (published day : Nat) := reached published day
theorem rule_6a796ffe9ec2_75 (published d later : Nat) (h : check_6a796ffe9ec2_75 published d) (le : d ≤ later) :
    check_6a796ffe9ec2_75 published later := reached_later h le
example : ¬ check_6a796ffe9ec2_75 20240229 20240228 := by
  unfold check_6a796ffe9ec2_75 reached
  decide
example : check_6a796ffe9ec2_75 20240229 20240229 ∧ check_6a796ffe9ec2_75 20240229 20240301 := by
  unfold check_6a796ffe9ec2_75 reached
  decide

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第十九条（节选）　本规定自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2921eecb814_19 := reached 20210101
theorem rule_e2921eecb814_19 (d : Nat) (h : check_e2921eecb814_19 d) (later : Nat) (le : d ≤ later) :
    check_e2921eecb814_19 later := reached_later h le
example : ¬ check_e2921eecb814_19 20201231 ∧ check_e2921eecb814_19 20210101 := by
  unfold check_e2921eecb814_19 reached
  decide

end LocalLaw.Supplement
