import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第四条（节选）　戈壁生态环境保护应当坚持保护优先、科学规划、多方参与、合理利用、可持续发展的原则。
原则适用核对
-/
def check_5fe796f193c5_4 : Rule := ⟨"戈壁生态环境保护", none, .principle, "保护优先、科学规划、多方参与、合理利用、可持续发展的原则",
    "保护优先、科学规划、多方参与、合理利用、可持续发展的原则", [], none⟩
theorem rule_5fe796f193c5_4 (e : Evidence) :
    review check_5fe796f193c5_4 e = .unmet ↔ gap check_5fe796f193c5_4 e :=
  gap_iff check_5fe796f193c5_4 e
example : tests check_5fe796f193c5_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
