import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第六条（节选）　工商联、企业联合会、企业家协会等企业代表组织，应当引导、支持和帮助企业开展工资集体协商。
义务履行逐份记录核对
-/
def check_e54f0ca5cc62_6 : Rule :=
  ⟨"工商联、企业联合会、企业家协会等企业代表组织", .duty, "引导、支持和帮助企业开展工资集体协商"⟩
theorem rule_e54f0ca5cc62_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_e54f0ca5cc62_6 s allSeen xs = positive check_e54f0ca5cc62_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e54f0ca5cc62_6 x) ∧
    (review check_e54f0ca5cc62_6 s allSeen xs = negative check_e54f0ca5cc62_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e54f0ca5cc62_6 xs = .no) :=
  ⟨positive_iff check_e54f0ca5cc62_6 s allSeen xs, negative_iff check_e54f0ca5cc62_6 s allSeen xs⟩
example : tests check_e54f0ca5cc62_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第四十条（节选）　市和区、县（市）人民政府应当综合运用城市更新、乡村振兴等政策措施，推进历史文化街区、名镇、名村以及历史风貌区的道路交通、河湖水系和生态环境治理，改善保护范围内的基础设施、公共服务设施和整体风貌。
义务履行逐份记录核对
-/
def check_f480ea87c881_40 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "综合运用城市更新、乡村振兴等政策措施，推进历史文化街区、名镇、名村以及历史风貌区的道路交通、河湖水系和生态环境治理，改善保护范围内的基础设施、公共服务设施和整体风貌"⟩
theorem rule_f480ea87c881_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_f480ea87c881_40 s allSeen xs = positive check_f480ea87c881_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f480ea87c881_40 x) ∧
    (review check_f480ea87c881_40 s allSeen xs = negative check_f480ea87c881_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f480ea87c881_40 xs = .no) :=
  ⟨positive_iff check_f480ea87c881_40 s allSeen xs, negative_iff check_f480ea87c881_40 s allSeen xs⟩
example : tests check_f480ea87c881_40 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第二十六条（节选）　市和区、县（市）人民政府应当根据城市特色和区域功能，科学规划城市空间布局，实现城市建设前瞻性、系统性、稳定性和可持续性。
义务履行逐份记录核对
-/
def check_b7fbb9fe4361_26 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "根据城市特色和区域功能，科学规划城市空间布局，实现城市建设前瞻性、系统性、稳定性和可持续性"⟩
theorem rule_b7fbb9fe4361_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7fbb9fe4361_26 s allSeen xs = positive check_b7fbb9fe4361_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7fbb9fe4361_26 x) ∧
    (review check_b7fbb9fe4361_26 s allSeen xs = negative check_b7fbb9fe4361_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7fbb9fe4361_26 xs = .no) :=
  ⟨positive_iff check_b7fbb9fe4361_26 s allSeen xs, negative_iff check_b7fbb9fe4361_26 s allSeen xs⟩
example : tests check_b7fbb9fe4361_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十八条（节选）　航空、铁路、公路等部门应当在旅客通行、货币兑换、网络环境等方面提升服务水平。
义务履行逐份记录核对
-/
def check_b7fbb9fe4361_38 : Rule :=
  ⟨"航空、铁路、公路等部门", .duty, "在旅客通行、货币兑换、网络环境等方面提升服务水平"⟩
theorem rule_b7fbb9fe4361_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7fbb9fe4361_38 s allSeen xs = positive check_b7fbb9fe4361_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7fbb9fe4361_38 x) ∧
    (review check_b7fbb9fe4361_38 s allSeen xs = negative check_b7fbb9fe4361_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7fbb9fe4361_38 xs = .no) :=
  ⟨positive_iff check_b7fbb9fe4361_38 s allSeen xs, negative_iff check_b7fbb9fe4361_38 s allSeen xs⟩
