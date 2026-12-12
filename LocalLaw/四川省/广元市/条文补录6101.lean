import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第四条（节选）　本条例的保护对象包括：（一）皇泽寺和千佛崖摩崖造像本体及其赋存崖体；（二）皇泽寺和千佛崖摩崖造像保护范围内的其他文物古迹；
列举前两项归类核对
-/
def check_c754e6bd564d_4 : Rule :=
  ⟨"本条例的保护对象包括", .member, "皇泽寺和千佛崖摩崖造像本体及其赋存崖体", "皇泽寺和千佛崖摩崖造像保护范围内的其他文物古迹"⟩
theorem rule_c754e6bd564d_4 (e : Evidence) (i : Position) :
    review check_c754e6bd564d_4 e i = .listed ↔
    e.applies check_c754e6bd564d_4 i (words check_c754e6bd564d_4 i) = .yes ∧
    e.fact check_c754e6bd564d_4 i (words check_c754e6bd564d_4 i) = .yes :=
  positive_iff check_c754e6bd564d_4 e i
example : tests check_c754e6bd564d_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
