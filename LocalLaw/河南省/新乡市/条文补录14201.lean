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

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第三十四条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01f1c77c94f8_34 := reached 20210901
theorem rule_01f1c77c94f8_34 (d : Nat) (h : check_01f1c77c94f8_34 d) (later : Nat) (le : d ≤ later) :
    check_01f1c77c94f8_34 later := reached_later h le
example : ¬ check_01f1c77c94f8_34 20210831 ∧ check_01f1c77c94f8_34 20210901 := by
  unfold check_01f1c77c94f8_34 reached
  decide

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第五十四条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83843349cb10_54 := reached 20240501
theorem rule_83843349cb10_54 (d : Nat) (h : check_83843349cb10_54 d) (later : Nat) (le : d ≤ later) :
    check_83843349cb10_54 later := reached_later h le
example : ¬ check_83843349cb10_54 20240430 ∧ check_83843349cb10_54 20240501 := by
  unfold check_83843349cb10_54 reached
  decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第六十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7acdcf67786_61 := reached 20190101
theorem rule_c7acdcf67786_61 (d : Nat) (h : check_c7acdcf67786_61 d) (later : Nat) (le : d ≤ later) :
    check_c7acdcf67786_61 later := reached_later h le
example : ¬ check_c7acdcf67786_61 20181231 ∧ check_c7acdcf67786_61 20190101 := by
  unfold check_c7acdcf67786_61 reached
  decide

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第二十一条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc7c392e9bd1_21 := reached 20240101
theorem rule_fc7c392e9bd1_21 (d : Nat) (h : check_fc7c392e9bd1_21 d) (later : Nat) (le : d ≤ later) :
    check_fc7c392e9bd1_21 later := reached_later h le
example : ¬ check_fc7c392e9bd1_21 20231231 ∧ check_fc7c392e9bd1_21 20240101 := by
  unfold check_fc7c392e9bd1_21 reached
  decide

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第四十一条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91996095d3f3_41 := reached 20190901
theorem rule_91996095d3f3_41 (d : Nat) (h : check_91996095d3f3_41 d) (later : Nat) (le : d ≤ later) :
    check_91996095d3f3_41 later := reached_later h le
example : ¬ check_91996095d3f3_41 20190831 ∧ check_91996095d3f3_41 20190901 := by
  unfold check_91996095d3f3_41 reached
  decide

end LocalLaw.Supplement
