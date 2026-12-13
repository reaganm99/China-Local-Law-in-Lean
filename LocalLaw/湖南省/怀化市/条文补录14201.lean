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

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第三十八条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_946653ca0774_38 := reached 20190301
theorem rule_946653ca0774_38 (d : Nat) (h : check_946653ca0774_38 d) (later : Nat) (le : d ≤ later) :
    check_946653ca0774_38 later := reached_later h le
example : ¬ check_946653ca0774_38 20190228 ∧ check_946653ca0774_38 20190301 := by
  unfold check_946653ca0774_38 reached
  decide

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第二十五条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14cdf8b422bc_25 := reached 20231001
theorem rule_14cdf8b422bc_25 (d : Nat) (h : check_14cdf8b422bc_25 d) (later : Nat) (le : d ≤ later) :
    check_14cdf8b422bc_25 later := reached_later h le
example : ¬ check_14cdf8b422bc_25 20230930 ∧ check_14cdf8b422bc_25 20231001 := by
  unfold check_14cdf8b422bc_25 reached
  decide

end LocalLaw.Supplement
