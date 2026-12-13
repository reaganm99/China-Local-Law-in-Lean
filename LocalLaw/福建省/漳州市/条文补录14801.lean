import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第六条（节选）　鼓励建筑垃圾投放和需求主体通过信息平台调剂利用建筑垃圾。
工作措施与目标分列核对
-/
def check_06ea1a0f2454_6 : Rule :=
  ⟨"", ["鼓励"], "建筑垃圾投放和需求主体通过信息平台调剂利用建筑垃圾"⟩
theorem rule_06ea1a0f2454_6 (e : Evidence) (f : String → Fact) :
    ((review check_06ea1a0f2454_6 e).1 = .recorded ↔
      check_06ea1a0f2454_6.verbs ≠ [] ∧ e.scope check_06ea1a0f2454_6.context = .yes ∧
      e.sameSubject check_06ea1a0f2454_6.subject = .yes ∧
      ∀ v ∈ check_06ea1a0f2454_6.verbs, e.measure v check_06ea1a0f2454_6.subject = .yes) ∧
    review check_06ea1a0f2454_6 {e with outcome := f} = ((review check_06ea1a0f2454_6 e).1, f check_06ea1a0f2454_6.subject) :=
  ⟨recorded_iff check_06ea1a0f2454_6 e, outcome_independent check_06ea1a0f2454_6 e f⟩
example : tests check_06ea1a0f2454_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
