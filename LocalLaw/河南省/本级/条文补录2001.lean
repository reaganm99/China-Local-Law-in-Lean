import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十条（节选）　在自贸试验区内可以实行下列跨境投融资便利化措施：（一）发展跨境融资租赁服务，鼓励自贸试验区内企业采用融资租赁方式开拓国际市场和引进国外先进设备，自贸试验区内金融租赁公司、融资租赁公司在向境内承租人办理融资租赁业务时，可以按规定以外币形式收取租金；（二）自贸试验区内企业从境外募集的资金，可以依法自主用于自贸试验区内以及境外的经营投资活动；（三）自贸试验区内符合条件的金融机构从境外募集的资金及其提供跨境服务取得的收入，可以依法自主用于区内以及境外的经营投资活动；（四）自贸试验区内符合条件的单位和个人按照规定可以双向投资于境内外证券市场；（五）自贸试验区内企业的境外母公司可以按照规定在境内发行人民币债券；（六）自贸试验区内银行业金融机构基于真实需求和审慎原则，可以按照规定向境外机构和境外项目发放人民币贷款，满足企业的海外投资、项目建设、工程承包、大型设备出口等融资需求。
清单许可适用
-/
def check_47349151b751_30 : Rule := ⟨.option, "在自贸试验区内可以实行下列跨境投融资便利化措施：", ["发展跨境融资租赁服务，鼓励自贸试验区内企业采用融资租赁方式开拓国际市场和引进国外先进设备，自贸试验区内金融租赁公司、融资租赁公司在向境内承租人办理融资租赁业务时，可以按规定以外币形式收取租金", "自贸试验区内企业从境外募集的资金，可以依法自主用于自贸试验区内以及境外的经营投资活动", "自贸试验区内符合条件的金融机构从境外募集的资金及其提供跨境服务取得的收入，可以依法自主用于区内以及境外的经营投资活动", "自贸试验区内符合条件的单位和个人按照规定可以双向投资于境内外证券市场", "自贸试验区内企业的境外母公司可以按照规定在境内发行人民币债券", "自贸试验区内银行业金融机构基于真实需求和审慎原则，可以按照规定向境外机构和境外项目发放人民币贷款，满足企业的海外投资、项目建设、工程承包、大型设备出口等融资需求"]⟩
theorem rule_47349151b751_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_47349151b751_30.items[k]? = some s) (a : eligible e s) :
    review check_47349151b751_30 e (k+1) = resolve .option (e.acted s) :=
  applicable check_47349151b751_30 e k s h a
example : tests check_47349151b751_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第六条（节选）　中原农谷管理委员会（以下简称中原农谷管委会）作为省人民政府派出机关，履行以下职责：（一）组织实施中原农谷发展规划、具体计划；（二）负责中原农谷资源统筹、种业聚集、科技创新、产业培育、招才引智、招商引资、项目建设、国土空间规划实施监督等管理工作；（三）经依法授权或者委托，行使省人民政府及其有关部门的行政审批权限；（四）探索建立有利于科技创新推动现代农业发展的对外交流合作、先行先试的体制机制；（五）省人民政府赋予的其他职责。
清单职责适用
-/
def check_1fe9cc259ca2_6 : Rule := ⟨.responsibility, "中原农谷管理委员会（以下简称中原农谷管委会）作为省人民政府派出机关，履行以下职责：", ["组织实施中原农谷发展规划、具体计划", "负责中原农谷资源统筹、种业聚集、科技创新、产业培育、招才引智、招商引资、项目建设、国土空间规划实施监督等管理工作", "经依法授权或者委托，行使省人民政府及其有关部门的行政审批权限", "探索建立有利于科技创新推动现代农业发展的对外交流合作、先行先试的体制机制", "省人民政府赋予的其他职责"]⟩
theorem rule_1fe9cc259ca2_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_1fe9cc259ca2_6.items[k]? = some s) (a : eligible e s) :
    review check_1fe9cc259ca2_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_1fe9cc259ca2_6 e k s h a
example : tests check_1fe9cc259ca2_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第三条（节选）　乡镇人民代表大会主席团在筹备、召集和主持本级人民代表大会会议的时候，负责下列工作：（一）确定会议召开日期；（二）决定列席会议人员名单；（三）通过代表资格的审查报告，确认代表的资格或者确定代表的当选无效；（四）拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提出主席团成员建议名单、代表资格审查委员会成员建议名单，提请代表大会审议通过；（五）决定代表联名提出的议案是否列入代表大会会议议程；（六）依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单；（七）决定对质询案的处理和将罢免案提请大会审议；（八）提出各项决议、决定草案，提请代表大会审议和表决；（九）组织本级人民代表大会选举产生的国家工作人员进行宪法宣誓。
清单职责适用
-/
def check_5e05bcc8fbce_3 : Rule := ⟨.responsibility, "乡镇人民代表大会主席团在筹备、召集和主持本级人民代表大会会议的时候，负责下列工作：", ["确定会议召开日期", "决定列席会议人员名单", "通过代表资格的审查报告，确认代表的资格或者确定代表的当选无效", "拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提出主席团成员建议名单、代表资格审查委员会成员建议名单，提请代表大会审议通过", "决定代表联名提出的议案是否列入代表大会会议议程", "依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单", "决定对质询案的处理和将罢免案提请大会审议", "提出各项决议、决定草案，提请代表大会审议和表决", "组织本级人民代表大会选举产生的国家工作人员进行宪法宣誓"]⟩
theorem rule_5e05bcc8fbce_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_5e05bcc8fbce_3.items[k]? = some s) (a : eligible e s) :
    review check_5e05bcc8fbce_3 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_5e05bcc8fbce_3 e k s h a
example : tests check_5e05bcc8fbce_3 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第九条（节选）　提请、报告省人大常委会决定的重大事项的议案、报告，应当包括以下主要内容：（一）重大事项的基本情况；（二）相关的法律、法规、规章、政策依据；（三）重大事项的决策方案；（四）各方面对重大事项的意见及协商情况；（五）省人大常委会认为应当提供的其他材料。
清单义务适用
-/
def check_3f32698cdd79_9 : Rule := ⟨.duty, "提请、报告省人大常委会决定的重大事项的议案、报告，应当包括以下主要内容：", ["重大事项的基本情况", "相关的法律、法规、规章、政策依据", "重大事项的决策方案", "各方面对重大事项的意见及协商情况", "省人大常委会认为应当提供的其他材料"]⟩
theorem rule_3f32698cdd79_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f32698cdd79_9.items[k]? = some s) (a : eligible e s) :
    review check_3f32698cdd79_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f32698cdd79_9 e k s h a
