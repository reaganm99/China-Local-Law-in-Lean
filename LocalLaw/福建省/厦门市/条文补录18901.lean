import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三条（节选）　代表建议、批评和意见工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，践行全过程人民民主，坚持民有所呼、我有所应，坚持内容高质量、办理高质量，着力推动解决人民群众最关心、最直接、最现实的利益问题。
专门事项的工作原则与地方行动
-/
def check_f8b6c7fc22d6_3 : Rule :=
  ⟨"代表建议、批评和意见工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，践行全过程人民民主，坚持民有所呼、我有所应，坚持内容高质量、办理高质量，着力推动解决人民群众最关心、最直接、最现实的利益问题"⟩
theorem rule_f8b6c7fc22d6_3 (e : Evidence) (f : String → Fact) :
    ((review check_f8b6c7fc22d6_3 e).1 = .recorded ↔
      check_f8b6c7fc22d6_3.verbs ≠ [] ∧ e.scope check_f8b6c7fc22d6_3.context = .yes ∧
      e.sameSubject check_f8b6c7fc22d6_3.subject = .yes ∧
      ∀ v ∈ check_f8b6c7fc22d6_3.verbs, e.measure v check_f8b6c7fc22d6_3.subject = .yes) ∧
    review check_f8b6c7fc22d6_3 {e with outcome := f} = ((review check_f8b6c7fc22d6_3 e).1, f check_f8b6c7fc22d6_3.subject) :=
  ⟨recorded_iff check_f8b6c7fc22d6_3 e, outcome_independent check_f8b6c7fc22d6_3 e f⟩
example : tests check_f8b6c7fc22d6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
