import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第三十二条（节选）　社会服务的具体办法，由市人民政府制定。
办理事项与权限核对
-/
def check_8467c397cbfe_32 : Rule :=
  ⟨"社会服务的具体办法，", "市人民政府", none, "制定", false⟩
theorem rule_8467c397cbfe_32 (e : Evidence) :
    review check_8467c397cbfe_32 e = seen check_8467c397cbfe_32 ↔
    e.scope check_8467c397cbfe_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8467c397cbfe_32.principal = .yes ∧ e.competent check_8467c397cbfe_32.principal check_8467c397cbfe_32.act = .yes ∧
    partnerStatus check_8467c397cbfe_32 e = .yes ∧ e.recorded check_8467c397cbfe_32.act = .yes :=
  seen_iff check_8467c397cbfe_32 e
example : tests check_8467c397cbfe_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
