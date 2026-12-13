import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十一条（节选）　成员符合下列情形之一的，计入农民成员比例：（一）具有农村集体经济组织成员证的；（二）具有农村土地承包经营权证或者林权证的；（三）具有所在地农村集体经济组织或者村（居）民委员会出具证明的。
择一事由和适用性核对
-/
def check_9c84d3cee64d_11 : Rule :=
  ⟨"成员符合下列情形之一的，计入农民成员比例：", .trigger, "具有农村集体经济组织成员证的", "具有农村土地承包经营权证或者林权证的", ["具有所在地农村集体经济组织或者村（居）民委员会出具证明的"]⟩
theorem rule_9c84d3cee64d_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9c84d3cee64d_11 s xs = hit check_9c84d3cee64d_11.mode ↔
      s = .yes ∧ xs.length = count check_9c84d3cee64d_11 ∧ witness check_9c84d3cee64d_11.mode ∈ xs :=
  hit_iff check_9c84d3cee64d_11 s xs
example : tests check_9c84d3cee64d_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第二十三条（节选）　台湾同胞投资者发生与投资有关的纠纷或者认为其合法权益受到侵害的，依照法律、法规规定可以通过下列途径解决：（一）协商和解或者调解；（二）向县级以上地方人民政府台湾事务办事机构或者其他有关部门投诉；（三）申请仲裁；（四）申请行政裁决、行政复议；（五）向人民法院提起诉讼；（六）向人民检察院提出申诉；（七）法律、法规规定的其他途径。
逐项可选行为核对
-/
def check_831bb188b522_23 : Rule :=
  ⟨"台湾同胞投资者发生与投资有关的纠纷或者认为其合法权益受到侵害的，依照法律、法规规定可以通过下列途径解决：", .option, "协商和解或者调解", "向县级以上地方人民政府台湾事务办事机构或者其他有关部门投诉", ["申请仲裁",
   "申请行政裁决、行政复议",
   "向人民法院提起诉讼",
   "向人民检察院提出申诉",
   "法律、法规规定的其他途径"]⟩
theorem rule_831bb188b522_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_831bb188b522_23 s xs = hit check_831bb188b522_23.mode ↔
      s = .yes ∧ xs.length = count check_831bb188b522_23 ∧ witness check_831bb188b522_23.mode ∈ xs :=
  hit_iff check_831bb188b522_23 s xs
example : tests check_831bb188b522_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十三条（节选）　水行政监督检查人员依法履行监督检查职责时，有权采取下列措施:（一）要求被检查单位或者个人提供有关文件、证照、资料;（二）要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明;（三）进人现场进行调查、取证。
逐项可选行为核对
-/
def check_6442fbee8fb4_33 : Rule :=
  ⟨"水行政监督检查人员依法履行监督检查职责时，有权采取下列措施:", .option, "要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明", ["进人现场进行调查、取证"]⟩
theorem rule_6442fbee8fb4_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6442fbee8fb4_33 s xs = hit check_6442fbee8fb4_33.mode ↔
      s = .yes ∧ xs.length = count check_6442fbee8fb4_33 ∧ witness check_6442fbee8fb4_33.mode ∈ xs :=
  hit_iff check_6442fbee8fb4_33 s xs
example : tests check_6442fbee8fb4_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第三十七条（节选）　机动车、非机动车和行人应当各行其道，并遵守下列规定：（一）机动车和非机动车的通行，应当坚持行人优先；（二）机动车进出道路或者在没有交通信号的路段行驶，应当避让横过道路的行人和非机动车；（三）机动车通过有交通信号灯控制的交叉路口，遇放行信号时，应当让其他方向先被放行的车辆和行人优先通行；（四）机动车行经有积水、泥泞、碎石或者易产生扬尘的道路，遇有行人或者非机动车时，应当减速慢行或者避让；（五）人行道有障碍无法正常通行时，车辆应当避让借用车行道通行的行人；（六）机动车按照规定借用非机动车道通行时应当避让非机动车，且最高时速不得超过每小时15公里。
逐项履行和适用性核对
-/
def check_89eb25c392be_37 : Rule :=
  ⟨"机动车、非机动车和行人应当各行其道，并遵守下列规定：", .joint, "机动车和非机动车的通行，应当坚持行人优先", "机动车进出道路或者在没有交通信号的路段行驶，应当避让横过道路的行人和非机动车", ["机动车通过有交通信号灯控制的交叉路口，遇放行信号时，应当让其他方向先被放行的车辆和行人优先通行",
   "机动车行经有积水、泥泞、碎石或者易产生扬尘的道路，遇有行人或者非机动车时，应当减速慢行或者避让",
   "人行道有障碍无法正常通行时，车辆应当避让借用车行道通行的行人",
   "机动车按照规定借用非机动车道通行时应当避让非机动车，且最高时速不得超过每小时15公里"]⟩
