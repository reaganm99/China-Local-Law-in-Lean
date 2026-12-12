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

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文
第二条　本条例适用于本市行政区域内人才培养、引进、评价、激励、服务和保障等工作。
本条例所称人才，是指经济社会发展需要的，具有一定的专业知识或者专门技能，进行创造性劳动或者提供专业服务，并对社会作出贡献的人，是人力资源中能力和素质较高的劳动者。
地域和事项 · 「本条例适用于本市行政区域内人才培养、引进、评价、激励、服务和保障等工作。」
-/
def domain_cc1e4a14e134_2 : Domain := ⟨"广东省", "中山市", "人才培养、引进、评价、激励、服务和保障等工作", false⟩
def check_cc1e4a14e134_2 := route domain_cc1e4a14e134_2
theorem rule_cc1e4a14e134_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc1e4a14e134_2 p c fact other = .included ↔ territory domain_cc1e4a14e134_2 p c ∧
    fact domain_cc1e4a14e134_2.subject = .yes ∧ (domain_cc1e4a14e134_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc1e4a14e134_2 p c fact other
example : check_cc1e4a14e134_2 "广东省" "中山市" (fun _ => .yes) .no = .included := by decide
example : check_cc1e4a14e134_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc1e4a14e134_2 "广东省" "中山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文
第五条　市人才工作综合主管部门履行下列职责：
（一）对人才工作和人才队伍建设进行统筹协调、宏观指导和督促检查；
（二）研究制定并指导落实重大人才政策，推进人才发展体制机制改革；
（三）组织实施重大人才工程，协调推进重点人才工作；
（四）研究部署年度人才工作，并督促落实；
（五）研究决定有关人才工作的其他重要事项。
市人力资源社会保障、财政、发展改革、教育、科技、工业和信息化、农业农村、文化旅游、卫生健康等主管部门在各自职责范围内负责相关人才工作。
分项义务 · 「市人才工作综合主管部门履行下列职责：」
-/
def check_cc1e4a14e134_5 := review .obligation 5
theorem rule_cc1e4a14e134_5 (xs : List Item) :
    check_cc1e4a14e134_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cc1e4a14e134_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cc1e4a14e134_5 (List.replicate 5 .yes) = .clear := by decide
example : check_cc1e4a14e134_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_cc1e4a14e134_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第二条　在本市行政区域内供水、用水及其相关管理活动，适用本条例。
地域和事项 · 「在本市行政区域内供水、用水及其相关管理活动，适用本条例。」
-/
def domain_16538e860a12_2 : Domain := ⟨"广东省", "中山市", "供水、用水及其相关管理活动", false⟩
def check_16538e860a12_2 := route domain_16538e860a12_2
theorem rule_16538e860a12_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16538e860a12_2 p c fact other = .included ↔ territory domain_16538e860a12_2 p c ∧
    fact domain_16538e860a12_2.subject = .yes ∧ (domain_16538e860a12_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16538e860a12_2 p c fact other
example : check_16538e860a12_2 "广东省" "中山市" (fun _ => .yes) .no = .included := by decide
example : check_16538e860a12_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16538e860a12_2 "广东省" "中山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第三十条　使用道路临时停车泊位应当遵守下列规定：
（一）在规定的停放时段内停放车辆；
（二）在泊位标线内按照车辆顺行方向停放车辆；
（三）按照规定缴纳道路临时停车泊位停放服务费；
（四）按照允许的车辆类型停放车辆；
（五）法律、法规规定的其他事项。
分项义务 · 「使用道路临时停车泊位应当遵守下列规定：」
-/
def check_f0c272dc9683_30 := review .obligation 5
theorem rule_f0c272dc9683_30 (xs : List Item) :
    check_f0c272dc9683_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f0c272dc9683_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f0c272dc9683_30 (List.replicate 5 .yes) = .clear := by decide
example : check_f0c272dc9683_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_f0c272dc9683_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第三十一条　道路临时停车泊位的管理者应当遵守下列规定：
（一）公示管理者名称、收费项目和标准、车位数量、收费依据、停车时段、监督投诉电话；
（二）严格执行市场监管主管部门核定的计费时段、计费方式和收费标准，出具收费票据；
（三）采用停车计费设施计费的，在明显位置明示使用说明；
（四）工作人员佩戴统一标识和工作牌证；
（五）确保停车设施、设备的正常运行；
（六）做好安全防范和停车秩序巡查，发现火灾、破坏、偷盗等异常情况，应当及时采取相应处置措施并及时向公安机关等相关部门报告；
（七）按照市停车信息综合服务平台的要求实时上传停车泊位使用信息；
（八）法律、法规规定的其他事项。
分项义务 · 「道路临时停车泊位的管理者应当遵守下列规定：」
-/
def check_f0c272dc9683_31 := review .obligation 8
theorem rule_f0c272dc9683_31 (xs : List Item) :
    check_f0c272dc9683_31 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f0c272dc9683_31 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f0c272dc9683_31 (List.replicate 8 .yes) = .clear := by decide
example : check_f0c272dc9683_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_f0c272dc9683_31 (List.replicate 7 .no) = .wrongCount := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第二条　本条例适用于本市行政区域内的市容和环境卫生管理及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内的市容和环境卫生管理及其相关活动。」
-/
def domain_1efbe0267573_2 : Domain := ⟨"广东省", "中山市", "的市容和环境卫生管理及其相关活动", false⟩
def check_1efbe0267573_2 := route domain_1efbe0267573_2
theorem rule_1efbe0267573_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1efbe0267573_2 p c fact other = .included ↔ territory domain_1efbe0267573_2 p c ∧
    fact domain_1efbe0267573_2.subject = .yes ∧ (domain_1efbe0267573_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1efbe0267573_2 p c fact other
example : check_1efbe0267573_2 "广东省" "中山市" (fun _ => .yes) .no = .included := by decide
example : check_1efbe0267573_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1efbe0267573_2 "广东省" "中山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第二十条　建设工程施工单位应当遵守下列规定：
（一）施工工地应当设置硬质围挡，并进行扬尘防治；
（二）施工工地出口至道路之间应当采取地面硬化或者覆盖措施，并在出口设置车辆冲洗槽、冲洗池等设施，施工工地车辆的车身、车轮清洗干净后，方可驶离工地；
（三）经批准占用道路堆放建筑材料的，应当按照批准范围堆放整齐，占用期满应当立即清理；
（四）经依法批准挖掘城市道路的，应当按照规定设置围栏和警示标志，施工产生的渣土，应当及时清理；
（五）回填或者排放渣土应当符合余泥渣土排放管理规定；
（六）施工产生的污水应当按照污水管理有关规定排放。
分项义务 · 「建设工程施工单位应当遵守下列规定：」
-/
def check_1efbe0267573_20 := review .obligation 6
theorem rule_1efbe0267573_20 (xs : List Item) :
    check_1efbe0267573_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1efbe0267573_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1efbe0267573_20 (List.replicate 6 .yes) = .clear := by decide
example : check_1efbe0267573_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_1efbe0267573_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文
第三十条　公共排水设施运营维护单位应当履行下列职责：
（一）负责排水设施的日常巡查和维护，定期排查排水设施安全隐患，及时组织抢修排水设施，保证排水设施正常运行；
（二）制定、实施服务质量指标体系、运行管理制度、安全管理制度；
（三）采集和更新排水设施地理信息、排水户等基础信息，完整、准确记录排水设施运行、维护情况，妥善保存相关资料；
（四）检测污水水质、水量等信息，建立污水收集、输送、生产运营成本等数据库；
（五）指导排水单位和个人接驳公共排水设施，核查排水单位和个人的排水行为；
（六）按照规定向有关部门报送相关信息；
（七）其他与公共排水设施运营维护相关的职责。
分项义务 · 「公共排水设施运营维护单位应当履行下列职责：」
-/
def check_90f6773ccffc_30 := review .obligation 7
theorem rule_90f6773ccffc_30 (xs : List Item) :
    check_90f6773ccffc_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_90f6773ccffc_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_90f6773ccffc_30 (List.replicate 7 .yes) = .clear := by decide
example : check_90f6773ccffc_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_90f6773ccffc_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及相关活动。
本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，尊重他人合法权利和自由，体现社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及相关活动。」
-/
def domain_26b1e29f03cf_2 : Domain := ⟨"广东省", "中山市", "的文明行为促进工作及相关活动", false⟩
def check_26b1e29f03cf_2 := route domain_26b1e29f03cf_2
theorem rule_26b1e29f03cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_26b1e29f03cf_2 p c fact other = .included ↔ territory domain_26b1e29f03cf_2 p c ∧
    fact domain_26b1e29f03cf_2.subject = .yes ∧ (domain_26b1e29f03cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_26b1e29f03cf_2 p c fact other
example : check_26b1e29f03cf_2 "广东省" "中山市" (fun _ => .yes) .no = .included := by decide
example : check_26b1e29f03cf_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_26b1e29f03cf_2 "广东省" "中山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第十一条　在公共场所文明礼仪方面，应当遵守下列文明行为规范：
（一）着装得体，言行举止文明有礼；
（二）遵守公共秩序，等候服务依次排队，有序礼让，遇到突发情况，听从现场应急人员指挥；
（三）爱护各类公共设施，爱护城市绿化；
（四）不大声喧哗，控制手机及其他电子产品外放音量，避免干扰他人，开展歌舞、健身等活动时，遵守环境噪声管理有关规定；
（五）参观展览会、博览会和观看文艺演出、体育比赛等活动时，遵守活动秩序，服从现场管理，尊重演职人员，遵守观看礼节；
（六）乘坐电梯先出后入，上下楼梯靠右侧通行；
（七）在城市建成区范围内携带犬、猫等宠物外出，由成年人用牵引带牵领或者装入笼内，犬只应当佩戴口嚼或者嘴套，主动避让行人，不干扰他人正常生活，不危及他人人身安全，及时清理动物粪便等排泄物，禁止携带具有攻击性、恐吓性的宠物进入人口密集区域，除携带缉毒犬、搜救犬、导盲犬、扶助犬等工作犬外，不携带犬只乘坐公共交通工具或者进入室内公共场所和设有禁入标志的室外公共场所；
（八）其他公共场所文明行为规范。
分项义务 · 「在公共场所文明礼仪方面，应当遵守下列文明行为规范：」
-/
def check_26b1e29f03cf_11 := review .obligation 8
theorem rule_26b1e29f03cf_11 (xs : List Item) :
    check_26b1e29f03cf_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_26b1e29f03cf_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_26b1e29f03cf_11 (List.replicate 8 .yes) = .clear := by decide
example : check_26b1e29f03cf_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_26b1e29f03cf_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第十二条　在维护公共环境卫生方面，应当遵守下列规定：
（一）维护公共场所干净、整洁，爱护和合理使用环境卫生设施，自行清理所产生的垃圾；
（二）不食用法律法规保护、禁止食用、容易传播疾病或者未经检疫的野生动物及其制品，提倡集体聚餐使用公筷公勺；
（三）减少垃圾生成，按照规定分类投放垃圾；
（四）在禁烟的场所或者区域内不吸烟、不劝烟；
（五）在公共场所咳嗽、打喷嚏时遮掩口鼻，传染性呼吸道疾病患者外出时佩戴口罩，将痰液、鼻涕用纸巾包好投入垃圾桶，疫情期间遵守疫情防控要求；
（六）使用公共卫生间如厕，保护公共厕所设施设备，携婴幼儿外出时为婴幼儿做好便溺准备；
（七）饲养宠物的种类应当符合法律、法规的规定，在规定区域内饲养家禽家畜，依法为所养宠物注射疫苗，确保饲养的宠物不影响公共环境卫生；
（八）其他公共卫生文明行为规范。
分项义务 · 「在维护公共环境卫生方面，应当遵守下列规定：」
-/
def check_26b1e29f03cf_12 := review .obligation 8
theorem rule_26b1e29f03cf_12 (xs : List Item) :
    check_26b1e29f03cf_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_26b1e29f03cf_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_26b1e29f03cf_12 (List.replicate 8 .yes) = .clear := by decide
example : check_26b1e29f03cf_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_26b1e29f03cf_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第十三条　在维护交通安全与秩序、文明出行方面，应当遵守下列文明行为规范：
（一）驾驶车辆应当按照交通信号指示通行，不随意变道、穿插、鸣笛，规范使用灯光，不使用移动终端设备上网、聊天、看视频等妨碍驾驶安全；
（二）驾驶机动车行经人行横道时，应当礼让行人，通过积水路段时，应当减速慢行；
（三）驾驶机动车遇到正在执行紧急任务的警车、消防车、救护车、工程救险车等应当主动让行，确保应急救援通道畅通；
（四）车辆上下乘客时规范停靠，不妨碍他人通行，机动车驾驶人及乘客下车时，注意观察车辆周边的通行状况，避免妨碍他人通行；
（五）机动车应当停放在停车场和规定的停车泊位内，确保人行道、盲道、消防通道的通行，不得占用无障碍停车位；
（六）爱护互联网租赁交通工具，规范有序使用和停放；
（七）网络预约车和出租车驾驶员不拒载、不议价、不中途甩客、不故意绕道行驶；
（八）行人在通过人行横道时，应当遵守交通信号规定通行，在通过没有交通信号的人行横道时，注意观察，确认安全后通过，遇到车辆礼让时，安全快速通过；
（九）乘坐公共交通工具时，有序排队、先下后上，按照有效客票记载的时间、班次和座位号乘坐，规范使用公共交通工具内的各类设施，不得干扰驾驶人，礼让老、弱、病、残、孕及携带婴幼儿的乘客，不违规饮食；
（十）其他交通文明行为规范。
分项义务 · 「在维护交通安全与秩序、文明出行方面，应当遵守下列文明行为规范：」
-/
def check_26b1e29f03cf_13 := review .obligation 10
theorem rule_26b1e29f03cf_13 (xs : List Item) :
    check_26b1e29f03cf_13 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_26b1e29f03cf_13 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_26b1e29f03cf_13 (List.replicate 10 .yes) = .clear := by decide
example : check_26b1e29f03cf_13 (List.replicate 10 .unknown) = .pending := by decide
example : check_26b1e29f03cf_13 (List.replicate 9 .no) = .wrongCount := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第十四条　在维护城乡社区公共文明方面，应当遵守下列文明行为规范：
（一）遵守居民公约或者村规民约，配合社区工作者、物业服务企业依法依规开展的服务和管理工作；
（二）邻里之间和睦相处、团结互助，依法、友善处理矛盾纠纷；
（三）合理使用公共区域，爱护公用设施，规范停放各类交通工具，在指定位置充电，不在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者为其充电；
（四）自觉清理阳台和窗台杂物，避免高空坠物；
（五）文明饲养宠物，对宠物采取有效的安全、卫生措施，避免干扰他人生活、危及他人安全；
（六）进行装修装饰作业、文化娱乐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理等有关规定，避免干扰他人正常生活；
（七）文明节俭操办婚丧祭贺等事宜；
（八）其他社区文明行为规范。
分项义务 · 「在维护城乡社区公共文明方面，应当遵守下列文明行为规范：」
-/
def check_26b1e29f03cf_14 := review .obligation 8
theorem rule_26b1e29f03cf_14 (xs : List Item) :
    check_26b1e29f03cf_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_26b1e29f03cf_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_26b1e29f03cf_14 (List.replicate 8 .yes) = .clear := by decide
example : check_26b1e29f03cf_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_26b1e29f03cf_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第十五条　在旅游或者出国（境）从事公务、留学以及居留时，应当遵守下列文明行为规范：
（一）尊重当地历史文化传统、民族习俗、宗教信仰和礼仪禁忌，遵守旅游目的地国家和地区的法律、法规；
（二）服从景区引导和管理，爱护景区公共设施，保护生态环境；
（三）爱护文物古迹以及其他重要历史文化遗产、风景名胜等文化旅游资源，按照规定使用摄影、摄像设备；
（四）旅行社和导游应当向旅游者告知旅游文明规范，讲解旅游目的地风俗习惯、宗教禁忌等注意事项，积极引导文明旅游；
（五）本市各旅游景点应当依法经营，各景点及周边商户、住户在向游客提供餐饮、停车等服务时，应当遵从平等自愿原则，并按合理市场价格收取费用；
（六）其他旅游文明行为规范。
分项义务 · 「在旅游或者出国（境）从事公务、留学以及居留时，应当遵守下列文明行为规范：」
-/
def check_26b1e29f03cf_15 := review .obligation 6
theorem rule_26b1e29f03cf_15 (xs : List Item) :
    check_26b1e29f03cf_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_26b1e29f03cf_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_26b1e29f03cf_15 (List.replicate 6 .yes) = .clear := by decide
example : check_26b1e29f03cf_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_26b1e29f03cf_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第十六条　在维护医疗秩序方面，应当遵守下列文明行为规范：
（一）遵守医疗秩序，保持诊疗场所的整洁和安静，听从工作人员指引，按照指引处理医疗废物；
（二）遵守医疗机构有关就诊、治疗、检查的有关规定，尊重和理解医护人员，配合开展诊疗活动，通过合法途径处理医疗纠纷；
（三）患有传染病或者与传染病患者密切接触的，依法如实提供有关情况，配合相关检验检疫、隔离治疗、健康管理等措施；
（四）医务人员应当遵守临床诊疗技术规范以及医学伦理规范，防止过度医疗行为，尊重患者的知情权、同意权，保护患者隐私，维护患者合法权益；
（五）其他文明就医行医行为规范。
分项义务 · 「在维护医疗秩序方面，应当遵守下列文明行为规范：」
-/
def check_26b1e29f03cf_16 := review .obligation 5
theorem rule_26b1e29f03cf_16 (xs : List Item) :
    check_26b1e29f03cf_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_26b1e29f03cf_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_26b1e29f03cf_16 (List.replicate 5 .yes) = .clear := by decide
example : check_26b1e29f03cf_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_26b1e29f03cf_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第十七条　在践行健康环保、绿色发展理念方面，应当遵守下列文明行为规范：
（一）树立节约意识，爱惜粮食，在就餐时适量点餐、践行光盘行动，避免餐饮浪费，餐饮经营者应当在餐饮服务场所设置醒目标识，提示消费者文明节俭消费，配备公筷公勺和卫生环保的餐盒、餐袋等用具，提供打包服务；
（二）遵守环保法律、法规和生态文明行为规范，保护生态环境，保护珍稀、濒危的野生动植物，节约各种能源资源，优先采购节能、节水、环保、再生等绿色产品，积极推进无纸化办公；
（三）遵守水体管理规定，保护城市水体环境，保护海洋、河流、库塘等水体和沿岸环境；
（四）保护城市大气环境，不违规焚烧垃圾、杂草等产生烟尘污染的物质，遵守城市关于森林防火区的相关规定，优先选择低碳出行；
（五）保护城市森林、湿地等资源，依法开展砍伐、狩猎等活动，单位和个人均应当减少和避免使用一次性用品和不可降解的塑料制品，使用环保、可再生等产品；
（六）积极参加各类环保志愿活动，监督生态环境保护工作，开展其他绿色环保的文明生活方式。
分项义务 · 「在践行健康环保、绿色发展理念方面，应当遵守下列文明行为规范：」
-/
def check_26b1e29f03cf_17 := review .obligation 6
theorem rule_26b1e29f03cf_17 (xs : List Item) :
    check_26b1e29f03cf_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_26b1e29f03cf_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_26b1e29f03cf_17 (List.replicate 6 .yes) = .clear := by decide
example : check_26b1e29f03cf_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_26b1e29f03cf_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文
第十八条　在维护网络文明方面，应当遵守下列文明行为规范：
（一）维护网络安全，遵守网络秩序；
（二）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
（三）尊重他人隐私，不得非法公开他人个人信息；
（四）文明互动，理性表达，拒绝网络暴力；
（五）网络经营者应当依法营造安全健康的网络环境，对未成年人参与网络游戏的时长、内容进行限制，规范游戏付费等；
（六）其他网络文明行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列文明行为规范：」
-/
def check_26b1e29f03cf_18 := review .obligation 6
theorem rule_26b1e29f03cf_18 (xs : List Item) :
    check_26b1e29f03cf_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_26b1e29f03cf_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_26b1e29f03cf_18 (List.replicate 6 .yes) = .clear := by decide
example : check_26b1e29f03cf_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_26b1e29f03cf_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文
第二条　本条例适用于本市行政区域内江、河涌、湖、水库等地表水体和地下水体水环境的保护。
地域和事项 · 「本条例适用于本市行政区域内江、河涌、湖、水库等地表水体和地下水体水环境的保护。」
-/
def domain_a0789d8a85d8_2 : Domain := ⟨"广东省", "中山市", "江、河涌、湖、水库等地表水体和地下水体水环境的保护", false⟩
def check_a0789d8a85d8_2 := route domain_a0789d8a85d8_2
theorem rule_a0789d8a85d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0789d8a85d8_2 p c fact other = .included ↔ territory domain_a0789d8a85d8_2 p c ∧
    fact domain_a0789d8a85d8_2.subject = .yes ∧ (domain_a0789d8a85d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0789d8a85d8_2 p c fact other
example : check_a0789d8a85d8_2 "广东省" "中山市" (fun _ => .yes) .no = .included := by decide
example : check_a0789d8a85d8_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0789d8a85d8_2 "广东省" "中山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文
第二条　本条例适用于本市行政区域内海绵城市规划、建设、运行维护及其监督管理等活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市规划、建设、运行维护及其监督管理等活动。」
-/
def domain_946b43d36635_2 : Domain := ⟨"广东省", "中山市", "海绵城市规划、建设、运行维护及其监督管理等活动", false⟩
def check_946b43d36635_2 := route domain_946b43d36635_2
theorem rule_946b43d36635_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_946b43d36635_2 p c fact other = .included ↔ territory domain_946b43d36635_2 p c ∧
    fact domain_946b43d36635_2.subject = .yes ∧ (domain_946b43d36635_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_946b43d36635_2 p c fact other
example : check_946b43d36635_2 "广东省" "中山市" (fun _ => .yes) .no = .included := by decide
example : check_946b43d36635_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_946b43d36635_2 "广东省" "中山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第二条　本条例适用于本市行政区域内已建或者在建的电力设施的保护。
本条例所称电力设施，是指公共发电设施、变电设施、电力线路设施、电力调度设施等及其辅助设施。
地域和事项 · 「本条例适用于本市行政区域内已建或者在建的电力设施的保护。」
-/
def domain_67ee9cf28507_2 : Domain := ⟨"广东省", "中山市", "已建或者在建的电力设施的保护", false⟩
def check_67ee9cf28507_2 := route domain_67ee9cf28507_2
theorem rule_67ee9cf28507_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67ee9cf28507_2 p c fact other = .included ↔ territory domain_67ee9cf28507_2 p c ∧
    fact domain_67ee9cf28507_2.subject = .yes ∧ (domain_67ee9cf28507_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67ee9cf28507_2 p c fact other
example : check_67ee9cf28507_2 "广东省" "中山市" (fun _ => .yes) .no = .included := by decide
example : check_67ee9cf28507_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67ee9cf28507_2 "广东省" "中山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第十二条　任何单位和个人不得实施下列危害电力设施的行为：
（一）扰乱发电、变电、电力调度等场所的生产秩序；
（二）破坏或者侵入发电、输变电、电力调度信息系统；
（三）导致导线对地距离不足或者架空线路铁塔基础变位的填埋、铺垫、取土；
（四）在发电、变电设施周围或者架空电力线路导线两侧各三百米的区域内施放风筝、气球等飞行物体或者飞行、滑翔其他空中漂浮物体；
（五）在输电线路杆塔、配电设施上悬挂广告牌或者粘贴广告等；
（六）其他危害电力设施的行为。
分项禁止 · 「任何单位和个人不得实施下列危害电力设施的行为：」
-/
def check_67ee9cf28507_12 := review .prohibition 6
theorem rule_67ee9cf28507_12 (xs : List Item) :
    check_67ee9cf28507_12 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_67ee9cf28507_12 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_67ee9cf28507_12 (List.replicate 6 .no) = .clear := by decide
example : check_67ee9cf28507_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_67ee9cf28507_12 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
