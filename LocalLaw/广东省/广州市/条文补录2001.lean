import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文节选
第十条（节选）　传统风貌建筑的保护责任人应当履行下列保护责任：（一）保障结构安全，保持原有外观风貌，确保消防、防灾等设施、设备的正常使用，发现险情时及时采取排险措施，并向有关部门报告；（二）按照保护图则的要求使用、利用、维护、修缮；（三）配合区人民政府、镇人民政府、街道办事处以及住房城乡建设等相关部门组织的房屋安全普查、工程巡查和应急抢险等活动；（四）传统风貌建筑转让、出租、出借、委托管理的，将保护修缮要求书面告知受让人、承租人、借用人和受托人；（五）法律、法规规定的其他要求。
清单义务适用
-/
def check_c6754fa86e76_10 : Rule := ⟨.duty, "传统风貌建筑的保护责任人应当履行下列保护责任：", ["保障结构安全，保持原有外观风貌，确保消防、防灾等设施、设备的正常使用，发现险情时及时采取排险措施，并向有关部门报告", "按照保护图则的要求使用、利用、维护、修缮", "配合区人民政府、镇人民政府、街道办事处以及住房城乡建设等相关部门组织的房屋安全普查、工程巡查和应急抢险等活动", "传统风貌建筑转让、出租、出借、委托管理的，将保护修缮要求书面告知受让人、承租人、借用人和受托人", "法律、法规规定的其他要求"]⟩
theorem rule_c6754fa86e76_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_c6754fa86e76_10.items[k]? = some s) (a : eligible e s) :
    review check_c6754fa86e76_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c6754fa86e76_10 e k s h a
example : tests check_c6754fa86e76_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第二十八条（节选）　公共体育设施的管理和维护责任人，应当履行以下责任：（一）建立健全管理制度和服务规范；（二）使用符合国家安全标准的设施，并在显著位置标明设施的使用方法、注意事项及安全提示；（三）定期对设施进行保养、检查并及时维修；（四）按照国家标准配备安全防护设备以及人员；（五）符合国家和省的其他相关规定。
清单义务适用
-/
def check_f8e710213dd4_28 : Rule := ⟨.duty, "公共体育设施的管理和维护责任人，应当履行以下责任：", ["建立健全管理制度和服务规范", "使用符合国家安全标准的设施，并在显著位置标明设施的使用方法、注意事项及安全提示", "定期对设施进行保养、检查并及时维修", "按照国家标准配备安全防护设备以及人员", "符合国家和省的其他相关规定"]⟩
theorem rule_f8e710213dd4_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_f8e710213dd4_28.items[k]? = some s) (a : eligible e s) :
    review check_f8e710213dd4_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f8e710213dd4_28 e k s h a
example : tests check_f8e710213dd4_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第十七条（节选）　以公共图书馆服务范围内常住人口为基数计算，馆藏纸质信息资源人均拥有量到2020年应当达到下列要求：（一）市级公共图书馆合计达到一册（件）以上；（二）区域总馆和镇、街道分馆合计达到二册（件）以上。
清单义务适用
-/
def check_c0555304d246_17 : Rule := ⟨.duty, "以公共图书馆服务范围内常住人口为基数计算，馆藏纸质信息资源人均拥有量到2020年应当达到下列要求：", ["市级公共图书馆合计达到一册（件）以上", "区域总馆和镇、街道分馆合计达到二册（件）以上"]⟩
theorem rule_c0555304d246_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_c0555304d246_17.items[k]? = some s) (a : eligible e s) :
    review check_c0555304d246_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c0555304d246_17 e k s h a
example : tests check_c0555304d246_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第十八条（节选）　以公共图书馆服务范围内常住人口为基数计算，公共图书馆年人均入藏纸质信息资源应当达到下列要求：（一）市级公共图书馆不少于0.06册（件）；（二）区域总馆和镇、街道分馆合计不少于0.14册（件）。
清单义务适用
-/
def check_c0555304d246_18 : Rule := ⟨.duty, "以公共图书馆服务范围内常住人口为基数计算，公共图书馆年人均入藏纸质信息资源应当达到下列要求：", ["市级公共图书馆不少于0.06册（件）", "区域总馆和镇、街道分馆合计不少于0.14册（件）"]⟩
theorem rule_c0555304d246_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_c0555304d246_18.items[k]? = some s) (a : eligible e s) :
    review check_c0555304d246_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c0555304d246_18 e k s h a
