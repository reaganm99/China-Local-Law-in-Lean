import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第六条（节选）　地下综合管廊的管理办法，由市人民政府根据本条例的原则另行制定。
明列事项的承办核对
-/
def check_5791222809b9_6 : Rule :=
  ⟨"地下综合管廊的管理办法", .matter, "市人民政府根据本条例的原则另行制定"⟩
theorem rule_5791222809b9_6 (e : Evidence) :
    review check_5791222809b9_6 e = .recorded ↔ e.scope check_5791222809b9_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5791222809b9_6 e = .yes ∧ e.office check_5791222809b9_6.handling = .yes ∧
      e.action check_5791222809b9_6.handling = .yes :=
  recorded_iff check_5791222809b9_6 e
example : tests check_5791222809b9_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
