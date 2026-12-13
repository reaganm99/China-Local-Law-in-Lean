import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第七条（节选）　倡导绿色出行、低碳生活，鼓励市民选择公共交通、非机动车出行，缓解机动车停车供需矛盾。
工作措施与目标分列核对
-/
def check_6354d1eb0403_7 : Rule :=
  ⟨"", ["倡导"], "绿色出行、低碳生活，鼓励市民选择公共交通、非机动车出行，缓解机动车停车供需矛盾"⟩
theorem rule_6354d1eb0403_7 (e : Evidence) (f : String → Fact) :
    ((review check_6354d1eb0403_7 e).1 = .recorded ↔
      check_6354d1eb0403_7.verbs ≠ [] ∧ e.scope check_6354d1eb0403_7.context = .yes ∧
      e.sameSubject check_6354d1eb0403_7.subject = .yes ∧
      ∀ v ∈ check_6354d1eb0403_7.verbs, e.measure v check_6354d1eb0403_7.subject = .yes) ∧
    review check_6354d1eb0403_7 {e with outcome := f} = ((review check_6354d1eb0403_7 e).1, f check_6354d1eb0403_7.subject) :=
  ⟨recorded_iff check_6354d1eb0403_7 e, outcome_independent check_6354d1eb0403_7 e f⟩
example : tests check_6354d1eb0403_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
