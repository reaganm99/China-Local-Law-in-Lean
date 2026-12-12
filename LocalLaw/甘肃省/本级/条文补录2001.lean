import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第三十一条（节选）　学校组织学生参加大型集体活动，应当采取下列安全措施：（一）自行开展安全风险评估，制定安全方案和应急预案；（二）成立临时安全管理组织机构；（三）安排必要的安全管理人员，并明确和落实其安全职责；（四）对学生进行安全教育和提示；（五）法律、法规、规章规定的其他安全措施。
清单义务适用
-/
def check_a5c6ea98f137_31 : Rule := ⟨.duty, "学校组织学生参加大型集体活动，应当采取下列安全措施：", ["自行开展安全风险评估，制定安全方案和应急预案", "成立临时安全管理组织机构", "安排必要的安全管理人员，并明确和落实其安全职责", "对学生进行安全教育和提示", "法律、法规、规章规定的其他安全措施"]⟩
theorem rule_a5c6ea98f137_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_a5c6ea98f137_31.items[k]? = some s) (a : eligible e s) :
    review check_a5c6ea98f137_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a5c6ea98f137_31 e k s h a
example : tests check_a5c6ea98f137_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第九条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议乡镇人民政府的工作报告；（九）听取和审议乡镇人民代表大会主席团的工作报告；（十）撤销乡镇人民政府的不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_1c91a4cc3275_9 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议乡镇人民政府的工作报告", "听取和审议乡镇人民代表大会主席团的工作报告", "撤销乡镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_1c91a4cc3275_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_1c91a4cc3275_9.items[k]? = some s) (a : eligible e s) :
    review check_1c91a4cc3275_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_1c91a4cc3275_9 e k s h a
example : tests check_1c91a4cc3275_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十条（节选）　乡镇人民代表大会会议期间，主席团依法行使下列职权：（一）主持代表大会会议；（二）决定大会会议日程；（三）向大会报告主席团的工作；（四）决定代表提出议案的截止时间，决定代表提出的议案是否列入大会议程；（五）根据预算审查委员会的审查意见，提出本级预算、决算的审查结果报告；（六）根据议案审查委员会的审查意见，提出议案处理意见的报告；（七）决定罢免案、质询案的审议程序和处理意见；（八）向大会会议提出各项决议、决定草案；（九）提出大会选举办法草案；（十）提出和确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单并主持选举；（十一）提出代表资格审查委员会组成人员或者需要补充的人员名单草案；（十二）组织大会选举产生的乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，代表资格审查委员会组成人员进行宪法宣誓；（十三）发布公告；（十四）其他应当由主席团处理的事项。
清单职权适用
-/
def check_1c91a4cc3275_20 : Rule := ⟨.power, "乡镇人民代表大会会议期间，主席团依法行使下列职权：", ["主持代表大会会议", "决定大会会议日程", "向大会报告主席团的工作", "决定代表提出议案的截止时间，决定代表提出的议案是否列入大会议程", "根据预算审查委员会的审查意见，提出本级预算、决算的审查结果报告", "根据议案审查委员会的审查意见，提出议案处理意见的报告", "决定罢免案、质询案的审议程序和处理意见", "向大会会议提出各项决议、决定草案", "提出大会选举办法草案", "提出和确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单并主持选举", "提出代表资格审查委员会组成人员或者需要补充的人员名单草案", "组织大会选举产生的乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，代表资格审查委员会组成人员进行宪法宣誓", "发布公告", "其他应当由主席团处理的事项"]⟩
theorem rule_1c91a4cc3275_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_1c91a4cc3275_20.items[k]? = some s) (a : eligible e s) :
    review check_1c91a4cc3275_20 e (k+1) = resolve .power (e.acted s) :=
  applicable check_1c91a4cc3275_20 e k s h a
example : tests check_1c91a4cc3275_20 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第二十二条（节选）　听证会结束后，由听证机构负责制作听证报告，听证报告应当包括以下内容：（一）听证会的基本情况；（二）听证陈述人提出的基本观点和争论的主要问题；（三）旁听人员和社会其他方面提出的主要意见；（四）听证机构对听证会意见的处理建议。
清单义务适用
-/
def check_a407cbedce81_22 : Rule := ⟨.duty, "听证会结束后，由听证机构负责制作听证报告，听证报告应当包括以下内容：", ["听证会的基本情况", "听证陈述人提出的基本观点和争论的主要问题", "旁听人员和社会其他方面提出的主要意见", "听证机构对听证会意见的处理建议"]⟩
theorem rule_a407cbedce81_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_a407cbedce81_22.items[k]? = some s) (a : eligible e s) :
    review check_a407cbedce81_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a407cbedce81_22 e k s h a
example : tests check_a407cbedce81_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第九条（节选）　经营者进行价格活动，应当履行下列义务：（一）遵守法律、法规，执行依法制定的政府指导价、政府定价和法定的价格干预措施、紧急措施；（二）销售、收购商品或者提供服务应当明码标价，注明商品的品名、规格、等级、计价单位、价格、产地或者服务项目、收费标准等有关情况。
清单义务适用
-/
def check_1773282985a8_9 : Rule := ⟨.duty, "经营者进行价格活动，应当履行下列义务：", ["遵守法律、法规，执行依法制定的政府指导价、政府定价和法定的价格干预措施、紧急措施", "销售、收购商品或者提供服务应当明码标价，注明商品的品名、规格、等级、计价单位、价格、产地或者服务项目、收费标准等有关情况"]⟩
theorem rule_1773282985a8_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_1773282985a8_9.items[k]? = some s) (a : eligible e s) :
    review check_1773282985a8_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1773282985a8_9 e k s h a
