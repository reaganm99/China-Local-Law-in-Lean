import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第二十五条（节选）　任何单位和个人不得实施下列假冒专利的行为：（一）在未被授予专利权的产品或者其包装上标注专利标识，专利权被宣告无效或者终止后继续在产品或者其包装上标注专利标识，或者未经许可在产品或者产品包装上标注他人的专利号；（二）销售第一项所述产品；（三）在产品说明书等材料中将未被授予专利权的技术或者设计称为专利技术或者专利设计，将专利申请称为专利，或者未经许可使用他人的专利号，使公众将所涉及的技术或者设计误认为是专利技术或者专利设计；（四）伪造或者变造专利证书、专利文件或者专利申请文件；（五）其他使公众混淆，将未被授予专利权的技术或者设计误认为是专利技术或者专利设计的行为。
逐项禁止与行为发生核对
-/
def check_7c9c807c1a6a_25 : Rule :=
  ⟨"任何单位和个人不得实施下列假冒专利的行为：", .ban, "在未被授予专利权的产品或者其包装上标注专利标识，专利权被宣告无效或者终止后继续在产品或者其包装上标注专利标识，或者未经许可在产品或者产品包装上标注他人的专利号", "销售第一项所述产品", ["在产品说明书等材料中将未被授予专利权的技术或者设计称为专利技术或者专利设计，将专利申请称为专利，或者未经许可使用他人的专利号，使公众将所涉及的技术或者设计误认为是专利技术或者专利设计",
   "伪造或者变造专利证书、专利文件或者专利申请文件",
   "其他使公众混淆，将未被授予专利权的技术或者设计误认为是专利技术或者专利设计的行为"]⟩
theorem rule_7c9c807c1a6a_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7c9c807c1a6a_25 s xs = hit check_7c9c807c1a6a_25.mode ↔
      s = .yes ∧ xs.length = count check_7c9c807c1a6a_25 ∧ witness check_7c9c807c1a6a_25.mode ∈ xs :=
  hit_iff check_7c9c807c1a6a_25 s xs
example : tests check_7c9c807c1a6a_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文节选
第三条（节选）　编制中原科技城总体规划应当依据省、郑州市国土空间总体规划，并遵循下列要求：（一）以创建综合性国家科学中心、建设区域性科技创新中心为目标，打造全省科技创新策源地、创新发展综合改革示范区等；（二）统筹布局新兴产业集群、未来产业集群、科研院所集群、科教双创集群等科技创新集群，构建政产学研金服用的全过程创新生态链；（三）优化用地结构，保障科研用地最大化，配套用地最小化，规划科技研发、科研企业、科研教育、科技金融、科研服务、新型工业用地等科研产业用地不得低于建设用地的百分之五十，并为中原科技城未来发展预留充足科研用地。
逐项履行和适用性核对
-/
def check_118ab34e5335_3 : Rule :=
  ⟨"编制中原科技城总体规划应当依据省、郑州市国土空间总体规划，并遵循下列要求：", .joint, "以创建综合性国家科学中心、建设区域性科技创新中心为目标，打造全省科技创新策源地、创新发展综合改革示范区等", "统筹布局新兴产业集群、未来产业集群、科研院所集群、科教双创集群等科技创新集群，构建政产学研金服用的全过程创新生态链", ["优化用地结构，保障科研用地最大化，配套用地最小化，规划科技研发、科研企业、科研教育、科技金融、科研服务、新型工业用地等科研产业用地不得低于建设用地的百分之五十，并为中原科技城未来发展预留充足科研用地"]⟩
theorem rule_118ab34e5335_3 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_118ab34e5335_3 s xs = hit check_118ab34e5335_3.mode ↔
      s = .yes ∧ xs.length = count check_118ab34e5335_3 ∧ witness check_118ab34e5335_3.mode ∈ xs :=
  hit_iff check_118ab34e5335_3 s xs
example : tests check_118ab34e5335_3 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第二十七条（节选）　职工有下列情形之一的，可以提取职工住房公积金账户内的存储余额：（一）购买、建造、翻建或者大修自住住房的；（二）退休的；（三）完全丧失劳动能力，并与单位终止劳动关系的；（四）与所在单位终止劳动关系后，未重新就业满五年的；（五）出境定居的；（六）户口迁出本省行政区域的；（七）偿还购房贷款本息的；（八）房租超出家庭工资收入规定比例的；（九）住房公积金管理委员会规定的其他情形。
择一事由和适用性核对
-/
def check_df76a975640b_27 : Rule :=
  ⟨"职工有下列情形之一的，可以提取职工住房公积金账户内的存储余额：", .trigger, "购买、建造、翻建或者大修自住住房的", "退休的", ["完全丧失劳动能力，并与单位终止劳动关系的",
   "与所在单位终止劳动关系后，未重新就业满五年的",
   "出境定居的",
   "户口迁出本省行政区域的",
   "偿还购房贷款本息的",
   "房租超出家庭工资收入规定比例的",
   "住房公积金管理委员会规定的其他情形"]⟩
