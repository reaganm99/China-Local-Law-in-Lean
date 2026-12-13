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

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第四十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74345f4028a3_42 := reached 20200101
theorem rule_74345f4028a3_42 (d : Nat) (h : check_74345f4028a3_42 d) (later : Nat) (le : d ≤ later) :
    check_74345f4028a3_42 later := reached_later h le
example : ¬ check_74345f4028a3_42 20191231 ∧ check_74345f4028a3_42 20200101 := by
  unfold check_74345f4028a3_42 reached
  decide

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第四十二条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7999c9f8478_42 := reached 20221201
theorem rule_f7999c9f8478_42 (d : Nat) (h : check_f7999c9f8478_42 d) (later : Nat) (le : d ≤ later) :
    check_f7999c9f8478_42 later := reached_later h le
example : ¬ check_f7999c9f8478_42 20221130 ∧ check_f7999c9f8478_42 20221201 := by
  unfold check_f7999c9f8478_42 reached
  decide

end LocalLaw.Supplement
