import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第二十条（节选）　按照上述规定，不能确定生活垃圾分类投放管理责任人的，由所在地镇人民政府（街道办事处）确定责任人并公布。
明示前提的承办核对
-/
def check_9e42d22ba14c_20 : Rule :=
  ⟨"按照上述规定，不能确定生活垃圾分类投放管理责任人的", .ifCase, "所在地镇人民政府（街道办事处）确定责任人并公布"⟩
theorem rule_9e42d22ba14c_20 (e : Evidence) :
    review check_9e42d22ba14c_20 e = .recorded ↔ e.scope check_9e42d22ba14c_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e42d22ba14c_20 e = .yes ∧ e.office check_9e42d22ba14c_20.handling = .yes ∧
      e.action check_9e42d22ba14c_20.handling = .yes :=
  recorded_iff check_9e42d22ba14c_20 e
example : tests check_9e42d22ba14c_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
