import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第十九条（节选）　市人民政府商务、交通运输、发展改革等主管部门应当依托本市特色产业和区位优势，引导油品、矿石、汽车、粮食、木材等大宗商品专业物流发展，补齐设施短板，推进数字化转型，优化物流服务，提升物流供应链组织能力。
主语或事项与履行记录
-/
def check_a847682e649c_19 : Rule :=
  ⟨"市人民政府商务、交通运输、发展改革等主管部门", .subject, "应当依托本市特色产业和区位优势，引导油品、矿石、汽车、粮食、木材等大宗商品专业物流发展，补齐设施短板，推进数字化转型，优化物流服务，提升物流供应链组织能力"⟩
theorem rule_a847682e649c_19 (e : Evidence) :
    review check_a847682e649c_19 e = .supports ↔ e.scope check_a847682e649c_19.lead = .yes ∧
      e.subject check_a847682e649c_19.lead = .yes ∧ frameMatches check_a847682e649c_19 e = .yes ∧ e.excepted = .no ∧
      found check_a847682e649c_19 e true = true ∧ found check_a847682e649c_19 e false = false :=
  support_iff check_a847682e649c_19 e
example : tests check_a847682e649c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第三条（节选）　大连区域性金融中心建设应当依托环渤海地区，服务东北，面向东北亚，积极构建机制合理、机构完善、交易活跃、人才汇聚、环境优越的金融市场和金融服务体系，以期货市场为重点，建设东北地区金融中心，逐步发展成为东北亚重要的国际金融中心。
主语或事项与履行记录
-/
def check_69e62f032dd4_3 : Rule :=
  ⟨"大连区域性金融中心建设", .subject, "应当依托环渤海地区，服务东北，面向东北亚，积极构建机制合理、机构完善、交易活跃、人才汇聚、环境优越的金融市场和金融服务体系，以期货市场为重点，建设东北地区金融中心，逐步发展成为东北亚重要的国际金融中心"⟩
theorem rule_69e62f032dd4_3 (e : Evidence) :
    review check_69e62f032dd4_3 e = .supports ↔ e.scope check_69e62f032dd4_3.lead = .yes ∧
      e.subject check_69e62f032dd4_3.lead = .yes ∧ frameMatches check_69e62f032dd4_3 e = .yes ∧ e.excepted = .no ∧
      found check_69e62f032dd4_3 e true = true ∧ found check_69e62f032dd4_3 e false = false :=
  support_iff check_69e62f032dd4_3 e
example : tests check_69e62f032dd4_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五条（节选）　市人民代表大会实行民主集中制原则，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_212099df0f53_5 : Rule :=
  ⟨"市人民代表大会实行民主集中制原则，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_212099df0f53_5 (e : Evidence) :
    review check_212099df0f53_5 e = .supports ↔ e.scope check_212099df0f53_5.lead = .yes ∧
      e.subject check_212099df0f53_5.lead = .yes ∧ frameMatches check_212099df0f53_5 e = .yes ∧ e.excepted = .no ∧
      found check_212099df0f53_5 e true = true ∧ found check_212099df0f53_5 e false = false :=
  support_iff check_212099df0f53_5 e
example : tests check_212099df0f53_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第六十一条（节选）　代表在市人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_212099df0f53_61 : Rule :=
  ⟨"代表在市人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_212099df0f53_61 (e : Evidence) :
    review check_212099df0f53_61 e = .supports ↔ e.scope check_212099df0f53_61.lead = .yes ∧
      e.subject check_212099df0f53_61.lead = .yes ∧ frameMatches check_212099df0f53_61 e = .yes ∧ e.excepted = .no ∧
      found check_212099df0f53_61 e true = true ∧ found check_212099df0f53_61 e false = false :=
  support_iff check_212099df0f53_61 e
example : tests check_212099df0f53_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第九条（节选）　经营者变更体育竞赛和体育表演内容、时间、场地等事项，应当依法到有关部门重新办理手续。
主语或事项与履行记录
-/
def check_94c101192deb_9 : Rule :=
  ⟨"经营者变更体育竞赛和体育表演内容、时间、场地等事项，", .subject, "应当依法到有关部门重新办理手续"⟩
theorem rule_94c101192deb_9 (e : Evidence) :
    review check_94c101192deb_9 e = .supports ↔ e.scope check_94c101192deb_9.lead = .yes ∧
      e.subject check_94c101192deb_9.lead = .yes ∧ frameMatches check_94c101192deb_9 e = .yes ∧ e.excepted = .no ∧
      found check_94c101192deb_9 e true = true ∧ found check_94c101192deb_9 e false = false :=
  support_iff check_94c101192deb_9 e
