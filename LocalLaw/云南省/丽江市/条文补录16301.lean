import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第八条（节选）　倡导下列文明行为：（一）等候服务依次排队，乘用电梯先出后进，上下楼梯靠右通行；（二）娱乐健身合理使用场地、设施、设备，在公共场所和公共交通工具内控制手机及其他电子设备音量、不大声喧哗；
按引导语核对前两项的归属
-/
def check_7e89b130f6b0_8 : Rule :=
  ⟨"倡导下列文明行为", .member, "等候服务依次排队，乘用电梯先出后进，上下楼梯靠右通行", "娱乐健身合理使用场地、设施、设备，在公共场所和公共交通工具内控制手机及其他电子设备音量、不大声喧哗"⟩
theorem rule_7e89b130f6b0_8 (e : Evidence) (i : Position) :
    review check_7e89b130f6b0_8 e i = .listed ↔
    e.applies check_7e89b130f6b0_8 i (words check_7e89b130f6b0_8 i) = .yes ∧
    e.fact check_7e89b130f6b0_8 i (words check_7e89b130f6b0_8 i) = .yes :=
  positive_iff check_7e89b130f6b0_8 e i
example : tests check_7e89b130f6b0_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
