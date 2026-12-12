import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第九条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议、决定；（三）决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议乡镇人民政府的工作报告；（九）听取和审议乡镇人民代表大会主席团的工作报告；（十）撤销乡镇人民政府的不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_3763467d367c_9 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议、决定", "决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议乡镇人民政府的工作报告", "听取和审议乡镇人民代表大会主席团的工作报告", "撤销乡镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_3763467d367c_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_3763467d367c_9.items[k]? = some s) (a : eligible e s) :
    review check_3763467d367c_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_3763467d367c_9 e k s h a
example : tests check_3763467d367c_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第十二条（节选）　监督检查部门在监督检查时，可行使下列职权：（一）要求被检查人提供有效的产品检验报告或者合格证明；（二）对质量有疑问而又不能提供有效检验报告或者合格证明的产品，对虽有检验报告、合格证明但与产品明显不一致的，可以封存样品，并责令被检查人按规定送检；（三）询问被检查的当事人、利害关系人、证明人，并要求提供证明材料和有关资料；（四）查询、复制与质量违法行为有关的协议、账册、单据、文件、记录、业务电函和有关资料；（五）发现被检查人有质量违法行为时，可以责令其暂停生产、销售，提供生产、销售及库存产品的数量和情况。
清单职权适用
-/
def check_817c99c75cae_12 : Rule := ⟨.power, "监督检查部门在监督检查时，可行使下列职权：", ["要求被检查人提供有效的产品检验报告或者合格证明", "对质量有疑问而又不能提供有效检验报告或者合格证明的产品，对虽有检验报告、合格证明但与产品明显不一致的，可以封存样品，并责令被检查人按规定送检", "询问被检查的当事人、利害关系人、证明人，并要求提供证明材料和有关资料", "查询、复制与质量违法行为有关的协议、账册、单据、文件、记录、业务电函和有关资料", "发现被检查人有质量违法行为时，可以责令其暂停生产、销售，提供生产、销售及库存产品的数量和情况"]⟩
theorem rule_817c99c75cae_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_817c99c75cae_12.items[k]? = some s) (a : eligible e s) :
    review check_817c99c75cae_12 e (k+1) = resolve .power (e.acted s) :=
  applicable check_817c99c75cae_12 e k s h a
example : tests check_817c99c75cae_12 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第八条（节选）　职工代表大会行使下列职权：（一）审议通过集体合同草案和专项集体合同草案；（二）选举和罢免职工董事、职工监事、参加集体协商的职工方代表，选举依法进入破产程序企业的债权人会议和债权人委员会中的职工代表，听取上述人员的履行职责情况报告；（三）听取企业主要负责人关于企业发展规划和企业年度生产经营管理情况、企业改革和制定重要规章制度情况以及企业安全生产情况等报告，提出意见和建议；（四）讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见和建议；（五）审查监督企业执行劳动与社会保险法律法规、履行集体合同和劳动合同、劳动争议处理、实行厂务公开、执行职工代表大会决议和办理职工代表大会提案情况；（六）围绕企业经营管理和职工生活福利等事项，征集职工代表大会代表提案和合理化建议；（七）法律、法规规定的其他职权。
清单职权适用
-/
def check_3d9a3046d31d_8 : Rule := ⟨.power, "职工代表大会行使下列职权：", ["审议通过集体合同草案和专项集体合同草案", "选举和罢免职工董事、职工监事、参加集体协商的职工方代表，选举依法进入破产程序企业的债权人会议和债权人委员会中的职工代表，听取上述人员的履行职责情况报告", "听取企业主要负责人关于企业发展规划和企业年度生产经营管理情况、企业改革和制定重要规章制度情况以及企业安全生产情况等报告，提出意见和建议", "讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见和建议", "审查监督企业执行劳动与社会保险法律法规、履行集体合同和劳动合同、劳动争议处理、实行厂务公开、执行职工代表大会决议和办理职工代表大会提案情况", "围绕企业经营管理和职工生活福利等事项，征集职工代表大会代表提案和合理化建议", "法律、法规规定的其他职权"]⟩
theorem rule_3d9a3046d31d_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_3d9a3046d31d_8.items[k]? = some s) (a : eligible e s) :
    review check_3d9a3046d31d_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_3d9a3046d31d_8 e k s h a
