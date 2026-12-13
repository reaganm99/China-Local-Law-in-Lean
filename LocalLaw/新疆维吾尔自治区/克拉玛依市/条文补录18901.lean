import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第七条（节选）　人大街道工委主任负责召集并主持人大街道工委会议，处理人大街道工委的日常工作。
专门事项的工作原则与地方行动
-/
def check_896356ca6346_7 : Rule :=
  ⟨"人大街道工委主任", ["负责"], "召集并主持人大街道工委会议，处理人大街道工委的日常工作"⟩
theorem rule_896356ca6346_7 (e : Evidence) (f : String → Fact) :
    ((review check_896356ca6346_7 e).1 = .recorded ↔
      check_896356ca6346_7.verbs ≠ [] ∧ e.scope check_896356ca6346_7.context = .yes ∧
      e.sameSubject check_896356ca6346_7.subject = .yes ∧
      ∀ v ∈ check_896356ca6346_7.verbs, e.measure v check_896356ca6346_7.subject = .yes) ∧
    review check_896356ca6346_7 {e with outcome := f} = ((review check_896356ca6346_7 e).1, f check_896356ca6346_7.subject) :=
  ⟨recorded_iff check_896356ca6346_7 e, outcome_independent check_896356ca6346_7 e f⟩
example : tests check_896356ca6346_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
