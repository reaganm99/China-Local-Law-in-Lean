import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十六条（节选）　审查内容主要包括：（一）绿地面积是否符合标准；（二）绿地规划布局是否合理；
列举前两项归类核对
-/
def check_599dd72c644a_16 : Rule :=
  ⟨"审查内容主要包括", .member, "绿地面积是否符合标准", "绿地规划布局是否合理"⟩
theorem rule_599dd72c644a_16 (e : Evidence) (i : Position) :
    review check_599dd72c644a_16 e i = .listed ↔
    e.applies check_599dd72c644a_16 i (words check_599dd72c644a_16 i) = .yes ∧
    e.fact check_599dd72c644a_16 i (words check_599dd72c644a_16 i) = .yes :=
  positive_iff check_599dd72c644a_16 e i
example : tests check_599dd72c644a_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
