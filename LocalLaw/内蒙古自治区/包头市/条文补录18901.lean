import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第二十四条（节选）　管道燃气经营企业承担其供气范围内市政燃气设施、建筑区划内燃气设施的运行、维护、抢修和更新责任；
专门事项的工作原则与地方行动
-/
def check_7ab5320e6888_24 : Rule :=
  ⟨"管道燃气经营企业", ["承担"], "其供气范围内市政燃气设施、建筑区划内燃气设施的运行、维护、抢修和更新责任"⟩
theorem rule_7ab5320e6888_24 (e : Evidence) (f : String → Fact) :
    ((review check_7ab5320e6888_24 e).1 = .recorded ↔
      check_7ab5320e6888_24.verbs ≠ [] ∧ e.scope check_7ab5320e6888_24.context = .yes ∧
      e.sameSubject check_7ab5320e6888_24.subject = .yes ∧
      ∀ v ∈ check_7ab5320e6888_24.verbs, e.measure v check_7ab5320e6888_24.subject = .yes) ∧
    review check_7ab5320e6888_24 {e with outcome := f} = ((review check_7ab5320e6888_24 e).1, f check_7ab5320e6888_24.subject) :=
  ⟨recorded_iff check_7ab5320e6888_24 e, outcome_independent check_7ab5320e6888_24 e f⟩
example : tests check_7ab5320e6888_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
