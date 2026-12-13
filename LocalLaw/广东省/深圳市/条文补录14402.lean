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

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35651e14deb9_36 (published day : Nat) := reached published day
theorem rule_35651e14deb9_36 (published d later : Nat) (h : check_35651e14deb9_36 published d) (le : d ≤ later) :
    check_35651e14deb9_36 published later := reached_later h le
example : ¬ check_35651e14deb9_36 20240229 20240228 := by
  unfold check_35651e14deb9_36 reached
  decide
example : check_35651e14deb9_36 20240229 20240229 ∧ check_35651e14deb9_36 20240229 20240301 := by
  unfold check_35651e14deb9_36 reached
  decide

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第三十二条（节选）　本规定自2002年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6ad4f9b4303_32 := reached 20020701
theorem rule_a6ad4f9b4303_32 (d : Nat) (h : check_a6ad4f9b4303_32 d) (later : Nat) (le : d ≤ later) :
    check_a6ad4f9b4303_32 later := reached_later h le
example : ¬ check_a6ad4f9b4303_32 20020630 ∧ check_a6ad4f9b4303_32 20020701 := by
  unfold check_a6ad4f9b4303_32 reached
  decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第四十八条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34e6d804f432_48 := reached 20060701
theorem rule_34e6d804f432_48 (d : Nat) (h : check_34e6d804f432_48 d) (later : Nat) (le : d ≤ later) :
    check_34e6d804f432_48 later := reached_later h le
example : ¬ check_34e6d804f432_48 20060630 ∧ check_34e6d804f432_48 20060701 := by
  unfold check_34e6d804f432_48 reached
  decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第六十条（节选）　本条例自2004年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ddc9235b69d_60 := reached 20041201
theorem rule_6ddc9235b69d_60 (d : Nat) (h : check_6ddc9235b69d_60 d) (later : Nat) (le : d ≤ later) :
    check_6ddc9235b69d_60 later := reached_later h le
example : ¬ check_6ddc9235b69d_60 20041130 ∧ check_6ddc9235b69d_60 20041201 := by
  unfold check_6ddc9235b69d_60 reached
  decide

end LocalLaw.Supplement
