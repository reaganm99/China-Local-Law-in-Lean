import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十三条（节选）　加强青海湖流域湿地保护，组织对湿地的综合性调查研究，开展湿地野生动植物种群及生息地的监测。
地方行动与政策成效分开记录
-/
def check_4ca40e61779d_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "青海湖流域湿地保护，组织对湿地的综合性调查研究，开展湿地野生动植物种群及生息地的监测"⟩
theorem rule_4ca40e61779d_23 (e : Evidence) (f : String → Fact) :
    ((review check_4ca40e61779d_23 e).1 = .recorded ↔
      check_4ca40e61779d_23.verbs ≠ [] ∧ e.scope check_4ca40e61779d_23.context = .yes ∧
      e.sameSubject check_4ca40e61779d_23.subject = .yes ∧
      ∀ v ∈ check_4ca40e61779d_23.verbs, e.measure v check_4ca40e61779d_23.subject = .yes) ∧
    review check_4ca40e61779d_23 {e with outcome := f} = ((review check_4ca40e61779d_23 e).1, f check_4ca40e61779d_23.subject) :=
  ⟨recorded_iff check_4ca40e61779d_23 e, outcome_independent check_4ca40e61779d_23 e f⟩
example : tests check_4ca40e61779d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第十三条（节选）　高等学校、科研机构加强职务发明的规范管理，建立健全专利转化的尽职免责和容错机制。
地方行动与政策成效分开记录
-/
def check_aeb4c8f906f4_13 : Rule :=
  ⟨"高等学校、科研机构", ["加强"], "职务发明的规范管理，建立健全专利转化的尽职免责和容错机制"⟩
theorem rule_aeb4c8f906f4_13 (e : Evidence) (f : String → Fact) :
    ((review check_aeb4c8f906f4_13 e).1 = .recorded ↔
      check_aeb4c8f906f4_13.verbs ≠ [] ∧ e.scope check_aeb4c8f906f4_13.context = .yes ∧
      e.sameSubject check_aeb4c8f906f4_13.subject = .yes ∧
      ∀ v ∈ check_aeb4c8f906f4_13.verbs, e.measure v check_aeb4c8f906f4_13.subject = .yes) ∧
    review check_aeb4c8f906f4_13 {e with outcome := f} = ((review check_aeb4c8f906f4_13 e).1, f check_aeb4c8f906f4_13.subject) :=
  ⟨recorded_iff check_aeb4c8f906f4_13 e, outcome_independent check_aeb4c8f906f4_13 e f⟩
example : tests check_aeb4c8f906f4_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第四十条（节选）　加强社会公德、职业道德、家庭美德、个人品德教育，注重发挥家庭家教家风在乡村治理中的重要作用，强化农民的社会责任意识、规则意识、集体意识、主人翁意识，建立乡村道德激励约束机制。
地方行动与政策成效分开记录
-/
def check_442e73224606_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "社会公德、职业道德、家庭美德、个人品德教育，注重发挥家庭家教家风在乡村治理中的重要作用，强化农民的社会责任意识、规则意识、集体意识、主人翁意识，建立乡村道德激励约束机制"⟩
theorem rule_442e73224606_40 (e : Evidence) (f : String → Fact) :
    ((review check_442e73224606_40 e).1 = .recorded ↔
      check_442e73224606_40.verbs ≠ [] ∧ e.scope check_442e73224606_40.context = .yes ∧
      e.sameSubject check_442e73224606_40.subject = .yes ∧
      ∀ v ∈ check_442e73224606_40.verbs, e.measure v check_442e73224606_40.subject = .yes) ∧
    review check_442e73224606_40 {e with outcome := f} = ((review check_442e73224606_40 e).1, f check_442e73224606_40.subject) :=
  ⟨recorded_iff check_442e73224606_40 e, outcome_independent check_442e73224606_40 e f⟩
