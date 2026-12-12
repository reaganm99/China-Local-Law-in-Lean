import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第五条（节选）　乡镇人民代表大会依照法律规定，结合本地实际，行使下列职权：（一）在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议；（三）决定本行政区域内的经济、文化事业和公共事业的发展计划；（四）决定本行政区域内乡村产业振兴、耕地保护、粮食安全、生态环境保护、民生实事办理等方面的重大事项；（五）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议乡镇人民政府的工作报告；（九）听取和审议乡镇人民代表大会主席团的工作报告；（十）撤销乡镇人民政府的不适当的决定和命令；（十一）保障公民、法人和其他组织的合法权益；（十二）法律规定的其他职权。
清单职权适用
-/
def check_b2708d2804de_5 : Rule := ⟨.power, "乡镇人民代表大会依照法律规定，结合本地实际，行使下列职权：", ["在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议", "决定本行政区域内的经济、文化事业和公共事业的发展计划", "决定本行政区域内乡村产业振兴、耕地保护、粮食安全、生态环境保护、民生实事办理等方面的重大事项", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议乡镇人民政府的工作报告", "听取和审议乡镇人民代表大会主席团的工作报告", "撤销乡镇人民政府的不适当的决定和命令", "保障公民、法人和其他组织的合法权益", "法律规定的其他职权"]⟩
theorem rule_b2708d2804de_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_b2708d2804de_5.items[k]? = some s) (a : eligible e s) :
    review check_b2708d2804de_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_b2708d2804de_5 e k s h a
example : tests check_b2708d2804de_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十三条（节选）　在乡镇人民代表大会会议期间，主席团行使下列职权：（一）决定会议日程；（二）决定主席团执行主席的分工；（三）决定代表提出议案的截止时间；（四）提出大会选举办法草案；（五）根据预算审查委员会的审查意见，通过本级预算、决算的审查结果报告；（六）根据议案审查委员会的审查意见，通过议案处理意见的报告；（七）提出和确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人；（八）决定罢免案、质询案的审议程序和处理意见；（九）提出各项决议、决定草案；（十）组织大会依法产生的乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，代表资格审查委员会组成人员进行宪法宣誓；（十一）其他需要主席团讨论决定的事项。
清单职权适用
-/
def check_b2708d2804de_13 : Rule := ⟨.power, "在乡镇人民代表大会会议期间，主席团行使下列职权：", ["决定会议日程", "决定主席团执行主席的分工", "决定代表提出议案的截止时间", "提出大会选举办法草案", "根据预算审查委员会的审查意见，通过本级预算、决算的审查结果报告", "根据议案审查委员会的审查意见，通过议案处理意见的报告", "提出和确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人", "决定罢免案、质询案的审议程序和处理意见", "提出各项决议、决定草案", "组织大会依法产生的乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，代表资格审查委员会组成人员进行宪法宣誓", "其他需要主席团讨论决定的事项"]⟩
theorem rule_b2708d2804de_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_b2708d2804de_13.items[k]? = some s) (a : eligible e s) :
    review check_b2708d2804de_13 e (k+1) = resolve .power (e.acted s) :=
  applicable check_b2708d2804de_13 e k s h a
example : tests check_b2708d2804de_13 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第二十六条（节选）　主席团筹备本级人民代表大会会议时，根据实际情况，负责下列工作：（一）决定会议召开日期，通知本级人民代表大会代表和本级人民政府、有关组织做好参加会议的准备；（二）拟定会议议程草案，提请大会预备会议通过；（三）通过代表资格审查报告，确认新当选或者补选代表的资格或者确定代表的当选无效；（四）从代表中提出大会主席团成员建议名单，提请大会预备会议通过；（五）从代表中提出预算审查委员会和议案审查委员会成员的建议名单，提请大会预备会议通过；（六）决定会议列席人员名单；（七）通过提请大会审议的乡镇人民代表大会主席团工作报告稿；（八）会议的其他准备事项。
清单职责适用
-/
def check_b2708d2804de_26 : Rule := ⟨.responsibility, "主席团筹备本级人民代表大会会议时，根据实际情况，负责下列工作：", ["决定会议召开日期，通知本级人民代表大会代表和本级人民政府、有关组织做好参加会议的准备", "拟定会议议程草案，提请大会预备会议通过", "通过代表资格审查报告，确认新当选或者补选代表的资格或者确定代表的当选无效", "从代表中提出大会主席团成员建议名单，提请大会预备会议通过", "从代表中提出预算审查委员会和议案审查委员会成员的建议名单，提请大会预备会议通过", "决定会议列席人员名单", "通过提请大会审议的乡镇人民代表大会主席团工作报告稿", "会议的其他准备事项"]⟩
theorem rule_b2708d2804de_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_b2708d2804de_26.items[k]? = some s) (a : eligible e s) :
    review check_b2708d2804de_26 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_b2708d2804de_26 e k s h a
