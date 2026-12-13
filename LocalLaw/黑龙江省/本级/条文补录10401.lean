import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十五条（节选）　支持自贸试验区申请扩大市场采购贸易试点范围。
工作措施与目标分列核对
-/
def check_113d7b3ae463_25 : Rule :=
  ⟨"", ["支持"], "自贸试验区申请扩大市场采购贸易试点范围"⟩
theorem rule_113d7b3ae463_25 (e : Evidence) (f : String → Fact) :
    ((review check_113d7b3ae463_25 e).1 = .recorded ↔
      check_113d7b3ae463_25.verbs ≠ [] ∧ e.scope check_113d7b3ae463_25.context = .yes ∧
      e.sameSubject check_113d7b3ae463_25.subject = .yes ∧
      ∀ v ∈ check_113d7b3ae463_25.verbs, e.measure v check_113d7b3ae463_25.subject = .yes) ∧
    review check_113d7b3ae463_25 {e with outcome := f} = ((review check_113d7b3ae463_25 e).1, f check_113d7b3ae463_25.subject) :=
  ⟨recorded_iff check_113d7b3ae463_25 e, outcome_independent check_113d7b3ae463_25 e f⟩
example : tests check_113d7b3ae463_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十条（节选）　鼓励符合条件的中资银行、外资银行、民营资本等通过依法新设金融法人机构、分支机构、专营机构等方式，进入自贸试验区经营。
工作措施与目标分列核对
-/
def check_113d7b3ae463_30 : Rule :=
  ⟨"", ["鼓励"], "符合条件的中资银行、外资银行、民营资本等通过依法新设金融法人机构、分支机构、专营机构等方式，进入自贸试验区经营"⟩
theorem rule_113d7b3ae463_30 (e : Evidence) (f : String → Fact) :
    ((review check_113d7b3ae463_30 e).1 = .recorded ↔
      check_113d7b3ae463_30.verbs ≠ [] ∧ e.scope check_113d7b3ae463_30.context = .yes ∧
      e.sameSubject check_113d7b3ae463_30.subject = .yes ∧
      ∀ v ∈ check_113d7b3ae463_30.verbs, e.measure v check_113d7b3ae463_30.subject = .yes) ∧
    review check_113d7b3ae463_30 {e with outcome := f} = ((review check_113d7b3ae463_30 e).1, f check_113d7b3ae463_30.subject) :=
  ⟨recorded_iff check_113d7b3ae463_30 e, outcome_independent check_113d7b3ae463_30 e f⟩
example : tests check_113d7b3ae463_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四十三条（节选）　鼓励中央驻本省单位将其在自贸试验区实施的政务服务事项纳入综合性政务服务大厅办理。
工作措施与目标分列核对
-/
def check_113d7b3ae463_43 : Rule :=
  ⟨"", ["鼓励"], "中央驻本省单位将其在自贸试验区实施的政务服务事项纳入综合性政务服务大厅办理"⟩
theorem rule_113d7b3ae463_43 (e : Evidence) (f : String → Fact) :
    ((review check_113d7b3ae463_43 e).1 = .recorded ↔
      check_113d7b3ae463_43.verbs ≠ [] ∧ e.scope check_113d7b3ae463_43.context = .yes ∧
      e.sameSubject check_113d7b3ae463_43.subject = .yes ∧
      ∀ v ∈ check_113d7b3ae463_43.verbs, e.measure v check_113d7b3ae463_43.subject = .yes) ∧
    review check_113d7b3ae463_43 {e with outcome := f} = ((review check_113d7b3ae463_43 e).1, f check_113d7b3ae463_43.subject) :=
  ⟨recorded_iff check_113d7b3ae463_43 e, outcome_independent check_113d7b3ae463_43 e f⟩
example : tests check_113d7b3ae463_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第五条（节选）　专门委员会实行民主集中制原则，集体讨论和决定有关事项。
工作措施与目标分列核对
-/
def check_0637f9d1bc83_5 : Rule :=
  ⟨"专门委员会", ["实行"], "民主集中制原则，集体讨论和决定有关事项"⟩
