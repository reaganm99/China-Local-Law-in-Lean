import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第七条（节选）　学校实行食品安全校长（园长）负责制，建立健全食品安全管理制度以及突发事件应急制度，配备专职或者兼职的食品安全管理人员，加强食品安全日常管理，消除食品安全隐患。
地方治理明确措施的记录
-/
def check_1d5d10721ebf_7 : Rule :=
  ⟨"学校实行食品安全校长（园长）负责制，", ["建立"], "健全食品安全管理制度以及突发事件应急制度"⟩
theorem rule_1d5d10721ebf_7 (e : Evidence) (f : String → Fact) :
    ((review check_1d5d10721ebf_7 e).1 = .recorded ↔
      check_1d5d10721ebf_7.verbs ≠ [] ∧ e.scope check_1d5d10721ebf_7.context = .yes ∧
      e.sameSubject check_1d5d10721ebf_7.subject = .yes ∧
      ∀ v ∈ check_1d5d10721ebf_7.verbs, e.measure v check_1d5d10721ebf_7.subject = .yes) ∧
    review check_1d5d10721ebf_7 {e with outcome := f} = ((review check_1d5d10721ebf_7 e).1, f check_1d5d10721ebf_7.subject) :=
  ⟨recorded_iff check_1d5d10721ebf_7 e, outcome_independent check_1d5d10721ebf_7 e f⟩
example : tests check_1d5d10721ebf_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
