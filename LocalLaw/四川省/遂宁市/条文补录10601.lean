import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第十八条（节选）　按照第二款、第三款规定不能确定管理责任人的，由所在地街道办事处、乡镇人民政府确定。
明示前提的承办核对
-/
def check_b6a3b6533ec8_18 : Rule :=
  ⟨"按照第二款、第三款规定不能确定管理责任人的", .ifCase, "所在地街道办事处、乡镇人民政府确定"⟩
theorem rule_b6a3b6533ec8_18 (e : Evidence) :
    review check_b6a3b6533ec8_18 e = .recorded ↔ e.scope check_b6a3b6533ec8_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6a3b6533ec8_18 e = .yes ∧ e.office check_b6a3b6533ec8_18.handling = .yes ∧
      e.action check_b6a3b6533ec8_18.handling = .yes :=
  recorded_iff check_b6a3b6533ec8_18 e
example : tests check_b6a3b6533ec8_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
