import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第六十二条（节选）　代表在市人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_7790d977aa8b_62 : Rule :=
  ⟨"代表在市人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_7790d977aa8b_62 (e : Evidence) :
    review check_7790d977aa8b_62 e = .supports ↔ e.scope check_7790d977aa8b_62.lead = .yes ∧
      e.subject check_7790d977aa8b_62.lead = .yes ∧ frameMatches check_7790d977aa8b_62 e = .yes ∧ e.excepted = .no ∧
      found check_7790d977aa8b_62 e true = true ∧ found check_7790d977aa8b_62 e false = false :=
  support_iff check_7790d977aa8b_62 e
example : tests check_7790d977aa8b_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第五十一条（节选）　街道办事处（镇人民政府）、区、江北新区物业管理行政主管部门应当进行核查，并书面告知业主核查结果。
主语或事项与履行记录
-/
def check_0d36b2fd5de1_51 : Rule :=
  ⟨"街道办事处（镇人民政府）、区、江北新区物业管理行政主管部门", .subject, "应当进行核查，并书面告知业主核查结果"⟩
theorem rule_0d36b2fd5de1_51 (e : Evidence) :
    review check_0d36b2fd5de1_51 e = .supports ↔ e.scope check_0d36b2fd5de1_51.lead = .yes ∧
      e.subject check_0d36b2fd5de1_51.lead = .yes ∧ frameMatches check_0d36b2fd5de1_51 e = .yes ∧ e.excepted = .no ∧
      found check_0d36b2fd5de1_51 e true = true ∧ found check_0d36b2fd5de1_51 e false = false :=
  support_iff check_0d36b2fd5de1_51 e
example : tests check_0d36b2fd5de1_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十四条（节选）　市、区人民政府编制年度科技计划应当列有技术转移专项计划。
主语或事项与履行记录
-/
def check_69fd8b4c0f87_34 : Rule :=
  ⟨"市、区人民政府编制年度科技计划", .subject, "应当列有技术转移专项计划"⟩
theorem rule_69fd8b4c0f87_34 (e : Evidence) :
    review check_69fd8b4c0f87_34 e = .supports ↔ e.scope check_69fd8b4c0f87_34.lead = .yes ∧
      e.subject check_69fd8b4c0f87_34.lead = .yes ∧ frameMatches check_69fd8b4c0f87_34 e = .yes ∧ e.excepted = .no ∧
      found check_69fd8b4c0f87_34 e true = true ∧ found check_69fd8b4c0f87_34 e false = false :=
  support_iff check_69fd8b4c0f87_34 e
example : tests check_69fd8b4c0f87_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第二十六条（节选）　规划和新建集镇、开发区、厂矿、学校、集市贸易场所等建筑群，应当避免在公路两侧对应进行。
主语或事项与履行记录
-/
def check_62b28c224f87_26 : Rule :=
  ⟨"规划和新建集镇、开发区、厂矿、学校、集市贸易场所等建筑群，", .subject, "应当避免在公路两侧对应进行"⟩
theorem rule_62b28c224f87_26 (e : Evidence) :
    review check_62b28c224f87_26 e = .supports ↔ e.scope check_62b28c224f87_26.lead = .yes ∧
      e.subject check_62b28c224f87_26.lead = .yes ∧ frameMatches check_62b28c224f87_26 e = .yes ∧ e.excepted = .no ∧
      found check_62b28c224f87_26 e true = true ∧ found check_62b28c224f87_26 e false = false :=
  support_iff check_62b28c224f87_26 e
example : tests check_62b28c224f87_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第二十条（节选）　起草地方性法规草案，应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接、立法的成本效益、对不同群体的影响等问题进行调研和论证，征求市人民代表大会代表、有关部门、基层单位、管理相对人、有关专家和其他社会公众的意见，依法开展公平竞争审查、风险评估、性别平等评估等工作。
主语或事项与履行记录
-/
def check_6e31a4b6b7a9_20 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接、立法的成本效益、对不同群体的影响等问题进行调研和论证，征求市人民代表大会代表、有关部门、基层单位、管理相对人、有关专家和其他社会公众的意见，依法开展公平竞争审查、风险评估、性别平等评估等工作"⟩
theorem rule_6e31a4b6b7a9_20 (e : Evidence) :
    review check_6e31a4b6b7a9_20 e = .supports ↔ e.scope check_6e31a4b6b7a9_20.lead = .yes ∧
      e.subject check_6e31a4b6b7a9_20.lead = .yes ∧ frameMatches check_6e31a4b6b7a9_20 e = .yes ∧ e.excepted = .no ∧
      found check_6e31a4b6b7a9_20 e true = true ∧ found check_6e31a4b6b7a9_20 e false = false :=
  support_iff check_6e31a4b6b7a9_20 e
