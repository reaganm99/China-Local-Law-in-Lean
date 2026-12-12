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

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文
第二条　本市行政区域内促进乡村旅游及其相关活动，适用本条例。
本条例所称乡村旅游，是指依托乡村地域空间，利用自然和人文资源开展游览、度假、休闲、研学、康养等形式的旅游活动。
地域和事项 · 「本市行政区域内促进乡村旅游及其相关活动，适用本条例。」
-/
def domain_3e788260db51_2 : Domain := ⟨"浙江省", "湖州市", "促进乡村旅游及其相关活动", false⟩
def check_3e788260db51_2 := route domain_3e788260db51_2
theorem rule_3e788260db51_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3e788260db51_2 p c fact other = .included ↔ territory domain_3e788260db51_2 p c ∧
    fact domain_3e788260db51_2.subject = .yes ∧ (domain_3e788260db51_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3e788260db51_2 p c fact other
example : check_3e788260db51_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_3e788260db51_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3e788260db51_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文
第二条　本市行政区域内农贸市场的规划、建设、经营、发展和监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场的规划、建设、经营、发展和监督管理等活动，适用本条例。」
-/
def domain_c6dcdc1f69a7_2 : Domain := ⟨"浙江省", "湖州市", "农贸市场的规划、建设、经营、发展和监督管理等活动", false⟩
def check_c6dcdc1f69a7_2 := route domain_c6dcdc1f69a7_2
theorem rule_c6dcdc1f69a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6dcdc1f69a7_2 p c fact other = .included ↔ territory domain_c6dcdc1f69a7_2 p c ∧
    fact domain_c6dcdc1f69a7_2.subject = .yes ∧ (domain_c6dcdc1f69a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6dcdc1f69a7_2 p c fact other
example : check_c6dcdc1f69a7_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_c6dcdc1f69a7_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6dcdc1f69a7_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文
第二条　本市行政区域内城乡社区体育健身设施的规划、建设、使用和管理，适用本规定。
本规定所称城乡社区体育健身设施，是指由各级人民政府或者社会力量在城乡社区举办的，向公众开放的行政村（社区）级公共体育健身设施，以及居民住宅区配套建设的体育健身设施，包括健身广场、多功能运动场、体育活动室、健身路径等。
地域和事项 · 「本市行政区域内城乡社区体育健身设施的规划、建设、使用和管理，适用本规定。」
-/
def domain_62ccfc1bdc97_2 : Domain := ⟨"浙江省", "湖州市", "城乡社区体育健身设施的规划、建设、使用和管理", false⟩
def check_62ccfc1bdc97_2 := route domain_62ccfc1bdc97_2
theorem rule_62ccfc1bdc97_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_62ccfc1bdc97_2 p c fact other = .included ↔ territory domain_62ccfc1bdc97_2 p c ∧
    fact domain_62ccfc1bdc97_2.subject = .yes ∧ (domain_62ccfc1bdc97_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_62ccfc1bdc97_2 p c fact other
example : check_62ccfc1bdc97_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_62ccfc1bdc97_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_62ccfc1bdc97_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文
第二条　本规定适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本规定适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_7dcdbfa21c99_2 : Domain := ⟨"浙江省", "湖州市", "大气污染防治及其监督管理活动", false⟩
def check_7dcdbfa21c99_2 := route domain_7dcdbfa21c99_2
theorem rule_7dcdbfa21c99_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7dcdbfa21c99_2 p c fact other = .included ↔ territory domain_7dcdbfa21c99_2 p c ∧
    fact domain_7dcdbfa21c99_2.subject = .yes ∧ (domain_7dcdbfa21c99_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7dcdbfa21c99_2 p c fact other
example : check_7dcdbfa21c99_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_7dcdbfa21c99_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7dcdbfa21c99_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文
第二条　本市行政区域内太湖溇港遗产的保护、传承和利用等活动，适用本条例。
本条例所称太湖溇港遗产，是指列入《世界灌溉工程遗产名录》的太湖溇港遗产要素，包括：
（一）太湖堤防工程；
（二）溇港横塘体系，包括溇港、横塘、湖漾及其控制工程；
（三）溇港圩田体系，包括圩田、灌溉与排水渠系及其控制工程；
（四）其他相关遗产，包括见证溇港历史的古村落、古牌坊、古树、古堤、古河埠、古桥、寺庙、碑刻、民俗活动、民间文学、历史典籍、传统音乐等。
涉及文物、非物质文化遗产的，应当执行国家和省文物、非物质文化遗产等相关法律法规的规定。
地域和事项 · 「本市行政区域内太湖溇港遗产的保护、传承和利用等活动，适用本条例。」
-/
def domain_4757eb847b6e_2 : Domain := ⟨"浙江省", "湖州市", "太湖溇港遗产的保护、传承和利用等活动", false⟩
def check_4757eb847b6e_2 := route domain_4757eb847b6e_2
theorem rule_4757eb847b6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4757eb847b6e_2 p c fact other = .included ↔ territory domain_4757eb847b6e_2 p c ∧
    fact domain_4757eb847b6e_2.subject = .yes ∧ (domain_4757eb847b6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4757eb847b6e_2 p c fact other
example : check_4757eb847b6e_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_4757eb847b6e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4757eb847b6e_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第二条　本市行政区域内客运出租汽车经营及其监督管理活动，适用本条例。
本条例所称的客运出租汽车包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本市行政区域内客运出租汽车经营及其监督管理活动，适用本条例。」
-/
def domain_7a0e1e066337_2 : Domain := ⟨"浙江省", "湖州市", "客运出租汽车经营及其监督管理活动", false⟩
def check_7a0e1e066337_2 := route domain_7a0e1e066337_2
theorem rule_7a0e1e066337_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7a0e1e066337_2 p c fact other = .included ↔ territory domain_7a0e1e066337_2 p c ∧
    fact domain_7a0e1e066337_2.subject = .yes ∧ (domain_7a0e1e066337_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7a0e1e066337_2 p c fact other
example : check_7a0e1e066337_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_7a0e1e066337_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7a0e1e066337_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第十五条　有下列情形之一的，交通运输主管部门应当注销车辆营运证：
（一）巡游车营运权被依法收回的；
（二）营运证有效期届满或者被依法吊销的；
（三）车辆已达到客运出租汽车报废标准的；
（四）车辆退出客运出租汽车经营的；
（五）车辆所有权发生转移的；
（六）法律、法规规定的其他情形。
车辆营运证被注销后车辆继续使用的，车辆所有人应当按照有关规定向公安机关交通管理部门申请车辆使用性质变更登记。
列举情形之一 · 「有下列情形之一的，交通运输主管部门应当注销车辆营运证：」
-/
def check_7a0e1e066337_15 := review .alternative 6
theorem rule_7a0e1e066337_15 (xs : List Item) :
    check_7a0e1e066337_15 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_7a0e1e066337_15 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_7a0e1e066337_15 (List.replicate 6 .no) = .clear := by decide
example : check_7a0e1e066337_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_7a0e1e066337_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第十九条　客运出租汽车经营者应当遵守下列规定：
（一）加强车辆维护和技术管理，保证车辆性能良好；
（二）保持卫星定位终端设备、智能视频监控报警装置、计价器等营运设备完好并正常运行，按照规定实时、完整、准确地将营运数据传输至交通运输主管部门监管平台；
（三）实行明码标价；
（四）落实对驾驶员有关法律法规、社会责任和职业道德、服务规范、安全营运、节能减排知识等方面的继续教育；
（五）落实投诉受理制度，在受理后七十二小时内答复；
（六）按照规定落实客运出租汽车和经营场所卫生防疫要求；
（七）发生生产安全事故按照规定向交通运输主管部门报告，不得瞒报、谎报、漏报或者迟报；
（八）法律、法规规定的其他要求。
分项义务 · 「客运出租汽车经营者应当遵守下列规定：」
-/
def check_7a0e1e066337_19 := review .obligation 8
theorem rule_7a0e1e066337_19 (xs : List Item) :
    check_7a0e1e066337_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7a0e1e066337_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7a0e1e066337_19 (List.replicate 8 .yes) = .clear := by decide
example : check_7a0e1e066337_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_7a0e1e066337_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第二十条　网约车平台经营者除遵守本条例第十九条规定外，还应当遵守下列规定：
（一）向社会公布计价规则、收入分配规则，并于实施之日的七日前报交通运输主管部门；
（二）向乘客如实提供驾驶员基本信息、车辆号牌及服务评价结果；
（三）按照公布的计价规则结算运费，据实提供发票；
（四）落实营运、网络等安全防范措施，加强数据安全保护和管理，配合有关部门依法调取、查阅相关数据信息；
（五）不得接入未经交通运输主管部门许可的车辆、驾驶员；
（六）不得为排挤竞争对手或者独占市场，以低于成本的价格营运扰乱市场秩序；
（七）法律、法规规定的其他要求。
分项义务 · 「网约车平台经营者除遵守本条例第十九条规定外，还应当遵守下列规定：」
-/
def check_7a0e1e066337_20 := review .obligation 7
theorem rule_7a0e1e066337_20 (xs : List Item) :
    check_7a0e1e066337_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7a0e1e066337_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7a0e1e066337_20 (List.replicate 7 .yes) = .clear := by decide
example : check_7a0e1e066337_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_7a0e1e066337_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第二十一条　为网约车平台经营者与乘客提供信息中介、交易撮合服务的第三方网络聚合平台应当遵守下列规定：
（一）对接入的网约车平台经营者进行核验登记，不得接入未经交通运输主管部门许可的网约车平台经营者；
（二）在移动互联网应用程序以及相关网页显著位置，公开接入的网约车平台经营者的名称、经营许可、投诉举报方式、计价规则以及聚合平台的用户协议、服务规则、投诉举报方式、纠纷处理程序等信息；
（三）建立健全咨询服务和投诉处理的首问负责制度，及时处理乘客和驾驶员的咨询、投诉；
（四）维护公平竞争市场秩序，不得干预接入的网约车平台经营者的价格行为，不得直接参与车辆调度及驾驶员管理；
（五）落实网络安全防范措施，加强数据安全保护和管理，防止驾驶员和乘客等个人信息泄露、损毁、丢失；
（六）法律、法规规定的其他要求。
聚合平台实际从事网约车经营的，还应当取得网约车经营许可证。
分项义务 · 「为网约车平台经营者与乘客提供信息中介、交易撮合服务的第三方网络聚合平台应当遵守下列规定：」
-/
def check_7a0e1e066337_21 := review .obligation 6
theorem rule_7a0e1e066337_21 (xs : List Item) :
    check_7a0e1e066337_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7a0e1e066337_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7a0e1e066337_21 (List.replicate 6 .yes) = .clear := by decide
example : check_7a0e1e066337_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_7a0e1e066337_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第二十二条　客运出租汽车驾驶员应当遵守下列规定：
（一）持经注册的从业资格证上岗，并在车辆醒目位置放置服务监督标志；
（二）在核定的营运区域内营运，不得异地驻点营运，超出营运区域时，起讫点一端应当在营运区域内；
（三）不得途中甩客、故意绕道，未经乘客明示同意不得拼载或者搭载其他乘客；
（四）保持车容车貌整洁，车内卫生状况良好；
（五）在车站、码头、医院、旅游景区等公共场所设置的候客区内按要求候客；
（六）执行依法实施的应急处置措施；
（七）车辆营运设备损毁或者失效时不得从事营运活动；
（八）对遗失在营运车辆上的物品应当及时归还或者上交公安机关、所在经营企业；
（九）巡游车驾驶员不得离开车辆招揽乘客；
（十）巡游车驾驶员按照规定使用计价器和专用待租、暂停营业标志，显示空车时不得拒绝载客，接受乘客电话方式召车后按照承诺提供服务；
（十一）巡游车驾驶员收取运费不得超过计价器明示的金额，但价格主管部门核准可以收取其他费用的除外，并据实提供发票；
（十二）网约车驾驶员不得巡游揽客，不得在巡游车专用通道候客、揽客；
（十三）法律、法规规定的其他要求。
分项义务 · 「客运出租汽车驾驶员应当遵守下列规定：」
-/
def check_7a0e1e066337_22 := review .obligation 13
theorem rule_7a0e1e066337_22 (xs : List Item) :
    check_7a0e1e066337_22 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_7a0e1e066337_22 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_7a0e1e066337_22 (List.replicate 13 .yes) = .clear := by decide
example : check_7a0e1e066337_22 (List.replicate 13 .unknown) = .pending := by decide
example : check_7a0e1e066337_22 (List.replicate 12 .no) = .wrongCount := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第二十三条　乘客应当遵守下列规定：
（一）不得携带易燃、易爆、有毒和其他危害公共安全的物品乘车；
（二）不得向驾驶员提出违反道路交通安全规定的要求，不得在禁止停车的地点招车；
（三）不得损坏、污损车辆或者车辆营运设备，不得乱扔废弃物；
（四）不得携带无约束措施的动物乘车，导盲犬除外；
（五）醉酒者或者精神疾病患者乘车的，应当有陪同（监护）人员；
（六）使用网络预约或者电话方式召车的，按照约定时间和地点等候乘车，因故取消及时告知驾驶员或者相关服务平台；
（七）法律、法规规定的其他要求。
乘客违反前款第一项至第五项规定，经劝阻仍不改正的，驾驶员有权拒绝服务。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_7a0e1e066337_23 := review .obligation 7
theorem rule_7a0e1e066337_23 (xs : List Item) :
    check_7a0e1e066337_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7a0e1e066337_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7a0e1e066337_23 (List.replicate 7 .yes) = .clear := by decide
example : check_7a0e1e066337_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_7a0e1e066337_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文
第二条　本市行政区域内居家养老服务及其监督管理工作，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以村（社区）为依托，以社会保障制度为支撑，由基本公共服务、市场化服务和公益互助服务等共同组成的，为居家老年人提供的养老服务。
居家养老服务包括以下内容：
（一）助餐、助浴、助洁、助行、代办和日间照料、短期托养等生活服务；
（二）体检、诊治、用药、护理、康复、重点疾病预防与干预、安宁疗护等医疗卫生服务；
（三）关怀访视、生活陪伴、情绪疏导、心理咨询等精神慰藉服务；
（四）文化娱乐、体育健身、学习教育、智能技术推广运用等有益于老年人身心健康的服务；
（五）法律咨询、法律援助、公证、调解等法律服务；
（六）识骗防骗宣传、安全指导、紧急救援服务；
（七）其他居家养老服务。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_0f1d40b64078_2 : Domain := ⟨"浙江省", "湖州市", "居家养老服务及其监督管理工作", false⟩
def check_0f1d40b64078_2 := route domain_0f1d40b64078_2
theorem rule_0f1d40b64078_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f1d40b64078_2 p c fact other = .included ↔ territory domain_0f1d40b64078_2 p c ∧
    fact domain_0f1d40b64078_2.subject = .yes ∧ (domain_0f1d40b64078_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f1d40b64078_2 p c fact other
example : check_0f1d40b64078_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_0f1d40b64078_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f1d40b64078_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文
第四条　市、区县人民政府应当履行下列职责：
（一）将居家养老服务工作纳入国民经济和社会发展规划纲要，将农村居家养老服务工作纳入乡村振兴战略规划，构建老年友好型社会；
（二）建立健全与经济社会发展水平、人口老龄化程度和居家养老服务需求相适应的财政保障机制；
（三）完善与居家养老服务相关的社会保障制度；
（四）统筹规划和配置居家养老服务设施；
（五）支持居家养老服务产业发展；
（六）推进居家养老服务数字化、智能化建设；
（七）建立居家养老服务工作协调、监督、考核等制度；
（八）做好其他居家养老服务相关工作。
南太湖新区管理委员会根据授权、委托，在所辖区域内履行区县人民政府职责。
分项义务 · 「市、区县人民政府应当履行下列职责：」
-/
def check_0f1d40b64078_4 := review .obligation 8
theorem rule_0f1d40b64078_4 (xs : List Item) :
    check_0f1d40b64078_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0f1d40b64078_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0f1d40b64078_4 (List.replicate 8 .yes) = .clear := by decide
example : check_0f1d40b64078_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_0f1d40b64078_4 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文
第六条　乡镇人民政府、街道办事处负责辖区内居家养老服务工作，履行下列职责：
（一）汇总分析居家养老服务需求，引导养老服务有效供给；
（二）组织配置、管理居家养老服务设施；
（三）指导村（居）民委员会开展居家养老服务工作；
（四）协助有关部门做好居家养老服务监督管理工作；
（五）做好其他居家养老服务工作。
分项义务 · 「乡镇人民政府、街道办事处负责辖区内居家养老服务工作，履行下列职责：」
-/
def check_0f1d40b64078_6 := review .obligation 5
theorem rule_0f1d40b64078_6 (xs : List Item) :
    check_0f1d40b64078_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0f1d40b64078_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0f1d40b64078_6 (List.replicate 5 .yes) = .clear := by decide
example : check_0f1d40b64078_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_0f1d40b64078_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第二条　本条例适用于本市行政区域内城市、镇建成区，以及市、区县人民政府划定并公布的实行城市化管理的其他区域的市容和环境卫生管理。
地域和事项 · 「本条例适用于本市行政区域内城市、镇建成区，以及市、区县人民政府划定并公布的实行城市化管理的其他区域的市容和环境卫生管理。」
-/
def domain_772446791586_2 : Domain := ⟨"浙江省", "湖州市", "城市、镇建成区，以及市、区县人民政府划定并公布的实行城市化管理的其他区域的市容和环境卫生管理", false⟩
def check_772446791586_2 := route domain_772446791586_2
theorem rule_772446791586_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_772446791586_2 p c fact other = .included ↔ territory domain_772446791586_2 p c ∧
    fact domain_772446791586_2.subject = .yes ∧ (domain_772446791586_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_772446791586_2 p c fact other
example : check_772446791586_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_772446791586_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_772446791586_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_e82a6e792077_2 : Domain := ⟨"浙江省", "湖州市", "的文明行为促进工作", false⟩
def check_e82a6e792077_2 := route domain_e82a6e792077_2
theorem rule_e82a6e792077_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e82a6e792077_2 p c fact other = .included ↔ territory domain_e82a6e792077_2 p c ∧
    fact domain_e82a6e792077_2.subject = .yes ∧ (domain_e82a6e792077_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e82a6e792077_2 p c fact other
example : check_e82a6e792077_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_e82a6e792077_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e82a6e792077_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文
第二条　本条例适用于本市行政区域内智能网联车辆的产业发展以及创新应用、安全管理、服务保障等相关活动。
本条例所称智能网联车辆，包括智能网联汽车和功能型无人车。
本条例所称智能网联车辆创新应用活动，包括道路测试、示范应用、示范运营、商业运营等活动。
地域和事项 · 「本条例适用于本市行政区域内智能网联车辆的产业发展以及创新应用、安全管理、服务保障等相关活动。」
-/
def domain_88b65eb38de8_2 : Domain := ⟨"浙江省", "湖州市", "智能网联车辆的产业发展以及创新应用、安全管理、服务保障等相关活动", false⟩
def check_88b65eb38de8_2 := route domain_88b65eb38de8_2
theorem rule_88b65eb38de8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88b65eb38de8_2 p c fact other = .included ↔ territory domain_88b65eb38de8_2 p c ∧
    fact domain_88b65eb38de8_2.subject = .yes ∧ (domain_88b65eb38de8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_88b65eb38de8_2 p c fact other
example : check_88b65eb38de8_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_88b65eb38de8_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88b65eb38de8_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文
第二条　本条例适用于本市行政区域内湖笔的保护、发展以及相关监督管理活动。
本条例所称湖笔，是指始创并根植于湖州，其制作技艺已列入国家级非物质文化遗产代表性项目名录，具有独特品质，符合国家、省有关标准的毛笔。
地域和事项 · 「本条例适用于本市行政区域内湖笔的保护、发展以及相关监督管理活动。」
-/
def domain_c360b4b296aa_2 : Domain := ⟨"浙江省", "湖州市", "湖笔的保护、发展以及相关监督管理活动", false⟩
def check_c360b4b296aa_2 := route domain_c360b4b296aa_2
theorem rule_c360b4b296aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c360b4b296aa_2 p c fact other = .included ↔ territory domain_c360b4b296aa_2 p c ∧
    fact domain_c360b4b296aa_2.subject = .yes ∧ (domain_c360b4b296aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c360b4b296aa_2 p c fact other
example : check_c360b4b296aa_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_c360b4b296aa_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c360b4b296aa_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第十六条　业主委员会是业主大会的执行机构，由五至十一人单数组成，每届任期三年至五年，履行下列职责：
（一）召集业主大会会议，报告业主委员会履职、财务收支情况和物业管理实施情况；
（二）拟定物业服务人选聘方案；
（三）根据业主大会决定，代表业主与物业服务人签订物业服务合同；
（四）及时了解业主对物业服务的意见、建议，监督和协助物业服务人履行物业服务合同；
（五）督促业主、非业主使用人遵守管理规约，督促业主交纳拖欠的物业费、建筑物及其附属设施的维修资金；
（六）协助居（村）民委员会调解业主、非业主使用人、物业服务人因物业使用、维护和管理产生的纠纷；
（七）根据业主大会决定，组织、监督物业共有部分的经营、使用；
（八）制作和保管会议记录、业主名册、业主委员会选举以及备案材料、共有物业档案、财务相关资料和工作档案；
（九）配合街道办事处、乡镇人民政府、居（村）民委员会做好物业管理区域的社区建设工作；
（十）法律、法规规定和业主大会赋予的其他职责。
业主委员会应当于会议召开三日前，将业主委员会会议的内容和议程在物业管理区域内显著位置公示，听取业主的意见。召开会议时可以邀请物业主管部门、街道办事处或者乡镇人民政府、居（村）民委员会派员列席，也可以邀请业主列席。
分项义务 · 「业主委员会是业主大会的执行机构，由五至十一人单数组成，每届任期三年至五年，履行下列职责：」
-/
def check_4b20664d0edc_16 := review .obligation 10
theorem rule_4b20664d0edc_16 (xs : List Item) :
    check_4b20664d0edc_16 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_4b20664d0edc_16 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_4b20664d0edc_16 (List.replicate 10 .yes) = .clear := by decide
example : check_4b20664d0edc_16 (List.replicate 10 .unknown) = .pending := by decide
example : check_4b20664d0edc_16 (List.replicate 9 .no) = .wrongCount := by decide

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文
第二条　本市行政区域内促进生态文明典范城市建设及其相关活动，适用本条例。
本条例所称生态文明典范城市，是指物质文明和精神文明高质量发展，生产发展、生活富裕、生态良好高标准示范，人与自然和谐共生高水平呈现，具有创新性、包容性、引领性的现代化城市形态。
地域和事项 · 「本市行政区域内促进生态文明典范城市建设及其相关活动，适用本条例。」
-/
def domain_8e345b48dcf6_2 : Domain := ⟨"浙江省", "湖州市", "促进生态文明典范城市建设及其相关活动", false⟩
def check_8e345b48dcf6_2 := route domain_8e345b48dcf6_2
theorem rule_8e345b48dcf6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8e345b48dcf6_2 p c fact other = .included ↔ territory domain_8e345b48dcf6_2 p c ∧
    fact domain_8e345b48dcf6_2.subject = .yes ∧ (domain_8e345b48dcf6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8e345b48dcf6_2 p c fact other
example : check_8e345b48dcf6_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_8e345b48dcf6_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8e345b48dcf6_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文
第二条　本条例适用于本市行政区域内的电梯使用以及与使用安全相关的安装、改造、修理、维护保养、应急救援、监督管理等活动。
本条例所称电梯，包括载人（货）电梯、自动扶梯、自动人行道等。具体范围按照国家规定的特种设备目录执行。
仅供单一家庭使用的电梯改作公共使用的，适用本条例。
地域和事项 · 「本条例适用于本市行政区域内的电梯使用以及与使用安全相关的安装、改造、修理、维护保养、应急救援、监督管理等活动。」
-/
def domain_f53673ae11d6_2 : Domain := ⟨"浙江省", "湖州市", "的电梯使用以及与使用安全相关的安装、改造、修理、维护保养、应急救援、监督管理等活动", false⟩
def check_f53673ae11d6_2 := route domain_f53673ae11d6_2
theorem rule_f53673ae11d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f53673ae11d6_2 p c fact other = .included ↔ territory domain_f53673ae11d6_2 p c ∧
    fact domain_f53673ae11d6_2.subject = .yes ∧ (domain_f53673ae11d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f53673ae11d6_2 p c fact other
example : check_f53673ae11d6_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_f53673ae11d6_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f53673ae11d6_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文
第十四条　乘客应当按照电梯安全注意事项和警示标志正确使用电梯，不得有下列行为：
（一）使用明示处于禁止使用状态下的电梯；
（二）采用非安全手段开启电梯层门、轿厢门；
（三）拆除、破坏电梯零部件和其他附属设施；
（四）超过额定载重量使用电梯；
（五）在电梯内蹦跳、打闹或者在运行的自动扶梯、自动人行道上攀爬、逆行；
（六）非紧急状态下启动紧急制动装置；
（七）其他危及人身安全或者影响电梯安全运行的行为。
监护人应当依法履行对被监护人安全、文明使用电梯的监护义务。
乘客违规使用电梯的，电梯管理责任人有权对其进行劝阻或者批评教育；构成违反治安管理行为的，由公安部门依法给予处罚。
分项禁止 · 「乘客应当按照电梯安全注意事项和警示标志正确使用电梯，不得有下列行为：」
-/
def check_f53673ae11d6_14 := review .prohibition 7
theorem rule_f53673ae11d6_14 (xs : List Item) :
    check_f53673ae11d6_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_f53673ae11d6_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_f53673ae11d6_14 (List.replicate 7 .no) = .clear := by decide
example : check_f53673ae11d6_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_f53673ae11d6_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文
第十六条　电梯有下列情形之一，可能影响电梯使用安全的，电梯管理责任人可以委托特种设备检验、检测机构进行安全评估，并根据评估结论确定电梯继续使用或者对电梯进行修理、改造、更新：
（一）因电梯故障导致人员伤亡的；
（二）受水灾、火灾、地震等灾害影响的；
（三）故障频率高的；
（四）使用年限超过十五年的；
（五）法律、法规规定需要进行安全评估的其他情形。
电梯经安全评估后，电梯管理责任人应当将评估结论在电梯轿厢内、出入口或者其他显著位置公示。
列举情形之一 · 「电梯有下列情形之一，可能影响电梯使用安全的，电梯管理责任人可以委托特种设备检验、检测机构进行安全评估，并根据评估结论确定电梯继续使用或者对电梯进行修理、改造、更新：」
-/
def check_f53673ae11d6_16 := review .alternative 5
theorem rule_f53673ae11d6_16 (xs : List Item) :
    check_f53673ae11d6_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_f53673ae11d6_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_f53673ae11d6_16 (List.replicate 5 .no) = .clear := by decide
example : check_f53673ae11d6_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_f53673ae11d6_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文
第二条　本市行政区域内烟花爆竹的销售、燃放和相关活动，适用本规定。
地域和事项 · 「本市行政区域内烟花爆竹的销售、燃放和相关活动，适用本规定。」
-/
def domain_9a146a120946_2 : Domain := ⟨"浙江省", "湖州市", "烟花爆竹的销售、燃放和相关活动", false⟩
def check_9a146a120946_2 := route domain_9a146a120946_2
theorem rule_9a146a120946_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a146a120946_2 p c fact other = .included ↔ territory domain_9a146a120946_2 p c ∧
    fact domain_9a146a120946_2.subject = .yes ∧ (domain_9a146a120946_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a146a120946_2 p c fact other
example : check_9a146a120946_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_9a146a120946_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a146a120946_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文
第二条　本条例适用于本市行政区域内绿色航运相关活动。
本条例所称绿色航运，是指以新发展理念为引领，以水域生态环境承载力为约束，以航道、港口、船舶、运输组织方式等为重点领域，从生态保护、污染防治、资源节约、节能降碳等方面全面推进绿色发展，持续发挥生态效益和经济社会效益的现代化航运模式。
地域和事项 · 「本条例适用于本市行政区域内绿色航运相关活动。」
-/
def domain_52f1fd04151d_2 : Domain := ⟨"浙江省", "湖州市", "绿色航运相关活动", false⟩
def check_52f1fd04151d_2 := route domain_52f1fd04151d_2
theorem rule_52f1fd04151d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52f1fd04151d_2 p c fact other = .included ↔ territory domain_52f1fd04151d_2 p c ∧
    fact domain_52f1fd04151d_2.subject = .yes ∧ (domain_52f1fd04151d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52f1fd04151d_2 p c fact other
example : check_52f1fd04151d_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_52f1fd04151d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52f1fd04151d_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文
第二十三条　机动车有下列情形之一的，应当免收停车费：
（一）为应对自然灾害、恶劣气象条件等情况，在市、区县人民政府公告的时段、实行政府定价的停车场或者道路停车泊位内停放的；
（二）残疾人本人驾驶符合条件的车辆，在市人民政府公告的时段、实行政府定价的停车场或者道路停车泊位内停放的；
（三）在实行政府定价的停车场、道路停车泊位免费时间内停放的；
（四）法律、法规规定的其他情形。
前款第三项所称免费时间，是指实行政府定价的停车场免费停放时间应当不少于三十分钟，道路停车泊位免费停放时间应当不少于十五分钟，并依据不同区域、时段延长免费停放时间。
鼓励实行市场调节价的停车场参照前款要求执行。
列举情形之一 · 「机动车有下列情形之一的，应当免收停车费：」
-/
def check_613df14624c2_23 := review .alternative 4
theorem rule_613df14624c2_23 (xs : List Item) :
    check_613df14624c2_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_613df14624c2_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_613df14624c2_23 (List.replicate 4 .no) = .clear := by decide
example : check_613df14624c2_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_613df14624c2_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文
第二十一条　市、区县人民政府应当分类梳理、统一公开发布青年创新创业信息，并优化链接、检索、解读功能。青年创新创业信息的具体管理办法，由市人才工作综合主管部门会同有关部门制定。
青年创新创业信息应当包括下列内容：
（一）相关的法律、法规、规章、强制性标准、政策；
（二）青年创业重点场景清单、重点合作项目清单、人文资源清单、重点开放公共数据清单，村级资源现状图、可运营资源清单、产业发展需求，科技创新供给清单、需求清单；
（三）青年创新创业的分产业、分行业引导措施，服务指南以及政务服务事项办理一次性告知等信息；
（四）青创空间，免费或者共享的空间、工位、场所、区域，相关第三方专业服务机构名录；
（五）创新创业赛事、路演，对接活动、联动支持机制、教育培训等信息；
（六）融资渠道，以及青年创业贷款、人才贷款、科技创新贷款、信用贷款、知识产权质押贷款、股债联动、担保增信等金融服务产品信息；
（七）政府采购、政府购买服务等信息；
（八）其他与青年创新创业相关的政策、信息。
分项义务 · 「青年创新创业信息应当包括下列内容：」
-/
def check_ffaaabdffade_21 := review .obligation 8
theorem rule_ffaaabdffade_21 (xs : List Item) :
    check_ffaaabdffade_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ffaaabdffade_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ffaaabdffade_21 (List.replicate 8 .yes) = .clear := by decide
example : check_ffaaabdffade_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_ffaaabdffade_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文
第二条　本市行政区域内矛盾纠纷的预防和化解工作以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内矛盾纠纷的预防和化解工作以及相关活动，适用本条例。」
-/
def domain_eaa655a05615_2 : Domain := ⟨"浙江省", "湖州市", "矛盾纠纷的预防和化解工作以及相关活动", false⟩
def check_eaa655a05615_2 := route domain_eaa655a05615_2
theorem rule_eaa655a05615_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eaa655a05615_2 p c fact other = .included ↔ territory domain_eaa655a05615_2 p c ∧
    fact domain_eaa655a05615_2.subject = .yes ∧ (domain_eaa655a05615_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eaa655a05615_2 p c fact other
example : check_eaa655a05615_2 "浙江省" "湖州市" (fun _ => .yes) .no = .included := by decide
example : check_eaa655a05615_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eaa655a05615_2 "浙江省" "湖州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文
第三十条　当事人在矛盾纠纷化解活动中应当履行下列义务：
（一）如实陈述身份信息、矛盾纠纷事实；
（二）遵守现场秩序、尊重矛盾纠纷化解工作人员；
（三）尊重其他当事人行使权利；
（四）法律、法规规定的其他义务。
分项义务 · 「当事人在矛盾纠纷化解活动中应当履行下列义务：」
-/
def check_eaa655a05615_30 := review .obligation 4
theorem rule_eaa655a05615_30 (xs : List Item) :
    check_eaa655a05615_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eaa655a05615_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eaa655a05615_30 (List.replicate 4 .yes) = .clear := by decide
example : check_eaa655a05615_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_eaa655a05615_30 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
