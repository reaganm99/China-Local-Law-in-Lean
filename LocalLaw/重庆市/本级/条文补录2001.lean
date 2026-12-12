import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第五十条（节选）　自贸试验区应当加强以下人才服务保障：（一）建立以用人主体认可、业内认同和业绩薪酬为导向的综合人才评价认定机制，按照国家有关规定制定高层次人才认定标准，推动国内外职业资格互认；（二）优化完善人才的引进激励机制和创新创业激励机制，在人才引进培养、科技成果转化、股权激励、创业孵化、创投融资、产业扶持等方面先行先试，为各类人才提供创业与发展平台；（三）为符合条件的人才提供住房、子女教育、健康医疗、学习培训、出入境和居留等支持和便利，创新建设国际社区。
清单义务适用
-/
def check_13bb0ee18277_50 : Rule := ⟨.duty, "自贸试验区应当加强以下人才服务保障：", ["建立以用人主体认可、业内认同和业绩薪酬为导向的综合人才评价认定机制，按照国家有关规定制定高层次人才认定标准，推动国内外职业资格互认", "优化完善人才的引进激励机制和创新创业激励机制，在人才引进培养、科技成果转化、股权激励、创业孵化、创投融资、产业扶持等方面先行先试，为各类人才提供创业与发展平台", "为符合条件的人才提供住房、子女教育、健康医疗、学习培训、出入境和居留等支持和便利，创新建设国际社区"]⟩
theorem rule_13bb0ee18277_50 (e : Evidence) (k : Nat) (s : String)
    (h : check_13bb0ee18277_50.items[k]? = some s) (a : eligible e s) :
    review check_13bb0ee18277_50 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_13bb0ee18277_50 e k s h a
example : tests check_13bb0ee18277_50 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第五十二条（节选）　自贸试验区应当开展以下工作加强知识产权保护：（一）开展知识产权综合管理改革试点，建立高效的知识产权综合协调机制；（二）搭建知识产权公共服务平台，提供便利化专业化知识产权服务；（三）建设知识产权侵权举报投诉和维权援助平台，建立跨部门知识产权执法、司法协作机制，完善调解、仲裁、行政裁决、诉讼等多元化纠纷解决机制；（四）建立重点产业专利导航制度和重点产业快速协同保护机制；（五）完善知识产权价值评估体系，推动知识产权质押融资，探索知识产权证券化。
清单义务适用
-/
def check_13bb0ee18277_52 : Rule := ⟨.duty, "自贸试验区应当开展以下工作加强知识产权保护：", ["开展知识产权综合管理改革试点，建立高效的知识产权综合协调机制", "搭建知识产权公共服务平台，提供便利化专业化知识产权服务", "建设知识产权侵权举报投诉和维权援助平台，建立跨部门知识产权执法、司法协作机制，完善调解、仲裁、行政裁决、诉讼等多元化纠纷解决机制", "建立重点产业专利导航制度和重点产业快速协同保护机制", "完善知识产权价值评估体系，推动知识产权质押融资，探索知识产权证券化"]⟩
theorem rule_13bb0ee18277_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_13bb0ee18277_52.items[k]? = some s) (a : eligible e s) :
    review check_13bb0ee18277_52 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_13bb0ee18277_52 e k s h a
example : tests check_13bb0ee18277_52 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第七条（节选）　乡、民族乡、镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议；（三）讨论决定本行政区域内的经济、社会、文化、生态、民生等方面的建设计划和重大事项；（四）审查和批准本级财政预算和预算执行情况的报告；（五）选举本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长；（六）接受本级人民代表大会代表、主席、副主席，乡长、副乡长，镇长、副镇长的辞职；（七）罢免本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长；（八）听取和审查本级人民代表大会主席团的工作报告，听取和审查本级人民政府的工作报告；（九）听取和审议本级人民政府的专项工作报告；（十）撤销本级人民代表大会主席团的不适当的决议和决定，撤销本级人民政府的不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益，保护农村承包经营户、个体工商户的合法权益；（十三）保障少数民族的权利；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_2469a33f4d6e_7 : Rule := ⟨.power, "乡、民族乡、镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议", "讨论决定本行政区域内的经济、社会、文化、生态、民生等方面的建设计划和重大事项", "审查和批准本级财政预算和预算执行情况的报告", "选举本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长", "接受本级人民代表大会代表、主席、副主席，乡长、副乡长，镇长、副镇长的辞职", "罢免本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长", "听取和审查本级人民代表大会主席团的工作报告，听取和审查本级人民政府的工作报告", "听取和审议本级人民政府的专项工作报告", "撤销本级人民代表大会主席团的不适当的决议和决定，撤销本级人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益，保护农村承包经营户、个体工商户的合法权益", "保障少数民族的权利", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_2469a33f4d6e_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_2469a33f4d6e_7.items[k]? = some s) (a : eligible e s) :
    review check_2469a33f4d6e_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_2469a33f4d6e_7 e k s h a
example : tests check_2469a33f4d6e_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三十一条（节选）　乡、民族乡、镇人民代表大会主席团负责筹备、召集和主持本级人民代表大会会议，负责下列工作：（一）确定会议召开日期；（二）决定列席会议人员名单；（三）通过代表资格的审查报告；（四）拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提请代表大会审议通过；（五）决定代表联名提出的议案是否列入代表大会会议议程；（六）依照法定程序确定本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单；（七）决定对质询案的处理和将罢免案提请大会审议；（八）提出各项决议、决定草案，提请代表大会审议和表决；（九）组织本级人民代表大会选举、通过的国家工作人员进行宪法宣誓。
清单职责适用
-/
def check_2469a33f4d6e_31 : Rule := ⟨.responsibility, "乡、民族乡、镇人民代表大会主席团负责筹备、召集和主持本级人民代表大会会议，负责下列工作：", ["确定会议召开日期", "决定列席会议人员名单", "通过代表资格的审查报告", "拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提请代表大会审议通过", "决定代表联名提出的议案是否列入代表大会会议议程", "依照法定程序确定本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单", "决定对质询案的处理和将罢免案提请大会审议", "提出各项决议、决定草案，提请代表大会审议和表决", "组织本级人民代表大会选举、通过的国家工作人员进行宪法宣誓"]⟩
theorem rule_2469a33f4d6e_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_2469a33f4d6e_31.items[k]? = some s) (a : eligible e s) :
    review check_2469a33f4d6e_31 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_2469a33f4d6e_31 e k s h a
example : tests check_2469a33f4d6e_31 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十四条（节选）　在人民调解活动中，纠纷当事人承担下列义务：（一）如实陈述纠纷事实，提供相关证据材料；（二）遵守调解规则；（三）履行人民调解协议；（四）不得加剧纠纷、激化矛盾。
清单义务适用
-/
def check_d7c2c61d3d90_24 : Rule := ⟨.duty, "在人民调解活动中，纠纷当事人承担下列义务：", ["如实陈述纠纷事实，提供相关证据材料", "遵守调解规则", "履行人民调解协议", "不得加剧纠纷、激化矛盾"]⟩
theorem rule_d7c2c61d3d90_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_d7c2c61d3d90_24.items[k]? = some s) (a : eligible e s) :
    review check_d7c2c61d3d90_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d7c2c61d3d90_24 e k s h a