example : tests check_442e73224606_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第四十一条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，坚持县乡村三级联动，发挥群众参与乡村治理的主体作用，提高乡村治理效能。
地方行动与政策成效分开记录
-/
def check_442e73224606_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，坚持县乡村三级联动，发挥群众参与乡村治理的主体作用，提高乡村治理效能"⟩
theorem rule_442e73224606_41 (e : Evidence) (f : String → Fact) :
    ((review check_442e73224606_41 e).1 = .recorded ↔
      check_442e73224606_41.verbs ≠ [] ∧ e.scope check_442e73224606_41.context = .yes ∧
      e.sameSubject check_442e73224606_41.subject = .yes ∧
      ∀ v ∈ check_442e73224606_41.verbs, e.measure v check_442e73224606_41.subject = .yes) ∧
    review check_442e73224606_41 {e with outcome := f} = ((review check_442e73224606_41 e).1, f check_442e73224606_41.subject) :=
  ⟨recorded_iff check_442e73224606_41 e, outcome_independent check_442e73224606_41 e f⟩
example : tests check_442e73224606_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_e2000a668a9f_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_e2000a668a9f_2 (e : Evidence) (f : String → Fact) :
    ((review check_e2000a668a9f_2 e).1 = .recorded ↔
      check_e2000a668a9f_2.verbs ≠ [] ∧ e.scope check_e2000a668a9f_2.context = .yes ∧
      e.sameSubject check_e2000a668a9f_2.subject = .yes ∧
      ∀ v ∈ check_e2000a668a9f_2.verbs, e.measure v check_e2000a668a9f_2.subject = .yes) ∧
    review check_e2000a668a9f_2 {e with outcome := f} = ((review check_e2000a668a9f_2 e).1, f check_e2000a668a9f_2.subject) :=
  ⟨recorded_iff check_e2000a668a9f_2 e, outcome_independent check_e2000a668a9f_2 e f⟩
example : tests check_e2000a668a9f_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_b84ce2eb02a2_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_b84ce2eb02a2_2 (e : Evidence) (f : String → Fact) :
    ((review check_b84ce2eb02a2_2 e).1 = .recorded ↔
      check_b84ce2eb02a2_2.verbs ≠ [] ∧ e.scope check_b84ce2eb02a2_2.context = .yes ∧
      e.sameSubject check_b84ce2eb02a2_2.subject = .yes ∧
      ∀ v ∈ check_b84ce2eb02a2_2.verbs, e.measure v check_b84ce2eb02a2_2.subject = .yes) ∧
    review check_b84ce2eb02a2_2 {e with outcome := f} = ((review check_b84ce2eb02a2_2 e).1, f check_b84ce2eb02a2_2.subject) :=
  ⟨recorded_iff check_b84ce2eb02a2_2 e, outcome_independent check_b84ce2eb02a2_2 e f⟩
example : tests check_b84ce2eb02a2_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_b84ce2eb02a2_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_b84ce2eb02a2_3 (e : Evidence) (f : String → Fact) :
    ((review check_b84ce2eb02a2_3 e).1 = .recorded ↔
      check_b84ce2eb02a2_3.verbs ≠ [] ∧ e.scope check_b84ce2eb02a2_3.context = .yes ∧
      e.sameSubject check_b84ce2eb02a2_3.subject = .yes ∧
      ∀ v ∈ check_b84ce2eb02a2_3.verbs, e.measure v check_b84ce2eb02a2_3.subject = .yes) ∧
    review check_b84ce2eb02a2_3 {e with outcome := f} = ((review check_b84ce2eb02a2_3 e).1, f check_b84ce2eb02a2_3.subject) :=
  ⟨recorded_iff check_b84ce2eb02a2_3 e, outcome_independent check_b84ce2eb02a2_3 e f⟩
example : tests check_b84ce2eb02a2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第九条（节选）　建立国有资产子报告机制。
地方行动与政策成效分开记录
-/
def check_cf03917619ca_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "国有资产子报告机制"⟩
theorem rule_cf03917619ca_9 (e : Evidence) (f : String → Fact) :
    ((review check_cf03917619ca_9 e).1 = .recorded ↔
      check_cf03917619ca_9.verbs ≠ [] ∧ e.scope check_cf03917619ca_9.context = .yes ∧
      e.sameSubject check_cf03917619ca_9.subject = .yes ∧
      ∀ v ∈ check_cf03917619ca_9.verbs, e.measure v check_cf03917619ca_9.subject = .yes) ∧
    review check_cf03917619ca_9 {e with outcome := f} = ((review check_cf03917619ca_9 e).1, f check_cf03917619ca_9.subject) :=
  ⟨recorded_iff check_cf03917619ca_9 e, outcome_independent check_cf03917619ca_9 e f⟩