example : tests check_c0555304d246_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第四十四条（节选）　公共图书馆用户享有以下权利：（一）平等获取信息和知识；（二）免费、平等获得公共图书馆基本服务；（三）向公共图书馆或者文化行政主管部门提出建议和意见，并及时获得回复；（四）依照有关规定获得公共图书馆提供的其他服务。
清单权利适用
-/
def check_c0555304d246_44 : Rule := ⟨.right, "公共图书馆用户享有以下权利：", ["平等获取信息和知识", "免费、平等获得公共图书馆基本服务", "向公共图书馆或者文化行政主管部门提出建议和意见，并及时获得回复", "依照有关规定获得公共图书馆提供的其他服务"]⟩
theorem rule_c0555304d246_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_c0555304d246_44.items[k]? = some s) (a : eligible e s) :
    review check_c0555304d246_44 e (k+1) = resolve .right (e.acted s) :=
  applicable check_c0555304d246_44 e k s h a
example : tests check_c0555304d246_44 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第十六条（节选）　在本市历史文化名城保护规划中应当明确下列重点保护内容：（一）白云山、帽峰山、九连山等山体山脉，以及以珠江、流溪河、增江等为主体的河流、河涌水系；（二）从北京路至天字码头的古代城市传统中轴线，从越秀山镇海楼经中山纪念碑、中山纪念堂、人民公园、广州起义路、海珠广场至海珠桥的近代城市传统中轴线，古城城廓遗存，珠江生态文化带，历史水系，以及其沿线历史文化遗产；（三）白云山至中山大学北门广场和白云山至越秀山至珠江的山江视廊；（四）体现岭南文化中心地、海上丝绸之路发祥地、中国民主革命策源地、改革开放排头兵、华侨文化聚集地等历史文化价值和反映本市历史文化风貌的历史文化街区、历史文化名镇、历史文化名村、传统村落、历史风貌区、传统街巷、骑楼街、不可移动文物、革命遗存、历史建筑、传统风貌建筑；（五）体现广州地域生产特色和产业发展历史进程的工业遗产、农业文化遗产、水务遗产；（六）传统文化艺术、民俗风情、民间工艺等突出反映岭南文化的非物质文化遗产；（七）市人民政府确定的其他保护重点。
清单义务适用
-/
def check_f9130055c8cc_16 : Rule := ⟨.duty, "在本市历史文化名城保护规划中应当明确下列重点保护内容：", ["白云山、帽峰山、九连山等山体山脉，以及以珠江、流溪河、增江等为主体的河流、河涌水系", "从北京路至天字码头的古代城市传统中轴线，从越秀山镇海楼经中山纪念碑、中山纪念堂、人民公园、广州起义路、海珠广场至海珠桥的近代城市传统中轴线，古城城廓遗存，珠江生态文化带，历史水系，以及其沿线历史文化遗产", "白云山至中山大学北门广场和白云山至越秀山至珠江的山江视廊", "体现岭南文化中心地、海上丝绸之路发祥地、中国民主革命策源地、改革开放排头兵、华侨文化聚集地等历史文化价值和反映本市历史文化风貌的历史文化街区、历史文化名镇、历史文化名村、传统村落、历史风貌区、传统街巷、骑楼街、不可移动文物、革命遗存、历史建筑、传统风貌建筑", "体现广州地域生产特色和产业发展历史进程的工业遗产、农业文化遗产、水务遗产", "传统文化艺术、民俗风情、民间工艺等突出反映岭南文化的非物质文化遗产", "市人民政府确定的其他保护重点"]⟩
theorem rule_f9130055c8cc_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_f9130055c8cc_16.items[k]? = some s) (a : eligible e s) :
    review check_f9130055c8cc_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f9130055c8cc_16 e k s h a
