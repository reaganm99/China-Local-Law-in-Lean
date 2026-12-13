import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第十二条（节选）　中文标识应当真实，并符合下列要求：（一）标明产品名称、产地以及进口商或者总经销者名称、地址；（二）限期使用的产品，应当标明失效日期。
逐项履行和适用性核对
-/
def check_0dd2d8b7571c_12 : Rule :=
  ⟨"中文标识应当真实，并符合下列要求：", .joint, "标明产品名称、产地以及进口商或者总经销者名称、地址", "限期使用的产品，应当标明失效日期", []⟩
theorem rule_0dd2d8b7571c_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0dd2d8b7571c_12 s xs = hit check_0dd2d8b7571c_12.mode ↔
      s = .yes ∧ xs.length = count check_0dd2d8b7571c_12 ∧ witness check_0dd2d8b7571c_12.mode ∈ xs :=
  hit_iff check_0dd2d8b7571c_12 s xs
example : tests check_0dd2d8b7571c_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第三十条（节选）　有下列情形之一的，供电企业可中止供电：（一）遭遇不可抗力或紧急避险；（二）用电人确有窃电行为，拒不改正或拒不接受处理的；（三）非居民用电人或居民小区运行中的受电设施不符合有关安全规范和标准，经整改仍不合格的；（四）用电人的用电设备对电能质量产生干扰与妨碍，经整改仍不合格的;（五）非居民用电人在限期内不拆除私增用电容量设施或设备的；（六）用电人擅自转供电能的；（七）用电人违反安全用电规定用电，危害供用电安全，扰乱供用电秩序，拒绝检查或拒不改正的；（八）未按供用电合同约定缴纳电费，经催缴仍未缴清电费的；（九）因电力设施计划检修、临时故障检修；（十）国家规定可中止供电的其他情形。
择一事由和适用性核对
-/
def check_9b38fdc929af_30 : Rule :=
  ⟨"有下列情形之一的，供电企业可中止供电：", .trigger, "遭遇不可抗力或紧急避险", "用电人确有窃电行为，拒不改正或拒不接受处理的", ["非居民用电人或居民小区运行中的受电设施不符合有关安全规范和标准，经整改仍不合格的",
   "用电人的用电设备对电能质量产生干扰与妨碍，经整改仍不合格的",
   "非居民用电人在限期内不拆除私增用电容量设施或设备的",
   "用电人擅自转供电能的",
   "用电人违反安全用电规定用电，危害供用电安全，扰乱供用电秩序，拒绝检查或拒不改正的",
   "未按供用电合同约定缴纳电费，经催缴仍未缴清电费的",
   "因电力设施计划检修、临时故障检修",
   "国家规定可中止供电的其他情形"]⟩
theorem rule_9b38fdc929af_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9b38fdc929af_30 s xs = hit check_9b38fdc929af_30.mode ↔
      s = .yes ∧ xs.length = count check_9b38fdc929af_30 ∧ witness check_9b38fdc929af_30.mode ∈ xs :=
  hit_iff check_9b38fdc929af_30 s xs
example : tests check_9b38fdc929af_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十三条（节选）　经营者开展有奖销售，所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息应当明确，不得有下列影响兑奖的情形：（一）奖项种类、参与条件、范围和方式、开奖时间和方式、奖金金额不明确；（二）奖品价格、品名、种类、数量不明确；（三）中奖概率、兑奖时间、条件和方式、奖品交付方式、弃奖条件、主办方及其联系方式不明确；（四）除有利于消费者或者相关公众以外，有奖销售活动开始后，擅自变更奖项种类、参与条件、开奖方式、兑奖方式等信息，以及另行附加条件或者限制；（五）其他有奖销售信息不明确影响兑奖的情形。
逐项禁止与行为发生核对
-/
def check_1e0c451093a7_13 : Rule :=
  ⟨"经营者开展有奖销售，所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息应当明确，不得有下列影响兑奖的情形：", .ban, "奖项种类、参与条件、范围和方式、开奖时间和方式、奖金金额不明确", "奖品价格、品名、种类、数量不明确", ["中奖概率、兑奖时间、条件和方式、奖品交付方式、弃奖条件、主办方及其联系方式不明确",
   "除有利于消费者或者相关公众以外，有奖销售活动开始后，擅自变更奖项种类、参与条件、开奖方式、兑奖方式等信息，以及另行附加条件或者限制",
   "其他有奖销售信息不明确影响兑奖的情形"]⟩
