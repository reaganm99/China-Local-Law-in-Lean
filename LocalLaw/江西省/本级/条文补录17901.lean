import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二条（节选）　省人民代表大会常务委员会的人事任免工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
制度和政策行动的记录与成效分核
-/
def check_ee171fc82013_2 : Rule :=
  ⟨"省人民代表大会常务委员会的人事任免工作，", ["坚持"], "中国共产党的领导，坚持充分发扬民主，坚持严格依法办事"⟩
theorem rule_ee171fc82013_2 (e : Evidence) (f : String → Fact) :
    ((review check_ee171fc82013_2 e).1 = .recorded ↔
      check_ee171fc82013_2.verbs ≠ [] ∧ e.scope check_ee171fc82013_2.context = .yes ∧
      e.sameSubject check_ee171fc82013_2.subject = .yes ∧
      ∀ v ∈ check_ee171fc82013_2.verbs, e.measure v check_ee171fc82013_2.subject = .yes) ∧
    review check_ee171fc82013_2 {e with outcome := f} = ((review check_ee171fc82013_2 e).1, f check_ee171fc82013_2.subject) :=
  ⟨recorded_iff check_ee171fc82013_2 e, outcome_independent check_ee171fc82013_2 e f⟩
example : tests check_ee171fc82013_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二条（节选）　省人民代表大会议事实行民主集中制的原则。
制度和政策行动的记录与成效分核
-/
def check_c00bf9c04d49_2 : Rule :=
  ⟨"省人民代表大会议事", ["实行"], "民主集中制的原则"⟩
theorem rule_c00bf9c04d49_2 (e : Evidence) (f : String → Fact) :
    ((review check_c00bf9c04d49_2 e).1 = .recorded ↔
      check_c00bf9c04d49_2.verbs ≠ [] ∧ e.scope check_c00bf9c04d49_2.context = .yes ∧
      e.sameSubject check_c00bf9c04d49_2.subject = .yes ∧
      ∀ v ∈ check_c00bf9c04d49_2.verbs, e.measure v check_c00bf9c04d49_2.subject = .yes) ∧
    review check_c00bf9c04d49_2 {e with outcome := f} = ((review check_c00bf9c04d49_2 e).1, f check_c00bf9c04d49_2.subject) :=
  ⟨recorded_iff check_c00bf9c04d49_2 e, outcome_independent check_c00bf9c04d49_2 e f⟩
example : tests check_c00bf9c04d49_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十三条（节选）　企业劳动争议调解委员会主任由企业工会成员或者双方推举的人员担任，开展调解工作。
制度和政策行动的记录与成效分核
-/
def check_12f2dd1ceadb_33 : Rule :=
  ⟨"企业劳动争议调解委员会主任由企业工会成员或者双方推举的人员担任，", ["开展"], "调解工作"⟩
theorem rule_12f2dd1ceadb_33 (e : Evidence) (f : String → Fact) :
    ((review check_12f2dd1ceadb_33 e).1 = .recorded ↔
      check_12f2dd1ceadb_33.verbs ≠ [] ∧ e.scope check_12f2dd1ceadb_33.context = .yes ∧
      e.sameSubject check_12f2dd1ceadb_33.subject = .yes ∧
      ∀ v ∈ check_12f2dd1ceadb_33.verbs, e.measure v check_12f2dd1ceadb_33.subject = .yes) ∧
    review check_12f2dd1ceadb_33 {e with outcome := f} = ((review check_12f2dd1ceadb_33 e).1, f check_12f2dd1ceadb_33.subject) :=
  ⟨recorded_iff check_12f2dd1ceadb_33 e, outcome_independent check_12f2dd1ceadb_33 e f⟩
example : tests check_12f2dd1ceadb_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第二十条（节选）　对符合条件的高新技术产品的出口，实行出口退税；
制度和政策行动的记录与成效分核
-/
def check_496b06ea21d0_20 : Rule :=
  ⟨"对符合条件的高新技术产品的出口，", ["实行"], "出口退税"⟩
