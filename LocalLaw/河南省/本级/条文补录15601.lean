import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第三十一条（节选）　鼓励行业协会在会员中开展专利知识的宣传和培训，支持会员进行发明创造，申请和实施专利，教育、督促会员尊重他人专利权，建立专利保护自律机制，为会员提供专利信息咨询、预警、维权援助等服务。
地方行动与政策成效分开记录
-/
def check_7c9c807c1a6a_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "行业协会在会员中开展专利知识的宣传和培训，支持会员进行发明创造，申请和实施专利，教育、督促会员尊重他人专利权，建立专利保护自律机制，为会员提供专利信息咨询、预警、维权援助等服务"⟩
theorem rule_7c9c807c1a6a_31 (e : Evidence) (f : String → Fact) :
    ((review check_7c9c807c1a6a_31 e).1 = .recorded ↔
      check_7c9c807c1a6a_31.verbs ≠ [] ∧ e.scope check_7c9c807c1a6a_31.context = .yes ∧
      e.sameSubject check_7c9c807c1a6a_31.subject = .yes ∧
      ∀ v ∈ check_7c9c807c1a6a_31.verbs, e.measure v check_7c9c807c1a6a_31.subject = .yes) ∧
    review check_7c9c807c1a6a_31 {e with outcome := f} = ((review check_7c9c807c1a6a_31 e).1, f check_7c9c807c1a6a_31.subject) :=
  ⟨recorded_iff check_7c9c807c1a6a_31 e, outcome_independent check_7c9c807c1a6a_31 e f⟩
example : tests check_7c9c807c1a6a_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十五条（节选）　完善服务、优化机制，推进种业领域创新平台建设，实现研发平台体系化、高级化、智能化。
地方行动与政策成效分开记录
-/
def check_1fe9cc259ca2_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "服务、优化机制，推进种业领域创新平台建设，实现研发平台体系化、高级化、智能化"⟩
theorem rule_1fe9cc259ca2_15 (e : Evidence) (f : String → Fact) :
    ((review check_1fe9cc259ca2_15 e).1 = .recorded ↔
      check_1fe9cc259ca2_15.verbs ≠ [] ∧ e.scope check_1fe9cc259ca2_15.context = .yes ∧
      e.sameSubject check_1fe9cc259ca2_15.subject = .yes ∧
      ∀ v ∈ check_1fe9cc259ca2_15.verbs, e.measure v check_1fe9cc259ca2_15.subject = .yes) ∧
    review check_1fe9cc259ca2_15 {e with outcome := f} = ((review check_1fe9cc259ca2_15 e).1, f check_1fe9cc259ca2_15.subject) :=
  ⟨recorded_iff check_1fe9cc259ca2_15 e, outcome_independent check_1fe9cc259ca2_15 e f⟩
example : tests check_1fe9cc259ca2_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二十五条（节选）　积极推进繁种制种基地、种子仓储、种子加工等基础设施设备的标准化建设，鼓励推广使用高效、安全制种采种技术和先进适用的制种采种机械。
地方行动与政策成效分开记录
-/
def check_1fe9cc259ca2_25 : Rule :=
  ⟨"积极", ["推进"], "繁种制种基地、种子仓储、种子加工等基础设施设备的标准化建设，鼓励推广使用高效、安全制种采种技术和先进适用的制种采种机械"⟩
theorem rule_1fe9cc259ca2_25 (e : Evidence) (f : String → Fact) :
    ((review check_1fe9cc259ca2_25 e).1 = .recorded ↔
      check_1fe9cc259ca2_25.verbs ≠ [] ∧ e.scope check_1fe9cc259ca2_25.context = .yes ∧
      e.sameSubject check_1fe9cc259ca2_25.subject = .yes ∧
      ∀ v ∈ check_1fe9cc259ca2_25.verbs, e.measure v check_1fe9cc259ca2_25.subject = .yes) ∧
    review check_1fe9cc259ca2_25 {e with outcome := f} = ((review check_1fe9cc259ca2_25 e).1, f check_1fe9cc259ca2_25.subject) :=
  ⟨recorded_iff check_1fe9cc259ca2_25 e, outcome_independent check_1fe9cc259ca2_25 e f⟩
example : tests check_1fe9cc259ca2_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二十六条（节选）　鼓励支持中原农谷大型优势种业企业引进战略投资者，吸引社会资本投入，推进种业企业兼并重组，组建大型育繁推一体化种业集团，提升企业集中度，增强种业企业竞争力和抗风险能力。
地方行动与政策成效分开记录
-/
def check_1fe9cc259ca2_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持中原农谷大型优势种业企业引进战略投资者，吸引社会资本投入，推进种业企业兼并重组，组建大型育繁推一体化种业集团，提升企业集中度，增强种业企业竞争力和抗风险能力"⟩
theorem rule_1fe9cc259ca2_26 (e : Evidence) (f : String → Fact) :
    ((review check_1fe9cc259ca2_26 e).1 = .recorded ↔
      check_1fe9cc259ca2_26.verbs ≠ [] ∧ e.scope check_1fe9cc259ca2_26.context = .yes ∧
      e.sameSubject check_1fe9cc259ca2_26.subject = .yes ∧
      ∀ v ∈ check_1fe9cc259ca2_26.verbs, e.measure v check_1fe9cc259ca2_26.subject = .yes) ∧
    review check_1fe9cc259ca2_26 {e with outcome := f} = ((review check_1fe9cc259ca2_26 e).1, f check_1fe9cc259ca2_26.subject) :=
  ⟨recorded_iff check_1fe9cc259ca2_26 e, outcome_independent check_1fe9cc259ca2_26 e f⟩
example : tests check_1fe9cc259ca2_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二十九条（节选）　完善农业技术推广服务网络，支持建立政府扶持和市场化运作相结合的农技推广模式，示范推广各类新品种、新技术；
地方行动与政策成效分开记录
-/
def check_1fe9cc259ca2_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "农业技术推广服务网络，支持建立政府扶持和市场化运作相结合的农技推广模式，示范推广各类新品种、新技术"⟩
theorem rule_1fe9cc259ca2_29 (e : Evidence) (f : String → Fact) :
    ((review check_1fe9cc259ca2_29 e).1 = .recorded ↔
      check_1fe9cc259ca2_29.verbs ≠ [] ∧ e.scope check_1fe9cc259ca2_29.context = .yes ∧
      e.sameSubject check_1fe9cc259ca2_29.subject = .yes ∧
      ∀ v ∈ check_1fe9cc259ca2_29.verbs, e.measure v check_1fe9cc259ca2_29.subject = .yes) ∧
    review check_1fe9cc259ca2_29 {e with outcome := f} = ((review check_1fe9cc259ca2_29 e).1, f check_1fe9cc259ca2_29.subject) :=
  ⟨recorded_iff check_1fe9cc259ca2_29 e, outcome_independent check_1fe9cc259ca2_29 e f⟩
