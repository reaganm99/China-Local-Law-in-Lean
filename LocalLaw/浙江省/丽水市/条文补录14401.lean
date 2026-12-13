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

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文节选
第二十条（节选）　本规定自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_270a9c4cfc08_20 := reached 20210301
theorem rule_270a9c4cfc08_20 (d : Nat) (h : check_270a9c4cfc08_20 d) (later : Nat) (le : d ≤ later) :
    check_270a9c4cfc08_20 later := reached_later h le
example : ¬ check_270a9c4cfc08_20 20210228 ∧ check_270a9c4cfc08_20 20210301 := by
  unfold check_270a9c4cfc08_20 reached
  decide

end LocalLaw.Supplement
