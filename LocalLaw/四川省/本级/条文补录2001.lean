import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十八条（节选）　居民会议行使下列职权：（一）讨论决定本居住地区公益事业的年度计划和发展规划；（二）对居民委员会的工作实施监督，听取并讨论居民委员会的工作报告和财务收支情况报告；（三）决定居民委员会成员的撤换或补选；（四）讨论制定居民公约；（五）改变或撤销居民委员会不适当的决定；（六）讨论涉及本居住地区全体居民利益的其他事项。
清单职权适用
-/
def check_28a1b24ab163_28 : Rule := ⟨.power, "居民会议行使下列职权：", ["讨论决定本居住地区公益事业的年度计划和发展规划", "对居民委员会的工作实施监督，听取并讨论居民委员会的工作报告和财务收支情况报告", "决定居民委员会成员的撤换或补选", "讨论制定居民公约", "改变或撤销居民委员会不适当的决定", "讨论涉及本居住地区全体居民利益的其他事项"]⟩
theorem rule_28a1b24ab163_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_28a1b24ab163_28.items[k]? = some s) (a : eligible e s) :
    review check_28a1b24ab163_28 e (k+1) = resolve .power (e.acted s) :=
  applicable check_28a1b24ab163_28 e k s h a
example : tests check_28a1b24ab163_28 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十一条（节选）　凡教师及具有中专以上学历的毕业生到艰苦边远地区从事教育教学工作的，除享受当地教师有关待遇外，还享受以下优惠待遇：（一）在试用期间，享受试用期满后的定级工资待遇；（二）在同等条件下优先安排住房、子女就读就业。
清单权利适用
-/
def check_76e25cb8a3bc_21 : Rule := ⟨.right, "凡教师及具有中专以上学历的毕业生到艰苦边远地区从事教育教学工作的，除享受当地教师有关待遇外，还享受以下优惠待遇：", ["在试用期间，享受试用期满后的定级工资待遇", "在同等条件下优先安排住房、子女就读就业"]⟩
theorem rule_76e25cb8a3bc_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_76e25cb8a3bc_21.items[k]? = some s) (a : eligible e s) :
    review check_76e25cb8a3bc_21 e (k+1) = resolve .right (e.acted s) :=
  applicable check_76e25cb8a3bc_21 e k s h a
example : tests check_76e25cb8a3bc_21 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三十条（节选）　政府和社会应当采取下列措施丰富残疾人的精神文化生活：（一）组织和扶持残疾人开展群众性文化、体育、娱乐活动，培养残疾人文艺、体育人才；（二）广播电台、电视台开办残疾人专栏节目和手语节目；（三）鼓励和支持残疾人特需文化、体育产品的研发和供给以及残疾人题材文艺作品的创作。
清单义务适用
-/
def check_37f5db8a9828_30 : Rule := ⟨.duty, "政府和社会应当采取下列措施丰富残疾人的精神文化生活：", ["组织和扶持残疾人开展群众性文化、体育、娱乐活动，培养残疾人文艺、体育人才", "广播电台、电视台开办残疾人专栏节目和手语节目", "鼓励和支持残疾人特需文化、体育产品的研发和供给以及残疾人题材文艺作品的创作"]⟩
theorem rule_37f5db8a9828_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_37f5db8a9828_30.items[k]? = some s) (a : eligible e s) :
    review check_37f5db8a9828_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_37f5db8a9828_30 e k s h a
example : tests check_37f5db8a9828_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第六条（节选）　三星堆遗址保护管理机构负责三星堆遗址保护管理的具体工作，履行以下职责：（一）承担保护规划编制的相关工作并具体实施；（二）负责日常保护管理，进行日常监测、建立日志并定期维护；（三）编制应急预案并组织实施；（四）配合开展考古工作；（五）组织出土文物的征集、收藏工作；（六）组织开展展示利用、学术研究、宣传教育和交流合作；（七）对保护区域内的建设规划、项目提出意见；（八）建立健全保护管理的规章制度和档案资料；（九）其他与保护管理有关的工作。
清单职责适用
-/
def check_510d09dfe268_6 : Rule := ⟨.responsibility, "三星堆遗址保护管理机构负责三星堆遗址保护管理的具体工作，履行以下职责：", ["承担保护规划编制的相关工作并具体实施", "负责日常保护管理，进行日常监测、建立日志并定期维护", "编制应急预案并组织实施", "配合开展考古工作", "组织出土文物的征集、收藏工作", "组织开展展示利用、学术研究、宣传教育和交流合作", "对保护区域内的建设规划、项目提出意见", "建立健全保护管理的规章制度和档案资料", "其他与保护管理有关的工作"]⟩
theorem rule_510d09dfe268_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_510d09dfe268_6.items[k]? = some s) (a : eligible e s) :
    review check_510d09dfe268_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_510d09dfe268_6 e k s h a
example : tests check_510d09dfe268_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第四十二条（节选）　加强中医药对外交流与合作，推动中医药文化海外传播，可以采用以下方式：（一）支持建设中医药海外中心、国际合作基地和服务出口基地；（二）推动中医药医疗、教育、科研、文化等方面的对外合作；（三）鼓励中医药机构积极参与国际传统医学相关规则制定、中医中药国际标准制定；（四）其他中医药交流传播方式。
清单许可适用
-/
def check_269e820c5cf3_42 : Rule := ⟨.option, "加强中医药对外交流与合作，推动中医药文化海外传播，可以采用以下方式：", ["支持建设中医药海外中心、国际合作基地和服务出口基地", "推动中医药医疗、教育、科研、文化等方面的对外合作", "鼓励中医药机构积极参与国际传统医学相关规则制定、中医中药国际标准制定", "其他中医药交流传播方式"]⟩
theorem rule_269e820c5cf3_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_269e820c5cf3_42.items[k]? = some s) (a : eligible e s) :
    review check_269e820c5cf3_42 e (k+1) = resolve .option (e.acted s) :=
  applicable check_269e820c5cf3_42 e k s h a
example : tests check_269e820c5cf3_42 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第五条（节选）　乡、民族乡、镇人民代表大会主席团在筹备、召集和主持本级人民代表大会会议时，负责下列工作：（一）决定会议召开的日期并予以公布；（二）决定列席会议人员名单；（三）拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提请大会审议通过；（四）决定代表联名提出的议案是否列入大会会议议程；（五）依照法定程序确定本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单，提请大会进行选举；（六）依照法定程序确定本级人民代表大会代表资格审查委员会组成人员人选名单草案，提请大会进行表决；（七）决定对质询案的处理，将罢免案提请大会审议；（八）提出各项决议、决定草案，提请大会审议和表决；（九）其他依法应当由主席团负责的事项。
清单职责适用
-/
def check_f551fca05c1d_5 : Rule := ⟨.responsibility, "乡、民族乡、镇人民代表大会主席团在筹备、召集和主持本级人民代表大会会议时，负责下列工作：", ["决定会议召开的日期并予以公布", "决定列席会议人员名单", "拟定会议议程草案、会议选举办法草案、议案及建议、批评和意见处理办法草案，提请大会审议通过", "决定代表联名提出的议案是否列入大会会议议程", "依照法定程序确定本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单，提请大会进行选举", "依照法定程序确定本级人民代表大会代表资格审查委员会组成人员人选名单草案，提请大会进行表决", "决定对质询案的处理，将罢免案提请大会审议", "提出各项决议、决定草案，提请大会审议和表决", "其他依法应当由主席团负责的事项"]⟩
theorem rule_f551fca05c1d_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_f551fca05c1d_5.items[k]? = some s) (a : eligible e s) :
    review check_f551fca05c1d_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_f551fca05c1d_5 e k s h a
example : tests check_f551fca05c1d_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十二条（节选）　提请省人民代表大会常务委员会讨论、决定重大事项的议案或者报告，一般应当包括以下主要内容：（一）基本情况；（二）有关的法律、法规、规章、政策依据；（三）必要性、可行性等分析论证报告及说明、有关的统计数据；（四）主要分歧意见等；（五）省人民代表大会常务委员会认为应当提供的其他资料。
清单义务适用
-/
def check_efa39aeb7dc5_12 : Rule := ⟨.duty, "提请省人民代表大会常务委员会讨论、决定重大事项的议案或者报告，一般应当包括以下主要内容：", ["基本情况", "有关的法律、法规、规章、政策依据", "必要性、可行性等分析论证报告及说明、有关的统计数据", "主要分歧意见等", "省人民代表大会常务委员会认为应当提供的其他资料"]⟩
theorem rule_efa39aeb7dc5_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_efa39aeb7dc5_12.items[k]? = some s) (a : eligible e s) :
    review check_efa39aeb7dc5_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_efa39aeb7dc5_12 e k s h a