example : tests check_1fe9cc259ca2_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四十三条（节选）　支持中原农谷申请设立综合保税区、出口监管仓库和进口保税仓库，促进涉农跨境贸易相关产业向中原农谷集聚。
地方行动与政策成效分开记录
-/
def check_1fe9cc259ca2_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中原农谷申请设立综合保税区、出口监管仓库和进口保税仓库，促进涉农跨境贸易相关产业向中原农谷集聚"⟩
theorem rule_1fe9cc259ca2_43 (e : Evidence) (f : String → Fact) :
    ((review check_1fe9cc259ca2_43 e).1 = .recorded ↔
      check_1fe9cc259ca2_43.verbs ≠ [] ∧ e.scope check_1fe9cc259ca2_43.context = .yes ∧
      e.sameSubject check_1fe9cc259ca2_43.subject = .yes ∧
      ∀ v ∈ check_1fe9cc259ca2_43.verbs, e.measure v check_1fe9cc259ca2_43.subject = .yes) ∧
    review check_1fe9cc259ca2_43 {e with outcome := f} = ((review check_1fe9cc259ca2_43 e).1, f check_1fe9cc259ca2_43.subject) :=
  ⟨recorded_iff check_1fe9cc259ca2_43 e, outcome_independent check_1fe9cc259ca2_43 e f⟩
