import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第四条（节选）　养犬管理按照重点管理区和一般管理区实行分区管理。
制度和政策行动的记录与成效分核
-/
def check_e9d04fe8975e_4 : Rule :=
  ⟨"养犬管理按照重点管理区和一般管理区", ["实行"], "分区管理"⟩
theorem rule_e9d04fe8975e_4 (e : Evidence) (f : String → Fact) :
    ((review check_e9d04fe8975e_4 e).1 = .recorded ↔
      check_e9d04fe8975e_4.verbs ≠ [] ∧ e.scope check_e9d04fe8975e_4.context = .yes ∧
      e.sameSubject check_e9d04fe8975e_4.subject = .yes ∧
      ∀ v ∈ check_e9d04fe8975e_4.verbs, e.measure v check_e9d04fe8975e_4.subject = .yes) ∧
    review check_e9d04fe8975e_4 {e with outcome := f} = ((review check_e9d04fe8975e_4 e).1, f check_e9d04fe8975e_4.subject) :=
  ⟨recorded_iff check_e9d04fe8975e_4 e, outcome_independent check_e9d04fe8975e_4 e f⟩
example : tests check_e9d04fe8975e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
