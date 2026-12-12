import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第九条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席团成员，主席、副主席，乡长、副乡长，镇长、副镇长；（七）接受人民代表大会主席团成员，主席、副主席，乡长、副乡长，镇长、副镇长辞职；（八）表决通过代表资格审查委员会名单；（九）听取和审议本级人民政府的工作报告和本级人民代表大会主席团的工作报告；（十）撤销本级人民政府的不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_adb475454362_9 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席团成员，主席、副主席，乡长、副乡长，镇长、副镇长", "接受人民代表大会主席团成员，主席、副主席，乡长、副乡长，镇长、副镇长辞职", "表决通过代表资格审查委员会名单", "听取和审议本级人民政府的工作报告和本级人民代表大会主席团的工作报告", "撤销本级人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_adb475454362_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_adb475454362_9.items[k]? = some s) (a : eligible e s) :
    review check_adb475454362_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_adb475454362_9 e k s h a
example : tests check_adb475454362_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二十条（节选）　主席团在召集和主持本级人民代表大会会议时，负责下列工作：（一）确定会议召开日期；（二）决定列席会议人员名单；（三）通过代表资格的审查报告；（四）拟定会议议程草案、会议选举办法草案，提出主席团成员、代表资格审查委员会成员建议名单，提请大会审议通过；（五）决定代表联名提出的议案是否列入大会议程；（六）依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单；（七）决定对质询案的处理和将罢免案提请大会审议；（八）提出各项决议、决定草案，提请大会审议和表决；（九）向本级人民代表大会报告工作；（十）组织依法选举产生的国家工作人员进行宪法宣誓。
清单职责适用
-/
def check_adb475454362_20 : Rule := ⟨.responsibility, "主席团在召集和主持本级人民代表大会会议时，负责下列工作：", ["确定会议召开日期", "决定列席会议人员名单", "通过代表资格的审查报告", "拟定会议议程草案、会议选举办法草案，提出主席团成员、代表资格审查委员会成员建议名单，提请大会审议通过", "决定代表联名提出的议案是否列入大会议程", "依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单", "决定对质询案的处理和将罢免案提请大会审议", "提出各项决议、决定草案，提请大会审议和表决", "向本级人民代表大会报告工作", "组织依法选举产生的国家工作人员进行宪法宣誓"]⟩
theorem rule_adb475454362_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_adb475454362_20.items[k]? = some s) (a : eligible e s) :
    review check_adb475454362_20 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_adb475454362_20 e k s h a
example : tests check_adb475454362_20 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二十一条（节选）　主席团在人民代表大会闭会期间，负责下列工作：（一）保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定在本行政区域内的遵守和执行；（二）有计划的安排听取和讨论本级人民政府的专项工作报告，监督本级人民政府对本级人民代表大会决议、决定的贯彻实施情况；（三）对代表联名提出的议案未列入大会议程的，由主席团审议，向下一次人民代表大会报告；（四）将代表提出对各方面工作的建议、批评和意见交有关机关或组织研究办理，督促有关机关或组织将办理情况答复代表。
清单职责适用
-/
def check_adb475454362_21 : Rule := ⟨.responsibility, "主席团在人民代表大会闭会期间，负责下列工作：", ["保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定在本行政区域内的遵守和执行", "有计划的安排听取和讨论本级人民政府的专项工作报告，监督本级人民政府对本级人民代表大会决议、决定的贯彻实施情况", "对代表联名提出的议案未列入大会议程的，由主席团审议，向下一次人民代表大会报告", "将代表提出对各方面工作的建议、批评和意见交有关机关或组织研究办理，督促有关机关或组织将办理情况答复代表"]⟩
theorem rule_adb475454362_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_adb475454362_21.items[k]? = some s) (a : eligible e s) :
    review check_adb475454362_21 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_adb475454362_21 e k s h a
example : tests check_adb475454362_21 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十六条（节选）　园林绿化作业应当符合下列扬尘污染防治要求：（一）种植土、弃土、余土以及其他作业物料及时清运，不能及时清运的，采取遮盖、洒水等防尘措施；（二）种植行道树，所挖树穴四十八小时内不能栽植的，对种植土和树穴采取遮盖、洒水等防尘措施；（三）绿化带、行道树下的裸露土地，采取绿化、透水铺装、遮盖等防尘措施；（四）对道路两边、中心隔离带、分车带进行绿化时，回填土边缘应当低于路沿石五厘米以上；（五）其他扬尘污染防治措施。
清单义务适用
-/
def check_0f9c5f9df0f8_16 : Rule := ⟨.duty, "园林绿化作业应当符合下列扬尘污染防治要求：", ["种植土、弃土、余土以及其他作业物料及时清运，不能及时清运的，采取遮盖、洒水等防尘措施", "种植行道树，所挖树穴四十八小时内不能栽植的，对种植土和树穴采取遮盖、洒水等防尘措施", "绿化带、行道树下的裸露土地，采取绿化、透水铺装、遮盖等防尘措施", "对道路两边、中心隔离带、分车带进行绿化时，回填土边缘应当低于路沿石五厘米以上", "其他扬尘污染防治措施"]⟩
theorem rule_0f9c5f9df0f8_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_0f9c5f9df0f8_16.items[k]? = some s) (a : eligible e s) :
    review check_0f9c5f9df0f8_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0f9c5f9df0f8_16 e k s h a
example : tests check_0f9c5f9df0f8_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十八条（节选）　矿产资源开采、加工行为，应当符合下列扬尘污染防治要求：（一）勘探、采矿和选矿作业中所用设备应当配备粉尘收集等降尘设施；（二）开采、加工区域内的道路应当进行硬化，并采取洒水等防尘措施；（三）矿物、矿渣运输车辆应当采取密闭或者遮盖等防尘措施；（四）矿物、矿渣堆场应当采取围挡、覆盖等防尘措施；（五）尾矿库、排土场应当采取喷洒覆盖剂、复垦等防尘措施；（六）对停用的采矿、采砂、采石和其他矿产、取土用地，应当制定落实生态恢复计划，及时恢复生态植被；（七）其他扬尘污染防治措施。
清单义务适用
-/
def check_0f9c5f9df0f8_18 : Rule := ⟨.duty, "矿产资源开采、加工行为，应当符合下列扬尘污染防治要求：", ["勘探、采矿和选矿作业中所用设备应当配备粉尘收集等降尘设施", "开采、加工区域内的道路应当进行硬化，并采取洒水等防尘措施", "矿物、矿渣运输车辆应当采取密闭或者遮盖等防尘措施", "矿物、矿渣堆场应当采取围挡、覆盖等防尘措施", "尾矿库、排土场应当采取喷洒覆盖剂、复垦等防尘措施", "对停用的采矿、采砂、采石和其他矿产、取土用地，应当制定落实生态恢复计划，及时恢复生态植被", "其他扬尘污染防治措施"]⟩
theorem rule_0f9c5f9df0f8_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_0f9c5f9df0f8_18.items[k]? = some s) (a : eligible e s) :
    review check_0f9c5f9df0f8_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0f9c5f9df0f8_18 e k s h a
example : tests check_0f9c5f9df0f8_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第十条（节选）　进行人民防空工程维护工作，应当达到下列标准：（一）工程的结构和防护密闭性能完好；（二）工程的构配件无锈蚀、损坏；（三）工程无渗漏，使用空间整洁；（四）空气洁净，饮用水的水质符合国家规定的卫生标准；（五）通风、给排水、供电、采暖、通信、消防系统工作正常；（六）工程的进出道路畅通，通风、出入等孔口的伪装和地面附属设施完好；（七）防汛设施安全可靠。
清单义务适用
-/
def check_a0f76a8a81c4_10 : Rule := ⟨.duty, "进行人民防空工程维护工作，应当达到下列标准：", ["工程的结构和防护密闭性能完好", "工程的构配件无锈蚀、损坏", "工程无渗漏，使用空间整洁", "空气洁净，饮用水的水质符合国家规定的卫生标准", "通风、给排水、供电、采暖、通信、消防系统工作正常", "工程的进出道路畅通，通风、出入等孔口的伪装和地面附属设施完好", "防汛设施安全可靠"]⟩
theorem rule_a0f76a8a81c4_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0f76a8a81c4_10.items[k]? = some s) (a : eligible e s) :
    review check_a0f76a8a81c4_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a0f76a8a81c4_10 e k s h a