example : tests check_3d9a3046d31d_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第九条（节选）　国有及国有控股企业职工代表大会除行使本条例第八条规定的职权外，还行使下列职权：（一）听取和审议企业投资和重大技术改造、财务预决算、企业公积金使用、企业业务招待费使用情况和企业重组、改制、破产和裁员的实施方案，提出意见和建议；（二）审议通过有关劳动报酬、职工福利基金使用和企业重组、改制、解散、破产中职工安置等涉及职工切身利益重大事项的方案；（三）民主评议企业的中高级管理人员履职、廉洁从业情况，提出奖惩建议。
清单职权适用
-/
def check_3d9a3046d31d_9 : Rule := ⟨.power, "国有及国有控股企业职工代表大会除行使本条例第八条规定的职权外，还行使下列职权：", ["听取和审议企业投资和重大技术改造、财务预决算、企业公积金使用、企业业务招待费使用情况和企业重组、改制、破产和裁员的实施方案，提出意见和建议", "审议通过有关劳动报酬、职工福利基金使用和企业重组、改制、解散、破产中职工安置等涉及职工切身利益重大事项的方案", "民主评议企业的中高级管理人员履职、廉洁从业情况，提出奖惩建议"]⟩
theorem rule_3d9a3046d31d_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_3d9a3046d31d_9.items[k]? = some s) (a : eligible e s) :
    review check_3d9a3046d31d_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_3d9a3046d31d_9 e k s h a
example : tests check_3d9a3046d31d_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第十条（节选）　集体企业职工代表大会除行使本条例第八条、第九条规定的企业民主管理职权外，还行使下列职权：（一）制定、修改企业章程和其他重要规章制度；（二）依法选举、罢免、聘用、解聘企业负责人和中高级管理人员；（三）审议决定职工福利等重大事项。
清单职权适用
-/
def check_3d9a3046d31d_10 : Rule := ⟨.power, "集体企业职工代表大会除行使本条例第八条、第九条规定的企业民主管理职权外，还行使下列职权：", ["制定、修改企业章程和其他重要规章制度", "依法选举、罢免、聘用、解聘企业负责人和中高级管理人员", "审议决定职工福利等重大事项"]⟩
theorem rule_3d9a3046d31d_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_3d9a3046d31d_10.items[k]? = some s) (a : eligible e s) :
    review check_3d9a3046d31d_10 e (k+1) = resolve .power (e.acted s) :=
  applicable check_3d9a3046d31d_10 e k s h a
example : tests check_3d9a3046d31d_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十一条（节选）　国有、集体企业及其控股企业除公开本条例第三十条所列事项外，还应当公开下列事项：（一）除商业秘密外的企业投资、生产经营重大决策方案、重大技术改造方案等重大决策；（二）年度生产经营目标完成情况，大额资金使用、工程建设项目的招投标、大宗物资采购供应、企业重大资产权属变化、资产评估等生产经营重大问题；（三）企业合并、分立、改制、解散、申请破产实施方案，企业改制职工安置方案；（四）民主评议企业管理人员及聘任重要岗位人员情况，企业业务招待费使用等情况；（五）中、高级管理人员廉洁自律情况。
清单义务适用
-/
def check_3d9a3046d31d_31 : Rule := ⟨.duty, "国有、集体企业及其控股企业除公开本条例第三十条所列事项外，还应当公开下列事项：", ["除商业秘密外的企业投资、生产经营重大决策方案、重大技术改造方案等重大决策", "年度生产经营目标完成情况，大额资金使用、工程建设项目的招投标、大宗物资采购供应、企业重大资产权属变化、资产评估等生产经营重大问题", "企业合并、分立、改制、解散、申请破产实施方案，企业改制职工安置方案", "民主评议企业管理人员及聘任重要岗位人员情况，企业业务招待费使用等情况", "中、高级管理人员廉洁自律情况"]⟩
theorem rule_3d9a3046d31d_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_3d9a3046d31d_31.items[k]? = some s) (a : eligible e s) :
    review check_3d9a3046d31d_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3d9a3046d31d_31 e k s h a
