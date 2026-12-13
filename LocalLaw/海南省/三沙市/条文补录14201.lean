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

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第三十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3158c292a873_30 (published day : Nat) := reached published day
theorem rule_3158c292a873_30 (published d later : Nat) (h : check_3158c292a873_30 published d) (le : d ≤ later) :
    check_3158c292a873_30 published later := reached_later h le
example : ¬ check_3158c292a873_30 20240229 20240228 := by
  unfold check_3158c292a873_30 reached
  decide
example : check_3158c292a873_30 20240229 20240229 ∧ check_3158c292a873_30 20240229 20240301 := by
  unfold check_3158c292a873_30 reached
  decide

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第三十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ce80707bce2_31 (published day : Nat) := reached published day
theorem rule_1ce80707bce2_31 (published d later : Nat) (h : check_1ce80707bce2_31 published d) (le : d ≤ later) :
    check_1ce80707bce2_31 published later := reached_later h le
example : ¬ check_1ce80707bce2_31 20240229 20240228 := by
  unfold check_1ce80707bce2_31 reached
  decide
example : check_1ce80707bce2_31 20240229 20240229 ∧ check_1ce80707bce2_31 20240229 20240301 := by
  unfold check_1ce80707bce2_31 reached
  decide

end LocalLaw.Supplement
