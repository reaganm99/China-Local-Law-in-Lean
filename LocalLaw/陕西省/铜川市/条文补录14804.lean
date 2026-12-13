import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第三十二条（节选）　鼓励住宅小区配套建设电动自行车车棚以及充电设施。
工作措施与目标分列核对
-/
def check_f20c5e627f87_32 : Rule :=
  ⟨"", ["鼓励"], "住宅小区配套建设电动自行车车棚以及充电设施"⟩
theorem rule_f20c5e627f87_32 (e : Evidence) (f : String → Fact) :
    ((review check_f20c5e627f87_32 e).1 = .recorded ↔
      check_f20c5e627f87_32.verbs ≠ [] ∧ e.scope check_f20c5e627f87_32.context = .yes ∧
      e.sameSubject check_f20c5e627f87_32.subject = .yes ∧
      ∀ v ∈ check_f20c5e627f87_32.verbs, e.measure v check_f20c5e627f87_32.subject = .yes) ∧
    review check_f20c5e627f87_32 {e with outcome := f} = ((review check_f20c5e627f87_32 e).1, f check_f20c5e627f87_32.subject) :=
  ⟨recorded_iff check_f20c5e627f87_32 e, outcome_independent check_f20c5e627f87_32 e f⟩
example : tests check_f20c5e627f87_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
