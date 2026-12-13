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
第十七条（节选）　支持渔业生产者应用绿色发展技术，预防和减少水产养殖对水环境的污染。
地方行动与政策成效分开记录
-/
def check_7444f6a4f3d9_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "渔业生产者应用绿色发展技术，预防和减少水产养殖对水环境的污染"⟩
theorem rule_7444f6a4f3d9_17 (e : Evidence) (f : String → Fact) :
    ((review check_7444f6a4f3d9_17 e).1 = .recorded ↔
      check_7444f6a4f3d9_17.verbs ≠ [] ∧ e.scope check_7444f6a4f3d9_17.context = .yes ∧
      e.sameSubject check_7444f6a4f3d9_17.subject = .yes ∧
      ∀ v ∈ check_7444f6a4f3d9_17.verbs, e.measure v check_7444f6a4f3d9_17.subject = .yes) ∧
    review check_7444f6a4f3d9_17 {e with outcome := f} = ((review check_7444f6a4f3d9_17 e).1, f check_7444f6a4f3d9_17.subject) :=
  ⟨recorded_iff check_7444f6a4f3d9_17 e, outcome_independent check_7444f6a4f3d9_17 e f⟩
example : tests check_7444f6a4f3d9_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
