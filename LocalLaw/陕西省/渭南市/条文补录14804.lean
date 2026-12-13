import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三十七条（节选）　鼓励和引导公民、法人和其他组织采取文明低碳方式举办婚庆、庆典和祭祀等活动。
两项措施逐项核对
-/
def check_baec4ad0fda2_37 : Rule :=
  ⟨"", ["鼓励", "引导"], "公民、法人和其他组织采取文明低碳方式举办婚庆、庆典和祭祀等活动"⟩
theorem rule_baec4ad0fda2_37 (e : Evidence) (f : String → Fact) :
    ((review check_baec4ad0fda2_37 e).1 = .recorded ↔
      check_baec4ad0fda2_37.verbs ≠ [] ∧ e.scope check_baec4ad0fda2_37.context = .yes ∧
      e.sameSubject check_baec4ad0fda2_37.subject = .yes ∧
      ∀ v ∈ check_baec4ad0fda2_37.verbs, e.measure v check_baec4ad0fda2_37.subject = .yes) ∧
    review check_baec4ad0fda2_37 {e with outcome := f} = ((review check_baec4ad0fda2_37 e).1, f check_baec4ad0fda2_37.subject) :=
  ⟨recorded_iff check_baec4ad0fda2_37 e, outcome_independent check_baec4ad0fda2_37 e f⟩
example : tests check_baec4ad0fda2_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
