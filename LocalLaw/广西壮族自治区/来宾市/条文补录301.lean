import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文
第十四条　居住区停车场或者停车泊位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用业主共有场地设置、扩建停车场或者划设停车泊位，但应当遵守下列规定：
（一）不得违法占用绿化用地；
（二）不得占用消防通道；
（三）不得占用按照规划配建的专用设施用地；
（四）不得妨碍交通和居民正常生活；
（五）法律、法规的其他规定。
分项义务 · 「居住区停车场或者停车泊位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用业主共有场地设置、扩建停车场或者划设停车泊位，但应当遵守下列规定：」
-/
def check_e272a4ac54cd_14 := review .obligation 5
theorem rule_e272a4ac54cd_14 (xs : List Item) :
    check_e272a4ac54cd_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e272a4ac54cd_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e272a4ac54cd_14 (List.replicate 5 .yes) = .clear := by decide
example : check_e272a4ac54cd_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_e272a4ac54cd_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文
第二十四条　在公共停车场和专用停车场停放机动车时，机动车停放人应当遵守下列规定：
（一）遵守停车场管理制度，服从停车场管理人员指挥，规范有序停放车辆；
（二）正确使用场内设备，不得损坏停车场相关设施、设备；
（三）按照规定支付停车服务费；
（四）车内不得装载易燃、易爆、毒害、腐蚀、放射性等危险物品或者其他违禁物品；
（五）非残疾人驾驶或者乘坐的车辆不得占用无障碍停车泊位；
（六）非新能源机动车不得占用新能源机动车充电车位；
（七）新能源机动车非充电状态下不得占用新能源机动车充电车位；
（八）法律、法规的其他规定。
机动车停放人不遵守前款规定的，停车场经营管理者有权劝阻；对不听劝阻的，可以要求立即驶离停车场或者拒绝提供停车服务；涉嫌违反治安管理或者消防违法的，应当报告公安机关或者消防救援部门依法处理。
机动车停放人有权对停车管理中的违法行为进行投诉、举报。
分项义务 · 「在公共停车场和专用停车场停放机动车时，机动车停放人应当遵守下列规定：」
-/
def check_e272a4ac54cd_24 := review .obligation 8
theorem rule_e272a4ac54cd_24 (xs : List Item) :
    check_e272a4ac54cd_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e272a4ac54cd_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e272a4ac54cd_24 (List.replicate 8 .yes) = .clear := by decide
example : check_e272a4ac54cd_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_e272a4ac54cd_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文
第三十二条　道路停车泊位有下列情形之一的，设置部门应当及时调整或者撤除：
（一）道路停车泊位不符合设置技术规范和标准的；
（二）道路交通状况发生变化，道路停车泊位妨碍车辆、行人通行的；
（三）道路需要改建、扩建或者维修、养护的；
（四）道路停车泊位使用率过低的；
（五）应当调整或者撤除的其他情形。
单位和个人认为道路停车泊位应当增加、调整或者撤除的，可以向设置部门提出意见，相关部门收到意见后应当予以核实处理。
道路停车泊位确需增加、调整或者撤除的，除占道抢修、发生突发性公共事件等临时增加、调整或者撤除外，设置部门应当于增加、调整或者撤除停车位五日前向社会公告。
列举情形之一 · 「道路停车泊位有下列情形之一的，设置部门应当及时调整或者撤除：」
-/
def check_e272a4ac54cd_32 := review .alternative 5
theorem rule_e272a4ac54cd_32 (xs : List Item) :
    check_e272a4ac54cd_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e272a4ac54cd_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e272a4ac54cd_32 (List.replicate 5 .no) = .clear := by decide
example : check_e272a4ac54cd_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_e272a4ac54cd_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文
第三十五条　道路停车泊位经营管理者应当履行下列职责：
（一）对车辆停放秩序进行管理；
（二）负责道路停车泊位使用费交费系统的建设和维护；
（三）对道路停车泊位实行智能化管理；
（四）向停车信息管理系统实时上传停车泊位信息；
（五）负责停车标志、标线及其设备安装、运营和维护，确保停车设施、设备的正常运行；
（六）工作人员佩戴统一标识和工作牌证；
（七）按照核定的计费时段、计费方式和收费标准进行收费，并开具税务部门统一监制的发票；
（八）法律、法规的其他规定。
分项义务 · 「道路停车泊位经营管理者应当履行下列职责：」
-/
def check_e272a4ac54cd_35 := review .obligation 8
theorem rule_e272a4ac54cd_35 (xs : List Item) :
    check_e272a4ac54cd_35 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e272a4ac54cd_35 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e272a4ac54cd_35 (List.replicate 8 .yes) = .clear := by decide
