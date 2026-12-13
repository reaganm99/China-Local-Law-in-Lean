import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第三十条（节选）　常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，由分组会议进行审议。
办理事项与权限核对
-/
def check_ff67299ea24b_30 : Rule :=
  ⟨"常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，", "分组会议", none, "进行审议", false⟩
theorem rule_ff67299ea24b_30 (e : Evidence) :
    review check_ff67299ea24b_30 e = seen check_ff67299ea24b_30 ↔
    e.scope check_ff67299ea24b_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff67299ea24b_30.principal = .yes ∧ e.competent check_ff67299ea24b_30.principal check_ff67299ea24b_30.act = .yes ∧
    partnerStatus check_ff67299ea24b_30 e = .yes ∧ e.recorded check_ff67299ea24b_30.act = .yes :=
  seen_iff check_ff67299ea24b_30 e
example : tests check_ff67299ea24b_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会制定的法规，由市人民代表大会常务委员会进行立法解释。
办理事项与权限核对
-/
def check_ff67299ea24b_46 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，", "市人民代表大会常务委员会", none, "进行立法解释", false⟩
theorem rule_ff67299ea24b_46 (e : Evidence) :
    review check_ff67299ea24b_46 e = seen check_ff67299ea24b_46 ↔
    e.scope check_ff67299ea24b_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff67299ea24b_46.principal = .yes ∧ e.competent check_ff67299ea24b_46.principal check_ff67299ea24b_46.act = .yes ∧
    partnerStatus check_ff67299ea24b_46 e = .yes ∧ e.recorded check_ff67299ea24b_46.act = .yes :=
  seen_iff check_ff67299ea24b_46 e
example : tests check_ff67299ea24b_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第四十九条（节选）　列入常务委员会会议议程的法规解释案，在全体会议上听取关于解释草案的说明后，由分组会议进行审议。
办理事项与权限核对
-/
def check_ff67299ea24b_49 : Rule :=
  ⟨"列入常务委员会会议议程的法规解释案，在全体会议上听取关于解释草案的说明后，", "分组会议", none, "进行审议", false⟩
theorem rule_ff67299ea24b_49 (e : Evidence) :
    review check_ff67299ea24b_49 e = seen check_ff67299ea24b_49 ↔
    e.scope check_ff67299ea24b_49.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff67299ea24b_49.principal = .yes ∧ e.competent check_ff67299ea24b_49.principal check_ff67299ea24b_49.act = .yes ∧
    partnerStatus check_ff67299ea24b_49 e = .yes ∧ e.recorded check_ff67299ea24b_49.act = .yes :=
  seen_iff check_ff67299ea24b_49 e
example : tests check_ff67299ea24b_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
