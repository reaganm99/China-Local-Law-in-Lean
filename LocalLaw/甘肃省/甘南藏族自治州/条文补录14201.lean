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

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十九条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_594403bd1123_39 := reached 20221201
theorem rule_594403bd1123_39 (d : Nat) (h : check_594403bd1123_39 d) (later : Nat) (le : d ≤ later) :
    check_594403bd1123_39 later := reached_later h le
example : ¬ check_594403bd1123_39 20221130 ∧ check_594403bd1123_39 20221201 := by
  unfold check_594403bd1123_39 reached
  decide

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d34c929c5ad_44 (published day : Nat) := reached published day
theorem rule_0d34c929c5ad_44 (published d later : Nat) (h : check_0d34c929c5ad_44 published d) (le : d ≤ later) :
    check_0d34c929c5ad_44 published later := reached_later h le
example : ¬ check_0d34c929c5ad_44 20240229 20240228 := by
  unfold check_0d34c929c5ad_44 reached
  decide
example : check_0d34c929c5ad_44 20240229 20240229 ∧ check_0d34c929c5ad_44 20240229 20240301 := by
  unfold check_0d34c929c5ad_44 reached
  decide

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第三十二条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ff6ed31e8b0_32 := reached 20231001
theorem rule_7ff6ed31e8b0_32 (d : Nat) (h : check_7ff6ed31e8b0_32 d) (later : Nat) (le : d ≤ later) :
    check_7ff6ed31e8b0_32 later := reached_later h le
example : ¬ check_7ff6ed31e8b0_32 20230930 ∧ check_7ff6ed31e8b0_32 20231001 := by
  unfold check_7ff6ed31e8b0_32 reached
  decide

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三十七条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b75c0677101_37 := reached 20210901
theorem rule_8b75c0677101_37 (d : Nat) (h : check_8b75c0677101_37 d) (later : Nat) (le : d ≤ later) :
    check_8b75c0677101_37 later := reached_later h le
example : ¬ check_8b75c0677101_37 20210831 ∧ check_8b75c0677101_37 20210901 := by
  unfold check_8b75c0677101_37 reached
  decide

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第五十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_276f5d20afaa_56 (published day : Nat) := reached published day
theorem rule_276f5d20afaa_56 (published d later : Nat) (h : check_276f5d20afaa_56 published d) (le : d ≤ later) :
    check_276f5d20afaa_56 published later := reached_later h le
example : ¬ check_276f5d20afaa_56 20240229 20240228 := by
  unfold check_276f5d20afaa_56 reached
  decide
example : check_276f5d20afaa_56 20240229 20240229 ∧ check_276f5d20afaa_56 20240229 20240301 := by
  unfold check_276f5d20afaa_56 reached
  decide

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第二十六条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d437548f3d9_26 := reached 20240101
theorem rule_5d437548f3d9_26 (d : Nat) (h : check_5d437548f3d9_26 d) (later : Nat) (le : d ≤ later) :
    check_5d437548f3d9_26 later := reached_later h le
example : ¬ check_5d437548f3d9_26 20231231 ∧ check_5d437548f3d9_26 20240101 := by
  unfold check_5d437548f3d9_26 reached
  decide

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e170ceb835b4_58 (published day : Nat) := reached published day
theorem rule_e170ceb835b4_58 (published d later : Nat) (h : check_e170ceb835b4_58 published d) (le : d ≤ later) :
    check_e170ceb835b4_58 published later := reached_later h le
example : ¬ check_e170ceb835b4_58 20240229 20240228 := by
  unfold check_e170ceb835b4_58 reached
  decide
example : check_e170ceb835b4_58 20240229 20240229 ∧ check_e170ceb835b4_58 20240229 20240301 := by
  unfold check_e170ceb835b4_58 reached
  decide

end LocalLaw.Supplement
