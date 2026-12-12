import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第十三条（节选）　开展执法活动时，交通运输综合行政执法人员可以依法采取下列措施：（一）调阅、复制有关资料；（二）进行拍照、录音、录像；（三）核实涉嫌违法行为人员和车船等信息；（四）法律、法规规定的其他措施。
清单许可适用
-/
def check_b9bc408a4d77_13 : Rule := ⟨.option, "开展执法活动时，交通运输综合行政执法人员可以依法采取下列措施：", ["调阅、复制有关资料", "进行拍照、录音、录像", "核实涉嫌违法行为人员和车船等信息", "法律、法规规定的其他措施"]⟩
theorem rule_b9bc408a4d77_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_b9bc408a4d77_13.items[k]? = some s) (a : eligible e s) :
    review check_b9bc408a4d77_13 e (k+1) = resolve .option (e.acted s) :=
  applicable check_b9bc408a4d77_13 e k s h a
example : tests check_b9bc408a4d77_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第十一条（节选）　经营性人力资源服务机构从事职业中介活动的，应当具备以下条件：（一）有明确的章程和管理制度；（二）有开展业务必备的固定场所、办公设施和一定数额的资金；（三）有一定数量符合国家规定条件的专职工作人员；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_2b19ec6605ac_11 : Rule := ⟨.duty, "经营性人力资源服务机构从事职业中介活动的，应当具备以下条件：", ["有明确的章程和管理制度", "有开展业务必备的固定场所、办公设施和一定数额的资金", "有一定数量符合国家规定条件的专职工作人员", "法律、法规规定的其他条件"]⟩
theorem rule_2b19ec6605ac_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_2b19ec6605ac_11.items[k]? = some s) (a : eligible e s) :
    review check_2b19ec6605ac_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2b19ec6605ac_11 e k s h a
example : tests check_2b19ec6605ac_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十二条（节选）　提请省人大常委会讨论、决定的重大事项的议案、报告，应当包括以下内容：（一）重大事项的基本情况及有关资料；（二）重大事项的决策方案及说明；（三）有关的统计数据、调查分析等资料；（四）有关法律、法规、规章及政策依据；（五）在实施与办理过程中遇到的问题以及采取的相应措施；（六）省人大常委会认为应当提供的其他材料。
清单义务适用
-/
def check_a4ac14d3c07d_12 : Rule := ⟨.duty, "提请省人大常委会讨论、决定的重大事项的议案、报告，应当包括以下内容：", ["重大事项的基本情况及有关资料", "重大事项的决策方案及说明", "有关的统计数据、调查分析等资料", "有关法律、法规、规章及政策依据", "在实施与办理过程中遇到的问题以及采取的相应措施", "省人大常委会认为应当提供的其他材料"]⟩
theorem rule_a4ac14d3c07d_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a4ac14d3c07d_12.items[k]? = some s) (a : eligible e s) :
    review check_a4ac14d3c07d_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a4ac14d3c07d_12 e k s h a
example : tests check_a4ac14d3c07d_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第十八条（节选）　主席团常务主席行使以下职权：（一）召集并主持主席团会议；（二）对会议的有关事项向主席团提出建议；（三）召集代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论。
清单职权适用
-/
def check_98c09cfc92aa_18 : Rule := ⟨.power, "主席团常务主席行使以下职权：", ["召集并主持主席团会议", "对会议的有关事项向主席团提出建议", "召集代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论"]⟩
theorem rule_98c09cfc92aa_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_98c09cfc92aa_18.items[k]? = some s) (a : eligible e s) :
    review check_98c09cfc92aa_18 e (k+1) = resolve .power (e.acted s) :=
  applicable check_98c09cfc92aa_18 e k s h a
example : tests check_98c09cfc92aa_18 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第四十条（节选）　当事人在人民调解活动中履行下列义务：（一）如实陈述纠纷事实，提供相应证明材料；（二）遵守调解现场秩序，尊重人民调解员；（三）尊重对方当事人行使权利。
清单义务适用
-/
def check_b073536c1d8f_40 : Rule := ⟨.duty, "当事人在人民调解活动中履行下列义务：", ["如实陈述纠纷事实，提供相应证明材料", "遵守调解现场秩序，尊重人民调解员", "尊重对方当事人行使权利"]⟩
theorem rule_b073536c1d8f_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_b073536c1d8f_40.items[k]? = some s) (a : eligible e s) :
    review check_b073536c1d8f_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b073536c1d8f_40 e k s h a
example : tests check_b073536c1d8f_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十一条（节选）　国有企业和国有控股企业职工（代表）大会行使下列职权：（一）听取和审议企业发展规划和年度计划、基本建设方案、重大技术改造方案、资产处置方案、年度财务预算和决算、职工培训计划、企业改制改组和破产等生产经营和管理情况的报告，并提出意见和建议；（二）审查、通过企业改制、改组、裁员和破产时职工的安置方案；（三）审查、通过集体合同草案，职工工资调整、奖金分配等方案，以及劳动安全卫生和女职工、未成年工特殊权益保护措施、职工奖惩办法等重要规章制度；（四）监督集体合同的履行、社会保险费用的缴纳和工会经费的拨缴；（五）审议决定有关职工生活福利的重大事项；（六）评议、监督企业各级管理人员，并提出奖惩和任免建议；（七）选举、罢免、变更职工董事、职工监事、职工协商代表，并对其履行职责的情况进行监督；（八）推荐劳动模范和先进生产（工作）者候选人；（九）经企业与工会协商确定，需要由职工（代表）大会行使的其他权利；（十）法律、法规规定的其他职权。
清单职权适用
-/
def check_4217b32fbe9f_21 : Rule := ⟨.power, "国有企业和国有控股企业职工（代表）大会行使下列职权：", ["听取和审议企业发展规划和年度计划、基本建设方案、重大技术改造方案、资产处置方案、年度财务预算和决算、职工培训计划、企业改制改组和破产等生产经营和管理情况的报告，并提出意见和建议", "审查、通过企业改制、改组、裁员和破产时职工的安置方案", "审查、通过集体合同草案，职工工资调整、奖金分配等方案，以及劳动安全卫生和女职工、未成年工特殊权益保护措施、职工奖惩办法等重要规章制度", "监督集体合同的履行、社会保险费用的缴纳和工会经费的拨缴", "审议决定有关职工生活福利的重大事项", "评议、监督企业各级管理人员，并提出奖惩和任免建议", "选举、罢免、变更职工董事、职工监事、职工协商代表，并对其履行职责的情况进行监督", "推荐劳动模范和先进生产（工作）者候选人", "经企业与工会协商确定，需要由职工（代表）大会行使的其他权利", "法律、法规规定的其他职权"]⟩
theorem rule_4217b32fbe9f_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_4217b32fbe9f_21.items[k]? = some s) (a : eligible e s) :
    review check_4217b32fbe9f_21 e (k+1) = resolve .power (e.acted s) :=
  applicable check_4217b32fbe9f_21 e k s h a
