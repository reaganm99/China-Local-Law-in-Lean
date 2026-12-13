import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第五十条（节选）　常务委员会有关工作机构研究拟定地方性法规、自治条例和单行条例解释草案，由主任会议提请常务委员会会议审议。
办理事项与权限核对
-/
def check_a43a4efdddf9_50 : Rule :=
  ⟨"常务委员会有关工作机构研究拟定地方性法规、自治条例和单行条例解释草案，", "主任会议", none, "提请常务委员会会议审议", false⟩
theorem rule_a43a4efdddf9_50 (e : Evidence) :
    review check_a43a4efdddf9_50 e = seen check_a43a4efdddf9_50 ↔
    e.scope check_a43a4efdddf9_50.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a43a4efdddf9_50.principal = .yes ∧ e.competent check_a43a4efdddf9_50.principal check_a43a4efdddf9_50.act = .yes ∧
    partnerStatus check_a43a4efdddf9_50 e = .yes ∧ e.recorded check_a43a4efdddf9_50.act = .yes :=
  seen_iff check_a43a4efdddf9_50 e
example : tests check_a43a4efdddf9_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第四十二条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_f8fbae7d799a_42 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_f8fbae7d799a_42 (e : Evidence) :
    review check_f8fbae7d799a_42 e = seen check_f8fbae7d799a_42 ↔
    e.scope check_f8fbae7d799a_42.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f8fbae7d799a_42.principal = .yes ∧ e.competent check_f8fbae7d799a_42.principal check_f8fbae7d799a_42.act = .yes ∧
    partnerStatus check_f8fbae7d799a_42 e = .yes ∧ e.recorded check_f8fbae7d799a_42.act = .yes :=
  seen_iff check_f8fbae7d799a_42 e
example : tests check_f8fbae7d799a_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