theorem rule_496b06ea21d0_20 (e : Evidence) (f : String → Fact) :
    ((review check_496b06ea21d0_20 e).1 = .recorded ↔
      check_496b06ea21d0_20.verbs ≠ [] ∧ e.scope check_496b06ea21d0_20.context = .yes ∧
      e.sameSubject check_496b06ea21d0_20.subject = .yes ∧
      ∀ v ∈ check_496b06ea21d0_20.verbs, e.measure v check_496b06ea21d0_20.subject = .yes) ∧
    review check_496b06ea21d0_20 {e with outcome := f} = ((review check_496b06ea21d0_20 e).1, f check_496b06ea21d0_20.subject) :=
  ⟨recorded_iff check_496b06ea21d0_20 e, outcome_independent check_496b06ea21d0_20 e f⟩
example : tests check_496b06ea21d0_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第三条（节选）　候鸟保护工作遵循政府主导、部门协作、社会参与、严格监管的原则。
制度和政策行动的记录与成效分核
-/
def check_8654a3aeaf9c_3 : Rule :=
  ⟨"候鸟保护工作", ["遵循"], "政府主导、部门协作、社会参与、严格监管的原则"⟩
theorem rule_8654a3aeaf9c_3 (e : Evidence) (f : String → Fact) :
    ((review check_8654a3aeaf9c_3 e).1 = .recorded ↔
      check_8654a3aeaf9c_3.verbs ≠ [] ∧ e.scope check_8654a3aeaf9c_3.context = .yes ∧
      e.sameSubject check_8654a3aeaf9c_3.subject = .yes ∧
      ∀ v ∈ check_8654a3aeaf9c_3.verbs, e.measure v check_8654a3aeaf9c_3.subject = .yes) ∧
    review check_8654a3aeaf9c_3 {e with outcome := f} = ((review check_8654a3aeaf9c_3 e).1, f check_8654a3aeaf9c_3.subject) :=
  ⟨recorded_iff check_8654a3aeaf9c_3 e, outcome_independent check_8654a3aeaf9c_3 e f⟩
example : tests check_8654a3aeaf9c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第二十九条（节选）　本省实行生猪定点屠宰制度。
制度和政策行动的记录与成效分核
-/
def check_e318118f0e45_29 : Rule :=
  ⟨"本省", ["实行"], "生猪定点屠宰制度"⟩
theorem rule_e318118f0e45_29 (e : Evidence) (f : String → Fact) :
    ((review check_e318118f0e45_29 e).1 = .recorded ↔
      check_e318118f0e45_29.verbs ≠ [] ∧ e.scope check_e318118f0e45_29.context = .yes ∧
      e.sameSubject check_e318118f0e45_29.subject = .yes ∧
      ∀ v ∈ check_e318118f0e45_29.verbs, e.measure v check_e318118f0e45_29.subject = .yes) ∧
    review check_e318118f0e45_29 {e with outcome := f} = ((review check_e318118f0e45_29 e).1, f check_e318118f0e45_29.subject) :=
  ⟨recorded_iff check_e318118f0e45_29 e, outcome_independent check_e318118f0e45_29 e f⟩
example : tests check_e318118f0e45_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二条（节选）　代表建议、批评和意见工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民群众最关心最直接最现实的利益问题。
制度和政策行动的记录与成效分核
-/
def check_69e05ddb7c53_2 : Rule :=
  ⟨"代表建议、批评和意见工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民群众最关心最直接最现实的利益问题"⟩
theorem rule_69e05ddb7c53_2 (e : Evidence) (f : String → Fact) :
    ((review check_69e05ddb7c53_2 e).1 = .recorded ↔
      check_69e05ddb7c53_2.verbs ≠ [] ∧ e.scope check_69e05ddb7c53_2.context = .yes ∧
      e.sameSubject check_69e05ddb7c53_2.subject = .yes ∧
      ∀ v ∈ check_69e05ddb7c53_2.verbs, e.measure v check_69e05ddb7c53_2.subject = .yes) ∧
    review check_69e05ddb7c53_2 {e with outcome := f} = ((review check_69e05ddb7c53_2 e).1, f check_69e05ddb7c53_2.subject) :=
  ⟨recorded_iff check_69e05ddb7c53_2 e, outcome_independent check_69e05ddb7c53_2 e f⟩
example : tests check_69e05ddb7c53_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第九条（节选）　古树实行分级保护。
制度和政策行动的记录与成效分核
-/
def check_eebe8a9883e1_9 : Rule :=
  ⟨"古树", ["实行"], "分级保护"⟩