example : tests check_94c101192deb_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第二十七条（节选）　销售商品应当明码标价，使用由价格主管部门统一监制的标签。
主语或事项与履行记录
-/
def check_ba7d9dd75abb_27 : Rule :=
  ⟨"销售商品", .subject, "应当明码标价，使用由价格主管部门统一监制的标签"⟩
theorem rule_ba7d9dd75abb_27 (e : Evidence) :
    review check_ba7d9dd75abb_27 e = .supports ↔ e.scope check_ba7d9dd75abb_27.lead = .yes ∧
      e.subject check_ba7d9dd75abb_27.lead = .yes ∧ frameMatches check_ba7d9dd75abb_27 e = .yes ∧ e.excepted = .no ∧
      found check_ba7d9dd75abb_27 e true = true ∧ found check_ba7d9dd75abb_27 e false = false :=
  support_iff check_ba7d9dd75abb_27 e
example : tests check_ba7d9dd75abb_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第五条（节选）　城市商业网点的规划、建设，应当坚持符合市场需求，突出发展重点，便民利民，并与城市总体布局相协调的原则。
主语或事项与履行记录
-/
def check_fbce7f0e6a3a_5 : Rule :=
  ⟨"城市商业网点的规划、建设，", .subject, "应当坚持符合市场需求，突出发展重点，便民利民，并与城市总体布局相协调的原则"⟩
theorem rule_fbce7f0e6a3a_5 (e : Evidence) :
    review check_fbce7f0e6a3a_5 e = .supports ↔ e.scope check_fbce7f0e6a3a_5.lead = .yes ∧
      e.subject check_fbce7f0e6a3a_5.lead = .yes ∧ frameMatches check_fbce7f0e6a3a_5 e = .yes ∧ e.excepted = .no ∧
      found check_fbce7f0e6a3a_5 e true = true ∧ found check_fbce7f0e6a3a_5 e false = false :=
  support_iff check_fbce7f0e6a3a_5 e
example : tests check_fbce7f0e6a3a_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第六条（节选）　城市商业网点布局，应当根据城市区域功能定位的不同，规划为市级商业中心、区级商业中心和社区商业中心。
主语或事项与履行记录
-/
def check_fbce7f0e6a3a_6 : Rule :=
  ⟨"城市商业网点布局，", .subject, "应当根据城市区域功能定位的不同，规划为市级商业中心、区级商业中心和社区商业中心"⟩
theorem rule_fbce7f0e6a3a_6 (e : Evidence) :
    review check_fbce7f0e6a3a_6 e = .supports ↔ e.scope check_fbce7f0e6a3a_6.lead = .yes ∧
      e.subject check_fbce7f0e6a3a_6.lead = .yes ∧ frameMatches check_fbce7f0e6a3a_6 e = .yes ∧ e.excepted = .no ∧
      found check_fbce7f0e6a3a_6 e true = true ∧ found check_fbce7f0e6a3a_6 e false = false :=
  support_iff check_fbce7f0e6a3a_6 e
example : tests check_fbce7f0e6a3a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二十二条（节选）　依附城市建筑物设置排放油烟管道，一般应当避开建筑物正面或者主干道一侧，保证其色彩与建筑主体色彩一致，并保持其外观整洁。
主语或事项与履行记录
-/
def check_9298c057eda6_22 : Rule :=
  ⟨"依附城市建筑物设置排放油烟管道，一般", .subject, "应当避开建筑物正面或者主干道一侧，保证其色彩与建筑主体色彩一致，并保持其外观整洁"⟩
theorem rule_9298c057eda6_22 (e : Evidence) :
    review check_9298c057eda6_22 e = .supports ↔ e.scope check_9298c057eda6_22.lead = .yes ∧
      e.subject check_9298c057eda6_22.lead = .yes ∧ frameMatches check_9298c057eda6_22 e = .yes ∧ e.excepted = .no ∧
      found check_9298c057eda6_22 e true = true ∧ found check_9298c057eda6_22 e false = false :=
  support_iff check_9298c057eda6_22 e
example : tests check_9298c057eda6_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第三十二条（节选）　户外广告设施、标识应当文字书写规范、内容健康，造型、图案美观、清晰，色彩、风格与环境协调，灯光画面亮度适宜。
主语或事项与履行记录
-/
def check_9298c057eda6_32 : Rule :=
  ⟨"户外广告设施、标识", .subject, "应当文字书写规范、内容健康，造型、图案美观、清晰，色彩、风格与环境协调，灯光画面亮度适宜"⟩