example : tests check_a0f76a8a81c4_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十七条（节选）　企业应当向职工公开下列事项：（一）经营管理的基本情况；（二）劳动和安全生产规章制度；（三）集体合同、劳动合同的签订、续订、变更和履行情况；（四）奖励处罚职工、单方解除劳动合同的情况以及裁员的方案和结果，评选劳动模范和优秀职工的条件、名额和结果；（五）社会保险、企业年金和住房公积金的缴纳情况；（六）职工教育经费提取、使用和职工培训计划及执行情况；（七）劳动安全卫生保护措施、事故隐患排查治理情况、劳动争议及处理结果情况；（八）涉及职工合法权益的其他事项。
清单义务适用
-/
def check_0137303619b7_17 : Rule := ⟨.duty, "企业应当向职工公开下列事项：", ["经营管理的基本情况", "劳动和安全生产规章制度", "集体合同、劳动合同的签订、续订、变更和履行情况", "奖励处罚职工、单方解除劳动合同的情况以及裁员的方案和结果，评选劳动模范和优秀职工的条件、名额和结果", "社会保险、企业年金和住房公积金的缴纳情况", "职工教育经费提取、使用和职工培训计划及执行情况", "劳动安全卫生保护措施、事故隐患排查治理情况、劳动争议及处理结果情况", "涉及职工合法权益的其他事项"]⟩
theorem rule_0137303619b7_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_0137303619b7_17.items[k]? = some s) (a : eligible e s) :
    review check_0137303619b7_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0137303619b7_17 e k s h a
example : tests check_0137303619b7_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十八条（节选）　国有、集体及其控股企业还应当公开下列事项：（一）发展规划、年度生产经营计划及完成情况、投资和生产经营管理等重大决策方案；（二）合并、分立、改制、破产等实施方案和职工安置方案；（三）大额资金使用、大额资产处置情况，工程建设项目的招投标，大宗物资采购供应，企业重大资产权属变化、资产评估等情况；（四）评议高级管理人员以及聘任重要岗位人员情况；（五）高级管理人员廉洁自律情况；（六）依照国家有关规定应当公开的其他事项。
清单义务适用
-/
def check_0137303619b7_18 : Rule := ⟨.duty, "国有、集体及其控股企业还应当公开下列事项：", ["发展规划、年度生产经营计划及完成情况、投资和生产经营管理等重大决策方案", "合并、分立、改制、破产等实施方案和职工安置方案", "大额资金使用、大额资产处置情况，工程建设项目的招投标，大宗物资采购供应，企业重大资产权属变化、资产评估等情况", "评议高级管理人员以及聘任重要岗位人员情况", "高级管理人员廉洁自律情况", "依照国家有关规定应当公开的其他事项"]⟩
theorem rule_0137303619b7_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_0137303619b7_18.items[k]? = some s) (a : eligible e s) :
    review check_0137303619b7_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0137303619b7_18 e k s h a
example : tests check_0137303619b7_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第七条（节选）　经营者不得采取下列假冒他人注册商标的行为：（一）未经注册商标所有人许可，在同一种商品或者类似商品上，使用与其注册商标相同或者近似的商标；（二）销售明知或者应知是假冒他人注册商标的商品；（三）伪造、擅自制造他人注册商标标识或者销售伪造、擅自制造的注册商标标识；（四）给他人的注册商标专用权造成其他损害的。
清单禁止适用
-/
def check_6cd6b81ec9d7_7 : Rule := ⟨.prohibition, "经营者不得采取下列假冒他人注册商标的行为：", ["未经注册商标所有人许可，在同一种商品或者类似商品上，使用与其注册商标相同或者近似的商标", "销售明知或者应知是假冒他人注册商标的商品", "伪造、擅自制造他人注册商标标识或者销售伪造、擅自制造的注册商标标识", "给他人的注册商标专用权造成其他损害的"]⟩
theorem rule_6cd6b81ec9d7_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_6cd6b81ec9d7_7.items[k]? = some s) (a : eligible e s) :
    review check_6cd6b81ec9d7_7 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6cd6b81ec9d7_7 e k s h a
example : tests check_6cd6b81ec9d7_7 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十一条（节选）　经营者在市场交易中不得实施下列欺行霸市行为：（一）迫使其他经营者之间进行交易或者不进行交易；（二）迫使其他经营者与自己进行交易或者放弃与自己竞争；（三）迫使其他经营者不与自己的竞争对手交易；（四）阻碍其他经营者之间建立正常的交易关系。
清单禁止适用
-/
def check_6cd6b81ec9d7_11 : Rule := ⟨.prohibition, "经营者在市场交易中不得实施下列欺行霸市行为：", ["迫使其他经营者之间进行交易或者不进行交易", "迫使其他经营者与自己进行交易或者放弃与自己竞争", "迫使其他经营者不与自己的竞争对手交易", "阻碍其他经营者之间建立正常的交易关系"]⟩
theorem rule_6cd6b81ec9d7_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_6cd6b81ec9d7_11.items[k]? = some s) (a : eligible e s) :
    review check_6cd6b81ec9d7_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6cd6b81ec9d7_11 e k s h a
example : tests check_6cd6b81ec9d7_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二十八条（节选）　监督检查部门在监督检查不正当竞争行为时，有权行使下列职权：（一）按照规定程序询问被检查的经营者、利害关系人、证明人，并要求其提供证明材料或者与不正当竞争行为有关的其他材料；（二）查询、复制与不正当竞争行为有关的协议、账册、单据、文件、记录、业务函电和其他资料；（三）扣留以不正当手段获取的载有商业秘密的图纸、软件及其他有关资料；（四）检查与不正当竞争行为有关的财物、场所，必要时可以责令被检查的经营者说明该商品的来源和数量，暂停销售，听候检查，不得转移、调换、隐匿、销毁该财物；（五）对有可能被转移、调换、隐匿、销毁的与不正当竞争行为有关的财物、账册，可以进行封存、扣留。
清单职权适用
-/
def check_6cd6b81ec9d7_28 : Rule := ⟨.power, "监督检查部门在监督检查不正当竞争行为时，有权行使下列职权：", ["按照规定程序询问被检查的经营者、利害关系人、证明人，并要求其提供证明材料或者与不正当竞争行为有关的其他材料", "查询、复制与不正当竞争行为有关的协议、账册、单据、文件、记录、业务函电和其他资料", "扣留以不正当手段获取的载有商业秘密的图纸、软件及其他有关资料", "检查与不正当竞争行为有关的财物、场所，必要时可以责令被检查的经营者说明该商品的来源和数量，暂停销售，听候检查，不得转移、调换、隐匿、销毁该财物", "对有可能被转移、调换、隐匿、销毁的与不正当竞争行为有关的财物、账册，可以进行封存、扣留"]⟩
theorem rule_6cd6b81ec9d7_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_6cd6b81ec9d7_28.items[k]? = some s) (a : eligible e s) :
    review check_6cd6b81ec9d7_28 e (k+1) = resolve .power (e.acted s) :=
  applicable check_6cd6b81ec9d7_28 e k s h a
example : tests check_6cd6b81ec9d7_28 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第二十七条（节选）　治理实施方案应当包括以下内容：（一）治理范围；（二）治理目标、期限；（三）治理措施；（四）其他需要载明的事项。
清单义务适用
-/
def check_205d0eab00a0_27 : Rule := ⟨.duty, "治理实施方案应当包括以下内容：", ["治理范围", "治理目标、期限", "治理措施", "其他需要载明的事项"]⟩
theorem rule_205d0eab00a0_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_205d0eab00a0_27.items[k]? = some s) (a : eligible e s) :
    review check_205d0eab00a0_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_205d0eab00a0_27 e k s h a