example : tests check_b7fbb9fe4361_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会、红十字会等群团组织应当发挥各自优势，结合各自工作对象的特点做好慈善事业促进相关工作。
义务履行逐份记录核对
-/
def check_c8125479719f_5 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会、红十字会等群团组织", .duty, "发挥各自优势，结合各自工作对象的特点做好慈善事业促进相关工作"⟩
theorem rule_c8125479719f_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_c8125479719f_5 s allSeen xs = positive check_c8125479719f_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c8125479719f_5 x) ∧
    (review check_c8125479719f_5 s allSeen xs = negative check_c8125479719f_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c8125479719f_5 xs = .no) :=
  ⟨positive_iff check_c8125479719f_5 s allSeen xs, negative_iff check_c8125479719f_5 s allSeen xs⟩
example : tests check_c8125479719f_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第三十二条（节选）　市和区、县（市）人民政府及有关部门应当以数据产业需求为导向，构建专业化、社会化、国际化的数据流通交易人才培养体系，加大对数据流通交易领域人才引进和支持力度。
义务履行逐份记录核对
-/
def check_920313a43a78_32 : Rule :=
  ⟨"市和区、县（市）人民政府及有关部门", .duty, "以数据产业需求为导向，构建专业化、社会化、国际化的数据流通交易人才培养体系，加大对数据流通交易领域人才引进和支持力度"⟩
theorem rule_920313a43a78_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_920313a43a78_32 s allSeen xs = positive check_920313a43a78_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_920313a43a78_32 x) ∧
    (review check_920313a43a78_32 s allSeen xs = negative check_920313a43a78_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_920313a43a78_32 xs = .no) :=
  ⟨positive_iff check_920313a43a78_32 s allSeen xs, negative_iff check_920313a43a78_32 s allSeen xs⟩
example : tests check_920313a43a78_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第二十二条（节选）　旅游、交通运输、城市管理等部门应当在机场、码头、车站、广场、体育场馆、商场、公园、景区、游乐场所等公共场所，宣传、倡导文明行为规范。
义务履行逐份记录核对
-/
def check_6f77528500ac_22 : Rule :=
  ⟨"旅游、交通运输、城市管理等部门", .duty, "在机场、码头、车站、广场、体育场馆、商场、公园、景区、游乐场所等公共场所，宣传、倡导文明行为规范"⟩
theorem rule_6f77528500ac_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_6f77528500ac_22 s allSeen xs = positive check_6f77528500ac_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6f77528500ac_22 x) ∧
    (review check_6f77528500ac_22 s allSeen xs = negative check_6f77528500ac_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6f77528500ac_22 xs = .no) :=
  ⟨positive_iff check_6f77528500ac_22 s allSeen xs, negative_iff check_6f77528500ac_22 s allSeen xs⟩
example : tests check_6f77528500ac_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四十一条（节选）　市和区、县（市）人民政府应当运用大数据等新兴技术提高为市场主体服务水平，主动提供更具针对性的服务，加强对市场主体的全过程监管。
义务履行逐份记录核对
-/
def check_f7d7a0ce10e0_41 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "运用大数据等新兴技术提高为市场主体服务水平，主动提供更具针对性的服务，加强对市场主体的全过程监管"⟩
theorem rule_f7d7a0ce10e0_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_f7d7a0ce10e0_41 s allSeen xs = positive check_f7d7a0ce10e0_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f7d7a0ce10e0_41 x) ∧
    (review check_f7d7a0ce10e0_41 s allSeen xs = negative check_f7d7a0ce10e0_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f7d7a0ce10e0_41 xs = .no) :=
  ⟨positive_iff check_f7d7a0ce10e0_41 s allSeen xs, negative_iff check_f7d7a0ce10e0_41 s allSeen xs⟩
