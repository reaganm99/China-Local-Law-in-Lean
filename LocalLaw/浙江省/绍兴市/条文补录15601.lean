import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十五条（节选）　本市实施“名士之乡”英才计划，围绕现代纺织、绿色化工、集成电路、生物医药、高端智能装备、新材料、新能源等重点产业，引进高层次人才和领军型团队，培养自然科学、工程技术、社会事业等重点领域高层次人才。
地方行动与政策成效分开记录
-/
def check_cfb2d66d102a_15 : Rule :=
  ⟨"本市", ["实施"], "“名士之乡”英才计划，围绕现代纺织、绿色化工、集成电路、生物医药、高端智能装备、新材料、新能源等重点产业，引进高层次人才和领军型团队，培养自然科学、工程技术、社会事业等重点领域高层次人才"⟩
theorem rule_cfb2d66d102a_15 (e : Evidence) (f : String → Fact) :
    ((review check_cfb2d66d102a_15 e).1 = .recorded ↔
      check_cfb2d66d102a_15.verbs ≠ [] ∧ e.scope check_cfb2d66d102a_15.context = .yes ∧
      e.sameSubject check_cfb2d66d102a_15.subject = .yes ∧
      ∀ v ∈ check_cfb2d66d102a_15.verbs, e.measure v check_cfb2d66d102a_15.subject = .yes) ∧
    review check_cfb2d66d102a_15 {e with outcome := f} = ((review check_cfb2d66d102a_15 e).1, f check_cfb2d66d102a_15.subject) :=
  ⟨recorded_iff check_cfb2d66d102a_15 e, outcome_independent check_cfb2d66d102a_15 e f⟩
example : tests check_cfb2d66d102a_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
