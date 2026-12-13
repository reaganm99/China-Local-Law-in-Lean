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

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_828322b7f24b_29 (published day : Nat) := reached published day
theorem rule_828322b7f24b_29 (published d later : Nat) (h : check_828322b7f24b_29 published d) (le : d ≤ later) :
    check_828322b7f24b_29 published later := reached_later h le
example : ¬ check_828322b7f24b_29 20240229 20240228 := by
  unfold check_828322b7f24b_29 reached
  decide
example : check_828322b7f24b_29 20240229 20240229 ∧ check_828322b7f24b_29 20240229 20240301 := by
  unfold check_828322b7f24b_29 reached
  decide

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第四十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0fe6b905fee2_45 (published day : Nat) := reached published day
theorem rule_0fe6b905fee2_45 (published d later : Nat) (h : check_0fe6b905fee2_45 published d) (le : d ≤ later) :
    check_0fe6b905fee2_45 published later := reached_later h le
example : ¬ check_0fe6b905fee2_45 20240229 20240228 := by
  unfold check_0fe6b905fee2_45 reached
  decide
example : check_0fe6b905fee2_45 20240229 20240229 ∧ check_0fe6b905fee2_45 20240229 20240301 := by
  unfold check_0fe6b905fee2_45 reached
  decide

end LocalLaw.Supplement
