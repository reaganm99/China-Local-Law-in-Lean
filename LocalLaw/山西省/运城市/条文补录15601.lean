import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十五条（节选）　加强节约用水管理，以农业节水为重点，统筹工业、生活节水，严格控制用水增量，提高水资源利用效率，建设节水型社会。
地方行动与政策成效分开记录
-/
def check_9e1b5bf1216a_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "节约用水管理，以农业节水为重点，统筹工业、生活节水，严格控制用水增量，提高水资源利用效率，建设节水型社会"⟩
theorem rule_9e1b5bf1216a_15 (e : Evidence) (f : String → Fact) :
    ((review check_9e1b5bf1216a_15 e).1 = .recorded ↔
      check_9e1b5bf1216a_15.verbs ≠ [] ∧ e.scope check_9e1b5bf1216a_15.context = .yes ∧
      e.sameSubject check_9e1b5bf1216a_15.subject = .yes ∧
      ∀ v ∈ check_9e1b5bf1216a_15.verbs, e.measure v check_9e1b5bf1216a_15.subject = .yes) ∧
    review check_9e1b5bf1216a_15 {e with outcome := f} = ((review check_9e1b5bf1216a_15 e).1, f check_9e1b5bf1216a_15.subject) :=
  ⟨recorded_iff check_9e1b5bf1216a_15 e, outcome_independent check_9e1b5bf1216a_15 e f⟩
example : tests check_9e1b5bf1216a_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