example : tests check_3f32698cdd79_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十八条（节选）　对逾期不执行处罚决定的单位和个人，价格监督检查机构可以采取下列措施：（一）到期不缴纳罚款的，每日按罚款数额的百分之三加处罚款；（二）到期不缴纳违法所得的，每日按违法所得数额的千分之三加收滞纳金；（三）申请人民法院强制执行。
清单许可适用
-/
def check_36cc2c82e290_28 : Rule := ⟨.option, "对逾期不执行处罚决定的单位和个人，价格监督检查机构可以采取下列措施：", ["到期不缴纳罚款的，每日按罚款数额的百分之三加处罚款", "到期不缴纳违法所得的，每日按违法所得数额的千分之三加收滞纳金", "申请人民法院强制执行"]⟩
theorem rule_36cc2c82e290_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_36cc2c82e290_28.items[k]? = some s) (a : eligible e s) :
    review check_36cc2c82e290_28 e (k+1) = resolve .option (e.acted s) :=
  applicable check_36cc2c82e290_28 e k s h a
example : tests check_36cc2c82e290_28 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第十条（节选）　双方协商代表应当具备以下条件：（一）遵纪守法，公道正派；（二）熟悉本企业的基本情况；（三）了解相关法律政策，具有一定的文化水平和协调能力。
清单义务适用
-/
def check_1cd99d1303c2_10 : Rule := ⟨.duty, "双方协商代表应当具备以下条件：", ["遵纪守法，公道正派", "熟悉本企业的基本情况", "了解相关法律政策，具有一定的文化水平和协调能力"]⟩
theorem rule_1cd99d1303c2_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_1cd99d1303c2_10.items[k]? = some s) (a : eligible e s) :
    review check_1cd99d1303c2_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1cd99d1303c2_10 e k s h a
example : tests check_1cd99d1303c2_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第九条（节选）　国有企业的职工（代表）大会依法行使下列职权：（一）听取和审议经理（厂长）工作报告、财务预决算报告、企业章程草案、长远规划、年度计划、基本建设方案、重大技术改造方案、经营责任制方案、企业改制方案、职工培训计划、企业负责人廉洁自律情况报告以及经济责任审计结果报告，提出意见和建议；（二）审议通过集体合同草案、劳动合同方案、职工奖惩办法、经济责任制考核办法、安全生产、劳动保护措施、职业病防治和职工安置方案；（三）审议决定有关职工生活福利方面的重大事项，对住房公积金和职工养老、失业、工伤、医疗、生育等社会保险费的缴纳情况进行监督；（四）评选推荐劳动模范；（五）评议企业中层以上管理人员履行职责和廉洁自律情况；（六）选举、罢免职工董事、职工监事和参加平等协商的职工代表，审议其提请的重要事项；（七）法律、法规规定的其他事项。
清单职权适用
-/
def check_f0fc8ef0cdff_9 : Rule := ⟨.power, "国有企业的职工（代表）大会依法行使下列职权：", ["听取和审议经理（厂长）工作报告、财务预决算报告、企业章程草案、长远规划、年度计划、基本建设方案、重大技术改造方案、经营责任制方案、企业改制方案、职工培训计划、企业负责人廉洁自律情况报告以及经济责任审计结果报告，提出意见和建议", "审议通过集体合同草案、劳动合同方案、职工奖惩办法、经济责任制考核办法、安全生产、劳动保护措施、职业病防治和职工安置方案", "审议决定有关职工生活福利方面的重大事项，对住房公积金和职工养老、失业、工伤、医疗、生育等社会保险费的缴纳情况进行监督", "评选推荐劳动模范", "评议企业中层以上管理人员履行职责和廉洁自律情况", "选举、罢免职工董事、职工监事和参加平等协商的职工代表，审议其提请的重要事项", "法律、法规规定的其他事项"]⟩
theorem rule_f0fc8ef0cdff_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0fc8ef0cdff_9.items[k]? = some s) (a : eligible e s) :
    review check_f0fc8ef0cdff_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_f0fc8ef0cdff_9 e k s h a
example : tests check_f0fc8ef0cdff_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第十六条（节选）　职工代表享有以下权利：（一）对企业经营管理状况有知情权，在职工代表大会上，有选举权、被选举权和表决权，并有权参与对企业管理人员的质询；（二）参加职工代表大会及其工作机构组织的活动，闭会期间对企业执行职工代表大会决议和提案落实情况进行监督；（三）职工代表在劳动合同期内企业确需与其解除劳动合同的，应当事先征求本企业工会的意见；（四）因参加职工代表大会及其工作机构组织的活动而占用生产（工作）时间的，其工资和其他福利待遇不变。
清单权利适用
-/
def check_f0fc8ef0cdff_16 : Rule := ⟨.right, "职工代表享有以下权利：", ["对企业经营管理状况有知情权，在职工代表大会上，有选举权、被选举权和表决权，并有权参与对企业管理人员的质询", "参加职工代表大会及其工作机构组织的活动，闭会期间对企业执行职工代表大会决议和提案落实情况进行监督", "职工代表在劳动合同期内企业确需与其解除劳动合同的，应当事先征求本企业工会的意见", "因参加职工代表大会及其工作机构组织的活动而占用生产（工作）时间的，其工资和其他福利待遇不变"]⟩
theorem rule_f0fc8ef0cdff_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0fc8ef0cdff_16.items[k]? = some s) (a : eligible e s) :
    review check_f0fc8ef0cdff_16 e (k+1) = resolve .right (e.acted s) :=
  applicable check_f0fc8ef0cdff_16 e k s h a
example : tests check_f0fc8ef0cdff_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第十七条（节选）　职工代表履行以下义务：（一）遵守国家法律、法规、政策和企业的规章制度；（二）代表职工合法权益，如实反映职工的意见和要求，每年向本选举单位述职，并接受评议；（三）参与企业职工代表大会组织的各项活动，执行职工代表大会的决议，做好职工代表大会交办的各项工作；（四）保守企业的商业和技术秘密。
清单义务适用
-/
def check_f0fc8ef0cdff_17 : Rule := ⟨.duty, "职工代表履行以下义务：", ["遵守国家法律、法规、政策和企业的规章制度", "代表职工合法权益，如实反映职工的意见和要求，每年向本选举单位述职，并接受评议", "参与企业职工代表大会组织的各项活动，执行职工代表大会的决议，做好职工代表大会交办的各项工作", "保守企业的商业和技术秘密"]⟩
theorem rule_f0fc8ef0cdff_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0fc8ef0cdff_17.items[k]? = some s) (a : eligible e s) :
    review check_f0fc8ef0cdff_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0fc8ef0cdff_17 e k s h a