example : tests check_b2708d2804de_26 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第三十二条（节选）　交通建设工程监督机构具体承担下列职责：（一）对从业单位质量责任制和全员安全生产责任制、质量保证体系、事故隐患排查治理以及重大危险源辨识、评估、监控等制度的建立落实情况等进行指导和监督检查，督促相关从业单位落实质量和安全生产主体责任；（二）对从业单位安全生产管理机构或者专职安全生产管理人员的设置和履行职责情况，以及安全生产人员和特种作业人员依法应当具备的上岗资格情况等安全生产条件落实情况进行检查；（三）对建设单位对其他从业单位进行质量和安全生产管理，以及对施工单位遵守承包分包规定等情况进行检查；（四）对施工单位施工场地布置、现场安全防护、施工工艺操作、施工安全管理活动记录等方面的安全生产标准化建设推进情况进行检查；（五）对主要工程材料、构配件以及主体结构工程实体质量等情况和自检记录、安全生产情况组织检查，并根据检查情况分析质量和安全生产状况，制定并落实有针对性的监督管理措施；（六）建立健全重大事故隐患挂牌督办制度，督促从业单位及时消除重大事故隐患；（七）按照国家和省有关规定报告事故情况，依法组织或者参与由本级人民政府负责的事故调查处理，指导、协调有关应急救援工作，协助做好事故善后工作，督促落实事故处理的有关决定；（八）法律、法规规定的其他职责。
清单职责适用
-/
def check_9b3bd28c1598_32 : Rule := ⟨.responsibility, "交通建设工程监督机构具体承担下列职责：", ["对从业单位质量责任制和全员安全生产责任制、质量保证体系、事故隐患排查治理以及重大危险源辨识、评估、监控等制度的建立落实情况等进行指导和监督检查，督促相关从业单位落实质量和安全生产主体责任", "对从业单位安全生产管理机构或者专职安全生产管理人员的设置和履行职责情况，以及安全生产人员和特种作业人员依法应当具备的上岗资格情况等安全生产条件落实情况进行检查", "对建设单位对其他从业单位进行质量和安全生产管理，以及对施工单位遵守承包分包规定等情况进行检查", "对施工单位施工场地布置、现场安全防护、施工工艺操作、施工安全管理活动记录等方面的安全生产标准化建设推进情况进行检查", "对主要工程材料、构配件以及主体结构工程实体质量等情况和自检记录、安全生产情况组织检查，并根据检查情况分析质量和安全生产状况，制定并落实有针对性的监督管理措施", "建立健全重大事故隐患挂牌督办制度，督促从业单位及时消除重大事故隐患", "按照国家和省有关规定报告事故情况，依法组织或者参与由本级人民政府负责的事故调查处理，指导、协调有关应急救援工作，协助做好事故善后工作，督促落实事故处理的有关决定", "法律、法规规定的其他职责"]⟩
theorem rule_9b3bd28c1598_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_9b3bd28c1598_32.items[k]? = some s) (a : eligible e s) :
    review check_9b3bd28c1598_32 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_9b3bd28c1598_32 e k s h a
example : tests check_9b3bd28c1598_32 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十七条（节选）　当事人在调解活动中履行下列义务：（一）如实陈述纠纷事实，提供真实证明材料；（二）遵守调解秩序；（三）尊重人民调解员和对方当事人；（四）自觉履行调解协议。
清单义务适用
-/
def check_1ea037ef26d3_27 : Rule := ⟨.duty, "当事人在调解活动中履行下列义务：", ["如实陈述纠纷事实，提供真实证明材料", "遵守调解秩序", "尊重人民调解员和对方当事人", "自觉履行调解协议"]⟩
theorem rule_1ea037ef26d3_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_1ea037ef26d3_27.items[k]? = some s) (a : eligible e s) :
    review check_1ea037ef26d3_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1ea037ef26d3_27 e k s h a
