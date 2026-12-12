import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十一条（节选）　省人民政府、成都市人民政府应当根据直管区发展需要，将天府新区管委会履行职能所需要的省级、市级相关经济社会管理权限以清单形式依法赋予天府新区管委会并向社会公布。
遵照依据核对
-/
def check_58ca21d3338a_11 : Rule := ⟨"省人民政府、成都市人民政府", .source, "根据", "直管区发展需要", "将天府新区管委会履行职能所需要的省级、市级相关经济社会管理权限以清单形式依法赋予天府新区管委会并向社会公布"⟩
theorem rule_58ca21d3338a_11 (e : Evidence) :
    review check_58ca21d3338a_11 e = .met ↔ fulfilled check_58ca21d3338a_11 e :=
  met_iff check_58ca21d3338a_11 e
example : tests check_58ca21d3338a_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十条（节选）　天府新区应当依照国家规定，对外商投资实行准入前国民待遇加负面清单管理制度，
遵照依据核对
-/
def check_58ca21d3338a_30 : Rule := ⟨"天府新区", .source, "依照", "国家规定", "对外商投资实行准入前国民待遇加负面清单管理制度"⟩
theorem rule_58ca21d3338a_30 (e : Evidence) :
    review check_58ca21d3338a_30 e = .met ↔ fulfilled check_58ca21d3338a_30 e :=
  met_iff check_58ca21d3338a_30 e
example : tests check_58ca21d3338a_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十三条（节选）　各少数民族的选举，应当按照选举法第五章的各条规定办理。
遵照依据核对
-/
def check_9dd5f7b353fc_53 : Rule := ⟨"各少数民族的选举，", .source, "按照", "选举法第五章的各条规定", "办理"⟩
theorem rule_9dd5f7b353fc_53 (e : Evidence) :
    review check_9dd5f7b353fc_53 e = .met ↔ fulfilled check_9dd5f7b353fc_53 e :=
  met_iff check_9dd5f7b353fc_53 e
example : tests check_9dd5f7b353fc_53 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第五条（节选）　各级地方人民政府应当根据村道养护的实际需要给予适当的补助资金。
遵照依据核对
-/
def check_2767d51d3de0_5 : Rule := ⟨"各级地方人民政府", .source, "根据", "村道养护的实际需要", "给予适当的补助资金"⟩
theorem rule_2767d51d3de0_5 (e : Evidence) :
    review check_2767d51d3de0_5 e = .met ↔ fulfilled check_2767d51d3de0_5 e :=
  met_iff check_2767d51d3de0_5 e
example : tests check_2767d51d3de0_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第三十七条（节选）　收费公路权益转让应当按照国家规定办理，
遵照依据核对
-/
def check_2767d51d3de0_37 : Rule := ⟨"收费公路权益转让", .source, "按照", "国家规定", "办理"⟩
theorem rule_2767d51d3de0_37 (e : Evidence) :
    review check_2767d51d3de0_37 e = .met ↔ fulfilled check_2767d51d3de0_37 e :=
  met_iff check_2767d51d3de0_37 e
example : tests check_2767d51d3de0_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第十一条（节选）　职工代表大会和工会委员会中女代表、女委员候选人的比例应当与本单位的女职工比例相适应。
适应关系核对
-/
def check_b7a8eaecd83d_11 : Rule := ⟨"职工代表大会和工会委员会中女代表、女委员候选人的比例", .relation, "与", "本单位的女职工比例", "相适应"⟩
theorem rule_b7a8eaecd83d_11 (e : Evidence) :
    review check_b7a8eaecd83d_11 e = .met ↔ fulfilled check_b7a8eaecd83d_11 e :=
  met_iff check_b7a8eaecd83d_11 e
example : tests check_b7a8eaecd83d_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第十八条（节选）　当事人应当依据检查意见采取避孕、节育、不孕等相应的医学措施。
遵照依据核对
-/
def check_9d360930a176_18 : Rule := ⟨"当事人", .source, "依据", "检查意见", "采取避孕、节育、不孕等相应的医学措施"⟩
theorem rule_9d360930a176_18 (e : Evidence) :
    review check_9d360930a176_18 e = .met ↔ fulfilled check_9d360930a176_18 e :=
  met_iff check_9d360930a176_18 e
example : tests check_9d360930a176_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第八条（节选）　涉及沙化土地开发利用的相关规划应当与防沙治沙规划相衔接。
衔接关系核对
-/
def check_5b0557a60770_8 : Rule := ⟨"涉及沙化土地开发利用的相关规划", .relation, "与", "防沙治沙规划", "相衔接"⟩
theorem rule_5b0557a60770_8 (e : Evidence) :
    review check_5b0557a60770_8 e = .met ↔ fulfilled check_5b0557a60770_8 e :=
  met_iff check_5b0557a60770_8 e
example : tests check_5b0557a60770_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第十七条（节选）　世界遗产保护范围内的自然保护地、文物保护单位、历史文化名城名镇名村、传统村落和历史文化街区等相关规划和专项规划的编制和修编，应当与世界遗产保护管理规划相衔接。
衔接关系核对
-/
def check_bd567fc22f64_17 : Rule := ⟨"世界遗产保护范围内的自然保护地、文物保护单位、历史文化名城名镇名村、传统村落和历史文化街区等相关规划和专项规划的编制和修编，", .relation, "与", "世界遗产保护管理规划", "相衔接"⟩
theorem rule_bd567fc22f64_17 (e : Evidence) :
    review check_bd567fc22f64_17 e = .met ↔ fulfilled check_bd567fc22f64_17 e :=
  met_iff check_bd567fc22f64_17 e
example : tests check_bd567fc22f64_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三十四条（节选）　承办单位应当按照应公开尽公开的原则，利用本单位门户网站等平台，
遵照依据核对
-/
def check_fd90b509d8b8_34 : Rule := ⟨"承办单位", .source, "按照", "应公开尽公开的原则", "利用本单位门户网站等平台"⟩
theorem rule_fd90b509d8b8_34 (e : Evidence) :
    review check_fd90b509d8b8_34 e = .met ↔ fulfilled check_fd90b509d8b8_34 e :=
  met_iff check_fd90b509d8b8_34 e
example : tests check_fd90b509d8b8_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十七条（节选）　省人民政府年度立法计划应当与省人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_1760ab9b4aa8_17 : Rule := ⟨"省人民政府年度立法计划", .relation, "与", "省人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_1760ab9b4aa8_17 (e : Evidence) :
    review check_1760ab9b4aa8_17 e = .met ↔ fulfilled check_1760ab9b4aa8_17 e :=
  met_iff check_1760ab9b4aa8_17 e
example : tests check_1760ab9b4aa8_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十一条（节选）　省人民代表大会常务委员会讨论、决定重大事项、审议重大决策，应当采取多种方式，广泛听取有关机关、组织、省人民代表大会代表和社会公众的意见。
明示途径核对
-/
def check_efa39aeb7dc5_11 : Rule := ⟨"省人民代表大会常务委员会讨论、决定重大事项、审议重大决策，", .means, "采取", "多种方式", "广泛听取有关机关、组织、省人民代表大会代表和社会公众的意见"⟩
theorem rule_efa39aeb7dc5_11 (e : Evidence) :
    review check_efa39aeb7dc5_11 e = .met ↔ fulfilled check_efa39aeb7dc5_11 e :=
  met_iff check_efa39aeb7dc5_11 e
