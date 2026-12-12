import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十一条（节选）　专业技术人员接受继续教育还可以通过以下形式：（一）参加高等院校、科研院所、社会团体、人力资源和社会保障行政部门以及其他培训机构举办的进修班、研修班和培训班；（二）到教学、科研、生产单位实习；（三）参加相应的学历教育或攻读学位；（四）参加国内外学术讲座、学术会议；（五）出国进修；（六）其他形式的继续教育活动。
清单许可适用
-/
def check_83f1a18ed8b6_11 : Rule := ⟨.option, "专业技术人员接受继续教育还可以通过以下形式：", ["参加高等院校、科研院所、社会团体、人力资源和社会保障行政部门以及其他培训机构举办的进修班、研修班和培训班", "到教学、科研、生产单位实习", "参加相应的学历教育或攻读学位", "参加国内外学术讲座、学术会议", "出国进修", "其他形式的继续教育活动"]⟩
theorem rule_83f1a18ed8b6_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_83f1a18ed8b6_11.items[k]? = some s) (a : eligible e s) :
    review check_83f1a18ed8b6_11 e (k+1) = resolve .option (e.acted s) :=
  applicable check_83f1a18ed8b6_11 e k s h a
example : tests check_83f1a18ed8b6_11 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第八条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会的决议的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内民生实事项目，并对项目实施情况依法开展监督；（六）决定本行政区域内的民政工作的实施计划；（七）选举本级人民代表大会主席、副主席；（八）选举乡长、副乡长，镇长、副镇长；（九）听取和审议乡镇人民政府的工作报告；（十）听取和审议乡镇人民代表大会主席团的工作报告；（十一）撤销乡镇人民政府的不适当的决定和命令；（十二）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十三）保护各种经济组织的合法权益；（十四）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十五）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_3a51a5bc3d4f_8 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会的决议的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内民生实事项目，并对项目实施情况依法开展监督", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议乡镇人民政府的工作报告", "听取和审议乡镇人民代表大会主席团的工作报告", "撤销乡镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_3a51a5bc3d4f_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_3a51a5bc3d4f_8.items[k]? = some s) (a : eligible e s) :
    review check_3a51a5bc3d4f_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_3a51a5bc3d4f_8 e k s h a
example : tests check_3a51a5bc3d4f_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十三条（节选）　主席团在筹备、召集和主持本级人民代表大会会议的时候，负责下列工作：（一）确定会议召开日期，并予以公布；（二）决定列席会议人员名单；（三）通过代表资格的审查报告，确认代表的资格或者确定代表的当选无效；（四）拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提出主席团成员建议名单，代表资格审查委员会成员建议名单，提请大会审议通过；（五）决定代表提出议案的截止时间，决定代表联名提出的议案是否列入大会议程；（六）依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单；（七）向乡镇人民代表大会报告工作；（八）决定对质询案的处理和将罢免案提请大会审议；（九）其他依法需要由主席团讨论决定的事项。
清单职责适用
-/
def check_3a51a5bc3d4f_23 : Rule := ⟨.responsibility, "主席团在筹备、召集和主持本级人民代表大会会议的时候，负责下列工作：", ["确定会议召开日期，并予以公布", "决定列席会议人员名单", "通过代表资格的审查报告，确认代表的资格或者确定代表的当选无效", "拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提出主席团成员建议名单，代表资格审查委员会成员建议名单，提请大会审议通过", "决定代表提出议案的截止时间，决定代表联名提出的议案是否列入大会议程", "依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单", "向乡镇人民代表大会报告工作", "决定对质询案的处理和将罢免案提请大会审议", "其他依法需要由主席团讨论决定的事项"]⟩
theorem rule_3a51a5bc3d4f_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_3a51a5bc3d4f_23.items[k]? = some s) (a : eligible e s) :
    review check_3a51a5bc3d4f_23 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_3a51a5bc3d4f_23 e k s h a
example : tests check_3a51a5bc3d4f_23 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十四条（节选）　纠纷当事人在人民调解活动中承担下列义务：（一）遵守调解规则，尊重人民调解员；（二）如实陈述事实，提供证据；（三）不得侮辱、诽谤、威胁、殴打对方当事人，或者采取其他方式激化矛盾；（四）自觉履行调解协议。
清单义务适用
-/
def check_5f75d21c9deb_24 : Rule := ⟨.duty, "纠纷当事人在人民调解活动中承担下列义务：", ["遵守调解规则，尊重人民调解员", "如实陈述事实，提供证据", "不得侮辱、诽谤、威胁、殴打对方当事人，或者采取其他方式激化矛盾", "自觉履行调解协议"]⟩
theorem rule_5f75d21c9deb_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_5f75d21c9deb_24.items[k]? = some s) (a : eligible e s) :
    review check_5f75d21c9deb_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5f75d21c9deb_24 e k s h a
example : tests check_5f75d21c9deb_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第七条（节选）　经营者进行价格活动，履行下列义务：（一）执行政府指导价、政府定价；（二）执行政府价格干预措施、价格紧急措施以及其他法定价格措施；（三）配合价格主管部门依法开展定价成本监审、价格监测、价格监督检查工作，提供真实、准确、完整的相关资料；（四）建立健全内部价格管理制度；（五）法律法规规定的其他义务。
清单义务适用
-/
def check_1a4f310e09fc_7 : Rule := ⟨.duty, "经营者进行价格活动，履行下列义务：", ["执行政府指导价、政府定价", "执行政府价格干预措施、价格紧急措施以及其他法定价格措施", "配合价格主管部门依法开展定价成本监审、价格监测、价格监督检查工作，提供真实、准确、完整的相关资料", "建立健全内部价格管理制度", "法律法规规定的其他义务"]⟩
theorem rule_1a4f310e09fc_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_1a4f310e09fc_7.items[k]? = some s) (a : eligible e s) :
    review check_1a4f310e09fc_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1a4f310e09fc_7 e k s h a
example : tests check_1a4f310e09fc_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第八条（节选）　〔职代会职权〕职工代表大会或者职工大会行使下列职权：（一）听取企业发展规划、年度生产经营管理、劳动合同和集体合同签订履行、安全生产、缴纳社会保险费和住房公积金等情况的报告，提出意见和建议；（二）审议企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项方案，提出意见和建议；（三）审议通过集体合同草案、专项集体合同草案和劳动模范推荐人选；（四）选举和罢免职工董事、职工监事，根据授权选举或者推荐企业经营管理人员；（五）监督企业执行劳动法律法规、实行厂务公开、履行集体合同和劳动合同、执行职工代表大会决议和办理职工代表大会提案；（六）法律法规规定的其他职权。
清单职权适用
-/
def check_e69b71c6de7d_8 : Rule := ⟨.power, "〔职代会职权〕职工代表大会或者职工大会行使下列职权：", ["听取企业发展规划、年度生产经营管理、劳动合同和集体合同签订履行、安全生产、缴纳社会保险费和住房公积金等情况的报告，提出意见和建议", "审议企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项方案，提出意见和建议", "审议通过集体合同草案、专项集体合同草案和劳动模范推荐人选", "选举和罢免职工董事、职工监事，根据授权选举或者推荐企业经营管理人员", "监督企业执行劳动法律法规、实行厂务公开、履行集体合同和劳动合同、执行职工代表大会决议和办理职工代表大会提案", "法律法规规定的其他职权"]⟩
theorem rule_e69b71c6de7d_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_e69b71c6de7d_8.items[k]? = some s) (a : eligible e s) :
    review check_e69b71c6de7d_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_e69b71c6de7d_8 e k s h a
