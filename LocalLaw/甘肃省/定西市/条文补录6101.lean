import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第十六条（节选）　起草法规草案的部门，应当提供必要的立法参考资料，主要包括：（一）法规案所依据的上位法文本；（二）与法规案有关的上位法规定；
列举前两项归类核对
-/
def check_fe4c05c628f2_16 : Rule :=
  ⟨"起草法规草案的部门，应当提供必要的立法参考资料，主要包括", .member, "法规案所依据的上位法文本", "与法规案有关的上位法规定"⟩
theorem rule_fe4c05c628f2_16 (e : Evidence) (i : Position) :
    review check_fe4c05c628f2_16 e i = .listed ↔
    e.applies check_fe4c05c628f2_16 i (words check_fe4c05c628f2_16 i) = .yes ∧
    e.fact check_fe4c05c628f2_16 i (words check_fe4c05c628f2_16 i) = .yes :=
  positive_iff check_fe4c05c628f2_16 e i
example : tests check_fe4c05c628f2_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第六条（节选）　汪氏家族墓地的保护对象包括：（一）已发掘的墓室本体和已探明但尚未发掘的墓室本体；（二）在保护范围和建设控制地带内尚未探明的墓葬及其文物；
列举前两项归类核对
-/
def check_cc4364dfccc8_6 : Rule :=
  ⟨"汪氏家族墓地的保护对象包括", .member, "已发掘的墓室本体和已探明但尚未发掘的墓室本体", "在保护范围和建设控制地带内尚未探明的墓葬及其文物"⟩
theorem rule_cc4364dfccc8_6 (e : Evidence) (i : Position) :
    review check_cc4364dfccc8_6 e i = .listed ↔
    e.applies check_cc4364dfccc8_6 i (words check_cc4364dfccc8_6 i) = .yes ∧
    e.fact check_cc4364dfccc8_6 i (words check_cc4364dfccc8_6 i) = .yes :=
  positive_iff check_cc4364dfccc8_6 e i
example : tests check_cc4364dfccc8_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
