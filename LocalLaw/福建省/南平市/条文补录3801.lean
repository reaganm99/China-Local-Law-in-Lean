import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第四条（节选）　廊桥保护应当遵循政府主导、社会参与、全面保护、有效利用的原则。
原则适用核对
-/
def check_9abaa1212eef_4 : Rule := ⟨"廊桥保护", none, .principle, "政府主导、社会参与、全面保护、有效利用的原则",
    "政府主导、社会参与、全面保护、有效利用的原则", [], none⟩
theorem rule_9abaa1212eef_4 (e : Evidence) :
    review check_9abaa1212eef_4 e = .unmet ↔ gap check_9abaa1212eef_4 e :=
  gap_iff check_9abaa1212eef_4 e
example : tests check_9abaa1212eef_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
