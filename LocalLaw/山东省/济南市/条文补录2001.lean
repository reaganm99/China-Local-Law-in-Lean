import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第二十二条（节选）　国有企业、国有控股企业职工代表大会行使下列职权：（一）听取和审议企业的经营方针，发展规划，年度计划，企业财务会计报告，重大投资计划，职工培训计划，业务招待费使用情况以及履行集体合同等情况的报告，并提出意见和建议；（二）审议企业提出的工资调整方案，奖金分配方案，劳动安全卫生和女职工劳动保护措施，企业改革、改制方案，企业重组、兼并、破产以及重要的规章制度；（三）审议通过或者否决集体合同草案、工资集体协议草案；（四）审议决定职工福利基金、困难职工救助办法以及有关职工生活福利的重大事项；（五）评议、监督企业高级和中级管理人员，提出奖惩建议；（六）选举、罢免职工董事、职工监事和参加平等协商的职工方代表；（七）依照法律、法规规定，或者经企业与企业工会协商确定需要由职工代表大会行使的其他职权。
清单职权适用
-/
def check_441b8cf717e2_22 : Rule := ⟨.power, "国有企业、国有控股企业职工代表大会行使下列职权：", ["听取和审议企业的经营方针，发展规划，年度计划，企业财务会计报告，重大投资计划，职工培训计划，业务招待费使用情况以及履行集体合同等情况的报告，并提出意见和建议", "审议企业提出的工资调整方案，奖金分配方案，劳动安全卫生和女职工劳动保护措施，企业改革、改制方案，企业重组、兼并、破产以及重要的规章制度", "审议通过或者否决集体合同草案、工资集体协议草案", "审议决定职工福利基金、困难职工救助办法以及有关职工生活福利的重大事项", "评议、监督企业高级和中级管理人员，提出奖惩建议", "选举、罢免职工董事、职工监事和参加平等协商的职工方代表", "依照法律、法规规定，或者经企业与企业工会协商确定需要由职工代表大会行使的其他职权"]⟩
theorem rule_441b8cf717e2_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_441b8cf717e2_22.items[k]? = some s) (a : eligible e s) :
    review check_441b8cf717e2_22 e (k+1) = resolve .power (e.acted s) :=
  applicable check_441b8cf717e2_22 e k s h a
example : tests check_441b8cf717e2_22 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第三十九条（节选）　国有企业和国有控股企业、集体企业实行厂务公开，除公开本条例第二十二条、第二十三条职权规定的内容外，还应当公开下列事项：（一）企业投资和生产经营重大决策方案，重大技术改造方案等重大决策事项；（二）年度生产经营目标及完成情况，经济担保，大额资金使用和大额资产处置情况，工程建设项目的招标和投标，大宗物资采购供应，产品销售和盈亏情况，承包租赁合同执行情况，企业内部经济责任制落实情况等生产经营管理重要事项；（三）劳动法律法规的执行，劳动合同的签订和履行，职工提薪晋级、奖罚与福利，职工养老、医疗、工伤、失业、生育等社会保障基金缴纳情况，职工招聘，专业技术职称的评聘，评优选先的条件、数量和结果，职工购房、售房的政策和住房公积金管理以及企业公积金和公益金的使用方案等涉及职工切身利益的重大事项；（四）企业中层领导人员、重要岗位人员的选聘和任用情况，企业业务招待费用使用情况，企业领导人员工资（年薪）、奖金、兼职、补贴、住房、用车、通讯工具使用情况，出国出境费用支出情况，以及与企业管理机构组成人员廉洁自律有关的重要事项。
清单义务适用
-/
def check_441b8cf717e2_39 : Rule := ⟨.duty, "国有企业和国有控股企业、集体企业实行厂务公开，除公开本条例第二十二条、第二十三条职权规定的内容外，还应当公开下列事项：", ["企业投资和生产经营重大决策方案，重大技术改造方案等重大决策事项", "年度生产经营目标及完成情况，经济担保，大额资金使用和大额资产处置情况，工程建设项目的招标和投标，大宗物资采购供应，产品销售和盈亏情况，承包租赁合同执行情况，企业内部经济责任制落实情况等生产经营管理重要事项", "劳动法律法规的执行，劳动合同的签订和履行，职工提薪晋级、奖罚与福利，职工养老、医疗、工伤、失业、生育等社会保障基金缴纳情况，职工招聘，专业技术职称的评聘，评优选先的条件、数量和结果，职工购房、售房的政策和住房公积金管理以及企业公积金和公益金的使用方案等涉及职工切身利益的重大事项", "企业中层领导人员、重要岗位人员的选聘和任用情况，企业业务招待费用使用情况，企业领导人员工资（年薪）、奖金、兼职、补贴、住房、用车、通讯工具使用情况，出国出境费用支出情况，以及与企业管理机构组成人员廉洁自律有关的重要事项"]⟩
theorem rule_441b8cf717e2_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_441b8cf717e2_39.items[k]? = some s) (a : eligible e s) :
    review check_441b8cf717e2_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_441b8cf717e2_39 e k s h a
