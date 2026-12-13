import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第八条（节选）　市人民政府设立专利奖，对在本市发明创造中取得突出成绩的专利发明人或者设计人，以及取得重大经济和社会效益的专利的专利权人、专利实施人给予奖励。
制度和政策行动的记录与成效分核
-/
def check_a1bbd7e17e95_8 : Rule :=
  ⟨"市人民政府", ["设立"], "专利奖，对在本市发明创造中取得突出成绩的专利发明人或者设计人，以及取得重大经济和社会效益的专利的专利权人、专利实施人给予奖励"⟩
theorem rule_a1bbd7e17e95_8 (e : Evidence) (f : String → Fact) :
    ((review check_a1bbd7e17e95_8 e).1 = .recorded ↔
      check_a1bbd7e17e95_8.verbs ≠ [] ∧ e.scope check_a1bbd7e17e95_8.context = .yes ∧
      e.sameSubject check_a1bbd7e17e95_8.subject = .yes ∧
      ∀ v ∈ check_a1bbd7e17e95_8.verbs, e.measure v check_a1bbd7e17e95_8.subject = .yes) ∧
    review check_a1bbd7e17e95_8 {e with outcome := f} = ((review check_a1bbd7e17e95_8 e).1, f check_a1bbd7e17e95_8.subject) :=
  ⟨recorded_iff check_a1bbd7e17e95_8 e, outcome_independent check_a1bbd7e17e95_8 e f⟩
example : tests check_a1bbd7e17e95_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第七条（节选）　对见义勇为人员的奖励实行精神鼓励和物质奖励相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_2cb6c1df2582_7 : Rule :=
  ⟨"对见义勇为人员的奖励", ["实行"], "精神鼓励和物质奖励相结合的原则"⟩
theorem rule_2cb6c1df2582_7 (e : Evidence) (f : String → Fact) :
    ((review check_2cb6c1df2582_7 e).1 = .recorded ↔
      check_2cb6c1df2582_7.verbs ≠ [] ∧ e.scope check_2cb6c1df2582_7.context = .yes ∧
      e.sameSubject check_2cb6c1df2582_7.subject = .yes ∧
      ∀ v ∈ check_2cb6c1df2582_7.verbs, e.measure v check_2cb6c1df2582_7.subject = .yes) ∧
    review check_2cb6c1df2582_7 {e with outcome := f} = ((review check_2cb6c1df2582_7 e).1, f check_2cb6c1df2582_7.subject) :=
  ⟨recorded_iff check_2cb6c1df2582_7 e, outcome_independent check_2cb6c1df2582_7 e f⟩
example : tests check_2cb6c1df2582_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十五条（节选）　县道的桥梁、隧道及沥青路面、混凝土路面实行专业养护；
制度和政策行动的记录与成效分核
-/
def check_488d2070ba75_15 : Rule :=
  ⟨"县道的桥梁、隧道及沥青路面、混凝土路面", ["实行"], "专业养护"⟩
theorem rule_488d2070ba75_15 (e : Evidence) (f : String → Fact) :
    ((review check_488d2070ba75_15 e).1 = .recorded ↔
      check_488d2070ba75_15.verbs ≠ [] ∧ e.scope check_488d2070ba75_15.context = .yes ∧
      e.sameSubject check_488d2070ba75_15.subject = .yes ∧
      ∀ v ∈ check_488d2070ba75_15.verbs, e.measure v check_488d2070ba75_15.subject = .yes) ∧
    review check_488d2070ba75_15 {e with outcome := f} = ((review check_488d2070ba75_15 e).1, f check_488d2070ba75_15.subject) :=
  ⟨recorded_iff check_488d2070ba75_15 e, outcome_independent check_488d2070ba75_15 e f⟩
example : tests check_488d2070ba75_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十八条（节选）　县乡公路的大修、改建及较大损毁工程的修复应做好工程设计，实行招投标制度和工程监理制度。
制度和政策行动的记录与成效分核
-/
def check_488d2070ba75_18 : Rule :=
  ⟨"县乡公路的大修、改建及较大损毁工程的修复应做好工程设计，", ["实行"], "招投标制度和工程监理制度"⟩
