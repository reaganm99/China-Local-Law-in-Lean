import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第六条（节选）　乡、民族乡、镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、本省地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议、决定；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划；（四）审查和批准本行政区域内的财政预算和预算执行情况或者财务收支情况的报告；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议乡、民族乡、镇人民政府的工作报告；（九）撤销乡、民族乡、镇人民政府的不适当的决定和命令；（十）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十一）保护各种经济组织的合法权益；（十二）保障少数民族的权利；（十三）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_9b97a36c3f65_6 : Rule := ⟨.power, "乡、民族乡、镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规、本省地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议、决定", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划", "审查和批准本行政区域内的财政预算和预算执行情况或者财务收支情况的报告", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议乡、民族乡、镇人民政府的工作报告", "撤销乡、民族乡、镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "保障少数民族的权利", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_9b97a36c3f65_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_9b97a36c3f65_6.items[k]? = some s) (a : eligible e s) :
    review check_9b97a36c3f65_6 e (k+1) = resolve .power (e.acted s) :=
  applicable check_9b97a36c3f65_6 e k s h a
example : tests check_9b97a36c3f65_6 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十一条（节选）　乡、民族乡、镇人民代表大会主席团在筹备、召集和主持本级人民代表大会会议的时候，负责下列工作：（一）确定会议召开日期、日程；（二）拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提出主席团成员建议名单、代表资格审查委员会成员建议名单，提请代表大会审议；（三）决定列席会议人员名单；（四）通过代表资格的审查报告；（五）依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单；（六）决定对质询案的处理和将罢免案提请大会审议；（七）提出各项决议、决定草案，提请代表大会审议和表决；（八）组织本级人民代表大会选举产生的国家工作人员进行宪法宣誓；（九）其他依法需要由主席团负责的事项。
清单职责适用
-/
def check_9b97a36c3f65_11 : Rule := ⟨.responsibility, "乡、民族乡、镇人民代表大会主席团在筹备、召集和主持本级人民代表大会会议的时候，负责下列工作：", ["确定会议召开日期、日程", "拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提出主席团成员建议名单、代表资格审查委员会成员建议名单，提请代表大会审议", "决定列席会议人员名单", "通过代表资格的审查报告", "依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单", "决定对质询案的处理和将罢免案提请大会审议", "提出各项决议、决定草案，提请代表大会审议和表决", "组织本级人民代表大会选举产生的国家工作人员进行宪法宣誓", "其他依法需要由主席团负责的事项"]⟩
theorem rule_9b97a36c3f65_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_9b97a36c3f65_11.items[k]? = some s) (a : eligible e s) :
    review check_9b97a36c3f65_11 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_9b97a36c3f65_11 e k s h a
example : tests check_9b97a36c3f65_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第七条（节选）　在人民调解活动中，当事人承担下列义务：（一）如实陈述纠纷事实，不得提供虚假情况和虚假证明材料；（二）遵守调解规则；（三）不得加剧纠纷，激化矛盾；（四）自觉履行调解协议。
清单义务适用
-/
def check_b40bb51e2733_7 : Rule := ⟨.duty, "在人民调解活动中，当事人承担下列义务：", ["如实陈述纠纷事实，不得提供虚假情况和虚假证明材料", "遵守调解规则", "不得加剧纠纷，激化矛盾", "自觉履行调解协议"]⟩
theorem rule_b40bb51e2733_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_b40bb51e2733_7.items[k]? = some s) (a : eligible e s) :
    review check_b40bb51e2733_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b40bb51e2733_7 e k s h a
example : tests check_b40bb51e2733_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第十条（节选）　协商代表应当具备以下条件：（一）遵纪守法，公道正派；（二）熟悉本企业基本情况；（三）了解相关法律政策，具有一定文化水平和协调能力。
清单义务适用
-/
def check_2e4dd505878b_10 : Rule := ⟨.duty, "协商代表应当具备以下条件：", ["遵纪守法，公道正派", "熟悉本企业基本情况", "了解相关法律政策，具有一定文化水平和协调能力"]⟩
theorem rule_2e4dd505878b_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e4dd505878b_10.items[k]? = some s) (a : eligible e s) :
    review check_2e4dd505878b_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2e4dd505878b_10 e k s h a