example : tests check_205d0eab00a0_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十六条（节选）　对年度计划初步审查时，省人民政府发展改革部门应当提交以下材料：（一）关于上一年度计划执行情况与本年度计划草案的报告，包括上一年度计划主要目标和指标、重点任务完成情况、省人民代表大会决议贯彻落实情况，上一年度计划主要目标和指标、重点任务未完成的，应当作出说明和解释；（二）本年度计划草案的初步方案，包括编制原则、形势分析、本年度计划主要目标和指标编制的依据，重点任务及相应主要政策、措施的主要考虑等；（三）上一年度重点建设项目总体实施情况，本年度重点建设项目总体安排情况；（四）初步审查所需要的其他材料。
清单义务适用
-/
def check_d0deee9a156b_16 : Rule := ⟨.duty, "对年度计划初步审查时，省人民政府发展改革部门应当提交以下材料：", ["关于上一年度计划执行情况与本年度计划草案的报告，包括上一年度计划主要目标和指标、重点任务完成情况、省人民代表大会决议贯彻落实情况，上一年度计划主要目标和指标、重点任务未完成的，应当作出说明和解释", "本年度计划草案的初步方案，包括编制原则、形势分析、本年度计划主要目标和指标编制的依据，重点任务及相应主要政策、措施的主要考虑等", "上一年度重点建设项目总体实施情况，本年度重点建设项目总体安排情况", "初步审查所需要的其他材料"]⟩
theorem rule_d0deee9a156b_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_d0deee9a156b_16.items[k]? = some s) (a : eligible e s) :
    review check_d0deee9a156b_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d0deee9a156b_16 e k s h a
example : tests check_d0deee9a156b_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十九条（节选）　对发展规划草案初步审查时，省人民政府发展改革部门应当提交以下材料：（一）上一个规划期发展规划实施情况总结评估报告，其中应当报告上一个规划期发展规划主要目标和指标、重大战略任务、重大工程项目完成情况，重大政策举措实施成效，省人民代表大会决议贯彻落实情况，主要目标和指标、重大战略任务、重大工程项目未完成的，应当作出说明和解释；（二）本期发展规划草案及其编制情况的说明，包括发展环境分析，指导方针，主要目标和指标，重大战略任务、重大政策举措、重大工程项目，规划实施的保障措施等；（三）关于重大工程项目的安排；（四）关于发展规划的专家论证报告；（五）初步审查所需要的其他材料。
清单义务适用
-/
def check_d0deee9a156b_19 : Rule := ⟨.duty, "对发展规划草案初步审查时，省人民政府发展改革部门应当提交以下材料：", ["上一个规划期发展规划实施情况总结评估报告，其中应当报告上一个规划期发展规划主要目标和指标、重大战略任务、重大工程项目完成情况，重大政策举措实施成效，省人民代表大会决议贯彻落实情况，主要目标和指标、重大战略任务、重大工程项目未完成的，应当作出说明和解释", "本期发展规划草案及其编制情况的说明，包括发展环境分析，指导方针，主要目标和指标，重大战略任务、重大政策举措、重大工程项目，规划实施的保障措施等", "关于重大工程项目的安排", "关于发展规划的专家论证报告", "初步审查所需要的其他材料"]⟩
theorem rule_d0deee9a156b_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_d0deee9a156b_19.items[k]? = some s) (a : eligible e s) :
    review check_d0deee9a156b_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d0deee9a156b_19 e k s h a
example : tests check_d0deee9a156b_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第七条（节选）　用人单位应当履行下列职责和义务：（一）将职工教育工作纳入领导目标责任制；（二）制定职工教育计划，安排职工参加培训或者接受教育；（三）制定与劳动、人事、工资制度相衔接的职工教育管理制度；（四）明确职工教育管理机构，决定职工教育的形式；（五）提供职工教育场地、必要的设备和图书资料；（六）按照职工工资总额百分之一点五的比例提取职工教育经费，用于职工教育；（七）鼓励职工自学成才，表彰或者奖励学习成绩优秀并在工作中做出突出贡献的职工。
清单义务适用
-/
def check_5979f53dbc01_7 : Rule := ⟨.duty, "用人单位应当履行下列职责和义务：", ["将职工教育工作纳入领导目标责任制", "制定职工教育计划，安排职工参加培训或者接受教育", "制定与劳动、人事、工资制度相衔接的职工教育管理制度", "明确职工教育管理机构，决定职工教育的形式", "提供职工教育场地、必要的设备和图书资料", "按照职工工资总额百分之一点五的比例提取职工教育经费，用于职工教育", "鼓励职工自学成才，表彰或者奖励学习成绩优秀并在工作中做出突出贡献的职工"]⟩
theorem rule_5979f53dbc01_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_5979f53dbc01_7.items[k]? = some s) (a : eligible e s) :
    review check_5979f53dbc01_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5979f53dbc01_7 e k s h a
example : tests check_5979f53dbc01_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第九条（节选）　申请地热资源探矿权，申请人应当向省人民政府地质矿产行政主管部门提交以下资料：（一）探矿权申请登记书；（二）勘查地热资源可行性研究报告；（三）地热资源勘查工程设计书；（四）地质勘查单位资质证书；（五）法律、法规规定的其他文件。
清单义务适用
-/
def check_a3371e1abf57_9 : Rule := ⟨.duty, "申请地热资源探矿权，申请人应当向省人民政府地质矿产行政主管部门提交以下资料：", ["探矿权申请登记书", "勘查地热资源可行性研究报告", "地热资源勘查工程设计书", "地质勘查单位资质证书", "法律、法规规定的其他文件"]⟩
theorem rule_a3371e1abf57_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_a3371e1abf57_9.items[k]? = some s) (a : eligible e s) :
    review check_a3371e1abf57_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a3371e1abf57_9 e k s h a
example : tests check_a3371e1abf57_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第十四条（节选）　申请办理地质勘查登记手续应当提交下列资料：（一）申请登记书和申请的区块范围图；（二）申请人的营业执照复印件；（三）勘查单位的资格证书复印件；（四）设区的市人民政府地质矿产主管部门对申请勘查范围的复核意见；（五）勘查工作计划、勘查合同或者委托勘查的证明文件；（六）勘查实施方案及附件；（七）勘查项目资金来源证明；（八）勘查登记管理机关规定提交的其他资料。
清单义务适用
-/
def check_edd9a7f1d50c_14 : Rule := ⟨.duty, "申请办理地质勘查登记手续应当提交下列资料：", ["申请登记书和申请的区块范围图", "申请人的营业执照复印件", "勘查单位的资格证书复印件", "设区的市人民政府地质矿产主管部门对申请勘查范围的复核意见", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查实施方案及附件", "勘查项目资金来源证明", "勘查登记管理机关规定提交的其他资料"]⟩
theorem rule_edd9a7f1d50c_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_edd9a7f1d50c_14.items[k]? = some s) (a : eligible e s) :
    review check_edd9a7f1d50c_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edd9a7f1d50c_14 e k s h a
example : tests check_edd9a7f1d50c_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三十七条（节选）　探矿权人申请转让探矿权时，应当向审批管理机关提交下列资料：（一）转让申请书；（二）转让人与受让人签订的转让合同；（三）转让人具备的转让条件的证明；（四）受让人资质条件的证明；（五）矿产资源勘查情况的报告；（六）审批管理机关要求提交的其他有关资料。
清单义务适用
-/
def check_edd9a7f1d50c_37 : Rule := ⟨.duty, "探矿权人申请转让探矿权时，应当向审批管理机关提交下列资料：", ["转让申请书", "转让人与受让人签订的转让合同", "转让人具备的转让条件的证明", "受让人资质条件的证明", "矿产资源勘查情况的报告", "审批管理机关要求提交的其他有关资料"]⟩
theorem rule_edd9a7f1d50c_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_edd9a7f1d50c_37.items[k]? = some s) (a : eligible e s) :
    review check_edd9a7f1d50c_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edd9a7f1d50c_37 e k s h a
example : tests check_edd9a7f1d50c_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四条（节选）　多元化解纠纷工作应当遵循以下原则：（一）遵守法律、法规，尊重公序良俗，坚持公平公正；（二）尊重当事人意愿；（三）以人为本，高效便民；（四）源头预防，多方联动，标本兼治；（五）预防与化解相结合。
清单义务适用
-/
def check_e8c1c5396bf2_4 : Rule := ⟨.duty, "多元化解纠纷工作应当遵循以下原则：", ["遵守法律、法规，尊重公序良俗，坚持公平公正", "尊重当事人意愿", "以人为本，高效便民", "源头预防，多方联动，标本兼治", "预防与化解相结合"]⟩
theorem rule_e8c1c5396bf2_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_e8c1c5396bf2_4.items[k]? = some s) (a : eligible e s) :
    review check_e8c1c5396bf2_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e8c1c5396bf2_4 e k s h a
