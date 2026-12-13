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

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第五十六条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6bfb76cfe082_56 := reached 20220101
theorem rule_6bfb76cfe082_56 (d : Nat) (h : check_6bfb76cfe082_56 d) (later : Nat) (le : d ≤ later) :
    check_6bfb76cfe082_56 later := reached_later h le
example : ¬ check_6bfb76cfe082_56 20211231 ∧ check_6bfb76cfe082_56 20220101 := by
  unfold check_6bfb76cfe082_56 reached
  decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第六十四条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d78b5f33c4b_64 := reached 20210201
theorem rule_5d78b5f33c4b_64 (d : Nat) (h : check_5d78b5f33c4b_64 d) (later : Nat) (le : d ≤ later) :
    check_5d78b5f33c4b_64 later := reached_later h le
example : ¬ check_5d78b5f33c4b_64 20210131 ∧ check_5d78b5f33c4b_64 20210201 := by
  unfold check_5d78b5f33c4b_64 reached
  decide

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第四十八条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1c784951de7_48 := reached 20170501
theorem rule_a1c784951de7_48 (d : Nat) (h : check_a1c784951de7_48 d) (later : Nat) (le : d ≤ later) :
    check_a1c784951de7_48 later := reached_later h le
example : ¬ check_a1c784951de7_48 20170430 ∧ check_a1c784951de7_48 20170501 := by
  unfold check_a1c784951de7_48 reached
  decide

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第二十六条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4166e0b9b397_26 := reached 20210101
theorem rule_4166e0b9b397_26 (d : Nat) (h : check_4166e0b9b397_26 d) (later : Nat) (le : d ≤ later) :
    check_4166e0b9b397_26 later := reached_later h le
example : ¬ check_4166e0b9b397_26 20201231 ∧ check_4166e0b9b397_26 20210101 := by
  unfold check_4166e0b9b397_26 reached
  decide

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第二十六条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0fd1376cb0b7_26 := reached 20220101
theorem rule_0fd1376cb0b7_26 (d : Nat) (h : check_0fd1376cb0b7_26 d) (later : Nat) (le : d ≤ later) :
    check_0fd1376cb0b7_26 later := reached_later h le
example : ¬ check_0fd1376cb0b7_26 20211231 ∧ check_0fd1376cb0b7_26 20220101 := by
  unfold check_0fd1376cb0b7_26 reached
  decide

end LocalLaw.Supplement
