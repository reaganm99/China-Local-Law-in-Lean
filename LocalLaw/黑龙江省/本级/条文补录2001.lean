import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第四条（节选）　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作，承担下列职责：（一）组织、协调、指导、督促相关部门做好中医药传承、创新、发展工作；（二）中医药行业准入、监督、执法、信息统计等管理工作；（三）促进中医药产业化发展，组织开展中药资源普查、保护、开发与合理利用；（四）组织开展中医药科学研究、人才培养；（五）组织开展中医药文化建设；（六）开展中医药其他方面的工作。
清单职责适用
-/
def check_ff926fcc50f5_4 : Rule := ⟨.responsibility, "县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作，承担下列职责：", ["组织、协调、指导、督促相关部门做好中医药传承、创新、发展工作", "中医药行业准入、监督、执法、信息统计等管理工作", "促进中医药产业化发展，组织开展中药资源普查、保护、开发与合理利用", "组织开展中医药科学研究、人才培养", "组织开展中医药文化建设", "开展中医药其他方面的工作"]⟩
theorem rule_ff926fcc50f5_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_ff926fcc50f5_4.items[k]? = some s) (a : eligible e s) :
    review check_ff926fcc50f5_4 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_ff926fcc50f5_4 e k s h a
example : tests check_ff926fcc50f5_4 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第七条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议的遵守和执行；（二）在职权范围内通过和发布决议；（三）决定本行政区域内的经济、文化事业和公共事业的建设计划；（四）决定本行政区域内的民政工作的实施计划；（五）讨论和决定民主法治建设的重大措施以及区域发展总体规划、城镇建设、重大民生工程、重大建设项目等有关重大事项；（六）选举本级人民代表大会主席团，主席、副主席，乡长、副乡长，镇长、副镇长；（七）表决通过代表资格审查委员会；（八）听取和审查本级人民代表大会主席团在闭会期间的工作报告；（九）听取和审查乡镇人民政府的工作报告；（十）审查和批准本行政区域内的财政预算和预算执行情况的报告、预算调整方案、决算；（十一）监督本级预算、决算；（十二）撤销乡镇人民政府的不适当的决定和命令；（十三）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十四）保护各种经济组织的合法权益；（十五）保障少数民族的权利；（十六）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_a5e50f10c443_7 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议的遵守和执行", "在职权范围内通过和发布决议", "决定本行政区域内的经济、文化事业和公共事业的建设计划", "决定本行政区域内的民政工作的实施计划", "讨论和决定民主法治建设的重大措施以及区域发展总体规划、城镇建设、重大民生工程、重大建设项目等有关重大事项", "选举本级人民代表大会主席团，主席、副主席，乡长、副乡长，镇长、副镇长", "表决通过代表资格审查委员会", "听取和审查本级人民代表大会主席团在闭会期间的工作报告", "听取和审查乡镇人民政府的工作报告", "审查和批准本行政区域内的财政预算和预算执行情况的报告、预算调整方案、决算", "监督本级预算、决算", "撤销乡镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "保障少数民族的权利", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_a5e50f10c443_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_a5e50f10c443_7.items[k]? = some s) (a : eligible e s) :
    review check_a5e50f10c443_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_a5e50f10c443_7 e k s h a
example : tests check_a5e50f10c443_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十五条（节选）　集体企业职工代表大会行使下列职权：（一）制定、修改企业章程和其他重要规章制度；（二）选举、罢免、聘用、解聘企业经营管理人员；（三）审议企业法定代表人或者经营管理人员提出的各项议案，决定企业经营管理的重大问题；（四）审议通过集体合同草案、工资集体协议草案、专项集体合同草案，改组、改制、裁员、破产方案以及劳动安全卫生和女职工特殊保护措施；（五）审议决定企业工资分配和调整方案、奖金和分红方案等有关职工生活福利的重大事项；（六）监督职工社会保险费用的缴纳、工会经费的拨缴、实行公开管理、集体合同和劳动合同的履行以及劳动安全卫生法律法规执行情况；（七）选举、罢免职工协商代表，听取其工作汇报，并对其履行职责的情况进行监督；（八）推荐劳动模范和先进工作者。
清单职权适用
-/
def check_6093593b1cdf_25 : Rule := ⟨.power, "集体企业职工代表大会行使下列职权：", ["制定、修改企业章程和其他重要规章制度", "选举、罢免、聘用、解聘企业经营管理人员", "审议企业法定代表人或者经营管理人员提出的各项议案，决定企业经营管理的重大问题", "审议通过集体合同草案、工资集体协议草案、专项集体合同草案，改组、改制、裁员、破产方案以及劳动安全卫生和女职工特殊保护措施", "审议决定企业工资分配和调整方案、奖金和分红方案等有关职工生活福利的重大事项", "监督职工社会保险费用的缴纳、工会经费的拨缴、实行公开管理、集体合同和劳动合同的履行以及劳动安全卫生法律法规执行情况", "选举、罢免职工协商代表，听取其工作汇报，并对其履行职责的情况进行监督", "推荐劳动模范和先进工作者"]⟩
theorem rule_6093593b1cdf_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_6093593b1cdf_25.items[k]? = some s) (a : eligible e s) :
    review check_6093593b1cdf_25 e (k+1) = resolve .power (e.acted s) :=
  applicable check_6093593b1cdf_25 e k s h a
