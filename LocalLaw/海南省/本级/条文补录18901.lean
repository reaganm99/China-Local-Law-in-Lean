import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第八条（节选）　省市场监督管理部门负责制定本省质量监督检查计划，并组织实施。
专门事项的工作原则与地方行动
-/
def check_817c99c75cae_8 : Rule :=
  ⟨"省市场监督管理部门负责", ["制定"], "本省质量监督检查计划，并组织实施"⟩
theorem rule_817c99c75cae_8 (e : Evidence) (f : String → Fact) :
    ((review check_817c99c75cae_8 e).1 = .recorded ↔
      check_817c99c75cae_8.verbs ≠ [] ∧ e.scope check_817c99c75cae_8.context = .yes ∧
      e.sameSubject check_817c99c75cae_8.subject = .yes ∧
      ∀ v ∈ check_817c99c75cae_8.verbs, e.measure v check_817c99c75cae_8.subject = .yes) ∧
    review check_817c99c75cae_8 {e with outcome := f} = ((review check_817c99c75cae_8 e).1, f check_817c99c75cae_8.subject) :=
  ⟨recorded_iff check_817c99c75cae_8 e, outcome_independent check_817c99c75cae_8 e f⟩
example : tests check_817c99c75cae_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第五条（节选）　市、县（区）、自治县人民政府农业农村主管部门负责本行政区域内无疫区的建设和管理工作。
专门事项的工作原则与地方行动
-/
def check_3a76c6a7c110_5 : Rule :=
  ⟨"市、县（区）、自治县人民政府农业农村主管部门", ["负责"], "本行政区域内无疫区的建设和管理工作"⟩
theorem rule_3a76c6a7c110_5 (e : Evidence) (f : String → Fact) :
    ((review check_3a76c6a7c110_5 e).1 = .recorded ↔
      check_3a76c6a7c110_5.verbs ≠ [] ∧ e.scope check_3a76c6a7c110_5.context = .yes ∧
      e.sameSubject check_3a76c6a7c110_5.subject = .yes ∧
      ∀ v ∈ check_3a76c6a7c110_5.verbs, e.measure v check_3a76c6a7c110_5.subject = .yes) ∧
    review check_3a76c6a7c110_5 {e with outcome := f} = ((review check_3a76c6a7c110_5 e).1, f check_3a76c6a7c110_5.subject) :=
  ⟨recorded_iff check_3a76c6a7c110_5 e, outcome_independent check_3a76c6a7c110_5 e f⟩
example : tests check_3a76c6a7c110_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第三条（节选）　气象灾害防御工作实行以人为本、科学防御、政府主导、部门联动、社会参与的原则。
专门事项的工作原则与地方行动
-/
def check_8dff7c4621df_3 : Rule :=
  ⟨"气象灾害防御工作", ["实行"], "以人为本、科学防御、政府主导、部门联动、社会参与的原则"⟩
theorem rule_8dff7c4621df_3 (e : Evidence) (f : String → Fact) :
    ((review check_8dff7c4621df_3 e).1 = .recorded ↔
      check_8dff7c4621df_3.verbs ≠ [] ∧ e.scope check_8dff7c4621df_3.context = .yes ∧
      e.sameSubject check_8dff7c4621df_3.subject = .yes ∧
      ∀ v ∈ check_8dff7c4621df_3.verbs, e.measure v check_8dff7c4621df_3.subject = .yes) ∧
    review check_8dff7c4621df_3 {e with outcome := f} = ((review check_8dff7c4621df_3 e).1, f check_8dff7c4621df_3.subject) :=
  ⟨recorded_iff check_8dff7c4621df_3 e, outcome_independent check_8dff7c4621df_3 e f⟩
example : tests check_8dff7c4621df_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十条（节选）　劳动部门负责做好失业人员的职业培训和就业介绍工作．帮助刑满释放和解除劳动教养人员就业，加强对外来求职人员和农村进城务工人员的管理，做好劳动纠纷的调解和仲裁工作。
专门事项的工作原则与地方行动
-/
def check_87004d71769d_20 : Rule :=
  ⟨"劳动部门", ["负责"], "做好失业人员的职业培训和就业介绍工作．帮助刑满释放和解除劳动教养人员就业，加强对外来求职人员和农村进城务工人员的管理，做好劳动纠纷的调解和仲裁工作"⟩
theorem rule_87004d71769d_20 (e : Evidence) (f : String → Fact) :
    ((review check_87004d71769d_20 e).1 = .recorded ↔
      check_87004d71769d_20.verbs ≠ [] ∧ e.scope check_87004d71769d_20.context = .yes ∧
      e.sameSubject check_87004d71769d_20.subject = .yes ∧
      ∀ v ∈ check_87004d71769d_20.verbs, e.measure v check_87004d71769d_20.subject = .yes) ∧
    review check_87004d71769d_20 {e with outcome := f} = ((review check_87004d71769d_20 e).1, f check_87004d71769d_20.subject) :=
  ⟨recorded_iff check_87004d71769d_20 e, outcome_independent check_87004d71769d_20 e f⟩
example : tests check_87004d71769d_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第二条（节选）　防震减灾工作坚持以防为主、防抗救相结合，常态减灾和非常态救灾相统一，逐步提高防御地震、火山灾害的能力。
专门事项的工作原则与地方行动
-/
def check_eb04e487786f_2 : Rule :=
  ⟨"防震减灾工作", ["坚持"], "以防为主、防抗救相结合，常态减灾和非常态救灾相统一，逐步提高防御地震、火山灾害的能力"⟩
theorem rule_eb04e487786f_2 (e : Evidence) (f : String → Fact) :
    ((review check_eb04e487786f_2 e).1 = .recorded ↔
      check_eb04e487786f_2.verbs ≠ [] ∧ e.scope check_eb04e487786f_2.context = .yes ∧
      e.sameSubject check_eb04e487786f_2.subject = .yes ∧
      ∀ v ∈ check_eb04e487786f_2.verbs, e.measure v check_eb04e487786f_2.subject = .yes) ∧
    review check_eb04e487786f_2 {e with outcome := f} = ((review check_eb04e487786f_2 e).1, f check_eb04e487786f_2.subject) :=
  ⟨recorded_iff check_eb04e487786f_2 e, outcome_independent check_eb04e487786f_2 e f⟩
example : tests check_eb04e487786f_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
