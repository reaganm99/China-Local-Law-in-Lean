import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第五条（节选）　市住房和城乡建设行政主管部门（以下称市物业主管部门）负责本市行政区域内物业管理活动的指导和监督管理，制定全市物业管理活动的相关政策和制度。
地方治理明确措施的记录
-/
def check_40bd46e35bce_5 : Rule :=
  ⟨"市住房和城乡建设行政主管部门（以下称市物业主管部门）负责本市行政区域内物业管理活动的指导和监督管理，", ["制定"], "全市物业管理活动的相关政策和制度"⟩
theorem rule_40bd46e35bce_5 (e : Evidence) (f : String → Fact) :
    ((review check_40bd46e35bce_5 e).1 = .recorded ↔
      check_40bd46e35bce_5.verbs ≠ [] ∧ e.scope check_40bd46e35bce_5.context = .yes ∧
      e.sameSubject check_40bd46e35bce_5.subject = .yes ∧
      ∀ v ∈ check_40bd46e35bce_5.verbs, e.measure v check_40bd46e35bce_5.subject = .yes) ∧
    review check_40bd46e35bce_5 {e with outcome := f} = ((review check_40bd46e35bce_5 e).1, f check_40bd46e35bce_5.subject) :=
  ⟨recorded_iff check_40bd46e35bce_5 e, outcome_independent check_40bd46e35bce_5 e f⟩
example : tests check_40bd46e35bce_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