theorem rule_89eb25c392be_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_89eb25c392be_37 s xs = hit check_89eb25c392be_37.mode ↔
      s = .yes ∧ xs.length = count check_89eb25c392be_37 ∧ witness check_89eb25c392be_37.mode ∈ xs :=
  hit_iff check_89eb25c392be_37 s xs
example : tests check_89eb25c392be_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第十八条（节选）　内部审计机构具有下列职权：（一）参与研究制定单位内部审计等有关制度；（二）参加单位有关会议，召开与审计事项有关的会议；（三）要求被审计对象及时提供发展规划、战略决策、重大措施、内部控制、风险管理、财政收支、财务收支等资料，包括电子数据和有关文档；（四）检查有关财政收支、财务收支、经济活动、内部控制、风险管理的资料、文件、实物；（五）检查有关计算机系统及其电子数据和资料；（六）就审计事项中的有关问题，向有关单位和个人开展调查和询问，取得相关证明材料；（七）对正在进行的严重违法违规、严重损失浪费行为及时向单位主要负责人报告，经同意后作出临时制止决定。
逐项权利行使核对
-/
def check_d6cd9254226c_18 : Rule :=
  ⟨"内部审计机构具有下列职权：", .right, "参与研究制定单位内部审计等有关制度", "参加单位有关会议，召开与审计事项有关的会议", ["要求被审计对象及时提供发展规划、战略决策、重大措施、内部控制、风险管理、财政收支、财务收支等资料，包括电子数据和有关文档",
   "检查有关财政收支、财务收支、经济活动、内部控制、风险管理的资料、文件、实物",
   "检查有关计算机系统及其电子数据和资料",
   "就审计事项中的有关问题，向有关单位和个人开展调查和询问，取得相关证明材料",
   "对正在进行的严重违法违规、严重损失浪费行为及时向单位主要负责人报告，经同意后作出临时制止决定"]⟩
theorem rule_d6cd9254226c_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d6cd9254226c_18 s xs = hit check_d6cd9254226c_18.mode ↔
      s = .yes ∧ xs.length = count check_d6cd9254226c_18 ∧ witness check_d6cd9254226c_18.mode ∈ xs :=
  hit_iff check_d6cd9254226c_18 s xs
example : tests check_d6cd9254226c_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二十条（节选）　经营者进行有奖销售不得存在下列情形：（一）未在有奖销售前明确公布奖项种类、参与条件、参与方式、开奖时间、开奖方式、奖金金额、奖品价格、奖品品名、奖品种类、奖品数量、中奖概率、兑奖时间、兑奖条件、兑奖方式、奖品交付方式、弃奖条件、主办方及其联系方式等信息，影响兑奖；（二）采用谎称有奖或者故意让内定人员中奖的欺骗方式进行有奖销售；（三）抽奖式的有奖销售，最高奖的金额超过五万元。
逐项禁止与行为发生核对
-/
def check_4b3d5bda42de_20 : Rule :=
  ⟨"经营者进行有奖销售不得存在下列情形：", .ban, "未在有奖销售前明确公布奖项种类、参与条件、参与方式、开奖时间、开奖方式、奖金金额、奖品价格、奖品品名、奖品种类、奖品数量、中奖概率、兑奖时间、兑奖条件、兑奖方式、奖品交付方式、弃奖条件、主办方及其联系方式等信息，影响兑奖", "采用谎称有奖或者故意让内定人员中奖的欺骗方式进行有奖销售", ["抽奖式的有奖销售，最高奖的金额超过五万元"]⟩