example : tests check_1ea037ef26d3_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第四条（节选）　人大街道工委根据常务委员会的安排和交办，承担下列工作：（一）组织街道辖区内的市辖区、不设区的市人民代表大会代表，听取街道办事处经济和社会发展、预算编制和预算执行、生态环境保护、民生实事办理等方面的工作报告，对街道办事处和有关单位的工作开展监督；（二）组织街道辖区内的市辖区、不设区的市人民代表大会代表对法律、法规的实施情况开展执法检查；（三）对列入常务委员会会议审议的有关议题，组织开展调查研究，提出意见建议；（四）协助常务委员会建立代表履职档案，记录代表履职情况；（五）承担街道辖区内市辖区、不设区的市人民代表大会代表换届选举和届中罢免、补选代表的有关工作；（六）常务委员会交办的其他工作。
清单职责适用
-/
def check_123c48696ff8_4 : Rule := ⟨.responsibility, "人大街道工委根据常务委员会的安排和交办，承担下列工作：", ["组织街道辖区内的市辖区、不设区的市人民代表大会代表，听取街道办事处经济和社会发展、预算编制和预算执行、生态环境保护、民生实事办理等方面的工作报告，对街道办事处和有关单位的工作开展监督", "组织街道辖区内的市辖区、不设区的市人民代表大会代表对法律、法规的实施情况开展执法检查", "对列入常务委员会会议审议的有关议题，组织开展调查研究，提出意见建议", "协助常务委员会建立代表履职档案，记录代表履职情况", "承担街道辖区内市辖区、不设区的市人民代表大会代表换届选举和届中罢免、补选代表的有关工作", "常务委员会交办的其他工作"]⟩
theorem rule_123c48696ff8_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_123c48696ff8_4.items[k]? = some s) (a : eligible e s) :
    review check_123c48696ff8_4 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_123c48696ff8_4 e k s h a
example : tests check_123c48696ff8_4 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第四十四条（节选）　开标记录应当包括以下内容：（一）招标项目名称；（二）开标时间、地点；（三）参加开标的单位和人员；（四）投标文件密封情况、电子投标文件解密情况；（五）投标人名称和投标报价；（六）投标保证金缴纳情况；（七）设有标底的招标项目的标底或者标底的计算方法；（八）设有最高投标限价的招标项目的最高投标限价或者最高投标限价的计算方法；（九）国家和省规定应当记录的其他事项。
清单义务适用
-/
def check_1f012bf1d8d5_44 : Rule := ⟨.duty, "开标记录应当包括以下内容：", ["招标项目名称", "开标时间、地点", "参加开标的单位和人员", "投标文件密封情况、电子投标文件解密情况", "投标人名称和投标报价", "投标保证金缴纳情况", "设有标底的招标项目的标底或者标底的计算方法", "设有最高投标限价的招标项目的最高投标限价或者最高投标限价的计算方法", "国家和省规定应当记录的其他事项"]⟩
theorem rule_1f012bf1d8d5_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_1f012bf1d8d5_44.items[k]? = some s) (a : eligible e s) :
    review check_1f012bf1d8d5_44 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1f012bf1d8d5_44 e k s h a
example : tests check_1f012bf1d8d5_44 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第四十五条（节选）　评标委员会中的专家应当具备以下条件：（一）从事相关领域工作满八年，同时具有高级职称或者同等专业水平；（二）熟悉招标投标相关法律、法规；（三）身体健康，能够承担评标工作；（四）法律、法规和国家规定的其他条件。
清单义务适用
-/
def check_1f012bf1d8d5_45 : Rule := ⟨.duty, "评标委员会中的专家应当具备以下条件：", ["从事相关领域工作满八年，同时具有高级职称或者同等专业水平", "熟悉招标投标相关法律、法规", "身体健康，能够承担评标工作", "法律、法规和国家规定的其他条件"]⟩
theorem rule_1f012bf1d8d5_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_1f012bf1d8d5_45.items[k]? = some s) (a : eligible e s) :
    review check_1f012bf1d8d5_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1f012bf1d8d5_45 e k s h a
