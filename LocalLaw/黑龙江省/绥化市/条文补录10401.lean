import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第十五条（节选）　鼓励乡（镇）人民政府将小型农田水利设施纳入农村公共基础设施管护范围。
工作措施与目标分列核对
-/
def check_eb61a839c594_15 : Rule :=
  ⟨"", ["鼓励"], "乡（镇）人民政府将小型农田水利设施纳入农村公共基础设施管护范围"⟩
theorem rule_eb61a839c594_15 (e : Evidence) (f : String → Fact) :
    ((review check_eb61a839c594_15 e).1 = .recorded ↔
      check_eb61a839c594_15.verbs ≠ [] ∧ e.scope check_eb61a839c594_15.context = .yes ∧
      e.sameSubject check_eb61a839c594_15.subject = .yes ∧
      ∀ v ∈ check_eb61a839c594_15.verbs, e.measure v check_eb61a839c594_15.subject = .yes) ∧
    review check_eb61a839c594_15 {e with outcome := f} = ((review check_eb61a839c594_15 e).1, f check_eb61a839c594_15.subject) :=
  ⟨recorded_iff check_eb61a839c594_15 e, outcome_independent check_eb61a839c594_15 e f⟩
example : tests check_eb61a839c594_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第十六条（节选）　县（市、区）农业农村主管部门应当建立本行政区域小型农田水利设施管护工作评估评价机制，推动各项管护制度落到实处。
工作措施与目标分列核对
-/
def check_eb61a839c594_16 : Rule :=
  ⟨"县（市、区）农业农村主管部门应当", ["建立"], "本行政区域小型农田水利设施管护工作评估评价机制，推动各项管护制度落到实处"⟩
theorem rule_eb61a839c594_16 (e : Evidence) (f : String → Fact) :
    ((review check_eb61a839c594_16 e).1 = .recorded ↔
      check_eb61a839c594_16.verbs ≠ [] ∧ e.scope check_eb61a839c594_16.context = .yes ∧
      e.sameSubject check_eb61a839c594_16.subject = .yes ∧
      ∀ v ∈ check_eb61a839c594_16.verbs, e.measure v check_eb61a839c594_16.subject = .yes) ∧
    review check_eb61a839c594_16 {e with outcome := f} = ((review check_eb61a839c594_16 e).1, f check_eb61a839c594_16.subject) :=
  ⟨recorded_iff check_eb61a839c594_16 e, outcome_independent check_eb61a839c594_16 e f⟩
example : tests check_eb61a839c594_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
