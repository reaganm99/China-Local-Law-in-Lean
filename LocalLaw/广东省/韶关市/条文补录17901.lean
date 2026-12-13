import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第十二条（节选）　本市全年为森林防火期，实行全年森林防火；
制度和政策行动的记录与成效分核
-/
def check_3abda6679910_12 : Rule :=
  ⟨"本市全年为森林防火期，", ["实行"], "全年森林防火"⟩
theorem rule_3abda6679910_12 (e : Evidence) (f : String → Fact) :
    ((review check_3abda6679910_12 e).1 = .recorded ↔
      check_3abda6679910_12.verbs ≠ [] ∧ e.scope check_3abda6679910_12.context = .yes ∧
      e.sameSubject check_3abda6679910_12.subject = .yes ∧
      ∀ v ∈ check_3abda6679910_12.verbs, e.measure v check_3abda6679910_12.subject = .yes) ∧
    review check_3abda6679910_12 {e with outcome := f} = ((review check_3abda6679910_12 e).1, f check_3abda6679910_12.subject) :=
  ⟨recorded_iff check_3abda6679910_12 e, outcome_independent check_3abda6679910_12 e f⟩
example : tests check_3abda6679910_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
