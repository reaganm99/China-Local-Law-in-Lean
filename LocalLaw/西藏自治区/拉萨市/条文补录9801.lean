import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十条（节选）　市人民代表大会在举行会议之前，由市人民代表大会常务委员会围绕会议建议议程组织代表进行集中视察。
办理事项与权限核对
-/
def check_fc288d91b5cd_20 : Rule :=
  ⟨"市人民代表大会在举行会议之前，", "市人民代表大会常务委员会围绕会议建议议程组织代表", none, "进行集中视察", false⟩
theorem rule_fc288d91b5cd_20 (e : Evidence) :
    review check_fc288d91b5cd_20 e = seen check_fc288d91b5cd_20 ↔
    e.scope check_fc288d91b5cd_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fc288d91b5cd_20.principal = .yes ∧ e.competent check_fc288d91b5cd_20.principal check_fc288d91b5cd_20.act = .yes ∧
    partnerStatus check_fc288d91b5cd_20 e = .yes ∧ e.recorded check_fc288d91b5cd_20.act = .yes :=
  seen_iff check_fc288d91b5cd_20 e
example : tests check_fc288d91b5cd_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_ebd26707a46a_40 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_ebd26707a46a_40 (e : Evidence) :
    review check_ebd26707a46a_40 e = seen check_ebd26707a46a_40 ↔
    e.scope check_ebd26707a46a_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ebd26707a46a_40.principal = .yes ∧ e.competent check_ebd26707a46a_40.principal check_ebd26707a46a_40.act = .yes ∧
    partnerStatus check_ebd26707a46a_40 e = .yes ∧ e.recorded check_ebd26707a46a_40.act = .yes :=
  seen_iff check_ebd26707a46a_40 e
example : tests check_ebd26707a46a_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第十七条（节选）　总户数在五十户以下经全体业主一致同意，决定不设立业主大会的，由全体业主共同履行业主大会和业主委员会的职责。
办理事项与权限核对
-/
def check_6ce3c5d2fad8_17 : Rule :=
  ⟨"总户数在五十户以下经全体业主一致同意，决定不设立业主大会的，", "全体业主", none, "共同履行业主大会和业主委员会的职责", false⟩
theorem rule_6ce3c5d2fad8_17 (e : Evidence) :
    review check_6ce3c5d2fad8_17 e = seen check_6ce3c5d2fad8_17 ↔
    e.scope check_6ce3c5d2fad8_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6ce3c5d2fad8_17.principal = .yes ∧ e.competent check_6ce3c5d2fad8_17.principal check_6ce3c5d2fad8_17.act = .yes ∧
    partnerStatus check_6ce3c5d2fad8_17 e = .yes ∧ e.recorded check_6ce3c5d2fad8_17.act = .yes :=
  seen_iff check_6ce3c5d2fad8_17 e
example : tests check_6ce3c5d2fad8_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第二十八条（节选）　业主大会分为定期会议和临时会议，由业主委员会组织召开。
办理事项与权限核对
-/
def check_6ce3c5d2fad8_28 : Rule :=
  ⟨"业主大会分为定期会议和临时会议，", "业主委员会", none, "组织召开", false⟩
theorem rule_6ce3c5d2fad8_28 (e : Evidence) :
    review check_6ce3c5d2fad8_28 e = seen check_6ce3c5d2fad8_28 ↔
    e.scope check_6ce3c5d2fad8_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6ce3c5d2fad8_28.principal = .yes ∧ e.competent check_6ce3c5d2fad8_28.principal check_6ce3c5d2fad8_28.act = .yes ∧
    partnerStatus check_6ce3c5d2fad8_28 e = .yes ∧ e.recorded check_6ce3c5d2fad8_28.act = .yes :=
  seen_iff check_6ce3c5d2fad8_28 e
example : tests check_6ce3c5d2fad8_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
