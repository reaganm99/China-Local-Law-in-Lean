import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第六条（节选）　市、县（市、区）、乡镇、街道办事处建立河湖长制，分级分段组织领导本行政区域内资江流域的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
工作措施与目标分列核对
-/
def check_35b2af2797c6_6 : Rule :=
  ⟨"市、县（市、区）、乡镇、街道办事处", ["建立"], "河湖长制，分级分段组织领导本行政区域内资江流域的水资源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_35b2af2797c6_6 (e : Evidence) (f : String → Fact) :
    ((review check_35b2af2797c6_6 e).1 = .recorded ↔
      check_35b2af2797c6_6.verbs ≠ [] ∧ e.scope check_35b2af2797c6_6.context = .yes ∧
      e.sameSubject check_35b2af2797c6_6.subject = .yes ∧
      ∀ v ∈ check_35b2af2797c6_6.verbs, e.measure v check_35b2af2797c6_6.subject = .yes) ∧
    review check_35b2af2797c6_6 {e with outcome := f} = ((review check_35b2af2797c6_6 e).1, f check_35b2af2797c6_6.subject) :=
  ⟨recorded_iff check_35b2af2797c6_6 e, outcome_independent check_35b2af2797c6_6 e f⟩
example : tests check_35b2af2797c6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
