import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第四十六条（节选）　本条例实施前，业主未交存维修资金，发生维修相关费用的，由维修所涉及的业主按照专有部分建筑面积的比例分摊。
明示前提的承办核对
-/
def check_a9475638fdb3_46 : Rule :=
  ⟨"本条例实施前，业主未交存维修资金，发生维修相关费用的", .ifCase, "维修所涉及的业主按照专有部分建筑面积的比例分摊"⟩
theorem rule_a9475638fdb3_46 (e : Evidence) :
    review check_a9475638fdb3_46 e = .recorded ↔ e.scope check_a9475638fdb3_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9475638fdb3_46 e = .yes ∧ e.office check_a9475638fdb3_46.handling = .yes ∧
      e.action check_a9475638fdb3_46.handling = .yes :=
  recorded_iff check_a9475638fdb3_46 e
example : tests check_a9475638fdb3_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
