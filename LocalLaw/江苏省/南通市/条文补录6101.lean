import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第二十二条（节选）　居家社区养老服务内容主要包括：（一）日间托养和助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务；（二）健康管理、家庭照护、康复护理、安宁疗护、辅具适配等健康支持服务；
列举前两项归类核对
-/
def check_0b0128ef2a8e_22 : Rule :=
  ⟨"居家社区养老服务内容主要包括", .member, "日间托养和助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务", "健康管理、家庭照护、康复护理、安宁疗护、辅具适配等健康支持服务"⟩
theorem rule_0b0128ef2a8e_22 (e : Evidence) (i : Position) :
    review check_0b0128ef2a8e_22 e i = .listed ↔
    e.applies check_0b0128ef2a8e_22 i (words check_0b0128ef2a8e_22 i) = .yes ∧
    e.fact check_0b0128ef2a8e_22 i (words check_0b0128ef2a8e_22 i) = .yes :=
  positive_iff check_0b0128ef2a8e_22 e i
example : tests check_0b0128ef2a8e_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