example : tests check_6093593b1cdf_25 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十七条（节选）　事业单位职工代表大会行使下列职权：（一）听取和审议单位的工作报告，对本单位的发展规划、重大改革方案、财务会计、公开管理和社会保险费的缴纳等情况，提出意见和建议；（二）审议通过劳动用工、职工聘任、职工奖惩和分配办法，公开管理措施及其他与职工权益有关的重要规章制度；（三）审议决定有关职工生活福利的事项；（四）评议、监督单位领导人员，并提出奖惩和任免建议；（五）推荐劳动模范和先进工作者候选人。
清单职权适用
-/
def check_6093593b1cdf_27 : Rule := ⟨.power, "事业单位职工代表大会行使下列职权：", ["听取和审议单位的工作报告，对本单位的发展规划、重大改革方案、财务会计、公开管理和社会保险费的缴纳等情况，提出意见和建议", "审议通过劳动用工、职工聘任、职工奖惩和分配办法，公开管理措施及其他与职工权益有关的重要规章制度", "审议决定有关职工生活福利的事项", "评议、监督单位领导人员，并提出奖惩和任免建议", "推荐劳动模范和先进工作者候选人"]⟩
theorem rule_6093593b1cdf_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_6093593b1cdf_27.items[k]? = some s) (a : eligible e s) :
    review check_6093593b1cdf_27 e (k+1) = resolve .power (e.acted s) :=
  applicable check_6093593b1cdf_27 e k s h a
example : tests check_6093593b1cdf_27 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第七条（节选）　从事体育经营活动应当具备以下条件：（一）有符合安全、消防、环保、卫生标准和与经营活动相适应的场所设施；（二）有符合国家体育主管部门颁布标准的器材设备；（三）有经过专业培训并取得体育行业特有工种职业资格证书的社会体育指导员和场地工；（四）符合有关法律、法规规定的其他条件。
清单义务适用
-/
def check_cb96892ab8e8_7 : Rule := ⟨.duty, "从事体育经营活动应当具备以下条件：", ["有符合安全、消防、环保、卫生标准和与经营活动相适应的场所设施", "有符合国家体育主管部门颁布标准的器材设备", "有经过专业培训并取得体育行业特有工种职业资格证书的社会体育指导员和场地工", "符合有关法律、法规规定的其他条件"]⟩
theorem rule_cb96892ab8e8_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb96892ab8e8_7.items[k]? = some s) (a : eligible e s) :
    review check_cb96892ab8e8_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cb96892ab8e8_7 e k s h a
example : tests check_cb96892ab8e8_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第九条（节选）　申办体育经营活动应当提交以下基本材料：（一）申请报告书；（二）有关专业人员的合法证件；（三）合作单位的协议、合同等副本；（四）器材等必要条件的说明材料。
清单义务适用
-/
def check_cb96892ab8e8_9 : Rule := ⟨.duty, "申办体育经营活动应当提交以下基本材料：", ["申请报告书", "有关专业人员的合法证件", "合作单位的协议、合同等副本", "器材等必要条件的说明材料"]⟩
theorem rule_cb96892ab8e8_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb96892ab8e8_9.items[k]? = some s) (a : eligible e s) :
    review check_cb96892ab8e8_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cb96892ab8e8_9 e k s h a
example : tests check_cb96892ab8e8_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第二十九条（节选）　各级农业行政主管部门在农村可再生能源开发利用中，应当做好下列工作：（一）贯彻执行有关农村可再生能源开发利用的法律、法规、规章和政策；（二）开展农村可再生能源资源调查，编制农村可再生能源开发利用规划和计划，并组织实施；（三）组织开展农村可再生能源项目试验、示范和技术改造工作，负责农村可再生能源重点建设项目的组织实施工作；（四）组织开展农村可再生能源科技开发、技术推广、宣传教育、培训、科学技术普及、职业技能鉴定、服务体系建设，以及国内外技术合作与交流；（五）会同有关部门执行农村可再生能源技术和产品标准，协同质量技术监督、工商行政管理、建设、安全生产监督管理等部门进行质量监督、市场规范和安全监管；（六）负责农村可再生能源开发利用情况和农村相关节能减排工作的综合统计工作；（七）法律、法规、规章规定的其他事项。
清单义务适用
-/
def check_fbffbd5cd8bd_29 : Rule := ⟨.duty, "各级农业行政主管部门在农村可再生能源开发利用中，应当做好下列工作：", ["贯彻执行有关农村可再生能源开发利用的法律、法规、规章和政策", "开展农村可再生能源资源调查，编制农村可再生能源开发利用规划和计划，并组织实施", "组织开展农村可再生能源项目试验、示范和技术改造工作，负责农村可再生能源重点建设项目的组织实施工作", "组织开展农村可再生能源科技开发、技术推广、宣传教育、培训、科学技术普及、职业技能鉴定、服务体系建设，以及国内外技术合作与交流", "会同有关部门执行农村可再生能源技术和产品标准，协同质量技术监督、工商行政管理、建设、安全生产监督管理等部门进行质量监督、市场规范和安全监管", "负责农村可再生能源开发利用情况和农村相关节能减排工作的综合统计工作", "法律、法规、规章规定的其他事项"]⟩
theorem rule_fbffbd5cd8bd_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_fbffbd5cd8bd_29.items[k]? = some s) (a : eligible e s) :
    review check_fbffbd5cd8bd_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fbffbd5cd8bd_29 e k s h a