example : tests check_1773282985a8_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十条（节选）　县级以上人民政府价格主管部门在本行政区域内履行以下职责：（一）贯彻执行价格法律、法规；（二）负责价格调控、管理的综合平衡工作，指导、协调和监督本级人民政府有关部门和下级人民政府及行业组织的价格工作；（三）按照定价权限制定价格，规定作价原则、作价办法；（四）组织建立健全收费单位收支状况报告制度；（五）监测、分析商品和服务的市场供求状况及价格变动趋势，组织成本调查，开展成本监审、价格认定、价格信息及价格研究工作；（六）指导价格咨询等价格事务和服务工作；（七）法律、法规赋予的其他职责。
清单职责适用
-/
def check_1773282985a8_30 : Rule := ⟨.responsibility, "县级以上人民政府价格主管部门在本行政区域内履行以下职责：", ["贯彻执行价格法律、法规", "负责价格调控、管理的综合平衡工作，指导、协调和监督本级人民政府有关部门和下级人民政府及行业组织的价格工作", "按照定价权限制定价格，规定作价原则、作价办法", "组织建立健全收费单位收支状况报告制度", "监测、分析商品和服务的市场供求状况及价格变动趋势，组织成本调查，开展成本监审、价格认定、价格信息及价格研究工作", "指导价格咨询等价格事务和服务工作", "法律、法规赋予的其他职责"]⟩
theorem rule_1773282985a8_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_1773282985a8_30.items[k]? = some s) (a : eligible e s) :
    review check_1773282985a8_30 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_1773282985a8_30 e k s h a
example : tests check_1773282985a8_30 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第十三条（节选）　省人民政府设立的省图书馆，主要承担以下职能：（一）全省总书库和文献信息资源建设；（二）编制全省联合目录；（三）开展全省古籍整理、编纂、保护、利用工作；（四）开展图书馆协作、学术交流和研究；（五）为其他图书馆提供业务指导和技术支持；（六）管理文溯阁《四库全书》藏书馆。
清单职责适用
-/
def check_096982c4a34c_13 : Rule := ⟨.responsibility, "省人民政府设立的省图书馆，主要承担以下职能：", ["全省总书库和文献信息资源建设", "编制全省联合目录", "开展全省古籍整理、编纂、保护、利用工作", "开展图书馆协作、学术交流和研究", "为其他图书馆提供业务指导和技术支持", "管理文溯阁《四库全书》藏书馆"]⟩
theorem rule_096982c4a34c_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_096982c4a34c_13.items[k]? = some s) (a : eligible e s) :
    review check_096982c4a34c_13 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_096982c4a34c_13 e k s h a
example : tests check_096982c4a34c_13 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第二十二条（节选）　建设单位应当对公路建设工程项目质量安全全面负责，并履行下列义务：（一）建立健全工程质量安全管理制度；（二）设立专门的工程项目质量和安全生产等管理机构；（三）审查施工现场安全生产条件；（四）组织排查质量安全隐患，对发现的工程质量问题和安全问题及时进行整改；（五）法律、行政法规规定的其他义务。
清单义务适用
-/
def check_85b302223cfa_22 : Rule := ⟨.duty, "建设单位应当对公路建设工程项目质量安全全面负责，并履行下列义务：", ["建立健全工程质量安全管理制度", "设立专门的工程项目质量和安全生产等管理机构", "审查施工现场安全生产条件", "组织排查质量安全隐患，对发现的工程质量问题和安全问题及时进行整改", "法律、行政法规规定的其他义务"]⟩
theorem rule_85b302223cfa_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_85b302223cfa_22.items[k]? = some s) (a : eligible e s) :
    review check_85b302223cfa_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_85b302223cfa_22 e k s h a
example : tests check_85b302223cfa_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第二十一条（节选）　经营者在单用途预付消费卡经营活动中，不得有以下欺诈行为：（一）不以真实名称和标记提供商品或者服务；（二）收取消费者费用而故意不提供或者不按照约定提供商品或者服务；（三）以虚假的或者欺骗性的价格标示销售单用途预付消费卡；（四）采用虚构交易、虚标成交量等方式进行欺骗性销售诱导；（五）作出虚假、夸大等承诺；（六）法律、法规规定的其他欺诈行为。
清单禁止适用
-/
def check_15dd48d27e6a_21 : Rule := ⟨.prohibition, "经营者在单用途预付消费卡经营活动中，不得有以下欺诈行为：", ["不以真实名称和标记提供商品或者服务", "收取消费者费用而故意不提供或者不按照约定提供商品或者服务", "以虚假的或者欺骗性的价格标示销售单用途预付消费卡", "采用虚构交易、虚标成交量等方式进行欺骗性销售诱导", "作出虚假、夸大等承诺", "法律、法规规定的其他欺诈行为"]⟩
theorem rule_15dd48d27e6a_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_15dd48d27e6a_21.items[k]? = some s) (a : eligible e s) :
    review check_15dd48d27e6a_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_15dd48d27e6a_21 e k s h a