example : tests check_e8c1c5396bf2_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第二十二条（节选）　大运河沿线县级以上人民政府及其有关部门应当采取下列措施做好大运河本体和遗存保护工作：（一）对大运河本体重要点段，采取清淤清障、清理杂物、拆除迁移、修复加固等措施，逐步恢复河道功能；（二）对各类水工设施进行整修和防护加固；（三）对大运河沿岸古建筑、近现代代表性建筑进行保护修缮，排除险情，并对周边环境进行整治；（四）对永济渠遗址故道、重要古城址等遗址依法进行考古调查、勘探、发掘，并根据考古成果做好遗址保护工作。
清单义务适用
-/
def check_c9a2d7f9d701_22 : Rule := ⟨.duty, "大运河沿线县级以上人民政府及其有关部门应当采取下列措施做好大运河本体和遗存保护工作：", ["对大运河本体重要点段，采取清淤清障、清理杂物、拆除迁移、修复加固等措施，逐步恢复河道功能", "对各类水工设施进行整修和防护加固", "对大运河沿岸古建筑、近现代代表性建筑进行保护修缮，排除险情，并对周边环境进行整治", "对永济渠遗址故道、重要古城址等遗址依法进行考古调查、勘探、发掘，并根据考古成果做好遗址保护工作"]⟩
theorem rule_c9a2d7f9d701_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_c9a2d7f9d701_22.items[k]? = some s) (a : eligible e s) :
    review check_c9a2d7f9d701_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c9a2d7f9d701_22 e k s h a
example : tests check_c9a2d7f9d701_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第十六条（节选）　生产经营单位的主要负责人除履行法律法规规定的安全生产职责外，应当落实下列安全生产工作事项：（一）每季度主持召开安全生产例会，听取工作汇报，协调解决重大问题；（二）每季度至少组织一次安全生产全面检查，研究分析安全生产存在的问题；（三）每年至少组织并参与一次生产安全事故应急救援演练；（四）发生生产安全事故时立即组织抢救，做好善后处理工作，配合调查处理；（五）每年向职工大会、职工代表大会报告安全生产工作和个人履行安全生产管理职责的情况。
清单义务适用
-/
def check_16c5d607e5bb_16 : Rule := ⟨.duty, "生产经营单位的主要负责人除履行法律法规规定的安全生产职责外，应当落实下列安全生产工作事项：", ["每季度主持召开安全生产例会，听取工作汇报，协调解决重大问题", "每季度至少组织一次安全生产全面检查，研究分析安全生产存在的问题", "每年至少组织并参与一次生产安全事故应急救援演练", "发生生产安全事故时立即组织抢救，做好善后处理工作，配合调查处理", "每年向职工大会、职工代表大会报告安全生产工作和个人履行安全生产管理职责的情况"]⟩
theorem rule_16c5d607e5bb_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_16c5d607e5bb_16.items[k]? = some s) (a : eligible e s) :
    review check_16c5d607e5bb_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_16c5d607e5bb_16 e k s h a
example : tests check_16c5d607e5bb_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十二条（节选）　居民会议行使下列职权：（一）选举和撤销、补选居民委员会成员；（二）审议居民委员会的工作计划和工作报告；（三）制定、修改居民公约；（四）讨论决定本居住地区公共事务和公益事业的发展规划以及所需经费的筹集办法；（五）改变或者撤销居民委员会不适当的决定；（六）讨论决定涉及全体居民利益的其他重要事项。
清单职权适用
-/
def check_a2f8cfbacd3c_12 : Rule := ⟨.power, "居民会议行使下列职权：", ["选举和撤销、补选居民委员会成员", "审议居民委员会的工作计划和工作报告", "制定、修改居民公约", "讨论决定本居住地区公共事务和公益事业的发展规划以及所需经费的筹集办法", "改变或者撤销居民委员会不适当的决定", "讨论决定涉及全体居民利益的其他重要事项"]⟩
theorem rule_a2f8cfbacd3c_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2f8cfbacd3c_12.items[k]? = some s) (a : eligible e s) :
    review check_a2f8cfbacd3c_12 e (k+1) = resolve .power (e.acted s) :=
  applicable check_a2f8cfbacd3c_12 e k s h a
example : tests check_a2f8cfbacd3c_12 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第十八条（节选）　招标文件应当包括以下主要内容：（一）投标人须知；（二）招标项目的范围、性质、规模、数量、标准和主要技术要求；（三）投标报价清单；（四）评标标准、方法和在评标过程中考虑的相关因素；（五）交货、竣工或者提供服务的时间；（六）进行资格审查的项目，对投标人资格审查的标准，要求投标人提供的有关资格和资信证明文件；（七）投标文件的编制要求；（八）递交投标文件的方式、地点和截止时间，以及正、副本的份数；（九）开标的时间、地点；（十）投标有效期；（十一）合同主要条款；（十二）受理投诉的行政监督部门。
清单义务适用
-/
def check_8362e02d1fea_18 : Rule := ⟨.duty, "招标文件应当包括以下主要内容：", ["投标人须知", "招标项目的范围、性质、规模、数量、标准和主要技术要求", "投标报价清单", "评标标准、方法和在评标过程中考虑的相关因素", "交货、竣工或者提供服务的时间", "进行资格审查的项目，对投标人资格审查的标准，要求投标人提供的有关资格和资信证明文件", "投标文件的编制要求", "递交投标文件的方式、地点和截止时间，以及正、副本的份数", "开标的时间、地点", "投标有效期", "合同主要条款", "受理投诉的行政监督部门"]⟩
theorem rule_8362e02d1fea_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_8362e02d1fea_18.items[k]? = some s) (a : eligible e s) :
    review check_8362e02d1fea_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8362e02d1fea_18 e k s h a
example : tests check_8362e02d1fea_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第二十条（节选）　投标人投标时应当向招标人提供下列证件和资料：（一）营业执照和相应的资质证书；（二）最近三年的资信和履约情况；（三）相应的业绩材料；（四）招标文件规定的其他证件和资料。
清单义务适用
-/
def check_8362e02d1fea_20 : Rule := ⟨.duty, "投标人投标时应当向招标人提供下列证件和资料：", ["营业执照和相应的资质证书", "最近三年的资信和履约情况", "相应的业绩材料", "招标文件规定的其他证件和资料"]⟩
theorem rule_8362e02d1fea_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_8362e02d1fea_20.items[k]? = some s) (a : eligible e s) :
    review check_8362e02d1fea_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8362e02d1fea_20 e k s h a
example : tests check_8362e02d1fea_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第二十九条（节选）　评标专家应当符合以下条件：（一）具有良好的职业道德，能够认真、公正、公平、廉洁地履行职责，自觉维护国家利益和招标投标双方当事人的合法权益；（二）从事相关专业领域工作满八年，并具有高级职称或者同等专业水平；（三）熟悉有关招标投标的法律、法规，并且有与招标项目相关的实践经验。
清单义务适用
-/
def check_8362e02d1fea_29 : Rule := ⟨.duty, "评标专家应当符合以下条件：", ["具有良好的职业道德，能够认真、公正、公平、廉洁地履行职责，自觉维护国家利益和招标投标双方当事人的合法权益", "从事相关专业领域工作满八年，并具有高级职称或者同等专业水平", "熟悉有关招标投标的法律、法规，并且有与招标项目相关的实践经验"]⟩
theorem rule_8362e02d1fea_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_8362e02d1fea_29.items[k]? = some s) (a : eligible e s) :
    review check_8362e02d1fea_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8362e02d1fea_29 e k s h a
example : tests check_8362e02d1fea_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第十六条（节选）　村民会议行使下列职权：（一）制定、修改村民自治章程、村规民约；（二）讨论决定本村发展规划和年度计划；（三）审议村民委员会年度工作报告、村财务收支情况报告，评议村民委员会成员的工作；（四）选举、罢免村民委员会成员；（五）补选村民委员会成员；（六）撤销或者变更村民委员会不适当的决定；（七）撤销或者变更村民代表会议不适当的决定；（八）讨论决定涉及村民利益的重大事项。
清单职权适用
-/
def check_63a381afcc3f_16 : Rule := ⟨.power, "村民会议行使下列职权：", ["制定、修改村民自治章程、村规民约", "讨论决定本村发展规划和年度计划", "审议村民委员会年度工作报告、村财务收支情况报告，评议村民委员会成员的工作", "选举、罢免村民委员会成员", "补选村民委员会成员", "撤销或者变更村民委员会不适当的决定", "撤销或者变更村民代表会议不适当的决定", "讨论决定涉及村民利益的重大事项"]⟩
theorem rule_63a381afcc3f_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_63a381afcc3f_16.items[k]? = some s) (a : eligible e s) :
    review check_63a381afcc3f_16 e (k+1) = resolve .power (e.acted s) :=
  applicable check_63a381afcc3f_16 e k s h a