example : tests check_d7c2c61d3d90_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第二十七条（节选）　供用电合同应当具备以下条款：（一）供用电方式、供电质量和供电时间；（二）用电容量和用电地址、用电性质；（三）计量方式和电价、电费结算方式；（四）供用电设施维护责任的划分；（五）合同的有效期限；（六）违约责任；（七）双方共同认为应当约定的其他条款。
清单义务适用
-/
def check_9b38fdc929af_27 : Rule := ⟨.duty, "供用电合同应当具备以下条款：", ["供用电方式、供电质量和供电时间", "用电容量和用电地址、用电性质", "计量方式和电价、电费结算方式", "供用电设施维护责任的划分", "合同的有效期限", "违约责任", "双方共同认为应当约定的其他条款"]⟩
theorem rule_9b38fdc929af_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_9b38fdc929af_27.items[k]? = some s) (a : eligible e s) :
    review check_9b38fdc929af_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9b38fdc929af_27 e k s h a
example : tests check_9b38fdc929af_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第二十一条（节选）　国家机关应当向社会公开下列事项：（一）本机关信访工作机构的网址、通信地址、投诉电话、接待地址以及接待时间；（二）受理信访事项的范围；（三）办理信访事项的程序；（四）查询信访事项办理进展、结果的方式；（五）与信访工作有关的法律、法规、规章、工作制度；（六）其他应当公开的事项。
清单义务适用
-/
def check_1c2cf33144fc_21 : Rule := ⟨.duty, "国家机关应当向社会公开下列事项：", ["本机关信访工作机构的网址、通信地址、投诉电话、接待地址以及接待时间", "受理信访事项的范围", "办理信访事项的程序", "查询信访事项办理进展、结果的方式", "与信访工作有关的法律、法规、规章、工作制度", "其他应当公开的事项"]⟩
theorem rule_1c2cf33144fc_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_1c2cf33144fc_21.items[k]? = some s) (a : eligible e s) :
    review check_1c2cf33144fc_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1c2cf33144fc_21 e k s h a
example : tests check_1c2cf33144fc_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第五条（节选）　市、区县（自治县）卫生健康主管部门是公共场所控制吸烟工作的主管部门，应当依法履行以下职责：（一）部署、组织、指导、协调公共场所控制吸烟宣传和烟草危害的健康教育；（二）组织、监测和评估公共场所控制吸烟工作；（三）组织医疗卫生机构开展戒烟医疗服务、提供戒烟咨询和指导；（四）法律法规规定的其他职责。
清单义务适用
-/
def check_7f803890da3c_5 : Rule := ⟨.duty, "市、区县（自治县）卫生健康主管部门是公共场所控制吸烟工作的主管部门，应当依法履行以下职责：", ["部署、组织、指导、协调公共场所控制吸烟宣传和烟草危害的健康教育", "组织、监测和评估公共场所控制吸烟工作", "组织医疗卫生机构开展戒烟医疗服务、提供戒烟咨询和指导", "法律法规规定的其他职责"]⟩
theorem rule_7f803890da3c_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f803890da3c_5.items[k]? = some s) (a : eligible e s) :
    review check_7f803890da3c_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7f803890da3c_5 e k s h a
example : tests check_7f803890da3c_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三十五条（节选）　经营企业聘用的从事公共汽车客运的驾驶员等从业人员，应当具备以下条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及运营安全的疾病或者病史；（三）无吸毒或者暴力犯罪记录。
清单义务适用
-/
def check_e8bbcef12b25_35 : Rule := ⟨.duty, "经营企业聘用的从事公共汽车客运的驾驶员等从业人员，应当具备以下条件：", ["具有履行岗位职责的能力", "身心健康，无可能危及运营安全的疾病或者病史", "无吸毒或者暴力犯罪记录"]⟩
theorem rule_e8bbcef12b25_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_e8bbcef12b25_35.items[k]? = some s) (a : eligible e s) :
    review check_e8bbcef12b25_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e8bbcef12b25_35 e k s h a
example : tests check_e8bbcef12b25_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第二十三条（节选）　公园管理机构应当遵守以下规定：（一）严格按照规划要求实施公园的建设和管理；（二）保证园内设备设施完好；（三）保持公园环境整洁，园内水体符合观赏要求；（四）确保废气、废水、噪声不超过环境保护部门规定的标准；（五）在公园的醒目处设置导游图牌和服务指示牌；（六）建立健全安全管理制度，维护公园秩序，确保园内各类活动的有序开展和游乐设施的正常运行和游客安全；（七）不得划定收费的摄影点。
清单义务适用
-/
def check_52d3e02b61e6_23 : Rule := ⟨.duty, "公园管理机构应当遵守以下规定：", ["严格按照规划要求实施公园的建设和管理", "保证园内设备设施完好", "保持公园环境整洁，园内水体符合观赏要求", "确保废气、废水、噪声不超过环境保护部门规定的标准", "在公园的醒目处设置导游图牌和服务指示牌", "建立健全安全管理制度，维护公园秩序，确保园内各类活动的有序开展和游乐设施的正常运行和游客安全", "不得划定收费的摄影点"]⟩
theorem rule_52d3e02b61e6_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_52d3e02b61e6_23.items[k]? = some s) (a : eligible e s) :
    review check_52d3e02b61e6_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_52d3e02b61e6_23 e k s h a
example : tests check_52d3e02b61e6_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第九条（节选）　应聘辅警应当具备下列基本条件：（一）具有中华人民共和国国籍；（二）拥护中华人民共和国宪法，遵守国家法律法规，品行端正；（三）十八周岁以上，三十五周岁以下；（四）具有履行岗位职责所需的工作能力，文职辅警应当具备大专以上学历，勤务辅警应当具备高中以上学历；（五）具有正常履行岗位职责所需的身体条件和心理素质；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_bbf1aaed97cc_9 : Rule := ⟨.duty, "应聘辅警应当具备下列基本条件：", ["具有中华人民共和国国籍", "拥护中华人民共和国宪法，遵守国家法律法规，品行端正", "十八周岁以上，三十五周岁以下", "具有履行岗位职责所需的工作能力，文职辅警应当具备大专以上学历，勤务辅警应当具备高中以上学历", "具有正常履行岗位职责所需的身体条件和心理素质", "法律、法规规定的其他条件"]⟩
theorem rule_bbf1aaed97cc_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_bbf1aaed97cc_9.items[k]? = some s) (a : eligible e s) :
    review check_bbf1aaed97cc_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bbf1aaed97cc_9 e k s h a
example : tests check_bbf1aaed97cc_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第十条（节选）　个人养犬应当具备下列基本条件：（一）有合法身份证明；（二）有完全民事行为能力；（三）有固定住所。
清单义务适用
-/
def check_94ba3c592b64_10 : Rule := ⟨.duty, "个人养犬应当具备下列基本条件：", ["有合法身份证明", "有完全民事行为能力", "有固定住所"]⟩
theorem rule_94ba3c592b64_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_94ba3c592b64_10.items[k]? = some s) (a : eligible e s) :
    review check_94ba3c592b64_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_94ba3c592b64_10 e k s h a
