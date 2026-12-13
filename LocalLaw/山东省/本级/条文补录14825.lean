import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
原文节选
第五条（节选）　安排旁听的省人民代表大会常务委员会会议，由省人民代表大会常务委员会办公厅在会议举行十日前通过省级新闻媒体发布公告，公布会议举行的时间、地点、主要议题和接受旁听申请的方式。
明列事项的承办核对
-/
def check_709ceb54c78c_5 : Rule :=
  ⟨"安排旁听的省人民代表大会常务委员会会议", .matter, "省人民代表大会常务委员会办公厅在会议举行十日前通过省级新闻媒体发布公告，公布会议举行的时间、地点、主要议题和接受旁听申请的方式"⟩
theorem rule_709ceb54c78c_5 (e : Evidence) :
    review check_709ceb54c78c_5 e = .recorded ↔ e.scope check_709ceb54c78c_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_709ceb54c78c_5 e = .yes ∧ e.office check_709ceb54c78c_5.handling = .yes ∧
      e.action check_709ceb54c78c_5.handling = .yes :=
  recorded_iff check_709ceb54c78c_5 e
example : tests check_709ceb54c78c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
