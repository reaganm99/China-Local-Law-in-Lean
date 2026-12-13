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

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第五十二条（节选）　本办法自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06ea8b6e57bf_52 (released day : Nat) := reached released day
theorem rule_06ea8b6e57bf_52 (released d later : Nat) (h : check_06ea8b6e57bf_52 released d) (le : d ≤ later) :
    check_06ea8b6e57bf_52 released later := reached_later h le
example : ¬ check_06ea8b6e57bf_52 20240229 20240228 := by
  unfold check_06ea8b6e57bf_52 reached
  decide
example : check_06ea8b6e57bf_52 20240229 20240229 ∧ check_06ea8b6e57bf_52 20240229 20240301 := by
  unfold check_06ea8b6e57bf_52 reached
  decide

end LocalLaw.Supplement