example : tests check_cf03917619ca_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第五条（节选）　促进民族团结进步是全社会的共同责任，实行党委领导、政府负责、各部门各单位协同配合、社会各界广泛参与的工作机制。
地方行动与政策成效分开记录
-/
def check_6692b44af5fb_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "民族团结进步是全社会的共同责任，实行党委领导、政府负责、各部门各单位协同配合、社会各界广泛参与的工作机制"⟩
theorem rule_6692b44af5fb_5 (e : Evidence) (f : String → Fact) :
    ((review check_6692b44af5fb_5 e).1 = .recorded ↔
      check_6692b44af5fb_5.verbs ≠ [] ∧ e.scope check_6692b44af5fb_5.context = .yes ∧
      e.sameSubject check_6692b44af5fb_5.subject = .yes ∧
      ∀ v ∈ check_6692b44af5fb_5.verbs, e.measure v check_6692b44af5fb_5.subject = .yes) ∧
    review check_6692b44af5fb_5 {e with outcome := f} = ((review check_6692b44af5fb_5 e).1, f check_6692b44af5fb_5.subject) :=
  ⟨recorded_iff check_6692b44af5fb_5 e, outcome_independent check_6692b44af5fb_5 e f⟩
example : tests check_6692b44af5fb_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第八条（节选）　鼓励社会力量参与全民健身设施的建设、管理和运营，举办全民健身活动，兴办体育社会组织，开展科学健身指导，提供全民健身市场化产品和服务，对全民健身事业进行捐赠和赞助。
地方行动与政策成效分开记录
-/
def check_525242599ec7_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会力量参与全民健身设施的建设、管理和运营，举办全民健身活动，兴办体育社会组织，开展科学健身指导，提供全民健身市场化产品和服务，对全民健身事业进行捐赠和赞助"⟩
theorem rule_525242599ec7_8 (e : Evidence) (f : String → Fact) :
    ((review check_525242599ec7_8 e).1 = .recorded ↔
      check_525242599ec7_8.verbs ≠ [] ∧ e.scope check_525242599ec7_8.context = .yes ∧
      e.sameSubject check_525242599ec7_8.subject = .yes ∧
      ∀ v ∈ check_525242599ec7_8.verbs, e.measure v check_525242599ec7_8.subject = .yes) ∧
    review check_525242599ec7_8 {e with outcome := f} = ((review check_525242599ec7_8 e).1, f check_525242599ec7_8.subject) :=
  ⟨recorded_iff check_525242599ec7_8 e, outcome_independent check_525242599ec7_8 e f⟩
example : tests check_525242599ec7_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第十九条（节选）　实行男女同工同酬。
地方行动与政策成效分开记录
-/
def check_dfad5a081c20_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "男女同工同酬"⟩
theorem rule_dfad5a081c20_19 (e : Evidence) (f : String → Fact) :
    ((review check_dfad5a081c20_19 e).1 = .recorded ↔
      check_dfad5a081c20_19.verbs ≠ [] ∧ e.scope check_dfad5a081c20_19.context = .yes ∧
      e.sameSubject check_dfad5a081c20_19.subject = .yes ∧
      ∀ v ∈ check_dfad5a081c20_19.verbs, e.measure v check_dfad5a081c20_19.subject = .yes) ∧
    review check_dfad5a081c20_19 {e with outcome := f} = ((review check_dfad5a081c20_19 e).1, f check_dfad5a081c20_19.subject) :=
  ⟨recorded_iff check_dfad5a081c20_19 e, outcome_independent check_dfad5a081c20_19 e f⟩
