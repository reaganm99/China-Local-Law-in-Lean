import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第八条（节选）　依法保护具有历史、文学、艺术、科学价值的优秀文化资源。
地方治理明确措施的记录
-/
def check_684a47b083b5_8 : Rule :=
  ⟨"依法", ["保护"], "具有历史、文学、艺术、科学价值的优秀文化资源"⟩
theorem rule_684a47b083b5_8 (e : Evidence) (f : String → Fact) :
    ((review check_684a47b083b5_8 e).1 = .recorded ↔
      check_684a47b083b5_8.verbs ≠ [] ∧ e.scope check_684a47b083b5_8.context = .yes ∧
      e.sameSubject check_684a47b083b5_8.subject = .yes ∧
      ∀ v ∈ check_684a47b083b5_8.verbs, e.measure v check_684a47b083b5_8.subject = .yes) ∧
    review check_684a47b083b5_8 {e with outcome := f} = ((review check_684a47b083b5_8 e).1, f check_684a47b083b5_8.subject) :=
  ⟨recorded_iff check_684a47b083b5_8 e, outcome_independent check_684a47b083b5_8 e f⟩
example : tests check_684a47b083b5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
