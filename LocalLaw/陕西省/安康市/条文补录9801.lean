import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第四十条（节选）　业主委员会会议由主任召集。
办理事项与权限核对
-/
def check_653562bb8a03_40 : Rule :=
  ⟨"业主委员会会议", "主任", none, "召集", false⟩
theorem rule_653562bb8a03_40 (e : Evidence) :
    review check_653562bb8a03_40 e = seen check_653562bb8a03_40 ↔
    e.scope check_653562bb8a03_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_653562bb8a03_40.principal = .yes ∧ e.competent check_653562bb8a03_40.principal check_653562bb8a03_40.act = .yes ∧
    partnerStatus check_653562bb8a03_40 e = .yes ∧ e.recorded check_653562bb8a03_40.act = .yes :=
  seen_iff check_653562bb8a03_40 e
example : tests check_653562bb8a03_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
