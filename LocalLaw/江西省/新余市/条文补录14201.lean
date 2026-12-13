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

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第六十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f74f5f7998ea_62 (published day : Nat) := reached published day
theorem rule_f74f5f7998ea_62 (published d later : Nat) (h : check_f74f5f7998ea_62 published d) (le : d ≤ later) :
    check_f74f5f7998ea_62 published later := reached_later h le
example : ¬ check_f74f5f7998ea_62 20240229 20240228 := by
  unfold check_f74f5f7998ea_62 reached
  decide
example : check_f74f5f7998ea_62 20240229 20240229 ∧ check_f74f5f7998ea_62 20240229 20240301 := by
  unfold check_f74f5f7998ea_62 reached
  decide

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第二十条（节选）　本条例自2019年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc1afb0255c4_20 := reached 20190101
theorem rule_cc1afb0255c4_20 (d : Nat) (h : check_cc1afb0255c4_20 d) (later : Nat) (le : d ≤ later) :
    check_cc1afb0255c4_20 later := reached_later h le
example : ¬ check_cc1afb0255c4_20 20181231 ∧ check_cc1afb0255c4_20 20190101 := by
  unfold check_cc1afb0255c4_20 reached
  decide

end LocalLaw.Supplement
