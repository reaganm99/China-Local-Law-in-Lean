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

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文
第二条　本市行政区域内中小学校、幼儿园的规划建设，适用本条例。
本条例所称中小学校，包括全日制小学、初级中学（含九年一贯制）、普通高中（含完全中学）。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划建设，适用本条例。」
-/
def domain_582952536ed1_2 : Domain := ⟨"河南省", "漯河市", "中小学校、幼儿园的规划建设", false⟩
def check_582952536ed1_2 := route domain_582952536ed1_2
theorem rule_582952536ed1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_582952536ed1_2 p c fact other = .included ↔ territory domain_582952536ed1_2 p c ∧
    fact domain_582952536ed1_2.subject = .yes ∧ (domain_582952536ed1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_582952536ed1_2 p c fact other
example : check_582952536ed1_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_582952536ed1_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_582952536ed1_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文
第二十四条　毗邻现有中小学校、幼儿园或者中小学校、幼儿园预留用地新建、改建、扩建建（构）筑物和其他设施，应当符合下列要求：
（一）国家规定的间距、消防、安全和环保等要求；
（二）不得影响中小学校、幼儿园规划建设的实施；
（三）不得妨碍中小学校、幼儿园的通风、采光和日照；
（四）不得破坏学校环境；
（五）不得妨碍正常的教学活动。
任何单位和个人不得擅自在中小学校、幼儿园围墙上倚建各种建（构）筑物及其他设施。
分项义务 · 「毗邻现有中小学校、幼儿园或者中小学校、幼儿园预留用地新建、改建、扩建建（构）筑物和其他设施，应当符合下列要求：」
-/
def check_582952536ed1_24 := review .obligation 5
theorem rule_582952536ed1_24 (xs : List Item) :
    check_582952536ed1_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_582952536ed1_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_582952536ed1_24 (List.replicate 5 .yes) = .clear := by decide
example : check_582952536ed1_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_582952536ed1_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第二条　在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，适用本条例。
地域和事项 · 「在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，适用本条例。」
-/
def domain_a828623c4362_2 : Domain := ⟨"河南省", "漯河市", "制定和实施城乡规划，在规划区内进行各项建设活动", false⟩
def check_a828623c4362_2 := route domain_a828623c4362_2
theorem rule_a828623c4362_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a828623c4362_2 p c fact other = .included ↔ territory domain_a828623c4362_2 p c ∧
    fact domain_a828623c4362_2.subject = .yes ∧ (domain_a828623c4362_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a828623c4362_2 p c fact other
example : check_a828623c4362_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_a828623c4362_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a828623c4362_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文
第二条　本市行政区域内城市公共汽电车客运的规划建设、运营服务、监督管理等活动，适用本条例。
本条例所称城市公共汽电车客运，是指在市、县人民政府确定的区域内，利用公共汽车、公共电车等公共交通工具和有关系统、设施，按照核定的线路、编号、站点、时间、票价等运营，为公众提供基本出行服务的活动。
地域和事项 · 「本市行政区域内城市公共汽电车客运的规划建设、运营服务、监督管理等活动，适用本条例。」
-/
def domain_897f0c3823e0_2 : Domain := ⟨"河南省", "漯河市", "城市公共汽电车客运的规划建设、运营服务、监督管理等活动", false⟩
def check_897f0c3823e0_2 := route domain_897f0c3823e0_2
theorem rule_897f0c3823e0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_897f0c3823e0_2 p c fact other = .included ↔ territory domain_897f0c3823e0_2 p c ∧
    fact domain_897f0c3823e0_2.subject = .yes ∧ (domain_897f0c3823e0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_897f0c3823e0_2 p c fact other
example : check_897f0c3823e0_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_897f0c3823e0_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_897f0c3823e0_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文
第二十五条　禁止下列危害城市公共汽电车运营安全的行为：
（一）辱骂、殴打、拉拽驾驶员，抢夺车辆方向盘、变速杆等干扰、阻碍安全驾驶；
（二）非法拦截、强行上下运营车辆；
（三）携带易燃、易爆、毒害性、放射性、腐蚀性以及其他有可能危及人身财产安全的物品乘车；
（四）向运营车辆投掷物品；
（五）故意损坏或者擅自移动、遮挡公交站牌、安全警示标志、监控设备、安全防护设备；
（六）在非紧急状态下擅自操作有安全警示标志的安全设备；
（七）非法占用城市公共汽电车客运场站或者出入口；
（八）擅自进入城市公共汽电车车辆调度中心、车辆基地或者其他禁止非工作人员进入的区域；
（九）违反规定进入城市公交专用车道；
（十）在公交站点黄色禁停区域内停放其他社会车辆；
（十一）其他危害运营安全的行为。
运营企业及其工作人员发现前款规定行为的，应当及时采取有效措施予以制止；制止无效的，应当及时报告相关部门依法处置。
分项禁止 · 「禁止下列危害城市公共汽电车运营安全的行为：」
-/
def check_897f0c3823e0_25 := review .prohibition 11
theorem rule_897f0c3823e0_25 (xs : List Item) :
    check_897f0c3823e0_25 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_897f0c3823e0_25 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_897f0c3823e0_25 (List.replicate 11 .no) = .clear := by decide
example : check_897f0c3823e0_25 (List.replicate 11 .unknown) = .pending := by decide
example : check_897f0c3823e0_25 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文
第二十条　管理责任人应当履行下列职责：
（一）建立生活垃圾分类日常管理制度，在显著位置公示生活垃圾投放的地点和方式等；
（二）开展生活垃圾分类宣传，指导、监督责任区内生活垃圾分类投放；
（三）按照规定设置生活垃圾分类收集容器，并定期清洁、维护；
（四）将分类后的生活垃圾移交符合要求的收集、运输单位，并做好相关记录；
（五）法律、法规规定的其他职责。
分项义务 · 「管理责任人应当履行下列职责：」
-/
def check_7c1199979800_20 := review .obligation 5
theorem rule_7c1199979800_20 (xs : List Item) :
    check_7c1199979800_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7c1199979800_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7c1199979800_20 (List.replicate 5 .yes) = .clear := by decide
example : check_7c1199979800_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_7c1199979800_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文
第二十五条　城市生活垃圾收集、运输单位应当遵守下列规定：
（一）配备符合要求的收集、运输设备，运输车辆应当采取密闭或者其他有效措施防止遗撒，并有明显的垃圾分类标志、标识；
（二）按照规定的时段、地点、线路分类收集、运输生活垃圾；
（三）运输过程中不得随意倾倒、丢弃、遗撒生活垃圾；
（四）建立管理台账，如实完整记录生活垃圾的来源、类别、数量和去向等情况；
（五）不得将已经分类投放的生活垃圾混合收集、运输；
（六）不得擅自停业、歇业；
（七）制定应急预案，报所在地的环境卫生主管部门备案；
（八）其他有关城市生活垃圾分类收集、运输的规定。
分项义务 · 「城市生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_7c1199979800_25 := review .obligation 8
theorem rule_7c1199979800_25 (xs : List Item) :
    check_7c1199979800_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7c1199979800_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7c1199979800_25 (List.replicate 8 .yes) = .clear := by decide
example : check_7c1199979800_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_7c1199979800_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文
第十七条　城市道路清扫保洁作业应当采取下列措施：
（一）按照规定进行作业，并根据气象条件和扬尘污染防治的需要，对道路进行洒水、冲洗；
（二）城市主次道路实行机械化湿扫或者吸尘式清扫，其他道路逐步推广机械化湿扫或者吸尘式清扫；
（三）采用人工方式清扫作业的，采取有效的防尘措施。
风景名胜区和其他公共场所的清扫保洁，依照前款规定实施。
分项义务 · 「城市道路清扫保洁作业应当采取下列措施：」
-/
def check_da13e6aa35ea_17 := review .obligation 3
theorem rule_da13e6aa35ea_17 (xs : List Item) :
    check_da13e6aa35ea_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_da13e6aa35ea_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_da13e6aa35ea_17 (List.replicate 3 .yes) = .clear := by decide
example : check_da13e6aa35ea_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_da13e6aa35ea_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文
第十八条　易产生扬尘污染物料的堆场、预拌混凝土和预拌砂浆的生产场所等，应当采取下列措施：
（一）场地地面硬化；
（二）使用仓库或者采用硬质围挡、围墙封闭场地，配备喷淋或者其他抑尘设施；
（三）生产用原料需要频繁装卸作业的，在密闭车间进行；堆场露天装卸作业的，采取洒水等抑尘措施；
（四）采用密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设施，并保持正常使用；
（五）长期性的废弃物料堆，在表面、四周种植植物或者砌筑围墙，并加以覆盖；
（六）在场地出口设置运输车辆冲洗保洁设施，并保持正常使用。
分项义务 · 「易产生扬尘污染物料的堆场、预拌混凝土和预拌砂浆的生产场所等，应当采取下列措施：」
-/
def check_da13e6aa35ea_18 := review .obligation 6
theorem rule_da13e6aa35ea_18 (xs : List Item) :
    check_da13e6aa35ea_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_da13e6aa35ea_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_da13e6aa35ea_18 (List.replicate 6 .yes) = .clear := by decide
example : check_da13e6aa35ea_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_da13e6aa35ea_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文
第二条　本条例适用于本市行政区域内散煤的污染防治与监督管理活动。
本条例所称散煤是指民用煤炭。工业用煤的污染防治与监督管理活动，适用有关法律、法规的规定。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内散煤的污染防治与监督管理活动。」
-/
def domain_d1ab598c05ba_2 : Domain := ⟨"河南省", "漯河市", "散煤的污染防治与监督管理活动", false⟩
def check_d1ab598c05ba_2 := route domain_d1ab598c05ba_2
theorem rule_d1ab598c05ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1ab598c05ba_2 p c fact other = .included ↔ territory domain_d1ab598c05ba_2 p c ∧
    fact domain_d1ab598c05ba_2.subject = .yes ∧ (domain_d1ab598c05ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1ab598c05ba_2 p c fact other
example : check_d1ab598c05ba_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_d1ab598c05ba_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1ab598c05ba_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文
第二条　本市行政区域内文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规，践行社会主义核心价值观，符合社会主义道德和公序良俗要求，体现社会文明进步的行为。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内文明行为促进及其相关工作，适用本条例。」
-/
def domain_85561b286fe0_2 : Domain := ⟨"河南省", "漯河市", "文明行为促进及其相关工作", false⟩
def check_85561b286fe0_2 := route domain_85561b286fe0_2
theorem rule_85561b286fe0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_85561b286fe0_2 p c fact other = .included ↔ territory domain_85561b286fe0_2 p c ∧
    fact domain_85561b286fe0_2.subject = .yes ∧ (domain_85561b286fe0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_85561b286fe0_2 p c fact other
example : check_85561b286fe0_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_85561b286fe0_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_85561b286fe0_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文
第十六条　公民饲养宠物应当遵守下列规定：
（一）城市建成区内禁止饲养烈性犬、大型犬和其他具有危险性的宠物；
（二）携犬出户束绳牵引，及时清除犬只粪便；
（三）不得携犬（警犬、导盲犬除外）进入禁止犬只入内的公共场所和公共交通工具。
分项义务 · 「公民饲养宠物应当遵守下列规定：」
-/
def check_85561b286fe0_16 := review .obligation 3
theorem rule_85561b286fe0_16 (xs : List Item) :
    check_85561b286fe0_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_85561b286fe0_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_85561b286fe0_16 (List.replicate 3 .yes) = .clear := by decide
example : check_85561b286fe0_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_85561b286fe0_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文
第二条　本条例适用于本市行政区域内河湖水体及其工程设施的规划建设、保护管理、治理修复等相关活动。
本条例所称河湖，包括河流、湖泊、人工水道等。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内河湖水体及其工程设施的规划建设、保护管理、治理修复等相关活动。」
-/
def domain_dca7a61bd553_2 : Domain := ⟨"河南省", "漯河市", "河湖水体及其工程设施的规划建设、保护管理、治理修复等相关活动", false⟩
def check_dca7a61bd553_2 := route domain_dca7a61bd553_2
theorem rule_dca7a61bd553_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dca7a61bd553_2 p c fact other = .included ↔ territory domain_dca7a61bd553_2 p c ∧
    fact domain_dca7a61bd553_2.subject = .yes ∧ (domain_dca7a61bd553_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dca7a61bd553_2 p c fact other
example : check_dca7a61bd553_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_dca7a61bd553_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dca7a61bd553_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文
第十八条　在河湖管理范围内，禁止下列行为：
（一）建设妨碍行洪、排涝的建（构）筑物；
（二）种植阻碍行洪的林木、高秆作物（堤岸防护林除外）；
（三）设置拦河渔具；
（四）弃置、倾倒或者填埋石渣、煤灰、泥土、垃圾等妨碍行洪的废弃物；
（五）其他危害河湖保护与管理的行为。
分项禁止 · 「在河湖管理范围内，禁止下列行为：」
-/
def check_dca7a61bd553_18 := review .prohibition 5
theorem rule_dca7a61bd553_18 (xs : List Item) :
    check_dca7a61bd553_18 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_dca7a61bd553_18 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_dca7a61bd553_18 (List.replicate 5 .no) = .clear := by decide
example : check_dca7a61bd553_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_dca7a61bd553_18 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文
第十六条　在澧河集中式饮用水水源二级保护区内，除准保护区内禁止的行为以外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设畜禽养殖场、畜禽散养密集区；
（四）经营有污染物排放的餐饮、住宿和娱乐场所；
（五）未按照规定采取污染防治措施从事网箱养殖、旅游等活动；
（六）设置装卸垃圾、危险化学品、煤炭、矿砂、水泥、粪便、油渍和有毒物品的码头；
（七）使用农药；
（八）法律、法规禁止的其他行为。
已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭，并进行生态修复。
分项禁止 · 「在澧河集中式饮用水水源二级保护区内，除准保护区内禁止的行为以外，还禁止下列行为：」
-/
def check_3f0334e0b49b_16 := review .prohibition 8
theorem rule_3f0334e0b49b_16 (xs : List Item) :
    check_3f0334e0b49b_16 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_3f0334e0b49b_16 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_3f0334e0b49b_16 (List.replicate 8 .no) = .clear := by decide
example : check_3f0334e0b49b_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_3f0334e0b49b_16 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文
第十七条　在澧河集中式饮用水水源一级保护区内，除二级保护区和准保护区禁止的行为以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、餐饮、住宿、旅游、游泳、垂钓、野炊、露营或者其他可能污染饮用水水体的活动；
（三）设置与供水设施和保护水源无关的码头；
（四）法律、法规禁止的其他行为。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭，并进行生态修复。
分项禁止 · 「在澧河集中式饮用水水源一级保护区内，除二级保护区和准保护区禁止的行为以外，还禁止下列行为：」
-/
def check_3f0334e0b49b_17 := review .prohibition 4
theorem rule_3f0334e0b49b_17 (xs : List Item) :
    check_3f0334e0b49b_17 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_3f0334e0b49b_17 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_3f0334e0b49b_17 (List.replicate 4 .no) = .clear := by decide
example : check_3f0334e0b49b_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_3f0334e0b49b_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第二条　本条例适用于本市行政区域内的物业管理及相关活动。
本条例所称物业管理，是指业主通过选聘物业服务人按照合同约定或者业主通过自行管理等方式，对物业管理区域内已建成投入使用的建筑物及其配套设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内的物业管理及相关活动。」
-/
def domain_4a578a5cf8b0_2 : Domain := ⟨"河南省", "漯河市", "的物业管理及相关活动", false⟩
def check_4a578a5cf8b0_2 := route domain_4a578a5cf8b0_2
theorem rule_4a578a5cf8b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a578a5cf8b0_2 p c fact other = .included ↔ territory domain_4a578a5cf8b0_2 p c ∧
    fact domain_4a578a5cf8b0_2.subject = .yes ∧ (domain_4a578a5cf8b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a578a5cf8b0_2 p c fact other
example : check_4a578a5cf8b0_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_4a578a5cf8b0_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a578a5cf8b0_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第十四条　业主委员会履行下列职责：
（一）执行业主大会决定和决议，维护业主合法权益；
（二）召集业主大会会议，定期向业主大会报告工作；
（三）与业主大会选聘或者续聘的物业服务人签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和支持物业服务人履行物业服务合同；
（五）督促业主、物业使用人遵守业主公约或者管理规约；
（六）督促业主、物业使用人按时交纳物业服务费，组织和监督专项维修资金的筹集和使用；
（七）配合街道办事处、乡镇人民政府、公安机关、社区居（村）民委员会等做好物业管理区域内的社区建设、社会治安和公益宣传等工作；
（八）法律、法规以及业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_4a578a5cf8b0_14 := review .obligation 8
theorem rule_4a578a5cf8b0_14 (xs : List Item) :
    check_4a578a5cf8b0_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4a578a5cf8b0_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4a578a5cf8b0_14 (List.replicate 8 .yes) = .clear := by decide
example : check_4a578a5cf8b0_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_4a578a5cf8b0_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第三十二条　物业管理区域内禁止下列行为：
（一）损坏房屋承重结构、主体结构；
（二）违反规定将没有防水要求的房间或者阳台等改建为卫生间、厨房；
（三）擅自改变房屋用途，从事餐饮、生产加工、歌舞娱乐等经营活动；
（四）侵占、损坏共用部位、共用设施设备，占用、堵塞、封闭消防通道、消防登高面、疏散通道等共用部位；
（五）违法搭建建（构）筑物、障碍物，破坏或者擅自改变房屋外观，私自进行地下挖掘；
（六）违反安全管理规定存放易燃、易爆、剧毒、腐蚀性、放射性等危险物品；
（七）高空抛物；
（八）随意弃置垃圾、倾倒污水，在建（构）筑物上乱涂写、乱刻画、乱张贴，在楼道、门厅、电缆井内堆放杂物；
（九）在公共走道、楼梯间、门厅内存放电动车或者为其充电，携带电动车乘坐电梯；
（十）违反规定饲养动物，干扰他人正常生活；
（十一）法律、法规、国家相关强制性标准和业主公约或者管理规约禁止的其他行为。
违反前款规定的，业主、物业使用人有权投诉、举报，物业服务人、业主委员会或者物业管理委员会应当及时劝阻、制止。劝阻、制止无效的，应当及时报告有关主管部门。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_4a578a5cf8b0_32 := review .prohibition 11
theorem rule_4a578a5cf8b0_32 (xs : List Item) :
    check_4a578a5cf8b0_32 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_4a578a5cf8b0_32 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_4a578a5cf8b0_32 (List.replicate 11 .no) = .clear := by decide
example : check_4a578a5cf8b0_32 (List.replicate 11 .unknown) = .pending := by decide
example : check_4a578a5cf8b0_32 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文
第二条　本条例适用于本市行政区域内电动自行车的销售、登记、通行、停放、充电以及相关管理活动。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能的两轮自行车。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内电动自行车的销售、登记、通行、停放、充电以及相关管理活动。」
-/
def domain_ba19949f90c4_2 : Domain := ⟨"河南省", "漯河市", "电动自行车的销售、登记、通行、停放、充电以及相关管理活动", false⟩
def check_ba19949f90c4_2 := route domain_ba19949f90c4_2
theorem rule_ba19949f90c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba19949f90c4_2 p c fact other = .included ↔ territory domain_ba19949f90c4_2 p c ∧
    fact domain_ba19949f90c4_2.subject = .yes ∧ (domain_ba19949f90c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba19949f90c4_2 p c fact other
example : check_ba19949f90c4_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_ba19949f90c4_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba19949f90c4_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文
第十四条　在贾湖遗址保护范围内，禁止下列行为：
（一）刻划、涂污、损坏文物；
（二）损毁或者擅自移动文物保护标志和界桩界碑；
（三）损坏文物保护相关设施、设备；
（四）开荒、建坟、打井、挖塘、深翻土地、倾倒垃圾，擅自开挖沟渠、取土等影响文物安全、改变遗址地形地貌的活动；
（五）生产、存放和使用易燃易爆、放射性、腐蚀性物品；
（六）建设污染遗址及其环境的设施；
（七）种植危害遗址地下文物安全的深根系植物；
（八）其他危害遗址安全及其环境的行为。
前款规定的危害遗址地下文物安全的深根系植物名录，由舞阳县人民政府文物行政部门会同自然资源和规划、农业农村部门制定并公布。
分项禁止 · 「在贾湖遗址保护范围内，禁止下列行为：」
-/
def check_76d96d07e4de_14 := review .prohibition 8
theorem rule_76d96d07e4de_14 (xs : List Item) :
    check_76d96d07e4de_14 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_76d96d07e4de_14 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_76d96d07e4de_14 (List.replicate 8 .no) = .clear := by decide
example : check_76d96d07e4de_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_76d96d07e4de_14 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文
第二条　本市行政区域内黑臭水体的预防、治理等活动，适用本条例。
本条例所称黑臭水体是指颜色明显异常或者散发浓烈气味的水体。黑臭水体的识别判定标准，按照国家和本省有关规定执行。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内黑臭水体的预防、治理等活动，适用本条例。」
-/
def domain_eef22d6a95b2_2 : Domain := ⟨"河南省", "漯河市", "黑臭水体的预防、治理等活动", false⟩
def check_eef22d6a95b2_2 := route domain_eef22d6a95b2_2
theorem rule_eef22d6a95b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eef22d6a95b2_2 p c fact other = .included ↔ territory domain_eef22d6a95b2_2 p c ∧
    fact domain_eef22d6a95b2_2.subject = .yes ∧ (domain_eef22d6a95b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eef22d6a95b2_2 p c fact other
example : check_eef22d6a95b2_2 "河南省" "漯河市" (fun _ => .yes) .no = .included := by decide
example : check_eef22d6a95b2_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eef22d6a95b2_2 "河南省" "漯河市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
