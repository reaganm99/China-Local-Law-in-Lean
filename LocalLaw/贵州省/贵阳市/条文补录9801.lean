import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第九条（节选）　共享平台和开放平台建设、运行、维护和管理的具体办法，由市人民政府制定。
办理事项与权限核对
-/
def check_d1a988b059d1_9 : Rule :=
  ⟨"共享平台和开放平台建设、运行、维护和管理的具体办法，", "市人民政府", none, "制定", false⟩
theorem rule_d1a988b059d1_9 (e : Evidence) :
    review check_d1a988b059d1_9 e = seen check_d1a988b059d1_9 ↔
    e.scope check_d1a988b059d1_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d1a988b059d1_9.principal = .yes ∧ e.competent check_d1a988b059d1_9.principal check_d1a988b059d1_9.act = .yes ∧
    partnerStatus check_d1a988b059d1_9 e = .yes ∧ e.recorded check_d1a988b059d1_9.act = .yes :=
  seen_iff check_d1a988b059d1_9 e
example : tests check_d1a988b059d1_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十一条（节选）　公益型水库由县级以上人民政府予以明确。
办理事项与权限核对
-/
def check_b13b2f2ff1ec_11 : Rule :=
  ⟨"公益型水库", "县级以上人民政府", none, "予以明确", false⟩
theorem rule_b13b2f2ff1ec_11 (e : Evidence) :
    review check_b13b2f2ff1ec_11 e = seen check_b13b2f2ff1ec_11 ↔
    e.scope check_b13b2f2ff1ec_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b13b2f2ff1ec_11.principal = .yes ∧ e.competent check_b13b2f2ff1ec_11.principal check_b13b2f2ff1ec_11.act = .yes ∧
    partnerStatus check_b13b2f2ff1ec_11 e = .yes ∧ e.recorded check_b13b2f2ff1ec_11.act = .yes :=
  seen_iff check_b13b2f2ff1ec_11 e
example : tests check_b13b2f2ff1ec_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第十八条（节选）　依法对违法建设实施强制拆除的，强制拆除产生的费用由违法建设当事人承担。
办理事项与权限核对
-/
def check_00a22f5ba829_18 : Rule :=
  ⟨"依法对违法建设实施强制拆除的，强制拆除产生的费用", "违法建设当事人", none, "承担", false⟩
theorem rule_00a22f5ba829_18 (e : Evidence) :
    review check_00a22f5ba829_18 e = seen check_00a22f5ba829_18 ↔
    e.scope check_00a22f5ba829_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_00a22f5ba829_18.principal = .yes ∧ e.competent check_00a22f5ba829_18.principal check_00a22f5ba829_18.act = .yes ∧
    partnerStatus check_00a22f5ba829_18 e = .yes ∧ e.recorded check_00a22f5ba829_18.act = .yes :=
  seen_iff check_00a22f5ba829_18 e
example : tests check_00a22f5ba829_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
