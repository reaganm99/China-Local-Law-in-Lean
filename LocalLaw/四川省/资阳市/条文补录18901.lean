import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第二十条（节选）　市人民代表大会常务委员会法制工作机构负责制定年度立法计划的具体工作。
专门事项的工作原则与地方行动
-/
def check_463c8cd5aa99_20 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构负责", ["制定"], "年度立法计划的具体工作"⟩
theorem rule_463c8cd5aa99_20 (e : Evidence) (f : String → Fact) :
    ((review check_463c8cd5aa99_20 e).1 = .recorded ↔
      check_463c8cd5aa99_20.verbs ≠ [] ∧ e.scope check_463c8cd5aa99_20.context = .yes ∧
      e.sameSubject check_463c8cd5aa99_20.subject = .yes ∧
      ∀ v ∈ check_463c8cd5aa99_20.verbs, e.measure v check_463c8cd5aa99_20.subject = .yes) ∧
    review check_463c8cd5aa99_20 {e with outcome := f} = ((review check_463c8cd5aa99_20 e).1, f check_463c8cd5aa99_20.subject) :=
  ⟨recorded_iff check_463c8cd5aa99_20 e, outcome_independent check_463c8cd5aa99_20 e f⟩
example : tests check_463c8cd5aa99_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