example : tests check_4217b32fbe9f_21 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十二条（节选）　集体所有制企业及其控股企业职工（代表）大会行使下列职权：（一）审议通过经理（厂长）提交的议案；（二）审议通过企业集体合同草案，改制、裁员、破产方案以及劳动安全卫生和女职工、未成年工特殊权益保护措施；（三）审议企业工资分配和调整方案、奖金分配方案以及有关职工生活福利的重大事项；（四）监督社会保险费用的缴纳和工会经费的拨缴；（五）选举、罢免、变更职工协商代表，并对其履行职责的情况进行监督；（六）推荐劳动模范和先进生产（工作）者候选人；（七）法律、法规规定的其他职权。
清单职权适用
-/
def check_4217b32fbe9f_22 : Rule := ⟨.power, "集体所有制企业及其控股企业职工（代表）大会行使下列职权：", ["审议通过经理（厂长）提交的议案", "审议通过企业集体合同草案，改制、裁员、破产方案以及劳动安全卫生和女职工、未成年工特殊权益保护措施", "审议企业工资分配和调整方案、奖金分配方案以及有关职工生活福利的重大事项", "监督社会保险费用的缴纳和工会经费的拨缴", "选举、罢免、变更职工协商代表，并对其履行职责的情况进行监督", "推荐劳动模范和先进生产（工作）者候选人", "法律、法规规定的其他职权"]⟩
theorem rule_4217b32fbe9f_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_4217b32fbe9f_22.items[k]? = some s) (a : eligible e s) :
    review check_4217b32fbe9f_22 e (k+1) = resolve .power (e.acted s) :=
  applicable check_4217b32fbe9f_22 e k s h a
example : tests check_4217b32fbe9f_22 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十五条（节选）　国有企业、集体企业及其控股企业实行企业事务公开，应当公开下列内容：（一）企业章程和有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度；（二）除商业秘密外的企业发展规划、生产经营情况、环境保护、重大技术改造方案和年度生产经营目标及完成情况；（三）大额资金使用、工程建设项目的招投标、大宗物资采购供应、企业重大资产权属变化情况；（四）平等协商和签订、履行集体合同情况；（五）用工管理和签订、履行劳动合同情况；（六）缴纳职工社会保险、住房公积金、补充保险情况；（七）劳动安全卫生以及女职工、未成年工特殊权益保护情况；（八）职工奖惩情况和裁员方案；（九）民主评议企业领导人员情况、企业中高级管理人员的选聘和任用情况；（十）企业业务招待费使用情况；（十一）评选劳动模范和先进生产（工作）者的条件、名额和结果；（十二）职工（代表）大会依法要求公开的其他重要事项。
清单义务适用
-/
def check_4217b32fbe9f_25 : Rule := ⟨.duty, "国有企业、集体企业及其控股企业实行企业事务公开，应当公开下列内容：", ["企业章程和有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度", "除商业秘密外的企业发展规划、生产经营情况、环境保护、重大技术改造方案和年度生产经营目标及完成情况", "大额资金使用、工程建设项目的招投标、大宗物资采购供应、企业重大资产权属变化情况", "平等协商和签订、履行集体合同情况", "用工管理和签订、履行劳动合同情况", "缴纳职工社会保险、住房公积金、补充保险情况", "劳动安全卫生以及女职工、未成年工特殊权益保护情况", "职工奖惩情况和裁员方案", "民主评议企业领导人员情况、企业中高级管理人员的选聘和任用情况", "企业业务招待费使用情况", "评选劳动模范和先进生产（工作）者的条件、名额和结果", "职工（代表）大会依法要求公开的其他重要事项"]⟩
theorem rule_4217b32fbe9f_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_4217b32fbe9f_25.items[k]? = some s) (a : eligible e s) :
    review check_4217b32fbe9f_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4217b32fbe9f_25 e k s h a
example : tests check_4217b32fbe9f_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第二十条（节选）　应聘辅警应当具备下列基本条件：（一）具有中华人民共和国国籍；（二）拥护中华人民共和国宪法，遵守国家法律法规；（三）十八周岁以上；（四）具有履行岗位职责所需的工作能力，勤务辅警应当具备高中以上学历，文职辅警应当具备大专以上学历；（五）具有正常履行岗位职责所需的身体条件和心理素质；（六）法律、法规和国家有关规定的其他条件。
清单义务适用
-/
def check_0eed7c43ff5b_20 : Rule := ⟨.duty, "应聘辅警应当具备下列基本条件：", ["具有中华人民共和国国籍", "拥护中华人民共和国宪法，遵守国家法律法规", "十八周岁以上", "具有履行岗位职责所需的工作能力，勤务辅警应当具备高中以上学历，文职辅警应当具备大专以上学历", "具有正常履行岗位职责所需的身体条件和心理素质", "法律、法规和国家有关规定的其他条件"]⟩
theorem rule_0eed7c43ff5b_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_0eed7c43ff5b_20.items[k]? = some s) (a : eligible e s) :
    review check_0eed7c43ff5b_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0eed7c43ff5b_20 e k s h a
example : tests check_0eed7c43ff5b_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第二十条（节选）　司法鉴定人执业履行下列义务：（一）遵守法律法规、职业道德、执业纪律和行业技术规范；（二）按照约定或者规定时限作出司法鉴定意见，制作司法鉴定文书；（三）妥善保管送鉴的鉴定材料；（四）保守在执业活动中知悉的秘密和个人隐私；（五）依法出庭作证，回答与司法鉴定有关的问题；（六）接受司法行政部门和所在司法鉴定机构的监督管理；（七）接受司法鉴定教育培训；（八）按照规定承办司法鉴定援助案件；（九）法律、法规规定的其他义务。
清单义务适用
-/
def check_7c4598d5db53_20 : Rule := ⟨.duty, "司法鉴定人执业履行下列义务：", ["遵守法律法规、职业道德、执业纪律和行业技术规范", "按照约定或者规定时限作出司法鉴定意见，制作司法鉴定文书", "妥善保管送鉴的鉴定材料", "保守在执业活动中知悉的秘密和个人隐私", "依法出庭作证，回答与司法鉴定有关的问题", "接受司法行政部门和所在司法鉴定机构的监督管理", "接受司法鉴定教育培训", "按照规定承办司法鉴定援助案件", "法律、法规规定的其他义务"]⟩
theorem rule_7c4598d5db53_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c4598d5db53_20.items[k]? = some s) (a : eligible e s) :
    review check_7c4598d5db53_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c4598d5db53_20 e k s h a
example : tests check_7c4598d5db53_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十三条（节选）　市场监管部门和其他有关行政主管部门在各自职责范围内查处合同违法行为，可以依法采取下列措施：（一）按照规定程序询问合同当事人、利害关系人、证明人；（二）查阅、复制与合同违法行为有关的协议、文件、单据、发票、凭证、账册、业务函电和其他有关资料；（三）检查与合同违法行为有关的场所、财物；（四）查封、扣押与合同违法行为有关的资料、财物、工具等；（五）法律、法规规定的其他措施。
清单许可适用
-/
def check_a9fce0a19e17_13 : Rule := ⟨.option, "市场监管部门和其他有关行政主管部门在各自职责范围内查处合同违法行为，可以依法采取下列措施：", ["按照规定程序询问合同当事人、利害关系人、证明人", "查阅、复制与合同违法行为有关的协议、文件、单据、发票、凭证、账册、业务函电和其他有关资料", "检查与合同违法行为有关的场所、财物", "查封、扣押与合同违法行为有关的资料、财物、工具等", "法律、法规规定的其他措施"]⟩
theorem rule_a9fce0a19e17_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9fce0a19e17_13.items[k]? = some s) (a : eligible e s) :
    review check_a9fce0a19e17_13 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a9fce0a19e17_13 e k s h a
