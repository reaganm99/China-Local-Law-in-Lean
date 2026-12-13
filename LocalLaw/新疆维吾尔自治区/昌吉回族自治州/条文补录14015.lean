import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第七条（节选）　对景区保护、管理做出重要贡献的单位和个人，由奇台县人民政府或景区管委会给予表彰和奖励。
明列事项的承办核对
-/
def check_aa508585ef3c_7 : Rule :=
  ⟨"对景区保护、管理做出重要贡献的单位和个人", .matter, "奇台县人民政府或景区管委会给予表彰和奖励"⟩
theorem rule_aa508585ef3c_7 (e : Evidence) :
    review check_aa508585ef3c_7 e = .recorded ↔ e.scope check_aa508585ef3c_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_aa508585ef3c_7 e = .yes ∧ e.office check_aa508585ef3c_7.handling = .yes ∧
      e.action check_aa508585ef3c_7.handling = .yes :=
  recorded_iff check_aa508585ef3c_7 e
example : tests check_aa508585ef3c_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