example : tests check_efa39aeb7dc5_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十七条（节选）　当事人在人民调解活动中承担下列义务：（一）如实陈述事实，提供证据；（二）遵守调解的相关规定和要求；（三）自觉履行调解协议。
清单义务适用
-/
def check_93e482a949c5_17 : Rule := ⟨.duty, "当事人在人民调解活动中承担下列义务：", ["如实陈述事实，提供证据", "遵守调解的相关规定和要求", "自觉履行调解协议"]⟩
theorem rule_93e482a949c5_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_93e482a949c5_17.items[k]? = some s) (a : eligible e s) :
    review check_93e482a949c5_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_93e482a949c5_17 e k s h a
example : tests check_93e482a949c5_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二十二条（节选）　调解协议书应当载明以下事项：（一）当事人的基本情况；（二）简要纠纷事实及争议事项；（三）当事人对解决纠纷的约定内容；（四）履行调解协议的方式、地点和期限。
清单义务适用
-/
def check_93e482a949c5_22 : Rule := ⟨.duty, "调解协议书应当载明以下事项：", ["当事人的基本情况", "简要纠纷事实及争议事项", "当事人对解决纠纷的约定内容", "履行调解协议的方式、地点和期限"]⟩
theorem rule_93e482a949c5_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_93e482a949c5_22.items[k]? = some s) (a : eligible e s) :
    review check_93e482a949c5_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_93e482a949c5_22 e k s h a
example : tests check_93e482a949c5_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第九条（节选）　经营者进行价格活动，应履行以下义务：（一）遵守价格法律、法规、规章；（二）执行政府定价和政府指导价，如实提供有关定价资料；（三）收购、销售商品和提供服务必须执行明码标价制度；（四）销售商品、提供服务，应当陈列样品或者公布质量标准，保证质量与价格相符；（五）建立内部价格管理制度，加强内部价格管理；（六）接受价格监督检查，如实提供价格监督检查所必需的账薄、单据、凭证、文件以及有关资料。
清单义务适用
-/
def check_b18bf3acba7a_9 : Rule := ⟨.duty, "经营者进行价格活动，应履行以下义务：", ["遵守价格法律、法规、规章", "执行政府定价和政府指导价，如实提供有关定价资料", "收购、销售商品和提供服务必须执行明码标价制度", "销售商品、提供服务，应当陈列样品或者公布质量标准，保证质量与价格相符", "建立内部价格管理制度，加强内部价格管理", "接受价格监督检查，如实提供价格监督检查所必需的账薄、单据、凭证、文件以及有关资料"]⟩
theorem rule_b18bf3acba7a_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_b18bf3acba7a_9.items[k]? = some s) (a : eligible e s) :
    review check_b18bf3acba7a_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b18bf3acba7a_9 e k s h a
example : tests check_b18bf3acba7a_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第二十二条（节选）　县级以上国家农业机械化推广机构应当履行下列职责：（一）负责农业机械化新装备、新技术的引进、试验、示范、推广；（二）参与制定农业机械化有关政策、规划、计划、标准、需求清单，并组织实施；（三）参与农业机械化新装备中试熟化、验证应用；（四）组织开展农业机械化政策宣传、技术指导、教育培训、服务咨询、标准宣传贯彻，普及农业和农业机械化科学知识；（五）搜集、整理、传递农业机械化科学技术信息；（六）对下级农业机械化推广机构实行业务指导；（七）法律、法规规定的其他职责。
清单义务适用
-/
def check_bd4995be051a_22 : Rule := ⟨.duty, "县级以上国家农业机械化推广机构应当履行下列职责：", ["负责农业机械化新装备、新技术的引进、试验、示范、推广", "参与制定农业机械化有关政策、规划、计划、标准、需求清单，并组织实施", "参与农业机械化新装备中试熟化、验证应用", "组织开展农业机械化政策宣传、技术指导、教育培训、服务咨询、标准宣传贯彻，普及农业和农业机械化科学知识", "搜集、整理、传递农业机械化科学技术信息", "对下级农业机械化推广机构实行业务指导", "法律、法规规定的其他职责"]⟩
theorem rule_bd4995be051a_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_bd4995be051a_22.items[k]? = some s) (a : eligible e s) :
    review check_bd4995be051a_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bd4995be051a_22 e k s h a
example : tests check_bd4995be051a_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第三十三条（节选）　县级以上地方人民政府农业主管部门所属的种子管理机构应当采取以下措施促进本行政区域种业发展：（一）根据本行政区域农业生产发展需要，进行新品种田间展示、示范，适时发布展示、示范结果；（二）对本行政区域种植品种的安全性进行监测，并及时发布预警公告；（三）推进种子生产基地建设；（四）开展种子法律法规宣传和种子从业人员培训工作。
清单义务适用
-/
def check_8eec834cef52_33 : Rule := ⟨.duty, "县级以上地方人民政府农业主管部门所属的种子管理机构应当采取以下措施促进本行政区域种业发展：", ["根据本行政区域农业生产发展需要，进行新品种田间展示、示范，适时发布展示、示范结果", "对本行政区域种植品种的安全性进行监测，并及时发布预警公告", "推进种子生产基地建设", "开展种子法律法规宣传和种子从业人员培训工作"]⟩
theorem rule_8eec834cef52_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_8eec834cef52_33.items[k]? = some s) (a : eligible e s) :
    review check_8eec834cef52_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8eec834cef52_33 e k s h a
example : tests check_8eec834cef52_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第十条（节选）　劳动保障监察员履行职责时，行使下列职权：（一）了解执行劳动和社会保障法律、法规的情况；（二）查阅、记录、拍摄、复制被检查单位的有关资料，询问有关人员；（三）依照有关规定下达监察文书。
清单职权适用
-/
def check_30f10677ce82_10 : Rule := ⟨.power, "劳动保障监察员履行职责时，行使下列职权：", ["了解执行劳动和社会保障法律、法规的情况", "查阅、记录、拍摄、复制被检查单位的有关资料，询问有关人员", "依照有关规定下达监察文书"]⟩
theorem rule_30f10677ce82_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_30f10677ce82_10.items[k]? = some s) (a : eligible e s) :
    review check_30f10677ce82_10 e (k+1) = resolve .power (e.acted s) :=
  applicable check_30f10677ce82_10 e k s h a
example : tests check_30f10677ce82_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第七条（节选）　国有古籍收藏单位应当履行以下职责：（一）建立健全古籍保护管理制度、古籍工作档案，做好相关工作；（二）加强古籍安全管理，配备防火、防盗、防洪、防破坏等设施设备并定期维护；（三）加强古籍预防性保护，建设古籍专业库房，配备保护设备与监测系统，通过杀虫、防霉、防酸化等综合性保护手段保护古籍；（四）加强古籍抢救性保护，通过修复、数字化、再造等手段，加强对濒危、珍贵、特色古籍的抢救性保护；（五）明确承担古籍保护利用工作的专业人员，为古籍保护利用提供必要的经费和物质支持；（六）开展古籍普查、征集、登记、保护、修复、阅览服务、研究利用、宣传教育等工作；（七）法律、法规规定的其他应当履行的职责。
清单义务适用
-/
def check_6e8a1f28d88d_7 : Rule := ⟨.duty, "国有古籍收藏单位应当履行以下职责：", ["建立健全古籍保护管理制度、古籍工作档案，做好相关工作", "加强古籍安全管理，配备防火、防盗、防洪、防破坏等设施设备并定期维护", "加强古籍预防性保护，建设古籍专业库房，配备保护设备与监测系统，通过杀虫、防霉、防酸化等综合性保护手段保护古籍", "加强古籍抢救性保护，通过修复、数字化、再造等手段，加强对濒危、珍贵、特色古籍的抢救性保护", "明确承担古籍保护利用工作的专业人员，为古籍保护利用提供必要的经费和物质支持", "开展古籍普查、征集、登记、保护、修复、阅览服务、研究利用、宣传教育等工作", "法律、法规规定的其他应当履行的职责"]⟩
theorem rule_6e8a1f28d88d_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_6e8a1f28d88d_7.items[k]? = some s) (a : eligible e s) :
    review check_6e8a1f28d88d_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6e8a1f28d88d_7 e k s h a