example : tests check_2e4dd505878b_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第十九条（节选）　企业工会是企业职工代表大会的工作机构，承担下列工作：（一）向职工宣传有关企业民主管理的法律、法规和政策，培训职工代表；（二）组织职工选举职工代表，负责职工代表大会的筹备，提出会议的议程和日程建议，征集职工提案；（三）提出职工代表大会主席团、专门委员会（专门小组）组成人员的名单草案；（四）组织专门委员会（专门小组）和职工代表开展调查研究，监督检查职工代表大会决议、决定的执行情况；（五）提出职工董事、职工监事候选人和参加集体协商的职工方代表候选人名单草案；（六）受理职工代表的申诉和建议；（七）建立企业民主管理工作档案，向上一级工会组织报告企业召开职工代表大会的情况；（八）其他应当承担的工作。
清单职责适用
-/
def check_33061315807e_19 : Rule := ⟨.responsibility, "企业工会是企业职工代表大会的工作机构，承担下列工作：", ["向职工宣传有关企业民主管理的法律、法规和政策，培训职工代表", "组织职工选举职工代表，负责职工代表大会的筹备，提出会议的议程和日程建议，征集职工提案", "提出职工代表大会主席团、专门委员会（专门小组）组成人员的名单草案", "组织专门委员会（专门小组）和职工代表开展调查研究，监督检查职工代表大会决议、决定的执行情况", "提出职工董事、职工监事候选人和参加集体协商的职工方代表候选人名单草案", "受理职工代表的申诉和建议", "建立企业民主管理工作档案，向上一级工会组织报告企业召开职工代表大会的情况", "其他应当承担的工作"]⟩
theorem rule_33061315807e_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_33061315807e_19.items[k]? = some s) (a : eligible e s) :
    review check_33061315807e_19 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_33061315807e_19 e k s h a
example : tests check_33061315807e_19 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第三十一条（节选）　国有、集体企业和国有、集体控股企业除按本条例第三十条规定实行厂务公开外，还应当公开下列事项：（一）企业对外投资和生产经营管理重大决策方案，企业中长期发展规划，企业改革、改制方案，重大技术改造方案，兼并、破产方案等重大事项和实施情况；（二）企业年度生产经营目标及完成情况，年度财务预决算情况，企业担保、资产转让情况，大额资金使用和大额资产处置情况，工程建设项目的招投标情况，大宗物资采购供应情况，产品销售和盈亏情况，承包租赁合同履行情况，企业内部经济责任制落实情况，重要规章制度制定情况等重大事项；（三）民主评议企业管理人员情况，企业中层管理人员、重要岗位人员的选聘和任用情况，企业业务招待费使用情况，企业的中高级管理人员工资（年薪）、奖金、兼职、补贴、住房、用车、通讯工具使用情况，以及出国出境费用支出等廉洁自律规定执行情况；（四）企业改制、重组、关闭破产时职工的裁减和安置等涉及职工切身利益的方案；（五）劳动法律、法规的执行情况，职工招聘及劳动合同的签订和履行情况，职工工资奖金分配、奖励与处罚、提薪晋级、专业技术职称评聘等标准和执行情况；（六）企业自愿或者应职工、职工代表大会要求同意公开的其他事项。
清单义务适用
-/
def check_33061315807e_31 : Rule := ⟨.duty, "国有、集体企业和国有、集体控股企业除按本条例第三十条规定实行厂务公开外，还应当公开下列事项：", ["企业对外投资和生产经营管理重大决策方案，企业中长期发展规划，企业改革、改制方案，重大技术改造方案，兼并、破产方案等重大事项和实施情况", "企业年度生产经营目标及完成情况，年度财务预决算情况，企业担保、资产转让情况，大额资金使用和大额资产处置情况，工程建设项目的招投标情况，大宗物资采购供应情况，产品销售和盈亏情况，承包租赁合同履行情况，企业内部经济责任制落实情况，重要规章制度制定情况等重大事项", "民主评议企业管理人员情况，企业中层管理人员、重要岗位人员的选聘和任用情况，企业业务招待费使用情况，企业的中高级管理人员工资（年薪）、奖金、兼职、补贴、住房、用车、通讯工具使用情况，以及出国出境费用支出等廉洁自律规定执行情况", "企业改制、重组、关闭破产时职工的裁减和安置等涉及职工切身利益的方案", "劳动法律、法规的执行情况，职工招聘及劳动合同的签订和履行情况，职工工资奖金分配、奖励与处罚、提薪晋级、专业技术职称评聘等标准和执行情况", "企业自愿或者应职工、职工代表大会要求同意公开的其他事项"]⟩
theorem rule_33061315807e_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_33061315807e_31.items[k]? = some s) (a : eligible e s) :
    review check_33061315807e_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_33061315807e_31 e k s h a