example : tests check_3d9a3046d31d_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第二十一条（节选）　禁止下列损害古树名木的行为：（一）砍伐；（二）擅自移植；（三）剥损树皮、掘根；（四）在古树名木树冠垂直投影向外五米范围内修建建筑物或者构筑物、敷设管线、架设电线、硬化地面、挖坑取土、淹渍或者封死地面、使用明火、倾倒废渣废水等有害物质；（五）刻画钉钉、缠绕绳索铁丝、攀树折枝、使用树干作支撑物或者悬挂物体；（六）其他损害古树名木的行为。
清单禁止适用
-/
def check_615757c8efba_21 : Rule := ⟨.prohibition, "禁止下列损害古树名木的行为：", ["砍伐", "擅自移植", "剥损树皮、掘根", "在古树名木树冠垂直投影向外五米范围内修建建筑物或者构筑物、敷设管线、架设电线、硬化地面、挖坑取土、淹渍或者封死地面、使用明火、倾倒废渣废水等有害物质", "刻画钉钉、缠绕绳索铁丝、攀树折枝、使用树干作支撑物或者悬挂物体", "其他损害古树名木的行为"]⟩
theorem rule_615757c8efba_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_615757c8efba_21.items[k]? = some s) (a : eligible e s) :
    review check_615757c8efba_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_615757c8efba_21 e k s h a
example : tests check_615757c8efba_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第二十四条（节选）　决算报告应当重点说明下列内容：（一）贯彻落实党中央重大方针政策和决策部署、省委工作要求情况；（二）重大收入和支出政策调整变化情况；（三）本级预算调整情况；（四）收入和支出完成预算情况；（五）重点支出和重大项目的资金使用绩效与政策实施效果情况；（六）政府债务规模、期限、结构、使用、偿还、风险等情况；（七）超收收入的安排情况，预备费、预算周转金和预算稳定调节基金的使用情况；（八）其他需要重点说明的内容。
清单义务适用
-/
def check_3becb9c2f46d_24 : Rule := ⟨.duty, "决算报告应当重点说明下列内容：", ["贯彻落实党中央重大方针政策和决策部署、省委工作要求情况", "重大收入和支出政策调整变化情况", "本级预算调整情况", "收入和支出完成预算情况", "重点支出和重大项目的资金使用绩效与政策实施效果情况", "政府债务规模、期限、结构、使用、偿还、风险等情况", "超收收入的安排情况，预备费、预算周转金和预算稳定调节基金的使用情况", "其他需要重点说明的内容"]⟩
theorem rule_3becb9c2f46d_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_3becb9c2f46d_24.items[k]? = some s) (a : eligible e s) :
    review check_3becb9c2f46d_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3becb9c2f46d_24 e k s h a
example : tests check_3becb9c2f46d_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第三十七条（节选）　申请书应当载明以下事项：（一）申请人和被申请人的姓名或者名称、地址、邮政编码、法定代表人姓名和职务；（二）请求的事项、事实、理由和相关证据；（三）争议土地的位置、面积和四至范围。
清单义务适用
-/
def check_21ef2179a007_37 : Rule := ⟨.duty, "申请书应当载明以下事项：", ["申请人和被申请人的姓名或者名称、地址、邮政编码、法定代表人姓名和职务", "请求的事项、事实、理由和相关证据", "争议土地的位置、面积和四至范围"]⟩
theorem rule_21ef2179a007_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_21ef2179a007_37.items[k]? = some s) (a : eligible e s) :
    review check_21ef2179a007_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_21ef2179a007_37 e k s h a
