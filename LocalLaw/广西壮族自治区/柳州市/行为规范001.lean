import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
-/
/- 原文节选　第十一条　市人民政府应当建立柳州传统村落名录。 -/
def norm_26db3c0682d0_11 : Norm := ⟨"市人民政府", "建立柳州传统村落名录", .require⟩
theorem cases_26db3c0682d0_11 : Cases norm_26db3c0682d0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　传统村落所在地县（区）人民政府应当自传统村落名录公布之日起一年内组织编制完成传统村落保护发展规划。 -/
def norm_26db3c0682d0_14 : Norm := ⟨"传统村落所在地县（区）人民政府", "自传统村落名录公布之日起一年内组织编制完成传统村落保护发展规划", .require⟩
theorem cases_26db3c0682d0_14 : Cases norm_26db3c0682d0_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市住房和城乡建设主管部门应当建立传统村落保护发展专家顾问库，根据需要指派专家顾问库成员，指导传统村落各类项目的建设、传统建筑的保护修缮等工作。 -/
def norm_26db3c0682d0_24 : Norm := ⟨"市住房和城乡建设主管部门", "建立传统村落保护发展专家顾问库，根据需要指派专家顾问库成员，指导传统村落各类项目的建设、传统建筑的保护修缮等工作", .require⟩
theorem cases_26db3c0682d0_24 : Cases norm_26db3c0682d0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　传统村落所在地乡（镇）人民政府应当组织村（居）民委员会对传统村落内有损毁危险的传统建筑和不符合传统村落整体风貌的建（构）筑物进行普查登记，并将普查登记结果报县（区）住房和城乡建设主管部门。 -/
def norm_26db3c0682d0_29 : Norm := ⟨"传统村落所在地乡（镇）人民政府", "组织村（居）民委员会对传统村落内有损毁危险的传统建筑和不符合传统村落整体风貌的建（构）筑物进行普查登记，并将普查登记结果报县（区）住房和城乡建设主管部门", .require⟩
theorem cases_26db3c0682d0_29 : Cases norm_26db3c0682d0_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县（区）住房和城乡建设主管部门应当会同文化广电和旅游主管部门根据普查登记结果，按照传统村落保护技术规范组织制定传统村落风貌整治方案，并报县（区）人民政府批准。 -/
def norm_26db3c0682d0_30 : Norm := ⟨"县（区）住房和城乡建设主管部门", "会同文化广电和旅游主管部门根据普查登记结果，按照传统村落保护技术规范组织制定传统村落风貌整治方案，并报县（区）人民政府批准", .require⟩
theorem cases_26db3c0682d0_30 : Cases norm_26db3c0682d0_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　传统村落所在地县（区）人民政府应当优先安排传统村落的基础设施和公共服务设施建设项目。 -/
def norm_26db3c0682d0_35 : Norm := ⟨"传统村落所在地县（区）人民政府", "优先安排传统村落的基础设施和公共服务设施建设项目", .require⟩
theorem cases_26db3c0682d0_35 : Cases norm_26db3c0682d0_35 .aligned .opposed := obligation _ _

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
-/
/- 原文节选　第二十四条　市生态环境主管部门应当会同有关部门按照规定在公园广场内合理设置环境噪声自动监测和显示设施，加强环境噪声监控。 -/
def norm_fdcc39418e9d_24 : Norm := ⟨"市生态环境主管部门", "会同有关部门按照规定在公园广场内合理设置环境噪声自动监测和显示设施，加强环境噪声监控", .require⟩
theorem cases_fdcc39418e9d_24 : Cases norm_fdcc39418e9d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公园广场管理机构应当建立和完善安全管理制度，并在主要园路、出入口等处设置视频监控等安全设备。 -/
def norm_fdcc39418e9d_27 : Norm := ⟨"公园广场管理机构", "建立和完善安全管理制度，并在主要园路、出入口等处设置视频监控等安全设备", .require⟩
theorem cases_fdcc39418e9d_27 : Cases norm_fdcc39418e9d_27 .aligned .opposed := obligation _ _

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
-/
/- 原文节选　第六条　市场监督管理部门应当会同其他相关部门，制定农贸市场联合监督检查制度，确定年度联合监督检查计划、检查重点、方式和频次。 -/
def norm_6182c57cd7c0_6 : Norm := ⟨"市场监督管理部门", "会同其他相关部门，制定农贸市场联合监督检查制度，确定年度联合监督检查计划、检查重点、方式和频次", .require⟩
theorem cases_6182c57cd7c0_6 : Cases norm_6182c57cd7c0_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市商务主管部门应当会同相关部门制定农贸市场建设规范，报市人民政府批准后公布实施。 -/
def norm_6182c57cd7c0_12 : Norm := ⟨"市商务主管部门", "会同相关部门制定农贸市场建设规范，报市人民政府批准后公布实施", .require⟩
theorem cases_6182c57cd7c0_12 : Cases norm_6182c57cd7c0_12 .aligned .opposed := obligation _ _

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
-/
/- 原文节选　第十一条　市人民政府应当建立历史文化名城保护名录制度。 -/
def norm_9134ee6f3886_11 : Norm := ⟨"市人民政府", "建立历史文化名城保护名录制度", .require⟩
theorem cases_9134ee6f3886_11 : Cases norm_9134ee6f3886_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市文物主管部门应当会同相关部门开展历史文化资源的普查工作。 -/
def norm_9134ee6f3886_15 : Norm := ⟨"市文物主管部门", "会同相关部门开展历史文化资源的普查工作", .require⟩
theorem cases_9134ee6f3886_15 : Cases norm_9134ee6f3886_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　组织保护对象认定的主管部门应当建立和维护保护对象专题数据库，依据各自职责采集、整理、录入相关信息。 -/
def norm_9134ee6f3886_19 : Norm := ⟨"组织保护对象认定的主管部门", "建立和维护保护对象专题数据库，依据各自职责采集、整理、录入相关信息", .require⟩
theorem cases_9134ee6f3886_19 : Cases norm_9134ee6f3886_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市文物主管部门应当会同有关部门对地下文物埋藏情况进行普查，按照规定公布地下文物埋藏区。 -/
def norm_9134ee6f3886_37 : Norm := ⟨"市文物主管部门", "会同有关部门对地下文物埋藏情况进行普查，按照规定公布地下文物埋藏区", .require⟩
theorem cases_9134ee6f3886_37 : Cases norm_9134ee6f3886_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府应当建立健全历史文化名城保护联动工作责任制。 -/
def norm_9134ee6f3886_44 : Norm := ⟨"市人民政府", "建立健全历史文化名城保护联动工作责任制", .require⟩
theorem cases_9134ee6f3886_44 : Cases norm_9134ee6f3886_44 .aligned .opposed := obligation _ _

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
-/
/- 原文节选　第七条　市城市绿化行政主管部门应当会同市规划行政主管部门等根据城市总体规划共同编制城市绿地系统规划，经市人民政府批准后实施，并报市人民代表大会常务委员会备案。 -/
def norm_ee089d6b8452_7 : Norm := ⟨"市城市绿化行政主管部门", "会同市规划行政主管部门等根据城市总体规划共同编制城市绿地系统规划，经市人民政府批准后实施，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_ee089d6b8452_7 : Cases norm_ee089d6b8452_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自改变城市绿化用地性质。 -/
def norm_ee089d6b8452_20 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化用地性质", .forbid⟩
theorem cases_ee089d6b8452_20 : Cases norm_ee089d6b8452_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_ee089d6b8452_21 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_ee089d6b8452_21 : Cases norm_ee089d6b8452_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自砍伐城市树木。 -/
def norm_ee089d6b8452_27 : Norm := ⟨"任何单位和个人", "擅自砍伐城市树木", .forbid⟩
theorem cases_ee089d6b8452_27 : Cases norm_ee089d6b8452_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　市人民政府应当在市规划区内确定受保护石山的范围，并向社会公布。 -/
def norm_ee089d6b8452_31 : Norm := ⟨"市人民政府", "在市规划区内确定受保护石山的范围，并向社会公布", .require⟩
theorem cases_ee089d6b8452_31 : Cases norm_ee089d6b8452_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市城市绿化行政主管部门应当建立城市绿化植物病虫害疫情监测、预报网络，编制灾害事件应急预案，健全城市绿化植物病虫害预警预防控制体系。 -/
def norm_ee089d6b8452_33 : Norm := ⟨"市城市绿化行政主管部门", "建立城市绿化植物病虫害疫情监测、预报网络，编制灾害事件应急预案，健全城市绿化植物病虫害预警预防控制体系", .require⟩
theorem cases_ee089d6b8452_33 : Cases norm_ee089d6b8452_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市城市绿化行政主管部门应当组织开展城市绿地普查，并在全市智慧城市框架下建立城市绿地数字化管理系统，对城市绿地实行动态管理。 -/
def norm_ee089d6b8452_34 : Norm := ⟨"市城市绿化行政主管部门", "组织开展城市绿地普查，并在全市智慧城市框架下建立城市绿地数字化管理系统，对城市绿地实行动态管理", .require⟩
theorem cases_ee089d6b8452_34 : Cases norm_ee089d6b8452_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当加强对城市绿地系统规划、城市绿线划定和实施情况的监督检查。 -/
def norm_ee089d6b8452_35 : Norm := ⟨"市人民政府", "加强对城市绿地系统规划、城市绿线划定和实施情况的监督检查", .require⟩
theorem cases_ee089d6b8452_35 : Cases norm_ee089d6b8452_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市城市绿化行政主管部门应当制定城市绿化养护管理技术规范和标准，根据社会发展情况进行修订，并对城市绿化养护和管理工作进行检查、监督和指导。 -/
def norm_ee089d6b8452_38 : Norm := ⟨"市城市绿化行政主管部门", "制定城市绿化养护管理技术规范和标准，根据社会发展情况进行修订，并对城市绿化养护和管理工作进行检查、监督和指导", .require⟩
theorem cases_ee089d6b8452_38 : Cases norm_ee089d6b8452_38 .aligned .opposed := obligation _ _

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
-/
/- 原文节选　第八条　钓鱼协会等行业协会组织应当发挥行业引领作用，强化行业自律管理，规范会员垂钓行为。 -/
def norm_c07b507d3d43_8 : Norm := ⟨"钓鱼协会等行业协会组织", "发挥行业引领作用，强化行业自律管理，规范会员垂钓行为", .require⟩
theorem cases_c07b507d3d43_8 : Cases norm_c07b507d3d43_8 .aligned .opposed := obligation _ _

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
-/
/- 原文节选　第五条　市人民政府应当将充电基础设施建设纳入国民经济和社会发展规划，建立充电基础设施工作协调机制，并由市人民政府发展改革部门统筹协调相关工作。 -/
def norm_3d6189a46710_5 : Norm := ⟨"市人民政府", "将充电基础设施建设纳入国民经济和社会发展规划，建立充电基础设施工作协调机制，并由市人民政府发展改革部门统筹协调相关工作", .require⟩
theorem cases_3d6189a46710_5 : Cases norm_3d6189a46710_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　充电基础设施相关行业协会应当建立健全行业规范，加强行业自律，促进行业的公平竞争和有序发展。 -/
def norm_3d6189a46710_9 : Norm := ⟨"充电基础设施相关行业协会", "建立健全行业规范，加强行业自律，促进行业的公平竞争和有序发展", .require⟩
theorem cases_3d6189a46710_9 : Cases norm_3d6189a46710_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府大数据主管部门应当建设市级充电基础设施服务平台，为用户提供充电导航、状态查询等服务，并与停车信息管理平台相衔接。 -/
def norm_3d6189a46710_16 : Norm := ⟨"市人民政府大数据主管部门", "建设市级充电基础设施服务平台，为用户提供充电导航、状态查询等服务，并与停车信息管理平台相衔接", .require⟩
theorem cases_3d6189a46710_16 : Cases norm_3d6189a46710_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府住房和城乡建设主管部门应当会同相关部门制定充电基础设施建设服务指南，指引单位和个人申请安装充电基础设施。 -/
def norm_3d6189a46710_17 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "会同相关部门制定充电基础设施建设服务指南，指引单位和个人申请安装充电基础设施", .require⟩
theorem cases_3d6189a46710_17 : Cases norm_3d6189a46710_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　供电企业应当做好充电基础设施配套电网建设与改造，保障电力供应满足充电基础设施需求，为充电基础设施接入电网提供便利条件。 -/
def norm_3d6189a46710_18 : Norm := ⟨"供电企业", "做好充电基础设施配套电网建设与改造，保障电力供应满足充电基础设施需求，为充电基础设施接入电网提供便利条件", .require⟩
theorem cases_3d6189a46710_18 : Cases norm_3d6189a46710_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　充电服务企业应当建立充电数据采集与监测系统。 -/
def norm_3d6189a46710_20 : Norm := ⟨"充电服务企业", "建立充电数据采集与监测系统", .require⟩
theorem cases_3d6189a46710_20 : Cases norm_3d6189a46710_20 .aligned .opposed := obligation _ _

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
-/
/- 原文节选　第十五条　公安机关交通管理部门应当会同城市管理综合执法、自然资源和规划、住房和城乡建设等主管部门根据道路交通安全、承载情况和机动车停放需求，科学合理设置道路停车泊位。 -/
def norm_892e1d1ea7c3_15 : Norm := ⟨"公安机关交通管理部门", "会同城市管理综合执法、自然资源和规划、住房和城乡建设等主管部门根据道路交通安全、承载情况和机动车停放需求，科学合理设置道路停车泊位", .require⟩
theorem cases_892e1d1ea7c3_15 : Cases norm_892e1d1ea7c3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当有序推进智慧交通城市建设，建立全市统一的停车信息管理平台，实现信息查询、车位预约、停车诱导、电子收费等功能服务应用。 -/
def norm_892e1d1ea7c3_19 : Norm := ⟨"市人民政府", "有序推进智慧交通城市建设，建立全市统一的停车信息管理平台，实现信息查询、车位预约、停车诱导、电子收费等功能服务应用", .require⟩
theorem cases_892e1d1ea7c3_19 : Cases norm_892e1d1ea7c3_19 .aligned .opposed := obligation _ _

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
-/
/- 原文节选　第四条　市人民政府应当加强对柳州螺蛳粉产业发展工作的领导，建立健全柳州螺蛳粉产业发展协调机制，将柳州螺蛳粉产业发展纳入国民经济与社会发展规划，做好柳州螺蛳粉产业发展顶层设计，集中资源要素促进柳州螺蛳粉全产业链高质量发展。 -/
def norm_5515cb2c5de3_4 : Norm := ⟨"市人民政府", "加强对柳州螺蛳粉产业发展工作的领导，建立健全柳州螺蛳粉产业发展协调机制，将柳州螺蛳粉产业发展纳入国民经济与社会发展规划，做好柳州螺蛳粉产业发展顶层设计，集中资源要素促进柳州螺蛳粉全产业链高质量发展", .require⟩
theorem cases_5515cb2c5de3_4 : Cases norm_5515cb2c5de3_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当编制柳州螺蛳粉产业发展规划，明确柳州螺蛳粉全产业链发展的总体思路、基本原则、发展目标、重点任务、保障措施等。 -/
def norm_5515cb2c5de3_7 : Norm := ⟨"市人民政府", "编制柳州螺蛳粉产业发展规划，明确柳州螺蛳粉全产业链发展的总体思路、基本原则、发展目标、重点任务、保障措施等", .require⟩
theorem cases_5515cb2c5de3_7 : Cases norm_5515cb2c5de3_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当推动柳州螺蛳粉产业标准化建设，依法建立和健全柳州螺蛳粉全产业链标准体系，发挥标准和标准化的基础性、引领性作用，推动柳州螺蛳粉产业高端化、绿色化、智能化。 -/
def norm_5515cb2c5de3_8 : Norm := ⟨"市人民政府", "推动柳州螺蛳粉产业标准化建设，依法建立和健全柳州螺蛳粉全产业链标准体系，发挥标准和标准化的基础性、引领性作用，推动柳州螺蛳粉产业高端化、绿色化、智能化", .require⟩
theorem cases_5515cb2c5de3_8 : Cases norm_5515cb2c5de3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　柳州螺蛳粉相关行业社会组织应当加强行业自律，建立健全行业规范，推动行业诚信建设，督促、引导本行业生产经营主体公平参与市场竞争。 -/
def norm_5515cb2c5de3_9 : Norm := ⟨"柳州螺蛳粉相关行业社会组织", "加强行业自律，建立健全行业规范，推动行业诚信建设，督促、引导本行业生产经营主体公平参与市场竞争", .require⟩
theorem cases_5515cb2c5de3_9 : Cases norm_5515cb2c5de3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市场监督管理部门应当加强对预包装柳州螺蛳粉产品包装和标识标签的监督管理。 -/
def norm_5515cb2c5de3_19 : Norm := ⟨"市场监督管理部门", "加强对预包装柳州螺蛳粉产品包装和标识标签的监督管理", .require⟩
theorem cases_5515cb2c5de3_19 : Cases norm_5515cb2c5de3_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府及其相关部门应当建立柳州螺蛳粉品牌建设与保护机制，加强地理标志商标、地理标志产品保护、农产品地理标志等区域公用品牌的培育、保护和运用。 -/
def norm_5515cb2c5de3_30 : Norm := ⟨"市人民政府及其相关部门", "建立柳州螺蛳粉品牌建设与保护机制，加强地理标志商标、地理标志产品保护、农产品地理标志等区域公用品牌的培育、保护和运用", .require⟩
theorem cases_5515cb2c5de3_30 : Cases norm_5515cb2c5de3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市场监督管理等相关部门应当加强对柳州螺蛳粉品牌的保护，依法查处侵犯注册商标专用权和制售假冒伪劣产品的行为，推动开展跨区域执法协作，指导被侵权人维护商标权利，保护柳州螺蛳粉的品牌权益。 -/
def norm_5515cb2c5de3_35 : Norm := ⟨"市场监督管理等相关部门", "加强对柳州螺蛳粉品牌的保护，依法查处侵犯注册商标专用权和制售假冒伪劣产品的行为，推动开展跨区域执法协作，指导被侵权人维护商标权利，保护柳州螺蛳粉的品牌权益", .require⟩
theorem cases_5515cb2c5de3_35 : Cases norm_5515cb2c5de3_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府及其相关部门应当建立柳州螺蛳粉专利、商业秘密、植物新品种等保护维权机制，规范和支持知识产权维权机构、法律服务机构、知识产权服务机构、行业社会组织等依法开展知识产权保护和维权服务。 -/
def norm_5515cb2c5de3_36 : Norm := ⟨"市人民政府及其相关部门", "建立柳州螺蛳粉专利、商业秘密、植物新品种等保护维权机制，规范和支持知识产权维权机构、法律服务机构、知识产权服务机构、行业社会组织等依法开展知识产权保护和维权服务", .require⟩
theorem cases_5515cb2c5de3_36 : Cases norm_5515cb2c5de3_36 .aligned .opposed := obligation _ _

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
-/
/- 原文节选　第七条　各级人民政府及其有关部门应当加强柳江流域生态环境保护的宣传教育，普及保护知识，拓宽参与途径，增强公众生态环境保护意识。 -/
def norm_ced97e37df00_7 : Norm := ⟨"各级人民政府及其有关部门", "加强柳江流域生态环境保护的宣传教育，普及保护知识，拓宽参与途径，增强公众生态环境保护意识", .require⟩
theorem cases_ced97e37df00_7 : Cases norm_ced97e37df00_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市生态环境主管部门应当会同市有关部门和县（区）人民政府依法编制柳江流域生态环境保护规划，报市人民政府批准，并向社会公布。 -/
def norm_ced97e37df00_11 : Norm := ⟨"市生态环境主管部门", "会同市有关部门和县（区）人民政府依法编制柳江流域生态环境保护规划，报市人民政府批准，并向社会公布", .require⟩
theorem cases_ced97e37df00_11 : Cases norm_ced97e37df00_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立柳江流域生态环境保护跨县（区）行政区域联防联控、联合应急处置、监管信息共享等机制。 -/
def norm_ced97e37df00_17 : Norm := ⟨"市人民政府", "建立柳江流域生态环境保护跨县（区）行政区域联防联控、联合应急处置、监管信息共享等机制", .require⟩
theorem cases_ced97e37df00_17 : Cases norm_ced97e37df00_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市生态环境主管部门应当会同有关部门将企业事业单位和其他生产经营者破坏柳江流域生态环境的违法信息记入环保信用评价系统，向社会公布违法者名单，作为有关部门实施失信联合惩戒的重要依据。 -/
def norm_ced97e37df00_18 : Norm := ⟨"市生态环境主管部门", "会同有关部门将企业事业单位和其他生产经营者破坏柳江流域生态环境的违法信息记入环保信用评价系统，向社会公布违法者名单，作为有关部门实施失信联合惩戒的重要依据", .require⟩
theorem cases_ced97e37df00_18 : Cases norm_ced97e37df00_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当根据柳江流域生态环境保护的需要，制定柳江干流和主要支流的水质控制目标，并向社会公布。 -/
def norm_ced97e37df00_19 : Norm := ⟨"市人民政府", "根据柳江流域生态环境保护的需要，制定柳江干流和主要支流的水质控制目标，并向社会公布", .require⟩
theorem cases_ced97e37df00_19 : Cases norm_ced97e37df00_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　柳江流域生态环境保护范围内排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水，防止污染水环境。 -/
def norm_ced97e37df00_22 : Norm := ⟨"柳江流域生态环境保护范围内排放工业废水的企业", "采取有效措施，收集和处理产生的全部废水，防止污染水环境", .require⟩
theorem cases_ced97e37df00_22 : Cases norm_ced97e37df00_22 .aligned .opposed := obligation _ _

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_625dff11d637_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_625dff11d637_4 : Cases norm_625dff11d637_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常务委员会应当根据经济社会发展和民主法治建设需要，编制市人民代表大会及其常务委员会立法规划和年度立法计划。 -/
def norm_625dff11d637_8 : Norm := ⟨"常务委员会", "根据经济社会发展和民主法治建设需要，编制市人民代表大会及其常务委员会立法规划和年度立法计划", .require⟩
theorem cases_625dff11d637_8 : Cases norm_625dff11d637_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当加强与市人民代表大会及其常务委员会立法规划和立法计划的衔接工作，统筹协调立法建议项目的征集、立法规划和立法计划的执行。 -/
def norm_625dff11d637_13 : Norm := ⟨"市人民政府", "加强与市人民代表大会及其常务委员会立法规划和立法计划的衔接工作，统筹协调立法建议项目的征集、立法规划和立法计划的执行", .require⟩
theorem cases_625dff11d637_13 : Cases norm_625dff11d637_13 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　市人民代表大会及其常务委员会应当在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。 -/
def norm_625dff11d637_69 : Norm := ⟨"市人民代表大会及其常务委员会", "在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议", .require⟩
theorem cases_625dff11d637_69 : Cases norm_625dff11d637_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　常务委员会应当加强立法智库建设，通过设立地方立法服务基地、聘请立法专家顾问等方式，发挥专家在立法论证咨询、立法理论研究和立法队伍建设等方面的作用。 -/
def norm_625dff11d637_70 : Norm := ⟨"常务委员会", "加强立法智库建设，通过设立地方立法服务基地、聘请立法专家顾问等方式，发挥专家在立法论证咨询、立法理论研究和立法队伍建设等方面的作用", .require⟩
theorem cases_625dff11d637_70 : Cases norm_625dff11d637_70 .aligned .opposed := obligation _ _

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
-/
/- 原文节选　第四条　市人民政府应当将职业教育产教融合纳入国民经济和社会发展规划，建立健全工作协调机制，推行产业、教育、科技和城市融合的职业教育产教融合柳州模式，形成职业教育和产业统筹融合、良性互动的发展格局。 -/
def norm_e7f245f3fbe7_4 : Norm := ⟨"市人民政府", "将职业教育产教融合纳入国民经济和社会发展规划，建立健全工作协调机制，推行产业、教育、科技和城市融合的职业教育产教融合柳州模式，形成职业教育和产业统筹融合、良性互动的发展格局", .require⟩
theorem cases_e7f245f3fbe7_4 : Cases norm_e7f245f3fbe7_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府教育行政部门应当会同人力资源社会保障等有关部门编制职业教育产教融合专项规划，报市人民政府批准后组织实施。 -/
def norm_e7f245f3fbe7_8 : Norm := ⟨"市人民政府教育行政部门", "会同人力资源社会保障等有关部门编制职业教育产教融合专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_e7f245f3fbe7_8 : Cases norm_e7f245f3fbe7_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府财政部门应当会同教育、人力资源社会保障、国资等有关部门按照有关规定对职业教育产教融合项目给予相应的支持。 -/
def norm_e7f245f3fbe7_11 : Norm := ⟨"市人民政府财政部门", "会同教育、人力资源社会保障、国资等有关部门按照有关规定对职业教育产教融合项目给予相应的支持", .require⟩
theorem cases_e7f245f3fbe7_11 : Cases norm_e7f245f3fbe7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府教育行政部门应当会同人力资源社会保障等有关部门建立健全职业教育专业与产业需求匹配制度，编制行业人才需求预测报告，支持职业学校完善学科专业动态调整机制、建设高水平专业（群）和优质专业（群）。 -/
def norm_e7f245f3fbe7_12 : Norm := ⟨"市人民政府教育行政部门", "会同人力资源社会保障等有关部门建立健全职业教育专业与产业需求匹配制度，编制行业人才需求预测报告，支持职业学校完善学科专业动态调整机制、建设高水平专业（群）和优质专业（群）", .require⟩
theorem cases_e7f245f3fbe7_12 : Cases norm_e7f245f3fbe7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府教育行政部门应当会同发展改革、人力资源社会保障、数据等有关部门建立市级职业教育产教融合信息服务平台，整合政府、行业、企业、职业学校等资源，提供职业教育产教融合信息发布、检索、推送等服务。 -/
def norm_e7f245f3fbe7_13 : Norm := ⟨"市人民政府教育行政部门", "会同发展改革、人力资源社会保障、数据等有关部门建立市级职业教育产教融合信息服务平台，整合政府、行业、企业、职业学校等资源，提供职业教育产教融合信息发布、检索、推送等服务", .require⟩
theorem cases_e7f245f3fbe7_13 : Cases norm_e7f245f3fbe7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当建立健全以企业为主体、职业学校为基础、政府推动与社会支持相结合的高技能人才培养体系。 -/
def norm_e7f245f3fbe7_16 : Norm := ⟨"市人民政府", "建立健全以企业为主体、职业学校为基础、政府推动与社会支持相结合的高技能人才培养体系", .require⟩
theorem cases_e7f245f3fbe7_16 : Cases norm_e7f245f3fbe7_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当培育职业教育产教融合跨境服务中介机构，推动职业教育产教融合跨境合作。 -/
def norm_e7f245f3fbe7_22 : Norm := ⟨"市人民政府", "培育职业教育产教融合跨境服务中介机构，推动职业教育产教融合跨境合作", .require⟩
theorem cases_e7f245f3fbe7_22 : Cases norm_e7f245f3fbe7_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当建立职业教育产教融合评价制度，定期组织或者委托第三方机构对职业学校和企业的职业教育产教融合效能进行评价，对市、县（区）人民政府有关部门履行职业教育产教融合职责情况进行督促，评价结果向社会公布。 -/
def norm_e7f245f3fbe7_32 : Norm := ⟨"市人民政府", "建立职业教育产教融合评价制度，定期组织或者委托第三方机构对职业学校和企业的职业教育产教融合效能进行评价，对市、县（区）人民政府有关部门履行职业教育产教融合职责情况进行督促，评价结果向社会公布", .require⟩
theorem cases_e7f245f3fbe7_32 : Cases norm_e7f245f3fbe7_32 .aligned .opposed := obligation _ _

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
-/
/- 原文节选　第十九条　市人民政府和莲花山所在城区人民政府应当加强莲花山保护范围内污水管网、生活垃圾收集设施等基础设施建设，实现污水达标排放和生活垃圾集中处理。 -/
def norm_eea38aadb2d2_19 : Norm := ⟨"市人民政府和莲花山所在城区人民政府", "加强莲花山保护范围内污水管网、生活垃圾收集设施等基础设施建设，实现污水达标排放和生活垃圾集中处理", .require⟩
theorem cases_eea38aadb2d2_19 : Cases norm_eea38aadb2d2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府城乡规划主管部门应当加强对莲花山相关规划实施情况的监督检查。 -/
def norm_eea38aadb2d2_22 : Norm := ⟨"市人民政府城乡规划主管部门", "加强对莲花山相关规划实施情况的监督检查", .require⟩
theorem cases_eea38aadb2d2_22 : Cases norm_eea38aadb2d2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当建立莲花山生态补偿机制，对因承担莲花山生态环境保护责任致使经济发展受到一定限制的有关组织和个人给予补偿。 -/
def norm_eea38aadb2d2_27 : Norm := ⟨"市人民政府", "建立莲花山生态补偿机制，对因承担莲花山生态环境保护责任致使经济发展受到一定限制的有关组织和个人给予补偿", .require⟩
theorem cases_eea38aadb2d2_27 : Cases norm_eea38aadb2d2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府和莲花山所在城区人民政府应当加大对莲花山保护的政策扶持，优先安排生态建设工程和公益性基础设施建设项目。 -/
def norm_eea38aadb2d2_28 : Norm := ⟨"市人民政府和莲花山所在城区人民政府", "加大对莲花山保护的政策扶持，优先安排生态建设工程和公益性基础设施建设项目", .require⟩
theorem cases_eea38aadb2d2_28 : Cases norm_eea38aadb2d2_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府和莲花山所在城区人民政府应当定期向同级人民代表大会常务委员会报告莲花山生态环境保护的情况。 -/
def norm_eea38aadb2d2_29 : Norm := ⟨"市人民政府和莲花山所在城区人民政府", "定期向同级人民代表大会常务委员会报告莲花山生态环境保护的情况", .require⟩
theorem cases_eea38aadb2d2_29 : Cases norm_eea38aadb2d2_29 .aligned .opposed := obligation _ _

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
-/
/- 原文节选　第五条　市人民政府应当加强对餐厨垃圾管理的统一领导和组织协调，并将餐厨垃圾管理工作经费纳入本级预算。 -/
def norm_fc52fb5af7e9_5 : Norm := ⟨"市人民政府", "加强对餐厨垃圾管理的统一领导和组织协调，并将餐厨垃圾管理工作经费纳入本级预算", .require⟩
theorem cases_fc52fb5af7e9_5 : Cases norm_fc52fb5af7e9_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　相关餐饮行业协会应当制定行业自律制度，督促会员单位加强餐厨垃圾产生、交运活动的管理。 -/
def norm_fc52fb5af7e9_7 : Norm := ⟨"相关餐饮行业协会", "制定行业自律制度，督促会员单位加强餐厨垃圾产生、交运活动的管理", .require⟩
theorem cases_fc52fb5af7e9_7 : Cases norm_fc52fb5af7e9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市城市管理执法主管部门应当制定餐厨垃圾产生、收集、运输、处置联单制度，建立全市统一的餐厨垃圾信息化管理平台，对餐厨垃圾产生、收集、运输、处置活动进行有效监督。 -/
def norm_fc52fb5af7e9_15 : Norm := ⟨"市城市管理执法主管部门", "制定餐厨垃圾产生、收集、运输、处置联单制度，建立全市统一的餐厨垃圾信息化管理平台，对餐厨垃圾产生、收集、运输、处置活动进行有效监督", .require⟩
theorem cases_fc52fb5af7e9_15 : Cases norm_fc52fb5af7e9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市城市管理执法主管部门应当会同有关部门制定餐厨垃圾收集、运输、处置应急预案，建立餐厨垃圾应急处理系统，确保紧急或者特殊情况下餐厨垃圾的正常收集、运输、处置。 -/
def norm_fc52fb5af7e9_17 : Norm := ⟨"市城市管理执法主管部门", "会同有关部门制定餐厨垃圾收集、运输、处置应急预案，建立餐厨垃圾应急处理系统，确保紧急或者特殊情况下餐厨垃圾的正常收集、运输、处置", .require⟩
theorem cases_fc52fb5af7e9_17 : Cases norm_fc52fb5af7e9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市管理执法主管部门应当会同有关部门建立行政执法协调联动机制和行政执法信息共享机制，依法、及时、全面查处餐厨垃圾产生、收集、运输和处置中的违法行为。 -/
def norm_fc52fb5af7e9_18 : Norm := ⟨"城市管理执法主管部门", "会同有关部门建立行政执法协调联动机制和行政执法信息共享机制，依法、及时、全面查处餐厨垃圾产生、收集、运输和处置中的违法行为", .require⟩
theorem cases_fc52fb5af7e9_18 : Cases norm_fc52fb5af7e9_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
