import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第十七条（节选）　建设文明家庭，弘扬家庭美德，传承优良家风。
地方治理明确措施的记录
-/
def check_de46115e1705_17 : Rule :=
  ⟨"建设文明家庭，", ["弘扬"], "家庭美德"⟩
theorem rule_de46115e1705_17 (e : Evidence) (f : String → Fact) :
    ((review check_de46115e1705_17 e).1 = .recorded ↔
      check_de46115e1705_17.verbs ≠ [] ∧ e.scope check_de46115e1705_17.context = .yes ∧
      e.sameSubject check_de46115e1705_17.subject = .yes ∧
      ∀ v ∈ check_de46115e1705_17.verbs, e.measure v check_de46115e1705_17.subject = .yes) ∧
    review check_de46115e1705_17 {e with outcome := f} = ((review check_de46115e1705_17 e).1, f check_de46115e1705_17.subject) :=
  ⟨recorded_iff check_de46115e1705_17 e, outcome_independent check_de46115e1705_17 e f⟩
example : tests check_de46115e1705_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第十八条（节选）　建设文明社区，发展社区服务，维护社区秩序，培育积极向上的社区文化。
地方治理明确措施的记录
-/
def check_de46115e1705_18 : Rule :=
  ⟨"建设文明社区，", ["发展"], "社区服务"⟩
theorem rule_de46115e1705_18 (e : Evidence) (f : String → Fact) :
    ((review check_de46115e1705_18 e).1 = .recorded ↔
      check_de46115e1705_18.verbs ≠ [] ∧ e.scope check_de46115e1705_18.context = .yes ∧
      e.sameSubject check_de46115e1705_18.subject = .yes ∧
      ∀ v ∈ check_de46115e1705_18.verbs, e.measure v check_de46115e1705_18.subject = .yes) ∧
    review check_de46115e1705_18 {e with outcome := f} = ((review check_de46115e1705_18 e).1, f check_de46115e1705_18.subject) :=
  ⟨recorded_iff check_de46115e1705_18 e, outcome_independent check_de46115e1705_18 e f⟩
example : tests check_de46115e1705_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