example : tests check_f9130055c8cc_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第八条（节选）　经批准进行快速路维修、养护工程及其他工程施工作业时，必须遵守下列规定：（一）施工人员穿着有安全标志的服装；（二）设置施工警示、限速、导向标志；（三）夜间和雨雾天气作业，现场必须设置防雾灯或反光警示标志。
清单义务适用
-/
def check_2697bb2360ec_8 : Rule := ⟨.duty, "经批准进行快速路维修、养护工程及其他工程施工作业时，必须遵守下列规定：", ["施工人员穿着有安全标志的服装", "设置施工警示、限速、导向标志", "夜间和雨雾天气作业，现场必须设置防雾灯或反光警示标志"]⟩
theorem rule_2697bb2360ec_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_2697bb2360ec_8.items[k]? = some s) (a : eligible e s) :
    review check_2697bb2360ec_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2697bb2360ec_8 e k s h a
example : tests check_2697bb2360ec_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十七条（节选）　申请开展宗教教育培训依法办理审批或者备案，应当向市宗教事务部门提交以下材料：（一）开展宗教教育培训的传承、历史和宗旨，拟举办宗教教育培训的地点、教育培训计划；（二）授课人员的简历、学历证书；（三）教育培训大纲、课程设置情况和所用教材、讲义等；（四）经费主要来源说明以及有关证明文件；（五）教育培训场地等基础设施和设备情况说明；（六）管理组织成员和主要负责人情况，有关规章制度。
清单义务适用
-/
def check_e73e734fcea9_27 : Rule := ⟨.duty, "申请开展宗教教育培训依法办理审批或者备案，应当向市宗教事务部门提交以下材料：", ["开展宗教教育培训的传承、历史和宗旨，拟举办宗教教育培训的地点、教育培训计划", "授课人员的简历、学历证书", "教育培训大纲、课程设置情况和所用教材、讲义等", "经费主要来源说明以及有关证明文件", "教育培训场地等基础设施和设备情况说明", "管理组织成员和主要负责人情况，有关规章制度"]⟩
theorem rule_e73e734fcea9_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_e73e734fcea9_27.items[k]? = some s) (a : eligible e s) :
    review check_e73e734fcea9_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e73e734fcea9_27 e k s h a
example : tests check_e73e734fcea9_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二十五条（节选）　非许可类装饰装修废弃物管理责任人应当履行下列义务：（一）明确非许可类装饰装修废弃物投放时间、监督投诉方式等事项；（二）围蔽非许可类装饰装修废弃物暂存场所，并保持整洁；（三）督促按照规定投放非许可类装饰装修废弃物，劝阻、制止不当和违法投放行为。
清单义务适用
-/
def check_a50098e4f01b_25 : Rule := ⟨.duty, "非许可类装饰装修废弃物管理责任人应当履行下列义务：", ["明确非许可类装饰装修废弃物投放时间、监督投诉方式等事项", "围蔽非许可类装饰装修废弃物暂存场所，并保持整洁", "督促按照规定投放非许可类装饰装修废弃物，劝阻、制止不当和违法投放行为"]⟩
theorem rule_a50098e4f01b_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_a50098e4f01b_25.items[k]? = some s) (a : eligible e s) :
    review check_a50098e4f01b_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a50098e4f01b_25 e k s h a
example : tests check_a50098e4f01b_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二十六条（节选）　排放非许可类装饰装修废弃物的单位和个人应当承担下列义务：（一）装饰装修前将装修时间、地点、规模等信息告知管理责任人；（二）不得将非许可类装饰装修废弃物混入生活垃圾暂存、收运，非许可类装饰装修废弃物中的有害垃圾投放至有害垃圾收集容器；（三）非许可类装饰装修废弃物应当袋装收集、定点投放至非许可类装饰装修废弃物暂存场所，沿途泄漏、遗撒的应当立即清除；（四）支付非许可类装饰装修废弃物运输、消纳等处置费用。
清单义务适用
-/
def check_a50098e4f01b_26 : Rule := ⟨.duty, "排放非许可类装饰装修废弃物的单位和个人应当承担下列义务：", ["装饰装修前将装修时间、地点、规模等信息告知管理责任人", "不得将非许可类装饰装修废弃物混入生活垃圾暂存、收运，非许可类装饰装修废弃物中的有害垃圾投放至有害垃圾收集容器", "非许可类装饰装修废弃物应当袋装收集、定点投放至非许可类装饰装修废弃物暂存场所，沿途泄漏、遗撒的应当立即清除", "支付非许可类装饰装修废弃物运输、消纳等处置费用"]⟩
theorem rule_a50098e4f01b_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_a50098e4f01b_26.items[k]? = some s) (a : eligible e s) :
    review check_a50098e4f01b_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a50098e4f01b_26 e k s h a
