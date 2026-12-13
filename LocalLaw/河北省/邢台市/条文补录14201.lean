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

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第七十四条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa1053320658_74 := reached 20190501
theorem rule_fa1053320658_74 (d : Nat) (h : check_fa1053320658_74 d) (later : Nat) (le : d ≤ later) :
    check_fa1053320658_74 later := reached_later h le
example : ¬ check_fa1053320658_74 20190430 ∧ check_fa1053320658_74 20190501 := by
  unfold check_fa1053320658_74 reached
  decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第二十九条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f05aa59b9a07_29 := reached 20200101
theorem rule_f05aa59b9a07_29 (d : Nat) (h : check_f05aa59b9a07_29 d) (later : Nat) (le : d ≤ later) :
    check_f05aa59b9a07_29 later := reached_later h le
example : ¬ check_f05aa59b9a07_29 20191231 ∧ check_f05aa59b9a07_29 20200101 := by
  unfold check_f05aa59b9a07_29 reached
  decide

end LocalLaw.Supplement
