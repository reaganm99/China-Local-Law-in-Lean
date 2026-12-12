import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第九条（节选）　公民应当维护公共秩序，自觉遵守下列行为规范：（一）在公共场所言行举止文明，不大声喧哗；（二）等候服务依次排队，使用电梯先出后进，上下楼梯靠右行走；（三）不占用、堵塞、封闭疏散通道、安全出口、消防通道和无障碍设施；（四）观看演出、比赛，参与群众性活动等，遵守秩序，服从现场管理；（五）在公共场所开展娱乐、集会、健身、宣传等活动，合理选择时间和场地，使用音响等设施设备符合规定，不干扰他人正常工作、学习和生活；（六）未经批准，不在城市道路、公园、广场等公共场所和居民住宅小区内发放商业广告和宣传品；（七）不从建（构）筑物内向外抛掷物品；（八）不设置车挡、地锁或者其他障碍物占用公共停车泊位；（九）遇有突发事件，服从现场指挥，配合应急处置；（十）其他维护公共秩序的行为规范。
逐项履行核对
-/
def check_0e8aec98c0c4_9 : Rule := ⟨.duty, "公民应当维护公共秩序，自觉遵守下列行为规范：", ["在公共场所言行举止文明，不大声喧哗", "等候服务依次排队，使用电梯先出后进，上下楼梯靠右行走", "不占用、堵塞、封闭疏散通道、安全出口、消防通道和无障碍设施", "观看演出、比赛，参与群众性活动等，遵守秩序，服从现场管理", "在公共场所开展娱乐、集会、健身、宣传等活动，合理选择时间和场地，使用音响等设施设备符合规定，不干扰他人正常工作、学习和生活", "未经批准，不在城市道路、公园、广场等公共场所和居民住宅小区内发放商业广告和宣传品", "不从建（构）筑物内向外抛掷物品", "不设置车挡、地锁或者其他障碍物占用公共停车泊位", "遇有突发事件，服从现场指挥，配合应急处置", "其他维护公共秩序的行为规范"]⟩
theorem rule_0e8aec98c0c4_9 (e : Evidence) (k : Nat) (s : String) (h : check_0e8aec98c0c4_9.items[k]? = some s) :
    (review check_0e8aec98c0c4_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0e8aec98c0c4_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0e8aec98c0c4_9 e k s h, applicable check_0e8aec98c0c4_9 e k s h⟩
example : probes check_0e8aec98c0c4_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第十一条（节选）　公民应当文明出行，自觉遵守下列行为规范：（一）驾驶机动车规范使用灯光和喇叭，不强行超车、随意变道、超速超载、急转急停，行经人行横道时减速行驶，礼让、避让行人；（二）驾驶机动车、非机动车按照交通信号通行，主动避让执行紧急任务的消防车、救护车、工程抢险车、警车等应急车辆；（三）驾驶非机动车按照规定车道顺向行驶，主动避让行人，载人载物符合规定；（四）驾驶机动车、非机动车按照规定礼让通行，乘坐人员不干扰驾驶人安全驾驶，驾乘人员不向外抛撒物品；（五）骑乘电动自行车佩戴安全头盔；（六）乘坐公共交通工具，有序排队候车，遵守乘坐规则，主动为老、弱、病、残、孕、幼和怀抱婴儿的乘客让座；（七）通过路口或者横过道路走人行横道、过街设施，不跨越道路隔离设施、乱穿马路、闯红灯，不低头看手机、嬉戏等；（八）在规定地点有序停放机动车、非机动车，不占用盲道、人行道、应急车道、公交车站点和无障碍停车位；（九）其他文明交通行为规范。
逐项履行核对
-/
def check_0e8aec98c0c4_11 : Rule := ⟨.duty, "公民应当文明出行，自觉遵守下列行为规范：", ["驾驶机动车规范使用灯光和喇叭，不强行超车、随意变道、超速超载、急转急停，行经人行横道时减速行驶，礼让、避让行人", "驾驶机动车、非机动车按照交通信号通行，主动避让执行紧急任务的消防车、救护车、工程抢险车、警车等应急车辆", "驾驶非机动车按照规定车道顺向行驶，主动避让行人，载人载物符合规定", "驾驶机动车、非机动车按照规定礼让通行，乘坐人员不干扰驾驶人安全驾驶，驾乘人员不向外抛撒物品", "骑乘电动自行车佩戴安全头盔", "乘坐公共交通工具，有序排队候车，遵守乘坐规则，主动为老、弱、病、残、孕、幼和怀抱婴儿的乘客让座", "通过路口或者横过道路走人行横道、过街设施，不跨越道路隔离设施、乱穿马路、闯红灯，不低头看手机、嬉戏等", "在规定地点有序停放机动车、非机动车，不占用盲道、人行道、应急车道、公交车站点和无障碍停车位", "其他文明交通行为规范"]⟩
theorem rule_0e8aec98c0c4_11 (e : Evidence) (k : Nat) (s : String) (h : check_0e8aec98c0c4_11.items[k]? = some s) :
    (review check_0e8aec98c0c4_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0e8aec98c0c4_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0e8aec98c0c4_11 e k s h, applicable check_0e8aec98c0c4_11 e k s h⟩
example : probes check_0e8aec98c0c4_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第十二条（节选）　公民应当文明旅游，自觉遵守下列行为规范：（一）爱护文物古迹、风景名胜等旅游资源；（二）尊重当地社会风俗、文化传统和民族生活习惯；（三）遵守景区秩序，服从景区管理；（四）在指定地点有序停放房车等旅游车辆，维护公共环境卫生；（五）其他文明旅游行为规范。
逐项履行核对
-/
def check_0e8aec98c0c4_12 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列行为规范：", ["爱护文物古迹、风景名胜等旅游资源", "尊重当地社会风俗、文化传统和民族生活习惯", "遵守景区秩序，服从景区管理", "在指定地点有序停放房车等旅游车辆，维护公共环境卫生", "其他文明旅游行为规范"]⟩
theorem rule_0e8aec98c0c4_12 (e : Evidence) (k : Nat) (s : String) (h : check_0e8aec98c0c4_12.items[k]? = some s) :
    (review check_0e8aec98c0c4_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0e8aec98c0c4_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0e8aec98c0c4_12 e k s h, applicable check_0e8aec98c0c4_12 e k s h⟩
example : probes check_0e8aec98c0c4_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第十四条（节选）　公民应当维护乡村文明，自觉遵守下列行为规范：（一）保持村庄和房前屋后卫生、整洁，不随意堆放垃圾、柴草等；（二）圈养家畜家禽，及时清理畜禽粪便；（三）按照规定处理生产生活垃圾和污水；（四）不违规占用河岸、道路以及其他公共空间种植养殖、储存货物、堆放杂物、乱搭乱建；（五）其他乡村文明行为规范。
逐项履行核对
-/
def check_0e8aec98c0c4_14 : Rule := ⟨.duty, "公民应当维护乡村文明，自觉遵守下列行为规范：", ["保持村庄和房前屋后卫生、整洁，不随意堆放垃圾、柴草等", "圈养家畜家禽，及时清理畜禽粪便", "按照规定处理生产生活垃圾和污水", "不违规占用河岸、道路以及其他公共空间种植养殖、储存货物、堆放杂物、乱搭乱建", "其他乡村文明行为规范"]⟩
theorem rule_0e8aec98c0c4_14 (e : Evidence) (k : Nat) (s : String) (h : check_0e8aec98c0c4_14.items[k]? = some s) :
    (review check_0e8aec98c0c4_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0e8aec98c0c4_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0e8aec98c0c4_14 e k s h, applicable check_0e8aec98c0c4_14 e k s h⟩
example : probes check_0e8aec98c0c4_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第二十五条（节选）　有关行政主管部门进行监督检查时，有权采取下列措施：（一）开展现场检查、询问；（二）要求提供相关证照、资料；（三）要求就相关问题作出说明；（四）法律、法规规定的其他措施。
逐项权利核对
-/
def check_4f12ed2a15e7_25 : Rule := ⟨.right, "有关行政主管部门进行监督检查时，有权采取下列措施：", ["开展现场检查、询问", "要求提供相关证照、资料", "要求就相关问题作出说明", "法律、法规规定的其他措施"]⟩
theorem rule_4f12ed2a15e7_25 (e : Evidence) (k : Nat) (s : String) (h : check_4f12ed2a15e7_25.items[k]? = some s) :
    (review check_4f12ed2a15e7_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4f12ed2a15e7_25 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4f12ed2a15e7_25 e k s h, applicable check_4f12ed2a15e7_25 e k s h⟩
example : probes check_4f12ed2a15e7_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十二条（节选）　在办理物业承接验收手续时，建设单位应当向前期物业服务人移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）物业管理所必需的其他资料。
逐项履行核对
-/
def check_445492ab2ce7_22 : Rule := ⟨.duty, "在办理物业承接验收手续时，建设单位应当向前期物业服务人移交下列资料：", ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "物业管理所必需的其他资料"]⟩
theorem rule_445492ab2ce7_22 (e : Evidence) (k : Nat) (s : String) (h : check_445492ab2ce7_22.items[k]? = some s) :
    (review check_445492ab2ce7_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_445492ab2ce7_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_445492ab2ce7_22 e k s h, applicable check_445492ab2ce7_22 e k s h⟩
example : probes check_445492ab2ce7_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
