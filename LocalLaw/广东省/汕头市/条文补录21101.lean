import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第六条（节选）　机关、团体、部队、企事业单位、居（村）民委员会和其他组织，应对本单位或本辖区内的人员进行殡葬改革的宣传教育，遵守殡葬管理的有关规定。
地方治理明确措施的记录
-/
def check_f739e30f605d_6 : Rule :=
  ⟨"机关、团体、部队、企事业单位、居（村）民委员会和其他组织，应对本单位或本辖区内的人员进行殡葬改革的宣传教育，", ["遵守"], "殡葬管理的有关规定"⟩
theorem rule_f739e30f605d_6 (e : Evidence) (f : String → Fact) :
    ((review check_f739e30f605d_6 e).1 = .recorded ↔
      check_f739e30f605d_6.verbs ≠ [] ∧ e.scope check_f739e30f605d_6.context = .yes ∧
      e.sameSubject check_f739e30f605d_6.subject = .yes ∧
      ∀ v ∈ check_f739e30f605d_6.verbs, e.measure v check_f739e30f605d_6.subject = .yes) ∧
    review check_f739e30f605d_6 {e with outcome := f} = ((review check_f739e30f605d_6 e).1, f check_f739e30f605d_6.subject) :=
  ⟨recorded_iff check_f739e30f605d_6 e, outcome_independent check_f739e30f605d_6 e f⟩
example : tests check_f739e30f605d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第三条（节选）　雷电灾害防御工作，实行安全第一、预防为主、防治结合、政府主导、部门联动、多方参与的原则。
地方治理明确措施的记录
-/
def check_07793d49dbc8_3 : Rule :=
  ⟨"雷电灾害防御工作，", ["实行"], "安全第一、预防为主、防治结合、政府主导、部门联动、多方参与的原则"⟩
theorem rule_07793d49dbc8_3 (e : Evidence) (f : String → Fact) :
    ((review check_07793d49dbc8_3 e).1 = .recorded ↔
      check_07793d49dbc8_3.verbs ≠ [] ∧ e.scope check_07793d49dbc8_3.context = .yes ∧
      e.sameSubject check_07793d49dbc8_3.subject = .yes ∧
      ∀ v ∈ check_07793d49dbc8_3.verbs, e.measure v check_07793d49dbc8_3.subject = .yes) ∧
    review check_07793d49dbc8_3 {e with outcome := f} = ((review check_07793d49dbc8_3 e).1, f check_07793d49dbc8_3.subject) :=
  ⟨recorded_iff check_07793d49dbc8_3 e, outcome_independent check_07793d49dbc8_3 e f⟩
example : tests check_07793d49dbc8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
