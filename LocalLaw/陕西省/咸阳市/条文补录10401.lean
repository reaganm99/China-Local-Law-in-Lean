import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第七条（节选）　鼓励、支持大气污染防治科学技术研究、开发和应用，建立多元化的大气污染防治投融资机制，引导社会资本参与大气环境保护，推进绿色经济发展。
两项措施逐项核对
-/
def check_56768805f4ca_7 : Rule :=
  ⟨"", ["鼓励", "支持"], "大气污染防治科学技术研究、开发和应用，建立多元化的大气污染防治投融资机制，引导社会资本参与大气环境保护，推进绿色经济发展"⟩
theorem rule_56768805f4ca_7 (e : Evidence) (f : String → Fact) :
    ((review check_56768805f4ca_7 e).1 = .recorded ↔
      check_56768805f4ca_7.verbs ≠ [] ∧ e.scope check_56768805f4ca_7.context = .yes ∧
      e.sameSubject check_56768805f4ca_7.subject = .yes ∧
      ∀ v ∈ check_56768805f4ca_7.verbs, e.measure v check_56768805f4ca_7.subject = .yes) ∧
    review check_56768805f4ca_7 {e with outcome := f} = ((review check_56768805f4ca_7 e).1, f check_56768805f4ca_7.subject) :=
  ⟨recorded_iff check_56768805f4ca_7 e, outcome_independent check_56768805f4ca_7 e f⟩
example : tests check_56768805f4ca_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
