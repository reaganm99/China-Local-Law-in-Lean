import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第十四条（节选）　县（区）人民政府应当采取有效措施促进砂石市场公平竞争，防止形成价格垄断。
工作措施与目标分列核对
-/
def check_4f12ed2a15e7_14 : Rule :=
  ⟨"县（区）人民政府应当", ["采取"], "有效措施促进砂石市场公平竞争，防止形成价格垄断"⟩
theorem rule_4f12ed2a15e7_14 (e : Evidence) (f : String → Fact) :
    ((review check_4f12ed2a15e7_14 e).1 = .recorded ↔
      check_4f12ed2a15e7_14.verbs ≠ [] ∧ e.scope check_4f12ed2a15e7_14.context = .yes ∧
      e.sameSubject check_4f12ed2a15e7_14.subject = .yes ∧
      ∀ v ∈ check_4f12ed2a15e7_14.verbs, e.measure v check_4f12ed2a15e7_14.subject = .yes) ∧
    review check_4f12ed2a15e7_14 {e with outcome := f} = ((review check_4f12ed2a15e7_14 e).1, f check_4f12ed2a15e7_14.subject) :=
  ⟨recorded_iff check_4f12ed2a15e7_14 e, outcome_independent check_4f12ed2a15e7_14 e f⟩
example : tests check_4f12ed2a15e7_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