example : tests check_33061315807e_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第二十六条（节选）　对失信信息主体可以采取下列惩戒措施：（一）在实施行政许可等工作中，列为重点审查对象；（二）在行政管理中，取消已享受的绿色通道、容缺受理等便利化措施；（三）在日常监管中增加检查频次；（四）法律法规以及国家和本省有关规定确定的其他惩戒措施。
清单许可适用
-/
def check_5798ff94b3e4_26 : Rule := ⟨.option, "对失信信息主体可以采取下列惩戒措施：", ["在实施行政许可等工作中，列为重点审查对象", "在行政管理中，取消已享受的绿色通道、容缺受理等便利化措施", "在日常监管中增加检查频次", "法律法规以及国家和本省有关规定确定的其他惩戒措施"]⟩
theorem rule_5798ff94b3e4_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_5798ff94b3e4_26.items[k]? = some s) (a : eligible e s) :
    review check_5798ff94b3e4_26 e (k+1) = resolve .option (e.acted s) :=
  applicable check_5798ff94b3e4_26 e k s h a
example : tests check_5798ff94b3e4_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第二十条（节选）　县级以上人民政府出版行政主管部门在依法履行监督管理职能时，可以采取以下措施：（一）检查出版物，对违法行为予以制止或者纠正；（二）检查涉嫌违法的物品和经营场所，并要求当事人提供相关资料；（三）对涉嫌违法的出版物抽样取证；（四）对证据先行登记保存；（五）对有证据证明是违法的出版物以及与违法活动有关的物品依法查封、扣押；（六）法律法规规定的其他措施。
清单许可适用
-/
def check_4a241f85d914_20 : Rule := ⟨.option, "县级以上人民政府出版行政主管部门在依法履行监督管理职能时，可以采取以下措施：", ["检查出版物，对违法行为予以制止或者纠正", "检查涉嫌违法的物品和经营场所，并要求当事人提供相关资料", "对涉嫌违法的出版物抽样取证", "对证据先行登记保存", "对有证据证明是违法的出版物以及与违法活动有关的物品依法查封、扣押", "法律法规规定的其他措施"]⟩
theorem rule_4a241f85d914_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_4a241f85d914_20.items[k]? = some s) (a : eligible e s) :
    review check_4a241f85d914_20 e (k+1) = resolve .option (e.acted s) :=
  applicable check_4a241f85d914_20 e k s h a
example : tests check_4a241f85d914_20 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第五条（节选）　居民会议在遵守宪法、法律和法规的原则下行使下列职权：（一）监督居民委员会的工作，听取并审议居民委员会的工作报告和财务收支情况报告；（二）讨论决定本居住地区的公共事务和公益事业的发展规划；（三）讨论制定和修改居民公约；（四）选举、撤换和补选居民委员会成员；（五）变更和撤销居民委员会不适当的决定；（六）讨论决定涉及本居住地区居民利益的重大事项。
清单职权适用
-/
def check_2e3d8934cd13_5 : Rule := ⟨.power, "居民会议在遵守宪法、法律和法规的原则下行使下列职权：", ["监督居民委员会的工作，听取并审议居民委员会的工作报告和财务收支情况报告", "讨论决定本居住地区的公共事务和公益事业的发展规划", "讨论制定和修改居民公约", "选举、撤换和补选居民委员会成员", "变更和撤销居民委员会不适当的决定", "讨论决定涉及本居住地区居民利益的重大事项"]⟩
theorem rule_2e3d8934cd13_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e3d8934cd13_5.items[k]? = some s) (a : eligible e s) :
    review check_2e3d8934cd13_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_2e3d8934cd13_5 e k s h a
example : tests check_2e3d8934cd13_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十二条（节选）　招标人编制招标文件，一般应当载明以下内容：（一）招标项目的范围、性质、规模、数量、标准和主要技术要求及交货或者提供服务的时间；（二）评标方法和标准、编制投标文件的要求、投标方式和截止时间、投标有效期和开标地点；（三）合同主要条款及协议书格式；（四）要求投标人提供的投标函及附件、履约担保文件、授权委托书的格式和说明；（五）投标价格要求及计算方法；（六）需要划分标段、确定工期的招标项目的标段和工期；（七）图纸或者其他应当提供的资料；（八）其他应当说明的问题。
清单义务适用
-/
def check_d9776e78a871_12 : Rule := ⟨.duty, "招标人编制招标文件，一般应当载明以下内容：", ["招标项目的范围、性质、规模、数量、标准和主要技术要求及交货或者提供服务的时间", "评标方法和标准、编制投标文件的要求、投标方式和截止时间、投标有效期和开标地点", "合同主要条款及协议书格式", "要求投标人提供的投标函及附件、履约担保文件、授权委托书的格式和说明", "投标价格要求及计算方法", "需要划分标段、确定工期的招标项目的标段和工期", "图纸或者其他应当提供的资料", "其他应当说明的问题"]⟩
theorem rule_d9776e78a871_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_d9776e78a871_12.items[k]? = some s) (a : eligible e s) :
    review check_d9776e78a871_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d9776e78a871_12 e k s h a