example : tests check_21ef2179a007_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第二十六条（节选）　建设单位应当履行下列扬尘污染防治职责：（一）将施工工地扬尘污染防治纳入文明施工管理范畴，建立扬尘控制责任制度，防治扬尘污染的费用列入工程造价；（二）将施工现场扬尘污染防治措施列入招标文件；（三）在施工承包合同中明确施工单位的扬尘污染防治责任并监督落实；（四）在工程监理合同中规定扬尘污染防治内容并监督落实；（五）法律、法规和省人民政府规定的其他扬尘污染防治措施。
清单义务适用
-/
def check_2d7c3fc23df0_26 : Rule := ⟨.duty, "建设单位应当履行下列扬尘污染防治职责：", ["将施工工地扬尘污染防治纳入文明施工管理范畴，建立扬尘控制责任制度，防治扬尘污染的费用列入工程造价", "将施工现场扬尘污染防治措施列入招标文件", "在施工承包合同中明确施工单位的扬尘污染防治责任并监督落实", "在工程监理合同中规定扬尘污染防治内容并监督落实", "法律、法规和省人民政府规定的其他扬尘污染防治措施"]⟩
theorem rule_2d7c3fc23df0_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_2d7c3fc23df0_26.items[k]? = some s) (a : eligible e s) :
    review check_2d7c3fc23df0_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2d7c3fc23df0_26 e k s h a
example : tests check_2d7c3fc23df0_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第三十八条（节选）　气象主管机构所属气象台站发布台风黄色预警信号后，有关部门及相关人员除采取本条例第三十七条规定的应急处置措施外，还应当采取下列气象灾害应急处置措施：（一）辖区内有危房区的乡镇人民政府、街道办事处检查相关的防灾抗灾准备工作，督促业主对危房进行加固，确定并公布拟向公众开放的紧急避难场所；（二）供电部门根据情况断开对行人有危险的部分电源；（三）交通运输、海事、农业农村部门依照职责加强检查落实船舶各项防避台风措施，根据情况撤离沿海养殖渔排人员；（四）相关水域水上作业和过往的船舶回港避风，采取措施防止船舶走锚、搁浅和碰撞，确实不能回港避风的应当选择适当水域和方式避风；（五）其他应急处置措施。
清单义务适用
-/
def check_8dff7c4621df_38 : Rule := ⟨.duty, "气象主管机构所属气象台站发布台风黄色预警信号后，有关部门及相关人员除采取本条例第三十七条规定的应急处置措施外，还应当采取下列气象灾害应急处置措施：", ["辖区内有危房区的乡镇人民政府、街道办事处检查相关的防灾抗灾准备工作，督促业主对危房进行加固，确定并公布拟向公众开放的紧急避难场所", "供电部门根据情况断开对行人有危险的部分电源", "交通运输、海事、农业农村部门依照职责加强检查落实船舶各项防避台风措施，根据情况撤离沿海养殖渔排人员", "相关水域水上作业和过往的船舶回港避风，采取措施防止船舶走锚、搁浅和碰撞，确实不能回港避风的应当选择适当水域和方式避风", "其他应急处置措施"]⟩
theorem rule_8dff7c4621df_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_8dff7c4621df_38.items[k]? = some s) (a : eligible e s) :
    review check_8dff7c4621df_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8dff7c4621df_38 e k s h a
example : tests check_8dff7c4621df_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第三十九条（节选）　气象主管机构所属气象台站发布台风橙色预警信号后，有关部门及相关人员除采取本条例第三十七条、第三十八条规定的应急处置措施外，还应当采取下列气象灾害应急处置措施：（一）学校停课；（二）停止室内大型集会；（三）旅游景区景点停止营业；（四）其他应急处置措施。
清单义务适用
-/
def check_8dff7c4621df_39 : Rule := ⟨.duty, "气象主管机构所属气象台站发布台风橙色预警信号后，有关部门及相关人员除采取本条例第三十七条、第三十八条规定的应急处置措施外，还应当采取下列气象灾害应急处置措施：", ["学校停课", "停止室内大型集会", "旅游景区景点停止营业", "其他应急处置措施"]⟩
theorem rule_8dff7c4621df_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_8dff7c4621df_39.items[k]? = some s) (a : eligible e s) :
    review check_8dff7c4621df_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8dff7c4621df_39 e k s h a