example : tests check_dfad5a081c20_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第十条（节选）　实行母婴保健技术服务执业许可证制度。
地方行动与政策成效分开记录
-/
def check_6fb228e6e27c_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "母婴保健技术服务执业许可证制度"⟩
theorem rule_6fb228e6e27c_10 (e : Evidence) (f : String → Fact) :
    ((review check_6fb228e6e27c_10 e).1 = .recorded ↔
      check_6fb228e6e27c_10.verbs ≠ [] ∧ e.scope check_6fb228e6e27c_10.context = .yes ∧
      e.sameSubject check_6fb228e6e27c_10.subject = .yes ∧
      ∀ v ∈ check_6fb228e6e27c_10.verbs, e.measure v check_6fb228e6e27c_10.subject = .yes) ∧
    review check_6fb228e6e27c_10 {e with outcome := f} = ((review check_6fb228e6e27c_10 e).1, f check_6fb228e6e27c_10.subject) :=
  ⟨recorded_iff check_6fb228e6e27c_10 e, outcome_independent check_6fb228e6e27c_10 e f⟩
example : tests check_6fb228e6e27c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第六条（节选）　县级以上红十字会支持和指导机关、企事业单位、乡镇、街道、村、社区、学校、医疗机构和其他社会组织建立红十字基层组织、发展红十字志愿者队伍，依法开展红十字工作。
地方行动与政策成效分开记录
-/
def check_47495c5b81e5_6 : Rule :=
  ⟨"县级以上红十字会支持和指导机关、企事业单位、乡镇、街道、村、社区、学校、医疗机构和其他社会组织", ["建立"], "红十字基层组织、发展红十字志愿者队伍，依法开展红十字工作"⟩
theorem rule_47495c5b81e5_6 (e : Evidence) (f : String → Fact) :
    ((review check_47495c5b81e5_6 e).1 = .recorded ↔
      check_47495c5b81e5_6.verbs ≠ [] ∧ e.scope check_47495c5b81e5_6.context = .yes ∧
      e.sameSubject check_47495c5b81e5_6.subject = .yes ∧
      ∀ v ∈ check_47495c5b81e5_6.verbs, e.measure v check_47495c5b81e5_6.subject = .yes) ∧
    review check_47495c5b81e5_6 {e with outcome := f} = ((review check_47495c5b81e5_6 e).1, f check_47495c5b81e5_6.subject) :=
  ⟨recorded_iff check_47495c5b81e5_6 e, outcome_independent check_47495c5b81e5_6 e f⟩
example : tests check_47495c5b81e5_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第二十七条（节选）　实行草畜平衡制度，逐步实施草畜平衡的各项措施。
地方行动与政策成效分开记录
-/
def check_d4ff5d87c899_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "草畜平衡制度，逐步实施草畜平衡的各项措施"⟩
theorem rule_d4ff5d87c899_27 (e : Evidence) (f : String → Fact) :
    ((review check_d4ff5d87c899_27 e).1 = .recorded ↔
      check_d4ff5d87c899_27.verbs ≠ [] ∧ e.scope check_d4ff5d87c899_27.context = .yes ∧
      e.sameSubject check_d4ff5d87c899_27.subject = .yes ∧
      ∀ v ∈ check_d4ff5d87c899_27.verbs, e.measure v check_d4ff5d87c899_27.subject = .yes) ∧
    review check_d4ff5d87c899_27 {e with outcome := f} = ((review check_d4ff5d87c899_27 e).1, f check_d4ff5d87c899_27.subject) :=
  ⟨recorded_iff check_d4ff5d87c899_27 e, outcome_independent check_d4ff5d87c899_27 e f⟩
