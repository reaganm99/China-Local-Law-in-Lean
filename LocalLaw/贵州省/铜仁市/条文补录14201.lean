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

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第三十三条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_04718a3f0212_33 := reached 20250101
theorem rule_04718a3f0212_33 (d : Nat) (h : check_04718a3f0212_33 d) (later : Nat) (le : d ≤ later) :
    check_04718a3f0212_33 later := reached_later h le
example : ¬ check_04718a3f0212_33 20241231 ∧ check_04718a3f0212_33 20250101 := by
  unfold check_04718a3f0212_33 reached
  decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第四十二条（节选）　本条例自2023年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_adebd5adb14a_42 := reached 20230801
theorem rule_adebd5adb14a_42 (d : Nat) (h : check_adebd5adb14a_42 d) (later : Nat) (le : d ≤ later) :
    check_adebd5adb14a_42 later := reached_later h le
example : ¬ check_adebd5adb14a_42 20230731 ∧ check_adebd5adb14a_42 20230801 := by
  unfold check_adebd5adb14a_42 reached
  decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第三十三条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d65ba0f938fb_33 := reached 20200101
theorem rule_d65ba0f938fb_33 (d : Nat) (h : check_d65ba0f938fb_33 d) (later : Nat) (le : d ≤ later) :
    check_d65ba0f938fb_33 later := reached_later h le
example : ¬ check_d65ba0f938fb_33 20191231 ∧ check_d65ba0f938fb_33 20200101 := by
  unfold check_d65ba0f938fb_33 reached
  decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第六十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfa8fd5d6c45_64 (published day : Nat) := reached published day
theorem rule_dfa8fd5d6c45_64 (published d later : Nat) (h : check_dfa8fd5d6c45_64 published d) (le : d ≤ later) :
    check_dfa8fd5d6c45_64 published later := reached_later h le
example : ¬ check_dfa8fd5d6c45_64 20240229 20240228 := by
  unfold check_dfa8fd5d6c45_64 reached
  decide
example : check_dfa8fd5d6c45_64 20240229 20240229 ∧ check_dfa8fd5d6c45_64 20240229 20240301 := by
  unfold check_dfa8fd5d6c45_64 reached
  decide

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第二十二条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb2863c7aff1_22 := reached 20230301
theorem rule_fb2863c7aff1_22 (d : Nat) (h : check_fb2863c7aff1_22 d) (later : Nat) (le : d ≤ later) :
    check_fb2863c7aff1_22 later := reached_later h le
example : ¬ check_fb2863c7aff1_22 20230228 ∧ check_fb2863c7aff1_22 20230301 := by
  unfold check_fb2863c7aff1_22 reached
  decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第五十三条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93fc3bbf704f_53 := reached 20171001
theorem rule_93fc3bbf704f_53 (d : Nat) (h : check_93fc3bbf704f_53 d) (later : Nat) (le : d ≤ later) :
    check_93fc3bbf704f_53 later := reached_later h le
example : ¬ check_93fc3bbf704f_53 20170930 ∧ check_93fc3bbf704f_53 20171001 := by
  unfold check_93fc3bbf704f_53 reached
  decide

end LocalLaw.Supplement
