import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第十一条（节选）　责任人不明确的，由所在街道办事处或者乡镇人民政府确定并告知相关单位和个人。
明示前提的承办核对
-/
def check_0159163edfa0_11 : Rule :=
  ⟨"责任人不明确的", .ifCase, "所在街道办事处或者乡镇人民政府确定并告知相关单位和个人"⟩
theorem rule_0159163edfa0_11 (e : Evidence) :
    review check_0159163edfa0_11 e = .recorded ↔ e.scope check_0159163edfa0_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0159163edfa0_11 e = .yes ∧ e.office check_0159163edfa0_11.handling = .yes ∧
      e.action check_0159163edfa0_11.handling = .yes :=
  recorded_iff check_0159163edfa0_11 e
example : tests check_0159163edfa0_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
