import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第八条（节选）　古树实行分级保护：（一）树龄五百年以上的树木为一级古树，实行一级保护；（二）树龄三百年以上不满五百年的树木为二级古树，实行二级保护；
按共同前提逐项核对前两项归属
-/
def check_41c80db29a2b_8 : Rule :=
  ⟨"古树实行分级保护", .member, "树龄五百年以上的树木为一级古树，实行一级保护", "树龄三百年以上不满五百年的树木为二级古树，实行二级保护"⟩
theorem rule_41c80db29a2b_8 (e : Evidence) (i : Position) :
    review check_41c80db29a2b_8 e i = .listed ↔
    e.applies check_41c80db29a2b_8 i (words check_41c80db29a2b_8 i) = .yes ∧
    e.fact check_41c80db29a2b_8 i (words check_41c80db29a2b_8 i) = .yes :=
  positive_iff check_41c80db29a2b_8 e i
example : tests check_41c80db29a2b_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
