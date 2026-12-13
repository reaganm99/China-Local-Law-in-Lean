import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十八条（节选）　探索建立校企合作共同投入、成本分担、利益共享等职业教育产教融合激励约束机制，推动职业学校和企业深度参与职业教育产教融合。
制度和政策行动的记录与成效分核
-/
def check_e7f245f3fbe7_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "建立校企合作共同投入、成本分担、利益共享等职业教育产教融合激励约束机制，推动职业学校和企业深度参与职业教育产教融合"⟩
theorem rule_e7f245f3fbe7_28 (e : Evidence) (f : String → Fact) :
    ((review check_e7f245f3fbe7_28 e).1 = .recorded ↔
      check_e7f245f3fbe7_28.verbs ≠ [] ∧ e.scope check_e7f245f3fbe7_28.context = .yes ∧
      e.sameSubject check_e7f245f3fbe7_28.subject = .yes ∧
      ∀ v ∈ check_e7f245f3fbe7_28.verbs, e.measure v check_e7f245f3fbe7_28.subject = .yes) ∧
    review check_e7f245f3fbe7_28 {e with outcome := f} = ((review check_e7f245f3fbe7_28 e).1, f check_e7f245f3fbe7_28.subject) :=
  ⟨recorded_iff check_e7f245f3fbe7_28 e, outcome_independent check_e7f245f3fbe7_28 e f⟩
example : tests check_e7f245f3fbe7_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
