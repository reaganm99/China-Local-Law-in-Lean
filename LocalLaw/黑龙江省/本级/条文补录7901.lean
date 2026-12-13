import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第十六条（节选）　有下列情形之一的专利纠纷，当事人可以请求专利管理部门进行调解：（一）侵权赔偿数额纠纷；（二）专利申请权和专利权归属纠纷；（三）发明人、设计人资格纠纷；（四）职务发明的发明人、设计人的奖励和报酬纠纷；（五）在发明专利申请公布后专利权授予前使用发明而未支付适当费用的纠纷。
择一事由和适用性核对
-/
def check_5798946539f6_16 : Rule :=
  ⟨"有下列情形之一的专利纠纷，当事人可以请求专利管理部门进行调解：", .trigger, "侵权赔偿数额纠纷", "专利申请权和专利权归属纠纷", ["发明人、设计人资格纠纷",
   "职务发明的发明人、设计人的奖励和报酬纠纷",
   "在发明专利申请公布后专利权授予前使用发明而未支付适当费用的纠纷"]⟩
theorem rule_5798946539f6_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5798946539f6_16 s xs = hit check_5798946539f6_16.mode ↔
      s = .yes ∧ xs.length = count check_5798946539f6_16 ∧ witness check_5798946539f6_16.mode ∈ xs :=
  hit_iff check_5798946539f6_16 s xs
example : tests check_5798946539f6_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第十六条（节选）　成员大会行使下列职权:（一）制定和修改章程；（二）确认本集体经济组织成员；（三）讨论、决定本集体经济组织的合并、分立、解散；（四）选举、罢免理事、监事、理事长、监事长;（五）审查集体资产产权变更、集体资产租赁、资源发包、固定资产报废、资产盘亏和坏账损失处理等方案；（六）讨论、决定年度生产经营计划和基本建设投资计划；（七）讨论、决定较大数额资金使用、项目投资、举债和使用集体资产为本集体经济组织提供担保；（八）审查土地征收补偿费分配、财务预（决）算、收益分配方案；（九）决定章程规定的其他事项。
逐项权利行使核对
-/
def check_dfdb2f762c2a_16 : Rule :=
  ⟨"成员大会行使下列职权:", .right, "制定和修改章程", "确认本集体经济组织成员", ["讨论、决定本集体经济组织的合并、分立、解散",
   "选举、罢免理事、监事、理事长、监事长",
   "审查集体资产产权变更、集体资产租赁、资源发包、固定资产报废、资产盘亏和坏账损失处理等方案",
   "讨论、决定年度生产经营计划和基本建设投资计划",
   "讨论、决定较大数额资金使用、项目投资、举债和使用集体资产为本集体经济组织提供担保",
   "审查土地征收补偿费分配、财务预（决）算、收益分配方案",
   "决定章程规定的其他事项"]⟩
theorem rule_dfdb2f762c2a_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_dfdb2f762c2a_16 s xs = hit check_dfdb2f762c2a_16.mode ↔
      s = .yes ∧ xs.length = count check_dfdb2f762c2a_16 ∧ witness check_dfdb2f762c2a_16.mode ∈ xs :=
  hit_iff check_dfdb2f762c2a_16 s xs
example : tests check_dfdb2f762c2a_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第九条（节选）　有下列情形之一的属于牟取暴利：（一）某一商品或者服务的价格超过同一地区、同一期间、同一档次、同种商品或者服务的市场平均价格的合理幅度；（二）某一商品或者服务的差价率超过同一地区、同一期间、同一档次、同种商品或者服务的平均差价率的合理幅度。
择一事由和适用性核对
-/
def check_5381e953ac77_9 : Rule :=
  ⟨"有下列情形之一的属于牟取暴利：", .trigger, "某一商品或者服务的价格超过同一地区、同一期间、同一档次、同种商品或者服务的市场平均价格的合理幅度", "某一商品或者服务的差价率超过同一地区、同一期间、同一档次、同种商品或者服务的平均差价率的合理幅度", []⟩
theorem rule_5381e953ac77_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5381e953ac77_9 s xs = hit check_5381e953ac77_9.mode ↔
      s = .yes ∧ xs.length = count check_5381e953ac77_9 ∧ witness check_5381e953ac77_9.mode ∈ xs :=
  hit_iff check_5381e953ac77_9 s xs
