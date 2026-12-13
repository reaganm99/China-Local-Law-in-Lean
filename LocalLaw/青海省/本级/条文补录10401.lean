import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第六十五条（节选）　县级以上人民政府依法健全农村产权流转市场交易规则，完善运行机制，实行公开交易，加强农村产权流转交易服务和监督管理。
工作措施与目标分列核对
-/
def check_442e73224606_65 : Rule :=
  ⟨"县级以上人民政府依法", ["健全"], "农村产权流转市场交易规则，完善运行机制，实行公开交易，加强农村产权流转交易服务和监督管理"⟩
theorem rule_442e73224606_65 (e : Evidence) (f : String → Fact) :
    ((review check_442e73224606_65 e).1 = .recorded ↔
      check_442e73224606_65.verbs ≠ [] ∧ e.scope check_442e73224606_65.context = .yes ∧
      e.sameSubject check_442e73224606_65.subject = .yes ∧
      ∀ v ∈ check_442e73224606_65.verbs, e.measure v check_442e73224606_65.subject = .yes) ∧
    review check_442e73224606_65 {e with outcome := f} = ((review check_442e73224606_65 e).1, f check_442e73224606_65.subject) :=
  ⟨recorded_iff check_442e73224606_65 e, outcome_independent check_442e73224606_65 e f⟩
example : tests check_442e73224606_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第九条（节选）　省人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_e847b4816944_9 : Rule :=
  ⟨"省人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_e847b4816944_9 (e : Evidence) (f : String → Fact) :
    ((review check_e847b4816944_9 e).1 = .recorded ↔
      check_e847b4816944_9.verbs ≠ [] ∧ e.scope check_e847b4816944_9.context = .yes ∧
      e.sameSubject check_e847b4816944_9.subject = .yes ∧
      ∀ v ∈ check_e847b4816944_9.verbs, e.measure v check_e847b4816944_9.subject = .yes) ∧
    review check_e847b4816944_9 {e with outcome := f} = ((review check_e847b4816944_9 e).1, f check_e847b4816944_9.subject) :=
  ⟨recorded_iff check_e847b4816944_9 e, outcome_independent check_e847b4816944_9 e f⟩
example : tests check_e847b4816944_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第四条（节选）　常务委员会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_07c7abefa00e_4 : Rule :=
  ⟨"常务委员会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_07c7abefa00e_4 (e : Evidence) (f : String → Fact) :
    ((review check_07c7abefa00e_4 e).1 = .recorded ↔
      check_07c7abefa00e_4.verbs ≠ [] ∧ e.scope check_07c7abefa00e_4.context = .yes ∧
      e.sameSubject check_07c7abefa00e_4.subject = .yes ∧
      ∀ v ∈ check_07c7abefa00e_4.verbs, e.measure v check_07c7abefa00e_4.subject = .yes) ∧
    review check_07c7abefa00e_4 {e with outcome := f} = ((review check_07c7abefa00e_4 e).1, f check_07c7abefa00e_4.subject) :=
  ⟨recorded_iff check_07c7abefa00e_4 e, outcome_independent check_07c7abefa00e_4 e f⟩
example : tests check_07c7abefa00e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十九条（节选）　常务委员会采取多种形式，加强同省人民代表大会代表的联系，及时了解人民群众的意见和要求，充分发挥代表的作用。
工作措施与目标分列核对
-/
def check_07c7abefa00e_39 : Rule :=
  ⟨"常务委员会", ["采取"], "多种形式，加强同省人民代表大会代表的联系，及时了解人民群众的意见和要求，充分发挥代表的作用"⟩
theorem rule_07c7abefa00e_39 (e : Evidence) (f : String → Fact) :
    ((review check_07c7abefa00e_39 e).1 = .recorded ↔
      check_07c7abefa00e_39.verbs ≠ [] ∧ e.scope check_07c7abefa00e_39.context = .yes ∧
      e.sameSubject check_07c7abefa00e_39.subject = .yes ∧
      ∀ v ∈ check_07c7abefa00e_39.verbs, e.measure v check_07c7abefa00e_39.subject = .yes) ∧
    review check_07c7abefa00e_39 {e with outcome := f} = ((review check_07c7abefa00e_39 e).1, f check_07c7abefa00e_39.subject) :=
  ⟨recorded_iff check_07c7abefa00e_39 e, outcome_independent check_07c7abefa00e_39 e f⟩
