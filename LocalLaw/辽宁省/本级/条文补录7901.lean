import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五十八条（节选）　地方性法规有以下情况之一的，由省人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_98337048664b_58 : Rule :=
  ⟨"地方性法规有以下情况之一的，由省人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_98337048664b_58 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_98337048664b_58 s xs = hit check_98337048664b_58.mode ↔
      s = .yes ∧ xs.length = count check_98337048664b_58 ∧ witness check_98337048664b_58.mode ∈ xs :=
  hit_iff check_98337048664b_58 s xs
example : tests check_98337048664b_58 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第四十九条（节选）　各级机关和有关部门应当加强诚信建设，遵守下列规定：（一）保持政策的连续和稳定，依法作出的规划、行政决定等不得随意改变；（二）履行与市场主体签订的有效合同，不得以政府换届、相关责任人变化或者当地政府政策调整等为由不履行、不兑现，或者迟延履行、迟延兑现；（三）因人民政府和有关部门责任导致有效合同不能履行、承诺的合法优惠条件不能兑现，给市场主体造成损失的，应当予以赔偿；（四）因国家利益、公共利益或者其他法定事由需要改变规划、行政决定以及合同约定、承诺的合法优惠条件的，应当依照法定权限和程序进行，给市场主体造成损失的，应当予以相应补偿。
逐项履行和适用性核对
-/
def check_40647c718fb4_49 : Rule :=
  ⟨"各级机关和有关部门应当加强诚信建设，遵守下列规定：", .joint, "保持政策的连续和稳定，依法作出的规划、行政决定等不得随意改变", "履行与市场主体签订的有效合同，不得以政府换届、相关责任人变化或者当地政府政策调整等为由不履行、不兑现，或者迟延履行、迟延兑现", ["因人民政府和有关部门责任导致有效合同不能履行、承诺的合法优惠条件不能兑现，给市场主体造成损失的，应当予以赔偿",
   "因国家利益、公共利益或者其他法定事由需要改变规划、行政决定以及合同约定、承诺的合法优惠条件的，应当依照法定权限和程序进行，给市场主体造成损失的，应当予以相应补偿"]⟩
theorem rule_40647c718fb4_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_40647c718fb4_49 s xs = hit check_40647c718fb4_49.mode ↔
      s = .yes ∧ xs.length = count check_40647c718fb4_49 ∧ witness check_40647c718fb4_49.mode ∈ xs :=
  hit_iff check_40647c718fb4_49 s xs
example : tests check_40647c718fb4_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第八条（节选）　有下列情形之一的，由县人民政府收回土地承包经营权证或者林权证，承包方无正当理由拒绝交回土地承包经营权证或者林权证的，由发证机关公告作废:（一）承包方确属自愿放弃全部土地的；（二）承包的土地全部被依法征收、征用、占用的；（三）法律、行政法规规定的其他情形。
择一事由和适用性核对
-/
def check_06a8b8388e5b_8 : Rule :=
  ⟨"有下列情形之一的，由县人民政府收回土地承包经营权证或者林权证，承包方无正当理由拒绝交回土地承包经营权证或者林权证的，由发证机关公告作废:", .trigger, "承包方确属自愿放弃全部土地的", "承包的土地全部被依法征收、征用、占用的", ["法律、行政法规规定的其他情形"]⟩
theorem rule_06a8b8388e5b_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_06a8b8388e5b_8 s xs = hit check_06a8b8388e5b_8.mode ↔
      s = .yes ∧ xs.length = count check_06a8b8388e5b_8 ∧ witness check_06a8b8388e5b_8.mode ∈ xs :=
  hit_iff check_06a8b8388e5b_8 s xs
example : tests check_06a8b8388e5b_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第二十四条（节选）　开采过程中遇有下列情况之一，必须编制专门设计，并按照矿山安全规程规定履行审批手续或者报经市级以上管理矿山企业的主管部门批准：（一）有煤（岩）与瓦斯突出危险的；（二）有冲击地压的；（三）在水体下面开采的；（四）在地温异常或者有热水涌出的地区开采的；（五）在需要保护的建筑物、构筑物和铁路、重要公路下面开采的。
择一事由和适用性核对
-/
def check_8b7aaf407bf8_24 : Rule :=
  ⟨"开采过程中遇有下列情况之一，必须编制专门设计，并按照矿山安全规程规定履行审批手续或者报经市级以上管理矿山企业的主管部门批准：", .trigger, "有煤（岩）与瓦斯突出危险的", "有冲击地压的", ["在水体下面开采的",
   "在地温异常或者有热水涌出的地区开采的",
   "在需要保护的建筑物、构筑物和铁路、重要公路下面开采的"]⟩