example : tests check_6e8a1f28d88d_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第二十七条（节选）　嘉陵江流域地方各级人民政府及其有关部门，应当依法公开以下生态环境保护相关信息：（一）生态环境质量状况；（二）生态环境保护相关规划、水功能区划以及相应的水环境质量标准、水污染物排放标准及总量控制指标；（三）河湖名录、河湖长名单、河湖长制工作相关信息等；（四）生态环境监测情况，重点排污单位监测及不定期抽查、检查、明察暗访等情况；（五）排污口设置、更新情况；（六）突发生态环境事件及应对情况；（七）环境行政许可、行政处罚、行政强制等行政执法情况；（八）环境违法者名单及环境违法典型案例；（九）企业事业单位和其他生产经营者环境违法情况；（十）环境保护督察情况；（十一）饮用水安全状况信息；（十二）环境质量目标责任和考核评价情况；（十三）举报电话、网址、电子邮箱等途径，受理范围以及处理结果；（十四）法律、法规规定的其他应当公开的信息。
清单义务适用
-/
def check_2776517efd7d_27 : Rule := ⟨.duty, "嘉陵江流域地方各级人民政府及其有关部门，应当依法公开以下生态环境保护相关信息：", ["生态环境质量状况", "生态环境保护相关规划、水功能区划以及相应的水环境质量标准、水污染物排放标准及总量控制指标", "河湖名录、河湖长名单、河湖长制工作相关信息等", "生态环境监测情况，重点排污单位监测及不定期抽查、检查、明察暗访等情况", "排污口设置、更新情况", "突发生态环境事件及应对情况", "环境行政许可、行政处罚、行政强制等行政执法情况", "环境违法者名单及环境违法典型案例", "企业事业单位和其他生产经营者环境违法情况", "环境保护督察情况", "饮用水安全状况信息", "环境质量目标责任和考核评价情况", "举报电话、网址、电子邮箱等途径，受理范围以及处理结果", "法律、法规规定的其他应当公开的信息"]⟩
theorem rule_2776517efd7d_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_2776517efd7d_27.items[k]? = some s) (a : eligible e s) :
    review check_2776517efd7d_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2776517efd7d_27 e k s h a
example : tests check_2776517efd7d_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十二条（节选）　对严格管控类农用地地块，县级以上地方人民政府农业农村、林业草原主管部门应当采取下列风险管控措施：（一）提出划定特定农产品禁止生产区域的建议，报本级人民政府批准后实施；（二）按照规定开展土壤和农产品协同监测与评价；（三）鼓励采取调整种植结构或者实行退耕还林还草、退耕还湿、轮作休耕、轮牧休牧等措施；（四）对农民、农民专业合作社及其他农业生产经营主体进行技术指导和培训；（五）其他风险管控措施。
清单义务适用
-/
def check_bc2c28dcaf05_42 : Rule := ⟨.duty, "对严格管控类农用地地块，县级以上地方人民政府农业农村、林业草原主管部门应当采取下列风险管控措施：", ["提出划定特定农产品禁止生产区域的建议，报本级人民政府批准后实施", "按照规定开展土壤和农产品协同监测与评价", "鼓励采取调整种植结构或者实行退耕还林还草、退耕还湿、轮作休耕、轮牧休牧等措施", "对农民、农民专业合作社及其他农业生产经营主体进行技术指导和培训", "其他风险管控措施"]⟩
theorem rule_bc2c28dcaf05_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_bc2c28dcaf05_42.items[k]? = some s) (a : eligible e s) :
    review check_bc2c28dcaf05_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bc2c28dcaf05_42 e k s h a
example : tests check_bc2c28dcaf05_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第十七条（节选）　责任人应当履行以下责任：（一）建立健全责任区综合治理相关制度；（二）指定专门机构、人员负责责任区综合治理具体工作；（三）配备、完善和维护环卫等相关设施；（四）建立日常保洁队伍或者安排保洁人员，保证责任区容貌秩序、环境卫生达到有关标准。
清单义务适用
-/
def check_3b3cf57934b0_17 : Rule := ⟨.duty, "责任人应当履行以下责任：", ["建立健全责任区综合治理相关制度", "指定专门机构、人员负责责任区综合治理具体工作", "配备、完善和维护环卫等相关设施", "建立日常保洁队伍或者安排保洁人员，保证责任区容貌秩序、环境卫生达到有关标准"]⟩
theorem rule_3b3cf57934b0_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_3b3cf57934b0_17.items[k]? = some s) (a : eligible e s) :
    review check_3b3cf57934b0_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3b3cf57934b0_17 e k s h a
example : tests check_3b3cf57934b0_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十五条（节选）　编制城市、镇总体规划应当包括以下强制性内容：（一）城市、镇规划区范围；（二）城市、镇域内应当控制开发的地域。
清单义务适用
-/
def check_8797dac80494_15 : Rule := ⟨.duty, "编制城市、镇总体规划应当包括以下强制性内容：", ["城市、镇规划区范围", "城市、镇域内应当控制开发的地域"]⟩
theorem rule_8797dac80494_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_8797dac80494_15.items[k]? = some s) (a : eligible e s) :
    review check_8797dac80494_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8797dac80494_15 e k s h a
example : tests check_8797dac80494_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十六条（节选）　乡规划应当包括以下基本内容：（一）经济社会发展目标与产业布局；（二）空间利用布局与管制；（三）居民点布局；（四）交通系统；（五）供水及能源工程；（六）环境卫生治理；（七）公共设施；（八）防灾减灾；（九）历史文化和特色景观资源保护。
清单义务适用
-/
def check_8797dac80494_16 : Rule := ⟨.duty, "乡规划应当包括以下基本内容：", ["经济社会发展目标与产业布局", "空间利用布局与管制", "居民点布局", "交通系统", "供水及能源工程", "环境卫生治理", "公共设施", "防灾减灾", "历史文化和特色景观资源保护"]⟩
theorem rule_8797dac80494_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_8797dac80494_16.items[k]? = some s) (a : eligible e s) :
    review check_8797dac80494_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8797dac80494_16 e k s h a
example : tests check_8797dac80494_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十七条（节选）　村规划应当包括以下基本内容：（一）性质、规模、发展方向、空间布局和风貌控制要求；（二）主导产业布局；（三）规模种养殖业用地布局及配套设施；（四）公共服务、道路交通等基础设施建设标准、用地布局；（五）给水、排水、供电、通信等工程设施及其管线走向、敷设方式；（六）垃圾、污水处理，垃圾收集点、公厕等环境卫生设施布局；（七）防洪、抗震、避险、地质灾害防护设施布局，适建、限建、禁建区域；（八）基础设施与公共服务设施配建标准，建设用地标准、宅基地标准、用地规模；（九）分期建设时序，近期建设的基础设施与公共服务设施投资估算。
清单义务适用
-/
def check_8797dac80494_17 : Rule := ⟨.duty, "村规划应当包括以下基本内容：", ["性质、规模、发展方向、空间布局和风貌控制要求", "主导产业布局", "规模种养殖业用地布局及配套设施", "公共服务、道路交通等基础设施建设标准、用地布局", "给水、排水、供电、通信等工程设施及其管线走向、敷设方式", "垃圾、污水处理，垃圾收集点、公厕等环境卫生设施布局", "防洪、抗震、避险、地质灾害防护设施布局，适建、限建、禁建区域", "基础设施与公共服务设施配建标准，建设用地标准、宅基地标准、用地规模", "分期建设时序，近期建设的基础设施与公共服务设施投资估算"]⟩
theorem rule_8797dac80494_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_8797dac80494_17.items[k]? = some s) (a : eligible e s) :
    review check_8797dac80494_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8797dac80494_17 e k s h a
example : tests check_8797dac80494_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二十八条（节选）　在本省大气污染防治重点区域内可以实行下列大气污染防治措施：（一）实施大气污染物特别排放限值或者更严格的大气污染物排放标准；（二）禁止新增化工园区；（三）禁止新增钢铁、焦化、电解铝、铸造、水泥和平板玻璃等产能；（四）禁止新建、扩建高污染燃料燃用设施设备；（五）法律、法规规定的其他大气污染防治措施。
清单许可适用
-/
def check_f8489137bad8_28 : Rule := ⟨.option, "在本省大气污染防治重点区域内可以实行下列大气污染防治措施：", ["实施大气污染物特别排放限值或者更严格的大气污染物排放标准", "禁止新增化工园区", "禁止新增钢铁、焦化、电解铝、铸造、水泥和平板玻璃等产能", "禁止新建、扩建高污染燃料燃用设施设备", "法律、法规规定的其他大气污染防治措施"]⟩
theorem rule_f8489137bad8_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_f8489137bad8_28.items[k]? = some s) (a : eligible e s) :
    review check_f8489137bad8_28 e (k+1) = resolve .option (e.acted s) :=
  applicable check_f8489137bad8_28 e k s h a
