import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第七条（节选）　度假区管委会行使下列职权：（一）编制度假区经济社会发展规划，按规定程序报批后，负责组织实施；（二）根据城市总体规划，负责编制度假区的控制性详细规划和专业规划，按规定程序报批后组织实施；（三）依法制定度假区的各项行政管理措施，并组织实施；（四）按规定权限，审批或审核报批度假区内的投资建设项目；（五）统一规划和管理度假区的市政公用基础设施；（六）负责度假区规定权限内的经济建设、城市管理和社会事务等管理工作；（七）负责度假区水域、水资源、水利设施、水系航道、船舶、养殖捕捞等方面的管理工作；（八）协调管理市人民政府有关职能部门设在度假区内的分支机构或派出机构的工作；（九）市人民政府授予的其他职权。
清单职权适用
-/
def check_12f93dcd5b03_7 : Rule := ⟨.power, "度假区管委会行使下列职权：", ["编制度假区经济社会发展规划，按规定程序报批后，负责组织实施", "根据城市总体规划，负责编制度假区的控制性详细规划和专业规划，按规定程序报批后组织实施", "依法制定度假区的各项行政管理措施，并组织实施", "按规定权限，审批或审核报批度假区内的投资建设项目", "统一规划和管理度假区的市政公用基础设施", "负责度假区规定权限内的经济建设、城市管理和社会事务等管理工作", "负责度假区水域、水资源、水利设施、水系航道、船舶、养殖捕捞等方面的管理工作", "协调管理市人民政府有关职能部门设在度假区内的分支机构或派出机构的工作", "市人民政府授予的其他职权"]⟩
theorem rule_12f93dcd5b03_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_12f93dcd5b03_7.items[k]? = some s) (a : eligible e s) :
    review check_12f93dcd5b03_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_12f93dcd5b03_7 e k s h a
example : tests check_12f93dcd5b03_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第十二条（节选）　在开发区投资经营可以采用下列方式：（一）中外合资经营；（二）中外合作经营；（三）外商独资经营；（四）国内企业和其他经济组织及个人独立经营或联合经营；（五）补偿贸易；（六）租赁经营；（七）购买开发区内企业的股票和债券；（八）中华人民共和国法律、法规允许的其他经营方式。
清单许可适用
-/
def check_aaf19dfc6b17_12 : Rule := ⟨.option, "在开发区投资经营可以采用下列方式：", ["中外合资经营", "中外合作经营", "外商独资经营", "国内企业和其他经济组织及个人独立经营或联合经营", "补偿贸易", "租赁经营", "购买开发区内企业的股票和债券", "中华人民共和国法律、法规允许的其他经营方式"]⟩
theorem rule_aaf19dfc6b17_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_aaf19dfc6b17_12.items[k]? = some s) (a : eligible e s) :
    review check_aaf19dfc6b17_12 e (k+1) = resolve .option (e.acted s) :=
  applicable check_aaf19dfc6b17_12 e k s h a
example : tests check_aaf19dfc6b17_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第六条（节选）　基层人民法院是人民调解委员会的业务指导机关，具体承担下列职责：（一）协助司法行政机关做好人民调解员培训工作；（二）开展人民调解协议的司法确认工作；（三）对审判实践中发现的人民调解工作中存在的问题提出司法建议；（四）邀请人民调解员旁听依法公开审理的案件。
清单职责适用
-/
def check_059b6c9e0ed7_6 : Rule := ⟨.responsibility, "基层人民法院是人民调解委员会的业务指导机关，具体承担下列职责：", ["协助司法行政机关做好人民调解员培训工作", "开展人民调解协议的司法确认工作", "对审判实践中发现的人民调解工作中存在的问题提出司法建议", "邀请人民调解员旁听依法公开审理的案件"]⟩
theorem rule_059b6c9e0ed7_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_059b6c9e0ed7_6.items[k]? = some s) (a : eligible e s) :
    review check_059b6c9e0ed7_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_059b6c9e0ed7_6 e k s h a
example : tests check_059b6c9e0ed7_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第五十三条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改地方性法规的必要性、可行性和有关依据；（二）地方性法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_ff1c158752a9_53 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改地方性法规的必要性、可行性和有关依据", "地方性法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_ff1c158752a9_53 (e : Evidence) (k : Nat) (s : String)
    (h : check_ff1c158752a9_53.items[k]? = some s) (a : eligible e s) :
    review check_ff1c158752a9_53 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ff1c158752a9_53 e k s h a
