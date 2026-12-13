import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第五条（节选）　市、区人民政府负责公共场所禁止和控制吸烟工作，并将其纳入卫生健康事业发展规划。
专门事项的工作原则与地方行动
-/
def check_c7120acc21f7_5 : Rule :=
  ⟨"市、区人民政府", ["负责"], "公共场所禁止和控制吸烟工作，并将其纳入卫生健康事业发展规划"⟩
theorem rule_c7120acc21f7_5 (e : Evidence) (f : String → Fact) :
    ((review check_c7120acc21f7_5 e).1 = .recorded ↔
      check_c7120acc21f7_5.verbs ≠ [] ∧ e.scope check_c7120acc21f7_5.context = .yes ∧
      e.sameSubject check_c7120acc21f7_5.subject = .yes ∧
      ∀ v ∈ check_c7120acc21f7_5.verbs, e.measure v check_c7120acc21f7_5.subject = .yes) ∧
    review check_c7120acc21f7_5 {e with outcome := f} = ((review check_c7120acc21f7_5 e).1, f check_c7120acc21f7_5.subject) :=
  ⟨recorded_iff check_c7120acc21f7_5 e, outcome_independent check_c7120acc21f7_5 e f⟩
example : tests check_c7120acc21f7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第六条（节选）　市紧急医疗救援机构具体负责本市市区范围内的社会急救医疗工作；
专门事项的工作原则与地方行动
-/
def check_1fed1a9eb02e_6 : Rule :=
  ⟨"市紧急医疗救援机构具体", ["负责"], "本市市区范围内的社会急救医疗工作"⟩
theorem rule_1fed1a9eb02e_6 (e : Evidence) (f : String → Fact) :
    ((review check_1fed1a9eb02e_6 e).1 = .recorded ↔
      check_1fed1a9eb02e_6.verbs ≠ [] ∧ e.scope check_1fed1a9eb02e_6.context = .yes ∧
      e.sameSubject check_1fed1a9eb02e_6.subject = .yes ∧
      ∀ v ∈ check_1fed1a9eb02e_6.verbs, e.measure v check_1fed1a9eb02e_6.subject = .yes) ∧
    review check_1fed1a9eb02e_6 {e with outcome := f} = ((review check_1fed1a9eb02e_6 e).1, f check_1fed1a9eb02e_6.subject) :=
  ⟨recorded_iff check_1fed1a9eb02e_6 e, outcome_independent check_1fed1a9eb02e_6 e f⟩
example : tests check_1fed1a9eb02e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