example : tests check_94ba3c592b64_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
原文节选
第二十条（节选）　在军用无线电固定设施电磁环境保护范围内，禁止从事下列活动：（一）建造、设置影响军用无线电设施设备使用效能的无线电台站、风力发电机、高压输电线、电气化铁路；（二）建造、设置对军用无线电固定设施信号产生阻碍、妨碍的建筑物、构筑物；（三）其他对军用无线电固定设施使用效能和正常工作产生干扰的行为。
清单禁止适用
-/
def check_4f5cb70ea65d_20 : Rule := ⟨.prohibition, "在军用无线电固定设施电磁环境保护范围内，禁止从事下列活动：", ["建造、设置影响军用无线电设施设备使用效能的无线电台站、风力发电机、高压输电线、电气化铁路", "建造、设置对军用无线电固定设施信号产生阻碍、妨碍的建筑物、构筑物", "其他对军用无线电固定设施使用效能和正常工作产生干扰的行为"]⟩
theorem rule_4f5cb70ea65d_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f5cb70ea65d_20.items[k]? = some s) (a : eligible e s) :
    review check_4f5cb70ea65d_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_4f5cb70ea65d_20 e k s h a
example : tests check_4f5cb70ea65d_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第二十七条（节选）　实施劳动保障监察，可以采取以下方式：（一）日常巡视检查；（二）专项执法检查；（三）接受举报、投诉；（四）书面审查；（五）法律、法规规定的其他方式。
清单许可适用
-/
def check_4a656ddb1a62_27 : Rule := ⟨.option, "实施劳动保障监察，可以采取以下方式：", ["日常巡视检查", "专项执法检查", "接受举报、投诉", "书面审查", "法律、法规规定的其他方式"]⟩
theorem rule_4a656ddb1a62_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_4a656ddb1a62_27.items[k]? = some s) (a : eligible e s) :
    review check_4a656ddb1a62_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_4a656ddb1a62_27 e k s h a
example : tests check_4a656ddb1a62_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第二十九条（节选）　实施劳动保障监察应当遵守以下规定：（一）由两名或者两名以上劳动保障监察员共同进行；（二）佩戴劳动保障监察执法标志，出示劳动保障监察证件，表明身份；（三）依法告知监察内容、要求和方式；（四）劳动保障监察员与当事人有直接利害关系的，应当回避；（五）保守被监察单位的商业秘密和有关人员的个人隐私；（六）法律、法规关于劳动保障行政执法的其他规定。
清单义务适用
-/
def check_4a656ddb1a62_29 : Rule := ⟨.duty, "实施劳动保障监察应当遵守以下规定：", ["由两名或者两名以上劳动保障监察员共同进行", "佩戴劳动保障监察执法标志，出示劳动保障监察证件，表明身份", "依法告知监察内容、要求和方式", "劳动保障监察员与当事人有直接利害关系的，应当回避", "保守被监察单位的商业秘密和有关人员的个人隐私", "法律、法规关于劳动保障行政执法的其他规定"]⟩
theorem rule_4a656ddb1a62_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_4a656ddb1a62_29.items[k]? = some s) (a : eligible e s) :
    review check_4a656ddb1a62_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4a656ddb1a62_29 e k s h a
example : tests check_4a656ddb1a62_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第七条（节选）　国有、集体企业及其控股企业和事业单位应当公开下列事项：（一）单位改制方案，破产方案，资产重组方案，重大技术改造方案，环境保护方案，职工裁员、分流、安置方案；（二）年度生产经营目标及其完成情况、财务预决算、资产状况、担保情况、工程建设情况、大宗物资采购情况、承包租赁合同执行情况；（三）重要规章制度，单位内部经济责任制落实情况；（四）劳动（人事）法律法规执行情况，集体合同、劳动（聘用）合同的签订、续订、变更和履行情况；（五）职工工资、福利、奖金分配方案，单位职工养老、医疗、工伤、失业、生育等社会保险费缴纳情况；（六）单位公积金、公益金使用方案，职工培训计划、安全生产、劳动保护、环境保护、计划生育情况；（七）民主评议中级以上管理人员情况、重要岗位人员选聘和任用情况，职工的招聘、晋升、解聘、专业技术职称评聘情况，奖惩制度执行情况；（八）单位高级管理人员工资、奖金等收入的分配方案，单位年度业务招待费用和公费出国出境情况；（九）对依法收取的费用的管理和使用情况以及事业单位其他应当公开的重大事项；（十）其他涉及职工切身利益的法定义务的履行情况。
清单义务适用
-/
def check_1a19c28aa345_7 : Rule := ⟨.duty, "国有、集体企业及其控股企业和事业单位应当公开下列事项：", ["单位改制方案，破产方案，资产重组方案，重大技术改造方案，环境保护方案，职工裁员、分流、安置方案", "年度生产经营目标及其完成情况、财务预决算、资产状况、担保情况、工程建设情况、大宗物资采购情况、承包租赁合同执行情况", "重要规章制度，单位内部经济责任制落实情况", "劳动（人事）法律法规执行情况，集体合同、劳动（聘用）合同的签订、续订、变更和履行情况", "职工工资、福利、奖金分配方案，单位职工养老、医疗、工伤、失业、生育等社会保险费缴纳情况", "单位公积金、公益金使用方案，职工培训计划、安全生产、劳动保护、环境保护、计划生育情况", "民主评议中级以上管理人员情况、重要岗位人员选聘和任用情况，职工的招聘、晋升、解聘、专业技术职称评聘情况，奖惩制度执行情况", "单位高级管理人员工资、奖金等收入的分配方案，单位年度业务招待费用和公费出国出境情况", "对依法收取的费用的管理和使用情况以及事业单位其他应当公开的重大事项", "其他涉及职工切身利益的法定义务的履行情况"]⟩
theorem rule_1a19c28aa345_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_1a19c28aa345_7.items[k]? = some s) (a : eligible e s) :
    review check_1a19c28aa345_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1a19c28aa345_7 e k s h a
example : tests check_1a19c28aa345_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十条（节选）　市级历史文化名城，历史文化名镇、名村、街区，传统风貌区的保护责任人应当履行以下保护责任：（一）保持保护范围内建（构）筑物的传统格局、历史风貌、空间尺度和历史环境要素的完整性；（二）保持保护范围内空间环境的整洁美观；（三）采取有效措施做好防火、防洪防汛、防震、防地质灾害等工作。
清单义务适用
-/
def check_ddf2fb5a196c_30 : Rule := ⟨.duty, "市级历史文化名城，历史文化名镇、名村、街区，传统风貌区的保护责任人应当履行以下保护责任：", ["保持保护范围内建（构）筑物的传统格局、历史风貌、空间尺度和历史环境要素的完整性", "保持保护范围内空间环境的整洁美观", "采取有效措施做好防火、防洪防汛、防震、防地质灾害等工作"]⟩
theorem rule_ddf2fb5a196c_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_ddf2fb5a196c_30.items[k]? = some s) (a : eligible e s) :
    review check_ddf2fb5a196c_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ddf2fb5a196c_30 e k s h a