theorem rule_eebe8a9883e1_9 (e : Evidence) (f : String → Fact) :
    ((review check_eebe8a9883e1_9 e).1 = .recorded ↔
      check_eebe8a9883e1_9.verbs ≠ [] ∧ e.scope check_eebe8a9883e1_9.context = .yes ∧
      e.sameSubject check_eebe8a9883e1_9.subject = .yes ∧
      ∀ v ∈ check_eebe8a9883e1_9.verbs, e.measure v check_eebe8a9883e1_9.subject = .yes) ∧
    review check_eebe8a9883e1_9 {e with outcome := f} = ((review check_eebe8a9883e1_9 e).1, f check_eebe8a9883e1_9.subject) :=
  ⟨recorded_iff check_eebe8a9883e1_9 e, outcome_independent check_eebe8a9883e1_9 e f⟩
example : tests check_eebe8a9883e1_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十八条（节选）　代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展专题调研。
制度和政策行动的记录与成效分核
-/
def check_edbfb52739d6_18 : Rule :=
  ⟨"代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，", ["开展"], "专题调研"⟩
theorem rule_edbfb52739d6_18 (e : Evidence) (f : String → Fact) :
    ((review check_edbfb52739d6_18 e).1 = .recorded ↔
      check_edbfb52739d6_18.verbs ≠ [] ∧ e.scope check_edbfb52739d6_18.context = .yes ∧
      e.sameSubject check_edbfb52739d6_18.subject = .yes ∧
      ∀ v ∈ check_edbfb52739d6_18.verbs, e.measure v check_edbfb52739d6_18.subject = .yes) ∧
    review check_edbfb52739d6_18 {e with outcome := f} = ((review check_edbfb52739d6_18 e).1, f check_edbfb52739d6_18.subject) :=
  ⟨recorded_iff check_edbfb52739d6_18 e, outcome_independent check_edbfb52739d6_18 e f⟩
example : tests check_edbfb52739d6_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第三条（节选）　坚持中国共产党对妇女权益保障工作的领导，建立政府主导、各方协同、社会参与的保障妇女权益工作机制。
制度和政策行动的记录与成效分核
-/
def check_59500a935225_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对妇女权益保障工作的领导，建立政府主导、各方协同、社会参与的保障妇女权益工作机制"⟩
theorem rule_59500a935225_3 (e : Evidence) (f : String → Fact) :
    ((review check_59500a935225_3 e).1 = .recorded ↔
      check_59500a935225_3.verbs ≠ [] ∧ e.scope check_59500a935225_3.context = .yes ∧
      e.sameSubject check_59500a935225_3.subject = .yes ∧
      ∀ v ∈ check_59500a935225_3.verbs, e.measure v check_59500a935225_3.subject = .yes) ∧
    review check_59500a935225_3 {e with outcome := f} = ((review check_59500a935225_3 e).1, f check_59500a935225_3.subject) :=
  ⟨recorded_iff check_59500a935225_3 e, outcome_independent check_59500a935225_3 e f⟩
example : tests check_59500a935225_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第七十条（节选）　依法设立道路交通事故社会救助基金。
制度和政策行动的记录与成效分核
-/
def check_618dfc6ecd17_70 : Rule :=
  ⟨"依法", ["设立"], "道路交通事故社会救助基金"⟩
theorem rule_618dfc6ecd17_70 (e : Evidence) (f : String → Fact) :
    ((review check_618dfc6ecd17_70 e).1 = .recorded ↔
      check_618dfc6ecd17_70.verbs ≠ [] ∧ e.scope check_618dfc6ecd17_70.context = .yes ∧
      e.sameSubject check_618dfc6ecd17_70.subject = .yes ∧
      ∀ v ∈ check_618dfc6ecd17_70.verbs, e.measure v check_618dfc6ecd17_70.subject = .yes) ∧
    review check_618dfc6ecd17_70 {e with outcome := f} = ((review check_618dfc6ecd17_70 e).1, f check_618dfc6ecd17_70.subject) :=
  ⟨recorded_iff check_618dfc6ecd17_70 e, outcome_independent check_618dfc6ecd17_70 e f⟩
