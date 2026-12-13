import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第七条（节选）　国有、集体企业以及国有、集体控股企业职工代表大会除行使第六条规定的职权外，还行使下列职权：（一）听取和审议企业生产经营管理重大决策，企业重组、改制、破产和裁员的实施方案，企业中高级管理人员的劳动报酬、廉洁从业情况的报告；（二）通过有关劳动报酬、工作时间、休息休假、生活福利、奖惩与裁员、企业改制职工分流安置等涉及职工切身利益重大事项的方案；（三）民主评议和监督企业中高级管理人员，提出意见和建议。
逐项权利行使核对
-/
def check_ae37a3ab3520_7 : Rule :=
  ⟨"国有、集体企业以及国有、集体控股企业职工代表大会除行使第六条规定的职权外，还行使下列职权：", .right, "听取和审议企业生产经营管理重大决策，企业重组、改制、破产和裁员的实施方案，企业中高级管理人员的劳动报酬、廉洁从业情况的报告", "通过有关劳动报酬、工作时间、休息休假、生活福利、奖惩与裁员、企业改制职工分流安置等涉及职工切身利益重大事项的方案", ["民主评议和监督企业中高级管理人员，提出意见和建议"]⟩
theorem rule_ae37a3ab3520_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ae37a3ab3520_7 s xs = hit check_ae37a3ab3520_7.mode ↔
      s = .yes ∧ xs.length = count check_ae37a3ab3520_7 ∧ witness check_ae37a3ab3520_7.mode ∈ xs :=
  hit_iff check_ae37a3ab3520_7 s xs
example : tests check_ae37a3ab3520_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第十四条（节选）　农民专业合作社成员符合下列情形之一的，计入农民成员比例：（一）具有农村村民身份的；（二）具有土地承包经营权证的；（三）具有农村集体经济组织成员证明的。
择一事由和适用性核对
-/
def check_fdf7ffda665f_14 : Rule :=
  ⟨"农民专业合作社成员符合下列情形之一的，计入农民成员比例：", .trigger, "具有农村村民身份的", "具有土地承包经营权证的", ["具有农村集体经济组织成员证明的"]⟩
theorem rule_fdf7ffda665f_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fdf7ffda665f_14 s xs = hit check_fdf7ffda665f_14.mode ↔
      s = .yes ∧ xs.length = count check_fdf7ffda665f_14 ∧ witness check_fdf7ffda665f_14.mode ∈ xs :=
  hit_iff check_fdf7ffda665f_14 s xs
example : tests check_fdf7ffda665f_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第七十二条（节选）　省人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_b6c8d2f959a6_72 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_b6c8d2f959a6_72 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b6c8d2f959a6_72 s xs = hit check_b6c8d2f959a6_72.mode ↔
      s = .yes ∧ xs.length = count check_b6c8d2f959a6_72 ∧ witness check_b6c8d2f959a6_72.mode ∈ xs :=
  hit_iff check_b6c8d2f959a6_72 s xs
example : tests check_b6c8d2f959a6_72 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十六条（节选）　任何单位和个人都应当爱护公共卫生环境，不得有下列影响环境卫生的行为：（一）随地吐痰、便溺；（二）乱扔果皮、纸屑、烟头、口香糖、饮料罐、塑料袋等；（三）乱倒污水、粪便，乱弃动物尸体；（四）法律、法规规定的其他影响环境卫生的行为。
逐项禁止与行为发生核对
-/
def check_1761c1f1f33c_36 : Rule :=
  ⟨"任何单位和个人都应当爱护公共卫生环境，不得有下列影响环境卫生的行为：", .ban, "随地吐痰、便溺", "乱扔果皮、纸屑、烟头、口香糖、饮料罐、塑料袋等", ["乱倒污水、粪便，乱弃动物尸体",
   "法律、法规规定的其他影响环境卫生的行为"]⟩
