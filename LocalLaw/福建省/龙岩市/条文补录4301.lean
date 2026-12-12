import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十二条（节选）　建设工程施工应当遵守下列扬尘污染防治规定：（一）施工工地周围按照规范要求设置围挡或者围墙；（二）施工工地按照规定安装使用喷淋喷雾系统，配置使用移动喷雾装置、洒水车等降尘设备；（三）施工现场的物料装卸、堆放以及工程渣土和建筑垃圾不能及时清运的，应当采取覆盖、密封、洒水等防尘措施；（四）施工工地内的主要道路、作业区、生活区应当进行硬化处理；（五）施工工地的出入口通道及其周边道路应当保持清洁，施工工地出入口内侧应当安装车辆冲洗设备，车辆冲洗干净后方可驶出；（六）施工工地应当使用预拌混凝土、预拌砂浆，因特殊情况需要现场搅拌的，应当采取符合规范的降尘防尘措施；（七）施工现场进行切割、钻孔、凿槽等易产生扬尘的作业时，应当采取湿法作业、密闭作业等抑尘措施；（八）施工作业产生泥浆的，应当设置泥浆池、泥浆沟，确保泥浆不溢流，废弃泥浆采用密封式罐车清运；（九）按照国家和省有关规定，需要安装在线监测视频监控设备的，应当安装并与有关部门联网；（十）法律、法规规定的其他建设工程施工扬尘污染防治规定。
逐项履行核对
-/
def check_87d2ab12bcb9_12 : Rule := ⟨.duty, "建设工程施工应当遵守下列扬尘污染防治规定：", ["施工工地周围按照规范要求设置围挡或者围墙", "施工工地按照规定安装使用喷淋喷雾系统，配置使用移动喷雾装置、洒水车等降尘设备", "施工现场的物料装卸、堆放以及工程渣土和建筑垃圾不能及时清运的，应当采取覆盖、密封、洒水等防尘措施", "施工工地内的主要道路、作业区、生活区应当进行硬化处理", "施工工地的出入口通道及其周边道路应当保持清洁，施工工地出入口内侧应当安装车辆冲洗设备，车辆冲洗干净后方可驶出", "施工工地应当使用预拌混凝土、预拌砂浆，因特殊情况需要现场搅拌的，应当采取符合规范的降尘防尘措施", "施工现场进行切割、钻孔、凿槽等易产生扬尘的作业时，应当采取湿法作业、密闭作业等抑尘措施", "施工作业产生泥浆的，应当设置泥浆池、泥浆沟，确保泥浆不溢流，废弃泥浆采用密封式罐车清运", "按照国家和省有关规定，需要安装在线监测视频监控设备的，应当安装并与有关部门联网", "法律、法规规定的其他建设工程施工扬尘污染防治规定"]⟩
theorem rule_87d2ab12bcb9_12 (e : Evidence) (k : Nat) (s : String) (h : check_87d2ab12bcb9_12.items[k]? = some s) :
    (review check_87d2ab12bcb9_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_87d2ab12bcb9_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_87d2ab12bcb9_12 e k s h, applicable check_87d2ab12bcb9_12 e k s h⟩
example : probes check_87d2ab12bcb9_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第二十三条（节选）　矿山开采、采石取土、矿山地质环境治理等活动，应当采取下列扬尘污染防治措施：（一）矿山开采应当分区作业并设置废弃物贮存处置场；（二）采矿场、排岩场等场地的运输道路应当采取铺装或者机械压实等硬化措施，并定期清扫、洒水抑制扬尘；（三）矿区、矿石加工区出口应当设置车辆冲洗设施，运输车辆冲洗干净方可驶出；（四）排岩应当优先采取外围排岩、及时绿化的作业方式，作业时应当采取湿法喷淋等抑尘措施；（五）尾矿库、排岩场应当采取设置围档、覆盖防尘网（布）、洒水降尘、雾炮抑尘、恢复植被等扬尘防治措施；（六）停用的采矿、采砂、采石和其他矿产、取土用地，相关企业应当按照矿山地质环境保护与土地复垦方案，及时恢复生态植被；（七）法律、法规规定的其他措施。
逐项履行核对
-/
def check_87d2ab12bcb9_23 : Rule := ⟨.duty, "矿山开采、采石取土、矿山地质环境治理等活动，应当采取下列扬尘污染防治措施：", ["矿山开采应当分区作业并设置废弃物贮存处置场", "采矿场、排岩场等场地的运输道路应当采取铺装或者机械压实等硬化措施，并定期清扫、洒水抑制扬尘", "矿区、矿石加工区出口应当设置车辆冲洗设施，运输车辆冲洗干净方可驶出", "排岩应当优先采取外围排岩、及时绿化的作业方式，作业时应当采取湿法喷淋等抑尘措施", "尾矿库、排岩场应当采取设置围档、覆盖防尘网（布）、洒水降尘、雾炮抑尘、恢复植被等扬尘防治措施", "停用的采矿、采砂、采石和其他矿产、取土用地，相关企业应当按照矿山地质环境保护与土地复垦方案，及时恢复生态植被", "法律、法规规定的其他措施"]⟩
theorem rule_87d2ab12bcb9_23 (e : Evidence) (k : Nat) (s : String) (h : check_87d2ab12bcb9_23.items[k]? = some s) :
    (review check_87d2ab12bcb9_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_87d2ab12bcb9_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_87d2ab12bcb9_23 e k s h, applicable check_87d2ab12bcb9_23 e k s h⟩
example : probes check_87d2ab12bcb9_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十三条（节选）　公民应当自觉遵守下列交通文明行为规范：（一）饮酒后不驾驶机动车；（二）不驾驶无号牌、报废以及擅自改变已登记的结构、构造或者特征的机动车，驾驶机动车不追逐竞驶；（三）驾驶机动车不随意变道、穿插、加塞和超车，不以手持方式使用电话，规范使用灯光和喇叭，行经人行横道时减速缓行，遇行人正在通过时应当停车让行；（四）驾驶机动车、非机动车应当按照交通信号和指示标志行驶，服从交通警察指挥，主动让行执行紧急任务的警车、消防车、救护车、工程抢险车，不占用人行道、消防通道、应急车道；（五）驾驶机动车、非机动车不逆向行驶和超速行驶，不违反规定载人载物，并在规定地点按照朝向有序停放；（六）驾驶和乘坐机动车按照规定使用安全带，驾驶和乘坐摩托车佩戴安全头盔；（七）驾驶和乘坐机动车时，不向道路上抛撒物品；（八）公交汽车和出租汽车上下客应当规范有序停靠，不妨碍其他车辆通行；（九）合理使用并规范停放共享单车和其他共享交通工具；（十）行人应当在人行道内行走，通过路口或者横过道路时，应当从人行横道或者行人过街设施通过，并按照交通信号指示通行；（十一）法律、法规规定的其他交通文明行为规范。
逐项履行核对
-/
def check_6e514d429798_13 : Rule := ⟨.duty, "公民应当自觉遵守下列交通文明行为规范：", ["饮酒后不驾驶机动车", "不驾驶无号牌、报废以及擅自改变已登记的结构、构造或者特征的机动车，驾驶机动车不追逐竞驶", "驾驶机动车不随意变道、穿插、加塞和超车，不以手持方式使用电话，规范使用灯光和喇叭，行经人行横道时减速缓行，遇行人正在通过时应当停车让行", "驾驶机动车、非机动车应当按照交通信号和指示标志行驶，服从交通警察指挥，主动让行执行紧急任务的警车、消防车、救护车、工程抢险车，不占用人行道、消防通道、应急车道", "驾驶机动车、非机动车不逆向行驶和超速行驶，不违反规定载人载物，并在规定地点按照朝向有序停放", "驾驶和乘坐机动车按照规定使用安全带，驾驶和乘坐摩托车佩戴安全头盔", "驾驶和乘坐机动车时，不向道路上抛撒物品", "公交汽车和出租汽车上下客应当规范有序停靠，不妨碍其他车辆通行", "合理使用并规范停放共享单车和其他共享交通工具", "行人应当在人行道内行走，通过路口或者横过道路时，应当从人行横道或者行人过街设施通过，并按照交通信号指示通行", "法律、法规规定的其他交通文明行为规范"]⟩
theorem rule_6e514d429798_13 (e : Evidence) (k : Nat) (s : String) (h : check_6e514d429798_13.items[k]? = some s) :
    (review check_6e514d429798_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e514d429798_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6e514d429798_13 e k s h, applicable check_6e514d429798_13 e k s h⟩
example : probes check_6e514d429798_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十五条（节选）　公民应当自觉遵守下列生态文明行为规范：（一）不在公共绿地和其他公共用地堆放废弃物品；（二）不向河流、水库、湖泊等水体倾倒、抛撒垃圾，排放污水；（三）不违反规定焚烧秸秆、树叶、杂草、垃圾等产生烟尘污染的物质；（四）不毁林毁绿，不损坏绿化设施；（五）不非法猎杀、买卖、食用野生保护动物；（六）不在野外违章用火；（七）法律、法规规定的其他生态文明行为规范。
逐项履行核对
-/
def check_6e514d429798_15 : Rule := ⟨.duty, "公民应当自觉遵守下列生态文明行为规范：", ["不在公共绿地和其他公共用地堆放废弃物品", "不向河流、水库、湖泊等水体倾倒、抛撒垃圾，排放污水", "不违反规定焚烧秸秆、树叶、杂草、垃圾等产生烟尘污染的物质", "不毁林毁绿，不损坏绿化设施", "不非法猎杀、买卖、食用野生保护动物", "不在野外违章用火", "法律、法规规定的其他生态文明行为规范"]⟩
theorem rule_6e514d429798_15 (e : Evidence) (k : Nat) (s : String) (h : check_6e514d429798_15.items[k]? = some s) :
    (review check_6e514d429798_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e514d429798_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6e514d429798_15 e k s h, applicable check_6e514d429798_15 e k s h⟩
example : probes check_6e514d429798_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十六条（节选）　公民应当自觉遵守下列旅游文明行为规范：（一）遵守旅游管理规定，服从景区景点引导、管理，不从事危及他人以及自身人身财产安全的活动；（二）保护红色文化遗存，崇尚、学习、捍卫英雄烈士，不得从事有损纪念英雄烈士环境和氛围的活动，禁止歪曲、丑化、亵渎、否定英雄烈士形象、事迹和精神；（三）尊重当地风俗习惯、文化传统，不侮辱、诋毁历史文化名人；（四）爱护景区环境和设施，不破坏、毁损公共设施和文物古迹、风景名胜等文化旅游资源，不在景物、设施上刻画、涂污；（五）法律、法规规定的其他旅游文明行为规范。
逐项履行核对
-/
def check_6e514d429798_16 : Rule := ⟨.duty, "公民应当自觉遵守下列旅游文明行为规范：", ["遵守旅游管理规定，服从景区景点引导、管理，不从事危及他人以及自身人身财产安全的活动", "保护红色文化遗存，崇尚、学习、捍卫英雄烈士，不得从事有损纪念英雄烈士环境和氛围的活动，禁止歪曲、丑化、亵渎、否定英雄烈士形象、事迹和精神", "尊重当地风俗习惯、文化传统，不侮辱、诋毁历史文化名人", "爱护景区环境和设施，不破坏、毁损公共设施和文物古迹、风景名胜等文化旅游资源，不在景物、设施上刻画、涂污", "法律、法规规定的其他旅游文明行为规范"]⟩
theorem rule_6e514d429798_16 (e : Evidence) (k : Nat) (s : String) (h : check_6e514d429798_16.items[k]? = some s) :
    (review check_6e514d429798_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e514d429798_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6e514d429798_16 e k s h, applicable check_6e514d429798_16 e k s h⟩
example : probes check_6e514d429798_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十七条（节选）　公民应当自觉遵守下列经商文明行为规范：（一）诚信经营，不欺诈、诱骗、误导或者强迫消费者消费，不销售假冒伪劣商品，不侵害消费者合法权益；（二）服务提供者按照服务质量标准提供服务，保障食品及其他用品安全、卫生；（三）实行齐门经营，不占用人行道和其他公共场地；（四）不使用高音广播喇叭或者其他发出高噪声的方法招揽顾客；（五）法律、法规规定的其他经商文明的行为规范。
逐项履行核对
-/
def check_6e514d429798_17 : Rule := ⟨.duty, "公民应当自觉遵守下列经商文明行为规范：", ["诚信经营，不欺诈、诱骗、误导或者强迫消费者消费，不销售假冒伪劣商品，不侵害消费者合法权益", "服务提供者按照服务质量标准提供服务，保障食品及其他用品安全、卫生", "实行齐门经营，不占用人行道和其他公共场地", "不使用高音广播喇叭或者其他发出高噪声的方法招揽顾客", "法律、法规规定的其他经商文明的行为规范"]⟩
theorem rule_6e514d429798_17 (e : Evidence) (k : Nat) (s : String) (h : check_6e514d429798_17.items[k]? = some s) :
    (review check_6e514d429798_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e514d429798_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6e514d429798_17 e k s h, applicable check_6e514d429798_17 e k s h⟩
example : probes check_6e514d429798_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十八条（节选）　公民应当自觉遵守下列家庭文明行为规范：（一）弘扬孝德文化，尊敬长辈，时常关心照料和看望问候老年人；（二）夫妻和睦，互相忠实，互相尊重，禁止家庭暴力；（三）关心爱护未成年人健康成长，教育其养成文明行为习惯；（四）法律、法规规定的其他家庭文明行为规范。
逐项履行核对
-/
def check_6e514d429798_18 : Rule := ⟨.duty, "公民应当自觉遵守下列家庭文明行为规范：", ["弘扬孝德文化，尊敬长辈，时常关心照料和看望问候老年人", "夫妻和睦，互相忠实，互相尊重，禁止家庭暴力", "关心爱护未成年人健康成长，教育其养成文明行为习惯", "法律、法规规定的其他家庭文明行为规范"]⟩
theorem rule_6e514d429798_18 (e : Evidence) (k : Nat) (s : String) (h : check_6e514d429798_18.items[k]? = some s) :
    (review check_6e514d429798_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e514d429798_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6e514d429798_18 e k s h, applicable check_6e514d429798_18 e k s h⟩
example : probes check_6e514d429798_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第十条（节选）　禁止单位和个人对出厂后的电动自行车实施下列行为：（一）加装、改装电动机和蓄电池等动力装置，或者更换不符合强制性国家标准的电动机和蓄电池等动力装置；（二）拆除或者改换限速装置，导致最高时速超过强制性国家标准；（三）加装车篷、伞具、高强度照明等影响通行安全的装置；（四）改变电动自行车铭牌、电动机编码、整车编码等；（五）其他影响电动自行车通行安全的拼装、加装、改装行为。
逐项禁令核对
-/
def check_0d4b833aeb67_10 : Rule := ⟨.prohibition, "禁止单位和个人对出厂后的电动自行车实施下列行为：", ["加装、改装电动机和蓄电池等动力装置，或者更换不符合强制性国家标准的电动机和蓄电池等动力装置", "拆除或者改换限速装置，导致最高时速超过强制性国家标准", "加装车篷、伞具、高强度照明等影响通行安全的装置", "改变电动自行车铭牌、电动机编码、整车编码等", "其他影响电动自行车通行安全的拼装、加装、改装行为"]⟩
theorem rule_0d4b833aeb67_10 (e : Evidence) (k : Nat) (s : String) (h : check_0d4b833aeb67_10.items[k]? = some s) :
    (review check_0d4b833aeb67_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0d4b833aeb67_10 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0d4b833aeb67_10 e k s h, applicable check_0d4b833aeb67_10 e k s h⟩
example : probes check_0d4b833aeb67_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第十九条（节选）　历史城区应当按照保护规划要求进行保护和控制，重点控制和保护下列内容：（一）保护历史城区真实完整的城址环境、城池格局和汀州古城墙格局；（二）保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；（三）本条例规定和市、县人民政府确定的其他内容。
逐项履行核对
-/
def check_2a2e8e301f15_19 : Rule := ⟨.duty, "历史城区应当按照保护规划要求进行保护和控制，重点控制和保护下列内容：", ["保护历史城区真实完整的城址环境、城池格局和汀州古城墙格局", "保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性", "本条例规定和市、县人民政府确定的其他内容"]⟩
theorem rule_2a2e8e301f15_19 (e : Evidence) (k : Nat) (s : String) (h : check_2a2e8e301f15_19.items[k]? = some s) :
    (review check_2a2e8e301f15_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2a2e8e301f15_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2a2e8e301f15_19 e k s h, applicable check_2a2e8e301f15_19 e k s h⟩
example : probes check_2a2e8e301f15_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