example : tests check_07c7abefa00e_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第四十条（节选）　常务委员会加强同设区的市、自治州、县（市、区）人民代表大会常务委员会的联系，促进地方人大工作的开展。
工作措施与目标分列核对
-/
def check_07c7abefa00e_40 : Rule :=
  ⟨"常务委员会", ["加强"], "同设区的市、自治州、县（市、区）人民代表大会常务委员会的联系，促进地方人大工作的开展"⟩
theorem rule_07c7abefa00e_40 (e : Evidence) (f : String → Fact) :
    ((review check_07c7abefa00e_40 e).1 = .recorded ↔
      check_07c7abefa00e_40.verbs ≠ [] ∧ e.scope check_07c7abefa00e_40.context = .yes ∧
      e.sameSubject check_07c7abefa00e_40.subject = .yes ∧
      ∀ v ∈ check_07c7abefa00e_40.verbs, e.measure v check_07c7abefa00e_40.subject = .yes) ∧
    review check_07c7abefa00e_40 {e with outcome := f} = ((review check_07c7abefa00e_40 e).1, f check_07c7abefa00e_40.subject) :=
  ⟨recorded_iff check_07c7abefa00e_40 e, outcome_independent check_07c7abefa00e_40 e f⟩
example : tests check_07c7abefa00e_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第二条（节选）　本省各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_b29b9a103b77_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_b29b9a103b77_2 (e : Evidence) (f : String → Fact) :
    ((review check_b29b9a103b77_2 e).1 = .recorded ↔
      check_b29b9a103b77_2.verbs ≠ [] ∧ e.scope check_b29b9a103b77_2.context = .yes ∧
      e.sameSubject check_b29b9a103b77_2.subject = .yes ∧
      ∀ v ∈ check_b29b9a103b77_2.verbs, e.measure v check_b29b9a103b77_2.subject = .yes) ∧
    review check_b29b9a103b77_2 {e with outcome := f} = ((review check_b29b9a103b77_2 e).1, f check_b29b9a103b77_2.subject) :=
  ⟨recorded_iff check_b29b9a103b77_2 e, outcome_independent check_b29b9a103b77_2 e f⟩
example : tests check_b29b9a103b77_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第五十二条（节选）　乡、镇人民代表大会和县级人民代表大会常务委员会在街道设立的工作机构开展备案审查工作，参照适用本条例的有关规定。
工作措施与目标分列核对
-/
def check_b29b9a103b77_52 : Rule :=
  ⟨"乡、镇人民代表大会和县级人民代表大会常务委员会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例的有关规定"⟩
theorem rule_b29b9a103b77_52 (e : Evidence) (f : String → Fact) :
    ((review check_b29b9a103b77_52 e).1 = .recorded ↔
      check_b29b9a103b77_52.verbs ≠ [] ∧ e.scope check_b29b9a103b77_52.context = .yes ∧
      e.sameSubject check_b29b9a103b77_52.subject = .yes ∧
      ∀ v ∈ check_b29b9a103b77_52.verbs, e.measure v check_b29b9a103b77_52.subject = .yes) ∧
    review check_b29b9a103b77_52 {e with outcome := f} = ((review check_b29b9a103b77_52 e).1, f check_b29b9a103b77_52.subject) :=
  ⟨recorded_iff check_b29b9a103b77_52 e, outcome_independent check_b29b9a103b77_52 e f⟩
example : tests check_b29b9a103b77_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第十六条（节选）　县级以上人民政府加强对耕地保护责任目标落实情况的考核。
工作措施与目标分列核对
-/
def check_97e01ac587f5_16 : Rule :=
  ⟨"县级以上人民政府", ["加强"], "对耕地保护责任目标落实情况的考核"⟩
theorem rule_97e01ac587f5_16 (e : Evidence) (f : String → Fact) :
    ((review check_97e01ac587f5_16 e).1 = .recorded ↔
      check_97e01ac587f5_16.verbs ≠ [] ∧ e.scope check_97e01ac587f5_16.context = .yes ∧
      e.sameSubject check_97e01ac587f5_16.subject = .yes ∧
      ∀ v ∈ check_97e01ac587f5_16.verbs, e.measure v check_97e01ac587f5_16.subject = .yes) ∧
    review check_97e01ac587f5_16 {e with outcome := f} = ((review check_97e01ac587f5_16 e).1, f check_97e01ac587f5_16.subject) :=
  ⟨recorded_iff check_97e01ac587f5_16 e, outcome_independent check_97e01ac587f5_16 e f⟩