theorem rule_488d2070ba75_18 (e : Evidence) (f : String → Fact) :
    ((review check_488d2070ba75_18 e).1 = .recorded ↔
      check_488d2070ba75_18.verbs ≠ [] ∧ e.scope check_488d2070ba75_18.context = .yes ∧
      e.sameSubject check_488d2070ba75_18.subject = .yes ∧
      ∀ v ∈ check_488d2070ba75_18.verbs, e.measure v check_488d2070ba75_18.subject = .yes) ∧
    review check_488d2070ba75_18 {e with outcome := f} = ((review check_488d2070ba75_18 e).1, f check_488d2070ba75_18.subject) :=
  ⟨recorded_iff check_488d2070ba75_18 e, outcome_independent check_488d2070ba75_18 e f⟩
example : tests check_488d2070ba75_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十六条（节选）　对市政设施管理范围内的户外广告载体，实行统一规划和管理。
制度和政策行动的记录与成效分核
-/
def check_9ed1898c7425_26 : Rule :=
  ⟨"对市政设施管理范围内的户外广告载体，", ["实行"], "统一规划和管理"⟩
theorem rule_9ed1898c7425_26 (e : Evidence) (f : String → Fact) :
    ((review check_9ed1898c7425_26 e).1 = .recorded ↔
      check_9ed1898c7425_26.verbs ≠ [] ∧ e.scope check_9ed1898c7425_26.context = .yes ∧
      e.sameSubject check_9ed1898c7425_26.subject = .yes ∧
      ∀ v ∈ check_9ed1898c7425_26.verbs, e.measure v check_9ed1898c7425_26.subject = .yes) ∧
    review check_9ed1898c7425_26 {e with outcome := f} = ((review check_9ed1898c7425_26 e).1, f check_9ed1898c7425_26.subject) :=
  ⟨recorded_iff check_9ed1898c7425_26 e, outcome_independent check_9ed1898c7425_26 e f⟩
example : tests check_9ed1898c7425_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十二条（节选）　对湿地实行分级分类保护。
制度和政策行动的记录与成效分核
-/
def check_feaebb307d06_12 : Rule :=
  ⟨"对湿地", ["实行"], "分级分类保护"⟩
theorem rule_feaebb307d06_12 (e : Evidence) (f : String → Fact) :
    ((review check_feaebb307d06_12 e).1 = .recorded ↔
      check_feaebb307d06_12.verbs ≠ [] ∧ e.scope check_feaebb307d06_12.context = .yes ∧
      e.sameSubject check_feaebb307d06_12.subject = .yes ∧
      ∀ v ∈ check_feaebb307d06_12.verbs, e.measure v check_feaebb307d06_12.subject = .yes) ∧
    review check_feaebb307d06_12 {e with outcome := f} = ((review check_feaebb307d06_12 e).1, f check_feaebb307d06_12.subject) :=
  ⟨recorded_iff check_feaebb307d06_12 e, outcome_independent check_feaebb307d06_12 e f⟩
example : tests check_feaebb307d06_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第七条（节选）　供热实行政府主导，鼓励、引导社会资本参与供热设施的建设和专业化运营。
制度和政策行动的记录与成效分核
-/
def check_1a591a385af0_7 : Rule :=
  ⟨"供热", ["实行"], "政府主导，鼓励、引导社会资本参与供热设施的建设和专业化运营"⟩
theorem rule_1a591a385af0_7 (e : Evidence) (f : String → Fact) :
    ((review check_1a591a385af0_7 e).1 = .recorded ↔
      check_1a591a385af0_7.verbs ≠ [] ∧ e.scope check_1a591a385af0_7.context = .yes ∧
      e.sameSubject check_1a591a385af0_7.subject = .yes ∧
      ∀ v ∈ check_1a591a385af0_7.verbs, e.measure v check_1a591a385af0_7.subject = .yes) ∧
    review check_1a591a385af0_7 {e with outcome := f} = ((review check_1a591a385af0_7 e).1, f check_1a591a385af0_7.subject) :=
  ⟨recorded_iff check_1a591a385af0_7 e, outcome_independent check_1a591a385af0_7 e f⟩
example : tests check_1a591a385af0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