example : tests check_f0fc8ef0cdff_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第二十六条（节选）　国有、集体企业实行厂务公开，应当公开下列事项：（一）企业发展规划，投资、生产经营重大决策方案；（二）企业改革、改制方案，兼并、破产方案，职工裁员、分流、安置方案；（三）年度生产经营目标及其完成情况，财务预决算、贷款、担保、大额资金使用情况，工程建设项目的招标投标、大宗物资采购供应、产品销售和盈亏情况，承包租赁合同执行情况；（四）企业内部经济责任制落实情况，重要制度的制定情况；（五）集体合同、劳动合同的签订和履行情况；（六）职工提薪、晋级、工资奖金分配、奖励与福利情况，住房公积金以及职工养老、失业、工伤、医疗、生育等社会保险费缴纳情况；（七）职工招聘，技术职称的评聘情况，评选先进的条件、步骤、数量和结果；（八）企业公积金使用方案及使用情况，职工培训计划，安全生产、劳动保护、职业病防治情况；（九）企业民主评议中层以上管理人员情况，中层管理人员、重要岗位人员的选聘和任用情况；（十）企业管理人员廉洁自律规定执行情况，工资收入（年薪）、兼职、住房、用车情况，出国出境人员费用支出情况；（十一）企业招待费使用情况；（十二）职工（代表）大会决定公开的其他事项。
清单义务适用
-/
def check_f0fc8ef0cdff_26 : Rule := ⟨.duty, "国有、集体企业实行厂务公开，应当公开下列事项：", ["企业发展规划，投资、生产经营重大决策方案", "企业改革、改制方案，兼并、破产方案，职工裁员、分流、安置方案", "年度生产经营目标及其完成情况，财务预决算、贷款、担保、大额资金使用情况，工程建设项目的招标投标、大宗物资采购供应、产品销售和盈亏情况，承包租赁合同执行情况", "企业内部经济责任制落实情况，重要制度的制定情况", "集体合同、劳动合同的签订和履行情况", "职工提薪、晋级、工资奖金分配、奖励与福利情况，住房公积金以及职工养老、失业、工伤、医疗、生育等社会保险费缴纳情况", "职工招聘，技术职称的评聘情况，评选先进的条件、步骤、数量和结果", "企业公积金使用方案及使用情况，职工培训计划，安全生产、劳动保护、职业病防治情况", "企业民主评议中层以上管理人员情况，中层管理人员、重要岗位人员的选聘和任用情况", "企业管理人员廉洁自律规定执行情况，工资收入（年薪）、兼职、住房、用车情况，出国出境人员费用支出情况", "企业招待费使用情况", "职工（代表）大会决定公开的其他事项"]⟩
theorem rule_f0fc8ef0cdff_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0fc8ef0cdff_26.items[k]? = some s) (a : eligible e s) :
    review check_f0fc8ef0cdff_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0fc8ef0cdff_26 e k s h a
example : tests check_f0fc8ef0cdff_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第二十七条（节选）　非公有制企业应当公开下列事项：（一）企业制订的规章制度；（二）处分和处理职工的情况及理由；（三）住房公积金和职工养老、失业、工伤、医疗、生育等社会保险费的缴纳情况；（四）安全生产、劳动保护、职业病防治情况；（五）劳动合同、集体合同和工资集体协议的签订、续订、变更和履行情况；（六）企业、工会和职工（代表）协商同意需要公开的其他事项；（七）其他涉及职工切身利益的企业法定义务的履行情况。
清单义务适用
-/
def check_f0fc8ef0cdff_27 : Rule := ⟨.duty, "非公有制企业应当公开下列事项：", ["企业制订的规章制度", "处分和处理职工的情况及理由", "住房公积金和职工养老、失业、工伤、医疗、生育等社会保险费的缴纳情况", "安全生产、劳动保护、职业病防治情况", "劳动合同、集体合同和工资集体协议的签订、续订、变更和履行情况", "企业、工会和职工（代表）协商同意需要公开的其他事项", "其他涉及职工切身利益的企业法定义务的履行情况"]⟩
theorem rule_f0fc8ef0cdff_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0fc8ef0cdff_27.items[k]? = some s) (a : eligible e s) :
    review check_f0fc8ef0cdff_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0fc8ef0cdff_27 e k s h a
example : tests check_f0fc8ef0cdff_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第二十条（节选）　农民专业合作社成员账户除记载法律规定的内容外，还应当记载下列内容：（一）国家财政直接补助形成的财产平均量化给该成员的份额；（二）他人捐赠形成的财产平均量化给该成员的份额；（三）成员从本社得到的盈余返还和剩余盈余分配等内容。
清单义务适用
-/
def check_7d6005b5c16f_20 : Rule := ⟨.duty, "农民专业合作社成员账户除记载法律规定的内容外，还应当记载下列内容：", ["国家财政直接补助形成的财产平均量化给该成员的份额", "他人捐赠形成的财产平均量化给该成员的份额", "成员从本社得到的盈余返还和剩余盈余分配等内容"]⟩
theorem rule_7d6005b5c16f_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_7d6005b5c16f_20.items[k]? = some s) (a : eligible e s) :
    review check_7d6005b5c16f_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7d6005b5c16f_20 e k s h a
example : tests check_7d6005b5c16f_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十一条（节选）　编制历史文化名城保护规划应当符合以下要求：（一）保持和延续历史文化名城的格局、风貌特征，保护文物古迹，继承传统文化；（二）根据历史文化遗存的性质、形态、分布和空间环境等特点，确定保护原则和工作重点，保护和利用人文资源；（三）对于具有传统风貌的商业区、手工业区、民居以及其他古迹区整体规划保护；（四）保护重要革命遗址，弘扬革命传统；（五）历史文化名城保护与经济、社会发展和人文、生态环境相协调。
清单义务适用
-/
def check_053fc9e6f8cb_11 : Rule := ⟨.duty, "编制历史文化名城保护规划应当符合以下要求：", ["保持和延续历史文化名城的格局、风貌特征，保护文物古迹，继承传统文化", "根据历史文化遗存的性质、形态、分布和空间环境等特点，确定保护原则和工作重点，保护和利用人文资源", "对于具有传统风貌的商业区、手工业区、民居以及其他古迹区整体规划保护", "保护重要革命遗址，弘扬革命传统", "历史文化名城保护与经济、社会发展和人文、生态环境相协调"]⟩
theorem rule_053fc9e6f8cb_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_053fc9e6f8cb_11.items[k]? = some s) (a : eligible e s) :
    review check_053fc9e6f8cb_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_053fc9e6f8cb_11 e k s h a
example : tests check_053fc9e6f8cb_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十七条（节选）　监督检查部门在监督检查不正当竞争行为时，有权行使下列职权：（一）按照规定程序询问被检查的经营者、利害关系人、证明人，并要求提供证据材料或者与不正当竞争行为有关的资料；（二）查询、复制与不正当竞争行为有关的协议、账册、单据、文件、记录、业务函电和其他资料；（三）检查与本条例第六条、第七条和第八条规定的不正当竞争行为有关的财物，必要时县级以上监督检查部门可以责令被检查的经营者说明该商品的来源、数量，并可以书面形式责令其暂停销售，听候检查。
清单职权适用
-/
def check_3f887d66067d_27 : Rule := ⟨.power, "监督检查部门在监督检查不正当竞争行为时，有权行使下列职权：", ["按照规定程序询问被检查的经营者、利害关系人、证明人，并要求提供证据材料或者与不正当竞争行为有关的资料", "查询、复制与不正当竞争行为有关的协议、账册、单据、文件、记录、业务函电和其他资料", "检查与本条例第六条、第七条和第八条规定的不正当竞争行为有关的财物，必要时县级以上监督检查部门可以责令被检查的经营者说明该商品的来源、数量，并可以书面形式责令其暂停销售，听候检查"]⟩
theorem rule_3f887d66067d_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f887d66067d_27.items[k]? = some s) (a : eligible e s) :
    review check_3f887d66067d_27 e (k+1) = resolve .power (e.acted s) :=
  applicable check_3f887d66067d_27 e k s h a