example : tests check_97e01ac587f5_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十三条（节选）　本省实行重点大气污染物排放总量控制制度。
工作措施与目标分列核对
-/
def check_938f4dc14bcd_13 : Rule :=
  ⟨"本省", ["实行"], "重点大气污染物排放总量控制制度"⟩
theorem rule_938f4dc14bcd_13 (e : Evidence) (f : String → Fact) :
    ((review check_938f4dc14bcd_13 e).1 = .recorded ↔
      check_938f4dc14bcd_13.verbs ≠ [] ∧ e.scope check_938f4dc14bcd_13.context = .yes ∧
      e.sameSubject check_938f4dc14bcd_13.subject = .yes ∧
      ∀ v ∈ check_938f4dc14bcd_13.verbs, e.measure v check_938f4dc14bcd_13.subject = .yes) ∧
    review check_938f4dc14bcd_13 {e with outcome := f} = ((review check_938f4dc14bcd_13 e).1, f check_938f4dc14bcd_13.subject) :=
  ⟨recorded_iff check_938f4dc14bcd_13 e, outcome_independent check_938f4dc14bcd_13 e f⟩
example : tests check_938f4dc14bcd_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十二条（节选）　县级以上的地方各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_934efe060df5_22 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_934efe060df5_22 (e : Evidence) (f : String → Fact) :
    ((review check_934efe060df5_22 e).1 = .recorded ↔
      check_934efe060df5_22.verbs ≠ [] ∧ e.scope check_934efe060df5_22.context = .yes ∧
      e.sameSubject check_934efe060df5_22.subject = .yes ∧
      ∀ v ∈ check_934efe060df5_22.verbs, e.measure v check_934efe060df5_22.subject = .yes) ∧
    review check_934efe060df5_22 {e with outcome := f} = ((review check_934efe060df5_22 e).1, f check_934efe060df5_22.subject) :=
  ⟨recorded_iff check_934efe060df5_22 e, outcome_independent check_934efe060df5_22 e f⟩
example : tests check_934efe060df5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第八条（节选）　本省加强对工会法律法规及政策的宣传，营造维护职工合法权益、关心爱护职工群众、重视支持工会工作的氛围。
工作措施与目标分列核对
-/
def check_caa763980188_8 : Rule :=
  ⟨"本省", ["加强"], "对工会法律法规及政策的宣传，营造维护职工合法权益、关心爱护职工群众、重视支持工会工作的氛围"⟩
theorem rule_caa763980188_8 (e : Evidence) (f : String → Fact) :
    ((review check_caa763980188_8 e).1 = .recorded ↔
      check_caa763980188_8.verbs ≠ [] ∧ e.scope check_caa763980188_8.context = .yes ∧
      e.sameSubject check_caa763980188_8.subject = .yes ∧
      ∀ v ∈ check_caa763980188_8.verbs, e.measure v check_caa763980188_8.subject = .yes) ∧
    review check_caa763980188_8 {e with outcome := f} = ((review check_caa763980188_8 e).1, f check_caa763980188_8.subject) :=
  ⟨recorded_iff check_caa763980188_8 e, outcome_independent check_caa763980188_8 e f⟩
example : tests check_caa763980188_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十四条（节选）　工会建立劳动法律监督组织或者设立劳动法律监督员，依法对用人单位遵守劳动法律法规的情况进行监督。
工作措施与目标分列核对
-/
def check_caa763980188_24 : Rule :=
  ⟨"工会", ["建立"], "劳动法律监督组织或者设立劳动法律监督员，依法对用人单位遵守劳动法律法规的情况进行监督"⟩