example : tests check_f8489137bad8_28 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第十八条（节选）　教育行政部门指导学校建立健全协同育人机制，强化与家庭、社会密切沟通协作，具体履行以下职责：（一）推动学校将家庭教育指导服务纳入工作计划，提升教师家庭教育指导能力；（二）将学校家庭社会协同育人工作、家庭教育指导服务工作纳入教育督导范围，依法实施督导；（三）支持师范院校和有条件的高等学校设置家庭教育相关学科专业，开设家庭教育相关课程，培养家庭教育服务专业人才，开展家庭教育研究；（四）其他应当承担的家庭教育指导服务工作日常事务。
清单职责适用
-/
def check_d190300b76ac_18 : Rule := ⟨.responsibility, "教育行政部门指导学校建立健全协同育人机制，强化与家庭、社会密切沟通协作，具体履行以下职责：", ["推动学校将家庭教育指导服务纳入工作计划，提升教师家庭教育指导能力", "将学校家庭社会协同育人工作、家庭教育指导服务工作纳入教育督导范围，依法实施督导", "支持师范院校和有条件的高等学校设置家庭教育相关学科专业，开设家庭教育相关课程，培养家庭教育服务专业人才，开展家庭教育研究", "其他应当承担的家庭教育指导服务工作日常事务"]⟩
theorem rule_d190300b76ac_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_d190300b76ac_18.items[k]? = some s) (a : eligible e s) :
    review check_d190300b76ac_18 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d190300b76ac_18 e k s h a
example : tests check_d190300b76ac_18 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第十九条（节选）　妇联发挥妇女在弘扬中华民族家庭美德、树立良好家风等方面的独特作用，具体履行以下职责：（一）组织开展家庭教育宣传、培训，普及家庭教育知识；（二）通过家庭教育指导机构、社区家长学校、文明家庭建设等多种渠道组织开展家庭教育实践活动，提供家庭教育指导服务；（三）其他应当承担的家庭教育指导服务工作日常事务。
清单职责适用
-/
def check_d190300b76ac_19 : Rule := ⟨.responsibility, "妇联发挥妇女在弘扬中华民族家庭美德、树立良好家风等方面的独特作用，具体履行以下职责：", ["组织开展家庭教育宣传、培训，普及家庭教育知识", "通过家庭教育指导机构、社区家长学校、文明家庭建设等多种渠道组织开展家庭教育实践活动，提供家庭教育指导服务", "其他应当承担的家庭教育指导服务工作日常事务"]⟩
theorem rule_d190300b76ac_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_d190300b76ac_19.items[k]? = some s) (a : eligible e s) :
    review check_d190300b76ac_19 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d190300b76ac_19 e k s h a
example : tests check_d190300b76ac_19 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第三条（节选）　人大街道工委主要负责下列工作：（一）宣传贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定；（二）联系街道辖区内的各级人民代表大会代表，建设和管理代表联络站等代表履职平台，为街道辖区内的各级人民代表大会代表执行代表职务提供服务保障；（三）服务保障市辖区、不设区的市人民代表大会代表做好人民代表大会会议期间的工作、参加闭会期间的活动，协助代表提出议案或者建议、批评和意见；（四）根据常务委员会的安排，组织街道辖区内的市辖区、不设区的市人民代表大会代表，围绕经济社会发展、基层民主法治建设和关系群众切身利益、社会普遍关注的问题，以及列入常务委员会会议审议的议题，开展视察和专题调研等活动，并向常务委员会提出意见和建议；（五）根据常务委员会的安排，组织街道辖区内的市辖区、不设区的市人民代表大会代表，听取街道办事处关于承办公共服务、公共管理、公共安全等工作以及依法履行综合管理、统筹协调、应急处置和行政执法等职责的情况报告；（六）根据常务委员会的安排，组织街道辖区内的市辖区、不设区的市人民代表大会代表对法律、法规的实施情况开展检查，参加立法调研等活动；（七）根据常务委员会的安排，定期组织街道辖区内的市辖区、不设区的市人民代表大会代表开展联系选民、向原选区选民报告履职情况等活动，建立代表履职档案；（八）根据常务委员会的安排，组织街道辖区内的市辖区、不设区的市人民代表大会代表参加履职学习培训；（九）听取和反映各级人民代表大会代表和群众的建议、批评和意见，协调和督促涉及所在街道工作的建议、批评和意见的办理；（十）指导街道辖区内群众有序参与民主管理；（十一）协助常务委员会做好街道辖区内的市辖区、不设区的市人民代表大会代表的选举、罢免等有关工作；（十二）办理常务委员会交办的其他工作。
清单职责适用
-/
def check_ea068b789041_3 : Rule := ⟨.responsibility, "人大街道工委主要负责下列工作：", ["宣传贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定", "联系街道辖区内的各级人民代表大会代表，建设和管理代表联络站等代表履职平台，为街道辖区内的各级人民代表大会代表执行代表职务提供服务保障", "服务保障市辖区、不设区的市人民代表大会代表做好人民代表大会会议期间的工作、参加闭会期间的活动，协助代表提出议案或者建议、批评和意见", "根据常务委员会的安排，组织街道辖区内的市辖区、不设区的市人民代表大会代表，围绕经济社会发展、基层民主法治建设和关系群众切身利益、社会普遍关注的问题，以及列入常务委员会会议审议的议题，开展视察和专题调研等活动，并向常务委员会提出意见和建议", "根据常务委员会的安排，组织街道辖区内的市辖区、不设区的市人民代表大会代表，听取街道办事处关于承办公共服务、公共管理、公共安全等工作以及依法履行综合管理、统筹协调、应急处置和行政执法等职责的情况报告", "根据常务委员会的安排，组织街道辖区内的市辖区、不设区的市人民代表大会代表对法律、法规的实施情况开展检查，参加立法调研等活动", "根据常务委员会的安排，定期组织街道辖区内的市辖区、不设区的市人民代表大会代表开展联系选民、向原选区选民报告履职情况等活动，建立代表履职档案", "根据常务委员会的安排，组织街道辖区内的市辖区、不设区的市人民代表大会代表参加履职学习培训", "听取和反映各级人民代表大会代表和群众的建议、批评和意见，协调和督促涉及所在街道工作的建议、批评和意见的办理", "指导街道辖区内群众有序参与民主管理", "协助常务委员会做好街道辖区内的市辖区、不设区的市人民代表大会代表的选举、罢免等有关工作", "办理常务委员会交办的其他工作"]⟩
theorem rule_ea068b789041_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_ea068b789041_3.items[k]? = some s) (a : eligible e s) :
    review check_ea068b789041_3 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_ea068b789041_3 e k s h a
example : tests check_ea068b789041_3 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十条（节选）　建设工程勘察、设计单位应当在其资质等级许可的范围内承揽业务，并不得从事下列活动：（一）伪造、涂改、转让、出租、出借建设工程勘察、设计资质证书；（二）租用、借用建设工程勘察、设计注册执业人员的注册执业证书和执业印章；（三）以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计业务；（四）允许其他单位或者个人以本单位的名义承揽建设工程勘察、设计业务；（五）法律、行政法规规定的其他违法行为。
清单禁止适用
-/
def check_0173abf23bc5_10 : Rule := ⟨.prohibition, "建设工程勘察、设计单位应当在其资质等级许可的范围内承揽业务，并不得从事下列活动：", ["伪造、涂改、转让、出租、出借建设工程勘察、设计资质证书", "租用、借用建设工程勘察、设计注册执业人员的注册执业证书和执业印章", "以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计业务", "允许其他单位或者个人以本单位的名义承揽建设工程勘察、设计业务", "法律、行政法规规定的其他违法行为"]⟩
theorem rule_0173abf23bc5_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_0173abf23bc5_10.items[k]? = some s) (a : eligible e s) :
    review check_0173abf23bc5_10 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_0173abf23bc5_10 e k s h a
example : tests check_0173abf23bc5_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十一条（节选）　建设工程勘察、设计注册执业人员应当在其注册执业证书规定的执业范围内从事勘察、设计活动，并不得从事下列活动：（一）伪造、涂改、转让、出租、出借建设工程勘察、设计注册执业证书和执业印章；（二）超越其所在单位的建设工程勘察、设计资质等级和业务范围执业；（三）未受聘于建设工程勘察、设计单位而从事建设工程勘察、设计活动；（四）同时受聘于两个以上建设工程勘察、设计单位；（五）法律、行政法规规定的其他违法行为。
清单禁止适用
-/
def check_0173abf23bc5_11 : Rule := ⟨.prohibition, "建设工程勘察、设计注册执业人员应当在其注册执业证书规定的执业范围内从事勘察、设计活动，并不得从事下列活动：", ["伪造、涂改、转让、出租、出借建设工程勘察、设计注册执业证书和执业印章", "超越其所在单位的建设工程勘察、设计资质等级和业务范围执业", "未受聘于建设工程勘察、设计单位而从事建设工程勘察、设计活动", "同时受聘于两个以上建设工程勘察、设计单位", "法律、行政法规规定的其他违法行为"]⟩
theorem rule_0173abf23bc5_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_0173abf23bc5_11.items[k]? = some s) (a : eligible e s) :
    review check_0173abf23bc5_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_0173abf23bc5_11 e k s h a