example : tests check_441b8cf717e2_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第十六条（节选）　老年人凭合法有效证件可享受下列优待：（一）到医院就医优先；（二）进入公园免购门票；（三）进入文化宫、俱乐部、图书馆、博物馆、科技馆、美术馆等公共文化娱乐和体育健身场所，购买门票实行半价；（四）乘坐车、船等公共交通工具，优先进站、检票、上下车（船）；（五）免费使用收费公共厕所；（六）法律、法规规定的其他优待。
清单权利适用
-/
def check_a7c6648bb08a_16 : Rule := ⟨.right, "老年人凭合法有效证件可享受下列优待：", ["到医院就医优先", "进入公园免购门票", "进入文化宫、俱乐部、图书馆、博物馆、科技馆、美术馆等公共文化娱乐和体育健身场所，购买门票实行半价", "乘坐车、船等公共交通工具，优先进站、检票、上下车（船）", "免费使用收费公共厕所", "法律、法规规定的其他优待"]⟩
theorem rule_a7c6648bb08a_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_a7c6648bb08a_16.items[k]? = some s) (a : eligible e s) :
    review check_a7c6648bb08a_16 e (k+1) = resolve .right (e.acted s) :=
  applicable check_a7c6648bb08a_16 e k s h a
example : tests check_a7c6648bb08a_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第三十七条（节选）　禁止下列盗用城市公共供水的行为：（一）未经供水单位同意在城市公共供水管道及附属设施上直接装泵抽水；（二）绕越结算水表用水；（三）拆除、伪造、开启结算水表防盗装置用水；（四）致使结算水表停滞、失灵、逆行；（五）非法充值后用水；（六）隐瞒或者改变用水性质；（七）其他盗用城市公共供水的行为。
清单禁止适用
-/
def check_9af1d8333214_37 : Rule := ⟨.prohibition, "禁止下列盗用城市公共供水的行为：", ["未经供水单位同意在城市公共供水管道及附属设施上直接装泵抽水", "绕越结算水表用水", "拆除、伪造、开启结算水表防盗装置用水", "致使结算水表停滞、失灵、逆行", "非法充值后用水", "隐瞒或者改变用水性质", "其他盗用城市公共供水的行为"]⟩
theorem rule_9af1d8333214_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_9af1d8333214_37.items[k]? = some s) (a : eligible e s) :
    review check_9af1d8333214_37 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_9af1d8333214_37 e k s h a
example : tests check_9af1d8333214_37 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十二条（节选）　物业权利人在城市更新活动中，享有以下权利：（一）提出更新需求和建议；（二）依法或者按照约定享有城市更新项目经营权和收益权；（三）对城市更新实施过程享有知情权、参与权、表达权和监督权；（四）法律、法规规定的其他权利。
清单权利适用
-/
def check_ee104240cedd_12 : Rule := ⟨.right, "物业权利人在城市更新活动中，享有以下权利：", ["提出更新需求和建议", "依法或者按照约定享有城市更新项目经营权和收益权", "对城市更新实施过程享有知情权、参与权、表达权和监督权", "法律、法规规定的其他权利"]⟩
theorem rule_ee104240cedd_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_ee104240cedd_12.items[k]? = some s) (a : eligible e s) :
    review check_ee104240cedd_12 e (k+1) = resolve .right (e.acted s) :=
  applicable check_ee104240cedd_12 e k s h a
example : tests check_ee104240cedd_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十三条（节选）　物业权利人在城市更新活动中，应当遵守以下规定：（一）配合有关部门组织开展的城市更新相关现状调查、意愿调查等工作，提供相关资料；（二）执行经本人同意或者业主共同决定报有关部门依法审查通过的实施方案，做好配合工作；（三）法律、法规规定的其他义务。
清单义务适用
-/
def check_ee104240cedd_13 : Rule := ⟨.duty, "物业权利人在城市更新活动中，应当遵守以下规定：", ["配合有关部门组织开展的城市更新相关现状调查、意愿调查等工作，提供相关资料", "执行经本人同意或者业主共同决定报有关部门依法审查通过的实施方案，做好配合工作", "法律、法规规定的其他义务"]⟩
theorem rule_ee104240cedd_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_ee104240cedd_13.items[k]? = some s) (a : eligible e s) :
    review check_ee104240cedd_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ee104240cedd_13 e k s h a
