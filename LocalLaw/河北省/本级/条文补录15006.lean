import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二十三条（节选）　提倡优先为未成年人、老年人、残疾人和其他有特殊困难的社会群体以及个人提供志愿服务。
工作措施与目标分列核对
-/
def check_7e0768fe959d_23 : Rule :=
  ⟨"", ["提倡"], "优先为未成年人、老年人、残疾人和其他有特殊困难的社会群体以及个人提供志愿服务"⟩
theorem rule_7e0768fe959d_23 (e : Evidence) (f : String → Fact) :
    ((review check_7e0768fe959d_23 e).1 = .recorded ↔
      check_7e0768fe959d_23.verbs ≠ [] ∧ e.scope check_7e0768fe959d_23.context = .yes ∧
      e.sameSubject check_7e0768fe959d_23.subject = .yes ∧
      ∀ v ∈ check_7e0768fe959d_23.verbs, e.measure v check_7e0768fe959d_23.subject = .yes) ∧
    review check_7e0768fe959d_23 {e with outcome := f} = ((review check_7e0768fe959d_23 e).1, f check_7e0768fe959d_23.subject) :=
  ⟨recorded_iff check_7e0768fe959d_23 e, outcome_independent check_7e0768fe959d_23 e f⟩
example : tests check_7e0768fe959d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