example : tests check_618dfc6ecd17_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会以及其他社会组织，协助人民政府开展促进就业工作，依法维护劳动者的劳动权利。
制度和政策行动的记录与成效分核
-/
def check_57e3d3b5b0ff_8 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会以及其他社会组织，协助人民政府", ["开展"], "促进就业工作，依法维护劳动者的劳动权利"⟩
theorem rule_57e3d3b5b0ff_8 (e : Evidence) (f : String → Fact) :
    ((review check_57e3d3b5b0ff_8 e).1 = .recorded ↔
      check_57e3d3b5b0ff_8.verbs ≠ [] ∧ e.scope check_57e3d3b5b0ff_8.context = .yes ∧
      e.sameSubject check_57e3d3b5b0ff_8.subject = .yes ∧
      ∀ v ∈ check_57e3d3b5b0ff_8.verbs, e.measure v check_57e3d3b5b0ff_8.subject = .yes) ∧
    review check_57e3d3b5b0ff_8 {e with outcome := f} = ((review check_57e3d3b5b0ff_8 e).1, f check_57e3d3b5b0ff_8.subject) :=
  ⟨recorded_iff check_57e3d3b5b0ff_8 e, outcome_independent check_57e3d3b5b0ff_8 e f⟩
example : tests check_57e3d3b5b0ff_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第三十二条（节选）　创新开发区选人用人机制，鼓励开发区实行档案封存、员额总控、全员聘任、以岗定薪、绩效考核的管理模式，实行按需设岗、竞聘上岗、按岗聘用、合同管理的岗位管理办法。
制度和政策行动的记录与成效分核
-/
def check_6acfc96cd556_32 : Rule :=
  ⟨"创新开发区选人用人机制，", ["鼓励"], "开发区实行档案封存、员额总控、全员聘任、以岗定薪、绩效考核的管理模式，实行按需设岗、竞聘上岗、按岗聘用、合同管理的岗位管理办法"⟩
theorem rule_6acfc96cd556_32 (e : Evidence) (f : String → Fact) :
    ((review check_6acfc96cd556_32 e).1 = .recorded ↔
      check_6acfc96cd556_32.verbs ≠ [] ∧ e.scope check_6acfc96cd556_32.context = .yes ∧
      e.sameSubject check_6acfc96cd556_32.subject = .yes ∧
      ∀ v ∈ check_6acfc96cd556_32.verbs, e.measure v check_6acfc96cd556_32.subject = .yes) ∧
    review check_6acfc96cd556_32 {e with outcome := f} = ((review check_6acfc96cd556_32 e).1, f check_6acfc96cd556_32.subject) :=
  ⟨recorded_iff check_6acfc96cd556_32 e, outcome_independent check_6acfc96cd556_32 e f⟩
example : tests check_6acfc96cd556_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第十五条（节选）　政府非税收入实行执收单位开票、银行代收、财政主管部门监管的收缴分离制度。
制度和政策行动的记录与成效分核
-/
def check_1034aad14dff_15 : Rule :=
  ⟨"政府非税收入", ["实行"], "执收单位开票、银行代收、财政主管部门监管的收缴分离制度"⟩
theorem rule_1034aad14dff_15 (e : Evidence) (f : String → Fact) :
    ((review check_1034aad14dff_15 e).1 = .recorded ↔
      check_1034aad14dff_15.verbs ≠ [] ∧ e.scope check_1034aad14dff_15.context = .yes ∧
      e.sameSubject check_1034aad14dff_15.subject = .yes ∧
      ∀ v ∈ check_1034aad14dff_15.verbs, e.measure v check_1034aad14dff_15.subject = .yes) ∧
    review check_1034aad14dff_15 {e with outcome := f} = ((review check_1034aad14dff_15 e).1, f check_1034aad14dff_15.subject) :=
  ⟨recorded_iff check_1034aad14dff_15 e, outcome_independent check_1034aad14dff_15 e f⟩
example : tests check_1034aad14dff_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第二十条（节选）　鼓励业余无线电爱好者及团体在发生重大自然灾害等紧急情况时提供应急通信服务，并接受无线电管理机构的监督指导。
制度和政策行动的记录与成效分核
-/
def check_7afb6123e475_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "业余无线电爱好者及团体在发生重大自然灾害等紧急情况时提供应急通信服务，并接受无线电管理机构的监督指导"⟩
theorem rule_7afb6123e475_20 (e : Evidence) (f : String → Fact) :
    ((review check_7afb6123e475_20 e).1 = .recorded ↔
      check_7afb6123e475_20.verbs ≠ [] ∧ e.scope check_7afb6123e475_20.context = .yes ∧
      e.sameSubject check_7afb6123e475_20.subject = .yes ∧
      ∀ v ∈ check_7afb6123e475_20.verbs, e.measure v check_7afb6123e475_20.subject = .yes) ∧
    review check_7afb6123e475_20 {e with outcome := f} = ((review check_7afb6123e475_20 e).1, f check_7afb6123e475_20.subject) :=
  ⟨recorded_iff check_7afb6123e475_20 e, outcome_independent check_7afb6123e475_20 e f⟩
