import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第二十条（节选）　提倡守望相助、互相关爱，鼓励公民为需要紧急救助的人员拨打专用救助电话呼救，并提供力所能及的帮助。
专门事项的工作原则与地方行动
-/
def check_bfd708fa97c9_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "守望相助、互相关爱，鼓励公民为需要紧急救助的人员拨打专用救助电话呼救，并提供力所能及的帮助"⟩
theorem rule_bfd708fa97c9_20 (e : Evidence) (f : String → Fact) :
    ((review check_bfd708fa97c9_20 e).1 = .recorded ↔
      check_bfd708fa97c9_20.verbs ≠ [] ∧ e.scope check_bfd708fa97c9_20.context = .yes ∧
      e.sameSubject check_bfd708fa97c9_20.subject = .yes ∧
      ∀ v ∈ check_bfd708fa97c9_20.verbs, e.measure v check_bfd708fa97c9_20.subject = .yes) ∧
    review check_bfd708fa97c9_20 {e with outcome := f} = ((review check_bfd708fa97c9_20 e).1, f check_bfd708fa97c9_20.subject) :=
  ⟨recorded_iff check_bfd708fa97c9_20 e, outcome_independent check_bfd708fa97c9_20 e f⟩
example : tests check_bfd708fa97c9_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
