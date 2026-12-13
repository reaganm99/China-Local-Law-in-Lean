import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第五十三条（节选）　各级人民政府要加强草原生态环境的保护，防止对草原环境的污染。
地方措施的行为与目标分别核实
-/
def check_d4ff5d87c899_53 : Rule :=
  ⟨"各级人民政府要", ["加强"], "草原生态环境的保护，防止对草原环境的污染"⟩
theorem rule_d4ff5d87c899_53 (e : Evidence) (f : String → Fact) :
    ((review check_d4ff5d87c899_53 e).1 = .recorded ↔
      check_d4ff5d87c899_53.verbs ≠ [] ∧ e.scope check_d4ff5d87c899_53.context = .yes ∧
      e.sameSubject check_d4ff5d87c899_53.subject = .yes ∧
      ∀ v ∈ check_d4ff5d87c899_53.verbs, e.measure v check_d4ff5d87c899_53.subject = .yes) ∧
    review check_d4ff5d87c899_53 {e with outcome := f} = ((review check_d4ff5d87c899_53 e).1, f check_d4ff5d87c899_53.subject) :=
  ⟨recorded_iff check_d4ff5d87c899_53 e, outcome_independent check_d4ff5d87c899_53 e f⟩
example : tests check_d4ff5d87c899_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