example : tests check_7afb6123e475_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第九条（节选）　建立技术创新、专利保护与标准互通支撑机制，支持重大科技成果转化为标准。
制度和政策行动的记录与成效分核
-/
def check_21da0d8f9015_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "技术创新、专利保护与标准互通支撑机制，支持重大科技成果转化为标准"⟩
theorem rule_21da0d8f9015_9 (e : Evidence) (f : String → Fact) :
    ((review check_21da0d8f9015_9 e).1 = .recorded ↔
      check_21da0d8f9015_9.verbs ≠ [] ∧ e.scope check_21da0d8f9015_9.context = .yes ∧
      e.sameSubject check_21da0d8f9015_9.subject = .yes ∧
      ∀ v ∈ check_21da0d8f9015_9.verbs, e.measure v check_21da0d8f9015_9.subject = .yes) ∧
    review check_21da0d8f9015_9 {e with outcome := f} = ((review check_21da0d8f9015_9 e).1, f check_21da0d8f9015_9.subject) :=
  ⟨recorded_iff check_21da0d8f9015_9 e, outcome_independent check_21da0d8f9015_9 e f⟩
example : tests check_21da0d8f9015_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三条（节选）　林业建设实行以营林为基础，普遍护林、大力造林、采育结合、科学经营、永续利用的方针，加强丘陵山区林业建设，发展平原林业，建立森林生态体系和林业产业体系。
制度和政策行动的记录与成效分核
-/
def check_793c1186639c_3 : Rule :=
  ⟨"林业建设", ["实行"], "以营林为基础，普遍护林、大力造林、采育结合、科学经营、永续利用的方针，加强丘陵山区林业建设，发展平原林业，建立森林生态体系和林业产业体系"⟩
theorem rule_793c1186639c_3 (e : Evidence) (f : String → Fact) :
    ((review check_793c1186639c_3 e).1 = .recorded ↔
      check_793c1186639c_3.verbs ≠ [] ∧ e.scope check_793c1186639c_3.context = .yes ∧
      e.sameSubject check_793c1186639c_3.subject = .yes ∧
      ∀ v ∈ check_793c1186639c_3.verbs, e.measure v check_793c1186639c_3.subject = .yes) ∧
    review check_793c1186639c_3 {e with outcome := f} = ((review check_793c1186639c_3 e).1, f check_793c1186639c_3.subject) :=
  ⟨recorded_iff check_793c1186639c_3 e, outcome_independent check_793c1186639c_3 e f⟩
example : tests check_793c1186639c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第五条（节选）　并会同有关部门建立部门联席会议机制，研究解决献血工作中的重大问题。
制度和政策行动的记录与成效分核
-/
def check_4cf6228e3d8f_5 : Rule :=
  ⟨"并会同有关部门", ["建立"], "部门联席会议机制，研究解决献血工作中的重大问题"⟩
theorem rule_4cf6228e3d8f_5 (e : Evidence) (f : String → Fact) :
    ((review check_4cf6228e3d8f_5 e).1 = .recorded ↔
      check_4cf6228e3d8f_5.verbs ≠ [] ∧ e.scope check_4cf6228e3d8f_5.context = .yes ∧
      e.sameSubject check_4cf6228e3d8f_5.subject = .yes ∧
      ∀ v ∈ check_4cf6228e3d8f_5.verbs, e.measure v check_4cf6228e3d8f_5.subject = .yes) ∧
    review check_4cf6228e3d8f_5 {e with outcome := f} = ((review check_4cf6228e3d8f_5 e).1, f check_4cf6228e3d8f_5.subject) :=
  ⟨recorded_iff check_4cf6228e3d8f_5 e, outcome_independent check_4cf6228e3d8f_5 e f⟩