example : tests check_0173abf23bc5_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十条（节选）　志愿者享有以下权利：（一）根据自己的意愿和时间、能力等条件，选择参加志愿服务活动；（二）获得与所从事的志愿服务活动相关的教育和培训；（三）获得志愿服务的真实、准确、完整的信息；（四）获得与所从事的志愿服务活动相关的必要条件和保障；（五）向志愿服务活动的组织者提出意见和建议；（六）依法享有的其他权利。
清单权利适用
-/
def check_1daca8618902_10 : Rule := ⟨.right, "志愿者享有以下权利：", ["根据自己的意愿和时间、能力等条件，选择参加志愿服务活动", "获得与所从事的志愿服务活动相关的教育和培训", "获得志愿服务的真实、准确、完整的信息", "获得与所从事的志愿服务活动相关的必要条件和保障", "向志愿服务活动的组织者提出意见和建议", "依法享有的其他权利"]⟩
theorem rule_1daca8618902_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_1daca8618902_10.items[k]? = some s) (a : eligible e s) :
    review check_1daca8618902_10 e (k+1) = resolve .right (e.acted s) :=
  applicable check_1daca8618902_10 e k s h a
example : tests check_1daca8618902_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第十七条（节选）　申请人享有以下权利：（一）政务服务事项咨询、申请；（二）办理进程及结果查询；（三）对政务服务部门和政务服务管理机构及其工作人员工作进行监督、评议，提出意见、建议、投诉和举报；（四）对政务服务部门作出的行政决定有异议的，可以依法申请行政复议或者提起行政诉讼。
清单权利适用
-/
def check_30b9508c6962_17 : Rule := ⟨.right, "申请人享有以下权利：", ["政务服务事项咨询、申请", "办理进程及结果查询", "对政务服务部门和政务服务管理机构及其工作人员工作进行监督、评议，提出意见、建议、投诉和举报", "对政务服务部门作出的行政决定有异议的，可以依法申请行政复议或者提起行政诉讼"]⟩
theorem rule_30b9508c6962_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_30b9508c6962_17.items[k]? = some s) (a : eligible e s) :
    review check_30b9508c6962_17 e (k+1) = resolve .right (e.acted s) :=
  applicable check_30b9508c6962_17 e k s h a
example : tests check_30b9508c6962_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二十七条（节选）　县级以上地方人民政府应当采取下列措施扶持林木种业发展：（一）建立对林木种质资源调查及收集保存、林木品种选育、林木种子储备、林木种子保供繁育等长期稳定的投入渠道；（二）结合实际建立林木良种补助制度；（三）支持推广使用高效安全的林木种子生产机械，对符合农机具购置补贴范围的林木种子生产机械按照国家有关规定给予购置补贴；（四）引导金融机构、社会资本等支持林木种业发展；（五）其他有利于林木种业发展的措施。
清单义务适用
-/
def check_87c33af3c91a_27 : Rule := ⟨.duty, "县级以上地方人民政府应当采取下列措施扶持林木种业发展：", ["建立对林木种质资源调查及收集保存、林木品种选育、林木种子储备、林木种子保供繁育等长期稳定的投入渠道", "结合实际建立林木良种补助制度", "支持推广使用高效安全的林木种子生产机械，对符合农机具购置补贴范围的林木种子生产机械按照国家有关规定给予购置补贴", "引导金融机构、社会资本等支持林木种业发展", "其他有利于林木种业发展的措施"]⟩
theorem rule_87c33af3c91a_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_87c33af3c91a_27.items[k]? = some s) (a : eligible e s) :
    review check_87c33af3c91a_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87c33af3c91a_27 e k s h a
example : tests check_87c33af3c91a_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二十八条（节选）　县级以上地方人民政府林业草原主管部门应当开展下列林木种子服务工作：（一）宣传林木种子法律法规，普及相关科学技术知识；（二）发布林木种子科技研发、生产经营、市场动态等信息；（三）提供林木种子相关技术咨询，组织专业培训；（四）引导林木种子生产者、经营者开展标准化生产和规模经营；（五）其他林木种子服务工作。
清单义务适用
-/
def check_87c33af3c91a_28 : Rule := ⟨.duty, "县级以上地方人民政府林业草原主管部门应当开展下列林木种子服务工作：", ["宣传林木种子法律法规，普及相关科学技术知识", "发布林木种子科技研发、生产经营、市场动态等信息", "提供林木种子相关技术咨询，组织专业培训", "引导林木种子生产者、经营者开展标准化生产和规模经营", "其他林木种子服务工作"]⟩
theorem rule_87c33af3c91a_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_87c33af3c91a_28.items[k]? = some s) (a : eligible e s) :
    review check_87c33af3c91a_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87c33af3c91a_28 e k s h a
example : tests check_87c33af3c91a_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十三条（节选）　船舶航行、停泊和作业时严禁下列行为：（一）在超载、超拖、超宽、超高等状况下航行；（二）在能见度不良的状况下航行；（三）在非夜航航段夜航；（四）在停航封渡、富裕水深不足或者对航道水文情况不明的状况下冒险航行；（五）在船舶技术状况不良或者必备工属具配备不齐的状况下航行；（六）在禁止抛锚、停泊的水域内抛锚、停泊；（七）在控制航段内追越或者进行编队、解队作业；（八）其他有碍船舶安全航行的情形。
清单禁止适用
-/
def check_034771c40f9d_23 : Rule := ⟨.prohibition, "船舶航行、停泊和作业时严禁下列行为：", ["在超载、超拖、超宽、超高等状况下航行", "在能见度不良的状况下航行", "在非夜航航段夜航", "在停航封渡、富裕水深不足或者对航道水文情况不明的状况下冒险航行", "在船舶技术状况不良或者必备工属具配备不齐的状况下航行", "在禁止抛锚、停泊的水域内抛锚、停泊", "在控制航段内追越或者进行编队、解队作业", "其他有碍船舶安全航行的情形"]⟩
theorem rule_034771c40f9d_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_034771c40f9d_23.items[k]? = some s) (a : eligible e s) :
    review check_034771c40f9d_23 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_034771c40f9d_23 e k s h a
example : tests check_034771c40f9d_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第三十二条（节选）　船舶航行必须具备以下条件：（一）持有有效的船舶检验证书、船舶国籍证书和其他法定证件；（二）按国家和省的规定配备有相应的船员；（三）船舶技术状况良好，通讯、信号、导航、应急等设施和其他设备齐全有效；（四）按国家规定必须投保船舶险的船舶应持有保险文书或证明文件；（五）符合其他适航规定。
清单义务适用
-/
def check_5395ba9b949f_32 : Rule := ⟨.duty, "船舶航行必须具备以下条件：", ["持有有效的船舶检验证书、船舶国籍证书和其他法定证件", "按国家和省的规定配备有相应的船员", "船舶技术状况良好，通讯、信号、导航、应急等设施和其他设备齐全有效", "按国家规定必须投保船舶险的船舶应持有保险文书或证明文件", "符合其他适航规定"]⟩
theorem rule_5395ba9b949f_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_5395ba9b949f_32.items[k]? = some s) (a : eligible e s) :
    review check_5395ba9b949f_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5395ba9b949f_32 e k s h a
example : tests check_5395ba9b949f_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十五条（节选）　负有水生态环境保护监督管理职责的部门，应当依法公开以下环境信息：（一）水生态环境质量标准、水污染物排放标准；（二）重点排污单位水污染物监测及不定期抽查、检查、明察暗访等情况；（三）水生态环境质量状况；（四）省控、市控监测点位分布及水质监测状况；（五）排污口更新情况；（六）突发水生态环境污染事件及应对情况；（七）饮用水安全状况信息；（八）水生态环境行政许可、行政处罚、行政强制等情况；（九）水生态环境质量目标责任和考核评价情况；（十）举报电话、网址、电子邮箱等途径，受理范围以及处理结果；（十一）法律法规规定的其他应当公开的信息。
清单义务适用
-/
def check_faf4e3e98b56_25 : Rule := ⟨.duty, "负有水生态环境保护监督管理职责的部门，应当依法公开以下环境信息：", ["水生态环境质量标准、水污染物排放标准", "重点排污单位水污染物监测及不定期抽查、检查、明察暗访等情况", "水生态环境质量状况", "省控、市控监测点位分布及水质监测状况", "排污口更新情况", "突发水生态环境污染事件及应对情况", "饮用水安全状况信息", "水生态环境行政许可、行政处罚、行政强制等情况", "水生态环境质量目标责任和考核评价情况", "举报电话、网址、电子邮箱等途径，受理范围以及处理结果", "法律法规规定的其他应当公开的信息"]⟩
theorem rule_faf4e3e98b56_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_faf4e3e98b56_25.items[k]? = some s) (a : eligible e s) :
    review check_faf4e3e98b56_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_faf4e3e98b56_25 e k s h a
