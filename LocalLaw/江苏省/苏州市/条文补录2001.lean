import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第六条（节选）　苏州国家历史文化名城保护议事协调机构的办事机构设在姑苏区人民政府，具体负责下列工作：（一）组织拟订保护名录和调整方案；（二）宣传、贯彻有关历史文化名城保护的法律、法规；（三）组织或者协助有关部门开展历史文化名城保护工作情况调查、研究和信息的收集、整理；（四）组织开展历史文化名城保护方面的教育培训、学术研究和对外交流；（五）苏州国家历史文化名城保护议事协调机构赋予的其他职责。
清单职责适用
-/
def check_f0485f73fb01_6 : Rule := ⟨.responsibility, "苏州国家历史文化名城保护议事协调机构的办事机构设在姑苏区人民政府，具体负责下列工作：", ["组织拟订保护名录和调整方案", "宣传、贯彻有关历史文化名城保护的法律、法规", "组织或者协助有关部门开展历史文化名城保护工作情况调查、研究和信息的收集、整理", "组织开展历史文化名城保护方面的教育培训、学术研究和对外交流", "苏州国家历史文化名城保护议事协调机构赋予的其他职责"]⟩
theorem rule_f0485f73fb01_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0485f73fb01_6.items[k]? = some s) (a : eligible e s) :
    review check_f0485f73fb01_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_f0485f73fb01_6 e k s h a
example : tests check_f0485f73fb01_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第三十六条（节选）　乘客应当遵守下列文明乘车规定：（一）在站点区域内候车，有序上下车；（二）有序乘坐公共汽车，并主动为有需要帮助的乘客让座；（三）使用手机等电子设备时按照规定保持静音或者控制外放音量；（四）不携带超大、超重、超长或者可能污损车辆、损伤其他乘客的物品；（五）不在车厢或者场站内饮酒、吸烟、乞讨、随地吐痰、乱扔垃圾等；（六）足额购票、投币、刷卡或者主动出示乘车票证，不使用过期、伪造或者他人专用的乘车票证；（七）不携带除导盲犬、扶助犬外的犬只和其他可能危及乘客人身安全或者行驶安全的动物上车；（八）法律、法规的其他规定。
清单义务适用
-/
def check_b348a4d7de94_36 : Rule := ⟨.duty, "乘客应当遵守下列文明乘车规定：", ["在站点区域内候车，有序上下车", "有序乘坐公共汽车，并主动为有需要帮助的乘客让座", "使用手机等电子设备时按照规定保持静音或者控制外放音量", "不携带超大、超重、超长或者可能污损车辆、损伤其他乘客的物品", "不在车厢或者场站内饮酒、吸烟、乞讨、随地吐痰、乱扔垃圾等", "足额购票、投币、刷卡或者主动出示乘车票证，不使用过期、伪造或者他人专用的乘车票证", "不携带除导盲犬、扶助犬外的犬只和其他可能危及乘客人身安全或者行驶安全的动物上车", "法律、法规的其他规定"]⟩
theorem rule_b348a4d7de94_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_b348a4d7de94_36.items[k]? = some s) (a : eligible e s) :
    review check_b348a4d7de94_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b348a4d7de94_36 e k s h a
example : tests check_b348a4d7de94_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第二十八条（节选）　游艇俱乐部等专业服务单位应当遵守下列安全管理规定：（一）建立游艇安全和防治污染管理制度，配备相应的专职管理人员；（二）具有相应的停泊水域、码头、安全设施和通信设备；（三）具有游艇日常检修、维护、保养的设施和能力；（四）具有回收和处理游艇废弃物、残油、垃圾的设施和能力；（五）具有安全和防治污染的措施、应急预案，并具备相应的应急救助能力。
清单义务适用
-/
def check_633b3e8c3d07_28 : Rule := ⟨.duty, "游艇俱乐部等专业服务单位应当遵守下列安全管理规定：", ["建立游艇安全和防治污染管理制度，配备相应的专职管理人员", "具有相应的停泊水域、码头、安全设施和通信设备", "具有游艇日常检修、维护、保养的设施和能力", "具有回收和处理游艇废弃物、残油、垃圾的设施和能力", "具有安全和防治污染的措施、应急预案，并具备相应的应急救助能力"]⟩
theorem rule_633b3e8c3d07_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_633b3e8c3d07_28.items[k]? = some s) (a : eligible e s) :
    review check_633b3e8c3d07_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_633b3e8c3d07_28 e k s h a
