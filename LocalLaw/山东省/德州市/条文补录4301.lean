import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第八条（节选）　餐饮服务经营者不得有下列餐饮浪费行为：（一）诱导、误导消费者超量点餐；（二）设置最低消费额；（三）以提供套餐服务的方式，推销过量宴席；（四）组织违背厉行节约、反对浪费、公序良俗的餐饮促销活动；（五）法律、法规规定的其他禁止行为。
逐项禁令核对
-/
def check_7762918f51a3_8 : Rule := ⟨.prohibition, "餐饮服务经营者不得有下列餐饮浪费行为：", ["诱导、误导消费者超量点餐", "设置最低消费额", "以提供套餐服务的方式，推销过量宴席", "组织违背厉行节约、反对浪费、公序良俗的餐饮促销活动", "法律、法规规定的其他禁止行为"]⟩
theorem rule_7762918f51a3_8 (e : Evidence) (k : Nat) (s : String) (h : check_7762918f51a3_8.items[k]? = some s) :
    (review check_7762918f51a3_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7762918f51a3_8 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_7762918f51a3_8 e k s h, applicable check_7762918f51a3_8 e k s h⟩
example : probes check_7762918f51a3_8 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十六条（节选）　市、大运河沿线县（区）人民政府及其有关部门应当在符合国土空间规划、流域综合治理规划、大运河文化遗产保护规划和生态保护红线等其他保护性要求的前提下，推动开展下列大运河文化遗产活化利用活动：（一）依托大运河国家文化公园和黄河国家文化公园建设，连接大运河、黄河德州段之间的水系、道路，推进码头与公路、铁路枢纽衔接，支持适宜河段依法开展旅游通航，传承和弘扬大禹治水等大运河传统文化，畅通水脉、传承文脉；（二）科学规划和建设博物馆、纪念馆、传承基地等各类大运河文化遗产展陈传承设施；（三）依托沿线苏禄王墓、四女寺枢纽、德州码头（仓储）建筑群、夏津古桑树群、古贝春酒厂旧址、德工机械厂旧址等本地特色文化资源，打造专题场馆，发展文化创意、娱乐、数字经济等高附加值产业；（四）将大运河文化遗产特有元素和符号应用于建筑、场所、交通设施等空间；（五）建设运河绿道等健身休闲设施，开展马拉松、健步走、骑行、赛龙舟等体育活动；（六）开发休闲康养、生态观光等新型业态，推广大运河特色旅游产品及精品线路，培育具有德州特色的运河城市品牌，推动文化产业与旅游休闲产业深度融合、协同发展；（七）其他有利于大运河文化遗产保护传承利用的活动。
逐项履行核对
-/
def check_c277aa3a10cc_26 : Rule := ⟨.duty, "市、大运河沿线县（区）人民政府及其有关部门应当在符合国土空间规划、流域综合治理规划、大运河文化遗产保护规划和生态保护红线等其他保护性要求的前提下，推动开展下列大运河文化遗产活化利用活动：", ["依托大运河国家文化公园和黄河国家文化公园建设，连接大运河、黄河德州段之间的水系、道路，推进码头与公路、铁路枢纽衔接，支持适宜河段依法开展旅游通航，传承和弘扬大禹治水等大运河传统文化，畅通水脉、传承文脉", "科学规划和建设博物馆、纪念馆、传承基地等各类大运河文化遗产展陈传承设施", "依托沿线苏禄王墓、四女寺枢纽、德州码头（仓储）建筑群、夏津古桑树群、古贝春酒厂旧址、德工机械厂旧址等本地特色文化资源，打造专题场馆，发展文化创意、娱乐、数字经济等高附加值产业", "将大运河文化遗产特有元素和符号应用于建筑、场所、交通设施等空间", "建设运河绿道等健身休闲设施，开展马拉松、健步走、骑行、赛龙舟等体育活动", "开发休闲康养、生态观光等新型业态，推广大运河特色旅游产品及精品线路，培育具有德州特色的运河城市品牌，推动文化产业与旅游休闲产业深度融合、协同发展", "其他有利于大运河文化遗产保护传承利用的活动"]⟩
theorem rule_c277aa3a10cc_26 (e : Evidence) (k : Nat) (s : String) (h : check_c277aa3a10cc_26.items[k]? = some s) :
    (review check_c277aa3a10cc_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c277aa3a10cc_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c277aa3a10cc_26 e k s h, applicable check_c277aa3a10cc_26 e k s h⟩
example : probes check_c277aa3a10cc_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第十五条（节选）　施工单位施工，应当采取下列扬尘污染防治措施：（一）施工工地周围按照规范要求设置围挡或者围墙；（二）施工工地出入口进行硬化，设置车辆清洗和污水收集设施，车辆冲洗干净后方可驶出；（三）施工工地内的车行道路应当硬化，并辅以洒水等防尘措施；（四）施工工地内的裸露地面应当覆盖防尘网或者铺装、绿化；（五）施工工地内的物料堆场以及未及时清运的建筑土方、工程渣土、建筑垃圾等，应当采取覆盖、密闭、洒水等防尘措施；（六）施工工地作业产生泥浆的，应当设置泥浆池、泥浆沟，确保泥浆不溢流，废弃泥浆采用密封式罐车清运；（七）施工现场采取洒水、喷淋、保洁等防尘措施。
逐项履行核对
-/
def check_0470e0d492b7_15 : Rule := ⟨.duty, "施工单位施工，应当采取下列扬尘污染防治措施：", ["施工工地周围按照规范要求设置围挡或者围墙", "施工工地出入口进行硬化，设置车辆清洗和污水收集设施，车辆冲洗干净后方可驶出", "施工工地内的车行道路应当硬化，并辅以洒水等防尘措施", "施工工地内的裸露地面应当覆盖防尘网或者铺装、绿化", "施工工地内的物料堆场以及未及时清运的建筑土方、工程渣土、建筑垃圾等，应当采取覆盖、密闭、洒水等防尘措施", "施工工地作业产生泥浆的，应当设置泥浆池、泥浆沟，确保泥浆不溢流，废弃泥浆采用密封式罐车清运", "施工现场采取洒水、喷淋、保洁等防尘措施"]⟩
theorem rule_0470e0d492b7_15 (e : Evidence) (k : Nat) (s : String) (h : check_0470e0d492b7_15.items[k]? = some s) :
    (review check_0470e0d492b7_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0470e0d492b7_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0470e0d492b7_15 e k s h, applicable check_0470e0d492b7_15 e k s h⟩
example : probes check_0470e0d492b7_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十条（节选）　物料堆放场所应当采取下列扬尘污染防治措施：（一）物料堆放区域应当与道路隔离，及时清除散落的物料，保持物料堆放区域和道路整洁；（二）堆场的场坪、路面应当进行硬化处理；（三）堆场物料应当采取密闭方式贮存，不能密闭的，堆场周边应当配备高于堆存物料的围挡、防风抑尘网等设施，料堆采取相应的覆盖、喷淋等防风抑尘措施；（四）装卸物料应当采取密闭方式，露天装卸物料应当强化洒水、喷淋等抑尘措施；（五）采用密闭输送设备作业的，在装卸处配备吸尘、喷淋等防尘设施，并且保持防尘设施的正常使用；（六）堆场场区出入口应当配置车辆清洗设施，车辆冲洗干净方可驶出。
逐项履行核对
-/
def check_0470e0d492b7_20 : Rule := ⟨.duty, "物料堆放场所应当采取下列扬尘污染防治措施：", ["物料堆放区域应当与道路隔离，及时清除散落的物料，保持物料堆放区域和道路整洁", "堆场的场坪、路面应当进行硬化处理", "堆场物料应当采取密闭方式贮存，不能密闭的，堆场周边应当配备高于堆存物料的围挡、防风抑尘网等设施，料堆采取相应的覆盖、喷淋等防风抑尘措施", "装卸物料应当采取密闭方式，露天装卸物料应当强化洒水、喷淋等抑尘措施", "采用密闭输送设备作业的，在装卸处配备吸尘、喷淋等防尘设施，并且保持防尘设施的正常使用", "堆场场区出入口应当配置车辆清洗设施，车辆冲洗干净方可驶出"]⟩
theorem rule_0470e0d492b7_20 (e : Evidence) (k : Nat) (s : String) (h : check_0470e0d492b7_20.items[k]? = some s) :
    (review check_0470e0d492b7_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0470e0d492b7_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0470e0d492b7_20 e k s h, applicable check_0470e0d492b7_20 e k s h⟩
example : probes check_0470e0d492b7_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第九条（节选）　公民应当遵守下列交通文明行为规范：（一）驾驶机动车不得以手持方式使用电话或者其他电子产品，按规定使用灯光、喇叭，不得随意变道、加塞，遇有警车、消防车、救护车、工程救险车等执行紧急任务时应当主动让行，经过积水路段时减速行驶，行经人行横道时应当礼让行人；（二）驾驶非机动车不得逆向行驶或者进入机动车道、人行道行驶，行驶中不得以手持方式使用电话，不得违反规定载人、载物，等候交通信号灯时不得超越停止线；（三）行人不得闯红灯、乱穿马路，不得跨越道路隔离设施，遇机动车礼让时应当快速通过；（四）机动车和非机动车应当在规定的地点有序停放，不得占用人行道、盲道和消防通道等公共通道；（五）乘坐公共交通工具应当遵守乘车秩序，维护驾驶人安全驾驶，主动为有需要的乘客让座；（六）驾驶和乘坐机动车时，不得向车外抛洒物品；（七）公共汽车、出租汽车驾驶人应当安全行驶、文明待客、规范服务，保持车辆干净整洁，上下客时不得违规停靠，不得甩客、欺客和无故拒载，出租汽车驾驶人应当主动出具发票；（八）互联网租赁交通工具使用者应当按规定区域停放车辆，不得随意丢弃或者故意损坏，运营企业应当规范用户停车行为，及时清理违规停放车辆；（九）快递、外卖等物流配送从业人员应当遵守交通安全规范，不得实施妨碍道路交通安全的行为；（十）应当遵守的其他交通文明行为规范。
逐项履行核对
-/
def check_ca88c5c4a100_9 : Rule := ⟨.duty, "公民应当遵守下列交通文明行为规范：", ["驾驶机动车不得以手持方式使用电话或者其他电子产品，按规定使用灯光、喇叭，不得随意变道、加塞，遇有警车、消防车、救护车、工程救险车等执行紧急任务时应当主动让行，经过积水路段时减速行驶，行经人行横道时应当礼让行人", "驾驶非机动车不得逆向行驶或者进入机动车道、人行道行驶，行驶中不得以手持方式使用电话，不得违反规定载人、载物，等候交通信号灯时不得超越停止线", "行人不得闯红灯、乱穿马路，不得跨越道路隔离设施，遇机动车礼让时应当快速通过", "机动车和非机动车应当在规定的地点有序停放，不得占用人行道、盲道和消防通道等公共通道", "乘坐公共交通工具应当遵守乘车秩序，维护驾驶人安全驾驶，主动为有需要的乘客让座", "驾驶和乘坐机动车时，不得向车外抛洒物品", "公共汽车、出租汽车驾驶人应当安全行驶、文明待客、规范服务，保持车辆干净整洁，上下客时不得违规停靠，不得甩客、欺客和无故拒载，出租汽车驾驶人应当主动出具发票", "互联网租赁交通工具使用者应当按规定区域停放车辆，不得随意丢弃或者故意损坏，运营企业应当规范用户停车行为，及时清理违规停放车辆", "快递、外卖等物流配送从业人员应当遵守交通安全规范，不得实施妨碍道路交通安全的行为", "应当遵守的其他交通文明行为规范"]⟩
theorem rule_ca88c5c4a100_9 (e : Evidence) (k : Nat) (s : String) (h : check_ca88c5c4a100_9.items[k]? = some s) :
    (review check_ca88c5c4a100_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ca88c5c4a100_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ca88c5c4a100_9 e k s h, applicable check_ca88c5c4a100_9 e k s h⟩
example : probes check_ca88c5c4a100_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第十一条（节选）　公民应当遵守下列社区文明行为规范：（一）遵守社区居民公约、管理规约，配合社区工作者、物业服务企业依照有关规定开展服务和管理工作；（二）邻里之间和睦相处，互谅互助，构建和谐的邻里关系；（三）不得在公共区域私搭乱建、堆放杂物，不得占用公共绿地种菜；（四）不得违反用电安全规定，私拉电线为电动车充电；（五）装修作业或者进行娱乐、健身等活动时，应当采取有效措施控制音量，合理安排时间，避免干扰他人正常生活；（六）按规定停放车辆，不得妨碍共有道路通行，不得擅自占用他人停车位，不得堵塞他人车库出入口，不得占用、堵塞消防通道，及时移离废旧车辆；（七）不得向室外抛掷物品；（八）不得违反规定饲养家禽家畜；（九）应当遵守的其他社区文明行为规范。
逐项履行核对
-/
def check_ca88c5c4a100_11 : Rule := ⟨.duty, "公民应当遵守下列社区文明行为规范：", ["遵守社区居民公约、管理规约，配合社区工作者、物业服务企业依照有关规定开展服务和管理工作", "邻里之间和睦相处，互谅互助，构建和谐的邻里关系", "不得在公共区域私搭乱建、堆放杂物，不得占用公共绿地种菜", "不得违反用电安全规定，私拉电线为电动车充电", "装修作业或者进行娱乐、健身等活动时，应当采取有效措施控制音量，合理安排时间，避免干扰他人正常生活", "按规定停放车辆，不得妨碍共有道路通行，不得擅自占用他人停车位，不得堵塞他人车库出入口，不得占用、堵塞消防通道，及时移离废旧车辆", "不得向室外抛掷物品", "不得违反规定饲养家禽家畜", "应当遵守的其他社区文明行为规范"]⟩
theorem rule_ca88c5c4a100_11 (e : Evidence) (k : Nat) (s : String) (h : check_ca88c5c4a100_11.items[k]? = some s) :
    (review check_ca88c5c4a100_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ca88c5c4a100_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ca88c5c4a100_11 e k s h, applicable check_ca88c5c4a100_11 e k s h⟩
example : probes check_ca88c5c4a100_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第十四条（节选）　公民应当遵守下列旅游文明行为规范：（一）尊重当地的风俗习惯、文化传统和宗教信仰；（二）爱护旅游资源，不得刻划、涂污或者以其他方式损坏景区的景观，不得损坏景区内的公共设施；（三）遵守景区安全规定，服从景区管理，不得扰乱正常旅游秩序；（四）在设有英雄烈士纪念设施的景区内，不得从事有损纪念英雄烈士环境和氛围的活动，不得破坏、污损英雄烈士纪念设施；（五）爱护文物古迹，不得违反规定攀爬、触摸文物或者对文物进行拍照摄像；（六）应当遵守的其他旅游文明行为规范。
逐项履行核对
-/
def check_ca88c5c4a100_14 : Rule := ⟨.duty, "公民应当遵守下列旅游文明行为规范：", ["尊重当地的风俗习惯、文化传统和宗教信仰", "爱护旅游资源，不得刻划、涂污或者以其他方式损坏景区的景观，不得损坏景区内的公共设施", "遵守景区安全规定，服从景区管理，不得扰乱正常旅游秩序", "在设有英雄烈士纪念设施的景区内，不得从事有损纪念英雄烈士环境和氛围的活动，不得破坏、污损英雄烈士纪念设施", "爱护文物古迹，不得违反规定攀爬、触摸文物或者对文物进行拍照摄像", "应当遵守的其他旅游文明行为规范"]⟩
theorem rule_ca88c5c4a100_14 (e : Evidence) (k : Nat) (s : String) (h : check_ca88c5c4a100_14.items[k]? = some s) :
    (review check_ca88c5c4a100_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ca88c5c4a100_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ca88c5c4a100_14 e k s h, applicable check_ca88c5c4a100_14 e k s h⟩
example : probes check_ca88c5c4a100_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第十六条（节选）　经营者应当遵守下列经营文明行为规范：（一）语言文明、热情服务、礼貌待客；（二）诚信经营，提供商品和服务应当明码标价，不得欺诈、诱骗、误导或者强迫消费；（三）不得使用高音喇叭或者其他发出噪声的方法招揽顾客；（四）保持门前环境清洁卫生，不得违反规定摆摊设点、出店经营；（五）不得私自占用公共停车泊位，不得在人行道、公共场地上设置隔离桩、地锁等设施；（六）应当遵守的其他经营文明行为规范。
逐项履行核对
-/
def check_ca88c5c4a100_16 : Rule := ⟨.duty, "经营者应当遵守下列经营文明行为规范：", ["语言文明、热情服务、礼貌待客", "诚信经营，提供商品和服务应当明码标价，不得欺诈、诱骗、误导或者强迫消费", "不得使用高音喇叭或者其他发出噪声的方法招揽顾客", "保持门前环境清洁卫生，不得违反规定摆摊设点、出店经营", "不得私自占用公共停车泊位，不得在人行道、公共场地上设置隔离桩、地锁等设施", "应当遵守的其他经营文明行为规范"]⟩
theorem rule_ca88c5c4a100_16 (e : Evidence) (k : Nat) (s : String) (h : check_ca88c5c4a100_16.items[k]? = some s) :
    (review check_ca88c5c4a100_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ca88c5c4a100_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ca88c5c4a100_16 e k s h, applicable check_ca88c5c4a100_16 e k s h⟩
example : probes check_ca88c5c4a100_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