example : tests check_3f887d66067d_27 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第八条（节选）　民营科技企业应当遵守法律、法规，服从和维护国家利益，履行下列义务：（一）依法经营和纳税；（二）保守国家秘密；（三）不损害社会公共利益，不侵害他人合法权益；（四）履行依法订立的合同；（五）保证产品质量和服务质量，对用户和消费者负责，不生产经营伪劣产品，不以虚假技术、信息等欺骗用户和消费者；（六）完善环境保护措施；（七）办理职工医疗、失业、养老等社会保险；（八）建立健全劳动安全保护、职业病防治等制度；（九）保障工会依法活动，维护职工合法权益；（十）接受政府及有关部门的管理、指导和监督。
清单义务适用
-/
def check_dbcb42a5546b_8 : Rule := ⟨.duty, "民营科技企业应当遵守法律、法规，服从和维护国家利益，履行下列义务：", ["依法经营和纳税", "保守国家秘密", "不损害社会公共利益，不侵害他人合法权益", "履行依法订立的合同", "保证产品质量和服务质量，对用户和消费者负责，不生产经营伪劣产品，不以虚假技术、信息等欺骗用户和消费者", "完善环境保护措施", "办理职工医疗、失业、养老等社会保险", "建立健全劳动安全保护、职业病防治等制度", "保障工会依法活动，维护职工合法权益", "接受政府及有关部门的管理、指导和监督"]⟩
theorem rule_dbcb42a5546b_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_dbcb42a5546b_8.items[k]? = some s) (a : eligible e s) :
    review check_dbcb42a5546b_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dbcb42a5546b_8 e k s h a
example : tests check_dbcb42a5546b_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第十条（节选）　发展规划应当包含以下主要内容：（一）发展环境分析；（二）指导思想；（三）主要目标、指标；（四）重大战略任务、重大政策举措、重大工程项目；（五）规划实施的保障。
清单义务适用
-/
def check_d8803f276de1_10 : Rule := ⟨.duty, "发展规划应当包含以下主要内容：", ["发展环境分析", "指导思想", "主要目标、指标", "重大战略任务、重大政策举措、重大工程项目", "规划实施的保障"]⟩
theorem rule_d8803f276de1_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_d8803f276de1_10.items[k]? = some s) (a : eligible e s) :
    review check_d8803f276de1_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d8803f276de1_10 e k s h a
example : tests check_d8803f276de1_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第四十二条（节选）　对严格管控类农用地地块，县级以上人民政府农业农村、林业主管部门应当采取下列风险管控措施：（一）提出划定特定农产品禁止生产区域的建议，报本级人民政府批准后实施；（二）按照规定开展土壤和农产品协同监测与评价；（三）对农民、农民专业合作社及其他农业生产经营主体进行技术指导和培训；（四）其他风险管控措施。
清单义务适用
-/
def check_e299141fd178_42 : Rule := ⟨.duty, "对严格管控类农用地地块，县级以上人民政府农业农村、林业主管部门应当采取下列风险管控措施：", ["提出划定特定农产品禁止生产区域的建议，报本级人民政府批准后实施", "按照规定开展土壤和农产品协同监测与评价", "对农民、农民专业合作社及其他农业生产经营主体进行技术指导和培训", "其他风险管控措施"]⟩
theorem rule_e299141fd178_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_e299141fd178_42.items[k]? = some s) (a : eligible e s) :
    review check_e299141fd178_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e299141fd178_42 e k s h a
example : tests check_e299141fd178_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第七条（节选）　省地方铁路管理机构行使下列管理职责：（一）贯彻执行国家和本省铁路管理法律、法规、规章和方针政策；（二）会同有关部门制定地方铁路发展规划，组织进行地方铁路建设，负责协调与有关部门或外省地方铁路的衔接问题；（三）制定地方铁路技术管理规程和运营业务管理规则；（四）对地方铁路以及与其接轨的铁路专用线和专用铁路进行行业管理，并对直属企业实行统一管理；（五）受省人民政府的委托管理地方铁路国有资产和地方铁路建设发展基金；（六）维护地方铁路建设和运营秩序，保障乘客和货物运输安全；（七）国家和省人民政府授权或委托的其他行政管理职责。
清单职责适用
-/
def check_0a94fb1f6351_7 : Rule := ⟨.responsibility, "省地方铁路管理机构行使下列管理职责：", ["贯彻执行国家和本省铁路管理法律、法规、规章和方针政策", "会同有关部门制定地方铁路发展规划，组织进行地方铁路建设，负责协调与有关部门或外省地方铁路的衔接问题", "制定地方铁路技术管理规程和运营业务管理规则", "对地方铁路以及与其接轨的铁路专用线和专用铁路进行行业管理，并对直属企业实行统一管理", "受省人民政府的委托管理地方铁路国有资产和地方铁路建设发展基金", "维护地方铁路建设和运营秩序，保障乘客和货物运输安全", "国家和省人民政府授权或委托的其他行政管理职责"]⟩
theorem rule_0a94fb1f6351_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_0a94fb1f6351_7.items[k]? = some s) (a : eligible e s) :
    review check_0a94fb1f6351_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_0a94fb1f6351_7 e k s h a
example : tests check_0a94fb1f6351_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十四条（节选）　土地使用者转让土地使用权，必须符合下列规定：（一）按合同约定支付全部出让金，取得土地使用权；（二）持有土地使用证。
清单义务适用
-/
def check_169e13b00238_24 : Rule := ⟨.duty, "土地使用者转让土地使用权，必须符合下列规定：", ["按合同约定支付全部出让金，取得土地使用权", "持有土地使用证"]⟩
theorem rule_169e13b00238_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_169e13b00238_24.items[k]? = some s) (a : eligible e s) :
    review check_169e13b00238_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_169e13b00238_24 e k s h a
example : tests check_169e13b00238_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第四十九条（节选）　生产经营单位应当依法履行下列应急救援职责：（一）编制生产安全事故应急救援预案，与所在地县级以上人民政府组织制定的生产安全事故应急救援预案相衔接；（二）配备必要的应急救援设备和器材；（三）对生产经营活动中容易发生生产安全事故的区域和环节进行监控；（四）在作业区域设置紧急避险救生设施；（五）组织开展应急预案培训；（六）每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练。
清单义务适用
-/
def check_7112b0c8b543_49 : Rule := ⟨.duty, "生产经营单位应当依法履行下列应急救援职责：", ["编制生产安全事故应急救援预案，与所在地县级以上人民政府组织制定的生产安全事故应急救援预案相衔接", "配备必要的应急救援设备和器材", "对生产经营活动中容易发生生产安全事故的区域和环节进行监控", "在作业区域设置紧急避险救生设施", "组织开展应急预案培训", "每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练"]⟩
theorem rule_7112b0c8b543_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_7112b0c8b543_49.items[k]? = some s) (a : eligible e s) :
    review check_7112b0c8b543_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7112b0c8b543_49 e k s h a
