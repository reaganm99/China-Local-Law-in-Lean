import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第八条（节选）　倡导绿色出行、低碳生活，鼓励市民选择公共交通、非机动车出行，缓解机动车停车供需矛盾。
工作措施与目标分列核对
-/
def check_81c89f070323_8 : Rule :=
  ⟨"", ["倡导"], "绿色出行、低碳生活，鼓励市民选择公共交通、非机动车出行，缓解机动车停车供需矛盾"⟩
theorem rule_81c89f070323_8 (e : Evidence) (f : String → Fact) :
    ((review check_81c89f070323_8 e).1 = .recorded ↔
      check_81c89f070323_8.verbs ≠ [] ∧ e.scope check_81c89f070323_8.context = .yes ∧
      e.sameSubject check_81c89f070323_8.subject = .yes ∧
      ∀ v ∈ check_81c89f070323_8.verbs, e.measure v check_81c89f070323_8.subject = .yes) ∧
    review check_81c89f070323_8 {e with outcome := f} = ((review check_81c89f070323_8 e).1, f check_81c89f070323_8.subject) :=
  ⟨recorded_iff check_81c89f070323_8 e, outcome_independent check_81c89f070323_8 e f⟩
example : tests check_81c89f070323_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
