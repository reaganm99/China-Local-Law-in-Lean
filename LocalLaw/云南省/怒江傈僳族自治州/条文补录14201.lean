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

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第三十七条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b0da92686d8_37 := reached 20200101
theorem rule_6b0da92686d8_37 (d : Nat) (h : check_6b0da92686d8_37 d) (later : Nat) (le : d ≤ later) :
    check_6b0da92686d8_37 later := reached_later h le
example : ¬ check_6b0da92686d8_37 20191231 ∧ check_6b0da92686d8_37 20200101 := by
  unfold check_6b0da92686d8_37 reached
  decide

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第二十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c75d590da3b6_20 := reached 20220101
theorem rule_c75d590da3b6_20 (d : Nat) (h : check_c75d590da3b6_20 d) (later : Nat) (le : d ≤ later) :
    check_c75d590da3b6_20 later := reached_later h le
example : ¬ check_c75d590da3b6_20 20211231 ∧ check_c75d590da3b6_20 20220101 := by
  unfold check_c75d590da3b6_20 reached
  decide

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第四十六条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_008e04bcb31b_46 := reached 20210101
theorem rule_008e04bcb31b_46 (d : Nat) (h : check_008e04bcb31b_46 d) (later : Nat) (le : d ≤ later) :
    check_008e04bcb31b_46 later := reached_later h le
example : ¬ check_008e04bcb31b_46 20201231 ∧ check_008e04bcb31b_46 20210101 := by
  unfold check_008e04bcb31b_46 reached
  decide

end LocalLaw.Supplement
