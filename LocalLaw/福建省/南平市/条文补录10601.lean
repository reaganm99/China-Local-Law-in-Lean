import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第十条（节选）　责任区或者责任人不明确的，由所在地的县（市、区）市容和环境卫生行政主管部门会同街道办事处、乡（镇）人民政府确定。
明示前提的承办核对
-/
def check_0d5594b6f57e_10 : Rule :=
  ⟨"责任区或者责任人不明确的", .ifCase, "所在地的县（市、区）市容和环境卫生行政主管部门会同街道办事处、乡（镇）人民政府确定"⟩
theorem rule_0d5594b6f57e_10 (e : Evidence) :
    review check_0d5594b6f57e_10 e = .recorded ↔ e.scope check_0d5594b6f57e_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0d5594b6f57e_10 e = .yes ∧ e.office check_0d5594b6f57e_10.handling = .yes ∧
      e.action check_0d5594b6f57e_10.handling = .yes :=
  recorded_iff check_0d5594b6f57e_10 e
example : tests check_0d5594b6f57e_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