example : tests check_7112b0c8b543_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十二条（节选）　在直接选举人民代表大会代表时，应当做好以下准备工作：（一）在选举日前五日，各选区应当再次公布选举日期、时间、地点；（二）认真核实选民人数，对选民名单有变化的，应当及时补正、公布；（三）在选举日因故不能参加投票的选民，各选区应当事先逐人登记，澄清委托投票人数；（四）在流动票箱投票的选民，各选区应当事先逐人登记，澄清流动票箱投票选民人数；（五）统一印制选票，选票上正式代表候选人名单以姓名笔划为序；（六）制作票箱，布置好投票站或者选举大会会场，并设立秘密写票处；（七）组织、酝酿投票选举的监票人员和计票人员，确定投票选举的工作人员，代表候选人的近亲属不得担任监票人、计票人。
清单义务适用
-/
def check_e172c3ca7463_42 : Rule := ⟨.duty, "在直接选举人民代表大会代表时，应当做好以下准备工作：", ["在选举日前五日，各选区应当再次公布选举日期、时间、地点", "认真核实选民人数，对选民名单有变化的，应当及时补正、公布", "在选举日因故不能参加投票的选民，各选区应当事先逐人登记，澄清委托投票人数", "在流动票箱投票的选民，各选区应当事先逐人登记，澄清流动票箱投票选民人数", "统一印制选票，选票上正式代表候选人名单以姓名笔划为序", "制作票箱，布置好投票站或者选举大会会场，并设立秘密写票处", "组织、酝酿投票选举的监票人员和计票人员，确定投票选举的工作人员，代表候选人的近亲属不得担任监票人、计票人"]⟩
theorem rule_e172c3ca7463_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_e172c3ca7463_42.items[k]? = some s) (a : eligible e s) :
    review check_e172c3ca7463_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e172c3ca7463_42 e k s h a
example : tests check_e172c3ca7463_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二十八条（节选）　居民会议行使下列职权：（一）听取和审议居民委员会的工作报告和工作计划；（二）听取和审议居民委员会财务收支情况的报告；（三）评议居民委员会成员的工作；（四）制定或者修改居民自治章程、居民公约；（五）讨论决定其他涉及全体居民利益的重要事项。
清单职权适用
-/
def check_d2dd28b37cc8_28 : Rule := ⟨.power, "居民会议行使下列职权：", ["听取和审议居民委员会的工作报告和工作计划", "听取和审议居民委员会财务收支情况的报告", "评议居民委员会成员的工作", "制定或者修改居民自治章程、居民公约", "讨论决定其他涉及全体居民利益的重要事项"]⟩
theorem rule_d2dd28b37cc8_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_d2dd28b37cc8_28.items[k]? = some s) (a : eligible e s) :
    review check_d2dd28b37cc8_28 e (k+1) = resolve .power (e.acted s) :=
  applicable check_d2dd28b37cc8_28 e k s h a
example : tests check_d2dd28b37cc8_28 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五条（节选）　省人民政府有关行政监督部门在各自的职责范围内依法履行以下职责：（一）监督必须招标的项目按法定的招标方式招标；（二）监督必须招标的项目按规定程序招标；（三）查处招标投标活动中违法行为；（四）依法应当履行的其他职责。
清单职责适用
-/
def check_25a91bd07b24_5 : Rule := ⟨.responsibility, "省人民政府有关行政监督部门在各自的职责范围内依法履行以下职责：", ["监督必须招标的项目按法定的招标方式招标", "监督必须招标的项目按规定程序招标", "查处招标投标活动中违法行为", "依法应当履行的其他职责"]⟩
theorem rule_25a91bd07b24_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_25a91bd07b24_5.items[k]? = some s) (a : eligible e s) :
    review check_25a91bd07b24_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_25a91bd07b24_5 e k s h a
example : tests check_25a91bd07b24_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十八条（节选）　招标文件应当载明以下内容：（一）招标人的名称和住所；（二）项目的名称和招标内容；（三）项目的资金来源和落实情况；（四）项目的数量、规模或工程项目的建设地点；（五）项目的完成期限；（六）项目的技术要求和质量要求；（七）对投标人的资格要求；（八）投标文件递交的地点和截止时间；（九）投标报价要求；（十）评标标准和方法；（十一）投标有效期限；（十二）投标文件的正副本数量；（十三）合同的主要条款；（十四）开标的时间和地点；（十五）需要载明的其他事项。
清单义务适用
-/
def check_25a91bd07b24_28 : Rule := ⟨.duty, "招标文件应当载明以下内容：", ["招标人的名称和住所", "项目的名称和招标内容", "项目的资金来源和落实情况", "项目的数量、规模或工程项目的建设地点", "项目的完成期限", "项目的技术要求和质量要求", "对投标人的资格要求", "投标文件递交的地点和截止时间", "投标报价要求", "评标标准和方法", "投标有效期限", "投标文件的正副本数量", "合同的主要条款", "开标的时间和地点", "需要载明的其他事项"]⟩
theorem rule_25a91bd07b24_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_25a91bd07b24_28.items[k]? = some s) (a : eligible e s) :
    review check_25a91bd07b24_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_25a91bd07b24_28 e k s h a
example : tests check_25a91bd07b24_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第十七条（节选）　志愿服务组织应当履行以下职责：（一）制定志愿服务计划，组织实施志愿服务活动；（二）负责志愿者的招募、注册、评价、激励等工作；（三）对志愿者进行志愿服务知识、技能培训和安全教育；（四）为志愿者参与志愿服务活动提供必要的物质条件和安全保障，解决志愿者在志愿服务过程中遇到的实际困难，维护志愿者的合法权益；（五）为志愿者及时、无偿、如实出具志愿服务记录证明；（六）依法筹集、管理和使用志愿服务经费、物资等；（七）组织开展志愿服务的宣传、合作与交流活动；（八）法律、法规和志愿服务组织章程规定的其他职责。
清单义务适用
-/
def check_e57ef731a3a7_17 : Rule := ⟨.duty, "志愿服务组织应当履行以下职责：", ["制定志愿服务计划，组织实施志愿服务活动", "负责志愿者的招募、注册、评价、激励等工作", "对志愿者进行志愿服务知识、技能培训和安全教育", "为志愿者参与志愿服务活动提供必要的物质条件和安全保障，解决志愿者在志愿服务过程中遇到的实际困难，维护志愿者的合法权益", "为志愿者及时、无偿、如实出具志愿服务记录证明", "依法筹集、管理和使用志愿服务经费、物资等", "组织开展志愿服务的宣传、合作与交流活动", "法律、法规和志愿服务组织章程规定的其他职责"]⟩
theorem rule_e57ef731a3a7_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_e57ef731a3a7_17.items[k]? = some s) (a : eligible e s) :
    review check_e57ef731a3a7_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e57ef731a3a7_17 e k s h a