example : tests check_ff1c158752a9_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十四条（节选）　宁波历史文化名城应当保护下列内容：（一）三江交汇、一湖居中的古城格局，历史城区的边界轮廓和天际轮廓，北斗河（护城河）的河道格局和尺度，长春路、望京路、永丰路、和义路、江厦街、灵桥路的道路格局和尺度，望京门、长春门、和义门、东渡门、灵桥门、永丰门历史城门的识别性；（二）鼓楼、天封塔、灵桥、天主教堂、天宁寺塔等城市历史标志性建筑以及与周边环境的协调性；（三）中山路、公园路、镇明路等历史轴线的格局和尺度，孝闻街、偃月街等街巷格局和尺度；（四）鼓楼到偃月街口、偃月街口到天宁寺塔的视线通廊；（五）江北近代开埠通商口岸和甬江沿岸近现代港口工业遗存；（六）甬江、余姚江、奉化江、月湖、北斗河（护城河）、前塘河、中塘河、后塘河、南塘河、西塘河、古运河等河道水系，历史桥梁、驳岸、埠头等历史环境要素。
清单义务适用
-/
def check_584f3ba643b1_24 : Rule := ⟨.duty, "宁波历史文化名城应当保护下列内容：", ["三江交汇、一湖居中的古城格局，历史城区的边界轮廓和天际轮廓，北斗河（护城河）的河道格局和尺度，长春路、望京路、永丰路、和义路、江厦街、灵桥路的道路格局和尺度，望京门、长春门、和义门、东渡门、灵桥门、永丰门历史城门的识别性", "鼓楼、天封塔、灵桥、天主教堂、天宁寺塔等城市历史标志性建筑以及与周边环境的协调性", "中山路、公园路、镇明路等历史轴线的格局和尺度，孝闻街、偃月街等街巷格局和尺度", "鼓楼到偃月街口、偃月街口到天宁寺塔的视线通廊", "江北近代开埠通商口岸和甬江沿岸近现代港口工业遗存", "甬江、余姚江、奉化江、月湖、北斗河（护城河）、前塘河、中塘河、后塘河、南塘河、西塘河、古运河等河道水系，历史桥梁、驳岸、埠头等历史环境要素"]⟩
theorem rule_584f3ba643b1_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_584f3ba643b1_24.items[k]? = some s) (a : eligible e s) :
    review check_584f3ba643b1_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_584f3ba643b1_24 e k s h a
example : tests check_584f3ba643b1_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第三十九条（节选）　历史文化名镇、名村所在地镇（乡）人民政府或者街道办事处在区（县、市）人民政府领导下做好历史文化名镇、名村保护的日常管理工作，具体承担下列职责：（一）按照保护规划，制定历史文化名镇、名村保护实施方案，组织实施保护；（二）完善基础设施，合理利用历史文化资源；（三）开展消防安全宣传教育，落实消防安全网格化管理措施，组织防灾抢险演练；（四）指导、督促村（居）民委员会在职责范围内做好保护工作；（五）配合历史建筑保护主管部门做好对历史建筑的普查、登记工作。
清单职责适用
-/
def check_584f3ba643b1_39 : Rule := ⟨.responsibility, "历史文化名镇、名村所在地镇（乡）人民政府或者街道办事处在区（县、市）人民政府领导下做好历史文化名镇、名村保护的日常管理工作，具体承担下列职责：", ["按照保护规划，制定历史文化名镇、名村保护实施方案，组织实施保护", "完善基础设施，合理利用历史文化资源", "开展消防安全宣传教育，落实消防安全网格化管理措施，组织防灾抢险演练", "指导、督促村（居）民委员会在职责范围内做好保护工作", "配合历史建筑保护主管部门做好对历史建筑的普查、登记工作"]⟩
theorem rule_584f3ba643b1_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_584f3ba643b1_39.items[k]? = some s) (a : eligible e s) :
    review check_584f3ba643b1_39 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_584f3ba643b1_39 e k s h a
example : tests check_584f3ba643b1_39 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二十九条（节选）　经批准占用、挖掘城市道路的单位和个人，应当遵守下列规定：（一）按照批准的期限、范围和要求占用、挖掘，不准擅自变更；（二）在施工现场设置明显标志和安全防围设施；（三）施工应当采取有效措施降低噪声、控制扬尘和路面污染；（四）不得压占检查井、消防栓、雨水口等设施；（五）遇到测量标志、地下管线、文物保护标志等设施时，应当立即采取保护措施，不得移位、损坏；（六）工程完成后，应当及时按照有关技术要求回填夯实；（七）占用结束后，及时清理占用现场，恢复城市道路原状。
清单义务适用
-/
def check_d9814042bbfa_29 : Rule := ⟨.duty, "经批准占用、挖掘城市道路的单位和个人，应当遵守下列规定：", ["按照批准的期限、范围和要求占用、挖掘，不准擅自变更", "在施工现场设置明显标志和安全防围设施", "施工应当采取有效措施降低噪声、控制扬尘和路面污染", "不得压占检查井、消防栓、雨水口等设施", "遇到测量标志、地下管线、文物保护标志等设施时，应当立即采取保护措施，不得移位、损坏", "工程完成后，应当及时按照有关技术要求回填夯实", "占用结束后，及时清理占用现场，恢复城市道路原状"]⟩
theorem rule_d9814042bbfa_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_d9814042bbfa_29.items[k]? = some s) (a : eligible e s) :
    review check_d9814042bbfa_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d9814042bbfa_29 e k s h a
