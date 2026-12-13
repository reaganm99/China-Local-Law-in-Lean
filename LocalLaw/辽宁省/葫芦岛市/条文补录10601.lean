import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第二十二条（节选）　实行市场调节价的，由经营者依照价格相关法律、法规，根据市场情况自行确定收费标准。
明示前提的承办核对
-/
def check_5ddcb8b48d9d_22 : Rule :=
  ⟨"实行市场调节价的", .ifCase, "经营者依照价格相关法律、法规，根据市场情况自行确定收费标准"⟩
theorem rule_5ddcb8b48d9d_22 (e : Evidence) :
    review check_5ddcb8b48d9d_22 e = .recorded ↔ e.scope check_5ddcb8b48d9d_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5ddcb8b48d9d_22 e = .yes ∧ e.office check_5ddcb8b48d9d_22.handling = .yes ∧
      e.action check_5ddcb8b48d9d_22.handling = .yes :=
  recorded_iff check_5ddcb8b48d9d_22 e
example : tests check_5ddcb8b48d9d_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
