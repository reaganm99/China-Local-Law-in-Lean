import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十九条（节选）　市、县（区）司法行政部门加强人民调解组织网络建设，促进人民调解、行政调解、行业性专业性调解、司法调解协调联动，推动律师事务所、公证机构、基层法律服务所等法律服务机构和法律志愿者参与矛盾纠纷化解。
工作措施与目标分列核对
-/
def check_f0e6ee2ddbb1_29 : Rule :=
  ⟨"市、县（区）司法行政部门", ["加强"], "人民调解组织网络建设，促进人民调解、行政调解、行业性专业性调解、司法调解协调联动，推动律师事务所、公证机构、基层法律服务所等法律服务机构和法律志愿者参与矛盾纠纷化解"⟩
theorem rule_f0e6ee2ddbb1_29 (e : Evidence) (f : String → Fact) :
    ((review check_f0e6ee2ddbb1_29 e).1 = .recorded ↔
      check_f0e6ee2ddbb1_29.verbs ≠ [] ∧ e.scope check_f0e6ee2ddbb1_29.context = .yes ∧
      e.sameSubject check_f0e6ee2ddbb1_29.subject = .yes ∧
      ∀ v ∈ check_f0e6ee2ddbb1_29.verbs, e.measure v check_f0e6ee2ddbb1_29.subject = .yes) ∧
    review check_f0e6ee2ddbb1_29 {e with outcome := f} = ((review check_f0e6ee2ddbb1_29 e).1, f check_f0e6ee2ddbb1_29.subject) :=
  ⟨recorded_iff check_f0e6ee2ddbb1_29 e, outcome_independent check_f0e6ee2ddbb1_29 e f⟩
example : tests check_f0e6ee2ddbb1_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
