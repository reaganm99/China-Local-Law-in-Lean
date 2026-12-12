import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第十五条（节选）　立法规划、立法计划中的立法建议项目来源包括：（一）州人民代表大会代表提出的议案、建议；（二）有权提出法规、条例案的机关提出的项目；
列举前两项归类核对
-/
def check_79f67560119f_15 : Rule :=
  ⟨"立法规划、立法计划中的立法建议项目来源包括", .member, "州人民代表大会代表提出的议案、建议", "有权提出法规、条例案的机关提出的项目"⟩
theorem rule_79f67560119f_15 (e : Evidence) (i : Position) :
    review check_79f67560119f_15 e i = .listed ↔
    e.applies check_79f67560119f_15 i (words check_79f67560119f_15 i) = .yes ∧
    e.fact check_79f67560119f_15 i (words check_79f67560119f_15 i) = .yes :=
  positive_iff check_79f67560119f_15 e i
example : tests check_79f67560119f_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
