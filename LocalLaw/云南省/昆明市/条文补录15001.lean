import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四十二条（节选）　支持将康复辅助器具、智慧穿戴设备等养老产业纳入重点发展的新兴产业，支持企业加大研发设计和智能制造力度，开发更多适合老年人服务需求的辅助产品。
工作措施与目标分列核对
-/
def check_314241a8136c_42 : Rule :=
  ⟨"", ["支持"], "将康复辅助器具、智慧穿戴设备等养老产业纳入重点发展的新兴产业，支持企业加大研发设计和智能制造力度，开发更多适合老年人服务需求的辅助产品"⟩
theorem rule_314241a8136c_42 (e : Evidence) (f : String → Fact) :
    ((review check_314241a8136c_42 e).1 = .recorded ↔
      check_314241a8136c_42.verbs ≠ [] ∧ e.scope check_314241a8136c_42.context = .yes ∧
      e.sameSubject check_314241a8136c_42.subject = .yes ∧
      ∀ v ∈ check_314241a8136c_42.verbs, e.measure v check_314241a8136c_42.subject = .yes) ∧
    review check_314241a8136c_42 {e with outcome := f} = ((review check_314241a8136c_42 e).1, f check_314241a8136c_42.subject) :=
  ⟨recorded_iff check_314241a8136c_42 e, outcome_independent check_314241a8136c_42 e f⟩
example : tests check_314241a8136c_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
