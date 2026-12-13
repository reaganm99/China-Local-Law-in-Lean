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

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第七十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4c7a87c16d3_78 (published day : Nat) := reached published day
theorem rule_a4c7a87c16d3_78 (published d later : Nat) (h : check_a4c7a87c16d3_78 published d) (le : d ≤ later) :
    check_a4c7a87c16d3_78 published later := reached_later h le
example : ¬ check_a4c7a87c16d3_78 20240229 20240228 := by
  unfold check_a4c7a87c16d3_78 reached
  decide
example : check_a4c7a87c16d3_78 20240229 20240229 ∧ check_a4c7a87c16d3_78 20240229 20240301 := by
  unfold check_a4c7a87c16d3_78 reached
  decide

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第二十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40da93d32d88_26 (published day : Nat) := reached published day
theorem rule_40da93d32d88_26 (published d later : Nat) (h : check_40da93d32d88_26 published d) (le : d ≤ later) :
    check_40da93d32d88_26 published later := reached_later h le
example : ¬ check_40da93d32d88_26 20240229 20240228 := by
  unfold check_40da93d32d88_26 reached
  decide
example : check_40da93d32d88_26 20240229 20240229 ∧ check_40da93d32d88_26 20240229 20240301 := by
  unfold check_40da93d32d88_26 reached
  decide

end LocalLaw.Supplement
