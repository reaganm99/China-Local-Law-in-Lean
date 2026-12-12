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

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_cc0a9c3d7703_2 : Domain := ⟨"河北省", "石家庄市", "优化营商环境工作", false⟩
def check_cc0a9c3d7703_2 := route domain_cc0a9c3d7703_2
theorem rule_cc0a9c3d7703_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc0a9c3d7703_2 p c fact other = .included ↔ territory domain_cc0a9c3d7703_2 p c ∧
    fact domain_cc0a9c3d7703_2.subject = .yes ∧ (domain_cc0a9c3d7703_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc0a9c3d7703_2 p c fact other
example : check_cc0a9c3d7703_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_cc0a9c3d7703_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc0a9c3d7703_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第二条　本市行政区域内的供热与用热以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内的供热与用热以及相关管理活动，适用本条例。」
-/
def domain_9320edbd03ef_2 : Domain := ⟨"河北省", "石家庄市", "的供热与用热以及相关管理活动", false⟩
def check_9320edbd03ef_2 := route domain_9320edbd03ef_2
theorem rule_9320edbd03ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9320edbd03ef_2 p c fact other = .included ↔ territory domain_9320edbd03ef_2 p c ∧
    fact domain_9320edbd03ef_2.subject = .yes ∧ (domain_9320edbd03ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9320edbd03ef_2 p c fact other
example : check_9320edbd03ef_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_9320edbd03ef_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9320edbd03ef_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第二十四条　供热单位不得实施下列行为：
（一）擅自转让、出租供热经营项目、供热区域；
（二）擅自转让、移交、变卖供热设施；
（三）擅自停业；
（四）擅自推迟供热、提前停热、中途停热；
（五）因部分热用户欠缴热费，停止向相邻热用户供热或者降低供热标准；
（六）法律、法规禁止的其他行为。
分项禁止 · 「供热单位不得实施下列行为：」
-/
def check_9320edbd03ef_24 := review .prohibition 6
theorem rule_9320edbd03ef_24 (xs : List Item) :
    check_9320edbd03ef_24 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_9320edbd03ef_24 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_9320edbd03ef_24 (List.replicate 6 .no) = .clear := by decide
example : check_9320edbd03ef_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_9320edbd03ef_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第三十四条　任何单位或者个人不得实施下列行为：
（一）擅自接通供热管道用热、开阀用热；
（二）在供热设施上安装排水阀、换热装置，排放供热管网水；
（三）擅自改动供热管道、增设散热器、改变用热性质、改变居室原有保温结构；
（四）擅自在供热管道上安装管道泵；
（五）破坏供热计量器具，擅自改动、破坏室温监测和调控装置；
（六）其他妨碍供热设施正常运行和影响供热的行为。
分项禁止 · 「任何单位或者个人不得实施下列行为：」
-/
def check_9320edbd03ef_34 := review .prohibition 6
theorem rule_9320edbd03ef_34 (xs : List Item) :
    check_9320edbd03ef_34 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_9320edbd03ef_34 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_9320edbd03ef_34 (List.replicate 6 .no) = .clear := by decide
example : check_9320edbd03ef_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_9320edbd03ef_34 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文
第二十五条　设置非机动车停放区应当符合下列要求：
（一）不得影响道路交通安全和畅通；
（二）不得占用疏散通道、消防车通道、盲道和城市绿地；
（三）标志、标线清晰醒目、规范；
（四）其他有关设置非机动车停放区的要求。
分项义务 · 「设置非机动车停放区应当符合下列要求：」
-/
def check_b966712276a8_25 := review .obligation 4
theorem rule_b966712276a8_25 (xs : List Item) :
    check_b966712276a8_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b966712276a8_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b966712276a8_25 (List.replicate 4 .yes) = .clear := by decide
example : check_b966712276a8_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_b966712276a8_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文
第三十二条　公共停车场和道路停车泊位的经营者或者管理者提供停车服务，应当遵守下列规定：
（一）按照规定设置停车公示牌等设施，在出入口或者其他显著位置公示服务项目、收费标准、收费依据、缴费方式和投诉监督电话、合法停车场标识等相关信息；
（二）实行政府定价的按照规定的收费标准收费，实行市场调节价的按照公示的收费标准收费；
（三）向机动车停放者出具合法票据；
（四）引导车辆有序进出和规范停放，维护停车秩序；
（五）做好日常管理和养护工作，确保环境整洁、各项设施设备齐全以及正常使用；
（六）加强安全管理，确保消防通道畅通，发现载有易燃、易爆、有毒、有害等危险物品或者其他违禁物品的可疑车辆，或者遇到火灾、偷盗、交通事故的，采取相应措施，及时向公安机关报告；
（七）保障所获取相关数据信息的安全；
（八）法律、法规的其他规定。
分项义务 · 「公共停车场和道路停车泊位的经营者或者管理者提供停车服务，应当遵守下列规定：」
-/
def check_b966712276a8_32 := review .obligation 8
theorem rule_b966712276a8_32 (xs : List Item) :
    check_b966712276a8_32 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b966712276a8_32 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b966712276a8_32 (List.replicate 8 .yes) = .clear := by decide
example : check_b966712276a8_32 (List.replicate 8 .unknown) = .pending := by decide
example : check_b966712276a8_32 (List.replicate 7 .no) = .wrongCount := by decide

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文
第三十四条　在公共停车场和道路停车泊位停放机动车应当遵守下列规定：
（一）遵守停车管理规定，服从工作人员指挥，按照交通标志、标线的指示行驶和停放车辆；
（二）按照收费标准支付停放服务费用；
（三）不得损坏停车设施；
（四）不得停放装载易燃、易爆、有毒、有害等危险物品或者其他违禁物品的机动车；
（五）不得非法占用无障碍停车位；
（六）道路停车泊位停车不得拆卸、遮挡号牌；
（七）法律、法规的其他规定。
分项义务 · 「在公共停车场和道路停车泊位停放机动车应当遵守下列规定：」
-/
def check_b966712276a8_34 := review .obligation 7
theorem rule_b966712276a8_34 (xs : List Item) :
    check_b966712276a8_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b966712276a8_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b966712276a8_34 (List.replicate 7 .yes) = .clear := by decide
example : check_b966712276a8_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_b966712276a8_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文
第二条　本市行政区域内全民健身设施的规划、建设、使用和管理，全民健身活动的组织、开展、服务和保障，适用本条例。
地域和事项 · 「本市行政区域内全民健身设施的规划、建设、使用和管理，全民健身活动的组织、开展、服务和保障，适用本条例。」
-/
def domain_538ab0144956_2 : Domain := ⟨"河北省", "石家庄市", "全民健身设施的规划、建设、使用和管理，全民健身活动的组织、开展、服务和保障", false⟩
def check_538ab0144956_2 := route domain_538ab0144956_2
theorem rule_538ab0144956_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_538ab0144956_2 p c fact other = .included ↔ territory domain_538ab0144956_2 p c ∧
    fact domain_538ab0144956_2.subject = .yes ∧ (domain_538ab0144956_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_538ab0144956_2 p c fact other
example : check_538ab0144956_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_538ab0144956_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_538ab0144956_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文
第六条　禁止吸烟场所的所在单位，应当履行下列职责：
（一）建立健全本单位禁止吸烟的管理制度，开展禁止吸烟的宣传教育活动；
（二）在禁止吸烟的公共场所设置由市爱国卫生运动委员会统一制作的禁止吸烟标志；
（三）设立检查监督员，负责制止和处理本单位禁止吸烟场所的吸烟行为。
分项义务 · 「禁止吸烟场所的所在单位，应当履行下列职责：」
-/
def check_454495fa6375_6 := review .obligation 3
theorem rule_454495fa6375_6 (xs : List Item) :
    check_454495fa6375_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_454495fa6375_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_454495fa6375_6 (List.replicate 3 .yes) = .clear := by decide
example : check_454495fa6375_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_454495fa6375_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文
第二条　本市行政区域内公共文明行为规范和管理工作，适用本条例。
地域和事项 · 「本市行政区域内公共文明行为规范和管理工作，适用本条例。」
-/
def domain_c660a187536d_2 : Domain := ⟨"河北省", "石家庄市", "公共文明行为规范和管理工作", false⟩
def check_c660a187536d_2 := route domain_c660a187536d_2
theorem rule_c660a187536d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c660a187536d_2 p c fact other = .included ↔ territory domain_c660a187536d_2 p c ∧
    fact domain_c660a187536d_2.subject = .yes ∧ (domain_c660a187536d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c660a187536d_2 p c fact other
example : check_c660a187536d_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_c660a187536d_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c660a187536d_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文
第七条　公园管理单位履行下列职责：
（一）建立健全管理制度，依法制定游园守则；
（二）保持园林绿化景观和园容园貌良好；
（三）保障建筑物、构筑物以及设施设备完好；
（四）维护正常游园秩序，执行安全管理规范；
（五）保护生物多样性，防治外来物种侵害；
（六）开展宣传教育、科学普及和文化娱乐等公益性活动；
（七）法律、法规规定的其他职责。
分项义务 · 「公园管理单位履行下列职责：」
-/
def check_89b2e074d9b3_7 := review .obligation 7
theorem rule_89b2e074d9b3_7 (xs : List Item) :
    check_89b2e074d9b3_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_89b2e074d9b3_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_89b2e074d9b3_7 (List.replicate 7 .yes) = .clear := by decide
example : check_89b2e074d9b3_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_89b2e074d9b3_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文
第二十二条　公园环境应当符合下列要求：
（一）植被长势良好，植物造型美观；
（二）环境整洁，无外露垃圾和杂物；
（三）建筑物、构筑物外观完好；
（四）设施设备安全、完好、整洁；
（五）水体清洁，符合景观用水标准。
分项义务 · 「公园环境应当符合下列要求：」
-/
def check_89b2e074d9b3_22 := review .obligation 5
theorem rule_89b2e074d9b3_22 (xs : List Item) :
    check_89b2e074d9b3_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_89b2e074d9b3_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_89b2e074d9b3_22 (List.replicate 5 .yes) = .clear := by decide
example : check_89b2e074d9b3_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_89b2e074d9b3_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第九条　公安机关是养犬管理工作的主管部门，履行下列职责：
（一）办理养犬登记以及养犬登记的变更、注销、年检；
（二）建立智慧养犬管理服务系统，做到相关单位之间信息共享，为公众提供养犬信息服务；
（三）设置并管理犬只留检场所；
（四）禁养犬的处置，弃养犬、流浪犬的收容；
（五）受理、处理有关举报和投诉，查处犬只扰民、伤人等事件；
（六）法律、法规规定的其他职责。
分项义务 · 「公安机关是养犬管理工作的主管部门，履行下列职责：」
-/
def check_f99258281e6d_9 := review .obligation 6
theorem rule_f99258281e6d_9 (xs : List Item) :
    check_f99258281e6d_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f99258281e6d_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f99258281e6d_9 (List.replicate 6 .yes) = .clear := by decide
example : check_f99258281e6d_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_f99258281e6d_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第十条　农业农村部门在养犬管理工作中，履行下列职责：
（一）管理犬狂犬病等疫病的预防、控制、净化、消灭等工作；
（二）对犬只进行检疫并建立档案；
（三）病死犬的收集、暂存、移送、无害化处理的监督管理；
（四）对犬只诊疗机构的监督管理；
（五）法律、法规规定的其他职责。
分项义务 · 「农业农村部门在养犬管理工作中，履行下列职责：」
-/
def check_f99258281e6d_10 := review .obligation 5
theorem rule_f99258281e6d_10 (xs : List Item) :
    check_f99258281e6d_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f99258281e6d_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f99258281e6d_10 (List.replicate 5 .yes) = .clear := by decide
example : check_f99258281e6d_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_f99258281e6d_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第二十九条　养犬人应当遵守下列规定：
（一）采取有效措施防止犬只自行出户；
（二）携带犬只出户的，携犬人应当具有完全民事行为能力，为犬只佩戴犬牌、嘴罩(套)，用束犬绳（链）牵领犬只，束犬绳（链）长度不得超过一点五米；
（三）不得干扰他人正常生活，犬吠影响他人休息的，养犬人应当采取措施予以制止；
（四）不得虐待、遗弃犬只，养犬人放弃饲养或者不具备饲养条件的，应当将犬只送交具有养犬条件的单位、个人或者犬只留检场所；
（五）不得组织、参与斗犬活动；
（六）不得放任犬只恐吓他人和驱使犬只伤害他人；
（七）不得驱使或者放任犬只在公共水域洗澡、游泳；
（八）携带清除粪便的用具，即时清除犬只排泄的粪便；
（九）携带犬只外出时主动避让他人，尤其是老年人、残疾人、孕妇和儿童；
（十）携带犬只乘坐电梯时，应当征得其他乘坐人的同意，并为犬只戴嘴罩（套）或者采取怀抱、将犬只装入犬笼或者犬袋等其他约束措施；
（十一）不得在住宅小区的公共通道、楼道、楼顶、绿地、地下室等公共区域养犬；
（十二）不得随意抛弃犬只尸体；
（十三）不得伪造、变造、冒用、转让、买卖养犬管理证件和犬牌；
（十四）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_f99258281e6d_29 := review .obligation 14
theorem rule_f99258281e6d_29 (xs : List Item) :
    check_f99258281e6d_29 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_f99258281e6d_29 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_f99258281e6d_29 (List.replicate 14 .yes) = .clear := by decide
example : check_f99258281e6d_29 (List.replicate 14 .unknown) = .pending := by decide
example : check_f99258281e6d_29 (List.replicate 13 .no) = .wrongCount := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第三十九条　从事犬只销售、展览、诊疗、寄养、美容、培训等经营性服务活动的，应当遵守下列规定：
（一）依法办理注册登记；
（二）做好经营场所的消毒工作；
（三）按照规定建立和保存犬只经营台账，如实记录犬只的品种、数量和流向等；
（四）按照相关法律、法规规定做好犬只防疫工作；
（五）采取有效措施防止犬只扰民、破坏环境卫生。
从事犬只诊疗活动的单位和个人应当依法取得动物诊疗许可证，诊疗从业人员应当具有相应资质。从事犬只诊疗活动的单位不得从事犬只的收容、领养、寄养活动。
分项义务 · 「从事犬只销售、展览、诊疗、寄养、美容、培训等经营性服务活动的，应当遵守下列规定：」
-/
def check_f99258281e6d_39 := review .obligation 5
theorem rule_f99258281e6d_39 (xs : List Item) :
    check_f99258281e6d_39 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f99258281e6d_39 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f99258281e6d_39 (List.replicate 5 .yes) = .clear := by decide
example : check_f99258281e6d_39 (List.replicate 5 .unknown) = .pending := by decide
example : check_f99258281e6d_39 (List.replicate 4 .no) = .wrongCount := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第十三条　设置分拣中心应当符合下列要求：
（一）有符合规定的场所；
（二）采取防扬散、防流失、防渗漏或者其他防止污染环境的措施；
（三）配备与回收规模和工艺相适应，且符合相关标准和要求的分选、拆解、剪切、破碎、清洗、打包等设备设施；
（四）配备符合国家规定的计量器具，并按照国家相关要求进行计量检定；
（五）消毒、消防设施齐全；
（六）具备对分拣加工过程实时数据采集和统计功能的信息管理系统；
（七）其他法律、法规的规定。
分项义务 · 「设置分拣中心应当符合下列要求：」
-/
def check_ec3a1caf3f7f_13 := review .obligation 7
theorem rule_ec3a1caf3f7f_13 (xs : List Item) :
    check_ec3a1caf3f7f_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ec3a1caf3f7f_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ec3a1caf3f7f_13 (List.replicate 7 .yes) = .clear := by decide
example : check_ec3a1caf3f7f_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_ec3a1caf3f7f_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第二十二条　再生资源回收经营者，应当遵守下列规定：
（一）及时清运回收物品，保持固定回收站（点）周围环境整洁和回收设施正常运行；
（二）在居民区内，从事再生资源收购、装卸活动，不得影响居民的正常生活；
（三）建立再生资源回收台账，定期向再生资源回收管理部门上报回收的再生资源种类、数量、来源、去向等信息；
（四）其他法律、法规的规定。
分项义务 · 「再生资源回收经营者，应当遵守下列规定：」
-/
def check_ec3a1caf3f7f_22 := review .obligation 4
theorem rule_ec3a1caf3f7f_22 (xs : List Item) :
    check_ec3a1caf3f7f_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ec3a1caf3f7f_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ec3a1caf3f7f_22 (List.replicate 4 .yes) = .clear := by decide
example : check_ec3a1caf3f7f_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_ec3a1caf3f7f_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第六十九条　市人民代表大会有关专门委员会、常务委员会法制工作机构根据工作计划，可以对地方性法规进行立法后评估。
地方性法规有下列情形之一的，可以进行立法后评估：
（一）实施满三年的；
（二）拟废止或者作重大修改的；
（三）公民、法人和其他组织反映问题较多的；
（四）主任会议认为需要评估的。
立法后评估，应当提出评估报告，并向主任会议报告。
列举情形之一 · 「地方性法规有下列情形之一的，可以进行立法后评估：」
-/
def check_9c707c404940_69 := review .alternative 4
theorem rule_9c707c404940_69 (xs : List Item) :
    check_9c707c404940_69 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9c707c404940_69 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9c707c404940_69 (List.replicate 4 .no) = .clear := by decide
example : check_9c707c404940_69 (List.replicate 4 .unknown) = .pending := by decide
example : check_9c707c404940_69 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第二条　本条例适用于本市行政区域内的城市供水用水管理活动。
地域和事项 · 「本条例适用于本市行政区域内的城市供水用水管理活动。」
-/
def domain_6b8c23510926_2 : Domain := ⟨"河北省", "石家庄市", "的城市供水用水管理活动", false⟩
def check_6b8c23510926_2 := route domain_6b8c23510926_2
theorem rule_6b8c23510926_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b8c23510926_2 p c fact other = .included ↔ territory domain_6b8c23510926_2 p c ∧
    fact domain_6b8c23510926_2.subject = .yes ∧ (domain_6b8c23510926_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b8c23510926_2 p c fact other
example : check_6b8c23510926_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_6b8c23510926_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b8c23510926_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第二十条　工程建设项目附属园林绿化工程设计方案按照基本建设程序审批时，应当由园林部门按照国家、省有关标准和技术规范对园林绿化工程设计方案进行审查，提出审查意见。建设单位应当提交下列材料：
（一）设计单位的《风景园林工程设计资质证书》；
（二）园林绿化工程设计方案；
（三）建设用地规划许可证和附图；
（四）城市绿地涉及的地下建筑结构施工图立剖面图。
建设单位应当按照批准的设计方案进行施工。设计方案确需改变时，应当经原批准机关审批。
分项义务 · 「建设单位应当提交下列材料：」
-/
def check_0e413a032353_20 := review .obligation 4
theorem rule_0e413a032353_20 (xs : List Item) :
    check_0e413a032353_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0e413a032353_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0e413a032353_20 (List.replicate 4 .yes) = .clear := by decide
example : check_0e413a032353_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_0e413a032353_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第二条　本市行政区域内县级以上人民政府所在地的城区城市市容和环境卫生管理，适用本条例。
地域和事项 · 「本市行政区域内县级以上人民政府所在地的城区城市市容和环境卫生管理，适用本条例。」
-/
def domain_8483990dde02_2 : Domain := ⟨"河北省", "石家庄市", "县级以上人民政府所在地的城区城市市容和环境卫生管理", false⟩
def check_8483990dde02_2 := route domain_8483990dde02_2
theorem rule_8483990dde02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8483990dde02_2 p c fact other = .included ↔ territory domain_8483990dde02_2 p c ∧
    fact domain_8483990dde02_2.subject = .yes ∧ (domain_8483990dde02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8483990dde02_2 p c fact other
example : check_8483990dde02_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_8483990dde02_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8483990dde02_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文
第十八条　经批准占用或者挖掘城市道路的，应当遵守下列规定：
（一）核实建设单位提供的城市地下管线现状资料；
（二）按照批准的位置、面积、期限施工，需要移动位置、扩大面积、延长时间的，提前办理变更审批手续；
（三）铺设地下管线应当优先采用非开挖技术，不具备条件的分段开挖；
（四）挖掘城市道路的，在施工现场设置明显标志和安全防围设施，竣工后及时清理现场并通知市政工程设施主管部门检查验收；
（五）在施工中发现原有城市地下管线位置不准确或者不明管线时，及时向地下管线建设单位报告；
（六）法律、法规对占用、挖掘城市道路的其他规定。
分项义务 · 「经批准占用或者挖掘城市道路的，应当遵守下列规定：」
-/
def check_58a254635a00_18 := review .obligation 6
theorem rule_58a254635a00_18 (xs : List Item) :
    check_58a254635a00_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_58a254635a00_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_58a254635a00_18 (List.replicate 6 .yes) = .clear := by decide
example : check_58a254635a00_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_58a254635a00_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第二十二条　申请办理污水排入排水管网许可证，应当提交下列材料：
（一）污水排入排水管网许可申请表；
（二）有关专用检测井、污水排放口位置和口径的图纸及说明材料；
（三）按规定建设污水预处理设施的有关材料；
（四）由具有国家计量认证资格的排水监测机构出具的排水水质、水量检测报告；
（五）因排放污水易对城市排水管网及其附属设施正常运行造成危害的重点排污工业企业，应当提供已在排放口安装能够对水量、酸碱度、化学需氧量或总有机碳进行检测的在线检测装置的有关材料；其他重点排污工业企业和重点排水户，应当提供具备检测水量、酸碱度、化学需氧量、悬浮物和氨氮能力及检测制度的材料。
分项义务 · 「申请办理污水排入排水管网许可证，应当提交下列材料：」
-/
def check_8af34adee6d2_22 := review .obligation 5
theorem rule_8af34adee6d2_22 (xs : List Item) :
    check_8af34adee6d2_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8af34adee6d2_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8af34adee6d2_22 (List.replicate 5 .yes) = .clear := by decide
example : check_8af34adee6d2_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_8af34adee6d2_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文
第二条　本条例适用于本市行政区域内的城市更新活动及其监督管理。
本条例所称城市更新，是指对城市建成区内城市空间形态和功能进行持续改善的活动，主要包括：
（一）调整和完善区域功能布局，优化城市空间格局；
（二）提升城市居住品质，改善城市人居环境；
（三）优化产业结构，推进产城融合；
（四）加强基础设施、公共设施建设，完善城市服务功能；
（五）加强历史文化保护传承，塑造城市特色风貌；
（六）市、县（市）人民政府确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内的城市更新活动及其监督管理。」
-/
def domain_f15c3b689913_2 : Domain := ⟨"河北省", "石家庄市", "的城市更新活动及其监督管理", false⟩
def check_f15c3b689913_2 := route domain_f15c3b689913_2
theorem rule_f15c3b689913_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f15c3b689913_2 p c fact other = .included ↔ territory domain_f15c3b689913_2 p c ∧
    fact domain_f15c3b689913_2.subject = .yes ∧ (domain_f15c3b689913_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f15c3b689913_2 p c fact other
example : check_f15c3b689913_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_f15c3b689913_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f15c3b689913_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文
第二条　本市行政区域内县级以上人民政府所在地的城市管理综合执法及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内县级以上人民政府所在地的城市管理综合执法及其监督管理，适用本条例。」
-/
def domain_9a37abb5fb9a_2 : Domain := ⟨"河北省", "石家庄市", "县级以上人民政府所在地的城市管理综合执法及其监督管理", false⟩
def check_9a37abb5fb9a_2 := route domain_9a37abb5fb9a_2
theorem rule_9a37abb5fb9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a37abb5fb9a_2 p c fact other = .included ↔ territory domain_9a37abb5fb9a_2 p c ∧
    fact domain_9a37abb5fb9a_2.subject = .yes ∧ (domain_9a37abb5fb9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a37abb5fb9a_2 p c fact other
example : check_9a37abb5fb9a_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_9a37abb5fb9a_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a37abb5fb9a_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第二条　本条例适用于本市行政区域内大气污染的防治及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内大气污染的防治及其监督管理。」
-/
def domain_685506ab50f3_2 : Domain := ⟨"河北省", "石家庄市", "大气污染的防治及其监督管理", false⟩
def check_685506ab50f3_2 := route domain_685506ab50f3_2
theorem rule_685506ab50f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_685506ab50f3_2 p c fact other = .included ↔ territory domain_685506ab50f3_2 p c ∧
    fact domain_685506ab50f3_2.subject = .yes ∧ (domain_685506ab50f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_685506ab50f3_2 p c fact other
example : check_685506ab50f3_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_685506ab50f3_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_685506ab50f3_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文
第二条　本办法适用于本市行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）。
地域和事项 · 「本办法适用于本市行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）。」
-/
def domain_43637c5b48e4_2 : Domain := ⟨"河北省", "石家庄市", "的企业、事业单位、机关、社会组织（以下统称用人单位）", false⟩
def check_43637c5b48e4_2 := route domain_43637c5b48e4_2
theorem rule_43637c5b48e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43637c5b48e4_2 p c fact other = .included ↔ territory domain_43637c5b48e4_2 p c ∧
    fact domain_43637c5b48e4_2.subject = .yes ∧ (domain_43637c5b48e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43637c5b48e4_2 p c fact other
example : check_43637c5b48e4_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_43637c5b48e4_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43637c5b48e4_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文
第二条　本条例适用于本市行政区域内促进数字经济发展的相关活动。
地域和事项 · 「本条例适用于本市行政区域内促进数字经济发展的相关活动。」
-/
def domain_fc1a52ed38b8_2 : Domain := ⟨"河北省", "石家庄市", "促进数字经济发展的相关活动", false⟩
def check_fc1a52ed38b8_2 := route domain_fc1a52ed38b8_2
theorem rule_fc1a52ed38b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc1a52ed38b8_2 p c fact other = .included ↔ territory domain_fc1a52ed38b8_2 p c ∧
    fact domain_fc1a52ed38b8_2.subject = .yes ∧ (domain_fc1a52ed38b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc1a52ed38b8_2 p c fact other
example : check_fc1a52ed38b8_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_fc1a52ed38b8_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc1a52ed38b8_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文
第二条　在本市行政区域内举行殡葬活动、从事殡葬服务和殡葬管理的，适用本条例。
地域和事项 · 「在本市行政区域内举行殡葬活动、从事殡葬服务和殡葬管理的，适用本条例。」
-/
def domain_dca72305f2b7_2 : Domain := ⟨"河北省", "石家庄市", "举行殡葬活动、从事殡葬服务和殡葬管理的", false⟩
def check_dca72305f2b7_2 := route domain_dca72305f2b7_2
theorem rule_dca72305f2b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dca72305f2b7_2 p c fact other = .included ↔ territory domain_dca72305f2b7_2 p c ∧
    fact domain_dca72305f2b7_2.subject = .yes ∧ (domain_dca72305f2b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dca72305f2b7_2 p c fact other
example : check_dca72305f2b7_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_dca72305f2b7_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dca72305f2b7_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文
第二条　在本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。
本条例所称水资源包括地表水、地下水。
地域和事项 · 「在本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。」
-/
def domain_c434f227a4e4_2 : Domain := ⟨"河北省", "石家庄市", "开发、利用、节约、保护和管理水资源", false⟩
def check_c434f227a4e4_2 := route domain_c434f227a4e4_2
theorem rule_c434f227a4e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c434f227a4e4_2 p c fact other = .included ↔ territory domain_c434f227a4e4_2 p c ∧
    fact domain_c434f227a4e4_2.subject = .yes ∧ (domain_c434f227a4e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c434f227a4e4_2 p c fact other
example : check_c434f227a4e4_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_c434f227a4e4_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c434f227a4e4_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文
第二条　本市行政区域内的自然河道、人工水道和行洪区的保护、治理、利用等活动，适用本条例。
地域和事项 · 「本市行政区域内的自然河道、人工水道和行洪区的保护、治理、利用等活动，适用本条例。」
-/
def domain_9f9076951686_2 : Domain := ⟨"河北省", "石家庄市", "的自然河道、人工水道和行洪区的保护、治理、利用等活动", false⟩
def check_9f9076951686_2 := route domain_9f9076951686_2
theorem rule_9f9076951686_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f9076951686_2 p c fact other = .included ↔ territory domain_9f9076951686_2 p c ∧
    fact domain_9f9076951686_2.subject = .yes ∧ (domain_9f9076951686_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f9076951686_2 p c fact other
example : check_9f9076951686_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_9f9076951686_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f9076951686_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文
第三十一条　编制滹沱河经济带发展规划应当遵循下列要求：
（一）符合本市国民经济和社会发展规划、国土空间规划、流域综合规划及流域专业规划；
（二）结合滹沱河水资源条件及其生态环境承载能力，正确处理生态环境保护、经济社会发展、开发利用之间的关系，制定滹沱河水体、土壤等生态环境指标；
（三）科学处理业态发展布局、开发建设项目等与滹沱河整体景观风貌之间的关系；
（四）注重历史文化保护与传承，提升滹沱河文化品位。
分项义务 · 「编制滹沱河经济带发展规划应当遵循下列要求：」
-/
def check_63307f983d56_31 := review .obligation 4
theorem rule_63307f983d56_31 (xs : List Item) :
    check_63307f983d56_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_63307f983d56_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_63307f983d56_31 (List.replicate 4 .yes) = .clear := by decide
example : check_63307f983d56_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_63307f983d56_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文
第三十二条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备专用车辆和人员，车辆应当密闭、整洁、完好、有明显的生活垃圾类别标识，并按照国家和本省规定加装智能化监控系统；
（二）运输过程中不得倾倒、丢弃、遗撒垃圾以及滴漏污水；
（三）按时分类收集生活垃圾并分类运输至规定的转运站或者处理场所；
（四）清理作业场地，保持生活垃圾收集设施和周边环境干净整洁；
（五）不得将已分类的生活垃圾混装混运；
（六）建立台账记录生活垃圾的来源、种类、数量、去向等信息，并定期向所在地的县（市、区）生活垃圾分类主管部门备案；
（七）法律法规的其他规定。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_675c1008128c_32 := review .obligation 7
theorem rule_675c1008128c_32 (xs : List Item) :
    check_675c1008128c_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_675c1008128c_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_675c1008128c_32 (List.replicate 7 .yes) = .clear := by decide
example : check_675c1008128c_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_675c1008128c_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文
第二条　本市行政区域内知识产权保护与促进以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内知识产权保护与促进以及相关活动，适用本条例。」
-/
def domain_5e48f562cb68_2 : Domain := ⟨"河北省", "石家庄市", "知识产权保护与促进以及相关活动", false⟩
def check_5e48f562cb68_2 := route domain_5e48f562cb68_2
theorem rule_5e48f562cb68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e48f562cb68_2 p c fact other = .included ↔ territory domain_5e48f562cb68_2 p c ∧
    fact domain_5e48f562cb68_2.subject = .yes ∧ (domain_5e48f562cb68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e48f562cb68_2 p c fact other
example : check_5e48f562cb68_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_5e48f562cb68_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e48f562cb68_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文
第二条　本市行政区域内从事绿色建筑的规划、设计、建设、运营、改造、拆除等活动以及对绿色建筑的监督管理和促进激励，适用本条例。
地域和事项 · 「本市行政区域内从事绿色建筑的规划、设计、建设、运营、改造、拆除等活动以及对绿色建筑的监督管理和促进激励，适用本条例。」
-/
def domain_28825b784aff_2 : Domain := ⟨"河北省", "石家庄市", "从事绿色建筑的规划、设计、建设、运营、改造、拆除等活动以及对绿色建筑的监督管理和促进激励", false⟩
def check_28825b784aff_2 := route domain_28825b784aff_2
theorem rule_28825b784aff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28825b784aff_2 p c fact other = .included ↔ territory domain_28825b784aff_2 p c ∧
    fact domain_28825b784aff_2.subject = .yes ∧ (domain_28825b784aff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28825b784aff_2 p c fact other
example : check_28825b784aff_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_28825b784aff_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28825b784aff_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第二条　本市行政区域内轨道交通规划、建设、运营、综合开发以及其他相关活动，适用本条例。
地域和事项 · 「本市行政区域内轨道交通规划、建设、运营、综合开发以及其他相关活动，适用本条例。」
-/
def domain_a4c2352d23d0_2 : Domain := ⟨"河北省", "石家庄市", "轨道交通规划、建设、运营、综合开发以及其他相关活动", false⟩
def check_a4c2352d23d0_2 := route domain_a4c2352d23d0_2
theorem rule_a4c2352d23d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a4c2352d23d0_2 p c fact other = .included ↔ territory domain_a4c2352d23d0_2 p c ∧
    fact domain_a4c2352d23d0_2.subject = .yes ∧ (domain_a4c2352d23d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a4c2352d23d0_2 p c fact other
example : check_a4c2352d23d0_2 "河北省" "石家庄市" (fun _ => .yes) .no = .included := by decide
example : check_a4c2352d23d0_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a4c2352d23d0_2 "河北省" "石家庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第四十二条　禁止下列危害轨道交通运营安全的行为：
（一）非法拦截列车、阻断列车运行；
（二）故意阻碍车门、站台门开启或者关闭，强行上下车；
（三）擅自进入驾驶室、隧道、轨道或者其他禁入区域；
（四）攀爬、翻越或者钻越围墙、护栏、护网、闸机、列车、站台门等；
（五）在非紧急状态下擅自操作有安全警示标志的安全设备；
（六）干扰、阻碍轨道交通车辆驾驶员安全驾驶；
（七）在轨道上放置、丢弃障碍物，向轨道、列车、通风亭等轨道交通设施设备投掷物品；
（八）故意损坏或者擅自移动、遮挡轨道交通标志标识、监控设备、安全防护设备；
（九）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（十）在轨道交通车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（十一）在地面或者高架线路两侧各一百米范围内升放风筝、孔明灯、气球等低空飘浮物体和无人机、航空模型等低空飞行器；
（十二）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（十三）其他危害或者可能危害轨道交通运营安全的行为。
分项禁止 · 「禁止下列危害轨道交通运营安全的行为：」
-/
def check_a4c2352d23d0_42 := review .prohibition 13
theorem rule_a4c2352d23d0_42 (xs : List Item) :
    check_a4c2352d23d0_42 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_a4c2352d23d0_42 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_a4c2352d23d0_42 (List.replicate 13 .no) = .clear := by decide
example : check_a4c2352d23d0_42 (List.replicate 13 .unknown) = .pending := by decide
example : check_a4c2352d23d0_42 (List.replicate 12 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
