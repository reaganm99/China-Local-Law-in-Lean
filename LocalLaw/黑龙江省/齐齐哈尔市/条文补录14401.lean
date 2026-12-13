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

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第二十一条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7ff7a4e0033_21 := reached 20250701
theorem rule_e7ff7a4e0033_21 (d : Nat) (h : check_e7ff7a4e0033_21 d) (later : Nat) (le : d ≤ later) :
    check_e7ff7a4e0033_21 later := reached_later h le
example : ¬ check_e7ff7a4e0033_21 20250630 ∧ check_e7ff7a4e0033_21 20250701 := by
  unfold check_e7ff7a4e0033_21 reached
  decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第二十九条（节选）　本条例自2004年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c6156388635_29 := reached 20040201
theorem rule_4c6156388635_29 (d : Nat) (h : check_4c6156388635_29 d) (later : Nat) (le : d ≤ later) :
    check_4c6156388635_29 later := reached_later h le
example : ¬ check_4c6156388635_29 20040131 ∧ check_4c6156388635_29 20040201 := by
  unfold check_4c6156388635_29 reached
  decide

end LocalLaw.Supplement