theorem rule_1761c1f1f33c_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1761c1f1f33c_36 s xs = hit check_1761c1f1f33c_36.mode ↔
      s = .yes ∧ xs.length = count check_1761c1f1f33c_36 ∧ witness check_1761c1f1f33c_36.mode ∈ xs :=
  hit_iff check_1761c1f1f33c_36 s xs
example : tests check_1761c1f1f33c_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第三十六条（节选）　在农业技术推广工作中有下列情形之一的单位和个人，按照有关规定给予表彰或者奖励：（一）在推广农业科技成果、促进农业生产发展中取得显著成绩的；（二）在农业技术推广管理工作中贡献突出的；（三）在普及农业科学知识、培训农业技术人才、提高农业劳动者素质中取得显著成绩的；（四）在组织领导和资金、物资上积极支持推广工作中贡献突出的；（五）在农业技术推广工作中作出其他显著成绩的。
择一事由和适用性核对
-/
def check_ca67efd60384_36 : Rule :=
  ⟨"在农业技术推广工作中有下列情形之一的单位和个人，按照有关规定给予表彰或者奖励：", .trigger, "在推广农业科技成果、促进农业生产发展中取得显著成绩的", "在农业技术推广管理工作中贡献突出的", ["在普及农业科学知识、培训农业技术人才、提高农业劳动者素质中取得显著成绩的",
   "在组织领导和资金、物资上积极支持推广工作中贡献突出的",
   "在农业技术推广工作中作出其他显著成绩的"]⟩
theorem rule_ca67efd60384_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ca67efd60384_36 s xs = hit check_ca67efd60384_36.mode ↔
      s = .yes ∧ xs.length = count check_ca67efd60384_36 ∧ witness check_ca67efd60384_36.mode ∈ xs :=
  hit_iff check_ca67efd60384_36 s xs
example : tests check_ca67efd60384_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第四十三条（节选）　持有居住证的台湾同胞享受下列便利：（一）乘坐国内航班、火车等交通运输工具；（二）住宿旅馆；（三）办理银行、保险、证券和期货等金融业务；（四）与本地居民同等待遇办理公交卡、老年人优待证、公园游园年卡、图书馆读者证；（五）与本地居民同等待遇购物、购买公园及各类文体场馆门票、进行文化娱乐商旅等消费活动；（六）在居住地办理机动车登记；（七）在居住地申领机动车驾驶证；（八）在居住地报名参加职业资格考试、申请授予职业资格；（九）在居住地办理生育登记；（十）国家及居住地规定的其他便利。
逐项权利行使核对
-/
def check_d012392b9e7c_43 : Rule :=
  ⟨"持有居住证的台湾同胞享受下列便利：", .right, "乘坐国内航班、火车等交通运输工具", "住宿旅馆", ["办理银行、保险、证券和期货等金融业务",
   "与本地居民同等待遇办理公交卡、老年人优待证、公园游园年卡、图书馆读者证",
   "与本地居民同等待遇购物、购买公园及各类文体场馆门票、进行文化娱乐商旅等消费活动",
   "在居住地办理机动车登记",
   "在居住地申领机动车驾驶证",
   "在居住地报名参加职业资格考试、申请授予职业资格",
   "在居住地办理生育登记",
   "国家及居住地规定的其他便利"]⟩
theorem rule_d012392b9e7c_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d012392b9e7c_43 s xs = hit check_d012392b9e7c_43.mode ↔
      s = .yes ∧ xs.length = count check_d012392b9e7c_43 ∧ witness check_d012392b9e7c_43.mode ∈ xs :=
  hit_iff check_d012392b9e7c_43 s xs