theorem rule_1e0c451093a7_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1e0c451093a7_13 s xs = hit check_1e0c451093a7_13.mode ↔
      s = .yes ∧ xs.length = count check_1e0c451093a7_13 ∧ witness check_1e0c451093a7_13.mode ∈ xs :=
  hit_iff check_1e0c451093a7_13 s xs
example : tests check_1e0c451093a7_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第二十九条（节选）　台湾同胞投资者与其他主体发生投资纠纷，或者认为其投资权益受到侵害的，可以依法通过下列途径解决：（一）和解或者调解；（二）申请仲裁；（三）向政府有关部门投诉；（四）申请行政裁决；（五）申请行政复议；（六）向人民法院提起诉讼；（七）向人民检察院提出控告、举报或者申请法律监督；（八）法律、法规规定的其他途径。
逐项可选行为核对
-/
def check_da46986c004a_29 : Rule :=
  ⟨"台湾同胞投资者与其他主体发生投资纠纷，或者认为其投资权益受到侵害的，可以依法通过下列途径解决：", .option, "和解或者调解", "申请仲裁", ["向政府有关部门投诉",
   "申请行政裁决",
   "申请行政复议",
   "向人民法院提起诉讼",
   "向人民检察院提出控告、举报或者申请法律监督",
   "法律、法规规定的其他途径"]⟩
theorem rule_da46986c004a_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_da46986c004a_29 s xs = hit check_da46986c004a_29.mode ↔
      s = .yes ∧ xs.length = count check_da46986c004a_29 ∧ witness check_da46986c004a_29.mode ∈ xs :=
  hit_iff check_da46986c004a_29 s xs