example : tests check_e69b71c6de7d_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第九条（节选）　〔特别职权〕国有企业以及国有控股企业职工代表大会或者职工大会除行使第八条规定的职权外，还行使下列职权：（一）听取和审议企业投资和重大技术改造、财务预决算、企业公积金使用、企业业务招待费使用情况和企业重组、改制、破产和裁员的实施方案，提出意见和建议；（二）审议通过有关劳动报酬、职工福利基金使用和企业重组、改制、解散、破产中职工安置等涉及职工切身利益重大事项的方案；（三）民主评议企业的中高级管理人员履职、廉洁从业情况，提出奖惩建议。
清单职权适用
-/
def check_e69b71c6de7d_9 : Rule := ⟨.power, "〔特别职权〕国有企业以及国有控股企业职工代表大会或者职工大会除行使第八条规定的职权外，还行使下列职权：", ["听取和审议企业投资和重大技术改造、财务预决算、企业公积金使用、企业业务招待费使用情况和企业重组、改制、破产和裁员的实施方案，提出意见和建议", "审议通过有关劳动报酬、职工福利基金使用和企业重组、改制、解散、破产中职工安置等涉及职工切身利益重大事项的方案", "民主评议企业的中高级管理人员履职、廉洁从业情况，提出奖惩建议"]⟩
theorem rule_e69b71c6de7d_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_e69b71c6de7d_9.items[k]? = some s) (a : eligible e s) :
    review check_e69b71c6de7d_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_e69b71c6de7d_9 e k s h a
example : tests check_e69b71c6de7d_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十五条（节选）　〔区域行业职代会职权〕区域、行业职工代表大会行使下列职权：（一）听取本区域、行业内企业有关劳动用工、企业或者行业发展、社会保障等情况的报告，提出意见和建议；（二）审议通过区域、行业集体合同草案和专项集体合同草案；（三）监督区域、行业内的企业执行劳动法律法规，实行厂务公开，履行集体合同与劳动合同，执行区域、行业职工代表大会决议。
清单职权适用
-/
def check_e69b71c6de7d_25 : Rule := ⟨.power, "〔区域行业职代会职权〕区域、行业职工代表大会行使下列职权：", ["听取本区域、行业内企业有关劳动用工、企业或者行业发展、社会保障等情况的报告，提出意见和建议", "审议通过区域、行业集体合同草案和专项集体合同草案", "监督区域、行业内的企业执行劳动法律法规，实行厂务公开，履行集体合同与劳动合同，执行区域、行业职工代表大会决议"]⟩
theorem rule_e69b71c6de7d_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_e69b71c6de7d_25.items[k]? = some s) (a : eligible e s) :
    review check_e69b71c6de7d_25 e (k+1) = resolve .power (e.acted s) :=
  applicable check_e69b71c6de7d_25 e k s h a
example : tests check_e69b71c6de7d_25 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十八条（节选）　〔公开内容〕企业应当公开下列事项：（一）除商业秘密外的企业发展规划和生产经营情况；（二）涉及职工切身利益的方案、决定；（三）企业制订的规章制度及其执行情况；（四）签订、履行劳动合同、集体合同和工资集体协议情况；（五）法律、法规和企业章程规定的其他事项。
清单义务适用
-/
def check_e69b71c6de7d_28 : Rule := ⟨.duty, "〔公开内容〕企业应当公开下列事项：", ["除商业秘密外的企业发展规划和生产经营情况", "涉及职工切身利益的方案、决定", "企业制订的规章制度及其执行情况", "签订、履行劳动合同、集体合同和工资集体协议情况", "法律、法规和企业章程规定的其他事项"]⟩
theorem rule_e69b71c6de7d_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_e69b71c6de7d_28.items[k]? = some s) (a : eligible e s) :
    review check_e69b71c6de7d_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e69b71c6de7d_28 e k s h a
example : tests check_e69b71c6de7d_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十九条（节选）　〔特别公开〕国有、集体及其控股企业除公开本条例第二十八条所列事项外，还应当公开下列事项：（一）除商业秘密外的企业投资方案、重大技术改造方案等重大决策；（二）年度生产经营目标完成情况、大额资金使用、工程建设项目的招标投标、大宗物资采购供应、企业重大资产权属变化、资产评估等生产经营重大问题；（三）企业业务招待费用使用情况，企业领导人员薪酬、职务消费、兼职、出国出境费用支出等廉洁自律情况；（四）民主评议企业中高级管理人员情况；（五）依照国家有关规定应当公开的其他事项。
清单义务适用
-/
def check_e69b71c6de7d_29 : Rule := ⟨.duty, "〔特别公开〕国有、集体及其控股企业除公开本条例第二十八条所列事项外，还应当公开下列事项：", ["除商业秘密外的企业投资方案、重大技术改造方案等重大决策", "年度生产经营目标完成情况、大额资金使用、工程建设项目的招标投标、大宗物资采购供应、企业重大资产权属变化、资产评估等生产经营重大问题", "企业业务招待费用使用情况，企业领导人员薪酬、职务消费、兼职、出国出境费用支出等廉洁自律情况", "民主评议企业中高级管理人员情况", "依照国家有关规定应当公开的其他事项"]⟩
theorem rule_e69b71c6de7d_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_e69b71c6de7d_29.items[k]? = some s) (a : eligible e s) :
    review check_e69b71c6de7d_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e69b71c6de7d_29 e k s h a
example : tests check_e69b71c6de7d_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十二条（节选）　〔权利与义务〕职工董事、职工监事享有其他董事、监事同等的权利，履行下列义务：（一）听取职工的意见和建议，在董事会、监事会上真实、准确、全面地反映职工的意见；（二）参与企业决策和监督时，代表职工利益行使权利，认真履行职责；（三）向职工代表大会或者职工大会报告履行职责的情况，接受职工的监督；（四）法律、法规和企业章程规定的其他义务。
清单义务适用
-/
def check_e69b71c6de7d_32 : Rule := ⟨.duty, "〔权利与义务〕职工董事、职工监事享有其他董事、监事同等的权利，履行下列义务：", ["听取职工的意见和建议，在董事会、监事会上真实、准确、全面地反映职工的意见", "参与企业决策和监督时，代表职工利益行使权利，认真履行职责", "向职工代表大会或者职工大会报告履行职责的情况，接受职工的监督", "法律、法规和企业章程规定的其他义务"]⟩
theorem rule_e69b71c6de7d_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_e69b71c6de7d_32.items[k]? = some s) (a : eligible e s) :
    review check_e69b71c6de7d_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e69b71c6de7d_32 e k s h a
example : tests check_e69b71c6de7d_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第十四条（节选）　投标人应当提供下列证明和资料：（一）企业、个体工商户营业执照或者居民身份证明；（二）金融机构出具的资金证明；（三）经营可行性分析报告；（四）法律、法规规定的其他材料。
清单义务适用
-/
def check_10a1aa0ae19d_14 : Rule := ⟨.duty, "投标人应当提供下列证明和资料：", ["企业、个体工商户营业执照或者居民身份证明", "金融机构出具的资金证明", "经营可行性分析报告", "法律、法规规定的其他材料"]⟩
theorem rule_10a1aa0ae19d_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_10a1aa0ae19d_14.items[k]? = some s) (a : eligible e s) :
    review check_10a1aa0ae19d_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_10a1aa0ae19d_14 e k s h a
example : tests check_10a1aa0ae19d_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第十一条（节选）　劳动监察员应当具备以下条件：（一）熟悉劳动保障法律、法规；（二）从事劳动保障行政业务工作三年以上；（三）坚持原则，秉公办事；（四）劳动监察专业培训考试合格。
清单义务适用
-/
def check_f5b1dab6d0c9_11 : Rule := ⟨.duty, "劳动监察员应当具备以下条件：", ["熟悉劳动保障法律、法规", "从事劳动保障行政业务工作三年以上", "坚持原则，秉公办事", "劳动监察专业培训考试合格"]⟩
theorem rule_f5b1dab6d0c9_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_f5b1dab6d0c9_11.items[k]? = some s) (a : eligible e s) :
    review check_f5b1dab6d0c9_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f5b1dab6d0c9_11 e k s h a
