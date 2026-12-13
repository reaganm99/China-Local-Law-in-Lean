import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十六条（节选）　属于本条例第十三条、第十四条规定的建设工程，有下列情形之一的，可以使用袋装水泥、现场搅拌混凝土或者砂浆：（一）建设工程需要使用特种水泥、特种混凝土、特种砂浆，或者施工工艺有特殊要求，预拌混凝土、预拌砂浆生产企业无法供应的；（二）施工现场三十公里范围以内，无预拌混凝土供应，或者施工现场五十公里范围以内，无散装水泥或者预拌砂浆供应的；（三）因道路、场地等客观原因限制，散装水泥、预拌混凝土或者预拌砂浆专用车辆无法到达施工现场的；（四）水泥使用总量在一百五十吨以下或者房屋建设面积在五百平方米以下的；（五）抢险、救灾需要的。
择一事由和适用性核对
-/
def check_bb61ac1fccbc_16 : Rule :=
  ⟨"属于本条例第十三条、第十四条规定的建设工程，有下列情形之一的，可以使用袋装水泥、现场搅拌混凝土或者砂浆：", .trigger, "建设工程需要使用特种水泥、特种混凝土、特种砂浆，或者施工工艺有特殊要求，预拌混凝土、预拌砂浆生产企业无法供应的", "施工现场三十公里范围以内，无预拌混凝土供应，或者施工现场五十公里范围以内，无散装水泥或者预拌砂浆供应的", ["因道路、场地等客观原因限制，散装水泥、预拌混凝土或者预拌砂浆专用车辆无法到达施工现场的",
   "水泥使用总量在一百五十吨以下或者房屋建设面积在五百平方米以下的",
   "抢险、救灾需要的"]⟩
theorem rule_bb61ac1fccbc_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bb61ac1fccbc_16 s xs = hit check_bb61ac1fccbc_16.mode ↔
      s = .yes ∧ xs.length = count check_bb61ac1fccbc_16 ∧ witness check_bb61ac1fccbc_16.mode ∈ xs :=
  hit_iff check_bb61ac1fccbc_16 s xs
example : tests check_bb61ac1fccbc_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十六条（节选）　地方金融组织的业务活动已经形成重大金融风险的，地方金融监督管理部门还可以采取下列措施：（一）查封场所、设施或者财物；（二）扣押财物；（三）协调同类地方金融组织接收存续业务或者协调、指导其开展市场化重组；（四）法律、法规规定的其他措施。
逐项可选行为核对
-/
def check_5d3eb1b531dd_36 : Rule :=
  ⟨"地方金融组织的业务活动已经形成重大金融风险的，地方金融监督管理部门还可以采取下列措施：", .option, "查封场所、设施或者财物", "扣押财物", ["协调同类地方金融组织接收存续业务或者协调、指导其开展市场化重组",
   "法律、法规规定的其他措施"]⟩
theorem rule_5d3eb1b531dd_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5d3eb1b531dd_36 s xs = hit check_5d3eb1b531dd_36.mode ↔
      s = .yes ∧ xs.length = count check_5d3eb1b531dd_36 ∧ witness check_5d3eb1b531dd_36.mode ∈ xs :=
  hit_iff check_5d3eb1b531dd_36 s xs
example : tests check_5d3eb1b531dd_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十六条（节选）　对履行职责的工会工作人员进行打击报复，有下列情形之一的，由劳动行政部门依法处理：（一）不按规定的程序调动工会主席、副主席工作岗位，拒不改正的；（二）无正当理由调动工会工作人员工作岗位的；（三）无正当理由降低工会工作人员工资的；（四）无正当理由解除工会工作人员劳动合同的；（五）违反法律、法规有关劳动合同延长期的规定，解除工会主席、副主席、经费审查委员会主任、委员劳动合同的；（六）其他打击报复行为的。
择一事由和适用性核对
-/
def check_2b85398524fc_36 : Rule :=
  ⟨"对履行职责的工会工作人员进行打击报复，有下列情形之一的，由劳动行政部门依法处理：", .trigger, "不按规定的程序调动工会主席、副主席工作岗位，拒不改正的", "无正当理由调动工会工作人员工作岗位的", ["无正当理由降低工会工作人员工资的",
   "无正当理由解除工会工作人员劳动合同的",
   "违反法律、法规有关劳动合同延长期的规定，解除工会主席、副主席、经费审查委员会主任、委员劳动合同的",
   "其他打击报复行为的"]⟩
