import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十九条（节选）　各级人民政府要扶持散居少数民族人口较多的地方创办文化、体育设施，组织、帮助散居少数民族开展具有民族特点的健康的文化、艺术和体育活动。
地方措施的行为与目标分别核实
-/
def check_3a2385d78f22_29 : Rule :=
  ⟨"各级人民政府要", ["扶持"], "散居少数民族人口较多的地方创办文化、体育设施，组织、帮助散居少数民族开展具有民族特点的健康的文化、艺术和体育活动"⟩
theorem rule_3a2385d78f22_29 (e : Evidence) (f : String → Fact) :
    ((review check_3a2385d78f22_29 e).1 = .recorded ↔
      check_3a2385d78f22_29.verbs ≠ [] ∧ e.scope check_3a2385d78f22_29.context = .yes ∧
      e.sameSubject check_3a2385d78f22_29.subject = .yes ∧
      ∀ v ∈ check_3a2385d78f22_29.verbs, e.measure v check_3a2385d78f22_29.subject = .yes) ∧
    review check_3a2385d78f22_29 {e with outcome := f} = ((review check_3a2385d78f22_29 e).1, f check_3a2385d78f22_29.subject) :=
  ⟨recorded_iff check_3a2385d78f22_29 e, outcome_independent check_3a2385d78f22_29 e f⟩
example : tests check_3a2385d78f22_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
