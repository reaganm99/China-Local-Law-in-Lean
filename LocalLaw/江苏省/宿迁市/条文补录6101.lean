import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第四十三条（节选）　农村公路建设、管理、养护和运营资金的来源包括下列形式：（一）各级人民政府安排的财政资金；（二）企业、个人等社会捐助资金；
列举前两项归类核对
-/
def check_0bdce701464a_43 : Rule :=
  ⟨"农村公路建设、管理、养护和运营资金的来源包括下列形式", .member, "各级人民政府安排的财政资金", "企业、个人等社会捐助资金"⟩
theorem rule_0bdce701464a_43 (e : Evidence) (i : Position) :
    review check_0bdce701464a_43 e i = .listed ↔
    e.applies check_0bdce701464a_43 i (words check_0bdce701464a_43 i) = .yes ∧
    e.fact check_0bdce701464a_43 i (words check_0bdce701464a_43 i) = .yes :=
  positive_iff check_0bdce701464a_43 e i
example : tests check_0bdce701464a_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
