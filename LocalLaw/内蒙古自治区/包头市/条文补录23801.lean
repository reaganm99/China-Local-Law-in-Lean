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

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第二十一条（节选）　本条例自公布之日（1999年2月4日）起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b2e5c24f544_21 := reached 19990204
theorem rule_5b2e5c24f544_21 (d : Nat) (h : check_5b2e5c24f544_21 d) (later : Nat) (le : d ≤ later) :
    check_5b2e5c24f544_21 later := reached_later h le
example : ¬ check_5b2e5c24f544_21 19990203 ∧ check_5b2e5c24f544_21 19990204 := by
  unfold check_5b2e5c24f544_21 reached
  decide

end LocalLaw.Supplement