example : tests check_f5b1dab6d0c9_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十四条（节选）　企业国有资产（不含金融企业）管理情况报告应当包含下列内容：（一）对国有资产整体监管情况；（二）总体资产负债、总体效益情况；（三）国有资产保值、增值情况；（四）国有资本投向、布局和风险控制情况及境外投资形成的资产情况；（五）国有资产处置和收益分配情况；（六）重大收购、重组、破产、清算等交易情况；（七）高级管理人员薪酬情况；（八）其他需要报告的企业国有资产（不含金融企业）管理重要情况。
清单义务适用
-/
def check_b507347d699a_14 : Rule := ⟨.duty, "企业国有资产（不含金融企业）管理情况报告应当包含下列内容：", ["对国有资产整体监管情况", "总体资产负债、总体效益情况", "国有资产保值、增值情况", "国有资本投向、布局和风险控制情况及境外投资形成的资产情况", "国有资产处置和收益分配情况", "重大收购、重组、破产、清算等交易情况", "高级管理人员薪酬情况", "其他需要报告的企业国有资产（不含金融企业）管理重要情况"]⟩
theorem rule_b507347d699a_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_b507347d699a_14.items[k]? = some s) (a : eligible e s) :
    review check_b507347d699a_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b507347d699a_14 e k s h a
example : tests check_b507347d699a_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十五条（节选）　企业国有资产（不含金融企业）报表应当包含下列内容：（一）资产负债表、利润表、所有者权益变动表、现金流量表；（二）国有资本权益变动情况表、基本情况表；（三）税金及社会保险费用缴纳情况表；（四）其他反映国有资产管理情况和使用绩效的报表。
清单义务适用
-/
def check_b507347d699a_15 : Rule := ⟨.duty, "企业国有资产（不含金融企业）报表应当包含下列内容：", ["资产负债表、利润表、所有者权益变动表、现金流量表", "国有资本权益变动情况表、基本情况表", "税金及社会保险费用缴纳情况表", "其他反映国有资产管理情况和使用绩效的报表"]⟩
theorem rule_b507347d699a_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_b507347d699a_15.items[k]? = some s) (a : eligible e s) :
    review check_b507347d699a_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b507347d699a_15 e k s h a
example : tests check_b507347d699a_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十六条（节选）　金融企业国有资产管理情况报告应当包含下列内容：（一）总体资产负债、所有者权益、总体效益、资本投向、布局、金融资产处置和收益分配等情况；（二）国有金融资本管理体制机制、监管机制及其改革、效果等情况；（三）境外投资形成的资产、高级管理人员薪酬等情况；（四）金融企业服务实体经济能力、不良资产占比率及防范化解金融风险等情况；（五）各项经济调控措施对金融企业的影响分析、金融企业国有资产管理的突出问题及改进措施等情况；（六）其他需要报告的金融企业国有资产管理重要情况。
清单义务适用
-/
def check_b507347d699a_16 : Rule := ⟨.duty, "金融企业国有资产管理情况报告应当包含下列内容：", ["总体资产负债、所有者权益、总体效益、资本投向、布局、金融资产处置和收益分配等情况", "国有金融资本管理体制机制、监管机制及其改革、效果等情况", "境外投资形成的资产、高级管理人员薪酬等情况", "金融企业服务实体经济能力、不良资产占比率及防范化解金融风险等情况", "各项经济调控措施对金融企业的影响分析、金融企业国有资产管理的突出问题及改进措施等情况", "其他需要报告的金融企业国有资产管理重要情况"]⟩
theorem rule_b507347d699a_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_b507347d699a_16.items[k]? = some s) (a : eligible e s) :
    review check_b507347d699a_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b507347d699a_16 e k s h a
example : tests check_b507347d699a_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十七条（节选）　金融企业国有资产报表应当包含下列内容：（一）金融企业资产负债表、利润表、所有者权益变动表、现金流量表；（二）金融企业国有资本权益变动情况表、基本情况表；（三）金融企业高级管理人员薪酬发放表、税金及社会保险费用缴纳情况表；（四）金融企业国有资产不良资产统计表、处置情况表；（五）其他反映国有资产管理情况和使用绩效的报表。
清单义务适用
-/
def check_b507347d699a_17 : Rule := ⟨.duty, "金融企业国有资产报表应当包含下列内容：", ["金融企业资产负债表、利润表、所有者权益变动表、现金流量表", "金融企业国有资本权益变动情况表、基本情况表", "金融企业高级管理人员薪酬发放表、税金及社会保险费用缴纳情况表", "金融企业国有资产不良资产统计表、处置情况表", "其他反映国有资产管理情况和使用绩效的报表"]⟩
theorem rule_b507347d699a_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_b507347d699a_17.items[k]? = some s) (a : eligible e s) :
    review check_b507347d699a_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b507347d699a_17 e k s h a
example : tests check_b507347d699a_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十八条（节选）　行政事业性国有资产管理情况报告应当包含下列内容：（一）国有资产负债总量；（二）国有资产配置、使用、处置和效益情况；（三）国有资产配置预算及执行情况；（四）国有资产相关管理体制机制改革、建设和实施情况；（五）其他需要报告的行政事业性国有资产管理重要情况。
清单义务适用
-/
def check_b507347d699a_18 : Rule := ⟨.duty, "行政事业性国有资产管理情况报告应当包含下列内容：", ["国有资产负债总量", "国有资产配置、使用、处置和效益情况", "国有资产配置预算及执行情况", "国有资产相关管理体制机制改革、建设和实施情况", "其他需要报告的行政事业性国有资产管理重要情况"]⟩
theorem rule_b507347d699a_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_b507347d699a_18.items[k]? = some s) (a : eligible e s) :
    review check_b507347d699a_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b507347d699a_18 e k s h a
example : tests check_b507347d699a_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十九条（节选）　行政事业性国有资产报表应当包含下列内容：（一）资产负债表；（二）资产配置情况表；（三）资产使用情况表；（四）资产处置情况表；（五）资产收益情况表；（六）其他反映行政事业性国有资产管理情况的报表。
清单义务适用
-/
def check_b507347d699a_19 : Rule := ⟨.duty, "行政事业性国有资产报表应当包含下列内容：", ["资产负债表", "资产配置情况表", "资产使用情况表", "资产处置情况表", "资产收益情况表", "其他反映行政事业性国有资产管理情况的报表"]⟩
theorem rule_b507347d699a_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_b507347d699a_19.items[k]? = some s) (a : eligible e s) :
    review check_b507347d699a_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b507347d699a_19 e k s h a
example : tests check_b507347d699a_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十条（节选）　国有自然资源资产管理情况报告应当包含下列内容：（一）国有耕地、林地、草地、水域等自然资源资产存量、配置使用情况；（二）国有建设用地存量、配置使用情况；（三）矿产、森林、草原、湿地、水及重点保护野生动植物等自然资源的存量、配置使用、保护修复情况；（四）优化国土空间开发格局、改善生态环境质量、推进生态文明等重大制度建设情况；（五）自然资源产权重大交易情况；（六）其他需要报告的国有自然资源资产管理重要情况。
清单义务适用
-/
def check_b507347d699a_20 : Rule := ⟨.duty, "国有自然资源资产管理情况报告应当包含下列内容：", ["国有耕地、林地、草地、水域等自然资源资产存量、配置使用情况", "国有建设用地存量、配置使用情况", "矿产、森林、草原、湿地、水及重点保护野生动植物等自然资源的存量、配置使用、保护修复情况", "优化国土空间开发格局、改善生态环境质量、推进生态文明等重大制度建设情况", "自然资源产权重大交易情况", "其他需要报告的国有自然资源资产管理重要情况"]⟩
theorem rule_b507347d699a_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_b507347d699a_20.items[k]? = some s) (a : eligible e s) :
    review check_b507347d699a_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b507347d699a_20 e k s h a