theorem rule_0637f9d1bc83_5 (e : Evidence) (f : String → Fact) :
    ((review check_0637f9d1bc83_5 e).1 = .recorded ↔
      check_0637f9d1bc83_5.verbs ≠ [] ∧ e.scope check_0637f9d1bc83_5.context = .yes ∧
      e.sameSubject check_0637f9d1bc83_5.subject = .yes ∧
      ∀ v ∈ check_0637f9d1bc83_5.verbs, e.measure v check_0637f9d1bc83_5.subject = .yes) ∧
    review check_0637f9d1bc83_5 {e with outcome := f} = ((review check_0637f9d1bc83_5 e).1, f check_0637f9d1bc83_5.subject) :=
  ⟨recorded_iff check_0637f9d1bc83_5 e, outcome_independent check_0637f9d1bc83_5 e f⟩
example : tests check_0637f9d1bc83_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第六条（节选）　鼓励依法从事体育经营活动，鼓励经营者参与实施全民健身活动和培养优秀运动员工作。
工作措施与目标分列核对
-/
def check_cb96892ab8e8_6 : Rule :=
  ⟨"", ["鼓励"], "依法从事体育经营活动，鼓励经营者参与实施全民健身活动和培养优秀运动员工作"⟩
theorem rule_cb96892ab8e8_6 (e : Evidence) (f : String → Fact) :
    ((review check_cb96892ab8e8_6 e).1 = .recorded ↔
      check_cb96892ab8e8_6.verbs ≠ [] ∧ e.scope check_cb96892ab8e8_6.context = .yes ∧
      e.sameSubject check_cb96892ab8e8_6.subject = .yes ∧
      ∀ v ∈ check_cb96892ab8e8_6.verbs, e.measure v check_cb96892ab8e8_6.subject = .yes) ∧
    review check_cb96892ab8e8_6 {e with outcome := f} = ((review check_cb96892ab8e8_6 e).1, f check_cb96892ab8e8_6.subject) :=
  ⟨recorded_iff check_cb96892ab8e8_6 e, outcome_independent check_cb96892ab8e8_6 e f⟩
example : tests check_cb96892ab8e8_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第三十五条（节选）　鼓励国家设立的研究开发机构、高等学校探索职务科技成果赋权后多种科技成果转化模式，并明确赋权后科技成果转化收益分配机制。
工作措施与目标分列核对
-/
def check_e2406d99cb28_35 : Rule :=
  ⟨"", ["鼓励"], "国家设立的研究开发机构、高等学校探索职务科技成果赋权后多种科技成果转化模式，并明确赋权后科技成果转化收益分配机制"⟩
theorem rule_e2406d99cb28_35 (e : Evidence) (f : String → Fact) :
    ((review check_e2406d99cb28_35 e).1 = .recorded ↔
      check_e2406d99cb28_35.verbs ≠ [] ∧ e.scope check_e2406d99cb28_35.context = .yes ∧
      e.sameSubject check_e2406d99cb28_35.subject = .yes ∧
      ∀ v ∈ check_e2406d99cb28_35.verbs, e.measure v check_e2406d99cb28_35.subject = .yes) ∧
    review check_e2406d99cb28_35 {e with outcome := f} = ((review check_e2406d99cb28_35 e).1, f check_e2406d99cb28_35.subject) :=
  ⟨recorded_iff check_e2406d99cb28_35 e, outcome_independent check_e2406d99cb28_35 e f⟩
example : tests check_e2406d99cb28_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二条（节选）　本省各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_f488c3c61add_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_f488c3c61add_2 (e : Evidence) (f : String → Fact) :
    ((review check_f488c3c61add_2 e).1 = .recorded ↔
      check_f488c3c61add_2.verbs ≠ [] ∧ e.scope check_f488c3c61add_2.context = .yes ∧
      e.sameSubject check_f488c3c61add_2.subject = .yes ∧
      ∀ v ∈ check_f488c3c61add_2.verbs, e.measure v check_f488c3c61add_2.subject = .yes) ∧
    review check_f488c3c61add_2 {e with outcome := f} = ((review check_f488c3c61add_2 e).1, f check_f488c3c61add_2.subject) :=
  ⟨recorded_iff check_f488c3c61add_2 e, outcome_independent check_f488c3c61add_2 e f⟩