example : tests check_d9776e78a871_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第八条（节选）　申请建立相对独立的平面坐标系统的单位应当向测绘行政主管部门提交以下材料：（一）建立相对独立的平面坐标系统的论证报告；（二）建立相对独立的平面坐标系统的技术方案；（三）建立相对独立的平面坐标系统与国家统一坐标系统联系的方式。
清单义务适用
-/
def check_21a7bf31c675_8 : Rule := ⟨.duty, "申请建立相对独立的平面坐标系统的单位应当向测绘行政主管部门提交以下材料：", ["建立相对独立的平面坐标系统的论证报告", "建立相对独立的平面坐标系统的技术方案", "建立相对独立的平面坐标系统与国家统一坐标系统联系的方式"]⟩
theorem rule_21a7bf31c675_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_21a7bf31c675_8.items[k]? = some s) (a : eligible e s) :
    review check_21a7bf31c675_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_21a7bf31c675_8 e k s h a
example : tests check_21a7bf31c675_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十一条（节选）　县级以上总河长湖长履行以下职责：（一）组织领导、协调、督促、考核本行政区域内河湖管理和保护工作，落实河湖管理和保护主体责任；（二）审定河湖管理和保护中的重大事项、河长制湖长制重要制度文件；（三）主持研究部署河湖管理和保护重点任务、重大专项行动，推动建立部门联动机制，协调解决河长制湖长制推进过程中涉及全局性的重大问题；（四）监督指导相关部门、下级总河长湖长、责任河长湖长依法履行职责；（五）国家和本省规定的其他职责。
清单职责适用
-/
def check_64ca5f05315d_11 : Rule := ⟨.responsibility, "县级以上总河长湖长履行以下职责：", ["组织领导、协调、督促、考核本行政区域内河湖管理和保护工作，落实河湖管理和保护主体责任", "审定河湖管理和保护中的重大事项、河长制湖长制重要制度文件", "主持研究部署河湖管理和保护重点任务、重大专项行动，推动建立部门联动机制，协调解决河长制湖长制推进过程中涉及全局性的重大问题", "监督指导相关部门、下级总河长湖长、责任河长湖长依法履行职责", "国家和本省规定的其他职责"]⟩
theorem rule_64ca5f05315d_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_64ca5f05315d_11.items[k]? = some s) (a : eligible e s) :
    review check_64ca5f05315d_11 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_64ca5f05315d_11 e k s h a
example : tests check_64ca5f05315d_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十二条（节选）　省级责任河长湖长履行以下职责：（一）审定并组织实施责任河湖一河一策、一湖一策方案；（二）组织开展责任河湖突出问题专项整治，协调解决相应河湖管理和保护中的重大问题；（三）明晰责任河湖上下游、左右岸、干支流地区管理和保护目标任务；（四）推动建立流域统筹、区域协同、部门联动的河湖联防联控机制；（五）组织对省级相关部门和下一级河长湖长履职情况进行督导；（六）国家和本省规定的其他职责。
清单职责适用
-/
def check_64ca5f05315d_12 : Rule := ⟨.responsibility, "省级责任河长湖长履行以下职责：", ["审定并组织实施责任河湖一河一策、一湖一策方案", "组织开展责任河湖突出问题专项整治，协调解决相应河湖管理和保护中的重大问题", "明晰责任河湖上下游、左右岸、干支流地区管理和保护目标任务", "推动建立流域统筹、区域协同、部门联动的河湖联防联控机制", "组织对省级相关部门和下一级河长湖长履职情况进行督导", "国家和本省规定的其他职责"]⟩
theorem rule_64ca5f05315d_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_64ca5f05315d_12.items[k]? = some s) (a : eligible e s) :
    review check_64ca5f05315d_12 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_64ca5f05315d_12 e k s h a