example : tests check_63a381afcc3f_16 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第八条（节选）　申请书应当载明以下事项：（一）负责人姓名、性别、年龄、民族、籍贯、职业、居民身份证号码、工作单位、常住地址、联系的电话号码；（二）举行的日期、起止时间、地点（包括集合地和解散地）、行进路线；（三）举行的目的、方式、标语、口号、人数以及标语牌规格；（四）使用车辆的数量，机动车辆的车型、牌照号码，音像设备的种类、数量；（五）集会、游行、示威的安全措施；（六）负责人认为需要说明的其他事项。
清单义务适用
-/
def check_899137d7a792_8 : Rule := ⟨.duty, "申请书应当载明以下事项：", ["负责人姓名、性别、年龄、民族、籍贯、职业、居民身份证号码、工作单位、常住地址、联系的电话号码", "举行的日期、起止时间、地点（包括集合地和解散地）、行进路线", "举行的目的、方式、标语、口号、人数以及标语牌规格", "使用车辆的数量，机动车辆的车型、牌照号码，音像设备的种类、数量", "集会、游行、示威的安全措施", "负责人认为需要说明的其他事项"]⟩
theorem rule_899137d7a792_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_899137d7a792_8.items[k]? = some s) (a : eligible e s) :
    review check_899137d7a792_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_899137d7a792_8 e k s h a
example : tests check_899137d7a792_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第三十二条（节选）　建设单位在申请领取施工许可证时，应当提供下列有关安全施工措施的资料：（一）已确定建设工程安全作业环境及安全施工措施所需费用的工程概算；（二）符合合同约定工期的施工进度计划；（三）施工组织设计中编制的安全技术措施和施工现场临时用电方案，危险性较大的分部分项工程的专项施工方案；（四）其他有关安全施工措施的资料。
清单义务适用
-/
def check_71241f330ea1_32 : Rule := ⟨.duty, "建设单位在申请领取施工许可证时，应当提供下列有关安全施工措施的资料：", ["已确定建设工程安全作业环境及安全施工措施所需费用的工程概算", "符合合同约定工期的施工进度计划", "施工组织设计中编制的安全技术措施和施工现场临时用电方案，危险性较大的分部分项工程的专项施工方案", "其他有关安全施工措施的资料"]⟩
theorem rule_71241f330ea1_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_71241f330ea1_32.items[k]? = some s) (a : eligible e s) :
    review check_71241f330ea1_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_71241f330ea1_32 e k s h a
example : tests check_71241f330ea1_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第十三条（节选）　志愿者应当履行以下义务：（一）提供本人真实、准确的服务技能等基本信息；（二）接受志愿服务组织安排的志愿服务培训和活动；（三）履行志愿服务承诺或者协议约定；（四）不能继续从事志愿服务活动时，应当及时告知志愿服务组织和志愿服务对象；（五）尊重志愿服务对象的意愿、人格、隐私，不得损害其合法权益；（六）不得向志愿服务对象索取或者变相索取报酬；（七）不得利用志愿者身份组织、参与营利性或者违背社会公德的活动；（八）遵守所在志愿服务组织的章程和制度，维护志愿服务组织的声誉和形象；（九）法律、法规和志愿服务组织章程规定的其他义务。
清单义务适用
-/
def check_7e0768fe959d_13 : Rule := ⟨.duty, "志愿者应当履行以下义务：", ["提供本人真实、准确的服务技能等基本信息", "接受志愿服务组织安排的志愿服务培训和活动", "履行志愿服务承诺或者协议约定", "不能继续从事志愿服务活动时，应当及时告知志愿服务组织和志愿服务对象", "尊重志愿服务对象的意愿、人格、隐私，不得损害其合法权益", "不得向志愿服务对象索取或者变相索取报酬", "不得利用志愿者身份组织、参与营利性或者违背社会公德的活动", "遵守所在志愿服务组织的章程和制度，维护志愿服务组织的声誉和形象", "法律、法规和志愿服务组织章程规定的其他义务"]⟩
theorem rule_7e0768fe959d_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e0768fe959d_13.items[k]? = some s) (a : eligible e s) :
    review check_7e0768fe959d_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e0768fe959d_13 e k s h a
example : tests check_7e0768fe959d_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第十六条（节选）　志愿服务组织应当履行以下职责：（一）建立志愿服务活动的规章和制度；（二）公开其名称、住所、章程、服务范围、联系方式和活动开展情况；（三）发布志愿服务信息；（四）负责志愿者的招募、注册、培训、服务记录、考核和激励等工作，根据志愿者的要求无偿、如实出具志愿服务相关证明；（五）依法筹集、使用和管理志愿服务资金、物资，定期公布财务状况；（六）提供必要的帮助和保障，维护志愿者的合法权益；（七）开展志愿服务的宣传、交流与合作；（八）履行法律、法规和志愿服务组织章程规定的其他职责。
清单义务适用
-/
def check_7e0768fe959d_16 : Rule := ⟨.duty, "志愿服务组织应当履行以下职责：", ["建立志愿服务活动的规章和制度", "公开其名称、住所、章程、服务范围、联系方式和活动开展情况", "发布志愿服务信息", "负责志愿者的招募、注册、培训、服务记录、考核和激励等工作，根据志愿者的要求无偿、如实出具志愿服务相关证明", "依法筹集、使用和管理志愿服务资金、物资，定期公布财务状况", "提供必要的帮助和保障，维护志愿者的合法权益", "开展志愿服务的宣传、交流与合作", "履行法律、法规和志愿服务组织章程规定的其他职责"]⟩
theorem rule_7e0768fe959d_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e0768fe959d_16.items[k]? = some s) (a : eligible e s) :
    review check_7e0768fe959d_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e0768fe959d_16 e k s h a
example : tests check_7e0768fe959d_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二十六条（节选）　志愿服务协议应当包括以下主要内容：（一）志愿服务的人员和组织；（二）志愿服务的时间、地点和内容；（三）参加志愿服务的条件；（四）志愿者的培训；（五）志愿服务的物质保障；（六）风险防范措施；（七）相关责任条款；（八）协议的变更和解除；（九）争议解决方式；（十）其他需要明确的事项。
清单义务适用
-/
def check_7e0768fe959d_26 : Rule := ⟨.duty, "志愿服务协议应当包括以下主要内容：", ["志愿服务的人员和组织", "志愿服务的时间、地点和内容", "参加志愿服务的条件", "志愿者的培训", "志愿服务的物质保障", "风险防范措施", "相关责任条款", "协议的变更和解除", "争议解决方式", "其他需要明确的事项"]⟩
theorem rule_7e0768fe959d_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e0768fe959d_26.items[k]? = some s) (a : eligible e s) :
    review check_7e0768fe959d_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e0768fe959d_26 e k s h a
example : tests check_7e0768fe959d_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第四十条（节选）　旅游经营者应当建立安全管理责任制度、旅游者安全保护制度和应急预案，并履行下列义务：（一）设置内部安全管理机构，配备人员，并对旅游从业人员开展应急救助技能培训，定期检查维修安全设施、设备；（二）对具有危险性的旅游区域和游览项目，应当设立明显的提示说明或者警示标志；（三）对可能发生危及旅游者人身、财物安全的情形，及时提醒旅游者，并采取有效防护措施；（四）县级以上人民政府相关部门已作出高风险安全警示并存在安全隐患的旅游景区，不得对旅游者开放。
清单义务适用
-/
def check_a2d6edecef1c_40 : Rule := ⟨.duty, "旅游经营者应当建立安全管理责任制度、旅游者安全保护制度和应急预案，并履行下列义务：", ["设置内部安全管理机构，配备人员，并对旅游从业人员开展应急救助技能培训，定期检查维修安全设施、设备", "对具有危险性的旅游区域和游览项目，应当设立明显的提示说明或者警示标志", "对可能发生危及旅游者人身、财物安全的情形，及时提醒旅游者，并采取有效防护措施", "县级以上人民政府相关部门已作出高风险安全警示并存在安全隐患的旅游景区，不得对旅游者开放"]⟩
theorem rule_a2d6edecef1c_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2d6edecef1c_40.items[k]? = some s) (a : eligible e s) :
    review check_a2d6edecef1c_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2d6edecef1c_40 e k s h a