example : tests check_ddf2fb5a196c_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十一条（节选）　历史建筑保护责任人应当履行以下保护责任：（一）对历史建筑进行日常维护和修缮，保持原有建筑的外部造型、风貌特征；（二）保障结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施，并向所在地的乡（镇）人民政府或者街道办事处报告；（三）转让、出租、出借时，告知受让人、承租人、使用人对历史建筑的保护责任。
清单义务适用
-/
def check_ddf2fb5a196c_31 : Rule := ⟨.duty, "历史建筑保护责任人应当履行以下保护责任：", ["对历史建筑进行日常维护和修缮，保持原有建筑的外部造型、风貌特征", "保障结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施，并向所在地的乡（镇）人民政府或者街道办事处报告", "转让、出租、出借时，告知受让人、承租人、使用人对历史建筑的保护责任"]⟩
theorem rule_ddf2fb5a196c_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_ddf2fb5a196c_31.items[k]? = some s) (a : eligible e s) :
    review check_ddf2fb5a196c_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ddf2fb5a196c_31 e k s h a
example : tests check_ddf2fb5a196c_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第十四条（节选）　地方金融组织不得从事下列活动：（一）吸收或者变相吸收公众存款；（二）挪用、侵占客户资金以及其他资产；（三）以非法手段催收债务；（四）出借、出租或者变相出借、出租金融业务经营许可证件；（五）法律、法规和国家规定禁止从事的其他活动。
清单禁止适用
-/
def check_c676c9272f7e_14 : Rule := ⟨.prohibition, "地方金融组织不得从事下列活动：", ["吸收或者变相吸收公众存款", "挪用、侵占客户资金以及其他资产", "以非法手段催收债务", "出借、出租或者变相出借、出租金融业务经营许可证件", "法律、法规和国家规定禁止从事的其他活动"]⟩
theorem rule_c676c9272f7e_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_c676c9272f7e_14.items[k]? = some s) (a : eligible e s) :
    review check_c676c9272f7e_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_c676c9272f7e_14 e k s h a
example : tests check_c676c9272f7e_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第二十九条（节选）　任何单位和个人不得有以下行为：（一）绕过结算水表取水或者采用其他方式盗用供水；（二）擅自在城市供水管网上直接装泵加压取水；（三）擅自向其他单位或者个人转供城市供水；（四）其他影响城市供水秩序的行为。
清单禁止适用
-/
def check_53c41b5a7915_29 : Rule := ⟨.prohibition, "任何单位和个人不得有以下行为：", ["绕过结算水表取水或者采用其他方式盗用供水", "擅自在城市供水管网上直接装泵加压取水", "擅自向其他单位或者个人转供城市供水", "其他影响城市供水秩序的行为"]⟩
theorem rule_53c41b5a7915_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_53c41b5a7915_29.items[k]? = some s) (a : eligible e s) :
    review check_53c41b5a7915_29 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_53c41b5a7915_29 e k s h a
example : tests check_53c41b5a7915_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十五条（节选）　园林绿化工程建设施工，除遵守本条例第五十条规定外，还应当遵守以下规定：（一）待用泥土或者种植后当天不能清运的余土以及两日内未种植的树穴，应当予以覆盖或者遮盖；（二）对行道树池进行绿化或者覆盖；（三）绿化带、花台的种植泥土不得高于绿化带、花台边沿。
清单义务适用
-/
def check_01c5111672d9_55 : Rule := ⟨.duty, "园林绿化工程建设施工，除遵守本条例第五十条规定外，还应当遵守以下规定：", ["待用泥土或者种植后当天不能清运的余土以及两日内未种植的树穴，应当予以覆盖或者遮盖", "对行道树池进行绿化或者覆盖", "绿化带、花台的种植泥土不得高于绿化带、花台边沿"]⟩
theorem rule_01c5111672d9_55 (e : Evidence) (k : Nat) (s : String)
    (h : check_01c5111672d9_55.items[k]? = some s) (a : eligible e s) :
    review check_01c5111672d9_55 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_01c5111672d9_55 e k s h a
example : tests check_01c5111672d9_55 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八十七条（节选）　追究被监督机关的责任，可以依法采取下列方式：（一）责令限期整改；（二）给予通报批评；（三）责令作出书面检查；（四）责成限期自行纠正不适当的决议、决定、命令；（五）责成限期自行撤销不适当的规范性文件；（六）法律、法规规定可以采取的其他方式。
清单许可适用
-/
def check_5da8a2c44507_87 : Rule := ⟨.option, "追究被监督机关的责任，可以依法采取下列方式：", ["责令限期整改", "给予通报批评", "责令作出书面检查", "责成限期自行纠正不适当的决议、决定、命令", "责成限期自行撤销不适当的规范性文件", "法律、法规规定可以采取的其他方式"]⟩
theorem rule_5da8a2c44507_87 (e : Evidence) (k : Nat) (s : String)
    (h : check_5da8a2c44507_87.items[k]? = some s) (a : eligible e s) :
    review check_5da8a2c44507_87 e (k+1) = resolve .option (e.acted s) :=
  applicable check_5da8a2c44507_87 e k s h a
example : tests check_5da8a2c44507_87 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八十八条（节选）　追究本级人民代表大会选举或者人大常委会任命的国家机关工作人员的责任，可以依法采取下列方式：（一）给予批评教育；（二）责令限期改正；（三）给予通报批评；（四）责令作出书面检查；（五）给予处分；（六）决定撤销职务；（七）向本级人民代表大会提出罢免案；（八）法律、法规规定可以采取的其他方式。
清单许可适用
-/
def check_5da8a2c44507_88 : Rule := ⟨.option, "追究本级人民代表大会选举或者人大常委会任命的国家机关工作人员的责任，可以依法采取下列方式：", ["给予批评教育", "责令限期改正", "给予通报批评", "责令作出书面检查", "给予处分", "决定撤销职务", "向本级人民代表大会提出罢免案", "法律、法规规定可以采取的其他方式"]⟩
theorem rule_5da8a2c44507_88 (e : Evidence) (k : Nat) (s : String)
    (h : check_5da8a2c44507_88.items[k]? = some s) (a : eligible e s) :
    review check_5da8a2c44507_88 e (k+1) = resolve .option (e.acted s) :=
  applicable check_5da8a2c44507_88 e k s h a
example : tests check_5da8a2c44507_88 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第二十三条（节选）　禁止下列拉票贿选行为：（一）使用金钱、有价证券、实物或者提供各种消费活动拉票；（二）指使他人贿赂居民或者选举工作人员；（三）许诺当选后为投票人谋求不正当利益；（四）可能影响选举结果的其他拉票贿选行为。
清单禁止适用
-/
def check_5dc78122069b_23 : Rule := ⟨.prohibition, "禁止下列拉票贿选行为：", ["使用金钱、有价证券、实物或者提供各种消费活动拉票", "指使他人贿赂居民或者选举工作人员", "许诺当选后为投票人谋求不正当利益", "可能影响选举结果的其他拉票贿选行为"]⟩
theorem rule_5dc78122069b_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_5dc78122069b_23.items[k]? = some s) (a : eligible e s) :
    review check_5dc78122069b_23 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_5dc78122069b_23 e k s h a
