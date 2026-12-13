import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第二十二条（节选）　新闻出版、广播电视、教育、文化等部门应支持科协开展科学技术宣传普及活动，对科学技术普及性的出版物给予扶持。
地方措施的行为与目标分别核实
-/
def check_07071f8c04c6_22 : Rule :=
  ⟨"新闻出版、广播电视、教育、文化等部门应", ["支持"], "科协开展科学技术宣传普及活动，对科学技术普及性的出版物给予扶持"⟩
theorem rule_07071f8c04c6_22 (e : Evidence) (f : String → Fact) :
    ((review check_07071f8c04c6_22 e).1 = .recorded ↔
      check_07071f8c04c6_22.verbs ≠ [] ∧ e.scope check_07071f8c04c6_22.context = .yes ∧
      e.sameSubject check_07071f8c04c6_22.subject = .yes ∧
      ∀ v ∈ check_07071f8c04c6_22.verbs, e.measure v check_07071f8c04c6_22.subject = .yes) ∧
    review check_07071f8c04c6_22 {e with outcome := f} = ((review check_07071f8c04c6_22 e).1, f check_07071f8c04c6_22.subject) :=
  ⟨recorded_iff check_07071f8c04c6_22 e, outcome_independent check_07071f8c04c6_22 e f⟩
example : tests check_07071f8c04c6_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
