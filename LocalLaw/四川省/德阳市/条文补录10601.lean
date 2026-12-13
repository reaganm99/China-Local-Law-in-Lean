import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第四十二条（节选）　社会服务的具体实施办法，由市人民政府组织制定。
明列事项的承办核对
-/
def check_75944c281c74_42 : Rule :=
  ⟨"社会服务的具体实施办法", .matter, "市人民政府组织制定"⟩
theorem rule_75944c281c74_42 (e : Evidence) :
    review check_75944c281c74_42 e = .recorded ↔ e.scope check_75944c281c74_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_75944c281c74_42 e = .yes ∧ e.office check_75944c281c74_42.handling = .yes ∧
      e.action check_75944c281c74_42.handling = .yes :=
  recorded_iff check_75944c281c74_42 e
example : tests check_75944c281c74_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
