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

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二十八条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa0fa60bb8b3_28 := reached 20170601
theorem rule_aa0fa60bb8b3_28 (d : Nat) (h : check_aa0fa60bb8b3_28 d) (later : Nat) (le : d ≤ later) :
    check_aa0fa60bb8b3_28 later := reached_later h le
example : ¬ check_aa0fa60bb8b3_28 20170531 ∧ check_aa0fa60bb8b3_28 20170601 := by
  unfold check_aa0fa60bb8b3_28 reached
  decide

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第三十条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5fc6dee5a2ec_30 := reached 20250301
theorem rule_5fc6dee5a2ec_30 (d : Nat) (h : check_5fc6dee5a2ec_30 d) (later : Nat) (le : d ≤ later) :
    check_5fc6dee5a2ec_30 later := reached_later h le
example : ¬ check_5fc6dee5a2ec_30 20250228 ∧ check_5fc6dee5a2ec_30 20250301 := by
  unfold check_5fc6dee5a2ec_30 reached
  decide

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第四十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2540e3171f2_42 := reached 20210101
theorem rule_c2540e3171f2_42 (d : Nat) (h : check_c2540e3171f2_42 d) (later : Nat) (le : d ≤ later) :
    check_c2540e3171f2_42 later := reached_later h le
example : ¬ check_c2540e3171f2_42 20201231 ∧ check_c2540e3171f2_42 20210101 := by
  unfold check_c2540e3171f2_42 reached
  decide

end LocalLaw.Supplement
