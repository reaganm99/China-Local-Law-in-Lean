import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第十三条（节选）　爱岗敬业，恪尽职守，遵守职业道德，遵守工作制度和操作规范，尊重服务对象，提高服务水平。
地方治理明确措施的记录
-/
def check_381d90849260_13 : Rule :=
  ⟨"爱岗敬业，恪尽职守，遵守职业道德，", ["遵守"], "工作制度和操作规范"⟩
theorem rule_381d90849260_13 (e : Evidence) (f : String → Fact) :
    ((review check_381d90849260_13 e).1 = .recorded ↔
      check_381d90849260_13.verbs ≠ [] ∧ e.scope check_381d90849260_13.context = .yes ∧
      e.sameSubject check_381d90849260_13.subject = .yes ∧
      ∀ v ∈ check_381d90849260_13.verbs, e.measure v check_381d90849260_13.subject = .yes) ∧
    review check_381d90849260_13 {e with outcome := f} = ((review check_381d90849260_13 e).1, f check_381d90849260_13.subject) :=
  ⟨recorded_iff check_381d90849260_13 e, outcome_independent check_381d90849260_13 e f⟩
example : tests check_381d90849260_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第十七条（节选）　厚养薄葬，简朴节约办理丧事，实施节地生态安葬、绿色环保祭祀。
地方治理明确措施的记录
-/
def check_381d90849260_17 : Rule :=
  ⟨"厚养薄葬，简朴节约办理丧事，", ["实施"], "节地生态安葬、绿色环保祭祀"⟩
theorem rule_381d90849260_17 (e : Evidence) (f : String → Fact) :
    ((review check_381d90849260_17 e).1 = .recorded ↔
      check_381d90849260_17.verbs ≠ [] ∧ e.scope check_381d90849260_17.context = .yes ∧
      e.sameSubject check_381d90849260_17.subject = .yes ∧
      ∀ v ∈ check_381d90849260_17.verbs, e.measure v check_381d90849260_17.subject = .yes) ∧
    review check_381d90849260_17 {e with outcome := f} = ((review check_381d90849260_17 e).1, f check_381d90849260_17.subject) :=
  ⟨recorded_iff check_381d90849260_17 e, outcome_independent check_381d90849260_17 e f⟩
example : tests check_381d90849260_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