theorem rule_4b3d5bda42de_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4b3d5bda42de_20 s xs = hit check_4b3d5bda42de_20.mode ↔
      s = .yes ∧ xs.length = count check_4b3d5bda42de_20 ∧ witness check_4b3d5bda42de_20.mode ∈ xs :=
  hit_iff check_4b3d5bda42de_20 s xs
example : tests check_4b3d5bda42de_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十二条（节选）　符合下列条件之一的树木可以纳入名木范畴：（一）国家领袖人物、国内外著名政治人物、历史文化名人所植的树木；（二）分布在名胜古迹、历史园林、宗教场所、名人故居等，与著名历史文化名人或者重大历史事件有关的树木；（三）列入世界自然遗产或者世界文化遗产保护内涵的标志性树木；（四）树木分类中作为模式标本来源的具有重要科学价值的树木；（五）其他具有重要历史、文化、观赏和科学价值或者具有重要纪念意义的树木。
择一事由和适用性核对
-/
def check_b4d576b45b1a_12 : Rule :=
  ⟨"符合下列条件之一的树木可以纳入名木范畴：", .trigger, "国家领袖人物、国内外著名政治人物、历史文化名人所植的树木", "分布在名胜古迹、历史园林、宗教场所、名人故居等，与著名历史文化名人或者重大历史事件有关的树木", ["列入世界自然遗产或者世界文化遗产保护内涵的标志性树木",
   "树木分类中作为模式标本来源的具有重要科学价值的树木",
   "其他具有重要历史、文化、观赏和科学价值或者具有重要纪念意义的树木"]⟩
theorem rule_b4d576b45b1a_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b4d576b45b1a_12 s xs = hit check_b4d576b45b1a_12.mode ↔
      s = .yes ∧ xs.length = count check_b4d576b45b1a_12 ∧ witness check_b4d576b45b1a_12.mode ∈ xs :=
  hit_iff check_b4d576b45b1a_12 s xs
example : tests check_b4d576b45b1a_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十三条（节选）　经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）规定的事项不明确；（三）可能造成理解歧义、执行不当等问题；（四）不符合规范性文件制定技术要求；（五）其他不规范或者可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_7247cfc6f78e_43 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, "引用的法律、法规已经修改或者废止", "规定的事项不明确", ["可能造成理解歧义、执行不当等问题",
   "不符合规范性文件制定技术要求",
   "其他不规范或者可能影响规范性文件适用的情形"]⟩
theorem rule_7247cfc6f78e_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7247cfc6f78e_43 s xs = hit check_7247cfc6f78e_43.mode ↔
      s = .yes ∧ xs.length = count check_7247cfc6f78e_43 ∧ witness check_7247cfc6f78e_43.mode ∈ xs :=
  hit_iff check_7247cfc6f78e_43 s xs
example : tests check_7247cfc6f78e_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第十六条（节选）　宗教团体和寺院、宫观、清真寺、教堂（以下称寺观教堂）申请开展宗教教育培训，应当坚持正确的教育培训宗旨，并具备下列条件：（一）有举办宗教教育培训的传统；（二）有固定的能够满足教育培训要求的场地；（三）有明确的负责人、合格的授课人员；（四）有必要的资金，资金来源渠道合法；（五）有健全的管理组织和管理制度；（六）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_41b71eea06fb_16 : Rule :=
  ⟨"宗教团体和寺院、宫观、清真寺、教堂（以下称寺观教堂）申请开展宗教教育培训，应当坚持正确的教育培训宗旨，并具备下列条件：", .joint, "有举办宗教教育培训的传统", "有固定的能够满足教育培训要求的场地", ["有明确的负责人、合格的授课人员",
   "有必要的资金，资金来源渠道合法",
   "有健全的管理组织和管理制度",
   "法律、法规规定的其他条件"]⟩
theorem rule_41b71eea06fb_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_41b71eea06fb_16 s xs = hit check_41b71eea06fb_16.mode ↔
      s = .yes ∧ xs.length = count check_41b71eea06fb_16 ∧ witness check_41b71eea06fb_16.mode ∈ xs :=
  hit_iff check_41b71eea06fb_16 s xs