example : tests check_633b3e8c3d07_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第七条（节选）　古村落所在地镇人民政府负责古村落的日常管理，具体承担以下工作职责：（一）组织编制、公布和实施古村落保护规划；（二）制定古村落保护实施方案，组织实施保护项目；（三）完善古村落基础设施，合理利用古村落资源；（四）落实消防安全责任；（五）指导、督促村民委员会做好古村落保护工作。
清单职责适用
-/
def check_4b4dd3722bfd_7 : Rule := ⟨.responsibility, "古村落所在地镇人民政府负责古村落的日常管理，具体承担以下工作职责：", ["组织编制、公布和实施古村落保护规划", "制定古村落保护实施方案，组织实施保护项目", "完善古村落基础设施，合理利用古村落资源", "落实消防安全责任", "指导、督促村民委员会做好古村落保护工作"]⟩
theorem rule_4b4dd3722bfd_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b4dd3722bfd_7.items[k]? = some s) (a : eligible e s) :
    review check_4b4dd3722bfd_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_4b4dd3722bfd_7 e k s h a
example : tests check_4b4dd3722bfd_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第九条（节选）　申报苏州市古村落的，镇人民政府应当向市规划部门提供下列材料：（一）古村落历史沿革、地方特色和历史文化价值的说明；（二）传统格局和历史风貌的现状说明；（三）文物古迹清单；（四）非物质文化遗产项目情况说明；（五）已采取的保护措施和拟保护范围。
清单义务适用
-/
def check_4b4dd3722bfd_9 : Rule := ⟨.duty, "申报苏州市古村落的，镇人民政府应当向市规划部门提供下列材料：", ["古村落历史沿革、地方特色和历史文化价值的说明", "传统格局和历史风貌的现状说明", "文物古迹清单", "非物质文化遗产项目情况说明", "已采取的保护措施和拟保护范围"]⟩
theorem rule_4b4dd3722bfd_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b4dd3722bfd_9.items[k]? = some s) (a : eligible e s) :
    review check_4b4dd3722bfd_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4b4dd3722bfd_9 e k s h a
example : tests check_4b4dd3722bfd_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第十二条（节选）　古村落保护规划应当包括下列主要内容：（一）保护原则、保护内容和保护范围；（二）重点保护区和风貌协调区的划定；（三）保护措施、开发强度和建设控制要求；（四）传统格局和历史风貌保护要求；（五）保护规划实施方案。
清单义务适用
-/
def check_4b4dd3722bfd_12 : Rule := ⟨.duty, "古村落保护规划应当包括下列主要内容：", ["保护原则、保护内容和保护范围", "重点保护区和风貌协调区的划定", "保护措施、开发强度和建设控制要求", "传统格局和历史风貌保护要求", "保护规划实施方案"]⟩
theorem rule_4b4dd3722bfd_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b4dd3722bfd_12.items[k]? = some s) (a : eligible e s) :
    review check_4b4dd3722bfd_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4b4dd3722bfd_12 e k s h a
example : tests check_4b4dd3722bfd_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第十八条（节选）　公共体育健身设施以及其他对外开放的体育健身设施应当符合下列基本要求：（一）符合国家和省规定的质量标准；（二）建立维修、保养制度，保持设施完好；（三）在醒目位置上标明使用方法和注意事项。
清单义务适用
-/
def check_36d476ebea05_18 : Rule := ⟨.duty, "公共体育健身设施以及其他对外开放的体育健身设施应当符合下列基本要求：", ["符合国家和省规定的质量标准", "建立维修、保养制度，保持设施完好", "在醒目位置上标明使用方法和注意事项"]⟩
theorem rule_36d476ebea05_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_36d476ebea05_18.items[k]? = some s) (a : eligible e s) :
    review check_36d476ebea05_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_36d476ebea05_18 e k s h a