example : tests check_15dd48d27e6a_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十六条（节选）　工商行政管理部门和其他有关行政主管部门查处利用合同进行违法活动时，在各自的职权范围内依法行使下列职责：（一）查阅、复制当事人有关合同的发票、帐册、凭证、业务函电和其他有关文件资料；（二）先行登记保存与违法行为有关的证据及财物；（三）法律、法规规定的其他职责。
清单职责适用
-/
def check_997b5354c23e_16 : Rule := ⟨.responsibility, "工商行政管理部门和其他有关行政主管部门查处利用合同进行违法活动时，在各自的职权范围内依法行使下列职责：", ["查阅、复制当事人有关合同的发票、帐册、凭证、业务函电和其他有关文件资料", "先行登记保存与违法行为有关的证据及财物", "法律、法规规定的其他职责"]⟩
theorem rule_997b5354c23e_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_997b5354c23e_16.items[k]? = some s) (a : eligible e s) :
    review check_997b5354c23e_16 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_997b5354c23e_16 e k s h a
example : tests check_997b5354c23e_16 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七十三条（节选）　立法说明应当包括以下内容：（一）需要立法解决的具体问题；（二）是否经过法定立法程序；（三）是否符合法律、行政法规、省级地方性法规；（四）与省政府规章是否一致，不一致的应当说明理由；（五）自治条例、单行条例有无变通规定情况及其变通内容和理由。
清单义务适用
-/
def check_32091514bb1a_73 : Rule := ⟨.duty, "立法说明应当包括以下内容：", ["需要立法解决的具体问题", "是否经过法定立法程序", "是否符合法律、行政法规、省级地方性法规", "与省政府规章是否一致，不一致的应当说明理由", "自治条例、单行条例有无变通规定情况及其变通内容和理由"]⟩
theorem rule_32091514bb1a_73 (e : Evidence) (k : Nat) (s : String)
    (h : check_32091514bb1a_73.items[k]? = some s) (a : eligible e s) :
    review check_32091514bb1a_73 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_32091514bb1a_73 e k s h a
example : tests check_32091514bb1a_73 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第五条（节选）　居民会议行使下列职权：（一）制定或者修改居民自治章程、居民公约；（二）审议居民委员会、居务监督委员会的年度工作报告，评议居民委员会、居务监督委员会成员的工作；（三）讨论决定其他涉及全体居民利益的重要事项。
清单职权适用
-/
def check_2a0cb65e55dd_5 : Rule := ⟨.power, "居民会议行使下列职权：", ["制定或者修改居民自治章程、居民公约", "审议居民委员会、居务监督委员会的年度工作报告，评议居民委员会、居务监督委员会成员的工作", "讨论决定其他涉及全体居民利益的重要事项"]⟩
theorem rule_2a0cb65e55dd_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_2a0cb65e55dd_5.items[k]? = some s) (a : eligible e s) :
    review check_2a0cb65e55dd_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_2a0cb65e55dd_5 e k s h a
example : tests check_2a0cb65e55dd_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第八条（节选）　居民小组会议行使下列职权：（一）选举和罢免居民小组组长，审议居民小组组长的辞职请求；（二）推选产生居民代表，讨论终止居民代表资格，审议居民代表的辞职申请；（三）评议居民小组组长的工作；（四）撤销或者变更居民小组组长不适当的决定；（五）讨论决定本居民小组的其他重要事项。
清单职权适用
-/
def check_2a0cb65e55dd_8 : Rule := ⟨.power, "居民小组会议行使下列职权：", ["选举和罢免居民小组组长，审议居民小组组长的辞职请求", "推选产生居民代表，讨论终止居民代表资格，审议居民代表的辞职申请", "评议居民小组组长的工作", "撤销或者变更居民小组组长不适当的决定", "讨论决定本居民小组的其他重要事项"]⟩
theorem rule_2a0cb65e55dd_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_2a0cb65e55dd_8.items[k]? = some s) (a : eligible e s) :
    review check_2a0cb65e55dd_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_2a0cb65e55dd_8 e k s h a
example : tests check_2a0cb65e55dd_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第五条（节选）　村民会议行使下列职权：（一）制定和修改村民自治章程、村规民约；（二）讨论决定本村发展规划和年度计划；（三）审议村民委员会年度工作报告，评议村民委员会成员工作；（四）审议村务监督委员会年度工作报告，评议村务监督委员会成员工作；（五）推选产生村民选举委员会，审议村民委员会成员的辞职申请，推选产生村务监督委员会；（六）选举、罢免村民委员会成员；（七）撤销或者变更村民委员会不适当的决定；（八）撤销或者变更村民代表会议不适当的决定；（九）讨论决定涉及村民利益的其他事项。
清单职权适用
-/
def check_1363eea8ec3d_5 : Rule := ⟨.power, "村民会议行使下列职权：", ["制定和修改村民自治章程、村规民约", "讨论决定本村发展规划和年度计划", "审议村民委员会年度工作报告，评议村民委员会成员工作", "审议村务监督委员会年度工作报告，评议村务监督委员会成员工作", "推选产生村民选举委员会，审议村民委员会成员的辞职申请，推选产生村务监督委员会", "选举、罢免村民委员会成员", "撤销或者变更村民委员会不适当的决定", "撤销或者变更村民代表会议不适当的决定", "讨论决定涉及村民利益的其他事项"]⟩
theorem rule_1363eea8ec3d_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_1363eea8ec3d_5.items[k]? = some s) (a : eligible e s) :
    review check_1363eea8ec3d_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_1363eea8ec3d_5 e k s h a
