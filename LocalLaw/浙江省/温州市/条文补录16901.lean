import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第十四条（节选）　禁止下列影响公共秩序的不文明行为：（一）在限养区内饲养烈性犬和大型犬、携带犬只出户未采取束牵引带等安全措施、未清理犬只粪便；（二）开展商业活动、集会和广场舞等娱乐活动时，使用音响设备产生超过国家标准的噪音，干扰他人生活。
按共同前提逐项核对前两项归属
-/
def check_32d176ff7408_14 : Rule :=
  ⟨"禁止下列影响公共秩序的不文明行为", .member, "在限养区内饲养烈性犬和大型犬、携带犬只出户未采取束牵引带等安全措施、未清理犬只粪便", "开展商业活动、集会和广场舞等娱乐活动时，使用音响设备产生超过国家标准的噪音，干扰他人生活"⟩
theorem rule_32d176ff7408_14 (e : Evidence) (i : Position) :
    review check_32d176ff7408_14 e i = .listed ↔
    e.applies check_32d176ff7408_14 i (words check_32d176ff7408_14 i) = .yes ∧
    e.fact check_32d176ff7408_14 i (words check_32d176ff7408_14 i) = .yes :=
  positive_iff check_32d176ff7408_14 e i
example : tests check_32d176ff7408_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
