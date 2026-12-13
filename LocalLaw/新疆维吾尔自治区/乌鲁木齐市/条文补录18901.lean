import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第四条（节选）　市和区（县）卫生行政机关负责本行政区域内的公共场所禁止吸烟工作。
专门事项的工作原则与地方行动
-/
def check_217877640919_4 : Rule :=
  ⟨"市和区（县）卫生行政机关", ["负责"], "本行政区域内的公共场所禁止吸烟工作"⟩
theorem rule_217877640919_4 (e : Evidence) (f : String → Fact) :
    ((review check_217877640919_4 e).1 = .recorded ↔
      check_217877640919_4.verbs ≠ [] ∧ e.scope check_217877640919_4.context = .yes ∧
      e.sameSubject check_217877640919_4.subject = .yes ∧
      ∀ v ∈ check_217877640919_4.verbs, e.measure v check_217877640919_4.subject = .yes) ∧
    review check_217877640919_4 {e with outcome := f} = ((review check_217877640919_4 e).1, f check_217877640919_4.subject) :=
  ⟨recorded_iff check_217877640919_4 e, outcome_independent check_217877640919_4 e f⟩
example : tests check_217877640919_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