example : tests check_1363eea8ec3d_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第十一条（节选）　村民小组会议行使下列职权：（一）选举和罢免村民小组组长，审议村民小组组长的辞职请求；（二）推选产生村民代表，讨论终止村民代表资格，审议村民代表的辞职申请；（三）评议村民小组组长的工作；（四）撤销或者变更村民小组组长不适当的决定；（五）讨论决定村民小组的其他重要事项。
清单职权适用
-/
def check_1363eea8ec3d_11 : Rule := ⟨.power, "村民小组会议行使下列职权：", ["选举和罢免村民小组组长，审议村民小组组长的辞职请求", "推选产生村民代表，讨论终止村民代表资格，审议村民代表的辞职申请", "评议村民小组组长的工作", "撤销或者变更村民小组组长不适当的决定", "讨论决定村民小组的其他重要事项"]⟩
theorem rule_1363eea8ec3d_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_1363eea8ec3d_11.items[k]? = some s) (a : eligible e s) :
    review check_1363eea8ec3d_11 e (k+1) = resolve .power (e.acted s) :=
  applicable check_1363eea8ec3d_11 e k s h a
example : tests check_1363eea8ec3d_11 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第四条（节选）　县级以上人民政府劳动行政主管部门的矿山安全监督机构，行使下列监督职责：（一）宣传矿山安全法律、法规，监督、检查矿山安全法律、法规的贯彻执行；（二）参加矿山建设工程项目安全设施的设计审查、竣工验收以及有关矿山安全的科研成果、产品和新技术的鉴定；（三）检查矿山企业劳动条件、安全状况以及各种设备、设施、装置、仪表等的安全性能；（四）对从事矿山作业场所和危险性较大的设备、仪器、器材进行检测、检验机构的资格审查认证，并委托其开展检测、检验工作；（五）检查矿山企业职工的安全教育和培训，参与、监督矿山特种作业人员的培训考核发证工作；（六）负责矿长的培训、考核工作；（七）监督矿山企业提取和使用安全技术措施专项费用，审查国有矿山企业年度矿山安全技术措施费报表；（八）参加并监督矿山事故的调查和处理，审定批复事故调查处理报告；（九）履行法律、行政法规规定的其他监督职责。
清单职责适用
-/
def check_921601252106_4 : Rule := ⟨.responsibility, "县级以上人民政府劳动行政主管部门的矿山安全监督机构，行使下列监督职责：", ["宣传矿山安全法律、法规，监督、检查矿山安全法律、法规的贯彻执行", "参加矿山建设工程项目安全设施的设计审查、竣工验收以及有关矿山安全的科研成果、产品和新技术的鉴定", "检查矿山企业劳动条件、安全状况以及各种设备、设施、装置、仪表等的安全性能", "对从事矿山作业场所和危险性较大的设备、仪器、器材进行检测、检验机构的资格审查认证，并委托其开展检测、检验工作", "检查矿山企业职工的安全教育和培训，参与、监督矿山特种作业人员的培训考核发证工作", "负责矿长的培训、考核工作", "监督矿山企业提取和使用安全技术措施专项费用，审查国有矿山企业年度矿山安全技术措施费报表", "参加并监督矿山事故的调查和处理，审定批复事故调查处理报告", "履行法律、行政法规规定的其他监督职责"]⟩
theorem rule_921601252106_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_921601252106_4.items[k]? = some s) (a : eligible e s) :
    review check_921601252106_4 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_921601252106_4 e k s h a
example : tests check_921601252106_4 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第五条（节选）　县级以上人民政府管理矿山企业的主管部门对矿山安全工作行使下列管理职责：（一）宣传、贯彻执行矿山安全法律、法规，检查督促所属矿山企事业单位对矿山安全法律、法规的贯彻执行；（二）审查批准矿山建设工程安全设施的设计；（三）负责矿山建设工程安全设施的竣工验收；（四）负责组织矿长和企业安全管理人员的培训；（五）调查和处理重大矿山事故；（六）组织所属矿山企业安全生产检查和其他安全活动，交流推广安全生产经验；（七）履行法律、行政法规规定的其他管理职责。
清单职责适用
-/
def check_921601252106_5 : Rule := ⟨.responsibility, "县级以上人民政府管理矿山企业的主管部门对矿山安全工作行使下列管理职责：", ["宣传、贯彻执行矿山安全法律、法规，检查督促所属矿山企事业单位对矿山安全法律、法规的贯彻执行", "审查批准矿山建设工程安全设施的设计", "负责矿山建设工程安全设施的竣工验收", "负责组织矿长和企业安全管理人员的培训", "调查和处理重大矿山事故", "组织所属矿山企业安全生产检查和其他安全活动，交流推广安全生产经验", "履行法律、行政法规规定的其他管理职责"]⟩
theorem rule_921601252106_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_921601252106_5.items[k]? = some s) (a : eligible e s) :
    review check_921601252106_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_921601252106_5 e k s h a
example : tests check_921601252106_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第二十三条（节选）　居民选举委员会在投票选举前，应当完成以下准备工作：（一）制定居民委员会选举的投票办法，经居民会议或者居民代表会议讨论通过后及时发布公告，并报街道换届选举指导机构备案；（二）在选举日的五日前公布投票的具体时间、地点和投票方式；（三）核实登记参加选举的居民人数，发放参选证，办理委托投票登记事宜；（四）提请居民会议或者居民代表会议表决通过监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单；（五）准备投票箱和选票，布置选举会场或者投票站；（六）公布写票方法和选举注意事项；（七）其他选举工作准备事项。
清单义务适用
-/
def check_844369fb9bf6_23 : Rule := ⟨.duty, "居民选举委员会在投票选举前，应当完成以下准备工作：", ["制定居民委员会选举的投票办法，经居民会议或者居民代表会议讨论通过后及时发布公告，并报街道换届选举指导机构备案", "在选举日的五日前公布投票的具体时间、地点和投票方式", "核实登记参加选举的居民人数，发放参选证，办理委托投票登记事宜", "提请居民会议或者居民代表会议表决通过监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单", "准备投票箱和选票，布置选举会场或者投票站", "公布写票方法和选举注意事项", "其他选举工作准备事项"]⟩
theorem rule_844369fb9bf6_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_844369fb9bf6_23.items[k]? = some s) (a : eligible e s) :
    review check_844369fb9bf6_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_844369fb9bf6_23 e k s h a