example : tests check_41b71eea06fb_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第四十一条（节选）　用水户应当按照供水合同，遵守下列规定：（一）按时足额交纳水费；（二）不得擅自改变用水性质；（三）不得盗用或者擅自向其他单位和个人转供用水；（四）不得在供水管道上直接装泵抽水；（五）变更或者停止用水，应当到供水单位办理相关手续。
逐项履行和适用性核对
-/
def check_1bf635de57c3_41 : Rule :=
  ⟨"用水户应当按照供水合同，遵守下列规定：", .joint, "按时足额交纳水费", "不得擅自改变用水性质", ["不得盗用或者擅自向其他单位和个人转供用水",
   "不得在供水管道上直接装泵抽水",
   "变更或者停止用水，应当到供水单位办理相关手续"]⟩
theorem rule_1bf635de57c3_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1bf635de57c3_41 s xs = hit check_1bf635de57c3_41.mode ↔
      s = .yes ∧ xs.length = count check_1bf635de57c3_41 ∧ witness check_1bf635de57c3_41.mode ∈ xs :=
  hit_iff check_1bf635de57c3_41 s xs
example : tests check_1bf635de57c3_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十一条（节选）　有下列情形之一的地区，省人民政府生态环境主管部门应当暂停审批该地区新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表：（一）市级或者县级行政区域未完成水生态环境质量改善目标的；（二）市级或者县级行政区域超过重点水污染物排放总量控制指标的；（三）法律法规规定的其他情形。
择一事由和适用性核对
-/
def check_faf4e3e98b56_21 : Rule :=
  ⟨"有下列情形之一的地区，省人民政府生态环境主管部门应当暂停审批该地区新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表：", .trigger, "市级或者县级行政区域未完成水生态环境质量改善目标的", "市级或者县级行政区域超过重点水污染物排放总量控制指标的", ["法律法规规定的其他情形"]⟩
theorem rule_faf4e3e98b56_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_faf4e3e98b56_21 s xs = hit check_faf4e3e98b56_21.mode ↔
      s = .yes ∧ xs.length = count check_faf4e3e98b56_21 ∧ witness check_faf4e3e98b56_21.mode ∈ xs :=
  hit_iff check_faf4e3e98b56_21 s xs
example : tests check_faf4e3e98b56_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二十八条（节选）　从事河道采砂的单位或者个人应当做好采砂安全管理工作，接受县级以上地方人民政府水行政主管部门及相关部门的现场监管，如实提供有关资料，配合监督检查，并遵守下列规定：（一）按照河道采砂许可证的规定和河道采砂权出让合同的约定采砂作业；（二）不得在禁采区、禁采期采砂作业；（三）不得在河道采砂许可证有效期届满或者累计采砂量达到河道采砂许可证规定的总量后继续采砂作业；（四）不得破坏河势稳定、损坏水工程、恶化通航条件、破坏水生态环境等；（五）在航道和通航水域内采砂的，应当服从通航安全要求，并在作业区设立明显标志；（六）不得违反相关法律法规的禁止性规定。
逐项履行和适用性核对
-/
def check_eed328498255_28 : Rule :=
  ⟨"从事河道采砂的单位或者个人应当做好采砂安全管理工作，接受县级以上地方人民政府水行政主管部门及相关部门的现场监管，如实提供有关资料，配合监督检查，并遵守下列规定：", .joint, "按照河道采砂许可证的规定和河道采砂权出让合同的约定采砂作业", "不得在禁采区、禁采期采砂作业", ["不得在河道采砂许可证有效期届满或者累计采砂量达到河道采砂许可证规定的总量后继续采砂作业",
   "不得破坏河势稳定、损坏水工程、恶化通航条件、破坏水生态环境等",
   "在航道和通航水域内采砂的，应当服从通航安全要求，并在作业区设立明显标志",
   "不得违反相关法律法规的禁止性规定"]⟩
theorem rule_eed328498255_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eed328498255_28 s xs = hit check_eed328498255_28.mode ↔
      s = .yes ∧ xs.length = count check_eed328498255_28 ∧ witness check_eed328498255_28.mode ∈ xs :=
  hit_iff check_eed328498255_28 s xs
