import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第五条（节选）　市和区、县（市）道路运输管理机构具体负责本行政区域内的客运出租汽车管理工作。
专门事项的工作原则与地方行动
-/
def check_4aceeae286f2_5 : Rule :=
  ⟨"市和区、县（市）道路运输管理机构具体", ["负责"], "本行政区域内的客运出租汽车管理工作"⟩
theorem rule_4aceeae286f2_5 (e : Evidence) (f : String → Fact) :
    ((review check_4aceeae286f2_5 e).1 = .recorded ↔
      check_4aceeae286f2_5.verbs ≠ [] ∧ e.scope check_4aceeae286f2_5.context = .yes ∧
      e.sameSubject check_4aceeae286f2_5.subject = .yes ∧
      ∀ v ∈ check_4aceeae286f2_5.verbs, e.measure v check_4aceeae286f2_5.subject = .yes) ∧
    review check_4aceeae286f2_5 {e with outcome := f} = ((review check_4aceeae286f2_5 e).1, f check_4aceeae286f2_5.subject) :=
  ⟨recorded_iff check_4aceeae286f2_5 e, outcome_independent check_4aceeae286f2_5 e f⟩
example : tests check_4aceeae286f2_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
