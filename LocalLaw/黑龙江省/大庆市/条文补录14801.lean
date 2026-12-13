import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第三十条（节选）　社会资本全额投资建设的公共停车场用于经营的，停车服务收费实行市场调节价，由经营者依照价格法律、法规，根据经营成本和市场供求状况，确定收费标准。
明列事项的承办核对
-/
def check_ca3aba27e2bb_30 : Rule :=
  ⟨"社会资本全额投资建设的公共停车场用于经营的，停车服务收费实行市场调节价", .matter, "经营者依照价格法律、法规，根据经营成本和市场供求状况，确定收费标准"⟩
theorem rule_ca3aba27e2bb_30 (e : Evidence) :
    review check_ca3aba27e2bb_30 e = .recorded ↔ e.scope check_ca3aba27e2bb_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ca3aba27e2bb_30 e = .yes ∧ e.office check_ca3aba27e2bb_30.handling = .yes ∧
      e.action check_ca3aba27e2bb_30.handling = .yes :=
  recorded_iff check_ca3aba27e2bb_30 e
example : tests check_ca3aba27e2bb_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