theorem rule_caa763980188_24 (e : Evidence) (f : String → Fact) :
    ((review check_caa763980188_24 e).1 = .recorded ↔
      check_caa763980188_24.verbs ≠ [] ∧ e.scope check_caa763980188_24.context = .yes ∧
      e.sameSubject check_caa763980188_24.subject = .yes ∧
      ∀ v ∈ check_caa763980188_24.verbs, e.measure v check_caa763980188_24.subject = .yes) ∧
    review check_caa763980188_24 {e with outcome := f} = ((review check_caa763980188_24 e).1, f check_caa763980188_24.subject) :=
  ⟨recorded_iff check_caa763980188_24 e, outcome_independent check_caa763980188_24 e f⟩
example : tests check_caa763980188_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十五条（节选）　工会组织开展五一劳动奖等先进集体和个人的评选、表彰、培养、管理和服务。
工作措施与目标分列核对
-/
def check_caa763980188_35 : Rule :=
  ⟨"工会", ["组织"], "开展五一劳动奖等先进集体和个人的评选、表彰、培养、管理和服务"⟩
theorem rule_caa763980188_35 (e : Evidence) (f : String → Fact) :
    ((review check_caa763980188_35 e).1 = .recorded ↔
      check_caa763980188_35.verbs ≠ [] ∧ e.scope check_caa763980188_35.context = .yes ∧
      e.sameSubject check_caa763980188_35.subject = .yes ∧
      ∀ v ∈ check_caa763980188_35.verbs, e.measure v check_caa763980188_35.subject = .yes) ∧
    review check_caa763980188_35 {e with outcome := f} = ((review check_caa763980188_35 e).1, f check_caa763980188_35.subject) :=
  ⟨recorded_iff check_caa763980188_35 e, outcome_independent check_caa763980188_35 e f⟩
example : tests check_caa763980188_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第三十九条（节选）　鼓励节能服务机构的发展，支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证等服务。
工作措施与目标分列核对
-/
def check_c7cf16e358ea_39 : Rule :=
  ⟨"", ["鼓励"], "节能服务机构的发展，支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证等服务"⟩
theorem rule_c7cf16e358ea_39 (e : Evidence) (f : String → Fact) :
    ((review check_c7cf16e358ea_39 e).1 = .recorded ↔
      check_c7cf16e358ea_39.verbs ≠ [] ∧ e.scope check_c7cf16e358ea_39.context = .yes ∧
      e.sameSubject check_c7cf16e358ea_39.subject = .yes ∧
      ∀ v ∈ check_c7cf16e358ea_39.verbs, e.measure v check_c7cf16e358ea_39.subject = .yes) ∧
    review check_c7cf16e358ea_39 {e with outcome := f} = ((review check_c7cf16e358ea_39 e).1, f check_c7cf16e358ea_39.subject) :=
  ⟨recorded_iff check_c7cf16e358ea_39 e, outcome_independent check_c7cf16e358ea_39 e f⟩
example : tests check_c7cf16e358ea_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第十七条（节选）　支持旅游企业拓宽融资渠道，鼓励金融机构开发适合旅游企业需求的金融产品和服务。
工作措施与目标分列核对
-/
def check_6b7d01b36648_17 : Rule :=
  ⟨"", ["支持"], "旅游企业拓宽融资渠道，鼓励金融机构开发适合旅游企业需求的金融产品和服务"⟩
theorem rule_6b7d01b36648_17 (e : Evidence) (f : String → Fact) :
    ((review check_6b7d01b36648_17 e).1 = .recorded ↔
      check_6b7d01b36648_17.verbs ≠ [] ∧ e.scope check_6b7d01b36648_17.context = .yes ∧
      e.sameSubject check_6b7d01b36648_17.subject = .yes ∧
      ∀ v ∈ check_6b7d01b36648_17.verbs, e.measure v check_6b7d01b36648_17.subject = .yes) ∧
    review check_6b7d01b36648_17 {e with outcome := f} = ((review check_6b7d01b36648_17 e).1, f check_6b7d01b36648_17.subject) :=
  ⟨recorded_iff check_6b7d01b36648_17 e, outcome_independent check_6b7d01b36648_17 e f⟩
example : tests check_6b7d01b36648_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十四条（节选）　省人民政府和涉及枸杞产业的市、县级人民政府鼓励和支持枸杞生产经营者建立健全营销网络体系，拓宽网络销售渠道，加强线下实体平台建设，拓展国内国际市场，提高枸杞产品营销水平。
两项措施逐项核对
-/
def check_bc22e5c01edd_34 : Rule :=
  ⟨"省人民政府和涉及枸杞产业的市、县级人民政府", ["鼓励", "支持"], "枸杞生产经营者建立健全营销网络体系，拓宽网络销售渠道，加强线下实体平台建设，拓展国内国际市场，提高枸杞产品营销水平"⟩
