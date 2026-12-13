import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四十二条（节选）　市人民代表大会各专门委员会主任委员、副主任委员和委员的人选，由主席团在市人民代表大会代表中提名，大会通过。
明列事项的承办核对
-/
def check_f0f6c9e5c15a_42 : Rule :=
  ⟨"市人民代表大会各专门委员会主任委员、副主任委员和委员的人选", .matter, "主席团在市人民代表大会代表中提名，大会通过"⟩
theorem rule_f0f6c9e5c15a_42 (e : Evidence) :
    review check_f0f6c9e5c15a_42 e = .recorded ↔ e.scope check_f0f6c9e5c15a_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f0f6c9e5c15a_42 e = .yes ∧ e.office check_f0f6c9e5c15a_42.handling = .yes ∧
      e.action check_f0f6c9e5c15a_42.handling = .yes :=
  recorded_iff check_f0f6c9e5c15a_42 e
example : tests check_f0f6c9e5c15a_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十一条（节选）　大会闭会期间，向市人民代表大会常务委员会提出辞职的，由市人民代表大会常务委员会主任会议将其辞职请求提请市人民代表大会常务委员会会议审议决定。
明示前提的承办核对
-/
def check_f0f6c9e5c15a_51 : Rule :=
  ⟨"大会闭会期间，向市人民代表大会常务委员会提出辞职的", .ifCase, "市人民代表大会常务委员会主任会议将其辞职请求提请市人民代表大会常务委员会会议审议决定"⟩
theorem rule_f0f6c9e5c15a_51 (e : Evidence) :
    review check_f0f6c9e5c15a_51 e = .recorded ↔ e.scope check_f0f6c9e5c15a_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f0f6c9e5c15a_51 e = .yes ∧ e.office check_f0f6c9e5c15a_51.handling = .yes ∧
      e.action check_f0f6c9e5c15a_51.handling = .yes :=
  recorded_iff check_f0f6c9e5c15a_51 e
example : tests check_f0f6c9e5c15a_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第十四条（节选）　实行市场调节价的停车收费标准，由停车场经营主体遵循合法、公平和诚实信用原则自主制定。
明列事项的承办核对
-/
def check_c3134cfab60c_14 : Rule :=
  ⟨"实行市场调节价的停车收费标准", .matter, "停车场经营主体遵循合法、公平和诚实信用原则自主制定"⟩
theorem rule_c3134cfab60c_14 (e : Evidence) :
    review check_c3134cfab60c_14 e = .recorded ↔ e.scope check_c3134cfab60c_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c3134cfab60c_14 e = .yes ∧ e.office check_c3134cfab60c_14.handling = .yes ∧
      e.action check_c3134cfab60c_14.handling = .yes :=
  recorded_iff check_c3134cfab60c_14 e
example : tests check_c3134cfab60c_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