example : tests check_e57ef731a3a7_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第十二条（节选）　政府投资建设项目审计可以采取下列方式：（一）审计机关直接审计；（二）审计机关授权下级审计机关审计；（三）审计机关委托具有法定资质的社会中介机构审计。
清单许可适用
-/
def check_53c7c4463d2e_12 : Rule := ⟨.option, "政府投资建设项目审计可以采取下列方式：", ["审计机关直接审计", "审计机关授权下级审计机关审计", "审计机关委托具有法定资质的社会中介机构审计"]⟩
theorem rule_53c7c4463d2e_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_53c7c4463d2e_12.items[k]? = some s) (a : eligible e s) :
    review check_53c7c4463d2e_12 e (k+1) = resolve .option (e.acted s) :=
  applicable check_53c7c4463d2e_12 e k s h a
example : tests check_53c7c4463d2e_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十四条（节选）　旅游经营者应当履行下列安全管理责任：（一）建立健全安全管理制度，设立安全管理机构，落实管理责任，制定安全预案，配置安全设施设备并定期检查维修；（二）对旅游从业人员开展应急救助技能培训；（三）对具有危险性的旅游区域和游览项目设立明显的提示说明和警示标识，并采取必要防护措施；（四）对可能发生危及旅游者人身、财物安全的情形，及时提醒游客；（五）不得开放县级以上人民政府有关部门已作出高风险安全警示的景区或者设施；（六）法律、法规规定的其他安全管理责任。
清单义务适用
-/
def check_3a12a0ee0679_74 : Rule := ⟨.duty, "旅游经营者应当履行下列安全管理责任：", ["建立健全安全管理制度，设立安全管理机构，落实管理责任，制定安全预案，配置安全设施设备并定期检查维修", "对旅游从业人员开展应急救助技能培训", "对具有危险性的旅游区域和游览项目设立明显的提示说明和警示标识，并采取必要防护措施", "对可能发生危及旅游者人身、财物安全的情形，及时提醒游客", "不得开放县级以上人民政府有关部门已作出高风险安全警示的景区或者设施", "法律、法规规定的其他安全管理责任"]⟩
theorem rule_3a12a0ee0679_74 (e : Evidence) (k : Nat) (s : String)
    (h : check_3a12a0ee0679_74.items[k]? = some s) (a : eligible e s) :
    review check_3a12a0ee0679_74 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3a12a0ee0679_74 e k s h a
example : tests check_3a12a0ee0679_74 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第二十条（节选）　因经济困难申请代理、刑事辩护法律援助的，申请人应当提交以下申请材料：（一）法律援助申请表；（二）居民身份证或者其他有效身份证明，代为申请的还应当提交有代理权的证明；（三）经济困难状况说明材料，或者依法不受经济困难条件限制的证明材料；（四）与所申请法律援助事项有关的其他材料。
清单义务适用
-/
def check_72ee10df47e5_20 : Rule := ⟨.duty, "因经济困难申请代理、刑事辩护法律援助的，申请人应当提交以下申请材料：", ["法律援助申请表", "居民身份证或者其他有效身份证明，代为申请的还应当提交有代理权的证明", "经济困难状况说明材料，或者依法不受经济困难条件限制的证明材料", "与所申请法律援助事项有关的其他材料"]⟩
theorem rule_72ee10df47e5_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_72ee10df47e5_20.items[k]? = some s) (a : eligible e s) :
    review check_72ee10df47e5_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_72ee10df47e5_20 e k s h a
example : tests check_72ee10df47e5_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第十四条（节选）　法律、法规规定的消防安全重点单位除应当履行本条例第十三条规定的职责外，还应当履行下列消防安全职责：（一）确定消防安全管理人，落实消防安全责任；（二）建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；（三）实行每日防火巡查，并建立巡查记录；（四）对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练。
清单义务适用
-/
def check_c61207ddad50_14 : Rule := ⟨.duty, "法律、法规规定的消防安全重点单位除应当履行本条例第十三条规定的职责外，还应当履行下列消防安全职责：", ["确定消防安全管理人，落实消防安全责任", "建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理", "实行每日防火巡查，并建立巡查记录", "对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练"]⟩
theorem rule_c61207ddad50_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_c61207ddad50_14.items[k]? = some s) (a : eligible e s) :
    review check_c61207ddad50_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c61207ddad50_14 e k s h a
example : tests check_c61207ddad50_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第二十一条（节选）　物业管理区域达到成立业主大会条件两个月内，建设单位应当向物业所在地街道办事处、乡镇人民政府报送下列文件资料：（一）物业管理区域证明；（二）业主名册；（三）房屋及建筑物面积清册；（四）建筑规划总平面图；（五）交付使用共用设施设备的证明；（六）物业管理用房配置证明；（七）其他有关的文件资料。
清单义务适用
-/
def check_f97e84ca3def_21 : Rule := ⟨.duty, "物业管理区域达到成立业主大会条件两个月内，建设单位应当向物业所在地街道办事处、乡镇人民政府报送下列文件资料：", ["物业管理区域证明", "业主名册", "房屋及建筑物面积清册", "建筑规划总平面图", "交付使用共用设施设备的证明", "物业管理用房配置证明", "其他有关的文件资料"]⟩
theorem rule_f97e84ca3def_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_f97e84ca3def_21.items[k]? = some s) (a : eligible e s) :
    review check_f97e84ca3def_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f97e84ca3def_21 e k s h a
example : tests check_f97e84ca3def_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第二十七条（节选）　省电信管理机构对电信活动进行监督检查可以采取下列措施：（一）进入电信业务经营者的生产经营场所进行检查和调查取证，查阅、复制与被调查事件有关的电信业务经营者或者从业人员的相关文件和资料；（二）询问当事人和其他有关的单位和个人；（三）向社会公开电信业务经营者的服务质量状况；（四）依法责令停止传输违法信息；（五）法律、行政法规规定的其他措施。
清单许可适用
-/
def check_c2668f00ea28_27 : Rule := ⟨.option, "省电信管理机构对电信活动进行监督检查可以采取下列措施：", ["进入电信业务经营者的生产经营场所进行检查和调查取证，查阅、复制与被调查事件有关的电信业务经营者或者从业人员的相关文件和资料", "询问当事人和其他有关的单位和个人", "向社会公开电信业务经营者的服务质量状况", "依法责令停止传输违法信息", "法律、行政法规规定的其他措施"]⟩
theorem rule_c2668f00ea28_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_c2668f00ea28_27.items[k]? = some s) (a : eligible e s) :
    review check_c2668f00ea28_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_c2668f00ea28_27 e k s h a
