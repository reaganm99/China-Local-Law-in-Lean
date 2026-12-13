import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第五条（节选）　饲养犬只的，必须遵守下列规定：（一）有独户居住的场所，每户限养二只以内犬只；（二）应当征求居住场所楼上、楼下和左右邻居的意见；
按共同前提逐项核对前两项归属
-/
def check_c3481f729050_5 : Rule :=
  ⟨"饲养犬只的，必须遵守下列规定", .member, "有独户居住的场所，每户限养二只以内犬只", "应当征求居住场所楼上、楼下和左右邻居的意见"⟩
theorem rule_c3481f729050_5 (e : Evidence) (i : Position) :
    review check_c3481f729050_5 e i = .listed ↔
    e.applies check_c3481f729050_5 i (words check_c3481f729050_5 i) = .yes ∧
    e.fact check_c3481f729050_5 i (words check_c3481f729050_5 i) = .yes :=
  positive_iff check_c3481f729050_5 e i
example : tests check_c3481f729050_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