example : tests check_a9fce0a19e17_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第十条（节选）　1954年1月1日以后出生的下列人员，应当参加普通话水平等级测试，普通话水平应当分别达到以下等级标准：（一）公务员和参照公务员法管理的机关（单位）工作人员应当达到三级甲等以上水平；（二）学校、幼儿园和其他教育机构中的教师、管理人员应当达到二级乙等以上水平。
清单义务适用
-/
def check_16e2b46b2076_10 : Rule := ⟨.duty, "1954年1月1日以后出生的下列人员，应当参加普通话水平等级测试，普通话水平应当分别达到以下等级标准：", ["公务员和参照公务员法管理的机关（单位）工作人员应当达到三级甲等以上水平", "学校、幼儿园和其他教育机构中的教师、管理人员应当达到二级乙等以上水平"]⟩
theorem rule_16e2b46b2076_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_16e2b46b2076_10.items[k]? = some s) (a : eligible e s) :
    review check_16e2b46b2076_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_16e2b46b2076_10 e k s h a
example : tests check_16e2b46b2076_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三条（节选）　制定地方性法规应当遵循以下原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导；（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障推进中国式现代化的贵州实践；（三）符合宪法的规定、原则和精神，不得与宪法、法律、行政法规相抵触，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威；（四）坚持和发展全过程人民民主，体现人民意志，保障人民通过多种途径参与立法活动，尊重和保障人权，保障和促进社会公平正义；（五）适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；（六）倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；（七）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用；（八）法规规范应当明确、具体，从本省实际出发，突出地方特色，具有实施性、补充性、探索性。
清单义务适用
-/
def check_3f94a88eb82f_3 : Rule := ⟨.duty, "制定地方性法规应当遵循以下原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障推进中国式现代化的贵州实践", "符合宪法的规定、原则和精神，不得与宪法、法律、行政法规相抵触，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，体现人民意志，保障人民通过多种途径参与立法活动，尊重和保障人权，保障和促进社会公平正义", "适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任", "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设", "适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用", "法规规范应当明确、具体，从本省实际出发，突出地方特色，具有实施性、补充性、探索性"]⟩
theorem rule_3f94a88eb82f_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f94a88eb82f_3.items[k]? = some s) (a : eligible e s) :
    review check_3f94a88eb82f_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f94a88eb82f_3 e k s h a
example : tests check_3f94a88eb82f_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第二十二条（节选）　申请参加城市公共交通经营投标的，应当具备以下条件：（一）有企业法人资格；（二）有符合经营许可方案要求的运营车辆或者相应的车辆购置资金；（三）有健全的运营管理和安全管理制度；（四）有符合运营要求的停车场地；（五）有合理可行的运营方案；（六）法律、法规和经营许可方案规定的其他条件。
清单义务适用
-/
def check_92abd2f60118_22 : Rule := ⟨.duty, "申请参加城市公共交通经营投标的，应当具备以下条件：", ["有企业法人资格", "有符合经营许可方案要求的运营车辆或者相应的车辆购置资金", "有健全的运营管理和安全管理制度", "有符合运营要求的停车场地", "有合理可行的运营方案", "法律、法规和经营许可方案规定的其他条件"]⟩
theorem rule_92abd2f60118_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_92abd2f60118_22.items[k]? = some s) (a : eligible e s) :
    review check_92abd2f60118_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_92abd2f60118_22 e k s h a
example : tests check_92abd2f60118_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第二十一条（节选）　居民选举委员会在投票选举前，应当完成以下准备工作：（一）核实登记参加选举的居民、户的代表或居民代表人数，办理委托投票，并公布委托人和受托人名单；（二）提请居民会议或者居民代表会议表决通过监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单，并在选举日五日前公布；（三）在选举日二十日前公布投票选举的具体时间、地点和投票方式；（四）准备票箱和选票，布置选举会场；（五）公布写票方法和选举注意事项；（六）其他选举工作准备事项。
清单义务适用
-/
def check_4b702b7d787b_21 : Rule := ⟨.duty, "居民选举委员会在投票选举前，应当完成以下准备工作：", ["核实登记参加选举的居民、户的代表或居民代表人数，办理委托投票，并公布委托人和受托人名单", "提请居民会议或者居民代表会议表决通过监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单，并在选举日五日前公布", "在选举日二十日前公布投票选举的具体时间、地点和投票方式", "准备票箱和选票，布置选举会场", "公布写票方法和选举注意事项", "其他选举工作准备事项"]⟩
theorem rule_4b702b7d787b_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b702b7d787b_21.items[k]? = some s) (a : eligible e s) :
    review check_4b702b7d787b_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4b702b7d787b_21 e k s h a
example : tests check_4b702b7d787b_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第四十条（节选）　房地产开发企业交付商品房，应当向买受人出示或者提供下列资料：（一）本条例第三十九条规定的有关部门出具的认可文件或者准许使用文件；（二）住宅质量保证书和使用说明书；（三）具有资质的房产测绘机构出具的商品房面积测量证明文件；（四）物业共用部位、共用设施设备等资料；（五）市政公用基础设施和买受人共有的配套公共服务设施清单；（六）法律、法规规定的其他资料。
清单义务适用
-/
def check_ccc6e08697fc_40 : Rule := ⟨.duty, "房地产开发企业交付商品房，应当向买受人出示或者提供下列资料：", ["本条例第三十九条规定的有关部门出具的认可文件或者准许使用文件", "住宅质量保证书和使用说明书", "具有资质的房产测绘机构出具的商品房面积测量证明文件", "物业共用部位、共用设施设备等资料", "市政公用基础设施和买受人共有的配套公共服务设施清单", "法律、法规规定的其他资料"]⟩
theorem rule_ccc6e08697fc_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_ccc6e08697fc_40.items[k]? = some s) (a : eligible e s) :
    review check_ccc6e08697fc_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ccc6e08697fc_40 e k s h a
example : tests check_ccc6e08697fc_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第十三条（节选）　宗教团体应当依法履行下列职能：（一）协助人民政府贯彻落实法律、法规、规章和政策，维护本团体及信教公民的合法权益；（二）对宗教教务活动予以协调和指导，建立健全和督促落实各项规章制度；（三）从事宗教文化研究，阐释宗教教义教规，开展宗教思想建设；（四）开展宗教教育培训，培养、认定、管理宗教教职人员；（五）履行法律、法规、规章和宗教团体章程规定的其他职能。
清单义务适用
-/
def check_5ca8e990f689_13 : Rule := ⟨.duty, "宗教团体应当依法履行下列职能：", ["协助人民政府贯彻落实法律、法规、规章和政策，维护本团体及信教公民的合法权益", "对宗教教务活动予以协调和指导，建立健全和督促落实各项规章制度", "从事宗教文化研究，阐释宗教教义教规，开展宗教思想建设", "开展宗教教育培训，培养、认定、管理宗教教职人员", "履行法律、法规、规章和宗教团体章程规定的其他职能"]⟩
theorem rule_5ca8e990f689_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_5ca8e990f689_13.items[k]? = some s) (a : eligible e s) :
    review check_5ca8e990f689_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5ca8e990f689_13 e k s h a