example : tests check_5381e953ac77_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第十条（节选）　建成五十年以上，并符合下列条件之一，未核定公布为文物保护单位，也未认定为不可移动文物的建（构）筑物，可以认定为历史建筑：（一）建筑样式、结构、材料、施工工艺和工程技术具有建筑艺术特色或者科学研究价值的；（二）反映地方历史文化、民俗传统，具有时代特征、地域特色的；（三）在产业发展史上具有代表性或者典型性的；（四）与重大历史事件或者著名人物有关的；（五）具有其他历史、科学、艺术、社会价值，或者纪念、教育意义的。
择一事由和适用性核对
-/
def check_6a7768162515_10 : Rule :=
  ⟨"建成五十年以上，并符合下列条件之一，未核定公布为文物保护单位，也未认定为不可移动文物的建（构）筑物，可以认定为历史建筑：", .trigger, "建筑样式、结构、材料、施工工艺和工程技术具有建筑艺术特色或者科学研究价值的", "反映地方历史文化、民俗传统，具有时代特征、地域特色的", ["在产业发展史上具有代表性或者典型性的",
   "与重大历史事件或者著名人物有关的",
   "具有其他历史、科学、艺术、社会价值，或者纪念、教育意义的"]⟩
theorem rule_6a7768162515_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6a7768162515_10 s xs = hit check_6a7768162515_10.mode ↔
      s = .yes ∧ xs.length = count check_6a7768162515_10 ∧ witness check_6a7768162515_10.mode ∈ xs :=
  hit_iff check_6a7768162515_10 s xs
example : tests check_6a7768162515_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第十一条（节选）　督学实施教育督导，有下列情形之一的，应当主动回避：（一）近亲属在被督导单位担任主要负责人，或者就业、就读的；（二）属于被督导单位工作人员，或者从被督导单位离职不满三年的；（三）与被督导单位或者督导事项有利害关系，可能影响客观公正实施教育督导的其他情形。
择一事由和适用性核对
-/
def check_48947e66ee34_11 : Rule :=
  ⟨"督学实施教育督导，有下列情形之一的，应当主动回避：", .trigger, "近亲属在被督导单位担任主要负责人，或者就业、就读的", "属于被督导单位工作人员，或者从被督导单位离职不满三年的", ["与被督导单位或者督导事项有利害关系，可能影响客观公正实施教育督导的其他情形"]⟩
theorem rule_48947e66ee34_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_48947e66ee34_11 s xs = hit check_48947e66ee34_11.mode ↔
      s = .yes ∧ xs.length = count check_48947e66ee34_11 ∧ witness check_48947e66ee34_11.mode ∈ xs :=
  hit_iff check_48947e66ee34_11 s xs
example : tests check_48947e66ee34_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二十八条（节选）　经营者不得有下列故意拖延或者无理拒绝的行为：（一）自国家规定、当事人约定期满之日起超过十五日，无正当理由拒不履行修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失等义务；（二）经有关行政部门依法认定为不合格商品，自消费者提出退货要求之日起超过十五日不办理退货手续；（三）对于适用国家规定的无理由退货的商品，自收到消费者退货要求之日起超过十五日不办理退货手续，或者自收到退回商品之日起超过十五日无正当理由不返还消费者支付的商品价款。
逐项禁止与行为发生核对
-/
def check_5f56872ff003_28 : Rule :=
  ⟨"经营者不得有下列故意拖延或者无理拒绝的行为：", .ban, "自国家规定、当事人约定期满之日起超过十五日，无正当理由拒不履行修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失等义务", "经有关行政部门依法认定为不合格商品，自消费者提出退货要求之日起超过十五日不办理退货手续", ["对于适用国家规定的无理由退货的商品，自收到消费者退货要求之日起超过十五日不办理退货手续，或者自收到退回商品之日起超过十五日无正当理由不返还消费者支付的商品价款"]⟩
theorem rule_5f56872ff003_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5f56872ff003_28 s xs = hit check_5f56872ff003_28.mode ↔
      s = .yes ∧ xs.length = count check_5f56872ff003_28 ∧ witness check_5f56872ff003_28.mode ∈ xs :=
  hit_iff check_5f56872ff003_28 s xs