set_option maxRecDepth 4096 in
example : tests check_6e31a4b6b7a9_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第三十八条（节选）　对列入非物质文化遗产地名保护名录的地名，应当由市地名主管部门设置非物质文化遗产地名标志。
主语或事项与履行记录
-/
def check_607306b04582_38 : Rule :=
  ⟨"对列入非物质文化遗产地名保护名录的地名，", .subject, "应当由市地名主管部门设置非物质文化遗产地名标志"⟩
theorem rule_607306b04582_38 (e : Evidence) :
    review check_607306b04582_38 e = .supports ↔ e.scope check_607306b04582_38.lead = .yes ∧
      e.subject check_607306b04582_38.lead = .yes ∧ frameMatches check_607306b04582_38 e = .yes ∧ e.excepted = .no ∧
      found check_607306b04582_38 e true = true ∧ found check_607306b04582_38 e false = false :=
  support_iff check_607306b04582_38 e
example : tests check_607306b04582_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第三条（节选）　家庭收入是指共同生活的家庭成员的全部货币收入和实物收入，包括法定赡养人、扶养人或者抚养人应当给付的赡养费、扶养费或者抚养费。
主语或事项与履行记录
-/
def check_70a9780dd790_3 : Rule :=
  ⟨"家庭收入是指共同生活的家庭成员的全部货币收入和实物收入，包括法定赡养人、扶养人或者抚养人", .subject, "应当给付的赡养费、扶养费或者抚养费"⟩
theorem rule_70a9780dd790_3 (e : Evidence) :
    review check_70a9780dd790_3 e = .supports ↔ e.scope check_70a9780dd790_3.lead = .yes ∧
      e.subject check_70a9780dd790_3.lead = .yes ∧ frameMatches check_70a9780dd790_3 e = .yes ∧ e.excepted = .no ∧
      found check_70a9780dd790_3 e true = true ∧ found check_70a9780dd790_3 e false = false :=
  support_iff check_70a9780dd790_3 e
example : tests check_70a9780dd790_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第七条（节选）　最低生活保障标准，应当根据经济发展水平，按照维持本市城乡居民基本生活所必需的费用确定并适时调整。
主语或事项与履行记录
-/
def check_70a9780dd790_7 : Rule :=
  ⟨"最低生活保障标准，", .subject, "应当根据经济发展水平，按照维持本市城乡居民基本生活所必需的费用确定并适时调整"⟩
theorem rule_70a9780dd790_7 (e : Evidence) :
    review check_70a9780dd790_7 e = .supports ↔ e.scope check_70a9780dd790_7.lead = .yes ∧
      e.subject check_70a9780dd790_7.lead = .yes ∧ frameMatches check_70a9780dd790_7 e = .yes ∧ e.excepted = .no ∧
      found check_70a9780dd790_7 e true = true ∧ found check_70a9780dd790_7 e false = false :=
  support_iff check_70a9780dd790_7 e
example : tests check_70a9780dd790_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第十五条（节选）　本市应当围绕人工智能发展的算力、数据、算法等核心要素，引导社会力量参与构建全市一体化算力体系，推动高质量数据集和算法、模型建设，拓展人工智能在城市治理过程中的应用场景，提升公共安全、规划建设、城市管理、道路交通、生态环境等领域的智能化水平，深层次赋能城市治理。
主语或事项与履行记录
-/
def check_b209d5eb9e30_15 : Rule :=
  ⟨"本市", .subject, "应当围绕人工智能发展的算力、数据、算法等核心要素，引导社会力量参与构建全市一体化算力体系，推动高质量数据集和算法、模型建设，拓展人工智能在城市治理过程中的应用场景，提升公共安全、规划建设、城市管理、道路交通、生态环境等领域的智能化水平，深层次赋能城市治理"⟩
theorem rule_b209d5eb9e30_15 (e : Evidence) :
    review check_b209d5eb9e30_15 e = .supports ↔ e.scope check_b209d5eb9e30_15.lead = .yes ∧
      e.subject check_b209d5eb9e30_15.lead = .yes ∧ frameMatches check_b209d5eb9e30_15 e = .yes ∧ e.excepted = .no ∧
      found check_b209d5eb9e30_15 e true = true ∧ found check_b209d5eb9e30_15 e false = false :=
  support_iff check_b209d5eb9e30_15 e
