import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第二十七条（节选）　物业服务人应当在物业服务区域显著位置公示下列信息：（一）物业服务人的营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话；（二）物业服务内容、收费标准及方式等；（三）物业费与维修资金使用情况；（四）法律、法规规定和物业服务合同中约定应当公示的其他信息。
逐项履行核对
-/
def check_adebd5adb14a_27 : Rule := ⟨.duty, "物业服务人应当在物业服务区域显著位置公示下列信息：", ["物业服务人的营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话", "物业服务内容、收费标准及方式等", "物业费与维修资金使用情况", "法律、法规规定和物业服务合同中约定应当公示的其他信息"]⟩
theorem rule_adebd5adb14a_27 (e : Evidence) (k : Nat) (s : String) (h : check_adebd5adb14a_27.items[k]? = some s) :
    (review check_adebd5adb14a_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_adebd5adb14a_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_adebd5adb14a_27 e k s h, applicable check_adebd5adb14a_27 e k s h⟩
example : probes check_adebd5adb14a_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第九条（节选）　公民应当维护公共场所秩序，自觉遵守下列行为规范：（一）着装得体，言行举止文明；（二）等候服务依次排队、相互礼让；（三）观看电影、演出、比赛、展览等活动，注重观看礼仪，服从现场管理；（四）开展广场舞、演唱演奏、敲锣鼓、打陀螺、网络直播等活动，合理选择场地和时段，并控制音量，不得超过规定的社会生活环境噪声排放标准值；（五）不得占用、堵塞、封闭疏散通道、安全出口、消防车通道；（六）不得从建（构）筑物内向外抛掷物品；（七）在城市管理区域携犬只出户时，对犬只束犬链，由成年人牵领，主动避让他人；（八）法律、法规的其他规定。
逐项履行核对
-/
def check_3a95945bff37_9 : Rule := ⟨.duty, "公民应当维护公共场所秩序，自觉遵守下列行为规范：", ["着装得体，言行举止文明", "等候服务依次排队、相互礼让", "观看电影、演出、比赛、展览等活动，注重观看礼仪，服从现场管理", "开展广场舞、演唱演奏、敲锣鼓、打陀螺、网络直播等活动，合理选择场地和时段，并控制音量，不得超过规定的社会生活环境噪声排放标准值", "不得占用、堵塞、封闭疏散通道、安全出口、消防车通道", "不得从建（构）筑物内向外抛掷物品", "在城市管理区域携犬只出户时，对犬只束犬链，由成年人牵领，主动避让他人", "法律、法规的其他规定"]⟩
theorem rule_3a95945bff37_9 (e : Evidence) (k : Nat) (s : String) (h : check_3a95945bff37_9.items[k]? = some s) :
    (review check_3a95945bff37_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a95945bff37_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3a95945bff37_9 e k s h, applicable check_3a95945bff37_9 e k s h⟩
example : probes check_3a95945bff37_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十一条（节选）　公民应当文明出行，自觉遵守下列行为规范：（一）驾驶车辆时不得随意变道、穿插、加塞，不得拨打接听手持电话、违规鸣笛和使用灯光；（二）驾驶车辆行经人行横道、学校、居民区、村寨、积水路段时减速行驶，遇有行人正在通过时停车让行；（三）驾驶摩托车、电动自行车按照规定佩戴安全头盔，不得闯红灯、逆向行驶、在人行道上行驶；（四）驾驶人、乘车人不得向车外抛洒物品；（五）乘坐公共交通工具时有序排队，先下后上，主动为老、弱、病、残、孕、幼等需要帮助的乘客让座，不得抢占座位、大声喧哗和打闹；（六）公交车、出租车、网约车驾驶人文明用语、礼貌待客、规范服务，上下客时规范有序停靠；（七）在指定区域有序停放车辆，不得妨碍其他车辆和行人通行；（八）行人通过路口或者横过道路时走人行横道或者过街设施，遇有车辆礼让时迅速通过，不得跨越道路隔离设施、随意横穿道路；（九）法律、法规的其他规定。
逐项履行核对
-/
def check_3a95945bff37_11 : Rule := ⟨.duty, "公民应当文明出行，自觉遵守下列行为规范：", ["驾驶车辆时不得随意变道、穿插、加塞，不得拨打接听手持电话、违规鸣笛和使用灯光", "驾驶车辆行经人行横道、学校、居民区、村寨、积水路段时减速行驶，遇有行人正在通过时停车让行", "驾驶摩托车、电动自行车按照规定佩戴安全头盔，不得闯红灯、逆向行驶、在人行道上行驶", "驾驶人、乘车人不得向车外抛洒物品", "乘坐公共交通工具时有序排队，先下后上，主动为老、弱、病、残、孕、幼等需要帮助的乘客让座，不得抢占座位、大声喧哗和打闹", "公交车、出租车、网约车驾驶人文明用语、礼貌待客、规范服务，上下客时规范有序停靠", "在指定区域有序停放车辆，不得妨碍其他车辆和行人通行", "行人通过路口或者横过道路时走人行横道或者过街设施，遇有车辆礼让时迅速通过，不得跨越道路隔离设施、随意横穿道路", "法律、法规的其他规定"]⟩
theorem rule_3a95945bff37_11 (e : Evidence) (k : Nat) (s : String) (h : check_3a95945bff37_11.items[k]? = some s) :
    (review check_3a95945bff37_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a95945bff37_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3a95945bff37_11 e k s h, applicable check_3a95945bff37_11 e k s h⟩
example : probes check_3a95945bff37_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十二条（节选）　公民应当维护社区秩序，自觉遵守下列行为规范：（一）遵守居民公约、管理规约，邻里之间和睦相处、互谅互助；（二）住宅楼内进行产生噪声、振动的装饰装修作业，按照规定限定作业时间，采取有效措施，防止、减少噪声污染；（三）不得在公共区域乱搭乱建、乱堆乱放、养殖家禽家畜、擅自在公共绿地扒翻种植；（四）不得在公共区域擅自设置地桩、地锁等障碍物；（五）在指定位置为电动车充电，不得在建筑内的公用通道、楼梯间、安全出口处等公共区域充电或者从住宅楼内私拉电线充电；（六）法律、法规的其他规定。
逐项履行核对
-/
def check_3a95945bff37_12 : Rule := ⟨.duty, "公民应当维护社区秩序，自觉遵守下列行为规范：", ["遵守居民公约、管理规约，邻里之间和睦相处、互谅互助", "住宅楼内进行产生噪声、振动的装饰装修作业，按照规定限定作业时间，采取有效措施，防止、减少噪声污染", "不得在公共区域乱搭乱建、乱堆乱放、养殖家禽家畜、擅自在公共绿地扒翻种植", "不得在公共区域擅自设置地桩、地锁等障碍物", "在指定位置为电动车充电，不得在建筑内的公用通道、楼梯间、安全出口处等公共区域充电或者从住宅楼内私拉电线充电", "法律、法规的其他规定"]⟩
theorem rule_3a95945bff37_12 (e : Evidence) (k : Nat) (s : String) (h : check_3a95945bff37_12.items[k]? = some s) :
    (review check_3a95945bff37_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a95945bff37_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3a95945bff37_12 e k s h, applicable check_3a95945bff37_12 e k s h⟩
example : probes check_3a95945bff37_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十四条（节选）　公民应当文明旅游，自觉遵守下列行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）服从景区景点引导和管理，爱护环境卫生，不得从事危及他人以及自身人身财产安全的活动；（三）不得刻划、涂污或者以其他方式破坏、毁损文物古迹、景物和旅游设施；（四）不得向旅游从业人员提出不合理要求；（五）法律、法规的其他规定。
逐项履行核对
-/
def check_3a95945bff37_14 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列行为规范：", ["尊重当地风俗习惯、文化传统和宗教信仰", "服从景区景点引导和管理，爱护环境卫生，不得从事危及他人以及自身人身财产安全的活动", "不得刻划、涂污或者以其他方式破坏、毁损文物古迹、景物和旅游设施", "不得向旅游从业人员提出不合理要求", "法律、法规的其他规定"]⟩
theorem rule_3a95945bff37_14 (e : Evidence) (k : Nat) (s : String) (h : check_3a95945bff37_14.items[k]? = some s) :
    (review check_3a95945bff37_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a95945bff37_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3a95945bff37_14 e k s h, applicable check_3a95945bff37_14 e k s h⟩
example : probes check_3a95945bff37_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十六条（节选）　经营者应当维护商业秩序，自觉遵守下列行为规范：（一）诚信经营、明码标价，热情服务、礼貌待客，不得欺诈、诱骗、误导或者强迫消费；（二）商铺保持经营场所及门前卫生整洁，不得违规占道经营、私自搭建遮阳（雨）棚；（三）早（夜）市商贩和流动商贩在划定区域内经营，退市收摊时将经营场地清理干净；（四）不得使用高音广播喇叭或者采用其他持续反复发出高噪声的方式招揽顾客和推广宣传；（五）法律、法规的其他规定。
逐项履行核对
-/
def check_3a95945bff37_16 : Rule := ⟨.duty, "经营者应当维护商业秩序，自觉遵守下列行为规范：", ["诚信经营、明码标价，热情服务、礼貌待客，不得欺诈、诱骗、误导或者强迫消费", "商铺保持经营场所及门前卫生整洁，不得违规占道经营、私自搭建遮阳（雨）棚", "早（夜）市商贩和流动商贩在划定区域内经营，退市收摊时将经营场地清理干净", "不得使用高音广播喇叭或者采用其他持续反复发出高噪声的方式招揽顾客和推广宣传", "法律、法规的其他规定"]⟩
theorem rule_3a95945bff37_16 (e : Evidence) (k : Nat) (s : String) (h : check_3a95945bff37_16.items[k]? = some s) :
    (review check_3a95945bff37_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a95945bff37_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3a95945bff37_16 e k s h, applicable check_3a95945bff37_16 e k s h⟩
example : probes check_3a95945bff37_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第十九条（节选）　驾驶电动摩托车上道路行驶，不得有下列行为:（一）未在规定车道内行驶；（二）未按照交通信号灯、交通标志、交通标线通行，不服从交通警察指挥；（三）未按照规定戴安全头盔；（四）超速行驶；（五）拨打、接听手持电话；（六）随意掉头、逆向行驶；（七）在货箱、踏板上载人或者载人超过核定人数；（八）法律、法规规定的其他行为。
逐项禁令核对
-/
def check_a1ac5bac45f4_19 : Rule := ⟨.prohibition, "驾驶电动摩托车上道路行驶，不得有下列行为:", ["未在规定车道内行驶", "未按照交通信号灯、交通标志、交通标线通行，不服从交通警察指挥", "未按照规定戴安全头盔", "超速行驶", "拨打、接听手持电话", "随意掉头、逆向行驶", "在货箱、踏板上载人或者载人超过核定人数", "法律、法规规定的其他行为"]⟩
theorem rule_a1ac5bac45f4_19 (e : Evidence) (k : Nat) (s : String) (h : check_a1ac5bac45f4_19.items[k]? = some s) :
    (review check_a1ac5bac45f4_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a1ac5bac45f4_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a1ac5bac45f4_19 e k s h, applicable check_a1ac5bac45f4_19 e k s h⟩
example : probes check_a1ac5bac45f4_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第十七条（节选）　代表性传承人享有下列权利：（一）开展技艺传授、技艺展示、讲学以及研究等活动；（二）按照有关规定享受传承补助；（三）参加有关活动获得报酬；（四）按照有关规定申报专业技术职称；（五）对创作作品享有知识产权。
逐项权利核对
-/
def check_98f66b22d8a6_17 : Rule := ⟨.right, "代表性传承人享有下列权利：", ["开展技艺传授、技艺展示、讲学以及研究等活动", "按照有关规定享受传承补助", "参加有关活动获得报酬", "按照有关规定申报专业技术职称", "对创作作品享有知识产权"]⟩
theorem rule_98f66b22d8a6_17 (e : Evidence) (k : Nat) (s : String) (h : check_98f66b22d8a6_17.items[k]? = some s) :
    (review check_98f66b22d8a6_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_98f66b22d8a6_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_98f66b22d8a6_17 e k s h, applicable check_98f66b22d8a6_17 e k s h⟩
example : probes check_98f66b22d8a6_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第二十一条（节选）　市、县级人民政府文化主管部门应当会同教育、人力资源和社会保障主管部门采取下列措施培养传承人：（一）支持普通高等学校和职业学校开设非物质文化遗产相关课程、传承班，培养专门人才；（二）支持代表性传承人进入普通高等学校和职业学校兼职任教或者建立工作室；（三）组织代表性传承人、后继人才等参加相关研修、研习和培训。
逐项履行核对
-/
def check_98f66b22d8a6_21 : Rule := ⟨.duty, "市、县级人民政府文化主管部门应当会同教育、人力资源和社会保障主管部门采取下列措施培养传承人：", ["支持普通高等学校和职业学校开设非物质文化遗产相关课程、传承班，培养专门人才", "支持代表性传承人进入普通高等学校和职业学校兼职任教或者建立工作室", "组织代表性传承人、后继人才等参加相关研修、研习和培训"]⟩
theorem rule_98f66b22d8a6_21 (e : Evidence) (k : Nat) (s : String) (h : check_98f66b22d8a6_21.items[k]? = some s) :
    (review check_98f66b22d8a6_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_98f66b22d8a6_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_98f66b22d8a6_21 e k s h, applicable check_98f66b22d8a6_21 e k s h⟩
example : probes check_98f66b22d8a6_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