example : tests check_844369fb9bf6_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十三条（节选）　县级以上人民政府住房和城乡建设主管部门或者建设工程质量安全监督机构应当对本行政区域内已办理工程质量监督手续并取得施工许可的建设工程，按照法律、法规、技术标准，实施工程质量和安全生产监督管理，并履行下列监督职责：（一）抽查建设工程建设、勘察、设计、施工、监理等责任主体及相关单位的质量和安全行为、履行职责及执行法律、法规和工程建设强制性标准的情况；（二）抽查、抽测涉及工程结构安全和主要使用功能的工程实体质量及主要建筑材料、建筑构配件和设备的质量；（三）抽查建设工程施工现场安全生产管理情况；（四）抽查施工质量和安全标准化开展情况，并对施工项目和施工企业开展安全生产标准化考评工作；（五）对工程竣工验收进行监督；（六）依法对建设工程各责任主体及相关单位的违法违规行为，实施行政处罚或者移交有关部门处理；（七）组织或者参与工程项目施工质量和生产安全事故的调查处理；（八）处理与建设工程质量和建设工程安全生产相关的举报和投诉；（九）法律、法规规定的其他职责。
清单义务适用
-/
def check_40eb5e28222a_43 : Rule := ⟨.duty, "县级以上人民政府住房和城乡建设主管部门或者建设工程质量安全监督机构应当对本行政区域内已办理工程质量监督手续并取得施工许可的建设工程，按照法律、法规、技术标准，实施工程质量和安全生产监督管理，并履行下列监督职责：", ["抽查建设工程建设、勘察、设计、施工、监理等责任主体及相关单位的质量和安全行为、履行职责及执行法律、法规和工程建设强制性标准的情况", "抽查、抽测涉及工程结构安全和主要使用功能的工程实体质量及主要建筑材料、建筑构配件和设备的质量", "抽查建设工程施工现场安全生产管理情况", "抽查施工质量和安全标准化开展情况，并对施工项目和施工企业开展安全生产标准化考评工作", "对工程竣工验收进行监督", "依法对建设工程各责任主体及相关单位的违法违规行为，实施行政处罚或者移交有关部门处理", "组织或者参与工程项目施工质量和生产安全事故的调查处理", "处理与建设工程质量和建设工程安全生产相关的举报和投诉", "法律、法规规定的其他职责"]⟩
theorem rule_40eb5e28222a_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_40eb5e28222a_43.items[k]? = some s) (a : eligible e s) :
    review check_40eb5e28222a_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_40eb5e28222a_43 e k s h a
example : tests check_40eb5e28222a_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第四十三条（节选）　开展数据处理活动应当依法履行下列数据安全保护义务：（一）建立健全全流程数据安全管理制度；（二）组织开展数据安全教育培训；（三）制定数据安全事件应急预案，开展应急演练；（四）发生数据安全事件时，立即采取处置措施，启动应急预案，及时告知可能受到影响的用户，并按照规定向有关部门报告；（五）加强风险监测，发现数据安全缺陷、漏洞等风险时，立即采取补救措施；（六）采取安全保护技术措施，防止数据丢失、篡改、破坏和泄露；（七）处理重要数据，应当明确数据安全责任人和管理机构，按照规定开展风险评估，并向有关主管部门报送风险评估报告；（八）法律法规规定的其他安全保护义务。
清单义务适用
-/
def check_178da1c14f8d_43 : Rule := ⟨.duty, "开展数据处理活动应当依法履行下列数据安全保护义务：", ["建立健全全流程数据安全管理制度", "组织开展数据安全教育培训", "制定数据安全事件应急预案，开展应急演练", "发生数据安全事件时，立即采取处置措施，启动应急预案，及时告知可能受到影响的用户，并按照规定向有关部门报告", "加强风险监测，发现数据安全缺陷、漏洞等风险时，立即采取补救措施", "采取安全保护技术措施，防止数据丢失、篡改、破坏和泄露", "处理重要数据，应当明确数据安全责任人和管理机构，按照规定开展风险评估，并向有关主管部门报送风险评估报告", "法律法规规定的其他安全保护义务"]⟩
theorem rule_178da1c14f8d_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_178da1c14f8d_43.items[k]? = some s) (a : eligible e s) :
    review check_178da1c14f8d_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_178da1c14f8d_43 e k s h a
