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

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第五十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa2edce6597d_54 (published day : Nat) := reached published day
theorem rule_fa2edce6597d_54 (published d later : Nat) (h : check_fa2edce6597d_54 published d) (le : d ≤ later) :
    check_fa2edce6597d_54 published later := reached_later h le
example : ¬ check_fa2edce6597d_54 20240229 20240228 := by
  unfold check_fa2edce6597d_54 reached
  decide
example : check_fa2edce6597d_54 20240229 20240229 ∧ check_fa2edce6597d_54 20240229 20240301 := by
  unfold check_fa2edce6597d_54 reached
  decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第二十九条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2700e951775a_29 := reached 20180801
theorem rule_2700e951775a_29 (d : Nat) (h : check_2700e951775a_29 d) (later : Nat) (le : d ≤ later) :
    check_2700e951775a_29 later := reached_later h le
example : ¬ check_2700e951775a_29 20180731 ∧ check_2700e951775a_29 20180801 := by
  unfold check_2700e951775a_29 reached
  decide

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第二十七条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fa10b9555eb_27 := reached 20210701
theorem rule_8fa10b9555eb_27 (d : Nat) (h : check_8fa10b9555eb_27 d) (later : Nat) (le : d ≤ later) :
    check_8fa10b9555eb_27 later := reached_later h le
example : ¬ check_8fa10b9555eb_27 20210630 ∧ check_8fa10b9555eb_27 20210701 := by
  unfold check_8fa10b9555eb_27 reached
  decide

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第二十六条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36ecfb962fd3_26 := reached 20240701
theorem rule_36ecfb962fd3_26 (d : Nat) (h : check_36ecfb962fd3_26 d) (later : Nat) (le : d ≤ later) :
    check_36ecfb962fd3_26 later := reached_later h le
example : ¬ check_36ecfb962fd3_26 20240630 ∧ check_36ecfb962fd3_26 20240701 := by
  unfold check_36ecfb962fd3_26 reached
  decide

end LocalLaw.Supplement