example : tests check_ee104240cedd_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十四条（节选）　开展城市更新活动，应当遵守以下要求：（一）提升建筑安全性能，持续改善建筑功能，提升人居环境品质；（二）落实城市风貌管控要求，优化城市设计，保护传承历史文化，彰显“山泉湖河城”特色风貌；（三）优先补齐市政基础设施、公共服务设施等民生短板，完善区域功能；（四）落实韧性城市建设要求，完善公共安全设施，提高城市安全水平和防范重大风险能力；（五）盘活各类低效闲置资源，推动存量资源提质增效，促进产业转型升级；（六）落实绿色低碳发展要求，提升建筑能效水平，发挥绿色建筑集约发展效应；（七）推进城市生态空间修复和环境治理，提升城市生态环境品质；（八）落实无障碍环境建设要求，推进全龄友好型城市建设；（九）推动数字技术创新与集成应用，提升智慧城市建设管理水平；（十）国家、省、市规定的其他要求。
清单义务适用
-/
def check_ee104240cedd_14 : Rule := ⟨.duty, "开展城市更新活动，应当遵守以下要求：", ["提升建筑安全性能，持续改善建筑功能，提升人居环境品质", "落实城市风貌管控要求，优化城市设计，保护传承历史文化，彰显“山泉湖河城”特色风貌", "优先补齐市政基础设施、公共服务设施等民生短板，完善区域功能", "落实韧性城市建设要求，完善公共安全设施，提高城市安全水平和防范重大风险能力", "盘活各类低效闲置资源，推动存量资源提质增效，促进产业转型升级", "落实绿色低碳发展要求，提升建筑能效水平，发挥绿色建筑集约发展效应", "推进城市生态空间修复和环境治理，提升城市生态环境品质", "落实无障碍环境建设要求，推进全龄友好型城市建设", "推动数字技术创新与集成应用，提升智慧城市建设管理水平", "国家、省、市规定的其他要求"]⟩
theorem rule_ee104240cedd_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_ee104240cedd_14.items[k]? = some s) (a : eligible e s) :
    review check_ee104240cedd_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ee104240cedd_14 e k s h a
example : tests check_ee104240cedd_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第三十七条（节选）　城市轨道交通经营单位应当设置下列服务设施：（一）设置城市轨道交通指引导向、换乘指示、安全疏散等标志；（二）为残障、行动不便等人群提供无障碍乘车服务设施；（三）在换乘站、客流量较大的车站设置乘客候车座椅、母婴和儿童服务场所或者设施；（四）在列车车厢内为老、弱、病、残、孕和携带婴幼儿的乘客设置专座；（五）在车站内配备急救设施设备；（六）法律、法规规定的其他服务设施。
清单义务适用
-/
def check_43b306a64e48_37 : Rule := ⟨.duty, "城市轨道交通经营单位应当设置下列服务设施：", ["设置城市轨道交通指引导向、换乘指示、安全疏散等标志", "为残障、行动不便等人群提供无障碍乘车服务设施", "在换乘站、客流量较大的车站设置乘客候车座椅、母婴和儿童服务场所或者设施", "在列车车厢内为老、弱、病、残、孕和携带婴幼儿的乘客设置专座", "在车站内配备急救设施设备", "法律、法规规定的其他服务设施"]⟩
theorem rule_43b306a64e48_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_43b306a64e48_37.items[k]? = some s) (a : eligible e s) :
    review check_43b306a64e48_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_43b306a64e48_37 e k s h a
example : tests check_43b306a64e48_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第九条（节选）　志愿者应当履行以下义务：（一）履行志愿服务承诺；（二）尊重志愿服务对象的意愿，不得损害志愿服务对象的合法权益；（三）不得向志愿服务对象收取或者变相收取报酬；（四）在服务期间不得接受志愿服务对象的捐赠；（五）不得以志愿者身份从事营利性活动；（六）维护志愿者和志愿服务组织的形象和声誉。
清单义务适用
-/
def check_11dc18d790f9_9 : Rule := ⟨.duty, "志愿者应当履行以下义务：", ["履行志愿服务承诺", "尊重志愿服务对象的意愿，不得损害志愿服务对象的合法权益", "不得向志愿服务对象收取或者变相收取报酬", "在服务期间不得接受志愿服务对象的捐赠", "不得以志愿者身份从事营利性活动", "维护志愿者和志愿服务组织的形象和声誉"]⟩
theorem rule_11dc18d790f9_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_11dc18d790f9_9.items[k]? = some s) (a : eligible e s) :
    review check_11dc18d790f9_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_11dc18d790f9_9 e k s h a
