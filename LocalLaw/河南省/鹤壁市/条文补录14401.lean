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

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第四十四条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_856b8d6d6417_44 := reached 20240501
theorem rule_856b8d6d6417_44 (d : Nat) (h : check_856b8d6d6417_44 d) (later : Nat) (le : d ≤ later) :
    check_856b8d6d6417_44 later := reached_later h le
example : ¬ check_856b8d6d6417_44 20240430 ∧ check_856b8d6d6417_44 20240501 := by
  unfold check_856b8d6d6417_44 reached
  decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第五十九条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b642e31db52_59 := reached 20190701
theorem rule_1b642e31db52_59 (d : Nat) (h : check_1b642e31db52_59 d) (later : Nat) (le : d ≤ later) :
    check_1b642e31db52_59 later := reached_later h le
example : ¬ check_1b642e31db52_59 20190630 ∧ check_1b642e31db52_59 20190701 := by
  unfold check_1b642e31db52_59 reached
  decide

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第四十一条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ba15b4c85b7_41 := reached 20191201
theorem rule_7ba15b4c85b7_41 (d : Nat) (h : check_7ba15b4c85b7_41 d) (later : Nat) (le : d ≤ later) :
    check_7ba15b4c85b7_41 later := reached_later h le
example : ¬ check_7ba15b4c85b7_41 20191130 ∧ check_7ba15b4c85b7_41 20191201 := by
  unfold check_7ba15b4c85b7_41 reached
  decide

end LocalLaw.Supplement
