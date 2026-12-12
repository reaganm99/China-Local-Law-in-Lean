import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第十九条（节选）　个体工商户、私营企业在生产经营活动中享有下列权利：（一）核准登记的字号、名称在规定范围内的专用权；（二）在核准登记的范围内自主经营；（三）依法申请取得生产经营用地的土地使用权；（四）依法招用或者辞退职工；（五）自主决定企业内部机构设置；（六）按照国家价格管理规定，确定商品价格和服务收费标准；（七）订立合同；（八）申请专利、商标注册；（九）与国有企业、集体企业和其他类型的企业平等参与市场竞争；（十）法律、法规赋予的其他权利。
逐项权利核对
-/
def check_2b3f3302ce0d_19 : Rule := ⟨.right, "个体工商户、私营企业在生产经营活动中享有下列权利：", ["核准登记的字号、名称在规定范围内的专用权", "在核准登记的范围内自主经营", "依法申请取得生产经营用地的土地使用权", "依法招用或者辞退职工", "自主决定企业内部机构设置", "按照国家价格管理规定，确定商品价格和服务收费标准", "订立合同", "申请专利、商标注册", "与国有企业、集体企业和其他类型的企业平等参与市场竞争", "法律、法规赋予的其他权利"]⟩
theorem rule_2b3f3302ce0d_19 (e : Evidence) (k : Nat) (s : String) (h : check_2b3f3302ce0d_19.items[k]? = some s) :
    (review check_2b3f3302ce0d_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b3f3302ce0d_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2b3f3302ce0d_19 e k s h, applicable check_2b3f3302ce0d_19 e k s h⟩
example : probes check_2b3f3302ce0d_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第十六条（节选）　公共人力资源服务机构应当免费提供下列服务：（一）人力资源供求、市场工资指导价位、职业培训等信息发布；（二）职业介绍、职业指导和就业创业开业指导；（三）就业创业和人才政策法律咨询；（四）对就业困难人员实施就业援助；（五）办理就业登记、失业登记等事务；（六）办理高等学校、中等职业学校、技工学校毕业生接收手续；（七）流动人员人事档案管理；（八）县级以上人民政府确定的其他服务事项。
逐项履行核对
-/
def check_0d5e7ec4a0ea_16 : Rule := ⟨.duty, "公共人力资源服务机构应当免费提供下列服务：", ["人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导和就业创业开业指导", "就业创业和人才政策法律咨询", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "办理高等学校、中等职业学校、技工学校毕业生接收手续", "流动人员人事档案管理", "县级以上人民政府确定的其他服务事项"]⟩
theorem rule_0d5e7ec4a0ea_16 (e : Evidence) (k : Nat) (s : String) (h : check_0d5e7ec4a0ea_16.items[k]? = some s) :
    (review check_0d5e7ec4a0ea_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0d5e7ec4a0ea_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0d5e7ec4a0ea_16 e k s h, applicable check_0d5e7ec4a0ea_16 e k s h⟩
example : probes check_0d5e7ec4a0ea_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十三条（节选）　纠纷当事人在人民调解活动中享有下列权利：（一）自主决定接受、不接受或者退出调解；（二）自主表达意愿，提出要求；（三）要求有关人民调解员回避；（四）委托代理人参与纠纷调解；（五）自愿达成调解协议。
逐项权利核对
-/
def check_5f75d21c9deb_23 : Rule := ⟨.right, "纠纷当事人在人民调解活动中享有下列权利：", ["自主决定接受、不接受或者退出调解", "自主表达意愿，提出要求", "要求有关人民调解员回避", "委托代理人参与纠纷调解", "自愿达成调解协议"]⟩
theorem rule_5f75d21c9deb_23 (e : Evidence) (k : Nat) (s : String) (h : check_5f75d21c9deb_23.items[k]? = some s) :
    (review check_5f75d21c9deb_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5f75d21c9deb_23 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_5f75d21c9deb_23 e k s h, applicable check_5f75d21c9deb_23 e k s h⟩
example : probes check_5f75d21c9deb_23 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十二条（节选）　经营者不得有下列推动商品和服务价格过快、过高上涨的行为：（一）捏造、散布涨价信息，扰乱市场价格秩序；（二）超出正常的存储数量或者存储周期，大量囤积市场供应紧张、价格发生异常波动的商品，经价格主管部门告诫后，仍然囤积的；（三）利用其他手段哄抬价格，推动商品和服务价格过快、过高上涨的。
逐项禁令核对
-/
def check_1a4f310e09fc_12 : Rule := ⟨.prohibition, "经营者不得有下列推动商品和服务价格过快、过高上涨的行为：", ["捏造、散布涨价信息，扰乱市场价格秩序", "超出正常的存储数量或者存储周期，大量囤积市场供应紧张、价格发生异常波动的商品，经价格主管部门告诫后，仍然囤积的", "利用其他手段哄抬价格，推动商品和服务价格过快、过高上涨的"]⟩
theorem rule_1a4f310e09fc_12 (e : Evidence) (k : Nat) (s : String) (h : check_1a4f310e09fc_12.items[k]? = some s) :
    (review check_1a4f310e09fc_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1a4f310e09fc_12 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1a4f310e09fc_12 e k s h, applicable check_1a4f310e09fc_12 e k s h⟩
example : probes check_1a4f310e09fc_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十三条（节选）　经营者不得有下列价格欺诈行为：（一）标价签、价目表等所标示的商品品名、产地、规格、等级、质地、计价单位、价格或者服务项目、收费标准等有关内容与实际不符，并以此为手段诱骗消费者或者其他经营者购买的；（二）对同一商品或者服务，在同一交易场所同时使用多种标价签或者价目表，以低价招徕顾客并以高价结算的；（三）使用欺骗性或者误导性的语言、文字、图片、计量单位等标价，诱导他人与其交易的；（四）标示的市场最低价、出厂价、批发价、特价、极品价等价格标示无依据或者无从比较的；（五）虚构原价、降价原因，虚构优惠折价，谎称降价或者将要提价，诱骗他人购买的；（六）销售处理商品时，不标示处理品及其处理原因、处理价格的；（七）采取价外馈赠方式销售商品和提供服务时，不如实标示馈赠物品的品名、数量，或者馈赠物为假冒伪劣商品的；（八）收购、销售商品和提供服务带有价格附加条件时，不标示或者含糊标示附加条件的；（九）不履行或者不完全履行收购、销售商品和提供服务前的价格承诺，或者将免费服务转为有偿服务的；（十）谎称收购、销售价格高于或者低于其他经营者的收购、销售价格，诱骗消费者或者经营者与其交易的；（十一）采取掺杂、掺假，以假充真，以次充好，短缺数量等手段，使商品和服务的数量、质量与价格不符的；（十二）其他价格欺诈行为。
逐项禁令核对
-/
def check_1a4f310e09fc_13 : Rule := ⟨.prohibition, "经营者不得有下列价格欺诈行为：", ["标价签、价目表等所标示的商品品名、产地、规格、等级、质地、计价单位、价格或者服务项目、收费标准等有关内容与实际不符，并以此为手段诱骗消费者或者其他经营者购买的", "对同一商品或者服务，在同一交易场所同时使用多种标价签或者价目表，以低价招徕顾客并以高价结算的", "使用欺骗性或者误导性的语言、文字、图片、计量单位等标价，诱导他人与其交易的", "标示的市场最低价、出厂价、批发价、特价、极品价等价格标示无依据或者无从比较的", "虚构原价、降价原因，虚构优惠折价，谎称降价或者将要提价，诱骗他人购买的", "销售处理商品时，不标示处理品及其处理原因、处理价格的", "采取价外馈赠方式销售商品和提供服务时，不如实标示馈赠物品的品名、数量，或者馈赠物为假冒伪劣商品的", "收购、销售商品和提供服务带有价格附加条件时，不标示或者含糊标示附加条件的", "不履行或者不完全履行收购、销售商品和提供服务前的价格承诺，或者将免费服务转为有偿服务的", "谎称收购、销售价格高于或者低于其他经营者的收购、销售价格，诱骗消费者或者经营者与其交易的", "采取掺杂、掺假，以假充真，以次充好，短缺数量等手段，使商品和服务的数量、质量与价格不符的", "其他价格欺诈行为"]⟩
theorem rule_1a4f310e09fc_13 (e : Evidence) (k : Nat) (s : String) (h : check_1a4f310e09fc_13.items[k]? = some s) :
    (review check_1a4f310e09fc_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1a4f310e09fc_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1a4f310e09fc_13 e k s h, applicable check_1a4f310e09fc_13 e k s h⟩
example : probes check_1a4f310e09fc_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第三十八条（节选）　价格主管部门应当定期公布下列价格信息：（一）定价目录、听证目录、成本监审目录；（二）政府指导价、政府定价的项目、标准、依据；（三）本地区重要商品和服务的价格信息；（四）其他需要公布的事项。
逐项履行核对
-/
def check_1a4f310e09fc_38 : Rule := ⟨.duty, "价格主管部门应当定期公布下列价格信息：", ["定价目录、听证目录、成本监审目录", "政府指导价、政府定价的项目、标准、依据", "本地区重要商品和服务的价格信息", "其他需要公布的事项"]⟩
theorem rule_1a4f310e09fc_38 (e : Evidence) (k : Nat) (s : String) (h : check_1a4f310e09fc_38.items[k]? = some s) :
    (review check_1a4f310e09fc_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1a4f310e09fc_38 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1a4f310e09fc_38 e k s h, applicable check_1a4f310e09fc_38 e k s h⟩
example : probes check_1a4f310e09fc_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第十三条（节选）　协商代表依法享有下列权利：（一）提出工资集体协商要求并参加协商，监督工资专项集体合同履行；（二）协商过程中享有平等的建议权、陈述权和表决权；（三）有权要求对方提供与协商有关的情况说明和资料；（四）参与工资专项集体合同争议的处理；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_99a20e2e8c05_13 : Rule := ⟨.right, "协商代表依法享有下列权利：", ["提出工资集体协商要求并参加协商，监督工资专项集体合同履行", "协商过程中享有平等的建议权、陈述权和表决权", "有权要求对方提供与协商有关的情况说明和资料", "参与工资专项集体合同争议的处理", "法律、法规规定的其他权利"]⟩
theorem rule_99a20e2e8c05_13 (e : Evidence) (k : Nat) (s : String) (h : check_99a20e2e8c05_13.items[k]? = some s) :
    (review check_99a20e2e8c05_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_99a20e2e8c05_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_99a20e2e8c05_13 e k s h, applicable check_99a20e2e8c05_13 e k s h⟩
example : probes check_99a20e2e8c05_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第十七条（节选）　公路建设资金可以采取下列方式筹集：（一）财政拨款，包括依法征集的公路建设专项资金转为的财政拨款；（二）国内外金融机构或者外国政府贷款、赠款；（三）国内外企业或者其他组织、个人的投资、捐款；（四）依法出让公路收费权的收入；（五）开发、经营公路的公司依法发行股票、公司债券；（六）法律、法规或者国家、省人民政府规定的其他方式。
逐项权限核对
-/
def check_d932bb9df816_17 : Rule := ⟨.option, "公路建设资金可以采取下列方式筹集：", ["财政拨款，包括依法征集的公路建设专项资金转为的财政拨款", "国内外金融机构或者外国政府贷款、赠款", "国内外企业或者其他组织、个人的投资、捐款", "依法出让公路收费权的收入", "开发、经营公路的公司依法发行股票、公司债券", "法律、法规或者国家、省人民政府规定的其他方式"]⟩
theorem rule_d932bb9df816_17 (e : Evidence) (k : Nat) (s : String) (h : check_d932bb9df816_17.items[k]? = some s) :
    (review check_d932bb9df816_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d932bb9df816_17 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_d932bb9df816_17 e k s h, applicable check_d932bb9df816_17 e k s h⟩
example : probes check_d932bb9df816_17 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第九条（节选）　劳动保障行政部门履行下列劳动监察职责：（一）宣传、贯彻执行劳动保障法律、法规；（二）监督检查用人单位遵守劳动保障法律、法规的情况；（三）受理对违反劳动保障法律、法规行为的投诉或者举报；（四）依法纠正和查处违反劳动保障法律、法规的行为；（五）法律、法规规定的其他劳动监察职责。
逐项分工核对
-/
def check_f5b1dab6d0c9_9 : Rule := ⟨.responsibility, "劳动保障行政部门履行下列劳动监察职责：", ["宣传、贯彻执行劳动保障法律、法规", "监督检查用人单位遵守劳动保障法律、法规的情况", "受理对违反劳动保障法律、法规行为的投诉或者举报", "依法纠正和查处违反劳动保障法律、法规的行为", "法律、法规规定的其他劳动监察职责"]⟩
theorem rule_f5b1dab6d0c9_9 (e : Evidence) (k : Nat) (s : String) (h : check_f5b1dab6d0c9_9.items[k]? = some s) :
    (review check_f5b1dab6d0c9_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5b1dab6d0c9_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f5b1dab6d0c9_9 e k s h, applicable check_f5b1dab6d0c9_9 e k s h⟩
example : probes check_f5b1dab6d0c9_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第三十二条（节选）　县级以上人民代表大会常务委员会审议国有资产管理情况报告，应当重点审议下列内容：（一）贯彻落实党中央关于国有资产管理和国有企业改革发展方针政策、重大决策部署和省委工作安排情况；（二）有关法律、法规的实施情况；（三）落实本级人民代表大会常务委员会有关审议意见和决议、决定的情况；（四）各类国有资产规模、结构、分布、表现形式以及资产配置、使用、处置、收益情况；（五）改革完善各类国有资产管理体制情况；（六）企业国有资产（不含金融企业）、金融企业国有资产服务国家战略和地方发展大局，推动国有经济布局和结构调整优化，提升国有经济竞争力、创新力、控制力、影响力、抗风险能力及履行社会责任等情况；（七）行政事业性国有资产保障国家机关和事业单位节约高效履职，增强基本公共服务的可及性和公平性，推进管理标准化、信息化，创新管理运营机制，节约和盘活存量资产，推动共享共用、高效利用，加强绩效管理等情况；（八）国有自然资源资产支持经济社会发展和改善生态环境质量，落实自然资源保护与有效利用、保护生态环境、节能减排等约束性指标，开展自然资源调查与监测、优化国土空间开发格局等情况；（九）国有资本保值增值，防止国有资产流失，加强收益管理、薪酬管理，规范国有资本运作，加强国有企业对外投资管理、国有产权交易监管，加强境外资产管理等情况；（十）人民代表大会监督、审计监督等发现的突出问题及整改落实情况；（十一）依法依规推进国有资产管理公开透明情况；（十二）其他与国有资产管理有关的重要情况。
逐项履行核对
-/
def check_b507347d699a_32 : Rule := ⟨.duty, "县级以上人民代表大会常务委员会审议国有资产管理情况报告，应当重点审议下列内容：", ["贯彻落实党中央关于国有资产管理和国有企业改革发展方针政策、重大决策部署和省委工作安排情况", "有关法律、法规的实施情况", "落实本级人民代表大会常务委员会有关审议意见和决议、决定的情况", "各类国有资产规模、结构、分布、表现形式以及资产配置、使用、处置、收益情况", "改革完善各类国有资产管理体制情况", "企业国有资产（不含金融企业）、金融企业国有资产服务国家战略和地方发展大局，推动国有经济布局和结构调整优化，提升国有经济竞争力、创新力、控制力、影响力、抗风险能力及履行社会责任等情况", "行政事业性国有资产保障国家机关和事业单位节约高效履职，增强基本公共服务的可及性和公平性，推进管理标准化、信息化，创新管理运营机制，节约和盘活存量资产，推动共享共用、高效利用，加强绩效管理等情况", "国有自然资源资产支持经济社会发展和改善生态环境质量，落实自然资源保护与有效利用、保护生态环境、节能减排等约束性指标，开展自然资源调查与监测、优化国土空间开发格局等情况", "国有资本保值增值，防止国有资产流失，加强收益管理、薪酬管理，规范国有资本运作，加强国有企业对外投资管理、国有产权交易监管，加强境外资产管理等情况", "人民代表大会监督、审计监督等发现的突出问题及整改落实情况", "依法依规推进国有资产管理公开透明情况", "其他与国有资产管理有关的重要情况"]⟩
theorem rule_b507347d699a_32 (e : Evidence) (k : Nat) (s : String) (h : check_b507347d699a_32.items[k]? = some s) :
    (review check_b507347d699a_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b507347d699a_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b507347d699a_32 e k s h, applicable check_b507347d699a_32 e k s h⟩
example : probes check_b507347d699a_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第十四条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）根据自己的意愿和时间、能力等条件，选择参加志愿服务活动，有权拒绝参加与志愿服务无关的活动；（三）接受与志愿服务有关的知识和技能培训；（四）对志愿服务组织的工作提出批评、意见和建议；（五）获得所参加志愿服务活动的相关信息和必要的物质、安全保障；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_9a8640773da2_14 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "根据自己的意愿和时间、能力等条件，选择参加志愿服务活动，有权拒绝参加与志愿服务无关的活动", "接受与志愿服务有关的知识和技能培训", "对志愿服务组织的工作提出批评、意见和建议", "获得所参加志愿服务活动的相关信息和必要的物质、安全保障", "法律、法规规定的其他权利"]⟩
theorem rule_9a8640773da2_14 (e : Evidence) (k : Nat) (s : String) (h : check_9a8640773da2_14.items[k]? = some s) :
    (review check_9a8640773da2_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9a8640773da2_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_9a8640773da2_14 e k s h, applicable check_9a8640773da2_14 e k s h⟩
example : probes check_9a8640773da2_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第四十条（节选）　省水行政主管部门应当定期发布全省水土保持生态环境监测公报，公报内容包括下列事项：（一）水土流失类型、面积、强度、分布状况和变化趋势；（二）水土流失造成的危害；（三）水土流失预防和治理情况。
逐项履行核对
-/
def check_882d21ad74e2_40 : Rule := ⟨.duty, "省水行政主管部门应当定期发布全省水土保持生态环境监测公报，公报内容包括下列事项：", ["水土流失类型、面积、强度、分布状况和变化趋势", "水土流失造成的危害", "水土流失预防和治理情况"]⟩
theorem rule_882d21ad74e2_40 (e : Evidence) (k : Nat) (s : String) (h : check_882d21ad74e2_40.items[k]? = some s) :
    (review check_882d21ad74e2_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_882d21ad74e2_40 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_882d21ad74e2_40 e k s h, applicable check_882d21ad74e2_40 e k s h⟩
example : probes check_882d21ad74e2_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第十七条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）法律咨询；（二）代拟法律文书；（三）刑事辩护与代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_2567c2f6331b_17 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["法律咨询", "代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_2567c2f6331b_17 (e : Evidence) (k : Nat) (s : String) (h : check_2567c2f6331b_17.items[k]? = some s) :
    (review check_2567c2f6331b_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2567c2f6331b_17 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_2567c2f6331b_17 e k s h, applicable check_2567c2f6331b_17 e k s h⟩
example : probes check_2567c2f6331b_17 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十四条（节选）　经营者在向消费者提供商品或者服务中，不得有下列损害消费者利益的情形：（一）销售的商品或者提供的服务不符合保障人身、财产安全要求；（二）销售失效、变质的商品；（三）销售伪造产地、伪造或者冒用他人的厂名、厂址、篡改生产日期或者保质期的商品；（四）销售伪造或者冒用认证标志等质量标志的商品；（五）销售的商品或者提供的服务侵犯他人注册商标专用权；（六）销售伪造或者冒用知名商品特有的名称、包装、装潢的商品；（七）侵害消费者个人信息依法得到保护的权利的。
逐项禁令核对
-/
def check_79513a30ca8f_34 : Rule := ⟨.prohibition, "经营者在向消费者提供商品或者服务中，不得有下列损害消费者利益的情形：", ["销售的商品或者提供的服务不符合保障人身、财产安全要求", "销售失效、变质的商品", "销售伪造产地、伪造或者冒用他人的厂名、厂址、篡改生产日期或者保质期的商品", "销售伪造或者冒用认证标志等质量标志的商品", "销售的商品或者提供的服务侵犯他人注册商标专用权", "销售伪造或者冒用知名商品特有的名称、包装、装潢的商品", "侵害消费者个人信息依法得到保护的权利的"]⟩
theorem rule_79513a30ca8f_34 (e : Evidence) (k : Nat) (s : String) (h : check_79513a30ca8f_34.items[k]? = some s) :
    (review check_79513a30ca8f_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_79513a30ca8f_34 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_79513a30ca8f_34 e k s h, applicable check_79513a30ca8f_34 e k s h⟩
example : probes check_79513a30ca8f_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第三十九条（节选）　煤炭、石油、天然气开发单位应当加强对作业区域地质环境的动态监测，采取下列措施防止发生地面沉降、塌陷、开裂等地质灾害：（一）对勘探、开采遗留的探槽、探井、钻孔、巷道等进行安全封闭或者回填；（二）对露天采场、排土场的边坡和其他危岩体进行削坡、整修并实施防灾处理。
逐项履行核对
-/
def check_92a292533651_39 : Rule := ⟨.duty, "煤炭、石油、天然气开发单位应当加强对作业区域地质环境的动态监测，采取下列措施防止发生地面沉降、塌陷、开裂等地质灾害：", ["对勘探、开采遗留的探槽、探井、钻孔、巷道等进行安全封闭或者回填", "对露天采场、排土场的边坡和其他危岩体进行削坡、整修并实施防灾处理"]⟩
theorem rule_92a292533651_39 (e : Evidence) (k : Nat) (s : String) (h : check_92a292533651_39.items[k]? = some s) :
    (review check_92a292533651_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_92a292533651_39 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_92a292533651_39 e k s h, applicable check_92a292533651_39 e k s h⟩
example : probes check_92a292533651_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十八条（节选）　科普工作者享有下列权利：（一）依法创办科普组织，自主开展活动；（二）申请科普项目经费，接受有关科普工作、科普项目的捐赠、资助；（三）创作科普作品，参加学术交流；（四）按照有关规定，接受专业技术职称评聘，享受相应待遇；（五）依法创办从事科普活动的经济实体，开展有偿服务；（六）接受继续教育和专业技术培训；（七）对科普工作提出意见和建议；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_e3264b2340ff_18 : Rule := ⟨.right, "科普工作者享有下列权利：", ["依法创办科普组织，自主开展活动", "申请科普项目经费，接受有关科普工作、科普项目的捐赠、资助", "创作科普作品，参加学术交流", "按照有关规定，接受专业技术职称评聘，享受相应待遇", "依法创办从事科普活动的经济实体，开展有偿服务", "接受继续教育和专业技术培训", "对科普工作提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_e3264b2340ff_18 (e : Evidence) (k : Nat) (s : String) (h : check_e3264b2340ff_18.items[k]? = some s) :
    (review check_e3264b2340ff_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e3264b2340ff_18 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e3264b2340ff_18 e k s h, applicable check_e3264b2340ff_18 e k s h⟩
example : probes check_e3264b2340ff_18 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第十九条（节选）　省人民政府及其财政部门、价格主管部门不得设立或者批准设立下列行政事业性收费项目：（一）专门面向农民的；（二）部门和单位自行规定颁发证照或者强制要求公民、法人或者其他组织参加各种评比、考试、培训活动的；（三）与已设立或者批准设立的收费项目重复交叉的；（四）与明令公布取消的收费项目相类似的；（五）法律、法规、规章和国务院及其财政部门、价格主管部门规定禁止收费的。
逐项禁令核对
-/
def check_3a6329e2eed0_19 : Rule := ⟨.prohibition, "省人民政府及其财政部门、价格主管部门不得设立或者批准设立下列行政事业性收费项目：", ["专门面向农民的", "部门和单位自行规定颁发证照或者强制要求公民、法人或者其他组织参加各种评比、考试、培训活动的", "与已设立或者批准设立的收费项目重复交叉的", "与明令公布取消的收费项目相类似的", "法律、法规、规章和国务院及其财政部门、价格主管部门规定禁止收费的"]⟩
theorem rule_3a6329e2eed0_19 (e : Evidence) (k : Nat) (s : String) (h : check_3a6329e2eed0_19.items[k]? = some s) :
    (review check_3a6329e2eed0_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a6329e2eed0_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3a6329e2eed0_19 e k s h, applicable check_3a6329e2eed0_19 e k s h⟩
example : probes check_3a6329e2eed0_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第九条（节选）　行政执法监督机关对行政执法工作情况开展经常性监督，可以运用下列方式：（一）组织开展对行政执法工作的检查；（二）组织开展特定领域、区域行政执法监督；（三）听取行政执法工作情况报告；（四）组织开展行政执法案卷评查；（五）对行政执法工作情况进行统计分析和监测研判；（六）组织开展行政执法评议考核和行政执法社会评价；（七）对行政执法工作问题进行核查督办；（八）对行政执法工作存在的问题予以通报；（九）与监督事项相适应的其他行政执法监督方式。
逐项权限核对
-/
def check_7a14496b584e_9 : Rule := ⟨.option, "行政执法监督机关对行政执法工作情况开展经常性监督，可以运用下列方式：", ["组织开展对行政执法工作的检查", "组织开展特定领域、区域行政执法监督", "听取行政执法工作情况报告", "组织开展行政执法案卷评查", "对行政执法工作情况进行统计分析和监测研判", "组织开展行政执法评议考核和行政执法社会评价", "对行政执法工作问题进行核查督办", "对行政执法工作存在的问题予以通报", "与监督事项相适应的其他行政执法监督方式"]⟩
theorem rule_7a14496b584e_9 (e : Evidence) (k : Nat) (s : String) (h : check_7a14496b584e_9.items[k]? = some s) :
    (review check_7a14496b584e_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7a14496b584e_9 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_7a14496b584e_9 e k s h, applicable check_7a14496b584e_9 e k s h⟩
example : probes check_7a14496b584e_9 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二十一条（节选）　质量检验机构及其工作人员不得以行政管理部门设置、授权或者确认的质量检验机构名义实施下列行为：（一）以各种方式向社会推荐产品；（二）组织产品评比、排序、挂牌或者颁发优质标志等活动；（三）以对产品进行监制、监销等方式参与产品经营活动。
逐项禁令核对
-/
def check_de5a51cdc7f9_21 : Rule := ⟨.prohibition, "质量检验机构及其工作人员不得以行政管理部门设置、授权或者确认的质量检验机构名义实施下列行为：", ["以各种方式向社会推荐产品", "组织产品评比、排序、挂牌或者颁发优质标志等活动", "以对产品进行监制、监销等方式参与产品经营活动"]⟩
theorem rule_de5a51cdc7f9_21 (e : Evidence) (k : Nat) (s : String) (h : check_de5a51cdc7f9_21.items[k]? = some s) :
    (review check_de5a51cdc7f9_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_de5a51cdc7f9_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_de5a51cdc7f9_21 e k s h, applicable check_de5a51cdc7f9_21 e k s h⟩
example : probes check_de5a51cdc7f9_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第二十六条（节选）　非物质文化遗产代表性传承人享有下列权利：（一）开展展示技艺、讲学以及艺术创作、学术研究等传播活动；（二）选择传承对象;（三）依法使用有关原始资料、实物、场所等；（四）获得县级以上人民政府规定的代表性传承人补助费；（五）提出非物质文化遗产保护工作的意见、建议;（六）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_cd97ca87bbe7_26 : Rule := ⟨.right, "非物质文化遗产代表性传承人享有下列权利：", ["开展展示技艺、讲学以及艺术创作、学术研究等传播活动", "选择传承对象", "依法使用有关原始资料、实物、场所等", "获得县级以上人民政府规定的代表性传承人补助费", "提出非物质文化遗产保护工作的意见、建议", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_cd97ca87bbe7_26 (e : Evidence) (k : Nat) (s : String) (h : check_cd97ca87bbe7_26.items[k]? = some s) :
    (review check_cd97ca87bbe7_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cd97ca87bbe7_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_cd97ca87bbe7_26 e k s h, applicable check_cd97ca87bbe7_26 e k s h⟩
example : probes check_cd97ca87bbe7_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
