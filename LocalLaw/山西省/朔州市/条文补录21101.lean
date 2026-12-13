import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_75b84e53d7f9_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_75b84e53d7f9_3 (e : Evidence) (f : String → Fact) :
    ((review check_75b84e53d7f9_3 e).1 = .recorded ↔
      check_75b84e53d7f9_3.verbs ≠ [] ∧ e.scope check_75b84e53d7f9_3.context = .yes ∧
      e.sameSubject check_75b84e53d7f9_3.subject = .yes ∧
      ∀ v ∈ check_75b84e53d7f9_3.verbs, e.measure v check_75b84e53d7f9_3.subject = .yes) ∧
    review check_75b84e53d7f9_3 {e with outcome := f} = ((review check_75b84e53d7f9_3 e).1, f check_75b84e53d7f9_3.subject) :=
  ⟨recorded_iff check_75b84e53d7f9_3 e, outcome_independent check_75b84e53d7f9_3 e f⟩
example : tests check_75b84e53d7f9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
