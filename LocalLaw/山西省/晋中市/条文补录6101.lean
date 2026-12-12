import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第十一条（节选）　电动自行车所有人申请办理注册登记，应当现场交验车辆并提交以下材料：（一）电动自行车所有人的身份证明或者统一社会信用代码证书；（二）购车发票或者车辆其他合法来源证明；
列举前两项分别核对
-/
def check_3bd5ade0056f_11 : Rule :=
  ⟨"电动自行车所有人申请办理注册登记，应当现场交验车辆并提交以下材料", .must, "电动自行车所有人的身份证明或者统一社会信用代码证书", "购车发票或者车辆其他合法来源证明"⟩
theorem rule_3bd5ade0056f_11 (e : Evidence) (i : Position) :
    review check_3bd5ade0056f_11 e i = .fulfilled ↔
    e.applies check_3bd5ade0056f_11 i (words check_3bd5ade0056f_11 i) = .yes ∧
    e.fact check_3bd5ade0056f_11 i (words check_3bd5ade0056f_11 i) = .yes :=
  positive_iff check_3bd5ade0056f_11 e i
example : tests check_3bd5ade0056f_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第十八条（节选）　驾驶电动自行车上道路行驶，应当遵守下列通行规定：（一）在非机动车道内行驶，没有非机动车道的靠车行道的右侧行驶；（二）在非机动车道内行驶时，最高时速不得超过十五公里；
列举前两项分别核对
-/
def check_3bd5ade0056f_18 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，应当遵守下列通行规定", .must, "在非机动车道内行驶，没有非机动车道的靠车行道的右侧行驶", "在非机动车道内行驶时，最高时速不得超过十五公里"⟩
theorem rule_3bd5ade0056f_18 (e : Evidence) (i : Position) :
    review check_3bd5ade0056f_18 e i = .fulfilled ↔
    e.applies check_3bd5ade0056f_18 i (words check_3bd5ade0056f_18 i) = .yes ∧
    e.fact check_3bd5ade0056f_18 i (words check_3bd5ade0056f_18 i) = .yes :=
  positive_iff check_3bd5ade0056f_18 e i
example : tests check_3bd5ade0056f_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