example : tests check_fbffbd5cd8bd_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十一条（节选）　价格主管部门对有不正当价格行为和牟取暴利的经营者进行检查，行使下列职权：（一）按照规定程序对被检查的经营者、利害关系人、证明人进行调查、询问，并要求其提供证明材料或者有关资料；（二）查询、复制与价格违法行为有关的账簿、单据、凭证、文件及其他资料，核对与价格违法行为有关的银行资料；（三）检查与价格违法行为有关的财物，必要时可以责令当事人暂停相关营业；（四）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁；（五）对被申诉、举报的经营者提供不出进货成本和定价依据的，可根据同一商品和服务的市场平均价格认定。
清单职权适用
-/
def check_5381e953ac77_11 : Rule := ⟨.power, "价格主管部门对有不正当价格行为和牟取暴利的经营者进行检查，行使下列职权：", ["按照规定程序对被检查的经营者、利害关系人、证明人进行调查、询问，并要求其提供证明材料或者有关资料", "查询、复制与价格违法行为有关的账簿、单据、凭证、文件及其他资料，核对与价格违法行为有关的银行资料", "检查与价格违法行为有关的财物，必要时可以责令当事人暂停相关营业", "在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁", "对被申诉、举报的经营者提供不出进货成本和定价依据的，可根据同一商品和服务的市场平均价格认定"]⟩
theorem rule_5381e953ac77_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_5381e953ac77_11.items[k]? = some s) (a : eligible e s) :
    review check_5381e953ac77_11 e (k+1) = resolve .power (e.acted s) :=
  applicable check_5381e953ac77_11 e k s h a
example : tests check_5381e953ac77_11 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第五十四条（节选）　对严重失信行为，县级以上人民政府医疗保障行政部门可以采取下列惩戒措施：（一）按照规定公开失信信息，公示期三年；（二）未被解除服务协议的，将失信定点医药机构列为重点监控和监督检查对象，增加检查频率；（三）向行业主管部门及其他相关部门通报定点医药机构的失信行为；（四）法律、行政法规、省级地方性法规和国家规定的其他惩戒措施。
清单许可适用
-/
def check_afcbd31cdcbd_54 : Rule := ⟨.option, "对严重失信行为，县级以上人民政府医疗保障行政部门可以采取下列惩戒措施：", ["按照规定公开失信信息，公示期三年", "未被解除服务协议的，将失信定点医药机构列为重点监控和监督检查对象，增加检查频率", "向行业主管部门及其他相关部门通报定点医药机构的失信行为", "法律、行政法规、省级地方性法规和国家规定的其他惩戒措施"]⟩
theorem rule_afcbd31cdcbd_54 (e : Evidence) (k : Nat) (s : String)
    (h : check_afcbd31cdcbd_54.items[k]? = some s) (a : eligible e s) :
    review check_afcbd31cdcbd_54 e (k+1) = resolve .option (e.acted s) :=
  applicable check_afcbd31cdcbd_54 e k s h a
example : tests check_afcbd31cdcbd_54 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第三十三条（节选）　在历史建筑中可以开展下列保护性利用活动：（一）设立博物馆、陈列馆、纪念馆；（二）传统文化研究；（三）民间艺术表演活动；（四）开设传统作坊、传统商铺、民俗客栈；（五）制作、展示、经营民间工艺品；（六）其他保护性利用活动。
清单许可适用
-/
def check_6a7768162515_33 : Rule := ⟨.option, "在历史建筑中可以开展下列保护性利用活动：", ["设立博物馆、陈列馆、纪念馆", "传统文化研究", "民间艺术表演活动", "开设传统作坊、传统商铺、民俗客栈", "制作、展示、经营民间工艺品", "其他保护性利用活动"]⟩
theorem rule_6a7768162515_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a7768162515_33.items[k]? = some s) (a : eligible e s) :
    review check_6a7768162515_33 e (k+1) = resolve .option (e.acted s) :=
  applicable check_6a7768162515_33 e k s h a
