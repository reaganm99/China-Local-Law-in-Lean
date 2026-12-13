import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第十二条（节选）　组织对河长制工作监督考核和激励问责制度执行情况进行监督指导；
专门事项的工作原则与地方行动
-/
def check_4aee7ae41467_12 : Rule :=
  ⟨"组织对河长制工作", ["监督"], "考核和激励问责制度执行情况进行监督指导"⟩
theorem rule_4aee7ae41467_12 (e : Evidence) (f : String → Fact) :
    ((review check_4aee7ae41467_12 e).1 = .recorded ↔
      check_4aee7ae41467_12.verbs ≠ [] ∧ e.scope check_4aee7ae41467_12.context = .yes ∧
      e.sameSubject check_4aee7ae41467_12.subject = .yes ∧
      ∀ v ∈ check_4aee7ae41467_12.verbs, e.measure v check_4aee7ae41467_12.subject = .yes) ∧
    review check_4aee7ae41467_12 {e with outcome := f} = ((review check_4aee7ae41467_12 e).1, f check_4aee7ae41467_12.subject) :=
  ⟨recorded_iff check_4aee7ae41467_12 e, outcome_independent check_4aee7ae41467_12 e f⟩
example : tests check_4aee7ae41467_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