example : tests check_f7d7a0ce10e0_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第七十一条（节选）　市和区、县（市）人民政府应当利用云计算、大数据、人工智能等前沿技术，数字赋能生态文明之都建设，推动建立具有促进科学决策、高效治理、优质服务功能的数字化应用体系。
义务履行逐份记录核对
-/
def check_f0b4232fc984_71 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "利用云计算、大数据、人工智能等前沿技术，数字赋能生态文明之都建设，推动建立具有促进科学决策、高效治理、优质服务功能的数字化应用体系"⟩
theorem rule_f0b4232fc984_71 (s allSeen : Fact) (xs : List Entry) :
    (review check_f0b4232fc984_71 s allSeen xs = positive check_f0b4232fc984_71.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f0b4232fc984_71 x) ∧
    (review check_f0b4232fc984_71 s allSeen xs = negative check_f0b4232fc984_71.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f0b4232fc984_71 xs = .no) :=
  ⟨positive_iff check_f0b4232fc984_71 s allSeen xs, negative_iff check_f0b4232fc984_71 s allSeen xs⟩
example : tests check_f0b4232fc984_71 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第十七条（节选）　有关国家机关、企业事业单位、社会团体和组织应当结合世界卫生日、世界人口日、世界环境日、世界地球日、国际消费者权益日等特定纪念日，利用各类大众传播媒介，开展相关的科普宣传。
义务履行逐份记录核对
-/
def check_beb278225c00_17 : Rule :=
  ⟨"有关国家机关、企业事业单位、社会团体和组织", .duty, "结合世界卫生日、世界人口日、世界环境日、世界地球日、国际消费者权益日等特定纪念日，利用各类大众传播媒介，开展相关的科普宣传"⟩
theorem rule_beb278225c00_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_beb278225c00_17 s allSeen xs = positive check_beb278225c00_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_beb278225c00_17 x) ∧
    (review check_beb278225c00_17 s allSeen xs = negative check_beb278225c00_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_beb278225c00_17 xs = .no) :=
  ⟨positive_iff check_beb278225c00_17 s allSeen xs, negative_iff check_beb278225c00_17 s allSeen xs⟩
example : tests check_beb278225c00_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第七条（节选）　市和区、县（市）人民政府应当根据经济建设和社会发展的需要合理配置与统筹利用科学技术资源，建立与完善以企业为主体、市场为导向、产学研相结合的区域科学技术创新体系。
义务履行逐份记录核对
-/
def check_36a13ff6c870_7 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "根据经济建设和社会发展的需要合理配置与统筹利用科学技术资源，建立与完善以企业为主体、市场为导向、产学研相结合的区域科学技术创新体系"⟩
theorem rule_36a13ff6c870_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_36a13ff6c870_7 s allSeen xs = positive check_36a13ff6c870_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_36a13ff6c870_7 x) ∧
    (review check_36a13ff6c870_7 s allSeen xs = negative check_36a13ff6c870_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_36a13ff6c870_7 xs = .no) :=
  ⟨positive_iff check_36a13ff6c870_7 s allSeen xs, negative_iff check_36a13ff6c870_7 s allSeen xs⟩
example : tests check_36a13ff6c870_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当鼓励和支持公民、法人或者其他组织依法开展境内外的科学技术交流与合作，支持企业引进、消化、吸收先进技术和进行技术再创新，积极参与国际竞争。
义务履行逐份记录核对
-/
def check_36a13ff6c870_22 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "鼓励和支持公民、法人或者其他组织依法开展境内外的科学技术交流与合作，支持企业引进、消化、吸收先进技术和进行技术再创新，积极参与国际竞争"⟩
theorem rule_36a13ff6c870_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_36a13ff6c870_22 s allSeen xs = positive check_36a13ff6c870_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_36a13ff6c870_22 x) ∧
    (review check_36a13ff6c870_22 s allSeen xs = negative check_36a13ff6c870_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_36a13ff6c870_22 xs = .no) :=
  ⟨positive_iff check_36a13ff6c870_22 s allSeen xs, negative_iff check_36a13ff6c870_22 s allSeen xs⟩
example : tests check_36a13ff6c870_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