example : tests check_11dc18d790f9_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第十条（节选）　志愿者享有以下权利：（一）参加志愿服务活动；（二）参加与志愿服务有关的培训；（三）对志愿服务组织的工作提出建议、批评并进行监督；（四）请求志愿服务组织帮助解决在志愿服务活动中遇到的困难；（五）有困难时优先获得志愿服务；（六）自愿退出志愿服务组织。
清单权利适用
-/
def check_11dc18d790f9_10 : Rule := ⟨.right, "志愿者享有以下权利：", ["参加志愿服务活动", "参加与志愿服务有关的培训", "对志愿服务组织的工作提出建议、批评并进行监督", "请求志愿服务组织帮助解决在志愿服务活动中遇到的困难", "有困难时优先获得志愿服务", "自愿退出志愿服务组织"]⟩
theorem rule_11dc18d790f9_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_11dc18d790f9_10.items[k]? = some s) (a : eligible e s) :
    review check_11dc18d790f9_10 e (k+1) = resolve .right (e.acted s) :=
  applicable check_11dc18d790f9_10 e k s h a
example : tests check_11dc18d790f9_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第十五条（节选）　单位申请办理养犬初始登记，应当提交下列材料或者复印件：（一）单位统一社会信用代码证或者营业执照；（二）饲养犬只的地点和犬笼、犬舍等管理设施的书面材料；（三）犬只用途、种类、数量的书面材料以及犬只照片；（四）安全管理制度和专职驯养人员名单；（五）犬只免疫证明。
清单义务适用
-/
def check_d8558067ceb3_15 : Rule := ⟨.duty, "单位申请办理养犬初始登记，应当提交下列材料或者复印件：", ["单位统一社会信用代码证或者营业执照", "饲养犬只的地点和犬笼、犬舍等管理设施的书面材料", "犬只用途、种类、数量的书面材料以及犬只照片", "安全管理制度和专职驯养人员名单", "犬只免疫证明"]⟩
theorem rule_d8558067ceb3_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_d8558067ceb3_15.items[k]? = some s) (a : eligible e s) :
    review check_d8558067ceb3_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d8558067ceb3_15 e k s h a
example : tests check_d8558067ceb3_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十七条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守物业管理区域内物业共有部分使用以及公共秩序、公共安全和环境卫生维护等方面的法律法规规定；（二）遵守（临时）管理规约、业主大会议事规则；（三）执行业主对共同决定事项的决定和业主大会作出的决定；（四）按照物业服务合同约定交纳物业服务费；（五）按照国家有关规定交存住宅专项维修资金；（六）依法配合物业服务人执行政府依法实施的应急处置措施；（七）履行其承担的房屋安全使用责任。
清单义务适用
-/
def check_6a0924ef5b6d_17 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守物业管理区域内物业共有部分使用以及公共秩序、公共安全和环境卫生维护等方面的法律法规规定", "遵守（临时）管理规约、业主大会议事规则", "执行业主对共同决定事项的决定和业主大会作出的决定", "按照物业服务合同约定交纳物业服务费", "按照国家有关规定交存住宅专项维修资金", "依法配合物业服务人执行政府依法实施的应急处置措施", "履行其承担的房屋安全使用责任"]⟩
theorem rule_6a0924ef5b6d_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a0924ef5b6d_17.items[k]? = some s) (a : eligible e s) :
    review check_6a0924ef5b6d_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a0924ef5b6d_17 e k s h a
