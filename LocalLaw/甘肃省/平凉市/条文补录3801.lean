import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第四条（节选）　饮用水水源地保护应当坚持科学规划、保护优先、预防为主、属地管理、公众参与、损害担责的原则。
原则适用核对
-/
def check_a55d12502045_4 : Rule := ⟨"饮用水水源地保护", none, .principle, "科学规划、保护优先、预防为主、属地管理、公众参与、损害担责的原则",
    "科学规划、保护优先、预防为主、属地管理、公众参与、损害担责的原则", [], none⟩
theorem rule_a55d12502045_4 (e : Evidence) :
    review check_a55d12502045_4 e = .unmet ↔ gap check_a55d12502045_4 e :=
  gap_iff check_a55d12502045_4 e
example : tests check_a55d12502045_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
