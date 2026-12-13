import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第十二条（节选）　市人民代表大会常务委员会每届任期第一年编制地方性法规立法规划，由主任会议通过并向社会公布。
办理事项与权限核对
-/
def check_220289818c48_12 : Rule :=
  ⟨"市人民代表大会常务委员会每届任期第一年编制地方性法规立法规划，", "主任会议", none, "通过并向社会公布", false⟩
theorem rule_220289818c48_12 (e : Evidence) :
    review check_220289818c48_12 e = seen check_220289818c48_12 ↔
    e.scope check_220289818c48_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_220289818c48_12.principal = .yes ∧ e.competent check_220289818c48_12.principal check_220289818c48_12.act = .yes ∧
    partnerStatus check_220289818c48_12 e = .yes ∧ e.recorded check_220289818c48_12.act = .yes :=
  seen_iff check_220289818c48_12 e
example : tests check_220289818c48_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第六十六条（节选）　市人民政府报请备案的规章，由市人民代表大会常务委员会法制工作机构进行审查，提出意见。
办理事项与权限核对
-/
def check_220289818c48_66 : Rule :=
  ⟨"市人民政府报请备案的规章，", "市人民代表大会常务委员会法制工作机构", none, "进行审查，提出意见", false⟩
theorem rule_220289818c48_66 (e : Evidence) :
    review check_220289818c48_66 e = seen check_220289818c48_66 ↔
    e.scope check_220289818c48_66.context = .yes ∧ e.linked = .yes ∧
    e.actor check_220289818c48_66.principal = .yes ∧ e.competent check_220289818c48_66.principal check_220289818c48_66.act = .yes ∧
    partnerStatus check_220289818c48_66 e = .yes ∧ e.recorded check_220289818c48_66.act = .yes :=
  seen_iff check_220289818c48_66 e
example : tests check_220289818c48_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