example : tests check_64ca5f05315d_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十八条（节选）　河长制湖长制办公室承担河长制湖长制组织实施的具体工作，协助本级总河长湖长、责任河长湖长开展工作，履行组织、协调、分办、督办责任，具体履行以下职责：（一）落实河长湖长确定的事项；（二）组织编制并督促实施一河一策、一湖一策方案；（三）组织制定相关管理制度，开展宣传、教育、培训活动，指导河湖保护公益志愿活动；（四）承担对河长制湖长制任务落实情况的检查、督促、考核和信息通报工作；（五）处理公众投诉举报；（六）国家和本省规定的其他职责。
清单职责适用
-/
def check_64ca5f05315d_18 : Rule := ⟨.responsibility, "河长制湖长制办公室承担河长制湖长制组织实施的具体工作，协助本级总河长湖长、责任河长湖长开展工作，履行组织、协调、分办、督办责任，具体履行以下职责：", ["落实河长湖长确定的事项", "组织编制并督促实施一河一策、一湖一策方案", "组织制定相关管理制度，开展宣传、教育、培训活动，指导河湖保护公益志愿活动", "承担对河长制湖长制任务落实情况的检查、督促、考核和信息通报工作", "处理公众投诉举报", "国家和本省规定的其他职责"]⟩
theorem rule_64ca5f05315d_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_64ca5f05315d_18.items[k]? = some s) (a : eligible e s) :
    review check_64ca5f05315d_18 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_64ca5f05315d_18 e k s h a
example : tests check_64ca5f05315d_18 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第二十一条（节选）　教育行政部门应当在家庭教育工作中履行以下职责：（一）推动学校、幼儿园将家庭教育指导服务纳入工作计划，开展家庭教育教研活动，定期开展家庭教育的指导服务；（二）将学校、幼儿园的家庭教育指导服务工作纳入教育督导范围，加强对教师和管理人员的培训，依法实施教育督导；（三）其他应当承担的家庭教育工作日常事务。
清单义务适用
-/
def check_640598eb8fb8_21 : Rule := ⟨.duty, "教育行政部门应当在家庭教育工作中履行以下职责：", ["推动学校、幼儿园将家庭教育指导服务纳入工作计划，开展家庭教育教研活动，定期开展家庭教育的指导服务", "将学校、幼儿园的家庭教育指导服务工作纳入教育督导范围，加强对教师和管理人员的培训，依法实施教育督导", "其他应当承担的家庭教育工作日常事务"]⟩
theorem rule_640598eb8fb8_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_640598eb8fb8_21.items[k]? = some s) (a : eligible e s) :
    review check_640598eb8fb8_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640598eb8fb8_21 e k s h a
example : tests check_640598eb8fb8_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十五条（节选）　妇女联合会应当在家庭教育工作中履行以下职责：（一）组织开展家庭教育宣传、培训；（二）通过家庭教育指导机构、学校、社区（村）家长学校、文明家庭建设等，组织开展家庭教育实践活动；（三）推进社区（村）家长学校等家庭教育指导服务站点建设，定期对其运行和发展进行指导；（四）其他应当承担的家庭教育工作日常事务。
清单义务适用
-/
def check_640598eb8fb8_35 : Rule := ⟨.duty, "妇女联合会应当在家庭教育工作中履行以下职责：", ["组织开展家庭教育宣传、培训", "通过家庭教育指导机构、学校、社区（村）家长学校、文明家庭建设等，组织开展家庭教育实践活动", "推进社区（村）家长学校等家庭教育指导服务站点建设，定期对其运行和发展进行指导", "其他应当承担的家庭教育工作日常事务"]⟩
theorem rule_640598eb8fb8_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_640598eb8fb8_35.items[k]? = some s) (a : eligible e s) :
    review check_640598eb8fb8_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640598eb8fb8_35 e k s h a
example : tests check_640598eb8fb8_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第八条（节选）　申请人申请涉及国家安全事项的建设项目许可，应当提交以下材料：（一）涉及国家安全事项的建设项目建设申请书；（二）营业执照或者组织注册登记证书等有效证件复印件；（三）建设项目投资性质、使用功能、地理位置以及周边环境说明文件；（四）建设项目规划红线范围内的1∶2000地形图或者1∶500总平面图；（五）建设项目整体规划设计方案；（六）按照国家规定应当提交的其他材料。
清单义务适用
-/
def check_74002ef5e9ea_8 : Rule := ⟨.duty, "申请人申请涉及国家安全事项的建设项目许可，应当提交以下材料：", ["涉及国家安全事项的建设项目建设申请书", "营业执照或者组织注册登记证书等有效证件复印件", "建设项目投资性质、使用功能、地理位置以及周边环境说明文件", "建设项目规划红线范围内的1∶2000地形图或者1∶500总平面图", "建设项目整体规划设计方案", "按照国家规定应当提交的其他材料"]⟩
theorem rule_74002ef5e9ea_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_74002ef5e9ea_8.items[k]? = some s) (a : eligible e s) :
    review check_74002ef5e9ea_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_74002ef5e9ea_8 e k s h a
