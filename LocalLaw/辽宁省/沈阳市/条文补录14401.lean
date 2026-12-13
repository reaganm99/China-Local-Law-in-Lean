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

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第二十四条（节选）　本条例自1996年11月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9eb3f11d76c3_24 := reached 19961115
theorem rule_9eb3f11d76c3_24 (d : Nat) (h : check_9eb3f11d76c3_24 d) (later : Nat) (le : d ≤ later) :
    check_9eb3f11d76c3_24 later := reached_later h le
example : ¬ check_9eb3f11d76c3_24 19961114 ∧ check_9eb3f11d76c3_24 19961115 := by
  unfold check_9eb3f11d76c3_24 reached
  decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第四十五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2510e7210ace_45 := reached 20140101
theorem rule_2510e7210ace_45 (d : Nat) (h : check_2510e7210ace_45 d) (later : Nat) (le : d ≤ later) :
    check_2510e7210ace_45 later := reached_later h le
example : ¬ check_2510e7210ace_45 20131231 ∧ check_2510e7210ace_45 20140101 := by
  unfold check_2510e7210ace_45 reached
  decide

end LocalLaw.Supplement
