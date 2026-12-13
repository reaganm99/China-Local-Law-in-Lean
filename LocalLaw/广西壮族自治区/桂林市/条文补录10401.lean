import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第二十六条（节选）　鼓励和支持广播、电视、报刊、网络等媒体平台加大桂林米粉文化的宣传报道，鼓励有条件的博物馆、展览馆等开设桂林米粉专题展览，扩大桂林米粉的影响力和知名度。
两项措施逐项核对
-/
def check_5b2b4ccb410b_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "广播、电视、报刊、网络等媒体平台加大桂林米粉文化的宣传报道，鼓励有条件的博物馆、展览馆等开设桂林米粉专题展览，扩大桂林米粉的影响力和知名度"⟩
theorem rule_5b2b4ccb410b_26 (e : Evidence) (f : String → Fact) :
    ((review check_5b2b4ccb410b_26 e).1 = .recorded ↔
      check_5b2b4ccb410b_26.verbs ≠ [] ∧ e.scope check_5b2b4ccb410b_26.context = .yes ∧
      e.sameSubject check_5b2b4ccb410b_26.subject = .yes ∧
      ∀ v ∈ check_5b2b4ccb410b_26.verbs, e.measure v check_5b2b4ccb410b_26.subject = .yes) ∧
    review check_5b2b4ccb410b_26 {e with outcome := f} = ((review check_5b2b4ccb410b_26 e).1, f check_5b2b4ccb410b_26.subject) :=
  ⟨recorded_iff check_5b2b4ccb410b_26 e, outcome_independent check_5b2b4ccb410b_26 e f⟩
example : tests check_5b2b4ccb410b_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