example : tests check_d4ff5d87c899_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第二十五条（节选）　推行河长制湖长制工作述职制度，总河长湖长审阅或者适时听取本级责任河长湖长、河长制湖长制责任单位主要负责同志和下一级总河长湖长的履职情况报告。
地方行动与政策成效分开记录
-/
def check_64ca5f05315d_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "河长制湖长制工作述职制度，总河长湖长审阅或者适时听取本级责任河长湖长、河长制湖长制责任单位主要负责同志和下一级总河长湖长的履职情况报告"⟩
theorem rule_64ca5f05315d_25 (e : Evidence) (f : String → Fact) :
    ((review check_64ca5f05315d_25 e).1 = .recorded ↔
      check_64ca5f05315d_25.verbs ≠ [] ∧ e.scope check_64ca5f05315d_25.context = .yes ∧
      e.sameSubject check_64ca5f05315d_25.subject = .yes ∧
      ∀ v ∈ check_64ca5f05315d_25.verbs, e.measure v check_64ca5f05315d_25.subject = .yes) ∧
    review check_64ca5f05315d_25 {e with outcome := f} = ((review check_64ca5f05315d_25 e).1, f check_64ca5f05315d_25.subject) :=
  ⟨recorded_iff check_64ca5f05315d_25 e, outcome_independent check_64ca5f05315d_25 e f⟩
example : tests check_64ca5f05315d_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第三十四条（节选）　推行电器电子、铅蓄电池、车用动力电池等产品的生产者责任延伸制度。
地方行动与政策成效分开记录
-/
def check_a8790f13aa39_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "电器电子、铅蓄电池、车用动力电池等产品的生产者责任延伸制度"⟩
theorem rule_a8790f13aa39_34 (e : Evidence) (f : String → Fact) :
    ((review check_a8790f13aa39_34 e).1 = .recorded ↔
      check_a8790f13aa39_34.verbs ≠ [] ∧ e.scope check_a8790f13aa39_34.context = .yes ∧
      e.sameSubject check_a8790f13aa39_34.subject = .yes ∧
      ∀ v ∈ check_a8790f13aa39_34.verbs, e.measure v check_a8790f13aa39_34.subject = .yes) ∧
    review check_a8790f13aa39_34 {e with outcome := f} = ((review check_a8790f13aa39_34 e).1, f check_a8790f13aa39_34.subject) :=
  ⟨recorded_iff check_a8790f13aa39_34 e, outcome_independent check_a8790f13aa39_34 e f⟩
example : tests check_a8790f13aa39_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十八条（节选）　鼓励和支持枸杞生产经营者进行技术创新、设备更新、工艺提升，加大研发力度，优化加工品结构，开展枸杞精深加工，延伸枸杞产业链和价值链，实现枸杞加工转化增值。
同一事项的两项地方行动记录
-/
def check_bc22e5c01edd_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "枸杞生产经营者进行技术创新、设备更新、工艺提升，加大研发力度，优化加工品结构，开展枸杞精深加工，延伸枸杞产业链和价值链，实现枸杞加工转化增值"⟩
theorem rule_bc22e5c01edd_18 (e : Evidence) (f : String → Fact) :
    ((review check_bc22e5c01edd_18 e).1 = .recorded ↔
      check_bc22e5c01edd_18.verbs ≠ [] ∧ e.scope check_bc22e5c01edd_18.context = .yes ∧
      e.sameSubject check_bc22e5c01edd_18.subject = .yes ∧
      ∀ v ∈ check_bc22e5c01edd_18.verbs, e.measure v check_bc22e5c01edd_18.subject = .yes) ∧
    review check_bc22e5c01edd_18 {e with outcome := f} = ((review check_bc22e5c01edd_18 e).1, f check_bc22e5c01edd_18.subject) :=
  ⟨recorded_iff check_bc22e5c01edd_18 e, outcome_independent check_bc22e5c01edd_18 e f⟩
example : tests check_bc22e5c01edd_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第二十四条（节选）　鼓励枸杞生产经营者在枸杞及其制品包装上使用防伪查询技术。
地方行动与政策成效分开记录
-/
def check_bc22e5c01edd_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "枸杞生产经营者在枸杞及其制品包装上使用防伪查询技术"⟩
theorem rule_bc22e5c01edd_24 (e : Evidence) (f : String → Fact) :
    ((review check_bc22e5c01edd_24 e).1 = .recorded ↔
      check_bc22e5c01edd_24.verbs ≠ [] ∧ e.scope check_bc22e5c01edd_24.context = .yes ∧
      e.sameSubject check_bc22e5c01edd_24.subject = .yes ∧
      ∀ v ∈ check_bc22e5c01edd_24.verbs, e.measure v check_bc22e5c01edd_24.subject = .yes) ∧
    review check_bc22e5c01edd_24 {e with outcome := f} = ((review check_bc22e5c01edd_24 e).1, f check_bc22e5c01edd_24.subject) :=
  ⟨recorded_iff check_bc22e5c01edd_24 e, outcome_independent check_bc22e5c01edd_24 e f⟩
