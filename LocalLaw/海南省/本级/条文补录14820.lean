import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第三十二条（节选）　鼓励和扶持电信网、广播电视网和互联网的融合，发展有线和无线宽带网络，实现宽带无线网络覆盖全岛，建设覆盖全省大部分海域的卫星通信网。
两项措施逐项核对
-/
def check_9227e2f3ffe9_32 : Rule :=
  ⟨"", ["鼓励", "扶持"], "电信网、广播电视网和互联网的融合，发展有线和无线宽带网络，实现宽带无线网络覆盖全岛，建设覆盖全省大部分海域的卫星通信网"⟩
theorem rule_9227e2f3ffe9_32 (e : Evidence) (f : String → Fact) :
    ((review check_9227e2f3ffe9_32 e).1 = .recorded ↔
      check_9227e2f3ffe9_32.verbs ≠ [] ∧ e.scope check_9227e2f3ffe9_32.context = .yes ∧
      e.sameSubject check_9227e2f3ffe9_32.subject = .yes ∧
      ∀ v ∈ check_9227e2f3ffe9_32.verbs, e.measure v check_9227e2f3ffe9_32.subject = .yes) ∧
    review check_9227e2f3ffe9_32 {e with outcome := f} = ((review check_9227e2f3ffe9_32 e).1, f check_9227e2f3ffe9_32.subject) :=
  ⟨recorded_iff check_9227e2f3ffe9_32 e, outcome_independent check_9227e2f3ffe9_32 e f⟩
example : tests check_9227e2f3ffe9_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