example : tests check_5ca8e990f689_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第二十一条（节选）　宗教活动场所管理组织履行以下职责：（一）教育信教公民爱国守法和遵守本场所的管理制度；（二）安排本场所的宗教活动和日常事务；（三）管理、使用本场所的房屋、收入及其他财产；（四）维护本场所的合法权益；（五）管理本场所的其他事务。
清单职责适用
-/
def check_5ca8e990f689_21 : Rule := ⟨.responsibility, "宗教活动场所管理组织履行以下职责：", ["教育信教公民爱国守法和遵守本场所的管理制度", "安排本场所的宗教活动和日常事务", "管理、使用本场所的房屋、收入及其他财产", "维护本场所的合法权益", "管理本场所的其他事务"]⟩
theorem rule_5ca8e990f689_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_5ca8e990f689_21.items[k]? = some s) (a : eligible e s) :
    review check_5ca8e990f689_21 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_5ca8e990f689_21 e k s h a
example : tests check_5ca8e990f689_21 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三十九条（节选）　举办大型宗教活动，应当具备以下条件：（一）确有举办大型宗教活动的需要，并具备组织大型宗教活动的能力；（二）符合国家法律、法规、规章的规定，符合宗教仪轨和宗教传统习惯；（三）不妨碍道路交通安全秩序和社会公共秩序；（四）场所建筑、设施、场地符合安全要求；（五）有责任单位、责任人和应急处理预案；（六）宗教团体、寺观教堂3年内举办的大型宗教活动没有不良安全信息记录。
清单义务适用
-/
def check_5ca8e990f689_39 : Rule := ⟨.duty, "举办大型宗教活动，应当具备以下条件：", ["确有举办大型宗教活动的需要，并具备组织大型宗教活动的能力", "符合国家法律、法规、规章的规定，符合宗教仪轨和宗教传统习惯", "不妨碍道路交通安全秩序和社会公共秩序", "场所建筑、设施、场地符合安全要求", "有责任单位、责任人和应急处理预案", "宗教团体、寺观教堂3年内举办的大型宗教活动没有不良安全信息记录"]⟩
theorem rule_5ca8e990f689_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_5ca8e990f689_39.items[k]? = some s) (a : eligible e s) :
    review check_5ca8e990f689_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5ca8e990f689_39 e k s h a
example : tests check_5ca8e990f689_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第四十二条（节选）　任何组织和个人不得从事下列损害工会资产的行为：（一）侵占、挪用、任意调拨工会的财产、经费和国家拨给工会使用的不动产；（二）非法注销工会依法设立的银行账户；（三）将工会财产、经费出借给工会系统以外的单位，或者以工会财产为其担保；（四）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_43176c0f8570_42 : Rule := ⟨.prohibition, "任何组织和个人不得从事下列损害工会资产的行为：", ["侵占、挪用、任意调拨工会的财产、经费和国家拨给工会使用的不动产", "非法注销工会依法设立的银行账户", "将工会财产、经费出借给工会系统以外的单位，或者以工会财产为其担保", "法律、法规禁止的其他行为"]⟩
theorem rule_43176c0f8570_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_43176c0f8570_42.items[k]? = some s) (a : eligible e s) :
    review check_43176c0f8570_42 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_43176c0f8570_42 e k s h a
example : tests check_43176c0f8570_42 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第十一条（节选）　实施方案应当包括下列主要内容：（一）项目名称；（二）项目基本经济技术指标；（三）选址和其他规划条件；（四）特许经营形式及期限；（五）投资回报率、价格测算；（六）特许经营者应当具备的条件；（七）国家规定和特许经营协议约定享受的财政补贴及其他优惠措施；（八）特许经营权使用费的收取或者减免；（九）保障措施。
清单义务适用
-/
def check_68dfe638cb55_11 : Rule := ⟨.duty, "实施方案应当包括下列主要内容：", ["项目名称", "项目基本经济技术指标", "选址和其他规划条件", "特许经营形式及期限", "投资回报率、价格测算", "特许经营者应当具备的条件", "国家规定和特许经营协议约定享受的财政补贴及其他优惠措施", "特许经营权使用费的收取或者减免", "保障措施"]⟩
theorem rule_68dfe638cb55_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_68dfe638cb55_11.items[k]? = some s) (a : eligible e s) :
    review check_68dfe638cb55_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_68dfe638cb55_11 e k s h a
example : tests check_68dfe638cb55_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第十七条（节选）　特许经营协议应当包括以下内容：（一）特许经营内容、区域、范围和期限；（二）产品和服务标准；（三）产品和服务价格或者收费；（四）公用设施的权属与处置；（五）设施维护和更新改造；（六）安全管理责任；（七）履约担保；（八）经营权的终止和变更；（九）违约责任；（十）特许经营权的收回；（十一）争议解决方式；（十二）双方认为应当约定的其他事项。
清单义务适用
-/
def check_68dfe638cb55_17 : Rule := ⟨.duty, "特许经营协议应当包括以下内容：", ["特许经营内容、区域、范围和期限", "产品和服务标准", "产品和服务价格或者收费", "公用设施的权属与处置", "设施维护和更新改造", "安全管理责任", "履约担保", "经营权的终止和变更", "违约责任", "特许经营权的收回", "争议解决方式", "双方认为应当约定的其他事项"]⟩
theorem rule_68dfe638cb55_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_68dfe638cb55_17.items[k]? = some s) (a : eligible e s) :
    review check_68dfe638cb55_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_68dfe638cb55_17 e k s h a
example : tests check_68dfe638cb55_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十三条（节选）　设立广播电视台（站）必须具备以下条件：（一）符合广播电视覆盖网的规划；（二）有符合条件的广播电视专业人员；（三）有符合规定标准的广播电视技术设备；（四）有必要的基本建设资金及稳定的经费来源；（五）有固定的场所；（六）符合国家和省人民政府广播电视行政管理部门规定的其他条件。
清单义务适用
-/
def check_375899f30040_13 : Rule := ⟨.duty, "设立广播电视台（站）必须具备以下条件：", ["符合广播电视覆盖网的规划", "有符合条件的广播电视专业人员", "有符合规定标准的广播电视技术设备", "有必要的基本建设资金及稳定的经费来源", "有固定的场所", "符合国家和省人民政府广播电视行政管理部门规定的其他条件"]⟩
theorem rule_375899f30040_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_375899f30040_13.items[k]? = some s) (a : eligible e s) :
    review check_375899f30040_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_375899f30040_13 e k s h a