example : tests check_6a7768162515_33 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第九条（节选）　议案或者报告应当包括以下主要内容：（一）该重大事项的基本情况，需要解决的主要问题和解决方案；（二）与该重大事项有关的法律、法规、政策依据；（三）必要性、可行性说明；（四）其他应当提供的情况。
清单义务适用
-/
def check_bfd7338bf585_9 : Rule := ⟨.duty, "议案或者报告应当包括以下主要内容：", ["该重大事项的基本情况，需要解决的主要问题和解决方案", "与该重大事项有关的法律、法规、政策依据", "必要性、可行性说明", "其他应当提供的情况"]⟩
theorem rule_bfd7338bf585_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_bfd7338bf585_9.items[k]? = some s) (a : eligible e s) :
    review check_bfd7338bf585_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bfd7338bf585_9 e k s h a
example : tests check_bfd7338bf585_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第四十七条（节选）　县级以上人民政府住房和城乡建设行政主管部门的监督检查人员开展监督检查时，可以采取下列措施：（一）进入施工现场和工作场所检查；（二）查阅、复制有关资料，向有关单位和个人询问、了解情况；（三）记录建筑市场监督检查有关情况；（四）法律、法规规定的其他措施。
清单许可适用
-/
def check_ad3088d52116_47 : Rule := ⟨.option, "县级以上人民政府住房和城乡建设行政主管部门的监督检查人员开展监督检查时，可以采取下列措施：", ["进入施工现场和工作场所检查", "查阅、复制有关资料，向有关单位和个人询问、了解情况", "记录建筑市场监督检查有关情况", "法律、法规规定的其他措施"]⟩
theorem rule_ad3088d52116_47 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad3088d52116_47.items[k]? = some s) (a : eligible e s) :
    review check_ad3088d52116_47 e (k+1) = resolve .option (e.acted s) :=
  applicable check_ad3088d52116_47 e k s h a
example : tests check_ad3088d52116_47 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第二十四条（节选）　在勘察、设计前，建设单位应当向勘察、设计单位提供下列文件并对文件的真实性负责：（一）建设项目勘察、设计发包书；（二）依法批准的建设规划；（三）建设项目环境影响评价文件；（四）建设项目勘察、设计所需的其他基础资料和文件。
清单义务适用
-/
def check_c2c080fa5a85_24 : Rule := ⟨.duty, "在勘察、设计前，建设单位应当向勘察、设计单位提供下列文件并对文件的真实性负责：", ["建设项目勘察、设计发包书", "依法批准的建设规划", "建设项目环境影响评价文件", "建设项目勘察、设计所需的其他基础资料和文件"]⟩
theorem rule_c2c080fa5a85_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_c2c080fa5a85_24.items[k]? = some s) (a : eligible e s) :
    review check_c2c080fa5a85_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c2c080fa5a85_24 e k s h a
example : tests check_c2c080fa5a85_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第四条（节选）　县级以上人民政府设立未成年人保护委员会，并行使下列职权：（一）组织宣传维护未成年人合法权益的法律、法规和政策，并对贯彻落实情况进行监督检查；（二）讨论、决定未成年人保护工作中的重大事项，指导、协调和监督各有关部门和单位的未成年人保护工作；（三）确定各成员单位在未成年人保护工作中的具体职责，对其职责落实情况进行定期考评，并通报考评情况；（四）接受对侵犯未成年人合法权益行为的投诉和举报，转交和督促有关部门进行处理；（五）指导下级未成年人保护委员会的工作。
清单职权适用
-/
def check_8e306630cda0_4 : Rule := ⟨.power, "县级以上人民政府设立未成年人保护委员会，并行使下列职权：", ["组织宣传维护未成年人合法权益的法律、法规和政策，并对贯彻落实情况进行监督检查", "讨论、决定未成年人保护工作中的重大事项，指导、协调和监督各有关部门和单位的未成年人保护工作", "确定各成员单位在未成年人保护工作中的具体职责，对其职责落实情况进行定期考评，并通报考评情况", "接受对侵犯未成年人合法权益行为的投诉和举报，转交和督促有关部门进行处理", "指导下级未成年人保护委员会的工作"]⟩
theorem rule_8e306630cda0_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_8e306630cda0_4.items[k]? = some s) (a : eligible e s) :
    review check_8e306630cda0_4 e (k+1) = resolve .power (e.acted s) :=
  applicable check_8e306630cda0_4 e k s h a
