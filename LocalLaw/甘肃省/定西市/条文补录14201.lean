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

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第六十四条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe4c05c628f2_64 (published day : Nat) := reached published day
theorem rule_fe4c05c628f2_64 (published d later : Nat) (h : check_fe4c05c628f2_64 published d) (le : d ≤ later) :
    check_fe4c05c628f2_64 published later := reached_later h le
example : ¬ check_fe4c05c628f2_64 20240229 20240228 := by
  unfold check_fe4c05c628f2_64 reached
  decide
example : check_fe4c05c628f2_64 20240229 20240229 ∧ check_fe4c05c628f2_64 20240229 20240301 := by
  unfold check_fe4c05c628f2_64 reached
  decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第五十一条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5538cdc7801_51 := reached 20171001
theorem rule_a5538cdc7801_51 (d : Nat) (h : check_a5538cdc7801_51 d) (later : Nat) (le : d ≤ later) :
    check_a5538cdc7801_51 later := reached_later h le
example : ¬ check_a5538cdc7801_51 20170930 ∧ check_a5538cdc7801_51 20171001 := by
  unfold check_a5538cdc7801_51 reached
  decide

end LocalLaw.Supplement
