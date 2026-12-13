import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第六条（节选）　鼓励和推广建设智能化停车场，运用自动计时收费设备、停车基础数据库、移动终端停车应用等智能化、信息化手段管理停车场。
两项措施逐项核对
-/
def check_9fa9361329b2_6 : Rule :=
  ⟨"", ["鼓励", "推广"], "建设智能化停车场，运用自动计时收费设备、停车基础数据库、移动终端停车应用等智能化、信息化手段管理停车场"⟩
theorem rule_9fa9361329b2_6 (e : Evidence) (f : String → Fact) :
    ((review check_9fa9361329b2_6 e).1 = .recorded ↔
      check_9fa9361329b2_6.verbs ≠ [] ∧ e.scope check_9fa9361329b2_6.context = .yes ∧
      e.sameSubject check_9fa9361329b2_6.subject = .yes ∧
      ∀ v ∈ check_9fa9361329b2_6.verbs, e.measure v check_9fa9361329b2_6.subject = .yes) ∧
    review check_9fa9361329b2_6 {e with outcome := f} = ((review check_9fa9361329b2_6 e).1, f check_9fa9361329b2_6.subject) :=
  ⟨recorded_iff check_9fa9361329b2_6 e, outcome_independent check_9fa9361329b2_6 e f⟩
example : tests check_9fa9361329b2_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
