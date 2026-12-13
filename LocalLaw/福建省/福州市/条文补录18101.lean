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

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第二十二条（节选）　本规定自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c8eb3e0c3f6_22 (promulgated day : Nat) := reached promulgated day
theorem rule_5c8eb3e0c3f6_22 (promulgated d later : Nat) (h : check_5c8eb3e0c3f6_22 promulgated d) (le : d ≤ later) :
    check_5c8eb3e0c3f6_22 promulgated later := reached_later h le
example : ¬ check_5c8eb3e0c3f6_22 20240229 20240228 := by
  unfold check_5c8eb3e0c3f6_22 reached
  decide
example : check_5c8eb3e0c3f6_22 20240229 20240229 ∧ check_5c8eb3e0c3f6_22 20240229 20240301 := by
  unfold check_5c8eb3e0c3f6_22 reached
  decide

end LocalLaw.Supplement