example : tests check_8dff7c4621df_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十条（节选）　气象主管机构所属气象台站发布台风红色预警信号后，有关部门及相关人员除采取本条例第三十七条、第三十八条、第三十九条规定的应急处置措施外，还应当采取下列气象灾害应急处置措施：（一）电影院、网吧、歌舞厅等娱乐场所停止营业；（二）交通运输部门根据情况减少或者停止公共交通服务；（三）企事业单位根据情况停工、停业；（四）其他应急处置措施。
清单义务适用
-/
def check_8dff7c4621df_40 : Rule := ⟨.duty, "气象主管机构所属气象台站发布台风红色预警信号后，有关部门及相关人员除采取本条例第三十七条、第三十八条、第三十九条规定的应急处置措施外，还应当采取下列气象灾害应急处置措施：", ["电影院、网吧、歌舞厅等娱乐场所停止营业", "交通运输部门根据情况减少或者停止公共交通服务", "企事业单位根据情况停工、停业", "其他应急处置措施"]⟩
theorem rule_8dff7c4621df_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_8dff7c4621df_40.items[k]? = some s) (a : eligible e s) :
    review check_8dff7c4621df_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8dff7c4621df_40 e k s h a
example : tests check_8dff7c4621df_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十四条（节选）　具体承担下列工作：（一）督促、协调落实河长、湖长确定的事项；（二）根据国家有关规定，组织编制河湖管理保护方案，报同级河长、湖长审定，并负责方案具体组织、协调、分办、督办等实施工作；（三）协助河长、湖长做好巡河湖工作，准备相关巡查资料，协调安排相关检测事宜；（四）开展河长制、湖长制宣传教育工作；（五）其他应当承担的工作。
清单职责适用
-/
def check_74a952cfd2f9_14 : Rule := ⟨.responsibility, "具体承担下列工作：", ["督促、协调落实河长、湖长确定的事项", "根据国家有关规定，组织编制河湖管理保护方案，报同级河长、湖长审定，并负责方案具体组织、协调、分办、督办等实施工作", "协助河长、湖长做好巡河湖工作，准备相关巡查资料，协调安排相关检测事宜", "开展河长制、湖长制宣传教育工作", "其他应当承担的工作"]⟩
theorem rule_74a952cfd2f9_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_74a952cfd2f9_14.items[k]? = some s) (a : eligible e s) :
    review check_74a952cfd2f9_14 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_74a952cfd2f9_14 e k s h a
example : tests check_74a952cfd2f9_14 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二十五条（节选）　抚育或者更新采伐沿海防护林应当遵守以下规定：（一）采取单株择伐方式；（二）采伐强度不超过林木蓄积量的20%，采伐后保留的林分郁闭度不低于0.5。
清单义务适用
-/
def check_8e65e8c1b75f_25 : Rule := ⟨.duty, "抚育或者更新采伐沿海防护林应当遵守以下规定：", ["采取单株择伐方式", "采伐强度不超过林木蓄积量的20%，采伐后保留的林分郁闭度不低于0.5"]⟩
theorem rule_8e65e8c1b75f_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_8e65e8c1b75f_25.items[k]? = some s) (a : eligible e s) :
    review check_8e65e8c1b75f_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8e65e8c1b75f_25 e k s h a
example : tests check_8e65e8c1b75f_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十五条（节选）　测绘地理信息项目实行发包、承包的，应当遵守以下规定：（一）发包单位不得向不具有相应测绘资质等级的单位发包；（二）发包单位不得向超出测绘资质证书核准业务范围的测绘单位发包；（三）发包单位不得迫使测绘单位以低于测绘成本价格承包；（四）承包单位不得将承包的测绘地理信息项目转包；（五）承包单位分包的业务量不得大于该项目总承包业务量的40%；（六）接受分包单位不得将测绘地理信息项目再次分包。
清单义务适用
-/
def check_259d9aa9d1dc_15 : Rule := ⟨.duty, "测绘地理信息项目实行发包、承包的，应当遵守以下规定：", ["发包单位不得向不具有相应测绘资质等级的单位发包", "发包单位不得向超出测绘资质证书核准业务范围的测绘单位发包", "发包单位不得迫使测绘单位以低于测绘成本价格承包", "承包单位不得将承包的测绘地理信息项目转包", "承包单位分包的业务量不得大于该项目总承包业务量的40%", "接受分包单位不得将测绘地理信息项目再次分包"]⟩
theorem rule_259d9aa9d1dc_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_259d9aa9d1dc_15.items[k]? = some s) (a : eligible e s) :
    review check_259d9aa9d1dc_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_259d9aa9d1dc_15 e k s h a
