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

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43395950b01d_36 (published day : Nat) := reached published day
theorem rule_43395950b01d_36 (published d later : Nat) (h : check_43395950b01d_36 published d) (le : d ≤ later) :
    check_43395950b01d_36 published later := reached_later h le
example : ¬ check_43395950b01d_36 20240229 20240228 := by
  unfold check_43395950b01d_36 reached
  decide
example : check_43395950b01d_36 20240229 20240229 ∧ check_43395950b01d_36 20240229 20240301 := by
  unfold check_43395950b01d_36 reached
  decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第八十条（节选）　本条例自2016年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4aa6790e2e10_80 := reached 20160401
theorem rule_4aa6790e2e10_80 (d : Nat) (h : check_4aa6790e2e10_80 d) (later : Nat) (le : d ≤ later) :
    check_4aa6790e2e10_80 later := reached_later h le
example : ¬ check_4aa6790e2e10_80 20160331 ∧ check_4aa6790e2e10_80 20160401 := by
  unfold check_4aa6790e2e10_80 reached
  decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_645ab9e87136_38 (published day : Nat) := reached published day
theorem rule_645ab9e87136_38 (published d later : Nat) (h : check_645ab9e87136_38 published d) (le : d ≤ later) :
    check_645ab9e87136_38 published later := reached_later h le
example : ¬ check_645ab9e87136_38 20240229 20240228 := by
  unfold check_645ab9e87136_38 reached
  decide
example : check_645ab9e87136_38 20240229 20240229 ∧ check_645ab9e87136_38 20240229 20240301 := by
  unfold check_645ab9e87136_38 reached
  decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第六十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfe44ea86808_64 (published day : Nat) := reached published day
theorem rule_bfe44ea86808_64 (published d later : Nat) (h : check_bfe44ea86808_64 published d) (le : d ≤ later) :
    check_bfe44ea86808_64 published later := reached_later h le
example : ¬ check_bfe44ea86808_64 20240229 20240228 := by
  unfold check_bfe44ea86808_64 reached
  decide
example : check_bfe44ea86808_64 20240229 20240229 ∧ check_bfe44ea86808_64 20240229 20240301 := by
  unfold check_bfe44ea86808_64 reached
  decide

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第二十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc7537a5f477_25 (published day : Nat) := reached published day
theorem rule_fc7537a5f477_25 (published d later : Nat) (h : check_fc7537a5f477_25 published d) (le : d ≤ later) :
    check_fc7537a5f477_25 published later := reached_later h le
example : ¬ check_fc7537a5f477_25 20240229 20240228 := by
  unfold check_fc7537a5f477_25 reached
  decide
example : check_fc7537a5f477_25 20240229 20240229 ∧ check_fc7537a5f477_25 20240229 20240301 := by
  unfold check_fc7537a5f477_25 reached
  decide

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_474d8c5b5e06_31 (published day : Nat) := reached published day
theorem rule_474d8c5b5e06_31 (published d later : Nat) (h : check_474d8c5b5e06_31 published d) (le : d ≤ later) :
    check_474d8c5b5e06_31 published later := reached_later h le
example : ¬ check_474d8c5b5e06_31 20240229 20240228 := by
  unfold check_474d8c5b5e06_31 reached
  decide
example : check_474d8c5b5e06_31 20240229 20240229 ∧ check_474d8c5b5e06_31 20240229 20240301 := by
  unfold check_474d8c5b5e06_31 reached
  decide

end LocalLaw.Supplement
