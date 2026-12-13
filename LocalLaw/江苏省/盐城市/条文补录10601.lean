import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第三十六条（节选）　（三）产权不明、跨区域或者难以确定责任主体的排水设施，由排水主管部门会同所在地镇人民政府或者街道办事处确定维护运营单位。
明列事项的承办核对
-/
def check_3f62efd9da1e_36 : Rule :=
  ⟨"（三）产权不明、跨区域或者难以确定责任主体的排水设施", .matter, "排水主管部门会同所在地镇人民政府或者街道办事处确定维护运营单位"⟩
theorem rule_3f62efd9da1e_36 (e : Evidence) :
    review check_3f62efd9da1e_36 e = .recorded ↔ e.scope check_3f62efd9da1e_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3f62efd9da1e_36 e = .yes ∧ e.office check_3f62efd9da1e_36.handling = .yes ∧
      e.action check_3f62efd9da1e_36.handling = .yes :=
  recorded_iff check_3f62efd9da1e_36 e
example : tests check_3f62efd9da1e_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