example : check_e272a4ac54cd_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_e272a4ac54cd_35 (List.replicate 7 .no) = .wrongCount := by decide

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文
第三十六条　使用道路停车泊位时应当遵守下列规定：
（一）按照规定使用道路停车泊位设施，不得跨压车位标线；
（二）按标识指示的方向停车，没有标识的，按照道路顺行方向紧靠右侧停靠；
（三）按照允许停放的时段、准停车型停放车辆；
（四）按照收费标准交纳道路停车泊位使用费；
（五）因交通管制、突发事件处置、应急抢险等需要车辆立即驶离的，服从处置要求；
（六）机动车不得占用免费道路停车泊位时间持续超过四十八小时；
（七）法律、法规的其他规定。
分项义务 · 「使用道路停车泊位时应当遵守下列规定：」
-/
def check_e272a4ac54cd_36 := review .obligation 7
theorem rule_e272a4ac54cd_36 (xs : List Item) :
    check_e272a4ac54cd_36 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e272a4ac54cd_36 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e272a4ac54cd_36 (List.replicate 7 .yes) = .clear := by decide
example : check_e272a4ac54cd_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_e272a4ac54cd_36 (List.replicate 6 .no) = .wrongCount := by decide

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文
第十二条　公共文化体育设施管理人应当依法或者根据委托、合同约定履行下列职责：
（一）制定服务规范，建立健全安全、卫生等管理制度；
（二）按照规定配置和更新必需的服务内容和设备，进行日常养护和管理；
（三）维护场馆内的公共秩序，开展安全评价，依法配备消防设施和其他安全保护设备；
（四）法律、法规规定的或者约定的其他职责。
公共文化体育设施管理人对违反公共文化体育设施秩序、安全和卫生管理规定的行为，应当及时劝阻、制止；经劝阻、制止无效的，应当及时向文化行政主管部门、体育行政主管部门或者其他有关部门报告，并可以停止为其提供服务。
本条例所称公共文化体育设施管理人，是指负责公共文化体育设施日常管理和维护，为公众开展文化体育活动提供服务的单位或者个人。
分项义务 · 「公共文化体育设施管理人应当依法或者根据委托、合同约定履行下列职责：」
-/
def check_95eacf9f6f5d_12 := review .obligation 4
theorem rule_95eacf9f6f5d_12 (xs : List Item) :
    check_95eacf9f6f5d_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_95eacf9f6f5d_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_95eacf9f6f5d_12 (List.replicate 4 .yes) = .clear := by decide
example : check_95eacf9f6f5d_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_95eacf9f6f5d_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文
第二十五条　任何单位和个人不得实施下列行为：
（一）损坏、挪用或者擅自拆除、停用公共消防设施；
（二）埋压、圈占、遮挡消火栓或者占用防火间距；
（三）占用、堵塞或者封闭消防车通道，妨碍消防车通行；
（四）在城市道路和县、乡公路及村主要道路上违法设置限高杆、限宽墩，堆放土石、柴草等杂物，造成道路阻塞，妨碍消防车通行；
（五）在消防车通道设置固定隔离桩、栏杆等障碍设施或者在其净宽度和净空高度四米以下设置广告牌、管线等障碍物，妨碍消防车通行；
（六）占用消防车登高操作场地或者在消防车登高操作场地设置妨碍消防车操作的障碍物；
（七）其他妨碍公共消防设施正常使用的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_db3a414dc42e_25 := review .prohibition 7
theorem rule_db3a414dc42e_25 (xs : List Item) :
    check_db3a414dc42e_25 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_db3a414dc42e_25 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_db3a414dc42e_25 (List.replicate 7 .no) = .clear := by decide
