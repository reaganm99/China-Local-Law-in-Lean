import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十条（节选）　各级人民政府要加强对社会治安综合治理工作的领导。
地方措施的行为与目标分别核实
-/
def check_1563c21dc89d_10 : Rule :=
  ⟨"各级人民政府要", ["加强"], "对社会治安综合治理工作的领导"⟩
theorem rule_1563c21dc89d_10 (e : Evidence) (f : String → Fact) :
    ((review check_1563c21dc89d_10 e).1 = .recorded ↔
      check_1563c21dc89d_10.verbs ≠ [] ∧ e.scope check_1563c21dc89d_10.context = .yes ∧
      e.sameSubject check_1563c21dc89d_10.subject = .yes ∧
      ∀ v ∈ check_1563c21dc89d_10.verbs, e.measure v check_1563c21dc89d_10.subject = .yes) ∧
    review check_1563c21dc89d_10 {e with outcome := f} = ((review check_1563c21dc89d_10 e).1, f check_1563c21dc89d_10.subject) :=
  ⟨recorded_iff check_1563c21dc89d_10 e, outcome_independent check_1563c21dc89d_10 e f⟩
example : tests check_1563c21dc89d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