example : tests check_8e306630cda0_4 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第八条（节选）　县级以上人民政府机关事务主管部门应当履行下列资产管理职责：（一）按照职责分工制定和组织实施机关资产管理的具体制度，并接受财政等部门的指导和监督；（二）按照国家规定执行资产管理情况报告和资产绩效管理制度；（三）根据机关运行的基本需求，结合机关事务管理实际，制定实物定额；（四）按照职责分工会同有关部门依法对房产、土地、公务用车等机关资产进行管理；（五）法律、法规规定的其他职责。
清单义务适用
-/
def check_cfbe950072cf_8 : Rule := ⟨.duty, "县级以上人民政府机关事务主管部门应当履行下列资产管理职责：", ["按照职责分工制定和组织实施机关资产管理的具体制度，并接受财政等部门的指导和监督", "按照国家规定执行资产管理情况报告和资产绩效管理制度", "根据机关运行的基本需求，结合机关事务管理实际，制定实物定额", "按照职责分工会同有关部门依法对房产、土地、公务用车等机关资产进行管理", "法律、法规规定的其他职责"]⟩
theorem rule_cfbe950072cf_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_cfbe950072cf_8.items[k]? = some s) (a : eligible e s) :
    review check_cfbe950072cf_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cfbe950072cf_8 e k s h a
example : tests check_cfbe950072cf_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第八条（节选）　申请气候资源探测应当具备以下条件：（一）具有独立法人资格；（二）具有符合国家气象主管机构规定的技术要求的探测设备；（三）具有符合省气象主管机构规定的探测规模相适应的专业技术人员。
清单义务适用
-/
def check_3fdf289c8f88_8 : Rule := ⟨.duty, "申请气候资源探测应当具备以下条件：", ["具有独立法人资格", "具有符合国家气象主管机构规定的技术要求的探测设备", "具有符合省气象主管机构规定的探测规模相适应的专业技术人员"]⟩
theorem rule_3fdf289c8f88_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_3fdf289c8f88_8.items[k]? = some s) (a : eligible e s) :
    review check_3fdf289c8f88_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3fdf289c8f88_8 e k s h a
example : tests check_3fdf289c8f88_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十一条（节选）　水上搜寻救助应急预案应当包括下列主要内容：（一）水上搜寻救助应急组织指挥体系及其职责任务；（二）水上突发事件的预警和预防机制；（三）水上突发事件的险情分级与上报；（四）水上突发事件的应急响应和处置；（五）水上搜寻救助后期处置；（六）水上搜寻救助的应急保障。
清单义务适用
-/
def check_918676760e8d_11 : Rule := ⟨.duty, "水上搜寻救助应急预案应当包括下列主要内容：", ["水上搜寻救助应急组织指挥体系及其职责任务", "水上突发事件的预警和预防机制", "水上突发事件的险情分级与上报", "水上突发事件的应急响应和处置", "水上搜寻救助后期处置", "水上搜寻救助的应急保障"]⟩
theorem rule_918676760e8d_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_918676760e8d_11.items[k]? = some s) (a : eligible e s) :
    review check_918676760e8d_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_918676760e8d_11 e k s h a
example : tests check_918676760e8d_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十九条（节选）　县以上人民政府应当做好以下工作：（一）将由本级人民政府承担的水上搜寻救助工作经费纳入财政预算，为水上搜寻救助工作提供必要的经费保障；（二）整合水上搜寻救助应急资源，确定具有水上搜寻救助能力的单位及其装备作为水上搜救力量；（三）配备水上搜寻救助的设施、设备。
清单义务适用
-/
def check_918676760e8d_29 : Rule := ⟨.duty, "县以上人民政府应当做好以下工作：", ["将由本级人民政府承担的水上搜寻救助工作经费纳入财政预算，为水上搜寻救助工作提供必要的经费保障", "整合水上搜寻救助应急资源，确定具有水上搜寻救助能力的单位及其装备作为水上搜救力量", "配备水上搜寻救助的设施、设备"]⟩
theorem rule_918676760e8d_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_918676760e8d_29.items[k]? = some s) (a : eligible e s) :
    review check_918676760e8d_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_918676760e8d_29 e k s h a
example : tests check_918676760e8d_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十九条（节选）　值班律师在办理认罪认罚案件中，还应当提供以下法律帮助：（一）向犯罪嫌疑人、被告人释明认罪认罚的性质和法律规定；（二）对人民检察院指控罪名、量刑建议、诉讼程序适用等事项提出意见；（三）犯罪嫌疑人签署认罪认罚具结书时在场。
清单义务适用
-/
def check_f3f7af0b30d0_19 : Rule := ⟨.duty, "值班律师在办理认罪认罚案件中，还应当提供以下法律帮助：", ["向犯罪嫌疑人、被告人释明认罪认罚的性质和法律规定", "对人民检察院指控罪名、量刑建议、诉讼程序适用等事项提出意见", "犯罪嫌疑人签署认罪认罚具结书时在场"]⟩
theorem rule_f3f7af0b30d0_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_f3f7af0b30d0_19.items[k]? = some s) (a : eligible e s) :
    review check_f3f7af0b30d0_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f3f7af0b30d0_19 e k s h a