example : tests check_375899f30040_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十五条（节选）　发包建设工程应当具备以下条件：（一）已经按照国家规定办妥建设工程项目审批、核准或者备案手续；（二）已经依法办妥环境保护、土地使用、地震安全性评价、地质灾害危险性评估、资源利用、安全生产、城市规划等许可手续；（三）已经向县级以上人民政府住房城乡建设主管部门或者有关部门办妥工程项目登记手续；（四）有满足项目相应发包阶段所需的技术文件；（五）有项目资金证明、付款保函或者担保证明；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_314e16b7b217_15 : Rule := ⟨.duty, "发包建设工程应当具备以下条件：", ["已经按照国家规定办妥建设工程项目审批、核准或者备案手续", "已经依法办妥环境保护、土地使用、地震安全性评价、地质灾害危险性评估、资源利用、安全生产、城市规划等许可手续", "已经向县级以上人民政府住房城乡建设主管部门或者有关部门办妥工程项目登记手续", "有满足项目相应发包阶段所需的技术文件", "有项目资金证明、付款保函或者担保证明", "法律、法规规定的其他条件"]⟩
theorem rule_314e16b7b217_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_314e16b7b217_15.items[k]? = some s) (a : eligible e s) :
    review check_314e16b7b217_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_314e16b7b217_15 e k s h a
example : tests check_314e16b7b217_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第二十四条（节选）　从本条例实施之日起，在乡、镇（不含县城所在地的镇）从事教育教学工作的教师，享受下列待遇：（一）中专以上学历的应届毕业生直接领取定级工资；（二）已在岗的正式教师，在原职务等级工资基础上上浮一档工资，以后每连续从事教育教学工作满8年予以固定并再上浮一档工资。
清单权利适用
-/
def check_94309a0da2f0_24 : Rule := ⟨.right, "从本条例实施之日起，在乡、镇（不含县城所在地的镇）从事教育教学工作的教师，享受下列待遇：", ["中专以上学历的应届毕业生直接领取定级工资", "已在岗的正式教师，在原职务等级工资基础上上浮一档工资，以后每连续从事教育教学工作满8年予以固定并再上浮一档工资"]⟩
theorem rule_94309a0da2f0_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_94309a0da2f0_24.items[k]? = some s) (a : eligible e s) :
    review check_94309a0da2f0_24 e (k+1) = resolve .right (e.acted s) :=
  applicable check_94309a0da2f0_24 e k s h a
example : tests check_94309a0da2f0_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第二十条（节选）　村民选举委员会在投票选举前，应当完成以下准备工作：（一）核实登记参加选举的村民人数，办理委托投票，并公布委托人和受托人名单；（二）提请村民会议或者村民代表会议决定监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单，并在选举日五日前公布；（三）在选举日二十日前公布投票选举的具体时间、地点和投票方式；（四）准备票箱和选票，布置选举场地；（五）公布写票方法和选举注意事项；（六）其他选举工作准备事项。
清单义务适用
-/
def check_62ffca8ef43f_20 : Rule := ⟨.duty, "村民选举委员会在投票选举前，应当完成以下准备工作：", ["核实登记参加选举的村民人数，办理委托投票，并公布委托人和受托人名单", "提请村民会议或者村民代表会议决定监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单，并在选举日五日前公布", "在选举日二十日前公布投票选举的具体时间、地点和投票方式", "准备票箱和选票，布置选举场地", "公布写票方法和选举注意事项", "其他选举工作准备事项"]⟩
theorem rule_62ffca8ef43f_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_62ffca8ef43f_20.items[k]? = some s) (a : eligible e s) :
    review check_62ffca8ef43f_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_62ffca8ef43f_20 e k s h a
example : tests check_62ffca8ef43f_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第十九条（节选）　申请主要林木品种审定的单位或者个人，应当向林木品种审定委员会提交下列资料：（一）主要林木品种审定申请表；（二）林木品种选育或者引种驯化报告；（三）林木品种特征的图像资料或者图谱；（四）法律、法规规定的其他资料。
清单义务适用
-/
def check_bf9b91065aed_19 : Rule := ⟨.duty, "申请主要林木品种审定的单位或者个人，应当向林木品种审定委员会提交下列资料：", ["主要林木品种审定申请表", "林木品种选育或者引种驯化报告", "林木品种特征的图像资料或者图谱", "法律、法规规定的其他资料"]⟩
theorem rule_bf9b91065aed_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_bf9b91065aed_19.items[k]? = some s) (a : eligible e s) :
    review check_bf9b91065aed_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bf9b91065aed_19 e k s h a
example : tests check_bf9b91065aed_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第六条（节选）　森林、林木、林地流转应当遵循以下原则：（一）有利于保护、培育和合理利用森林资源；（二）不损害国家、集体和个人的合法权益；（三）依法、自愿、有偿、公开、公平、诚实信用、平等协商。
清单义务适用
-/
def check_99079c04de67_6 : Rule := ⟨.duty, "森林、林木、林地流转应当遵循以下原则：", ["有利于保护、培育和合理利用森林资源", "不损害国家、集体和个人的合法权益", "依法、自愿、有偿、公开、公平、诚实信用、平等协商"]⟩
theorem rule_99079c04de67_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_99079c04de67_6.items[k]? = some s) (a : eligible e s) :
    review check_99079c04de67_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_99079c04de67_6 e k s h a
example : tests check_99079c04de67_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第十七条（节选）　业主在物业管理活动中，依法履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内共有部分的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主共同决定和业主大会授权业主委员会或者物业管理委员会作出的决定；（四）按照国家有关规定交存维修资金；（五）按照物业服务合同的约定支付物业费；（六）配合物业服务人执行政府依法实施的应急处置措施和其他管理措施；（七）法律、法规规定的其他义务。
清单义务适用
-/
def check_6294190bf7d2_17 : Rule := ⟨.duty, "业主在物业管理活动中，依法履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内共有部分的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主共同决定和业主大会授权业主委员会或者物业管理委员会作出的决定", "按照国家有关规定交存维修资金", "按照物业服务合同的约定支付物业费", "配合物业服务人执行政府依法实施的应急处置措施和其他管理措施", "法律、法规规定的其他义务"]⟩
theorem rule_6294190bf7d2_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_6294190bf7d2_17.items[k]? = some s) (a : eligible e s) :
    review check_6294190bf7d2_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6294190bf7d2_17 e k s h a
example : tests check_6294190bf7d2_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第二十七条（节选）　公众聚集场所的电梯使用单位，应当在人流高峰期设置专人承担下列工作：（一）宣传安全乘梯知识、倡导文明乘梯行为；（二）引导乘客有序乘梯；（三）帮扶老、幼、孕、弱、残人员安全乘梯；（四）劝阻影响电梯安全运行的行为；（五）保持电梯清洁；（六）及时处置突发情况。
清单义务适用
-/
def check_66b9ba44518c_27 : Rule := ⟨.duty, "公众聚集场所的电梯使用单位，应当在人流高峰期设置专人承担下列工作：", ["宣传安全乘梯知识、倡导文明乘梯行为", "引导乘客有序乘梯", "帮扶老、幼、孕、弱、残人员安全乘梯", "劝阻影响电梯安全运行的行为", "保持电梯清洁", "及时处置突发情况"]⟩
theorem rule_66b9ba44518c_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_66b9ba44518c_27.items[k]? = some s) (a : eligible e s) :
    review check_66b9ba44518c_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_66b9ba44518c_27 e k s h a
