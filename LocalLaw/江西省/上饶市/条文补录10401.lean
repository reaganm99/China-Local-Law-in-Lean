import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第二十九条（节选）　鼓励和推广庭院小区绿化、垂直绿化、立体绿化、屋顶绿化以及园林绿化认领种养。
两项措施逐项核对
-/
def check_b173d151d448_29 : Rule :=
  ⟨"", ["鼓励", "推广"], "庭院小区绿化、垂直绿化、立体绿化、屋顶绿化以及园林绿化认领种养"⟩
theorem rule_b173d151d448_29 (e : Evidence) (f : String → Fact) :
    ((review check_b173d151d448_29 e).1 = .recorded ↔
      check_b173d151d448_29.verbs ≠ [] ∧ e.scope check_b173d151d448_29.context = .yes ∧
      e.sameSubject check_b173d151d448_29.subject = .yes ∧
      ∀ v ∈ check_b173d151d448_29.verbs, e.measure v check_b173d151d448_29.subject = .yes) ∧
    review check_b173d151d448_29 {e with outcome := f} = ((review check_b173d151d448_29 e).1, f check_b173d151d448_29.subject) :=
  ⟨recorded_iff check_b173d151d448_29 e, outcome_independent check_b173d151d448_29 e f⟩
example : tests check_b173d151d448_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
