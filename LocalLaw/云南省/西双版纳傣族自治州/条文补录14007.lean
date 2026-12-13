import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第十一条（节选）　节庆、文体、喜庆和丧葬等活动产生的垃圾，由活动组织者负责及时清扫保洁。
明列事项的承办核对
-/
def check_7444f6a4f3d9_11 : Rule :=
  ⟨"节庆、文体、喜庆和丧葬等活动产生的垃圾", .matter, "活动组织者负责及时清扫保洁"⟩
theorem rule_7444f6a4f3d9_11 (e : Evidence) :
    review check_7444f6a4f3d9_11 e = .recorded ↔ e.scope check_7444f6a4f3d9_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7444f6a4f3d9_11 e = .yes ∧ e.office check_7444f6a4f3d9_11.handling = .yes ∧
      e.action check_7444f6a4f3d9_11.handling = .yes :=
  recorded_iff check_7444f6a4f3d9_11 e
example : tests check_7444f6a4f3d9_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