example : tests check_66b9ba44518c_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第五十六条（节选）　住宅电梯使用单位除遵守本条例第二十一条、第二十二条、第二十三条的规定外，还应当遵守以下规定：（一）将电梯检验检测、改造修理、维护保养、运行管理等相关信息向业主公示，接受业主监督；（二）电梯出现不能及时整改消除的安全隐患或者异常情况，按规定需要停止使用电梯时，及时向业主公告；（三）退出电梯使用管理前应当向电梯所有权人或者电梯所有权人指定的电梯使用单位移交符合安全技术规范的电梯和完整的电梯安全技术档案；（四）对使用电梯运载建筑材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品的，采取防护措施，并派员进行现场管理；（五）在电梯轿厢内张贴、播放商业广告应当征得业主同意并保证轿厢安全。
清单义务适用
-/
def check_66b9ba44518c_56 : Rule := ⟨.duty, "住宅电梯使用单位除遵守本条例第二十一条、第二十二条、第二十三条的规定外，还应当遵守以下规定：", ["将电梯检验检测、改造修理、维护保养、运行管理等相关信息向业主公示，接受业主监督", "电梯出现不能及时整改消除的安全隐患或者异常情况，按规定需要停止使用电梯时，及时向业主公告", "退出电梯使用管理前应当向电梯所有权人或者电梯所有权人指定的电梯使用单位移交符合安全技术规范的电梯和完整的电梯安全技术档案", "对使用电梯运载建筑材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品的，采取防护措施，并派员进行现场管理", "在电梯轿厢内张贴、播放商业广告应当征得业主同意并保证轿厢安全"]⟩
theorem rule_66b9ba44518c_56 (e : Evidence) (k : Nat) (s : String)
    (h : check_66b9ba44518c_56.items[k]? = some s) (a : eligible e s) :
    review check_66b9ba44518c_56 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_66b9ba44518c_56 e k s h a
example : tests check_66b9ba44518c_56 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第五十八条（节选）　业主委员会应当履行以下电梯管理职责：（一）组织落实电梯使用单位，聘请物业服务企业的，与物业服务企业签订服务合同；（二）维护业主权益，及时了解业主的意见和建议，监督和支持电梯使用单位履行电梯管理职责；（三）组织电梯改造、修理、更新和加装等费用的筹集，并对费用使用情况进行监督；（四）法律、法规以及业主大会赋予的其他电梯管理职责。
清单义务适用
-/
def check_66b9ba44518c_58 : Rule := ⟨.duty, "业主委员会应当履行以下电梯管理职责：", ["组织落实电梯使用单位，聘请物业服务企业的，与物业服务企业签订服务合同", "维护业主权益，及时了解业主的意见和建议，监督和支持电梯使用单位履行电梯管理职责", "组织电梯改造、修理、更新和加装等费用的筹集，并对费用使用情况进行监督", "法律、法规以及业主大会赋予的其他电梯管理职责"]⟩
theorem rule_66b9ba44518c_58 (e : Evidence) (k : Nat) (s : String)
    (h : check_66b9ba44518c_58.items[k]? = some s) (a : eligible e s) :
    review check_66b9ba44518c_58 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_66b9ba44518c_58 e k s h a
example : tests check_66b9ba44518c_58 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第三十一条（节选）　县级以上人民政府农业农村主管部门应当加强对畜禽屠宰活动的日常监督检查，建立健全随机抽查机制，可以采取下列措施：（一）进入畜禽屠宰等有关场所实施现场检查；（二）向有关单位和个人了解情况；（三）查阅、复制有关记录、票据以及其他资料；（四）查封与违法畜禽屠宰活动有关的场所、设施，扣押与违法畜禽屠宰活动有关的畜禽、畜禽产品以及屠宰工具和设备。
清单许可适用
-/
def check_a05095de9da9_31 : Rule := ⟨.option, "县级以上人民政府农业农村主管部门应当加强对畜禽屠宰活动的日常监督检查，建立健全随机抽查机制，可以采取下列措施：", ["进入畜禽屠宰等有关场所实施现场检查", "向有关单位和个人了解情况", "查阅、复制有关记录、票据以及其他资料", "查封与违法畜禽屠宰活动有关的场所、设施，扣押与违法畜禽屠宰活动有关的畜禽、畜禽产品以及屠宰工具和设备"]⟩
theorem rule_a05095de9da9_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_a05095de9da9_31.items[k]? = some s) (a : eligible e s) :
    review check_a05095de9da9_31 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a05095de9da9_31 e k s h a
example : tests check_a05095de9da9_31 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第二十七条（节选）　对有关部门确定的信用状况良好的行政相对人、诚实守信道德模范、优秀志愿者等信用主体，国家机关、法律法规授权的具有管理公共事务职能的组织在法定权限范围内可以采取下列激励措施：（一）在市场监管和公共服务中，给予简化程序、优化检查频次等；（二）在财政性资金和项目支持中，同等条件下列为优先选择对象；（三）在公共资源交易中，给予信用加分等；（四）在教育、就业、创业、旅游等领域，给予重点支持和优先便利；（五）在信用门户网站或者相关媒体上宣传推介；（六）国家和本省规定可以采取的其他措施。
清单许可适用
-/
def check_12718b360098_27 : Rule := ⟨.option, "对有关部门确定的信用状况良好的行政相对人、诚实守信道德模范、优秀志愿者等信用主体，国家机关、法律法规授权的具有管理公共事务职能的组织在法定权限范围内可以采取下列激励措施：", ["在市场监管和公共服务中，给予简化程序、优化检查频次等", "在财政性资金和项目支持中，同等条件下列为优先选择对象", "在公共资源交易中，给予信用加分等", "在教育、就业、创业、旅游等领域，给予重点支持和优先便利", "在信用门户网站或者相关媒体上宣传推介", "国家和本省规定可以采取的其他措施"]⟩
theorem rule_12718b360098_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_12718b360098_27.items[k]? = some s) (a : eligible e s) :
    review check_12718b360098_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_12718b360098_27 e k s h a
example : tests check_12718b360098_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十三条（节选）　科普组织与科普工作者享有以下权利：（一）依法创办或者参加科普组织，自主开展各种形式的科普活动；（二）组织或者参与科普理论研究；（三）科普作品的创作、编辑和出版；（四）申请科普项目及经费，获得科普创作资金和出版资金的资助；（五）利用科普资源兴办经济实体，依法取得报酬；（六）接受专业技术培训；（七）法律、法规规定的其他权利。
清单权利适用
-/
def check_6256590e2fc5_13 : Rule := ⟨.right, "科普组织与科普工作者享有以下权利：", ["依法创办或者参加科普组织，自主开展各种形式的科普活动", "组织或者参与科普理论研究", "科普作品的创作、编辑和出版", "申请科普项目及经费，获得科普创作资金和出版资金的资助", "利用科普资源兴办经济实体，依法取得报酬", "接受专业技术培训", "法律、法规规定的其他权利"]⟩
theorem rule_6256590e2fc5_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_6256590e2fc5_13.items[k]? = some s) (a : eligible e s) :
    review check_6256590e2fc5_13 e (k+1) = resolve .right (e.acted s) :=
  applicable check_6256590e2fc5_13 e k s h a
