import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第五条（节选）　鼓励和扶持供热先进技术研究与推广，推动供热与用热绿色低碳转型。
两项措施逐项核对
-/
def check_320040013689_5 : Rule :=
  ⟨"", ["鼓励", "扶持"], "供热先进技术研究与推广，推动供热与用热绿色低碳转型"⟩
theorem rule_320040013689_5 (e : Evidence) (f : String → Fact) :
    ((review check_320040013689_5 e).1 = .recorded ↔
      check_320040013689_5.verbs ≠ [] ∧ e.scope check_320040013689_5.context = .yes ∧
      e.sameSubject check_320040013689_5.subject = .yes ∧
      ∀ v ∈ check_320040013689_5.verbs, e.measure v check_320040013689_5.subject = .yes) ∧
    review check_320040013689_5 {e with outcome := f} = ((review check_320040013689_5 e).1, f check_320040013689_5.subject) :=
  ⟨recorded_iff check_320040013689_5 e, outcome_independent check_320040013689_5 e f⟩
example : tests check_320040013689_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
