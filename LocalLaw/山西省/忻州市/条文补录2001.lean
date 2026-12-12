import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第十八条（节选）　任何单位和个人不得实施下列影响村容村貌的行为：（一）随处便溺、吐痰、乱扔杂物、乱倒乱排污水、随意堆放畜禽粪便、建筑垃圾和生活垃圾；（二）在公共设施上擅自张贴和喷涂广告、墙报、标语；（三）在乡村道路打场晒粮；（四）乱停乱放车辆；（五）损毁公共绿地、广场及其配套设施；（六）违规搭建生产生活用房和畜禽养殖棚圈；（七）其他影响村容村貌的行为。
清单禁止适用
-/
def check_e42f7b6b9aee_18 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列影响村容村貌的行为：", ["随处便溺、吐痰、乱扔杂物、乱倒乱排污水、随意堆放畜禽粪便、建筑垃圾和生活垃圾", "在公共设施上擅自张贴和喷涂广告、墙报、标语", "在乡村道路打场晒粮", "乱停乱放车辆", "损毁公共绿地、广场及其配套设施", "违规搭建生产生活用房和畜禽养殖棚圈", "其他影响村容村貌的行为"]⟩
theorem rule_e42f7b6b9aee_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_e42f7b6b9aee_18.items[k]? = some s) (a : eligible e s) :
    review check_e42f7b6b9aee_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e42f7b6b9aee_18 e k s h a
example : tests check_e42f7b6b9aee_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第九条（节选）　代表大会会议举行前，常务委员会应当做好下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议的人员名单或者范围；（四）确认新当选代表的代表资格；（五）提出常务委员会工作报告；（六）会议的其他准备事项。
清单义务适用
-/
def check_7984eee300de_9 : Rule := ⟨.duty, "代表大会会议举行前，常务委员会应当做好下列准备工作：", ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议的人员名单或者范围", "确认新当选代表的代表资格", "提出常务委员会工作报告", "会议的其他准备事项"]⟩
theorem rule_7984eee300de_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_7984eee300de_9.items[k]? = some s) (a : eligible e s) :
    review check_7984eee300de_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7984eee300de_9 e k s h a
example : tests check_7984eee300de_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第三十二条（节选）　户外广告设施和招牌设置应当遵守以下规定：（一）应当符合户外广告设施设置专项规划、户外广告设施和招牌设置导则规定的安全技术标准；（二）应当符合国家关于建（构）筑物结构荷载、防雷、防风、抗震、消防、电气安全以及环境保护的要求；（三）使用光源性装置的，应当符合《建筑照明设计规范》《城市夜景照明设计规范》，避免对周边商户、居民生产生活造成不利影响；（四）符合法律、法规规定的安全技术标准规范及其他条件要求。
清单义务适用
-/
def check_67704c2485db_32 : Rule := ⟨.duty, "户外广告设施和招牌设置应当遵守以下规定：", ["应当符合户外广告设施设置专项规划、户外广告设施和招牌设置导则规定的安全技术标准", "应当符合国家关于建（构）筑物结构荷载、防雷、防风、抗震、消防、电气安全以及环境保护的要求", "使用光源性装置的，应当符合《建筑照明设计规范》《城市夜景照明设计规范》，避免对周边商户、居民生产生活造成不利影响", "符合法律、法规规定的安全技术标准规范及其他条件要求"]⟩
theorem rule_67704c2485db_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_67704c2485db_32.items[k]? = some s) (a : eligible e s) :
    review check_67704c2485db_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_67704c2485db_32 e k s h a