example : tests check_b507347d699a_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十九条（节选）　初步审议或者审查应当包含下列重点内容：（一）贯彻国有资产管理重大决策部署、法律法规的情况；（二）对本级人民代表大会常务委员会专题调研国有资产管理情况提出的意见、建议落实情况；（三）本级人民政府关于国有资本经营预算执行及预算调整情况；（四）国有资产管理审计情况专项报告查出的问题及整改情况；（五）本级人民政府国有资产管理情况报告相关数据、资产负债等会计报表的完整、准确情况；（六）国有资产管理绩效评价情况。
清单义务适用
-/
def check_b507347d699a_29 : Rule := ⟨.duty, "初步审议或者审查应当包含下列重点内容：", ["贯彻国有资产管理重大决策部署、法律法规的情况", "对本级人民代表大会常务委员会专题调研国有资产管理情况提出的意见、建议落实情况", "本级人民政府关于国有资本经营预算执行及预算调整情况", "国有资产管理审计情况专项报告查出的问题及整改情况", "本级人民政府国有资产管理情况报告相关数据、资产负债等会计报表的完整、准确情况", "国有资产管理绩效评价情况"]⟩
theorem rule_b507347d699a_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_b507347d699a_29.items[k]? = some s) (a : eligible e s) :
    review check_b507347d699a_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b507347d699a_29 e k s h a
example : tests check_b507347d699a_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第十条（节选）　审计机关进行国家建设项目审计，可以采取下列方式：（一）直接审计；（二）授权下级审计机关审计；（三）以委托等方式向社会中介机构购买审计服务。
清单许可适用
-/
def check_17f1625481ff_10 : Rule := ⟨.option, "审计机关进行国家建设项目审计，可以采取下列方式：", ["直接审计", "授权下级审计机关审计", "以委托等方式向社会中介机构购买审计服务"]⟩
theorem rule_17f1625481ff_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_17f1625481ff_10.items[k]? = some s) (a : eligible e s) :
    review check_17f1625481ff_10 e (k+1) = resolve .option (e.acted s) :=
  applicable check_17f1625481ff_10 e k s h a
example : tests check_17f1625481ff_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五十三条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（三）法规案起草或者形成过程；（四）法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_83bf6fcfef56_53 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案起草或者形成过程", "法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_83bf6fcfef56_53 (e : Evidence) (k : Nat) (s : String)
    (h : check_83bf6fcfef56_53.items[k]? = some s) (a : eligible e s) :
    review check_83bf6fcfef56_53 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_83bf6fcfef56_53 e k s h a
example : tests check_83bf6fcfef56_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第十二条（节选）　地方金融组织禁止从事下列活动：（一）吸收或者变相吸收存款；（二）出借、出租或者变相出借、出租经营许可证或者批准文件；（三）非法受托投资、自营或者受托发放贷款；（四）法律、行政法规和国家禁止从事的其他活动。
清单禁止适用
-/
def check_7c3dff007c0a_12 : Rule := ⟨.prohibition, "地方金融组织禁止从事下列活动：", ["吸收或者变相吸收存款", "出借、出租或者变相出借、出租经营许可证或者批准文件", "非法受托投资、自营或者受托发放贷款", "法律、行政法规和国家禁止从事的其他活动"]⟩
theorem rule_7c3dff007c0a_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c3dff007c0a_12.items[k]? = some s) (a : eligible e s) :
    review check_7c3dff007c0a_12 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_7c3dff007c0a_12 e k s h a
example : tests check_7c3dff007c0a_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第二十三条（节选）　公共供水管道及其附属设施的安全保护范围内，禁止下列活动：（一）修建建筑物、构筑物；（二）开沟挖渠、挖砂取土；（三）打桩、顶进作业；（四）其他损坏供水设施的活动。
清单禁止适用
-/
def check_d676c5667999_23 : Rule := ⟨.prohibition, "公共供水管道及其附属设施的安全保护范围内，禁止下列活动：", ["修建建筑物、构筑物", "开沟挖渠、挖砂取土", "打桩、顶进作业", "其他损坏供水设施的活动"]⟩
theorem rule_d676c5667999_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_d676c5667999_23.items[k]? = some s) (a : eligible e s) :
    review check_d676c5667999_23 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d676c5667999_23 e k s h a
example : tests check_d676c5667999_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三十四条（节选）　设置户外广告设施应当遵守以下规定：（一）符合户外广告设置专项规划的范围和要求；（二）使用安全、环保、清洁材料；（三）符合国家建筑物和构筑物结构荷载、防雷、防风、抗震、消防、电气安全以及环境保护的要求；（四）使用光源性装置的，避免对周边环境造成光污染；（五）与城市景观和建筑物的体量、造型、色彩相协调，保持城市街道的对景效果和通视效果。
清单义务适用
-/
def check_36bb073df22f_34 : Rule := ⟨.duty, "设置户外广告设施应当遵守以下规定：", ["符合户外广告设置专项规划的范围和要求", "使用安全、环保、清洁材料", "符合国家建筑物和构筑物结构荷载、防雷、防风、抗震、消防、电气安全以及环境保护的要求", "使用光源性装置的，避免对周边环境造成光污染", "与城市景观和建筑物的体量、造型、色彩相协调，保持城市街道的对景效果和通视效果"]⟩
theorem rule_36bb073df22f_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_36bb073df22f_34.items[k]? = some s) (a : eligible e s) :
    review check_36bb073df22f_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_36bb073df22f_34 e k s h a
example : tests check_36bb073df22f_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十五条（节选）　城市道路与地下管线同步建设的，道路建设单位应当统筹管理道路工程和地下管线工程，合理安排地下管线建设工期，并履行以下职责：（一）向道路设计单位提供真实、准确、完整的地下管线现状资料；（二）事先通知地下管线产权、管理单位做好施工过程中现场管线的监护工作；（三）督促和检查地下管线建设单位在管线覆土前完成测量工作；（四）负责本单位实施的城市地下管线工程竣工档案资料的收集和归档工作。
清单义务适用
-/
def check_9243aba48f93_25 : Rule := ⟨.duty, "城市道路与地下管线同步建设的，道路建设单位应当统筹管理道路工程和地下管线工程，合理安排地下管线建设工期，并履行以下职责：", ["向道路设计单位提供真实、准确、完整的地下管线现状资料", "事先通知地下管线产权、管理单位做好施工过程中现场管线的监护工作", "督促和检查地下管线建设单位在管线覆土前完成测量工作", "负责本单位实施的城市地下管线工程竣工档案资料的收集和归档工作"]⟩
theorem rule_9243aba48f93_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_9243aba48f93_25.items[k]? = some s) (a : eligible e s) :
    review check_9243aba48f93_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9243aba48f93_25 e k s h a
example : tests check_9243aba48f93_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十三条（节选）　成员账户除记载法律规定的内容外，还应当记载下列内容：（一）财政直接补助形成的财产量化份额；（二）他人捐赠形成的财产量化份额；（三）从农民专业合作社得到的盈余返还份额。
清单义务适用
-/
def check_b9076149f48b_23 : Rule := ⟨.duty, "成员账户除记载法律规定的内容外，还应当记载下列内容：", ["财政直接补助形成的财产量化份额", "他人捐赠形成的财产量化份额", "从农民专业合作社得到的盈余返还份额"]⟩
theorem rule_b9076149f48b_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_b9076149f48b_23.items[k]? = some s) (a : eligible e s) :
    review check_b9076149f48b_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b9076149f48b_23 e k s h a
