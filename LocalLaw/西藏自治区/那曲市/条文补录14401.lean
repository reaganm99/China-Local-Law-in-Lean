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

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第四十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5cd4a92aa86_46 (published day : Nat) := reached published day
theorem rule_a5cd4a92aa86_46 (published d later : Nat) (h : check_a5cd4a92aa86_46 published d) (le : d ≤ later) :
    check_a5cd4a92aa86_46 published later := reached_later h le
example : ¬ check_a5cd4a92aa86_46 20240229 20240228 := by
  unfold check_a5cd4a92aa86_46 reached
  decide
example : check_a5cd4a92aa86_46 20240229 20240229 ∧ check_a5cd4a92aa86_46 20240229 20240301 := by
  unfold check_a5cd4a92aa86_46 reached
  decide

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab5c970de08e_37 (published day : Nat) := reached published day
theorem rule_ab5c970de08e_37 (published d later : Nat) (h : check_ab5c970de08e_37 published d) (le : d ≤ later) :
    check_ab5c970de08e_37 published later := reached_later h le
example : ¬ check_ab5c970de08e_37 20240229 20240228 := by
  unfold check_ab5c970de08e_37 reached
  decide
example : check_ab5c970de08e_37 20240229 20240229 ∧ check_ab5c970de08e_37 20240229 20240301 := by
  unfold check_ab5c970de08e_37 reached
  decide

end LocalLaw.Supplement