example : tests check_efa39aeb7dc5_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十三条（节选）　政府指导价、政府定价，应当根据国民经济和社会发展的要求以及社会承受能力、社会一般成本水平、市场供求状况制定。
遵照依据核对
-/
def check_b18bf3acba7a_13 : Rule := ⟨"政府指导价、政府定价，", .source, "根据", "国民经济和社会发展的要求以及社会承受能力、社会一般成本水平、市场供求状况", "制定"⟩
theorem rule_b18bf3acba7a_13 (e : Evidence) :
    review check_b18bf3acba7a_13 e = .met ↔ fulfilled check_b18bf3acba7a_13 e :=
  met_iff check_b18bf3acba7a_13 e
example : tests check_b18bf3acba7a_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当根据所联系服务群体的特点组织开展有针对性的体育活动。
遵照依据核对
-/
def check_f25451725166_6 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", .source, "根据", "所联系服务群体的特点", "组织开展有针对性的体育活动"⟩
theorem rule_f25451725166_6 (e : Evidence) :
    review check_f25451725166_6 e = .met ↔ fulfilled check_f25451725166_6 e :=
  met_iff check_f25451725166_6 e
example : tests check_f25451725166_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第三十条（节选）　公共图书馆应当根据办馆宗旨、馆藏发展政策和服务对象需求，广泛收集文献信息资源；
遵照依据核对
-/
def check_34b61cae5968_30 : Rule := ⟨"公共图书馆", .source, "根据", "办馆宗旨、馆藏发展政策和服务对象需求", "广泛收集文献信息资源"⟩
theorem rule_34b61cae5968_30 (e : Evidence) :
    review check_34b61cae5968_30 e = .met ↔ fulfilled check_34b61cae5968_30 e :=
  met_iff check_34b61cae5968_30 e
example : tests check_34b61cae5968_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十七条（节选）　公共图书馆应当根据实际需要进行错时、延时服务。
遵照依据核对
-/
def check_34b61cae5968_47 : Rule := ⟨"公共图书馆", .source, "根据", "实际需要", "进行错时、延时服务"⟩
theorem rule_34b61cae5968_47 (e : Evidence) :
    review check_34b61cae5968_47 e = .met ↔ fulfilled check_34b61cae5968_47 e :=
  met_iff check_34b61cae5968_47 e
example : tests check_34b61cae5968_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第十五条（节选）　新建、改建、扩建居民住宅区，应当按照国家和本省有关规定、标准，规划和建设配套的公共文化设施。
遵照依据核对
-/
def check_82476df2b9e5_15 : Rule := ⟨"新建、改建、扩建居民住宅区，", .source, "按照", "国家和本省有关规定、标准", "规划和建设配套的公共文化设施"⟩
theorem rule_82476df2b9e5_15 (e : Evidence) :
    review check_82476df2b9e5_15 e = .met ↔ fulfilled check_82476df2b9e5_15 e :=
  met_iff check_82476df2b9e5_15 e
example : tests check_82476df2b9e5_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第二十条（节选）　加强相关规划和项目建设布局水资源论证工作，国民经济和社会发展规划以及国土空间规划的编制、重大建设项目的布局，应当与当地水资源条件和防洪要求相适应。
适应关系核对
-/
def check_2776517efd7d_20 : Rule := ⟨"加强相关规划和项目建设布局水资源论证工作，国民经济和社会发展规划以及国土空间规划的编制、重大建设项目的布局，", .relation, "与", "当地水资源条件和防洪要求", "相适应"⟩
theorem rule_2776517efd7d_20 (e : Evidence) :
    review check_2776517efd7d_20 e = .met ↔ fulfilled check_2776517efd7d_20 e :=
  met_iff check_2776517efd7d_20 e
example : tests check_2776517efd7d_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第五十六条（节选）　嘉陵江流域县级以上地方人民政府对依法划定的重要渔业水体和其他具有特殊经济文化价值的水体等保护区，应当采取措施，保证保护区的水质符合规定用途的水环境质量标准。
明示途径核对
-/
def check_2776517efd7d_56 : Rule := ⟨"嘉陵江流域县级以上地方人民政府对依法划定的重要渔业水体和其他具有特殊经济文化价值的水体等保护区，", .means, "采取", "措施", "保证保护区的水质符合规定用途的水环境质量标准"⟩
theorem rule_2776517efd7d_56 (e : Evidence) :
    review check_2776517efd7d_56 e = .met ↔ fulfilled check_2776517efd7d_56 e :=
  met_iff check_2776517efd7d_56 e
example : tests check_2776517efd7d_56 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第二十条（节选）　受托方运输、利用、处置工业固体废物，应当依照法律法规规定和合同约定履行污染防治要求，
遵照依据核对
-/
def check_4c3f3d7c25e8_20 : Rule := ⟨"受托方运输、利用、处置工业固体废物，", .source, "依照", "法律法规规定和合同约定", "履行污染防治要求"⟩
theorem rule_4c3f3d7c25e8_20 (e : Evidence) :
    review check_4c3f3d7c25e8_20 e = .met ↔ fulfilled check_4c3f3d7c25e8_20 e :=
  met_iff check_4c3f3d7c25e8_20 e
example : tests check_4c3f3d7c25e8_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十一条（节选）　县级以上地方人民政府及其有关部门应当结合区域功能定位和土壤污染防治需要，科学布局生活污水和生活垃圾处理、固体废物处置、废旧物资再利用等设施和场所；
结合情形核对
-/
def check_bc2c28dcaf05_21 : Rule := ⟨"县级以上地方人民政府及其有关部门", .circumstance, "结合", "区域功能定位和土壤污染防治需要", "科学布局生活污水和生活垃圾处理、固体废物处置、废旧物资再利用等设施和场所"⟩
theorem rule_bc2c28dcaf05_21 (e : Evidence) :
    review check_bc2c28dcaf05_21 e = .met ↔ fulfilled check_bc2c28dcaf05_21 e :=
  met_iff check_bc2c28dcaf05_21 e
example : tests check_bc2c28dcaf05_21 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十五条（节选）　食用农产品重金属超标的，应当采取种植结构调整、农艺调控等措施，确保农用地安全利用。
明示途径核对
-/
def check_bc2c28dcaf05_45 : Rule := ⟨"食用农产品重金属超标的，", .means, "采取", "种植结构调整、农艺调控等措施", "确保农用地安全利用"⟩
theorem rule_bc2c28dcaf05_45 (e : Evidence) :
    review check_bc2c28dcaf05_45 e = .met ↔ fulfilled check_bc2c28dcaf05_45 e :=
  met_iff check_bc2c28dcaf05_45 e
example : tests check_bc2c28dcaf05_45 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十一条（节选）　对地质灾害易发区内已有的建（构）筑物，应当采取防护措施，防止地质灾害发生。
明示途径核对
-/
def check_8e7ec063d542_31 : Rule := ⟨"对地质灾害易发区内已有的建（构）筑物，", .means, "采取", "防护措施", "防止地质灾害发生"⟩
theorem rule_8e7ec063d542_31 (e : Evidence) :
    review check_8e7ec063d542_31 e = .met ↔ fulfilled check_8e7ec063d542_31 e :=
  met_iff check_8e7ec063d542_31 e
