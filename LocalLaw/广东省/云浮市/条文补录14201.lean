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

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第七十五条（节选）　本条例自2016年3月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a8025cadf57_75 := reached 20160331
theorem rule_2a8025cadf57_75 (d : Nat) (h : check_2a8025cadf57_75 d) (later : Nat) (le : d ≤ later) :
    check_2a8025cadf57_75 later := reached_later h le
example : ¬ check_2a8025cadf57_75 20160330 ∧ check_2a8025cadf57_75 20160331 := by
  unfold check_2a8025cadf57_75 reached
  decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第五十六条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a17d194bf51c_56 := reached 20250301
theorem rule_a17d194bf51c_56 (d : Nat) (h : check_a17d194bf51c_56 d) (later : Nat) (le : d ≤ later) :
    check_a17d194bf51c_56 later := reached_later h le
example : ¬ check_a17d194bf51c_56 20250228 ∧ check_a17d194bf51c_56 20250301 := by
  unfold check_a17d194bf51c_56 reached
  decide

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第三十六条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00da94801d25_36 := reached 20230901
theorem rule_00da94801d25_36 (d : Nat) (h : check_00da94801d25_36 d) (later : Nat) (le : d ≤ later) :
    check_00da94801d25_36 later := reached_later h le
example : ¬ check_00da94801d25_36 20230831 ∧ check_00da94801d25_36 20230901 := by
  unfold check_00da94801d25_36 reached
  decide

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff5339fdfd24_30 (published day : Nat) := reached published day
theorem rule_ff5339fdfd24_30 (published d later : Nat) (h : check_ff5339fdfd24_30 published d) (le : d ≤ later) :
    check_ff5339fdfd24_30 published later := reached_later h le
example : ¬ check_ff5339fdfd24_30 20240229 20240228 := by
  unfold check_ff5339fdfd24_30 reached
  decide
example : check_ff5339fdfd24_30 20240229 20240229 ∧ check_ff5339fdfd24_30 20240229 20240301 := by
  unfold check_ff5339fdfd24_30 reached
  decide

end LocalLaw.Supplement