theorem rule_bc22e5c01edd_34 (e : Evidence) (f : String → Fact) :
    ((review check_bc22e5c01edd_34 e).1 = .recorded ↔
      check_bc22e5c01edd_34.verbs ≠ [] ∧ e.scope check_bc22e5c01edd_34.context = .yes ∧
      e.sameSubject check_bc22e5c01edd_34.subject = .yes ∧
      ∀ v ∈ check_bc22e5c01edd_34.verbs, e.measure v check_bc22e5c01edd_34.subject = .yes) ∧
    review check_bc22e5c01edd_34 {e with outcome := f} = ((review check_bc22e5c01edd_34 e).1, f check_bc22e5c01edd_34.subject) :=
  ⟨recorded_iff check_bc22e5c01edd_34 e, outcome_independent check_bc22e5c01edd_34 e f⟩
example : tests check_bc22e5c01edd_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第六条（节选）　各级人民政府鼓励社会组织和个人关心、支持残疾人事业，为残疾人提供捐助和服务。
工作措施与目标分列核对
-/
def check_73df013f4bfe_6 : Rule :=
  ⟨"各级人民政府", ["鼓励"], "社会组织和个人关心、支持残疾人事业，为残疾人提供捐助和服务"⟩
theorem rule_73df013f4bfe_6 (e : Evidence) (f : String → Fact) :
    ((review check_73df013f4bfe_6 e).1 = .recorded ↔
      check_73df013f4bfe_6.verbs ≠ [] ∧ e.scope check_73df013f4bfe_6.context = .yes ∧
      e.sameSubject check_73df013f4bfe_6.subject = .yes ∧
      ∀ v ∈ check_73df013f4bfe_6.verbs, e.measure v check_73df013f4bfe_6.subject = .yes) ∧
    review check_73df013f4bfe_6 {e with outcome := f} = ((review check_73df013f4bfe_6 e).1, f check_73df013f4bfe_6.subject) :=
  ⟨recorded_iff check_73df013f4bfe_6 e, outcome_independent check_73df013f4bfe_6 e f⟩
example : tests check_73df013f4bfe_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门支持数据中心建设分布式光伏或者探索采用直供电等方式提升绿电消费，推动降低绿色算力产业用电成本。
工作措施与目标分列核对
-/
def check_949359fca10f_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["支持"], "数据中心建设分布式光伏或者探索采用直供电等方式提升绿电消费，推动降低绿色算力产业用电成本"⟩
theorem rule_949359fca10f_21 (e : Evidence) (f : String → Fact) :
    ((review check_949359fca10f_21 e).1 = .recorded ↔
      check_949359fca10f_21.verbs ≠ [] ∧ e.scope check_949359fca10f_21.context = .yes ∧
      e.sameSubject check_949359fca10f_21.subject = .yes ∧
      ∀ v ∈ check_949359fca10f_21.verbs, e.measure v check_949359fca10f_21.subject = .yes) ∧
    review check_949359fca10f_21 {e with outcome := f} = ((review check_949359fca10f_21 e).1, f check_949359fca10f_21.subject) :=
  ⟨recorded_iff check_949359fca10f_21 e, outcome_independent check_949359fca10f_21 e f⟩
example : tests check_949359fca10f_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第三十二条（节选）　省人民政府发展改革、工业和信息化等部门落实国家相关产业发展指导目录，鼓励支持清洁能源相关企业按照清洁能源建设先进性指标开发建设清洁能源项目，引导清洁能源产业高质量发展。
工作措施与目标分列核对
-/
def check_949359fca10f_32 : Rule :=
  ⟨"省人民政府发展改革、工业和信息化等部门", ["落实"], "国家相关产业发展指导目录，鼓励支持清洁能源相关企业按照清洁能源建设先进性指标开发建设清洁能源项目，引导清洁能源产业高质量发展"⟩