example : tests check_8e7ec063d542_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第五十六条（节选）　地质灾害发生后，当地县级以上地方人民政府应当按照有关法律、法规规定，立即启动并组织实施相应的突发性地质灾害应急预案，
遵照依据核对
-/
def check_8e7ec063d542_56 : Rule := ⟨"地质灾害发生后，当地县级以上地方人民政府", .source, "按照", "有关法律、法规规定", "立即启动并组织实施相应的突发性地质灾害应急预案"⟩
theorem rule_8e7ec063d542_56 (e : Evidence) :
    review check_8e7ec063d542_56 e = .met ↔ fulfilled check_8e7ec063d542_56 e :=
  met_iff check_8e7ec063d542_56 e
example : tests check_8e7ec063d542_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十一条（节选）　门面匾额、街道里巷牌、门牌、楼房栋号应当按相关标准设置；
遵照依据核对
-/
def check_3b3cf57934b0_21 : Rule := ⟨"门面匾额、街道里巷牌、门牌、楼房栋号", .source, "按", "相关标准", "设置"⟩
theorem rule_3b3cf57934b0_21 (e : Evidence) :
    review check_3b3cf57934b0_21 e = .met ↔ fulfilled check_3b3cf57934b0_21 e :=
  met_iff check_3b3cf57934b0_21 e
example : tests check_3b3cf57934b0_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十三条（节选）　城镇机动车停车场、非机动车停放点（亭、棚）应当按照规划合理布局，规范设置。
遵照依据核对
-/
def check_3b3cf57934b0_23 : Rule := ⟨"城镇机动车停车场、非机动车停放点（亭、棚）", .source, "按照", "规划合理布局", "规范设置"⟩
theorem rule_3b3cf57934b0_23 (e : Evidence) :
    review check_3b3cf57934b0_23 e = .met ↔ fulfilled check_3b3cf57934b0_23 e :=
  met_iff check_3b3cf57934b0_23 e
example : tests check_3b3cf57934b0_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十九条（节选）　水域堤岸应当依照规划设计实施绿化美化；
遵照依据核对
-/
def check_3b3cf57934b0_29 : Rule := ⟨"水域堤岸", .source, "依照", "规划设计", "实施绿化美化"⟩
theorem rule_3b3cf57934b0_29 (e : Evidence) :
    review check_3b3cf57934b0_29 e = .met ↔ fulfilled check_3b3cf57934b0_29 e :=
  met_iff check_3b3cf57934b0_29 e
example : tests check_3b3cf57934b0_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十八条（节选）　临时饮食摊点应当采取有效措施防止油污、污水和垃圾污染环境。
明示途径核对
-/
def check_3b3cf57934b0_38 : Rule := ⟨"临时饮食摊点", .means, "采取", "有效措施", "防止油污、污水和垃圾污染环境"⟩
theorem rule_3b3cf57934b0_38 (e : Evidence) :
    review check_3b3cf57934b0_38 e = .met ↔ fulfilled check_3b3cf57934b0_38 e :=
  met_iff check_3b3cf57934b0_38 e
example : tests check_3b3cf57934b0_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五十八条（节选）　县级以上地方各级人民代表大会常务委员会应当通过执法检查、听取和审议专项工作报告等方式，加强对城乡环境综合治理工作的监督。
明示途径核对
-/
def check_3b3cf57934b0_58 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会", .means, "通过", "执法检查、听取和审议专项工作报告等方式", "加强对城乡环境综合治理工作的监督"⟩
theorem rule_3b3cf57934b0_58 (e : Evidence) :
    review check_3b3cf57934b0_58 e = .met ↔ fulfilled check_3b3cf57934b0_58 e :=
  met_iff check_3b3cf57934b0_58 e
example : tests check_3b3cf57934b0_58 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二十八条（节选）　镇的建设和发展，应当结合农村经济社会发展和产业结构调整，优先安排供水、排水、供电、供气、道路、通信、广播电视等基础设施和学校、卫生院、文化站、幼儿园、福利院等公共服务设施的建设，
结合情形核对
-/
def check_8797dac80494_28 : Rule := ⟨"镇的建设和发展，", .circumstance, "结合", "农村经济社会发展和产业结构调整", "优先安排供水、排水、供电、供气、道路、通信、广播电视等基础设施和学校、卫生院、文化站、幼儿园、福利院等公共服务设施的建设"⟩
theorem rule_8797dac80494_28 (e : Evidence) :
    review check_8797dac80494_28 e = .met ↔ fulfilled check_8797dac80494_28 e :=
  met_iff check_8797dac80494_28 e
example : tests check_8797dac80494_28 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第十一条（节选）　城市园林绿化规划应当根据当地特点，利用原有的地形、地貌、水体、植被和历史文化遗址等自然人文条件，
遵照依据核对
-/
def check_69c6da57150c_11 : Rule := ⟨"城市园林绿化规划", .source, "根据", "当地特点", "利用原有的地形、地貌、水体、植被和历史文化遗址等自然人文条件"⟩
theorem rule_69c6da57150c_11 (e : Evidence) :
    review check_69c6da57150c_11 e = .met ↔ fulfilled check_69c6da57150c_11 e :=
  met_iff check_69c6da57150c_11 e
example : tests check_69c6da57150c_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第十四条（节选）　新建、扩建城市公园应当按照公园性质和用地规模确定适宜的内容和各项占地比例。
遵照依据核对
-/
def check_69c6da57150c_14 : Rule := ⟨"新建、扩建城市公园", .source, "按照", "公园性质和用地规模", "确定适宜的内容和各项占地比例"⟩
theorem rule_69c6da57150c_14 (e : Evidence) :
    review check_69c6da57150c_14 e = .met ↔ fulfilled check_69c6da57150c_14 e :=
  met_iff check_69c6da57150c_14 e
example : tests check_69c6da57150c_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第十九条（节选）　建立污水处理服务费收支定期报告制度，污水处理企业应当按规定每年底向当地价格主管部门报告上年度污水处理服务费收支状况，为调整污水处理费标准提供参考。
遵照依据核对
-/
def check_54a1352e089c_19 : Rule := ⟨"建立污水处理服务费收支定期报告制度，污水处理企业", .source, "按", "规定每年底向当地价格主管部门报告上年度污水处理服务费收支状况", "为调整污水处理费标准提供参考"⟩
theorem rule_54a1352e089c_19 (e : Evidence) :
    review check_54a1352e089c_19 e = .met ↔ fulfilled check_54a1352e089c_19 e :=
  met_iff check_54a1352e089c_19 e
example : tests check_54a1352e089c_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第二十八条（节选）　城镇排水设施养护、维修责任单位应当按照国家有关养护、维修技术标准，定期对排水设施进行养护、维修、清疏，
遵照依据核对
-/
def check_54a1352e089c_28 : Rule := ⟨"城镇排水设施养护、维修责任单位", .source, "按照", "国家有关养护、维修技术标准", "定期对排水设施进行养护、维修、清疏"⟩
theorem rule_54a1352e089c_28 (e : Evidence) :
    review check_54a1352e089c_28 e = .met ↔ fulfilled check_54a1352e089c_28 e :=
  met_iff check_54a1352e089c_28 e
