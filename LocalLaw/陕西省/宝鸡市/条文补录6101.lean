import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第十四条（节选）　周原遗址的保护对象包括：（一）古墓葬、手工业作坊、窖藏及车马坑、建筑基址、城墙、沟渠、道路遗址等不可移动文物；（二）青铜器、陶器、瓷器、玉器、甲骨等可移动文物；
列举前两项归类核对
-/
def check_9abb529e6cd5_14 : Rule :=
  ⟨"周原遗址的保护对象包括", .member, "古墓葬、手工业作坊、窖藏及车马坑、建筑基址、城墙、沟渠、道路遗址等不可移动文物", "青铜器、陶器、瓷器、玉器、甲骨等可移动文物"⟩
theorem rule_9abb529e6cd5_14 (e : Evidence) (i : Position) :
    review check_9abb529e6cd5_14 e i = .listed ↔
    e.applies check_9abb529e6cd5_14 i (words check_9abb529e6cd5_14 i) = .yes ∧
    e.fact check_9abb529e6cd5_14 i (words check_9abb529e6cd5_14 i) = .yes :=
  positive_iff check_9abb529e6cd5_14 e i
example : tests check_9abb529e6cd5_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