example : tests check_d012392b9e7c_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第十条（节选）　收费公路建设项目投资人应当在项目交工验收六个月前，向省交通运输主管部门申报收取车辆通行费，并提交下列材料：（一）政府还贷公路建设项目的可行性研究报告、初步设计与概算的批准文件，或者经营性公路建设项目的项目申请报告核准文件；（二）收费标准、期限测算方案；（三）法人登记证明，属于中外合资（作）经营企业的还应当提交有关批准文件；（四）省人民政府批准设置收费站的文件。
逐项履行和适用性核对
-/
def check_1fe930c4113d_10 : Rule :=
  ⟨"收费公路建设项目投资人应当在项目交工验收六个月前，向省交通运输主管部门申报收取车辆通行费，并提交下列材料：", .joint, "政府还贷公路建设项目的可行性研究报告、初步设计与概算的批准文件，或者经营性公路建设项目的项目申请报告核准文件", "收费标准、期限测算方案", ["法人登记证明，属于中外合资（作）经营企业的还应当提交有关批准文件",
   "省人民政府批准设置收费站的文件"]⟩
theorem rule_1fe930c4113d_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1fe930c4113d_10 s xs = hit check_1fe930c4113d_10.mode ↔
      s = .yes ∧ xs.length = count check_1fe930c4113d_10 ∧ witness check_1fe930c4113d_10.mode ∈ xs :=
  hit_iff check_1fe930c4113d_10 s xs
example : tests check_1fe930c4113d_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十九条（节选）　旅行社、旅游景区以及为旅游者提供交通、住宿、购物、餐饮、娱乐等服务的经营者，应当依法诚信经营，保障旅游者的合法权益，遵守下列规定：（一）发布信息真实、准确，不得虚假宣传，欺骗、误导旅游者；（二）公平竞争，不得有给予或者收受回扣等不正当竞争行为；（三）不得以任何形式诱骗、强迫或者变相强迫旅游者购买商品或者接受服务；（四）尊重和保护旅游者个人隐私，不得非法使用、披露旅游者个人信息。
逐项履行和适用性核对
-/
def check_744ed1c0d3b9_49 : Rule :=
  ⟨"旅行社、旅游景区以及为旅游者提供交通、住宿、购物、餐饮、娱乐等服务的经营者，应当依法诚信经营，保障旅游者的合法权益，遵守下列规定：", .joint, "发布信息真实、准确，不得虚假宣传，欺骗、误导旅游者", "公平竞争，不得有给予或者收受回扣等不正当竞争行为", ["不得以任何形式诱骗、强迫或者变相强迫旅游者购买商品或者接受服务",
   "尊重和保护旅游者个人隐私，不得非法使用、披露旅游者个人信息"]⟩
theorem rule_744ed1c0d3b9_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_744ed1c0d3b9_49 s xs = hit check_744ed1c0d3b9_49.mode ↔
      s = .yes ∧ xs.length = count check_744ed1c0d3b9_49 ∧ witness check_744ed1c0d3b9_49.mode ∈ xs :=
  hit_iff check_744ed1c0d3b9_49 s xs
example : tests check_744ed1c0d3b9_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第二十六条（节选）　建设本条例第二十五条所列工程，应当符合航道规划、通航标准和航道技术规范，符合船舶航行安全需要，并遵守下列规定：（一）在航道上设置水中桥墩的，桥梁墩台的顶部应当设置在该航段最高通航水位零点五米以上或者设计河底标高以下，实际河底标高低于设计河底标高的，按实际河底标高计算；（二）设置取（排）水口不得导致航道横向流速大于每秒零点三米、回流流速大于每秒零点四米；（三）架设不依附桥梁的跨越航道的管道，其净空宽度应当大于同等级航道上桥梁通航标准，净空高度应当大于同等级航道上桥梁通航标准一米以上。
逐项履行和适用性核对
-/
def check_cea0c0e1bcaa_26 : Rule :=
  ⟨"建设本条例第二十五条所列工程，应当符合航道规划、通航标准和航道技术规范，符合船舶航行安全需要，并遵守下列规定：", .joint, "在航道上设置水中桥墩的，桥梁墩台的顶部应当设置在该航段最高通航水位零点五米以上或者设计河底标高以下，实际河底标高低于设计河底标高的，按实际河底标高计算", "设置取（排）水口不得导致航道横向流速大于每秒零点三米、回流流速大于每秒零点四米", ["架设不依附桥梁的跨越航道的管道，其净空宽度应当大于同等级航道上桥梁通航标准，净空高度应当大于同等级航道上桥梁通航标准一米以上"]⟩