example : tests check_f3f7af0b30d0_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第十条（节选）　县级以上人民政府应当履行下列消防工作职责：（一）研究部署消防工作重大事项，建立健全消防工作协调机制；（二）按照财政事权与支出责任相适应原则，将政府承担的消防事业发展所需经费纳入同级部门预算统筹保障；（三）组织实施火灾隐患排查整治工作；（四）组织领导火灾扑救和应急救援工作；（五）督促所属部门和下级人民政府落实消防安全责任制；（六）法律、法规规定的其他消防工作职责。
清单义务适用
-/
def check_b3b514684164_10 : Rule := ⟨.duty, "县级以上人民政府应当履行下列消防工作职责：", ["研究部署消防工作重大事项，建立健全消防工作协调机制", "按照财政事权与支出责任相适应原则，将政府承担的消防事业发展所需经费纳入同级部门预算统筹保障", "组织实施火灾隐患排查整治工作", "组织领导火灾扑救和应急救援工作", "督促所属部门和下级人民政府落实消防安全责任制", "法律、法规规定的其他消防工作职责"]⟩
theorem rule_b3b514684164_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3b514684164_10.items[k]? = some s) (a : eligible e s) :
    review check_b3b514684164_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b3b514684164_10 e k s h a
example : tests check_b3b514684164_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第十二条（节选）　县级以上人民政府消防救援机构应当履行下列消防工作职责：（一）承担城乡综合性消防救援、重大活动消防安全保卫工作；（二）承担火灾预防、消防监督执法以及火灾事故调查处理相关工作，依法行使消防安全综合监管职能，推动落实消防安全责任制；（三）负责消防安全宣传教育，组织指导社会消防力量建设；（四）实施公众聚集场所投入使用、营业前消防安全核查、检查；（五）法律、法规规定的其他消防工作职责。
清单义务适用
-/
def check_b3b514684164_12 : Rule := ⟨.duty, "县级以上人民政府消防救援机构应当履行下列消防工作职责：", ["承担城乡综合性消防救援、重大活动消防安全保卫工作", "承担火灾预防、消防监督执法以及火灾事故调查处理相关工作，依法行使消防安全综合监管职能，推动落实消防安全责任制", "负责消防安全宣传教育，组织指导社会消防力量建设", "实施公众聚集场所投入使用、营业前消防安全核查、检查", "法律、法规规定的其他消防工作职责"]⟩
theorem rule_b3b514684164_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3b514684164_12.items[k]? = some s) (a : eligible e s) :
    review check_b3b514684164_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b3b514684164_12 e k s h a
example : tests check_b3b514684164_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二十七条（节选）　在前款规定范围外堆物、打桩、钻探、挖掘的，应当遵守下列规定：（一）不得妨碍巡视和检修人员通行，或者为其预留出通往杆塔、拉线基础维护通道；（二）不得影响杆塔、拉线基础稳定，对可能引起杆塔、拉线基础周围泥土、砂石、岩体垮塌的，应当负责修筑护坡堤进行加固；（三）不得损坏电力设施接地装置或者改变其埋设深度。
清单义务适用
-/
def check_6609f2a8cf6b_27 : Rule := ⟨.duty, "在前款规定范围外堆物、打桩、钻探、挖掘的，应当遵守下列规定：", ["不得妨碍巡视和检修人员通行，或者为其预留出通往杆塔、拉线基础维护通道", "不得影响杆塔、拉线基础稳定，对可能引起杆塔、拉线基础周围泥土、砂石、岩体垮塌的，应当负责修筑护坡堤进行加固", "不得损坏电力设施接地装置或者改变其埋设深度"]⟩
theorem rule_6609f2a8cf6b_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_6609f2a8cf6b_27.items[k]? = some s) (a : eligible e s) :
    review check_6609f2a8cf6b_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6609f2a8cf6b_27 e k s h a
example : tests check_6609f2a8cf6b_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第五十一条（节选）　对被列入严重失信主体名单的，县级以上人民政府有关部门应当实施下列措施：（一）禁止或者限制参加政府采购、政府投资项目招标投标和公共资源交易；（二）提高检查频次，依法严格监管；（三）不得适用告知承诺制；（四）不得给予表彰奖励；（五）法律、行政法规、省级地方性法规和国家规定的其他措施。
清单义务适用
-/
def check_7035628d2f11_51 : Rule := ⟨.duty, "对被列入严重失信主体名单的，县级以上人民政府有关部门应当实施下列措施：", ["禁止或者限制参加政府采购、政府投资项目招标投标和公共资源交易", "提高检查频次，依法严格监管", "不得适用告知承诺制", "不得给予表彰奖励", "法律、行政法规、省级地方性法规和国家规定的其他措施"]⟩
theorem rule_7035628d2f11_51 (e : Evidence) (k : Nat) (s : String)
    (h : check_7035628d2f11_51.items[k]? = some s) (a : eligible e s) :
    review check_7035628d2f11_51 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7035628d2f11_51 e k s h a
