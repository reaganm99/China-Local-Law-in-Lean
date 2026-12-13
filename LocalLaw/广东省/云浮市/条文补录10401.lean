import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第十七条（节选）　鼓励和支持特色阅读推广，引导公共图书馆、学校图书馆等围绕南江文化、石文化等云浮本土特色文化，设立本土名人、本土故事、本土文化阅读专区，提供具有本市历史文化内涵和地方特色的出版物。
两项措施逐项核对
-/
def check_e2026add92f2_17 : Rule :=
  ⟨"", ["鼓励", "支持"], "特色阅读推广，引导公共图书馆、学校图书馆等围绕南江文化、石文化等云浮本土特色文化，设立本土名人、本土故事、本土文化阅读专区，提供具有本市历史文化内涵和地方特色的出版物"⟩
theorem rule_e2026add92f2_17 (e : Evidence) (f : String → Fact) :
    ((review check_e2026add92f2_17 e).1 = .recorded ↔
      check_e2026add92f2_17.verbs ≠ [] ∧ e.scope check_e2026add92f2_17.context = .yes ∧
      e.sameSubject check_e2026add92f2_17.subject = .yes ∧
      ∀ v ∈ check_e2026add92f2_17.verbs, e.measure v check_e2026add92f2_17.subject = .yes) ∧
    review check_e2026add92f2_17 {e with outcome := f} = ((review check_e2026add92f2_17 e).1, f check_e2026add92f2_17.subject) :=
  ⟨recorded_iff check_e2026add92f2_17 e, outcome_independent check_e2026add92f2_17 e f⟩
example : tests check_e2026add92f2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
