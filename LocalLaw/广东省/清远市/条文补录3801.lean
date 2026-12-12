import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第三条（节选）　非物质文化遗产保护应当坚持党委领导、政府主导、社会参与、分级分类保护原则。
原则适用核对
-/
def check_c8746c05a9b6_3 : Rule := ⟨"非物质文化遗产保护", none, .principle, "党委领导、政府主导、社会参与、分级分类保护原则",
    "党委领导、政府主导、社会参与、分级分类保护原则", [], none⟩
theorem rule_c8746c05a9b6_3 (e : Evidence) :
    review check_c8746c05a9b6_3 e = .unmet ↔ gap check_c8746c05a9b6_3 e :=
  gap_iff check_c8746c05a9b6_3 e
example : tests check_c8746c05a9b6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第三条（节选）　饮用水源水质保护应当遵循政府主导、社会参与、统筹规划、分类管理、生态补偿的原则。
原则适用核对
-/
def check_7cddae4f5473_3 : Rule := ⟨"饮用水源水质保护", none, .principle, "政府主导、社会参与、统筹规划、分类管理、生态补偿的原则",
    "政府主导、社会参与、统筹规划、分类管理、生态补偿的原则", [], none⟩
theorem rule_7cddae4f5473_3 (e : Evidence) :
    review check_7cddae4f5473_3 e = .unmet ↔ gap check_7cddae4f5473_3 e :=
  gap_iff check_7cddae4f5473_3 e
example : tests check_7cddae4f5473_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