example : tests check_faf4e3e98b56_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第十二条（节选）　县级以上地方人民政府消防救援部门应当履行下列消防工作职责：（一）依法实施消防安全综合监管，推动落实消防安全责任制；（二）实施消防监督检查，督促整改火灾隐患，查处消防安全违法行为；（三）负责调查火灾原因，按照规定开展火灾事故调查处理；（四）负责政府专职消防队建设管理、力量调度和执勤训练，对单位专职消防队和志愿消防队进行业务指导；（五）承担城乡综合性消防救援工作；（六）开展消防宣传教育培训；（七）组织、推动消防科学技术研究，推广、使用先进消防技术和器材装备；（八）法律、法规、规章规定的其他消防工作职责。
清单义务适用
-/
def check_f0d06874fe7c_12 : Rule := ⟨.duty, "县级以上地方人民政府消防救援部门应当履行下列消防工作职责：", ["依法实施消防安全综合监管，推动落实消防安全责任制", "实施消防监督检查，督促整改火灾隐患，查处消防安全违法行为", "负责调查火灾原因，按照规定开展火灾事故调查处理", "负责政府专职消防队建设管理、力量调度和执勤训练，对单位专职消防队和志愿消防队进行业务指导", "承担城乡综合性消防救援工作", "开展消防宣传教育培训", "组织、推动消防科学技术研究，推广、使用先进消防技术和器材装备", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_f0d06874fe7c_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0d06874fe7c_12.items[k]? = some s) (a : eligible e s) :
    review check_f0d06874fe7c_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0d06874fe7c_12 e k s h a
example : tests check_f0d06874fe7c_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第二十一条（节选）　个人应当履行下列消防安全义务：（一）遵守消防法律、法规、规章规定；（二）安全用火、用电、用油、用气等；（三）学习消防安全知识，掌握相应的火灾预防、报警、灭火和逃生自救方法，提高自救互救能力；（四）按照规定接受消防安全教育培训，参加消防演练。
清单义务适用
-/
def check_f0d06874fe7c_21 : Rule := ⟨.duty, "个人应当履行下列消防安全义务：", ["遵守消防法律、法规、规章规定", "安全用火、用电、用油、用气等", "学习消防安全知识，掌握相应的火灾预防、报警、灭火和逃生自救方法，提高自救互救能力", "按照规定接受消防安全教育培训，参加消防演练"]⟩
theorem rule_f0d06874fe7c_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0d06874fe7c_21.items[k]? = some s) (a : eligible e s) :
    review check_f0d06874fe7c_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0d06874fe7c_21 e k s h a
example : tests check_f0d06874fe7c_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第七条（节选）　街道办事处（乡镇人民政府）履行以下职责：（一）组织、指导、协调本辖区内业主大会的设立和业主委员会选举、换届；（二）指导、督促业主大会、业主委员会、物业服务人依法履行职责；（三）调解处理物业管理纠纷，协调社区建设与物业管理的关系；（四）法律、法规规定的与物业管理活动相关的其他职责。
清单职责适用
-/
def check_c3961b007c34_7 : Rule := ⟨.responsibility, "街道办事处（乡镇人民政府）履行以下职责：", ["组织、指导、协调本辖区内业主大会的设立和业主委员会选举、换届", "指导、督促业主大会、业主委员会、物业服务人依法履行职责", "调解处理物业管理纠纷，协调社区建设与物业管理的关系", "法律、法规规定的与物业管理活动相关的其他职责"]⟩
theorem rule_c3961b007c34_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_c3961b007c34_7.items[k]? = some s) (a : eligible e s) :
    review check_c3961b007c34_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_c3961b007c34_7 e k s h a
example : tests check_c3961b007c34_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第三十七条（节选）　企业事业单位应当按照有关规定防范环境风险，履行下列义务：（一）开展突发环境事件风险评估；（二）完善突发环境事件风险防控措施；（三）排查治理环境安全隐患；（四）制定突发环境事件应急预案并备案、演练；（五）加强环境应急能力建设；（六）涉及环境风险的其他问题。
清单义务适用
-/
def check_e344322d1fe5_37 : Rule := ⟨.duty, "企业事业单位应当按照有关规定防范环境风险，履行下列义务：", ["开展突发环境事件风险评估", "完善突发环境事件风险防控措施", "排查治理环境安全隐患", "制定突发环境事件应急预案并备案、演练", "加强环境应急能力建设", "涉及环境风险的其他问题"]⟩
theorem rule_e344322d1fe5_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_e344322d1fe5_37.items[k]? = some s) (a : eligible e s) :
    review check_e344322d1fe5_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e344322d1fe5_37 e k s h a
example : tests check_e344322d1fe5_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第十二条（节选）　建设现代农业园区应当符合以下要求：（一）符合国土空间规划及国家和省现代农业产业发展规划、现代农业园区发展规划；（二）土地相对集中连片达到规定规模；（三）供水、电力、道路、通讯等基础设施配套完善，满足产业发展需要；（四）主导产业的规模或者产值占比达到规定比例；（五）生产、加工、运输、销售、储存等产业链较为完善，标准化、机械化、数字化水平较高；（六）现代农业科技应用领先，科技创新、成果转化、新品种新技术新装备示范效应强；（七）绿色发展成效显著，农业技术标准体系和农产品质量安全监管体系健全，具有农产品区域公共品牌、产品品牌、企业品牌等品牌，或者取得绿色食品、有机农产品、地理标志农产品等标志；（八）与农民利益联结机制健全，对农民增收带动效应明显，综合效益较为显著；（九）园区建设运营管理制度机制健全。
清单义务适用
-/
def check_2bb447e90871_12 : Rule := ⟨.duty, "建设现代农业园区应当符合以下要求：", ["符合国土空间规划及国家和省现代农业产业发展规划、现代农业园区发展规划", "土地相对集中连片达到规定规模", "供水、电力、道路、通讯等基础设施配套完善，满足产业发展需要", "主导产业的规模或者产值占比达到规定比例", "生产、加工、运输、销售、储存等产业链较为完善，标准化、机械化、数字化水平较高", "现代农业科技应用领先，科技创新、成果转化、新品种新技术新装备示范效应强", "绿色发展成效显著，农业技术标准体系和农产品质量安全监管体系健全，具有农产品区域公共品牌、产品品牌、企业品牌等品牌，或者取得绿色食品、有机农产品、地理标志农产品等标志", "与农民利益联结机制健全，对农民增收带动效应明显，综合效益较为显著", "园区建设运营管理制度机制健全"]⟩
theorem rule_2bb447e90871_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_2bb447e90871_12.items[k]? = some s) (a : eligible e s) :
    review check_2bb447e90871_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2bb447e90871_12 e k s h a
example : tests check_2bb447e90871_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第八条（节选）　区域规划生态环境影响评价，应当包括以下内容：（一）区域的社会、经济、自然资源环境现状；（二）区域开发可能带来的生态环境影响；（三）本区域的污染物排放总量控制指标和生态环境承载能力；（四）从生态环境保护角度论证区域功能区划、产业结构与布局的合理性和可行性；（五）论证区域生态环境保护基础设施建设选址的合理性和可行性；（六）论证区域的生态环境保护措施的合理性和可行性；（七）评价结论；（八）国家规定的其他有关内容。
清单义务适用
-/
def check_138321ee86d2_8 : Rule := ⟨.duty, "区域规划生态环境影响评价，应当包括以下内容：", ["区域的社会、经济、自然资源环境现状", "区域开发可能带来的生态环境影响", "本区域的污染物排放总量控制指标和生态环境承载能力", "从生态环境保护角度论证区域功能区划、产业结构与布局的合理性和可行性", "论证区域生态环境保护基础设施建设选址的合理性和可行性", "论证区域的生态环境保护措施的合理性和可行性", "评价结论", "国家规定的其他有关内容"]⟩
theorem rule_138321ee86d2_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_138321ee86d2_8.items[k]? = some s) (a : eligible e s) :
    review check_138321ee86d2_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_138321ee86d2_8 e k s h a
example : tests check_138321ee86d2_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第九条（节选）　流域水利水电梯级开发规划的生态环境影响评价，应当包括以下内容：（一）流域水利水电梯级开发范围内的社会、经济、自然资源和生态环境现状；（二）流域水利水电梯级开发可能带来的生态环境影响；（三）从生态环境保护角度论证流域水电梯级开发项目选址的合理性；（四）论证流域水电梯级开发的生态环境保护措施的合理性和可行性；（五）评价结论。
清单义务适用
-/
def check_138321ee86d2_9 : Rule := ⟨.duty, "流域水利水电梯级开发规划的生态环境影响评价，应当包括以下内容：", ["流域水利水电梯级开发范围内的社会、经济、自然资源和生态环境现状", "流域水利水电梯级开发可能带来的生态环境影响", "从生态环境保护角度论证流域水电梯级开发项目选址的合理性", "论证流域水电梯级开发的生态环境保护措施的合理性和可行性", "评价结论"]⟩
theorem rule_138321ee86d2_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_138321ee86d2_9.items[k]? = some s) (a : eligible e s) :
    review check_138321ee86d2_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_138321ee86d2_9 e k s h a