example : tests check_36d476ebea05_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三十五条（节选）　在河道管理范围内，任何单位和个人不得从事下列活动：（一）设置鱼罾、鱼簖、地笼网和其他影响行洪输水的捕鱼设施；（二）养殖、投放福寿螺、牛蛙、鳄龟、巴西龟等外来物种或者其他非本地物种种质资源；（三）清洗马桶、痰盂等物品；（四）排放居民生活污水、居民宰杀畜禽污水、居民饲养动物污水；（五）丢弃船舶和浮动设施；（六）倾倒、排放、堆放、填埋矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物；（七）炸鱼、毒鱼、电鱼；（八）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_11feb2690c8f_35 : Rule := ⟨.prohibition, "在河道管理范围内，任何单位和个人不得从事下列活动：", ["设置鱼罾、鱼簖、地笼网和其他影响行洪输水的捕鱼设施", "养殖、投放福寿螺、牛蛙、鳄龟、巴西龟等外来物种或者其他非本地物种种质资源", "清洗马桶、痰盂等物品", "排放居民生活污水、居民宰杀畜禽污水、居民饲养动物污水", "丢弃船舶和浮动设施", "倾倒、排放、堆放、填埋矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物", "炸鱼、毒鱼、电鱼", "法律、法规禁止的其他行为"]⟩
theorem rule_11feb2690c8f_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_11feb2690c8f_35.items[k]? = some s) (a : eligible e s) :
    review check_11feb2690c8f_35 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_11feb2690c8f_35 e k s h a
example : tests check_11feb2690c8f_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第十四条（节选）　湿地保护规划应当包括下列主要内容：（一）湿地资源分布情况、类型、特点、生态功能等状况；（二）总体要求、目标任务、总体布局以及保护范围、保护重点和保障措施；（三）湿地的生态、文化、历史内涵等本地特色；（四）湿地可持续利用方式和要求；（五）湿地生态、社会及经济效益分析和评价。
清单义务适用
-/
def check_e1a12cb1528a_14 : Rule := ⟨.duty, "湿地保护规划应当包括下列主要内容：", ["湿地资源分布情况、类型、特点、生态功能等状况", "总体要求、目标任务、总体布局以及保护范围、保护重点和保障措施", "湿地的生态、文化、历史内涵等本地特色", "湿地可持续利用方式和要求", "湿地生态、社会及经济效益分析和评价"]⟩
theorem rule_e1a12cb1528a_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_e1a12cb1528a_14.items[k]? = some s) (a : eligible e s) :
    review check_e1a12cb1528a_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e1a12cb1528a_14 e k s h a
example : tests check_e1a12cb1528a_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第八条（节选）　防洪工程管理机构受同级水行政主管部门的委托，行使下列职责：（一）负责防洪工程的运行、维修和养护等日常管理工作；（二）按照防洪工程管理规范要求，负责防洪工程的检查、观测工作，建立健全防洪工程技术档案；（三）制止侵占、破坏、毁损防洪工程等违法行为；（四）对涉及防洪工程安全的各项活动进行监督检查；（五）对单位或者个人在防洪工程管理范围内建设各类防洪工程实施技术指导和监督；（六）执行同级水行政主管部门交办的其他事项。
清单职责适用
-/
def check_0f3546ea7ea9_8 : Rule := ⟨.responsibility, "防洪工程管理机构受同级水行政主管部门的委托，行使下列职责：", ["负责防洪工程的运行、维修和养护等日常管理工作", "按照防洪工程管理规范要求，负责防洪工程的检查、观测工作，建立健全防洪工程技术档案", "制止侵占、破坏、毁损防洪工程等违法行为", "对涉及防洪工程安全的各项活动进行监督检查", "对单位或者个人在防洪工程管理范围内建设各类防洪工程实施技术指导和监督", "执行同级水行政主管部门交办的其他事项"]⟩
theorem rule_0f3546ea7ea9_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_0f3546ea7ea9_8.items[k]? = some s) (a : eligible e s) :
    review check_0f3546ea7ea9_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_0f3546ea7ea9_8 e k s h a
example : tests check_0f3546ea7ea9_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