example : tests check_1f012bf1d8d5_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十一条（节选）　省和设区的市无线电监测机构（以下统称无线电监测机构）作为无线电管理技术机构，承担下列职责：（一）监测无线电信号；（二）查找无线电干扰源和未经许可设置、使用的无线电台（站）；（三）测定无线电设备的主要技术指标；（四）检测非无线电设备的无线电波辐射；（五）其他有关无线电监测、检测事项。
清单职责适用
-/
def check_e2af60b177f9_21 : Rule := ⟨.responsibility, "省和设区的市无线电监测机构（以下统称无线电监测机构）作为无线电管理技术机构，承担下列职责：", ["监测无线电信号", "查找无线电干扰源和未经许可设置、使用的无线电台（站）", "测定无线电设备的主要技术指标", "检测非无线电设备的无线电波辐射", "其他有关无线电监测、检测事项"]⟩
theorem rule_e2af60b177f9_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_e2af60b177f9_21.items[k]? = some s) (a : eligible e s) :
    review check_e2af60b177f9_21 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_e2af60b177f9_21 e k s h a
example : tests check_e2af60b177f9_21 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第七条（节选）　县（市、区）、乡镇换届选举领导和工作机制负责下列工作：（一）宣传有关法律、法规和政策；（二）具体部署选举工作；（三）指导、督促村民选举委员会拟订选举工作方案和具体选举办法；（四）指导、帮助村民选举委员会对候选人的资格等进行审查；（五）培训选举工作人员；（六）监督、指导选票的印制、保管工作；（七）依法受理和处理与村民委员会选举有关的投诉、举报等问题；（八）指导、督促村民委员会及时完成工作移交；（九）统计、汇总本行政区域村民委员会选举工作情况，建立健全工作档案；（十）依法办理选举工作中的其他事项。
清单职责适用
-/
def check_64d5cea611c1_7 : Rule := ⟨.responsibility, "县（市、区）、乡镇换届选举领导和工作机制负责下列工作：", ["宣传有关法律、法规和政策", "具体部署选举工作", "指导、督促村民选举委员会拟订选举工作方案和具体选举办法", "指导、帮助村民选举委员会对候选人的资格等进行审查", "培训选举工作人员", "监督、指导选票的印制、保管工作", "依法受理和处理与村民委员会选举有关的投诉、举报等问题", "指导、督促村民委员会及时完成工作移交", "统计、汇总本行政区域村民委员会选举工作情况，建立健全工作档案", "依法办理选举工作中的其他事项"]⟩
theorem rule_64d5cea611c1_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_64d5cea611c1_7.items[k]? = some s) (a : eligible e s) :
    review check_64d5cea611c1_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_64d5cea611c1_7 e k s h a
example : tests check_64d5cea611c1_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第十一条（节选）　村具体选举办法应当明确下列内容：（一）村民委员会成员任职条件和候选人名额；（二）候选人的产生程序、参选行为规范等；（三）投票选举具体程序，包括选民登记、选举日期、投票方式、检验选票、计票、监票、选举结果的宣布等；（四）不宜担任监票人、发票人、计票人、唱票人、公共代写人等选举工作人员的情形；（五）流动投票箱的使用条件、监督要求等；（六）村民委员会成员之间任职回避的亲属关系；（七）委托投票的要求；（八）选举工作中的其他事项。
清单义务适用
-/
def check_64d5cea611c1_11 : Rule := ⟨.duty, "村具体选举办法应当明确下列内容：", ["村民委员会成员任职条件和候选人名额", "候选人的产生程序、参选行为规范等", "投票选举具体程序，包括选民登记、选举日期、投票方式、检验选票、计票、监票、选举结果的宣布等", "不宜担任监票人、发票人、计票人、唱票人、公共代写人等选举工作人员的情形", "流动投票箱的使用条件、监督要求等", "村民委员会成员之间任职回避的亲属关系", "委托投票的要求", "选举工作中的其他事项"]⟩
theorem rule_64d5cea611c1_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_64d5cea611c1_11.items[k]? = some s) (a : eligible e s) :
    review check_64d5cea611c1_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_64d5cea611c1_11 e k s h a