example : tests check_a50098e4f01b_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第八条（节选）　房屋使用安全责任人应当承担下列房屋使用安全责任：（一）按照建筑规划、设计的要求和不动产权属证明记载的用途，合理使用房屋；（二）进行房屋装饰装修及其他相关活动不得影响房屋安全；（三）检查、维修房屋，及时排除房屋安全隐患；（四）按照规定进行房屋安全鉴定，并对危险房屋采取治理措施，排除安全隐患；（五）按照规定进行白蚁防治；（六）配合各级人民政府、住房城乡建设行政主管部门组织的房屋使用安全普查、巡查和应急抢险等活动；（七）法律、法规、规章规定的其他责任。
清单义务适用
-/
def check_f9097eda5949_8 : Rule := ⟨.duty, "房屋使用安全责任人应当承担下列房屋使用安全责任：", ["按照建筑规划、设计的要求和不动产权属证明记载的用途，合理使用房屋", "进行房屋装饰装修及其他相关活动不得影响房屋安全", "检查、维修房屋，及时排除房屋安全隐患", "按照规定进行房屋安全鉴定，并对危险房屋采取治理措施，排除安全隐患", "按照规定进行白蚁防治", "配合各级人民政府、住房城乡建设行政主管部门组织的房屋使用安全普查、巡查和应急抢险等活动", "法律、法规、规章规定的其他责任"]⟩
theorem rule_f9097eda5949_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_f9097eda5949_8.items[k]? = some s) (a : eligible e s) :
    review check_f9097eda5949_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f9097eda5949_8 e k s h a
example : tests check_f9097eda5949_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十二条（节选）　市旅游发展规划的编制应当包括以下内容：（一）明确本市旅游主题形象和发展战略，提出旅游业发展目标及其依据；（二）明确本市旅游产品开发的方向、特色与主要内容，提出旅游发展重点项目，对其空间及时序作出安排；（三）对步行街（区）、历史文化景点、大型主题公园、森林公园以及具有明显旅游价值、功能的城市标志性建筑、市政公用设施、企业等区域，作出游客规模、流量、流向以及接待服务需求预测，并据此提出旅游节点设置和空间布局的技术要点建议；（四）明确本市旅游业发展的各要素结构、空间布局及供给要素的比例关系，并按照可持续发展原则，提出合理的措施；（五）明确旅游资源开发和周边生态环境保护的目标、措施、分阶段实施步骤及标准；（六）对具有旅游价值的非物质文化遗产，提出开发、利用和保护方案；（七）编制旅游发展规划的相关规范及标准规定的其他内容。
清单义务适用
-/
def check_f7b9a5611aae_22 : Rule := ⟨.duty, "市旅游发展规划的编制应当包括以下内容：", ["明确本市旅游主题形象和发展战略，提出旅游业发展目标及其依据", "明确本市旅游产品开发的方向、特色与主要内容，提出旅游发展重点项目，对其空间及时序作出安排", "对步行街（区）、历史文化景点、大型主题公园、森林公园以及具有明显旅游价值、功能的城市标志性建筑、市政公用设施、企业等区域，作出游客规模、流量、流向以及接待服务需求预测，并据此提出旅游节点设置和空间布局的技术要点建议", "明确本市旅游业发展的各要素结构、空间布局及供给要素的比例关系，并按照可持续发展原则，提出合理的措施", "明确旅游资源开发和周边生态环境保护的目标、措施、分阶段实施步骤及标准", "对具有旅游价值的非物质文化遗产，提出开发、利用和保护方案", "编制旅游发展规划的相关规范及标准规定的其他内容"]⟩
theorem rule_f7b9a5611aae_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_f7b9a5611aae_22.items[k]? = some s) (a : eligible e s) :
    review check_f7b9a5611aae_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f7b9a5611aae_22 e k s h a
