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

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第八十二条（节选）　本条例自2008年3月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d204bd00ac2f_82 := reached 20080301
theorem rule_d204bd00ac2f_82 (d : Nat) (h : check_d204bd00ac2f_82 d) (later : Nat) (le : d ≤ later) :
    check_d204bd00ac2f_82 later := reached_later h le
example : ¬ check_d204bd00ac2f_82 20080229 ∧ check_d204bd00ac2f_82 20080301 := by
  unfold check_d204bd00ac2f_82 reached
  decide

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第十六条（节选）　本条例自2004年１月１日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_feb4429d0b5c_16 := reached 20040101
theorem rule_feb4429d0b5c_16 (d : Nat) (h : check_feb4429d0b5c_16 d) (later : Nat) (le : d ≤ later) :
    check_feb4429d0b5c_16 later := reached_later h le
example : ¬ check_feb4429d0b5c_16 20031231 ∧ check_feb4429d0b5c_16 20040101 := by
  unfold check_feb4429d0b5c_16 reached
  decide

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第三十八条（节选）　本条例自2003年１月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad8cd816021b_38 := reached 20030101
theorem rule_ad8cd816021b_38 (d : Nat) (h : check_ad8cd816021b_38 d) (later : Nat) (le : d ≤ later) :
    check_ad8cd816021b_38 later := reached_later h le
example : ¬ check_ad8cd816021b_38 20021231 ∧ check_ad8cd816021b_38 20030101 := by
  unfold check_ad8cd816021b_38 reached
  decide

end LocalLaw.Supplement