example : tests check_a2d6edecef1c_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第十五条（节选）　候选人应当具备下列基本条件：（一）遵守宪法、法律、法规和国家的政策，带头履行村民义务；（二）办事公道，热心为村民服务；（三）品行良好、廉洁奉公、作风正派；（四）有一定的科学文化知识和工作能力，身体健康，能带领村民共同致富。
清单义务适用
-/
def check_861609c9625e_15 : Rule := ⟨.duty, "候选人应当具备下列基本条件：", ["遵守宪法、法律、法规和国家的政策，带头履行村民义务", "办事公道，热心为村民服务", "品行良好、廉洁奉公、作风正派", "有一定的科学文化知识和工作能力，身体健康，能带领村民共同致富"]⟩
theorem rule_861609c9625e_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_861609c9625e_15.items[k]? = some s) (a : eligible e s) :
    review check_861609c9625e_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_861609c9625e_15 e k s h a
example : tests check_861609c9625e_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第七条（节选）　开展婚前医学检查的医疗保健机构应当具备以下条件：（一）设置男、女婚前医学检查室，配备常规检查和专科检查设备；（二）设置婚前健康教育场所；（三）有合格的男、女婚前医学检查医师和主检医师。
清单义务适用
-/
def check_78aeaaba71f9_7 : Rule := ⟨.duty, "开展婚前医学检查的医疗保健机构应当具备以下条件：", ["设置男、女婚前医学检查室，配备常规检查和专科检查设备", "设置婚前健康教育场所", "有合格的男、女婚前医学检查医师和主检医师"]⟩
theorem rule_78aeaaba71f9_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_78aeaaba71f9_7.items[k]? = some s) (a : eligible e s) :
    review check_78aeaaba71f9_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_78aeaaba71f9_7 e k s h a
example : tests check_78aeaaba71f9_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十条（节选）　在依法划定的民用机场电磁环境保护区域内禁止从事下列影响民用机场电磁环境的行为：（一）未经批准设置、使用无线电台（站）；（二）设置、使用影响民用航空无线电台（站）使用的设备、仪器、装置；（三）修建、设置影响民用航空无线电台（站）使用的铁路、公路、堤坝、电力设施、架空金属线、金属堆积物等建筑物或者其他设施；（四）开展影响民用航空无线电信号传播的掘土、采砂、采石等改变地形地貌的活动；（五）法律、行政法规禁止的其他行为。
清单禁止适用
-/
def check_31b9e74b77e8_20 : Rule := ⟨.prohibition, "在依法划定的民用机场电磁环境保护区域内禁止从事下列影响民用机场电磁环境的行为：", ["未经批准设置、使用无线电台（站）", "设置、使用影响民用航空无线电台（站）使用的设备、仪器、装置", "修建、设置影响民用航空无线电台（站）使用的铁路、公路、堤坝、电力设施、架空金属线、金属堆积物等建筑物或者其他设施", "开展影响民用航空无线电信号传播的掘土、采砂、采石等改变地形地貌的活动", "法律、行政法规禁止的其他行为"]⟩
theorem rule_31b9e74b77e8_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_31b9e74b77e8_20.items[k]? = some s) (a : eligible e s) :
    review check_31b9e74b77e8_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_31b9e74b77e8_20 e k s h a
example : tests check_31b9e74b77e8_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十一条（节选）　县级以上人民政府应当履行下列消防工作职责：（一）领导本行政区域的消防工作，督促所属部门和下级人民政府落实消防安全责任；（二）健全消防安全委员会工作协调机制，定期召开会议，分析消防安全形势，协调解决重大问题；（三）将消防工作纳入国民经济和社会发展规划，保障消防工作与本地经济社会发展相适应；（四）将消防专项规划相关内容纳入国土空间规划，负责组织实施；（五）将消防经费纳入本级财政预算，保障消防事业发展和消防救援机构执行重大临时任务的支出；（六）建立常态化火灾隐患排查整治机制，组织对重大火灾隐患督办、整改；（七）加强消防信用监管，按照国家规定实行消防严重失信主体名单制度，依法实施守信激励、失信惩戒；（八）加强消防基础设施建设，推动消防科学研究和技术创新，推广使用先进消防和应急救援技术、设备；（九）其他依法应当履行的消防工作职责。
清单义务适用
-/
def check_7f6d626aee9b_11 : Rule := ⟨.duty, "县级以上人民政府应当履行下列消防工作职责：", ["领导本行政区域的消防工作，督促所属部门和下级人民政府落实消防安全责任", "健全消防安全委员会工作协调机制，定期召开会议，分析消防安全形势，协调解决重大问题", "将消防工作纳入国民经济和社会发展规划，保障消防工作与本地经济社会发展相适应", "将消防专项规划相关内容纳入国土空间规划，负责组织实施", "将消防经费纳入本级财政预算，保障消防事业发展和消防救援机构执行重大临时任务的支出", "建立常态化火灾隐患排查整治机制，组织对重大火灾隐患督办、整改", "加强消防信用监管，按照国家规定实行消防严重失信主体名单制度，依法实施守信激励、失信惩戒", "加强消防基础设施建设，推动消防科学研究和技术创新，推广使用先进消防和应急救援技术、设备", "其他依法应当履行的消防工作职责"]⟩
theorem rule_7f6d626aee9b_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f6d626aee9b_11.items[k]? = some s) (a : eligible e s) :
    review check_7f6d626aee9b_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7f6d626aee9b_11 e k s h a
example : tests check_7f6d626aee9b_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十三条（节选）　消防救援机构应当履行下列消防工作职责：（一）依法行使消防安全监督管理职能，推动落实消防安全责任制；（二）拟订消防事业发展规划、消防专项规划；（三）组织、指导消防安全宣传教育和培训；（四）承担火灾预防、消防监督执法以及火灾事故调查处理相关工作；（五）承担城乡综合性消防救援工作和重要会议、大型活动消防安全保卫工作；（六）负责消防应急救援专业队伍规划、建设与调度指挥，参与组织协调动员各类社会救援力量参加救援任务；（七）对专职消防队、志愿消防队等消防组织进行业务指导；（八）其他依法应当履行的消防工作职责。
清单义务适用
-/
def check_7f6d626aee9b_13 : Rule := ⟨.duty, "消防救援机构应当履行下列消防工作职责：", ["依法行使消防安全监督管理职能，推动落实消防安全责任制", "拟订消防事业发展规划、消防专项规划", "组织、指导消防安全宣传教育和培训", "承担火灾预防、消防监督执法以及火灾事故调查处理相关工作", "承担城乡综合性消防救援工作和重要会议、大型活动消防安全保卫工作", "负责消防应急救援专业队伍规划、建设与调度指挥，参与组织协调动员各类社会救援力量参加救援任务", "对专职消防队、志愿消防队等消防组织进行业务指导", "其他依法应当履行的消防工作职责"]⟩
theorem rule_7f6d626aee9b_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f6d626aee9b_13.items[k]? = some s) (a : eligible e s) :
    review check_7f6d626aee9b_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7f6d626aee9b_13 e k s h a
example : tests check_7f6d626aee9b_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十五条（节选）　住房和城乡建设主管部门应当履行下列消防工作职责：（一）负责建设工程消防设计审查、消防验收、备案和抽查工作，依法处理相关违法行为；（二）督促指导燃气经营企业的消防安全管理，规范和引导燃气用户正确安全使用燃气；（三）负责房屋建筑和市政基础设施工程施工现场的消防检查；（四）按照有关规定参与火灾事故调查处理工作；（五）督促住宅区物业服务企业履行消防工作职责；（六）其他依法应当履行的消防工作职责。
清单义务适用
-/
def check_7f6d626aee9b_15 : Rule := ⟨.duty, "住房和城乡建设主管部门应当履行下列消防工作职责：", ["负责建设工程消防设计审查、消防验收、备案和抽查工作，依法处理相关违法行为", "督促指导燃气经营企业的消防安全管理，规范和引导燃气用户正确安全使用燃气", "负责房屋建筑和市政基础设施工程施工现场的消防检查", "按照有关规定参与火灾事故调查处理工作", "督促住宅区物业服务企业履行消防工作职责", "其他依法应当履行的消防工作职责"]⟩
theorem rule_7f6d626aee9b_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f6d626aee9b_15.items[k]? = some s) (a : eligible e s) :
    review check_7f6d626aee9b_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7f6d626aee9b_15 e k s h a