example : tests check_259d9aa9d1dc_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第五条（节选）　海上搜救应当遵循以下原则：（一）政府领导、社会参与；（二）分级管理、属地为主；（三）统一指挥、科学救助；（四）就近、快速、有效；（五）预防与搜救相结合、专业搜救与社会搜救相结合、自救与他救相结合。
清单义务适用
-/
def check_40a5c8f5e54a_5 : Rule := ⟨.duty, "海上搜救应当遵循以下原则：", ["政府领导、社会参与", "分级管理、属地为主", "统一指挥、科学救助", "就近、快速、有效", "预防与搜救相结合、专业搜救与社会搜救相结合、自救与他救相结合"]⟩
theorem rule_40a5c8f5e54a_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_40a5c8f5e54a_5.items[k]? = some s) (a : eligible e s) :
    review check_40a5c8f5e54a_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_40a5c8f5e54a_5 e k s h a
example : tests check_40a5c8f5e54a_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第十九条（节选）　行政检查主体实施行政检查，可以采取下列措施：（一）询问有关人员；（二）查阅、调取、复制相关资料（含电子数据）；（三）实地调查、勘查；（四）遥感监控、在线监测；（五）抽样检验、检测、鉴定；（六）法律、法规、规章规定的其他措施。
清单许可适用
-/
def check_ea681ae97780_19 : Rule := ⟨.option, "行政检查主体实施行政检查，可以采取下列措施：", ["询问有关人员", "查阅、调取、复制相关资料（含电子数据）", "实地调查、勘查", "遥感监控、在线监测", "抽样检验、检测、鉴定", "法律、法规、规章规定的其他措施"]⟩
theorem rule_ea681ae97780_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_ea681ae97780_19.items[k]? = some s) (a : eligible e s) :
    review check_ea681ae97780_19 e (k+1) = resolve .option (e.acted s) :=
  applicable check_ea681ae97780_19 e k s h a
example : tests check_ea681ae97780_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第十八条（节选）　任何单位和个人不得实施下列对生态环境监测数据弄虚作假的行为：（一）更换、隐匿、遗弃监测样品，或者通过擅自变更采样点位、时间等方式改变监测样品的污染物浓度、组成、状态等性质，干扰采样环境或者采样活动；（二）通过故意减少监测频次、漏检监测项目、改变监测条件等手段篡改、伪造监测数据；（三）编造、伪造、销毁原始记录，或者编造、伪造监测数据、监测时间等信息，未开展实质性的生态环境监测活动直接出具监测数据或者报告；（四）通过不正常运行或者破坏监测监控设备及辅助设施，不正当设置监测仪器及设备参数、使用软硬件作弊工具等手段使监测数据失真；（五）虚假标记自动监测设备状况、工况，导致自动监测数据与实际排放状况不符；（六）其他对生态环境监测数据弄虚作假的行为。
清单禁止适用
-/
def check_764739cdae21_18 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列对生态环境监测数据弄虚作假的行为：", ["更换、隐匿、遗弃监测样品，或者通过擅自变更采样点位、时间等方式改变监测样品的污染物浓度、组成、状态等性质，干扰采样环境或者采样活动", "通过故意减少监测频次、漏检监测项目、改变监测条件等手段篡改、伪造监测数据", "编造、伪造、销毁原始记录，或者编造、伪造监测数据、监测时间等信息，未开展实质性的生态环境监测活动直接出具监测数据或者报告", "通过不正常运行或者破坏监测监控设备及辅助设施，不正当设置监测仪器及设备参数、使用软硬件作弊工具等手段使监测数据失真", "虚假标记自动监测设备状况、工况，导致自动监测数据与实际排放状况不符", "其他对生态环境监测数据弄虚作假的行为"]⟩
theorem rule_764739cdae21_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_764739cdae21_18.items[k]? = some s) (a : eligible e s) :
    review check_764739cdae21_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_764739cdae21_18 e k s h a
