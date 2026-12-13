import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第九条（节选）　对在保护水源工作中做出显著成绩或者提供重要信息、避免水源受到严重污染的组织和个人，由市人民政府或者有关部门给予表彰或者奖励。
明列事项的承办核对
-/
def check_84ac870ae1df_9 : Rule :=
  ⟨"对在保护水源工作中做出显著成绩或者提供重要信息、避免水源受到严重污染的组织和个人", .matter, "市人民政府或者有关部门给予表彰或者奖励"⟩
theorem rule_84ac870ae1df_9 (e : Evidence) :
    review check_84ac870ae1df_9 e = .recorded ↔ e.scope check_84ac870ae1df_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_84ac870ae1df_9 e = .yes ∧ e.office check_84ac870ae1df_9.handling = .yes ∧
      e.action check_84ac870ae1df_9.handling = .yes :=
  recorded_iff check_84ac870ae1df_9 e
example : tests check_84ac870ae1df_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第二十条（节选）　煤矿文化遗产实施原址保护、迁移异地保护或者拆除所需的费用，由建设单位列入建设工程预算。
明列事项的承办核对
-/
def check_734a06b70d45_20 : Rule :=
  ⟨"煤矿文化遗产实施原址保护、迁移异地保护或者拆除所需的费用", .matter, "建设单位列入建设工程预算"⟩
theorem rule_734a06b70d45_20 (e : Evidence) :
    review check_734a06b70d45_20 e = .recorded ↔ e.scope check_734a06b70d45_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_734a06b70d45_20 e = .yes ∧ e.office check_734a06b70d45_20.handling = .yes ∧
      e.action check_734a06b70d45_20.handling = .yes :=
  recorded_iff check_734a06b70d45_20 e
example : tests check_734a06b70d45_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