example : tests check_7f6d626aee9b_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十六条（节选）　市场监督管理部门应当履行下列消防工作职责：（一）对生产、销售领域的消防产品质量实施监督管理；（二）支持消防相关标准制定、修订工作；（三）其他依法应当履行的消防工作职责。
清单义务适用
-/
def check_7f6d626aee9b_16 : Rule := ⟨.duty, "市场监督管理部门应当履行下列消防工作职责：", ["对生产、销售领域的消防产品质量实施监督管理", "支持消防相关标准制定、修订工作", "其他依法应当履行的消防工作职责"]⟩
theorem rule_7f6d626aee9b_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f6d626aee9b_16.items[k]? = some s) (a : eligible e s) :
    review check_7f6d626aee9b_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7f6d626aee9b_16 e k s h a
example : tests check_7f6d626aee9b_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十八条（节选）　县级以上人民政府其他有关部门应当履行下列消防工作职责：（一）指导、督促本行业、本系统相关单位落实消防安全责任；（二）开展行业消防安全标准化管理；（三）加强经常性的消防安全宣传教育培训，组织应急演练，提高从业人员消防安全意识；（四）其他依法应当履行的消防工作职责。
清单义务适用
-/
def check_7f6d626aee9b_18 : Rule := ⟨.duty, "县级以上人民政府其他有关部门应当履行下列消防工作职责：", ["指导、督促本行业、本系统相关单位落实消防安全责任", "开展行业消防安全标准化管理", "加强经常性的消防安全宣传教育培训，组织应急演练，提高从业人员消防安全意识", "其他依法应当履行的消防工作职责"]⟩
theorem rule_7f6d626aee9b_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f6d626aee9b_18.items[k]? = some s) (a : eligible e s) :
    review check_7f6d626aee9b_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7f6d626aee9b_18 e k s h a
example : tests check_7f6d626aee9b_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第三十四条（节选）　申请建设人工鱼礁应当提供以下材料：（一）人工鱼礁建设申请表；（二）人工鱼礁可行性论证报告；（三）海洋工程环境影响评价报告；（四）法律、法规规定的其他材料。
清单义务适用
-/
def check_02a90266dee8_34 : Rule := ⟨.duty, "申请建设人工鱼礁应当提供以下材料：", ["人工鱼礁建设申请表", "人工鱼礁可行性论证报告", "海洋工程环境影响评价报告", "法律、法规规定的其他材料"]⟩
theorem rule_02a90266dee8_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_02a90266dee8_34.items[k]? = some s) (a : eligible e s) :
    review check_02a90266dee8_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_02a90266dee8_34 e k s h a
example : tests check_02a90266dee8_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第十一条（节选）　禁止实施下列影响电动自行车安全性能的行为：（一）拼装电动自行车；（二）拆除或者改变电动自行车的限速装置；（三）改装电动机、蓄电池等部件；（四）加装车篷等影响通行安全的装置；（五）其他影响电动自行车安全性能的行为。
清单禁止适用
-/
def check_5929cc01053f_11 : Rule := ⟨.prohibition, "禁止实施下列影响电动自行车安全性能的行为：", ["拼装电动自行车", "拆除或者改变电动自行车的限速装置", "改装电动机、蓄电池等部件", "加装车篷等影响通行安全的装置", "其他影响电动自行车安全性能的行为"]⟩
theorem rule_5929cc01053f_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_5929cc01053f_11.items[k]? = some s) (a : eligible e s) :
    review check_5929cc01053f_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_5929cc01053f_11 e k s h a
example : tests check_5929cc01053f_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三十三条（节选）　使用电动自行车从事快递、外卖的经营单位应当遵守以下规定：（一）建立健全电动自行车及驾驶人管理台账；（二）使用的电动自行车符合强制性国家标准；（三）为驾驶人配备安全头盔；（四）做好电动自行车维护、保养等工作；（五）定期组织驾驶人进行道路交通安全、消防安全等法律、法规和安全常识的培训、考核。
清单义务适用
-/
def check_5929cc01053f_33 : Rule := ⟨.duty, "使用电动自行车从事快递、外卖的经营单位应当遵守以下规定：", ["建立健全电动自行车及驾驶人管理台账", "使用的电动自行车符合强制性国家标准", "为驾驶人配备安全头盔", "做好电动自行车维护、保养等工作", "定期组织驾驶人进行道路交通安全、消防安全等法律、法规和安全常识的培训、考核"]⟩
theorem rule_5929cc01053f_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_5929cc01053f_33.items[k]? = some s) (a : eligible e s) :
    review check_5929cc01053f_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5929cc01053f_33 e k s h a
example : tests check_5929cc01053f_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三十四条（节选）　互联网租赁电动自行车经营单位应当遵守以下规定：（一）投放电动自行车数量不得超过当地有关行政主管部门确定的区域数量限制要求；（二）投放的电动自行车符合强制性国家标准；（三）随车配备安全头盔；（四）运用现代信息技术手段规范并便于承租人停放电动自行车；（五）严格按照规定区域停放，配置必要人员对投放的电动自行车进行规范管理、维护；（六）规范电动自行车集中充电设施使用管理。
清单义务适用
-/
def check_5929cc01053f_34 : Rule := ⟨.duty, "互联网租赁电动自行车经营单位应当遵守以下规定：", ["投放电动自行车数量不得超过当地有关行政主管部门确定的区域数量限制要求", "投放的电动自行车符合强制性国家标准", "随车配备安全头盔", "运用现代信息技术手段规范并便于承租人停放电动自行车", "严格按照规定区域停放，配置必要人员对投放的电动自行车进行规范管理、维护", "规范电动自行车集中充电设施使用管理"]⟩
theorem rule_5929cc01053f_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_5929cc01053f_34.items[k]? = some s) (a : eligible e s) :
    review check_5929cc01053f_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5929cc01053f_34 e k s h a
example : tests check_5929cc01053f_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第三十七条（节选）　县级以上人民政府知识产权主管部门、管理部门开展行政执法时，可以依法采取下列措施：（一）采用测量、拍照、摄像等方式对涉嫌违法行为的场所实施现场检查；（二）查阅、复制当事人与涉嫌违法行为有关的经营记录、票据、账簿、合同等资料；（三）询问有关当事人，调查与涉嫌违法行为有关的情况；（四）查封、扣押、采集、检验、检测涉嫌假冒、侵权的产品物品；（五）要求当事人对涉嫌侵犯制造方法专利权的行为进行现场演示，并采取措施固定证据，防止泄密；（六）法律、法规规定的其他措施。
清单许可适用
-/
def check_e6bc2931737d_37 : Rule := ⟨.option, "县级以上人民政府知识产权主管部门、管理部门开展行政执法时，可以依法采取下列措施：", ["采用测量、拍照、摄像等方式对涉嫌违法行为的场所实施现场检查", "查阅、复制当事人与涉嫌违法行为有关的经营记录、票据、账簿、合同等资料", "询问有关当事人，调查与涉嫌违法行为有关的情况", "查封、扣押、采集、检验、检测涉嫌假冒、侵权的产品物品", "要求当事人对涉嫌侵犯制造方法专利权的行为进行现场演示，并采取措施固定证据，防止泄密", "法律、法规规定的其他措施"]⟩
theorem rule_e6bc2931737d_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_e6bc2931737d_37.items[k]? = some s) (a : eligible e s) :
    review check_e6bc2931737d_37 e (k+1) = resolve .option (e.acted s) :=
  applicable check_e6bc2931737d_37 e k s h a
example : tests check_e6bc2931737d_37 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第三十一条（节选）　对守信主体应当采取下列激励、奖励措施：（一）在行政管理和公共服务过程中给予优先办理等便利；（二）在政府性资金安排和项目支持中，列为优先选择对象；（三）在公共资源交易中，采取信用加分等措施；（四）在日常监管中，优化抽检和检查频次；（五）依照国家和本省有关规定授予相关荣誉称号；（六）法律、行政法规规定可以采取的其他措施。
清单义务适用
-/
def check_c80fa973b298_31 : Rule := ⟨.duty, "对守信主体应当采取下列激励、奖励措施：", ["在行政管理和公共服务过程中给予优先办理等便利", "在政府性资金安排和项目支持中，列为优先选择对象", "在公共资源交易中，采取信用加分等措施", "在日常监管中，优化抽检和检查频次", "依照国家和本省有关规定授予相关荣誉称号", "法律、行政法规规定可以采取的其他措施"]⟩
theorem rule_c80fa973b298_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_c80fa973b298_31.items[k]? = some s) (a : eligible e s) :
    review check_c80fa973b298_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c80fa973b298_31 e k s h a
