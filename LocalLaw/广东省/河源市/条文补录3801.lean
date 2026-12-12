import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第三条（节选）　扬尘污染防治应当坚持政府主导、公众参与、预防为主、综合治理、损害担责的原则。
原则适用核对
-/
def check_e5f345f5d0d8_3 : Rule := ⟨"扬尘污染防治", none, .principle, "政府主导、公众参与、预防为主、综合治理、损害担责的原则",
    "政府主导、公众参与、预防为主、综合治理、损害担责的原则", [], none⟩
theorem rule_e5f345f5d0d8_3 (e : Evidence) :
    review check_e5f345f5d0d8_3 e = .unmet ↔ gap check_e5f345f5d0d8_3 e :=
  gap_iff check_e5f345f5d0d8_3 e
example : tests check_e5f345f5d0d8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