theorem rule_949359fca10f_32 (e : Evidence) (f : String → Fact) :
    ((review check_949359fca10f_32 e).1 = .recorded ↔
      check_949359fca10f_32.verbs ≠ [] ∧ e.scope check_949359fca10f_32.context = .yes ∧
      e.sameSubject check_949359fca10f_32.subject = .yes ∧
      ∀ v ∈ check_949359fca10f_32.verbs, e.measure v check_949359fca10f_32.subject = .yes) ∧
    review check_949359fca10f_32 {e with outcome := f} = ((review check_949359fca10f_32 e).1, f check_949359fca10f_32.subject) :=
  ⟨recorded_iff check_949359fca10f_32 e, outcome_independent check_949359fca10f_32 e f⟩
example : tests check_949359fca10f_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第三十九条（节选）　鼓励金融机构落实金融支持政策，创新金融产品和融资模式，支持清洁能源企业通过发行股票、债券等方式融资，开展绿色信贷、绿色保险等绿色金融服务。
工作措施与目标分列核对
-/
def check_949359fca10f_39 : Rule :=
  ⟨"", ["鼓励"], "金融机构落实金融支持政策，创新金融产品和融资模式，支持清洁能源企业通过发行股票、债券等方式融资，开展绿色信贷、绿色保险等绿色金融服务"⟩
theorem rule_949359fca10f_39 (e : Evidence) (f : String → Fact) :
    ((review check_949359fca10f_39 e).1 = .recorded ↔
      check_949359fca10f_39.verbs ≠ [] ∧ e.scope check_949359fca10f_39.context = .yes ∧
      e.sameSubject check_949359fca10f_39.subject = .yes ∧
      ∀ v ∈ check_949359fca10f_39.verbs, e.measure v check_949359fca10f_39.subject = .yes) ∧
    review check_949359fca10f_39 {e with outcome := f} = ((review check_949359fca10f_39 e).1, f check_949359fca10f_39.subject) :=
  ⟨recorded_iff check_949359fca10f_39 e, outcome_independent check_949359fca10f_39 e f⟩
example : tests check_949359fca10f_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第七条（节选）　电梯行业协会促进行业规范经营和行业自律，推进行业诚信建设，组织宣传咨询、教育培训，收集发布行业信息，提高行业服务水平。
工作措施与目标分列核对
-/
def check_f59bb485620d_7 : Rule :=
  ⟨"电梯行业协会", ["促进"], "行业规范经营和行业自律，推进行业诚信建设，组织宣传咨询、教育培训，收集发布行业信息，提高行业服务水平"⟩
theorem rule_f59bb485620d_7 (e : Evidence) (f : String → Fact) :
    ((review check_f59bb485620d_7 e).1 = .recorded ↔
      check_f59bb485620d_7.verbs ≠ [] ∧ e.scope check_f59bb485620d_7.context = .yes ∧
      e.sameSubject check_f59bb485620d_7.subject = .yes ∧
      ∀ v ∈ check_f59bb485620d_7.verbs, e.measure v check_f59bb485620d_7.subject = .yes) ∧
    review check_f59bb485620d_7 {e with outcome := f} = ((review check_f59bb485620d_7 e).1, f check_f59bb485620d_7.subject) :=
  ⟨recorded_iff check_f59bb485620d_7 e, outcome_independent check_f59bb485620d_7 e f⟩
example : tests check_f59bb485620d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第三十一条（节选）　鼓励金融机构创新金融产品和服务，加大信贷支持力度，降低企业融资成本，为盐湖企业提供多元化、差异化融资服务。
工作措施与目标分列核对
-/
def check_39a728ffefc6_31 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新金融产品和服务，加大信贷支持力度，降低企业融资成本，为盐湖企业提供多元化、差异化融资服务"⟩
theorem rule_39a728ffefc6_31 (e : Evidence) (f : String → Fact) :
    ((review check_39a728ffefc6_31 e).1 = .recorded ↔
      check_39a728ffefc6_31.verbs ≠ [] ∧ e.scope check_39a728ffefc6_31.context = .yes ∧
      e.sameSubject check_39a728ffefc6_31.subject = .yes ∧
      ∀ v ∈ check_39a728ffefc6_31.verbs, e.measure v check_39a728ffefc6_31.subject = .yes) ∧
    review check_39a728ffefc6_31 {e with outcome := f} = ((review check_39a728ffefc6_31 e).1, f check_39a728ffefc6_31.subject) :=
  ⟨recorded_iff check_39a728ffefc6_31 e, outcome_independent check_39a728ffefc6_31 e f⟩
