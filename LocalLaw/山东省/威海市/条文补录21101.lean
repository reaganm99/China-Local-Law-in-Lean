import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第三十三条（节选）　以打造创新型国际海洋强市为目标，以建设全域国际海洋科技城为载体，建立国际化海洋科技创新体系和现代海洋经济体系。
地方治理明确措施的记录
-/
def check_7ab13944d29f_33 : Rule :=
  ⟨"以打造创新型国际海洋强市为目标，以建设全域国际海洋科技城为载体，", ["建立"], "国际化海洋科技创新体系和现代海洋经济体系"⟩
theorem rule_7ab13944d29f_33 (e : Evidence) (f : String → Fact) :
    ((review check_7ab13944d29f_33 e).1 = .recorded ↔
      check_7ab13944d29f_33.verbs ≠ [] ∧ e.scope check_7ab13944d29f_33.context = .yes ∧
      e.sameSubject check_7ab13944d29f_33.subject = .yes ∧
      ∀ v ∈ check_7ab13944d29f_33.verbs, e.measure v check_7ab13944d29f_33.subject = .yes) ∧
    review check_7ab13944d29f_33 {e with outcome := f} = ((review check_7ab13944d29f_33 e).1, f check_7ab13944d29f_33.subject) :=
  ⟨recorded_iff check_7ab13944d29f_33 e, outcome_independent check_7ab13944d29f_33 e f⟩
example : tests check_7ab13944d29f_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第三十七条（节选）　加强与国外通航口岸的联系，创新合作机制，优化口岸服务环境，为货物通关、人员往来等提供便利化服务。
地方治理明确措施的记录
-/
def check_7ab13944d29f_37 : Rule :=
  ⟨"加强与国外通航口岸的联系，创新合作机制，", ["优化"], "口岸服务环境"⟩
theorem rule_7ab13944d29f_37 (e : Evidence) (f : String → Fact) :
    ((review check_7ab13944d29f_37 e).1 = .recorded ↔
      check_7ab13944d29f_37.verbs ≠ [] ∧ e.scope check_7ab13944d29f_37.context = .yes ∧
      e.sameSubject check_7ab13944d29f_37.subject = .yes ∧
      ∀ v ∈ check_7ab13944d29f_37.verbs, e.measure v check_7ab13944d29f_37.subject = .yes) ∧
    review check_7ab13944d29f_37 {e with outcome := f} = ((review check_7ab13944d29f_37 e).1, f check_7ab13944d29f_37.subject) :=
  ⟨recorded_iff check_7ab13944d29f_37 e, outcome_independent check_7ab13944d29f_37 e f⟩
example : tests check_7ab13944d29f_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