example : tests check_54a1352e089c_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十四条（节选）　县（市、区）人民政府应当按照移民安置规划组织实施库底清理工作。
遵照依据核对
-/
def check_eec87d4dc73c_34 : Rule := ⟨"县（市、区）人民政府", .source, "按照", "移民安置规划", "组织实施库底清理工作"⟩
theorem rule_eec87d4dc73c_34 (e : Evidence) :
    review check_eec87d4dc73c_34 e = .met ↔ fulfilled check_eec87d4dc73c_34 e :=
  met_iff check_eec87d4dc73c_34 e
example : tests check_eec87d4dc73c_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十八条（节选）　扶持期限、标准应当按照国家有关规定执行。
遵照依据核对
-/
def check_eec87d4dc73c_38 : Rule := ⟨"扶持期限、标准", .source, "按照", "国家有关规定", "执行"⟩
theorem rule_eec87d4dc73c_38 (e : Evidence) :
    review check_eec87d4dc73c_38 e = .met ↔ fulfilled check_eec87d4dc73c_38 e :=
  met_iff check_eec87d4dc73c_38 e
example : tests check_eec87d4dc73c_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第五十九条（节选）　新闻、出版、广播、电影、电视、报刊、网络等单位，应当采用专栏、专题、公益广告等形式，支持配合安全生产宣传教育工作。
明示途径核对
-/
def check_57de30009e03_59 : Rule := ⟨"新闻、出版、广播、电影、电视、报刊、网络等单位，", .means, "采用", "专栏、专题、公益广告等形式", "支持配合安全生产宣传教育工作"⟩
theorem rule_57de30009e03_59 (e : Evidence) :
    review check_57de30009e03_59 e = .met ↔ fulfilled check_57de30009e03_59 e :=
  met_iff check_57de30009e03_59 e
example : tests check_57de30009e03_59 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第二十一条（节选）　市（州）、县级人民政府宗教事务部门应当根据生态环境保护的要求，广泛征求有关部门和宗教团体的意见，
遵照依据核对
-/
def check_41b71eea06fb_21 : Rule := ⟨"市（州）、县级人民政府宗教事务部门", .source, "根据", "生态环境保护的要求", "广泛征求有关部门和宗教团体的意见"⟩
theorem rule_41b71eea06fb_21 (e : Evidence) :
    review check_41b71eea06fb_21 e = .met ↔ fulfilled check_41b71eea06fb_21 e :=
  met_iff check_41b71eea06fb_21 e
example : tests check_41b71eea06fb_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第二十九条（节选）　以宗教活动场所为主要游览内容的景区规划建设，应当与宗教活动场所的风格、环境相协调，
协调关系核对
-/
def check_41b71eea06fb_29 : Rule := ⟨"以宗教活动场所为主要游览内容的景区规划建设，", .relation, "与", "宗教活动场所的风格、环境", "相协调"⟩
theorem rule_41b71eea06fb_29 (e : Evidence) :
    review check_41b71eea06fb_29 e = .met ↔ fulfilled check_41b71eea06fb_29 e :=
  met_iff check_41b71eea06fb_29 e
example : tests check_41b71eea06fb_29 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当采取多种形式开展就业创业促进法制及政策宣传，
明示途径核对
-/
def check_d6911ad3f3a7_10 : Rule := ⟨"广播、电视、报刊、网络等媒体", .means, "采取", "多种形式", "开展就业创业促进法制及政策宣传"⟩
theorem rule_d6911ad3f3a7_10 (e : Evidence) :
    review check_d6911ad3f3a7_10 e = .met ↔ fulfilled check_d6911ad3f3a7_10 e :=
  met_iff check_d6911ad3f3a7_10 e
example : tests check_d6911ad3f3a7_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第十四条（节选）　住房城乡建设主管部门应当按照规定核发资质证书，
遵照依据核对
-/
def check_c7d575a98049_14 : Rule := ⟨"住房城乡建设主管部门", .source, "按照", "规定", "核发资质证书"⟩
theorem rule_c7d575a98049_14 (e : Evidence) :
    review check_c7d575a98049_14 e = .met ↔ fulfilled check_c7d575a98049_14 e :=
  met_iff check_c7d575a98049_14 e
example : tests check_c7d575a98049_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十条（节选）　志愿服务活动的组织者应当根据开展志愿服务活动的需要，对志愿者进行相关培训，
遵照依据核对
-/
def check_1daca8618902_30 : Rule := ⟨"志愿服务活动的组织者", .source, "根据", "开展志愿服务活动的需要", "对志愿者进行相关培训"⟩
theorem rule_1daca8618902_30 (e : Evidence) :
    review check_1daca8618902_30 e = .met ↔ fulfilled check_1daca8618902_30 e :=
  met_iff check_1daca8618902_30 e
example : tests check_1daca8618902_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第十五条（节选）　技术经纪人应当按国家有关规定具备相应从业资格，遵守国家有关经纪活动管理规定。
遵照依据核对
-/
def check_fa9f1e9728de_15 : Rule := ⟨"技术经纪人", .source, "按", "国家有关规定具备相应从业资格", "遵守国家有关经纪活动管理规定"⟩
theorem rule_fa9f1e9728de_15 (e : Evidence) :
    review check_fa9f1e9728de_15 e = .met ↔ fulfilled check_fa9f1e9728de_15 e :=
  met_iff check_fa9f1e9728de_15 e
example : tests check_fa9f1e9728de_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第十八条（节选）　教育督导机构应当根据学前教育、义务教育、高中阶段教育、高等教育等各级各类教育的特点实施教育督导。
遵照依据核对
-/
def check_caffaa55116a_18 : Rule := ⟨"教育督导机构", .source, "根据", "学前教育、义务教育、高中阶段教育、高等教育等各级各类教育的特点", "实施教育督导"⟩
theorem rule_caffaa55116a_18 (e : Evidence) :
    review check_caffaa55116a_18 e = .met ↔ fulfilled check_caffaa55116a_18 e :=
  met_iff check_caffaa55116a_18 e
example : tests check_caffaa55116a_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第二十二条（节选）　教育督导机构应当根据本行政区域内的学校布局和在校学生规模等情况设立教育督导责任区，
遵照依据核对
-/
def check_caffaa55116a_22 : Rule := ⟨"教育督导机构", .source, "根据", "本行政区域内的学校布局和在校学生规模等情况", "设立教育督导责任区"⟩
theorem rule_caffaa55116a_22 (e : Evidence) :
    review check_caffaa55116a_22 e = .met ↔ fulfilled check_caffaa55116a_22 e :=
  met_iff check_caffaa55116a_22 e
