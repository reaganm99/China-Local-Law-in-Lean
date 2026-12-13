import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十七条（节选）　地方性法规、政府规章和其他规范性文件，由制定机关根据维护法制统一的原则和改革发展的需要适时进行清理。
办理事项与权限核对
-/
def check_e4ca6d605263_57 : Rule :=
  ⟨"地方性法规、政府规章和其他规范性文件，", "制定机关", none, "根据维护法制统一的原则和改革发展的需要适时进行清理", false⟩
theorem rule_e4ca6d605263_57 (e : Evidence) :
    review check_e4ca6d605263_57 e = seen check_e4ca6d605263_57 ↔
    e.scope check_e4ca6d605263_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e4ca6d605263_57.principal = .yes ∧ e.competent check_e4ca6d605263_57.principal check_e4ca6d605263_57.act = .yes ∧
    partnerStatus check_e4ca6d605263_57 e = .yes ∧ e.recorded check_e4ca6d605263_57.act = .yes :=
  seen_iff check_e4ca6d605263_57 e
example : tests check_e4ca6d605263_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