example : tests check_4cf6228e3d8f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第三条（节选）　禁毒工作坚持预防为主、打防结合、综合整治、严格管理的工作原则，实行政府统一领导、部门各负其责、社会广泛参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_e7b1b9dea823_3 : Rule :=
  ⟨"禁毒工作", ["坚持"], "预防为主、打防结合、综合整治、严格管理的工作原则，实行政府统一领导、部门各负其责、社会广泛参与的工作机制"⟩
theorem rule_e7b1b9dea823_3 (e : Evidence) (f : String → Fact) :
    ((review check_e7b1b9dea823_3 e).1 = .recorded ↔
      check_e7b1b9dea823_3.verbs ≠ [] ∧ e.scope check_e7b1b9dea823_3.context = .yes ∧
      e.sameSubject check_e7b1b9dea823_3.subject = .yes ∧
      ∀ v ∈ check_e7b1b9dea823_3.verbs, e.measure v check_e7b1b9dea823_3.subject = .yes) ∧
    review check_e7b1b9dea823_3 {e with outcome := f} = ((review check_e7b1b9dea823_3 e).1, f check_e7b1b9dea823_3.subject) :=
  ⟨recorded_iff check_e7b1b9dea823_3 e, outcome_independent check_e7b1b9dea823_3 e f⟩
example : tests check_e7b1b9dea823_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第三十四条（节选）　鼓励吸毒人员自行到戒毒医疗机构、强制隔离戒毒等场所接受戒毒治疗。
制度和政策行动的记录与成效分核
-/
def check_e7b1b9dea823_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "吸毒人员自行到戒毒医疗机构、强制隔离戒毒等场所接受戒毒治疗"⟩
theorem rule_e7b1b9dea823_34 (e : Evidence) (f : String → Fact) :
    ((review check_e7b1b9dea823_34 e).1 = .recorded ↔
      check_e7b1b9dea823_34.verbs ≠ [] ∧ e.scope check_e7b1b9dea823_34.context = .yes ∧
      e.sameSubject check_e7b1b9dea823_34.subject = .yes ∧
      ∀ v ∈ check_e7b1b9dea823_34.verbs, e.measure v check_e7b1b9dea823_34.subject = .yes) ∧
    review check_e7b1b9dea823_34 {e with outcome := f} = ((review check_e7b1b9dea823_34 e).1, f check_e7b1b9dea823_34.subject) :=
  ⟨recorded_iff check_e7b1b9dea823_34 e, outcome_independent check_e7b1b9dea823_34 e f⟩
example : tests check_e7b1b9dea823_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第二十一条（节选）　统筹规划科学技术研究开发机构的布局，优化调整科学技术研究开发机构规模结构，推进科学技术研究开发机构建立现代院所制度，增强科学技术研究开发机构研究能力，建设具有江西特色和优势的科学技术研究开发机构。
制度和政策行动的记录与成效分核
-/
def check_c0971a342a03_21 : Rule :=
  ⟨"统筹规划科学技术研究开发机构的布局，", ["优化"], "调整科学技术研究开发机构规模结构，推进科学技术研究开发机构建立现代院所制度，增强科学技术研究开发机构研究能力，建设具有江西特色和优势的科学技术研究开发机构"⟩
theorem rule_c0971a342a03_21 (e : Evidence) (f : String → Fact) :
    ((review check_c0971a342a03_21 e).1 = .recorded ↔
      check_c0971a342a03_21.verbs ≠ [] ∧ e.scope check_c0971a342a03_21.context = .yes ∧
      e.sameSubject check_c0971a342a03_21.subject = .yes ∧
      ∀ v ∈ check_c0971a342a03_21.verbs, e.measure v check_c0971a342a03_21.subject = .yes) ∧
    review check_c0971a342a03_21 {e with outcome := f} = ((review check_c0971a342a03_21 e).1, f check_c0971a342a03_21.subject) :=
  ⟨recorded_iff check_c0971a342a03_21 e, outcome_independent check_c0971a342a03_21 e f⟩
example : tests check_c0971a342a03_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第四条（节选）　突发事件应对工作坚持中国共产党的领导，遵循突发事件应对法确定的指导思想、基本原则、工作领导体制、治理体系和工作体系。
制度和政策行动的记录与成效分核
-/
def check_1732def05704_4 : Rule :=
  ⟨"突发事件应对工作", ["坚持"], "中国共产党的领导，遵循突发事件应对法确定的指导思想、基本原则、工作领导体制、治理体系和工作体系"⟩