example : tests check_67704c2485db_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第十六条（节选）　温泉康养经营者应当履行下列安全保障责任：（一）配备符合国家标准的应急救援、消防安全、水质监测、无障碍以及防滑等安全设施；（二）建立应急救护机制，制定涵盖火灾、溺水、突发公共卫生事件等风险的应急预案，设立专职救生员及医疗联络点，定期组织应急演练并留存记录；（三）制定温泉康养安全与健康操作指引，明确禁忌人群、水温控制标准、浸泡时长限制及紧急联系人信息，并于服务场所显著位置公示；（四）履行风险防控责任，定期开展安全隐患排查，对设施设备、人员操作流程进行动态监管，及时消除事故隐患；（五）法律、法规规定的其他责任。
清单义务适用
-/
def check_f3026c79a05e_16 : Rule := ⟨.duty, "温泉康养经营者应当履行下列安全保障责任：", ["配备符合国家标准的应急救援、消防安全、水质监测、无障碍以及防滑等安全设施", "建立应急救护机制，制定涵盖火灾、溺水、突发公共卫生事件等风险的应急预案，设立专职救生员及医疗联络点，定期组织应急演练并留存记录", "制定温泉康养安全与健康操作指引，明确禁忌人群、水温控制标准、浸泡时长限制及紧急联系人信息，并于服务场所显著位置公示", "履行风险防控责任，定期开展安全隐患排查，对设施设备、人员操作流程进行动态监管，及时消除事故隐患", "法律、法规规定的其他责任"]⟩
theorem rule_f3026c79a05e_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_f3026c79a05e_16.items[k]? = some s) (a : eligible e s) :
    review check_f3026c79a05e_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f3026c79a05e_16 e k s h a
example : tests check_f3026c79a05e_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十三条（节选）　在长城上，禁止从事下列活动：（一）取土、取砖（石）或者种植作物、放养牲畜；（二）刻划、涂污、书写、张贴广告；（三）野炊、野营、擅自攀爬；（四）架设、安装与长城保护无关的设施、设备；（五）驾驶交通工具、或者利用交通工具等跨越长城；（六）展示可能损坏长城的器具；（七）有组织地在未辟为参观游览景区的长城段落举行活动；（八）法律、法规禁止的其他活动。
清单禁止适用
-/
def check_b2f38f12b7e2_23 : Rule := ⟨.prohibition, "在长城上，禁止从事下列活动：", ["取土、取砖（石）或者种植作物、放养牲畜", "刻划、涂污、书写、张贴广告", "野炊、野营、擅自攀爬", "架设、安装与长城保护无关的设施、设备", "驾驶交通工具、或者利用交通工具等跨越长城", "展示可能损坏长城的器具", "有组织地在未辟为参观游览景区的长城段落举行活动", "法律、法规禁止的其他活动"]⟩
theorem rule_b2f38f12b7e2_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_b2f38f12b7e2_23.items[k]? = some s) (a : eligible e s) :
    review check_b2f38f12b7e2_23 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b2f38f12b7e2_23 e k s h a
example : tests check_b2f38f12b7e2_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十四条（节选）　在长城保护范围内，禁止从事下列活动：（一）随意倾倒垃圾、排放污水、丢弃危害长城安全的废弃物；（二）擅自进行取土、开沟、挖渠以及修建房址、坟墓等活动；（三）从事开山、采石、采砂、采矿、擅伐林木等破坏长城地形地貌和生态环境的活动；（四）法律、法规禁止的其他活动。
清单禁止适用
-/
def check_b2f38f12b7e2_24 : Rule := ⟨.prohibition, "在长城保护范围内，禁止从事下列活动：", ["随意倾倒垃圾、排放污水、丢弃危害长城安全的废弃物", "擅自进行取土、开沟、挖渠以及修建房址、坟墓等活动", "从事开山、采石、采砂、采矿、擅伐林木等破坏长城地形地貌和生态环境的活动", "法律、法规禁止的其他活动"]⟩
theorem rule_b2f38f12b7e2_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_b2f38f12b7e2_24.items[k]? = some s) (a : eligible e s) :
    review check_b2f38f12b7e2_24 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b2f38f12b7e2_24 e k s h a
example : tests check_b2f38f12b7e2_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