example : tests check_64d5cea611c1_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十六条（节选）　档案的公布可以采用下列途径：（一）出版物刊登档案原文；（二）宣传媒体公布档案原文；（三）展览、陈列档案原件或者复制件；（四）出版发行档案史料汇编；（五）在互联网上传播档案原文。
清单许可适用
-/
def check_65364a9ef3d4_26 : Rule := ⟨.option, "档案的公布可以采用下列途径：", ["出版物刊登档案原文", "宣传媒体公布档案原文", "展览、陈列档案原件或者复制件", "出版发行档案史料汇编", "在互联网上传播档案原文"]⟩
theorem rule_65364a9ef3d4_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_65364a9ef3d4_26.items[k]? = some s) (a : eligible e s) :
    review check_65364a9ef3d4_26 e (k+1) = resolve .option (e.acted s) :=
  applicable check_65364a9ef3d4_26 e k s h a
example : tests check_65364a9ef3d4_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第四十五条（节选）　民政部门以及其他负有监督管理职责的部门对殡葬服务单位进行监督检查时，可以依法采取下列检查措施：（一）进入殡葬服务单位有关场所进行现场检查；（二）询问与被调查事件有关的单位和个人，要求其对被调查事件有关事项作出说明；（三）约谈殡葬服务单位负责人；（四）查阅、复制与被调查事件有关的文件、资料；（五）法律、法规规定的其他措施。
清单许可适用
-/
def check_13b1277af2ef_45 : Rule := ⟨.option, "民政部门以及其他负有监督管理职责的部门对殡葬服务单位进行监督检查时，可以依法采取下列检查措施：", ["进入殡葬服务单位有关场所进行现场检查", "询问与被调查事件有关的单位和个人，要求其对被调查事件有关事项作出说明", "约谈殡葬服务单位负责人", "查阅、复制与被调查事件有关的文件、资料", "法律、法规规定的其他措施"]⟩
theorem rule_13b1277af2ef_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_13b1277af2ef_45.items[k]? = some s) (a : eligible e s) :
    review check_13b1277af2ef_45 e (k+1) = resolve .option (e.acted s) :=
  applicable check_13b1277af2ef_45 e k s h a
example : tests check_13b1277af2ef_45 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第二十条（节选）　个人应当履行下列消防安全义务：（一）遵守消防法律、法规、规章规定；（二）安全用火、用电、用油、用气；（三）学习消防安全知识，掌握相应的火灾预防、报警、灭火和逃生自救方法；（四）按照规定接受消防安全教育，参加消防演练。
清单义务适用
-/
def check_01a9c73ee46d_20 : Rule := ⟨.duty, "个人应当履行下列消防安全义务：", ["遵守消防法律、法规、规章规定", "安全用火、用电、用油、用气", "学习消防安全知识，掌握相应的火灾预防、报警、灭火和逃生自救方法", "按照规定接受消防安全教育，参加消防演练"]⟩
theorem rule_01a9c73ee46d_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_01a9c73ee46d_20.items[k]? = some s) (a : eligible e s) :
    review check_01a9c73ee46d_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_01a9c73ee46d_20 e k s h a
example : tests check_01a9c73ee46d_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第二十条（节选）　管道燃气特许经营协议应当包括以下内容：（一）特许经营的内容、区域、范围以及期限；（二）所提供产品或者服务的数量、质量和标准；（三）价格和收费标准的确定方法以及调整程序；（四）燃气设施权属，以及相应的维护和更新改造；（五）燃气设施的建设计划；（六）安全管理；（七）履约担保；（八）特许经营权的终止和变更；（九）应急保供预案和临时接管方案；（十）违约责任以及争议解决方式；（十一）法律、法规规定以及双方认为应当约定的其他事项。
清单义务适用
-/
def check_bd58f25bb91e_20 : Rule := ⟨.duty, "管道燃气特许经营协议应当包括以下内容：", ["特许经营的内容、区域、范围以及期限", "所提供产品或者服务的数量、质量和标准", "价格和收费标准的确定方法以及调整程序", "燃气设施权属，以及相应的维护和更新改造", "燃气设施的建设计划", "安全管理", "履约担保", "特许经营权的终止和变更", "应急保供预案和临时接管方案", "违约责任以及争议解决方式", "法律、法规规定以及双方认为应当约定的其他事项"]⟩
theorem rule_bd58f25bb91e_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_bd58f25bb91e_20.items[k]? = some s) (a : eligible e s) :
    review check_bd58f25bb91e_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bd58f25bb91e_20 e k s h a