theorem rule_9298c057eda6_32 (e : Evidence) :
    review check_9298c057eda6_32 e = .supports ↔ e.scope check_9298c057eda6_32.lead = .yes ∧
      e.subject check_9298c057eda6_32.lead = .yes ∧ frameMatches check_9298c057eda6_32 e = .yes ∧ e.excepted = .no ∧
      found check_9298c057eda6_32 e true = true ∧ found check_9298c057eda6_32 e false = false :=
  support_iff check_9298c057eda6_32 e
example : tests check_9298c057eda6_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第三十三条（节选）　城市市政设施行政主管部门和市政设施管理机构征收的道路占用费和道路挖掘修复费用，应当专户储存，专项用于城市道路设施维护和修复。
主语或事项与履行记录
-/
def check_ab2ca66d99b5_33 : Rule :=
  ⟨"城市市政设施行政主管部门和市政设施管理机构征收的道路占用费和道路挖掘修复费用，", .subject, "应当专户储存，专项用于城市道路设施维护和修复"⟩
theorem rule_ab2ca66d99b5_33 (e : Evidence) :
    review check_ab2ca66d99b5_33 e = .supports ↔ e.scope check_ab2ca66d99b5_33.lead = .yes ∧
      e.subject check_ab2ca66d99b5_33.lead = .yes ∧ frameMatches check_ab2ca66d99b5_33 e = .yes ∧ e.excepted = .no ∧
      found check_ab2ca66d99b5_33 e true = true ∧ found check_ab2ca66d99b5_33 e false = false :=
  support_iff check_ab2ca66d99b5_33 e
example : tests check_ab2ca66d99b5_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第九条（节选）　城市苗圃、草圃、花圃等生产绿地的建设，应当适应城市绿化建设的需要。
主语或事项与履行记录
-/
def check_a3e1d093d421_9 : Rule :=
  ⟨"城市苗圃、草圃、花圃等生产绿地的建设，", .subject, "应当适应城市绿化建设的需要"⟩
theorem rule_a3e1d093d421_9 (e : Evidence) :
    review check_a3e1d093d421_9 e = .supports ↔ e.scope check_a3e1d093d421_9.lead = .yes ∧
      e.subject check_a3e1d093d421_9.lead = .yes ∧ frameMatches check_a3e1d093d421_9 e = .yes ∧ e.excepted = .no ∧
      found check_a3e1d093d421_9 e true = true ∧ found check_a3e1d093d421_9 e false = false :=
  support_iff check_a3e1d093d421_9 e
example : tests check_a3e1d093d421_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第十二条（节选）　市及区（市）县人民政府应当加强与境外投资促进机构的联系，建立投资促进合作关系，引导投资促进机构加强与市、区（市）县的对接，根据各区域产业定位做好项目引荐、促进、落地等服务工作。
主语或事项与履行记录
-/
def check_f976b1814a85_12 : Rule :=
  ⟨"市及区（市）县人民政府", .subject, "应当加强与境外投资促进机构的联系，建立投资促进合作关系，引导投资促进机构加强与市、区（市）县的对接，根据各区域产业定位做好项目引荐、促进、落地等服务工作"⟩
theorem rule_f976b1814a85_12 (e : Evidence) :
    review check_f976b1814a85_12 e = .supports ↔ e.scope check_f976b1814a85_12.lead = .yes ∧
      e.subject check_f976b1814a85_12.lead = .yes ∧ frameMatches check_f976b1814a85_12 e = .yes ∧ e.excepted = .no ∧
      found check_f976b1814a85_12 e true = true ∧ found check_f976b1814a85_12 e false = false :=
  support_iff check_f976b1814a85_12 e
example : tests check_f976b1814a85_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十八条（节选）　市人民政府农业、水务等主管部门及有关区（市）县人民政府应当建设和管护农业节水灌溉设施，有计划地修缮和改造漏失率高的农业节水灌溉设施，提高用水效率。
主语或事项与履行记录
-/
def check_97356cbeecd9_18 : Rule :=
  ⟨"市人民政府农业、水务等主管部门及有关区（市）县人民政府", .subject, "应当建设和管护农业节水灌溉设施，有计划地修缮和改造漏失率高的农业节水灌溉设施，提高用水效率"⟩
