import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第三条（节选）　南大港湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用、持续发展、政府主导、社会参与的原则。
原则适用核对
-/
def check_cfa38e4c2242_3 : Rule := ⟨"南大港湿地保护", none, .principle, "保护优先、严格管理、系统治理、科学修复、合理利用、持续发展、政府主导、社会参与的原则",
    "保护优先、严格管理、系统治理、科学修复、合理利用、持续发展、政府主导、社会参与的原则", [], none⟩
theorem rule_cfa38e4c2242_3 (e : Evidence) :
    review check_cfa38e4c2242_3 e = .unmet ↔ gap check_cfa38e4c2242_3 e :=
  gap_iff check_cfa38e4c2242_3 e
example : tests check_cfa38e4c2242_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