example : tests check_bd58f25bb91e_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十四条（节选）　划定吸烟区或者设置吸烟室应当遵守下列规定：（一）符合消防安全要求；（二）与非吸烟区有效分隔；（三）远离人员密集区域和主要通道；（四）设置独立有效的通风换气装置；（五）设置醒目的标志；（六）配置烟灰缸（盒）；（七）设置吸烟有害健康等控制吸烟的宣传警语。
清单义务适用
-/
def check_2229c3ad0e74_34 : Rule := ⟨.duty, "划定吸烟区或者设置吸烟室应当遵守下列规定：", ["符合消防安全要求", "与非吸烟区有效分隔", "远离人员密集区域和主要通道", "设置独立有效的通风换气装置", "设置醒目的标志", "配置烟灰缸（盒）", "设置吸烟有害健康等控制吸烟的宣传警语"]⟩
theorem rule_2229c3ad0e74_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_2229c3ad0e74_34.items[k]? = some s) (a : eligible e s) :
    review check_2229c3ad0e74_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2229c3ad0e74_34 e k s h a
example : tests check_2229c3ad0e74_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第三十条（节选）　负有生态环境保护监督管理职责的部门应当依法公开下列生态环境信息：（一）生态环境质量、生态环境监测等情况；（二）生态环境行政许可、行政处罚等行政执法情况；（三）突发生态环境事件；（四）其他依法应当公开的信息。
清单义务适用
-/
def check_494db03361b4_30 : Rule := ⟨.duty, "负有生态环境保护监督管理职责的部门应当依法公开下列生态环境信息：", ["生态环境质量、生态环境监测等情况", "生态环境行政许可、行政处罚等行政执法情况", "突发生态环境事件", "其他依法应当公开的信息"]⟩
theorem rule_494db03361b4_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_494db03361b4_30.items[k]? = some s) (a : eligible e s) :
    review check_494db03361b4_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_494db03361b4_30 e k s h a
example : tests check_494db03361b4_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第六十条（节选）　在城市市区噪声敏感建筑物集中区域内，禁止从事下列工业生产活动：（一）机械切割钢材、铝合金等金属材料；（二）机械加工石材、木材等非金属材料；（三）其他严重干扰居民正常休息的工业生产活动。
清单禁止适用
-/
def check_494db03361b4_60 : Rule := ⟨.prohibition, "在城市市区噪声敏感建筑物集中区域内，禁止从事下列工业生产活动：", ["机械切割钢材、铝合金等金属材料", "机械加工石材、木材等非金属材料", "其他严重干扰居民正常休息的工业生产活动"]⟩
theorem rule_494db03361b4_60 (e : Evidence) (k : Nat) (s : String)
    (h : check_494db03361b4_60.items[k]? = some s) (a : eligible e s) :
    review check_494db03361b4_60 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_494db03361b4_60 e k s h a
example : tests check_494db03361b4_60 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第二十二条（节选）　电力企业应当履行下列安全生产管理的具体职责：（一）制定并落实本单位电力安全生产管理制度和规程，开展电力安全生产标准化建设；（二）建立健全电力安全生产保证体系和监督体系，落实安全生产责任；（三）按照法律、法规设置安全生产管理机构、配备专职安全管理人员，加强从业人员安全培训；（四）建立健全电力安全生产隐患排查治理制度、风险预控体系和电力应急管理体系，开展隐患排查及风险辨识、评估和监控工作；（五）按照规定报告电力事故和电力安全事件信息，及时开展应急处置和相关处理工作；（六）法律、法规、规章规定的其他安全生产管理职责。
清单义务适用
-/
def check_f19cabe5c762_22 : Rule := ⟨.duty, "电力企业应当履行下列安全生产管理的具体职责：", ["制定并落实本单位电力安全生产管理制度和规程，开展电力安全生产标准化建设", "建立健全电力安全生产保证体系和监督体系，落实安全生产责任", "按照法律、法规设置安全生产管理机构、配备专职安全管理人员，加强从业人员安全培训", "建立健全电力安全生产隐患排查治理制度、风险预控体系和电力应急管理体系，开展隐患排查及风险辨识、评估和监控工作", "按照规定报告电力事故和电力安全事件信息，及时开展应急处置和相关处理工作", "法律、法规、规章规定的其他安全生产管理职责"]⟩
theorem rule_f19cabe5c762_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_f19cabe5c762_22.items[k]? = some s) (a : eligible e s) :
    review check_f19cabe5c762_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f19cabe5c762_22 e k s h a