set_option maxRecDepth 4096 in
example : tests check_b209d5eb9e30_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第九条（节选）　占用城市道路设施设置经营摊点、广告、标牌和亭棚设施，应当先办理临时占用城市道路设施手续，再办理其他手续。
主语或事项与履行记录
-/
def check_bb4c8abab332_9 : Rule :=
  ⟨"占用城市道路设施设置经营摊点、广告、标牌和亭棚设施，", .subject, "应当先办理临时占用城市道路设施手续，再办理其他手续"⟩
theorem rule_bb4c8abab332_9 (e : Evidence) :
    review check_bb4c8abab332_9 e = .supports ↔ e.scope check_bb4c8abab332_9.lead = .yes ∧
      e.subject check_bb4c8abab332_9.lead = .yes ∧ frameMatches check_bb4c8abab332_9 e = .yes ∧ e.excepted = .no ∧
      found check_bb4c8abab332_9 e true = true ∧ found check_bb4c8abab332_9 e false = false :=
  support_iff check_bb4c8abab332_9 e
example : tests check_bb4c8abab332_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十二条（节选）　见义勇为荣誉称号获得者应当珍视荣誉，自觉维护见义勇为荣誉称号的声誉。
主语或事项与履行记录
-/
def check_7f7dfbdd987e_22 : Rule :=
  ⟨"见义勇为荣誉称号获得者", .subject, "应当珍视荣誉，自觉维护见义勇为荣誉称号的声誉"⟩
theorem rule_7f7dfbdd987e_22 (e : Evidence) :
    review check_7f7dfbdd987e_22 e = .supports ↔ e.scope check_7f7dfbdd987e_22.lead = .yes ∧
      e.subject check_7f7dfbdd987e_22.lead = .yes ∧ frameMatches check_7f7dfbdd987e_22 e = .yes ∧ e.excepted = .no ∧
      found check_7f7dfbdd987e_22 e true = true ∧ found check_7f7dfbdd987e_22 e false = false :=
  support_iff check_7f7dfbdd987e_22 e
example : tests check_7f7dfbdd987e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第二十四条（节选）　在汛期或者发生特殊情况时，排水户应当服从防汛指挥机构和排水行政主管部门对排水量、排水时间的统一调度。
办理场合与履行记录
-/
def check_6c0d80ebec7c_24 : Rule :=
  ⟨"在汛期或者发生特殊情况时，排水户", .event, "应当服从防汛指挥机构和排水行政主管部门对排水量、排水时间的统一调度"⟩
theorem rule_6c0d80ebec7c_24 (e : Evidence) :
    review check_6c0d80ebec7c_24 e = .supports ↔ e.scope check_6c0d80ebec7c_24.lead = .yes ∧
      e.subject check_6c0d80ebec7c_24.lead = .yes ∧ frameMatches check_6c0d80ebec7c_24 e = .yes ∧ e.excepted = .no ∧
      found check_6c0d80ebec7c_24 e true = true ∧ found check_6c0d80ebec7c_24 e false = false :=
  support_iff check_6c0d80ebec7c_24 e
example : tests check_6c0d80ebec7c_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第九条（节选）　编制城市规划，在道路系统、空间布局、建筑密度、绿地率方面应当有利于建筑的采光与通风，为民用建筑节能提供条件。
主语或事项与履行记录
-/
def check_4ac63fd6c002_9 : Rule :=
  ⟨"编制城市规划，在道路系统、空间布局、建筑密度、绿地率方面", .subject, "应当有利于建筑的采光与通风，为民用建筑节能提供条件"⟩
theorem rule_4ac63fd6c002_9 (e : Evidence) :
    review check_4ac63fd6c002_9 e = .supports ↔ e.scope check_4ac63fd6c002_9.lead = .yes ∧
      e.subject check_4ac63fd6c002_9.lead = .yes ∧ frameMatches check_4ac63fd6c002_9 e = .yes ∧ e.excepted = .no ∧
      found check_4ac63fd6c002_9 e true = true ∧ found check_4ac63fd6c002_9 e false = false :=
  support_iff check_4ac63fd6c002_9 e
