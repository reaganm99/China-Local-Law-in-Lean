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

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第三十五条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_210403cce665_35 := reached 20220901
theorem rule_210403cce665_35 (d : Nat) (h : check_210403cce665_35 d) (later : Nat) (le : d ≤ later) :
    check_210403cce665_35 later := reached_later h le
example : ¬ check_210403cce665_35 20220831 ∧ check_210403cce665_35 20220901 := by
  unfold check_210403cce665_35 reached
  decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第四十二条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8afcb552413_42 := reached 20201001
theorem rule_e8afcb552413_42 (d : Nat) (h : check_e8afcb552413_42 d) (later : Nat) (le : d ≤ later) :
    check_e8afcb552413_42 later := reached_later h le
example : ¬ check_e8afcb552413_42 20200930 ∧ check_e8afcb552413_42 20201001 := by
  unfold check_e8afcb552413_42 reached
  decide

end LocalLaw.Supplement