example : tests check_f19cabe5c762_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第十五条（节选）　社会保险行政部门履行下列监督职责：（一）监督相关组织和个人贯彻执行社会保险基金法律、法规、规章和政策制度情况，对社会保险基金的收支、管理和投资运营情况进行检查，依法纠正存在问题；（二）依法受理社会保险基金违法违规行为举报，组织核查监督过程中发现的问题线索，查处社会保险基金违法违规问题；（三）组织相关部门和机构开展社会保险基金安全评估，督促相关部门和机构及时消除社会保险基金安全隐患。
清单职责适用
-/
def check_c4ffbea6240c_15 : Rule := ⟨.responsibility, "社会保险行政部门履行下列监督职责：", ["监督相关组织和个人贯彻执行社会保险基金法律、法规、规章和政策制度情况，对社会保险基金的收支、管理和投资运营情况进行检查，依法纠正存在问题", "依法受理社会保险基金违法违规行为举报，组织核查监督过程中发现的问题线索，查处社会保险基金违法违规问题", "组织相关部门和机构开展社会保险基金安全评估，督促相关部门和机构及时消除社会保险基金安全隐患"]⟩
theorem rule_c4ffbea6240c_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_c4ffbea6240c_15.items[k]? = some s) (a : eligible e s) :
    review check_c4ffbea6240c_15 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_c4ffbea6240c_15 e k s h a
example : tests check_c4ffbea6240c_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第十六条（节选）　财政部门履行下列监督职责：（一）监督社会保险基金纳入财政专户、实行收支两条线管理的情况，对社会保险基金收支、管理和投资运营情况实施监督；（二）审核社会保险基金预算和决算，监督预算执行；（三）制定和完善社会保险基金财务制度，规范财务管理行为，对相关组织和个人贯彻执行社会保险基金财务、会计制度情况进行检查。
清单职责适用
-/
def check_c4ffbea6240c_16 : Rule := ⟨.responsibility, "财政部门履行下列监督职责：", ["监督社会保险基金纳入财政专户、实行收支两条线管理的情况，对社会保险基金收支、管理和投资运营情况实施监督", "审核社会保险基金预算和决算，监督预算执行", "制定和完善社会保险基金财务制度，规范财务管理行为，对相关组织和个人贯彻执行社会保险基金财务、会计制度情况进行检查"]⟩
theorem rule_c4ffbea6240c_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_c4ffbea6240c_16.items[k]? = some s) (a : eligible e s) :
    review check_c4ffbea6240c_16 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_c4ffbea6240c_16 e k s h a
example : tests check_c4ffbea6240c_16 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第四十五条（节选）　县级以上地方人民政府农业、林业主管部门应当采取下列措施服务种业发展：（一）加强种子生产和经营信息调度，及时发布种子需求预测信息；（二）根据本行政区域农业生产发展需要，进行品种田间展示、示范、综合性测试，适时发布展示、示范、测试结果；（三）为种子生产经营者、使用者提供技术咨询等服务；（四）加强种子法律、法规等知识的培训、宣传和普及工作。
清单义务适用
-/
def check_29db3561825c_45 : Rule := ⟨.duty, "县级以上地方人民政府农业、林业主管部门应当采取下列措施服务种业发展：", ["加强种子生产和经营信息调度，及时发布种子需求预测信息", "根据本行政区域农业生产发展需要，进行品种田间展示、示范、综合性测试，适时发布展示、示范、测试结果", "为种子生产经营者、使用者提供技术咨询等服务", "加强种子法律、法规等知识的培训、宣传和普及工作"]⟩
theorem rule_29db3561825c_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_29db3561825c_45.items[k]? = some s) (a : eligible e s) :
    review check_29db3561825c_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_29db3561825c_45 e k s h a
example : tests check_29db3561825c_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第二十四条（节选）　县级以上地方红十字会依法开展公开募捐活动，可以采取下列方式：（一）组织义演、义赛、义卖、义展、义拍等；（二）在公共场所设置红十字募捐箱；（三）设立募捐接受站点；（四）通过广播、电视、报刊、互联网等媒体发布募捐信息；（五）其他公开募捐方式。
清单许可适用
-/
def check_b65dfe32da79_24 : Rule := ⟨.option, "县级以上地方红十字会依法开展公开募捐活动，可以采取下列方式：", ["组织义演、义赛、义卖、义展、义拍等", "在公共场所设置红十字募捐箱", "设立募捐接受站点", "通过广播、电视、报刊、互联网等媒体发布募捐信息", "其他公开募捐方式"]⟩
theorem rule_b65dfe32da79_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_b65dfe32da79_24.items[k]? = some s) (a : eligible e s) :
    review check_b65dfe32da79_24 e (k+1) = resolve .option (e.acted s) :=
  applicable check_b65dfe32da79_24 e k s h a
