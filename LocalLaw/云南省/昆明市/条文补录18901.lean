import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第十九条（节选）　清水海输水工程设施管理单位在交通管理部门的监督指导下，在清水海区域内有输水管道桥涵的路面设置限高、限宽、限重标志。
专门事项的工作原则与地方行动
-/
def check_09c65fb6cccb_19 : Rule :=
  ⟨"清水海输水工程设施管理单位在交通管理部门的监督", ["指导"], "下，在清水海区域内有输水管道桥涵的路面设置限高、限宽、限重标志"⟩
theorem rule_09c65fb6cccb_19 (e : Evidence) (f : String → Fact) :
    ((review check_09c65fb6cccb_19 e).1 = .recorded ↔
      check_09c65fb6cccb_19.verbs ≠ [] ∧ e.scope check_09c65fb6cccb_19.context = .yes ∧
      e.sameSubject check_09c65fb6cccb_19.subject = .yes ∧
      ∀ v ∈ check_09c65fb6cccb_19.verbs, e.measure v check_09c65fb6cccb_19.subject = .yes) ∧
    review check_09c65fb6cccb_19 {e with outcome := f} = ((review check_09c65fb6cccb_19 e).1, f check_09c65fb6cccb_19.subject) :=
  ⟨recorded_iff check_09c65fb6cccb_19 e, outcome_independent check_09c65fb6cccb_19 e f⟩
example : tests check_09c65fb6cccb_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
