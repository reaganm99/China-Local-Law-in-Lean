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

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第六十条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8e0212388ad_60 := reached 20141101
theorem rule_f8e0212388ad_60 (d : Nat) (h : check_f8e0212388ad_60 d) (later : Nat) (le : d ≤ later) :
    check_f8e0212388ad_60 later := reached_later h le
example : ¬ check_f8e0212388ad_60 20141031 ∧ check_f8e0212388ad_60 20141101 := by
  unfold check_f8e0212388ad_60 reached
  decide

/- 《青岛市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
原文节选
第十五条（节选）　本规定自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_927fb20ea6c5_15 := reached 20200101
theorem rule_927fb20ea6c5_15 (d : Nat) (h : check_927fb20ea6c5_15 d) (later : Nat) (le : d ≤ later) :
    check_927fb20ea6c5_15 later := reached_later h le
example : ¬ check_927fb20ea6c5_15 20191231 ∧ check_927fb20ea6c5_15 20200101 := by
  unfold check_927fb20ea6c5_15 reached
  decide

end LocalLaw.Supplement
