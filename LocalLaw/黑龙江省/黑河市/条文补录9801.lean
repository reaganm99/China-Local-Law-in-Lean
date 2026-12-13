import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第三十七条（节选）　社会服务具体办法，由市人民政府制定。
办理事项与权限核对
-/
def check_b6d9d8eb846f_37 : Rule :=
  ⟨"社会服务具体办法，", "市人民政府", none, "制定", false⟩
theorem rule_b6d9d8eb846f_37 (e : Evidence) :
    review check_b6d9d8eb846f_37 e = seen check_b6d9d8eb846f_37 ↔
    e.scope check_b6d9d8eb846f_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b6d9d8eb846f_37.principal = .yes ∧ e.competent check_b6d9d8eb846f_37.principal check_b6d9d8eb846f_37.act = .yes ∧
    partnerStatus check_b6d9d8eb846f_37 e = .yes ∧ e.recorded check_b6d9d8eb846f_37.act = .yes :=
  seen_iff check_b6d9d8eb846f_37 e
example : tests check_b6d9d8eb846f_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
