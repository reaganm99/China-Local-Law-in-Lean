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

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第六十六条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd9587d1fa35_66 := reached 20170301
theorem rule_cd9587d1fa35_66 (d : Nat) (h : check_cd9587d1fa35_66 d) (later : Nat) (le : d ≤ later) :
    check_cd9587d1fa35_66 later := reached_later h le
example : ¬ check_cd9587d1fa35_66 20170228 ∧ check_cd9587d1fa35_66 20170301 := by
  unfold check_cd9587d1fa35_66 reached
  decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第八十六条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff8c0b74d175_86 := reached 20160501
theorem rule_ff8c0b74d175_86 (d : Nat) (h : check_ff8c0b74d175_86 d) (later : Nat) (le : d ≤ later) :
    check_ff8c0b74d175_86 later := reached_later h le
example : ¬ check_ff8c0b74d175_86 20160430 ∧ check_ff8c0b74d175_86 20160501 := by
  unfold check_ff8c0b74d175_86 reached
  decide

end LocalLaw.Supplement