example : tests check_74002ef5e9ea_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第二十一条（节选）　国家安全机关对涉及国家安全事项的建设项目实施监督检查，可以依法采取下列措施：（一）查阅、调取有关档案、资料、物品；（二）调查、询问有关单位和个人，要求其对相关监督检查事项作出说明；（三）进入现场进行检查。
清单许可适用
-/
def check_74002ef5e9ea_21 : Rule := ⟨.option, "国家安全机关对涉及国家安全事项的建设项目实施监督检查，可以依法采取下列措施：", ["查阅、调取有关档案、资料、物品", "调查、询问有关单位和个人，要求其对相关监督检查事项作出说明", "进入现场进行检查"]⟩
theorem rule_74002ef5e9ea_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_74002ef5e9ea_21.items[k]? = some s) (a : eligible e s) :
    review check_74002ef5e9ea_21 e (k+1) = resolve .option (e.acted s) :=
  applicable check_74002ef5e9ea_21 e k s h a
example : tests check_74002ef5e9ea_21 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十七条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共有部分及其附属设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照有关规定交纳专项维修资金；（五）遵守房屋装饰装修的规定；（六）支持和配合物业服务企业的合法经营和管理活动；（七）配合物业服务企业或者其他管理人执行政府依法实施的应急处置措施和其他管理措施；（八）按时交纳物业服务费用；（九）法律、法规规定的其他义务。
清单义务适用
-/
def check_e5747f0801cf_17 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内物业共有部分及其附属设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照有关规定交纳专项维修资金", "遵守房屋装饰装修的规定", "支持和配合物业服务企业的合法经营和管理活动", "配合物业服务企业或者其他管理人执行政府依法实施的应急处置措施和其他管理措施", "按时交纳物业服务费用", "法律、法规规定的其他义务"]⟩
theorem rule_e5747f0801cf_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_e5747f0801cf_17.items[k]? = some s) (a : eligible e s) :
    review check_e5747f0801cf_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e5747f0801cf_17 e k s h a
example : tests check_e5747f0801cf_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第二十四条（节选）　筹备组应当做好以下筹备工作：（一）确定首次业主大会会议召开的时间、地点和内容；（二）草拟管理规约、业主大会议事规则、业主委员会工作规则；（三）确认并公示业主身份、业主人数以及所拥有的专有部分面积；（四）制定业主委员会委员候选人产生办法，确定候选人名单，制定业主委员会选举办法；（五）依法确定首次业主大会会议表决规则；（六）召开首次业主大会会议的其他准备工作。
清单义务适用
-/
def check_e5747f0801cf_24 : Rule := ⟨.duty, "筹备组应当做好以下筹备工作：", ["确定首次业主大会会议召开的时间、地点和内容", "草拟管理规约、业主大会议事规则、业主委员会工作规则", "确认并公示业主身份、业主人数以及所拥有的专有部分面积", "制定业主委员会委员候选人产生办法，确定候选人名单，制定业主委员会选举办法", "依法确定首次业主大会会议表决规则", "召开首次业主大会会议的其他准备工作"]⟩
theorem rule_e5747f0801cf_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_e5747f0801cf_24.items[k]? = some s) (a : eligible e s) :
    review check_e5747f0801cf_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e5747f0801cf_24 e k s h a
example : tests check_e5747f0801cf_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第二十七条（节选）　电信业务经营者应当加强电信设施的建设与保护，履行以下义务：（一）健全电信设施日常巡查、维护、检修制度；（二）健全电信设施安全分级保护、风险评估制度，落实电信设施的安全等级定级和安全保护评估；（三）制定电信设施事故应急预案和通信保障应急预案；（四）加强对公用电话终端等电信设施的维护，保障应急通信的需要；（五）法律、法规规定的其他相关义务。
清单义务适用
-/
def check_78c568db1442_27 : Rule := ⟨.duty, "电信业务经营者应当加强电信设施的建设与保护，履行以下义务：", ["健全电信设施日常巡查、维护、检修制度", "健全电信设施安全分级保护、风险评估制度，落实电信设施的安全等级定级和安全保护评估", "制定电信设施事故应急预案和通信保障应急预案", "加强对公用电话终端等电信设施的维护，保障应急通信的需要", "法律、法规规定的其他相关义务"]⟩
theorem rule_78c568db1442_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_78c568db1442_27.items[k]? = some s) (a : eligible e s) :
    review check_78c568db1442_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_78c568db1442_27 e k s h a