example : tests check_7035628d2f11_51 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第十二条（节选）　探矿权申请人申请探矿权时，应当向地质矿产主管部门提交下列资料：（一）申请登记书和申请的区块范围图；（二）勘查单位的资格证书复印件；（三）勘查工作计划、勘查合同或者委托勘查的证明文件；（四）勘查工作实施方案及附件；（五）勘查项目资金来源证明；（六）勘查工作所依据的地质资料及其合法取得的来源证明；（七）国务院地质矿产主管部门规定应当提交的其他资料。
清单义务适用
-/
def check_0ec45ceee83f_12 : Rule := ⟨.duty, "探矿权申请人申请探矿权时，应当向地质矿产主管部门提交下列资料：", ["申请登记书和申请的区块范围图", "勘查单位的资格证书复印件", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查工作实施方案及附件", "勘查项目资金来源证明", "勘查工作所依据的地质资料及其合法取得的来源证明", "国务院地质矿产主管部门规定应当提交的其他资料"]⟩
theorem rule_0ec45ceee83f_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_0ec45ceee83f_12.items[k]? = some s) (a : eligible e s) :
    review check_0ec45ceee83f_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0ec45ceee83f_12 e k s h a
example : tests check_0ec45ceee83f_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二十二条（节选）　采矿权申请人申请办理采矿许可证时，应当向地质矿产主管部门提交下列资料：（一）申请登记书和划定的矿区范围图；（二）占用矿产储量登记表；（三）采矿权申请人资质条件的证明和营业执照；（四）矿产资源开发利用方案及其批准文件；（五）依法应当具有的有关部门关于矿山建设项目、设立矿山企业的批准文件；（六）开采矿产资源的环境影响评价报告；（七）国务院地质矿产主管部门规定应当提交的其他资料。
清单义务适用
-/
def check_0ec45ceee83f_22 : Rule := ⟨.duty, "采矿权申请人申请办理采矿许可证时，应当向地质矿产主管部门提交下列资料：", ["申请登记书和划定的矿区范围图", "占用矿产储量登记表", "采矿权申请人资质条件的证明和营业执照", "矿产资源开发利用方案及其批准文件", "依法应当具有的有关部门关于矿山建设项目、设立矿山企业的批准文件", "开采矿产资源的环境影响评价报告", "国务院地质矿产主管部门规定应当提交的其他资料"]⟩
theorem rule_0ec45ceee83f_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_0ec45ceee83f_22.items[k]? = some s) (a : eligible e s) :
    review check_0ec45ceee83f_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0ec45ceee83f_22 e k s h a
example : tests check_0ec45ceee83f_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第三十二条（节选）　探矿权人或者采矿权人申请转让探矿权或者采矿权时，应当向地质矿产主管部门提交下列资料：（一）转让申请书；（二）转让人与受让人签订的转让合同；（三）受让人资质条件的证明文件；（四）转让人具备本条例第三十一条、第三十二条规定的转让条件的证明；（五）矿产资源勘查或者开采情况的报告；（六）省人民政府地质矿产主管部门规定提交的其他资料。
清单义务适用
-/
def check_0ec45ceee83f_32 : Rule := ⟨.duty, "探矿权人或者采矿权人申请转让探矿权或者采矿权时，应当向地质矿产主管部门提交下列资料：", ["转让申请书", "转让人与受让人签订的转让合同", "受让人资质条件的证明文件", "转让人具备本条例第三十一条、第三十二条规定的转让条件的证明", "矿产资源勘查或者开采情况的报告", "省人民政府地质矿产主管部门规定提交的其他资料"]⟩
theorem rule_0ec45ceee83f_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_0ec45ceee83f_32.items[k]? = some s) (a : eligible e s) :
    review check_0ec45ceee83f_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0ec45ceee83f_32 e k s h a
example : tests check_0ec45ceee83f_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五十二条（节选）　县级以上农业农村、自然资源、生态环境、水行政主管部门在调查监测评价过程中，可以采取下列措施：（一）通过卫星遥感等手段及时发现耕地质量、数量变化情况；（二）进入耕地现场进行实地勘查；（三）采集土壤、灌溉水和农作物样品；（四）要求耕地使用者如实提供有关情况和资料。
清单许可适用
-/
def check_cb770fcd9e39_52 : Rule := ⟨.option, "县级以上农业农村、自然资源、生态环境、水行政主管部门在调查监测评价过程中，可以采取下列措施：", ["通过卫星遥感等手段及时发现耕地质量、数量变化情况", "进入耕地现场进行实地勘查", "采集土壤、灌溉水和农作物样品", "要求耕地使用者如实提供有关情况和资料"]⟩
theorem rule_cb770fcd9e39_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb770fcd9e39_52.items[k]? = some s) (a : eligible e s) :
    review check_cb770fcd9e39_52 e (k+1) = resolve .option (e.acted s) :=
  applicable check_cb770fcd9e39_52 e k s h a
