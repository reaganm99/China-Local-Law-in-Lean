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

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第八十八条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fce4f4cb8ec2_88 := reached 20171001
theorem rule_fce4f4cb8ec2_88 (d : Nat) (h : check_fce4f4cb8ec2_88 d) (later : Nat) (le : d ≤ later) :
    check_fce4f4cb8ec2_88 later := reached_later h le
example : ¬ check_fce4f4cb8ec2_88 20170930 ∧ check_fce4f4cb8ec2_88 20171001 := by
  unfold check_fce4f4cb8ec2_88 reached
  decide

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文节选
第二十二条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c05a0e62d30_22 := reached 20201001
theorem rule_9c05a0e62d30_22 (d : Nat) (h : check_9c05a0e62d30_22 d) (later : Nat) (le : d ≤ later) :
    check_9c05a0e62d30_22 later := reached_later h le
example : ¬ check_9c05a0e62d30_22 20200930 ∧ check_9c05a0e62d30_22 20201001 := by
  unfold check_9c05a0e62d30_22 reached
  decide

end LocalLaw.Supplement
