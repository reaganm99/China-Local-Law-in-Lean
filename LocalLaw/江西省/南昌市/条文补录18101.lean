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

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四十七条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f9b0e745a36_47 (released day : Nat) := reached released day
theorem rule_0f9b0e745a36_47 (released d later : Nat) (h : check_0f9b0e745a36_47 released d) (le : d ≤ later) :
    check_0f9b0e745a36_47 released later := reached_later h le
example : ¬ check_0f9b0e745a36_47 20240229 20240228 := by
  unfold check_0f9b0e745a36_47 reached
  decide
example : check_0f9b0e745a36_47 20240229 20240229 ∧ check_0f9b0e745a36_47 20240229 20240301 := by
  unfold check_0f9b0e745a36_47 reached
  decide

end LocalLaw.Supplement
