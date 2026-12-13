import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第七条（节选）　自贸试验区应当统筹发展和安全、开放和安全的关系，建立健全涵盖外商投资、金融、贸易和数据等的风险预警机制，加强对重大或者系统性风险的防范。
工作措施与目标分列核对
-/
def check_d2f6b02d9abf_7 : Rule :=
  ⟨"自贸试验区应当", ["统筹"], "发展和安全、开放和安全的关系，建立健全涵盖外商投资、金融、贸易和数据等的风险预警机制，加强对重大或者系统性风险的防范"⟩
theorem rule_d2f6b02d9abf_7 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_7 e).1 = .recorded ↔
      check_d2f6b02d9abf_7.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_7.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_7.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_7.verbs, e.measure v check_d2f6b02d9abf_7.subject = .yes) ∧
    review check_d2f6b02d9abf_7 {e with outcome := f} = ((review check_d2f6b02d9abf_7 e).1, f check_d2f6b02d9abf_7.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_7 e, outcome_independent check_d2f6b02d9abf_7 e f⟩
example : tests check_d2f6b02d9abf_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第九条（节选）　省人民政府完善以支持改革创新为导向的考核评价体系，将片区所在市人民政府支持自贸试验区建设发展的相关工作纳入绩效考评管理范围。
工作措施与目标分列核对
-/
def check_d2f6b02d9abf_9 : Rule :=
  ⟨"省人民政府", ["完善"], "以支持改革创新为导向的考核评价体系，将片区所在市人民政府支持自贸试验区建设发展的相关工作纳入绩效考评管理范围"⟩
theorem rule_d2f6b02d9abf_9 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_9 e).1 = .recorded ↔
      check_d2f6b02d9abf_9.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_9.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_9.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_9.verbs, e.measure v check_d2f6b02d9abf_9.subject = .yes) ∧
    review check_d2f6b02d9abf_9 {e with outcome := f} = ((review check_d2f6b02d9abf_9 e).1, f check_d2f6b02d9abf_9.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_9 e, outcome_independent check_d2f6b02d9abf_9 e f⟩
example : tests check_d2f6b02d9abf_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十条（节选）　鼓励自贸试验区内投资者开展多种形式的境外投资。
工作措施与目标分列核对
-/
def check_d2f6b02d9abf_20 : Rule :=
  ⟨"", ["鼓励"], "自贸试验区内投资者开展多种形式的境外投资"⟩
theorem rule_d2f6b02d9abf_20 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_20 e).1 = .recorded ↔
      check_d2f6b02d9abf_20.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_20.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_20.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_20.verbs, e.measure v check_d2f6b02d9abf_20.subject = .yes) ∧
    review check_d2f6b02d9abf_20 {e with outcome := f} = ((review check_d2f6b02d9abf_20 e).1, f check_d2f6b02d9abf_20.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_20 e, outcome_independent check_d2f6b02d9abf_20 e f⟩
example : tests check_d2f6b02d9abf_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十八条（节选）　支持省内律师事务所与香港、澳门律师事务所设立合伙联营律师事务所，鼓励省内律师事务所与香港、澳门律师事务所以及外国律师事务所开展合作。
工作措施与目标分列核对
-/
def check_d2f6b02d9abf_58 : Rule :=
  ⟨"", ["支持"], "省内律师事务所与香港、澳门律师事务所设立合伙联营律师事务所，鼓励省内律师事务所与香港、澳门律师事务所以及外国律师事务所开展合作"⟩
theorem rule_d2f6b02d9abf_58 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_58 e).1 = .recorded ↔
      check_d2f6b02d9abf_58.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_58.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_58.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_58.verbs, e.measure v check_d2f6b02d9abf_58.subject = .yes) ∧
    review check_d2f6b02d9abf_58 {e with outcome := f} = ((review check_d2f6b02d9abf_58 e).1, f check_d2f6b02d9abf_58.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_58 e, outcome_independent check_d2f6b02d9abf_58 e f⟩
example : tests check_d2f6b02d9abf_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第二十六条（节选）　鼓励中央垂直管理部门的政务服务事项进入所在地综合性政务服务中心集中办理。
工作措施与目标分列核对
-/
def check_383ee5cc2574_26 : Rule :=
  ⟨"", ["鼓励"], "中央垂直管理部门的政务服务事项进入所在地综合性政务服务中心集中办理"⟩
theorem rule_383ee5cc2574_26 (e : Evidence) (f : String → Fact) :
    ((review check_383ee5cc2574_26 e).1 = .recorded ↔
      check_383ee5cc2574_26.verbs ≠ [] ∧ e.scope check_383ee5cc2574_26.context = .yes ∧
      e.sameSubject check_383ee5cc2574_26.subject = .yes ∧
      ∀ v ∈ check_383ee5cc2574_26.verbs, e.measure v check_383ee5cc2574_26.subject = .yes) ∧
    review check_383ee5cc2574_26 {e with outcome := f} = ((review check_383ee5cc2574_26 e).1, f check_383ee5cc2574_26.subject) :=
  ⟨recorded_iff check_383ee5cc2574_26 e, outcome_independent check_383ee5cc2574_26 e f⟩
example : tests check_383ee5cc2574_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第三条（节选）　鼓励农民利用当地产业优势依法创办农民专业合作社，鼓励有资金、技术、产业等优势的企业以及其他经济组织和个人依法加入农民专业合作社。
工作措施与目标分列核对
-/
def check_f303f6afd141_3 : Rule :=
  ⟨"", ["鼓励"], "农民利用当地产业优势依法创办农民专业合作社，鼓励有资金、技术、产业等优势的企业以及其他经济组织和个人依法加入农民专业合作社"⟩
theorem rule_f303f6afd141_3 (e : Evidence) (f : String → Fact) :
    ((review check_f303f6afd141_3 e).1 = .recorded ↔
      check_f303f6afd141_3.verbs ≠ [] ∧ e.scope check_f303f6afd141_3.context = .yes ∧
      e.sameSubject check_f303f6afd141_3.subject = .yes ∧
      ∀ v ∈ check_f303f6afd141_3.verbs, e.measure v check_f303f6afd141_3.subject = .yes) ∧
    review check_f303f6afd141_3 {e with outcome := f} = ((review check_f303f6afd141_3 e).1, f check_f303f6afd141_3.subject) :=
  ⟨recorded_iff check_f303f6afd141_3 e, outcome_independent check_f303f6afd141_3 e f⟩
example : tests check_f303f6afd141_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第二十八条（节选）　上级人民政府支持民族自治地方加强体育设施建设，开展民族传统体育活动，进行体育交流和协作。
工作措施与目标分列核对
-/
def check_643b93908dd5_28 : Rule :=
  ⟨"上级人民政府", ["支持"], "民族自治地方加强体育设施建设，开展民族传统体育活动，进行体育交流和协作"⟩
theorem rule_643b93908dd5_28 (e : Evidence) (f : String → Fact) :
    ((review check_643b93908dd5_28 e).1 = .recorded ↔
      check_643b93908dd5_28.verbs ≠ [] ∧ e.scope check_643b93908dd5_28.context = .yes ∧
      e.sameSubject check_643b93908dd5_28.subject = .yes ∧
      ∀ v ∈ check_643b93908dd5_28.verbs, e.measure v check_643b93908dd5_28.subject = .yes) ∧
    review check_643b93908dd5_28 {e with outcome := f} = ((review check_643b93908dd5_28 e).1, f check_643b93908dd5_28.subject) :=
  ⟨recorded_iff check_643b93908dd5_28 e, outcome_independent check_643b93908dd5_28 e f⟩
example : tests check_643b93908dd5_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第十条（节选）　鼓励保险机构根据居民自建房安全管理需要开发保险品种，鼓励居民自建房使用安全责任人购买房屋安全保险。
工作措施与目标分列核对
-/
def check_908427f30307_10 : Rule :=
  ⟨"", ["鼓励"], "保险机构根据居民自建房安全管理需要开发保险品种，鼓励居民自建房使用安全责任人购买房屋安全保险"⟩
theorem rule_908427f30307_10 (e : Evidence) (f : String → Fact) :
    ((review check_908427f30307_10 e).1 = .recorded ↔
      check_908427f30307_10.verbs ≠ [] ∧ e.scope check_908427f30307_10.context = .yes ∧
      e.sameSubject check_908427f30307_10.subject = .yes ∧
      ∀ v ∈ check_908427f30307_10.verbs, e.measure v check_908427f30307_10.subject = .yes) ∧
    review check_908427f30307_10 {e with outcome := f} = ((review check_908427f30307_10 e).1, f check_908427f30307_10.subject) :=
  ⟨recorded_iff check_908427f30307_10 e, outcome_independent check_908427f30307_10 e f⟩
example : tests check_908427f30307_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第二十五条（节选）　鼓励企业采取共享开放、交换交易等多种方式流通数据，发挥行业协会、产业联盟等组织作用，推动建立数据开放社区，支持开源数据集建设。
工作措施与目标分列核对
-/
def check_466adab482f1_25 : Rule :=
  ⟨"", ["鼓励"], "企业采取共享开放、交换交易等多种方式流通数据，发挥行业协会、产业联盟等组织作用，推动建立数据开放社区，支持开源数据集建设"⟩
theorem rule_466adab482f1_25 (e : Evidence) (f : String → Fact) :
    ((review check_466adab482f1_25 e).1 = .recorded ↔
      check_466adab482f1_25.verbs ≠ [] ∧ e.scope check_466adab482f1_25.context = .yes ∧
      e.sameSubject check_466adab482f1_25.subject = .yes ∧
      ∀ v ∈ check_466adab482f1_25.verbs, e.measure v check_466adab482f1_25.subject = .yes) ∧
    review check_466adab482f1_25 {e with outcome := f} = ((review check_466adab482f1_25 e).1, f check_466adab482f1_25.subject) :=
  ⟨recorded_iff check_466adab482f1_25 e, outcome_independent check_466adab482f1_25 e f⟩
example : tests check_466adab482f1_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第十五条（节选）　鼓励对残次林、低产林有计划地进行更新改造。
工作措施与目标分列核对
-/
def check_fd04f3864540_15 : Rule :=
  ⟨"", ["鼓励"], "对残次林、低产林有计划地进行更新改造"⟩
theorem rule_fd04f3864540_15 (e : Evidence) (f : String → Fact) :
    ((review check_fd04f3864540_15 e).1 = .recorded ↔
      check_fd04f3864540_15.verbs ≠ [] ∧ e.scope check_fd04f3864540_15.context = .yes ∧
      e.sameSubject check_fd04f3864540_15.subject = .yes ∧
      ∀ v ∈ check_fd04f3864540_15.verbs, e.measure v check_fd04f3864540_15.subject = .yes) ∧
    review check_fd04f3864540_15 {e with outcome := f} = ((review check_fd04f3864540_15 e).1, f check_fd04f3864540_15.subject) :=
  ⟨recorded_iff check_fd04f3864540_15 e, outcome_independent check_fd04f3864540_15 e f⟩
example : tests check_fd04f3864540_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第二条（节选）　乡镇人民政府、街道办事处组织群众做好湿地保护相关工作，村（居）民委员会予以协助。
工作措施与目标分列核对
-/
def check_9e7caa90ef8e_2 : Rule :=
  ⟨"乡镇人民政府、街道办事处", ["组织"], "群众做好湿地保护相关工作，村（居）民委员会予以协助"⟩
theorem rule_9e7caa90ef8e_2 (e : Evidence) (f : String → Fact) :
    ((review check_9e7caa90ef8e_2 e).1 = .recorded ↔
      check_9e7caa90ef8e_2.verbs ≠ [] ∧ e.scope check_9e7caa90ef8e_2.context = .yes ∧
      e.sameSubject check_9e7caa90ef8e_2.subject = .yes ∧
      ∀ v ∈ check_9e7caa90ef8e_2.verbs, e.measure v check_9e7caa90ef8e_2.subject = .yes) ∧
    review check_9e7caa90ef8e_2 {e with outcome := f} = ((review check_9e7caa90ef8e_2 e).1, f check_9e7caa90ef8e_2.subject) :=
  ⟨recorded_iff check_9e7caa90ef8e_2 e, outcome_independent check_9e7caa90ef8e_2 e f⟩
example : tests check_9e7caa90ef8e_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第十七条（节选）　引导各类社会资本为知识产权密集型产业、知识产权优势企业和原创性高价值知识产权培育项目提供资金支持。
工作措施与目标分列核对
-/
def check_e35dfb48d30c_17 : Rule :=
  ⟨"", ["引导"], "各类社会资本为知识产权密集型产业、知识产权优势企业和原创性高价值知识产权培育项目提供资金支持"⟩
theorem rule_e35dfb48d30c_17 (e : Evidence) (f : String → Fact) :
    ((review check_e35dfb48d30c_17 e).1 = .recorded ↔
      check_e35dfb48d30c_17.verbs ≠ [] ∧ e.scope check_e35dfb48d30c_17.context = .yes ∧
      e.sameSubject check_e35dfb48d30c_17.subject = .yes ∧
      ∀ v ∈ check_e35dfb48d30c_17.verbs, e.measure v check_e35dfb48d30c_17.subject = .yes) ∧
    review check_e35dfb48d30c_17 {e with outcome := f} = ((review check_e35dfb48d30c_17 e).1, f check_e35dfb48d30c_17.subject) :=
  ⟨recorded_iff check_e35dfb48d30c_17 e, outcome_independent check_e35dfb48d30c_17 e f⟩
example : tests check_e35dfb48d30c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第五条（节选）　县级以上人民政府建立健全社会科学普及工作协调机制,建立由科技、教育、文化、新闻出版广播电影电视等部门和社会科学界联合会组成的社会科学普及工作联席会议制度,协调解决社会科学普及工作中的重大问题。
工作措施与目标分列核对
-/
def check_2944a0f4e6bb_5 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "健全社会科学普及工作协调机制,建立由科技、教育、文化、新闻出版广播电影电视等部门和社会科学界联合会组成的社会科学普及工作联席会议制度,协调解决社会科学普及工作中的重大问题"⟩
theorem rule_2944a0f4e6bb_5 (e : Evidence) (f : String → Fact) :
    ((review check_2944a0f4e6bb_5 e).1 = .recorded ↔
      check_2944a0f4e6bb_5.verbs ≠ [] ∧ e.scope check_2944a0f4e6bb_5.context = .yes ∧
      e.sameSubject check_2944a0f4e6bb_5.subject = .yes ∧
      ∀ v ∈ check_2944a0f4e6bb_5.verbs, e.measure v check_2944a0f4e6bb_5.subject = .yes) ∧
    review check_2944a0f4e6bb_5 {e with outcome := f} = ((review check_2944a0f4e6bb_5 e).1, f check_2944a0f4e6bb_5.subject) :=
  ⟨recorded_iff check_2944a0f4e6bb_5 e, outcome_independent check_2944a0f4e6bb_5 e f⟩
example : tests check_2944a0f4e6bb_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第九条（节选）　鼓励社会资本投资通用航空产业，鼓励社会力量依法参与通用航空相关建设、运营和管理活动。
工作措施与目标分列核对
-/
def check_32d2c9be3bea_9 : Rule :=
  ⟨"", ["鼓励"], "社会资本投资通用航空产业，鼓励社会力量依法参与通用航空相关建设、运营和管理活动"⟩
theorem rule_32d2c9be3bea_9 (e : Evidence) (f : String → Fact) :
    ((review check_32d2c9be3bea_9 e).1 = .recorded ↔
      check_32d2c9be3bea_9.verbs ≠ [] ∧ e.scope check_32d2c9be3bea_9.context = .yes ∧
      e.sameSubject check_32d2c9be3bea_9.subject = .yes ∧
      ∀ v ∈ check_32d2c9be3bea_9.verbs, e.measure v check_32d2c9be3bea_9.subject = .yes) ∧
    review check_32d2c9be3bea_9 {e with outcome := f} = ((review check_32d2c9be3bea_9 e).1, f check_32d2c9be3bea_9.subject) :=
  ⟨recorded_iff check_32d2c9be3bea_9 e, outcome_independent check_32d2c9be3bea_9 e f⟩
example : tests check_32d2c9be3bea_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十条（节选）　支持自创区内企业参与岳麓山国家大学科技城、马栏山视频文创产业园以及长株潭三市其他重大标志性创新平台建设，鼓励自创区内企业自建或者联合国内外高等院校、科研院所共建重大科技创新平台。
工作措施与目标分列核对
-/
def check_92f6502760a3_10 : Rule :=
  ⟨"", ["支持"], "自创区内企业参与岳麓山国家大学科技城、马栏山视频文创产业园以及长株潭三市其他重大标志性创新平台建设，鼓励自创区内企业自建或者联合国内外高等院校、科研院所共建重大科技创新平台"⟩
theorem rule_92f6502760a3_10 (e : Evidence) (f : String → Fact) :
    ((review check_92f6502760a3_10 e).1 = .recorded ↔
      check_92f6502760a3_10.verbs ≠ [] ∧ e.scope check_92f6502760a3_10.context = .yes ∧
      e.sameSubject check_92f6502760a3_10.subject = .yes ∧
      ∀ v ∈ check_92f6502760a3_10.verbs, e.measure v check_92f6502760a3_10.subject = .yes) ∧
    review check_92f6502760a3_10 {e with outcome := f} = ((review check_92f6502760a3_10 e).1, f check_92f6502760a3_10.subject) :=
  ⟨recorded_iff check_92f6502760a3_10 e, outcome_independent check_92f6502760a3_10 e f⟩
example : tests check_92f6502760a3_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
