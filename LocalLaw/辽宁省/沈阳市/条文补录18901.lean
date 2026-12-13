import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十一条（节选）　普惠性民办幼儿园按照政府指导价收费。
专门事项的工作原则与地方行动
-/
def check_7cc8d1f1f843_31 : Rule :=
  ⟨"普惠性民办幼儿园按照政府", ["指导"], "价收费"⟩
theorem rule_7cc8d1f1f843_31 (e : Evidence) (f : String → Fact) :
    ((review check_7cc8d1f1f843_31 e).1 = .recorded ↔
      check_7cc8d1f1f843_31.verbs ≠ [] ∧ e.scope check_7cc8d1f1f843_31.context = .yes ∧
      e.sameSubject check_7cc8d1f1f843_31.subject = .yes ∧
      ∀ v ∈ check_7cc8d1f1f843_31.verbs, e.measure v check_7cc8d1f1f843_31.subject = .yes) ∧
    review check_7cc8d1f1f843_31 {e with outcome := f} = ((review check_7cc8d1f1f843_31 e).1, f check_7cc8d1f1f843_31.subject) :=
  ⟨recorded_iff check_7cc8d1f1f843_31 e, outcome_independent check_7cc8d1f1f843_31 e f⟩
example : tests check_7cc8d1f1f843_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
