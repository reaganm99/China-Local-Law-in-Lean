import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第三条（节选）　农村公路养护管理应当遵循政府主导、以县为主、分级负责、社会参与、安全畅通、绿色发展的原则。
原则适用核对
-/
def check_755d4a1cd18f_3 : Rule := ⟨"农村公路养护管理", none, .principle, "政府主导、以县为主、分级负责、社会参与、安全畅通、绿色发展的原则",
    "政府主导、以县为主、分级负责、社会参与、安全畅通、绿色发展的原则", [], none⟩
theorem rule_755d4a1cd18f_3 (e : Evidence) :
    review check_755d4a1cd18f_3 e = .unmet ↔ gap check_755d4a1cd18f_3 e :=
  gap_iff check_755d4a1cd18f_3 e
example : tests check_755d4a1cd18f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
