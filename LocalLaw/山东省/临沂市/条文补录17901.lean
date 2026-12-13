import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第九条（节选）　热线实行24小时（含节假日）全时段人工服务。
制度和政策行动的记录与成效分核
-/
def check_40881c0ebe39_9 : Rule :=
  ⟨"热线", ["实行"], "24小时（含节假日）全时段人工服务"⟩
theorem rule_40881c0ebe39_9 (e : Evidence) (f : String → Fact) :
    ((review check_40881c0ebe39_9 e).1 = .recorded ↔
      check_40881c0ebe39_9.verbs ≠ [] ∧ e.scope check_40881c0ebe39_9.context = .yes ∧
      e.sameSubject check_40881c0ebe39_9.subject = .yes ∧
      ∀ v ∈ check_40881c0ebe39_9.verbs, e.measure v check_40881c0ebe39_9.subject = .yes) ∧
    review check_40881c0ebe39_9 {e with outcome := f} = ((review check_40881c0ebe39_9 e).1, f check_40881c0ebe39_9.subject) :=
  ⟨recorded_iff check_40881c0ebe39_9 e, outcome_independent check_40881c0ebe39_9 e f⟩
example : tests check_40881c0ebe39_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