example : check_db3a414dc42e_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_db3a414dc42e_25 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第二条　本市行政区域内农贸市场的规划建设、经营规范和监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场的规划建设、经营规范和监督管理等活动，适用本条例。」
-/
def domain_114f15131365_2 : Domain := ⟨"广西壮族自治区", "来宾市", "农贸市场的规划建设、经营规范和监督管理等活动", false⟩
def check_114f15131365_2 := route domain_114f15131365_2
theorem rule_114f15131365_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_114f15131365_2 p c fact other = .included ↔ territory domain_114f15131365_2 p c ∧
    fact domain_114f15131365_2.subject = .yes ∧ (domain_114f15131365_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_114f15131365_2 p c fact other
example : check_114f15131365_2 "广西壮族自治区" "来宾市" (fun _ => .yes) .no = .included := by decide
example : check_114f15131365_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_114f15131365_2 "广西壮族自治区" "来宾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第十六条　开办农贸市场应当具备下列条件：
（一）符合农贸市场专项规划；
（二）有符合农贸市场建设规范的场所、设施；
（三）有市场经营服务管理机构和人员；
（四）法律、法规规定的其他条件。
农贸市场开办者应当按照有关法律、法规的规定申请办理登记注册，取得营业执照后开展经营服务管理活动。
分项义务 · 「开办农贸市场应当具备下列条件：」
-/
def check_114f15131365_16 := review .obligation 4
theorem rule_114f15131365_16 (xs : List Item) :
    check_114f15131365_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_114f15131365_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_114f15131365_16 (List.replicate 4 .yes) = .clear := by decide
example : check_114f15131365_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_114f15131365_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文
第二条　本市行政区域内城市二次供水设施的规划建设、运行维护以及监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内城市二次供水设施的规划建设、运行维护以及监督管理等活动，适用本条例。」
-/
def domain_e378c312b932_2 : Domain := ⟨"广西壮族自治区", "来宾市", "城市二次供水设施的规划建设、运行维护以及监督管理等活动", false⟩
def check_e378c312b932_2 := route domain_e378c312b932_2
theorem rule_e378c312b932_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e378c312b932_2 p c fact other = .included ↔ territory domain_e378c312b932_2 p c ∧
    fact domain_e378c312b932_2.subject = .yes ∧ (domain_e378c312b932_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e378c312b932_2 p c fact other
example : check_e378c312b932_2 "广西壮族自治区" "来宾市" (fun _ => .yes) .no = .included := by decide
example : check_e378c312b932_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e378c312b932_2 "广西壮族自治区" "来宾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文
第十七条　产权人或者其委托的城市二次供水设施管理单位（以下统称"城市二次供水设施管理单位"）应当做好城市二次供水设施运行维护和管理工作，履行下列职责：
（一）建立健全设施维护、清洗消毒、水质检测、持证上岗、档案管理、应急和治安防范等管理制度和操作规程；
（二）配备专职或兼职安全生产、卫生管理、治安保卫人员；
（三）负责城市二次供水设施的日常管理、维护、保养，使用符合国家标准的供水设备、材料；
（四）对用户用水情况进行计量、抄表和收费到户；
（五）处理城市二次供水服务质量的投诉；
（六）制定城市二次供水突发事件应急处置预案并组织演练；
（七）建立城市二次供水设施运行维护管理台账，对运行情况、故障处理、清洗消毒、水质监测、更新改造等逐一记录归档；
（八）法律、法规规定的其他职责。
分项义务 · 「产权人或者其委托的城市二次供水设施管理单位（以下统称"城市二次供水设施管理单位"）应当做好城市二次供水设施运行维护和管理工作，履行下列职责：」
-/
def check_e378c312b932_17 := review .obligation 8
theorem rule_e378c312b932_17 (xs : List Item) :
    check_e378c312b932_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e378c312b932_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e378c312b932_17 (List.replicate 8 .yes) = .clear := by decide
example : check_e378c312b932_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_e378c312b932_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文
第二条　本市行政区域内忻城土司文化遗产的保护、保存，适用本条例。
地域和事项 · 「本市行政区域内忻城土司文化遗产的保护、保存，适用本条例。」
-/
def domain_d6eb366b492e_2 : Domain := ⟨"广西壮族自治区", "来宾市", "忻城土司文化遗产的保护、保存", false⟩
def check_d6eb366b492e_2 := route domain_d6eb366b492e_2
theorem rule_d6eb366b492e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d6eb366b492e_2 p c fact other = .included ↔ territory domain_d6eb366b492e_2 p c ∧
    fact domain_d6eb366b492e_2.subject = .yes ∧ (domain_d6eb366b492e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d6eb366b492e_2 p c fact other
example : check_d6eb366b492e_2 "广西壮族自治区" "来宾市" (fun _ => .yes) .no = .included := by decide
example : check_d6eb366b492e_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d6eb366b492e_2 "广西壮族自治区" "来宾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文
第二条　本市行政区域内的秸秆露天禁烧、综合利用及其相关管理活动，适用本条例。
本条例所称秸秆，是指甘蔗、水稻、玉米、豆类、薯类等农作物在采收后的剩余物。
地域和事项 · 「本市行政区域内的秸秆露天禁烧、综合利用及其相关管理活动，适用本条例。」
-/
def domain_cc5b01ca839c_2 : Domain := ⟨"广西壮族自治区", "来宾市", "的秸秆露天禁烧、综合利用及其相关管理活动", false⟩
def check_cc5b01ca839c_2 := route domain_cc5b01ca839c_2
theorem rule_cc5b01ca839c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc5b01ca839c_2 p c fact other = .included ↔ territory domain_cc5b01ca839c_2 p c ∧
    fact domain_cc5b01ca839c_2.subject = .yes ∧ (domain_cc5b01ca839c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc5b01ca839c_2 p c fact other
example : check_cc5b01ca839c_2 "广西壮族自治区" "来宾市" (fun _ => .yes) .no = .included := by decide
example : check_cc5b01ca839c_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc5b01ca839c_2 "广西壮族自治区" "来宾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文
第四条　立法应当遵循下列原则：
（一）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障以中国式现代化全面推进中华民族伟大复兴；
（二）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（三）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；
（四）体现人民的意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（六）倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（七）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用。
分项义务 · 「立法应当遵循下列原则：」
-/
def check_7e25c278474b_4 := review .obligation 7
theorem rule_7e25c278474b_4 (xs : List Item) :
    check_7e25c278474b_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7e25c278474b_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7e25c278474b_4 (List.replicate 7 .yes) = .clear := by decide
example : check_7e25c278474b_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_7e25c278474b_4 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
