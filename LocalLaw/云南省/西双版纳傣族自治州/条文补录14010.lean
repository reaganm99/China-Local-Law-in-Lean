import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第十八条（节选）　鼓励边境村寨依法与相邻国家村寨开展边境村寨清洁合作，推动边境乡村清洁工作。
工作措施与目标分列核对
-/
def check_7444f6a4f3d9_18 : Rule :=
  ⟨"", ["鼓励"], "边境村寨依法与相邻国家村寨开展边境村寨清洁合作，推动边境乡村清洁工作"⟩
theorem rule_7444f6a4f3d9_18 (e : Evidence) (f : String → Fact) :
    ((review check_7444f6a4f3d9_18 e).1 = .recorded ↔
      check_7444f6a4f3d9_18.verbs ≠ [] ∧ e.scope check_7444f6a4f3d9_18.context = .yes ∧
      e.sameSubject check_7444f6a4f3d9_18.subject = .yes ∧
      ∀ v ∈ check_7444f6a4f3d9_18.verbs, e.measure v check_7444f6a4f3d9_18.subject = .yes) ∧
    review check_7444f6a4f3d9_18 {e with outcome := f} = ((review check_7444f6a4f3d9_18 e).1, f check_7444f6a4f3d9_18.subject) :=
  ⟨recorded_iff check_7444f6a4f3d9_18 e, outcome_independent check_7444f6a4f3d9_18 e f⟩
example : tests check_7444f6a4f3d9_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