theorem rule_97356cbeecd9_18 (e : Evidence) :
    review check_97356cbeecd9_18 e = .supports ↔ e.scope check_97356cbeecd9_18.lead = .yes ∧
      e.subject check_97356cbeecd9_18.lead = .yes ∧ frameMatches check_97356cbeecd9_18 e = .yes ∧ e.excepted = .no ∧
      found check_97356cbeecd9_18 e true = true ∧ found check_97356cbeecd9_18 e false = false :=
  support_iff check_97356cbeecd9_18 e
example : tests check_97356cbeecd9_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第八条（节选）　志愿者应当具有与其所从事的志愿服务活动相适应的能力。
主语或事项与履行记录
-/
def check_674908747713_8 : Rule :=
  ⟨"志愿者", .subject, "应当具有与其所从事的志愿服务活动相适应的能力"⟩
theorem rule_674908747713_8 (e : Evidence) :
    review check_674908747713_8 e = .supports ↔ e.scope check_674908747713_8.lead = .yes ∧
      e.subject check_674908747713_8.lead = .yes ∧ frameMatches check_674908747713_8 e = .yes ∧ e.excepted = .no ∧
      found check_674908747713_8 e true = true ∧ found check_674908747713_8 e false = false :=
  support_iff check_674908747713_8 e
example : tests check_674908747713_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第二十五条（节选）　丧事承办人办理骨灰寄存或者安葬手续应当实名，提供本人身份证明、死者火化证明等材料。
主语或事项与履行记录
-/
def check_e2dbbb55ca39_25 : Rule :=
  ⟨"丧事承办人办理骨灰寄存或者安葬手续", .subject, "应当实名，提供本人身份证明、死者火化证明等材料"⟩
theorem rule_e2dbbb55ca39_25 (e : Evidence) :
    review check_e2dbbb55ca39_25 e = .supports ↔ e.scope check_e2dbbb55ca39_25.lead = .yes ∧
      e.subject check_e2dbbb55ca39_25.lead = .yes ∧ frameMatches check_e2dbbb55ca39_25 e = .yes ∧ e.excepted = .no ∧
      found check_e2dbbb55ca39_25 e true = true ∧ found check_e2dbbb55ca39_25 e false = false :=
  support_iff check_e2dbbb55ca39_25 e
example : tests check_e2dbbb55ca39_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第十四条（节选）　开发、利用水资源，应当首先满足城乡居民生活用水，兼顾农业、工业、生态环境等方面用水的需要。
主语或事项与履行记录
-/
def check_0e48293ea89e_14 : Rule :=
  ⟨"开发、利用水资源，", .subject, "应当首先满足城乡居民生活用水，兼顾农业、工业、生态环境等方面用水的需要"⟩
theorem rule_0e48293ea89e_14 (e : Evidence) :
    review check_0e48293ea89e_14 e = .supports ↔ e.scope check_0e48293ea89e_14.lead = .yes ∧
      e.subject check_0e48293ea89e_14.lead = .yes ∧ frameMatches check_0e48293ea89e_14 e = .yes ∧ e.excepted = .no ∧
      found check_0e48293ea89e_14 e true = true ∧ found check_0e48293ea89e_14 e false = false :=
  support_iff check_0e48293ea89e_14 e
example : tests check_0e48293ea89e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第二十七条（节选）　需要申请取水的建设项目，应当依法进行水资源论证，编制水资源论证报告书或者填写水资源论证表，报市及有关区（市）县人民政府水行政主管部门审查。
主语或事项与履行记录
-/
def check_0e48293ea89e_27 : Rule :=
  ⟨"需要申请取水的建设项目，", .subject, "应当依法进行水资源论证，编制水资源论证报告书或者填写水资源论证表，报市及有关区（市）县人民政府水行政主管部门审查"⟩
theorem rule_0e48293ea89e_27 (e : Evidence) :
    review check_0e48293ea89e_27 e = .supports ↔ e.scope check_0e48293ea89e_27.lead = .yes ∧
      e.subject check_0e48293ea89e_27.lead = .yes ∧ frameMatches check_0e48293ea89e_27 e = .yes ∧ e.excepted = .no ∧
      found check_0e48293ea89e_27 e true = true ∧ found check_0e48293ea89e_27 e false = false :=
  support_iff check_0e48293ea89e_27 e
example : tests check_0e48293ea89e_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第十九条（节选）　市及区（市）县人民政府知识产权主管部门以及发展改革、科技、工业和信息化等有关主管部门应当鼓励和支持企业、高等学校、科研院所等，将高价值专利培育融入创新创造和经营管理中，加强专利维持管理，优化海外专利布局，培育具有市场竞争力的高价值专利组合，提升产业核心竞争力。
主语或事项与履行记录
-/
def check_7c7a67370032_19 : Rule :=
  ⟨"市及区（市）县人民政府知识产权主管部门以及发展改革、科技、工业和信息化等有关主管部门", .subject, "应当鼓励和支持企业、高等学校、科研院所等，将高价值专利培育融入创新创造和经营管理中，加强专利维持管理，优化海外专利布局，培育具有市场竞争力的高价值专利组合，提升产业核心竞争力"⟩