example : tests check_178da1c14f8d_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第二十三条（节选）　村民选举委员会在投票选举前，应当完成以下准备工作：（一）制定村民委员会选举的投票办法，经村民会议或者村民代表会议讨论通过后及时发布公告，并报乡镇换届选举指导机构备案；（二）在选举日的五日前公布投票的具体时间、地点和投票方式；（三）核实登记参加选举的村民人数，发放参选证，办理委托投票登记事宜；（四）提请村民会议或者村民代表会议表决通过监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单；（五）准备投票箱和选票，布置选举会场或者投票站；（六）公布写票方法和选举注意事项；（七）其他选举工作准备事项。
清单义务适用
-/
def check_6171613955d9_23 : Rule := ⟨.duty, "村民选举委员会在投票选举前，应当完成以下准备工作：", ["制定村民委员会选举的投票办法，经村民会议或者村民代表会议讨论通过后及时发布公告，并报乡镇换届选举指导机构备案", "在选举日的五日前公布投票的具体时间、地点和投票方式", "核实登记参加选举的村民人数，发放参选证，办理委托投票登记事宜", "提请村民会议或者村民代表会议表决通过监票人、计票人、唱票人、发票人、登记人和公共代写人等选举工作人员名单", "准备投票箱和选票，布置选举会场或者投票站", "公布写票方法和选举注意事项", "其他选举工作准备事项"]⟩
theorem rule_6171613955d9_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_6171613955d9_23.items[k]? = some s) (a : eligible e s) :
    review check_6171613955d9_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6171613955d9_23 e k s h a
example : tests check_6171613955d9_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第五条（节选）　县级以上人民政府司法行政部门主管本行政区域内的法治宣传教育工作，履行以下职责：（一）组织实施法治宣传教育规划；（二）指导、监督普法责任制落实；（三）指导、监督国家工作人员学法用法工作；（四）指导基层依法治理和法治创建工作；（五）指导社会主义法治文化建设工作；（六）组织开展涉外法治宣传教育工作；（七）总结推广法治宣传教育典型经验；（八）法律法规和本级人民政府确定的其他事项。
清单职责适用
-/
def check_6c35e2814077_5 : Rule := ⟨.responsibility, "县级以上人民政府司法行政部门主管本行政区域内的法治宣传教育工作，履行以下职责：", ["组织实施法治宣传教育规划", "指导、监督普法责任制落实", "指导、监督国家工作人员学法用法工作", "指导基层依法治理和法治创建工作", "指导社会主义法治文化建设工作", "组织开展涉外法治宣传教育工作", "总结推广法治宣传教育典型经验", "法律法规和本级人民政府确定的其他事项"]⟩
theorem rule_6c35e2814077_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_6c35e2814077_5.items[k]? = some s) (a : eligible e s) :
    review check_6c35e2814077_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_6c35e2814077_5 e k s h a
example : tests check_6c35e2814077_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第十一条（节选）　价格认定协助书应当包含下列内容：（一）价格认定机构的名称；（二）价格认定目的；（三）涉案财物的名称、数量、质量、规格、种类、型号、来源以及购置、建造、使用的时间及其他与该财物相关的情况；（四）价格内涵；（五）价格认定的基准日；（六）提供材料的名称、份数；（七）提出协助书的日期；（八）提出机关名称、联系地址、联系人、联系方式；（九）其他需要说明的事项。
清单义务适用
-/
def check_1aced5cf45ae_11 : Rule := ⟨.duty, "价格认定协助书应当包含下列内容：", ["价格认定机构的名称", "价格认定目的", "涉案财物的名称、数量、质量、规格、种类、型号、来源以及购置、建造、使用的时间及其他与该财物相关的情况", "价格内涵", "价格认定的基准日", "提供材料的名称、份数", "提出协助书的日期", "提出机关名称、联系地址、联系人、联系方式", "其他需要说明的事项"]⟩
theorem rule_1aced5cf45ae_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_1aced5cf45ae_11.items[k]? = some s) (a : eligible e s) :
    review check_1aced5cf45ae_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1aced5cf45ae_11 e k s h a
example : tests check_1aced5cf45ae_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第二十一条（节选）　任何组织或者个人不得实施下列妨碍依法从事电信设施建设的行为：（一）阻挠建设单位进出建设场所；（二）破坏或者封堵施工现场、道路，故意中断施工电源、水源；（三）擅自移动或者损坏施工现场的电信设备、线路、配套设施及相关器材；（四）法律法规规定的其他禁止行为。
清单禁止适用
-/
def check_2b94c47f8c63_21 : Rule := ⟨.prohibition, "任何组织或者个人不得实施下列妨碍依法从事电信设施建设的行为：", ["阻挠建设单位进出建设场所", "破坏或者封堵施工现场、道路，故意中断施工电源、水源", "擅自移动或者损坏施工现场的电信设备、线路、配套设施及相关器材", "法律法规规定的其他禁止行为"]⟩
theorem rule_2b94c47f8c63_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_2b94c47f8c63_21.items[k]? = some s) (a : eligible e s) :
    review check_2b94c47f8c63_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_2b94c47f8c63_21 e k s h a
