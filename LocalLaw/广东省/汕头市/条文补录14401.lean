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

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第四十二条（节选）　本条例自2004年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f739e30f605d_42 := reached 20040601
theorem rule_f739e30f605d_42 (d : Nat) (h : check_f739e30f605d_42 d) (later : Nat) (le : d ≤ later) :
    check_f739e30f605d_42 later := reached_later h le
example : ¬ check_f739e30f605d_42 20040531 ∧ check_f739e30f605d_42 20040601 := by
  unfold check_f739e30f605d_42 reached
  decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第五十八条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efe8b96558f0_58 := reached 20161201
theorem rule_efe8b96558f0_58 (d : Nat) (h : check_efe8b96558f0_58 d) (later : Nat) (le : d ≤ later) :
    check_efe8b96558f0_58 later := reached_later h le
example : ¬ check_efe8b96558f0_58 20161130 ∧ check_efe8b96558f0_58 20161201 := by
  unfold check_efe8b96558f0_58 reached
  decide

end LocalLaw.Supplement