example : tests check_39a728ffefc6_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第十七条（节选）　鼓励图书和电子音像出版、发行单位将社会科学普及作品纳入出版、发行计划，支持专家学者创作、出版社会科学普及读物、音像制品和电子出版物。
工作措施与目标分列核对
-/
def check_5d4de8d3b67a_17 : Rule :=
  ⟨"", ["鼓励"], "图书和电子音像出版、发行单位将社会科学普及作品纳入出版、发行计划，支持专家学者创作、出版社会科学普及读物、音像制品和电子出版物"⟩
theorem rule_5d4de8d3b67a_17 (e : Evidence) (f : String → Fact) :
    ((review check_5d4de8d3b67a_17 e).1 = .recorded ↔
      check_5d4de8d3b67a_17.verbs ≠ [] ∧ e.scope check_5d4de8d3b67a_17.context = .yes ∧
      e.sameSubject check_5d4de8d3b67a_17.subject = .yes ∧
      ∀ v ∈ check_5d4de8d3b67a_17.verbs, e.measure v check_5d4de8d3b67a_17.subject = .yes) ∧
    review check_5d4de8d3b67a_17 {e with outcome := f} = ((review check_5d4de8d3b67a_17 e).1, f check_5d4de8d3b67a_17.subject) :=
  ⟨recorded_iff check_5d4de8d3b67a_17 e, outcome_independent check_5d4de8d3b67a_17 e f⟩
example : tests check_5d4de8d3b67a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第七条（节选）　鼓励机关、企业事业组织、社会团体和公民积极参与、支持科学技术进步活动，弘扬崇尚科学、尊重人才、敢于创新、开放包容的社会风尚，激励全社会的创新精神。
工作措施与目标分列核对
-/
def check_522700cae99f_7 : Rule :=
  ⟨"", ["鼓励"], "机关、企业事业组织、社会团体和公民积极参与、支持科学技术进步活动，弘扬崇尚科学、尊重人才、敢于创新、开放包容的社会风尚，激励全社会的创新精神"⟩
theorem rule_522700cae99f_7 (e : Evidence) (f : String → Fact) :
    ((review check_522700cae99f_7 e).1 = .recorded ↔
      check_522700cae99f_7.verbs ≠ [] ∧ e.scope check_522700cae99f_7.context = .yes ∧
      e.sameSubject check_522700cae99f_7.subject = .yes ∧
      ∀ v ∈ check_522700cae99f_7.verbs, e.measure v check_522700cae99f_7.subject = .yes) ∧
    review check_522700cae99f_7 {e with outcome := f} = ((review check_522700cae99f_7 e).1, f check_522700cae99f_7.subject) :=
  ⟨recorded_iff check_522700cae99f_7 e, outcome_independent check_522700cae99f_7 e f⟩
example : tests check_522700cae99f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第四十条（节选）　鼓励非物质文化遗产交流互鉴，支持举办、参加国内外非物质文化遗产宣传、展示、传播和交流活动。
工作措施与目标分列核对
-/
def check_5c83bb455641_40 : Rule :=
  ⟨"", ["鼓励"], "非物质文化遗产交流互鉴，支持举办、参加国内外非物质文化遗产宣传、展示、传播和交流活动"⟩
theorem rule_5c83bb455641_40 (e : Evidence) (f : String → Fact) :
    ((review check_5c83bb455641_40 e).1 = .recorded ↔
      check_5c83bb455641_40.verbs ≠ [] ∧ e.scope check_5c83bb455641_40.context = .yes ∧
      e.sameSubject check_5c83bb455641_40.subject = .yes ∧
      ∀ v ∈ check_5c83bb455641_40.verbs, e.measure v check_5c83bb455641_40.subject = .yes) ∧
    review check_5c83bb455641_40 {e with outcome := f} = ((review check_5c83bb455641_40 e).1, f check_5c83bb455641_40.subject) :=
  ⟨recorded_iff check_5c83bb455641_40 e, outcome_independent check_5c83bb455641_40 e f⟩
example : tests check_5c83bb455641_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
