import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二条（节选）　本市实行城市化管理区域停车场的规划、建设和管理，适用本条例。
工作措施与目标分列核对
-/
def check_878f8b2750ab_2 : Rule :=
  ⟨"本市", ["实行"], "城市化管理区域停车场的规划、建设和管理，适用本条例"⟩
theorem rule_878f8b2750ab_2 (e : Evidence) (f : String → Fact) :
    ((review check_878f8b2750ab_2 e).1 = .recorded ↔
      check_878f8b2750ab_2.verbs ≠ [] ∧ e.scope check_878f8b2750ab_2.context = .yes ∧
      e.sameSubject check_878f8b2750ab_2.subject = .yes ∧
      ∀ v ∈ check_878f8b2750ab_2.verbs, e.measure v check_878f8b2750ab_2.subject = .yes) ∧
    review check_878f8b2750ab_2 {e with outcome := f} = ((review check_878f8b2750ab_2 e).1, f check_878f8b2750ab_2.subject) :=
  ⟨recorded_iff check_878f8b2750ab_2 e, outcome_independent check_878f8b2750ab_2 e f⟩
example : tests check_878f8b2750ab_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