example : tests check_bc22e5c01edd_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第五条（节选）　开展法制宣传教育是全社会的共同责任。
地方行动与政策成效分开记录
-/
def check_f407cb3cd8e6_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "法制宣传教育是全社会的共同责任"⟩
theorem rule_f407cb3cd8e6_5 (e : Evidence) (f : String → Fact) :
    ((review check_f407cb3cd8e6_5 e).1 = .recorded ↔
      check_f407cb3cd8e6_5.verbs ≠ [] ∧ e.scope check_f407cb3cd8e6_5.context = .yes ∧
      e.sameSubject check_f407cb3cd8e6_5.subject = .yes ∧
      ∀ v ∈ check_f407cb3cd8e6_5.verbs, e.measure v check_f407cb3cd8e6_5.subject = .yes) ∧
    review check_f407cb3cd8e6_5 {e with outcome := f} = ((review check_f407cb3cd8e6_5 e).1, f check_f407cb3cd8e6_5.subject) :=
  ⟨recorded_iff check_f407cb3cd8e6_5 e, outcome_independent check_f407cb3cd8e6_5 e f⟩
example : tests check_f407cb3cd8e6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第五条（节选）　鼓励和支持企业事业单位、社会组织和个人等社会力量，依法通过向省法律援助基金会捐赠等方式为法律援助事业提供支持；
同一事项的两项地方行动记录
-/
def check_b5aace081283_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "企业事业单位、社会组织和个人等社会力量，依法通过向省法律援助基金会捐赠等方式为法律援助事业提供支持"⟩
theorem rule_b5aace081283_5 (e : Evidence) (f : String → Fact) :
    ((review check_b5aace081283_5 e).1 = .recorded ↔
      check_b5aace081283_5.verbs ≠ [] ∧ e.scope check_b5aace081283_5.context = .yes ∧
      e.sameSubject check_b5aace081283_5.subject = .yes ∧
      ∀ v ∈ check_b5aace081283_5.verbs, e.measure v check_b5aace081283_5.subject = .yes) ∧
    review check_b5aace081283_5 {e with outcome := f} = ((review check_b5aace081283_5 e).1, f check_b5aace081283_5.subject) :=
  ⟨recorded_iff check_b5aace081283_5 e, outcome_independent check_b5aace081283_5 e f⟩
example : tests check_b5aace081283_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第十六条（节选）　县级以上人民政府及其有关部门支持农村地区因地制宜开发风能、太阳能、地热能、生物质能等清洁能源项目，鼓励农村集体经济组织依法利用存量集体土地通过作价入股、收益共享等方式，参与清洁能源项目开发。
地方行动与政策成效分开记录
-/
def check_949359fca10f_16 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["支持"], "农村地区因地制宜开发风能、太阳能、地热能、生物质能等清洁能源项目，鼓励农村集体经济组织依法利用存量集体土地通过作价入股、收益共享等方式，参与清洁能源项目开发"⟩
theorem rule_949359fca10f_16 (e : Evidence) (f : String → Fact) :
    ((review check_949359fca10f_16 e).1 = .recorded ↔
      check_949359fca10f_16.verbs ≠ [] ∧ e.scope check_949359fca10f_16.context = .yes ∧
      e.sameSubject check_949359fca10f_16.subject = .yes ∧
      ∀ v ∈ check_949359fca10f_16.verbs, e.measure v check_949359fca10f_16.subject = .yes) ∧
    review check_949359fca10f_16 {e with outcome := f} = ((review check_949359fca10f_16 e).1, f check_949359fca10f_16.subject) :=
  ⟨recorded_iff check_949359fca10f_16 e, outcome_independent check_949359fca10f_16 e f⟩