example : tests check_2b94c47f8c63_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第二十三条（节选）　电信业务经营者应当加强对电信设施的管理和保护，落实安全保护措施，履行以下管理职责：（一）健全电信设施日常巡查、维护、检修制度，及时清理废旧设施；（二）健全电信设施安全分级保护、风险评估制度，落实电信设施的安全等级定级和安全保护评估；（三）制定电信设施事故应急预案和通信保障应急预案；（四）加强对公用电话终端等电信设施的维护，保障应急通信的需要；（五）按照国家有关规定在电信设施上或者其周围设置警示标志，修建围墙、栅栏等安全防护设施，并标明电信业务经营者和联系方式等信息；（六）与有关单位共同做好联防工作；（七）法律法规和国家规定的其他职责。
清单义务适用
-/
def check_2b94c47f8c63_23 : Rule := ⟨.duty, "电信业务经营者应当加强对电信设施的管理和保护，落实安全保护措施，履行以下管理职责：", ["健全电信设施日常巡查、维护、检修制度，及时清理废旧设施", "健全电信设施安全分级保护、风险评估制度，落实电信设施的安全等级定级和安全保护评估", "制定电信设施事故应急预案和通信保障应急预案", "加强对公用电话终端等电信设施的维护，保障应急通信的需要", "按照国家有关规定在电信设施上或者其周围设置警示标志，修建围墙、栅栏等安全防护设施，并标明电信业务经营者和联系方式等信息", "与有关单位共同做好联防工作", "法律法规和国家规定的其他职责"]⟩
theorem rule_2b94c47f8c63_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_2b94c47f8c63_23.items[k]? = some s) (a : eligible e s) :
    review check_2b94c47f8c63_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2b94c47f8c63_23 e k s h a
example : tests check_2b94c47f8c63_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十九条（节选）　电网企业应当履行以下义务：（一）加强对电网设施保护的宣传；（二）建立、健全安全生产管理和责任追究制度；（三）按照国家标准和技术规范对电网设施进行巡查、维护、维修；（四）落实防护措施，设立并维护电网设施安全警示标志和电网设施保护标志；（五）对重点输配电线路实行分段管护、定期巡查；（六）及时抢修故障、处理事故。
清单义务适用
-/
def check_24a561237054_29 : Rule := ⟨.duty, "电网企业应当履行以下义务：", ["加强对电网设施保护的宣传", "建立、健全安全生产管理和责任追究制度", "按照国家标准和技术规范对电网设施进行巡查、维护、维修", "落实防护措施，设立并维护电网设施安全警示标志和电网设施保护标志", "对重点输配电线路实行分段管护、定期巡查", "及时抢修故障、处理事故"]⟩
theorem rule_24a561237054_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_24a561237054_29.items[k]? = some s) (a : eligible e s) :
    review check_24a561237054_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_24a561237054_29 e k s h a
example : tests check_24a561237054_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第十八条（节选）　职工代表行使以下权利：（一）对本单位经营管理等情况有知情权、建议权、参与权和监督权；（二）在职工代表大会上有选举权、被选举权、表决权和评议权；（三）参加职工代表大会及其工作机构组织的各项活动；（四）对职工代表大会决议、决定落实情况，提案和意见建议办理情况，集体合同履行情况以及职工福利保障落实情况进行监督。
清单权利适用
-/
def check_90463e8bf2b2_18 : Rule := ⟨.right, "职工代表行使以下权利：", ["对本单位经营管理等情况有知情权、建议权、参与权和监督权", "在职工代表大会上有选举权、被选举权、表决权和评议权", "参加职工代表大会及其工作机构组织的各项活动", "对职工代表大会决议、决定落实情况，提案和意见建议办理情况，集体合同履行情况以及职工福利保障落实情况进行监督"]⟩
theorem rule_90463e8bf2b2_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_90463e8bf2b2_18.items[k]? = some s) (a : eligible e s) :
    review check_90463e8bf2b2_18 e (k+1) = resolve .right (e.acted s) :=
  applicable check_90463e8bf2b2_18 e k s h a
example : tests check_90463e8bf2b2_18 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第十九条（节选）　职工代表履行以下义务：（一）学习、宣传有关法律法规、政策和本单位规章制度；（二）征求、反映选举单位职工意见，及时向选举单位职工报告参加职工代表大会活动和履行职责的情况；（三）传达、执行职工代表大会通过的决议、决定；（四）做好职工代表大会交办的其他工作。
清单义务适用
-/
def check_90463e8bf2b2_19 : Rule := ⟨.duty, "职工代表履行以下义务：", ["学习、宣传有关法律法规、政策和本单位规章制度", "征求、反映选举单位职工意见，及时向选举单位职工报告参加职工代表大会活动和履行职责的情况", "传达、执行职工代表大会通过的决议、决定", "做好职工代表大会交办的其他工作"]⟩
theorem rule_90463e8bf2b2_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_90463e8bf2b2_19.items[k]? = some s) (a : eligible e s) :
    review check_90463e8bf2b2_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_90463e8bf2b2_19 e k s h a
example : tests check_90463e8bf2b2_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第二十一条（节选）　企业、事业单位、社会组织工会是职工代表大会的工作机构，承担职工代表大会的日常工作，履行以下职责：（一）负责职工代表大会的筹备和组织工作，与单位协商、提出职工代表大会的议题和日程建议，征集职工代表提案和意见建议，提出职工代表大会主席团成员候选人名单、专门委员会（小组）的设立方案和组成人选建议；（二）组织职工选举、补选、撤换或者罢免职工代表；（三）组织专门委员会（小组）和职工代表开展巡视、检查、调研和质询等活动，督促职工代表大会决议、决定的落实以及提案和意见建议的办理；（四）提名公司董事会、监事会中职工代表候选人；（五）推荐劳动模范、先进工作者和先进集体；（六）定期培训职工代表，组织职工代表学习法律法规、政策和职工民主管理知识；（七）组织开展职工代表述职和评议工作；（八）受理职工代表的申诉；（九）完成职工代表大会决定由工会办理的其他事项。
清单职责适用
-/
def check_90463e8bf2b2_21 : Rule := ⟨.responsibility, "企业、事业单位、社会组织工会是职工代表大会的工作机构，承担职工代表大会的日常工作，履行以下职责：", ["负责职工代表大会的筹备和组织工作，与单位协商、提出职工代表大会的议题和日程建议，征集职工代表提案和意见建议，提出职工代表大会主席团成员候选人名单、专门委员会（小组）的设立方案和组成人选建议", "组织职工选举、补选、撤换或者罢免职工代表", "组织专门委员会（小组）和职工代表开展巡视、检查、调研和质询等活动，督促职工代表大会决议、决定的落实以及提案和意见建议的办理", "提名公司董事会、监事会中职工代表候选人", "推荐劳动模范、先进工作者和先进集体", "定期培训职工代表，组织职工代表学习法律法规、政策和职工民主管理知识", "组织开展职工代表述职和评议工作", "受理职工代表的申诉", "完成职工代表大会决定由工会办理的其他事项"]⟩
theorem rule_90463e8bf2b2_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_90463e8bf2b2_21.items[k]? = some s) (a : eligible e s) :
    review check_90463e8bf2b2_21 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_90463e8bf2b2_21 e k s h a