theorem rule_2b85398524fc_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2b85398524fc_36 s xs = hit check_2b85398524fc_36.mode ↔
      s = .yes ∧ xs.length = count check_2b85398524fc_36 ∧ witness check_2b85398524fc_36.mode ∈ xs :=
  hit_iff check_2b85398524fc_36 s xs
example : tests check_2b85398524fc_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第八条（节选）　发包建设工程应当具备下列条件：（一）法人、其他经济组织或者个人；（二）有与该工程建设相应的资金，并能承担工程价款的支付责任；（三）有与发包的建设工程相应的经济技术管理人员。
逐项履行和适用性核对
-/
def check_6dcfe50c32d3_8 : Rule :=
  ⟨"发包建设工程应当具备下列条件：", .joint, "法人、其他经济组织或者个人", "有与该工程建设相应的资金，并能承担工程价款的支付责任", ["有与发包的建设工程相应的经济技术管理人员"]⟩
theorem rule_6dcfe50c32d3_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6dcfe50c32d3_8 s xs = hit check_6dcfe50c32d3_8.mode ↔
      s = .yes ∧ xs.length = count check_6dcfe50c32d3_8 ∧ witness check_6dcfe50c32d3_8.mode ∈ xs :=
  hit_iff check_6dcfe50c32d3_8 s xs
example : tests check_6dcfe50c32d3_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十条（节选）　公民应当文明出行，自觉遵守下列规定：（一）在人行道内行走，没有人行道的靠道路侧边行走；（二）不跨越道路隔离设施；（三）通过路口或者横过道路，走人行横道或者过街设施；（四）通过有交通信号灯的人行横道，按照交通信号指示通行，通过没有交通信号灯、人行横道的路口，或者在没有过街设施的路段横过道路，在确认安全后通过；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_641e3d33b94c_20 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定：", .joint, "在人行道内行走，没有人行道的靠道路侧边行走", "不跨越道路隔离设施", ["通过路口或者横过道路，走人行横道或者过街设施",
   "通过有交通信号灯的人行横道，按照交通信号指示通行，通过没有交通信号灯、人行横道的路口，或者在没有过街设施的路段横过道路，在确认安全后通过",
   "法律、法规的其他规定"]⟩
theorem rule_641e3d33b94c_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_641e3d33b94c_20 s xs = hit check_641e3d33b94c_20.mode ↔
      s = .yes ∧ xs.length = count check_641e3d33b94c_20 ∧ witness check_641e3d33b94c_20.mode ∈ xs :=
  hit_iff check_641e3d33b94c_20 s xs
example : tests check_641e3d33b94c_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十一条（节选）　有下列情况之一的，有关单位和个人应当迅速就近向海上搜寻救助机构报告：（一）船舶、设施、民用航空器及其人员在海上遇险；（二）获悉海上人命遇险；（三）获悉船舶污染水域信息。
择一事由和适用性核对
-/
def check_2042e8c3318b_11 : Rule :=
  ⟨"有下列情况之一的，有关单位和个人应当迅速就近向海上搜寻救助机构报告：", .trigger, "船舶、设施、民用航空器及其人员在海上遇险", "获悉海上人命遇险", ["获悉船舶污染水域信息"]⟩
theorem rule_2042e8c3318b_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2042e8c3318b_11 s xs = hit check_2042e8c3318b_11.mode ↔
      s = .yes ∧ xs.length = count check_2042e8c3318b_11 ∧ witness check_2042e8c3318b_11.mode ∈ xs :=
  hit_iff check_2042e8c3318b_11 s xs
example : tests check_2042e8c3318b_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十三条（节选）　有下列情形之一的视为故意拖延或者无理拒绝：（一）自消费者提出履行义务要求之日起明确表示拒绝或者超过五日不作答复的；（二）自国家规定或者当事人约定期满之日起超过十五日，无正当理由拒不履行修理、重作、更换、退货、退还货款或者服务费用、补足商品数量或者赔偿损失等义务的；（三）接到有关行政部门或者消费者权益保护委员会要求处理消费者投诉通知之日起超过五日不作答复的；（四）经有关行政部门依法认定为不合格商品，自消费者提出退货要求之日起超过十五日未退货的；（五）对于适用国家规定的无理由退货的商品，自收到消费者退货要求之日起超过五日不办理退货手续，或者自收到退货商品之日起超过十五日无正当理由不返还消费者支付的商品价款的。
择一事由和适用性核对
-/
def check_806d2f66e240_23 : Rule :=
  ⟨"有下列情形之一的视为故意拖延或者无理拒绝：", .trigger, "自消费者提出履行义务要求之日起明确表示拒绝或者超过五日不作答复的", "自国家规定或者当事人约定期满之日起超过十五日，无正当理由拒不履行修理、重作、更换、退货、退还货款或者服务费用、补足商品数量或者赔偿损失等义务的", ["接到有关行政部门或者消费者权益保护委员会要求处理消费者投诉通知之日起超过五日不作答复的",
   "经有关行政部门依法认定为不合格商品，自消费者提出退货要求之日起超过十五日未退货的",
   "对于适用国家规定的无理由退货的商品，自收到消费者退货要求之日起超过五日不办理退货手续，或者自收到退货商品之日起超过十五日无正当理由不返还消费者支付的商品价款的"]⟩