example : tests check_5dc78122069b_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第二十四条（节选）　居民选举委员会在投票选举前，应当完成下列准备工作：（一）在选举日三十日前公布投票选举的具体时间、地点；（二）核实登记参加选举的居民人数，发放选民证，办理委托投票；（三）提请居民代表会议决定监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单，并在选举日五日前张榜公布；（四）准备票箱和选票，布置选举会场；（五）公布写票方法和其他选举注意事项；（六）其他与选举有关的准备工作。
清单义务适用
-/
def check_5dc78122069b_24 : Rule := ⟨.duty, "居民选举委员会在投票选举前，应当完成下列准备工作：", ["在选举日三十日前公布投票选举的具体时间、地点", "核实登记参加选举的居民人数，发放选民证，办理委托投票", "提请居民代表会议决定监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单，并在选举日五日前张榜公布", "准备票箱和选票，布置选举会场", "公布写票方法和其他选举注意事项", "其他与选举有关的准备工作"]⟩
theorem rule_5dc78122069b_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_5dc78122069b_24.items[k]? = some s) (a : eligible e s) :
    review check_5dc78122069b_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5dc78122069b_24 e k s h a
example : tests check_5dc78122069b_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第四十一条（节选）　水域市容环境卫生责任单位应当履行下列义务：（一）与当地市容环境卫生主管部门签订水域市容环境卫生管理责任书，并落实责任人；（二）制定责任区保洁制度；（三）按照规定设置垃圾、粪便、污水收集处理设施。
清单义务适用
-/
def check_2d3be3925d68_41 : Rule := ⟨.duty, "水域市容环境卫生责任单位应当履行下列义务：", ["与当地市容环境卫生主管部门签订水域市容环境卫生管理责任书，并落实责任人", "制定责任区保洁制度", "按照规定设置垃圾、粪便、污水收集处理设施"]⟩
theorem rule_2d3be3925d68_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_2d3be3925d68_41.items[k]? = some s) (a : eligible e s) :
    review check_2d3be3925d68_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2d3be3925d68_41 e k s h a
example : tests check_2d3be3925d68_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第六条（节选）　申请建设工程勘察、设计资质的单位，应当向市住房城乡建设主管部门提交下列材料：（一）资质申报表；（二）营业执照；（三）技术负责人聘任文件以及其他技术人员的劳动合同；（四）技术人员的职称证、身份证；（五）注册执业人员的执业资格证书；（六）法律、行政法规规定的其他材料。
清单义务适用
-/
def check_5bd4a108cdc1_6 : Rule := ⟨.duty, "申请建设工程勘察、设计资质的单位，应当向市住房城乡建设主管部门提交下列材料：", ["资质申报表", "营业执照", "技术负责人聘任文件以及其他技术人员的劳动合同", "技术人员的职称证、身份证", "注册执业人员的执业资格证书", "法律、行政法规规定的其他材料"]⟩
theorem rule_5bd4a108cdc1_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_5bd4a108cdc1_6.items[k]? = some s) (a : eligible e s) :
    review check_5bd4a108cdc1_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5bd4a108cdc1_6 e k s h a
example : tests check_5bd4a108cdc1_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第十一条（节选）　在本市申请执业资格注册的建设工程勘察、设计专业技术人员，应当向市住房城乡建设主管部门提交下列材料：（一）注册申请表；（二）执业资格证；（三）劳动合同；（四）法律、行政法规规定的其他材料。
清单义务适用
-/
def check_5bd4a108cdc1_11 : Rule := ⟨.duty, "在本市申请执业资格注册的建设工程勘察、设计专业技术人员，应当向市住房城乡建设主管部门提交下列材料：", ["注册申请表", "执业资格证", "劳动合同", "法律、行政法规规定的其他材料"]⟩
theorem rule_5bd4a108cdc1_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_5bd4a108cdc1_11.items[k]? = some s) (a : eligible e s) :
    review check_5bd4a108cdc1_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5bd4a108cdc1_11 e k s h a
example : tests check_5bd4a108cdc1_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第七条（节选）　慈善组织应当依照法律法规和章程的规定开展慈善活动，履行下列义务：（一）建立健全内部治理结构，明确决策、执行、监督等方面的职责权限；（二）执行国家统一的会计制度，依法开展会计核算，建立健全会计监督制度，并接受政府有关部门的监督管理；（三）建立健全公开募捐、定向募捐制度，严格募捐程序，维护募捐对象合法权益，不得欺骗、诱导、强迫募捐对象捐赠；（四）建立健全慈善捐赠制度，依法签订并履行捐赠协议，维护捐赠人合法权益；（五）建立健全捐赠财产接受、保值增值、专项基金管理、关联交易、重大投资、费用支出和管理、剩余资产处置等财产管理使用制度，加强财产管理；（六）建立健全项目管理制度，对慈善项目实施情况进行跟踪监督；（七）建立健全档案管理制度，开展慈善项目和专项基金档案等资料的收集、整理、保管和使用工作；（八）建立健全信息公开制度，明确信息公开的范围、方式和责任，并依法向社会公开；（九）按照国家规定报送年度工作报告和财务会计报告；（十）法律法规规定的其他义务。
清单义务适用
-/
def check_ebebb7db639a_7 : Rule := ⟨.duty, "慈善组织应当依照法律法规和章程的规定开展慈善活动，履行下列义务：", ["建立健全内部治理结构，明确决策、执行、监督等方面的职责权限", "执行国家统一的会计制度，依法开展会计核算，建立健全会计监督制度，并接受政府有关部门的监督管理", "建立健全公开募捐、定向募捐制度，严格募捐程序，维护募捐对象合法权益，不得欺骗、诱导、强迫募捐对象捐赠", "建立健全慈善捐赠制度，依法签订并履行捐赠协议，维护捐赠人合法权益", "建立健全捐赠财产接受、保值增值、专项基金管理、关联交易、重大投资、费用支出和管理、剩余资产处置等财产管理使用制度，加强财产管理", "建立健全项目管理制度，对慈善项目实施情况进行跟踪监督", "建立健全档案管理制度，开展慈善项目和专项基金档案等资料的收集、整理、保管和使用工作", "建立健全信息公开制度，明确信息公开的范围、方式和责任，并依法向社会公开", "按照国家规定报送年度工作报告和财务会计报告", "法律法规规定的其他义务"]⟩
theorem rule_ebebb7db639a_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_ebebb7db639a_7.items[k]? = some s) (a : eligible e s) :
    review check_ebebb7db639a_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ebebb7db639a_7 e k s h a
example : tests check_ebebb7db639a_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第九条（节选）　市、区县（自治县）人民政府及有关部门和单位支持引导慈善组织发展，可以采取下列措施：（一）通过孵化培育、人员培训、公益创投、项目指导等方式，为慈善组织能力建设提供服务；（二）依法通过购买服务等方式，支持符合条件的慈善组织向社会提供服务；（三）鼓励慈善组织依法兴办非营利性的医疗、教育、养老、托幼、助残、应急救援、生态环境保护、心理健康等方面社会服务机构；（四）简化办事流程，为慈善活动提供便利；（五）法律法规规定的其他措施。
清单许可适用
-/
def check_ebebb7db639a_9 : Rule := ⟨.option, "市、区县（自治县）人民政府及有关部门和单位支持引导慈善组织发展，可以采取下列措施：", ["通过孵化培育、人员培训、公益创投、项目指导等方式，为慈善组织能力建设提供服务", "依法通过购买服务等方式，支持符合条件的慈善组织向社会提供服务", "鼓励慈善组织依法兴办非营利性的医疗、教育、养老、托幼、助残、应急救援、生态环境保护、心理健康等方面社会服务机构", "简化办事流程，为慈善活动提供便利", "法律法规规定的其他措施"]⟩
theorem rule_ebebb7db639a_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_ebebb7db639a_9.items[k]? = some s) (a : eligible e s) :
    review check_ebebb7db639a_9 e (k+1) = resolve .option (e.acted s) :=
  applicable check_ebebb7db639a_9 e k s h a