example : tests check_d9814042bbfa_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第二十一条（节选）　装修垃圾产生单位和个人应当承担下列义务：（一）装饰装修前将装修时间、地点、规模等信息告知管理责任人；（二）不得将装修垃圾混入生活垃圾暂存、收运,装修垃圾中的有害垃圾投放至有害垃圾收集容器；（三）装修垃圾分类装袋、捆绑，及时交由经依法核准的运输单位运送至资源化利用企业或者堆放到管理责任人确定的暂存设施、场所。
清单义务适用
-/
def check_4308aac2db1e_21 : Rule := ⟨.duty, "装修垃圾产生单位和个人应当承担下列义务：", ["装饰装修前将装修时间、地点、规模等信息告知管理责任人", "不得将装修垃圾混入生活垃圾暂存、收运,装修垃圾中的有害垃圾投放至有害垃圾收集容器", "装修垃圾分类装袋、捆绑，及时交由经依法核准的运输单位运送至资源化利用企业或者堆放到管理责任人确定的暂存设施、场所"]⟩
theorem rule_4308aac2db1e_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_4308aac2db1e_21.items[k]? = some s) (a : eligible e s) :
    review check_4308aac2db1e_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4308aac2db1e_21 e k s h a
example : tests check_4308aac2db1e_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第十条（节选）　房地产中介合同应当包括下列主要内容：（一）合同双方当事人名称（姓名）、住所；（二）中介服务项目名称、内容、要求和标准；（三）合同履行的期限；（四）中介服务收费的数额和支付方式、时间；（五）违约责任和纠纷解决方式；（六）双方当事人约定的其他内容。
清单义务适用
-/
def check_985123821291_10 : Rule := ⟨.duty, "房地产中介合同应当包括下列主要内容：", ["合同双方当事人名称（姓名）、住所", "中介服务项目名称、内容、要求和标准", "合同履行的期限", "中介服务收费的数额和支付方式、时间", "违约责任和纠纷解决方式", "双方当事人约定的其他内容"]⟩
theorem rule_985123821291_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_985123821291_10.items[k]? = some s) (a : eligible e s) :
    review check_985123821291_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_985123821291_10 e k s h a
example : tests check_985123821291_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第十六条（节选）　旅游主管部门应当履行以下职责：（一）宣传有关法律、法规；（二）指导、监督旅游景区的经营管理者保护和合理利用旅游资源；（三）指导、监督旅游景区的经营管理者制定景区管理制度；（四）指导、监督旅游景区的经营管理者开展旅游服务活动；（五）维护旅游者的合法权益，设立并公布投诉电话并接受其投诉；（六）依法查处相关违法行为以及其他应当依法履行的职责。
清单义务适用
-/
def check_3973bc4a6843_16 : Rule := ⟨.duty, "旅游主管部门应当履行以下职责：", ["宣传有关法律、法规", "指导、监督旅游景区的经营管理者保护和合理利用旅游资源", "指导、监督旅游景区的经营管理者制定景区管理制度", "指导、监督旅游景区的经营管理者开展旅游服务活动", "维护旅游者的合法权益，设立并公布投诉电话并接受其投诉", "依法查处相关违法行为以及其他应当依法履行的职责"]⟩
theorem rule_3973bc4a6843_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_3973bc4a6843_16.items[k]? = some s) (a : eligible e s) :
    review check_3973bc4a6843_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3973bc4a6843_16 e k s h a
example : tests check_3973bc4a6843_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第五条（节选）　市和县（市）、区司法行政部门是法制宣传教育工作的主管部门，依法履行以下职责：（一）贯彻执行有关法制宣传教育的法律、法规、决议、决定；（二）制定本行政区域内的法制宣传教育工作规划和年度计划；（三）指导、协调、检查和考核本行政区域内的法制宣传教育工作；（四）组织法制宣传教育培训和考试；（五）开展调查研究，总结推广法制宣传教育工作经验；（六）组织法学专家、法律工作者和法制宣传教育志愿者开展法制宣传教育工作；（七）编印、发放法制宣传教育教材、资料；（八）承办法制宣传教育的其他工作事项。
清单职责适用
-/
def check_ad434c1bc0a2_5 : Rule := ⟨.responsibility, "市和县（市）、区司法行政部门是法制宣传教育工作的主管部门，依法履行以下职责：", ["贯彻执行有关法制宣传教育的法律、法规、决议、决定", "制定本行政区域内的法制宣传教育工作规划和年度计划", "指导、协调、检查和考核本行政区域内的法制宣传教育工作", "组织法制宣传教育培训和考试", "开展调查研究，总结推广法制宣传教育工作经验", "组织法学专家、法律工作者和法制宣传教育志愿者开展法制宣传教育工作", "编印、发放法制宣传教育教材、资料", "承办法制宣传教育的其他工作事项"]⟩
theorem rule_ad434c1bc0a2_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad434c1bc0a2_5.items[k]? = some s) (a : eligible e s) :
    review check_ad434c1bc0a2_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_ad434c1bc0a2_5 e k s h a