example : tests check_78c568db1442_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第十三条（节选）　申请探矿权，应当向省人民政府地质矿产主管部门提交下列资料：（一）申请登记书和申请的区块范围图；（二）勘查单位的资格证书复印件；（三）勘查工作计划、勘查合同或者委托勘查的证明文件；（四）勘查实施方案及附件；（五）勘查项目资金来源证明；（六）按国家和省有关规定提交的其他资料。
清单义务适用
-/
def check_06a1ef19c08b_13 : Rule := ⟨.duty, "申请探矿权，应当向省人民政府地质矿产主管部门提交下列资料：", ["申请登记书和申请的区块范围图", "勘查单位的资格证书复印件", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查实施方案及附件", "勘查项目资金来源证明", "按国家和省有关规定提交的其他资料"]⟩
theorem rule_06a1ef19c08b_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_06a1ef19c08b_13.items[k]? = some s) (a : eligible e s) :
    review check_06a1ef19c08b_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_06a1ef19c08b_13 e k s h a
example : tests check_06a1ef19c08b_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第三十一条（节选）　采矿权申请人申请办理采矿许可证时，应当向地质矿产主管部门提交下列资料：（一）申请登记书和矿区范围图；（二）相应资质条件的证明；（三）矿产资源开发利用方案；（四）依法设立矿山企业的批准文件；（五）开采矿产资源的环境（含矿山地质环境）影响评价报告；（六）按国家和省有关规定提交的其他资料。
清单义务适用
-/
def check_06a1ef19c08b_31 : Rule := ⟨.duty, "采矿权申请人申请办理采矿许可证时，应当向地质矿产主管部门提交下列资料：", ["申请登记书和矿区范围图", "相应资质条件的证明", "矿产资源开发利用方案", "依法设立矿山企业的批准文件", "开采矿产资源的环境（含矿山地质环境）影响评价报告", "按国家和省有关规定提交的其他资料"]⟩
theorem rule_06a1ef19c08b_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_06a1ef19c08b_31.items[k]? = some s) (a : eligible e s) :
    review check_06a1ef19c08b_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_06a1ef19c08b_31 e k s h a
example : tests check_06a1ef19c08b_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第六条（节选）　承担下列职责：（一）协助本级人民政府制定、落实社会科学普及规划和计划；（二）为本级人民政府的社会科学普及工作决策提供建议；（三）完成本级人民政府委托的社会科学普及工作；（四）指导社会科学类社会组织、志愿者和社会科学普及基地开展普及工作；（五）开展社会科学普及交流工作；（六）开展公民社会科学素质状况监测评估工作；（七）社会科学普及的其他工作。
清单职责适用
-/
def check_5d4de8d3b67a_6 : Rule := ⟨.responsibility, "承担下列职责：", ["协助本级人民政府制定、落实社会科学普及规划和计划", "为本级人民政府的社会科学普及工作决策提供建议", "完成本级人民政府委托的社会科学普及工作", "指导社会科学类社会组织、志愿者和社会科学普及基地开展普及工作", "开展社会科学普及交流工作", "开展公民社会科学素质状况监测评估工作", "社会科学普及的其他工作"]⟩
theorem rule_5d4de8d3b67a_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_5d4de8d3b67a_6.items[k]? = some s) (a : eligible e s) :
    review check_5d4de8d3b67a_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_5d4de8d3b67a_6 e k s h a
example : tests check_5d4de8d3b67a_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第八条（节选）　社会科学普及应当采取下列形式：（一）举办社会科学论坛、讲座、研讨、座谈、宣讲、咨询、知识竞赛、展览、文艺演出等；（二）编写、制作、出版社会科学普及图书、音像制品和电子出版物；（三）运用报刊、广播影视和互联网等媒体传播社会科学知识；（四）依托场馆、常设展厅等公共场所建立社会科学普及教育基地；（五）其他社会科学普及形式。
清单义务适用
-/
def check_5d4de8d3b67a_8 : Rule := ⟨.duty, "社会科学普及应当采取下列形式：", ["举办社会科学论坛、讲座、研讨、座谈、宣讲、咨询、知识竞赛、展览、文艺演出等", "编写、制作、出版社会科学普及图书、音像制品和电子出版物", "运用报刊、广播影视和互联网等媒体传播社会科学知识", "依托场馆、常设展厅等公共场所建立社会科学普及教育基地", "其他社会科学普及形式"]⟩
theorem rule_5d4de8d3b67a_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_5d4de8d3b67a_8.items[k]? = some s) (a : eligible e s) :
    review check_5d4de8d3b67a_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5d4de8d3b67a_8 e k s h a
