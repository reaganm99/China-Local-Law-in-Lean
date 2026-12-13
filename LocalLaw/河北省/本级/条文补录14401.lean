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

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第四十九条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4b8ae194634_49 := reached 20180101
theorem rule_d4b8ae194634_49 (d : Nat) (h : check_d4b8ae194634_49 d) (later : Nat) (le : d ≤ later) :
    check_d4b8ae194634_49 later := reached_later h le
example : ¬ check_d4b8ae194634_49 20171231 ∧ check_d4b8ae194634_49 20180101 := by
  unfold check_d4b8ae194634_49 reached
  decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第四十七条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5afa12e380ba_47 := reached 20230101
theorem rule_5afa12e380ba_47 (d : Nat) (h : check_5afa12e380ba_47 d) (later : Nat) (le : d ≤ later) :
    check_5afa12e380ba_47 later := reached_later h le
example : ¬ check_5afa12e380ba_47 20221231 ∧ check_5afa12e380ba_47 20230101 := by
  unfold check_5afa12e380ba_47 reached
  decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第三十六条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5fe9abf6c46b_36 := reached 20130101
theorem rule_5fe9abf6c46b_36 (d : Nat) (h : check_5fe9abf6c46b_36 d) (later : Nat) (le : d ≤ later) :
    check_5fe9abf6c46b_36 later := reached_later h le
example : ¬ check_5fe9abf6c46b_36 20121231 ∧ check_5fe9abf6c46b_36 20130101 := by
  unfold check_5fe9abf6c46b_36 reached
  decide

end LocalLaw.Supplement