example : tests check_ebebb7db639a_9 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第十九条（节选）　技术贸易组织应当具备以下条件：（一）以技术开发、转让、咨询、服务等为主要业务范围；（二）有与业务范围相适应的专业技术人员；（三）具备与业务范围相适应的工作条件；（四）有关法律、法规规定的其他条件。
清单义务适用
-/
def check_a3e27370ee86_19 : Rule := ⟨.duty, "技术贸易组织应当具备以下条件：", ["以技术开发、转让、咨询、服务等为主要业务范围", "有与业务范围相适应的专业技术人员", "具备与业务范围相适应的工作条件", "有关法律、法规规定的其他条件"]⟩
theorem rule_a3e27370ee86_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_a3e27370ee86_19.items[k]? = some s) (a : eligible e s) :
    review check_a3e27370ee86_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a3e27370ee86_19 e k s h a
example : tests check_a3e27370ee86_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第三十三条（节选）　入选综合评标专家库的专业人员，应当具备以下条件：（一）品德良好，作风正派，认真、公正、诚实、廉洁地履行职责，遵守职业道德；（二）具备正常履行评标职责的身体条件；（三）从事相关专业领域工作满八年并具有高级职称或者同等专业水平；（四）具备参加评标工作所需要的专业知识和实践经验；（五）熟练掌握电子化评标技能；（六）熟悉有关招标投标的法律、法规；（七）国家和本市规定的其他条件。
清单义务适用
-/
def check_52e643524797_33 : Rule := ⟨.duty, "入选综合评标专家库的专业人员，应当具备以下条件：", ["品德良好，作风正派，认真、公正、诚实、廉洁地履行职责，遵守职业道德", "具备正常履行评标职责的身体条件", "从事相关专业领域工作满八年并具有高级职称或者同等专业水平", "具备参加评标工作所需要的专业知识和实践经验", "熟练掌握电子化评标技能", "熟悉有关招标投标的法律、法规", "国家和本市规定的其他条件"]⟩
theorem rule_52e643524797_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_52e643524797_33.items[k]? = some s) (a : eligible e s) :
    review check_52e643524797_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_52e643524797_33 e k s h a
example : tests check_52e643524797_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第六十四条（节选）　国家工作人员不得以下列方式干涉招标投标活动：（一）以指定、抽取或者其他方式为招标人确定招标代理机构；（二）强制招标人设置标底或者干预招标人编制最高限价；（三）干涉资格审查、评标或者确定中标人；（四）法律、法规禁止的其他方式。
清单禁止适用
-/
def check_52e643524797_64 : Rule := ⟨.prohibition, "国家工作人员不得以下列方式干涉招标投标活动：", ["以指定、抽取或者其他方式为招标人确定招标代理机构", "强制招标人设置标底或者干预招标人编制最高限价", "干涉资格审查、评标或者确定中标人", "法律、法规禁止的其他方式"]⟩
theorem rule_52e643524797_64 (e : Evidence) (k : Nat) (s : String)
    (h : check_52e643524797_64.items[k]? = some s) (a : eligible e s) :
    review check_52e643524797_64 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_52e643524797_64 e k s h a
example : tests check_52e643524797_64 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第二十五条（节选）　禁止下列拉票贿选行为：（一）使用金钱、有价证券、实物或者提供各种消费活动拉票；（二）指使他人贿赂村民或者选举工作人员；（三）许诺当选后为投票人谋求不正当利益；（四）可能影响选举结果的其他拉票贿选行为。
清单禁止适用
-/
def check_8932e57a0540_25 : Rule := ⟨.prohibition, "禁止下列拉票贿选行为：", ["使用金钱、有价证券、实物或者提供各种消费活动拉票", "指使他人贿赂村民或者选举工作人员", "许诺当选后为投票人谋求不正当利益", "可能影响选举结果的其他拉票贿选行为"]⟩
theorem rule_8932e57a0540_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_8932e57a0540_25.items[k]? = some s) (a : eligible e s) :
    review check_8932e57a0540_25 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_8932e57a0540_25 e k s h a
example : tests check_8932e57a0540_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第二十六条（节选）　村民选举委员会在投票选举前，应当完成下列准备工作：（一）核实登记参加选举的村民人数，办理委托投票，并公布名单；（二）提请村民会议或者村民代表会议决定监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单，并在选举日五日前张榜公布；（三）在选举日三十日前公布投票选举的具体时间、地点；（四）准备票箱和选票，布置选举会场；（五）公布写票方法和其他选举注意事项；（六）其他与选举有关的准备工作。
清单义务适用
-/
def check_8932e57a0540_26 : Rule := ⟨.duty, "村民选举委员会在投票选举前，应当完成下列准备工作：", ["核实登记参加选举的村民人数，办理委托投票，并公布名单", "提请村民会议或者村民代表会议决定监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单，并在选举日五日前张榜公布", "在选举日三十日前公布投票选举的具体时间、地点", "准备票箱和选票，布置选举会场", "公布写票方法和其他选举注意事项", "其他与选举有关的准备工作"]⟩
theorem rule_8932e57a0540_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_8932e57a0540_26.items[k]? = some s) (a : eligible e s) :
    review check_8932e57a0540_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8932e57a0540_26 e k s h a
example : tests check_8932e57a0540_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第九条（节选）　气象灾害风险评估应当包括以下内容：（一）气象灾害历史和地域分布特点；（二）可能遭受的气象灾害种类、风险等级分析；（三）气象灾害风险管控对策和措施及其技术经济分析；（四）气象灾害风险评估的结论。
清单义务适用
-/
def check_655ed2704514_9 : Rule := ⟨.duty, "气象灾害风险评估应当包括以下内容：", ["气象灾害历史和地域分布特点", "可能遭受的气象灾害种类、风险等级分析", "气象灾害风险管控对策和措施及其技术经济分析", "气象灾害风险评估的结论"]⟩
theorem rule_655ed2704514_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_655ed2704514_9.items[k]? = some s) (a : eligible e s) :
    review check_655ed2704514_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_655ed2704514_9 e k s h a
example : tests check_655ed2704514_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十条（节选）　气象灾害防御规划应当包括以下内容：（一）气象灾害趋势的分析预测和防御工作现状；（二）气象灾害防御的原则、目标和主要任务；（三）气象灾害风险易发区和防御布局；（四）防御重点工程建设以及保障措施；（五）法律、法规规定的其他内容。
清单义务适用
-/
def check_655ed2704514_10 : Rule := ⟨.duty, "气象灾害防御规划应当包括以下内容：", ["气象灾害趋势的分析预测和防御工作现状", "气象灾害防御的原则、目标和主要任务", "气象灾害风险易发区和防御布局", "防御重点工程建设以及保障措施", "法律、法规规定的其他内容"]⟩
theorem rule_655ed2704514_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_655ed2704514_10.items[k]? = some s) (a : eligible e s) :
    review check_655ed2704514_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_655ed2704514_10 e k s h a
