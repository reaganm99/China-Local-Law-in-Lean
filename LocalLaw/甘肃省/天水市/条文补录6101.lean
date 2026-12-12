import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第三条（节选）　大地湾遗址的保护对象包括：（一）古墓葬、房屋遗址、窑址、壕沟、灰坑等不可移动文物；（二）陶器、石器、玉器、骨器等可移动文物；
列举前两项归类核对
-/
def check_a1631e0166f2_3 : Rule :=
  ⟨"大地湾遗址的保护对象包括", .member, "古墓葬、房屋遗址、窑址、壕沟、灰坑等不可移动文物", "陶器、石器、玉器、骨器等可移动文物"⟩
theorem rule_a1631e0166f2_3 (e : Evidence) (i : Position) :
    review check_a1631e0166f2_3 e i = .listed ↔
    e.applies check_a1631e0166f2_3 i (words check_a1631e0166f2_3 i) = .yes ∧
    e.fact check_a1631e0166f2_3 i (words check_a1631e0166f2_3 i) = .yes :=
  positive_iff check_a1631e0166f2_3 e i
example : tests check_a1631e0166f2_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