example : tests check_c2668f00ea28_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十七条（节选）　盐业行政执法人员依法监督检查盐业违法行为时，行使下列职权：（一）询问案件当事人和证人；（二）检查案件当事人的生产（加工）经营场所、盐产品存放地及运输的涉嫌货物，对违法的盐产品和其生产、加工、运输工具可以扣押或查封；（三）调查案件当事人的行为和有关活动；（四）查阅、复制、扣押与案件活动有关的合同、发票、帐册和其他有关资料。
清单职权适用
-/
def check_8dffd0848354_17 : Rule := ⟨.power, "盐业行政执法人员依法监督检查盐业违法行为时，行使下列职权：", ["询问案件当事人和证人", "检查案件当事人的生产（加工）经营场所、盐产品存放地及运输的涉嫌货物，对违法的盐产品和其生产、加工、运输工具可以扣押或查封", "调查案件当事人的行为和有关活动", "查阅、复制、扣押与案件活动有关的合同、发票、帐册和其他有关资料"]⟩
theorem rule_8dffd0848354_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_8dffd0848354_17.items[k]? = some s) (a : eligible e s) :
    review check_8dffd0848354_17 e (k+1) = resolve .power (e.acted s) :=
  applicable check_8dffd0848354_17 e k s h a
example : tests check_8dffd0848354_17 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第五十四条（节选）　县级以上人民政府有关部门依照职责开展粮食安全监督检查，可以采取下列措施：（一）进入粮食生产经营场所实施现场检查；（二）向有关单位和人员调查了解相关情况；（三）进入涉嫌违法活动的场所调查取证；（四）查阅、复制有关文件、资料、账簿、凭证，对可能被转移、隐匿或者损毁的文件、资料、账簿、凭证、电子设备等予以封存；（五）查封、扣押涉嫌违法活动的场所、设施或者财物；（六）对有关单位的法定代表人、负责人或者其他工作人员进行约谈、询问。
清单许可适用
-/
def check_0ff8642d12ef_54 : Rule := ⟨.option, "县级以上人民政府有关部门依照职责开展粮食安全监督检查，可以采取下列措施：", ["进入粮食生产经营场所实施现场检查", "向有关单位和人员调查了解相关情况", "进入涉嫌违法活动的场所调查取证", "查阅、复制有关文件、资料、账簿、凭证，对可能被转移、隐匿或者损毁的文件、资料、账簿、凭证、电子设备等予以封存", "查封、扣押涉嫌违法活动的场所、设施或者财物", "对有关单位的法定代表人、负责人或者其他工作人员进行约谈、询问"]⟩
theorem rule_0ff8642d12ef_54 (e : Evidence) (k : Nat) (s : String)
    (h : check_0ff8642d12ef_54.items[k]? = some s) (a : eligible e s) :
    review check_0ff8642d12ef_54 e (k+1) = resolve .option (e.acted s) :=
  applicable check_0ff8642d12ef_54 e k s h a
example : tests check_0ff8642d12ef_54 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第三十条（节选）　重点用能单位应当采取下列节能措施：（一）建立能源消费总量和强度控制目标责任制，制定节约和合理利用能源计划，实现能源消费总量和强度控制目标；（二）建立能源计量制度，正确配备、使用能源计量器具，定期开展量值溯源，保证能源计量数据准确可靠；（三）建立能源消耗原始记录和统计台账制度，按照规定报送能源利用状况报告，开展能源审计；（四）设立能源管理岗位，在具有节能专业知识、实际经验以及中级以上技术职称的人员中聘任能源管理负责人，并报发展改革部门备案。
清单义务适用
-/
def check_2c3736ee30c7_30 : Rule := ⟨.duty, "重点用能单位应当采取下列节能措施：", ["建立能源消费总量和强度控制目标责任制，制定节约和合理利用能源计划，实现能源消费总量和强度控制目标", "建立能源计量制度，正确配备、使用能源计量器具，定期开展量值溯源，保证能源计量数据准确可靠", "建立能源消耗原始记录和统计台账制度，按照规定报送能源利用状况报告，开展能源审计", "设立能源管理岗位，在具有节能专业知识、实际经验以及中级以上技术职称的人员中聘任能源管理负责人，并报发展改革部门备案"]⟩
theorem rule_2c3736ee30c7_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_2c3736ee30c7_30.items[k]? = some s) (a : eligible e s) :
    review check_2c3736ee30c7_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2c3736ee30c7_30 e k s h a
example : tests check_2c3736ee30c7_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第四十二条（节选）　行政执法监督机关实施行政执法监督时，可以采取下列措施：（一）查阅、复制、调取行政执法案卷和其他有关材料；（二）询问行政执法人员、当事人和其他相关人员，并制作询问笔录；（三）组织实地调查、勘验，或者进行必要的录音、录像、拍照、抽样等；（四）委托符合法定条件的社会组织进行鉴定、评估、检测、勘验；（五）组织召开听证会、专家论证会；（六）暂扣行政执法证；（七）法律、法规、规章规定的其他措施。
清单许可适用
-/
def check_65b80b004d44_42 : Rule := ⟨.option, "行政执法监督机关实施行政执法监督时，可以采取下列措施：", ["查阅、复制、调取行政执法案卷和其他有关材料", "询问行政执法人员、当事人和其他相关人员，并制作询问笔录", "组织实地调查、勘验，或者进行必要的录音、录像、拍照、抽样等", "委托符合法定条件的社会组织进行鉴定、评估、检测、勘验", "组织召开听证会、专家论证会", "暂扣行政执法证", "法律、法规、规章规定的其他措施"]⟩
theorem rule_65b80b004d44_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_65b80b004d44_42.items[k]? = some s) (a : eligible e s) :
    review check_65b80b004d44_42 e (k+1) = resolve .option (e.acted s) :=
  applicable check_65b80b004d44_42 e k s h a
example : tests check_65b80b004d44_42 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第十九条（节选）　公民、法人和其他组织申请或者建议将非物质文化遗产项目列入非物质文化遗产代表性项目名录时，应当提交以下资料：（一）申请书或者建议书；（二）项目的历史、现状、价值和濒危状况等情况的说明书；（三）项目的保护计划；（四）其他需要进行说明的相关材料。
清单义务适用
-/
def check_29e69fa4323d_19 : Rule := ⟨.duty, "公民、法人和其他组织申请或者建议将非物质文化遗产项目列入非物质文化遗产代表性项目名录时，应当提交以下资料：", ["申请书或者建议书", "项目的历史、现状、价值和濒危状况等情况的说明书", "项目的保护计划", "其他需要进行说明的相关材料"]⟩
theorem rule_29e69fa4323d_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_29e69fa4323d_19.items[k]? = some s) (a : eligible e s) :
    review check_29e69fa4323d_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_29e69fa4323d_19 e k s h a
