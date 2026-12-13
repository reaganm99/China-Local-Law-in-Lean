import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第十二条（节选）　倡导鼓励单位和个人积极参与志愿服务活动。
工作措施与目标分列核对
-/
def check_0b7f46101442_12 : Rule :=
  ⟨"", ["倡导"], "鼓励单位和个人积极参与志愿服务活动"⟩
theorem rule_0b7f46101442_12 (e : Evidence) (f : String → Fact) :
    ((review check_0b7f46101442_12 e).1 = .recorded ↔
      check_0b7f46101442_12.verbs ≠ [] ∧ e.scope check_0b7f46101442_12.context = .yes ∧
      e.sameSubject check_0b7f46101442_12.subject = .yes ∧
      ∀ v ∈ check_0b7f46101442_12.verbs, e.measure v check_0b7f46101442_12.subject = .yes) ∧
    review check_0b7f46101442_12 {e with outcome := f} = ((review check_0b7f46101442_12 e).1, f check_0b7f46101442_12.subject) :=
  ⟨recorded_iff check_0b7f46101442_12 e, outcome_independent check_0b7f46101442_12 e f⟩
example : tests check_0b7f46101442_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