example : tests check_655ed2704514_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第十七条（节选）　船舶航行应当具备以下条件：（一）持有有效的船舶检验证书和船舶登记证书；（二）配备符合国务院交通行政主管部门规定的船员；（三）依照规定标明船名、船籍港、载重线；（四）船舶主机、舵机、锚机等机器和船体完好，消防、救生等设施设备齐全有效，依照规定配备、使用甚高频无线电话（VHF）、全球卫星定位系统（GPS）、船舶自动识别系统（AIS）等通讯、助航设备和视频设施，以及相关安全保卫设施；（五）配备必要的航行资料。
清单义务适用
-/
def check_9ab1719119f5_17 : Rule := ⟨.duty, "船舶航行应当具备以下条件：", ["持有有效的船舶检验证书和船舶登记证书", "配备符合国务院交通行政主管部门规定的船员", "依照规定标明船名、船籍港、载重线", "船舶主机、舵机、锚机等机器和船体完好，消防、救生等设施设备齐全有效，依照规定配备、使用甚高频无线电话（VHF）、全球卫星定位系统（GPS）、船舶自动识别系统（AIS）等通讯、助航设备和视频设施，以及相关安全保卫设施", "配备必要的航行资料"]⟩
theorem rule_9ab1719119f5_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ab1719119f5_17.items[k]? = some s) (a : eligible e s) :
    review check_9ab1719119f5_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ab1719119f5_17 e k s h a
example : tests check_9ab1719119f5_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第八条（节选）　消费者在购买、使用商品和接受服务时享有以下权利：（一）人身、财产安全不受损害的权利；（二）知悉购买、使用的商品或者接受的服务的真实情况的权利；（三）自主选择商品或者服务的权利；（四）公平交易的权利；（五）人格尊严和民族风俗习惯得到尊重的权利；（六）合法权益受到损害时，享有依法获得赔偿的权利；（七）法律、法规规定的其他权利。
清单权利适用
-/
def check_04601ef9c3f2_8 : Rule := ⟨.right, "消费者在购买、使用商品和接受服务时享有以下权利：", ["人身、财产安全不受损害的权利", "知悉购买、使用的商品或者接受的服务的真实情况的权利", "自主选择商品或者服务的权利", "公平交易的权利", "人格尊严和民族风俗习惯得到尊重的权利", "合法权益受到损害时，享有依法获得赔偿的权利", "法律、法规规定的其他权利"]⟩
theorem rule_04601ef9c3f2_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_04601ef9c3f2_8.items[k]? = some s) (a : eligible e s) :
    review check_04601ef9c3f2_8 e (k+1) = resolve .right (e.acted s) :=
  applicable check_04601ef9c3f2_8 e k s h a
example : tests check_04601ef9c3f2_8 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第十二条（节选）　提出机关向价格认定机构提出价格认定，应当提交价格认定协作书，协作书应当包括以下内容：（一）提出机关的名称、地址、联系人、联系方式；（二）提出日期；（三）价格认定目的；（四）价格认定财物或者标的品名、规格、型号、数量；（五）价格认定财物或者标的其他必要特征描述、说明；（六）价格认定基准日；（七）提供材料名称、份数；（八）其他需要说明的事项。
清单义务适用
-/
def check_8bf2674a0b5d_12 : Rule := ⟨.duty, "提出机关向价格认定机构提出价格认定，应当提交价格认定协作书，协作书应当包括以下内容：", ["提出机关的名称、地址、联系人、联系方式", "提出日期", "价格认定目的", "价格认定财物或者标的品名、规格、型号、数量", "价格认定财物或者标的其他必要特征描述、说明", "价格认定基准日", "提供材料名称、份数", "其他需要说明的事项"]⟩
theorem rule_8bf2674a0b5d_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_8bf2674a0b5d_12.items[k]? = some s) (a : eligible e s) :
    review check_8bf2674a0b5d_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8bf2674a0b5d_12 e k s h a
example : tests check_8bf2674a0b5d_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第十八条（节选）　筹备组应当做好下列筹备工作：（一）确定首次业主大会会议召开的时间、地点、形式和内容；（二）参照市住房城乡建设主管部门制定的示范文本，草拟管理规约和业主大会议事规则；（三）确认业主身份，确定业主人数、业主专有部分面积，以及业主的投票权数；（四）制定业主委员会成员产生办法，确定候选人名单；（五）召开首次业主大会会议的其他准备工作。
清单义务适用
-/
def check_53b44a05d5c7_18 : Rule := ⟨.duty, "筹备组应当做好下列筹备工作：", ["确定首次业主大会会议召开的时间、地点、形式和内容", "参照市住房城乡建设主管部门制定的示范文本，草拟管理规约和业主大会议事规则", "确认业主身份，确定业主人数、业主专有部分面积，以及业主的投票权数", "制定业主委员会成员产生办法，确定候选人名单", "召开首次业主大会会议的其他准备工作"]⟩
theorem rule_53b44a05d5c7_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_53b44a05d5c7_18.items[k]? = some s) (a : eligible e s) :
    review check_53b44a05d5c7_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_53b44a05d5c7_18 e k s h a
example : tests check_53b44a05d5c7_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十一条（节选）　有关部门应当做好下列应急物资保障工作：（一）应急管理部门做好事故灾害救援装备的收储、轮换和日常管理，负责救灾物资的规划、调拨和使用；（二）商务部门建立健全生活必需品市场供应应急机制，做好职责范围内重要商品的储备管理和市场调控；（三）国有资产监督管理机构指导国有企业加强应急物资保障；（四）粮食和储备部门做好救灾物资和安全生产应急救援物资的收储、轮换和日常管理；（五）消防救援部门做好消防救援队伍物资的储备和管理；（六）规划自然资源、住房城乡建设、交通运输、水利等部门按照各自职责做好各类突发事件应急物资的保障工作。
清单义务适用
-/
def check_423c1931157d_31 : Rule := ⟨.duty, "有关部门应当做好下列应急物资保障工作：", ["应急管理部门做好事故灾害救援装备的收储、轮换和日常管理，负责救灾物资的规划、调拨和使用", "商务部门建立健全生活必需品市场供应应急机制，做好职责范围内重要商品的储备管理和市场调控", "国有资产监督管理机构指导国有企业加强应急物资保障", "粮食和储备部门做好救灾物资和安全生产应急救援物资的收储、轮换和日常管理", "消防救援部门做好消防救援队伍物资的储备和管理", "规划自然资源、住房城乡建设、交通运输、水利等部门按照各自职责做好各类突发事件应急物资的保障工作"]⟩
theorem rule_423c1931157d_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_423c1931157d_31.items[k]? = some s) (a : eligible e s) :
    review check_423c1931157d_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_423c1931157d_31 e k s h a
