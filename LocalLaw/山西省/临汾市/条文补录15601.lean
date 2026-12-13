import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_b6a7b4277352_2 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_b6a7b4277352_2 (e : Evidence) (f : String → Fact) :
    ((review check_b6a7b4277352_2 e).1 = .recorded ↔
      check_b6a7b4277352_2.verbs ≠ [] ∧ e.scope check_b6a7b4277352_2.context = .yes ∧
      e.sameSubject check_b6a7b4277352_2.subject = .yes ∧
      ∀ v ∈ check_b6a7b4277352_2.verbs, e.measure v check_b6a7b4277352_2.subject = .yes) ∧
    review check_b6a7b4277352_2 {e with outcome := f} = ((review check_b6a7b4277352_2 e).1, f check_b6a7b4277352_2.subject) :=
  ⟨recorded_iff check_b6a7b4277352_2 e, outcome_independent check_b6a7b4277352_2 e f⟩
example : tests check_b6a7b4277352_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第二十八条（节选）　鼓励公民学习卫生健康知识、掌握健康技能、提升健康素养。
地方行动与政策成效分开记录
-/
def check_f2d790909ac1_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民学习卫生健康知识、掌握健康技能、提升健康素养"⟩
theorem rule_f2d790909ac1_28 (e : Evidence) (f : String → Fact) :
    ((review check_f2d790909ac1_28 e).1 = .recorded ↔
      check_f2d790909ac1_28.verbs ≠ [] ∧ e.scope check_f2d790909ac1_28.context = .yes ∧
      e.sameSubject check_f2d790909ac1_28.subject = .yes ∧
      ∀ v ∈ check_f2d790909ac1_28.verbs, e.measure v check_f2d790909ac1_28.subject = .yes) ∧
    review check_f2d790909ac1_28 {e with outcome := f} = ((review check_f2d790909ac1_28 e).1, f check_f2d790909ac1_28.subject) :=
  ⟨recorded_iff check_f2d790909ac1_28 e, outcome_independent check_f2d790909ac1_28 e f⟩
example : tests check_f2d790909ac1_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
