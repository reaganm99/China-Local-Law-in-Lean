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

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第四十七条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82213b7c4ea9_47 := reached 20170101
theorem rule_82213b7c4ea9_47 (d : Nat) (h : check_82213b7c4ea9_47 d) (later : Nat) (le : d ≤ later) :
    check_82213b7c4ea9_47 later := reached_later h le
example : ¬ check_82213b7c4ea9_47 20161231 ∧ check_82213b7c4ea9_47 20170101 := by
  unfold check_82213b7c4ea9_47 reached
  decide

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第五十条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6706978b09b5_50 := reached 20191101
theorem rule_6706978b09b5_50 (d : Nat) (h : check_6706978b09b5_50 d) (later : Nat) (le : d ≤ later) :
    check_6706978b09b5_50 later := reached_later h le
example : ¬ check_6706978b09b5_50 20191031 ∧ check_6706978b09b5_50 20191101 := by
  unfold check_6706978b09b5_50 reached
  decide

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第四十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfe6c882ef56_42 := reached 20210101
theorem rule_dfe6c882ef56_42 (d : Nat) (h : check_dfe6c882ef56_42 d) (later : Nat) (le : d ≤ later) :
    check_dfe6c882ef56_42 later := reached_later h le
example : ¬ check_dfe6c882ef56_42 20201231 ∧ check_dfe6c882ef56_42 20210101 := by
  unfold check_dfe6c882ef56_42 reached
  decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第三十九条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2667b19caf67_39 := reached 20171101
theorem rule_2667b19caf67_39 (d : Nat) (h : check_2667b19caf67_39 d) (later : Nat) (le : d ≤ later) :
    check_2667b19caf67_39 later := reached_later h le
example : ¬ check_2667b19caf67_39 20171031 ∧ check_2667b19caf67_39 20171101 := by
  unfold check_2667b19caf67_39 reached
  decide

end LocalLaw.Supplement