theorem rule_8b7aaf407bf8_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8b7aaf407bf8_24 s xs = hit check_8b7aaf407bf8_24.mode ↔
      s = .yes ∧ xs.length = count check_8b7aaf407bf8_24 ∧ witness check_8b7aaf407bf8_24.mode ∈ xs :=
  hit_iff check_8b7aaf407bf8_24 s xs
example : tests check_8b7aaf407bf8_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十五条（节选）　公民应当文明旅游，遵守下列行为规范：（一）尊重旅游地历史文化传统、民族习俗、宗教信仰和礼仪禁忌；（二）尊崇英雄烈士，自觉保护红色遗址、遗迹，不从事有损纪念英雄烈士环境和氛围的活动；（三）遵守景区旅游秩序，服从管理机构工作人员的引导和管理，自觉维护旅游秩序；（四）遵行景区管理规定，不破坏、污损文物古迹、自然景观、旅游设施，不违规采摘、采挖景区植物，不违规向动物投喂食物、伤害动物；（五）其他文明旅游方面的行为规范。
逐项履行和适用性核对
-/
def check_20b8f0a91543_15 : Rule :=
  ⟨"公民应当文明旅游，遵守下列行为规范：", .joint, "尊重旅游地历史文化传统、民族习俗、宗教信仰和礼仪禁忌", "尊崇英雄烈士，自觉保护红色遗址、遗迹，不从事有损纪念英雄烈士环境和氛围的活动", ["遵守景区旅游秩序，服从管理机构工作人员的引导和管理，自觉维护旅游秩序",
   "遵行景区管理规定，不破坏、污损文物古迹、自然景观、旅游设施，不违规采摘、采挖景区植物，不违规向动物投喂食物、伤害动物",
   "其他文明旅游方面的行为规范"]⟩
theorem rule_20b8f0a91543_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_20b8f0a91543_15 s xs = hit check_20b8f0a91543_15.mode ↔
      s = .yes ∧ xs.length = count check_20b8f0a91543_15 ∧ witness check_20b8f0a91543_15.mode ∈ xs :=
  hit_iff check_20b8f0a91543_15 s xs
example : tests check_20b8f0a91543_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第二十四条（节选）　旅游者享有下列权利：（一）自主选择旅游经营者、旅游产品和服务；（二）知悉旅游经营者所提供的旅游产品和服务的真实情况；（三）要求旅游经营者按照合同约定提供质价相符的服务；（四）拒绝强制交易行为和合同约定以外的服务；（五）人格尊严、民族风俗习惯和宗教信仰受到尊重；（六）人身、财产安全遇有危险或者受到侵害时，请求救助、保护或者依法获得赔偿；（七）法律、法规规定或者合同约定的其他权利。
逐项权利行使核对
-/
def check_590508e1bd80_24 : Rule :=
  ⟨"旅游者享有下列权利：", .right, "自主选择旅游经营者、旅游产品和服务", "知悉旅游经营者所提供的旅游产品和服务的真实情况", ["要求旅游经营者按照合同约定提供质价相符的服务",
   "拒绝强制交易行为和合同约定以外的服务",
   "人格尊严、民族风俗习惯和宗教信仰受到尊重",
   "人身、财产安全遇有危险或者受到侵害时，请求救助、保护或者依法获得赔偿",
   "法律、法规规定或者合同约定的其他权利"]⟩
theorem rule_590508e1bd80_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_590508e1bd80_24 s xs = hit check_590508e1bd80_24.mode ↔
      s = .yes ∧ xs.length = count check_590508e1bd80_24 ∧ witness check_590508e1bd80_24.mode ∈ xs :=
  hit_iff check_590508e1bd80_24 s xs
example : tests check_590508e1bd80_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第二十二条（节选）　经营者向消费者提供有关商品或者服务的信息应当真实、全面、准确，不得有下列宣传行为：（一）不以真实名称和标记提供商品或者服务；（二）以虚假或者引人误解的商品说明、商品标准、实物样品等方式销售商品或者服务；（三）作虚假或者引人误解的现场说明和演示；（四）采用虚构交易、虚标成交量、虚假评论或者雇佣他人等方式进行欺骗性销售诱导；（五）以虚假的清仓价、甩卖价、最低价、优惠价或者其他欺骗性价格表示销售商品或者提供服务；（六）以虚假的有奖销售、还本销售、体验销售等方式销售商品或者提供服务；（七）谎称正品销售处理品、残次品、等外品等商品；（八）夸大或者隐瞒所提供商品或者服务的数量、质量、性能等与消费者有重大利害关系的信息误导消费者；（九）以其他虚假或者引人误解的宣传方式误导消费者。
逐项禁止与行为发生核对
-/
def check_7a9adcfda7c8_22 : Rule :=
  ⟨"经营者向消费者提供有关商品或者服务的信息应当真实、全面、准确，不得有下列宣传行为：", .ban, "不以真实名称和标记提供商品或者服务", "以虚假或者引人误解的商品说明、商品标准、实物样品等方式销售商品或者服务", ["作虚假或者引人误解的现场说明和演示",
   "采用虚构交易、虚标成交量、虚假评论或者雇佣他人等方式进行欺骗性销售诱导",
   "以虚假的清仓价、甩卖价、最低价、优惠价或者其他欺骗性价格表示销售商品或者提供服务",
   "以虚假的有奖销售、还本销售、体验销售等方式销售商品或者提供服务",
   "谎称正品销售处理品、残次品、等外品等商品",
   "夸大或者隐瞒所提供商品或者服务的数量、质量、性能等与消费者有重大利害关系的信息误导消费者",
   "以其他虚假或者引人误解的宣传方式误导消费者"]⟩