example : tests check_90463e8bf2b2_21 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第十二条（节选）　用能单位应当采取下列节约能源措施：（一）严格执行国家、行业和本省制定的有关节约能源标准；（二）加强科学管理，优先采用清洁能源、可再生能源和节约能源新技术、新工艺，淘汰能耗高的用能产品、设备和生产工艺；（三）建立能源监测制度，实施能源消耗在线监测，配备和使用经依法检定合格的能源计量检测设备，定期对主要用能设备以及本单位的能源利用状况进行技术和经济分析。
清单义务适用
-/
def check_458f84237c09_12 : Rule := ⟨.duty, "用能单位应当采取下列节约能源措施：", ["严格执行国家、行业和本省制定的有关节约能源标准", "加强科学管理，优先采用清洁能源、可再生能源和节约能源新技术、新工艺，淘汰能耗高的用能产品、设备和生产工艺", "建立能源监测制度，实施能源消耗在线监测，配备和使用经依法检定合格的能源计量检测设备，定期对主要用能设备以及本单位的能源利用状况进行技术和经济分析"]⟩
theorem rule_458f84237c09_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_458f84237c09_12.items[k]? = some s) (a : eligible e s) :
    review check_458f84237c09_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_458f84237c09_12 e k s h a
example : tests check_458f84237c09_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第十六条（节选）　推荐列入非物质文化遗产代表性项目名录，应当向文化和旅游主管部门提交以下材料：（一）项目介绍，包括项目的名称、历史、现状和价值；（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；（三）保护要求，包括保护应当达到的目标和应当采取的措施、步骤、管理制度；（四）有助于说明项目的视听资料等材料。
清单义务适用
-/
def check_3ff8b573fae6_16 : Rule := ⟨.duty, "推荐列入非物质文化遗产代表性项目名录，应当向文化和旅游主管部门提交以下材料：", ["项目介绍，包括项目的名称、历史、现状和价值", "传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响", "保护要求，包括保护应当达到的目标和应当采取的措施、步骤、管理制度", "有助于说明项目的视听资料等材料"]⟩
theorem rule_3ff8b573fae6_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_3ff8b573fae6_16.items[k]? = some s) (a : eligible e s) :
    review check_3ff8b573fae6_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3ff8b573fae6_16 e k s h a
example : tests check_3ff8b573fae6_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十三条（节选）　报告应当重点包含下列内容：（一）本级预算执行和决算草案、财政政策执行和专项资金绩效，以及其他财政收支的审计情况；（二）审计查出的主要问题及其处理情况，以及审计查出的主要问题清单；（三）审计查出问题的主要原因分析及审计建议；（四）其他需要报告的重要情况。
清单义务适用
-/
def check_82d8b8c1f167_53 : Rule := ⟨.duty, "报告应当重点包含下列内容：", ["本级预算执行和决算草案、财政政策执行和专项资金绩效，以及其他财政收支的审计情况", "审计查出的主要问题及其处理情况，以及审计查出的主要问题清单", "审计查出问题的主要原因分析及审计建议", "其他需要报告的重要情况"]⟩
theorem rule_82d8b8c1f167_53 (e : Evidence) (k : Nat) (s : String)
    (h : check_82d8b8c1f167_53.items[k]? = some s) (a : eligible e s) :
    review check_82d8b8c1f167_53 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_82d8b8c1f167_53 e k s h a
example : tests check_82d8b8c1f167_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十六条（节选）　报告应当重点包含下列内容：（一）上一年度本级预算执行和其他财政收支审计查出问题的整改情况；（二）结合整改工作，被审计单位健全财务管理相关规章制度和建立长效机制的情况；（三）未完成整改的问题原因分析和进一步落实整改的措施及时限；（四）其他需要报告的重要情况。
清单义务适用
-/
def check_82d8b8c1f167_56 : Rule := ⟨.duty, "报告应当重点包含下列内容：", ["上一年度本级预算执行和其他财政收支审计查出问题的整改情况", "结合整改工作，被审计单位健全财务管理相关规章制度和建立长效机制的情况", "未完成整改的问题原因分析和进一步落实整改的措施及时限", "其他需要报告的重要情况"]⟩
theorem rule_82d8b8c1f167_56 (e : Evidence) (k : Nat) (s : String)
    (h : check_82d8b8c1f167_56.items[k]? = some s) (a : eligible e s) :
    review check_82d8b8c1f167_56 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_82d8b8c1f167_56 e k s h a
example : tests check_82d8b8c1f167_56 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
