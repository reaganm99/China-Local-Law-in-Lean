import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第十七条（节选）　鼓励探索多领域、可持续的创新应用场景。
工作措施与目标分列核对
-/
def check_88b65eb38de8_17 : Rule :=
  ⟨"", ["鼓励"], "探索多领域、可持续的创新应用场景"⟩
theorem rule_88b65eb38de8_17 (e : Evidence) (f : String → Fact) :
    ((review check_88b65eb38de8_17 e).1 = .recorded ↔
      check_88b65eb38de8_17.verbs ≠ [] ∧ e.scope check_88b65eb38de8_17.context = .yes ∧
      e.sameSubject check_88b65eb38de8_17.subject = .yes ∧
      ∀ v ∈ check_88b65eb38de8_17.verbs, e.measure v check_88b65eb38de8_17.subject = .yes) ∧
    review check_88b65eb38de8_17 {e with outcome := f} = ((review check_88b65eb38de8_17 e).1, f check_88b65eb38de8_17.subject) :=
  ⟨recorded_iff check_88b65eb38de8_17 e, outcome_independent check_88b65eb38de8_17 e f⟩
example : tests check_88b65eb38de8_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