example : tests check_f7b9a5611aae_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三十条（节选）　旅游者享有以下权利：（一）知悉旅游经营者所提供的产品及服务的真实情况；（二）自主选择旅游经营者及其所提供的产品或者服务的方式和内容；（三）要求旅游经营者按照约定或者国家标准、行业标准、地方标准提供质量与价格相符的服务；（四）人格尊严、民族风俗习惯及宗教信仰得到尊重；（五）因购买或接受旅游经营者的产品或服务受到人身、财产损害，依法获得赔偿；（六）法律、法规、规章规定或者旅游合同约定的其他权利。
清单权利适用
-/
def check_f7b9a5611aae_30 : Rule := ⟨.right, "旅游者享有以下权利：", ["知悉旅游经营者所提供的产品及服务的真实情况", "自主选择旅游经营者及其所提供的产品或者服务的方式和内容", "要求旅游经营者按照约定或者国家标准、行业标准、地方标准提供质量与价格相符的服务", "人格尊严、民族风俗习惯及宗教信仰得到尊重", "因购买或接受旅游经营者的产品或服务受到人身、财产损害，依法获得赔偿", "法律、法规、规章规定或者旅游合同约定的其他权利"]⟩
theorem rule_f7b9a5611aae_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_f7b9a5611aae_30.items[k]? = some s) (a : eligible e s) :
    review check_f7b9a5611aae_30 e (k+1) = resolve .right (e.acted s) :=
  applicable check_f7b9a5611aae_30 e k s h a
example : tests check_f7b9a5611aae_30 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四十八条（节选）　旅行社组织旅游活动或者接待旅游者时，应当履行下列告知义务：（一）事先向旅游者明确说明旅游地需要特别遵守、尊重的有关法律法规、规章制度、环境保护以及环境卫生管理、风俗习惯、宗教信仰等注意事项；（二）向出境旅游者说明有关外汇兑换、出入境海关检查的规定以及旅程需搭乘交通工具的安全注意事项；（三）旅游费用中所含保险的种类，以及可以向游客推荐购买的保险种类；（四）法律、法规规定的其他应当告知的事项。
清单义务适用
-/
def check_f7b9a5611aae_48 : Rule := ⟨.duty, "旅行社组织旅游活动或者接待旅游者时，应当履行下列告知义务：", ["事先向旅游者明确说明旅游地需要特别遵守、尊重的有关法律法规、规章制度、环境保护以及环境卫生管理、风俗习惯、宗教信仰等注意事项", "向出境旅游者说明有关外汇兑换、出入境海关检查的规定以及旅程需搭乘交通工具的安全注意事项", "旅游费用中所含保险的种类，以及可以向游客推荐购买的保险种类", "法律、法规规定的其他应当告知的事项"]⟩
theorem rule_f7b9a5611aae_48 (e : Evidence) (k : Nat) (s : String)
    (h : check_f7b9a5611aae_48.items[k]? = some s) (a : eligible e s) :
    review check_f7b9a5611aae_48 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f7b9a5611aae_48 e k s h a
example : tests check_f7b9a5611aae_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第三十二条（节选）　学校及其教师不得实施下列增加未成年学生课业负担的行为：（一）在国家教育行政管理部门规定的教学内容之外增加新的教学内容；（二）削减、挤占体育、艺术等非升学考试科目课时用于升学考试科目教学；（三）利用寒暑假期和法定节假日为义务教育阶段的未成年学生集体补课；（四）超过国家教育行政管理部门规定的作业量布置家庭作业；（五）组织、动员未成年学生参加校内、校外课业补习班；（六）增加未成年学生课业负担的其他行为。
清单禁止适用
-/
def check_d166b0c88325_32 : Rule := ⟨.prohibition, "学校及其教师不得实施下列增加未成年学生课业负担的行为：", ["在国家教育行政管理部门规定的教学内容之外增加新的教学内容", "削减、挤占体育、艺术等非升学考试科目课时用于升学考试科目教学", "利用寒暑假期和法定节假日为义务教育阶段的未成年学生集体补课", "超过国家教育行政管理部门规定的作业量布置家庭作业", "组织、动员未成年学生参加校内、校外课业补习班", "增加未成年学生课业负担的其他行为"]⟩
theorem rule_d166b0c88325_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_d166b0c88325_32.items[k]? = some s) (a : eligible e s) :
    review check_d166b0c88325_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d166b0c88325_32 e k s h a