example : tests check_b9076149f48b_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十六条（节选）　招标文件应当包含下列内容：（一）招标项目的基本情况、资金来源和落实情况及项目审批情况介绍；（二）投标人的资格条件要求；（三）编制投标文件所必需的技术资料和技术规格要求；（四）交货、竣工或者提供服务的期限、质量等级要求；（五）投标报价要求及其计算方法；（六）投标保证金、履约保证金要求；（七）投标书的编制要求及其送达方式、地点和截止时间；（八）开标地点、时间；（九）评标依据和标准、评标程序、评标办法、定标原则；（十）投标有效期；（十一）中标后招标人提供支付担保的方式和金额；（十二）拟签订合同的主要条款；（十三）其他必要的事项。
清单义务适用
-/
def check_cea0dbc5abea_26 : Rule := ⟨.duty, "招标文件应当包含下列内容：", ["招标项目的基本情况、资金来源和落实情况及项目审批情况介绍", "投标人的资格条件要求", "编制投标文件所必需的技术资料和技术规格要求", "交货、竣工或者提供服务的期限、质量等级要求", "投标报价要求及其计算方法", "投标保证金、履约保证金要求", "投标书的编制要求及其送达方式、地点和截止时间", "开标地点、时间", "评标依据和标准、评标程序、评标办法、定标原则", "投标有效期", "中标后招标人提供支付担保的方式和金额", "拟签订合同的主要条款", "其他必要的事项"]⟩
theorem rule_cea0dbc5abea_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_cea0dbc5abea_26.items[k]? = some s) (a : eligible e s) :
    review check_cea0dbc5abea_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cea0dbc5abea_26 e k s h a
example : tests check_cea0dbc5abea_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第二十三条（节选）　母婴保健服务机构应当提供下列婴儿医疗保健服务：（一）科学育儿的医学指导和咨询；（二）建立婴儿保健手册，进行新生儿家庭访视；（三）婴儿的定期体检和预防接种；（四）体弱、伤残、智力障碍等婴儿的康复保健服务；（五）婴儿眼、耳、口腔保健服务；（六）婴儿常见病、多发病的防治；（七）促进婴儿神经、精神发育的保健服务；（八）省卫生健康主管部门规定的其他保健服务。
清单义务适用
-/
def check_9bcc500c60e1_23 : Rule := ⟨.duty, "母婴保健服务机构应当提供下列婴儿医疗保健服务：", ["科学育儿的医学指导和咨询", "建立婴儿保健手册，进行新生儿家庭访视", "婴儿的定期体检和预防接种", "体弱、伤残、智力障碍等婴儿的康复保健服务", "婴儿眼、耳、口腔保健服务", "婴儿常见病、多发病的防治", "促进婴儿神经、精神发育的保健服务", "省卫生健康主管部门规定的其他保健服务"]⟩
theorem rule_9bcc500c60e1_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_9bcc500c60e1_23.items[k]? = some s) (a : eligible e s) :
    review check_9bcc500c60e1_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9bcc500c60e1_23 e k s h a
example : tests check_9bcc500c60e1_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十四条（节选）　县级以上红十字会依法开展公开募捐活动，可以采取下列方式：（一）在公共场所设置红十字募捐箱；（二）举办面向社会公众的义演、义赛、义卖、义展、义拍等；（三）设立募捐接受站点；（四）通过广播、电视、报刊、互联网等媒体发布募捐信息；（五）其他公开募捐方式。
清单许可适用
-/
def check_16098ed68b90_34 : Rule := ⟨.option, "县级以上红十字会依法开展公开募捐活动，可以采取下列方式：", ["在公共场所设置红十字募捐箱", "举办面向社会公众的义演、义赛、义卖、义展、义拍等", "设立募捐接受站点", "通过广播、电视、报刊、互联网等媒体发布募捐信息", "其他公开募捐方式"]⟩
theorem rule_16098ed68b90_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_16098ed68b90_34.items[k]? = some s) (a : eligible e s) :
    review check_16098ed68b90_34 e (k+1) = resolve .option (e.acted s) :=
  applicable check_16098ed68b90_34 e k s h a
example : tests check_16098ed68b90_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二十条（节选）　申请非机动车登记，应当提交下列证明：（一）车辆所有人身份证明；（二）车辆来历证明；（三）车辆合格证明。
清单义务适用
-/
def check_d4eb0b0ee6bd_20 : Rule := ⟨.duty, "申请非机动车登记，应当提交下列证明：", ["车辆所有人身份证明", "车辆来历证明", "车辆合格证明"]⟩
theorem rule_d4eb0b0ee6bd_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4eb0b0ee6bd_20.items[k]? = some s) (a : eligible e s) :
    review check_d4eb0b0ee6bd_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d4eb0b0ee6bd_20 e k s h a
example : tests check_d4eb0b0ee6bd_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十六条（节选）　勘察单位和设计单位应当做好下列工作：（一）参加建设单位组织的设计图纸会审，做好设计文件交底；（二）向施工、监理单位详细说明施工图设计文件，及时处理与设计相关的技术问题；（三）参加建设工程地基基础、主体结构及其主要隐蔽工程和工程竣工质量的验收；（四）参加建设工程质量和安全生产事故分析，提出技术处理方案。
清单义务适用
-/
def check_942a65b11222_26 : Rule := ⟨.duty, "勘察单位和设计单位应当做好下列工作：", ["参加建设单位组织的设计图纸会审，做好设计文件交底", "向施工、监理单位详细说明施工图设计文件，及时处理与设计相关的技术问题", "参加建设工程地基基础、主体结构及其主要隐蔽工程和工程竣工质量的验收", "参加建设工程质量和安全生产事故分析，提出技术处理方案"]⟩
theorem rule_942a65b11222_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_942a65b11222_26.items[k]? = some s) (a : eligible e s) :
    review check_942a65b11222_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_942a65b11222_26 e k s h a
example : tests check_942a65b11222_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十八条（节选）　施工单位应当按照设计文件和技术标准组织施工，对建设工程的施工质量和安全生产负责，并履行下列义务：（一）建立健全质量责任制、安全生产责任制和重大危险源监管、安全生产教育培训等制度；（二）确定项目负责人、技术负责人、专业工长和项目质量员、安全员、试验员、测量员、资料员、材料员等施工管理人员；（三）设立安全生产管理机构，配备专职安全生产管理人员；（四）严格工序管理和施工质量检验，做好质量和安全生产相关资料的收集整理；（五）制定重大事故应急预案；（六）承建主体结构的施工单位在施工期间对建设工程沉降进行观测；（七）法律法规规定的其他责任。
清单义务适用
-/
def check_942a65b11222_28 : Rule := ⟨.duty, "施工单位应当按照设计文件和技术标准组织施工，对建设工程的施工质量和安全生产负责，并履行下列义务：", ["建立健全质量责任制、安全生产责任制和重大危险源监管、安全生产教育培训等制度", "确定项目负责人、技术负责人、专业工长和项目质量员、安全员、试验员、测量员、资料员、材料员等施工管理人员", "设立安全生产管理机构，配备专职安全生产管理人员", "严格工序管理和施工质量检验，做好质量和安全生产相关资料的收集整理", "制定重大事故应急预案", "承建主体结构的施工单位在施工期间对建设工程沉降进行观测", "法律法规规定的其他责任"]⟩
theorem rule_942a65b11222_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_942a65b11222_28.items[k]? = some s) (a : eligible e s) :
    review check_942a65b11222_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_942a65b11222_28 e k s h a