example : tests check_138321ee86d2_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第十四条（节选）　电梯制造单位应当对其制造的电梯的安全性能负责，并履行下列义务：（一）确保电梯及其主要部件和安全保护装置可追溯；（二）对电梯的安全运行情况进行跟踪调查和了解，并做好记录；（三）对电梯安全运行和维护保养提出建议，提供必需的电梯备品备件、技术培训和其他技术帮助；（四）发现电梯存在严重事故隐患的，立即告知电梯管理单位，并向所在地县（市、区）人民政府市场监管部门报告，接到报告的政府部门应当按照相关规定进行处理；（五）不得通过更改软件程序、变更硬件设施、设置密码等技术屏障，影响电梯正常运行、维护保养、修理或者检验、检测；（六）法律法规、安全技术规范规定的其他义务。
清单义务适用
-/
def check_435a94e3f23a_14 : Rule := ⟨.duty, "电梯制造单位应当对其制造的电梯的安全性能负责，并履行下列义务：", ["确保电梯及其主要部件和安全保护装置可追溯", "对电梯的安全运行情况进行跟踪调查和了解，并做好记录", "对电梯安全运行和维护保养提出建议，提供必需的电梯备品备件、技术培训和其他技术帮助", "发现电梯存在严重事故隐患的，立即告知电梯管理单位，并向所在地县（市、区）人民政府市场监管部门报告，接到报告的政府部门应当按照相关规定进行处理", "不得通过更改软件程序、变更硬件设施、设置密码等技术屏障，影响电梯正常运行、维护保养、修理或者检验、检测", "法律法规、安全技术规范规定的其他义务"]⟩
theorem rule_435a94e3f23a_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_435a94e3f23a_14.items[k]? = some s) (a : eligible e s) :
    review check_435a94e3f23a_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_435a94e3f23a_14 e k s h a
example : tests check_435a94e3f23a_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第十条（节选）　探矿权申请人申请探矿权时，应当向登记管理机关提交下列资料：（一）申请登记书和申请的区块范围图；（二）勘查单位的资格证书复印件；（三）勘查工作计划、勘查合同或者委托勘查的证明文件；（四）勘查工作实施方案及附件；（五）该项勘查项目资金来源的证明；（六）省地质矿产行政主管部门规定提交的其他材料。
清单义务适用
-/
def check_0f49f4e0d995_10 : Rule := ⟨.duty, "探矿权申请人申请探矿权时，应当向登记管理机关提交下列资料：", ["申请登记书和申请的区块范围图", "勘查单位的资格证书复印件", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查工作实施方案及附件", "该项勘查项目资金来源的证明", "省地质矿产行政主管部门规定提交的其他材料"]⟩
theorem rule_0f49f4e0d995_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_0f49f4e0d995_10.items[k]? = some s) (a : eligible e s) :
    review check_0f49f4e0d995_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0f49f4e0d995_10 e k s h a
example : tests check_0f49f4e0d995_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第二十条（节选）　采矿权申请人申请采矿权时，应当向登记管理机关提交下列资料：（一）申请登记书和划定的矿区范围图；（二）申请人资质条件的证明；（三）矿产资源开采利用方案或可行性研究报告及批准文件；（四）依法应当具有的设立矿山企业的批准文件；（五）矿山地质环境影响评价报告书；（六）省地质矿产行政主管部门规定提交的其他材料。
清单义务适用
-/
def check_0f49f4e0d995_20 : Rule := ⟨.duty, "采矿权申请人申请采矿权时，应当向登记管理机关提交下列资料：", ["申请登记书和划定的矿区范围图", "申请人资质条件的证明", "矿产资源开采利用方案或可行性研究报告及批准文件", "依法应当具有的设立矿山企业的批准文件", "矿山地质环境影响评价报告书", "省地质矿产行政主管部门规定提交的其他材料"]⟩
theorem rule_0f49f4e0d995_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_0f49f4e0d995_20.items[k]? = some s) (a : eligible e s) :
    review check_0f49f4e0d995_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0f49f4e0d995_20 e k s h a
example : tests check_0f49f4e0d995_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十三条（节选）　集体企业职工代表大会行使下列职权：（一）听取和审议依法缴纳社会保险费、履行劳动合同、集体合同、工资集体协议等情况的报告，提出意见和建议；（二）审议通过厂务公开实施细则和企业改制、改组及破产方案、集体合同、工资集体协议等草案；（三）审议决定企业经营管理方案、收入分配方案、解除、变更或者撤销劳动合同等涉及职工切身利益的重大事项和企业提交的其他议案；（四）依法制定、修改企业章程和其他重要规章制度；（五）按照国家规定选举、评议、罢免、聘用、解聘企业负责人；（六）法律、法规和企业章程规定的其他职权。
清单职权适用
-/
def check_74559b725473_13 : Rule := ⟨.power, "集体企业职工代表大会行使下列职权：", ["听取和审议依法缴纳社会保险费、履行劳动合同、集体合同、工资集体协议等情况的报告，提出意见和建议", "审议通过厂务公开实施细则和企业改制、改组及破产方案、集体合同、工资集体协议等草案", "审议决定企业经营管理方案、收入分配方案、解除、变更或者撤销劳动合同等涉及职工切身利益的重大事项和企业提交的其他议案", "依法制定、修改企业章程和其他重要规章制度", "按照国家规定选举、评议、罢免、聘用、解聘企业负责人", "法律、法规和企业章程规定的其他职权"]⟩
theorem rule_74559b725473_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_74559b725473_13.items[k]? = some s) (a : eligible e s) :
    review check_74559b725473_13 e (k+1) = resolve .power (e.acted s) :=
  applicable check_74559b725473_13 e k s h a
example : tests check_74559b725473_13 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十四条（节选）　非公有制企业职工代表大会行使下列职权：（一）听取和审议企业年度工作计划、依法缴纳社会保险费、履行集体合同、工资集体协议等情况的报告，提出意见和建议；（二）讨论有关劳动报酬、劳动定额、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律、解除、变更或者撤销劳动合同等涉及职工切身利益的规章制度或者重大事项，提出方案和意见；（三）审议通过职工与企业平等协商的集体合同草案或专项集体合同草案；（四）根据企业要求，评议企业经营管理人员；（五）依照法律、法规规定，或者经企业与工会协商确定需由职工代表大会行使的其他职权。
清单职权适用
-/
def check_74559b725473_14 : Rule := ⟨.power, "非公有制企业职工代表大会行使下列职权：", ["听取和审议企业年度工作计划、依法缴纳社会保险费、履行集体合同、工资集体协议等情况的报告，提出意见和建议", "讨论有关劳动报酬、劳动定额、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律、解除、变更或者撤销劳动合同等涉及职工切身利益的规章制度或者重大事项，提出方案和意见", "审议通过职工与企业平等协商的集体合同草案或专项集体合同草案", "根据企业要求，评议企业经营管理人员", "依照法律、法规规定，或者经企业与工会协商确定需由职工代表大会行使的其他职权"]⟩
theorem rule_74559b725473_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_74559b725473_14.items[k]? = some s) (a : eligible e s) :
    review check_74559b725473_14 e (k+1) = resolve .power (e.acted s) :=
  applicable check_74559b725473_14 e k s h a
example : tests check_74559b725473_14 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十五条（节选）　事业单位职工代表大会行使下列职权：（一）听取和审议单位工作报告、发展规划、重大改革方案、财务报告和事务公开情况等的报告，提出意见和建议；（二）审议通过职工聘用聘任、奖惩和收入分配办法、集体合同草案等重要规章制度；（三）审议决定有关职工生活福利的重大事项；（四）评议单位中层以上领导人员，提出奖惩和任免建议。
清单职权适用
-/
def check_74559b725473_15 : Rule := ⟨.power, "事业单位职工代表大会行使下列职权：", ["听取和审议单位工作报告、发展规划、重大改革方案、财务报告和事务公开情况等的报告，提出意见和建议", "审议通过职工聘用聘任、奖惩和收入分配办法、集体合同草案等重要规章制度", "审议决定有关职工生活福利的重大事项", "评议单位中层以上领导人员，提出奖惩和任免建议"]⟩
theorem rule_74559b725473_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_74559b725473_15.items[k]? = some s) (a : eligible e s) :
    review check_74559b725473_15 e (k+1) = resolve .power (e.acted s) :=
  applicable check_74559b725473_15 e k s h a