example : tests check_29e69fa4323d_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第三十条（节选）　公民、法人和其他组织推荐或者公民自行申请认定为非物质文化遗产代表性项目的代表性传承人的，应当向县级以上人民政府文化主管部门提交下列材料：（一）被推荐人或者申请人的基本情况；（二）该项目的传承谱系以及被推荐人或者申请人的学艺与传承经历；（三）被推荐人或者申请人的技艺特点、成就及相关的证明材料；（四）被推荐人或者申请人持有该项目的相关实物、资料的情况；（五）其他说明被推荐人或者申请人代表性的材料。
清单义务适用
-/
def check_29e69fa4323d_30 : Rule := ⟨.duty, "公民、法人和其他组织推荐或者公民自行申请认定为非物质文化遗产代表性项目的代表性传承人的，应当向县级以上人民政府文化主管部门提交下列材料：", ["被推荐人或者申请人的基本情况", "该项目的传承谱系以及被推荐人或者申请人的学艺与传承经历", "被推荐人或者申请人的技艺特点、成就及相关的证明材料", "被推荐人或者申请人持有该项目的相关实物、资料的情况", "其他说明被推荐人或者申请人代表性的材料"]⟩
theorem rule_29e69fa4323d_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_29e69fa4323d_30.items[k]? = some s) (a : eligible e s) :
    review check_29e69fa4323d_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_29e69fa4323d_30 e k s h a
example : tests check_29e69fa4323d_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第四十五条（节选）　审计查出问题整改情况的报告应当重点说明以下内容：（一）审计查出问题的整改情况；（二）审计查出问题的相关责任人的处理情况；（三）尚未完成整改的问题及其原因；（四）人民政府及被审计单位建立健全相关规章制度情况；（五）本级人民代表大会常务委员会要求报告的其他内容。
清单义务适用
-/
def check_cf2a0aa1c7dd_45 : Rule := ⟨.duty, "审计查出问题整改情况的报告应当重点说明以下内容：", ["审计查出问题的整改情况", "审计查出问题的相关责任人的处理情况", "尚未完成整改的问题及其原因", "人民政府及被审计单位建立健全相关规章制度情况", "本级人民代表大会常务委员会要求报告的其他内容"]⟩
theorem rule_cf2a0aa1c7dd_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_cf2a0aa1c7dd_45.items[k]? = some s) (a : eligible e s) :
    review check_cf2a0aa1c7dd_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cf2a0aa1c7dd_45 e k s h a
example : tests check_cf2a0aa1c7dd_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十六条（节选）　在黄河河道管理范围内，禁止下列活动：（一）建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；（二）弃置、堆放阻碍行洪的物体，修建围堤、阻水渠道、阻水道路，设置拦河渔具，倾倒或者弃置矿渣、石渣、煤灰、泥土、垃圾等；（三）在黄河滩区建设光伏发电项目、黏土墙材企业、污染工矿企业、化工厂，设置尾矿库、永久渣场；（四）建设蹦极塔、滑索、玻璃栈道等设施；（五）违法利用、占用河道、水域和岸线；（六）其他有关法律、法规禁止的活动。
清单禁止适用
-/
def check_af5bc69ebd3e_46 : Rule := ⟨.prohibition, "在黄河河道管理范围内，禁止下列活动：", ["建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动", "弃置、堆放阻碍行洪的物体，修建围堤、阻水渠道、阻水道路，设置拦河渔具，倾倒或者弃置矿渣、石渣、煤灰、泥土、垃圾等", "在黄河滩区建设光伏发电项目、黏土墙材企业、污染工矿企业、化工厂，设置尾矿库、永久渣场", "建设蹦极塔、滑索、玻璃栈道等设施", "违法利用、占用河道、水域和岸线", "其他有关法律、法规禁止的活动"]⟩
theorem rule_af5bc69ebd3e_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_af5bc69ebd3e_46.items[k]? = some s) (a : eligible e s) :
    review check_af5bc69ebd3e_46 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_af5bc69ebd3e_46 e k s h a
example : tests check_af5bc69ebd3e_46 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第十一条（节选）　居民住宅区的业主大会、业主委员会或者物业管理委员会应当履行下列消防安全职责：（一）督促业主、物业使用人遵守消防安全管理相关规定，落实防火安全公约和物业服务合同约定的消防安全事项；（二）监督、支持物业服务人或者消防安全管理人落实消防安全服务事项；（三）配合村民委员会、居民委员会做好消防安全自治管理；（四）法律、法规规定的其他消防安全职责。
清单义务适用
-/
def check_0c1eaaead68c_11 : Rule := ⟨.duty, "居民住宅区的业主大会、业主委员会或者物业管理委员会应当履行下列消防安全职责：", ["督促业主、物业使用人遵守消防安全管理相关规定，落实防火安全公约和物业服务合同约定的消防安全事项", "监督、支持物业服务人或者消防安全管理人落实消防安全服务事项", "配合村民委员会、居民委员会做好消防安全自治管理", "法律、法规规定的其他消防安全职责"]⟩
theorem rule_0c1eaaead68c_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_0c1eaaead68c_11.items[k]? = some s) (a : eligible e s) :
    review check_0c1eaaead68c_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0c1eaaead68c_11 e k s h a
example : tests check_0c1eaaead68c_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第七条（节选）　管委会依法履行以下职责：（一）组织拟定、实施实验区国民经济和社会发展规划、国土空间规划、产业发展规划等；（二）负责实验区发展改革、科技、财政、人力资源社会保障、自然资源、生态环境、商务、应急管理、市场监管、统计、规划建设、知识产权及其他社会管理、公共服务等行政管理工作；（三）行使省人民政府有关部门的行政审批权限；（四）协调金融、海关、税务、边检等部门在实验区内的行政管理工作；（五）对实验区的土地进行管理，并负责土地及地上附着物的征收和补偿工作；（六）审批、管理实验区内的投资项目；（七）履行国务院、省人民政府赋予的其他职责。
清单职责适用
-/
def check_06a9b1e47c9b_7 : Rule := ⟨.responsibility, "管委会依法履行以下职责：", ["组织拟定、实施实验区国民经济和社会发展规划、国土空间规划、产业发展规划等", "负责实验区发展改革、科技、财政、人力资源社会保障、自然资源、生态环境、商务、应急管理、市场监管、统计、规划建设、知识产权及其他社会管理、公共服务等行政管理工作", "行使省人民政府有关部门的行政审批权限", "协调金融、海关、税务、边检等部门在实验区内的行政管理工作", "对实验区的土地进行管理，并负责土地及地上附着物的征收和补偿工作", "审批、管理实验区内的投资项目", "履行国务院、省人民政府赋予的其他职责"]⟩
theorem rule_06a9b1e47c9b_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_06a9b1e47c9b_7.items[k]? = some s) (a : eligible e s) :
    review check_06a9b1e47c9b_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_06a9b1e47c9b_7 e k s h a
example : tests check_06a9b1e47c9b_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
