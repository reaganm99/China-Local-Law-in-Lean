import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第十六条（节选）　鼓励黄梅戏对外交流，支持黄梅戏院团开展国内外巡演、展演。
工作措施与目标分列核对
-/
def check_73100aae5da5_16 : Rule :=
  ⟨"", ["鼓励"], "黄梅戏对外交流，支持黄梅戏院团开展国内外巡演、展演"⟩
theorem rule_73100aae5da5_16 (e : Evidence) (f : String → Fact) :
    ((review check_73100aae5da5_16 e).1 = .recorded ↔
      check_73100aae5da5_16.verbs ≠ [] ∧ e.scope check_73100aae5da5_16.context = .yes ∧
      e.sameSubject check_73100aae5da5_16.subject = .yes ∧
      ∀ v ∈ check_73100aae5da5_16.verbs, e.measure v check_73100aae5da5_16.subject = .yes) ∧
    review check_73100aae5da5_16 {e with outcome := f} = ((review check_73100aae5da5_16 e).1, f check_73100aae5da5_16.subject) :=
  ⟨recorded_iff check_73100aae5da5_16 e, outcome_independent check_73100aae5da5_16 e f⟩
example : tests check_73100aae5da5_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
