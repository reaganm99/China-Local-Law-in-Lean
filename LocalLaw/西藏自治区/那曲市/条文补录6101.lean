import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十一条（节选）　立法规划和立法计划中的立法建议项目来源包括：（一）市人民代表大会代表提出的议案、建议；（二）有权提出地方性法规案的机关提出的立法建议项目；
列举前两项归类核对
-/
def check_ad4a4313dbf9_11 : Rule :=
  ⟨"立法规划和立法计划中的立法建议项目来源包括", .member, "市人民代表大会代表提出的议案、建议", "有权提出地方性法规案的机关提出的立法建议项目"⟩
theorem rule_ad4a4313dbf9_11 (e : Evidence) (i : Position) :
    review check_ad4a4313dbf9_11 e i = .listed ↔
    e.applies check_ad4a4313dbf9_11 i (words check_ad4a4313dbf9_11 i) = .yes ∧
    e.fact check_ad4a4313dbf9_11 i (words check_ad4a4313dbf9_11 i) = .yes :=
  positive_iff check_ad4a4313dbf9_11 e i
example : tests check_ad4a4313dbf9_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
