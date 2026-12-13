import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第九条（节选）　鼓励下列文明行为：（一）见义勇为；（二）紧急救助；
按共同前提逐项核对前两项归属
-/
def check_b46706248e9c_9 : Rule :=
  ⟨"鼓励下列文明行为", .member, "见义勇为", "紧急救助"⟩
theorem rule_b46706248e9c_9 (e : Evidence) (i : Position) :
    review check_b46706248e9c_9 e i = .listed ↔
    e.applies check_b46706248e9c_9 i (words check_b46706248e9c_9 i) = .yes ∧
    e.fact check_b46706248e9c_9 i (words check_b46706248e9c_9 i) = .yes :=
  positive_iff check_b46706248e9c_9 e i
example : tests check_b46706248e9c_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第十条（节选）　禁止下列不文明行为：（一）行人乱穿马路、闯红灯、翻越交通隔离栏；（二）非机动车闯红灯、违规逆向行驶、骑行通过斑马线，不按规定车道通行；
按共同前提逐项核对前两项归属
-/
def check_b46706248e9c_10 : Rule :=
  ⟨"禁止下列不文明行为", .member, "行人乱穿马路、闯红灯、翻越交通隔离栏", "非机动车闯红灯、违规逆向行驶、骑行通过斑马线，不按规定车道通行"⟩
theorem rule_b46706248e9c_10 (e : Evidence) (i : Position) :
    review check_b46706248e9c_10 e i = .listed ↔
    e.applies check_b46706248e9c_10 i (words check_b46706248e9c_10 i) = .yes ∧
    e.fact check_b46706248e9c_10 i (words check_b46706248e9c_10 i) = .yes :=
  positive_iff check_b46706248e9c_10 e i
example : tests check_b46706248e9c_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
