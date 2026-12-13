import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_bc010170df86_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_bc010170df86_3 (e : Evidence) (f : String → Fact) :
    ((review check_bc010170df86_3 e).1 = .recorded ↔
      check_bc010170df86_3.verbs ≠ [] ∧ e.scope check_bc010170df86_3.context = .yes ∧
      e.sameSubject check_bc010170df86_3.subject = .yes ∧
      ∀ v ∈ check_bc010170df86_3.verbs, e.measure v check_bc010170df86_3.subject = .yes) ∧
    review check_bc010170df86_3 {e with outcome := f} = ((review check_bc010170df86_3 e).1, f check_bc010170df86_3.subject) :=
  ⟨recorded_iff check_bc010170df86_3 e, outcome_independent check_bc010170df86_3 e f⟩
example : tests check_bc010170df86_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