theorem rule_7c7a67370032_19 (e : Evidence) :
    review check_7c7a67370032_19 e = .supports ↔ e.scope check_7c7a67370032_19.lead = .yes ∧
      e.subject check_7c7a67370032_19.lead = .yes ∧ frameMatches check_7c7a67370032_19 e = .yes ∧ e.excepted = .no ∧
      found check_7c7a67370032_19 e true = true ∧ found check_7c7a67370032_19 e false = false :=
  support_iff check_7c7a67370032_19 e
example : tests check_7c7a67370032_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第三十条（节选）　快递企业从业人员投递快件，应当告知收件人或者代收人当面验收。
主语或事项与履行记录
-/
def check_282d85aeb833_30 : Rule :=
  ⟨"快递企业从业人员投递快件，", .subject, "应当告知收件人或者代收人当面验收"⟩
theorem rule_282d85aeb833_30 (e : Evidence) :
    review check_282d85aeb833_30 e = .supports ↔ e.scope check_282d85aeb833_30.lead = .yes ∧
      e.subject check_282d85aeb833_30.lead = .yes ∧ frameMatches check_282d85aeb833_30 e = .yes ∧ e.excepted = .no ∧
      found check_282d85aeb833_30 e true = true ∧ found check_282d85aeb833_30 e false = false :=
  support_iff check_282d85aeb833_30 e
example : tests check_282d85aeb833_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第十七条（节选）　对被征用的港口设施在使用后应当返还被征用人。
主语或事项与履行记录
-/
def check_073d63c669fb_17 : Rule :=
  ⟨"对被征用的港口设施在使用后", .subject, "应当返还被征用人"⟩
theorem rule_073d63c669fb_17 (e : Evidence) :
    review check_073d63c669fb_17 e = .supports ↔ e.scope check_073d63c669fb_17.lead = .yes ∧
      e.subject check_073d63c669fb_17.lead = .yes ∧ frameMatches check_073d63c669fb_17 e = .yes ∧ e.excepted = .no ∧
      found check_073d63c669fb_17 e true = true ∧ found check_073d63c669fb_17 e false = false :=
  support_iff check_073d63c669fb_17 e
example : tests check_073d63c669fb_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第十二条（节选）　高新区应当推动与区内高等学校科技园的生产、教学、科研、社区服务的一体化建设。
主语或事项与履行记录
-/
def check_6a15cea3ea74_12 : Rule :=
  ⟨"高新区", .subject, "应当推动与区内高等学校科技园的生产、教学、科研、社区服务的一体化建设"⟩
theorem rule_6a15cea3ea74_12 (e : Evidence) :
    review check_6a15cea3ea74_12 e = .supports ↔ e.scope check_6a15cea3ea74_12.lead = .yes ∧
      e.subject check_6a15cea3ea74_12.lead = .yes ∧ frameMatches check_6a15cea3ea74_12 e = .yes ∧ e.excepted = .no ∧
      found check_6a15cea3ea74_12 e true = true ∧ found check_6a15cea3ea74_12 e false = false :=
  support_iff check_6a15cea3ea74_12 e
example : tests check_6a15cea3ea74_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十五条（节选）　高新区应当为区内单位和个人开展国际间经济技术交流与合作提供便利条件，鼓励企业在境外从事生产、研发、服务及投资等跨国经营活动。
主语或事项与履行记录
-/
def check_6a15cea3ea74_25 : Rule :=
  ⟨"高新区", .subject, "应当为区内单位和个人开展国际间经济技术交流与合作提供便利条件，鼓励企业在境外从事生产、研发、服务及投资等跨国经营活动"⟩
theorem rule_6a15cea3ea74_25 (e : Evidence) :
    review check_6a15cea3ea74_25 e = .supports ↔ e.scope check_6a15cea3ea74_25.lead = .yes ∧
      e.subject check_6a15cea3ea74_25.lead = .yes ∧ frameMatches check_6a15cea3ea74_25 e = .yes ∧ e.excepted = .no ∧
      found check_6a15cea3ea74_25 e true = true ∧ found check_6a15cea3ea74_25 e false = false :=
  support_iff check_6a15cea3ea74_25 e
example : tests check_6a15cea3ea74_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
