import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十七条（节选）　自治州县级以上人民政府鼓励、引导建立农作物秸秆收集、运输、储存和利用一体化体系，促进秸秆综合利用规模化、产业化发展。
两项措施逐项核对
-/
def check_03f029b654ac_27 : Rule :=
  ⟨"自治州县级以上人民政府", ["鼓励", "引导"], "建立农作物秸秆收集、运输、储存和利用一体化体系，促进秸秆综合利用规模化、产业化发展"⟩
theorem rule_03f029b654ac_27 (e : Evidence) (f : String → Fact) :
    ((review check_03f029b654ac_27 e).1 = .recorded ↔
      check_03f029b654ac_27.verbs ≠ [] ∧ e.scope check_03f029b654ac_27.context = .yes ∧
      e.sameSubject check_03f029b654ac_27.subject = .yes ∧
      ∀ v ∈ check_03f029b654ac_27.verbs, e.measure v check_03f029b654ac_27.subject = .yes) ∧
    review check_03f029b654ac_27 {e with outcome := f} = ((review check_03f029b654ac_27 e).1, f check_03f029b654ac_27.subject) :=
  ⟨recorded_iff check_03f029b654ac_27 e, outcome_independent check_03f029b654ac_27 e f⟩
example : tests check_03f029b654ac_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
