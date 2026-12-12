import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第十八条（节选）　起草法规草案的部门，应当提供必要的立法参考资料，主要包括：（一）法规案所依据的上位法文本；（二）与法规案有关的上位法规定；
列举前两项归类核对
-/
def check_a7ab5fc4ae73_18 : Rule :=
  ⟨"起草法规草案的部门，应当提供必要的立法参考资料，主要包括", .member, "法规案所依据的上位法文本", "与法规案有关的上位法规定"⟩
theorem rule_a7ab5fc4ae73_18 (e : Evidence) (i : Position) :
    review check_a7ab5fc4ae73_18 e i = .listed ↔
    e.applies check_a7ab5fc4ae73_18 i (words check_a7ab5fc4ae73_18 i) = .yes ∧
    e.fact check_a7ab5fc4ae73_18 i (words check_a7ab5fc4ae73_18 i) = .yes :=
  positive_iff check_a7ab5fc4ae73_18 e i
example : tests check_a7ab5fc4ae73_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第五十四条（节选）　评估报告包括以下内容：（一）地方性法规实施的基本情况；（二）地方性法规对经济、社会、环境等产生的影响；
列举前两项归类核对
-/
def check_a7ab5fc4ae73_54 : Rule :=
  ⟨"评估报告包括以下内容", .member, "地方性法规实施的基本情况", "地方性法规对经济、社会、环境等产生的影响"⟩
theorem rule_a7ab5fc4ae73_54 (e : Evidence) (i : Position) :
    review check_a7ab5fc4ae73_54 e i = .listed ↔
    e.applies check_a7ab5fc4ae73_54 i (words check_a7ab5fc4ae73_54 i) = .yes ∧
    e.fact check_a7ab5fc4ae73_54 i (words check_a7ab5fc4ae73_54 i) = .yes :=
  positive_iff check_a7ab5fc4ae73_54 e i
example : tests check_a7ab5fc4ae73_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
