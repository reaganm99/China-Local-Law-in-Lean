import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十二条（节选）　自治州、县（市）人民政府林业和草原、应急管理行政主管部门和乡（镇）人民政府、林区牧区各类企事业单位、经营主体在防火期内实行二十四小时领导带班和值班值守制度。
制度实行的事项与前提
-/
def check_16a9b8ecc40f_42 : Rule :=
  ⟨"自治州、县（市）人民政府林业和草原、应急管理行政主管部门和乡（镇）人民政府、林区牧区各类企事业单位、经营主体在防火期内", ["实行"], "二十四小时领导带班和值班值守制度"⟩
theorem rule_16a9b8ecc40f_42 (e : Evidence) (f : String → Fact) :
    ((review check_16a9b8ecc40f_42 e).1 = .recorded ↔
      check_16a9b8ecc40f_42.verbs ≠ [] ∧ e.scope check_16a9b8ecc40f_42.context = .yes ∧
      e.sameSubject check_16a9b8ecc40f_42.subject = .yes ∧
      ∀ v ∈ check_16a9b8ecc40f_42.verbs, e.measure v check_16a9b8ecc40f_42.subject = .yes) ∧
    review check_16a9b8ecc40f_42 {e with outcome := f} = ((review check_16a9b8ecc40f_42 e).1, f check_16a9b8ecc40f_42.subject) :=
  ⟨recorded_iff check_16a9b8ecc40f_42 e, outcome_independent check_16a9b8ecc40f_42 e f⟩
example : tests check_16a9b8ecc40f_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