theorem rule_df76a975640b_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_df76a975640b_27 s xs = hit check_df76a975640b_27.mode ↔
      s = .yes ∧ xs.length = count check_df76a975640b_27 ∧ witness check_df76a975640b_27.mode ∈ xs :=
  hit_iff check_df76a975640b_27 s xs
example : tests check_df76a975640b_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十三条（节选）　成员符合下列情形之一，计入农民成员比例：（一）户籍在乡村的；（二）具有农村土地承包经营权证或者林权证的；（三）具有农村集体经济组织成员证明的；（四）国有农场、林场、牧场、渔场等单位中实行承包租赁经营、从事农业生产经营或者服务的职工。
择一事由和适用性核对
-/
def check_7d6005b5c16f_13 : Rule :=
  ⟨"成员符合下列情形之一，计入农民成员比例：", .trigger, "户籍在乡村的", "具有农村土地承包经营权证或者林权证的", ["具有农村集体经济组织成员证明的",
   "国有农场、林场、牧场、渔场等单位中实行承包租赁经营、从事农业生产经营或者服务的职工"]⟩
theorem rule_7d6005b5c16f_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7d6005b5c16f_13 s xs = hit check_7d6005b5c16f_13.mode ↔
      s = .yes ∧ xs.length = count check_7d6005b5c16f_13 ∧ witness check_7d6005b5c16f_13.mode ∈ xs :=
  hit_iff check_7d6005b5c16f_13 s xs
example : tests check_7d6005b5c16f_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七十九条（节选）　省人民代表大会及其常务委员会制定的地方性法规有下列情况之一的，由省人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_8f72b9c1c125_79 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规有下列情况之一的，由省人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_8f72b9c1c125_79 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8f72b9c1c125_79 s xs = hit check_8f72b9c1c125_79.mode ↔
      s = .yes ∧ xs.length = count check_8f72b9c1c125_79 ∧ witness check_8f72b9c1c125_79.mode ∈ xs :=
  hit_iff check_8f72b9c1c125_79 s xs
example : tests check_8f72b9c1c125_79 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十九条（节选）　集体所有制乡镇企业发生下列情形之一时，应按规定组织清查资产、清理债权债务，进行资产评估、产权界定后，报县级乡镇企业行政管理部门备案：（一）改制为股份制、股份合作制的；（二）对外实行承包、租赁的；（三）以出让股份或其他形式转让乡镇企业集体资产的；（四）与其他单位或个人合资、合作经营、联营的。
择一事由和适用性核对
-/
def check_40d2b33f9872_29 : Rule :=
  ⟨"集体所有制乡镇企业发生下列情形之一时，应按规定组织清查资产、清理债权债务，进行资产评估、产权界定后，报县级乡镇企业行政管理部门备案：", .trigger, "改制为股份制、股份合作制的", "对外实行承包、租赁的", ["以出让股份或其他形式转让乡镇企业集体资产的",
   "与其他单位或个人合资、合作经营、联营的"]⟩
theorem rule_40d2b33f9872_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_40d2b33f9872_29 s xs = hit check_40d2b33f9872_29.mode ↔
      s = .yes ∧ xs.length = count check_40d2b33f9872_29 ∧ witness check_40d2b33f9872_29.mode ∈ xs :=
  hit_iff check_40d2b33f9872_29 s xs
example : tests check_40d2b33f9872_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十三条（节选）　依法必须进行招标的项目，有下列情形之一的，应当公开招标：（一）政府重点建设项目；（二）全部使用国有资金投资的项目；（三）国有资金投资占控股或者主导地位的项目；（四）法律、法规、规章规定的其他应当公开招标的项目。
择一事由和适用性核对
-/
def check_25a91bd07b24_13 : Rule :=
  ⟨"依法必须进行招标的项目，有下列情形之一的，应当公开招标：", .trigger, "政府重点建设项目", "全部使用国有资金投资的项目", ["国有资金投资占控股或者主导地位的项目",
   "法律、法规、规章规定的其他应当公开招标的项目"]⟩
theorem rule_25a91bd07b24_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_25a91bd07b24_13 s xs = hit check_25a91bd07b24_13.mode ↔
      s = .yes ∧ xs.length = count check_25a91bd07b24_13 ∧ witness check_25a91bd07b24_13.mode ∈ xs :=
  hit_iff check_25a91bd07b24_13 s xs
example : tests check_25a91bd07b24_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第十条（节选）　公民、法人和其他组织申请成立技术贸易机构，应具备下列条件：（一）有机构的名称、组织和章程；（二）有明确的技术贸易经营方向和范围；（三）有必备的工作条件和固定场所；（四）有相应的专业技术人员和管理人员；（五）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_d08c58887238_10 : Rule :=
  ⟨"公民、法人和其他组织申请成立技术贸易机构，应具备下列条件：", .joint, "有机构的名称、组织和章程", "有明确的技术贸易经营方向和范围", ["有必备的工作条件和固定场所",
   "有相应的专业技术人员和管理人员",
   "法律、法规规定的其他条件"]⟩