example : tests check_6256590e2fc5_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十四条（节选）　科普组织与科普工作者应当承担以下义务：（一）坚持科学态度，依法开展科普活动；（二）传播科学思想、科学方法和科技知识，开展各种形式的科普活动；（三）反映科普工作者的意见和要求，维护科普工作者的合法权益；（四）法律、法规规定的其他义务。
清单义务适用
-/
def check_6256590e2fc5_14 : Rule := ⟨.duty, "科普组织与科普工作者应当承担以下义务：", ["坚持科学态度，依法开展科普活动", "传播科学思想、科学方法和科技知识，开展各种形式的科普活动", "反映科普工作者的意见和要求，维护科普工作者的合法权益", "法律、法规规定的其他义务"]⟩
theorem rule_6256590e2fc5_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_6256590e2fc5_14.items[k]? = some s) (a : eligible e s) :
    review check_6256590e2fc5_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6256590e2fc5_14 e k s h a
example : tests check_6256590e2fc5_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第五十二条（节选）　节能主管部门和有关部门实施监督检查时，可以采取下列措施：（一）查阅、复印或者摘录与监督检查事项有关的文件、财务账目等资料；（二）要求用能单位就监督检查事项所涉及的问题做出解释和说明；（三）根据需要对有关产品、设备、资料、场景等进行录像、拍照；（四）法律、法规规定的其他措施。
清单许可适用
-/
def check_ff441e9bcb99_52 : Rule := ⟨.option, "节能主管部门和有关部门实施监督检查时，可以采取下列措施：", ["查阅、复印或者摘录与监督检查事项有关的文件、财务账目等资料", "要求用能单位就监督检查事项所涉及的问题做出解释和说明", "根据需要对有关产品、设备、资料、场景等进行录像、拍照", "法律、法规规定的其他措施"]⟩
theorem rule_ff441e9bcb99_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_ff441e9bcb99_52.items[k]? = some s) (a : eligible e s) :
    review check_ff441e9bcb99_52 e (k+1) = resolve .option (e.acted s) :=
  applicable check_ff441e9bcb99_52 e k s h a
example : tests check_ff441e9bcb99_52 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第二十四条（节选）　产茶地区县级人民政府及其有关部门应当做好以下工作：（一）培育茶叶加工龙头企业；（二）鼓励、支持申请国家有关质量管理体系认证、危害分析与关键控制点认证，绿色、有机、地理标志等产品认证；（三）支持建设茶叶初制、精制、深加工、机械化生产线；（四）支持企业、农民专业合作经济组织等建设冷链设施；（五）支持建立完善产地茶树鲜叶交易市场。
清单义务适用
-/
def check_4d625032bfb3_24 : Rule := ⟨.duty, "产茶地区县级人民政府及其有关部门应当做好以下工作：", ["培育茶叶加工龙头企业", "鼓励、支持申请国家有关质量管理体系认证、危害分析与关键控制点认证，绿色、有机、地理标志等产品认证", "支持建设茶叶初制、精制、深加工、机械化生产线", "支持企业、农民专业合作经济组织等建设冷链设施", "支持建立完善产地茶树鲜叶交易市场"]⟩
theorem rule_4d625032bfb3_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_4d625032bfb3_24.items[k]? = some s) (a : eligible e s) :
    review check_4d625032bfb3_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4d625032bfb3_24 e k s h a
example : tests check_4d625032bfb3_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第十六条（节选）　客运班线承包经营的，发包方应当与承包方签订书面承包合同，承包合同应当包括以下内容：（一）发包人依法取得的客运班线许可的起止日期；（二）承包经营的起止日期；（三）发包人发包给承包人经营的客运车辆的基本情况；（四）承包经营期限内发包人变更投入客运班线的客车数量、类型、等级时承包人享有的权利；（五）违约责任。
清单义务适用
-/
def check_af7c70afe5e8_16 : Rule := ⟨.duty, "客运班线承包经营的，发包方应当与承包方签订书面承包合同，承包合同应当包括以下内容：", ["发包人依法取得的客运班线许可的起止日期", "承包经营的起止日期", "发包人发包给承包人经营的客运车辆的基本情况", "承包经营期限内发包人变更投入客运班线的客车数量、类型、等级时承包人享有的权利", "违约责任"]⟩
theorem rule_af7c70afe5e8_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_af7c70afe5e8_16.items[k]? = some s) (a : eligible e s) :
    review check_af7c70afe5e8_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_af7c70afe5e8_16 e k s h a
example : tests check_af7c70afe5e8_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第十四条（节选）　在河道、湖泊、水库的管理范围内禁止从事下列活动：（一）修建妨碍行洪、排涝、水文测报、水工程正常运用的建筑物、构筑物；（二）倾倒垃圾、渣土、废料；（三）其他危害河道、湖泊的行为。
清单禁止适用
-/
def check_a817a50ad380_14 : Rule := ⟨.prohibition, "在河道、湖泊、水库的管理范围内禁止从事下列活动：", ["修建妨碍行洪、排涝、水文测报、水工程正常运用的建筑物、构筑物", "倾倒垃圾、渣土、废料", "其他危害河道、湖泊的行为"]⟩
theorem rule_a817a50ad380_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_a817a50ad380_14.items[k]? = some s) (a : eligible e s) :
    review check_a817a50ad380_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a817a50ad380_14 e k s h a
example : tests check_a817a50ad380_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三十六条（节选）　决算草案及决算草案的报告应当载明以下内容：（一）预算收支执行总体情况；（二）本级人民代表大会批准的预算决议和本级人大常委会批准的预算调整方案决议落实情况；（三）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（四）分地区、分项目转移支付安排执行情况；（五）以前年度结转结余资金的统筹使用情况及本年结转结余资金情况；（六）政府债务的限额、余额，结构及使用情况，当年新增和偿还债务情况，债务风险防范情况；（七）预算周转金、预算稳定调节基金、预备费的规模和使用情况；（八）超收收入安排情况；（九）本级预算绩效管理制度建立及实施情况；（十）其他与决算有关的重要情况。
清单义务适用
-/
def check_143ab9313683_36 : Rule := ⟨.duty, "决算草案及决算草案的报告应当载明以下内容：", ["预算收支执行总体情况", "本级人民代表大会批准的预算决议和本级人大常委会批准的预算调整方案决议落实情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "分地区、分项目转移支付安排执行情况", "以前年度结转结余资金的统筹使用情况及本年结转结余资金情况", "政府债务的限额、余额，结构及使用情况，当年新增和偿还债务情况，债务风险防范情况", "预算周转金、预算稳定调节基金、预备费的规模和使用情况", "超收收入安排情况", "本级预算绩效管理制度建立及实施情况", "其他与决算有关的重要情况"]⟩
theorem rule_143ab9313683_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_143ab9313683_36.items[k]? = some s) (a : eligible e s) :
    review check_143ab9313683_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_143ab9313683_36 e k s h a
