import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十三条（节选）　文明上网，遵守下列文明行为规范：（一）使用文明语言，不攻击、谩骂、侮辱、诽谤他人；（二）不编造和散布虚假信息；
按共同前提逐项核对前两项归属
-/
def check_a28afd057b94_13 : Rule :=
  ⟨"文明上网，遵守下列文明行为规范", .member, "使用文明语言，不攻击、谩骂、侮辱、诽谤他人", "不编造和散布虚假信息"⟩
theorem rule_a28afd057b94_13 (e : Evidence) (i : Position) :
    review check_a28afd057b94_13 e i = .listed ↔
    e.applies check_a28afd057b94_13 i (words check_a28afd057b94_13 i) = .yes ∧
    e.fact check_a28afd057b94_13 i (words check_a28afd057b94_13 i) = .yes :=
  positive_iff check_a28afd057b94_13 e i
example : tests check_a28afd057b94_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十七条（节选）　倡导和鼓励下列文明行为：（一）见义勇为；（二）紧急救助；
按共同前提逐项核对前两项归属
-/
def check_a28afd057b94_17 : Rule :=
  ⟨"倡导和鼓励下列文明行为", .member, "见义勇为", "紧急救助"⟩
theorem rule_a28afd057b94_17 (e : Evidence) (i : Position) :
    review check_a28afd057b94_17 e i = .listed ↔
    e.applies check_a28afd057b94_17 i (words check_a28afd057b94_17 i) = .yes ∧
    e.fact check_a28afd057b94_17 i (words check_a28afd057b94_17 i) = .yes :=
  positive_iff check_a28afd057b94_17 e i
example : tests check_a28afd057b94_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
