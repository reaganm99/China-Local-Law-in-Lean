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

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第八十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1e809aaf680_80 (published day : Nat) := reached published day
theorem rule_d1e809aaf680_80 (published d later : Nat) (h : check_d1e809aaf680_80 published d) (le : d ≤ later) :
    check_d1e809aaf680_80 published later := reached_later h le
example : ¬ check_d1e809aaf680_80 20240229 20240228 := by
  unfold check_d1e809aaf680_80 reached
  decide
example : check_d1e809aaf680_80 20240229 20240229 ∧ check_d1e809aaf680_80 20240229 20240301 := by
  unfold check_d1e809aaf680_80 reached
  decide

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第五十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1cd00625b3f_57 (published day : Nat) := reached published day
theorem rule_b1cd00625b3f_57 (published d later : Nat) (h : check_b1cd00625b3f_57 published d) (le : d ≤ later) :
    check_b1cd00625b3f_57 published later := reached_later h le
example : ¬ check_b1cd00625b3f_57 20240229 20240228 := by
  unfold check_b1cd00625b3f_57 reached
  decide
example : check_b1cd00625b3f_57 20240229 20240229 ∧ check_b1cd00625b3f_57 20240229 20240301 := by
  unfold check_b1cd00625b3f_57 reached
  decide

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bab1cb1801d_30 (published day : Nat) := reached published day
theorem rule_4bab1cb1801d_30 (published d later : Nat) (h : check_4bab1cb1801d_30 published d) (le : d ≤ later) :
    check_4bab1cb1801d_30 published later := reached_later h le
example : ¬ check_4bab1cb1801d_30 20240229 20240228 := by
  unfold check_4bab1cb1801d_30 reached
  decide
example : check_4bab1cb1801d_30 20240229 20240229 ∧ check_4bab1cb1801d_30 20240229 20240301 := by
  unfold check_4bab1cb1801d_30 reached
  decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第二十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ea02266a5bf_24 (published day : Nat) := reached published day
theorem rule_1ea02266a5bf_24 (published d later : Nat) (h : check_1ea02266a5bf_24 published d) (le : d ≤ later) :
    check_1ea02266a5bf_24 published later := reached_later h le
example : ¬ check_1ea02266a5bf_24 20240229 20240228 := by
  unfold check_1ea02266a5bf_24 reached
  decide
example : check_1ea02266a5bf_24 20240229 20240229 ∧ check_1ea02266a5bf_24 20240229 20240301 := by
  unfold check_1ea02266a5bf_24 reached
  decide

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第三十三条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_886aef6abb1e_33 := reached 20211201
theorem rule_886aef6abb1e_33 (d : Nat) (h : check_886aef6abb1e_33 d) (later : Nat) (le : d ≤ later) :
    check_886aef6abb1e_33 later := reached_later h le
example : ¬ check_886aef6abb1e_33 20211130 ∧ check_886aef6abb1e_33 20211201 := by
  unfold check_886aef6abb1e_33 reached
  decide

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第二十九条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a86f8e2c5bfa_29 := reached 20210101
theorem rule_a86f8e2c5bfa_29 (d : Nat) (h : check_a86f8e2c5bfa_29 d) (later : Nat) (le : d ≤ later) :
    check_a86f8e2c5bfa_29 later := reached_later h le
example : ¬ check_a86f8e2c5bfa_29 20201231 ∧ check_a86f8e2c5bfa_29 20210101 := by
  unfold check_a86f8e2c5bfa_29 reached
  decide

end LocalLaw.Supplement
