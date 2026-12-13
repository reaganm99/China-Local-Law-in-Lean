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

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第十五条（节选）　本规定自1994年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25494bda036b_15 := reached 19941201
theorem rule_25494bda036b_15 (d : Nat) (h : check_25494bda036b_15 d) (later : Nat) (le : d ≤ later) :
    check_25494bda036b_15 later := reached_later h le
example : ¬ check_25494bda036b_15 19941130 ∧ check_25494bda036b_15 19941201 := by
  unfold check_25494bda036b_15 reached
  decide

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第二十八条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70f6535ed6b5_28 := reached 20060301
theorem rule_70f6535ed6b5_28 (d : Nat) (h : check_70f6535ed6b5_28 d) (later : Nat) (le : d ≤ later) :
    check_70f6535ed6b5_28 later := reached_later h le
example : ¬ check_70f6535ed6b5_28 20060228 ∧ check_70f6535ed6b5_28 20060301 := by
  unfold check_70f6535ed6b5_28 reached
  decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第五十一条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fffddb5d76b9_51 := reached 20170701
theorem rule_fffddb5d76b9_51 (d : Nat) (h : check_fffddb5d76b9_51 d) (later : Nat) (le : d ≤ later) :
    check_fffddb5d76b9_51 later := reached_later h le
example : ¬ check_fffddb5d76b9_51 20170630 ∧ check_fffddb5d76b9_51 20170701 := by
  unfold check_fffddb5d76b9_51 reached
  decide

end LocalLaw.Supplement
