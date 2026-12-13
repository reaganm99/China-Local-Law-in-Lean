import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第七条（节选）　自治区高耗能特种设备监督管理实行安全监察与节能监管相结合的工作机制。
制度实行的事项与前提
-/
def check_9e1afc177b30_7 : Rule :=
  ⟨"自治区高耗能特种设备监督管理", ["实行"], "安全监察与节能监管相结合的工作机制"⟩
theorem rule_9e1afc177b30_7 (e : Evidence) (f : String → Fact) :
    ((review check_9e1afc177b30_7 e).1 = .recorded ↔
      check_9e1afc177b30_7.verbs ≠ [] ∧ e.scope check_9e1afc177b30_7.context = .yes ∧
      e.sameSubject check_9e1afc177b30_7.subject = .yes ∧
      ∀ v ∈ check_9e1afc177b30_7.verbs, e.measure v check_9e1afc177b30_7.subject = .yes) ∧
    review check_9e1afc177b30_7 {e with outcome := f} = ((review check_9e1afc177b30_7 e).1, f check_9e1afc177b30_7.subject) :=
  ⟨recorded_iff check_9e1afc177b30_7 e, outcome_independent check_9e1afc177b30_7 e f⟩
example : tests check_9e1afc177b30_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