example : tests check_b65dfe32da79_24 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十二条（节选）　行政指导可以采取下列方式：（一）制定和发布指导、引导性的意见；（二）提供技术指导和帮助；（三）发布信息；（四）示范、辅导、提醒；（五）建议、劝告、说服；（六）其他指导方式。
清单许可适用
-/
def check_9058c6e11002_112 : Rule := ⟨.option, "行政指导可以采取下列方式：", ["制定和发布指导、引导性的意见", "提供技术指导和帮助", "发布信息", "示范、辅导、提醒", "建议、劝告、说服", "其他指导方式"]⟩
theorem rule_9058c6e11002_112 (e : Evidence) (k : Nat) (s : String)
    (h : check_9058c6e11002_112.items[k]? = some s) (a : eligible e s) :
    review check_9058c6e11002_112 e (k+1) = resolve .option (e.acted s) :=
  applicable check_9058c6e11002_112 e k s h a
example : tests check_9058c6e11002_112 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百五十六条（节选）　征求意见应当公布下列相关信息：（一）相关事项或者活动的背景资料；（二）征求意见的起止时间；（三）提交意见和建议的方式；（四）联系部门和联系方式。
清单义务适用
-/
def check_9058c6e11002_156 : Rule := ⟨.duty, "征求意见应当公布下列相关信息：", ["相关事项或者活动的背景资料", "征求意见的起止时间", "提交意见和建议的方式", "联系部门和联系方式"]⟩
theorem rule_9058c6e11002_156 (e : Evidence) (k : Nat) (s : String)
    (h : check_9058c6e11002_156.items[k]? = some s) (a : eligible e s) :
    review check_9058c6e11002_156 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9058c6e11002_156 e k s h a
example : tests check_9058c6e11002_156 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三十一条（节选）　非物质文化遗产代表性项目的代表性传承人履行下列义务：（一）妥善保存、保护所掌握的知识、技艺及有关原始资料、实物、建（构）筑物、场所等；（二）采取师承或者其他方式培养后继人才；（三）积极参与非物质文化遗产公益性宣传、展示、表演、交流、传播等活动；（四）配合文化主管部门和其他有关部门进行非物质文化遗产调查；（五）其他与非物质文化遗产保护相关的义务。
清单义务适用
-/
def check_3790a84de09f_31 : Rule := ⟨.duty, "非物质文化遗产代表性项目的代表性传承人履行下列义务：", ["妥善保存、保护所掌握的知识、技艺及有关原始资料、实物、建（构）筑物、场所等", "采取师承或者其他方式培养后继人才", "积极参与非物质文化遗产公益性宣传、展示、表演、交流、传播等活动", "配合文化主管部门和其他有关部门进行非物质文化遗产调查", "其他与非物质文化遗产保护相关的义务"]⟩
theorem rule_3790a84de09f_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_3790a84de09f_31.items[k]? = some s) (a : eligible e s) :
    review check_3790a84de09f_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3790a84de09f_31 e k s h a
example : tests check_3790a84de09f_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第二十二条（节选）　当事人可以依法选择下列矛盾纠纷化解方式：（一）和解；（二）调解；（三）行政裁决；（四）行政复议；（五）仲裁；（六）公证；（七）诉讼；（八）法律、法规规定的其他方式。
清单许可适用
-/
def check_bfddedf5b047_22 : Rule := ⟨.option, "当事人可以依法选择下列矛盾纠纷化解方式：", ["和解", "调解", "行政裁决", "行政复议", "仲裁", "公证", "诉讼", "法律、法规规定的其他方式"]⟩
theorem rule_bfddedf5b047_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_bfddedf5b047_22.items[k]? = some s) (a : eligible e s) :
    review check_bfddedf5b047_22 e (k+1) = resolve .option (e.acted s) :=
  applicable check_bfddedf5b047_22 e k s h a
example : tests check_bfddedf5b047_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