example : tests check_f488c3c61add_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第四十四条（节选）　乡、镇的人民代表大会和市辖区、不设区的市、县人民代表大会常务委员会在街道设立的工作机构开展备案审查工作，参照适用本条例的有关规定。
工作措施与目标分列核对
-/
def check_f488c3c61add_44 : Rule :=
  ⟨"乡、镇的人民代表大会和市辖区、不设区的市、县人民代表大会常务委员会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例的有关规定"⟩
theorem rule_f488c3c61add_44 (e : Evidence) (f : String → Fact) :
    ((review check_f488c3c61add_44 e).1 = .recorded ↔
      check_f488c3c61add_44.verbs ≠ [] ∧ e.scope check_f488c3c61add_44.context = .yes ∧
      e.sameSubject check_f488c3c61add_44.subject = .yes ∧
      ∀ v ∈ check_f488c3c61add_44.verbs, e.measure v check_f488c3c61add_44.subject = .yes) ∧
    review check_f488c3c61add_44 {e with outcome := f} = ((review check_f488c3c61add_44 e).1, f check_f488c3c61add_44.subject) :=
  ⟨recorded_iff check_f488c3c61add_44 e, outcome_independent check_f488c3c61add_44 e f⟩
example : tests check_f488c3c61add_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十四条（节选）　县级以上的地方各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_84ad85b43a94_24 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_84ad85b43a94_24 (e : Evidence) (f : String → Fact) :
    ((review check_84ad85b43a94_24 e).1 = .recorded ↔
      check_84ad85b43a94_24.verbs ≠ [] ∧ e.scope check_84ad85b43a94_24.context = .yes ∧
      e.sameSubject check_84ad85b43a94_24.subject = .yes ∧
      ∀ v ∈ check_84ad85b43a94_24.verbs, e.measure v check_84ad85b43a94_24.subject = .yes) ∧
    review check_84ad85b43a94_24 {e with outcome := f} = ((review check_84ad85b43a94_24 e).1, f check_84ad85b43a94_24.subject) :=
  ⟨recorded_iff check_84ad85b43a94_24 e, outcome_independent check_84ad85b43a94_24 e f⟩
example : tests check_84ad85b43a94_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第十六条（节选）　鼓励和支持居家和社区养老服务组织开展短期托养服务，为失能、认知障碍、术后康复等老年人提供临时或者短期专业化托养服务。
两项措施逐项核对
-/
def check_fce799a30c2e_16 : Rule :=
  ⟨"", ["鼓励", "支持"], "居家和社区养老服务组织开展短期托养服务，为失能、认知障碍、术后康复等老年人提供临时或者短期专业化托养服务"⟩
theorem rule_fce799a30c2e_16 (e : Evidence) (f : String → Fact) :
    ((review check_fce799a30c2e_16 e).1 = .recorded ↔
      check_fce799a30c2e_16.verbs ≠ [] ∧ e.scope check_fce799a30c2e_16.context = .yes ∧
      e.sameSubject check_fce799a30c2e_16.subject = .yes ∧
      ∀ v ∈ check_fce799a30c2e_16.verbs, e.measure v check_fce799a30c2e_16.subject = .yes) ∧
    review check_fce799a30c2e_16 {e with outcome := f} = ((review check_fce799a30c2e_16 e).1, f check_fce799a30c2e_16.subject) :=
  ⟨recorded_iff check_fce799a30c2e_16 e, outcome_independent check_fce799a30c2e_16 e f⟩
example : tests check_fce799a30c2e_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第二十八条（节选）　鼓励商业银行加大对居家和社区养老服务行业的信贷支持，创新贷款担保方式，开发适应需求的养老金融产品。
工作措施与目标分列核对
-/
def check_fce799a30c2e_28 : Rule :=
  ⟨"", ["鼓励"], "商业银行加大对居家和社区养老服务行业的信贷支持，创新贷款担保方式，开发适应需求的养老金融产品"⟩