example : tests check_949359fca10f_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第十七条（节选）　县级以上人民政府及其有关部门支持绿氢项目开发，推动相关核心技术创新，推进关键装备产业化、储运多元化以及绿氢在交通、冶金、化工等领域的应用，促进绿氢产业规模化发展。
地方行动与政策成效分开记录
-/
def check_949359fca10f_17 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["支持"], "绿氢项目开发，推动相关核心技术创新，推进关键装备产业化、储运多元化以及绿氢在交通、冶金、化工等领域的应用，促进绿氢产业规模化发展"⟩
theorem rule_949359fca10f_17 (e : Evidence) (f : String → Fact) :
    ((review check_949359fca10f_17 e).1 = .recorded ↔
      check_949359fca10f_17.verbs ≠ [] ∧ e.scope check_949359fca10f_17.context = .yes ∧
      e.sameSubject check_949359fca10f_17.subject = .yes ∧
      ∀ v ∈ check_949359fca10f_17.verbs, e.measure v check_949359fca10f_17.subject = .yes) ∧
    review check_949359fca10f_17 {e with outcome := f} = ((review check_949359fca10f_17 e).1, f check_949359fca10f_17.subject) :=
  ⟨recorded_iff check_949359fca10f_17 e, outcome_independent check_949359fca10f_17 e f⟩
example : tests check_949359fca10f_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第二十七条（节选）　建立健全政府主导、企业和社会参与、市场化运作、可持续的生态保护补偿机制，鼓励利用市场机制推进生态环境保护，实现可持续发展。
地方行动与政策成效分开记录
-/
def check_d11045ed66cf_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "政府主导、企业和社会参与、市场化运作、可持续的生态保护补偿机制，鼓励利用市场机制推进生态环境保护，实现可持续发展"⟩
theorem rule_d11045ed66cf_27 (e : Evidence) (f : String → Fact) :
    ((review check_d11045ed66cf_27 e).1 = .recorded ↔
      check_d11045ed66cf_27.verbs ≠ [] ∧ e.scope check_d11045ed66cf_27.context = .yes ∧
      e.sameSubject check_d11045ed66cf_27.subject = .yes ∧
      ∀ v ∈ check_d11045ed66cf_27.verbs, e.measure v check_d11045ed66cf_27.subject = .yes) ∧
    review check_d11045ed66cf_27 {e with outcome := f} = ((review check_d11045ed66cf_27 e).1, f check_d11045ed66cf_27.subject) :=
  ⟨recorded_iff check_d11045ed66cf_27 e, outcome_independent check_d11045ed66cf_27 e f⟩
example : tests check_d11045ed66cf_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第三十二条（节选）　各级人民政府和有关部门开展各种形式的健康教育，普及老年保健知识和中医药健康养生文化知识，提高老年人健康素养。
地方行动与政策成效分开记录
-/
def check_c62b7ada4f1a_32 : Rule :=
  ⟨"各级人民政府和有关部门", ["开展"], "各种形式的健康教育，普及老年保健知识和中医药健康养生文化知识，提高老年人健康素养"⟩
theorem rule_c62b7ada4f1a_32 (e : Evidence) (f : String → Fact) :
    ((review check_c62b7ada4f1a_32 e).1 = .recorded ↔
      check_c62b7ada4f1a_32.verbs ≠ [] ∧ e.scope check_c62b7ada4f1a_32.context = .yes ∧
      e.sameSubject check_c62b7ada4f1a_32.subject = .yes ∧
      ∀ v ∈ check_c62b7ada4f1a_32.verbs, e.measure v check_c62b7ada4f1a_32.subject = .yes) ∧
    review check_c62b7ada4f1a_32 {e with outcome := f} = ((review check_c62b7ada4f1a_32 e).1, f check_c62b7ada4f1a_32.subject) :=
  ⟨recorded_iff check_c62b7ada4f1a_32 e, outcome_independent check_c62b7ada4f1a_32 e f⟩
example : tests check_c62b7ada4f1a_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