example : tests check_caffaa55116a_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十八条（节选）　旅游发展规划应当与生态环境保护规划、交通规划、乡村振兴规划、综合防灾减灾规划等相衔接，
衔接关系核对
-/
def check_c49cfdfca5ba_18 : Rule := ⟨"旅游发展规划", .relation, "与", "生态环境保护规划、交通规划、乡村振兴规划、综合防灾减灾规划等", "相衔接"⟩
theorem rule_c49cfdfca5ba_18 (e : Evidence) :
    review check_c49cfdfca5ba_18 e = .met ↔ fulfilled check_c49cfdfca5ba_18 e :=
  met_iff check_c49cfdfca5ba_18 e
example : tests check_c49cfdfca5ba_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第二十六条（节选）　应当采取教育未成年人遵守交通规则、配备儿童安全座椅等措施，防止未成年人受到交通事故的伤害。
明示途径核对
-/
def check_fc14fff78fca_26 : Rule := ⟨"", .means, "采取", "教育未成年人遵守交通规则、配备儿童安全座椅等措施", "防止未成年人受到交通事故的伤害"⟩
theorem rule_fc14fff78fca_26 (e : Evidence) :
    review check_fc14fff78fca_26 e = .met ↔ fulfilled check_fc14fff78fca_26 e :=
  met_iff check_fc14fff78fca_26 e
example : tests check_fc14fff78fca_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第三十五条（节选）　连续超过四十八小时不能恢复正常供水的，农村供水单位应当采取必要的应急供水措施，保证用户生活用水的需要。
明示途径核对
-/
def check_1bf635de57c3_35 : Rule := ⟨"连续超过四十八小时不能恢复正常供水的，农村供水单位", .means, "采取", "必要的应急供水措施", "保证用户生活用水的需要"⟩
theorem rule_1bf635de57c3_35 (e : Evidence) :
    review check_1bf635de57c3_35 e = .met ↔ fulfilled check_1bf635de57c3_35 e :=
  met_iff check_1bf635de57c3_35 e
example : tests check_1bf635de57c3_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十二条（节选）　村建设规划的编制，应当根据不同的地域特点和经济发展水平，参照集镇建设规划的编制内容，
遵照依据核对
-/
def check_2ae89507143a_12 : Rule := ⟨"村建设规划的编制，", .source, "根据", "不同的地域特点和经济发展水平", "参照集镇建设规划的编制内容"⟩
theorem rule_2ae89507143a_12 (e : Evidence) :
    review check_2ae89507143a_12 e = .met ↔ fulfilled check_2ae89507143a_12 e :=
  met_iff check_2ae89507143a_12 e
example : tests check_2ae89507143a_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第二十一条（节选）　省、市（州）标准化行政主管部门应当根据当地社会经济发展需要，统一规划分专业组建专业标准化技术委员会。
遵照依据核对
-/
def check_69bcf05b0150_21 : Rule := ⟨"省、市（州）标准化行政主管部门", .source, "根据", "当地社会经济发展需要", "统一规划分专业组建专业标准化技术委员会"⟩
theorem rule_69bcf05b0150_21 (e : Evidence) :
    review check_69bcf05b0150_21 e = .met ↔ fulfilled check_69bcf05b0150_21 e :=
  met_iff check_69bcf05b0150_21 e
example : tests check_69bcf05b0150_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十八条（节选）　机关、团体、企业事业单位和其他组织应当按照国家档案主管部门有关规定，定期向有关档案馆移交电子档案。
遵照依据核对
-/
def check_0228fd29d47e_38 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .source, "按照", "国家档案主管部门有关规定", "定期向有关档案馆移交电子档案"⟩
theorem rule_0228fd29d47e_38 (e : Evidence) :
    review check_0228fd29d47e_38 e = .met ↔ fulfilled check_0228fd29d47e_38 e :=
  met_iff check_0228fd29d47e_38 e
example : tests check_0228fd29d47e_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第三十一条（节选）　森林防火期内，对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，应当采取措施防止被监护人野外用火、玩火。
明示途径核对
-/
def check_b96fa3783d71_31 : Rule := ⟨"森林防火期内，对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，", .means, "采取", "措施", "防止被监护人野外用火、玩火"⟩
theorem rule_b96fa3783d71_31 (e : Evidence) :
    review check_b96fa3783d71_31 e = .met ↔ fulfilled check_b96fa3783d71_31 e :=
  met_iff check_b96fa3783d71_31 e
example : tests check_b96fa3783d71_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第四十条（节选）　当地人民政府应当根据调查报告，确定森林火灾责任单位和责任人并依法处理。
遵照依据核对
-/
def check_b96fa3783d71_40 : Rule := ⟨"当地人民政府", .source, "根据", "调查报告", "确定森林火灾责任单位和责任人并依法处理"⟩
theorem rule_b96fa3783d71_40 (e : Evidence) :
    review check_b96fa3783d71_40 e = .met ↔ fulfilled check_b96fa3783d71_40 e :=
  met_iff check_b96fa3783d71_40 e
example : tests check_b96fa3783d71_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第十二条（节选）　广播、电视、报刊、互联网等媒体应当通过新闻报道、公益广告、公众账号、微博客等形式开展宣传活动，
明示途径核对
-/
def check_3442ad3a94db_12 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .means, "通过", "新闻报道、公益广告、公众账号、微博客等形式", "开展宣传活动"⟩
theorem rule_3442ad3a94db_12 (e : Evidence) :
    review check_3442ad3a94db_12 e = .met ↔ fulfilled check_3442ad3a94db_12 e :=
  met_iff check_3442ad3a94db_12 e
example : tests check_3442ad3a94db_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第五十六条（节选）　地方各级人民政府各有关部门（单位）应当按照职责分工，密切配合，
遵照依据核对
-/
def check_3442ad3a94db_56 : Rule := ⟨"地方各级人民政府各有关部门（单位）", .source, "按照", "职责分工", "密切配合"⟩
theorem rule_3442ad3a94db_56 (e : Evidence) :
    review check_3442ad3a94db_56 e = .met ↔ fulfilled check_3442ad3a94db_56 e :=
  met_iff check_3442ad3a94db_56 e
example : tests check_3442ad3a94db_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第七十一条（节选）　县级以上地方人民代表大会常务委员会和乡镇人民代表大会应当通过开展执法检查、听取同级人民政府工作报告、专题询问等方式，加强对民族团结进步工作的监督。
明示途径核对
-/
def check_3442ad3a94db_71 : Rule := ⟨"县级以上地方人民代表大会常务委员会和乡镇人民代表大会", .means, "通过", "开展执法检查、听取同级人民政府工作报告、专题询问等方式", "加强对民族团结进步工作的监督"⟩
theorem rule_3442ad3a94db_71 (e : Evidence) :
    review check_3442ad3a94db_71 e = .met ↔ fulfilled check_3442ad3a94db_71 e :=
  met_iff check_3442ad3a94db_71 e
example : tests check_3442ad3a94db_71 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三十四条（节选）　国家基本水文测站和为水旱灾害防御、水资源管理、水生态保护提供公共服务的专用水文测站、水文监测设施，因不可抗力遭受破坏的，所在地人民政府应当采取措施，组织力量应急抢修，
明示途径核对
-/
def check_4a58e0a5b1a2_34 : Rule := ⟨"国家基本水文测站和为水旱灾害防御、水资源管理、水生态保护提供公共服务的专用水文测站、水文监测设施，因不可抗力遭受破坏的，所在地人民政府", .means, "采取", "措施", "组织力量应急抢修"⟩
theorem rule_4a58e0a5b1a2_34 (e : Evidence) :
    review check_4a58e0a5b1a2_34 e = .met ↔ fulfilled check_4a58e0a5b1a2_34 e :=
  met_iff check_4a58e0a5b1a2_34 e
