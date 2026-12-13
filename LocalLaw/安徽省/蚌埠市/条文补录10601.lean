import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第二十二条（节选）　其他场所无法确定管理责任人的，由所在地乡镇人民政府、街道办事处或者社区行政事务管理中心确定管理责任人。
明示前提的承办核对
-/
def check_d3ef94b8b963_22 : Rule :=
  ⟨"其他场所无法确定管理责任人的", .ifCase, "所在地乡镇人民政府、街道办事处或者社区行政事务管理中心确定管理责任人"⟩
theorem rule_d3ef94b8b963_22 (e : Evidence) :
    review check_d3ef94b8b963_22 e = .recorded ↔ e.scope check_d3ef94b8b963_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d3ef94b8b963_22 e = .yes ∧ e.office check_d3ef94b8b963_22.handling = .yes ∧
      e.action check_d3ef94b8b963_22.handling = .yes :=
  recorded_iff check_d3ef94b8b963_22 e
example : tests check_d3ef94b8b963_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