example : tests check_cb770fcd9e39_52 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第二十九条（节选）　行政执法机关履行下列监督职责：（一）审查行政执法主体的合法性；（二）审查行政执法人员资格；（三）监督行政行为的合法性；（四）监督行政执法人员的行政执法行为；（五）监督行政执法程序是否规范；（六）监督其他行政执法违法行为。
清单职责适用
-/
def check_ab04127999c6_29 : Rule := ⟨.responsibility, "行政执法机关履行下列监督职责：", ["审查行政执法主体的合法性", "审查行政执法人员资格", "监督行政行为的合法性", "监督行政执法人员的行政执法行为", "监督行政执法程序是否规范", "监督其他行政执法违法行为"]⟩
theorem rule_ab04127999c6_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_ab04127999c6_29.items[k]? = some s) (a : eligible e s) :
    review check_ab04127999c6_29 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_ab04127999c6_29 e k s h a
example : tests check_ab04127999c6_29 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第十三条（节选）　协商代表应当履行下列职责：（一）进行平等协商前的准备工作；（二）参加平等协商会议；（三）参加平等协商争议的处理；（四）应当履行的其他职责。
清单义务适用
-/
def check_13379cd1c1cf_13 : Rule := ⟨.duty, "协商代表应当履行下列职责：", ["进行平等协商前的准备工作", "参加平等协商会议", "参加平等协商争议的处理", "应当履行的其他职责"]⟩
theorem rule_13379cd1c1cf_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_13379cd1c1cf_13.items[k]? = some s) (a : eligible e s) :
    review check_13379cd1c1cf_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_13379cd1c1cf_13 e k s h a
example : tests check_13379cd1c1cf_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第三十一条（节选）　代表性项目的保护单位应当履行下列保护责任：（一）根据保护规划制定并实施项目保护计划；（二）推荐项目代表性传承人，并提交证明其符合规定条件的相关材料；（三）收集项目相关的实物、资料，并予以登记、整理、建档；（四）开展项目的展示、表演和宣传活动以及理论研究、成果出版工作，并为代表性传承人开展传承活动提供必要条件；（五）保护与项目相关的实物、资料和文化场所；（六）按照规定使用项目保护经费；（七）定期报告项目保护情况并接受监督。
清单义务适用
-/
def check_6ca64c738f2d_31 : Rule := ⟨.duty, "代表性项目的保护单位应当履行下列保护责任：", ["根据保护规划制定并实施项目保护计划", "推荐项目代表性传承人，并提交证明其符合规定条件的相关材料", "收集项目相关的实物、资料，并予以登记、整理、建档", "开展项目的展示、表演和宣传活动以及理论研究、成果出版工作，并为代表性传承人开展传承活动提供必要条件", "保护与项目相关的实物、资料和文化场所", "按照规定使用项目保护经费", "定期报告项目保护情况并接受监督"]⟩
theorem rule_6ca64c738f2d_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_6ca64c738f2d_31.items[k]? = some s) (a : eligible e s) :
    review check_6ca64c738f2d_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6ca64c738f2d_31 e k s h a
example : tests check_6ca64c738f2d_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第八十五条（节选）　申请食品摊贩登记卡，应当提交以下材料：（一）食品摊贩经营信息登记表，登记信息包括食品摊贩姓名、身份证号、现住所、联系方式和经营品种、经营方式（销售、制售）等；（二）申请人身份证或者居住证明复印件；（三）从事接触直接入口食品经营人员的健康证明；（四）保证食品安全承诺书。
清单义务适用
-/
def check_0060519ef94d_85 : Rule := ⟨.duty, "申请食品摊贩登记卡，应当提交以下材料：", ["食品摊贩经营信息登记表，登记信息包括食品摊贩姓名、身份证号、现住所、联系方式和经营品种、经营方式（销售、制售）等", "申请人身份证或者居住证明复印件", "从事接触直接入口食品经营人员的健康证明", "保证食品安全承诺书"]⟩
theorem rule_0060519ef94d_85 (e : Evidence) (k : Nat) (s : String)
    (h : check_0060519ef94d_85.items[k]? = some s) (a : eligible e s) :
    review check_0060519ef94d_85 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0060519ef94d_85 e k s h a
example : tests check_0060519ef94d_85 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第十一条（节选）　本底站可以采取下列措施：（一）要求被检查单位或者个人提供有关文件、证照、资料；（二）要求被检查单位或者个人就有关问题作出说明；（三）进入现场调查、取证。
清单许可适用
-/
def check_baa0f220def7_11 : Rule := ⟨.option, "本底站可以采取下列措施：", ["要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就有关问题作出说明", "进入现场调查、取证"]⟩
theorem rule_baa0f220def7_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_baa0f220def7_11.items[k]? = some s) (a : eligible e s) :
    review check_baa0f220def7_11 e (k+1) = resolve .option (e.acted s) :=
  applicable check_baa0f220def7_11 e k s h a
example : tests check_baa0f220def7_11 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
