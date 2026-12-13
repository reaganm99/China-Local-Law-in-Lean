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

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第六十七条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8464127ec6a_67 := reached 20250501
theorem rule_f8464127ec6a_67 (d : Nat) (h : check_f8464127ec6a_67 d) (later : Nat) (le : d ≤ later) :
    check_f8464127ec6a_67 later := reached_later h le
example : ¬ check_f8464127ec6a_67 20250430 ∧ check_f8464127ec6a_67 20250501 := by
  unfold check_f8464127ec6a_67 reached
  decide

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第四十条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_787e04958ef7_40 := reached 20221001
theorem rule_787e04958ef7_40 (d : Nat) (h : check_787e04958ef7_40 d) (later : Nat) (le : d ≤ later) :
    check_787e04958ef7_40 later := reached_later h le
example : ¬ check_787e04958ef7_40 20220930 ∧ check_787e04958ef7_40 20221001 := by
  unfold check_787e04958ef7_40 reached
  decide

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f50eb2e5cae2_21 (published day : Nat) := reached published day
theorem rule_f50eb2e5cae2_21 (published d later : Nat) (h : check_f50eb2e5cae2_21 published d) (le : d ≤ later) :
    check_f50eb2e5cae2_21 published later := reached_later h le
example : ¬ check_f50eb2e5cae2_21 20240229 20240228 := by
  unfold check_f50eb2e5cae2_21 reached
  decide
example : check_f50eb2e5cae2_21 20240229 20240229 ∧ check_f50eb2e5cae2_21 20240229 20240301 := by
  unfold check_f50eb2e5cae2_21 reached
  decide

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第二十三条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3751c6989b44_23 := reached 20251201
theorem rule_3751c6989b44_23 (d : Nat) (h : check_3751c6989b44_23 d) (later : Nat) (le : d ≤ later) :
    check_3751c6989b44_23 later := reached_later h le
example : ¬ check_3751c6989b44_23 20251130 ∧ check_3751c6989b44_23 20251201 := by
  unfold check_3751c6989b44_23 reached
  decide

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第二十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd538ac1607f_26 (published day : Nat) := reached published day
theorem rule_fd538ac1607f_26 (published d later : Nat) (h : check_fd538ac1607f_26 published d) (le : d ≤ later) :
    check_fd538ac1607f_26 published later := reached_later h le
example : ¬ check_fd538ac1607f_26 20240229 20240228 := by
  unfold check_fd538ac1607f_26 reached
  decide
example : check_fd538ac1607f_26 20240229 20240229 ∧ check_fd538ac1607f_26 20240229 20240301 := by
  unfold check_fd538ac1607f_26 reached
  decide

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db9752601df9_21 (published day : Nat) := reached published day
theorem rule_db9752601df9_21 (published d later : Nat) (h : check_db9752601df9_21 published d) (le : d ≤ later) :
    check_db9752601df9_21 published later := reached_later h le
example : ¬ check_db9752601df9_21 20240229 20240228 := by
  unfold check_db9752601df9_21 reached
  decide
example : check_db9752601df9_21 20240229 20240229 ∧ check_db9752601df9_21 20240229 20240301 := by
  unfold check_db9752601df9_21 reached
  decide

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第十一条（节选）　本规定自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe5cde4812da_11 := reached 20250101
theorem rule_fe5cde4812da_11 (d : Nat) (h : check_fe5cde4812da_11 d) (later : Nat) (le : d ≤ later) :
    check_fe5cde4812da_11 later := reached_later h le
example : ¬ check_fe5cde4812da_11 20241231 ∧ check_fe5cde4812da_11 20250101 := by
  unfold check_fe5cde4812da_11 reached
  decide

end LocalLaw.Supplement
