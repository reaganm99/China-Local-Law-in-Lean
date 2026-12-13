import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第二十七条（节选）　饮用水水源保护区内的乡（镇）人民政府、村民委员会结合当地实际，依法做好本辖区内饮用水水源保护相关工作，落实保护措施。
制度和政策行动的记录与成效分核
-/
def check_ee218804171f_27 : Rule :=
  ⟨"饮用水水源保护区内的乡（镇）人民政府、村民委员会结合当地实际，依法做好本辖区内饮用水水源保护相关工作，", ["落实"], "保护措施"⟩
theorem rule_ee218804171f_27 (e : Evidence) (f : String → Fact) :
    ((review check_ee218804171f_27 e).1 = .recorded ↔
      check_ee218804171f_27.verbs ≠ [] ∧ e.scope check_ee218804171f_27.context = .yes ∧
      e.sameSubject check_ee218804171f_27.subject = .yes ∧
      ∀ v ∈ check_ee218804171f_27.verbs, e.measure v check_ee218804171f_27.subject = .yes) ∧
    review check_ee218804171f_27 {e with outcome := f} = ((review check_ee218804171f_27 e).1, f check_ee218804171f_27.subject) :=
  ⟨recorded_iff check_ee218804171f_27 e, outcome_independent check_ee218804171f_27 e f⟩
example : tests check_ee218804171f_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
