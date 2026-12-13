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

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第三十二条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7425016024ba_32 := reached 20180701
theorem rule_7425016024ba_32 (d : Nat) (h : check_7425016024ba_32 d) (later : Nat) (le : d ≤ later) :
    check_7425016024ba_32 later := reached_later h le
example : ¬ check_7425016024ba_32 20180630 ∧ check_7425016024ba_32 20180701 := by
  unfold check_7425016024ba_32 reached
  decide

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第二十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01eec95bb12e_21 := reached 20200101
theorem rule_01eec95bb12e_21 (d : Nat) (h : check_01eec95bb12e_21 d) (later : Nat) (le : d ≤ later) :
    check_01eec95bb12e_21 later := reached_later h le
example : ¬ check_01eec95bb12e_21 20191231 ∧ check_01eec95bb12e_21 20200101 := by
  unfold check_01eec95bb12e_21 reached
  decide

end LocalLaw.Supplement
