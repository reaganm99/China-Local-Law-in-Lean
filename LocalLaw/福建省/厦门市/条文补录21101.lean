import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十四条（节选）　加强与金门地区的海上搜救交流与合作，畅通信息通报渠道，建立厦金海上搜救协同合作机制。
地方治理明确措施的记录
-/
def check_476dde04e2fc_44 : Rule :=
  ⟨"加强与金门地区的海上搜救交流与合作，畅通信息通报渠道，", ["建立"], "厦金海上搜救协同合作机制"⟩
theorem rule_476dde04e2fc_44 (e : Evidence) (f : String → Fact) :
    ((review check_476dde04e2fc_44 e).1 = .recorded ↔
      check_476dde04e2fc_44.verbs ≠ [] ∧ e.scope check_476dde04e2fc_44.context = .yes ∧
      e.sameSubject check_476dde04e2fc_44.subject = .yes ∧
      ∀ v ∈ check_476dde04e2fc_44.verbs, e.measure v check_476dde04e2fc_44.subject = .yes) ∧
    review check_476dde04e2fc_44 {e with outcome := f} = ((review check_476dde04e2fc_44 e).1, f check_476dde04e2fc_44.subject) :=
  ⟨recorded_iff check_476dde04e2fc_44 e, outcome_independent check_476dde04e2fc_44 e f⟩
example : tests check_476dde04e2fc_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