example : tests check_d166b0c88325_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第二十四条（节选）　建设单位申请工程建设方案审查的，应当向水务行政主管部门提交以下材料：（一）申请书；（二）建设项目所依据的文件；（三）建设项目涉及防洪部分的初步方案；（四）建设项目防洪评价报告；（五）建设项目占用河道、河涌、湖泊、山塘、水库管理范围内水域和土地情况的说明。
清单义务适用
-/
def check_ec3525720597_24 : Rule := ⟨.duty, "建设单位申请工程建设方案审查的，应当向水务行政主管部门提交以下材料：", ["申请书", "建设项目所依据的文件", "建设项目涉及防洪部分的初步方案", "建设项目防洪评价报告", "建设项目占用河道、河涌、湖泊、山塘、水库管理范围内水域和土地情况的说明"]⟩
theorem rule_ec3525720597_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_ec3525720597_24.items[k]? = some s) (a : eligible e s) :
    review check_ec3525720597_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ec3525720597_24 e k s h a
example : tests check_ec3525720597_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第二十八条（节选）　单位和个人申请拆除和转移水工程及其有关设施的，应当向水务行政主管部门提交以下材料：（一）申请书；（二）拆除和转移水工程及其有关设施的依据和理由；（三）对水工程运行管理、水质影响的说明和拟采取的补救措施。
清单义务适用
-/
def check_ec3525720597_28 : Rule := ⟨.duty, "单位和个人申请拆除和转移水工程及其有关设施的，应当向水务行政主管部门提交以下材料：", ["申请书", "拆除和转移水工程及其有关设施的依据和理由", "对水工程运行管理、水质影响的说明和拟采取的补救措施"]⟩
theorem rule_ec3525720597_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_ec3525720597_28.items[k]? = some s) (a : eligible e s) :
    review check_ec3525720597_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ec3525720597_28 e k s h a
example : tests check_ec3525720597_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第三十七条（节选）　建设单位申请公共排水设施设计方案审查的，应当向排水行政主管部门提交以下材料：（一）申请书；（二）公共排水设施的设计方案；（三）城乡规划行政管理部门出具的相关文件。
清单义务适用
-/
def check_ec3525720597_37 : Rule := ⟨.duty, "建设单位申请公共排水设施设计方案审查的，应当向排水行政主管部门提交以下材料：", ["申请书", "公共排水设施的设计方案", "城乡规划行政管理部门出具的相关文件"]⟩
theorem rule_ec3525720597_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_ec3525720597_37.items[k]? = some s) (a : eligible e s) :
    review check_ec3525720597_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ec3525720597_37 e k s h a
example : tests check_ec3525720597_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第二十五条（节选）　申请办理《广州市建筑废弃物处置证》应当具备以下条件：（一）具有符合海事、港务法律、法规规定的相关证件；（二）运输建筑废弃物的船舶总核载质量五百吨以上，船底密闭、安装行驶及装卸记录仪；（三）具有健全的技术、质量、安全和监测管理制度；（四）具有固定的办公场地以及机械、设备和船舶停放点。
清单义务适用
-/
def check_d3b001ac09d2_25 : Rule := ⟨.duty, "申请办理《广州市建筑废弃物处置证》应当具备以下条件：", ["具有符合海事、港务法律、法规规定的相关证件", "运输建筑废弃物的船舶总核载质量五百吨以上，船底密闭、安装行驶及装卸记录仪", "具有健全的技术、质量、安全和监测管理制度", "具有固定的办公场地以及机械、设备和船舶停放点"]⟩
theorem rule_d3b001ac09d2_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3b001ac09d2_25.items[k]? = some s) (a : eligible e s) :
    review check_d3b001ac09d2_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d3b001ac09d2_25 e k s h a
