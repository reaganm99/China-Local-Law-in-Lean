import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三条（节选）　湖泊保护应当遵循生态优先、科学规划、严防严治、损害担责、公众参与的原则。
原则适用核对
-/
def check_2def3514f422_3 : Rule := ⟨"湖泊保护", none, .principle, "生态优先、科学规划、严防严治、损害担责、公众参与的原则",
    "生态优先、科学规划、严防严治、损害担责、公众参与的原则", [], none⟩
theorem rule_2def3514f422_3 (e : Evidence) :
    review check_2def3514f422_3 e = .unmet ↔ gap check_2def3514f422_3 e :=
  gap_iff check_2def3514f422_3 e
example : tests check_2def3514f422_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
