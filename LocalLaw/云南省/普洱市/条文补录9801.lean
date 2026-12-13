import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十一条（节选）　前期物业服务责任由建设单位承担。
办理事项与权限核对
-/
def check_445492ab2ce7_21 : Rule :=
  ⟨"前期物业服务责任", "建设单位", none, "承担", false⟩
theorem rule_445492ab2ce7_21 (e : Evidence) :
    review check_445492ab2ce7_21 e = seen check_445492ab2ce7_21 ↔
    e.scope check_445492ab2ce7_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_445492ab2ce7_21.principal = .yes ∧ e.competent check_445492ab2ce7_21.principal check_445492ab2ce7_21.act = .yes ∧
    partnerStatus check_445492ab2ce7_21 e = .yes ∧ e.recorded check_445492ab2ce7_21.act = .yes :=
  seen_iff check_445492ab2ce7_21 e
example : tests check_445492ab2ce7_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十条（节选）　物业服务人服务不到位的，由业主委员会、物业管理委员会督促物业服务人整改。
办理事项与权限核对
-/
def check_445492ab2ce7_30 : Rule :=
  ⟨"物业服务人服务不到位的，", "业主委员会、物业管理委员会", none, "督促物业服务人整改", false⟩
theorem rule_445492ab2ce7_30 (e : Evidence) :
    review check_445492ab2ce7_30 e = seen check_445492ab2ce7_30 ↔
    e.scope check_445492ab2ce7_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_445492ab2ce7_30.principal = .yes ∧ e.competent check_445492ab2ce7_30.principal check_445492ab2ce7_30.act = .yes ∧
    partnerStatus check_445492ab2ce7_30 e = .yes ∧ e.recorded check_445492ab2ce7_30.act = .yes :=
  seen_iff check_445492ab2ce7_30 e
example : tests check_445492ab2ce7_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