example : tests check_764739cdae21_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第五十三条（节选）　申请转让探矿权、采矿权，应当向颁发勘查许可证、采矿许可证的自然资源主管部门提交下列文件：（一）转让申请书；（二）转让人与受让人签订的转让合同；（三）受让人资质条件的证明文件；（四）转让人符合转让条件的证明文件；（五）矿产资源勘查或者开采情况报告和有关文件；（六）法律、法规规定应当提交的其他文件。
清单义务适用
-/
def check_06c0be1e6aae_53 : Rule := ⟨.duty, "申请转让探矿权、采矿权，应当向颁发勘查许可证、采矿许可证的自然资源主管部门提交下列文件：", ["转让申请书", "转让人与受让人签订的转让合同", "受让人资质条件的证明文件", "转让人符合转让条件的证明文件", "矿产资源勘查或者开采情况报告和有关文件", "法律、法规规定应当提交的其他文件"]⟩
theorem rule_06c0be1e6aae_53 (e : Evidence) (k : Nat) (s : String)
    (h : check_06c0be1e6aae_53.items[k]? = some s) (a : eligible e s) :
    review check_06c0be1e6aae_53 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_06c0be1e6aae_53 e k s h a
example : tests check_06c0be1e6aae_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第六十六条（节选）　自然资源主管部门在依法履行监督检查职责、查处矿产资源违法行为时，可以采取下列措施：（一）询问违法案件行为人、嫌疑人和证人；（二）责令停止违法行为；（三）依法先行登记保存与违法案件相关的书证、物证及其他证据；（四）停止办理相关事项的审批和登记发证等手续。
清单许可适用
-/
def check_06c0be1e6aae_66 : Rule := ⟨.option, "自然资源主管部门在依法履行监督检查职责、查处矿产资源违法行为时，可以采取下列措施：", ["询问违法案件行为人、嫌疑人和证人", "责令停止违法行为", "依法先行登记保存与违法案件相关的书证、物证及其他证据", "停止办理相关事项的审批和登记发证等手续"]⟩
theorem rule_06c0be1e6aae_66 (e : Evidence) (k : Nat) (s : String)
    (h : check_06c0be1e6aae_66.items[k]? = some s) (a : eligible e s) :
    review check_06c0be1e6aae_66 e (k+1) = resolve .option (e.acted s) :=
  applicable check_06c0be1e6aae_66 e k s h a
example : tests check_06c0be1e6aae_66 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第二十五条（节选）　重点用能单位应当采取下列节能措施：（一）建立节能工作目标责任制，制定节能计划，实行能源成本核算制度和控制管理制度；（二）建立能耗监测端系统，实时向省能耗在线监测系统传输数据；（三）对能源生产、转换和消费进行全面检查和分析；（四）加强能源计量管理，配备、使用能源计量器具，建立能源消耗统计台账，定期对主要用能设备及本单位能源利用状况进行分析；（五）设立能源管理岗位，按照国家规定的条件聘任能源管理负责人，并报节能主管部门和行业主管部门备案；（六）对能源管理岗位人员进行节能培训。
清单义务适用
-/
def check_2eb23fab9946_25 : Rule := ⟨.duty, "重点用能单位应当采取下列节能措施：", ["建立节能工作目标责任制，制定节能计划，实行能源成本核算制度和控制管理制度", "建立能耗监测端系统，实时向省能耗在线监测系统传输数据", "对能源生产、转换和消费进行全面检查和分析", "加强能源计量管理，配备、使用能源计量器具，建立能源消耗统计台账，定期对主要用能设备及本单位能源利用状况进行分析", "设立能源管理岗位，按照国家规定的条件聘任能源管理负责人，并报节能主管部门和行业主管部门备案", "对能源管理岗位人员进行节能培训"]⟩
theorem rule_2eb23fab9946_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_2eb23fab9946_25.items[k]? = some s) (a : eligible e s) :
    review check_2eb23fab9946_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2eb23fab9946_25 e k s h a
