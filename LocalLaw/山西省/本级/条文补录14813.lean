import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第十二条（节选）　鼓励道路客运与旅游融合发展，支持开通旅游景区、旅游度假区之间的道路客运线路，拓展客运站旅游集散功能。
工作措施与目标分列核对
-/
def check_299b4f41a4cb_12 : Rule :=
  ⟨"", ["鼓励"], "道路客运与旅游融合发展，支持开通旅游景区、旅游度假区之间的道路客运线路，拓展客运站旅游集散功能"⟩
theorem rule_299b4f41a4cb_12 (e : Evidence) (f : String → Fact) :
    ((review check_299b4f41a4cb_12 e).1 = .recorded ↔
      check_299b4f41a4cb_12.verbs ≠ [] ∧ e.scope check_299b4f41a4cb_12.context = .yes ∧
      e.sameSubject check_299b4f41a4cb_12.subject = .yes ∧
      ∀ v ∈ check_299b4f41a4cb_12.verbs, e.measure v check_299b4f41a4cb_12.subject = .yes) ∧
    review check_299b4f41a4cb_12 {e with outcome := f} = ((review check_299b4f41a4cb_12 e).1, f check_299b4f41a4cb_12.subject) :=
  ⟨recorded_iff check_299b4f41a4cb_12 e, outcome_independent check_299b4f41a4cb_12 e f⟩
example : tests check_299b4f41a4cb_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
