import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四十条（节选）　立法规划和立法计划在执行过程中需要作适当调整的，由常务委员会法制工作委员会根据专门委员会和有关方面的建议提出方案，报请主任会议决定。
明示前提的承办核对
-/
def check_97552dd6ac9a_40 : Rule :=
  ⟨"立法规划和立法计划在执行过程中需要作适当调整的", .ifCase, "常务委员会法制工作委员会根据专门委员会和有关方面的建议提出方案，报请主任会议决定"⟩
theorem rule_97552dd6ac9a_40 (e : Evidence) :
    review check_97552dd6ac9a_40 e = .recorded ↔ e.scope check_97552dd6ac9a_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_97552dd6ac9a_40 e = .yes ∧ e.office check_97552dd6ac9a_40.handling = .yes ∧
      e.action check_97552dd6ac9a_40.handling = .yes :=
  recorded_iff check_97552dd6ac9a_40 e
example : tests check_97552dd6ac9a_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第二十二条（节选）　公共场地、公共设施等公共载体的户外广告设置权，由政府授权的管理部门通过招投标、拍卖等公平竞争的方式出让，出让收入纳入财政管理。
明列事项的承办核对
-/
def check_e14654e20914_22 : Rule :=
  ⟨"公共场地、公共设施等公共载体的户外广告设置权", .matter, "政府授权的管理部门通过招投标、拍卖等公平竞争的方式出让，出让收入纳入财政管理"⟩
theorem rule_e14654e20914_22 (e : Evidence) :
    review check_e14654e20914_22 e = .recorded ↔ e.scope check_e14654e20914_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e14654e20914_22 e = .yes ∧ e.office check_e14654e20914_22.handling = .yes ∧
      e.action check_e14654e20914_22.handling = .yes :=
  recorded_iff check_e14654e20914_22 e
example : tests check_e14654e20914_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
