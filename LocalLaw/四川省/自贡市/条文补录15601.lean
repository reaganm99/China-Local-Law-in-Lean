import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第二十五条（节选）　建立健全恐龙地质遗迹保护利用人才培养、使用、评价和激励机制，加强科学研究、保护修复、展览展示、科技创新、文化创意等专业人才的培养和引进。
地方行动与政策成效分开记录
-/
def check_270f8c71081a_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "恐龙地质遗迹保护利用人才培养、使用、评价和激励机制，加强科学研究、保护修复、展览展示、科技创新、文化创意等专业人才的培养和引进"⟩
theorem rule_270f8c71081a_25 (e : Evidence) (f : String → Fact) :
    ((review check_270f8c71081a_25 e).1 = .recorded ↔
      check_270f8c71081a_25.verbs ≠ [] ∧ e.scope check_270f8c71081a_25.context = .yes ∧
      e.sameSubject check_270f8c71081a_25.subject = .yes ∧
      ∀ v ∈ check_270f8c71081a_25.verbs, e.measure v check_270f8c71081a_25.subject = .yes) ∧
    review check_270f8c71081a_25 {e with outcome := f} = ((review check_270f8c71081a_25 e).1, f check_270f8c71081a_25.subject) :=
  ⟨recorded_iff check_270f8c71081a_25 e, outcome_independent check_270f8c71081a_25 e f⟩
example : tests check_270f8c71081a_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
