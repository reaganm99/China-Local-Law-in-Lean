import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第三十一条（节选）　鼓励建筑垃圾排放和需求主体通过信息平台调剂利用建筑垃圾。
工作措施与目标分列核对
-/
def check_3024b1473153_31 : Rule :=
  ⟨"", ["鼓励"], "建筑垃圾排放和需求主体通过信息平台调剂利用建筑垃圾"⟩
theorem rule_3024b1473153_31 (e : Evidence) (f : String → Fact) :
    ((review check_3024b1473153_31 e).1 = .recorded ↔
      check_3024b1473153_31.verbs ≠ [] ∧ e.scope check_3024b1473153_31.context = .yes ∧
      e.sameSubject check_3024b1473153_31.subject = .yes ∧
      ∀ v ∈ check_3024b1473153_31.verbs, e.measure v check_3024b1473153_31.subject = .yes) ∧
    review check_3024b1473153_31 {e with outcome := f} = ((review check_3024b1473153_31 e).1, f check_3024b1473153_31.subject) :=
  ⟨recorded_iff check_3024b1473153_31 e, outcome_independent check_3024b1473153_31 e f⟩
example : tests check_3024b1473153_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