example : tests check_2eb23fab9946_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第四十四条（节选）　任何单位和个人不得实施下列扰乱集邮市场经营秩序的行为：（一）在发行日前销售邮资凭证；（二）低于面值或售价销售邮资凭证；（三）擅自从事集邮票品的进出口业务；（四）擅自开办集邮票品集中交易市场；（五）非法印制、倒卖、伪造或者变造集邮票品；（六）经营国家禁止流通的集邮票品；（七）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_54f7ec134c97_44 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列扰乱集邮市场经营秩序的行为：", ["在发行日前销售邮资凭证", "低于面值或售价销售邮资凭证", "擅自从事集邮票品的进出口业务", "擅自开办集邮票品集中交易市场", "非法印制、倒卖、伪造或者变造集邮票品", "经营国家禁止流通的集邮票品", "法律、法规禁止的其他行为"]⟩
theorem rule_54f7ec134c97_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_54f7ec134c97_44.items[k]? = some s) (a : eligible e s) :
    review check_54f7ec134c97_44 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_54f7ec134c97_44 e k s h a
example : tests check_54f7ec134c97_44 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十九条（节选）　禁止实施下列扰乱铁路运营秩序的行为：（一）强占他人座位、铺位；（二）散布影响铁路安全的谣言；（三）以醉酒闹事、强行讨要等方式滋扰旅客；（四）强闯进站、出站闸机或者验票口；（五）法律、法规禁止的其他扰乱铁路运营秩序的行为。
清单禁止适用
-/
def check_bdadb3aadfc6_19 : Rule := ⟨.prohibition, "禁止实施下列扰乱铁路运营秩序的行为：", ["强占他人座位、铺位", "散布影响铁路安全的谣言", "以醉酒闹事、强行讨要等方式滋扰旅客", "强闯进站、出站闸机或者验票口", "法律、法规禁止的其他扰乱铁路运营秩序的行为"]⟩
theorem rule_bdadb3aadfc6_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_bdadb3aadfc6_19.items[k]? = some s) (a : eligible e s) :
    review check_bdadb3aadfc6_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_bdadb3aadfc6_19 e k s h a
example : tests check_bdadb3aadfc6_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第十三条（节选）　协商代表应当履行下列职责：（一）参加集体协商会议；（二）向本方人员征求意见，回答询问；（三）搜集与集体协商有关的情况和资料；（四）代表本方参加集体协商争议的处理；（五）协商代表应当履行的其他职责。
清单义务适用
-/
def check_c4ae13643224_13 : Rule := ⟨.duty, "协商代表应当履行下列职责：", ["参加集体协商会议", "向本方人员征求意见，回答询问", "搜集与集体协商有关的情况和资料", "代表本方参加集体协商争议的处理", "协商代表应当履行的其他职责"]⟩
theorem rule_c4ae13643224_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_c4ae13643224_13.items[k]? = some s) (a : eligible e s) :
    review check_c4ae13643224_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c4ae13643224_13 e k s h a
example : tests check_c4ae13643224_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第二十二条（节选）　协商双方在正式协商前应当进行下列准备工作：（一）拟定协商议题；（二）商定协商的时间、地点；（三）收集与本次协商议题有关的情况和资料；（四）了解与协商议题有关的法律、法规和其他有关规定；（五）其他需要准备的工作。
清单义务适用
-/
def check_c4ae13643224_22 : Rule := ⟨.duty, "协商双方在正式协商前应当进行下列准备工作：", ["拟定协商议题", "商定协商的时间、地点", "收集与本次协商议题有关的情况和资料", "了解与协商议题有关的法律、法规和其他有关规定", "其他需要准备的工作"]⟩
theorem rule_c4ae13643224_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_c4ae13643224_22.items[k]? = some s) (a : eligible e s) :
    review check_c4ae13643224_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c4ae13643224_22 e k s h a
example : tests check_c4ae13643224_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第十六条（节选）　船舶所有人申请办理船舶所有权登记时，应当提交以下申请材料：（一）申请人合法身份的证明文件；（二）船舶所有权取得的证明文件；（三）经授权的船舶检验机构签发的船舶技术参数证明。
清单义务适用
-/
def check_b4a055744cc3_16 : Rule := ⟨.duty, "船舶所有人申请办理船舶所有权登记时，应当提交以下申请材料：", ["申请人合法身份的证明文件", "船舶所有权取得的证明文件", "经授权的船舶检验机构签发的船舶技术参数证明"]⟩
theorem rule_b4a055744cc3_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_b4a055744cc3_16.items[k]? = some s) (a : eligible e s) :
    review check_b4a055744cc3_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b4a055744cc3_16 e k s h a
example : tests check_b4a055744cc3_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
