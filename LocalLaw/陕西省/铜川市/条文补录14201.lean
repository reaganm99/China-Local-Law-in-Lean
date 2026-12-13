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

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第八十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75f8636c416e_83 (published day : Nat) := reached published day
theorem rule_75f8636c416e_83 (published d later : Nat) (h : check_75f8636c416e_83 published d) (le : d ≤ later) :
    check_75f8636c416e_83 published later := reached_later h le
example : ¬ check_75f8636c416e_83 20240229 20240228 := by
  unfold check_75f8636c416e_83 reached
  decide
example : check_75f8636c416e_83 20240229 20240229 ∧ check_75f8636c416e_83 20240229 20240301 := by
  unfold check_75f8636c416e_83 reached
  decide

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第三十七条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b13ea9cd0e2_37 := reached 20200201
theorem rule_4b13ea9cd0e2_37 (d : Nat) (h : check_4b13ea9cd0e2_37 d) (later : Nat) (le : d ≤ later) :
    check_4b13ea9cd0e2_37 later := reached_later h le
example : ¬ check_4b13ea9cd0e2_37 20200131 ∧ check_4b13ea9cd0e2_37 20200201 := by
  unfold check_4b13ea9cd0e2_37 reached
  decide

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f20c5e627f87_42 (published day : Nat) := reached published day
theorem rule_f20c5e627f87_42 (published d later : Nat) (h : check_f20c5e627f87_42 published d) (le : d ≤ later) :
    check_f20c5e627f87_42 published later := reached_later h le
example : ¬ check_f20c5e627f87_42 20240229 20240228 := by
  unfold check_f20c5e627f87_42 reached
  decide
example : check_f20c5e627f87_42 20240229 20240229 ∧ check_f20c5e627f87_42 20240229 20240301 := by
  unfold check_f20c5e627f87_42 reached
  decide

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第四十二条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8855950f0cf_42 := reached 20191201
theorem rule_a8855950f0cf_42 (d : Nat) (h : check_a8855950f0cf_42 d) (later : Nat) (le : d ≤ later) :
    check_a8855950f0cf_42 later := reached_later h le
example : ¬ check_a8855950f0cf_42 20191130 ∧ check_a8855950f0cf_42 20191201 := by
  unfold check_a8855950f0cf_42 reached
  decide

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第五十七条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3e9e3a88205_57 := reached 20231001
theorem rule_b3e9e3a88205_57 (d : Nat) (h : check_b3e9e3a88205_57 d) (later : Nat) (le : d ≤ later) :
    check_b3e9e3a88205_57 later := reached_later h le
example : ¬ check_b3e9e3a88205_57 20230930 ∧ check_b3e9e3a88205_57 20231001 := by
  unfold check_b3e9e3a88205_57 reached
  decide

/- 《铜川市野生鸟类保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221
原文节选
第十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_032095b10e67_10 (published day : Nat) := reached published day
theorem rule_032095b10e67_10 (published d later : Nat) (h : check_032095b10e67_10 published d) (le : d ≤ later) :
    check_032095b10e67_10 published later := reached_later h le
example : ¬ check_032095b10e67_10 20240229 20240228 := by
  unfold check_032095b10e67_10 reached
  decide
example : check_032095b10e67_10 20240229 20240229 ∧ check_032095b10e67_10 20240229 20240301 := by
  unfold check_032095b10e67_10 reached
  decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b59817a509b_41 (published day : Nat) := reached published day
theorem rule_0b59817a509b_41 (published d later : Nat) (h : check_0b59817a509b_41 published d) (le : d ≤ later) :
    check_0b59817a509b_41 published later := reached_later h le
example : ¬ check_0b59817a509b_41 20240229 20240228 := by
  unfold check_0b59817a509b_41 reached
  decide
example : check_0b59817a509b_41 20240229 20240229 ∧ check_0b59817a509b_41 20240229 20240301 := by
  unfold check_0b59817a509b_41 reached
  decide

end LocalLaw.Supplement
