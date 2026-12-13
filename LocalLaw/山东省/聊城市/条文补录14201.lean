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

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第六十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cc1596624e5_64 (published day : Nat) := reached published day
theorem rule_8cc1596624e5_64 (published d later : Nat) (h : check_8cc1596624e5_64 published d) (le : d ≤ later) :
    check_8cc1596624e5_64 published later := reached_later h le
example : ¬ check_8cc1596624e5_64 20240229 20240228 := by
  unfold check_8cc1596624e5_64 reached
  decide
example : check_8cc1596624e5_64 20240229 20240229 ∧ check_8cc1596624e5_64 20240229 20240301 := by
  unfold check_8cc1596624e5_64 reached
  decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第六十二条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f51297b3b9c9_62 := reached 20181201
theorem rule_f51297b3b9c9_62 (d : Nat) (h : check_f51297b3b9c9_62 d) (later : Nat) (le : d ≤ later) :
    check_f51297b3b9c9_62 later := reached_later h le
example : ¬ check_f51297b3b9c9_62 20181130 ∧ check_f51297b3b9c9_62 20181201 := by
  unfold check_f51297b3b9c9_62 reached
  decide

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第四十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe26c23acc48_46 := reached 20200101
theorem rule_fe26c23acc48_46 (d : Nat) (h : check_fe26c23acc48_46 d) (later : Nat) (le : d ≤ later) :
    check_fe26c23acc48_46 later := reached_later h le
example : ¬ check_fe26c23acc48_46 20191231 ∧ check_fe26c23acc48_46 20200101 := by
  unfold check_fe26c23acc48_46 reached
  decide

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第五十七条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c05b328b2e02_57 := reached 20180501
theorem rule_c05b328b2e02_57 (d : Nat) (h : check_c05b328b2e02_57 d) (later : Nat) (le : d ≤ later) :
    check_c05b328b2e02_57 later := reached_later h le
example : ¬ check_c05b328b2e02_57 20180430 ∧ check_c05b328b2e02_57 20180501 := by
  unfold check_c05b328b2e02_57 reached
  decide

end LocalLaw.Supplement
