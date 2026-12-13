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

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第六十五条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e20130375a1_65 := reached 20120701
theorem rule_7e20130375a1_65 (d : Nat) (h : check_7e20130375a1_65 d) (later : Nat) (le : d ≤ later) :
    check_7e20130375a1_65 later := reached_later h le
example : ¬ check_7e20130375a1_65 20120630 ∧ check_7e20130375a1_65 20120701 := by
  unfold check_7e20130375a1_65 reached
  decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第八十八条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a19fcb1ab656_88 := reached 20211201
theorem rule_a19fcb1ab656_88 (d : Nat) (h : check_a19fcb1ab656_88 d) (later : Nat) (le : d ≤ later) :
    check_a19fcb1ab656_88 later := reached_later h le
example : ¬ check_a19fcb1ab656_88 20211130 ∧ check_a19fcb1ab656_88 20211201 := by
  unfold check_a19fcb1ab656_88 reached
  decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第五十九条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67190466cbb5_59 := reached 20190501
theorem rule_67190466cbb5_59 (d : Nat) (h : check_67190466cbb5_59 d) (later : Nat) (le : d ≤ later) :
    check_67190466cbb5_59 later := reached_later h le
example : ¬ check_67190466cbb5_59 20190430 ∧ check_67190466cbb5_59 20190501 := by
  unfold check_67190466cbb5_59 reached
  decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第四十七条（节选）　本条例自2016年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3808cc90842_47 := reached 20160801
theorem rule_a3808cc90842_47 (d : Nat) (h : check_a3808cc90842_47 d) (later : Nat) (le : d ≤ later) :
    check_a3808cc90842_47 later := reached_later h le
example : ¬ check_a3808cc90842_47 20160731 ∧ check_a3808cc90842_47 20160801 := by
  unfold check_a3808cc90842_47 reached
  decide

end LocalLaw.Supplement