example : tests check_ad434c1bc0a2_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第十三条（节选）　从事燃气经营活动的企业，应当具备下列许可条件：（一）符合燃气专项规划要求；（二）有符合国家标准的燃气气源和燃气设施；（三）有固定的经营场所；（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；（五）有健全的经营方案和完善的安全管理制度；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_96e9ff15fea7_13 : Rule := ⟨.duty, "从事燃气经营活动的企业，应当具备下列许可条件：", ["符合燃气专项规划要求", "有符合国家标准的燃气气源和燃气设施", "有固定的经营场所", "企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格", "有健全的经营方案和完善的安全管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_96e9ff15fea7_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_96e9ff15fea7_13.items[k]? = some s) (a : eligible e s) :
    review check_96e9ff15fea7_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_96e9ff15fea7_13 e k s h a
example : tests check_96e9ff15fea7_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第十四条（节选）　从事瓶装燃气经营活动的个人，应当具备下列许可条件：（一）有稳定的、符合国家和省标准的燃气气源；（二）有符合国家标准的贮存、充装、配送等相应的场地、设施、设备和工具；（三）有与经营规模相适应的管理、技术人员；（四）有健全的安全管理制度和经营方案并明确安全责任人；（五）有相应的安全事故责任承担能力；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_96e9ff15fea7_14 : Rule := ⟨.duty, "从事瓶装燃气经营活动的个人，应当具备下列许可条件：", ["有稳定的、符合国家和省标准的燃气气源", "有符合国家标准的贮存、充装、配送等相应的场地、设施、设备和工具", "有与经营规模相适应的管理、技术人员", "有健全的安全管理制度和经营方案并明确安全责任人", "有相应的安全事故责任承担能力", "法律、法规规定的其他条件"]⟩
theorem rule_96e9ff15fea7_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_96e9ff15fea7_14.items[k]? = some s) (a : eligible e s) :
    review check_96e9ff15fea7_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_96e9ff15fea7_14 e k s h a
example : tests check_96e9ff15fea7_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第十八条（节选）　海洋渔业船舶生产经营单位、所有者对渔业船舶的安全生产负全面责任，除履行《浙江省渔业管理条例》等法律、法规规定的安全生产职责外，还应当履行下列安全生产管理职责：（一）对本单位所属渔业船舶实施编组管理；（二）建立渔业船舶作业生产、互救等协作制度；（三）确保渔业船舶按照要求配备和使用通信设备、自动识别系统，不得在生产作业时屏蔽、关闭或者损毁通信设备、自动识别系统。
清单义务适用
-/
def check_5502998de470_18 : Rule := ⟨.duty, "海洋渔业船舶生产经营单位、所有者对渔业船舶的安全生产负全面责任，除履行《浙江省渔业管理条例》等法律、法规规定的安全生产职责外，还应当履行下列安全生产管理职责：", ["对本单位所属渔业船舶实施编组管理", "建立渔业船舶作业生产、互救等协作制度", "确保渔业船舶按照要求配备和使用通信设备、自动识别系统，不得在生产作业时屏蔽、关闭或者损毁通信设备、自动识别系统"]⟩
theorem rule_5502998de470_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_5502998de470_18.items[k]? = some s) (a : eligible e s) :
    review check_5502998de470_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5502998de470_18 e k s h a
example : tests check_5502998de470_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第八条（节选）　项目保护单位应当具备下列条件：（一）具有掌握并保存、保护该项目知识、技艺及有关原始资料、实物的能力；（二）具有开展传承、展示、传播活动的场所、专业人员等相关条件；（三）具有实施该项目保护实施方案的能力。
清单义务适用
-/
def check_518174251823_8 : Rule := ⟨.duty, "项目保护单位应当具备下列条件：", ["具有掌握并保存、保护该项目知识、技艺及有关原始资料、实物的能力", "具有开展传承、展示、传播活动的场所、专业人员等相关条件", "具有实施该项目保护实施方案的能力"]⟩
theorem rule_518174251823_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_518174251823_8.items[k]? = some s) (a : eligible e s) :
    review check_518174251823_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_518174251823_8 e k s h a
example : tests check_518174251823_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
