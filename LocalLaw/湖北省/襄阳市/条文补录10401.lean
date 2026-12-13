import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第五条（节选）　市人民政府统筹协调全市农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，明确县级财政经费保障标准，确定治理目标，完善协调、考核、督办和激励机制。
工作措施与目标分列核对
-/
def check_3b262f58a21a_5 : Rule :=
  ⟨"市人民政府", ["统筹"], "协调全市农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，明确县级财政经费保障标准，确定治理目标，完善协调、考核、督办和激励机制"⟩
theorem rule_3b262f58a21a_5 (e : Evidence) (f : String → Fact) :
    ((review check_3b262f58a21a_5 e).1 = .recorded ↔
      check_3b262f58a21a_5.verbs ≠ [] ∧ e.scope check_3b262f58a21a_5.context = .yes ∧
      e.sameSubject check_3b262f58a21a_5.subject = .yes ∧
      ∀ v ∈ check_3b262f58a21a_5.verbs, e.measure v check_3b262f58a21a_5.subject = .yes) ∧
    review check_3b262f58a21a_5 {e with outcome := f} = ((review check_3b262f58a21a_5 e).1, f check_3b262f58a21a_5.subject) :=
  ⟨recorded_iff check_3b262f58a21a_5 e, outcome_independent check_3b262f58a21a_5 e f⟩
example : tests check_3b262f58a21a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
