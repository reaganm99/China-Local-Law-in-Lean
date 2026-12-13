import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第三十三条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，经主任会议决定，由受质询机关再作答复。
明列事项的承办核对
-/
def check_31051b4ec6b7_33 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，经主任会议决定", .matter, "受质询机关再作答复"⟩
theorem rule_31051b4ec6b7_33 (e : Evidence) :
    review check_31051b4ec6b7_33 e = .recorded ↔ e.scope check_31051b4ec6b7_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_31051b4ec6b7_33 e = .yes ∧ e.office check_31051b4ec6b7_33.handling = .yes ∧
      e.action check_31051b4ec6b7_33.handling = .yes :=
  recorded_iff check_31051b4ec6b7_33 e
example : tests check_31051b4ec6b7_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