theorem rule_d08c58887238_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d08c58887238_10 s xs = hit check_d08c58887238_10.mode ↔
      s = .yes ∧ xs.length = count check_d08c58887238_10 ∧ witness check_d08c58887238_10.mode ∈ xs :=
  hit_iff check_d08c58887238_10 s xs
example : tests check_d08c58887238_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十八条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统，尊重英雄烈士和历史文化名人；（二）遵守中国公民出国（境）旅游文明行为指南，自觉维护国家形象；（三）爱护文物古迹、风景名胜、旅游设施；（四）服从景区、景点工作人员引导和管理；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_ac54bbdeaf28_18 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地风俗习惯、文化传统，尊重英雄烈士和历史文化名人", "遵守中国公民出国（境）旅游文明行为指南，自觉维护国家形象", ["爱护文物古迹、风景名胜、旅游设施",
   "服从景区、景点工作人员引导和管理",
   "法律、法规的其他规定"]⟩
theorem rule_ac54bbdeaf28_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ac54bbdeaf28_18 s xs = hit check_ac54bbdeaf28_18.mode ↔
      s = .yes ∧ xs.length = count check_ac54bbdeaf28_18 ∧ witness check_ac54bbdeaf28_18.mode ∈ xs :=
  hit_iff check_ac54bbdeaf28_18 s xs
example : tests check_ac54bbdeaf28_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十七条（节选）　商品房经营者不得有下列行为：（一）故意隐瞒未取得商品房预售许可证的事实或者提供虚假的商品房预售许可证订立商品房买卖合同的；（二）故意隐瞒所售房屋已经抵押、出卖或者为拆迁补偿安置房屋的事实订立商品房买卖合同的；（三）订立商品房买卖合同后又将该房屋抵押或者出卖的；（四）将未经竣工验收或者验收不合格的商品房交付使用的；（五）违反合同约定，迟延交付，经催告后在三个月的合理期限内仍未交付的；（六）交付房屋的主体结构质量经核验确属不合格或者因其他质量问题严重影响正常居住使用的；（七）交付房屋的实际面积误差比绝对值超过百分之三的；（八）由于经营者的原因导致未在合同约定期限内办理房屋所有权证的；（九）擅自变更规划、设计，导致容积率、商品房质量、面积、结构、朝向、楼层等与合同约定不符的；（十）商品房外部环境以及其他配套设施与经营者的承诺不相符的。
逐项禁止与行为发生核对
-/
def check_c45a9b0f604d_17 : Rule :=
  ⟨"商品房经营者不得有下列行为：", .ban, "故意隐瞒未取得商品房预售许可证的事实或者提供虚假的商品房预售许可证订立商品房买卖合同的", "故意隐瞒所售房屋已经抵押、出卖或者为拆迁补偿安置房屋的事实订立商品房买卖合同的", ["订立商品房买卖合同后又将该房屋抵押或者出卖的",
   "将未经竣工验收或者验收不合格的商品房交付使用的",
   "违反合同约定，迟延交付，经催告后在三个月的合理期限内仍未交付的",
   "交付房屋的主体结构质量经核验确属不合格或者因其他质量问题严重影响正常居住使用的",
   "交付房屋的实际面积误差比绝对值超过百分之三的",
   "由于经营者的原因导致未在合同约定期限内办理房屋所有权证的",
   "擅自变更规划、设计，导致容积率、商品房质量、面积、结构、朝向、楼层等与合同约定不符的",
   "商品房外部环境以及其他配套设施与经营者的承诺不相符的"]⟩
theorem rule_c45a9b0f604d_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c45a9b0f604d_17 s xs = hit check_c45a9b0f604d_17.mode ↔
      s = .yes ∧ xs.length = count check_c45a9b0f604d_17 ∧ witness check_c45a9b0f604d_17.mode ∈ xs :=
  hit_iff check_c45a9b0f604d_17 s xs
example : tests check_c45a9b0f604d_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十五条（节选）　禁止下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；（二）擅自填埋自然湿地，擅自采砂、采矿、取土；（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物；（四）过度放牧或者滥采滥捕野生动植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为；（五）其他破坏湿地及其生态功能的行为。
逐项禁止与行为发生核对
-/
def check_759913f3cad4_25 : Rule :=
  ⟨"禁止下列破坏湿地及其生态功能的行为：", .ban, "开（围）垦、排干自然湿地，永久性截断自然湿地水源", "擅自填埋自然湿地，擅自采砂、采矿、取土", ["排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物",
   "过度放牧或者滥采滥捕野生动植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为",
   "其他破坏湿地及其生态功能的行为"]⟩
theorem rule_759913f3cad4_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_759913f3cad4_25 s xs = hit check_759913f3cad4_25.mode ↔
      s = .yes ∧ xs.length = count check_759913f3cad4_25 ∧ witness check_759913f3cad4_25.mode ∈ xs :=
  hit_iff check_759913f3cad4_25 s xs
example : tests check_759913f3cad4_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
