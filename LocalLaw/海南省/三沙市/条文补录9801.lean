import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第十七条（节选）　市人民代表大会会议选举产生的市人民检察院检察长，经省人民代表大会常务委员会批准任命后，在市人大常委会会议上进行宪法宣誓，宣誓仪式由市人大常委会主任会议组织。
办理事项与权限核对
-/
def check_6d38f7a3b3a0_17 : Rule :=
  ⟨"市人民代表大会会议选举产生的市人民检察院检察长，经省人民代表大会常务委员会批准任命后，在市人大常委会会议上进行宪法宣誓，宣誓仪式", "市人大常委会主任会议", none, "组织", false⟩
theorem rule_6d38f7a3b3a0_17 (e : Evidence) :
    review check_6d38f7a3b3a0_17 e = seen check_6d38f7a3b3a0_17 ↔
    e.scope check_6d38f7a3b3a0_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6d38f7a3b3a0_17.principal = .yes ∧ e.competent check_6d38f7a3b3a0_17.principal check_6d38f7a3b3a0_17.act = .yes ∧
    partnerStatus check_6d38f7a3b3a0_17 e = .yes ∧ e.recorded check_6d38f7a3b3a0_17.act = .yes :=
  seen_iff check_6d38f7a3b3a0_17 e
example : tests check_6d38f7a3b3a0_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