example : tests check_143ab9313683_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第十二条（节选）　学校应当做好下列预防未成年人犯罪教育工作：（一）加强对未成年学生的社会主义核心价值观教育；（二）将预防犯罪教育纳入学校教学计划，聘任从事法治教育的专职或者兼职教师，并将预防犯罪教育计划告知未成年学生的父母或者其他监护人；（三）通过举办讲座、座谈、培训等活动，介绍科学合理的教育方法，指导教职员工、未成年学生的父母或者其他监护人有效预防未成年人犯罪；（四）配备专职或者兼职的心理健康教育教师，与未成年学生的父母或者其他监护人加强沟通，共同做好未成年学生心理健康教育，发现未成年学生可能患有精神障碍的，应当立即告知其父母或者其他监护人送相关专业机构诊治；（五）加强日常安全管理，完善学生欺凌发现和处置的工作流程，严格排查并及时消除可能导致学生欺凌行为的隐患；（六）加强对有不良行为的未成年学生的管理教育，对拒不改正或者情节严重的，可以根据情况予以处分或者采取适当的管理教育措施；（七）法律、法规规定的其他预防未成年人犯罪工作职责。
清单义务适用
-/
def check_6cdc7d1cd61b_12 : Rule := ⟨.duty, "学校应当做好下列预防未成年人犯罪教育工作：", ["加强对未成年学生的社会主义核心价值观教育", "将预防犯罪教育纳入学校教学计划，聘任从事法治教育的专职或者兼职教师，并将预防犯罪教育计划告知未成年学生的父母或者其他监护人", "通过举办讲座、座谈、培训等活动，介绍科学合理的教育方法，指导教职员工、未成年学生的父母或者其他监护人有效预防未成年人犯罪", "配备专职或者兼职的心理健康教育教师，与未成年学生的父母或者其他监护人加强沟通，共同做好未成年学生心理健康教育，发现未成年学生可能患有精神障碍的，应当立即告知其父母或者其他监护人送相关专业机构诊治", "加强日常安全管理，完善学生欺凌发现和处置的工作流程，严格排查并及时消除可能导致学生欺凌行为的隐患", "加强对有不良行为的未成年学生的管理教育，对拒不改正或者情节严重的，可以根据情况予以处分或者采取适当的管理教育措施", "法律、法规规定的其他预防未成年人犯罪工作职责"]⟩
theorem rule_6cdc7d1cd61b_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_6cdc7d1cd61b_12.items[k]? = some s) (a : eligible e s) :
    review check_6cdc7d1cd61b_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6cdc7d1cd61b_12 e k s h a
example : tests check_6cdc7d1cd61b_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第十一条（节选）　编制风景名胜区规划应当遵循以下原则：（一）贯彻执行有关保护和利用风景名胜资源的法律法规，坚持保护优先、开发服从保护，正确处理保护与利用、远期与近期、整体与局部的关系；（二）保持自然景观和人文景观的风貌，维护景区生态平衡，各项建设设施应当与景区环境相协调；（三）风景名胜区的发展规模、利用程度和各项建设标准、定额指标，应当同地方经济发展水平基本适应，并符合长远发展的需要；（四）科学评价风景名胜资源的特点和价值，突出风景名胜区的特色。
清单义务适用
-/
def check_5398ec2875e1_11 : Rule := ⟨.duty, "编制风景名胜区规划应当遵循以下原则：", ["贯彻执行有关保护和利用风景名胜资源的法律法规，坚持保护优先、开发服从保护，正确处理保护与利用、远期与近期、整体与局部的关系", "保持自然景观和人文景观的风貌，维护景区生态平衡，各项建设设施应当与景区环境相协调", "风景名胜区的发展规模、利用程度和各项建设标准、定额指标，应当同地方经济发展水平基本适应，并符合长远发展的需要", "科学评价风景名胜资源的特点和价值，突出风景名胜区的特色"]⟩
theorem rule_5398ec2875e1_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_5398ec2875e1_11.items[k]? = some s) (a : eligible e s) :
    review check_5398ec2875e1_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5398ec2875e1_11 e k s h a
example : tests check_5398ec2875e1_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第四十三条（节选）　风景名胜区内项目特许经营权投标人应当具备以下条件：（一）法定的投标人主体资格；（二）符合特许经营方案的投资、经营方案；（三）技术、经营负责人有相应从业经历和业绩，其他关键岗位人员有相应的从业能力；（四）相应的资金、设备和设施等；（五）良好的诚信记录。
清单义务适用
-/
def check_5398ec2875e1_43 : Rule := ⟨.duty, "风景名胜区内项目特许经营权投标人应当具备以下条件：", ["法定的投标人主体资格", "符合特许经营方案的投资、经营方案", "技术、经营负责人有相应从业经历和业绩，其他关键岗位人员有相应的从业能力", "相应的资金、设备和设施等", "良好的诚信记录"]⟩
theorem rule_5398ec2875e1_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_5398ec2875e1_43.items[k]? = some s) (a : eligible e s) :
    review check_5398ec2875e1_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5398ec2875e1_43 e k s h a
example : tests check_5398ec2875e1_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第五条（节选）　县级以上人民政府食品安全委员会承担下列职责：（一）分析本地区食品安全形势，研究部署、统筹协调和指导本地区食品安全工作；（二）建立健全协调联动机制、综合监督管理制度；（三）督促检查食品安全监督管理责任落实情况；（四）本级人民政府规定的其他职责。
清单职责适用
-/
def check_fe71c29d6ed8_5 : Rule := ⟨.responsibility, "县级以上人民政府食品安全委员会承担下列职责：", ["分析本地区食品安全形势，研究部署、统筹协调和指导本地区食品安全工作", "建立健全协调联动机制、综合监督管理制度", "督促检查食品安全监督管理责任落实情况", "本级人民政府规定的其他职责"]⟩
theorem rule_fe71c29d6ed8_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_fe71c29d6ed8_5.items[k]? = some s) (a : eligible e s) :
    review check_fe71c29d6ed8_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_fe71c29d6ed8_5 e k s h a
example : tests check_fe71c29d6ed8_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第四十一条（节选）　食品生产加工小作坊生产的食品应当有简易包装并附标签，标签应当标明下列事项：（一）食品名称、规格、净含量、生产日期、保质期；（二）成分或者配料表；（三）贮存条件；（四）所使用的食品添加剂在国家标准中的通用名称；（五）小作坊名称、地址、联系方式；（六）小作坊登记证编号；（七）法律、法规或者食品安全标准规定的其他事项。
清单义务适用
-/
def check_fe71c29d6ed8_41 : Rule := ⟨.duty, "食品生产加工小作坊生产的食品应当有简易包装并附标签，标签应当标明下列事项：", ["食品名称、规格、净含量、生产日期、保质期", "成分或者配料表", "贮存条件", "所使用的食品添加剂在国家标准中的通用名称", "小作坊名称、地址、联系方式", "小作坊登记证编号", "法律、法规或者食品安全标准规定的其他事项"]⟩
theorem rule_fe71c29d6ed8_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_fe71c29d6ed8_41.items[k]? = some s) (a : eligible e s) :
    review check_fe71c29d6ed8_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fe71c29d6ed8_41 e k s h a
example : tests check_fe71c29d6ed8_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