example : tests check_4a58e0a5b1a2_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第七条（节选）　省、市（州）人民政府应当按照国家最严格水资源管理制度要求，对下一级人民政府进行目标责任考核。
遵照依据核对
-/
def check_f870708159c4_7 : Rule := ⟨"省、市（州）人民政府", .source, "按照", "国家最严格水资源管理制度要求", "对下一级人民政府进行目标责任考核"⟩
theorem rule_f870708159c4_7 (e : Evidence) :
    review check_f870708159c4_7 e = .met ↔ fulfilled check_f870708159c4_7 e :=
  met_iff check_f870708159c4_7 e
example : tests check_f870708159c4_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二十八条（节选）　市（州）级以上地方人民政府应当根据上级人民政府下达的用水总量和用水效率控制指标，逐级下达用水总量控制指标和用水效率控制指标。
遵照依据核对
-/
def check_f870708159c4_28 : Rule := ⟨"市（州）级以上地方人民政府", .source, "根据", "上级人民政府下达的用水总量和用水效率控制指标", "逐级下达用水总量控制指标和用水效率控制指标"⟩
theorem rule_f870708159c4_28 (e : Evidence) :
    review check_f870708159c4_28 e = .met ↔ fulfilled check_f870708159c4_28 e :=
  met_iff check_f870708159c4_28 e
example : tests check_f870708159c4_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四十八条（节选）　县级以上地方人民政府对依法划定的自然保护地水体、重要渔业水体和其他具有特殊经济文化价值的水体等保护区，应当采取措施，保证保护区的水质符合规定用途的水生态环境质量标准。
明示途径核对
-/
def check_faf4e3e98b56_48 : Rule := ⟨"县级以上地方人民政府对依法划定的自然保护地水体、重要渔业水体和其他具有特殊经济文化价值的水体等保护区，", .means, "采取", "措施", "保证保护区的水质符合规定用途的水生态环境质量标准"⟩
theorem rule_faf4e3e98b56_48 (e : Evidence) :
    review check_faf4e3e98b56_48 e = .met ↔ fulfilled check_faf4e3e98b56_48 e :=
  met_iff check_faf4e3e98b56_48 e
example : tests check_faf4e3e98b56_48 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第五十二条（节选）　县级以上地方人民政府林业草原主管部门应当采取措施，保护天然湿地，
明示途径核对
-/
def check_faf4e3e98b56_52 : Rule := ⟨"县级以上地方人民政府林业草原主管部门", .means, "采取", "措施", "保护天然湿地"⟩
theorem rule_faf4e3e98b56_52 (e : Evidence) :
    review check_faf4e3e98b56_52 e = .met ↔ fulfilled check_faf4e3e98b56_52 e :=
  met_iff check_faf4e3e98b56_52 e
example : tests check_faf4e3e98b56_52 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三十七条（节选）　省河长制办公室应当按照国家和省有关规定，对地方河湖长履职及河湖长制实施情况进行督查。
遵照依据核对
-/
def check_f73a5d331b4b_37 : Rule := ⟨"省河长制办公室", .source, "按照", "国家和省有关规定", "对地方河湖长履职及河湖长制实施情况进行督查"⟩
theorem rule_f73a5d331b4b_37 (e : Evidence) :
    review check_f73a5d331b4b_37 e = .met ↔ fulfilled check_f73a5d331b4b_37 e :=
  met_iff check_f73a5d331b4b_37 e
example : tests check_f73a5d331b4b_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第十二条（节选）　编制泸沽湖自然保护地、民族文化保护、旅游发展等相关规划应当与泸沽湖所在区域的国土空间规划、保护和科学利用专项规划相衔接。
衔接关系核对
-/
def check_1c156a77d699_12 : Rule := ⟨"编制泸沽湖自然保护地、民族文化保护、旅游发展等相关规划", .relation, "与", "泸沽湖所在区域的国土空间规划、保护和科学利用专项规划", "相衔接"⟩
theorem rule_1c156a77d699_12 (e : Evidence) :
    review check_1c156a77d699_12 e = .met ↔ fulfilled check_1c156a77d699_12 e :=
  met_iff check_1c156a77d699_12 e
example : tests check_1c156a77d699_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第十四条（节选）　划分保护范围应当与永久基本农田、生态保护红线、城镇开发边界相衔接。
衔接关系核对
-/
def check_1c156a77d699_14 : Rule := ⟨"划分保护范围", .relation, "与", "永久基本农田、生态保护红线、城镇开发边界", "相衔接"⟩
theorem rule_1c156a77d699_14 (e : Evidence) :
    review check_1c156a77d699_14 e = .met ↔ fulfilled check_1c156a77d699_14 e :=
  met_iff check_1c156a77d699_14 e
example : tests check_1c156a77d699_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第二十四条（节选）　测绘成果保管单位应当采取措施保障测绘成果的完整和安全，
明示途径核对
-/
def check_1e26ca2df728_24 : Rule := ⟨"测绘成果保管单位", .means, "采取", "措施", "保障测绘成果的完整和安全"⟩
theorem rule_1e26ca2df728_24 (e : Evidence) :
    review check_1e26ca2df728_24 e = .met ↔ fulfilled check_1e26ca2df728_24 e :=
  met_iff check_1e26ca2df728_24 e
example : tests check_1e26ca2df728_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第五十六条（节选）　承接新建物业前，物业服务人和建设单位在新建物业竣工验收后，应当按照国家、省相关规定和前期物业服务合同的约定，共同对物业共有部分和其相应的物业档案进行查验。
遵照依据核对
-/
def check_c3961b007c34_56 : Rule := ⟨"承接新建物业前，物业服务人和建设单位在新建物业竣工验收后，", .source, "按照", "国家、省相关规定和前期物业服务合同的约定", "共同对物业共有部分和其相应的物业档案进行查验"⟩
theorem rule_c3961b007c34_56 (e : Evidence) :
    review check_c3961b007c34_56 e = .met ↔ fulfilled check_c3961b007c34_56 e :=
  met_iff check_c3961b007c34_56 e
example : tests check_c3961b007c34_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第六十九条（节选）　限制养殖区域内应当按照畜牧业发展规划、畜禽养殖污染防治规划严格控制畜禽养殖总量和规模，削减污染物排放总量，
遵照依据核对
-/
def check_e344322d1fe5_69 : Rule := ⟨"限制养殖区域内", .source, "按照", "畜牧业发展规划、畜禽养殖污染防治规划严格控制畜禽养殖总量和规模", "削减污染物排放总量"⟩
theorem rule_e344322d1fe5_69 (e : Evidence) :
    review check_e344322d1fe5_69 e = .met ↔ fulfilled check_e344322d1fe5_69 e :=
  met_iff check_e344322d1fe5_69 e
