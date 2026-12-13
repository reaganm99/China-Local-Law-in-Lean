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

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第四十九条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc9c866624d6_49 := reached 20120501
theorem rule_cc9c866624d6_49 (d : Nat) (h : check_cc9c866624d6_49 d) (later : Nat) (le : d ≤ later) :
    check_cc9c866624d6_49 later := reached_later h le
example : ¬ check_cc9c866624d6_49 20120430 ∧ check_cc9c866624d6_49 20120501 := by
  unfold check_cc9c866624d6_49 reached
  decide

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第二十二条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e1e336e9ed1_22 := reached 20170801
theorem rule_0e1e336e9ed1_22 (d : Nat) (h : check_0e1e336e9ed1_22 d) (later : Nat) (le : d ≤ later) :
    check_0e1e336e9ed1_22 later := reached_later h le
example : ¬ check_0e1e336e9ed1_22 20170731 ∧ check_0e1e336e9ed1_22 20170801 := by
  unfold check_0e1e336e9ed1_22 reached
  decide

/- 《苏州市禁止猎捕陆生野生动物条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
原文节选
第十二条（节选）　本条例自2001年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_106e6fd3205b_12 := reached 20010201
theorem rule_106e6fd3205b_12 (d : Nat) (h : check_106e6fd3205b_12 d) (later : Nat) (le : d ≤ later) :
    check_106e6fd3205b_12 later := reached_later h le
example : ¬ check_106e6fd3205b_12 20010131 ∧ check_106e6fd3205b_12 20010201 := by
  unfold check_106e6fd3205b_12 reached
  decide

end LocalLaw.Supplement
