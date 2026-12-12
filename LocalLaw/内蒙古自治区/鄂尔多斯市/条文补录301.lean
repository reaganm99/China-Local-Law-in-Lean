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

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文
第二条　本条例适用于本市行政区域内不可移动文物保护及其相关活动。
本条例所称不可移动文物，是指人类创造的或者与人类活动有关的，具有历史、艺术、科学价值的下列物质遗存：
（一）古文化遗址、古墓葬、古建筑、石窟寺和古石刻、古壁画；
（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、代表性建筑；
（三）见证中国共产党团结带领中国人民进行新民主主义革命、社会主义革命和建设、改革开放和社会主义现代化建设、新时代中国特色社会主义伟大成就的不可移动革命文物；
（四）法律、法规规定的其他不可移动文物。
不可移动文物分为文物保护单位和未核定公布为文物保护单位的不可移动文物；文物保护单位分为全国重点文物保护单位、自治区级文物保护单位、市级文物保护单位和旗区级文物保护单位。
地域和事项 · 「本条例适用于本市行政区域内不可移动文物保护及其相关活动。」
-/
def domain_d45f46b5e009_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "不可移动文物保护及其相关活动", false⟩
def check_d45f46b5e009_2 := route domain_d45f46b5e009_2
theorem rule_d45f46b5e009_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d45f46b5e009_2 p c fact other = .included ↔ territory domain_d45f46b5e009_2 p c ∧
    fact domain_d45f46b5e009_2.subject = .yes ∧ (domain_d45f46b5e009_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d45f46b5e009_2 p c fact other
example : check_d45f46b5e009_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_d45f46b5e009_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d45f46b5e009_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文
第十三条　不可移动文物保护管理责任人应当履行下列职责：
（一）按照文物保护要求对不可移动文物进行保养、修缮和日常巡查；
（二）建立健全不可移动文物安全制度、制定突发事件应急预案，落实防火、防盗、防自然灾害等安全管理措施；
（三）发现危及不可移动文物安全险情时，立即采取保护措施并向属地人民政府文物行政部门报告；
（四）配合文物行政部门开展各类文物保护检查工作；
（五）法律、法规规定的其他职责。
分项义务 · 「不可移动文物保护管理责任人应当履行下列职责：」
-/
def check_d45f46b5e009_13 := review .obligation 5
theorem rule_d45f46b5e009_13 (xs : List Item) :
    check_d45f46b5e009_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d45f46b5e009_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d45f46b5e009_13 (List.replicate 5 .yes) = .clear := by decide
example : check_d45f46b5e009_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_d45f46b5e009_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文
第二十八条　停放车辆时应当遵守下列规定：
（一）接受停车场管理人员的指挥调度，按照停车场内标志、标线有序停放车辆，不得压线、跨线停车；
（二）不得占用、堵塞消防通道，妨碍消防车通行；
（三）不得装载易燃、易爆、有毒、有害等危险物品进入停车场；
（四）无障碍停车泊位优先供肢体残疾人驾驶或者乘坐的机动车使用；
（五）非充电需要，未经停车场管理人员同意，不得占用配备有充电设施的公共停车泊位；
（六）法律、法规规定的其他情形。
分项义务 · 「停放车辆时应当遵守下列规定：」
-/
def check_445459cded0a_28 := review .obligation 6
theorem rule_445459cded0a_28 (xs : List Item) :
    check_445459cded0a_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_445459cded0a_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_445459cded0a_28 (List.replicate 6 .yes) = .clear := by decide
example : check_445459cded0a_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_445459cded0a_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第八条　公安机关应当履行下列职责：
（一）办理养犬登记、变更、注销、年检；
（二）建立和管理养犬信息系统；
（三）查处违法养犬行为；
（四）负责送交、扣押、强制收容犬只等处置工作；
（五）法律、法规规定的其他职责。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_aa6199ec458d_8 := review .obligation 5
theorem rule_aa6199ec458d_8 (xs : List Item) :
    check_aa6199ec458d_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aa6199ec458d_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aa6199ec458d_8 (List.replicate 5 .yes) = .clear := by decide
example : check_aa6199ec458d_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_aa6199ec458d_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第九条　城市管理综合执法主管部门应当履行下列职责：
（一）负责犬只收容场所的监督管理工作；
（二）负责遗失犬、遗弃犬、无主犬等流浪犬只的捕捉及收容工作；
（三）查处影响城市市容和环境卫生的养犬行为；
（四）指导和监督公共场所设置犬只禁入标识；
（五）法律、法规规定的其他职责。
分项义务 · 「城市管理综合执法主管部门应当履行下列职责：」
-/
def check_aa6199ec458d_9 := review .obligation 5
theorem rule_aa6199ec458d_9 (xs : List Item) :
    check_aa6199ec458d_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aa6199ec458d_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aa6199ec458d_9 (List.replicate 5 .yes) = .clear := by decide
example : check_aa6199ec458d_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_aa6199ec458d_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第十条　农牧主管部门应当履行下列职责：
（一）负责犬只免疫监督管理；
（二）负责犬只检疫，依法对犬只出具检疫证明；
（三）建立犬只疫情监测网络，对犬只疫情进行监测；
（四）依法监督管理犬只诊疗、电子标识植入、规模养殖和无害化处理等活动；
（五）依法监督犬只收容场所的动物防疫执行情况；
（六）法律、法规规定的其他职责。
分项义务 · 「农牧主管部门应当履行下列职责：」
-/
def check_aa6199ec458d_10 := review .obligation 6
theorem rule_aa6199ec458d_10 (xs : List Item) :
    check_aa6199ec458d_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aa6199ec458d_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aa6199ec458d_10 (List.replicate 6 .yes) = .clear := by decide
example : check_aa6199ec458d_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_aa6199ec458d_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第十一条　卫生健康主管部门应当履行下列职责：
（一）负责医疗机构人用狂犬病疫苗接种以及被犬只咬伤人员救治等工作的监督管理；
（二）负责人患狂犬病疫情的监测、报告和调查处理工作；
（三）负责狂犬病等疾病的预防知识宣传；
（四）法律、法规规定的其他职责。
分项义务 · 「卫生健康主管部门应当履行下列职责：」
-/
def check_aa6199ec458d_11 := review .obligation 4
theorem rule_aa6199ec458d_11 (xs : List Item) :
    check_aa6199ec458d_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_aa6199ec458d_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_aa6199ec458d_11 (List.replicate 4 .yes) = .clear := by decide
example : check_aa6199ec458d_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_aa6199ec458d_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第二十三条　养犬人应当遵守下列规定：
（一）采取有效措施防止犬只自行出户；
（二）不得干扰他人正常生活，犬吠、异味等侵扰他人正常生活时，采取有效措施及时制止或者清除；
（三）不得放任犬只恐吓他人，不得驱使犬只伤害他人，防止和制止犬只造成他人人身、财产损害；
（四）不得放任犬只影响环境卫生、破坏公共设施；
（五）不得放任犬只在城市道路上影响交通秩序和安全；
（六）不得在住宅小区的公共通道、楼道、楼顶、绿地、地下室等公共区域养犬；
（七）不得组织、参与斗犬活动；
（八）不得随意弃置犬只尸体；
（九）法律、法规规定的其他行为。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_aa6199ec458d_23 := review .obligation 9
theorem rule_aa6199ec458d_23 (xs : List Item) :
    check_aa6199ec458d_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_aa6199ec458d_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_aa6199ec458d_23 (List.replicate 9 .yes) = .clear := by decide
example : check_aa6199ec458d_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_aa6199ec458d_23 (List.replicate 8 .no) = .wrongCount := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第二十四条　重点管理区携带犬只出户的，应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）携犬人应当具有完全民事行为能力，用束犬绳（链）牵领犬只，束犬绳（链）长度不得超过1.5米；
（三）主动避让他人，尤其是老年人、残疾人、孕妇和儿童；（四）携带犬只乘坐电梯或者上下楼梯避开高峰时间，并采
取怀抱、装入犬笼、配戴嘴套和收紧犬绳（链）等措施；
（五）及时清除犬只排泄的粪便；
（六）不得驱使或者放任犬只在公共水域洗澡、游泳；
（七）不得携带犬只乘坐公共交通工具。
分项义务 · 「重点管理区携带犬只出户的，应当遵守下列规定：」
-/
def check_aa6199ec458d_24 := review .obligation 7
theorem rule_aa6199ec458d_24 (xs : List Item) :
    check_aa6199ec458d_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_aa6199ec458d_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_aa6199ec458d_24 (List.replicate 7 .yes) = .clear := by decide
example : check_aa6199ec458d_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_aa6199ec458d_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理工作。
本条例所称养老服务，是指在家庭成员承担赡养、扶助和保护义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理工作。」
-/
def domain_9f28d338bd12_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "养老服务及其监督管理工作", false⟩
def check_9f28d338bd12_2 := route domain_9f28d338bd12_2
theorem rule_9f28d338bd12_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f28d338bd12_2 p c fact other = .included ↔ territory domain_9f28d338bd12_2 p c ∧
    fact domain_9f28d338bd12_2.subject = .yes ∧ (domain_9f28d338bd12_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f28d338bd12_2 p c fact other
example : check_9f28d338bd12_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_9f28d338bd12_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f28d338bd12_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文
第二十一条　农村牧区生活垃圾的运输应当遵守下列规定：
（一）定期清运；
（二）对已经分类的生活垃圾分装运输；
（三）采取密闭等措施防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，保持生活垃圾中转站、生活垃圾收集转运房（点）和周边环境干净整洁；
（五）法律、法规的其他规定。
分项义务 · 「农村牧区生活垃圾的运输应当遵守下列规定：」
-/
def check_1a31f5ffe9b1_21 := review .obligation 5
theorem rule_1a31f5ffe9b1_21 (xs : List Item) :
    check_1a31f5ffe9b1_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1a31f5ffe9b1_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1a31f5ffe9b1_21 (List.replicate 5 .yes) = .clear := by decide
example : check_1a31f5ffe9b1_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_1a31f5ffe9b1_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文
第二条　本市行政区域内危险化学品生产、储存、使用、经营、运输和废弃处置的安全管理，适用本条例。
本条例所称危险化学品，是指具有毒害、腐蚀、爆炸、燃烧、助燃等性质，对人体、设施、环境具有危害的剧毒化学品和其他化学品。
危险化学品的种类，按照国家有关部门公布的目录执行。
地域和事项 · 「本市行政区域内危险化学品生产、储存、使用、经营、运输和废弃处置的安全管理，适用本条例。」
-/
def domain_7a0f5ab5fc11_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "危险化学品生产、储存、使用、经营、运输和废弃处置的安全管理", false⟩
def check_7a0f5ab5fc11_2 := route domain_7a0f5ab5fc11_2
theorem rule_7a0f5ab5fc11_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7a0f5ab5fc11_2 p c fact other = .included ↔ territory domain_7a0f5ab5fc11_2 p c ∧
    fact domain_7a0f5ab5fc11_2.subject = .yes ∧ (domain_7a0f5ab5fc11_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7a0f5ab5fc11_2 p c fact other
example : check_7a0f5ab5fc11_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_7a0f5ab5fc11_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7a0f5ab5fc11_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_b092dfed780c_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "大气污染防治及其监督管理活动", false⟩
def check_b092dfed780c_2 := route domain_b092dfed780c_2
theorem rule_b092dfed780c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b092dfed780c_2 p c fact other = .included ↔ territory domain_b092dfed780c_2 p c ∧
    fact domain_b092dfed780c_2.subject = .yes ∧ (domain_b092dfed780c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b092dfed780c_2 p c fact other
example : check_b092dfed780c_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_b092dfed780c_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b092dfed780c_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文
第二条　本条例适用于本市行政区域内天然气开发过程中的生态环境保护及其监督管理活动。
本条例所称天然气开发，包括天然气勘探、开采、储存、净化、运输、废弃物的处理处置和综合利用以及生态修复。
地域和事项 · 「本条例适用于本市行政区域内天然气开发过程中的生态环境保护及其监督管理活动。」
-/
def domain_f22cbfba19cb_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "天然气开发过程中的生态环境保护及其监督管理活动", false⟩
def check_f22cbfba19cb_2 := route domain_f22cbfba19cb_2
theorem rule_f22cbfba19cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f22cbfba19cb_2 p c fact other = .included ↔ territory domain_f22cbfba19cb_2 p c ∧
    fact domain_f22cbfba19cb_2.subject = .yes ∧ (domain_f22cbfba19cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f22cbfba19cb_2 p c fact other
example : check_f22cbfba19cb_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_f22cbfba19cb_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f22cbfba19cb_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文
第九条　消防救援机构应当依法行使居民住宅区消防安全综合监管职能，履行下列职责：
（一）定期分析本行政区域居民住宅区消防安全形势，向本级人民政府或者有关部门提出改进消防安全工作的建议和意见；
（二）开展消防监督检查；
（三）查处消防安全违法行为，监督火灾隐患整改，及时报告、通报重大火灾隐患；
（四）负责居民住宅区火灾扑救、火灾事故调查工作；
（五）指导苏木乡镇人民政府、街道办事处、公安派出所和负有消防安全监督管理职责的部门开展消防安全检查；
（六）加强消防法律、法规以及消防安全知识的宣传，督促、指导、协助有关单位做好消防安全宣传教育和消防演练工作；
（七）受理消防违法行为的举报、投诉；
（八）法律、法规规定的其他消防安全职责。
分项义务 · 「消防救援机构应当依法行使居民住宅区消防安全综合监管职能，履行下列职责：」
-/
def check_15495d608bd7_9 := review .obligation 8
theorem rule_15495d608bd7_9 (xs : List Item) :
    check_15495d608bd7_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_15495d608bd7_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_15495d608bd7_9 (List.replicate 8 .yes) = .clear := by decide
example : check_15495d608bd7_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_15495d608bd7_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文
第二条　本市行政区域内平安建设及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内平安建设及其监督管理活动，适用本条例。」
-/
def domain_3d709e33ad1e_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "平安建设及其监督管理活动", false⟩
def check_3d709e33ad1e_2 := route domain_3d709e33ad1e_2
theorem rule_3d709e33ad1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d709e33ad1e_2 p c fact other = .included ↔ territory domain_3d709e33ad1e_2 p c ∧
    fact domain_3d709e33ad1e_2.subject = .yes ∧ (domain_3d709e33ad1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d709e33ad1e_2 p c fact other
example : check_3d709e33ad1e_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_3d709e33ad1e_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d709e33ad1e_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文
第五条　市、旗区平安建设组织协调机构负责统筹推进本行政区域内的平安建设工作，履行下列职责：
（一）组织宣传和实施平安建设相关法律、法规和政策；
（二）制定并组织实施平安建设规划、年度工作计划，研究解决平安建设重大问题；
（三）协调和指导有关部门、单位开展平安建设工作，督促落实平安建设责任；
（四）组织开展平安建设督导检查、考核评估和表彰奖励工作；
（五）其他平安建设工作职责。
平安建设组织协调机构应当根据工作需要，确定相关单位作为平安建设成员单位。
分项义务 · 「市、旗区平安建设组织协调机构负责统筹推进本行政区域内的平安建设工作，履行下列职责：」
-/
def check_3d709e33ad1e_5 := review .obligation 5
theorem rule_3d709e33ad1e_5 (xs : List Item) :
    check_3d709e33ad1e_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3d709e33ad1e_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3d709e33ad1e_5 (List.replicate 5 .yes) = .clear := by decide
example : check_3d709e33ad1e_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_3d709e33ad1e_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文
第二条　本市行政区域内从事库布其沙漠毛乌素沙地治理和开发利用活动，适用本条例。
地域和事项 · 「本市行政区域内从事库布其沙漠毛乌素沙地治理和开发利用活动，适用本条例。」
-/
def domain_d1405020d9d6_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "从事库布其沙漠毛乌素沙地治理和开发利用活动", false⟩
def check_d1405020d9d6_2 := route domain_d1405020d9d6_2
theorem rule_d1405020d9d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1405020d9d6_2 p c fact other = .included ↔ territory domain_d1405020d9d6_2 p c ∧
    fact domain_d1405020d9d6_2.subject = .yes ∧ (domain_d1405020d9d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1405020d9d6_2 p c fact other
example : check_d1405020d9d6_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_d1405020d9d6_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1405020d9d6_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文
第四十条　政务服务管理部门应当履行下列职责：
（一）研究制定政务服务工作和政务服务大厅运行管理制度并组织实施；
（二）建立政务服务现场监督、线上监督、“好差评”制度、第三方评估等多元化监督评价体系；
（三）畅通投诉举报渠道，受理有关政务服务的投诉和举报，并将处理结果及时回复投诉和举报人；
（四）承担派驻政务服务大厅工作人员的日常管理、评先评优、绩效考评、年度考核等工作；
（五）组织开展全市政务服务系统工作人员业务培训；
（六）完成本级人民政府交办的其他政务服务管理工作。
分项义务 · 「政务服务管理部门应当履行下列职责：」
-/
def check_6e673c210492_40 := review .obligation 6
theorem rule_6e673c210492_40 (xs : List Item) :
    check_6e673c210492_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6e673c210492_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6e673c210492_40 (List.replicate 6 .yes) = .clear := by decide
example : check_6e673c210492_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_6e673c210492_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文
第四十一条　政务服务部门应当履行下列职责：
（一）受理办理本部门政务服务事项；
（二）建立健全内部监督管理制度，加强对进驻事项和派驻人员管理；
（三）遵守政务服务管理部门各项管理规定，配合政务服务管理部门处理相关投诉举报；
（四）组织本部门派驻政务服务大厅工作人员开展业务培训；
（五）完成其他政务服务工作。
分项义务 · 「政务服务部门应当履行下列职责：」
-/
def check_6e673c210492_41 := review .obligation 5
theorem rule_6e673c210492_41 (xs : List Item) :
    check_6e673c210492_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6e673c210492_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6e673c210492_41 (List.replicate 5 .yes) = .clear := by decide
example : check_6e673c210492_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_6e673c210492_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动新时代社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_23258f84f155_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "的文明行为促进工作", false⟩
def check_23258f84f155_2 := route domain_23258f84f155_2
theorem rule_23258f84f155_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23258f84f155_2 p c fact other = .included ↔ territory domain_23258f84f155_2 p c ∧
    fact domain_23258f84f155_2.subject = .yes ∧ (domain_23258f84f155_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23258f84f155_2 p c fact other
example : check_23258f84f155_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_23258f84f155_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23258f84f155_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文
第二条　本条例适用于本市行政区域内民营经济发展促进工作。
地域和事项 · 「本条例适用于本市行政区域内民营经济发展促进工作。」
-/
def domain_031a5ec38e46_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "民营经济发展促进工作", false⟩
def check_031a5ec38e46_2 := route domain_031a5ec38e46_2
theorem rule_031a5ec38e46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_031a5ec38e46_2 p c fact other = .included ↔ territory domain_031a5ec38e46_2 p c ∧
    fact domain_031a5ec38e46_2.subject = .yes ∧ (domain_031a5ec38e46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_031a5ec38e46_2 p c fact other
example : check_031a5ec38e46_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_031a5ec38e46_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_031a5ec38e46_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文
第二条　在本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。
本条例所称水资源包括地表水和地下水，以及疏干水、再生水、灌区排水、雨洪水、苦咸水等非常规水。
地域和事项 · 「在本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。」
-/
def domain_50b22565abb8_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "开发、利用、节约、保护和管理水资源", false⟩
def check_50b22565abb8_2 := route domain_50b22565abb8_2
theorem rule_50b22565abb8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50b22565abb8_2 p c fact other = .included ↔ territory domain_50b22565abb8_2 p c ∧
    fact domain_50b22565abb8_2.subject = .yes ∧ (domain_50b22565abb8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_50b22565abb8_2 p c fact other
example : check_50b22565abb8_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_50b22565abb8_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50b22565abb8_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文
第二条　本市行政区域内海绵城市的规划建设、运营维护和监督管理等活动，适用本条例。
本条例所称海绵城市，是指在城市建设和管理过程中，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市的规划建设、运营维护和监督管理等活动，适用本条例。」
-/
def domain_3c3d3079b2da_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "海绵城市的规划建设、运营维护和监督管理等活动", false⟩
def check_3c3d3079b2da_2 := route domain_3c3d3079b2da_2
theorem rule_3c3d3079b2da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c3d3079b2da_2 p c fact other = .included ↔ territory domain_3c3d3079b2da_2 p c ∧
    fact domain_3c3d3079b2da_2.subject = .yes ∧ (domain_3c3d3079b2da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c3d3079b2da_2 p c fact other
example : check_3c3d3079b2da_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_3c3d3079b2da_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c3d3079b2da_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文
第十八条　海绵城市设施运营维护责任人应当履行下列职责：
（一）建立健全管理制度，保障海绵城市设施正常运行；
（二）对海绵城市设施进行登记，开展定期巡查、维修和养护；
（三）对隐蔽建设和存在安全风险的海绵城市设施设置警示标识，制定应急处理措施；
（四）其他应当履行的职责。
分项义务 · 「海绵城市设施运营维护责任人应当履行下列职责：」
-/
def check_3c3d3079b2da_18 := review .obligation 4
theorem rule_3c3d3079b2da_18 (xs : List Item) :
    check_3c3d3079b2da_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3c3d3079b2da_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3c3d3079b2da_18 (List.replicate 4 .yes) = .clear := by decide
example : check_3c3d3079b2da_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_3c3d3079b2da_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文
第二条　本条例适用于本市行政区域内的生态环境保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的生态环境保护及其监督管理活动。」
-/
def domain_acf0f3999ed2_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "的生态环境保护及其监督管理活动", false⟩
def check_acf0f3999ed2_2 := route domain_acf0f3999ed2_2
theorem rule_acf0f3999ed2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_acf0f3999ed2_2 p c fact other = .included ↔ territory domain_acf0f3999ed2_2 p c ∧
    fact domain_acf0f3999ed2_2.subject = .yes ∧ (domain_acf0f3999ed2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_acf0f3999ed2_2 p c fact other
example : check_acf0f3999ed2_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_acf0f3999ed2_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_acf0f3999ed2_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第二条　在本市行政区域内从事电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置和监督管理等活动，适用本条例。
本条例所称电梯，包括载人（货）电梯、自动扶梯和自动人行道等，具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「在本市行政区域内从事电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置和监督管理等活动，适用本条例。」
-/
def domain_7071c553e9c2_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "从事电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置和监督管理等活动", false⟩
def check_7071c553e9c2_2 := route domain_7071c553e9c2_2
theorem rule_7071c553e9c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7071c553e9c2_2 p c fact other = .included ↔ territory domain_7071c553e9c2_2 p c ∧
    fact domain_7071c553e9c2_2.subject = .yes ∧ (domain_7071c553e9c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7071c553e9c2_2 p c fact other
example : check_7071c553e9c2_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_7071c553e9c2_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7071c553e9c2_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第二十二条　电梯维护保养单位发现电梯使用管理单位有下列情形之一的，应当及时向所在地旗区人民政府市场监督管理部门报告：
（一）使用未办理使用登记的电梯；
（二）使用未经定期检验或者检验不合格的电梯；
（三）使用存在严重事故隐患、报停、报废的电梯；
（四）违法进行电梯维护保养、修理、改造；
（五）其他危及电梯安全使用的情形。
接到报告的市场监督管理部门应当按照有关规定及时予以处理。
列举情形之一 · 「电梯维护保养单位发现电梯使用管理单位有下列情形之一的，应当及时向所在地旗区人民政府市场监督管理部门报告：」
-/
def check_7071c553e9c2_22 := review .alternative 5
theorem rule_7071c553e9c2_22 (xs : List Item) :
    check_7071c553e9c2_22 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7071c553e9c2_22 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7071c553e9c2_22 (List.replicate 5 .no) = .clear := by decide
example : check_7071c553e9c2_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_7071c553e9c2_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文
第二条　在本市行政区域内从事阿尔巴斯绒山羊遗传资源保护、利用和监督管理等活动，适用本条例。
本条例所称的阿尔巴斯绒山羊，是指《国家级畜禽遗传资源保护名录》中的内蒙古绒山羊（阿尔巴斯型），原产于鄂尔多斯市桌子山和千里山一带，经过长期自然选择和人工选育形成，遗传性能稳定，对荒漠、半荒漠草原有较强适应能力的绒肉兼用型山羊品种。阿尔巴斯绒山羊具有体格大、体质结实，羊绒纤维柔软细长、光泽好、强度伸度大、净绒率高，肉质细嫩味美等特点。
阿尔巴斯绒山羊遗传资源保护范围包括活体、组织、胚胎、精液、卵子、体细胞、基因物质等遗传材料。
地域和事项 · 「在本市行政区域内从事阿尔巴斯绒山羊遗传资源保护、利用和监督管理等活动，适用本条例。」
-/
def domain_64b1d751ff19_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "从事阿尔巴斯绒山羊遗传资源保护、利用和监督管理等活动", false⟩
def check_64b1d751ff19_2 := route domain_64b1d751ff19_2
theorem rule_64b1d751ff19_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64b1d751ff19_2 p c fact other = .included ↔ territory domain_64b1d751ff19_2 p c ∧
    fact domain_64b1d751ff19_2.subject = .yes ∧ (domain_64b1d751ff19_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64b1d751ff19_2 p c fact other
example : check_64b1d751ff19_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_64b1d751ff19_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64b1d751ff19_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文
第二条　本条例适用于本市行政区域内集中式饮用水水源的确定、保护和监督管理。
本条例所称集中式饮用水水源是指通过公共供水系统，向城乡居民提供生活饮用水的地表水源和地下水源。
地域和事项 · 「本条例适用于本市行政区域内集中式饮用水水源的确定、保护和监督管理。」
-/
def domain_97982fe04933_2 : Domain := ⟨"内蒙古自治区", "鄂尔多斯市", "集中式饮用水水源的确定、保护和监督管理", false⟩
def check_97982fe04933_2 := route domain_97982fe04933_2
theorem rule_97982fe04933_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97982fe04933_2 p c fact other = .included ↔ territory domain_97982fe04933_2 p c ∧
    fact domain_97982fe04933_2.subject = .yes ∧ (domain_97982fe04933_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97982fe04933_2 p c fact other
example : check_97982fe04933_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .yes) .no = .included := by decide
example : check_97982fe04933_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97982fe04933_2 "内蒙古自治区" "鄂尔多斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文
第十九条　在集中式饮用水水源二级保护区内，禁止下列行为：
（一）集中式饮用水水源准保护区内禁止的行为；
（二）新建、改建、扩建排放污染物的建设项目；
（三）设置排污口；
（四）从事挖沙、取土、采石和其他可能造成水土流失的活动；
（五）与饮用水供水无关的勘查、开采矿产资源活动；
（六）法律、法规规定的其他可能污染集中式饮用水水源的行为。
在集中式饮用水水源二级保护区内，已经建成的排放污染物的建设项目，由市、旗区人民政府依法责令拆除或者关闭。拆除或者关闭的项目和设施的所有者或者经营者的合法权益受到损害的，应当依法予以补偿。
分项禁止 · 「在集中式饮用水水源二级保护区内，禁止下列行为：」
-/
def check_97982fe04933_19 := review .prohibition 6
theorem rule_97982fe04933_19 (xs : List Item) :
    check_97982fe04933_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_97982fe04933_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_97982fe04933_19 (List.replicate 6 .no) = .clear := by decide
example : check_97982fe04933_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_97982fe04933_19 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文
第二十条　在集中式饮用水水源一级保护区内，禁止下列行为：
（一）集中式饮用水水源二级保护区内禁止的行为；
（二）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（三）网箱养殖、旅游、游泳、垂钓、露营、野炊或者其他可能污染饮用水水体的行为；
（四）新建公路、铁路、桥梁、输油输气管线等；
（五）法律、法规规定的其他可能污染集中式饮用水水源的行为。
在集中式饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由市、旗区人民政府依法责令拆除或者关闭。拆除或者关闭的项目和设施的所有者或者经营者的合法权益受到损害的，应当依法予以补偿。
分项禁止 · 「在集中式饮用水水源一级保护区内，禁止下列行为：」
-/
def check_97982fe04933_20 := review .prohibition 5
theorem rule_97982fe04933_20 (xs : List Item) :
    check_97982fe04933_20 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_97982fe04933_20 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_97982fe04933_20 (List.replicate 5 .no) = .clear := by decide
example : check_97982fe04933_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_97982fe04933_20 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文
第二十八条　市人民政府生态环境主管部门应当履行下列职责：
（一）制定集中式饮用水水源保护规划；
（二）定期监测集中式饮用水水源水质状况，并将水源水质安全状况信息向社会公开；
（三）加强建设项目对集中式饮用水水源生态环境影响评价工作；
（四）开展集中式饮用水水源保护区内污染源监督检查，及时调查处理影响和可能影响饮用水水源水质的污染物排放行为；
（五）定期评估集中式饮用水水源生态环境状况，并将评估结果报告本级人民政府；
（六）监督指导饮用水供水单位开展集中式饮用水水源保护规范化建设工作；
（七）法律、法规规定的其他监督管理职责。
分项义务 · 「市人民政府生态环境主管部门应当履行下列职责：」
-/
def check_97982fe04933_28 := review .obligation 7
theorem rule_97982fe04933_28 (xs : List Item) :
    check_97982fe04933_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_97982fe04933_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_97982fe04933_28 (List.replicate 7 .yes) = .clear := by decide
example : check_97982fe04933_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_97982fe04933_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文
第二十九条　市、旗区人民政府水行政主管部门应当履行下列职责：
（一）制定并实施供水水源规划；
（二）组织开展集中式饮用水水源安全保障达标建设评估工作；
（三）落实取水许可制度；
（四）制定农村牧区饮水工程规划并组织实施；
（五）指导、监管农村牧区饮水工程建设和运行管理工作；
（六）法律、法规规定的其他监督管理职责。
分项义务 · 「市、旗区人民政府水行政主管部门应当履行下列职责：」
-/
def check_97982fe04933_29 := review .obligation 6
theorem rule_97982fe04933_29 (xs : List Item) :
    check_97982fe04933_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_97982fe04933_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_97982fe04933_29 (List.replicate 6 .yes) = .clear := by decide
example : check_97982fe04933_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_97982fe04933_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文
第三十条　市、旗区人民政府其他有关部门在集中式饮用水水源监督管理中，应当履行下列职责：
（一）住房城乡建设主管部门监督指导城市供水单位在供水水质、水压检测等方面的工作，并向社会公开出厂水水质安全状况信息；
（二）自然资源主管部门将集中式饮用水水源保护和相关建设项目纳入国土空间规划和矿产资源规划，依法查处集中式饮用水水源保护区内违法用地和矿产资源勘查、开采行为；
（三）农牧主管部门负责集中式饮用水水源保护区内种养殖业监督管理，指导农药、化肥使用、畜禽粪污等种养殖业废弃物的综合利用；
（四）应急管理主管部门协调指导集中式饮用水水源各类突发事件的应急救援工作；
（五）卫生健康主管部门负责饮用水卫生安全监测工作，并向社会公开水龙头卫生安全状况信息；
（六）交通运输主管部门建设并维护穿越集中式饮用水水源保护区新建、改建、扩建道路和桥梁的防护以及应急设施；
（七）公安机关加强对穿越集中式饮用水水源保护区危险化学品运输车辆的道路交通安全管理，依法查处故意损毁、盗窃集中式饮用水水源相关设施设备的行为。
上述主管部门应当履行法律、法规规定的集中式饮用水水源其他监督管理职责。
分项义务 · 「市、旗区人民政府其他有关部门在集中式饮用水水源监督管理中，应当履行下列职责：」
-/
def check_97982fe04933_30 := review .obligation 7
theorem rule_97982fe04933_30 (xs : List Item) :
    check_97982fe04933_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_97982fe04933_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_97982fe04933_30 (List.replicate 7 .yes) = .clear := by decide
example : check_97982fe04933_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_97982fe04933_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文
第十七条　黄河河道管理范围内禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）建设妨碍行洪的建筑物、构筑物或者其他设施；
（三）弃置、倾倒、堆放矿渣、石渣、煤灰、泥土、垃圾等废弃物、固体废物；
（四）种植阻碍行洪的高秆作物、芦苇、杞柳、荻柴和林木（堤防防护林除外）；
（五）排放未经处理或者经处理未达到规定标准的污水；
（六）堆放、倾倒、掩埋、弃置、排放污染水体的物体，清洗装贮过油类或者有毒、有污染物的车辆、容器；
（七）弃置病死动物；
（八）法律、法规规定的其他禁止行为。
分项禁止 · 「黄河河道管理范围内禁止下列行为：」
-/
def check_149fc2916d13_17 := review .prohibition 8
theorem rule_149fc2916d13_17 (xs : List Item) :
    check_149fc2916d13_17 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_149fc2916d13_17 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_149fc2916d13_17 (List.replicate 8 .no) = .clear := by decide
example : check_149fc2916d13_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_149fc2916d13_17 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文
第二十五条　从事河道采砂活动，应当遵守下列规定：
（一）按河道采砂许可证规定的开采地点、期限、范围、深度、作业方式采砂；
（二）设立河道采砂公示牌；
（三）及时转运、清除砂石料和弃料堆体，回填采砂坑道；
（四）不得损坏水利工程、堤顶路面、水文观测设施、照明设施、通信电缆、宣传牌、界桩、里程桩和河道生物防护等工程设施；
（五）不得在禁采区、禁采期进行河道采砂活动；
（六）汛期应当服从防汛指挥机构的调度；
（七）法律、法规规定的其他行为。
分项义务 · 「从事河道采砂活动，应当遵守下列规定：」
-/
def check_149fc2916d13_25 := review .obligation 7
theorem rule_149fc2916d13_25 (xs : List Item) :
    check_149fc2916d13_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_149fc2916d13_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_149fc2916d13_25 (List.replicate 7 .yes) = .clear := by decide
example : check_149fc2916d13_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_149fc2916d13_25 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
