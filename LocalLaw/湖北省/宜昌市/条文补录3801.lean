import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第三条（节选）　沮漳河流域保护应当坚持生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_5322ac292f95_3 : Rule := ⟨"沮漳河流域保护", none, .principle, "生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则",
    "生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则", [], none⟩
theorem rule_5322ac292f95_3 (e : Evidence) :
    review check_5322ac292f95_3 e = .unmet ↔ gap check_5322ac292f95_3 e :=
  gap_iff check_5322ac292f95_3 e
example : tests check_5322ac292f95_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
