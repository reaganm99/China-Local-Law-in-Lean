import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第七条（节选）　权属不清的，由管理人负责。
办理事项与权限核对
-/
def check_6e7b49deac7d_7 : Rule :=
  ⟨"权属不清的，", "管理人", none, "负责", false⟩
theorem rule_6e7b49deac7d_7 (e : Evidence) :
    review check_6e7b49deac7d_7 e = seen check_6e7b49deac7d_7 ↔
    e.scope check_6e7b49deac7d_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6e7b49deac7d_7.principal = .yes ∧ e.competent check_6e7b49deac7d_7.principal check_6e7b49deac7d_7.act = .yes ∧
    partnerStatus check_6e7b49deac7d_7 e = .yes ∧ e.recorded check_6e7b49deac7d_7.act = .yes :=
  seen_iff check_6e7b49deac7d_7 e
example : tests check_6e7b49deac7d_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第二十四条（节选）　煤矿文化遗产由产权人、使用人或管理人作为保护责任人，负责对该煤矿文化遗产的保护、修缮和保养。
办理事项与权限核对
-/
def check_734a06b70d45_24 : Rule :=
  ⟨"煤矿文化遗产", "产权人、使用人或管理人", none, "作为保护责任人，负责对该煤矿文化遗产的保护、修缮和保养", false⟩
theorem rule_734a06b70d45_24 (e : Evidence) :
    review check_734a06b70d45_24 e = seen check_734a06b70d45_24 ↔
    e.scope check_734a06b70d45_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_734a06b70d45_24.principal = .yes ∧ e.competent check_734a06b70d45_24.principal check_734a06b70d45_24.act = .yes ∧
    partnerStatus check_734a06b70d45_24 e = .yes ∧ e.recorded check_734a06b70d45_24.act = .yes :=
  seen_iff check_734a06b70d45_24 e
example : tests check_734a06b70d45_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