example : tests check_e344322d1fe5_69 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第十三条（节选）　县级以上地方人民政府及其相关部门应当采取有效措施，加强园区耕地保护和用途管制，
明示途径核对
-/
def check_2bb447e90871_13 : Rule := ⟨"县级以上地方人民政府及其相关部门", .means, "采取", "有效措施", "加强园区耕地保护和用途管制"⟩
theorem rule_2bb447e90871_13 (e : Evidence) :
    review check_2bb447e90871_13 e = .met ↔ fulfilled check_2bb447e90871_13 e :=
  met_iff check_2bb447e90871_13 e
example : tests check_2bb447e90871_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第二十一条（节选）　电梯主要部件和安全保护装置的质量保证期限应当按照国家有关规定执行。
遵照依据核对
-/
def check_435a94e3f23a_21 : Rule := ⟨"电梯主要部件和安全保护装置的质量保证期限", .source, "按照", "国家有关规定", "执行"⟩
theorem rule_435a94e3f23a_21 (e : Evidence) :
    review check_435a94e3f23a_21 e = .met ↔ fulfilled check_435a94e3f23a_21 e :=
  met_iff check_435a94e3f23a_21 e
example : tests check_435a94e3f23a_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十一条（节选）　人民法院、人民检察院对知识产权案件中反映的普遍性、规律性问题，应当通过发布典型案例、编撰类案办案指南以及提出司法建议、检察建议等方式，为政府部门、市场主体等健全制度、加强管理、消除隐患提供指引。
明示途径核对
-/
def check_679f42f8e08b_41 : Rule := ⟨"人民法院、人民检察院对知识产权案件中反映的普遍性、规律性问题，", .means, "通过", "发布典型案例、编撰类案办案指南以及提出司法建议、检察建议等方式", "为政府部门、市场主体等健全制度、加强管理、消除隐患提供指引"⟩
theorem rule_679f42f8e08b_41 (e : Evidence) :
    review check_679f42f8e08b_41 e = .met ↔ fulfilled check_679f42f8e08b_41 e :=
  met_iff check_679f42f8e08b_41 e
example : tests check_679f42f8e08b_41 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二十二条（节选）　农村基层组织、农村经济组织、农业技术推广机构、农村专业技术协会应当根据当地经济与社会发展的需要，围绕科学生产、文明生活，
遵照依据核对
-/
def check_25cf2ed37aa3_22 : Rule := ⟨"农村基层组织、农村经济组织、农业技术推广机构、农村专业技术协会", .source, "根据", "当地经济与社会发展的需要", "围绕科学生产、文明生活"⟩
theorem rule_25cf2ed37aa3_22 (e : Evidence) :
    review check_25cf2ed37aa3_22 e = .met ↔ fulfilled check_25cf2ed37aa3_22 e :=
  met_iff check_25cf2ed37aa3_22 e
example : tests check_25cf2ed37aa3_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二十三条（节选）　高新技术产业开发区和各类科技产业园区应当根据高新技术企业密集、科普资源丰富的特点，面向公众集中展示高新技术产品和最新科技成果。
遵照依据核对
-/
def check_25cf2ed37aa3_23 : Rule := ⟨"高新技术产业开发区和各类科技产业园区", .source, "根据", "高新技术企业密集、科普资源丰富的特点", "面向公众集中展示高新技术产品和最新科技成果"⟩
theorem rule_25cf2ed37aa3_23 (e : Evidence) :
    review check_25cf2ed37aa3_23 e = .met ↔ fulfilled check_25cf2ed37aa3_23 e :=
  met_iff check_25cf2ed37aa3_23 e
example : tests check_25cf2ed37aa3_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第十八条（节选）　地方统计调查项目应当与国家统计调查项目和部门统计调查项目相衔接。
衔接关系核对
-/
def check_931a7814ace7_18 : Rule := ⟨"地方统计调查项目", .relation, "与", "国家统计调查项目和部门统计调查项目", "相衔接"⟩
theorem rule_931a7814ace7_18 (e : Evidence) :
    review check_931a7814ace7_18 e = .met ↔ fulfilled check_931a7814ace7_18 e :=
  met_iff check_931a7814ace7_18 e
example : tests check_931a7814ace7_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二十一条（节选）　国土绿化必须按照技术规程进行，
遵照依据核对
-/
def check_1da57659e7a6_21 : Rule := ⟨"国土绿化", .source, "按照", "技术规程", "进行"⟩
theorem rule_1da57659e7a6_21 (e : Evidence) :
    review check_1da57659e7a6_21 e = .met ↔ fulfilled check_1da57659e7a6_21 e :=
  met_iff check_1da57659e7a6_21 e
example : tests check_1da57659e7a6_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二十四条（节选）　地方各级人民政府，应当按照规划组织有关部门、单位和个人，
遵照依据核对
-/
def check_1da57659e7a6_24 : Rule := ⟨"地方各级人民政府，", .source, "按照", "规划", "组织有关部门、单位和个人"⟩
theorem rule_1da57659e7a6_24 (e : Evidence) :
    review check_1da57659e7a6_24 e = .met ↔ fulfilled check_1da57659e7a6_24 e :=
  met_iff check_1da57659e7a6_24 e
example : tests check_1da57659e7a6_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三十七条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府及其有关部门应当通过在线监控、视频监控等非现场检查方式，加强对老鹰水库饮用水水源保护范围内的联动执法。
明示途径核对
-/
def check_e9444439b58a_37 : Rule := ⟨"成都市、资阳市以及水源所在地的县（市、区）人民政府及其有关部门", .means, "通过", "在线监控、视频监控等非现场检查方式", "加强对老鹰水库饮用水水源保护范围内的联动执法"⟩
theorem rule_e9444439b58a_37 (e : Evidence) :
    review check_e9444439b58a_37 e = .met ↔ fulfilled check_e9444439b58a_37 e :=
  met_iff check_e9444439b58a_37 e
example : tests check_e9444439b58a_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第十四条（节选）　航道沿线县级以上地方人民政府应当按照规定权限落实航道建设使用土地，
遵照依据核对
-/
def check_ffaa3a4b6ce0_14 : Rule := ⟨"航道沿线县级以上地方人民政府", .source, "按照", "规定权限", "落实航道建设使用土地"⟩
theorem rule_ffaa3a4b6ce0_14 (e : Evidence) :
    review check_ffaa3a4b6ce0_14 e = .met ↔ fulfilled check_ffaa3a4b6ce0_14 e :=
  met_iff check_ffaa3a4b6ce0_14 e
example : tests check_ffaa3a4b6ce0_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十条（节选）　城市新区开发、旧城改造以及村镇建设，应当按照统一规划，同步建设邮政服务设施。
遵照依据核对
-/
def check_128215ca4c03_10 : Rule := ⟨"城市新区开发、旧城改造以及村镇建设，", .source, "按照", "统一规划", "同步建设邮政服务设施"⟩
theorem rule_128215ca4c03_10 (e : Evidence) :
    review check_128215ca4c03_10 e = .met ↔ fulfilled check_128215ca4c03_10 e :=
  met_iff check_128215ca4c03_10 e