example : tests check_5d4de8d3b67a_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第十三条（节选）　日常监督可以采取下列方式：（一）法律法规执行情况评估；（二）行政执法资格确认；（三）行政执法案卷评查；（四）行政执法质效评议；（五）行政执法工作检查；（六）重大行政执法处罚决定备案；（七）监测研判和统计分析行政执法工作情况；（八）行政执法工作报告；（九）法律、法规、规章规定的其他方式。
清单许可适用
-/
def check_5b672b06cc6b_13 : Rule := ⟨.option, "日常监督可以采取下列方式：", ["法律法规执行情况评估", "行政执法资格确认", "行政执法案卷评查", "行政执法质效评议", "行政执法工作检查", "重大行政执法处罚决定备案", "监测研判和统计分析行政执法工作情况", "行政执法工作报告", "法律、法规、规章规定的其他方式"]⟩
theorem rule_5b672b06cc6b_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_5b672b06cc6b_13.items[k]? = some s) (a : eligible e s) :
    review check_5b672b06cc6b_13 e (k+1) = resolve .option (e.acted s) :=
  applicable check_5b672b06cc6b_13 e k s h a
example : tests check_5b672b06cc6b_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四十八条（节选）　审计工作报告应当包含下列事项：（一）本级上一年度预算执行和决算草案，重要政策、重大项目实施，财政资金绩效的审计情况；（二）纳入年度审计计划的政府债务、国有资产管理等重点事项的审计情况；（三）本级人民代表大会常务委员会有关决议、决定中要求开展的专项审计或者审计调查的情况；（四）审计查出的主要问题及其处理情况，以及审计查出的主要问题清单；（五）审计查出问题的主要原因分析及审计意见建议；（六）其他需要报告的重要情况。
清单义务适用
-/
def check_0da8de37db15_48 : Rule := ⟨.duty, "审计工作报告应当包含下列事项：", ["本级上一年度预算执行和决算草案，重要政策、重大项目实施，财政资金绩效的审计情况", "纳入年度审计计划的政府债务、国有资产管理等重点事项的审计情况", "本级人民代表大会常务委员会有关决议、决定中要求开展的专项审计或者审计调查的情况", "审计查出的主要问题及其处理情况，以及审计查出的主要问题清单", "审计查出问题的主要原因分析及审计意见建议", "其他需要报告的重要情况"]⟩
theorem rule_0da8de37db15_48 (e : Evidence) (k : Nat) (s : String)
    (h : check_0da8de37db15_48.items[k]? = some s) (a : eligible e s) :
    review check_0da8de37db15_48 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0da8de37db15_48 e k s h a
example : tests check_0da8de37db15_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四十九条（节选）　审计查出问题的整改情况报告应当包含下列内容：（一）本级人民代表大会常务委员会有关决议及审议意见的落实情况；（二）审计查出主要问题的整改情况，并附整改清单；（三）审计移送违纪违法事项及相关责任人的处理情况；（四）被审计单位建立健全财务管理及相关规章制度情况；（五）尚未完成整改的主要问题及其原因；（六）进一步落实整改的措施及建议；（七）其他需要报告的重要情况。
清单义务适用
-/
def check_0da8de37db15_49 : Rule := ⟨.duty, "审计查出问题的整改情况报告应当包含下列内容：", ["本级人民代表大会常务委员会有关决议及审议意见的落实情况", "审计查出主要问题的整改情况，并附整改清单", "审计移送违纪违法事项及相关责任人的处理情况", "被审计单位建立健全财务管理及相关规章制度情况", "尚未完成整改的主要问题及其原因", "进一步落实整改的措施及建议", "其他需要报告的重要情况"]⟩
theorem rule_0da8de37db15_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_0da8de37db15_49.items[k]? = some s) (a : eligible e s) :
    review check_0da8de37db15_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0da8de37db15_49 e k s h a
example : tests check_0da8de37db15_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