theorem rule_7a9adcfda7c8_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7a9adcfda7c8_22 s xs = hit check_7a9adcfda7c8_22.mode ↔
      s = .yes ∧ xs.length = count check_7a9adcfda7c8_22 ∧ witness check_7a9adcfda7c8_22.mode ∈ xs :=
  hit_iff check_7a9adcfda7c8_22 s xs
example : tests check_7a9adcfda7c8_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第三十八条（节选）　有关行政管理部门在依法履行保护消费者合法权益职责时，可以行使下列职权：（一）对当事人涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查；（二）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况；（三）要求涉嫌违法当事人限期提供有关证明资料；（四）查阅、复制当事人有关的合同、票据、账簿以及其他有关资料；（五）对涉嫌危害消费者人身、财产安全的有严重缺陷的商品依法予以查封或者扣押；（六）法律、法规规定的其他职权。
逐项可选行为核对
-/
def check_7a9adcfda7c8_38 : Rule :=
  ⟨"有关行政管理部门在依法履行保护消费者合法权益职责时，可以行使下列职权：", .option, "对当事人涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查", "向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况", ["要求涉嫌违法当事人限期提供有关证明资料",
   "查阅、复制当事人有关的合同、票据、账簿以及其他有关资料",
   "对涉嫌危害消费者人身、财产安全的有严重缺陷的商品依法予以查封或者扣押",
   "法律、法规规定的其他职权"]⟩
theorem rule_7a9adcfda7c8_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7a9adcfda7c8_38 s xs = hit check_7a9adcfda7c8_38.mode ↔
      s = .yes ∧ xs.length = count check_7a9adcfda7c8_38 ∧ witness check_7a9adcfda7c8_38.mode ∈ xs :=
  hit_iff check_7a9adcfda7c8_38 s xs
example : tests check_7a9adcfda7c8_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十三条（节选）　科技人员应当遵守学术规范、恪守职业道德、诚实守信，不得有下列科研失信行为：（一）抄袭、剽窃、侵占他人研究成果或者项目申请书；（二）编造研究过程，伪造、篡改研究数据、图表、结论、检测报告或者用户使用报告；（三）买卖、代写论文或者项目申请书，由第三方代投论文或者修改论文实质内容，提供虚假同行评议专家以及评议意见；（四）以提供虚假信息、故意夸大科技成果价值等弄虚作假的方式或者采取贿赂、利益交换等不正当手段获得科研活动审批，获取科技计划项目、科研经费、奖励、荣誉、职务职称等；（五）违反科技伦理规范；（六）违反发表论文、出版著作、申报专利或者奖项等研究成果署名以及论文发表规范；（七）其他科研失信行为。
逐项禁止与行为发生核对
-/
def check_7cb127f765c1_43 : Rule :=
  ⟨"科技人员应当遵守学术规范、恪守职业道德、诚实守信，不得有下列科研失信行为：", .ban, "抄袭、剽窃、侵占他人研究成果或者项目申请书", "编造研究过程，伪造、篡改研究数据、图表、结论、检测报告或者用户使用报告", ["买卖、代写论文或者项目申请书，由第三方代投论文或者修改论文实质内容，提供虚假同行评议专家以及评议意见",
   "以提供虚假信息、故意夸大科技成果价值等弄虚作假的方式或者采取贿赂、利益交换等不正当手段获得科研活动审批，获取科技计划项目、科研经费、奖励、荣誉、职务职称等",
   "违反科技伦理规范",
   "违反发表论文、出版著作、申报专利或者奖项等研究成果署名以及论文发表规范",
   "其他科研失信行为"]⟩
theorem rule_7cb127f765c1_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7cb127f765c1_43 s xs = hit check_7cb127f765c1_43.mode ↔
      s = .yes ∧ xs.length = count check_7cb127f765c1_43 ∧ witness check_7cb127f765c1_43.mode ∈ xs :=
  hit_iff check_7cb127f765c1_43 s xs
example : tests check_7cb127f765c1_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
