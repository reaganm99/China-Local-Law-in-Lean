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

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第二十三条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a6424013e15_23 := reached 20250501
theorem rule_9a6424013e15_23 (d : Nat) (h : check_9a6424013e15_23 d) (later : Nat) (le : d ≤ later) :
    check_9a6424013e15_23 later := reached_later h le
example : ¬ check_9a6424013e15_23 20250430 ∧ check_9a6424013e15_23 20250501 := by
  unfold check_9a6424013e15_23 reached
  decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第六十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2049b3595901_60 := reached 20220101
theorem rule_2049b3595901_60 (d : Nat) (h : check_2049b3595901_60 d) (later : Nat) (le : d ≤ later) :
    check_2049b3595901_60 later := reached_later h le
example : ¬ check_2049b3595901_60 20211231 ∧ check_2049b3595901_60 20220101 := by
  unfold check_2049b3595901_60 reached
  decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第四十六条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b16d6615c3e_46 := reached 20210501
theorem rule_6b16d6615c3e_46 (d : Nat) (h : check_6b16d6615c3e_46 d) (later : Nat) (le : d ≤ later) :
    check_6b16d6615c3e_46 later := reached_later h le
example : ¬ check_6b16d6615c3e_46 20210430 ∧ check_6b16d6615c3e_46 20210501 := by
  unfold check_6b16d6615c3e_46 reached
  decide

end LocalLaw.Supplement