example : tests check_4ac63fd6c002_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第十条（节选）　采收菱角、莲藕和芡实等水生野生经济植物，应当留种、留株和合理轮采。
主语或事项与履行记录
-/
def check_1e05d82c6c55_10 : Rule :=
  ⟨"采收菱角、莲藕和芡实等水生野生经济植物，", .subject, "应当留种、留株和合理轮采"⟩
theorem rule_1e05d82c6c55_10 (e : Evidence) :
    review check_1e05d82c6c55_10 e = .supports ↔ e.scope check_1e05d82c6c55_10.lead = .yes ∧
      e.subject check_1e05d82c6c55_10.lead = .yes ∧ frameMatches check_1e05d82c6c55_10 e = .yes ∧ e.excepted = .no ∧
      found check_1e05d82c6c55_10 e true = true ∧ found check_1e05d82c6c55_10 e false = false :=
  support_iff check_1e05d82c6c55_10 e
example : tests check_1e05d82c6c55_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第四十五条（节选）　文明单位、文明社区、文明村镇、文明校园、文明家庭等精神文明创建活动以及机关事业单位优秀评选活动，应当将生活垃圾源头减量和分类的实施情况纳入评选标准。
主语或事项与履行记录
-/
def check_ed9d801dc2e4_45 : Rule :=
  ⟨"文明单位、文明社区、文明村镇、文明校园、文明家庭等精神文明创建活动以及机关事业单位优秀评选活动，", .subject, "应当将生活垃圾源头减量和分类的实施情况纳入评选标准"⟩
theorem rule_ed9d801dc2e4_45 (e : Evidence) :
    review check_ed9d801dc2e4_45 e = .supports ↔ e.scope check_ed9d801dc2e4_45.lead = .yes ∧
      e.subject check_ed9d801dc2e4_45.lead = .yes ∧ frameMatches check_ed9d801dc2e4_45 e = .yes ∧ e.excepted = .no ∧
      found check_ed9d801dc2e4_45 e true = true ∧ found check_ed9d801dc2e4_45 e false = false :=
  support_iff check_ed9d801dc2e4_45 e
example : tests check_ed9d801dc2e4_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第九条（节选）　建设项目设置电梯的，建设单位应当委托依法取得相应设计资质的单位进行建筑设计，保证建筑结构符合电梯安装、使用和相关安全技术规范的要求。
前件与履行记录
-/
def check_f55a0c3ff2b0_9 : Rule :=
  ⟨"建设项目设置电梯的，建设单位", .condition, "应当委托依法取得相应设计资质的单位进行建筑设计，保证建筑结构符合电梯安装、使用和相关安全技术规范的要求"⟩
theorem rule_f55a0c3ff2b0_9 (e : Evidence) :
    review check_f55a0c3ff2b0_9 e = .supports ↔ e.scope check_f55a0c3ff2b0_9.lead = .yes ∧
      e.subject check_f55a0c3ff2b0_9.lead = .yes ∧ frameMatches check_f55a0c3ff2b0_9 e = .yes ∧ e.excepted = .no ∧
      found check_f55a0c3ff2b0_9 e true = true ∧ found check_f55a0c3ff2b0_9 e false = false :=
  support_iff check_f55a0c3ff2b0_9 e
example : tests check_f55a0c3ff2b0_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第六条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当立足本地资源禀赋、产业基础、创新能力和区位优势，完善企业主导、多方参与的知识产权协同运用体系，建立具有产业特色的运营服务平台，深化知识产权保护要素配置，优化知识产权服务机制，构建与创新创造相适应的知识产权治理体系。
主语或事项与履行记录
-/
def check_719bc0378481_6 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关部门", .subject, "应当立足本地资源禀赋、产业基础、创新能力和区位优势，完善企业主导、多方参与的知识产权协同运用体系，建立具有产业特色的运营服务平台，深化知识产权保护要素配置，优化知识产权服务机制，构建与创新创造相适应的知识产权治理体系"⟩
theorem rule_719bc0378481_6 (e : Evidence) :
    review check_719bc0378481_6 e = .supports ↔ e.scope check_719bc0378481_6.lead = .yes ∧
      e.subject check_719bc0378481_6.lead = .yes ∧ frameMatches check_719bc0378481_6 e = .yes ∧ e.excepted = .no ∧
      found check_719bc0378481_6 e true = true ∧ found check_719bc0378481_6 e false = false :=
  support_iff check_719bc0378481_6 e
set_option maxRecDepth 4096 in
example : tests check_719bc0378481_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