example : tests check_eed328498255_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第二十四条（节选）　一个物业服务区域设立一个业主大会，符合下列情形之一的，应当召开首次业主大会会议：（一）交付的专有部分面积达到建筑物总面积百分之五十以上或者交付的房屋套数达到总套数百分之五十以上；（二）首套房屋交付已满二年且交付的房屋套数达到总套数百分之二十以上；（三）前期物业服务合同到期前九十日或者前期物业服务合同依法解除的。
择一事由和适用性核对
-/
def check_c3961b007c34_24 : Rule :=
  ⟨"一个物业服务区域设立一个业主大会，符合下列情形之一的，应当召开首次业主大会会议：", .trigger, "交付的专有部分面积达到建筑物总面积百分之五十以上或者交付的房屋套数达到总套数百分之五十以上", "首套房屋交付已满二年且交付的房屋套数达到总套数百分之二十以上", ["前期物业服务合同到期前九十日或者前期物业服务合同依法解除的"]⟩
theorem rule_c3961b007c34_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c3961b007c34_24 s xs = hit check_c3961b007c34_24.mode ↔
      s = .yes ∧ xs.length = count check_c3961b007c34_24 ∧ witness check_c3961b007c34_24.mode ∈ xs :=
  hit_iff check_c3961b007c34_24 s xs
example : tests check_c3961b007c34_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第三十三条（节选）　业主委员会成员应当为本物业服务区域内的自然人业主或者单位业主授权的代表，并符合下列条件：（一）具有完全民事行为能力；（二）遵纪守法、公正廉洁、热心公益事业、责任心强，并提交书面承诺；（三）具备履行职责的健康条件和相应的时间；（四）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_c3961b007c34_33 : Rule :=
  ⟨"业主委员会成员应当为本物业服务区域内的自然人业主或者单位业主授权的代表，并符合下列条件：", .joint, "具有完全民事行为能力", "遵纪守法、公正廉洁、热心公益事业、责任心强，并提交书面承诺", ["具备履行职责的健康条件和相应的时间",
   "法律、法规规定的其他条件"]⟩
theorem rule_c3961b007c34_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c3961b007c34_33 s xs = hit check_c3961b007c34_33.mode ↔
      s = .yes ∧ xs.length = count check_c3961b007c34_33 ∧ witness check_c3961b007c34_33.mode ∈ xs :=
  hit_iff check_c3961b007c34_33 s xs
example : tests check_c3961b007c34_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十六条（节选）　物业服务合同解除或者终止后，物业服务人应当与业主委员会、决定自行管理的业主或者其指定人，按照法律、法规规定和合同约定办理退出交接事宜，并履行下列交接义务：（一）移交物业档案；（二）移交物业服务期间形成的物业服务档案或者采用数字化管理形成的电子资料、数据；（三）移交建筑物及其附属设施的维修资金使用情况资料；（四）移交物业服务用房；（五）分项清算预收、代收的有关费用；（六）如实告知物业的使用和管理状况；（七）法律、法规规定和物业服务合同约定的其他事项。
逐项履行和适用性核对
-/
def check_c3961b007c34_66 : Rule :=
  ⟨"物业服务合同解除或者终止后，物业服务人应当与业主委员会、决定自行管理的业主或者其指定人，按照法律、法规规定和合同约定办理退出交接事宜，并履行下列交接义务：", .joint, "移交物业档案", "移交物业服务期间形成的物业服务档案或者采用数字化管理形成的电子资料、数据", ["移交建筑物及其附属设施的维修资金使用情况资料",
   "移交物业服务用房",
   "分项清算预收、代收的有关费用",
   "如实告知物业的使用和管理状况",
   "法律、法规规定和物业服务合同约定的其他事项"]⟩
theorem rule_c3961b007c34_66 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c3961b007c34_66 s xs = hit check_c3961b007c34_66.mode ↔
      s = .yes ∧ xs.length = count check_c3961b007c34_66 ∧ witness check_c3961b007c34_66.mode ∈ xs :=
  hit_iff check_c3961b007c34_66 s xs
example : tests check_c3961b007c34_66 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
