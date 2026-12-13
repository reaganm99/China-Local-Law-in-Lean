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

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6476eff2df5f_28 (published day : Nat) := reached published day
theorem rule_6476eff2df5f_28 (published d later : Nat) (h : check_6476eff2df5f_28 published d) (le : d ≤ later) :
    check_6476eff2df5f_28 published later := reached_later h le
example : ¬ check_6476eff2df5f_28 20240229 20240228 := by
  unfold check_6476eff2df5f_28 reached
  decide
example : check_6476eff2df5f_28 20240229 20240229 ∧ check_6476eff2df5f_28 20240229 20240301 := by
  unfold check_6476eff2df5f_28 reached
  decide

end LocalLaw.Supplement
