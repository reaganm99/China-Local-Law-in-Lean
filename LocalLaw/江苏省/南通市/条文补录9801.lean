import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第五十六条（节选）　单位或者个人采取欺骗等违法方式获得财政性科技项目经费、补贴、奖金、税收优惠待遇的，由有关部门按照规定追回相关资金，并依法进行处理。
办理事项与权限核对
-/
def check_84f95c50e780_56 : Rule :=
  ⟨"单位或者个人采取欺骗等违法方式获得财政性科技项目经费、补贴、奖金、税收优惠待遇的，", "有关部门", none, "按照规定追回相关资金，并依法进行处理", false⟩
theorem rule_84f95c50e780_56 (e : Evidence) :
    review check_84f95c50e780_56 e = seen check_84f95c50e780_56 ↔
    e.scope check_84f95c50e780_56.context = .yes ∧ e.linked = .yes ∧
    e.actor check_84f95c50e780_56.principal = .yes ∧ e.competent check_84f95c50e780_56.principal check_84f95c50e780_56.act = .yes ∧
    partnerStatus check_84f95c50e780_56 e = .yes ∧ e.recorded check_84f95c50e780_56.act = .yes :=
  seen_iff check_84f95c50e780_56 e
example : tests check_84f95c50e780_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