theorem rule_806d2f66e240_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_806d2f66e240_23 s xs = hit check_806d2f66e240_23.mode ↔
      s = .yes ∧ xs.length = count check_806d2f66e240_23 ∧ witness check_806d2f66e240_23.mode ∈ xs :=
  hit_iff check_806d2f66e240_23 s xs
example : tests check_806d2f66e240_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十条（节选）　商品房经营者有下列情形之一，消费者提出退房要求的，应当予以退房，退还消费者已付购房款及利息，并依法承担其他民事责任：（一）故意隐瞒未取得商品房预售许可证的事实或者提供虚假商品房预售许可证预售商品房的；（二）订立商品房销售合同后又将该房屋抵押或者销售的；（三）将被依法查封、限制转移的商品房销售给消费者的；（四）将未经竣工验收或者验收不合格的商品房交付使用的；（五）故意隐瞒商品房已经被抵押、销售或者属于征收补偿安置房屋的事实订立商品房销售合同的；（六）房屋建筑面积或者套内建筑面积与合同约定不符，未约定面积误差处理方式，面积误差比绝对值超过百分之三的；（七）违反合同约定擅自变更房屋结构、户型、层高、朝向、楼层、配套设施、装修标准的；（八）小区绿化率、房屋间距、容积率等外部环境以及其他配套设施与承诺严重不符的；（九）违反合同约定，迟延交付，经催告后三个月内仍未交付的；（十）由于经营者的原因导致在合同约定期限届满后超过一年无法办理产权证书的；（十一）因房屋质量问题严重影响正常使用的。
择一事由和适用性核对
-/
def check_806d2f66e240_30 : Rule :=
  ⟨"商品房经营者有下列情形之一，消费者提出退房要求的，应当予以退房，退还消费者已付购房款及利息，并依法承担其他民事责任：", .trigger, "故意隐瞒未取得商品房预售许可证的事实或者提供虚假商品房预售许可证预售商品房的", "订立商品房销售合同后又将该房屋抵押或者销售的", ["将被依法查封、限制转移的商品房销售给消费者的",
   "将未经竣工验收或者验收不合格的商品房交付使用的",
   "故意隐瞒商品房已经被抵押、销售或者属于征收补偿安置房屋的事实订立商品房销售合同的",
   "房屋建筑面积或者套内建筑面积与合同约定不符，未约定面积误差处理方式，面积误差比绝对值超过百分之三的",
   "违反合同约定擅自变更房屋结构、户型、层高、朝向、楼层、配套设施、装修标准的",
   "小区绿化率、房屋间距、容积率等外部环境以及其他配套设施与承诺严重不符的",
   "违反合同约定，迟延交付，经催告后三个月内仍未交付的",
   "由于经营者的原因导致在合同约定期限届满后超过一年无法办理产权证书的",
   "因房屋质量问题严重影响正常使用的"]⟩
theorem rule_806d2f66e240_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_806d2f66e240_30 s xs = hit check_806d2f66e240_30.mode ↔
      s = .yes ∧ xs.length = count check_806d2f66e240_30 ∧ witness check_806d2f66e240_30.mode ∈ xs :=
  hit_iff check_806d2f66e240_30 s xs
