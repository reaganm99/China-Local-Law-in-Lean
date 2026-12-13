import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第十九条（节选）　市人民代表大会决定授权常务委员会审议的议案，交有关的专门委员会审议，或者委托有关工作委员会进行初步审查，提出报告，由主任会议决定提请常务委员会会议审议。
办理事项与权限核对
-/
def check_bc010170df86_19 : Rule :=
  ⟨"市人民代表大会决定授权常务委员会审议的议案，交有关的专门委员会审议，或者委托有关工作委员会进行初步审查，提出报告，", "主任会议", none, "决定提请常务委员会会议审议", false⟩
theorem rule_bc010170df86_19 (e : Evidence) :
    review check_bc010170df86_19 e = seen check_bc010170df86_19 ↔
    e.scope check_bc010170df86_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bc010170df86_19.principal = .yes ∧ e.competent check_bc010170df86_19.principal check_bc010170df86_19.act = .yes ∧
    partnerStatus check_bc010170df86_19 e = .yes ∧ e.recorded check_bc010170df86_19.act = .yes :=
  seen_iff check_bc010170df86_19 e
example : tests check_bc010170df86_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四十九条（节选）　在常务委员会会议上的发言，由工作人员记录、存档。
办理事项与权限核对
-/
def check_bc010170df86_49 : Rule :=
  ⟨"在常务委员会会议上的发言，", "工作人员", none, "记录、存档", false⟩
theorem rule_bc010170df86_49 (e : Evidence) :
    review check_bc010170df86_49 e = seen check_bc010170df86_49 ↔
    e.scope check_bc010170df86_49.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bc010170df86_49.principal = .yes ∧ e.competent check_bc010170df86_49.principal check_bc010170df86_49.act = .yes ∧
    partnerStatus check_bc010170df86_49 e = .yes ∧ e.recorded check_bc010170df86_49.act = .yes :=
  seen_iff check_bc010170df86_49 e
example : tests check_bc010170df86_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第三十七条（节选）　具体办法由市人民政府另行制定。
办理事项与权限核对
-/
def check_1483ca679844_37 : Rule :=
  ⟨"具体办法", "市人民政府", none, "另行制定", false⟩
theorem rule_1483ca679844_37 (e : Evidence) :
    review check_1483ca679844_37 e = seen check_1483ca679844_37 ↔
    e.scope check_1483ca679844_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1483ca679844_37.principal = .yes ∧ e.competent check_1483ca679844_37.principal check_1483ca679844_37.act = .yes ∧
    partnerStatus check_1483ca679844_37 e = .yes ∧ e.recorded check_1483ca679844_37.act = .yes :=
  seen_iff check_1483ca679844_37 e
example : tests check_1483ca679844_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
