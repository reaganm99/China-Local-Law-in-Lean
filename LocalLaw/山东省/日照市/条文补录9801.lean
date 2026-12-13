import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第三十七条（节选）　海上休闲活动监督管理职责不明确的，由市、区人民政府按照业务相近的原则确定监督管理部门。
办理事项与权限核对
-/
def check_7d936bc43c44_37 : Rule :=
  ⟨"海上休闲活动监督管理职责不明确的，", "市、区人民政府", none, "按照业务相近的原则确定监督管理部门", false⟩
theorem rule_7d936bc43c44_37 (e : Evidence) :
    review check_7d936bc43c44_37 e = seen check_7d936bc43c44_37 ↔
    e.scope check_7d936bc43c44_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7d936bc43c44_37.principal = .yes ∧ e.competent check_7d936bc43c44_37.principal check_7d936bc43c44_37.act = .yes ∧
    partnerStatus check_7d936bc43c44_37 e = .yes ∧ e.recorded check_7d936bc43c44_37.act = .yes :=
  seen_iff check_7d936bc43c44_37 e
example : tests check_7d936bc43c44_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