example : tests check_423c1931157d_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第二十六条（节选）　重点用能单位除应当遵守本条例第二十条规定外，还应当遵守以下规定：（一）完成市节能主管部门下达的能耗总量控制和节能目标；（二）每年向市节能主管部门报送上年度能源利用状况报告；（三）设立能源管理岗位，在具有节能专业知识、实际经验以及中级以上技术职称的人员中聘任能源管理负责人，并报市节能主管部门和有关行业主管部门备案；（四）建立健全能源管理体系，建设能耗在线监测系统。
清单义务适用
-/
def check_e23e4cd68bef_26 : Rule := ⟨.duty, "重点用能单位除应当遵守本条例第二十条规定外，还应当遵守以下规定：", ["完成市节能主管部门下达的能耗总量控制和节能目标", "每年向市节能主管部门报送上年度能源利用状况报告", "设立能源管理岗位，在具有节能专业知识、实际经验以及中级以上技术职称的人员中聘任能源管理负责人，并报市节能主管部门和有关行业主管部门备案", "建立健全能源管理体系，建设能耗在线监测系统"]⟩
theorem rule_e23e4cd68bef_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_e23e4cd68bef_26.items[k]? = some s) (a : eligible e s) :
    review check_e23e4cd68bef_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e23e4cd68bef_26 e k s h a
example : tests check_e23e4cd68bef_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第三十一条（节选）　价格主管部门和财政部门按本条例规定的职责对行政事业性收费进行监督检查可行使下列职权：（一）询问当事人或有关人员，并要求提供证明材料或与收费有关的其他资料；（二）查询、复制与收费有关的帐簿、单据、凭证、文件及其他资料；（三）查询代收机构资金收取情况；（四）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存；（五）法律、法规规定的其他职权。
清单职权适用
-/
def check_c7cd60342733_31 : Rule := ⟨.power, "价格主管部门和财政部门按本条例规定的职责对行政事业性收费进行监督检查可行使下列职权：", ["询问当事人或有关人员，并要求提供证明材料或与收费有关的其他资料", "查询、复制与收费有关的帐簿、单据、凭证、文件及其他资料", "查询代收机构资金收取情况", "在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存", "法律、法规规定的其他职权"]⟩
theorem rule_c7cd60342733_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7cd60342733_31.items[k]? = some s) (a : eligible e s) :
    review check_c7cd60342733_31 e (k+1) = resolve .power (e.acted s) :=
  applicable check_c7cd60342733_31 e k s h a
example : tests check_c7cd60342733_31 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十条（节选）　办理捐献登记手续可以采取以下方式：（一）到登记机构登记；（二）登记机构上门登记；（三）通过网络、邮寄等方式登记；（四）其他便于登记的方式。
清单许可适用
-/
def check_68808a260b78_10 : Rule := ⟨.option, "办理捐献登记手续可以采取以下方式：", ["到登记机构登记", "登记机构上门登记", "通过网络、邮寄等方式登记", "其他便于登记的方式"]⟩
theorem rule_68808a260b78_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_68808a260b78_10.items[k]? = some s) (a : eligible e s) :
    review check_68808a260b78_10 e (k+1) = resolve .option (e.acted s) :=
  applicable check_68808a260b78_10 e k s h a
example : tests check_68808a260b78_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第十九条（节选）　在铁路线路安全保护区内，禁止实施以下危害铁路安全的行为：（一）堆放弃土、垃圾以及柴草、秸秆等可燃物或者其他危害铁路安全的物质；（二）修建水塘、改变汇水河道危害铁路线路安全；（三）法律、法规禁止的其他危害铁路安全的行为。
清单禁止适用
-/
def check_a86ce9b2de09_19 : Rule := ⟨.prohibition, "在铁路线路安全保护区内，禁止实施以下危害铁路安全的行为：", ["堆放弃土、垃圾以及柴草、秸秆等可燃物或者其他危害铁路安全的物质", "修建水塘、改变汇水河道危害铁路线路安全", "法律、法规禁止的其他危害铁路安全的行为"]⟩
theorem rule_a86ce9b2de09_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_a86ce9b2de09_19.items[k]? = some s) (a : eligible e s) :
    review check_a86ce9b2de09_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a86ce9b2de09_19 e k s h a
example : tests check_a86ce9b2de09_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第十三条（节选）　协商代表应当履行下列职责：（一）参加集体协商；（二）向本方人员征求意见；（三）接受本方人员询问；（四）提供与集体协商有关的情况和资料；（五）代表本方参加集体协商争议的处理；（六）监督集体合同的履行；（七）法律、法规、规章规定的其他职责。
清单义务适用
-/
def check_eb6d09f35f2d_13 : Rule := ⟨.duty, "协商代表应当履行下列职责：", ["参加集体协商", "向本方人员征求意见", "接受本方人员询问", "提供与集体协商有关的情况和资料", "代表本方参加集体协商争议的处理", "监督集体合同的履行", "法律、法规、规章规定的其他职责"]⟩
theorem rule_eb6d09f35f2d_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb6d09f35f2d_13.items[k]? = some s) (a : eligible e s) :
    review check_eb6d09f35f2d_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb6d09f35f2d_13 e k s h a
example : tests check_eb6d09f35f2d_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三十二条（节选）　决算草案的报告应当载明以下内容：（一）预算收支执行总体情况；（二）本级人民代表大会批准的预算决议和本级人大常委会批准的预算调整方案决议落实情况；（三）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（四）分地区、分项目转移支付安排情况；（五）以前年度结转结余资金的使用情况及本年结转结余资金情况；（六）政府债务的余额、限额，当年新增和偿还债务情况，债务风险防范情况；（七）预算周转金、预算稳定调节基金、预备费使用情况；（八）超收收入安排情况；（九）其他与决算有关的重要情况。
清单义务适用
-/
def check_cba3fcc5f6a4_32 : Rule := ⟨.duty, "决算草案的报告应当载明以下内容：", ["预算收支执行总体情况", "本级人民代表大会批准的预算决议和本级人大常委会批准的预算调整方案决议落实情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "分地区、分项目转移支付安排情况", "以前年度结转结余资金的使用情况及本年结转结余资金情况", "政府债务的余额、限额，当年新增和偿还债务情况，债务风险防范情况", "预算周转金、预算稳定调节基金、预备费使用情况", "超收收入安排情况", "其他与决算有关的重要情况"]⟩
theorem rule_cba3fcc5f6a4_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_cba3fcc5f6a4_32.items[k]? = some s) (a : eligible e s) :
    review check_cba3fcc5f6a4_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cba3fcc5f6a4_32 e k s h a
example : tests check_cba3fcc5f6a4_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三十五条（节选）　审计工作报告应当载明以下内容：（一）本级预算执行和其他财政收支审计的基本情况；（二）对本级预算执行、决算草案和其他财政收支审计情况做出的审计评价；（三）审计查出的问题及处理情况，并详细列出清单；（四）针对审计查出的问题提出的意见建议；（五）其他需要报告的重要情况。
清单义务适用
-/
def check_cba3fcc5f6a4_35 : Rule := ⟨.duty, "审计工作报告应当载明以下内容：", ["本级预算执行和其他财政收支审计的基本情况", "对本级预算执行、决算草案和其他财政收支审计情况做出的审计评价", "审计查出的问题及处理情况，并详细列出清单", "针对审计查出的问题提出的意见建议", "其他需要报告的重要情况"]⟩
theorem rule_cba3fcc5f6a4_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_cba3fcc5f6a4_35.items[k]? = some s) (a : eligible e s) :
    review check_cba3fcc5f6a4_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cba3fcc5f6a4_35 e k s h a
example : tests check_cba3fcc5f6a4_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
