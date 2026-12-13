import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十八条（节选）　鼓励公民绿色消费，践行文明、低碳、节俭的生活方式，减少生活垃圾的产生，分类投放生活垃圾，减少使用易污染不易降解的塑料制品，自觉履行生态环境保护义务。
地方行动与政策成效分开记录
-/
def check_38abec50d712_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民绿色消费，践行文明、低碳、节俭的生活方式，减少生活垃圾的产生，分类投放生活垃圾，减少使用易污染不易降解的塑料制品，自觉履行生态环境保护义务"⟩
theorem rule_38abec50d712_38 (e : Evidence) (f : String → Fact) :
    ((review check_38abec50d712_38 e).1 = .recorded ↔
      check_38abec50d712_38.verbs ≠ [] ∧ e.scope check_38abec50d712_38.context = .yes ∧
      e.sameSubject check_38abec50d712_38.subject = .yes ∧
      ∀ v ∈ check_38abec50d712_38.verbs, e.measure v check_38abec50d712_38.subject = .yes) ∧
    review check_38abec50d712_38 {e with outcome := f} = ((review check_38abec50d712_38 e).1, f check_38abec50d712_38.subject) :=
  ⟨recorded_iff check_38abec50d712_38 e, outcome_independent check_38abec50d712_38 e f⟩
example : tests check_38abec50d712_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