example : tests check_5f56872ff003_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第二十二条（节选）　居民住宅小区电梯使用单位除执行本条例的其他规定之外，还应当遵守下列规定：（一）在居民住宅小区内及时公示电梯最近一次维护保养信息，包括维护保养单位、联系电话、人员、内容、时间等；（二）涉及停电的，在电梯轿厢的显著位置张贴停电以及恢复供电的具体时间；（三）及时处理电梯安全投诉，并做出记录;（四）物业服务费中的电梯费用应当单独立账，并每年公布一次电梯相关费用的收支情况。
逐项履行和适用性核对
-/
def check_d706d33accc0_22 : Rule :=
  ⟨"居民住宅小区电梯使用单位除执行本条例的其他规定之外，还应当遵守下列规定：", .joint, "在居民住宅小区内及时公示电梯最近一次维护保养信息，包括维护保养单位、联系电话、人员、内容、时间等", "涉及停电的，在电梯轿厢的显著位置张贴停电以及恢复供电的具体时间", ["及时处理电梯安全投诉，并做出记录",
   "物业服务费中的电梯费用应当单独立账，并每年公布一次电梯相关费用的收支情况"]⟩
theorem rule_d706d33accc0_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d706d33accc0_22 s xs = hit check_d706d33accc0_22.mode ↔
      s = .yes ∧ xs.length = count check_d706d33accc0_22 ∧ witness check_d706d33accc0_22.mode ∈ xs :=
  hit_iff check_d706d33accc0_22 s xs
example : tests check_d706d33accc0_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第四十条（节选）　中介机构及其工作人员应当遵守法律、法规、规章及业务规范规定和职业道德，按照独立、客观、公正、诚信的原则，为委托人提供服务，并遵守下列规定：（一）出具的中介服务报告等文件应当真实、合法；（二）及时、如实告知委托人应当知悉的信息；（三）保守执业中知悉的秘密；（四）妥善保管委托人交付的样品、定金、预付款、有关凭证等财物及资料；（五）在其服务场所和有关网站公示相关资料和信息；（六）完成委托合同和法律、法规、规章及业务规范规定的其他事项。
逐项履行和适用性核对
-/
def check_5c0b07f7e66c_40 : Rule :=
  ⟨"中介机构及其工作人员应当遵守法律、法规、规章及业务规范规定和职业道德，按照独立、客观、公正、诚信的原则，为委托人提供服务，并遵守下列规定：", .joint, "出具的中介服务报告等文件应当真实、合法", "及时、如实告知委托人应当知悉的信息", ["保守执业中知悉的秘密",
   "妥善保管委托人交付的样品、定金、预付款、有关凭证等财物及资料",
   "在其服务场所和有关网站公示相关资料和信息",
   "完成委托合同和法律、法规、规章及业务规范规定的其他事项"]⟩
theorem rule_5c0b07f7e66c_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5c0b07f7e66c_40 s xs = hit check_5c0b07f7e66c_40.mode ↔
      s = .yes ∧ xs.length = count check_5c0b07f7e66c_40 ∧ witness check_5c0b07f7e66c_40.mode ∈ xs :=
  hit_iff check_5c0b07f7e66c_40 s xs
example : tests check_5c0b07f7e66c_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四十八条（节选）　调解活动以不公开为原则，公开为例外，可以按照下列程序进行：（一）核对当事人和代理人身份，告知权利义务、回避事项和注意事项，询问纠纷当事人是否自愿参加调解和申请回避；（二）当事人陈述纠纷的起因、经过、请求及其理由；（三）询问当事人和证人，并出示和核对有关证据；（四）对当事人进行劝解疏导；（五）协商纠纷解决方案；（六）当事人协商一致的，达成调解协议；（七）宣布调解结果。
逐项可选行为核对
-/
def check_018ffe94b876_48 : Rule :=
  ⟨"调解活动以不公开为原则，公开为例外，可以按照下列程序进行：", .option, "核对当事人和代理人身份，告知权利义务、回避事项和注意事项，询问纠纷当事人是否自愿参加调解和申请回避", "当事人陈述纠纷的起因、经过、请求及其理由", ["询问当事人和证人，并出示和核对有关证据",
   "对当事人进行劝解疏导",
   "协商纠纷解决方案",
   "当事人协商一致的，达成调解协议",
   "宣布调解结果"]⟩
theorem rule_018ffe94b876_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_018ffe94b876_48 s xs = hit check_018ffe94b876_48.mode ↔
      s = .yes ∧ xs.length = count check_018ffe94b876_48 ∧ witness check_018ffe94b876_48.mode ∈ xs :=
  hit_iff check_018ffe94b876_48 s xs
