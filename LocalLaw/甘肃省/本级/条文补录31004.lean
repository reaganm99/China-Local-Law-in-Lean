import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第八条（节选）　实行封山育林，退耕还林，扩大林草植被，涵养水源，加强水土流失的综合治理。
地方治理明确措施的记录
-/
def check_1f2c3ed51a00_8 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["实行"], "封山育林"⟩
theorem rule_1f2c3ed51a00_8 (e : Evidence) (f : String → Fact) :
    ((review check_1f2c3ed51a00_8 e).1 = .recorded ↔
      check_1f2c3ed51a00_8.verbs ≠ [] ∧ e.scope check_1f2c3ed51a00_8.context = .yes ∧
      e.sameSubject check_1f2c3ed51a00_8.subject = .yes ∧
      ∀ v ∈ check_1f2c3ed51a00_8.verbs, e.measure v check_1f2c3ed51a00_8.subject = .yes) ∧
    review check_1f2c3ed51a00_8 {e with outcome := f} = ((review check_1f2c3ed51a00_8 e).1, f check_1f2c3ed51a00_8.subject) :=
  ⟨recorded_iff check_1f2c3ed51a00_8 e, outcome_independent check_1f2c3ed51a00_8 e f⟩
example : tests check_1f2c3ed51a00_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
