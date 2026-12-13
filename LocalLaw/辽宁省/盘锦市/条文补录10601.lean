import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第十三条（节选）　实行市场调节价的，由经营者依照价格相关法律、法规，根据市场情况自行确定收费标准。
明示前提的承办核对
-/
def check_0fe9c2265cb7_13 : Rule :=
  ⟨"实行市场调节价的", .ifCase, "经营者依照价格相关法律、法规，根据市场情况自行确定收费标准"⟩
theorem rule_0fe9c2265cb7_13 (e : Evidence) :
    review check_0fe9c2265cb7_13 e = .recorded ↔ e.scope check_0fe9c2265cb7_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0fe9c2265cb7_13 e = .yes ∧ e.office check_0fe9c2265cb7_13.handling = .yes ∧
      e.action check_0fe9c2265cb7_13.handling = .yes :=
  recorded_iff check_0fe9c2265cb7_13 e
example : tests check_0fe9c2265cb7_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第三十二条（节选）　城市公益性公墓是指不以营利为目的，由同级民政部门直接建设管理，为城镇居民提供安葬服务的设施。
明示前提的承办核对
-/
def check_dad7e0fe9aa0_32 : Rule :=
  ⟨"城市公益性公墓是指不以营利为目的", .ifCase, "同级民政部门直接建设管理，为城镇居民提供安葬服务的设施"⟩
theorem rule_dad7e0fe9aa0_32 (e : Evidence) :
    review check_dad7e0fe9aa0_32 e = .recorded ↔ e.scope check_dad7e0fe9aa0_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dad7e0fe9aa0_32 e = .yes ∧ e.office check_dad7e0fe9aa0_32.handling = .yes ∧
      e.action check_dad7e0fe9aa0_32.handling = .yes :=
  recorded_iff check_dad7e0fe9aa0_32 e
example : tests check_dad7e0fe9aa0_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
