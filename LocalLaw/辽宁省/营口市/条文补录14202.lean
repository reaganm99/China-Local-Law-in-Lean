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

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第八十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bcc604ae9f4_83 (published day : Nat) := reached published day
theorem rule_0bcc604ae9f4_83 (published d later : Nat) (h : check_0bcc604ae9f4_83 published d) (le : d ≤ later) :
    check_0bcc604ae9f4_83 published later := reached_later h le
example : ¬ check_0bcc604ae9f4_83 20240229 20240228 := by
  unfold check_0bcc604ae9f4_83 reached
  decide
example : check_0bcc604ae9f4_83 20240229 20240229 ∧ check_0bcc604ae9f4_83 20240229 20240301 := by
  unfold check_0bcc604ae9f4_83 reached
  decide

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三十九条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f29c50d73e8b_39 := reached 20231101
theorem rule_f29c50d73e8b_39 (d : Nat) (h : check_f29c50d73e8b_39 d) (later : Nat) (le : d ≤ later) :
    check_f29c50d73e8b_39 later := reached_later h le
example : ¬ check_f29c50d73e8b_39 20231031 ∧ check_f29c50d73e8b_39 20231101 := by
  unfold check_f29c50d73e8b_39 reached
  decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第六十一条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32a51c9df1f8_61 := reached 20170101
theorem rule_32a51c9df1f8_61 (d : Nat) (h : check_32a51c9df1f8_61 d) (later : Nat) (le : d ≤ later) :
    check_32a51c9df1f8_61 later := reached_later h le
example : ¬ check_32a51c9df1f8_61 20161231 ∧ check_32a51c9df1f8_61 20170101 := by
  unfold check_32a51c9df1f8_61 reached
  decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第四十四条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c75d3640d9e_44 := reached 20171101
theorem rule_1c75d3640d9e_44 (d : Nat) (h : check_1c75d3640d9e_44 d) (later : Nat) (le : d ≤ later) :
    check_1c75d3640d9e_44 later := reached_later h le
example : ¬ check_1c75d3640d9e_44 20171031 ∧ check_1c75d3640d9e_44 20171101 := by
  unfold check_1c75d3640d9e_44 reached
  decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1af973c245bb_42 (published day : Nat) := reached published day
theorem rule_1af973c245bb_42 (published d later : Nat) (h : check_1af973c245bb_42 published d) (le : d ≤ later) :
    check_1af973c245bb_42 published later := reached_later h le
example : ¬ check_1af973c245bb_42 20240229 20240228 := by
  unfold check_1af973c245bb_42 reached
  decide
example : check_1af973c245bb_42 20240229 20240229 ∧ check_1af973c245bb_42 20240229 20240301 := by
  unfold check_1af973c245bb_42 reached
  decide

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第四十九条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fe317f3f6e9_49 := reached 20210501
theorem rule_9fe317f3f6e9_49 (d : Nat) (h : check_9fe317f3f6e9_49 d) (later : Nat) (le : d ≤ later) :
    check_9fe317f3f6e9_49 later := reached_later h le
example : ¬ check_9fe317f3f6e9_49 20210430 ∧ check_9fe317f3f6e9_49 20210501 := by
  unfold check_9fe317f3f6e9_49 reached
  decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第六十二条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3e7ee6c0924_62 := reached 20200501
theorem rule_c3e7ee6c0924_62 (d : Nat) (h : check_c3e7ee6c0924_62 d) (later : Nat) (le : d ≤ later) :
    check_c3e7ee6c0924_62 later := reached_later h le
example : ¬ check_c3e7ee6c0924_62 20200430 ∧ check_c3e7ee6c0924_62 20200501 := by
  unfold check_c3e7ee6c0924_62 reached
  decide

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第二十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb769f1df913_28 := reached 20170101
theorem rule_eb769f1df913_28 (d : Nat) (h : check_eb769f1df913_28 d) (later : Nat) (le : d ≤ later) :
    check_eb769f1df913_28 later := reached_later h le
example : ¬ check_eb769f1df913_28 20161231 ∧ check_eb769f1df913_28 20170101 := by
  unfold check_eb769f1df913_28 reached
  decide

end LocalLaw.Supplement