example : tests check_942a65b11222_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第六条（节选）　县级以上人民政府征兵办公室承担下列工作：（一）宣传、贯彻征兵工作法律法规和政策；（二）制定、实施征兵工作方案、计划；（三）组织实施体格检查、政治考核、役前教育、审定新兵、交接运输和接收退回人员工作；（四）协调督促有关部门落实征兵工作领导小组决定，履行征兵工作职责；（五）加强征兵工作廉政建设，及时处理有关征兵工作的咨询、投诉和举报；（六）总结推广征兵工作经验和做法，提出加强和改进征兵工作的意见建议；（七）其他征兵工作有关事项。
清单职责适用
-/
def check_bdb3d05b3392_6 : Rule := ⟨.responsibility, "县级以上人民政府征兵办公室承担下列工作：", ["宣传、贯彻征兵工作法律法规和政策", "制定、实施征兵工作方案、计划", "组织实施体格检查、政治考核、役前教育、审定新兵、交接运输和接收退回人员工作", "协调督促有关部门落实征兵工作领导小组决定，履行征兵工作职责", "加强征兵工作廉政建设，及时处理有关征兵工作的咨询、投诉和举报", "总结推广征兵工作经验和做法，提出加强和改进征兵工作的意见建议", "其他征兵工作有关事项"]⟩
theorem rule_bdb3d05b3392_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_bdb3d05b3392_6.items[k]? = some s) (a : eligible e s) :
    review check_bdb3d05b3392_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_bdb3d05b3392_6 e k s h a
example : tests check_bdb3d05b3392_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三十二条（节选）　省无线电主管部门及其派出机构在实施监督检查时可以采取下列措施：（一）进行现场检查、取证；（二）要求被检查单位和个人提供有关材料和文件；（三）询问当事人和证人，做出记录；（四）根据需要开展技术监测、检测；（五）法律法规规定的其他措施。
清单许可适用
-/
def check_7b73e7fdc556_32 : Rule := ⟨.option, "省无线电主管部门及其派出机构在实施监督检查时可以采取下列措施：", ["进行现场检查、取证", "要求被检查单位和个人提供有关材料和文件", "询问当事人和证人，做出记录", "根据需要开展技术监测、检测", "法律法规规定的其他措施"]⟩
theorem rule_7b73e7fdc556_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_7b73e7fdc556_32.items[k]? = some s) (a : eligible e s) :
    review check_7b73e7fdc556_32 e (k+1) = resolve .option (e.acted s) :=
  applicable check_7b73e7fdc556_32 e k s h a
example : tests check_7b73e7fdc556_32 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十七条（节选）　取得港口经营许可，应当具备以下条件：（一）固定的经营场所；（二）与经营业务相适应的设施、设备、专业技术人员和管理人员；（三）法律、法规规定的其他条件。
清单义务适用
-/
def check_6a6d80b280cc_17 : Rule := ⟨.duty, "取得港口经营许可，应当具备以下条件：", ["固定的经营场所", "与经营业务相适应的设施、设备、专业技术人员和管理人员", "法律、法规规定的其他条件"]⟩
theorem rule_6a6d80b280cc_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a6d80b280cc_17.items[k]? = some s) (a : eligible e s) :
    review check_6a6d80b280cc_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a6d80b280cc_17 e k s h a
example : tests check_6a6d80b280cc_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第十三条（节选）　从事煤炭、矿产、钢材、水泥、砂石等货物装载的集散地以及物流园区、货运站（场）、混凝土搅拌站、港口码头等货物运输（装载、配载）的源头单位应当遵守下列规定：（一）建立货物装载、配载制度，公示法定装载、配载标准；（二）对货物运输车辆、驾驶人和货物名称、重量、尺寸等货物装载、配载信息进行登记、保存，并实时、准确传输至治理超限超载信息系统；（三）为货物运输车辆如实计重、开票，出具装载、配载证明，交由驾驶人随车携带。
清单义务适用
-/
def check_11747e6df200_13 : Rule := ⟨.duty, "从事煤炭、矿产、钢材、水泥、砂石等货物装载的集散地以及物流园区、货运站（场）、混凝土搅拌站、港口码头等货物运输（装载、配载）的源头单位应当遵守下列规定：", ["建立货物装载、配载制度，公示法定装载、配载标准", "对货物运输车辆、驾驶人和货物名称、重量、尺寸等货物装载、配载信息进行登记、保存，并实时、准确传输至治理超限超载信息系统", "为货物运输车辆如实计重、开票，出具装载、配载证明，交由驾驶人随车携带"]⟩
theorem rule_11747e6df200_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_11747e6df200_13.items[k]? = some s) (a : eligible e s) :
    review check_11747e6df200_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_11747e6df200_13 e k s h a
example : tests check_11747e6df200_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十八条（节选）　提出公布本省重要地理信息数据建设的单位或者个人，应当向省测绘地理信息主管部门提出书面建议并提交下列材料：（一）单位或者个人的基本情况；（二）获取重要地理信息数据的技术方案、措施和成果资料；（三）对重要地理信息数据验收评估的有关资料；（四）省测绘地理信息主管部门规定的其他有关资料。
清单义务适用
-/
def check_089c427b2d2f_38 : Rule := ⟨.duty, "提出公布本省重要地理信息数据建设的单位或者个人，应当向省测绘地理信息主管部门提出书面建议并提交下列材料：", ["单位或者个人的基本情况", "获取重要地理信息数据的技术方案、措施和成果资料", "对重要地理信息数据验收评估的有关资料", "省测绘地理信息主管部门规定的其他有关资料"]⟩
theorem rule_089c427b2d2f_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_089c427b2d2f_38.items[k]? = some s) (a : eligible e s) :
    review check_089c427b2d2f_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_089c427b2d2f_38 e k s h a
example : tests check_089c427b2d2f_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三十四条（节选）　大型商业综合体的经营管理人应当遵守下列消防安全规定：（一）组织商户建立区域消防联防机制，协同开展防火巡查、处置初起火灾；（二）采取措施确保商户与消防控制室双向信息联络畅通；（三）为营业时间不一致的商户保留符合规定的疏散通道、安全出口；（四）其他消防安全规定。
清单义务适用
-/
def check_a983eb2c3aed_34 : Rule := ⟨.duty, "大型商业综合体的经营管理人应当遵守下列消防安全规定：", ["组织商户建立区域消防联防机制，协同开展防火巡查、处置初起火灾", "采取措施确保商户与消防控制室双向信息联络畅通", "为营业时间不一致的商户保留符合规定的疏散通道、安全出口", "其他消防安全规定"]⟩
theorem rule_a983eb2c3aed_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_a983eb2c3aed_34.items[k]? = some s) (a : eligible e s) :
    review check_a983eb2c3aed_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a983eb2c3aed_34 e k s h a
example : tests check_a983eb2c3aed_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十八条（节选）　渭河生态区一级管控区、二级管控区内，禁止从事以下活动：（一）新建、扩建化工园区和化工项目；（二）采石、挖砂等影响生态环境的活动；（三）建设畜禽水产养殖场、养殖小区；（四）破坏野生动物栖息环境和野生植物生长环境；（五）破坏生态治理修复工程和设施；（六）损坏、擅自移动界桩、界牌及保护标志；（七）法律、法规规定禁止的其他活动。
清单禁止适用
-/
def check_872bf1468634_78 : Rule := ⟨.prohibition, "渭河生态区一级管控区、二级管控区内，禁止从事以下活动：", ["新建、扩建化工园区和化工项目", "采石、挖砂等影响生态环境的活动", "建设畜禽水产养殖场、养殖小区", "破坏野生动物栖息环境和野生植物生长环境", "破坏生态治理修复工程和设施", "损坏、擅自移动界桩、界牌及保护标志", "法律、法规规定禁止的其他活动"]⟩
theorem rule_872bf1468634_78 (e : Evidence) (k : Nat) (s : String)
    (h : check_872bf1468634_78.items[k]? = some s) (a : eligible e s) :
    review check_872bf1468634_78 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_872bf1468634_78 e k s h a
