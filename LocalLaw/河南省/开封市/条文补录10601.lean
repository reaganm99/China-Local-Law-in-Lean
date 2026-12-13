import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第十八条（节选）　市政道路、广场、园林绿地、排水等设施中的海绵城市设施，由城市管理部门或者其委托单位负责运营维护。
明列事项的承办核对
-/
def check_572b128e372c_18 : Rule :=
  ⟨"市政道路、广场、园林绿地、排水等设施中的海绵城市设施", .matter, "城市管理部门或者其委托单位负责运营维护"⟩
theorem rule_572b128e372c_18 (e : Evidence) :
    review check_572b128e372c_18 e = .recorded ↔ e.scope check_572b128e372c_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_572b128e372c_18 e = .yes ∧ e.office check_572b128e372c_18.handling = .yes ∧
      e.action check_572b128e372c_18.handling = .yes :=
  recorded_iff check_572b128e372c_18 e
example : tests check_572b128e372c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
