import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十四条（节选）　推行企业注销便利化，市场主体通过企业注销网上一体化平台申请注销，由市场监管、税务、人力资源社会保障等部门分类处置、同步办理、一次办结。
明列事项的承办核对
-/
def check_3c6a2eefc720_14 : Rule :=
  ⟨"推行企业注销便利化，市场主体通过企业注销网上一体化平台申请注销", .matter, "市场监管、税务、人力资源社会保障等部门分类处置、同步办理、一次办结"⟩
theorem rule_3c6a2eefc720_14 (e : Evidence) :
    review check_3c6a2eefc720_14 e = .recorded ↔ e.scope check_3c6a2eefc720_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3c6a2eefc720_14 e = .yes ∧ e.office check_3c6a2eefc720_14.handling = .yes ∧
      e.action check_3c6a2eefc720_14.handling = .yes :=
  recorded_iff check_3c6a2eefc720_14 e
example : tests check_3c6a2eefc720_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