example : tests check_872bf1468634_78 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第十八条（节选）　从事燃气经营活动的企业，应当具备以下条件：（一）符合燃气专项规划要求；（二）有符合国家标准的燃气气源和燃气设施；（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_5a07a741cbbe_18 : Rule := ⟨.duty, "从事燃气经营活动的企业，应当具备以下条件：", ["符合燃气专项规划要求", "有符合国家标准的燃气气源和燃气设施", "有固定的经营场所、完善的安全管理制度和健全的经营方案", "企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格", "法律、法规规定的其他条件"]⟩
theorem rule_5a07a741cbbe_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_5a07a741cbbe_18.items[k]? = some s) (a : eligible e s) :
    review check_5a07a741cbbe_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5a07a741cbbe_18 e k s h a
example : tests check_5a07a741cbbe_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第六条（节选）　省人民政府住房和城乡建设主管部门负责全省物业服务管理活动的监督管理工作，具体履行下列职责：（一）宣传贯彻物业服务管理相关法律、法规和政策，依法制定本省物业服务管理相关政策并组织实施；（二）指导和监督设区的市、县（市、区）住房和城乡建设主管部门开展物业服务管理工作；（三）负责全省维修资金管理工作的指导和监督；（四）制定临时管理规约、管理规约、业主大会筹备组产生运行办法、首次业主大会表决规则、业主大会议事规则、业主委员会委员候选人产生办法、业主委员会选举办法、物业服务合同等示范文本和物业服务指导标准；（五）建立健全业主委员会、物业管理委员会成员和物业服务工作人员培训制度；（六）建立健全物业服务管理公共服务平台，并及时建立开通全省通用的业主决策网络信息系统；（七）指导物业服务行业协会制定和实施自律性规范；（八）实施物业服务管理方面的其他监督管理职责。
清单职责适用
-/
def check_8fbd45f5ed53_6 : Rule := ⟨.responsibility, "省人民政府住房和城乡建设主管部门负责全省物业服务管理活动的监督管理工作，具体履行下列职责：", ["宣传贯彻物业服务管理相关法律、法规和政策，依法制定本省物业服务管理相关政策并组织实施", "指导和监督设区的市、县（市、区）住房和城乡建设主管部门开展物业服务管理工作", "负责全省维修资金管理工作的指导和监督", "制定临时管理规约、管理规约、业主大会筹备组产生运行办法、首次业主大会表决规则、业主大会议事规则、业主委员会委员候选人产生办法、业主委员会选举办法、物业服务合同等示范文本和物业服务指导标准", "建立健全业主委员会、物业管理委员会成员和物业服务工作人员培训制度", "建立健全物业服务管理公共服务平台，并及时建立开通全省通用的业主决策网络信息系统", "指导物业服务行业协会制定和实施自律性规范", "实施物业服务管理方面的其他监督管理职责"]⟩
theorem rule_8fbd45f5ed53_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_8fbd45f5ed53_6.items[k]? = some s) (a : eligible e s) :
    review check_8fbd45f5ed53_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_8fbd45f5ed53_6 e k s h a
example : tests check_8fbd45f5ed53_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第十条（节选）　禁止下列对生态环境监测数据弄虚作假的行为：（一）调换、隐匿、遗弃监测样品，通过擅自变更采样点位、时间等各种方式改变监测样品的污染物浓度、组成、状态等性质，干扰采样环境或者采样活动的；（二）故意减少监测频次、漏检监测项目、改变监测条件、不正常运行或者破坏监测设备及辅助设施，不正当修改监测仪器及设备参数的；（三）伪造、变造原始记录、监测数据、监测时间或者签名等信息，未开展生态环境监测活动直接出具监测报告的；（四）其他对生态环境监测数据弄虚作假的行为。
清单禁止适用
-/
def check_459b02bc5b9d_10 : Rule := ⟨.prohibition, "禁止下列对生态环境监测数据弄虚作假的行为：", ["调换、隐匿、遗弃监测样品，通过擅自变更采样点位、时间等各种方式改变监测样品的污染物浓度、组成、状态等性质，干扰采样环境或者采样活动的", "故意减少监测频次、漏检监测项目、改变监测条件、不正常运行或者破坏监测设备及辅助设施，不正当修改监测仪器及设备参数的", "伪造、变造原始记录、监测数据、监测时间或者签名等信息，未开展生态环境监测活动直接出具监测报告的", "其他对生态环境监测数据弄虚作假的行为"]⟩
theorem rule_459b02bc5b9d_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_459b02bc5b9d_10.items[k]? = some s) (a : eligible e s) :
    review check_459b02bc5b9d_10 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_459b02bc5b9d_10 e k s h a
example : tests check_459b02bc5b9d_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第七条（节选）　榆林市人民政府设立的石峁遗址管理机构承担石峁遗址保护、管理及利用的具体工作，依法履行以下职责：（一）实施石峁遗址保护等有关规划；（二）对涉及石峁遗址的规划和建设项目提出意见；（三）负责石峁遗址日常保护和管理；（四）协助做好石峁遗址考古工作；（五）组织实施石峁遗址本体展示；（六）组织实施石峁遗址相关的文物和资料的征集、整理、收藏以及陈列展示；（七）开展石峁遗址相关的学术研究和交流工作；（八）其他与石峁遗址保护、管理及利用有关的工作。
清单职责适用
-/
def check_e26d9d33de57_7 : Rule := ⟨.responsibility, "榆林市人民政府设立的石峁遗址管理机构承担石峁遗址保护、管理及利用的具体工作，依法履行以下职责：", ["实施石峁遗址保护等有关规划", "对涉及石峁遗址的规划和建设项目提出意见", "负责石峁遗址日常保护和管理", "协助做好石峁遗址考古工作", "组织实施石峁遗址本体展示", "组织实施石峁遗址相关的文物和资料的征集、整理、收藏以及陈列展示", "开展石峁遗址相关的学术研究和交流工作", "其他与石峁遗址保护、管理及利用有关的工作"]⟩
theorem rule_e26d9d33de57_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_e26d9d33de57_7.items[k]? = some s) (a : eligible e s) :
    review check_e26d9d33de57_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_e26d9d33de57_7 e k s h a
example : tests check_e26d9d33de57_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第十三条（节选）　探矿权申请人申请探矿权时，应当向登记管理机关提交下列资料：（一）申请登记书；（二）申请的区块范围图和地质工作研究程度图；（三）勘查工作计划、勘查合同或者委托勘查的证明文件；（四）勘查单位的资格证书复印件；（五）勘查工作实施方案及附件；（六）勘查项目资金来源证明；（七）国务院自然资源行政主管部门规定提交的其他资料。
清单义务适用
-/
def check_eca64a133a9b_13 : Rule := ⟨.duty, "探矿权申请人申请探矿权时，应当向登记管理机关提交下列资料：", ["申请登记书", "申请的区块范围图和地质工作研究程度图", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查单位的资格证书复印件", "勘查工作实施方案及附件", "勘查项目资金来源证明", "国务院自然资源行政主管部门规定提交的其他资料"]⟩
theorem rule_eca64a133a9b_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_eca64a133a9b_13.items[k]? = some s) (a : eligible e s) :
    review check_eca64a133a9b_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eca64a133a9b_13 e k s h a
