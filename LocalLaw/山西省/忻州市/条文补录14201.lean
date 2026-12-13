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

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0862ef7bf1b2_39 (published day : Nat) := reached published day
theorem rule_0862ef7bf1b2_39 (published d later : Nat) (h : check_0862ef7bf1b2_39 published d) (le : d ≤ later) :
    check_0862ef7bf1b2_39 published later := reached_later h le
example : ¬ check_0862ef7bf1b2_39 20240229 20240228 := by
  unfold check_0862ef7bf1b2_39 reached
  decide
example : check_0862ef7bf1b2_39 20240229 20240229 ∧ check_0862ef7bf1b2_39 20240229 20240301 := by
  unfold check_0862ef7bf1b2_39 reached
  decide

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第五十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c9aadab148a_57 (published day : Nat) := reached published day
theorem rule_8c9aadab148a_57 (published d later : Nat) (h : check_8c9aadab148a_57 published d) (le : d ≤ later) :
    check_8c9aadab148a_57 published later := reached_later h le
example : ¬ check_8c9aadab148a_57 20240229 20240228 := by
  unfold check_8c9aadab148a_57 reached
  decide
example : check_8c9aadab148a_57 20240229 20240229 ∧ check_8c9aadab148a_57 20240229 20240301 := by
  unfold check_8c9aadab148a_57 reached
  decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第七十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7984eee300de_72 (published day : Nat) := reached published day
theorem rule_7984eee300de_72 (published d later : Nat) (h : check_7984eee300de_72 published d) (le : d ≤ later) :
    check_7984eee300de_72 published later := reached_later h le
example : ¬ check_7984eee300de_72 20240229 20240228 := by
  unfold check_7984eee300de_72 reached
  decide
example : check_7984eee300de_72 20240229 20240229 ∧ check_7984eee300de_72 20240229 20240301 := by
  unfold check_7984eee300de_72 reached
  decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第七十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7404f1a78c8_71 (published day : Nat) := reached published day
theorem rule_d7404f1a78c8_71 (published d later : Nat) (h : check_d7404f1a78c8_71 published d) (le : d ≤ later) :
    check_d7404f1a78c8_71 published later := reached_later h le
example : ¬ check_d7404f1a78c8_71 20240229 20240228 := by
  unfold check_d7404f1a78c8_71 reached
  decide
example : check_d7404f1a78c8_71 20240229 20240229 ∧ check_d7404f1a78c8_71 20240229 20240301 := by
  unfold check_d7404f1a78c8_71 reached
  decide

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2f38f12b7e2_34 (published day : Nat) := reached published day
theorem rule_b2f38f12b7e2_34 (published d later : Nat) (h : check_b2f38f12b7e2_34 published d) (le : d ≤ later) :
    check_b2f38f12b7e2_34 published later := reached_later h le
example : ¬ check_b2f38f12b7e2_34 20240229 20240228 := by
  unfold check_b2f38f12b7e2_34 reached
  decide
example : check_b2f38f12b7e2_34 20240229 20240229 ∧ check_b2f38f12b7e2_34 20240229 20240301 := by
  unfold check_b2f38f12b7e2_34 reached
  decide

end LocalLaw.Supplement
