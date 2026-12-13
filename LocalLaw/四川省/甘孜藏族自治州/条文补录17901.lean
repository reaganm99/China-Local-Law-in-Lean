import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十条（节选）　在森林草原防火期内，自治州、县（市）人民政府林业和草原、应急管理部门和乡（镇）人民政府、街道办事处、森林、林木、林地和草原的经营单位和个人等，实行二十四小时值班制度。
制度和政策行动的记录与成效分核
-/
def check_e735523eaed2_20 : Rule :=
  ⟨"在森林草原防火期内，自治州、县（市）人民政府林业和草原、应急管理部门和乡（镇）人民政府、街道办事处、森林、林木、林地和草原的经营单位和个人等，", ["实行"], "二十四小时值班制度"⟩
theorem rule_e735523eaed2_20 (e : Evidence) (f : String → Fact) :
    ((review check_e735523eaed2_20 e).1 = .recorded ↔
      check_e735523eaed2_20.verbs ≠ [] ∧ e.scope check_e735523eaed2_20.context = .yes ∧
      e.sameSubject check_e735523eaed2_20.subject = .yes ∧
      ∀ v ∈ check_e735523eaed2_20.verbs, e.measure v check_e735523eaed2_20.subject = .yes) ∧
    review check_e735523eaed2_20 {e with outcome := f} = ((review check_e735523eaed2_20 e).1, f check_e735523eaed2_20.subject) :=
  ⟨recorded_iff check_e735523eaed2_20 e, outcome_independent check_e735523eaed2_20 e f⟩
example : tests check_e735523eaed2_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
