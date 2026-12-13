import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十八条（节选）　鼓励和倡导公民采取文明低碳方式举办婚庆、庆典和祭祀活动，减少大气环境污染。
两项措施逐项核对
-/
def check_685506ab50f3_58 : Rule :=
  ⟨"", ["鼓励", "倡导"], "公民采取文明低碳方式举办婚庆、庆典和祭祀活动，减少大气环境污染"⟩
theorem rule_685506ab50f3_58 (e : Evidence) (f : String → Fact) :
    ((review check_685506ab50f3_58 e).1 = .recorded ↔
      check_685506ab50f3_58.verbs ≠ [] ∧ e.scope check_685506ab50f3_58.context = .yes ∧
      e.sameSubject check_685506ab50f3_58.subject = .yes ∧
      ∀ v ∈ check_685506ab50f3_58.verbs, e.measure v check_685506ab50f3_58.subject = .yes) ∧
    review check_685506ab50f3_58 {e with outcome := f} = ((review check_685506ab50f3_58 e).1, f check_685506ab50f3_58.subject) :=
  ⟨recorded_iff check_685506ab50f3_58 e, outcome_independent check_685506ab50f3_58 e f⟩
example : tests check_685506ab50f3_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
