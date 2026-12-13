import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第十二条（节选）　本市实行市场主体住所（经营场所）登记申报承诺制、一址多照、一照多址登记，简化市场主体住所登记条件。
工作措施与目标分列核对
-/
def check_6712f5221ae7_12 : Rule :=
  ⟨"本市", ["实行"], "市场主体住所（经营场所）登记申报承诺制、一址多照、一照多址登记，简化市场主体住所登记条件"⟩
theorem rule_6712f5221ae7_12 (e : Evidence) (f : String → Fact) :
    ((review check_6712f5221ae7_12 e).1 = .recorded ↔
      check_6712f5221ae7_12.verbs ≠ [] ∧ e.scope check_6712f5221ae7_12.context = .yes ∧
      e.sameSubject check_6712f5221ae7_12.subject = .yes ∧
      ∀ v ∈ check_6712f5221ae7_12.verbs, e.measure v check_6712f5221ae7_12.subject = .yes) ∧
    review check_6712f5221ae7_12 {e with outcome := f} = ((review check_6712f5221ae7_12 e).1, f check_6712f5221ae7_12.subject) :=
  ⟨recorded_iff check_6712f5221ae7_12 e, outcome_independent check_6712f5221ae7_12 e f⟩
example : tests check_6712f5221ae7_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