example : tests check_806d2f66e240_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十条（节选）　家政服务机构应当与消费者订立书面家政服务合同，并不得有下列行为：（一）不按照服务合同的约定提供服务；（二）唆使家政服务人员哄抬价格或者骗取服务费用；（三）发布虚假广告或者隐瞒真实信息误导消费者；（四）利用家政服务之便强行向消费者推销商品或者提供其他服务；（五）其他侵害消费者合法权益的行为。
逐项禁止与行为发生核对
-/
def check_806d2f66e240_40 : Rule :=
  ⟨"家政服务机构应当与消费者订立书面家政服务合同，并不得有下列行为：", .ban, "不按照服务合同的约定提供服务", "唆使家政服务人员哄抬价格或者骗取服务费用", ["发布虚假广告或者隐瞒真实信息误导消费者",
   "利用家政服务之便强行向消费者推销商品或者提供其他服务",
   "其他侵害消费者合法权益的行为"]⟩
theorem rule_806d2f66e240_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_806d2f66e240_40 s xs = hit check_806d2f66e240_40.mode ↔
      s = .yes ∧ xs.length = count check_806d2f66e240_40 ∧ witness check_806d2f66e240_40.mode ∈ xs :=
  hit_iff check_806d2f66e240_40 s xs
example : tests check_806d2f66e240_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十五条（节选）　从事燃气经营活动的企业应当具备下列条件：（一）符合燃气发展规划要求；（二）有符合国家标准的燃气气源和燃气设施；（三）有固定的经营场所；（四）有完善的安全管理制度和健全的经营方案；（五）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；（六）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_b298f7706940_15 : Rule :=
  ⟨"从事燃气经营活动的企业应当具备下列条件：", .joint, "符合燃气发展规划要求", "有符合国家标准的燃气气源和燃气设施", ["有固定的经营场所",
   "有完善的安全管理制度和健全的经营方案",
   "企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格",
   "法律、法规规定的其他条件"]⟩
theorem rule_b298f7706940_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b298f7706940_15 s xs = hit check_b298f7706940_15.mode ↔
      s = .yes ∧ xs.length = count check_b298f7706940_15 ∧ witness check_b298f7706940_15.mode ∈ xs :=
  hit_iff check_b298f7706940_15 s xs
example : tests check_b298f7706940_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十一条（节选）　管道燃气经营者应当遵守下列规定：（一）不得擅自转让、出租、质押特许经营权；（二）在特许经营许可的区域内经营；（三）按照安全生产法律、法规和国家安全生产标准、规范，组织企业安全生产；（四）承担市政燃气设施、设备的运行维护和更新改造责任，保障燃气设施、设备完好，保障用于计量收费的仪器仪表经法定检定合格并处于有效期内；（五）接受相关部门对经营成本、产品和服务质量的监督检查；（六）将中长期发展规划、年度经营计划以及相关的年度报告、董事会决议等报燃气管理部门备案；（七）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_b298f7706940_21 : Rule :=
  ⟨"管道燃气经营者应当遵守下列规定：", .joint, "不得擅自转让、出租、质押特许经营权", "在特许经营许可的区域内经营", ["按照安全生产法律、法规和国家安全生产标准、规范，组织企业安全生产",
   "承担市政燃气设施、设备的运行维护和更新改造责任，保障燃气设施、设备完好，保障用于计量收费的仪器仪表经法定检定合格并处于有效期内",
   "接受相关部门对经营成本、产品和服务质量的监督检查",
   "将中长期发展规划、年度经营计划以及相关的年度报告、董事会决议等报燃气管理部门备案",
   "法律、法规的其他规定"]⟩
theorem rule_b298f7706940_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b298f7706940_21 s xs = hit check_b298f7706940_21.mode ↔
      s = .yes ∧ xs.length = count check_b298f7706940_21 ∧ witness check_b298f7706940_21.mode ∈ xs :=
  hit_iff check_b298f7706940_21 s xs
example : tests check_b298f7706940_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十五条（节选）　县级以上人民政府生态环境主管部门和其他依法负有环境保护监督管理职责的部门在履行监督管理职责时，有权依法采取下列措施：（一）对排放污染物的企业事业单位和其他生产经营者进行现场检查、现场监测、调查取证；（二）查阅或者复制有关资料，采集样品；（三）责令排放污染物的企业事业单位和其他生产经营者停止污染环境的违法行为；（四）查封、扣押违反法律法规规定造成污染物排放的设施、设备。
逐项可选行为核对
-/
def check_bb557d6e4999_15 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门和其他依法负有环境保护监督管理职责的部门在履行监督管理职责时，有权依法采取下列措施：", .option, "对排放污染物的企业事业单位和其他生产经营者进行现场检查、现场监测、调查取证", "查阅或者复制有关资料，采集样品", ["责令排放污染物的企业事业单位和其他生产经营者停止污染环境的违法行为",
   "查封、扣押违反法律法规规定造成污染物排放的设施、设备"]⟩