theorem rule_fce799a30c2e_28 (e : Evidence) (f : String → Fact) :
    ((review check_fce799a30c2e_28 e).1 = .recorded ↔
      check_fce799a30c2e_28.verbs ≠ [] ∧ e.scope check_fce799a30c2e_28.context = .yes ∧
      e.sameSubject check_fce799a30c2e_28.subject = .yes ∧
      ∀ v ∈ check_fce799a30c2e_28.verbs, e.measure v check_fce799a30c2e_28.subject = .yes) ∧
    review check_fce799a30c2e_28 {e with outcome := f} = ((review check_fce799a30c2e_28 e).1, f check_fce799a30c2e_28.subject) :=
  ⟨recorded_iff check_fce799a30c2e_28 e, outcome_independent check_fce799a30c2e_28 e f⟩
example : tests check_fce799a30c2e_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第五十二条（节选）　县级以上人民政府及有关部门支持发展数字智能和绿色低碳融合的新技术、新产品和解决方案，加快工业互联网和大数据、云计算、数字孪生、区块链等新一代信息技术在绿色制造领域的应用，推动产业绿色增长、高质量发展。
工作措施与目标分列核对
-/
def check_40d861e5aaf1_52 : Rule :=
  ⟨"县级以上人民政府及有关部门", ["支持"], "发展数字智能和绿色低碳融合的新技术、新产品和解决方案，加快工业互联网和大数据、云计算、数字孪生、区块链等新一代信息技术在绿色制造领域的应用，推动产业绿色增长、高质量发展"⟩
theorem rule_40d861e5aaf1_52 (e : Evidence) (f : String → Fact) :
    ((review check_40d861e5aaf1_52 e).1 = .recorded ↔
      check_40d861e5aaf1_52.verbs ≠ [] ∧ e.scope check_40d861e5aaf1_52.context = .yes ∧
      e.sameSubject check_40d861e5aaf1_52.subject = .yes ∧
      ∀ v ∈ check_40d861e5aaf1_52.verbs, e.measure v check_40d861e5aaf1_52.subject = .yes) ∧
    review check_40d861e5aaf1_52 {e with outcome := f} = ((review check_40d861e5aaf1_52 e).1, f check_40d861e5aaf1_52.subject) :=
  ⟨recorded_iff check_40d861e5aaf1_52 e, outcome_independent check_40d861e5aaf1_52 e f⟩
example : tests check_40d861e5aaf1_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第三条（节选）　各级人民政府依法保障民办学校的办学自主权，保障民办学校举办者、校长、教职工和受教育者的合法权益。
工作措施与目标分列核对
-/
def check_22f965fc617c_3 : Rule :=
  ⟨"各级人民政府依法", ["保障"], "民办学校的办学自主权，保障民办学校举办者、校长、教职工和受教育者的合法权益"⟩
theorem rule_22f965fc617c_3 (e : Evidence) (f : String → Fact) :
    ((review check_22f965fc617c_3 e).1 = .recorded ↔
      check_22f965fc617c_3.verbs ≠ [] ∧ e.scope check_22f965fc617c_3.context = .yes ∧
      e.sameSubject check_22f965fc617c_3.subject = .yes ∧
      ∀ v ∈ check_22f965fc617c_3.verbs, e.measure v check_22f965fc617c_3.subject = .yes) ∧
    review check_22f965fc617c_3 {e with outcome := f} = ((review check_22f965fc617c_3 e).1, f check_22f965fc617c_3.subject) :=
  ⟨recorded_iff check_22f965fc617c_3 e, outcome_independent check_22f965fc617c_3 e f⟩
example : tests check_22f965fc617c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第十六条（节选）　鼓励和规范节能服务机构的发展，支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证以及节能知识的宣传、培训和提供节能信息、节能示范等节能服务。
两项措施逐项核对
-/
def check_bfb2189f743e_16 : Rule :=
  ⟨"", ["鼓励", "规范"], "节能服务机构的发展，支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证以及节能知识的宣传、培训和提供节能信息、节能示范等节能服务"⟩
