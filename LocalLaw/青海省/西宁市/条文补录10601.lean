import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第十二条（节选）　市容环境卫生责任区的具体范围和责任要求，由区（县）、经济技术开发区所属园区市容环境卫生行政主管部门书面告知责任人。
明列事项的承办核对
-/
def check_c1b654bc03ab_12 : Rule :=
  ⟨"市容环境卫生责任区的具体范围和责任要求", .matter, "区（县）、经济技术开发区所属园区市容环境卫生行政主管部门书面告知责任人"⟩
theorem rule_c1b654bc03ab_12 (e : Evidence) :
    review check_c1b654bc03ab_12 e = .recorded ↔ e.scope check_c1b654bc03ab_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c1b654bc03ab_12 e = .yes ∧ e.office check_c1b654bc03ab_12.handling = .yes ∧
      e.action check_c1b654bc03ab_12.handling = .yes :=
  recorded_iff check_c1b654bc03ab_12 e
example : tests check_c1b654bc03ab_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第十八条（节选）　一个物业管理区域内业主户数不足五十户且全体业主一致同意不成立业主大会的，由业主共同履行业主大会、业主委员会的职责。
明示前提的承办核对
-/
def check_0e50ab69a8e7_18 : Rule :=
  ⟨"一个物业管理区域内业主户数不足五十户且全体业主一致同意不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会的职责"⟩
theorem rule_0e50ab69a8e7_18 (e : Evidence) :
    review check_0e50ab69a8e7_18 e = .recorded ↔ e.scope check_0e50ab69a8e7_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0e50ab69a8e7_18 e = .yes ∧ e.office check_0e50ab69a8e7_18.handling = .yes ∧
      e.action check_0e50ab69a8e7_18.handling = .yes :=
  recorded_iff check_0e50ab69a8e7_18 e
example : tests check_0e50ab69a8e7_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
