import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第三十条（节选）　划定责任区时，范围和权属不清或者存在争议的，由所在地县（区）人民政府按照有利于环境卫生综合治理的原则予以确定。
明示前提的承办核对
-/
def check_f6fb202c9c35_30 : Rule :=
  ⟨"划定责任区时，范围和权属不清或者存在争议的", .ifCase, "所在地县（区）人民政府按照有利于环境卫生综合治理的原则予以确定"⟩
theorem rule_f6fb202c9c35_30 (e : Evidence) :
    review check_f6fb202c9c35_30 e = .recorded ↔ e.scope check_f6fb202c9c35_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f6fb202c9c35_30 e = .yes ∧ e.office check_f6fb202c9c35_30.handling = .yes ∧
      e.action check_f6fb202c9c35_30.handling = .yes :=
  recorded_iff check_f6fb202c9c35_30 e
example : tests check_f6fb202c9c35_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第三十一条（节选）　划定责任区时，范围和权属不清或者存在争议的，由村民委员会或者乡（镇）人民政府指定责任人。
明示前提的承办核对
-/
def check_f6fb202c9c35_31 : Rule :=
  ⟨"划定责任区时，范围和权属不清或者存在争议的", .ifCase, "村民委员会或者乡（镇）人民政府指定责任人"⟩
theorem rule_f6fb202c9c35_31 (e : Evidence) :
    review check_f6fb202c9c35_31 e = .recorded ↔ e.scope check_f6fb202c9c35_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f6fb202c9c35_31 e = .yes ∧ e.office check_f6fb202c9c35_31.handling = .yes ∧
      e.action check_f6fb202c9c35_31.handling = .yes :=
  recorded_iff check_f6fb202c9c35_31 e
example : tests check_f6fb202c9c35_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
