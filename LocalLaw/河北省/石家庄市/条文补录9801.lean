import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第二十八条（节选）　提前或者延长供热时间，由市人民政府决定，并向社会公告。
办理事项与权限核对
-/
def check_9320edbd03ef_28 : Rule :=
  ⟨"提前或者延长供热时间，", "市人民政府", none, "决定，并向社会公告", false⟩
theorem rule_9320edbd03ef_28 (e : Evidence) :
    review check_9320edbd03ef_28 e = seen check_9320edbd03ef_28 ↔
    e.scope check_9320edbd03ef_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9320edbd03ef_28.principal = .yes ∧ e.competent check_9320edbd03ef_28.principal check_9320edbd03ef_28.act = .yes ∧
    partnerStatus check_9320edbd03ef_28 e = .yes ∧ e.recorded check_9320edbd03ef_28.act = .yes :=
  seen_iff check_9320edbd03ef_28 e
example : tests check_9320edbd03ef_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五十条（节选）　暂不交付表决的法规案，经人大法制委员会进一步审议后，重大问题得到解决的，由主任会议决定再次提请常务委员会会议审议。
办理事项与权限核对
-/
def check_9c707c404940_50 : Rule :=
  ⟨"暂不交付表决的法规案，经人大法制委员会进一步审议后，重大问题得到解决的，", "主任会议", none, "决定再次提请常务委员会会议审议", false⟩
theorem rule_9c707c404940_50 (e : Evidence) :
    review check_9c707c404940_50 e = seen check_9c707c404940_50 ↔
    e.scope check_9c707c404940_50.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9c707c404940_50.principal = .yes ∧ e.competent check_9c707c404940_50.principal check_9c707c404940_50.act = .yes ∧
    partnerStatus check_9c707c404940_50 e = .yes ∧ e.recorded check_9c707c404940_50.act = .yes :=
  seen_iff check_9c707c404940_50 e
example : tests check_9c707c404940_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