theorem rule_bfb2189f743e_16 (e : Evidence) (f : String → Fact) :
    ((review check_bfb2189f743e_16 e).1 = .recorded ↔
      check_bfb2189f743e_16.verbs ≠ [] ∧ e.scope check_bfb2189f743e_16.context = .yes ∧
      e.sameSubject check_bfb2189f743e_16.subject = .yes ∧
      ∀ v ∈ check_bfb2189f743e_16.verbs, e.measure v check_bfb2189f743e_16.subject = .yes) ∧
    review check_bfb2189f743e_16 {e with outcome := f} = ((review check_bfb2189f743e_16 e).1, f check_bfb2189f743e_16.subject) :=
  ⟨recorded_iff check_bfb2189f743e_16 e, outcome_independent check_bfb2189f743e_16 e f⟩
example : tests check_bfb2189f743e_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第五十六条（节选）　提倡文明用能消费方式，引导和鼓励城乡居民生活用能采用节能产品。
工作措施与目标分列核对
-/
def check_bfb2189f743e_56 : Rule :=
  ⟨"", ["提倡"], "文明用能消费方式，引导和鼓励城乡居民生活用能采用节能产品"⟩
theorem rule_bfb2189f743e_56 (e : Evidence) (f : String → Fact) :
    ((review check_bfb2189f743e_56 e).1 = .recorded ↔
      check_bfb2189f743e_56.verbs ≠ [] ∧ e.scope check_bfb2189f743e_56.context = .yes ∧
      e.sameSubject check_bfb2189f743e_56.subject = .yes ∧
      ∀ v ∈ check_bfb2189f743e_56.verbs, e.measure v check_bfb2189f743e_56.subject = .yes) ∧
    review check_bfb2189f743e_56 {e with outcome := f} = ((review check_bfb2189f743e_56 e).1, f check_bfb2189f743e_56.subject) :=
  ⟨recorded_iff check_bfb2189f743e_56 e, outcome_independent check_bfb2189f743e_56 e f⟩
example : tests check_bfb2189f743e_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与非物质文化遗产保护工作，鼓励其捐赠非物质文化遗产实物、资料或者捐赠资金。
两项措施逐项核对
-/
def check_6ca64c738f2d_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织参与非物质文化遗产保护工作，鼓励其捐赠非物质文化遗产实物、资料或者捐赠资金"⟩
theorem rule_6ca64c738f2d_8 (e : Evidence) (f : String → Fact) :
    ((review check_6ca64c738f2d_8 e).1 = .recorded ↔
      check_6ca64c738f2d_8.verbs ≠ [] ∧ e.scope check_6ca64c738f2d_8.context = .yes ∧
      e.sameSubject check_6ca64c738f2d_8.subject = .yes ∧
      ∀ v ∈ check_6ca64c738f2d_8.verbs, e.measure v check_6ca64c738f2d_8.subject = .yes) ∧
    review check_6ca64c738f2d_8 {e with outcome := f} = ((review check_6ca64c738f2d_8 e).1, f check_6ca64c738f2d_8.subject) :=
  ⟨recorded_iff check_6ca64c738f2d_8 e, outcome_independent check_6ca64c738f2d_8 e f⟩
example : tests check_6ca64c738f2d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第二条（节选）　本省各级人民代表大会、县级以上人民代表大会常务委员会开展预算审查监督工作，适用本条例。
工作措施与目标分列核对
-/
def check_8cc466d56f62_2 : Rule :=
  ⟨"本省各级人民代表大会、县级以上人民代表大会常务委员会", ["开展"], "预算审查监督工作，适用本条例"⟩
theorem rule_8cc466d56f62_2 (e : Evidence) (f : String → Fact) :
    ((review check_8cc466d56f62_2 e).1 = .recorded ↔
      check_8cc466d56f62_2.verbs ≠ [] ∧ e.scope check_8cc466d56f62_2.context = .yes ∧
      e.sameSubject check_8cc466d56f62_2.subject = .yes ∧
      ∀ v ∈ check_8cc466d56f62_2.verbs, e.measure v check_8cc466d56f62_2.subject = .yes) ∧
    review check_8cc466d56f62_2 {e with outcome := f} = ((review check_8cc466d56f62_2 e).1, f check_8cc466d56f62_2.subject) :=
  ⟨recorded_iff check_8cc466d56f62_2 e, outcome_independent check_8cc466d56f62_2 e f⟩
example : tests check_8cc466d56f62_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
