import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第六条（节选）　市、县（区）人民政府鼓励、支持城镇排水与污水处理科学技术研究，推广应用先进实用的技术、工艺、设备，提高城镇排水与污水处理能力。
两项措施逐项核对
-/
def check_923ae85274b8_6 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "支持"], "城镇排水与污水处理科学技术研究，推广应用先进实用的技术、工艺、设备，提高城镇排水与污水处理能力"⟩
theorem rule_923ae85274b8_6 (e : Evidence) (f : String → Fact) :
    ((review check_923ae85274b8_6 e).1 = .recorded ↔
      check_923ae85274b8_6.verbs ≠ [] ∧ e.scope check_923ae85274b8_6.context = .yes ∧
      e.sameSubject check_923ae85274b8_6.subject = .yes ∧
      ∀ v ∈ check_923ae85274b8_6.verbs, e.measure v check_923ae85274b8_6.subject = .yes) ∧
    review check_923ae85274b8_6 {e with outcome := f} = ((review check_923ae85274b8_6 e).1, f check_923ae85274b8_6.subject) :=
  ⟨recorded_iff check_923ae85274b8_6 e, outcome_independent check_923ae85274b8_6 e f⟩
example : tests check_923ae85274b8_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
