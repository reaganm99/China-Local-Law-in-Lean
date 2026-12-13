import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十条（节选）　代表在市人民代表大会会议上的发言，由大会秘书处整理简报印发会议。
明列事项的承办核对
-/
def check_04048ecbfdd0_20 : Rule :=
  ⟨"代表在市人民代表大会会议上的发言", .matter, "大会秘书处整理简报印发会议"⟩
theorem rule_04048ecbfdd0_20 (e : Evidence) :
    review check_04048ecbfdd0_20 e = .recorded ↔ e.scope check_04048ecbfdd0_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_04048ecbfdd0_20 e = .yes ∧ e.office check_04048ecbfdd0_20.handling = .yes ∧
      e.action check_04048ecbfdd0_20.handling = .yes :=
  recorded_iff check_04048ecbfdd0_20 e
example : tests check_04048ecbfdd0_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十七条（节选）　选举或者表决结果，由会议主持人当场宣布。
明列事项的承办核对
-/
def check_04048ecbfdd0_47 : Rule :=
  ⟨"选举或者表决结果", .matter, "会议主持人当场宣布"⟩
theorem rule_04048ecbfdd0_47 (e : Evidence) :
    review check_04048ecbfdd0_47 e = .recorded ↔ e.scope check_04048ecbfdd0_47.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_04048ecbfdd0_47 e = .yes ∧ e.office check_04048ecbfdd0_47.handling = .yes ∧
      e.action check_04048ecbfdd0_47.handling = .yes :=
  recorded_iff check_04048ecbfdd0_47 e
example : tests check_04048ecbfdd0_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十七条（节选）　市人民代表大会会议表决议案，由全体代表的过半数通过。
明列事项的承办核对
-/
def check_04048ecbfdd0_67 : Rule :=
  ⟨"市人民代表大会会议表决议案", .matter, "全体代表的过半数通过"⟩
theorem rule_04048ecbfdd0_67 (e : Evidence) :
    review check_04048ecbfdd0_67 e = .recorded ↔ e.scope check_04048ecbfdd0_67.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_04048ecbfdd0_67 e = .yes ∧ e.office check_04048ecbfdd0_67.handling = .yes ∧
      e.action check_04048ecbfdd0_67.handling = .yes :=
  recorded_iff check_04048ecbfdd0_67 e
example : tests check_04048ecbfdd0_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
