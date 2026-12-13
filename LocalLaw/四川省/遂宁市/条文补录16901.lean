import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十九条（节选）　集中式饮用水水源准保护区内，应当遵守下列规定：（一）禁止新建、扩建对水体污染严重的建设项目；改建建设项目，不得增加排污量；（二）禁止向水体排放油类、酸液、碱液或者有毒废液；
按共同前提逐项核对前两项归属
-/
def check_8b097fe53623_19 : Rule :=
  ⟨"集中式饮用水水源准保护区内，应当遵守下列规定", .member, "禁止新建、扩建对水体污染严重的建设项目；改建建设项目，不得增加排污量", "禁止向水体排放油类、酸液、碱液或者有毒废液"⟩
theorem rule_8b097fe53623_19 (e : Evidence) (i : Position) :
    review check_8b097fe53623_19 e i = .listed ↔
    e.applies check_8b097fe53623_19 i (words check_8b097fe53623_19 i) = .yes ∧
    e.fact check_8b097fe53623_19 i (words check_8b097fe53623_19 i) = .yes :=
  positive_iff check_8b097fe53623_19 e i
example : tests check_8b097fe53623_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