example : tests check_74559b725473_15 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第二十七条（节选）　行政执法监督机关开展行政执法监督活动，可以采取下列措施：（一）要求被监督机关报告有关执法情况；（二）询问被监督机关有关工作人员、行政相对人和其他有关人员；（三）查阅、复制、调取行政执法案卷或者视听资料、电子数据和其他有关材料；（四）组织实地调查、勘验等；（五）委托符合法定条件的社会组织进行鉴定、评估、检验、检测；（六）组织召开听证会、论证会；（七）暂扣行政执法证件；（八）法律、法规、规章规定的其他措施。
清单许可适用
-/
def check_1f564556526d_27 : Rule := ⟨.option, "行政执法监督机关开展行政执法监督活动，可以采取下列措施：", ["要求被监督机关报告有关执法情况", "询问被监督机关有关工作人员、行政相对人和其他有关人员", "查阅、复制、调取行政执法案卷或者视听资料、电子数据和其他有关材料", "组织实地调查、勘验等", "委托符合法定条件的社会组织进行鉴定、评估、检验、检测", "组织召开听证会、论证会", "暂扣行政执法证件", "法律、法规、规章规定的其他措施"]⟩
theorem rule_1f564556526d_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_1f564556526d_27.items[k]? = some s) (a : eligible e s) :
    review check_1f564556526d_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_1f564556526d_27 e k s h a
example : tests check_1f564556526d_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第十八条（节选）　在铁路线路安全保护区内，禁止实施以下危害铁路安全的行为：（一）堆放弃土、垃圾以及柴草、秸秆等可燃物或者其他危害铁路安全的物质；（二）修建水塘、改变汇水河道危害铁路线路安全；（三）法律、法规规定的其他危害铁路安全的行为。
清单禁止适用
-/
def check_48c372b2187b_18 : Rule := ⟨.prohibition, "在铁路线路安全保护区内，禁止实施以下危害铁路安全的行为：", ["堆放弃土、垃圾以及柴草、秸秆等可燃物或者其他危害铁路安全的物质", "修建水塘、改变汇水河道危害铁路线路安全", "法律、法规规定的其他危害铁路安全的行为"]⟩
theorem rule_48c372b2187b_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_48c372b2187b_18.items[k]? = some s) (a : eligible e s) :
    review check_48c372b2187b_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_48c372b2187b_18 e k s h a
example : tests check_48c372b2187b_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十条（节选）　长江防护林体系建设应当达到以下质量标准：（一）人工造林三年后保存率必须达到85%以上；（二）飞机播种造林当年有苗面积占有效面积的70%以上，每亩有苗400株以上，五年内每亩保存幼树200株以上；（三）封山育林区面积不得小于500亩，封山育林后三至五年，郁闭度应当达到0.4以上。
清单义务适用
-/
def check_e5ac3e7d973e_20 : Rule := ⟨.duty, "长江防护林体系建设应当达到以下质量标准：", ["人工造林三年后保存率必须达到85%以上", "飞机播种造林当年有苗面积占有效面积的70%以上，每亩有苗400株以上，五年内每亩保存幼树200株以上", "封山育林区面积不得小于500亩，封山育林后三至五年，郁闭度应当达到0.4以上"]⟩
theorem rule_e5ac3e7d973e_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_e5ac3e7d973e_20.items[k]? = some s) (a : eligible e s) :
    review check_e5ac3e7d973e_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e5ac3e7d973e_20 e k s h a
example : tests check_e5ac3e7d973e_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第二十条（节选）　推荐、申请或者建议列入代表性项目名录，应当向有关文化主管部门提交以下材料：（一）项目介绍，包括项目名称、历史、现状和价值；（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；（三）保护计划，包括保护应当达到的目标和应当采取的措施、步骤、管理制度；（四）有助于说明项目的视听资料等材料。
清单义务适用
-/
def check_250e377c926c_20 : Rule := ⟨.duty, "推荐、申请或者建议列入代表性项目名录，应当向有关文化主管部门提交以下材料：", ["项目介绍，包括项目名称、历史、现状和价值", "传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响", "保护计划，包括保护应当达到的目标和应当采取的措施、步骤、管理制度", "有助于说明项目的视听资料等材料"]⟩
theorem rule_250e377c926c_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_250e377c926c_20.items[k]? = some s) (a : eligible e s) :
    review check_250e377c926c_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_250e377c926c_20 e k s h a
example : tests check_250e377c926c_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第十八条（节选）　县级以上地方人民代表大会对预算草案及其报告、预算执行情况报告，除预算法第四十八条规定的重点审查内容之外，还应当审查下列内容：（一）支出政策是否体现经济社会发展的重大方针政策；（二）转移支付与财政事权和支出责任划分是否匹配；（三）预算绩效目标的编制是否科学、合理和细化；（四）实现预算拟采取的措施是否合法、可行、有效；（五）其他与预算有关的重要事项。
清单义务适用
-/
def check_d224da2c6165_18 : Rule := ⟨.duty, "县级以上地方人民代表大会对预算草案及其报告、预算执行情况报告，除预算法第四十八条规定的重点审查内容之外，还应当审查下列内容：", ["支出政策是否体现经济社会发展的重大方针政策", "转移支付与财政事权和支出责任划分是否匹配", "预算绩效目标的编制是否科学、合理和细化", "实现预算拟采取的措施是否合法、可行、有效", "其他与预算有关的重要事项"]⟩
theorem rule_d224da2c6165_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_d224da2c6165_18.items[k]? = some s) (a : eligible e s) :
    review check_d224da2c6165_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d224da2c6165_18 e k s h a
example : tests check_d224da2c6165_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第三十三条（节选）　县级以上地方人民代表大会常务委员会对预算调整方案，应当重点审查下列内容：（一）预算调整是否符合预算法的规定；（二）预算调整的理由和依据是否充分；（三）预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源；（四）预算调整涉及增加举借政府债务的，是否符合政府债务管理的有关规定，是否有切实可行的偿还计划和稳定的偿还资金来源；（五）与预算调整有关的说明是否清晰。
清单义务适用
-/
def check_d224da2c6165_33 : Rule := ⟨.duty, "县级以上地方人民代表大会常务委员会对预算调整方案，应当重点审查下列内容：", ["预算调整是否符合预算法的规定", "预算调整的理由和依据是否充分", "预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源", "预算调整涉及增加举借政府债务的，是否符合政府债务管理的有关规定，是否有切实可行的偿还计划和稳定的偿还资金来源", "与预算调整有关的说明是否清晰"]⟩
theorem rule_d224da2c6165_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_d224da2c6165_33.items[k]? = some s) (a : eligible e s) :
    review check_d224da2c6165_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d224da2c6165_33 e k s h a
example : tests check_d224da2c6165_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四十条（节选）　县级以上地方人民代表大会常务委员会对本级决算草案，除预算法第七十九条规定的重点审查内容之外，还应当审查下列内容：（一）财政收入政策执行情况；（二）预算安排与执行结果变动情况及原因；（三）预算绩效目标完成情况及财政政策实施效果；（四）地方政府债务管控情况；（五）部门预算执行及决算情况。
清单义务适用
-/
def check_d224da2c6165_40 : Rule := ⟨.duty, "县级以上地方人民代表大会常务委员会对本级决算草案，除预算法第七十九条规定的重点审查内容之外，还应当审查下列内容：", ["财政收入政策执行情况", "预算安排与执行结果变动情况及原因", "预算绩效目标完成情况及财政政策实施效果", "地方政府债务管控情况", "部门预算执行及决算情况"]⟩
theorem rule_d224da2c6165_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_d224da2c6165_40.items[k]? = some s) (a : eligible e s) :
    review check_d224da2c6165_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d224da2c6165_40 e k s h a
example : tests check_d224da2c6165_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四十五条（节选）　审计工作报告应当包含下列事项：（一）本级预算执行和其他财政收支审计的基本情况；（二）重大政策措施贯彻落实、财政政策执行和预算绩效管理的审计情况；（三）纳入年度审计计划的政府债务、国有资产管理等重点事项的审计情况；（四）本级人民代表大会常务委员会有关决议、决定中要求开展的专项审计或者审计调查的情况；（五）审计查出的主要问题及其处理情况，以及审计查出的主要问题清单；（六）审计查出问题的主要原因分析及审计意见建议；（七）其他需要报告的重要情况。
清单义务适用
-/
def check_d224da2c6165_45 : Rule := ⟨.duty, "审计工作报告应当包含下列事项：", ["本级预算执行和其他财政收支审计的基本情况", "重大政策措施贯彻落实、财政政策执行和预算绩效管理的审计情况", "纳入年度审计计划的政府债务、国有资产管理等重点事项的审计情况", "本级人民代表大会常务委员会有关决议、决定中要求开展的专项审计或者审计调查的情况", "审计查出的主要问题及其处理情况，以及审计查出的主要问题清单", "审计查出问题的主要原因分析及审计意见建议", "其他需要报告的重要情况"]⟩
theorem rule_d224da2c6165_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_d224da2c6165_45.items[k]? = some s) (a : eligible e s) :
    review check_d224da2c6165_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d224da2c6165_45 e k s h a
example : tests check_d224da2c6165_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
