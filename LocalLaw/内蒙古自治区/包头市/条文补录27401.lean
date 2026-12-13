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

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第三十三条（节选）　本条例自公布之日（1999年10月21日）起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16cacf10d39e_33 := reached 19991021
theorem rule_16cacf10d39e_33 (d : Nat) (h : check_16cacf10d39e_33 d) (later : Nat) (le : d ≤ later) :
    check_16cacf10d39e_33 later := reached_later h le
example : ¬ check_16cacf10d39e_33 19991020 ∧ check_16cacf10d39e_33 19991021 := by
  unfold check_16cacf10d39e_33 reached
  decide

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十九条（节选）　本条例自公布之日（1999年10月20日）起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5fef78e1f209_29 := reached 19991020
theorem rule_5fef78e1f209_29 (d : Nat) (h : check_5fef78e1f209_29 d) (later : Nat) (le : d ≤ later) :
    check_5fef78e1f209_29 later := reached_later h le
example : ¬ check_5fef78e1f209_29 19991019 ∧ check_5fef78e1f209_29 19991020 := by
  unfold check_5fef78e1f209_29 reached
  decide

end LocalLaw.Supplement