example : tests check_c80fa973b298_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第十九条（节选）　在发布信息前，应当核对出租人身份、房屋权属等信息，实地查看房屋，并应当遵守以下规定：（一）不得向无有效身份证件的人员介绍租赁房屋；（二）介绍租赁房屋成功的，负责办理租赁房屋信息登记；（三）告知出租人、承租人承担的安全管理责任。
清单义务适用
-/
def check_4158a3f5597b_19 : Rule := ⟨.duty, "在发布信息前，应当核对出租人身份、房屋权属等信息，实地查看房屋，并应当遵守以下规定：", ["不得向无有效身份证件的人员介绍租赁房屋", "介绍租赁房屋成功的，负责办理租赁房屋信息登记", "告知出租人、承租人承担的安全管理责任"]⟩
theorem rule_4158a3f5597b_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_4158a3f5597b_19.items[k]? = some s) (a : eligible e s) :
    review check_4158a3f5597b_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4158a3f5597b_19 e k s h a
example : tests check_4158a3f5597b_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第二十五条（节选）　行政执法监督机关实施监督时，可以采取下列措施：（一）要求被监督机关报告有关执法情况；（二）询问被监督机关有关工作人员、行政相对人和其他有关人员；（三）查阅、复制、调取行政执法案卷或者有关视听资料、电子数据和其他有关材料；（四）组织实地调查、勘验或者进行必要的录音、录像、拍照、抽样等；（五）委托符合法定条件的社会组织进行鉴定、评估、检测、勘验；（六）组织召开听证会、专家论证会；（七）法律、法规、规章规定的其他措施。
清单许可适用
-/
def check_a9b7f9daf9b9_25 : Rule := ⟨.option, "行政执法监督机关实施监督时，可以采取下列措施：", ["要求被监督机关报告有关执法情况", "询问被监督机关有关工作人员、行政相对人和其他有关人员", "查阅、复制、调取行政执法案卷或者有关视听资料、电子数据和其他有关材料", "组织实地调查、勘验或者进行必要的录音、录像、拍照、抽样等", "委托符合法定条件的社会组织进行鉴定、评估、检测、勘验", "组织召开听证会、专家论证会", "法律、法规、规章规定的其他措施"]⟩
theorem rule_a9b7f9daf9b9_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9b7f9daf9b9_25.items[k]? = some s) (a : eligible e s) :
    review check_a9b7f9daf9b9_25 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a9b7f9daf9b9_25 e k s h a
example : tests check_a9b7f9daf9b9_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第十条（节选）　稽察特派员开展稽察工作时，可以采取下列方式：（一）听取被稽察单位有关项目建设情况的汇报，并可以提出质询；（二）参加被稽察单位召开的与稽察事项有关的会议；（三）查阅被稽察单位的资质证书、合同文书和财务报告、会计凭证、会计账簿等财务会计资料及其他有关资料；（四）向财政、审计、建设等有关行政部门以及金融机构调查了解被稽察单位的资金拨付与使用、工程质量管理等情况；（五）进入施工、仓储、检测和试验等与项目建设有关的场所进行现场查验，调查核实有关情况。
清单许可适用
-/
def check_a0af615bae36_10 : Rule := ⟨.option, "稽察特派员开展稽察工作时，可以采取下列方式：", ["听取被稽察单位有关项目建设情况的汇报，并可以提出质询", "参加被稽察单位召开的与稽察事项有关的会议", "查阅被稽察单位的资质证书、合同文书和财务报告、会计凭证、会计账簿等财务会计资料及其他有关资料", "向财政、审计、建设等有关行政部门以及金融机构调查了解被稽察单位的资金拨付与使用、工程质量管理等情况", "进入施工、仓储、检测和试验等与项目建设有关的场所进行现场查验，调查核实有关情况"]⟩
theorem rule_a0af615bae36_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0af615bae36_10.items[k]? = some s) (a : eligible e s) :
    review check_a0af615bae36_10 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a0af615bae36_10 e k s h a
example : tests check_a0af615bae36_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第三十二条（节选）　非物质文化遗产代表性项目保护单位应当具备下列基本条件：（一）具有独立法人资格；（二）有该项目的代表性传承人或者具有较为完整的实物、资料；（三）具有实施该项目保护规划的能力；（四）具有开展传承、传播活动的场所和条件。
清单义务适用
-/
def check_0930f9e5febf_32 : Rule := ⟨.duty, "非物质文化遗产代表性项目保护单位应当具备下列基本条件：", ["具有独立法人资格", "有该项目的代表性传承人或者具有较为完整的实物、资料", "具有实施该项目保护规划的能力", "具有开展传承、传播活动的场所和条件"]⟩
theorem rule_0930f9e5febf_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_0930f9e5febf_32.items[k]? = some s) (a : eligible e s) :
    review check_0930f9e5febf_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0930f9e5febf_32 e k s h a
example : tests check_0930f9e5febf_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第二十一条（节选）　申请领取小作坊登记证，应当向所在地县级人民政府确定的登记部门提交下列材料：（一）登记申请书；（二）经营者的身份证明、营业执照复印件；（三）从业人员健康证明；（四）主要食品原辅料清单；（五）拟生产加工的食品品种说明；（六）生产加工设备布局图和生产加工工艺流程图；（七）生产加工场所的卫生与安全情况说明；（八）保证食品安全的管理制度。
清单义务适用
-/
def check_aa22771d1c87_21 : Rule := ⟨.duty, "申请领取小作坊登记证，应当向所在地县级人民政府确定的登记部门提交下列材料：", ["登记申请书", "经营者的身份证明、营业执照复印件", "从业人员健康证明", "主要食品原辅料清单", "拟生产加工的食品品种说明", "生产加工设备布局图和生产加工工艺流程图", "生产加工场所的卫生与安全情况说明", "保证食品安全的管理制度"]⟩
theorem rule_aa22771d1c87_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa22771d1c87_21.items[k]? = some s) (a : eligible e s) :
    review check_aa22771d1c87_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aa22771d1c87_21 e k s h a
example : tests check_aa22771d1c87_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第二十七条（节选）　申请领取小餐饮登记证，应当向所在地县级人民政府确定的登记部门提交下列材料：（一）登记申请书；（二）经营者的身份证明、营业执照复印件；（三）从业人员健康证明；（四）经营场所平面图，设备布局、卫生设施等示意图；（五）保证食品安全的管理制度。
清单义务适用
-/
def check_aa22771d1c87_27 : Rule := ⟨.duty, "申请领取小餐饮登记证，应当向所在地县级人民政府确定的登记部门提交下列材料：", ["登记申请书", "经营者的身份证明、营业执照复印件", "从业人员健康证明", "经营场所平面图，设备布局、卫生设施等示意图", "保证食品安全的管理制度"]⟩
theorem rule_aa22771d1c87_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa22771d1c87_27.items[k]? = some s) (a : eligible e s) :
    review check_aa22771d1c87_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aa22771d1c87_27 e k s h a
example : tests check_aa22771d1c87_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第三十三条（节选）　小摊点不得从事下列经营活动：（一）销售食品添加剂、散装白酒、保健食品、特殊医学用途配方食品、婴幼儿配方食品、婴幼儿辅助食品、生食类动物性水产品，以及法律、法规和本省禁止经营的其他食品；（二）制售冷荤类食品等高风险食品，以及本条例第二十九条规定的小餐饮禁止制售的食品。
清单禁止适用
-/
def check_aa22771d1c87_33 : Rule := ⟨.prohibition, "小摊点不得从事下列经营活动：", ["销售食品添加剂、散装白酒、保健食品、特殊医学用途配方食品、婴幼儿配方食品、婴幼儿辅助食品、生食类动物性水产品，以及法律、法规和本省禁止经营的其他食品", "制售冷荤类食品等高风险食品，以及本条例第二十九条规定的小餐饮禁止制售的食品"]⟩
theorem rule_aa22771d1c87_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa22771d1c87_33.items[k]? = some s) (a : eligible e s) :
    review check_aa22771d1c87_33 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_aa22771d1c87_33 e k s h a
example : tests check_aa22771d1c87_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
