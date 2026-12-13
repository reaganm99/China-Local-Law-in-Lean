import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第十七条（节选）　支持九华黄精传统工艺等非物质文化遗产的活化利用，鼓励九华黄精非物质文化遗产代表性传承人开展授徒、研学、传艺、交流等传承传播活动。
工作措施与目标分列核对
-/
def check_0d26eba84595_17 : Rule :=
  ⟨"", ["支持"], "九华黄精传统工艺等非物质文化遗产的活化利用，鼓励九华黄精非物质文化遗产代表性传承人开展授徒、研学、传艺、交流等传承传播活动"⟩
theorem rule_0d26eba84595_17 (e : Evidence) (f : String → Fact) :
    ((review check_0d26eba84595_17 e).1 = .recorded ↔
      check_0d26eba84595_17.verbs ≠ [] ∧ e.scope check_0d26eba84595_17.context = .yes ∧
      e.sameSubject check_0d26eba84595_17.subject = .yes ∧
      ∀ v ∈ check_0d26eba84595_17.verbs, e.measure v check_0d26eba84595_17.subject = .yes) ∧
    review check_0d26eba84595_17 {e with outcome := f} = ((review check_0d26eba84595_17 e).1, f check_0d26eba84595_17.subject) :=
  ⟨recorded_iff check_0d26eba84595_17 e, outcome_independent check_0d26eba84595_17 e f⟩
example : tests check_0d26eba84595_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
