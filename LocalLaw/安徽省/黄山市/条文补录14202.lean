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

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第三十四条（节选）　本规定自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22728c35aecf_34 := reached 20170501
theorem rule_22728c35aecf_34 (d : Nat) (h : check_22728c35aecf_34 d) (later : Nat) (le : d ≤ later) :
    check_22728c35aecf_34 later := reached_later h le
example : ¬ check_22728c35aecf_34 20170430 ∧ check_22728c35aecf_34 20170501 := by
  unfold check_22728c35aecf_34 reached
  decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第三十八条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1697c28ebab5_38 := reached 20200101
theorem rule_1697c28ebab5_38 (d : Nat) (h : check_1697c28ebab5_38 d) (later : Nat) (le : d ≤ later) :
    check_1697c28ebab5_38 later := reached_later h le
example : ¬ check_1697c28ebab5_38 20191231 ∧ check_1697c28ebab5_38 20200101 := by
  unfold check_1697c28ebab5_38 reached
  decide

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第二十六条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68630ddc37b0_26 := reached 20201101
theorem rule_68630ddc37b0_26 (d : Nat) (h : check_68630ddc37b0_26 d) (later : Nat) (le : d ≤ later) :
    check_68630ddc37b0_26 later := reached_later h le
example : ¬ check_68630ddc37b0_26 20201031 ∧ check_68630ddc37b0_26 20201101 := by
  unfold check_68630ddc37b0_26 reached
  decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第三十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11481a4da9fc_30 := reached 20190101
theorem rule_11481a4da9fc_30 (d : Nat) (h : check_11481a4da9fc_30 d) (later : Nat) (le : d ≤ later) :
    check_11481a4da9fc_30 later := reached_later h le
example : ¬ check_11481a4da9fc_30 20181231 ∧ check_11481a4da9fc_30 20190101 := by
  unfold check_11481a4da9fc_30 reached
  decide

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第三十三条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96bf4bd3dc1d_33 := reached 20201201
theorem rule_96bf4bd3dc1d_33 (d : Nat) (h : check_96bf4bd3dc1d_33 d) (later : Nat) (le : d ≤ later) :
    check_96bf4bd3dc1d_33 later := reached_later h le
example : ¬ check_96bf4bd3dc1d_33 20201130 ∧ check_96bf4bd3dc1d_33 20201201 := by
  unfold check_96bf4bd3dc1d_33 reached
  decide

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文节选
第二十四条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_664bf67f0ee1_24 := reached 20180801
theorem rule_664bf67f0ee1_24 (d : Nat) (h : check_664bf67f0ee1_24 d) (later : Nat) (le : d ≤ later) :
    check_664bf67f0ee1_24 later := reached_later h le
example : ¬ check_664bf67f0ee1_24 20180731 ∧ check_664bf67f0ee1_24 20180801 := by
  unfold check_664bf67f0ee1_24 reached
  decide

end LocalLaw.Supplement
