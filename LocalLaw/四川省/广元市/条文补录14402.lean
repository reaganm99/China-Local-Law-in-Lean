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

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第五十条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8e580e6f49d_50 := reached 20240501
theorem rule_d8e580e6f49d_50 (d : Nat) (h : check_d8e580e6f49d_50 d) (later : Nat) (le : d ≤ later) :
    check_d8e580e6f49d_50 later := reached_later h le
example : ¬ check_d8e580e6f49d_50 20240430 ∧ check_d8e580e6f49d_50 20240501 := by
  unfold check_d8e580e6f49d_50 reached
  decide

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第三十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4f5e94db980_32 := reached 20230101
theorem rule_b4f5e94db980_32 (d : Nat) (h : check_b4f5e94db980_32 d) (later : Nat) (le : d ≤ later) :
    check_b4f5e94db980_32 later := reached_later h le
example : ¬ check_b4f5e94db980_32 20221231 ∧ check_b4f5e94db980_32 20230101 := by
  unfold check_b4f5e94db980_32 reached
  decide

end LocalLaw.Supplement