example : tests check_128215ca4c03_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十六条（节选）　邮政企业应当采用现代科学技术和管理手段，发挥邮政网络、邮政设施、安全保障、信息传递的优势，
明示途径核对
-/
def check_128215ca4c03_16 : Rule := ⟨"邮政企业", .means, "采用", "现代科学技术和管理手段", "发挥邮政网络、邮政设施、安全保障、信息传递的优势"⟩
theorem rule_128215ca4c03_16 (e : Evidence) :
    review check_128215ca4c03_16 e = .met ↔ fulfilled check_128215ca4c03_16 e :=
  met_iff check_128215ca4c03_16 e
example : tests check_128215ca4c03_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十七条（节选）　阆中古城建设控制区内新建建（构）筑物应当与核心保护区的建筑风格相协调，
协调关系核对
-/
def check_0ee331bcb530_17 : Rule := ⟨"阆中古城建设控制区内新建建（构）筑物", .relation, "与", "核心保护区的建筑风格", "相协调"⟩
theorem rule_0ee331bcb530_17 (e : Evidence) :
    review check_0ee331bcb530_17 e = .met ↔ fulfilled check_0ee331bcb530_17 e :=
  met_iff check_0ee331bcb530_17 e
example : tests check_0ee331bcb530_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第三十二条（节选）　阆中古城核心保护区内的店招（牌）、旗幌、门面装修、室外灯具款式和照明光色应当按照体现古城传统特色、与古城风貌相协调的原则设置，
遵照依据核对
-/
def check_0ee331bcb530_32 : Rule := ⟨"阆中古城核心保护区内的店招（牌）、旗幌、门面装修、室外灯具款式和照明光色", .source, "按照", "体现古城传统特色、与古城风貌相协调的原则", "设置"⟩
theorem rule_0ee331bcb530_32 (e : Evidence) :
    review check_0ee331bcb530_32 e = .met ↔ fulfilled check_0ee331bcb530_32 e :=
  met_iff check_0ee331bcb530_32 e
example : tests check_0ee331bcb530_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第三十八条（节选）　报刊、广播电视、互联网等媒体应当通过多种方式开展非物质文化遗产保护宣传，
明示途径核对
-/
def check_250e377c926c_38 : Rule := ⟨"报刊、广播电视、互联网等媒体", .means, "通过", "多种方式", "开展非物质文化遗产保护宣传"⟩
theorem rule_250e377c926c_38 (e : Evidence) :
    review check_250e377c926c_38 e = .met ↔ fulfilled check_250e377c926c_38 e :=
  met_iff check_250e377c926c_38 e
example : tests check_250e377c926c_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十条（节选）　政府性基金项目的设立应当依据法律、行政法规和国务院有关规定执行。
遵照依据核对
-/
def check_9285a0a8458d_10 : Rule := ⟨"政府性基金项目的设立", .source, "依据", "法律、行政法规和国务院有关规定", "执行"⟩
theorem rule_9285a0a8458d_10 (e : Evidence) :
    review check_9285a0a8458d_10 e = .met ↔ fulfilled check_9285a0a8458d_10 e :=
  met_iff check_9285a0a8458d_10 e
example : tests check_9285a0a8458d_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十二条（节选）　罚没收入的收取应当依据法律、法规、规章的规定执行。
遵照依据核对
-/
def check_9285a0a8458d_12 : Rule := ⟨"罚没收入的收取", .source, "依据", "法律、法规、规章的规定", "执行"⟩
theorem rule_9285a0a8458d_12 (e : Evidence) :
    review check_9285a0a8458d_12 e = .met ↔ fulfilled check_9285a0a8458d_12 e :=
  met_iff check_9285a0a8458d_12 e
example : tests check_9285a0a8458d_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十五条（节选）　编制风景名胜区规划应当与国民经济和社会发展规划、国土空间规划相衔接，
衔接关系核对
-/
def check_176ca4b79cef_15 : Rule := ⟨"编制风景名胜区规划", .relation, "与", "国民经济和社会发展规划、国土空间规划", "相衔接"⟩
theorem rule_176ca4b79cef_15 (e : Evidence) :
    review check_176ca4b79cef_15 e = .met ↔ fulfilled check_176ca4b79cef_15 e :=
  met_iff check_176ca4b79cef_15 e
example : tests check_176ca4b79cef_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十二条（节选）　风景名胜区内的建设活动应当按照风景名胜区规划进行。
遵照依据核对
-/
def check_176ca4b79cef_32 : Rule := ⟨"风景名胜区内的建设活动", .source, "按照", "风景名胜区规划", "进行"⟩
theorem rule_176ca4b79cef_32 (e : Evidence) :
    review check_176ca4b79cef_32 e = .met ↔ fulfilled check_176ca4b79cef_32 e :=
  met_iff check_176ca4b79cef_32 e
example : tests check_176ca4b79cef_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十二条（节选）　项目经营者应当按照项目经营合同约定，缴纳风景名胜资源有偿使用费；
遵照依据核对
-/
def check_176ca4b79cef_42 : Rule := ⟨"项目经营者", .source, "按照", "项目经营合同约定", "缴纳风景名胜资源有偿使用费"⟩
theorem rule_176ca4b79cef_42 (e : Evidence) :
    review check_176ca4b79cef_42 e = .met ↔ fulfilled check_176ca4b79cef_42 e :=
  met_iff check_176ca4b79cef_42 e
example : tests check_176ca4b79cef_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第六十九条（节选）　承担食品安全风险监测工作的部门和技术机构应当根据食品安全风险监测计划和方案开展监测工作，
遵照依据核对
-/
def check_d040942681ff_69 : Rule := ⟨"承担食品安全风险监测工作的部门和技术机构", .source, "根据", "食品安全风险监测计划和方案", "开展监测工作"⟩
theorem rule_d040942681ff_69 (e : Evidence) :
    review check_d040942681ff_69 e = .met ↔ fulfilled check_d040942681ff_69 e :=
  met_iff check_d040942681ff_69 e
example : tests check_d040942681ff_69 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第十一条（节选）　市（州）、县（市、区）人民政府应当根据当地的水功能区划和国家饮用水水源保护区划分技术规范等标准，具体划定饮用水水源一级保护区、二级保护区和准保护区。
遵照依据核对
-/
def check_9a7ad601dfb4_11 : Rule := ⟨"市（州）、县（市、区）人民政府", .source, "根据", "当地的水功能区划和国家饮用水水源保护区划分技术规范等标准", "具体划定饮用水水源一级保护区、二级保护区和准保护区"⟩
theorem rule_9a7ad601dfb4_11 (e : Evidence) :
    review check_9a7ad601dfb4_11 e = .met ↔ fulfilled check_9a7ad601dfb4_11 e :=
  met_iff check_9a7ad601dfb4_11 e
example : tests check_9a7ad601dfb4_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十六条（节选）　东部新区应当依照国家规定，对外商投资实行准入前国民待遇加负面清单管理制度，
遵照依据核对
-/
def check_422eb1c415b2_36 : Rule := ⟨"东部新区", .source, "依照", "国家规定", "对外商投资实行准入前国民待遇加负面清单管理制度"⟩
theorem rule_422eb1c415b2_36 (e : Evidence) :
    review check_422eb1c415b2_36 e = .met ↔ fulfilled check_422eb1c415b2_36 e :=
  met_iff check_422eb1c415b2_36 e
example : tests check_422eb1c415b2_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
