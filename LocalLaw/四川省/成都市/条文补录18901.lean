import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第五条（节选）　市和区（市）县社区发展治理部门负责制定社区发展治理规划，统筹协调、组织指导和督促考核本行政区域社区发展治理工作。
专门事项的工作原则与地方行动
-/
def check_67152250d4cb_5 : Rule :=
  ⟨"市和区（市）县社区发展治理部门负责", ["制定"], "社区发展治理规划，统筹协调、组织指导和督促考核本行政区域社区发展治理工作"⟩
theorem rule_67152250d4cb_5 (e : Evidence) (f : String → Fact) :
    ((review check_67152250d4cb_5 e).1 = .recorded ↔
      check_67152250d4cb_5.verbs ≠ [] ∧ e.scope check_67152250d4cb_5.context = .yes ∧
      e.sameSubject check_67152250d4cb_5.subject = .yes ∧
      ∀ v ∈ check_67152250d4cb_5.verbs, e.measure v check_67152250d4cb_5.subject = .yes) ∧
    review check_67152250d4cb_5 {e with outcome := f} = ((review check_67152250d4cb_5 e).1, f check_67152250d4cb_5.subject) :=
  ⟨recorded_iff check_67152250d4cb_5 e, outcome_independent check_67152250d4cb_5 e f⟩
example : tests check_67152250d4cb_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