example : tests check_eca64a133a9b_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二十七条（节选）　采矿权申请人申请办理采矿许可证时，应当向自然资源行政主管部门提交下列资料：（一）申请登记书和划定的矿区范围图；（二）采矿权申请人资质条件的证明；（三）矿产资源开发利用方案；（四）依法设立矿山企业的批准文件和营业执照；（五）开采矿产资源的环境影响评价报告；（六）矿区范围位于地质灾害易发区的，应当提供地质灾害危险性评估报告；（七）国务院地质矿产主管部门规定提交的其他资料。
清单义务适用
-/
def check_eca64a133a9b_27 : Rule := ⟨.duty, "采矿权申请人申请办理采矿许可证时，应当向自然资源行政主管部门提交下列资料：", ["申请登记书和划定的矿区范围图", "采矿权申请人资质条件的证明", "矿产资源开发利用方案", "依法设立矿山企业的批准文件和营业执照", "开采矿产资源的环境影响评价报告", "矿区范围位于地质灾害易发区的，应当提供地质灾害危险性评估报告", "国务院地质矿产主管部门规定提交的其他资料"]⟩
theorem rule_eca64a133a9b_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_eca64a133a9b_27.items[k]? = some s) (a : eligible e s) :
    review check_eca64a133a9b_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eca64a133a9b_27 e k s h a
example : tests check_eca64a133a9b_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第七条（节选）　秦始皇陵保护机构负责秦始皇陵文物保护的具体工作，并履行以下职责：（一）参与秦始皇陵保护规划的编制和实施；（二）承担秦始皇陵的考古调查、勘探、发掘；（三）组织秦始皇陵出土文物的征集、收藏工作；（四）开展有关展示利用、学术研究、宣传教育和交流合作；（五）对秦始皇陵保护区域内实施的有关建设规划、项目提出意见；（六）建立健全文物管理制度，编制并组织实施安全保护应急预案；（七）其他与秦始皇陵文物保护有关的工作。
清单职责适用
-/
def check_b8971c3d0208_7 : Rule := ⟨.responsibility, "秦始皇陵保护机构负责秦始皇陵文物保护的具体工作，并履行以下职责：", ["参与秦始皇陵保护规划的编制和实施", "承担秦始皇陵的考古调查、勘探、发掘", "组织秦始皇陵出土文物的征集、收藏工作", "开展有关展示利用、学术研究、宣传教育和交流合作", "对秦始皇陵保护区域内实施的有关建设规划、项目提出意见", "建立健全文物管理制度，编制并组织实施安全保护应急预案", "其他与秦始皇陵文物保护有关的工作"]⟩
theorem rule_b8971c3d0208_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_b8971c3d0208_7.items[k]? = some s) (a : eligible e s) :
    review check_b8971c3d0208_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_b8971c3d0208_7 e k s h a
example : tests check_b8971c3d0208_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第九条（节选）　申请股份合作企业设立登记，应当向企业登记机关提交下列文件：（一）申请报告；（二）企业章程；（三）验资证明；（四）企业登记机关规定的其他文件。
清单义务适用
-/
def check_10fc39ce3a38_9 : Rule := ⟨.duty, "申请股份合作企业设立登记，应当向企业登记机关提交下列文件：", ["申请报告", "企业章程", "验资证明", "企业登记机关规定的其他文件"]⟩
theorem rule_10fc39ce3a38_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_10fc39ce3a38_9.items[k]? = some s) (a : eligible e s) :
    review check_10fc39ce3a38_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_10fc39ce3a38_9 e k s h a
example : tests check_10fc39ce3a38_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第三十六条（节选）　重点用能单位应当采取下列节能措施：（一）建立节能工作目标责任制，制定节能计划，实行能源成本核算制度和控制管理制度；（二）建立能耗监测端系统，实时向省在线监测系统传输数据；（三）加强能源计量管理，配备、使用能源计量器具，建立能源消耗原始记录和统计台账制度，定期对主要用能设备及本单位能源利用状况进行分析；（四）设立能源管理岗位，在具有节能专业知识和中级以上技术职称的人员中聘任能源管理负责人，并报发展改革行政主管部门和行业主管部门备案。
清单义务适用
-/
def check_4c1341e9c87e_36 : Rule := ⟨.duty, "重点用能单位应当采取下列节能措施：", ["建立节能工作目标责任制，制定节能计划，实行能源成本核算制度和控制管理制度", "建立能耗监测端系统，实时向省在线监测系统传输数据", "加强能源计量管理，配备、使用能源计量器具，建立能源消耗原始记录和统计台账制度，定期对主要用能设备及本单位能源利用状况进行分析", "设立能源管理岗位，在具有节能专业知识和中级以上技术职称的人员中聘任能源管理负责人，并报发展改革行政主管部门和行业主管部门备案"]⟩
theorem rule_4c1341e9c87e_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_4c1341e9c87e_36.items[k]? = some s) (a : eligible e s) :
    review check_4c1341e9c87e_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4c1341e9c87e_36 e k s h a
example : tests check_4c1341e9c87e_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第三十一条（节选）　依法取得计量监督执法资格的执法人员，在计量监督执法中行使下列职权：（一）向当事人、证人和有关单位进行调查；（二）进入生产、经营场地和产品、商品存放地检查，并可以依法抽取样品；（三）查阅、复印与被监督的计量活动有关的支票、发票、账册、合同、凭证、文件、业务函电等资料；（四）使用录音、拍摄及其他合法技术手段提取证据；（五）法律、法规规定的其他职权。
清单职权适用
-/
def check_8f2b8b2069c3_31 : Rule := ⟨.power, "依法取得计量监督执法资格的执法人员，在计量监督执法中行使下列职权：", ["向当事人、证人和有关单位进行调查", "进入生产、经营场地和产品、商品存放地检查，并可以依法抽取样品", "查阅、复印与被监督的计量活动有关的支票、发票、账册、合同、凭证、文件、业务函电等资料", "使用录音、拍摄及其他合法技术手段提取证据", "法律、法规规定的其他职权"]⟩
theorem rule_8f2b8b2069c3_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_8f2b8b2069c3_31.items[k]? = some s) (a : eligible e s) :
    review check_8f2b8b2069c3_31 e (k+1) = resolve .power (e.acted s) :=
  applicable check_8f2b8b2069c3_31 e k s h a
example : tests check_8f2b8b2069c3_31 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第十二条（节选）　预算草案初步方案应当包括下列内容：（一）上一年度预算执行情况和本年度预算草案报告；（二）一般公共预算收支表、政府性基金预算收支表、国有资本经营预算收支表、社会保险基金预算收支及平衡表；（三）部门预算草案及预算绩效目标；（四）上级转移支付和对下级转移支付明细表；（五）财政专项资金预算安排计划表及预算绩效目标；（六）重点支出和重大投资项目表及项目情况说明；（七）政府债务收支计划及管理情况；（八）预算收支安排的政策依据；（九）三公经费预算表及使用情况说明。
清单义务适用
-/
def check_6fa6cdae210a_12 : Rule := ⟨.duty, "预算草案初步方案应当包括下列内容：", ["上一年度预算执行情况和本年度预算草案报告", "一般公共预算收支表、政府性基金预算收支表、国有资本经营预算收支表、社会保险基金预算收支及平衡表", "部门预算草案及预算绩效目标", "上级转移支付和对下级转移支付明细表", "财政专项资金预算安排计划表及预算绩效目标", "重点支出和重大投资项目表及项目情况说明", "政府债务收支计划及管理情况", "预算收支安排的政策依据", "三公经费预算表及使用情况说明"]⟩
theorem rule_6fa6cdae210a_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_6fa6cdae210a_12.items[k]? = some s) (a : eligible e s) :
    review check_6fa6cdae210a_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6fa6cdae210a_12 e k s h a
example : tests check_6fa6cdae210a_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
