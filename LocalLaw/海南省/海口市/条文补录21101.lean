import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第十六条（节选）　依法成立的市、区志愿服务联合会是由各类志愿服务组织和志愿者组成的志愿服务联合组织，在同级精神文明建设指导机构统筹指导下开展工作，接受同级民政行政管理部门的监督管理，并按照章程规定，强化联合、服务、促进、交流的职责，协调志愿服务组织开展志愿服务活动，维护志愿服务组织和志愿者合法权益。
地方治理明确措施的记录
-/
def check_fd2b0c6a2d57_16 : Rule :=
  ⟨"依法成立的市、区志愿服务联合会是由各类志愿服务组织和志愿者组成的志愿服务联合组织，在同级精神文明建设指导机构统筹指导下开展工作，接受同级民政行政管理部门的监督管理，并按照章程规定，强化联合、服务、促进、交流的职责，", ["协调"], "志愿服务组织开展志愿服务活动"⟩
theorem rule_fd2b0c6a2d57_16 (e : Evidence) (f : String → Fact) :
    ((review check_fd2b0c6a2d57_16 e).1 = .recorded ↔
      check_fd2b0c6a2d57_16.verbs ≠ [] ∧ e.scope check_fd2b0c6a2d57_16.context = .yes ∧
      e.sameSubject check_fd2b0c6a2d57_16.subject = .yes ∧
      ∀ v ∈ check_fd2b0c6a2d57_16.verbs, e.measure v check_fd2b0c6a2d57_16.subject = .yes) ∧
    review check_fd2b0c6a2d57_16 {e with outcome := f} = ((review check_fd2b0c6a2d57_16 e).1, f check_fd2b0c6a2d57_16.subject) :=
  ⟨recorded_iff check_fd2b0c6a2d57_16 e, outcome_independent check_fd2b0c6a2d57_16 e f⟩
example : tests check_fd2b0c6a2d57_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