theorem rule_1732def05704_4 (e : Evidence) (f : String → Fact) :
    ((review check_1732def05704_4 e).1 = .recorded ↔
      check_1732def05704_4.verbs ≠ [] ∧ e.scope check_1732def05704_4.context = .yes ∧
      e.sameSubject check_1732def05704_4.subject = .yes ∧
      ∀ v ∈ check_1732def05704_4.verbs, e.measure v check_1732def05704_4.subject = .yes) ∧
    review check_1732def05704_4 {e with outcome := f} = ((review check_1732def05704_4 e).1, f check_1732def05704_4.subject) :=
  ⟨recorded_iff check_1732def05704_4 e, outcome_independent check_1732def05704_4 e f⟩
example : tests check_1732def05704_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第二十二条（节选）　考核鉴定工作实行质量督导制度。
制度和政策行动的记录与成效分核
-/
def check_1ca409835cf5_22 : Rule :=
  ⟨"考核鉴定工作", ["实行"], "质量督导制度"⟩
theorem rule_1ca409835cf5_22 (e : Evidence) (f : String → Fact) :
    ((review check_1ca409835cf5_22 e).1 = .recorded ↔
      check_1ca409835cf5_22.verbs ≠ [] ∧ e.scope check_1ca409835cf5_22.context = .yes ∧
      e.sameSubject check_1ca409835cf5_22.subject = .yes ∧
      ∀ v ∈ check_1ca409835cf5_22.verbs, e.measure v check_1ca409835cf5_22.subject = .yes) ∧
    review check_1ca409835cf5_22 {e with outcome := f} = ((review check_1ca409835cf5_22 e).1, f check_1ca409835cf5_22.subject) :=
  ⟨recorded_iff check_1ca409835cf5_22 e, outcome_independent check_1ca409835cf5_22 e f⟩
example : tests check_1ca409835cf5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第三条（节选）　行政执法监督工作坚持中国共产党的领导，遵循国务院《行政执法监督条例》确定的工作原则。
制度和政策行动的记录与成效分核
-/
def check_a6f93a69e05a_3 : Rule :=
  ⟨"行政执法监督工作", ["坚持"], "中国共产党的领导，遵循国务院《行政执法监督条例》确定的工作原则"⟩
theorem rule_a6f93a69e05a_3 (e : Evidence) (f : String → Fact) :
    ((review check_a6f93a69e05a_3 e).1 = .recorded ↔
      check_a6f93a69e05a_3.verbs ≠ [] ∧ e.scope check_a6f93a69e05a_3.context = .yes ∧
      e.sameSubject check_a6f93a69e05a_3.subject = .yes ∧
      ∀ v ∈ check_a6f93a69e05a_3.verbs, e.measure v check_a6f93a69e05a_3.subject = .yes) ∧
    review check_a6f93a69e05a_3 {e with outcome := f} = ((review check_a6f93a69e05a_3 e).1, f check_a6f93a69e05a_3.subject) :=
  ⟨recorded_iff check_a6f93a69e05a_3 e, outcome_independent check_a6f93a69e05a_3 e f⟩
example : tests check_a6f93a69e05a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第三条（节选）　鄱阳湖流域总磷污染防治坚持生态优先、绿色发展、预防为主、公众参与、系统治理、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_cee3b18c0e6e_3 : Rule :=
  ⟨"鄱阳湖流域总磷污染防治", ["坚持"], "生态优先、绿色发展、预防为主、公众参与、系统治理、损害担责的原则"⟩
theorem rule_cee3b18c0e6e_3 (e : Evidence) (f : String → Fact) :
    ((review check_cee3b18c0e6e_3 e).1 = .recorded ↔
      check_cee3b18c0e6e_3.verbs ≠ [] ∧ e.scope check_cee3b18c0e6e_3.context = .yes ∧
      e.sameSubject check_cee3b18c0e6e_3.subject = .yes ∧
      ∀ v ∈ check_cee3b18c0e6e_3.verbs, e.measure v check_cee3b18c0e6e_3.subject = .yes) ∧
    review check_cee3b18c0e6e_3 {e with outcome := f} = ((review check_cee3b18c0e6e_3 e).1, f check_cee3b18c0e6e_3.subject) :=
  ⟨recorded_iff check_cee3b18c0e6e_3 e, outcome_independent check_cee3b18c0e6e_3 e f⟩
example : tests check_cee3b18c0e6e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
