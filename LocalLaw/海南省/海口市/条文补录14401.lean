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

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第六十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60382a2061a4_68 := reached 20150101
theorem rule_60382a2061a4_68 (d : Nat) (h : check_60382a2061a4_68 d) (later : Nat) (le : d ≤ later) :
    check_60382a2061a4_68 later := reached_later h le
example : ¬ check_60382a2061a4_68 20141231 ∧ check_60382a2061a4_68 20150101 := by
  unfold check_60382a2061a4_68 reached
  decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文节选
第二十四条（节选）　本规定自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e25d388b7e0_24 := reached 20201101
theorem rule_5e25d388b7e0_24 (d : Nat) (h : check_5e25d388b7e0_24 d) (later : Nat) (le : d ≤ later) :
    check_5e25d388b7e0_24 later := reached_later h le
example : ¬ check_5e25d388b7e0_24 20201031 ∧ check_5e25d388b7e0_24 20201101 := by
  unfold check_5e25d388b7e0_24 reached
  decide

end LocalLaw.Supplement
