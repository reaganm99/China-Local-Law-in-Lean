import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十二条（节选）　居家社区养老服务主要包括下列内容：（一）日间照料、助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务；（二）健康体检、健康管理、医疗康复、家庭护理等健康服务；
按引导语核对前两项的归属
-/
def check_55da72512b7b_22 : Rule :=
  ⟨"居家社区养老服务主要包括下列内容", .member, "日间照料、助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务", "健康体检、健康管理、医疗康复、家庭护理等健康服务"⟩
theorem rule_55da72512b7b_22 (e : Evidence) (i : Position) :
    review check_55da72512b7b_22 e i = .listed ↔
    e.applies check_55da72512b7b_22 i (words check_55da72512b7b_22 i) = .yes ∧
    e.fact check_55da72512b7b_22 i (words check_55da72512b7b_22 i) = .yes :=
  positive_iff check_55da72512b7b_22 e i
example : tests check_55da72512b7b_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
