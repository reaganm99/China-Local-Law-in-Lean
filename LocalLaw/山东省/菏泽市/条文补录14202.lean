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

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第五十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc7809cddabc_59 (published day : Nat) := reached published day
theorem rule_bc7809cddabc_59 (published d later : Nat) (h : check_bc7809cddabc_59 published d) (le : d ≤ later) :
    check_bc7809cddabc_59 published later := reached_later h le
example : ¬ check_bc7809cddabc_59 20240229 20240228 := by
  unfold check_bc7809cddabc_59 reached
  decide
example : check_bc7809cddabc_59 20240229 20240229 ∧ check_bc7809cddabc_59 20240229 20240301 := by
  unfold check_bc7809cddabc_59 reached
  decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa0e2ee84748_68 (published day : Nat) := reached published day
theorem rule_fa0e2ee84748_68 (published d later : Nat) (h : check_fa0e2ee84748_68 published d) (le : d ≤ later) :
    check_fa0e2ee84748_68 published later := reached_later h le
example : ¬ check_fa0e2ee84748_68 20240229 20240228 := by
  unfold check_fa0e2ee84748_68 reached
  decide
example : check_fa0e2ee84748_68 20240229 20240229 ∧ check_fa0e2ee84748_68 20240229 20240301 := by
  unfold check_fa0e2ee84748_68 reached
  decide

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第五十六条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27cc98f88101_56 := reached 20161201
theorem rule_27cc98f88101_56 (d : Nat) (h : check_27cc98f88101_56 d) (later : Nat) (le : d ≤ later) :
    check_27cc98f88101_56 later := reached_later h le
example : ¬ check_27cc98f88101_56 20161130 ∧ check_27cc98f88101_56 20161201 := by
  unfold check_27cc98f88101_56 reached
  decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第三十八条（节选）　本条例自2019年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0556c9396557_38 := reached 20190401
theorem rule_0556c9396557_38 (d : Nat) (h : check_0556c9396557_38 d) (later : Nat) (le : d ≤ later) :
    check_0556c9396557_38 later := reached_later h le
example : ¬ check_0556c9396557_38 20190331 ∧ check_0556c9396557_38 20190401 := by
  unfold check_0556c9396557_38 reached
  decide

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b63ffe859fa_48 (published day : Nat) := reached published day
theorem rule_9b63ffe859fa_48 (published d later : Nat) (h : check_9b63ffe859fa_48 published d) (le : d ≤ later) :
    check_9b63ffe859fa_48 published later := reached_later h le
example : ¬ check_9b63ffe859fa_48 20240229 20240228 := by
  unfold check_9b63ffe859fa_48 reached
  decide
example : check_9b63ffe859fa_48 20240229 20240229 ∧ check_9b63ffe859fa_48 20240229 20240301 := by
  unfold check_9b63ffe859fa_48 reached
  decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第四十一条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1eda1e2d04f7_41 := reached 20180501
theorem rule_1eda1e2d04f7_41 (d : Nat) (h : check_1eda1e2d04f7_41 d) (later : Nat) (le : d ≤ later) :
    check_1eda1e2d04f7_41 later := reached_later h le
example : ¬ check_1eda1e2d04f7_41 20180430 ∧ check_1eda1e2d04f7_41 20180501 := by
  unfold check_1eda1e2d04f7_41 reached
  decide

end LocalLaw.Supplement