example : tests check_d3b001ac09d2_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第三十条（节选）　任何单位和个人不得实施下列破坏水域市容环境卫生的行为：（一）在水域市容环境卫生管理范围内乱摆设、乱搭建、乱张贴、乱涂写、乱刻画、乱拉挂、乱堆放；（二）向水域丢弃或者倾倒瓜果皮核、纸屑、烟蒂、包装袋、发泡饭盒、饮料瓶罐等生活垃圾；（三）向水域倾倒修剪花草树木产生的枝叶；（四）向水域倾倒或者排放粪便、建筑废弃物、淤泥、未进行沉淀处理的泥浆水；（五）向水域抛弃动物尸体；（六）在水域市容环境卫生管理范围内建造和使用直接将粪便排入水域的厕所；（七）船舶装卸或者运输散体物料、其他废弃物时向水域漏撒；（八）清扫、冲洗码头、车船和水域市容环境卫生管理范围内的道路、建筑物、构筑物以及相关设备、设施时，将垃圾、渣土、沙石等冲、扫至水域；（九）在河道、河涌、湖泊、水库、水渠的水域市容环境卫生管理范围内设置农贸市场或者家畜、家禽等养殖场；（十）破坏水域市容环境卫生的其他行为。
清单禁止适用
-/
def check_d3b001ac09d2_30 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列破坏水域市容环境卫生的行为：", ["在水域市容环境卫生管理范围内乱摆设、乱搭建、乱张贴、乱涂写、乱刻画、乱拉挂、乱堆放", "向水域丢弃或者倾倒瓜果皮核、纸屑、烟蒂、包装袋、发泡饭盒、饮料瓶罐等生活垃圾", "向水域倾倒修剪花草树木产生的枝叶", "向水域倾倒或者排放粪便、建筑废弃物、淤泥、未进行沉淀处理的泥浆水", "向水域抛弃动物尸体", "在水域市容环境卫生管理范围内建造和使用直接将粪便排入水域的厕所", "船舶装卸或者运输散体物料、其他废弃物时向水域漏撒", "清扫、冲洗码头、车船和水域市容环境卫生管理范围内的道路、建筑物、构筑物以及相关设备、设施时，将垃圾、渣土、沙石等冲、扫至水域", "在河道、河涌、湖泊、水库、水渠的水域市容环境卫生管理范围内设置农贸市场或者家畜、家禽等养殖场", "破坏水域市容环境卫生的其他行为"]⟩
theorem rule_d3b001ac09d2_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3b001ac09d2_30.items[k]? = some s) (a : eligible e s) :
    review check_d3b001ac09d2_30 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d3b001ac09d2_30 e k s h a
example : tests check_d3b001ac09d2_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第十五条（节选）　湿地保护规划应当包括以下内容：（一）湿地资源分布情况、类型及特点、水资源、野生动植物资源状况；（二）保护和利用的总体要求、目标、保护范围和保护重点；（三）湿地生态保护重点建设项目与建设布局；（四）投资估算以及生态、社会、经济效益分析和评价；（五）保护方式和措施，包括自然保护区、湿地公园、湿地保护小区等的建设规划。
清单义务适用
-/
def check_67d15eb20b3b_15 : Rule := ⟨.duty, "湿地保护规划应当包括以下内容：", ["湿地资源分布情况、类型及特点、水资源、野生动植物资源状况", "保护和利用的总体要求、目标、保护范围和保护重点", "湿地生态保护重点建设项目与建设布局", "投资估算以及生态、社会、经济效益分析和评价", "保护方式和措施，包括自然保护区、湿地公园、湿地保护小区等的建设规划"]⟩
theorem rule_67d15eb20b3b_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_67d15eb20b3b_15.items[k]? = some s) (a : eligible e s) :
    review check_67d15eb20b3b_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_67d15eb20b3b_15 e k s h a
example : tests check_67d15eb20b3b_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第十二条（节选）　检察机关应当履行下列预防职务犯罪的职责：（一）结合查办职务犯罪案件情况，依法开展案件预防、提出检察建议；（二）针对职务犯罪易发、多发领域，开展重点预防；（三）建立行贿犯罪档案系统，向社会提供查询服务；（四）应有关单位要求，指导、协助开展预防职务犯罪工作，提供预防咨询和预防指引；（五）结合查办职务犯罪案件情况，开展预防职务犯罪宣传和教育活动；（六）针对职务犯罪发生的原因、特点和规律进行预防研究，提出预防对策和建议；（七）法律、法规规定的其他预防职务犯罪的职责。
清单义务适用
-/
def check_d5f65e098446_12 : Rule := ⟨.duty, "检察机关应当履行下列预防职务犯罪的职责：", ["结合查办职务犯罪案件情况，依法开展案件预防、提出检察建议", "针对职务犯罪易发、多发领域，开展重点预防", "建立行贿犯罪档案系统，向社会提供查询服务", "应有关单位要求，指导、协助开展预防职务犯罪工作，提供预防咨询和预防指引", "结合查办职务犯罪案件情况，开展预防职务犯罪宣传和教育活动", "针对职务犯罪发生的原因、特点和规律进行预防研究，提出预防对策和建议", "法律、法规规定的其他预防职务犯罪的职责"]⟩
theorem rule_d5f65e098446_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_d5f65e098446_12.items[k]? = some s) (a : eligible e s) :
    review check_d5f65e098446_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d5f65e098446_12 e k s h a
