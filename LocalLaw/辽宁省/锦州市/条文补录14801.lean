import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第十条（节选）　本市实行电动自行车实名登记上牌制度。
工作措施与目标分列核对
-/
def check_ffa451c7b02c_10 : Rule :=
  ⟨"本市", ["实行"], "电动自行车实名登记上牌制度"⟩
theorem rule_ffa451c7b02c_10 (e : Evidence) (f : String → Fact) :
    ((review check_ffa451c7b02c_10 e).1 = .recorded ↔
      check_ffa451c7b02c_10.verbs ≠ [] ∧ e.scope check_ffa451c7b02c_10.context = .yes ∧
      e.sameSubject check_ffa451c7b02c_10.subject = .yes ∧
      ∀ v ∈ check_ffa451c7b02c_10.verbs, e.measure v check_ffa451c7b02c_10.subject = .yes) ∧
    review check_ffa451c7b02c_10 {e with outcome := f} = ((review check_ffa451c7b02c_10 e).1, f check_ffa451c7b02c_10.subject) :=
  ⟨recorded_iff check_ffa451c7b02c_10 e, outcome_independent check_ffa451c7b02c_10 e f⟩
example : tests check_ffa451c7b02c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