example : tests check_018ffe94b876_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十九条（节选）　邮政企业、快递企业应当落实企业交通安全主体责任，加强对邮政、快递服务车辆及其驾驶人员的安全管理，并执行下列规定：（一）将邮政、快递服务车辆安全管理纳入内部安全生产规章制度，明确安全责任人；（二）组织驾驶人员开展交通安全法律、法规培训和考核；（三）根据需要为邮政、快递服务车辆购买第三者责任险。
逐项履行和适用性核对
-/
def check_1189bf0ba1b8_39 : Rule :=
  ⟨"邮政企业、快递企业应当落实企业交通安全主体责任，加强对邮政、快递服务车辆及其驾驶人员的安全管理，并执行下列规定：", .joint, "将邮政、快递服务车辆安全管理纳入内部安全生产规章制度，明确安全责任人", "组织驾驶人员开展交通安全法律、法规培训和考核", ["根据需要为邮政、快递服务车辆购买第三者责任险"]⟩
theorem rule_1189bf0ba1b8_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1189bf0ba1b8_39 s xs = hit check_1189bf0ba1b8_39.mode ↔
      s = .yes ∧ xs.length = count check_1189bf0ba1b8_39 ∧ witness check_1189bf0ba1b8_39.mode ∈ xs :=
  hit_iff check_1189bf0ba1b8_39 s xs
example : tests check_1189bf0ba1b8_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第三十五条（节选）　审查结果报告应当包括下列内容:（一）对预算调整方案是否符合《中华人民共和国预算法》等有关法律、法规作出评价;（二）预算调整收入和支出的基本情况;（三）对调整的项目和资金安排等事项是否合理作出评价;（四）对本级人民代表大会常务委员会批准预算调整方案提出建议;（五）对执行调整后的预算提出的意见和建议。
逐项履行和适用性核对
-/
def check_8cc466d56f62_35 : Rule :=
  ⟨"审查结果报告应当包括下列内容:", .joint, "对预算调整方案是否符合《中华人民共和国预算法》等有关法律、法规作出评价", "预算调整收入和支出的基本情况", ["对调整的项目和资金安排等事项是否合理作出评价",
   "对本级人民代表大会常务委员会批准预算调整方案提出建议",
   "对执行调整后的预算提出的意见和建议"]⟩
theorem rule_8cc466d56f62_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8cc466d56f62_35 s xs = hit check_8cc466d56f62_35.mode ↔
      s = .yes ∧ xs.length = count check_8cc466d56f62_35 ∧ witness check_8cc466d56f62_35.mode ∈ xs :=
  hit_iff check_8cc466d56f62_35 s xs
example : tests check_8cc466d56f62_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第四十四条（节选）　食品集中交易市场开办者、食品柜台出租者和食品展销会、临时性（季节性）餐饮服务活动、附带餐饮服务的大型文体商务活动等举办者，除应当遵守食品安全法第六十一条规定以外，还应当履行下列管理义务：（一）建立食品安全管理制度；（二）查验接触直接入口食品从业人员的健康证明；（三）与食品经营者签订食品安全承诺书；（四）记载食品经营者基本情况、主要进货渠道、经营品种品牌等信息；（五）设置垃圾收集容器，配备保洁人员，维护环境卫生；（六）设置信息公示媒介，及时发布食品安全管理信息；（七）协助、配合市场监督管理、卫生健康、农业农村等部门开展监督管理工作。
逐项履行和适用性核对
-/
def check_0060519ef94d_44 : Rule :=
  ⟨"食品集中交易市场开办者、食品柜台出租者和食品展销会、临时性（季节性）餐饮服务活动、附带餐饮服务的大型文体商务活动等举办者，除应当遵守食品安全法第六十一条规定以外，还应当履行下列管理义务：", .joint, "建立食品安全管理制度", "查验接触直接入口食品从业人员的健康证明", ["与食品经营者签订食品安全承诺书",
   "记载食品经营者基本情况、主要进货渠道、经营品种品牌等信息",
   "设置垃圾收集容器，配备保洁人员，维护环境卫生",
   "设置信息公示媒介，及时发布食品安全管理信息",
   "协助、配合市场监督管理、卫生健康、农业农村等部门开展监督管理工作"]⟩
theorem rule_0060519ef94d_44 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0060519ef94d_44 s xs = hit check_0060519ef94d_44.mode ↔
      s = .yes ∧ xs.length = count check_0060519ef94d_44 ∧ witness check_0060519ef94d_44.mode ∈ xs :=
  hit_iff check_0060519ef94d_44 s xs
example : tests check_0060519ef94d_44 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
