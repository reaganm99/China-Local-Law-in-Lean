import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第三条（节选）　饮用水水源保护应当遵循政府主导、社会参与、统筹规划、分类管理、生态保护补偿的原则。
原则适用核对
-/
def check_e73df4ca2105_3 : Rule := ⟨"饮用水水源保护", none, .principle, "政府主导、社会参与、统筹规划、分类管理、生态保护补偿的原则",
    "政府主导、社会参与、统筹规划、分类管理、生态保护补偿的原则", [], none⟩
theorem rule_e73df4ca2105_3 (e : Evidence) :
    review check_e73df4ca2105_3 e = .unmet ↔ gap check_e73df4ca2105_3 e :=
  gap_iff check_e73df4ca2105_3 e
example : tests check_e73df4ca2105_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
