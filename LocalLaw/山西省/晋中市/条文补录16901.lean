import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第十七条（节选）　电梯使用单位应当履行下列安全管理义务：（一）依法办理电梯使用登记，在电梯显著位置明示并及时更新特种设备使用标志、警示标志和应急救援电话等；（二）按照规定设置电梯安全管理机构或者配备安全管理人员，并制定安全管理人员守则；
按共同前提逐项核对前两项归属
-/
def check_8d97717d95e4_17 : Rule :=
  ⟨"电梯使用单位应当履行下列安全管理义务", .member, "依法办理电梯使用登记，在电梯显著位置明示并及时更新特种设备使用标志、警示标志和应急救援电话等", "按照规定设置电梯安全管理机构或者配备安全管理人员，并制定安全管理人员守则"⟩
theorem rule_8d97717d95e4_17 (e : Evidence) (i : Position) :
    review check_8d97717d95e4_17 e i = .listed ↔
    e.applies check_8d97717d95e4_17 i (words check_8d97717d95e4_17 i) = .yes ∧
    e.fact check_8d97717d95e4_17 i (words check_8d97717d95e4_17 i) = .yes :=
  positive_iff check_8d97717d95e4_17 e i
example : tests check_8d97717d95e4_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
