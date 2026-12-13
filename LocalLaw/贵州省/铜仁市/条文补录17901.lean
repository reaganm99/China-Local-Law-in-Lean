import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第二十条（节选）　推动设立业主大会、选举产生业主委员会。
制度和政策行动的记录与成效分核
-/
def check_adebd5adb14a_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "设立业主大会、选举产生业主委员会"⟩
theorem rule_adebd5adb14a_20 (e : Evidence) (f : String → Fact) :
    ((review check_adebd5adb14a_20 e).1 = .recorded ↔
      check_adebd5adb14a_20.verbs ≠ [] ∧ e.scope check_adebd5adb14a_20.context = .yes ∧
      e.sameSubject check_adebd5adb14a_20.subject = .yes ∧
      ∀ v ∈ check_adebd5adb14a_20.verbs, e.measure v check_adebd5adb14a_20.subject = .yes) ∧
    review check_adebd5adb14a_20 {e with outcome := f} = ((review check_adebd5adb14a_20 e).1, f check_adebd5adb14a_20.subject) :=
  ⟨recorded_iff check_adebd5adb14a_20 e, outcome_independent check_adebd5adb14a_20 e f⟩
example : tests check_adebd5adb14a_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
