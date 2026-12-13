import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第十五条（节选）　建筑垃圾的运输、消纳费用，按照产生者付费原则，由产生建筑垃圾的单位和个人与运输、消纳单位协商确定。
办理事项与权限核对
-/
def check_98cb4917326c_15 : Rule :=
  ⟨"建筑垃圾的运输、消纳费用，按照产生者付费原则，", "产生建筑垃圾的单位和个人与运输、消纳单位", none, "协商确定", false⟩
theorem rule_98cb4917326c_15 (e : Evidence) :
    review check_98cb4917326c_15 e = seen check_98cb4917326c_15 ↔
    e.scope check_98cb4917326c_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_98cb4917326c_15.principal = .yes ∧ e.competent check_98cb4917326c_15.principal check_98cb4917326c_15.act = .yes ∧
    partnerStatus check_98cb4917326c_15 e = .yes ∧ e.recorded check_98cb4917326c_15.act = .yes :=
  seen_iff check_98cb4917326c_15 e
example : tests check_98cb4917326c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
