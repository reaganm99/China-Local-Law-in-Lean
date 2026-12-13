import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五条（节选）　规定本市特别重大事项的地方性法规，可以由市人民代表大会制定。
可选办理事项与权限核对
-/
def check_c9885e79679d_5 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，可以", "市人民代表大会", none, "制定", true⟩
theorem rule_c9885e79679d_5 (e : Evidence) :
    review check_c9885e79679d_5 e = seen check_c9885e79679d_5 ↔
    e.scope check_c9885e79679d_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c9885e79679d_5.principal = .yes ∧ e.competent check_c9885e79679d_5.principal check_c9885e79679d_5.act = .yes ∧
    partnerStatus check_c9885e79679d_5 e = .yes ∧ e.recorded check_c9885e79679d_5.act = .yes :=
  seen_iff check_c9885e79679d_5 e
example : tests check_c9885e79679d_5 =
    [.optionUsed, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .optionUsed, .optionUsed, .optionNotUsed, .pending] := by rfl

end LocalLaw.Supplement
