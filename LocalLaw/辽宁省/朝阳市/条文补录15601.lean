import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第十八条（节选）　建立房地产开发企业守信激励、失信惩戒制度。
地方行动与政策成效分开记录
-/
def check_40da93d32d88_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "房地产开发企业守信激励、失信惩戒制度"⟩
theorem rule_40da93d32d88_18 (e : Evidence) (f : String → Fact) :
    ((review check_40da93d32d88_18 e).1 = .recorded ↔
      check_40da93d32d88_18.verbs ≠ [] ∧ e.scope check_40da93d32d88_18.context = .yes ∧
      e.sameSubject check_40da93d32d88_18.subject = .yes ∧
      ∀ v ∈ check_40da93d32d88_18.verbs, e.measure v check_40da93d32d88_18.subject = .yes) ∧
    review check_40da93d32d88_18 {e with outcome := f} = ((review check_40da93d32d88_18 e).1, f check_40da93d32d88_18.subject) :=
  ⟨recorded_iff check_40da93d32d88_18 e, outcome_independent check_40da93d32d88_18 e f⟩
example : tests check_40da93d32d88_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
