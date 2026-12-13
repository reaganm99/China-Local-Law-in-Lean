import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第八条（节选）　（三）公路、机场、火车站、长途客运站、公交场站、城市轨道交通设施、港口码头、旅游景点、公园、广场、绿地等公共场所，由管理单位负责。
明列事项的承办核对
-/
def check_eed03bb2e2ef_8 : Rule :=
  ⟨"（三）公路、机场、火车站、长途客运站、公交场站、城市轨道交通设施、港口码头、旅游景点、公园、广场、绿地等公共场所", .matter, "管理单位负责"⟩
theorem rule_eed03bb2e2ef_8 (e : Evidence) :
    review check_eed03bb2e2ef_8 e = .recorded ↔ e.scope check_eed03bb2e2ef_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_eed03bb2e2ef_8 e = .yes ∧ e.office check_eed03bb2e2ef_8.handling = .yes ∧
      e.action check_eed03bb2e2ef_8.handling = .yes :=
  recorded_iff check_eed03bb2e2ef_8 e
example : tests check_eed03bb2e2ef_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