example : tests check_6a0924ef5b6d_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十四条（节选）　管理责任人应当遵守下列规定：（一）建立生活垃圾分类投放日常管理制度，公示生活垃圾的投放时间、地点和投放要求；（二）在责任范围内对生活垃圾分类投放工作进行宣传、引导，指导、督促投放人按照生活垃圾分类标准投放；（三）按照相关规定设置生活垃圾分类收集容器，并保持收集容器完好和整洁。
清单义务适用
-/
def check_5792722dfe78_24 : Rule := ⟨.duty, "管理责任人应当遵守下列规定：", ["建立生活垃圾分类投放日常管理制度，公示生活垃圾的投放时间、地点和投放要求", "在责任范围内对生活垃圾分类投放工作进行宣传、引导，指导、督促投放人按照生活垃圾分类标准投放", "按照相关规定设置生活垃圾分类收集容器，并保持收集容器完好和整洁"]⟩
theorem rule_5792722dfe78_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_5792722dfe78_24.items[k]? = some s) (a : eligible e s) :
    review check_5792722dfe78_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5792722dfe78_24 e k s h a
example : tests check_5792722dfe78_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十二条（节选）　用水单位应当采取以下措施加强用水管理：（一）建立节约用水管理制度，明确管理部门和责任人，开展节约用水宣传和培训工作；（二）建立用水原始记录和台账，接受城乡水务主管部门的核查；（三）安装和使用检定合格的计量设施，有两个以上水源、两类以上不同用途用水或者两个以上用水单元的，在取水口和分水口分别安装用水计量设施；（四）加强用水计量设施、节水设施、器具的管理和维护，保持正常运行和使用，出现故障及时修复。
清单义务适用
-/
def check_284707f7a9b2_22 : Rule := ⟨.duty, "用水单位应当采取以下措施加强用水管理：", ["建立节约用水管理制度，明确管理部门和责任人，开展节约用水宣传和培训工作", "建立用水原始记录和台账，接受城乡水务主管部门的核查", "安装和使用检定合格的计量设施，有两个以上水源、两类以上不同用途用水或者两个以上用水单元的，在取水口和分水口分别安装用水计量设施", "加强用水计量设施、节水设施、器具的管理和维护，保持正常运行和使用，出现故障及时修复"]⟩
theorem rule_284707f7a9b2_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_284707f7a9b2_22.items[k]? = some s) (a : eligible e s) :
    review check_284707f7a9b2_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_284707f7a9b2_22 e k s h a
example : tests check_284707f7a9b2_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第十二条（节选）　市急救中心承担下列职责：（一）负责对全市急救站的统一组织、指挥、调度；（二）实行院前医疗急救二十四小时受理呼救制度，收集、处理和储存院前医疗急救信息；（三）承担院前医疗急救任务，参与重大社会活动院前医疗急救保障工作和重大突发事件的应急医疗救援工作；（四）承担全市院前医疗急救人员业务培训，组织开展群众性自救、互救知识的宣传教育和公益性培训；（五）公布急救站的名称、地址、急救车数量、急救车牌号等相关信息；（六）组织开展急救医学科研及学术交流；（七）法律、法规规定的其他职责。
清单职责适用
-/
def check_cbf5d8cc7190_12 : Rule := ⟨.responsibility, "市急救中心承担下列职责：", ["负责对全市急救站的统一组织、指挥、调度", "实行院前医疗急救二十四小时受理呼救制度，收集、处理和储存院前医疗急救信息", "承担院前医疗急救任务，参与重大社会活动院前医疗急救保障工作和重大突发事件的应急医疗救援工作", "承担全市院前医疗急救人员业务培训，组织开展群众性自救、互救知识的宣传教育和公益性培训", "公布急救站的名称、地址、急救车数量、急救车牌号等相关信息", "组织开展急救医学科研及学术交流", "法律、法规规定的其他职责"]⟩
theorem rule_cbf5d8cc7190_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_cbf5d8cc7190_12.items[k]? = some s) (a : eligible e s) :
    review check_cbf5d8cc7190_12 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_cbf5d8cc7190_12 e k s h a
example : tests check_cbf5d8cc7190_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第十五条（节选）　急救站承担下列工作：（一）服从市急救中心的指挥、调度，承担指定的院前医疗急救任务；（二）实行院前医疗急救二十四小时值班制度；（三）落实院前医疗急救管理制度，执行院前医疗急救操作规范。
清单职责适用
-/
def check_cbf5d8cc7190_15 : Rule := ⟨.responsibility, "急救站承担下列工作：", ["服从市急救中心的指挥、调度，承担指定的院前医疗急救任务", "实行院前医疗急救二十四小时值班制度", "落实院前医疗急救管理制度，执行院前医疗急救操作规范"]⟩
theorem rule_cbf5d8cc7190_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_cbf5d8cc7190_15.items[k]? = some s) (a : eligible e s) :
    review check_cbf5d8cc7190_15 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_cbf5d8cc7190_15 e k s h a
example : tests check_cbf5d8cc7190_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