example : tests check_da46986c004a_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十一条（节选）　经审查，认为规范性文件不存在本条例第二十四条规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_db50c4654fe3_41 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第二十四条规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, "引用的法律、法规已经修改或者废止", "条文序号错误", ["规定的事项不明确",
   "可能造成理解歧义、执行不当等问题",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_db50c4654fe3_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_db50c4654fe3_41 s xs = hit check_db50c4654fe3_41.mode ↔
      s = .yes ∧ xs.length = count check_db50c4654fe3_41 ∧ witness check_db50c4654fe3_41.mode ∈ xs :=
  hit_iff check_db50c4654fe3_41 s xs
example : tests check_db50c4654fe3_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六十二条（节选）　法规有下列情况之一的，由市人民代表大会常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规通过后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_6e1533977beb_62 : Rule :=
  ⟨"法规有下列情况之一的，由市人民代表大会常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规通过后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_6e1533977beb_62 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6e1533977beb_62 s xs = hit check_6e1533977beb_62.mode ↔
      s = .yes ∧ xs.length = count check_6e1533977beb_62 ∧ witness check_6e1533977beb_62.mode ∈ xs :=
  hit_iff check_6e1533977beb_62 s xs
example : tests check_6e1533977beb_62 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第十三条（节选）　地方金融组织开展经营活动，应当保障金融消费者权益，遵守下列规定：（一）以显著方式公示其业务范围和禁止性业务规定；（二）告知金融消费者与金融产品或者金融服务有关的费用、利率、数量、持有周期、违约金及其计算方法等涉及其重大利益的内容；（三）如实、充分提示可能影响金融消费者决策的信息、金融产品或者金融服务的性质和风险，必要时签署风险提示书；（四）依法收集、使用金融消费者信息，不得泄露、出售或者非法向他人提供金融消费者信息；（五）不得超越核准的业务范围发布金融业务广告，不得以虚假、欺诈、引人误解的方式对金融产品或者金融服务进行营销宣传；（六）不得违背金融消费者意愿捆绑搭售产品、服务或者附加其他不合理条件；（七）法律、法规规定的其他义务。
逐项履行和适用性核对
-/
def check_c676c9272f7e_13 : Rule :=
  ⟨"地方金融组织开展经营活动，应当保障金融消费者权益，遵守下列规定：", .joint, "以显著方式公示其业务范围和禁止性业务规定", "告知金融消费者与金融产品或者金融服务有关的费用、利率、数量、持有周期、违约金及其计算方法等涉及其重大利益的内容", ["如实、充分提示可能影响金融消费者决策的信息、金融产品或者金融服务的性质和风险，必要时签署风险提示书",
   "依法收集、使用金融消费者信息，不得泄露、出售或者非法向他人提供金融消费者信息",
   "不得超越核准的业务范围发布金融业务广告，不得以虚假、欺诈、引人误解的方式对金融产品或者金融服务进行营销宣传",
   "不得违背金融消费者意愿捆绑搭售产品、服务或者附加其他不合理条件",
   "法律、法规规定的其他义务"]⟩
theorem rule_c676c9272f7e_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c676c9272f7e_13 s xs = hit check_c676c9272f7e_13.mode ↔
      s = .yes ∧ xs.length = count check_c676c9272f7e_13 ∧ witness check_c676c9272f7e_13.mode ∈ xs :=
  hit_iff check_c676c9272f7e_13 s xs
example : tests check_c676c9272f7e_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第十条（节选）　房地产开发企业应当在资质证书有效期届满三十日前，通过政务服务平台向市住房城乡建设主管部门申请延续有效期，并提交下列材料：（一）房地产开发企业资质申报表；（二）专业管理、技术人员的职称证件及相关证明资料；（三）已开发经营项目的有关材料；（四）《住宅质量保证书》、《住宅使用说明书》执行情况报告，建立质量管理制度、具有质量管理部门及相应质量管理人员等质量保证体系情况说明；（五）法律、法规规定的其他材料。
逐项履行和适用性核对
-/
def check_3f74a22250d8_10 : Rule :=
  ⟨"房地产开发企业应当在资质证书有效期届满三十日前，通过政务服务平台向市住房城乡建设主管部门申请延续有效期，并提交下列材料：", .joint, "房地产开发企业资质申报表", "专业管理、技术人员的职称证件及相关证明资料", ["已开发经营项目的有关材料",
   "《住宅质量保证书》、《住宅使用说明书》执行情况报告，建立质量管理制度、具有质量管理部门及相应质量管理人员等质量保证体系情况说明",
   "法律、法规规定的其他材料"]⟩
theorem rule_3f74a22250d8_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3f74a22250d8_10 s xs = hit check_3f74a22250d8_10.mode ↔
      s = .yes ∧ xs.length = count check_3f74a22250d8_10 ∧ witness check_3f74a22250d8_10.mode ∈ xs :=
  hit_iff check_3f74a22250d8_10 s xs
example : tests check_3f74a22250d8_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第八条（节选）　申请基层法律服务工作者执业，应当向区县（自治县）司法行政部门提出申请，并提交下列材料:（一）法律服务工作者执业证申请登记表；（二）申请人的身份证明、学历证书；（三）实习单位出具的实习鉴定表；（四）市基层法律服务工作者协会出具的考试合格材料或者国家司法考试成绩证明；（五）基层法律服务所出具的同意申请人在本所执业的证明。
逐项履行和适用性核对
-/
def check_6ddbca4bca15_8 : Rule :=
  ⟨"申请基层法律服务工作者执业，应当向区县（自治县）司法行政部门提出申请，并提交下列材料:", .joint, "法律服务工作者执业证申请登记表", "申请人的身份证明、学历证书", ["实习单位出具的实习鉴定表",
   "市基层法律服务工作者协会出具的考试合格材料或者国家司法考试成绩证明",
   "基层法律服务所出具的同意申请人在本所执业的证明"]⟩
theorem rule_6ddbca4bca15_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6ddbca4bca15_8 s xs = hit check_6ddbca4bca15_8.mode ↔
      s = .yes ∧ xs.length = count check_6ddbca4bca15_8 ∧ witness check_6ddbca4bca15_8.mode ∈ xs :=
  hit_iff check_6ddbca4bca15_8 s xs
example : tests check_6ddbca4bca15_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第七条（节选）　农民专业合作社成员符合下列情形之一的，计入农民成员比例：（一）具有农村集体经济组织成员证书的；（二）具有土地承包经营权证或者林权证的；（三）具有成员所在地的农村集体经济组织或者村（居）民委员会出具的证明的。
择一事由和适用性核对
-/
def check_e7d876fb22de_7 : Rule :=
  ⟨"农民专业合作社成员符合下列情形之一的，计入农民成员比例：", .trigger, "具有农村集体经济组织成员证书的", "具有土地承包经营权证或者林权证的", ["具有成员所在地的农村集体经济组织或者村（居）民委员会出具的证明的"]⟩
theorem rule_e7d876fb22de_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e7d876fb22de_7 s xs = hit check_e7d876fb22de_7.mode ↔
      s = .yes ∧ xs.length = count check_e7d876fb22de_7 ∧ witness check_e7d876fb22de_7.mode ∈ xs :=
  hit_iff check_e7d876fb22de_7 s xs
example : tests check_e7d876fb22de_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第五十七条（节选）　有以下情形之一，属于国家机关工作人员故意违法行使职权：（一）有国家赔偿法第三条第三项、第四项和第十七条第四项、第五项规定情形的；（二）在处理案件中有贪污受贿、徇私舞弊、枉法裁判行为的；（三）其他明知自己的行为会发生违法损害后果并希望或者放任这种结果发生的。
择一事由和适用性核对
-/
def check_c9128369c006_57 : Rule :=
  ⟨"有以下情形之一，属于国家机关工作人员故意违法行使职权：", .trigger, "有国家赔偿法第三条第三项、第四项和第十七条第四项、第五项规定情形的", "在处理案件中有贪污受贿、徇私舞弊、枉法裁判行为的", ["其他明知自己的行为会发生违法损害后果并希望或者放任这种结果发生的"]⟩
theorem rule_c9128369c006_57 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c9128369c006_57 s xs = hit check_c9128369c006_57.mode ↔
      s = .yes ∧ xs.length = count check_c9128369c006_57 ∧ witness check_c9128369c006_57.mode ∈ xs :=
  hit_iff check_c9128369c006_57 s xs
example : tests check_c9128369c006_57 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第二十二条（节选）　市和区县（自治县）人民政府渔业行政主管部门及其所属的渔政渔港监督管理机构履行监督管理职责时，有权采取下列措施：（一）查阅、复制被检查单位或者个人的有关文件、凭证和资料；（二）要求被检查单位或者个人就有关问题作出说明；（三）进入被检查单位或者个人的生产经营活动场所进行检查；（四）查封、扣押渔业违禁产品、违法经营涉渔物品；（五）责令被检查单位或者个人停止违反渔业法律法规的行为。
逐项可选行为核对
-/
def check_d8770e9b5b00_22 : Rule :=
  ⟨"市和区县（自治县）人民政府渔业行政主管部门及其所属的渔政渔港监督管理机构履行监督管理职责时，有权采取下列措施：", .option, "查阅、复制被检查单位或者个人的有关文件、凭证和资料", "要求被检查单位或者个人就有关问题作出说明", ["进入被检查单位或者个人的生产经营活动场所进行检查",
   "查封、扣押渔业违禁产品、违法经营涉渔物品",
   "责令被检查单位或者个人停止违反渔业法律法规的行为"]⟩
theorem rule_d8770e9b5b00_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d8770e9b5b00_22 s xs = hit check_d8770e9b5b00_22.mode ↔
      s = .yes ∧ xs.length = count check_d8770e9b5b00_22 ∧ witness check_d8770e9b5b00_22.mode ∈ xs :=
  hit_iff check_d8770e9b5b00_22 s xs
example : tests check_d8770e9b5b00_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第十二条（节选）　国有资金占控股或者主导地位的依法必须进行招标的项目，有下列情形之一的，可以邀请招标：（一）技术复杂、有特殊要求或者受自然环境限制，只有少量潜在投标人可供选择；（二）采用公开招标方式的费用占项目合同金额的比例过大；（三）市人民政府确定的不适宜公开招标的重点项目。
择一事由和适用性核对
-/
def check_52e643524797_12 : Rule :=
  ⟨"国有资金占控股或者主导地位的依法必须进行招标的项目，有下列情形之一的，可以邀请招标：", .trigger, "技术复杂、有特殊要求或者受自然环境限制，只有少量潜在投标人可供选择", "采用公开招标方式的费用占项目合同金额的比例过大", ["市人民政府确定的不适宜公开招标的重点项目"]⟩
theorem rule_52e643524797_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_52e643524797_12 s xs = hit check_52e643524797_12.mode ↔
      s = .yes ∧ xs.length = count check_52e643524797_12 ∧ witness check_52e643524797_12.mode ∈ xs :=
  hit_iff check_52e643524797_12 s xs
example : tests check_52e643524797_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十三条（节选）　依法批准征收、征用林地，有下列情形之一的，由所在区县（自治县、市）土地管理部门会同林业主管部门审核，报县级以上人民政府批准后，收回或变更林地使用权：（一）用地单位已撤销或迁移的；（二）连续两年未使用的；（三）不按批准用途使用的；（四）擅自转让其他单位或个人使用的；（五）公路、铁路、矿场等经核准报废的；（六）法律、法规规定应收回的。
择一事由和适用性核对
-/
def check_2e959ad86fb5_23 : Rule :=
  ⟨"依法批准征收、征用林地，有下列情形之一的，由所在区县（自治县、市）土地管理部门会同林业主管部门审核，报县级以上人民政府批准后，收回或变更林地使用权：", .trigger, "用地单位已撤销或迁移的", "连续两年未使用的", ["不按批准用途使用的",
   "擅自转让其他单位或个人使用的",
   "公路、铁路、矿场等经核准报废的",
   "法律、法规规定应收回的"]⟩
theorem rule_2e959ad86fb5_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2e959ad86fb5_23 s xs = hit check_2e959ad86fb5_23.mode ↔
      s = .yes ∧ xs.length = count check_2e959ad86fb5_23 ∧ witness check_2e959ad86fb5_23.mode ∈ xs :=
  hit_iff check_2e959ad86fb5_23 s xs
example : tests check_2e959ad86fb5_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十六条（节选）　其他行政区域发生森林火灾，有下列情形之一的，所在区县（自治县）人民政府森林防火指挥机构应当立即报告市人民政府森林防火指挥机构：（一）重大、特别重大森林火灾；（二）威胁居民区、重要设施的森林火灾；（三）造成一人以上死亡或者三人以上重伤的森林火灾；（四）发生在原始林区、自然保护区、森林公园、风景名胜区等重点林区的森林火灾；（五）发生四小时后尚未扑灭明火的森林火灾；（六）区县（自治县）行政区域交界地的森林火灾；（七）需要市人民政府支援扑救的森林火灾。
择一事由和适用性核对
-/
def check_d4537728a74d_36 : Rule :=
  ⟨"其他行政区域发生森林火灾，有下列情形之一的，所在区县（自治县）人民政府森林防火指挥机构应当立即报告市人民政府森林防火指挥机构：", .trigger, "重大、特别重大森林火灾", "威胁居民区、重要设施的森林火灾", ["造成一人以上死亡或者三人以上重伤的森林火灾",
   "发生在原始林区、自然保护区、森林公园、风景名胜区等重点林区的森林火灾",
   "发生四小时后尚未扑灭明火的森林火灾",
   "区县（自治县）行政区域交界地的森林火灾",
   "需要市人民政府支援扑救的森林火灾"]⟩
theorem rule_d4537728a74d_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d4537728a74d_36 s xs = hit check_d4537728a74d_36.mode ↔
      s = .yes ∧ xs.length = count check_d4537728a74d_36 ∧ witness check_d4537728a74d_36.mode ∈ xs :=
  hit_iff check_d4537728a74d_36 s xs
example : tests check_d4537728a74d_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第三十五条（节选）　消费者和经营者发生消费者权益争议的，可以通过下列途径解决：（一）协商和解；（二）请求消费者协会调解；（三）向有关行政管理部门申诉；（四）达成仲裁协议的，提请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_04601ef9c3f2_35 : Rule :=
  ⟨"消费者和经营者发生消费者权益争议的，可以通过下列途径解决：", .option, "协商和解", "请求消费者协会调解", ["向有关行政管理部门申诉",
   "达成仲裁协议的，提请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_04601ef9c3f2_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_04601ef9c3f2_35 s xs = hit check_04601ef9c3f2_35.mode ↔
      s = .yes ∧ xs.length = count check_04601ef9c3f2_35 ∧ witness check_04601ef9c3f2_35.mode ∈ xs :=
  hit_iff check_04601ef9c3f2_35 s xs
example : tests check_04601ef9c3f2_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十六条（节选）　发现下列情形之一的，航道机构应当依法及时发布航道通告：（一）航道实际尺度达不到航道维护尺度的；（二）航道养护影响船舶正常通行的；（三）与航道有关工程施工影响通航安全的；（四）通航建筑物不能正常运行的；（五）其他影响通航安全的情形。
择一事由和适用性核对
-/
def check_01b1d183b832_16 : Rule :=
  ⟨"发现下列情形之一的，航道机构应当依法及时发布航道通告：", .trigger, "航道实际尺度达不到航道维护尺度的", "航道养护影响船舶正常通行的", ["与航道有关工程施工影响通航安全的",
   "通航建筑物不能正常运行的",
   "其他影响通航安全的情形"]⟩
theorem rule_01b1d183b832_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_01b1d183b832_16 s xs = hit check_01b1d183b832_16.mode ↔
      s = .yes ∧ xs.length = count check_01b1d183b832_16 ∧ witness check_01b1d183b832_16.mode ∈ xs :=
  hit_iff check_01b1d183b832_16 s xs
example : tests check_01b1d183b832_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第十九条（节选）　蚕种冷库应具备以下条件：（一）有相应的蚕种冷藏库房及仪器设备；（二）有相应的蚕种生产、冷藏、浸酸、保种技术的专业人员；（三）有健全的蚕种冷藏、浸酸、保种质量保证体系。
逐项履行和适用性核对
-/
def check_bc4b0a915e8e_19 : Rule :=
  ⟨"蚕种冷库应具备以下条件：", .joint, "有相应的蚕种冷藏库房及仪器设备", "有相应的蚕种生产、冷藏、浸酸、保种技术的专业人员", ["有健全的蚕种冷藏、浸酸、保种质量保证体系"]⟩
theorem rule_bc4b0a915e8e_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bc4b0a915e8e_19 s xs = hit check_bc4b0a915e8e_19.mode ↔
      s = .yes ∧ xs.length = count check_bc4b0a915e8e_19 ∧ witness check_bc4b0a915e8e_19.mode ∈ xs :=
  hit_iff check_bc4b0a915e8e_19 s xs
example : tests check_bc4b0a915e8e_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二十六条（节选）　普通蚕种供应单位应具备下列条件：（一）具有独立的法人资格；（二）有相应的蚕桑、蚕种技术的专业人员和合格的质量管理人员；（三）有相应的催青设备。
逐项履行和适用性核对
-/
def check_bc4b0a915e8e_26 : Rule :=
  ⟨"普通蚕种供应单位应具备下列条件：", .joint, "具有独立的法人资格", "有相应的蚕桑、蚕种技术的专业人员和合格的质量管理人员", ["有相应的催青设备"]⟩
theorem rule_bc4b0a915e8e_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bc4b0a915e8e_26 s xs = hit check_bc4b0a915e8e_26.mode ↔
      s = .yes ∧ xs.length = count check_bc4b0a915e8e_26 ∧ witness check_bc4b0a915e8e_26.mode ∈ xs :=
  hit_iff check_bc4b0a915e8e_26 s xs
example : tests check_bc4b0a915e8e_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第十一条（节选）　设定行政事业性收费的书面申请应包含以下内容：（一）拟收费项目名称、标准、用途、对象、范围；（二）法律法规或政策依据、收费目的、理由及可行性；（三）预计年度收取金额、收取方式、收费时限和实施收费单位。
逐项履行和适用性核对
-/
def check_c7cd60342733_11 : Rule :=
  ⟨"设定行政事业性收费的书面申请应包含以下内容：", .joint, "拟收费项目名称、标准、用途、对象、范围", "法律法规或政策依据、收费目的、理由及可行性", ["预计年度收取金额、收取方式、收费时限和实施收费单位"]⟩
theorem rule_c7cd60342733_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c7cd60342733_11 s xs = hit check_c7cd60342733_11.mode ↔
      s = .yes ∧ xs.length = count check_c7cd60342733_11 ∧ witness check_c7cd60342733_11.mode ∈ xs :=
  hit_iff check_c7cd60342733_11 s xs
example : tests check_c7cd60342733_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十一条（节选）　向社会提供公证数据的技术机构必须经省级以上质量技术监督行政管理部门计量认证合格，并遵守下列规定：（一）新增测试、测量项目，必须按规定申请单项计量认证，取得单项计量认证合格证书；（二）向社会提供公证数据时所使用的检测仪器、仪表及装置经计量检定、测试合格；（三）不得对未经计量测试、测量的项目出具有关数据；（四）不得伪造、篡改计量测试、测量结论和数据；（五）在计量考核、认证有效期内，必须符合原考核、认证条件，有效期满前六个月，应当按规定申请复查。
逐项履行和适用性核对
-/
def check_450c84cac489_21 : Rule :=
  ⟨"向社会提供公证数据的技术机构必须经省级以上质量技术监督行政管理部门计量认证合格，并遵守下列规定：", .joint, "新增测试、测量项目，必须按规定申请单项计量认证，取得单项计量认证合格证书", "向社会提供公证数据时所使用的检测仪器、仪表及装置经计量检定、测试合格", ["不得对未经计量测试、测量的项目出具有关数据",
   "不得伪造、篡改计量测试、测量结论和数据",
   "在计量考核、认证有效期内，必须符合原考核、认证条件，有效期满前六个月，应当按规定申请复查"]⟩
theorem rule_450c84cac489_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_450c84cac489_21 s xs = hit check_450c84cac489_21.mode ↔
      s = .yes ∧ xs.length = count check_450c84cac489_21 ∧ witness check_450c84cac489_21.mode ∈ xs :=
  hit_iff check_450c84cac489_21 s xs
example : tests check_450c84cac489_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第四十九条（节选）　营运载客车辆应当在规定的停靠站（港）内停车上下乘客，并遵守下列规定：（一）依次进出站；（二）停车时，车身右侧距路缘不得超过三十厘米；（三）不得在停靠站（港）内待客、滞留；（四）不得使用扩音装置揽客。
逐项履行和适用性核对
-/
def check_01e10a361e8c_49 : Rule :=
  ⟨"营运载客车辆应当在规定的停靠站（港）内停车上下乘客，并遵守下列规定：", .joint, "依次进出站", "停车时，车身右侧距路缘不得超过三十厘米", ["不得在停靠站（港）内待客、滞留",
   "不得使用扩音装置揽客"]⟩
theorem rule_01e10a361e8c_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_01e10a361e8c_49 s xs = hit check_01e10a361e8c_49.mode ↔
      s = .yes ∧ xs.length = count check_01e10a361e8c_49 ∧ witness check_01e10a361e8c_49.mode ∈ xs :=
  hit_iff check_01e10a361e8c_49 s xs
example : tests check_01e10a361e8c_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