example : tests check_1fe9cc259ca2_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第十六条（节选）　完善粮食生产功能区、重要农产品生产保护区支持政策，加强粮食生产、储备和流通能力建设，建设国家粮食生产核心区。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "粮食生产功能区、重要农产品生产保护区支持政策，加强粮食生产、储备和流通能力建设，建设国家粮食生产核心区"⟩
theorem rule_5f8b6588fa94_16 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_16 e).1 = .recorded ↔
      check_5f8b6588fa94_16.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_16.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_16.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_16.verbs, e.measure v check_5f8b6588fa94_16.subject = .yes) ∧
    review check_5f8b6588fa94_16 {e with outcome := f} = ((review check_5f8b6588fa94_16 e).1, f check_5f8b6588fa94_16.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_16 e, outcome_independent check_5f8b6588fa94_16 e f⟩
example : tests check_5f8b6588fa94_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第十八条（节选）　支持以规模种养为基础，以精深加工为重点，以科技集成为动力，以品牌营销为牵引，构建国家、省、市、县四级现代农业产业园体系，打造高起点、高标准的现代农业发展先行区。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "以规模种养为基础，以精深加工为重点，以科技集成为动力，以品牌营销为牵引，构建国家、省、市、县四级现代农业产业园体系，打造高起点、高标准的现代农业发展先行区"⟩
theorem rule_5f8b6588fa94_18 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_18 e).1 = .recorded ↔
      check_5f8b6588fa94_18.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_18.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_18.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_18.verbs, e.measure v check_5f8b6588fa94_18.subject = .yes) ∧
    review check_5f8b6588fa94_18 {e with outcome := f} = ((review check_5f8b6588fa94_18 e).1, f check_5f8b6588fa94_18.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_18 e, outcome_independent check_5f8b6588fa94_18 e f⟩
example : tests check_5f8b6588fa94_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第二十一条（节选）　加强农村商业体系建设，加强农村电子商务人才培养和平台建设，培育和壮大农村电子商务市场，发展线上线下融合的现代农村商品流通和服务网络，实现城乡生产与消费多层次对接。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农村商业体系建设，加强农村电子商务人才培养和平台建设，培育和壮大农村电子商务市场，发展线上线下融合的现代农村商品流通和服务网络，实现城乡生产与消费多层次对接"⟩
theorem rule_5f8b6588fa94_21 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_21 e).1 = .recorded ↔
      check_5f8b6588fa94_21.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_21.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_21.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_21.verbs, e.measure v check_5f8b6588fa94_21.subject = .yes) ∧
    review check_5f8b6588fa94_21 {e with outcome := f} = ((review check_5f8b6588fa94_21 e).1, f check_5f8b6588fa94_21.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_21 e, outcome_independent check_5f8b6588fa94_21 e f⟩
example : tests check_5f8b6588fa94_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第三十条（节选）　加强农村人居环境整治，建立政府、村级组织、运营企业、农民等参与机制，系统推进农村环境改善提升。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农村人居环境整治，建立政府、村级组织、运营企业、农民等参与机制，系统推进农村环境改善提升"⟩
theorem rule_5f8b6588fa94_30 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_30 e).1 = .recorded ↔
      check_5f8b6588fa94_30.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_30.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_30.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_30.verbs, e.measure v check_5f8b6588fa94_30.subject = .yes) ∧
    review check_5f8b6588fa94_30 {e with outcome := f} = ((review check_5f8b6588fa94_30 e).1, f check_5f8b6588fa94_30.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_30 e, outcome_independent check_5f8b6588fa94_30 e f⟩
example : tests check_5f8b6588fa94_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第三十五条（节选）　加强村庄公共照明设施建设，整治公共空间和庭院环境，推进村庄绿化亮化美化，提升村容村貌。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "村庄公共照明设施建设，整治公共空间和庭院环境，推进村庄绿化亮化美化，提升村容村貌"⟩
theorem rule_5f8b6588fa94_35 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_35 e).1 = .recorded ↔
      check_5f8b6588fa94_35.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_35.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_35.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_35.verbs, e.measure v check_5f8b6588fa94_35.subject = .yes) ∧
    review check_5f8b6588fa94_35 {e with outcome := f} = ((review check_5f8b6588fa94_35 e).1, f check_5f8b6588fa94_35.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_35 e, outcome_independent check_5f8b6588fa94_35 e f⟩
example : tests check_5f8b6588fa94_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第三十八条（节选）　加强乡村文明建设，建好用好新时代文明实践中心，支持农村志愿服务组织发展，丰富农民精神文化和体育生活。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "乡村文明建设，建好用好新时代文明实践中心，支持农村志愿服务组织发展，丰富农民精神文化和体育生活"⟩
theorem rule_5f8b6588fa94_38 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_38 e).1 = .recorded ↔
      check_5f8b6588fa94_38.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_38.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_38.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_38.verbs, e.measure v check_5f8b6588fa94_38.subject = .yes) ∧
    review check_5f8b6588fa94_38 {e with outcome := f} = ((review check_5f8b6588fa94_38 e).1, f check_5f8b6588fa94_38.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_38 e, outcome_independent check_5f8b6588fa94_38 e f⟩
example : tests check_5f8b6588fa94_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第三十九条（节选）　加强红色文化和爱国主义、集体主义、社会主义教育，弘扬焦裕禄精神、红旗渠精神、大别山精神、愚公移山精神，传承中原优秀传统文化，铸牢中华民族共同体意识。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "红色文化和爱国主义、集体主义、社会主义教育，弘扬焦裕禄精神、红旗渠精神、大别山精神、愚公移山精神，传承中原优秀传统文化，铸牢中华民族共同体意识"⟩
theorem rule_5f8b6588fa94_39 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_39 e).1 = .recorded ↔
      check_5f8b6588fa94_39.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_39.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_39.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_39.verbs, e.measure v check_5f8b6588fa94_39.subject = .yes) ∧
    review check_5f8b6588fa94_39 {e with outcome := f} = ((review check_5f8b6588fa94_39 e).1, f check_5f8b6588fa94_39.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_39 e, outcome_independent check_5f8b6588fa94_39 e f⟩
example : tests check_5f8b6588fa94_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第四十二条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，健全党组织领导下的自治、法治、德治相结合的乡村社会治理体系。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，健全党组织领导下的自治、法治、德治相结合的乡村社会治理体系"⟩
theorem rule_5f8b6588fa94_42 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_42 e).1 = .recorded ↔
      check_5f8b6588fa94_42.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_42.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_42.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_42.verbs, e.measure v check_5f8b6588fa94_42.subject = .yes) ∧
    review check_5f8b6588fa94_42 {e with outcome := f} = ((review check_5f8b6588fa94_42 e).1, f check_5f8b6588fa94_42.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_42 e, outcome_independent check_5f8b6588fa94_42 e f⟩
example : tests check_5f8b6588fa94_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第四十三条（节选）　加强乡村便民服务体系建设，增强乡镇便民服务能力，优化乡镇政务服务流程，全面推进一窗式受理、一站式办理，提高服务农业生产和农民生活的智能化、便民化水平。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "乡村便民服务体系建设，增强乡镇便民服务能力，优化乡镇政务服务流程，全面推进一窗式受理、一站式办理，提高服务农业生产和农民生活的智能化、便民化水平"⟩
theorem rule_5f8b6588fa94_43 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_43 e).1 = .recorded ↔
      check_5f8b6588fa94_43.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_43.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_43.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_43.verbs, e.measure v check_5f8b6588fa94_43.subject = .yes) ∧
    review check_5f8b6588fa94_43 {e with outcome := f} = ((review check_5f8b6588fa94_43 e).1, f check_5f8b6588fa94_43.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_43 e, outcome_independent check_5f8b6588fa94_43 e f⟩
example : tests check_5f8b6588fa94_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第四十五条（节选）　建立村干部后备人才库，健全从优秀村干部中选拔乡镇领导干部、考录乡镇公务员、招聘乡镇事业单位工作人员的机制，选拔优秀人才到乡镇、村工作。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "村干部后备人才库，健全从优秀村干部中选拔乡镇领导干部、考录乡镇公务员、招聘乡镇事业单位工作人员的机制，选拔优秀人才到乡镇、村工作"⟩
theorem rule_5f8b6588fa94_45 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_45 e).1 = .recorded ↔
      check_5f8b6588fa94_45.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_45.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_45.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_45.verbs, e.measure v check_5f8b6588fa94_45.subject = .yes) ∧
    review check_5f8b6588fa94_45 {e with outcome := f} = ((review check_5f8b6588fa94_45 e).1, f check_5f8b6588fa94_45.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_45 e, outcome_independent check_5f8b6588fa94_45 e f⟩
example : tests check_5f8b6588fa94_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第四十八条（节选）　加强乡村自然灾害防御系统建设，建立健全水旱、气象、地震、地质、生物等灾害监测预警体系，强化预警信号传播和防灾减灾知识普及，提升乡村防范自然灾害的能力。
地方行动与政策成效分开记录
-/
def check_5f8b6588fa94_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "乡村自然灾害防御系统建设，建立健全水旱、气象、地震、地质、生物等灾害监测预警体系，强化预警信号传播和防灾减灾知识普及，提升乡村防范自然灾害的能力"⟩
theorem rule_5f8b6588fa94_48 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_48 e).1 = .recorded ↔
      check_5f8b6588fa94_48.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_48.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_48.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_48.verbs, e.measure v check_5f8b6588fa94_48.subject = .yes) ∧
    review check_5f8b6588fa94_48 {e with outcome := f} = ((review check_5f8b6588fa94_48 e).1, f check_5f8b6588fa94_48.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_48 e, outcome_independent check_5f8b6588fa94_48 e f⟩
example : tests check_5f8b6588fa94_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第十五条（节选）　发挥机构编制在管理全流程中的基础性作用，对编制使用实行实名管理，建立机构编制管理同组织人事、财政预算管理共享的信息平台。
地方行动与政策成效分开记录
-/
def check_c5bf98457382_15 : Rule :=
  ⟨"发挥机构", ["编制"], "在管理全流程中的基础性作用，对编制使用实行实名管理，建立机构编制管理同组织人事、财政预算管理共享的信息平台"⟩
theorem rule_c5bf98457382_15 (e : Evidence) (f : String → Fact) :
    ((review check_c5bf98457382_15 e).1 = .recorded ↔
      check_c5bf98457382_15.verbs ≠ [] ∧ e.scope check_c5bf98457382_15.context = .yes ∧
      e.sameSubject check_c5bf98457382_15.subject = .yes ∧
      ∀ v ∈ check_c5bf98457382_15.verbs, e.measure v check_c5bf98457382_15.subject = .yes) ∧
    review check_c5bf98457382_15 {e with outcome := f} = ((review check_c5bf98457382_15 e).1, f check_c5bf98457382_15.subject) :=
  ⟨recorded_iff check_c5bf98457382_15 e, outcome_independent check_c5bf98457382_15 e f⟩
example : tests check_c5bf98457382_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第十九条（节选）　加强划转、撤销、合并、分立以及转为企业的事业单位国有资产管理，做好资产清查、移交、接收、划转和管理工作，并妥善处理各项遗留问题，确保国有资产安全。
地方行动与政策成效分开记录
-/
def check_c5bf98457382_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "划转、撤销、合并、分立以及转为企业的事业单位国有资产管理，做好资产清查、移交、接收、划转和管理工作，并妥善处理各项遗留问题，确保国有资产安全"⟩
theorem rule_c5bf98457382_19 (e : Evidence) (f : String → Fact) :
    ((review check_c5bf98457382_19 e).1 = .recorded ↔
      check_c5bf98457382_19.verbs ≠ [] ∧ e.scope check_c5bf98457382_19.context = .yes ∧
      e.sameSubject check_c5bf98457382_19.subject = .yes ∧
      ∀ v ∈ check_c5bf98457382_19.verbs, e.measure v check_c5bf98457382_19.subject = .yes) ∧
    review check_c5bf98457382_19 {e with outcome := f} = ((review check_c5bf98457382_19 e).1, f check_c5bf98457382_19.subject) :=
  ⟨recorded_iff check_c5bf98457382_19 e, outcome_independent check_c5bf98457382_19 e f⟩
example : tests check_c5bf98457382_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第三条（节选）　专门委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和发展全过程人民民主，依法承担省人民代表大会及其常务委员会的立法、监督等具体组织实施工作，为省人民代表大会及其常务委员会依法履行职责发挥积极作用。
地方行动与政策成效分开记录
-/
def check_5030e1fb82bc_3 : Rule :=
  ⟨"专门委员会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和发展全过程人民民主，依法承担省人民代表大会及其常务委员会的立法、监督等具体组织实施工作，为省人民代表大会及其常务委员会依法履行职责发挥积极作用"⟩
theorem rule_5030e1fb82bc_3 (e : Evidence) (f : String → Fact) :
    ((review check_5030e1fb82bc_3 e).1 = .recorded ↔
      check_5030e1fb82bc_3.verbs ≠ [] ∧ e.scope check_5030e1fb82bc_3.context = .yes ∧
      e.sameSubject check_5030e1fb82bc_3.subject = .yes ∧
      ∀ v ∈ check_5030e1fb82bc_3.verbs, e.measure v check_5030e1fb82bc_3.subject = .yes) ∧
    review check_5030e1fb82bc_3 {e with outcome := f} = ((review check_5030e1fb82bc_3 e).1, f check_5030e1fb82bc_3.subject) :=
  ⟨recorded_iff check_5030e1fb82bc_3 e, outcome_independent check_5030e1fb82bc_3 e f⟩
example : tests check_5030e1fb82bc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_f58f26040028_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_f58f26040028_2 (e : Evidence) (f : String → Fact) :
    ((review check_f58f26040028_2 e).1 = .recorded ↔
      check_f58f26040028_2.verbs ≠ [] ∧ e.scope check_f58f26040028_2.context = .yes ∧
      e.sameSubject check_f58f26040028_2.subject = .yes ∧
      ∀ v ∈ check_f58f26040028_2.verbs, e.measure v check_f58f26040028_2.subject = .yes) ∧
    review check_f58f26040028_2 {e with outcome := f} = ((review check_f58f26040028_2 e).1, f check_f58f26040028_2.subject) :=
  ⟨recorded_iff check_f58f26040028_2 e, outcome_independent check_f58f26040028_2 e f⟩
example : tests check_f58f26040028_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_f58f26040028_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_f58f26040028_3 (e : Evidence) (f : String → Fact) :
    ((review check_f58f26040028_3 e).1 = .recorded ↔
      check_f58f26040028_3.verbs ≠ [] ∧ e.scope check_f58f26040028_3.context = .yes ∧
      e.sameSubject check_f58f26040028_3.subject = .yes ∧
      ∀ v ∈ check_f58f26040028_3.verbs, e.measure v check_f58f26040028_3.subject = .yes) ∧
    review check_f58f26040028_3 {e with outcome := f} = ((review check_f58f26040028_3 e).1, f check_f58f26040028_3.subject) :=
  ⟨recorded_iff check_f58f26040028_3 e, outcome_independent check_f58f26040028_3 e f⟩
example : tests check_f58f26040028_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十六条（节选）　县级以上地方工会、产业工会依法维护职工合法权益，对企业集体协商和签订集体合同情况进行指导，调查了解集体合同的履行情况，参与集体合同的监督检查。
地方行动与政策成效分开记录
-/
def check_7badb2e6bccf_26 : Rule :=
  ⟨"县级以上地方工会、产业工会依法", ["维护"], "职工合法权益，对企业集体协商和签订集体合同情况进行指导，调查了解集体合同的履行情况，参与集体合同的监督检查"⟩
theorem rule_7badb2e6bccf_26 (e : Evidence) (f : String → Fact) :
    ((review check_7badb2e6bccf_26 e).1 = .recorded ↔
      check_7badb2e6bccf_26.verbs ≠ [] ∧ e.scope check_7badb2e6bccf_26.context = .yes ∧
      e.sameSubject check_7badb2e6bccf_26.subject = .yes ∧
      ∀ v ∈ check_7badb2e6bccf_26.verbs, e.measure v check_7badb2e6bccf_26.subject = .yes) ∧
    review check_7badb2e6bccf_26 {e with outcome := f} = ((review check_7badb2e6bccf_26 e).1, f check_7badb2e6bccf_26.subject) :=
  ⟨recorded_iff check_7badb2e6bccf_26 e, outcome_independent check_7badb2e6bccf_26 e f⟩
example : tests check_7badb2e6bccf_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十条（节选）　鼓励、支持供销合作社完善农产品冷链物流布局，合理推动农产品集散地、批发市场、零售终端等流通设施建设，加强产销对接，打造名优特新农产品，开展消费帮扶，发挥农产品销售大平台作用，提高农产品流通服务能力，融入服务全国统一大市场建设。
同一事项的两项地方行动记录
-/
def check_c61d383ebe2d_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "供销合作社完善农产品冷链物流布局，合理推动农产品集散地、批发市场、零售终端等流通设施建设，加强产销对接，打造名优特新农产品，开展消费帮扶，发挥农产品销售大平台作用，提高农产品流通服务能力，融入服务全国统一大市场建设"⟩
theorem rule_c61d383ebe2d_20 (e : Evidence) (f : String → Fact) :
    ((review check_c61d383ebe2d_20 e).1 = .recorded ↔
      check_c61d383ebe2d_20.verbs ≠ [] ∧ e.scope check_c61d383ebe2d_20.context = .yes ∧
      e.sameSubject check_c61d383ebe2d_20.subject = .yes ∧
      ∀ v ∈ check_c61d383ebe2d_20.verbs, e.measure v check_c61d383ebe2d_20.subject = .yes) ∧
    review check_c61d383ebe2d_20 {e with outcome := f} = ((review check_c61d383ebe2d_20 e).1, f check_c61d383ebe2d_20.subject) :=
  ⟨recorded_iff check_c61d383ebe2d_20 e, outcome_independent check_c61d383ebe2d_20 e f⟩
example : tests check_c61d383ebe2d_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第二十六条（节选）　鼓励在产业集聚区设立研究开发机构，对集聚区内的研究开发机构、技术检测机构，政府有关部门在项目立项、经费资助等方面给以优先支持。
地方行动与政策成效分开记录
-/
def check_5e5278600723_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "在产业集聚区设立研究开发机构，对集聚区内的研究开发机构、技术检测机构，政府有关部门在项目立项、经费资助等方面给以优先支持"⟩
theorem rule_5e5278600723_26 (e : Evidence) (f : String → Fact) :
    ((review check_5e5278600723_26 e).1 = .recorded ↔
      check_5e5278600723_26.verbs ≠ [] ∧ e.scope check_5e5278600723_26.context = .yes ∧
      e.sameSubject check_5e5278600723_26.subject = .yes ∧
      ∀ v ∈ check_5e5278600723_26.verbs, e.measure v check_5e5278600723_26.subject = .yes) ∧
    review check_5e5278600723_26 {e with outcome := f} = ((review check_5e5278600723_26 e).1, f check_5e5278600723_26.subject) :=
  ⟨recorded_iff check_5e5278600723_26 e, outcome_independent check_5e5278600723_26 e f⟩
example : tests check_5e5278600723_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十三条（节选）　鼓励和支持南湾水库汇水区域内的居民和相关企业采用先进适用技术，开发利用沼气等生物质能源，对农作物秸秆、农产品加工业副产品、废弃农用薄膜等进行无害化处理、综合利用。
同一事项的两项地方行动记录
-/
def check_396681e8ad0c_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "南湾水库汇水区域内的居民和相关企业采用先进适用技术，开发利用沼气等生物质能源，对农作物秸秆、农产品加工业副产品、废弃农用薄膜等进行无害化处理、综合利用"⟩
theorem rule_396681e8ad0c_13 (e : Evidence) (f : String → Fact) :
    ((review check_396681e8ad0c_13 e).1 = .recorded ↔
      check_396681e8ad0c_13.verbs ≠ [] ∧ e.scope check_396681e8ad0c_13.context = .yes ∧
      e.sameSubject check_396681e8ad0c_13.subject = .yes ∧
      ∀ v ∈ check_396681e8ad0c_13.verbs, e.measure v check_396681e8ad0c_13.subject = .yes) ∧
    review check_396681e8ad0c_13 {e with outcome := f} = ((review check_396681e8ad0c_13 e).1, f check_396681e8ad0c_13.subject) :=
  ⟨recorded_iff check_396681e8ad0c_13 e, outcome_independent check_396681e8ad0c_13 e f⟩
example : tests check_396681e8ad0c_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十五条（节选）　引导和鼓励在南湾水库汇水区域内采取生态保护措施，防止水污染物直接排入水体；
同一事项的两项地方行动记录
-/
def check_396681e8ad0c_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导", "鼓励"], "在南湾水库汇水区域内采取生态保护措施，防止水污染物直接排入水体"⟩
theorem rule_396681e8ad0c_15 (e : Evidence) (f : String → Fact) :
    ((review check_396681e8ad0c_15 e).1 = .recorded ↔
      check_396681e8ad0c_15.verbs ≠ [] ∧ e.scope check_396681e8ad0c_15.context = .yes ∧
      e.sameSubject check_396681e8ad0c_15.subject = .yes ∧
      ∀ v ∈ check_396681e8ad0c_15.verbs, e.measure v check_396681e8ad0c_15.subject = .yes) ∧
    review check_396681e8ad0c_15 {e with outcome := f} = ((review check_396681e8ad0c_15 e).1, f check_396681e8ad0c_15.subject) :=
  ⟨recorded_iff check_396681e8ad0c_15 e, outcome_independent check_396681e8ad0c_15 e f⟩
example : tests check_396681e8ad0c_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十七条（节选）　鼓励各级各类养老机构优先接收军人家属和烈士、因公牺牲军人、病故军人的遗属，并提供优惠服务。
地方行动与政策成效分开记录
-/
def check_8de74ae6bae2_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "各级各类养老机构优先接收军人家属和烈士、因公牺牲军人、病故军人的遗属，并提供优惠服务"⟩
theorem rule_8de74ae6bae2_37 (e : Evidence) (f : String → Fact) :
    ((review check_8de74ae6bae2_37 e).1 = .recorded ↔
      check_8de74ae6bae2_37.verbs ≠ [] ∧ e.scope check_8de74ae6bae2_37.context = .yes ∧
      e.sameSubject check_8de74ae6bae2_37.subject = .yes ∧
      ∀ v ∈ check_8de74ae6bae2_37.verbs, e.measure v check_8de74ae6bae2_37.subject = .yes) ∧
    review check_8de74ae6bae2_37 {e with outcome := f} = ((review check_8de74ae6bae2_37 e).1, f check_8de74ae6bae2_37.subject) :=
  ⟨recorded_iff check_8de74ae6bae2_37 e, outcome_independent check_8de74ae6bae2_37 e f⟩
example : tests check_8de74ae6bae2_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第四十二条（节选）　加强本省中药材资源保护、发展和合理利用，支持豫产道地中药材种植养殖规范化、生态化、规模化发展，完善标准体系，加快产业发展。
地方行动与政策成效分开记录
-/
def check_d03b0556b916_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "本省中药材资源保护、发展和合理利用，支持豫产道地中药材种植养殖规范化、生态化、规模化发展，完善标准体系，加快产业发展"⟩
theorem rule_d03b0556b916_42 (e : Evidence) (f : String → Fact) :
    ((review check_d03b0556b916_42 e).1 = .recorded ↔
      check_d03b0556b916_42.verbs ≠ [] ∧ e.scope check_d03b0556b916_42.context = .yes ∧
      e.sameSubject check_d03b0556b916_42.subject = .yes ∧
      ∀ v ∈ check_d03b0556b916_42.verbs, e.measure v check_d03b0556b916_42.subject = .yes) ∧
    review check_d03b0556b916_42 {e with outcome := f} = ((review check_d03b0556b916_42 e).1, f check_d03b0556b916_42.subject) :=
  ⟨recorded_iff check_d03b0556b916_42 e, outcome_independent check_d03b0556b916_42 e f⟩
example : tests check_d03b0556b916_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三十二条（节选）　实行大气重污染工业项目清洁生产审核制度。
地方行动与政策成效分开记录
-/
def check_770015c23e98_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "大气重污染工业项目清洁生产审核制度"⟩
theorem rule_770015c23e98_32 (e : Evidence) (f : String → Fact) :
    ((review check_770015c23e98_32 e).1 = .recorded ↔
      check_770015c23e98_32.verbs ≠ [] ∧ e.scope check_770015c23e98_32.context = .yes ∧
      e.sameSubject check_770015c23e98_32.subject = .yes ∧
      ∀ v ∈ check_770015c23e98_32.verbs, e.measure v check_770015c23e98_32.subject = .yes) ∧
    review check_770015c23e98_32 {e with outcome := f} = ((review check_770015c23e98_32 e).1, f check_770015c23e98_32.subject) :=
  ⟨recorded_iff check_770015c23e98_32 e, outcome_independent check_770015c23e98_32 e f⟩
example : tests check_770015c23e98_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第五十八条（节选）　实行教育督导制度。
地方行动与政策成效分开记录
-/
def check_4f5560a58513_58 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "教育督导制度"⟩
theorem rule_4f5560a58513_58 (e : Evidence) (f : String → Fact) :
    ((review check_4f5560a58513_58 e).1 = .recorded ↔
      check_4f5560a58513_58.verbs ≠ [] ∧ e.scope check_4f5560a58513_58.context = .yes ∧
      e.sameSubject check_4f5560a58513_58.subject = .yes ∧
      ∀ v ∈ check_4f5560a58513_58.verbs, e.measure v check_4f5560a58513_58.subject = .yes) ∧
    review check_4f5560a58513_58 {e with outcome := f} = ((review check_4f5560a58513_58 e).1, f check_4f5560a58513_58.subject) :=
  ⟨recorded_iff check_4f5560a58513_58 e, outcome_independent check_4f5560a58513_58 e f⟩
example : tests check_4f5560a58513_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二条（节选）　实行男女平等是国家的基本国策。
地方行动与政策成效分开记录
-/
def check_cdbfca7e26ee_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "男女平等是国家的基本国策"⟩
theorem rule_cdbfca7e26ee_2 (e : Evidence) (f : String → Fact) :
    ((review check_cdbfca7e26ee_2 e).1 = .recorded ↔
      check_cdbfca7e26ee_2.verbs ≠ [] ∧ e.scope check_cdbfca7e26ee_2.context = .yes ∧
      e.sameSubject check_cdbfca7e26ee_2.subject = .yes ∧
      ∀ v ∈ check_cdbfca7e26ee_2.verbs, e.measure v check_cdbfca7e26ee_2.subject = .yes) ∧
    review check_cdbfca7e26ee_2 {e with outcome := f} = ((review check_cdbfca7e26ee_2 e).1, f check_cdbfca7e26ee_2.subject) :=
  ⟨recorded_iff check_cdbfca7e26ee_2 e, outcome_independent check_cdbfca7e26ee_2 e f⟩
example : tests check_cdbfca7e26ee_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十七条（节选）　县级以上地方总工会设立法律服务机构，依法为所属工会和职工提供法律援助等法律服务。
地方行动与政策成效分开记录
-/
def check_7ed7c9915be5_27 : Rule :=
  ⟨"县级以上地方总工会", ["设立"], "法律服务机构，依法为所属工会和职工提供法律援助等法律服务"⟩
theorem rule_7ed7c9915be5_27 (e : Evidence) (f : String → Fact) :
    ((review check_7ed7c9915be5_27 e).1 = .recorded ↔
      check_7ed7c9915be5_27.verbs ≠ [] ∧ e.scope check_7ed7c9915be5_27.context = .yes ∧
      e.sameSubject check_7ed7c9915be5_27.subject = .yes ∧
      ∀ v ∈ check_7ed7c9915be5_27.verbs, e.measure v check_7ed7c9915be5_27.subject = .yes) ∧
    review check_7ed7c9915be5_27 {e with outcome := f} = ((review check_7ed7c9915be5_27 e).1, f check_7ed7c9915be5_27.subject) :=
  ⟨recorded_iff check_7ed7c9915be5_27 e, outcome_independent check_7ed7c9915be5_27 e f⟩
example : tests check_7ed7c9915be5_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十四条（节选）　鼓励自然人、法人和非法人组织依法开放非公共数据，促进数据融合创新。
地方行动与政策成效分开记录
-/
def check_377cd21f679c_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "自然人、法人和非法人组织依法开放非公共数据，促进数据融合创新"⟩
theorem rule_377cd21f679c_24 (e : Evidence) (f : String → Fact) :
    ((review check_377cd21f679c_24 e).1 = .recorded ↔
      check_377cd21f679c_24.verbs ≠ [] ∧ e.scope check_377cd21f679c_24.context = .yes ∧
      e.sameSubject check_377cd21f679c_24.subject = .yes ∧
      ∀ v ∈ check_377cd21f679c_24.verbs, e.measure v check_377cd21f679c_24.subject = .yes) ∧
    review check_377cd21f679c_24 {e with outcome := f} = ((review check_377cd21f679c_24 e).1, f check_377cd21f679c_24.subject) :=
  ⟨recorded_iff check_377cd21f679c_24 e, outcome_independent check_377cd21f679c_24 e f⟩
example : tests check_377cd21f679c_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第三十三条（节选）　鼓励和支持企业、高等院校、科研机构等主体整合创新要素资源，围绕重点领域关键环节实施科技攻关，推动制造设备、基础器件、高端芯片、关键材料、软件等核心技术突破创新。
同一事项的两项地方行动记录
-/
def check_377cd21f679c_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "企业、高等院校、科研机构等主体整合创新要素资源，围绕重点领域关键环节实施科技攻关，推动制造设备、基础器件、高端芯片、关键材料、软件等核心技术突破创新"⟩
theorem rule_377cd21f679c_33 (e : Evidence) (f : String → Fact) :
    ((review check_377cd21f679c_33 e).1 = .recorded ↔
      check_377cd21f679c_33.verbs ≠ [] ∧ e.scope check_377cd21f679c_33.context = .yes ∧
      e.sameSubject check_377cd21f679c_33.subject = .yes ∧
      ∀ v ∈ check_377cd21f679c_33.verbs, e.measure v check_377cd21f679c_33.subject = .yes) ∧
    review check_377cd21f679c_33 {e with outcome := f} = ((review check_377cd21f679c_33 e).1, f check_377cd21f679c_33.subject) :=
  ⟨recorded_iff check_377cd21f679c_33 e, outcome_independent check_377cd21f679c_33 e f⟩
example : tests check_377cd21f679c_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第四十八条（节选）　推动建立红色档案保护利用联动机制，鼓励跨区域共享红色档案资源，协同开展红色档案保护利用、理论研究、馆际交流、宣传教育等活动。
地方行动与政策成效分开记录
-/
def check_072672fd3846_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立红色档案保护利用联动机制，鼓励跨区域共享红色档案资源，协同开展红色档案保护利用、理论研究、馆际交流、宣传教育等活动"⟩
theorem rule_072672fd3846_48 (e : Evidence) (f : String → Fact) :
    ((review check_072672fd3846_48 e).1 = .recorded ↔
      check_072672fd3846_48.verbs ≠ [] ∧ e.scope check_072672fd3846_48.context = .yes ∧
      e.sameSubject check_072672fd3846_48.subject = .yes ∧
      ∀ v ∈ check_072672fd3846_48.verbs, e.measure v check_072672fd3846_48.subject = .yes) ∧
    review check_072672fd3846_48 {e with outcome := f} = ((review check_072672fd3846_48 e).1, f check_072672fd3846_48.subject) :=
  ⟨recorded_iff check_072672fd3846_48 e, outcome_independent check_072672fd3846_48 e f⟩
example : tests check_072672fd3846_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第二十一条（节选）　建立孕产妇、婴儿死亡和新生儿出生缺陷报告制度。
地方行动与政策成效分开记录
-/
def check_e2026acef7d8_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "孕产妇、婴儿死亡和新生儿出生缺陷报告制度"⟩
theorem rule_e2026acef7d8_21 (e : Evidence) (f : String → Fact) :
    ((review check_e2026acef7d8_21 e).1 = .recorded ↔
      check_e2026acef7d8_21.verbs ≠ [] ∧ e.scope check_e2026acef7d8_21.context = .yes ∧
      e.sameSubject check_e2026acef7d8_21.subject = .yes ∧
      ∀ v ∈ check_e2026acef7d8_21.verbs, e.measure v check_e2026acef7d8_21.subject = .yes) ∧
    review check_e2026acef7d8_21 {e with outcome := f} = ((review check_e2026acef7d8_21 e).1, f check_e2026acef7d8_21.subject) :=
  ⟨recorded_iff check_e2026acef7d8_21 e, outcome_independent check_e2026acef7d8_21 e f⟩
example : tests check_e2026acef7d8_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第二十一条（节选）　加强基层治理队伍建设，充实基层治理骨干力量，确保数量充足、结构优良。
地方行动与政策成效分开记录
-/
def check_414b8e932f98_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "基层治理队伍建设，充实基层治理骨干力量，确保数量充足、结构优良"⟩
theorem rule_414b8e932f98_21 (e : Evidence) (f : String → Fact) :
    ((review check_414b8e932f98_21 e).1 = .recorded ↔
      check_414b8e932f98_21.verbs ≠ [] ∧ e.scope check_414b8e932f98_21.context = .yes ∧
      e.sameSubject check_414b8e932f98_21.subject = .yes ∧
      ∀ v ∈ check_414b8e932f98_21.verbs, e.measure v check_414b8e932f98_21.subject = .yes) ∧
    review check_414b8e932f98_21 {e with outcome := f} = ((review check_414b8e932f98_21 e).1, f check_414b8e932f98_21.subject) :=
  ⟨recorded_iff check_414b8e932f98_21 e, outcome_independent check_414b8e932f98_21 e f⟩
example : tests check_414b8e932f98_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三十一条（节选）　加强对新经济组织和新社会组织的政治引领和管理服务，吸纳其代表参与社区议事会、行业政策制定，充分发挥其在社会治理中的积极作用。
地方行动与政策成效分开记录
-/
def check_414b8e932f98_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对新经济组织和新社会组织的政治引领和管理服务，吸纳其代表参与社区议事会、行业政策制定，充分发挥其在社会治理中的积极作用"⟩
theorem rule_414b8e932f98_31 (e : Evidence) (f : String → Fact) :
    ((review check_414b8e932f98_31 e).1 = .recorded ↔
      check_414b8e932f98_31.verbs ≠ [] ∧ e.scope check_414b8e932f98_31.context = .yes ∧
      e.sameSubject check_414b8e932f98_31.subject = .yes ∧
      ∀ v ∈ check_414b8e932f98_31.verbs, e.measure v check_414b8e932f98_31.subject = .yes) ∧
    review check_414b8e932f98_31 {e with outcome := f} = ((review check_414b8e932f98_31 e).1, f check_414b8e932f98_31.subject) :=
  ⟨recorded_iff check_414b8e932f98_31 e, outcome_independent check_414b8e932f98_31 e f⟩
example : tests check_414b8e932f98_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第六十三条（节选）　建立健全社会信用体系，推进政务诚信、商务诚信、社会诚信和司法公信等建设，加强诚实守信的价值引导，鼓励和支持社会各方共同参与社会信用体系建设，营造诚实守信的信用环境。
地方行动与政策成效分开记录
-/
def check_414b8e932f98_63 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社会信用体系，推进政务诚信、商务诚信、社会诚信和司法公信等建设，加强诚实守信的价值引导，鼓励和支持社会各方共同参与社会信用体系建设，营造诚实守信的信用环境"⟩
theorem rule_414b8e932f98_63 (e : Evidence) (f : String → Fact) :
    ((review check_414b8e932f98_63 e).1 = .recorded ↔
      check_414b8e932f98_63.verbs ≠ [] ∧ e.scope check_414b8e932f98_63.context = .yes ∧
      e.sameSubject check_414b8e932f98_63.subject = .yes ∧
      ∀ v ∈ check_414b8e932f98_63.verbs, e.measure v check_414b8e932f98_63.subject = .yes) ∧
    review check_414b8e932f98_63 {e with outcome := f} = ((review check_414b8e932f98_63 e).1, f check_414b8e932f98_63.subject) :=
  ⟨recorded_iff check_414b8e932f98_63 e, outcome_independent check_414b8e932f98_63 e f⟩
example : tests check_414b8e932f98_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第十一条（节选）　积极支持软科学研究，扶持信息、咨询产业，推进科学技术文献、科学技术成果、专利技术等信息服务的现代化和社会化。
地方行动与政策成效分开记录
-/
def check_5f8c0b41b568_11 : Rule :=
  ⟨"积极", ["支持"], "软科学研究，扶持信息、咨询产业，推进科学技术文献、科学技术成果、专利技术等信息服务的现代化和社会化"⟩
theorem rule_5f8c0b41b568_11 (e : Evidence) (f : String → Fact) :
    ((review check_5f8c0b41b568_11 e).1 = .recorded ↔
      check_5f8c0b41b568_11.verbs ≠ [] ∧ e.scope check_5f8c0b41b568_11.context = .yes ∧
      e.sameSubject check_5f8c0b41b568_11.subject = .yes ∧
      ∀ v ∈ check_5f8c0b41b568_11.verbs, e.measure v check_5f8c0b41b568_11.subject = .yes) ∧
    review check_5f8c0b41b568_11 {e with outcome := f} = ((review check_5f8c0b41b568_11 e).1, f check_5f8c0b41b568_11.subject) :=
  ⟨recorded_iff check_5f8c0b41b568_11 e, outcome_independent check_5f8c0b41b568_11 e f⟩
example : tests check_5f8c0b41b568_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第三十七条（节选）　推动内河港口建设，支持粮食航运码头建设，畅通淮河、沙颍河、贾鲁河等跨省粮食物流通道。
地方行动与政策成效分开记录
-/
def check_0ff8642d12ef_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "内河港口建设，支持粮食航运码头建设，畅通淮河、沙颍河、贾鲁河等跨省粮食物流通道"⟩
theorem rule_0ff8642d12ef_37 (e : Evidence) (f : String → Fact) :
    ((review check_0ff8642d12ef_37 e).1 = .recorded ↔
      check_0ff8642d12ef_37.verbs ≠ [] ∧ e.scope check_0ff8642d12ef_37.context = .yes ∧
      e.sameSubject check_0ff8642d12ef_37.subject = .yes ∧
      ∀ v ∈ check_0ff8642d12ef_37.verbs, e.measure v check_0ff8642d12ef_37.subject = .yes) ∧
    review check_0ff8642d12ef_37 {e with outcome := f} = ((review check_0ff8642d12ef_37 e).1, f check_0ff8642d12ef_37.subject) :=
  ⟨recorded_iff check_0ff8642d12ef_37 e, outcome_independent check_0ff8642d12ef_37 e f⟩
example : tests check_0ff8642d12ef_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第八条（节选）　鼓励职业教育领域的对外交流与合作，建立健全职业教育国际交流与合作机制，支持引进境外优质职业教育资源，鼓励有条件的职业学校和职业培训机构赴境外办学，建设具有较高国际化水平的职业学校，打造河南职业教育国际品牌。
地方行动与政策成效分开记录
-/
def check_c0c90a627d25_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "职业教育领域的对外交流与合作，建立健全职业教育国际交流与合作机制，支持引进境外优质职业教育资源，鼓励有条件的职业学校和职业培训机构赴境外办学，建设具有较高国际化水平的职业学校，打造河南职业教育国际品牌"⟩
theorem rule_c0c90a627d25_8 (e : Evidence) (f : String → Fact) :
    ((review check_c0c90a627d25_8 e).1 = .recorded ↔
      check_c0c90a627d25_8.verbs ≠ [] ∧ e.scope check_c0c90a627d25_8.context = .yes ∧
      e.sameSubject check_c0c90a627d25_8.subject = .yes ∧
      ∀ v ∈ check_c0c90a627d25_8.verbs, e.measure v check_c0c90a627d25_8.subject = .yes) ∧
    review check_c0c90a627d25_8 {e with outcome := f} = ((review check_c0c90a627d25_8 e).1, f check_c0c90a627d25_8.subject) :=
  ⟨recorded_iff check_c0c90a627d25_8 e, outcome_independent check_c0c90a627d25_8 e f⟩
example : tests check_c0c90a627d25_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第四十一条（节选）　优化教育经费支出结构，使职业教育经费投入与职业教育发展需求相适应，鼓励通过多种渠道依法筹集发展职业教育资金。
地方行动与政策成效分开记录
-/
def check_c0c90a627d25_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "教育经费支出结构，使职业教育经费投入与职业教育发展需求相适应，鼓励通过多种渠道依法筹集发展职业教育资金"⟩
theorem rule_c0c90a627d25_41 (e : Evidence) (f : String → Fact) :
    ((review check_c0c90a627d25_41 e).1 = .recorded ↔
      check_c0c90a627d25_41.verbs ≠ [] ∧ e.scope check_c0c90a627d25_41.context = .yes ∧
      e.sameSubject check_c0c90a627d25_41.subject = .yes ∧
      ∀ v ∈ check_c0c90a627d25_41.verbs, e.measure v check_c0c90a627d25_41.subject = .yes) ∧
    review check_c0c90a627d25_41 {e with outcome := f} = ((review check_c0c90a627d25_41 e).1, f check_c0c90a627d25_41.subject) :=
  ⟨recorded_iff check_c0c90a627d25_41 e, outcome_independent check_c0c90a627d25_41 e f⟩
example : tests check_c0c90a627d25_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第十三条（节选）　实行区域用水总量和强度控制制度，建立省、市、县三级行政区域用水总量和用水强度控制指标体系。
地方行动与政策成效分开记录
-/
def check_4e4c26197269_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "区域用水总量和强度控制制度，建立省、市、县三级行政区域用水总量和用水强度控制指标体系"⟩
theorem rule_4e4c26197269_13 (e : Evidence) (f : String → Fact) :
    ((review check_4e4c26197269_13 e).1 = .recorded ↔
      check_4e4c26197269_13.verbs ≠ [] ∧ e.scope check_4e4c26197269_13.context = .yes ∧
      e.sameSubject check_4e4c26197269_13.subject = .yes ∧
      ∀ v ∈ check_4e4c26197269_13.verbs, e.measure v check_4e4c26197269_13.subject = .yes) ∧
    review check_4e4c26197269_13 {e with outcome := f} = ((review check_4e4c26197269_13 e).1, f check_4e4c26197269_13.subject) :=
  ⟨recorded_iff check_4e4c26197269_13 e, outcome_independent check_4e4c26197269_13 e f⟩
example : tests check_4e4c26197269_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第三十七条（节选）　实行有利于节能的价格政策，运用价格手段引导用能单位和个人节能。
地方行动与政策成效分开记录
-/
def check_2c3736ee30c7_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "有利于节能的价格政策，运用价格手段引导用能单位和个人节能"⟩
theorem rule_2c3736ee30c7_37 (e : Evidence) (f : String → Fact) :
    ((review check_2c3736ee30c7_37 e).1 = .recorded ↔
      check_2c3736ee30c7_37.verbs ≠ [] ∧ e.scope check_2c3736ee30c7_37.context = .yes ∧
      e.sameSubject check_2c3736ee30c7_37.subject = .yes ∧
      ∀ v ∈ check_2c3736ee30c7_37.verbs, e.measure v check_2c3736ee30c7_37.subject = .yes) ∧
    review check_2c3736ee30c7_37 {e with outcome := f} = ((review check_2c3736ee30c7_37 e).1, f check_2c3736ee30c7_37.subject) :=
  ⟨recorded_iff check_2c3736ee30c7_37 e, outcome_independent check_2c3736ee30c7_37 e f⟩
example : tests check_2c3736ee30c7_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第四条（节选）　建立健全党委领导、政府负责、部门协同、社会参与和自我发展相结合的革命老区振兴发展机制，统筹推动革命老区高质量发展。
地方行动与政策成效分开记录
-/
def check_55b46a71c163_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、部门协同、社会参与和自我发展相结合的革命老区振兴发展机制，统筹推动革命老区高质量发展"⟩
theorem rule_55b46a71c163_4 (e : Evidence) (f : String → Fact) :
    ((review check_55b46a71c163_4 e).1 = .recorded ↔
      check_55b46a71c163_4.verbs ≠ [] ∧ e.scope check_55b46a71c163_4.context = .yes ∧
      e.sameSubject check_55b46a71c163_4.subject = .yes ∧
      ∀ v ∈ check_55b46a71c163_4.verbs, e.measure v check_55b46a71c163_4.subject = .yes) ∧
    review check_55b46a71c163_4 {e with outcome := f} = ((review check_55b46a71c163_4 e).1, f check_55b46a71c163_4.subject) :=
  ⟨recorded_iff check_55b46a71c163_4 e, outcome_independent check_55b46a71c163_4 e f⟩
example : tests check_55b46a71c163_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第二十八条（节选）　推进革命老区县（市、区）公共图书馆、文化馆、体育场所等公共设施建设与维护，支持乡镇文化站、群众性健身设施建设。
地方行动与政策成效分开记录
-/
def check_55b46a71c163_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "革命老区县（市、区）公共图书馆、文化馆、体育场所等公共设施建设与维护，支持乡镇文化站、群众性健身设施建设"⟩
theorem rule_55b46a71c163_28 (e : Evidence) (f : String → Fact) :
    ((review check_55b46a71c163_28 e).1 = .recorded ↔
      check_55b46a71c163_28.verbs ≠ [] ∧ e.scope check_55b46a71c163_28.context = .yes ∧
      e.sameSubject check_55b46a71c163_28.subject = .yes ∧
      ∀ v ∈ check_55b46a71c163_28.verbs, e.measure v check_55b46a71c163_28.subject = .yes) ∧
    review check_55b46a71c163_28 {e with outcome := f} = ((review check_55b46a71c163_28 e).1, f check_55b46a71c163_28.subject) :=
  ⟨recorded_iff check_55b46a71c163_28 e, outcome_independent check_55b46a71c163_28 e f⟩
example : tests check_55b46a71c163_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第四十七条（节选）　鼓励开展高速公路科学技术研究，推广使用数字信息、人工智能等技术，加强高速公路运行智能监测，及时发布路况、气象、服务区、运输、货物、供求等信息，推动高速公路智能化、场景化应用，构建安全、便捷、高效、绿色、经济的现代智慧高速公路网。
地方行动与政策成效分开记录
-/
def check_36a9e4726305_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展高速公路科学技术研究，推广使用数字信息、人工智能等技术，加强高速公路运行智能监测，及时发布路况、气象、服务区、运输、货物、供求等信息，推动高速公路智能化、场景化应用，构建安全、便捷、高效、绿色、经济的现代智慧高速公路网"⟩
theorem rule_36a9e4726305_47 (e : Evidence) (f : String → Fact) :
    ((review check_36a9e4726305_47 e).1 = .recorded ↔
      check_36a9e4726305_47.verbs ≠ [] ∧ e.scope check_36a9e4726305_47.context = .yes ∧
      e.sameSubject check_36a9e4726305_47.subject = .yes ∧
      ∀ v ∈ check_36a9e4726305_47.verbs, e.measure v check_36a9e4726305_47.subject = .yes) ∧
    review check_36a9e4726305_47 {e with outcome := f} = ((review check_36a9e4726305_47 e).1, f check_36a9e4726305_47.subject) :=
  ⟨recorded_iff check_36a9e4726305_47 e, outcome_independent check_36a9e4726305_47 e f⟩
example : tests check_36a9e4726305_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第五十条（节选）　建立省、市、县、乡四级河长体系，负责组织领导水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等工作。
地方行动与政策成效分开记录
-/
def check_af5bc69ebd3e_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "省、市、县、乡四级河长体系，负责组织领导水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等工作"⟩
theorem rule_af5bc69ebd3e_50 (e : Evidence) (f : String → Fact) :
    ((review check_af5bc69ebd3e_50 e).1 = .recorded ↔
      check_af5bc69ebd3e_50.verbs ≠ [] ∧ e.scope check_af5bc69ebd3e_50.context = .yes ∧
      e.sameSubject check_af5bc69ebd3e_50.subject = .yes ∧
      ∀ v ∈ check_af5bc69ebd3e_50.verbs, e.measure v check_af5bc69ebd3e_50.subject = .yes) ∧
    review check_af5bc69ebd3e_50 {e with outcome := f} = ((review check_af5bc69ebd3e_50 e).1, f check_af5bc69ebd3e_50.subject) :=
  ⟨recorded_iff check_af5bc69ebd3e_50 e, outcome_independent check_af5bc69ebd3e_50 e f⟩
example : tests check_af5bc69ebd3e_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十七条（节选）　推动功能性口岸和海关监管作业场所（场地）建设。
地方行动与政策成效分开记录
-/
def check_06a9b1e47c9b_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "功能性口岸和海关监管作业场所（场地）建设"⟩
theorem rule_06a9b1e47c9b_27 (e : Evidence) (f : String → Fact) :
    ((review check_06a9b1e47c9b_27 e).1 = .recorded ↔
      check_06a9b1e47c9b_27.verbs ≠ [] ∧ e.scope check_06a9b1e47c9b_27.context = .yes ∧
      e.sameSubject check_06a9b1e47c9b_27.subject = .yes ∧
      ∀ v ∈ check_06a9b1e47c9b_27.verbs, e.measure v check_06a9b1e47c9b_27.subject = .yes) ∧
    review check_06a9b1e47c9b_27 {e with outcome := f} = ((review check_06a9b1e47c9b_27 e).1, f check_06a9b1e47c9b_27.subject) :=
  ⟨recorded_iff check_06a9b1e47c9b_27 e, outcome_independent check_06a9b1e47c9b_27 e f⟩
example : tests check_06a9b1e47c9b_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十三条（节选）　优化对各类科技创新人才的培养机制，对创新能力突出、创新成果显著的科技创新人才给予持续稳定支持。
地方行动与政策成效分开记录
-/
def check_031ee4911312_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "对各类科技创新人才的培养机制，对创新能力突出、创新成果显著的科技创新人才给予持续稳定支持"⟩
theorem rule_031ee4911312_43 (e : Evidence) (f : String → Fact) :
    ((review check_031ee4911312_43 e).1 = .recorded ↔
      check_031ee4911312_43.verbs ≠ [] ∧ e.scope check_031ee4911312_43.context = .yes ∧
      e.sameSubject check_031ee4911312_43.subject = .yes ∧
      ∀ v ∈ check_031ee4911312_43.verbs, e.measure v check_031ee4911312_43.subject = .yes) ∧
    review check_031ee4911312_43 {e with outcome := f} = ((review check_031ee4911312_43 e).1, f check_031ee4911312_43.subject) :=
  ⟨recorded_iff check_031ee4911312_43 e, outcome_independent check_031ee4911312_43 e f⟩
example : tests check_031ee4911312_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