theorem rule_cea0c0e1bcaa_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cea0c0e1bcaa_26 s xs = hit check_cea0c0e1bcaa_26.mode ↔
      s = .yes ∧ xs.length = count check_cea0c0e1bcaa_26 ∧ witness check_cea0c0e1bcaa_26.mode ∈ xs :=
  hit_iff check_cea0c0e1bcaa_26 s xs
example : tests check_cea0c0e1bcaa_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第十一条（节选）　在湖泊保护范围内，依法获得批准进行工程项目建设或者设置其他设施的，不得有下列情形：（一）缩小湖泊面积；（二）影响湖泊的行水蓄水能力和其他工程设施的安全；（三）影响水功能区划确定的水质保护目标；（四）破坏湖泊的生态环境。
逐项禁止与行为发生核对
-/
def check_d6e230d5e98c_11 : Rule :=
  ⟨"在湖泊保护范围内，依法获得批准进行工程项目建设或者设置其他设施的，不得有下列情形：", .ban, "缩小湖泊面积", "影响湖泊的行水蓄水能力和其他工程设施的安全", ["影响水功能区划确定的水质保护目标",
   "破坏湖泊的生态环境"]⟩
theorem rule_d6e230d5e98c_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d6e230d5e98c_11 s xs = hit check_d6e230d5e98c_11.mode ↔
      s = .yes ∧ xs.length = count check_d6e230d5e98c_11 ∧ witness check_d6e230d5e98c_11.mode ∈ xs :=
  hit_iff check_d6e230d5e98c_11 s xs
example : tests check_d6e230d5e98c_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第十四条（节选）　会员享有下列权利：（一）出席会员（会员代表）大会，参加协会活动、接受协会提供的服务；（二）选举权、被选举权和表决权；（三）提议案权、建议权和监督权；（四）自由退会；（五）协会章程规定的其他权利。
逐项权利行使核对
-/
def check_13a0435d95ff_14 : Rule :=
  ⟨"会员享有下列权利：", .right, "出席会员（会员代表）大会，参加协会活动、接受协会提供的服务", "选举权、被选举权和表决权", ["提议案权、建议权和监督权",
   "自由退会",
   "协会章程规定的其他权利"]⟩
theorem rule_13a0435d95ff_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_13a0435d95ff_14 s xs = hit check_13a0435d95ff_14.mode ↔
      s = .yes ∧ xs.length = count check_13a0435d95ff_14 ∧ witness check_13a0435d95ff_14.mode ∈ xs :=
  hit_iff check_13a0435d95ff_14 s xs
example : tests check_13a0435d95ff_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第三十五条（节选）　班车、包车客运经营不得有下列行为：（一）违规超定员载客；（二）班车客运经营者违反规定在站点外上客或者装载行包；（三）无故将旅客交给他人运输，变更车辆运输，或者甩客；（四）违反法律、法规的其他行为。
逐项禁止与行为发生核对
-/
def check_11c787d5efb1_35 : Rule :=
  ⟨"班车、包车客运经营不得有下列行为：", .ban, "违规超定员载客", "班车客运经营者违反规定在站点外上客或者装载行包", ["无故将旅客交给他人运输，变更车辆运输，或者甩客",
   "违反法律、法规的其他行为"]⟩
theorem rule_11c787d5efb1_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_11c787d5efb1_35 s xs = hit check_11c787d5efb1_35.mode ↔
      s = .yes ∧ xs.length = count check_11c787d5efb1_35 ∧ witness check_11c787d5efb1_35.mode ∈ xs :=
  hit_iff check_11c787d5efb1_35 s xs
example : tests check_11c787d5efb1_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
