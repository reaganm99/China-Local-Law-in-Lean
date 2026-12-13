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

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a74a7de74706_48 (published day : Nat) := reached published day
theorem rule_a74a7de74706_48 (published d later : Nat) (h : check_a74a7de74706_48 published d) (le : d ≤ later) :
    check_a74a7de74706_48 published later := reached_later h le
example : ¬ check_a74a7de74706_48 20240229 20240228 := by
  unfold check_a74a7de74706_48 reached
  decide
example : check_a74a7de74706_48 20240229 20240229 ∧ check_a74a7de74706_48 20240229 20240301 := by
  unfold check_a74a7de74706_48 reached
  decide

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第四十条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a9fd1a0ccfc_40 := reached 20221001
theorem rule_1a9fd1a0ccfc_40 (d : Nat) (h : check_1a9fd1a0ccfc_40 d) (later : Nat) (le : d ≤ later) :
    check_1a9fd1a0ccfc_40 later := reached_later h le
example : ¬ check_1a9fd1a0ccfc_40 20220930 ∧ check_1a9fd1a0ccfc_40 20221001 := by
  unfold check_1a9fd1a0ccfc_40 reached
  decide

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第三十四条（节选）　本条例自2024年3月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbdef0fec394_34 := reached 20240305
theorem rule_dbdef0fec394_34 (d : Nat) (h : check_dbdef0fec394_34 d) (later : Nat) (le : d ≤ later) :
    check_dbdef0fec394_34 later := reached_later h le
example : ¬ check_dbdef0fec394_34 20240304 ∧ check_dbdef0fec394_34 20240305 := by
  unfold check_dbdef0fec394_34 reached
  decide

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第五十三条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e735523eaed2_53 := reached 20210201
theorem rule_e735523eaed2_53 (d : Nat) (h : check_e735523eaed2_53 d) (later : Nat) (le : d ≤ later) :
    check_e735523eaed2_53 later := reached_later h le
example : ¬ check_e735523eaed2_53 20210131 ∧ check_e735523eaed2_53 20210201 := by
  unfold check_e735523eaed2_53 reached
  decide

end LocalLaw.Supplement