example : tests check_d5f65e098446_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第十三条（节选）　审判机关应当履行下列预防职务犯罪的职责：（一）结合审理职务犯罪和其他有关犯罪案件情况，依法提出司法建议；（二）结合审理职务犯罪和其他有关犯罪案件情况，开展预防职务犯罪宣传和教育活动；（三）针对职务犯罪发生的原因、特点和规律进行预防研究，提出预防对策和建议；（四）法律、法规规定的其他预防职务犯罪的职责。
清单义务适用
-/
def check_d5f65e098446_13 : Rule := ⟨.duty, "审判机关应当履行下列预防职务犯罪的职责：", ["结合审理职务犯罪和其他有关犯罪案件情况，依法提出司法建议", "结合审理职务犯罪和其他有关犯罪案件情况，开展预防职务犯罪宣传和教育活动", "针对职务犯罪发生的原因、特点和规律进行预防研究，提出预防对策和建议", "法律、法规规定的其他预防职务犯罪的职责"]⟩
theorem rule_d5f65e098446_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_d5f65e098446_13.items[k]? = some s) (a : eligible e s) :
    review check_d5f65e098446_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d5f65e098446_13 e k s h a
example : tests check_d5f65e098446_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第十四条（节选）　监察机关应当履行下列预防职务犯罪的职责：（一）建立健全行政机关及其工作人员职务犯罪风险预警机制；（二）依法对行政监察对象的执法、廉政、效能情况进行监察；（三）纠正消极履行行政职责的行为，调查处理行政违纪、违法行为；（四）组织建设电子监察系统，开展对行政行为的电子监察；（五）组织开展廉政法制教育；（六）定期向社会通报预防职务犯罪工作情况；（七）法律、法规规定的其他预防职务犯罪的职责。
清单义务适用
-/
def check_d5f65e098446_14 : Rule := ⟨.duty, "监察机关应当履行下列预防职务犯罪的职责：", ["建立健全行政机关及其工作人员职务犯罪风险预警机制", "依法对行政监察对象的执法、廉政、效能情况进行监察", "纠正消极履行行政职责的行为，调查处理行政违纪、违法行为", "组织建设电子监察系统，开展对行政行为的电子监察", "组织开展廉政法制教育", "定期向社会通报预防职务犯罪工作情况", "法律、法规规定的其他预防职务犯罪的职责"]⟩
theorem rule_d5f65e098446_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_d5f65e098446_14.items[k]? = some s) (a : eligible e s) :
    review check_d5f65e098446_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d5f65e098446_14 e k s h a
example : tests check_d5f65e098446_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第十六条（节选）　履行国有资产出资人职责的部门应当履行下列预防职务犯罪的职责：（一）督促、指导国有公司、企业建立健全预防职务犯罪制度体系；（二）督促、指导国有公司、企业完善法人治理结构，推进董事会建设，加强监事会监督，建立健全重大决策、重要人事任免、重大项目安排、大额度资金运作的集体决策制度，促进国有公司、企业科学民主决策；（三）规范国有公司、企业产权交易、无偿划转等行为，并对其进行监督检查；（四）加强对国有公司、企业负责人的经济责任审计；（五）法律、法规规定的其他预防职务犯罪的职责。
清单义务适用
-/
def check_d5f65e098446_16 : Rule := ⟨.duty, "履行国有资产出资人职责的部门应当履行下列预防职务犯罪的职责：", ["督促、指导国有公司、企业建立健全预防职务犯罪制度体系", "督促、指导国有公司、企业完善法人治理结构，推进董事会建设，加强监事会监督，建立健全重大决策、重要人事任免、重大项目安排、大额度资金运作的集体决策制度，促进国有公司、企业科学民主决策", "规范国有公司、企业产权交易、无偿划转等行为，并对其进行监督检查", "加强对国有公司、企业负责人的经济责任审计", "法律、法规规定的其他预防职务犯罪的职责"]⟩
theorem rule_d5f65e098446_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_d5f65e098446_16.items[k]? = some s) (a : eligible e s) :
    review check_d5f65e098446_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d5f65e098446_16 e k s h a
example : tests check_d5f65e098446_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