theorem rule_bb557d6e4999_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bb557d6e4999_15 s xs = hit check_bb557d6e4999_15.mode ↔
      s = .yes ∧ xs.length = count check_bb557d6e4999_15 ∧ witness check_bb557d6e4999_15.mode ∈ xs :=
  hit_iff check_bb557d6e4999_15 s xs
example : tests check_bb557d6e4999_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十五条（节选）　质量技术监督行政部门在进行监督检查时，有权采取下列措施：（一）询问有关当事人和证人，调查与被监督的计量行为有关的活动；（二）进入生产、经营场地和产（商）品存放地检查、抽取样品；（三）查阅、复制与被监督的计量行为有关的支票、发票、账册、合同、凭证、文件、业务函电等资料；（四）使用技术手段取得所需的证据材料；（五）登记保存有关计量违法行为的计量器具、产（商）品。
逐项可选行为核对
-/
def check_0e9ac936dafa_25 : Rule :=
  ⟨"质量技术监督行政部门在进行监督检查时，有权采取下列措施：", .option, "询问有关当事人和证人，调查与被监督的计量行为有关的活动", "进入生产、经营场地和产（商）品存放地检查、抽取样品", ["查阅、复制与被监督的计量行为有关的支票、发票、账册、合同、凭证、文件、业务函电等资料",
   "使用技术手段取得所需的证据材料",
   "登记保存有关计量违法行为的计量器具、产（商）品"]⟩
theorem rule_0e9ac936dafa_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0e9ac936dafa_25 s xs = hit check_0e9ac936dafa_25.mode ↔
      s = .yes ∧ xs.length = count check_0e9ac936dafa_25 ∧ witness check_0e9ac936dafa_25.mode ∈ xs :=
  hit_iff check_0e9ac936dafa_25 s xs
example : tests check_0e9ac936dafa_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第九条（节选）　财政部门依法实施监督检查具有下列职权:（一）查阅、复制和调取监督对象与财政、财务收支有关的文件和资料;（二）核查监督对象的现金、有价证券、实物等资产情况;（三）核实生产经营、业务活动和会计核算情况;（四）向与检查事项有关的单位和人员进行调查;（五）查询与监督对象有经济往来单位的有关情况;（六）查询监督对象在金融机构的存款情况;（七）对可能灭失或者以后难以取得的有关证据先行登记保存。
逐项权利行使核对
-/
def check_39c6fad0c7ba_9 : Rule :=
  ⟨"财政部门依法实施监督检查具有下列职权:", .right, "查阅、复制和调取监督对象与财政、财务收支有关的文件和资料", "核查监督对象的现金、有价证券、实物等资产情况", ["核实生产经营、业务活动和会计核算情况",
   "向与检查事项有关的单位和人员进行调查",
   "查询与监督对象有经济往来单位的有关情况",
   "查询监督对象在金融机构的存款情况",
   "对可能灭失或者以后难以取得的有关证据先行登记保存"]⟩
theorem rule_39c6fad0c7ba_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_39c6fad0c7ba_9 s xs = hit check_39c6fad0c7ba_9.mode ↔
      s = .yes ∧ xs.length = count check_39c6fad0c7ba_9 ∧ witness check_39c6fad0c7ba_9.mode ∈ xs :=
  hit_iff check_39c6fad0c7ba_9 s xs
example : tests check_39c6fad0c7ba_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十九条（节选）　从事客运货运代理、运输信息服务经营的，应当具备下列条件：（一）有必要的经营场所和设施、设备；（二）有相应的业务人员和管理人员；（三）有健全的安全生产管理制度；（四）有明确的工作规范、业务流程等。
逐项履行和适用性核对
-/
def check_80f6237fcd7d_29 : Rule :=
  ⟨"从事客运货运代理、运输信息服务经营的，应当具备下列条件：", .joint, "有必要的经营场所和设施、设备", "有相应的业务人员和管理人员", ["有健全的安全生产管理制度",
   "有明确的工作规范、业务流程等"]⟩
theorem rule_80f6237fcd7d_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_80f6237fcd7d_29 s xs = hit check_80f6237fcd7d_29.mode ↔
      s = .yes ∧ xs.length = count check_80f6237fcd7d_29 ∧ witness check_80f6237fcd7d_29.mode ∈ xs :=
  hit_iff check_80f6237fcd7d_29 s xs
example : tests check_80f6237fcd7d_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
