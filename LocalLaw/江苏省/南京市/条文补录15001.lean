import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第十条（节选）　跨区域的旅游资源开发，由市旅游行政主管部门统筹协调。
明列事项的承办核对
-/
def check_f4392cc579cb_10 : Rule :=
  ⟨"跨区域的旅游资源开发", .matter, "市旅游行政主管部门统筹协调"⟩
theorem rule_f4392cc579cb_10 (e : Evidence) :
    review check_f4392cc579cb_10 e = .recorded ↔ e.scope check_f4392cc579cb_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f4392cc579cb_10 e = .yes ∧ e.office check_f4392cc579cb_10.handling = .yes ∧
      e.action check_f4392cc579cb_10.handling = .yes :=
  recorded_iff check_f4392cc579cb_10 e
example : tests check_f4392cc579cb_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
