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

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第二十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20a2868f4a04_28 := reached 20210101
theorem rule_20a2868f4a04_28 (d : Nat) (h : check_20a2868f4a04_28 d) (later : Nat) (le : d ≤ later) :
    check_20a2868f4a04_28 later := reached_later h le
example : ¬ check_20a2868f4a04_28 20201231 ∧ check_20a2868f4a04_28 20210101 := by
  unfold check_20a2868f4a04_28 reached
  decide

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第四十条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ec0b2def8e8_40 := reached 20231001
theorem rule_5ec0b2def8e8_40 (d : Nat) (h : check_5ec0b2def8e8_40 d) (later : Nat) (le : d ≤ later) :
    check_5ec0b2def8e8_40 later := reached_later h le
example : ¬ check_5ec0b2def8e8_40 20230930 ∧ check_5ec0b2def8e8_40 20231001 := by
  unfold check_5ec0b2def8e8_40 reached
  decide

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第四十六条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d9ccb0f1607_46 := reached 20181101
theorem rule_1d9ccb0f1607_46 (d : Nat) (h : check_1d9ccb0f1607_46 d) (later : Nat) (le : d ≤ later) :
    check_1d9ccb0f1607_46 later := reached_later h le
example : ¬ check_1d9ccb0f1607_46 20181031 ∧ check_1d9ccb0f1607_46 20181101 := by
  unfold check_1d9ccb0f1607_46 reached
  decide

end LocalLaw.Supplement
