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

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第四十五条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6344acd3aa4_45 := reached 20190301
theorem rule_c6344acd3aa4_45 (d : Nat) (h : check_c6344acd3aa4_45 d) (later : Nat) (le : d ≤ later) :
    check_c6344acd3aa4_45 later := reached_later h le
example : ¬ check_c6344acd3aa4_45 20190228 ∧ check_c6344acd3aa4_45 20190301 := by
  unfold check_c6344acd3aa4_45 reached
  decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第七十四条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0f6c9e5c15a_74 (published day : Nat) := reached published day
theorem rule_f0f6c9e5c15a_74 (published d later : Nat) (h : check_f0f6c9e5c15a_74 published d) (le : d ≤ later) :
    check_f0f6c9e5c15a_74 published later := reached_later h le
example : ¬ check_f0f6c9e5c15a_74 20240229 20240228 := by
  unfold check_f0f6c9e5c15a_74 reached
  decide
example : check_f0f6c9e5c15a_74 20240229 20240229 ∧ check_f0f6c9e5c15a_74 20240229 20240301 := by
  unfold check_f0f6c9e5c15a_74 reached
  decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第五十三条（节选）　本规定自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea365291c51e_53 := reached 20180901
theorem rule_ea365291c51e_53 (d : Nat) (h : check_ea365291c51e_53 d) (later : Nat) (le : d ≤ later) :
    check_ea365291c51e_53 later := reached_later h le
example : ¬ check_ea365291c51e_53 20180831 ∧ check_ea365291c51e_53 20180901 := by
  unfold check_ea365291c51e_53 reached
  decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第六十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2672f70f034_63 (published day : Nat) := reached published day
theorem rule_b2672f70f034_63 (published d later : Nat) (h : check_b2672f70f034_63 published d) (le : d ≤ later) :
    check_b2672f70f034_63 published later := reached_later h le
example : ¬ check_b2672f70f034_63 20240229 20240228 := by
  unfold check_b2672f70f034_63 reached
  decide
example : check_b2672f70f034_63 20240229 20240229 ∧ check_b2672f70f034_63 20240229 20240301 := by
  unfold check_b2672f70f034_63 reached
  decide

end LocalLaw.Supplement
