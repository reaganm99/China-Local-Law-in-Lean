import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第二十五条（节选）　鼓励留学归国人员在高新区内创办、领办、参办高新技术企业或到区内高新技术企业任职，对其中获得博士、硕士学位的专业技术人员给予一定的扶持和帮助。
鼓励和支持措施的记录
-/
def check_946244cafcce_25 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["鼓励"], "留学归国人员在高新区内创办、领办、参办高新技术企业或到区内高新技术企业任职"⟩
theorem rule_946244cafcce_25 (e : Evidence) (f : String → Fact) :
    ((review check_946244cafcce_25 e).1 = .recorded ↔
      check_946244cafcce_25.verbs ≠ [] ∧ e.scope check_946244cafcce_25.context = .yes ∧
      e.sameSubject check_946244cafcce_25.subject = .yes ∧
      ∀ v ∈ check_946244cafcce_25.verbs, e.measure v check_946244cafcce_25.subject = .yes) ∧
    review check_946244cafcce_25 {e with outcome := f} = ((review check_946244cafcce_25 e).1, f check_946244cafcce_25.subject) :=
  ⟨recorded_iff check_946244cafcce_25 e, outcome_independent check_946244cafcce_25 e f⟩
example : tests check_946244cafcce_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
