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

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第三十七条　机动车变更车道时，应当遵守下列规定：
（一）提前一百米至五十米开启转向灯，在高速公路上提前一百五十米至一百米开启转向灯；
（二）不得一次性变更两条以上机动车道，但符合交通信号要求的除外；
（三）同方向行驶左右两侧车道的车辆向中间车道变更时，左侧车道的车辆让右侧车道的车辆先行。
分项义务 · 「机动车变更车道时，应当遵守下列规定：」
-/
def check_618dfc6ecd17_37 := review .obligation 3
theorem rule_618dfc6ecd17_37 (xs : List Item) :
    check_618dfc6ecd17_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_618dfc6ecd17_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_618dfc6ecd17_37 (List.replicate 3 .yes) = .clear := by decide
example : check_618dfc6ecd17_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_618dfc6ecd17_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第五十二条　驾驶非机动车应当遵守下列规定：
（一）不得进入高速公路、城市快速路或者其他封闭的机动车专用道；
（二）保持非机动车的制动器、车铃和夜间反光装置完好；
（三）设有转向灯的，转弯时应当提前开启转向灯；
（四）不得牵引动物；
（五）不得以手持方式使用电话；
（六）自行车、电动自行车限载一名十二周岁以下未成年人；搭载学龄前儿童的，应当使用安全座椅；十二周岁以上十六周岁以下的未成年人驾驶自行车不得载人。
三轮车、残疾人机动轮椅车等其他非机动车载人的规定，由设区的市人民政府根据当地实际情况制定，报省人民政府批准。
分项义务 · 「驾驶非机动车应当遵守下列规定：」
-/
def check_618dfc6ecd17_52 := review .obligation 6
theorem rule_618dfc6ecd17_52 (xs : List Item) :
    check_618dfc6ecd17_52 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_618dfc6ecd17_52 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_618dfc6ecd17_52 (List.replicate 6 .yes) = .clear := by decide
example : check_618dfc6ecd17_52 (List.replicate 6 .unknown) = .pending := by decide
example : check_618dfc6ecd17_52 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第五十三条　乘车人应当遵守下列规定：
（一）乘坐公共汽车、电车和长途汽车，在停靠站或者指定地点依次候车，待车停稳后，先下后上；
（二）不得在禁止车辆停靠的地点拦乘机动车；
（三）不得影响驾驶人安全驾驶；
（四）乘坐货运机动车，必须符合法律、法规规定，不得站立或者坐在车厢栏板上；
（五）乘坐两轮摩托车应当在后座正向骑坐。
分项义务 · 「乘车人应当遵守下列规定：」
-/
def check_618dfc6ecd17_53 := review .obligation 5
theorem rule_618dfc6ecd17_53 (xs : List Item) :
    check_618dfc6ecd17_53 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_618dfc6ecd17_53 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_618dfc6ecd17_53 (List.replicate 5 .yes) = .clear := by decide
example : check_618dfc6ecd17_53 (List.replicate 5 .unknown) = .pending := by decide
example : check_618dfc6ecd17_53 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第五十四条　行人应当遵守下列规定：
（一）不得进入高速公路、城市快速路或者其他封闭的机动车专用道；
（二）不得在车行道上兜售或者发送物品、索要财物；
（三）不得在道路上扒车、追车、强行拦车、互相追逐以及进行其他妨碍交通安全的活动；
（四）携带宠物时须妥善看护，不得影响车辆、行人的正常通行；
（五）牵、赶、骑牲畜在允许通行的道路上靠近道路右侧通行，不得影响车辆、行人的正常通行。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_618dfc6ecd17_54 := review .obligation 5
theorem rule_618dfc6ecd17_54 (xs : List Item) :
    check_618dfc6ecd17_54 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_618dfc6ecd17_54 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_618dfc6ecd17_54 (List.replicate 5 .yes) = .clear := by decide
example : check_618dfc6ecd17_54 (List.replicate 5 .unknown) = .pending := by decide
example : check_618dfc6ecd17_54 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十条　非机动车驾驶人有下列行为之一的，处二十元罚款：
（一）不避让盲人的；
（二）载物超过法律、法规规定的长度、高度、宽度规格的；
（三）转弯前不减速慢行，不伸手示意，突然转弯的；
（四）超越前车时妨碍被超越的车辆行驶的；
（五）在道路上驾驶独轮自行车或者二人以上骑行的自行车的；
（六）驾驭畜力车违反法律、法规规定的，本办法另有具体规定的，依照具体规定处罚；
（七）制动器失效，仍在道路上驾驶的；
（八）设有转向灯的非机动车，转弯前未开启转向灯的；
（九）牵引动物的；
（十）驾驶时以手持方式使用电话的；
（十一）通过有交通信号灯控制的路口，转弯的非机动车不让直行的车辆、行人优先通行的；
（十二）通过有交通信号灯控制的路口，遇有前方路口交通阻塞时，强行进入的；
（十三）通过有交通信号灯控制的路口，向右转弯遇有同方向前车正在等候放行信号不能转弯时，不依次等候的。
列举情形之一 · 「非机动车驾驶人有下列行为之一的，处二十元罚款：」
-/
def check_618dfc6ecd17_80 := review .alternative 13
theorem rule_618dfc6ecd17_80 (xs : List Item) :
    check_618dfc6ecd17_80 xs = .matched ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 13 xs
example : check_618dfc6ecd17_80 (.yes :: List.replicate 12 .unknown) = .matched := by decide
example : check_618dfc6ecd17_80 (List.replicate 13 .no) = .clear := by decide
example : check_618dfc6ecd17_80 (List.replicate 13 .unknown) = .pending := by decide
example : check_618dfc6ecd17_80 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十五条　机动车驾驶人有下列行为之一的，处一百元罚款：
（一）违反分道行驶规定的；
（二）不按法律、法规规定通过交叉路口的；
（三）通过铁路道口违反法律、法规规定的；
（四）拖拉机用于载人的；
（五）下陡坡时熄火或者空档滑行的；
（六）摩托车、轻便摩托车违反法律、法规规定载人的；
（七）驾驶摩托车手离车把或者在车把上悬挂物品的；
（八）在禁止鸣喇叭的区域或者路段鸣喇叭的；
（九）在道路上驾驶教练车学习驾驶不按指定时间、路线的；
（十）在道路上驾驶教练车学习驾驶，教练不随车指导或者让与教学无关的人员乘坐教练车的；
（十一）实习期内驾驶机动车，车身后部未粘贴或者悬挂统一实习标志的；
（十二）驾驶证丢失、损毁期间驾驶机动车的；
（十三）在道路上进行养护、维修或者其他作业的车辆作业时未开启示警灯和危险报警闪光灯的。
列举情形之一 · 「机动车驾驶人有下列行为之一的，处一百元罚款：」
-/
def check_618dfc6ecd17_85 := review .alternative 13
theorem rule_618dfc6ecd17_85 (xs : List Item) :
    check_618dfc6ecd17_85 xs = .matched ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 13 xs
example : check_618dfc6ecd17_85 (.yes :: List.replicate 12 .unknown) = .matched := by decide
example : check_618dfc6ecd17_85 (List.replicate 13 .no) = .clear := by decide
example : check_618dfc6ecd17_85 (List.replicate 13 .unknown) = .pending := by decide
example : check_618dfc6ecd17_85 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十六条　机动车驾驶人有下列行为之一的，处一百五十元罚款：
（一）逆向行驶的；
（二）行经人行横道时不减速行驶或者遇行人正在通过人行横道不停车让行的；
（三）行经没有交通信号的道路时，遇行人横过道路不避让的；
（四）警车、消防车、救护车、工程救险车非执行紧急任务时使用警报器或者标志灯具的；
（五）在禁止停放机动车的道路或者禁止临时停车的路段停车，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的；
（六）在设置了禁止停放或者禁止临时停车标志和告示牌的重点路段、时段停车，不按告示牌的要求驶离，妨碍其他车辆、行人通行的；
（七）违反法律、法规规定掉头或者倒车的；
（八）违反法律、法规规定牵引挂车或者故障机动车的；
（九）在夜间通过急弯路段、坡路、拱桥、人行横道或者没有交通信号灯控制的路口时，没有交替使用远、近光灯示意的；
（十）驶近急弯、坡道顶端等影响安全视距的路段以及超车或者遇有紧急情况时未减速慢行，并鸣喇叭示意的；
（十一）在车门、车厢没有关好时行车的；
（十二）通过漫水路或者漫水桥不察明水情，不低速通过的；
（十三）行经渡口不按照指定地点依次待渡，或者上下渡船时，不低速慢行的。
列举情形之一 · 「机动车驾驶人有下列行为之一的，处一百五十元罚款：」
-/
def check_618dfc6ecd17_86 := review .alternative 13
theorem rule_618dfc6ecd17_86 (xs : List Item) :
    check_618dfc6ecd17_86 xs = .matched ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 13 xs
example : check_618dfc6ecd17_86 (.yes :: List.replicate 12 .unknown) = .matched := by decide
example : check_618dfc6ecd17_86 (List.replicate 13 .no) = .clear := by decide
example : check_618dfc6ecd17_86 (List.replicate 13 .unknown) = .pending := by decide
example : check_618dfc6ecd17_86 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文
第十六条　县级以上人民政府应当设立河长制湖长制工作机构，主要负责河长制湖长制工作的组织协调、调度督导、检查考核等具体工作，履行下列职责：
（一）协助河长、湖长开展河长制湖长制工作，落实河长、湖长确定的任务，定期向河长、湖长报告有关情况；
（二）协调建立部门联动机制，督促相关部门落实工作任务，协助河长、湖长协调处理跨行政区域上下游、左右岸水域管理、保护和治理工作；
（三）加强协调调度和分办督办，组织开展专项治理工作，会同有关责任单位按照流域、区域梳理问题清单，督促相关责任主体落实整改，实行问题清单销号管理；
（四）组织开展河长制湖长制工作年度考核、表彰评选，负责拟定河长制湖长制相关制度，组织编制一河一策、一湖一策方案；
（五）开展河长制湖长制相关宣传培训等工作；
（六）总河长、副总河长、总湖长、副总湖长或者河长、湖长交办的其他任务。
县级以上人民政府应当为本级河长制湖长制工作机构配备必要的人员，河长制湖长制工作经费列入本级财政预算。
分项义务 · 「县级以上人民政府应当设立河长制湖长制工作机构，主要负责河长制湖长制工作的组织协调、调度督导、检查考核等具体工作，履行下列职责：」
-/
def check_87b30ca91a15_16 := review .obligation 6
theorem rule_87b30ca91a15_16 (xs : List Item) :
    check_87b30ca91a15_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_87b30ca91a15_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_87b30ca91a15_16 (List.replicate 6 .yes) = .clear := by decide
example : check_87b30ca91a15_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_87b30ca91a15_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第二条　本省行政区域内的家畜屠宰及其监督管理活动，适用本条例。
本条例所称家畜，是指人工饲养的猪、牛、羊。
本条例所称家畜产品，是指家畜屠宰后未经加工的胴体、肉、脂、脏器、血液、骨、头、蹄、皮、尾等。
地域和事项 · 「本省行政区域内的家畜屠宰及其监督管理活动，适用本条例。」
-/
def domain_8049c53ef6ec_2 : Domain := ⟨"江西省", "", "的家畜屠宰及其监督管理活动", false⟩
def check_8049c53ef6ec_2 := route domain_8049c53ef6ec_2
theorem rule_8049c53ef6ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8049c53ef6ec_2 p c fact other = .included ↔ territory domain_8049c53ef6ec_2 p c ∧
    fact domain_8049c53ef6ec_2.subject = .yes ∧ (domain_8049c53ef6ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8049c53ef6ec_2 p c fact other
example : check_8049c53ef6ec_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_8049c53ef6ec_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8049c53ef6ec_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文
第二条　在本省行政区域内居留和从事各项活动的少数民族公民和组织，其合法权益的保障，适用本条例。
地域和事项 · 「在本省行政区域内居留和从事各项活动的少数民族公民和组织，其合法权益的保障，适用本条例。」
-/
def domain_6cb481994a2c_2 : Domain := ⟨"江西省", "", "居留和从事各项活动的少数民族公民和组织，其合法权益的保障", false⟩
def check_6cb481994a2c_2 := route domain_6cb481994a2c_2
theorem rule_6cb481994a2c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6cb481994a2c_2 p c fact other = .included ↔ territory domain_6cb481994a2c_2 p c ∧
    fact domain_6cb481994a2c_2.subject = .yes ∧ (domain_6cb481994a2c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6cb481994a2c_2 p c fact other
example : check_6cb481994a2c_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_6cb481994a2c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6cb481994a2c_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文
第二条　本省行政区域内促进就业及其相关管理服务活动，适用本条例。
地域和事项 · 「本省行政区域内促进就业及其相关管理服务活动，适用本条例。」
-/
def domain_57e3d3b5b0ff_2 : Domain := ⟨"江西省", "", "促进就业及其相关管理服务活动", false⟩
def check_57e3d3b5b0ff_2 := route domain_57e3d3b5b0ff_2
theorem rule_57e3d3b5b0ff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57e3d3b5b0ff_2 p c fact other = .included ↔ territory domain_57e3d3b5b0ff_2 p c ∧
    fact domain_57e3d3b5b0ff_2.subject = .yes ∧ (domain_57e3d3b5b0ff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57e3d3b5b0ff_2 p c fact other
example : check_57e3d3b5b0ff_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_57e3d3b5b0ff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57e3d3b5b0ff_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文
第十六条　处理决定书应当载明下列事项：
（一）双方当事人的名称，法定代表人或委托代理人的姓名、职务；
（二）山林权属争议的来由；
（三）处理决定所依据的事实、理由和适用的法律、法规及行政规章；
（四）处理决定的内容，并附四至地形图；
（五）不服处理决定的起诉期限；
（六）作出处理决定的人民政府的印章。
分项义务 · 「处理决定书应当载明下列事项：」
-/
def check_a044e6e804ab_16 := review .obligation 6
theorem rule_a044e6e804ab_16 (xs : List Item) :
    check_a044e6e804ab_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a044e6e804ab_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a044e6e804ab_16 (List.replicate 6 .yes) = .clear := by decide
example : check_a044e6e804ab_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_a044e6e804ab_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文
第二条　本省行政区域内平安建设及其相关监督管理活动，适用本条例。
本条例所称平安建设，是指组织和动员全社会力量，加强和创新社会治理，依法防范社会风险，化解矛盾纠纷，维护社会秩序，预防和减少违法犯罪，防止和减少安全生产事故，提高社会治理水平，构建共建共治共享格局，保障国家安全、社会安定和人民安宁。
地域和事项 · 「本省行政区域内平安建设及其相关监督管理活动，适用本条例。」
-/
def domain_27be0a16f300_2 : Domain := ⟨"江西省", "", "平安建设及其相关监督管理活动", false⟩
def check_27be0a16f300_2 := route domain_27be0a16f300_2
theorem rule_27be0a16f300_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27be0a16f300_2 p c fact other = .included ↔ territory domain_27be0a16f300_2 p c ∧
    fact domain_27be0a16f300_2.subject = .yes ∧ (domain_27be0a16f300_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27be0a16f300_2 p c fact other
example : check_27be0a16f300_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_27be0a16f300_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27be0a16f300_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文
第十一条　省、设区的市、县（市、区）、乡镇（街道）应当设立平安建设统筹协调机构（以下简称统筹协调机构），负责统筹协调本辖区内的平安建设工作。统筹协调机构可以根据平安建设工作需要，设立若干由相关职能部门牵头的专项组，统筹做好平安建设重点工作。
统筹协调机构履行下列职责：
（一）贯彻落实党中央、国务院关于平安建设的决策部署和党委政府的工作要求；
（二）组织、指导实施平安建设相关法律、法规；
（三）掌握平安建设动态，定期分析平安建设形势，总结和推广平安建设经验；
（四）研究拟订本辖区内有关平安建设的政策、措施；
（五）组织平安建设工作、协调解决平安建设中遇到的重大事项和问题；
（六）组织开展平安建设领导责任制和目标管理责任制落实、督导考核、表彰奖励等工作；
（七）处理协调平安建设其他工作。
统筹协调机构下设办公室，负责统筹协调机构日常工作，具体工作职责由统筹协调机构确定。
分项义务 · 「统筹协调机构履行下列职责：」
-/
def check_27be0a16f300_11 := review .obligation 7
theorem rule_27be0a16f300_11 (xs : List Item) :
    check_27be0a16f300_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_27be0a16f300_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_27be0a16f300_11 (List.replicate 7 .yes) = .clear := by decide
example : check_27be0a16f300_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_27be0a16f300_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文
第二条　本省行政区域内广播电视机构的设立，广播电视传输覆盖网的建设，以及广播电视节目的采编、制作、播放、接收、传输等活动，适用本条例。
地域和事项 · 「本省行政区域内广播电视机构的设立，广播电视传输覆盖网的建设，以及广播电视节目的采编、制作、播放、接收、传输等活动，适用本条例。」
-/
def domain_3c7c0a43d31e_2 : Domain := ⟨"江西省", "", "广播电视机构的设立，广播电视传输覆盖网的建设，以及广播电视节目的采编、制作、播放、接收、传输等活动", false⟩
def check_3c7c0a43d31e_2 := route domain_3c7c0a43d31e_2
theorem rule_3c7c0a43d31e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c7c0a43d31e_2 p c fact other = .included ↔ territory domain_3c7c0a43d31e_2 p c ∧
    fact domain_3c7c0a43d31e_2.subject = .yes ∧ (domain_3c7c0a43d31e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c7c0a43d31e_2 p c fact other
example : check_3c7c0a43d31e_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3c7c0a43d31e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c7c0a43d31e_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文
第二十四条　开发区管理机构依法履行下列职责：
（一）负责组织实施省开发区总体发展规划、设区的市开发区发展规划和政策措施，编制本开发区发展规划等相关规划；
（二）健全招商引资制度，创新招商引资方式，提升招商引资工作专业化水平；
（三）制定创新创业政策，搭建招才引智平台，加强创新资源集聚，构建创新创业服务体系；
（四）依法对开发区权限范围内的投资项目进行审批、核准、备案；
（五）协调落实区域内基础设施和公共服务设施的建设和管理；
（六）引导、保障开发区内的企业依法自主经营，协调解决企业发展中存在的难题；
（七）法律、法规或者县级以上人民政府赋予的其他职责。
鼓励开发区推行政企分开、政资分开，实行管理机构与运营企业分离的制度。
分项义务 · 「开发区管理机构依法履行下列职责：」
-/
def check_6acfc96cd556_24 := review .obligation 7
theorem rule_6acfc96cd556_24 (xs : List Item) :
    check_6acfc96cd556_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6acfc96cd556_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6acfc96cd556_24 (List.replicate 7 .yes) = .clear := by decide
example : check_6acfc96cd556_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_6acfc96cd556_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文
第二条　本条例适用于本省行政区域内的机关、团体、企业(包括外商投资企业、私营企业，下同)事业单位、基层群众自治组织和公民。
地域和事项 · 「本条例适用于本省行政区域内的机关、团体、企业(包括外商投资企业、私营企业，下同)事业单位、基层群众自治组织和公民。」
-/
def domain_b1f4b07838ae_2 : Domain := ⟨"江西省", "", "的机关、团体、企业(包括外商投资企业、私营企业，下同)事业单位、基层群众自治组织和公民", false⟩
def check_b1f4b07838ae_2 := route domain_b1f4b07838ae_2
theorem rule_b1f4b07838ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1f4b07838ae_2 p c fact other = .included ↔ territory domain_b1f4b07838ae_2 p c ∧
    fact domain_b1f4b07838ae_2.subject = .yes ∧ (domain_b1f4b07838ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1f4b07838ae_2 p c fact other
example : check_b1f4b07838ae_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b1f4b07838ae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1f4b07838ae_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第二条　在本省行政区域内为了公共利益的需要征收农民集体所有的土地的，适用本办法。
地域和事项 · 「在本省行政区域内为了公共利益的需要征收农民集体所有的土地的，适用本办法。」
-/
def domain_d6a105acbdd2_2 : Domain := ⟨"江西省", "", "为了公共利益的需要征收农民集体所有的土地的", false⟩
def check_d6a105acbdd2_2 := route domain_d6a105acbdd2_2
theorem rule_d6a105acbdd2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d6a105acbdd2_2 p c fact other = .included ↔ territory domain_d6a105acbdd2_2 p c ∧
    fact domain_d6a105acbdd2_2.subject = .yes ∧ (domain_d6a105acbdd2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d6a105acbdd2_2 p c fact other
example : check_d6a105acbdd2_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d6a105acbdd2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d6a105acbdd2_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文
第十二条　志愿者应当履行下列义务：
(一)履行志愿服务承诺或者协议约定的义务；
(二)服从志愿服务组织管理，维护志愿服务组织以及志愿者的形象和声誉；
(三)尊重志愿服务对象，维护志愿服务对象的合法权益，不得向志愿服务对象收取或者变相收取报酬；
(四)保守在志愿服务活动过程中获悉的国家秘密、商业秘密，不得泄露个人隐私和其他依法受保护的信息；
(五)因故不能参加或者完成志愿服务活动的，应当及时告知志愿服务组织或者志愿服务对象；
(六)法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_d543a621503f_12 := review .obligation 6
theorem rule_d543a621503f_12 (xs : List Item) :
    check_d543a621503f_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d543a621503f_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d543a621503f_12 (List.replicate 6 .yes) = .clear := by decide
example : check_d543a621503f_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_d543a621503f_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文
第十五条　志愿服务组织应当履行下列职责：
(一)制定、完善志愿服务工作制度和计划；
(二)依照章程和宗旨，组织实施志愿服务活动；
(三)依法筹集、管理和使用志愿服务活动的资金、物资等；
(四)招募、登记、培训、管理志愿者，并做好志愿者的注册等工作；
(五)加强志愿服务的安全教育，维护志愿者合法权益，为志愿者开展志愿服务活动提供必要的信息、工作条件与安全保障；
(六)如实记录志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等信息，建立和完善志愿服务档案，并为志愿者无偿、如实、及时出具志愿服务记录证明；
(七)不得泄露志愿者、志愿服务对象的个人隐私和其他依法受保护的信息；
(八)法律、法规规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_d543a621503f_15 := review .obligation 8
theorem rule_d543a621503f_15 (xs : List Item) :
    check_d543a621503f_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d543a621503f_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d543a621503f_15 (List.replicate 8 .yes) = .clear := by decide
example : check_d543a621503f_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_d543a621503f_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文
第二十一条　志愿者、志愿服务组织、志愿服务对象之间可以根据需要订立协议，明确当事人的权利和义务，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等。
有下列情形之一的，志愿者、志愿服务组织和志愿服务对象之间应当签订书面协议：
(一)参加应急救援、传染病防控等可能发生人身危险的志愿服务活动的；
(二)开展涉外志愿服务活动的；
(三)志愿服务期限在一个月以上的；
(四)为大型活动提供志愿服务的；
(五)组织志愿者在本行政区域外开展志愿服务活动的；
(六)志愿者、志愿服务组织、志愿服务对象任何一方要求签订书面协议的。
省人民政府民政主管部门应当制定书面协议示范文本，为志愿服务协议签订提供指导。
列举情形之一 · 「有下列情形之一的，志愿者、志愿服务组织和志愿服务对象之间应当签订书面协议：」
-/
def check_d543a621503f_21 := review .alternative 6
theorem rule_d543a621503f_21 (xs : List Item) :
    check_d543a621503f_21 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_d543a621503f_21 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_d543a621503f_21 (List.replicate 6 .no) = .clear := by decide
example : check_d543a621503f_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_d543a621503f_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文
第八条　各级科学技术主管部门履行下列职责：
（一）对技术市场的法律、法规和政策的执行情况进行监督；
（二）承办技术合同的认定登记工作；
（三）负责技术市场行政执法监督，依法查处技术贸易活动中的违法行为；
（四）技术市场的其他管理工作。
分项义务 · 「各级科学技术主管部门履行下列职责：」
-/
def check_36dcc2842532_8 := review .obligation 4
theorem rule_36dcc2842532_8 (xs : List Item) :
    check_36dcc2842532_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_36dcc2842532_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_36dcc2842532_8 (List.replicate 4 .yes) = .clear := by decide
example : check_36dcc2842532_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_36dcc2842532_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文
第二条　在本省行政区域内从事预防和减轻干旱灾害的活动，适用本条例。
本条例所称干旱灾害，是指由于降水减少、水工程供水不足引起的用水短缺，并对生活、生产和生态造成危害的事件。
干旱灾害按照区域耕地和作物受旱的面积与程度以及因干旱导致饮水困难人口的数量，分为轻度干旱、中度干旱、严重干旱、特大干旱四级。
地域和事项 · 「在本省行政区域内从事预防和减轻干旱灾害的活动，适用本条例。」
-/
def domain_71cb889bf1d7_2 : Domain := ⟨"江西省", "", "从事预防和减轻干旱灾害的活动", false⟩
def check_71cb889bf1d7_2 := route domain_71cb889bf1d7_2
theorem rule_71cb889bf1d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_71cb889bf1d7_2 p c fact other = .included ↔ territory domain_71cb889bf1d7_2 p c ∧
    fact domain_71cb889bf1d7_2.subject = .yes ∧ (domain_71cb889bf1d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_71cb889bf1d7_2 p c fact other
example : check_71cb889bf1d7_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_71cb889bf1d7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_71cb889bf1d7_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文
第十七条　执收单位应当履行下列职责：
（一）按照规定编制本单位政府非税收入年度预算表，并报送本级财政主管部门；
（二）向社会公布由本单位负责执收的政府非税收入项目、范围、对象、标准、期限、程序、依据、执收方式以及监督举报电话；
（三）按照规定的项目、范围、对象、标准、期限和程序及时、足额执收政府非税收入；
（四）及时将政府非税收入全额缴入国库或者政府非税收入财政专户；
（五）记录、汇总、核对执收情况，并定期报送本级财政主管部门；
（六）执行政府非税收入管理的其他有关规定。
有关单位、个人应当配合执收单位依法执收，不得阻挠。
分项义务 · 「执收单位应当履行下列职责：」
-/
def check_1034aad14dff_17 := review .obligation 6
theorem rule_1034aad14dff_17 (xs : List Item) :
    check_1034aad14dff_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1034aad14dff_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1034aad14dff_17 (List.replicate 6 .yes) = .clear := by decide
example : check_1034aad14dff_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_1034aad14dff_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文
第二十九条　政府非税收入有下列情形之一的，应当办理退付：
（一）违法执收的；
（二）发生技术性差错需要退付的；
（三）经财政主管部门核准的其他退付款项。
省人民政府财政主管部门应当会同有关部门和单位按照国家、省有关规定制定政府非税收入退付的具体管理办法。
列举情形之一 · 「政府非税收入有下列情形之一的，应当办理退付：」
-/
def check_1034aad14dff_29 := review .alternative 3
theorem rule_1034aad14dff_29 (xs : List Item) :
    check_1034aad14dff_29 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_1034aad14dff_29 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_1034aad14dff_29 (List.replicate 3 .no) = .clear := by decide
example : check_1034aad14dff_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_1034aad14dff_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文
第二条　本省行政区域内数据应用，以及相关的数据管理、安全保护、数据要素市场培育等活动，适用本条例。
地域和事项 · 「本省行政区域内数据应用，以及相关的数据管理、安全保护、数据要素市场培育等活动，适用本条例。」
-/
def domain_bd71bb2d39e5_2 : Domain := ⟨"江西省", "", "数据应用，以及相关的数据管理、安全保护、数据要素市场培育等活动", false⟩
def check_bd71bb2d39e5_2 := route domain_bd71bb2d39e5_2
theorem rule_bd71bb2d39e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd71bb2d39e5_2 p c fact other = .included ↔ territory domain_bd71bb2d39e5_2 p c ∧
    fact domain_bd71bb2d39e5_2.subject = .yes ∧ (domain_bd71bb2d39e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd71bb2d39e5_2 p c fact other
example : check_bd71bb2d39e5_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_bd71bb2d39e5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd71bb2d39e5_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文
第十四条　政务部门和公共服务机构收集数据应当符合下列要求：
（一）为依法履行公共管理职责或者提供公共服务所必需，且收集数据的种类和范围与其履行的公共管理职责或者提供的公共服务范围相适应；
（二）可以通过共享方式获取的数据，不得通过其他方式重复收集；
（三）自然人数据以有效身份证件号码作为标识进行收集，法人、非法人组织数据以统一社会信用代码作为标识进行收集，自然资源和空间地理数据以地理编码作为标识进行收集；
（四）收集的方式和程序符合法律、法规相关规定。
分项义务 · 「政务部门和公共服务机构收集数据应当符合下列要求：」
-/
def check_bd71bb2d39e5_14 := review .obligation 4
theorem rule_bd71bb2d39e5_14 (xs : List Item) :
    check_bd71bb2d39e5_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bd71bb2d39e5_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bd71bb2d39e5_14 (List.replicate 4 .yes) = .clear := by decide
example : check_bd71bb2d39e5_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_bd71bb2d39e5_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第二条　本省行政区域内编制旅游规划、保护和开发利用旅游资源、从事旅游经营与服务、开展旅游活动、实施旅游监督管理，适用本条例。
地域和事项 · 「本省行政区域内编制旅游规划、保护和开发利用旅游资源、从事旅游经营与服务、开展旅游活动、实施旅游监督管理，适用本条例。」
-/
def domain_d2e73a7c2a80_2 : Domain := ⟨"江西省", "", "编制旅游规划、保护和开发利用旅游资源、从事旅游经营与服务、开展旅游活动、实施旅游监督管理", false⟩
def check_d2e73a7c2a80_2 := route domain_d2e73a7c2a80_2
theorem rule_d2e73a7c2a80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2e73a7c2a80_2 p c fact other = .included ↔ territory domain_d2e73a7c2a80_2 p c ∧
    fact domain_d2e73a7c2a80_2.subject = .yes ∧ (domain_d2e73a7c2a80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2e73a7c2a80_2 p c fact other
example : check_d2e73a7c2a80_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d2e73a7c2a80_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2e73a7c2a80_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第十条　旅游者在旅游活动中应当履行下列义务：
（一）遵守法律、法规、规章、社会公共秩序和社会公德，尊重旅游地的文化传统、风俗习惯和宗教信仰；
（二）遵守交通、卫生、安全等旅游管理规定；
（三）爱护名胜古迹、文物和旅游设施；
（四）与旅游经营者发生纠纷维护自身权益时，不得干扰正常的旅游经营活动；
（五）遇到不可抗力和突发事件时，对有关部门、机构或者旅游经营者采取的安全防范和应急处置措施，予以协助和配合；
（六）法律、法规规定或者旅游合同约定的其他义务。
出境旅游者不得在境外非法滞留，随团出境的旅游者不得擅自分团、脱团。
分项义务 · 「旅游者在旅游活动中应当履行下列义务：」
-/
def check_d2e73a7c2a80_10 := review .obligation 6
theorem rule_d2e73a7c2a80_10 (xs : List Item) :
    check_d2e73a7c2a80_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d2e73a7c2a80_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d2e73a7c2a80_10 (List.replicate 6 .yes) = .clear := by decide
example : check_d2e73a7c2a80_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_d2e73a7c2a80_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第三十八条　本省旅行社委托其他旅行社代理销售包价旅游产品，或者接受其他旅行社的委托代理销售包价旅游产品，应当遵守下列规范：
（一）签订委托代理合同，就委托代理销售包价旅游产品事项的内容、形式、代理费及其支付、双方的权利和义务、违约责任、投诉受理机制、应急处置程序等作出约定；
（二）按照本省有关规定向其市场主体登记注册地的县（市、区）文化和旅游主管部门办理委托代理合同备案；
（三）向旅游者明示委托代理关系，并按照国家和本省有关规定向旅游者做好有关事项的提示、告知；
（四）代理社与旅游者订立包价旅游合同、收取旅游费用的，应当使用委托社的合同和印章，出具委托社的发票，并在包价旅游合同中载明委托社和代理社的基本信息。
分项义务 · 「本省旅行社委托其他旅行社代理销售包价旅游产品，或者接受其他旅行社的委托代理销售包价旅游产品，应当遵守下列规范：」
-/
def check_d2e73a7c2a80_38 := review .obligation 4
theorem rule_d2e73a7c2a80_38 (xs : List Item) :
    check_d2e73a7c2a80_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d2e73a7c2a80_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d2e73a7c2a80_38 (List.replicate 4 .yes) = .clear := by decide
example : check_d2e73a7c2a80_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_d2e73a7c2a80_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文
第十八条　无障碍设施所有权人或者管理人应当加强对无障碍设施的维护和管理，保障其功能正常和使用安全。所有权人、管理人和使用人之间有约定的，由约定的责任人负责维护和管理。
任何单位和个人不得擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施。禁止实施下列行为：
（一）在人行道、公共建筑、公共场所和公共交通设施的无障碍出入口设置隔离墩、阻拦桩、阻拦链等障碍物妨碍正常通行；
（二）在盲道上设置电线杆、配电箱、垃圾箱等障碍物；
（三）在盲道、无障碍通道等无障碍设施上停放车辆、摆设摊点等；
（四）擅自关闭、占用公共场所的无障碍卫生间和破坏无障碍扶手、呼叫装置；
（五）法律、法规规定的其他禁止行为。
县级以上人民政府与城市管理有关的部门在开展日常巡查和专项监督中，发现盲道、无障碍坡道等无障碍设施损毁或者无法正常使用的，应当及时通知无障碍设施所有权人或者管理人履行维护管理责任，并跟踪督办；发现无障碍设施被非法占用或者擅自改变用途的，应当依法予以纠正；不属于本部门职责范围的，应当及时联系相关执法部门处理。
分项禁止 · 「禁止实施下列行为：」
-/
def check_5a223fca4f85_18 := review .prohibition 5
theorem rule_5a223fca4f85_18 (xs : List Item) :
    check_5a223fca4f85_18 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_5a223fca4f85_18 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_5a223fca4f85_18 (List.replicate 5 .no) = .clear := by decide
example : check_5a223fca4f85_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_5a223fca4f85_18 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文
第二十四条　公共服务场所为残疾人、老年人等有无障碍需求的社会成员提供无障碍服务，应当符合下列要求：
（一）在显著位置设置清晰、连续的无障碍设施指引标识；
（二）配备必要的轮椅、手写板等无障碍设备和辅助器具，设置低位服务台、提供辅助器具租借服务；
（三）提供线上办理等便利服务，涉及医疗健康、社会保障、金融业务、生活缴费、交通出行等服务事项的，应当保留现场指导、人工办理等传统服务方式；
（四）提供语音、文字提示、盲文等信息交流服务，为视力残疾人提供人工引导、陪同办理等服务。
分项义务 · 「公共服务场所为残疾人、老年人等有无障碍需求的社会成员提供无障碍服务，应当符合下列要求：」
-/
def check_5a223fca4f85_24 := review .obligation 4
theorem rule_5a223fca4f85_24 (xs : List Item) :
    check_5a223fca4f85_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5a223fca4f85_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5a223fca4f85_24 (List.replicate 4 .yes) = .clear := by decide
example : check_5a223fca4f85_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_5a223fca4f85_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文
第四十二条　有下列情形之一的，应当征求残疾人、老年人代表以及残疾人联合会、依法设立的老年人组织的意见：
（一）制定或者修改涉及无障碍环境建设的地方性法规、政府规章和其他规范性文件；
（二）制定或者修改涉及无障碍环境建设的标准和规划；
（三）制定无障碍设施改造计划；
（四）第三方机构开展无障碍环境建设评估；
（五）法律、法规规定的其他情形。
意见建议采纳情况应当以适当形式予以反馈。
列举情形之一 · 「有下列情形之一的，应当征求残疾人、老年人代表以及残疾人联合会、依法设立的老年人组织的意见：」
-/
def check_5a223fca4f85_42 := review .alternative 5
theorem rule_5a223fca4f85_42 (xs : List Item) :
    check_5a223fca4f85_42 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_5a223fca4f85_42 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_5a223fca4f85_42 (List.replicate 5 .no) = .clear := by decide
example : check_5a223fca4f85_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_5a223fca4f85_42 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第四条　县级以上人民政府负责妇女儿童工作的机构，负责未成年人保护工作的组织、协调、指导、督促，依法履行下列职责：
（一）宣传贯彻落实有关未成年人保护的法律、法规，并对其实施情况进行督促；
（二）研究审议未成年人保护工作的重大事项，协调推进有关单位制定和实施未成年人保护的规划、政策、措施、标准；
（三）协调本行政区域内未成年人保护工作，指导有关单位的未成年人保护相关工作；
（四）建立完善未成年人保护工作制度；
（五）督促有关部门及时处理侵犯未成年人合法权益行为的投诉、检举、控告；
（六）总结、推广未成年人保护工作经验，组织开展统计监测、评估、宣传教育等相关工作；
（七）履行与未成年人保护工作有关的其他职责。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构，负责未成年人保护工作的组织、协调、指导、督促，依法履行下列职责：」
-/
def check_83579ad42747_4 := review .obligation 7
theorem rule_83579ad42747_4 (xs : List Item) :
    check_83579ad42747_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_83579ad42747_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_83579ad42747_4 (List.replicate 7 .yes) = .clear := by decide
example : check_83579ad42747_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_83579ad42747_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第二十四条　学校、幼儿园及其教职员工应当遵守法律、法规和职业道德规范，尊重未成年人的人格尊严，不得实施下列行为：
（一）对未成年人实施恐吓、侮辱、歧视、体罚、变相体罚或者其他侵犯人身权利的行为；
（二）违反国家规定向未成年人收取费用；
（三）向未成年人及其父母或者其他监护人索要或者变相索要礼品和财物；
（四）以牟取利益为目的，向未成年人推销或者要求、指定未成年人购买特定教辅材料或者其他商品、服务；
（五）组织、要求未成年人参加校外有偿补课，或者与校外机构、个人合作向未成年人提供其他有偿学科类培训服务；
（六）组织、要求未成年人参加商业性活动或者与其年龄、身心健康不相适应的其他活动；
（七）其他侵害未成年人合法权益的行为。
分项禁止 · 「学校、幼儿园及其教职员工应当遵守法律、法规和职业道德规范，尊重未成年人的人格尊严，不得实施下列行为：」
-/
def check_83579ad42747_24 := review .prohibition 7
theorem rule_83579ad42747_24 (xs : List Item) :
    check_83579ad42747_24 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_83579ad42747_24 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_83579ad42747_24 (List.replicate 7 .no) = .clear := by decide
example : check_83579ad42747_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_83579ad42747_24 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文
第二十二条　机动车环保检验机构应当遵守下列规定：
（一）公开检验资格、检验制度、检验程序、检验方法、污染物排放限值、收费标准、监督投诉电话；
（二）按照规定的检验方法、技术规范进行检验，出具真实、准确的检验报告；
（三）按照规定向所在地的县（市、区）生态环境主管部门报送机动车环保检验数据；
（四）执行省人民政府发展改革、财政主管部门核定的机动车排气污染检验收费标准；
（五）建立机动车环保检验档案，并按规定保存；
（六）不得以任何形式经营或者参与经营机动车排气污染维修、治理业务。
分项义务 · 「机动车环保检验机构应当遵守下列规定：」
-/
def check_3ba297b75882_22 := review .obligation 6
theorem rule_3ba297b75882_22 (xs : List Item) :
    check_3ba297b75882_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3ba297b75882_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3ba297b75882_22 (List.replicate 6 .yes) = .clear := by decide
example : check_3ba297b75882_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_3ba297b75882_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文
第三十一条　县级以上生态环境主管部门应当履行下列职责：
（一）按照大气污染防治法律、法规的规定和标准，组织制定、实施机动车排气污染防治方案；
（二）组织开展机动车排气污染防治行政执法活动；
（三）法律、法规规定的其他相关职责。
分项义务 · 「县级以上生态环境主管部门应当履行下列职责：」
-/
def check_3ba297b75882_31 := review .obligation 3
theorem rule_3ba297b75882_31 (xs : List Item) :
    check_3ba297b75882_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3ba297b75882_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3ba297b75882_31 (List.replicate 3 .yes) = .clear := by decide
example : check_3ba297b75882_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_3ba297b75882_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第八条　村民委员会换届选举期间，县（市、区）和乡、民族乡、镇应当成立村民委员会选举工作指导小组，指导本行政区域内村民委员会换届选举工作。村民委员会选举工作指导小组履行下列职责：
（一）宣传贯彻有关选举工作的法律、法规和政策；
（二）制定选举工作方案和选举突发事件应急预案；
（三）布置、指导和监督选举工作，引导村民依法进行选举；
（四）培训选举工作人员；
（五）受理选举工作中的有关申诉和举报；
（六）总结、交流选举工作经验；
（七）办理选举工作中的其他事项。
分项义务 · 「村民委员会选举工作指导小组履行下列职责：」
-/
def check_996a48c15d98_8 := review .obligation 7
theorem rule_996a48c15d98_8 (xs : List Item) :
    check_996a48c15d98_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_996a48c15d98_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_996a48c15d98_8 (List.replicate 7 .yes) = .clear := by decide
example : check_996a48c15d98_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_996a48c15d98_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第十条　村民选举委员会在县（市、区）和乡、民族乡、镇村民委员会选举工作指导小组的指导下，履行下列职责：
（一）开展宣传动员工作，对有选举权和被选举权的村民告知选举事项，并解答有关选举的询问；
（二）制定本村选举工作实施方案；
（三）确定选举工作人员；
（四）登记、审核并公布参加选举的村民名单；
（五）组织村民提名村民委员会成员候选人，审查候选人资格并公布正式候选人名单；
（六）确定并公布选举的具体时间、地点和投票方式、方法；
（七）主持选举大会，组织投票选举，公布选举结果；
（八）受理村民的申诉和举报；
（九）主持村民委员会的工作移交；
（十）总结、上报选举工作情况，建立选举工作档案；
（十一）办理选举工作中的其他事项。
村民选举委员会履行职责至上一届村民委员会完成工作移交时止。
分项义务 · 「村民选举委员会在县（市、区）和乡、民族乡、镇村民委员会选举工作指导小组的指导下，履行下列职责：」
-/
def check_996a48c15d98_10 := review .obligation 11
theorem rule_996a48c15d98_10 (xs : List Item) :
    check_996a48c15d98_10 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_996a48c15d98_10 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_996a48c15d98_10 (List.replicate 11 .yes) = .clear := by decide
example : check_996a48c15d98_10 (List.replicate 11 .unknown) = .pending := by decide
example : check_996a48c15d98_10 (List.replicate 10 .no) = .wrongCount := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第三十五条　任何组织和个人不得有下列行为：
（一）以暴力、威胁、欺骗、诬告、诽谤等不正当手段妨碍登记参加选举的村民行使选举权、被选举权；
（二）直接或者指使他人用财物或者其他利益贿赂登记参加选举的村民、候选人或者选举工作人员；
（三）涂改、伪造选票，虚报选票数或者篡改选举结果；
（四）妨碍村民选举委员会和选举工作人员履行职责；
（五）对举报村民委员会选举中违法行为的村民进行打击、报复。
村民对前款所列行为有权向乡、民族乡、镇村民委员会选举工作指导小组，乡、民族乡、镇人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关主管部门举报，由乡、民族乡、镇人民政府或者县（市、区）人民政府负责调查并依法处理。
分项禁止 · 「任何组织和个人不得有下列行为：」
-/
def check_996a48c15d98_35 := review .prohibition 5
theorem rule_996a48c15d98_35 (xs : List Item) :
    check_996a48c15d98_35 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_996a48c15d98_35 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_996a48c15d98_35 (List.replicate 5 .no) = .clear := by decide
example : check_996a48c15d98_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_996a48c15d98_35 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第三十九条　村民委员会成员有下列情形之一的，其职务终止：
（一）丧失行为能力或者死亡的；
（二）被判处刑罚的；
（三）未经村民委员会同意，连续三个月不履行职责的；
（四）连续两次被村民会议或者村民代表会议民主评议不称职的。
终止村民委员会成员职务，村民委员会应当及时向全体村民公告。村民委员会不公告的，由乡、民族乡、镇人民政府督促村民委员会公告。
列举情形之一 · 「村民委员会成员有下列情形之一的，其职务终止：」
-/
def check_996a48c15d98_39 := review .alternative 4
theorem rule_996a48c15d98_39 (xs : List Item) :
    check_996a48c15d98_39 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_996a48c15d98_39 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_996a48c15d98_39 (List.replicate 4 .no) = .clear := by decide
example : check_996a48c15d98_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_996a48c15d98_39 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文
第五条　县级以上人民政府建设主管部门主管本行政区域内的村镇规划建设管理工作。
乡（镇）人民政府负责本行政区域内的村镇规划建设管理工作，履行下列职责：
（一）贯彻实施有关村镇规划建设管理方面的法律、法规和规章；
（二）组织村镇规划的编制、调整和实施，建立健全村镇规划建设管理档案；
（三）按照本条例的规定负责建设项目规划建设的审核、审批工作；
（四）负责村镇规划区内公共设施和村容镇貌的管理工作；
（五）依法查处违反村镇规划建设管理规定的行为。
村民委员会应当协助乡（镇）人民政府做好本村内村庄的规划建设管理工作。
分项义务 · 「乡（镇）人民政府负责本行政区域内的村镇规划建设管理工作，履行下列职责：」
-/
def check_c1bc5351dba3_5 := review .obligation 5
theorem rule_c1bc5351dba3_5 (xs : List Item) :
    check_c1bc5351dba3_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c1bc5351dba3_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c1bc5351dba3_5 (List.replicate 5 .yes) = .clear := by decide
example : check_c1bc5351dba3_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_c1bc5351dba3_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第二条　在本省行政区域内从事林木种质资源保护、林木品种选育以及林木种子生产经营和管理等活动，适用本条例。
本条例所称林木种子，是指林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「在本省行政区域内从事林木种质资源保护、林木品种选育以及林木种子生产经营和管理等活动，适用本条例。」
-/
def domain_061885a49bbc_2 : Domain := ⟨"江西省", "", "从事林木种质资源保护、林木品种选育以及林木种子生产经营和管理等活动", false⟩
def check_061885a49bbc_2 := route domain_061885a49bbc_2
theorem rule_061885a49bbc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_061885a49bbc_2 p c fact other = .included ↔ territory domain_061885a49bbc_2 p c ∧
    fact domain_061885a49bbc_2.subject = .yes ∧ (domain_061885a49bbc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_061885a49bbc_2 p c fact other
example : check_061885a49bbc_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_061885a49bbc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_061885a49bbc_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第四条　县级以上人民政府林业主管部门负责本行政区域内林木种子工作，履行下列职责：
（一）贯彻执行有关林木种子管理的法律、法规；
（二）组织实施林木种业发展规划和林木种子工程建设；
（三）保护和管理林木种质资源及新品种；
（四）组织林木品种的选育、引进、试验和林木良种繁育、推广；
（五）监督管理林木种子生产经营活动和林木种子质量；
（六）法律、法规规定的其他职责。
省、设区的市人民政府林业主管部门所属的林木种子管理机构，承担本行政区域内林木种子具体工作。县级人民政府林业主管部门可以由其所属的林木种子管理机构承担本行政区域内林木种子具体工作。
发展改革、财政、农业农村、自然资源、公安、商务、科学技术、生态环境、交通运输、人力资源和社会保障、教育、市场监督管理、海关等有关部门依照各自的职责，做好林木种子有关工作。
分项义务 · 「县级以上人民政府林业主管部门负责本行政区域内林木种子工作，履行下列职责：」
-/
def check_061885a49bbc_4 := review .obligation 6
theorem rule_061885a49bbc_4 (xs : List Item) :
    check_061885a49bbc_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_061885a49bbc_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_061885a49bbc_4 (List.replicate 6 .yes) = .clear := by decide
example : check_061885a49bbc_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_061885a49bbc_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文
第二条　在本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「在本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。」
-/
def domain_df63097d177b_2 : Domain := ⟨"江西省", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理活动", false⟩
def check_df63097d177b_2 := route domain_df63097d177b_2
theorem rule_df63097d177b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df63097d177b_2 p c fact other = .included ↔ territory domain_df63097d177b_2 p c ∧
    fact domain_df63097d177b_2.subject = .yes ∧ (domain_df63097d177b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df63097d177b_2 p c fact other
example : check_df63097d177b_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_df63097d177b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df63097d177b_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文
第九条　县级以上档案主管部门主管本行政区域内的档案工作，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）制定档案事业发展规划和档案工作制度规范，并组织实施；
（三）监督、指导档案工作，对有关法律、法规、规章和国家有关方针政策的实施情况进行监督检查，依法查处档案违法行为；
（四）协调、指导重大活动和突发事件档案工作；
（五）组织、指导档案信息化建设；
（六）组织、指导档案理论与科学技术研究、档案宣传教育、档案工作人员培训；
（七）法律、法规规定的其他职责。
分项义务 · 「县级以上档案主管部门主管本行政区域内的档案工作，依法履行下列职责：」
-/
def check_df63097d177b_9 := review .obligation 7
theorem rule_df63097d177b_9 (xs : List Item) :
    check_df63097d177b_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_df63097d177b_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_df63097d177b_9 (List.replicate 7 .yes) = .clear := by decide
example : check_df63097d177b_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_df63097d177b_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文
第十四条　国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：
（一）收集本馆分管范围内的档案；
（二）按照规定整理、保管档案；
（三）依法向社会开放档案，并采取各种形式研究、开发档案资源，为社会各方面利用档案资源提供服务；
（四）开展档案信息化建设；
（五）开展档案宣传教育，发挥爱国主义教育和历史文化教育功能；
（六）对档案移交进馆单位开展业务指导和咨询服务；
（七）法律、法规规定的其他职责。
部门档案馆和企业事业单位档案馆，参照前款规定依法履行相应职责。
分项义务 · 「国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：」
-/
def check_df63097d177b_14 := review .obligation 7
theorem rule_df63097d177b_14 (xs : List Item) :
    check_df63097d177b_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_df63097d177b_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_df63097d177b_14 (List.replicate 7 .yes) = .clear := by decide
example : check_df63097d177b_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_df63097d177b_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文
第二条　本省行政区域内森林公园的设立与规划、资源培育与保护、利用与管理，适用本条例。
本条例所称森林公园，是指以森林资源为依托，具有一定规模和质量的森林风景资源和环境条件，可供人们游览、休闲或者进行科学、文化、教育等活动，并按照法定程序申报批准划定的地域。
地域和事项 · 「本省行政区域内森林公园的设立与规划、资源培育与保护、利用与管理，适用本条例。」
-/
def domain_afc61c98027f_2 : Domain := ⟨"江西省", "", "森林公园的设立与规划、资源培育与保护、利用与管理", false⟩
def check_afc61c98027f_2 := route domain_afc61c98027f_2
theorem rule_afc61c98027f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_afc61c98027f_2 p c fact other = .included ↔ territory domain_afc61c98027f_2 p c ∧
    fact domain_afc61c98027f_2.subject = .yes ∧ (domain_afc61c98027f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_afc61c98027f_2 p c fact other
example : check_afc61c98027f_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_afc61c98027f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_afc61c98027f_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文
第十条　申请设立省级森林公园应当具备下列条件：
（一）符合全省森林公园发展规划；
（二）森林公园面积不少于四百公顷，但是，在城区和有特殊保护、开发价值的森林公园可以适当放宽面积限制；
（三）森林覆盖率在百分之七十以上；
（四）森林公园风景资源质量等级达到国家森林风景资源质量等级评定二级以上标准；
（五）森林、林木、林地权属清楚，界线明确；
（六）有相应的森林公园管理机构和技术、管理人员；
（七）法律、法规、规章规定的其他条件。
分项义务 · 「申请设立省级森林公园应当具备下列条件：」
-/
def check_afc61c98027f_10 := review .obligation 7
theorem rule_afc61c98027f_10 (xs : List Item) :
    check_afc61c98027f_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_afc61c98027f_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_afc61c98027f_10 (List.replicate 7 .yes) = .clear := by decide
example : check_afc61c98027f_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_afc61c98027f_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第七条　森林资源转让应当遵循下列原则：
（一）有利于保护、培育和合理利用森林资源；
（二）有利于保持水土、保护和改善生态环境；
（三）自愿、平等、公开、合法；
（四）不得将林地改为非林地；
（五）不得损害国家、集体和社会公共利益。
分项义务 · 「森林资源转让应当遵循下列原则：」
-/
def check_9b197cccc512_7 := review .obligation 5
theorem rule_9b197cccc512_7 (xs : List Item) :
    check_9b197cccc512_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9b197cccc512_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9b197cccc512_7 (List.replicate 5 .yes) = .clear := by decide
example : check_9b197cccc512_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_9b197cccc512_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第二条　本省行政区域内森林火灾的预防和扑救，适用本条例。
地域和事项 · 「本省行政区域内森林火灾的预防和扑救，适用本条例。」
-/
def domain_06fceebdb4c2_2 : Domain := ⟨"江西省", "", "森林火灾的预防和扑救", false⟩
def check_06fceebdb4c2_2 := route domain_06fceebdb4c2_2
theorem rule_06fceebdb4c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_06fceebdb4c2_2 p c fact other = .included ↔ territory domain_06fceebdb4c2_2 p c ∧
    fact domain_06fceebdb4c2_2.subject = .yes ∧ (domain_06fceebdb4c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_06fceebdb4c2_2 p c fact other
example : check_06fceebdb4c2_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_06fceebdb4c2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_06fceebdb4c2_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文
第二条　本省行政区域内武夷山国家公园的保护、建设和管理，适用本条例。
本条例所称的武夷山国家公园，是指武夷山国家公园江西片区，具体范围以国家公布的为准。
本条例所称的武夷山国家公园管理机构，是指武夷山国家公园江西片区管理机构。
地域和事项 · 「本省行政区域内武夷山国家公园的保护、建设和管理，适用本条例。」
-/
def domain_48e7f3ed55fa_2 : Domain := ⟨"江西省", "", "武夷山国家公园的保护、建设和管理", false⟩
def check_48e7f3ed55fa_2 := route domain_48e7f3ed55fa_2
theorem rule_48e7f3ed55fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48e7f3ed55fa_2 p c fact other = .included ↔ territory domain_48e7f3ed55fa_2 p c ∧
    fact domain_48e7f3ed55fa_2.subject = .yes ∧ (domain_48e7f3ed55fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48e7f3ed55fa_2 p c fact other
example : check_48e7f3ed55fa_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_48e7f3ed55fa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48e7f3ed55fa_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文
第二条　本省行政区域内促进民营经济发展工作，适用本条例。
地域和事项 · 「本省行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_5d38638ae8f6_2 : Domain := ⟨"江西省", "", "促进民营经济发展工作", false⟩
def check_5d38638ae8f6_2 := route domain_5d38638ae8f6_2
theorem rule_5d38638ae8f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d38638ae8f6_2 p c fact other = .included ↔ territory domain_5d38638ae8f6_2 p c ∧
    fact domain_5d38638ae8f6_2.subject = .yes ∧ (domain_5d38638ae8f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d38638ae8f6_2 p c fact other
example : check_5d38638ae8f6_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5d38638ae8f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d38638ae8f6_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文
第四十五条　推进内陆开放型经济试验区建设，搭建对外展示、交易、交流、合作平台，提供缴费、支付结算等便利，支持民营经济组织优先使用人民币进行跨境结算。鼓励、引导民营经济组织开拓国际市场，参与“一带一路”项目，依法开展境外投资、对外贸易、对外工程承包、对外劳务合作等跨国经营活动。
县级以上人民政府发展改革、商务、外事、司法行政等部门应当按照便利、高效、透明的原则，提升对境外投资公共服务水平，在民营经济组织开拓国际市场的服务和监管方面加强与税务、海关、金融管理、外汇管理等中央驻赣单位的协作，并履行下列职责：
（一）建立健全涉外法律服务机制，提供相关政策以及国际惯例的信息服务，提示民营经济组织风险防范事项；
（二）健全完善国际商事纠纷诉讼仲裁调解衔接机制，组织民营经济组织及其经营者参加对外贸易、境外投资、贸易摩擦应对、知识产权保护、贸易融资、信用保险、出口退税等方面的培训；
（三）监测进出口异动情况，指导和服务民营经济组织运用贸易救济措施保护产业安全；
（四）国家和本省规定的其他职责。
分项义务 · 「县级以上人民政府发展改革、商务、外事、司法行政等部门应当按照便利、高效、透明的原则，提升对境外投资公共服务水平，在民营经济组织开拓国际市场的服务和监管方面加强与税务、海关、金融管理、外汇管理等中央驻赣单位的协作，并履行下列职责：」
-/
def check_5d38638ae8f6_45 := review .obligation 4
theorem rule_5d38638ae8f6_45 (xs : List Item) :
    check_5d38638ae8f6_45 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5d38638ae8f6_45 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5d38638ae8f6_45 (List.replicate 4 .yes) = .clear := by decide
example : check_5d38638ae8f6_45 (List.replicate 4 .unknown) = .pending := by decide
example : check_5d38638ae8f6_45 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文
第二条　在本省行政区域内从事气候资源保护和利用活动，适用本条例。
本条例所称气候资源，是指能为人类活动提供可利用的气候要素中的物质、能量的总称，包括太阳能、风能、热量、降水、云水和大气成分等资源。
地域和事项 · 「在本省行政区域内从事气候资源保护和利用活动，适用本条例。」
-/
def domain_0e237a72c83b_2 : Domain := ⟨"江西省", "", "从事气候资源保护和利用活动", false⟩
def check_0e237a72c83b_2 := route domain_0e237a72c83b_2
theorem rule_0e237a72c83b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e237a72c83b_2 p c fact other = .included ↔ territory domain_0e237a72c83b_2 p c ∧
    fact domain_0e237a72c83b_2.subject = .yes ∧ (domain_0e237a72c83b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e237a72c83b_2 p c fact other
example : check_0e237a72c83b_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_0e237a72c83b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e237a72c83b_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文
第二条　在本省行政区域内从事气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指气象因素引发的自然灾害，包括暴雨（雪）、寒潮、大风、台风、低温、高温、干旱、雷电、冰雹、霜冻、连阴雨、大雾和霾等所造成的灾害。
水旱灾害、地质灾害、森林火灾、农业和林业有害生物等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「在本省行政区域内从事气象灾害防御活动，适用本条例。」
-/
def domain_161f3c56700e_2 : Domain := ⟨"江西省", "", "从事气象灾害防御活动", false⟩
def check_161f3c56700e_2 := route domain_161f3c56700e_2
theorem rule_161f3c56700e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_161f3c56700e_2 p c fact other = .included ↔ territory domain_161f3c56700e_2 p c ∧
    fact domain_161f3c56700e_2.subject = .yes ∧ (domain_161f3c56700e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_161f3c56700e_2 p c fact other
example : check_161f3c56700e_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_161f3c56700e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_161f3c56700e_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文
第九条　县级以上人民政府应当组织气象主管机构和有关部门对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展气象灾害普查，建立气象灾害信息数据库，按照气象灾害的种类进行气象灾害风险评估；根据气象灾害分布情况和气象灾害风险评估结论，划定和公告气象灾害易发区、重点防御区等气象灾害风险区域。
气象灾害风险评估应当包括下列内容：
（一）气象灾害历史、现状分析；
（二）气象灾害风险预估；
（三）预防或者减轻气象灾害影响的对策和措施；
（四）气象灾害风险评估结论。
县级以上气象主管机构应当按照国家有关规定，为气象灾害风险区域的建设工程和项目提供基础性气象资料和咨询服务。
气象灾害风险区域的建设工程和项目，应当根据其所属区域气象灾害的特点采取相应的防御措施。
分项义务 · 「气象灾害风险评估应当包括下列内容：」
-/
def check_161f3c56700e_9 := review .obligation 4
theorem rule_161f3c56700e_9 (xs : List Item) :
    check_161f3c56700e_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_161f3c56700e_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_161f3c56700e_9 (List.replicate 4 .yes) = .clear := by decide
example : check_161f3c56700e_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_161f3c56700e_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第二条　本条例适用于本省行政区域内水利工程的建设、管理和保护。
本条例所称水利工程，是指圩堤、水库、大坝、水闸、泵站、灌区渠道、水电站等在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程及其配套设施。
航运、城市供水、城市排水、污水处理、尾矿坝工程的建设、管理和保护，按照有关法律、法规的规定执行。
地域和事项 · 「本条例适用于本省行政区域内水利工程的建设、管理和保护。」
-/
def domain_1719c6a94816_2 : Domain := ⟨"江西省", "", "水利工程的建设、管理和保护", false⟩
def check_1719c6a94816_2 := route domain_1719c6a94816_2
theorem rule_1719c6a94816_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1719c6a94816_2 p c fact other = .included ↔ territory domain_1719c6a94816_2 p c ∧
    fact domain_1719c6a94816_2.subject = .yes ∧ (domain_1719c6a94816_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1719c6a94816_2 p c fact other
example : check_1719c6a94816_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_1719c6a94816_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1719c6a94816_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文
第二条　本省行政区域内的江河、湖泊、水库，以及其岛屿、港汊、滩涂、草洲、岸坡等水域和水域范围内相关场所的治安管理，适用本条例。
本条例所称的水域范围内相关场所，是指水域范围内的港口、码头、渡口、交易市场，固定平台等建筑设施和运动休闲娱乐等活动场所，以及法律、法规规定的其他场所。
地域和事项 · 「本省行政区域内的江河、湖泊、水库，以及其岛屿、港汊、滩涂、草洲、岸坡等水域和水域范围内相关场所的治安管理，适用本条例。」
-/
def domain_a45a8e9afb35_2 : Domain := ⟨"江西省", "", "的江河、湖泊、水库，以及其岛屿、港汊、滩涂、草洲、岸坡等水域和水域范围内相关场所的治安管理", false⟩
def check_a45a8e9afb35_2 := route domain_a45a8e9afb35_2
theorem rule_a45a8e9afb35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a45a8e9afb35_2 p c fact other = .included ↔ territory domain_a45a8e9afb35_2 p c ∧
    fact domain_a45a8e9afb35_2.subject = .yes ∧ (domain_a45a8e9afb35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a45a8e9afb35_2 p c fact other
example : check_a45a8e9afb35_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a45a8e9afb35_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a45a8e9afb35_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文
第二条　在本省行政区域内开发、利用、节约、保护和管理水资源，防治水害，适用本条例。
本条例所称水资源，包括地表水和地下水。
矿泉水、地热水的开发、利用、节约、保护和管理除适用本条例外，还应当适用矿产资源开发、利用、节约、保护和管理的相关法律、法规。
地域和事项 · 「在本省行政区域内开发、利用、节约、保护和管理水资源，防治水害，适用本条例。」
-/
def domain_a0bbe7789089_2 : Domain := ⟨"江西省", "", "开发、利用、节约、保护和管理水资源，防治水害", false⟩
def check_a0bbe7789089_2 := route domain_a0bbe7789089_2
theorem rule_a0bbe7789089_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0bbe7789089_2 p c fact other = .included ↔ territory domain_a0bbe7789089_2 p c ∧
    fact domain_a0bbe7789089_2.subject = .yes ∧ (domain_a0bbe7789089_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0bbe7789089_2 p c fact other
example : check_a0bbe7789089_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a0bbe7789089_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0bbe7789089_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文
第二十五条　水功能区内有下列情形之一的，有管辖权的水行政主管部门应当停止审批该水功能区内的新增取水和排污口，并及时报告有关人民政府和通报本级生态环境、自然资源主管部门，相关人民政府应当及时组织采取治理措施，并向社会公布：
（一）水功能区的重点污染物排放总量达到或者超过控制指标的；
（二）水功能区的水质未达到水域使用功能要求的；
（三）区域地下水位明显下降的；
（四）法律、法规规定的其他情形。
饮用水水源地重点污染物超标或者受到污染源威胁的，水行政主管部门应当及时通知取水单位采取相应的防范和处置措施，并向同级行业主管部门通报。
列举情形之一 · 「水功能区内有下列情形之一的，有管辖权的水行政主管部门应当停止审批该水功能区内的新增取水和排污口，并及时报告有关人民政府和通报本级生态环境、自然资源主管部门，相关人民政府应当及时组织采取治理措施，并向社会公布：」
-/
def check_a0bbe7789089_25 := review .alternative 4
theorem rule_a0bbe7789089_25 (xs : List Item) :
    check_a0bbe7789089_25 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a0bbe7789089_25 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a0bbe7789089_25 (List.replicate 4 .no) = .clear := by decide
example : check_a0bbe7789089_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_a0bbe7789089_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第六条　县级以上人民政府有关部门在河道采砂监督管理工作中依法履行下列职责：
（一）水行政主管部门具体负责河道采砂的管理和监督工作，编制河道采砂规划和年度河道采砂计划，实施采砂许可，查处非法采砂行为；
（二）公安机关负责依法打击河道采砂活动中的治安违法和犯罪行为，处置阻碍执行职务的违法行为和妨害公务的犯罪行为；
（三）交通运输主管部门负责采砂、运砂船舶的管理，依法打击证照不齐全的船舶从事采砂运砂作业、擅自设置码头、超载运输以及破坏航道通行条件等违法行为；
（四）船舶工业、标准化主管部门负责对采砂、运砂船舶建造的管理，依法查处违法建造采砂、运砂船舶的行为；
（五）应急管理部门负责组织河道采砂生产安全事故调查处理工作；
（六）农业农村主管部门负责对因河道采砂作业破坏水生生物资源和环境行为的防范、修复措施的监督管理。
非法采砂、破坏性采砂造成砂石资源破坏的价值认定，按照国家有关规定执行。
县级以上人民政府林业、生态环境等其他有关主管部门在各自职责范围内，依照相关法律、法规规定履行河道采砂监督管理职责。
分项义务 · 「县级以上人民政府有关部门在河道采砂监督管理工作中依法履行下列职责：」
-/
def check_7414f8ad09ff_6 := review .obligation 6
theorem rule_7414f8ad09ff_6 (xs : List Item) :
    check_7414f8ad09ff_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7414f8ad09ff_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7414f8ad09ff_6 (List.replicate 6 .yes) = .clear := by decide
example : check_7414f8ad09ff_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_7414f8ad09ff_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第十一条　河道采砂规划应当包括下列内容：
（一）砂石砂质、分布、储量和可利用砂石总量；
（二）可采区、保留区、禁采区；
（三）可采期、禁采期；
（四）年度河道砂石开采总量、开采范围和最低控制开采高程；
（五）可采区内采砂船舶（机具）数量及采砂设备功率、开采方式；
（六）堆砂场、卸砂点控制数量和布局；
（七）弃料堆放地点、处理方式和现场清理要求；
（八）采砂影响分析评价。
前款第五项所指采砂设备功率：在鄱阳湖采砂的，采砂设备功率不得超过四千千瓦；在赣江、抚河干流采砂的，采砂设备功率不得超过七百五十千瓦；在其他河道采砂的，采砂设备功率不得超过三百千瓦。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_7414f8ad09ff_11 := review .obligation 8
theorem rule_7414f8ad09ff_11 (xs : List Item) :
    check_7414f8ad09ff_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7414f8ad09ff_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7414f8ad09ff_11 (List.replicate 8 .yes) = .clear := by decide
example : check_7414f8ad09ff_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_7414f8ad09ff_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第十六条　对本行政区域内拟开采的采区，设区的市、县（市、区）人民政府水行政主管部门应当根据年度河道采砂计划，制定采砂实施方案，经本级人民政府同意后，按照河道管理权限，将采砂实施方案报上级人民政府水行政主管部门批准。
采砂实施方案应当包括下列内容：
（一）采区基本情况；
（二）许可方式、期限；
（三）采区现场监管方案；
（四）影响水生生物资源和环境的防范、修复措施；
（五）河道清理、修复方案；
（六）社会稳定风险评估报告；
（七）采砂船舶（机具）数量及采砂设备功率；
（八）其他需要明确的事项。
分项义务 · 「采砂实施方案应当包括下列内容：」
-/
def check_7414f8ad09ff_16 := review .obligation 8
theorem rule_7414f8ad09ff_16 (xs : List Item) :
    check_7414f8ad09ff_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7414f8ad09ff_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7414f8ad09ff_16 (List.replicate 8 .yes) = .clear := by decide
example : check_7414f8ad09ff_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_7414f8ad09ff_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第三十二条　开采河道砂石应当遵守下列规定：
（一）按照河道采砂许可证确定的地点、范围、开采总量、采砂能力、作业方式和期限进行开采，逐日统计采砂量；
（二）服从有关部门的现场管理，设置采区边界标识，如实提供有关资料，接受监督检查；
（三）随采随运，不得在河道内擅自设置砂场、堆积砂石或者废弃物；
（四）在航道和通航水域内采砂，应当遵守有关通航安全规定，不得向航道和通航水域抛弃废弃物，不得妨碍航道畅通和通航安全，不得损害航道通航条件；
（五）不得危及水工程、水文、航道、桥梁、管线、环境保护等设施以及岸坡安全；
（六）不得违反其他法律、法规的规定。
分项义务 · 「开采河道砂石应当遵守下列规定：」
-/
def check_7414f8ad09ff_32 := review .obligation 6
theorem rule_7414f8ad09ff_32 (xs : List Item) :
    check_7414f8ad09ff_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7414f8ad09ff_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7414f8ad09ff_32 (List.replicate 6 .yes) = .clear := by decide
example : check_7414f8ad09ff_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_7414f8ad09ff_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文
第二条　本省行政区域内的法制宣传教育工作，适用本条例。
地域和事项 · 「本省行政区域内的法制宣传教育工作，适用本条例。」
-/
def domain_cfff438c4e64_2 : Domain := ⟨"江西省", "", "的法制宣传教育工作", false⟩
def check_cfff438c4e64_2 := route domain_cfff438c4e64_2
theorem rule_cfff438c4e64_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cfff438c4e64_2 p c fact other = .included ↔ territory domain_cfff438c4e64_2 p c ∧
    fact domain_cfff438c4e64_2.subject = .yes ∧ (domain_cfff438c4e64_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cfff438c4e64_2 p c fact other
example : check_cfff438c4e64_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_cfff438c4e64_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cfff438c4e64_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文
第八条　各级法制宣传教育工作领导小组负责组织、指导、协调、检查、监督本行政区域法制宣传教育工作，履行下列职责：
（一）负责制定本行政区域的法制宣传教育规划，提出目标、任务和要求；
（二）研究、部署和督促、指导本行政区域的法制宣传教育工作；
（三）对本行政区域的法制宣传教育情况进行检查、考核，决定或者建议实施奖励与处分；
（四）研究处理法制宣传教育工作的其他事项。
省法制宣传教育工作领导小组应当根据不同时期不同对象的要求，组织编写全省统一的各类法制宣传教育教材，培训法制宣传教育骨干。
分项义务 · 「各级法制宣传教育工作领导小组负责组织、指导、协调、检查、监督本行政区域法制宣传教育工作，履行下列职责：」
-/
def check_cfff438c4e64_8 := review .obligation 4
theorem rule_cfff438c4e64_8 (xs : List Item) :
    check_cfff438c4e64_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cfff438c4e64_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cfff438c4e64_8 (List.replicate 4 .yes) = .clear := by decide
example : check_cfff438c4e64_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_cfff438c4e64_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文
第二十条　公民申请法律援助应当提供下列材料：
（一）法律援助申请表，填写申请表确有困难的，可以口头申请，由法律援助机构或者转交申请的有关机构工作人员代为填写；
（二）居民身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；
（三）经济困难状况说明材料、个人诚信承诺，或者依法不受经济困难条件限制的材料；
（四）与所申请法律援助事项有关的其他材料。
法律援助机构收到法律援助申请后，应当向申请人出具材料接收凭证。
分项义务 · 「公民申请法律援助应当提供下列材料：」
-/
def check_95320414b178_20 := review .obligation 4
theorem rule_95320414b178_20 (xs : List Item) :
    check_95320414b178_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_95320414b178_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_95320414b178_20 (List.replicate 4 .yes) = .clear := by decide
example : check_95320414b178_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_95320414b178_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文
第三十一条　有下列情形之一的，法律援助机构应当作出终止法律援助的决定：
（一）受援人以欺骗或者其他不正当手段获得法律援助；
（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据；
（三）受援人利用法律援助从事违法活动；
（四）受援人的经济状况发生变化，不再符合法律援助条件；
（五）案件终止审理或者已经被撤销；
（六）受援人自行委托律师或者其他代理人；
（七）受援人有正当理由要求终止法律援助；
（八）受援人要求法律援助人员提出没有事实和法律依据的请求，或者干扰、妨碍法律援助人员办理法律援助事项，或者不协助、不配合法律援助人员导致法律援助难以开展的；
（九）受援人失去联系或者死亡，无法继续为其提供法律援助；
（十）法律、法规规定的其他情形。
法律援助人员发现有前款规定情形的，应当及时向法律援助机构报告。
终止法律援助的，法律援助机构应当书面通知受援人和法律援助人员，并说明理由。受援人有异议的，依照本条例规定的法律援助决定异议申请和处理程序执行。
列举情形之一 · 「有下列情形之一的，法律援助机构应当作出终止法律援助的决定：」
-/
def check_95320414b178_31 := review .alternative 10
theorem rule_95320414b178_31 (xs : List Item) :
    check_95320414b178_31 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_95320414b178_31 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_95320414b178_31 (List.replicate 10 .no) = .clear := by decide
example : check_95320414b178_31 (List.replicate 10 .unknown) = .pending := by decide
example : check_95320414b178_31 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文
第十二条　基础测绘成果实行定期更新制度。更新周期应当遵守下列规定：
（一）平面控制网、高程控制网和卫星导航定位基准服务系统及其设施更新周期不超过十年；
（二）基本比例尺地图、影像图和数字化产品的更新周期不超过五年，其中，城镇开发边界范围内1∶500、1∶1000、1∶2000基本比例尺地图、影像图和数字化产品的更新周期不超过三年；
（三）省级地理实体数据库、实景三维数据库、测绘成果数据库更新周期不超过五年，设区的市和县级地理实体数据库、实景三维数据库、测绘成果数据库更新周期不超过三年；地理信息公共服务平台和卫星遥感影像综合服务平台数据更新周期不超过一年；
（四）基础航空航天遥感数据更新周期不超过一年；
（五）省级综合地图集（册）更新周期不超过十年。
经济建设、国防建设、社会发展、生态保护、国土空间规划和自然灾害防治急需的基础测绘成果应当及时更新。
分项义务 · 「更新周期应当遵守下列规定：」
-/
def check_7233263cad29_12 := review .obligation 5
theorem rule_7233263cad29_12 (xs : List Item) :
    check_7233263cad29_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7233263cad29_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7233263cad29_12 (List.replicate 5 .yes) = .clear := by decide
example : check_7233263cad29_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_7233263cad29_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第二条　本省行政区域内的消防工作以及相关应急救援工作，适用本条例。
地域和事项 · 「本省行政区域内的消防工作以及相关应急救援工作，适用本条例。」
-/
def domain_af7a4912421b_2 : Domain := ⟨"江西省", "", "的消防工作以及相关应急救援工作", false⟩
def check_af7a4912421b_2 := route domain_af7a4912421b_2
theorem rule_af7a4912421b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_af7a4912421b_2 p c fact other = .included ↔ territory domain_af7a4912421b_2 p c ∧
    fact domain_af7a4912421b_2.subject = .yes ∧ (domain_af7a4912421b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_af7a4912421b_2 p c fact other
example : check_af7a4912421b_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_af7a4912421b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_af7a4912421b_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文
第三条　在本省行政区域内从事涉案物品价格鉴证活动，适用本条例。法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「在本省行政区域内从事涉案物品价格鉴证活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_d005060d1f86_3 : Domain := ⟨"江西省", "", "从事涉案物品价格鉴证活动", true⟩
def check_d005060d1f86_3 := route domain_d005060d1f86_3
theorem rule_d005060d1f86_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d005060d1f86_3 p c fact other = .included ↔ territory domain_d005060d1f86_3 p c ∧
    fact domain_d005060d1f86_3.subject = .yes ∧ (domain_d005060d1f86_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d005060d1f86_3 p c fact other
example : check_d005060d1f86_3 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d005060d1f86_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d005060d1f86_3 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_d005060d1f86_3 "江西省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_d005060d1f86_3 "江西省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文
第八条　涉案物品价格鉴证机构和人员应当遵守下列规定：
（一）遵守有关法律、法规并依法承担质证义务；
（二）不得泄露涉案秘密；
（三）不得利用职权影响价格鉴证工作公正进行；
（四）不得出具不真实的价格鉴证结论书。
涉案物品价格鉴证人员不得同时在两个以上涉案物品价格鉴证机构执业，不得以个人名义接受涉案物品价格鉴证业务。
分项义务 · 「涉案物品价格鉴证机构和人员应当遵守下列规定：」
-/
def check_d005060d1f86_8 := review .obligation 4
theorem rule_d005060d1f86_8 (xs : List Item) :
    check_d005060d1f86_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d005060d1f86_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d005060d1f86_8 (List.replicate 4 .yes) = .clear := by decide
example : check_d005060d1f86_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_d005060d1f86_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文
第十三条　有下列情形之一的，涉案物品价格鉴证人员应当自行回避，委托单位及案件当事人也可以申请要求其回避：
（一）是案件当事人、代理人或者当事人、代理人的近亲属的；
（二）本人或者其近亲属与案件有利害关系的；
（三）与案件当事人有其他关系，可能影响鉴证公正的。
价格鉴证人员的回避由价格鉴证机构负责人决定；价格鉴证机构负责人的回避由其主管部门决定。
列举情形之一 · 「有下列情形之一的，涉案物品价格鉴证人员应当自行回避，委托单位及案件当事人也可以申请要求其回避：」
-/
def check_d005060d1f86_13 := review .alternative 3
theorem rule_d005060d1f86_13 (xs : List Item) :
    check_d005060d1f86_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d005060d1f86_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d005060d1f86_13 (List.replicate 3 .no) = .clear := by decide
example : check_d005060d1f86_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_d005060d1f86_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文
第十六条　有下列情形之一的，委托单位可以要求进行补充鉴证或者复核：
（一）有新的涉案物品或者材料的，可以委托原涉案物品价格鉴证机构进行补充鉴证；
（二）对鉴证结论有异议的，可以委托其他涉案物品价格鉴证机构进行复核；对价格主管部门的涉案物品价格鉴证机构出具的鉴证结论有异议的，应当委托其上一级价格主管部门的涉案物品价格鉴证机构进行复核。
委托补充鉴证或者复核的，应当提交委托书，并提供送鉴材料。
列举情形之一 · 「有下列情形之一的，委托单位可以要求进行补充鉴证或者复核：」
-/
def check_d005060d1f86_16 := review .alternative 2
theorem rule_d005060d1f86_16 (xs : List Item) :
    check_d005060d1f86_16 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_d005060d1f86_16 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_d005060d1f86_16 (List.replicate 2 .no) = .clear := by decide
example : check_d005060d1f86_16 (List.replicate 2 .unknown) = .pending := by decide
example : check_d005060d1f86_16 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第十八条　从事水产养殖的单位和个人应当遵守下列规定：
（一）取得养殖证的，按照养殖证载明的养殖范围、规模、方式和期限进行水产养殖；
（二）遵守国家有关渔用药品、饲料、饲料添加剂和动物防疫的法律、法规，执行水产养殖技术标准和规范；
（三）投饵养殖的，按照水产养殖规划控制投饵容量，不得在饮用水水源保护区进行投饵养殖；
（四）不得在江河、湖泊、水库使用无机肥、有机肥、生物复合肥等进行水产养殖。
分项义务 · 「从事水产养殖的单位和个人应当遵守下列规定：」
-/
def check_1aa3b7c3a431_18 := review .obligation 4
theorem rule_1aa3b7c3a431_18 (xs : List Item) :
    check_1aa3b7c3a431_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1aa3b7c3a431_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1aa3b7c3a431_18 (List.replicate 4 .yes) = .clear := by decide
example : check_1aa3b7c3a431_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_1aa3b7c3a431_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第二十三条　从事捕捞生产的单位和个人应当遵守下列规定：
（一）按照捕捞许可证核准的作业类型、场所、时限、渔具数量和捕捞限额进行作业；
（二）遵守国家和省有关禁渔区、禁渔期等保护渔业资源的规定；
（三）随船携带捕捞许可证、渔业船舶船员证书；
（四）按照国家规定随船配备救生、消防、航行、信号、污物收集处理等设备，保证渔业船舶符合适航要求，并对渔业船舶的安全生产负全面责任；
（五）不得在航道、港口、渡口码头和渡运航线设置固定渔具影响正常通航。
分项义务 · 「从事捕捞生产的单位和个人应当遵守下列规定：」
-/
def check_1aa3b7c3a431_23 := review .obligation 5
theorem rule_1aa3b7c3a431_23 (xs : List Item) :
    check_1aa3b7c3a431_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1aa3b7c3a431_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1aa3b7c3a431_23 (List.replicate 5 .yes) = .clear := by decide
example : check_1aa3b7c3a431_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_1aa3b7c3a431_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文
第二条　本条例适用于本省行政区域内烟草专卖品的生产、销售、运输和进出口。
地域和事项 · 「本条例适用于本省行政区域内烟草专卖品的生产、销售、运输和进出口。」
-/
def domain_e30e448815a4_2 : Domain := ⟨"江西省", "", "烟草专卖品的生产、销售、运输和进出口", false⟩
def check_e30e448815a4_2 := route domain_e30e448815a4_2
theorem rule_e30e448815a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e30e448815a4_2 p c fact other = .included ↔ territory domain_e30e448815a4_2 p c ∧
    fact domain_e30e448815a4_2.subject = .yes ∧ (domain_e30e448815a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e30e448815a4_2 p c fact other
example : check_e30e448815a4_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e30e448815a4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e30e448815a4_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文
第四条　烟草专卖主管部门应当履行下列职责：
（一）宣传、贯彻《中华人民共和国烟草专卖法》和有关法律、法规，结合本地实际，制定烟草专卖管理的具体措施；
（二）依法组织实施烟草专卖许可证制度、烟草专卖品准运证制度和烟叶收购审批制度，按照管理权限审核、发放和管理各种烟草专卖证件；
（三）监督检查《中华人民共和国烟草专卖法》和有关法律、法规在本行政区域内的执行情况，依法查处违反烟草专卖法律、法规的案件；
（四）承办上级烟草专卖主管部门、当地人民政府交办的其他有关烟草专卖方面的工作。
分项义务 · 「烟草专卖主管部门应当履行下列职责：」
-/
def check_e30e448815a4_4 := review .obligation 4
theorem rule_e30e448815a4_4 (xs : List Item) :
    check_e30e448815a4_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e30e448815a4_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e30e448815a4_4 (List.replicate 4 .yes) = .clear := by decide
example : check_e30e448815a4_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_e30e448815a4_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文
第二条　在本省行政区域内开展爱国卫生工作以及相关监督管理活动，适用本条例。
本条例所称爱国卫生工作，是指以强化全社会卫生健康意识，改善城乡环境卫生，倡导文明健康绿色环保的生活方式，控制和消除健康危险因素，提高全民健康水平为目的的社会性、群众性卫生活动，包括环境卫生治理、病媒生物预防控制、健康促进与教育等工作。
地域和事项 · 「在本省行政区域内开展爱国卫生工作以及相关监督管理活动，适用本条例。」
-/
def domain_980be898e706_2 : Domain := ⟨"江西省", "", "开展爱国卫生工作以及相关监督管理活动", false⟩
def check_980be898e706_2 := route domain_980be898e706_2
theorem rule_980be898e706_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_980be898e706_2 p c fact other = .included ↔ territory domain_980be898e706_2 p c ∧
    fact domain_980be898e706_2.subject = .yes ∧ (domain_980be898e706_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_980be898e706_2 p c fact other
example : check_980be898e706_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_980be898e706_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_980be898e706_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文
第六条　省人民政府爱国卫生运动委员会（以下简称省爱卫会）在省人民政府领导下，负责统筹部署、协调推进本省爱国卫生工作，具体履行下列职责：
（一）宣传贯彻有关爱国卫生工作的法律、法规、规章和政策；
（二）制定本省爱国卫生工作规划、标准和措施，促进健康江西建设；
（三）组织动员全社会参加爱国卫生活动；
（四）指导、检查设区的市、县级人民政府的爱国卫生工作，对社会卫生状况进行监督、评价；
（五）完成省人民政府交办的其他爱国卫生工作。
省人民政府卫生健康主管部门行使省爱卫会办公室职责，承担省爱卫会的日常工作。
分项义务 · 「省人民政府爱国卫生运动委员会（以下简称省爱卫会）在省人民政府领导下，负责统筹部署、协调推进本省爱国卫生工作，具体履行下列职责：」
-/
def check_980be898e706_6 := review .obligation 5
theorem rule_980be898e706_6 (xs : List Item) :
    check_980be898e706_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_980be898e706_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_980be898e706_6 (List.replicate 5 .yes) = .clear := by decide
example : check_980be898e706_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_980be898e706_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第四条　省人民政府住房和城乡建设主管部门负责全省物业管理活动的监督管理工作。
市、县（区）人民政府房地产主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）业主大会和业主委员会的业务指导；
（二）物业服务企业服务质量的监督管理，物业服务的招投标、物业服务合同的签订、收费的监督管理；
（三）专项维修资金的交存、使用的监督管理；
（四）受理、处理对物业服务企业和从业人员的投诉；
（五）物业使用和维护的监督管理；
（六）其他监督管理职责。
市政、城市管理、发展改革、市场监督管理、市容环境卫生、自然资源、公安、人防、生态环境、民政、消防救援等部门及供水、供电、供气等企业应当按照各自的职责，依法做好物业管理的相关管理和服务工作。
分项义务 · 「市、县（区）人民政府房地产主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_6f620ce6e5e2_4 := review .obligation 6
theorem rule_6f620ce6e5e2_4 (xs : List Item) :
    check_6f620ce6e5e2_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6f620ce6e5e2_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6f620ce6e5e2_4 (List.replicate 6 .yes) = .clear := by decide
example : check_6f620ce6e5e2_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_6f620ce6e5e2_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第十九条　业主委员会负责执行业主大会决定的事项，履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（四）监督专项维修资金的使用；
（五）督促业主按时交纳物业服务费用；
（六）监督管理规约的实施；
（七）调解业主间因物业使用、维护和管理产生的纠纷；
（八）劝阻业主或者物业使用人违法装饰装修房屋；
（九）业主大会赋予的其他职责。
分项义务 · 「业主委员会负责执行业主大会决定的事项，履行下列职责：」
-/
def check_6f620ce6e5e2_19 := review .obligation 9
theorem rule_6f620ce6e5e2_19 (xs : List Item) :
    check_6f620ce6e5e2_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6f620ce6e5e2_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6f620ce6e5e2_19 (List.replicate 9 .yes) = .clear := by decide
example : check_6f620ce6e5e2_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_6f620ce6e5e2_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第二十五条　同一物业管理区域内有两幢以上房屋的，可以以幢、单元为单位成立业主小组。业主小组由该幢、单元的全体业主组成。
业主小组应当履行下列职责：
（一）推选业主代表出席业主大会会议，反映本小组业主的意见；
（二）提出、讨论本小组范围内共用部位、共用设施设备的维修、更新、改造和养护的方案；
（三）讨论涉及本小组的其他物业管理事项。
业主小组议事由该业主小组产生的业主代表主持。业主小组行使前款规定职责的程序，参照本物业管理区域业主大会议事规则规定。
分项义务 · 「业主小组应当履行下列职责：」
-/
def check_6f620ce6e5e2_25 := review .obligation 3
theorem rule_6f620ce6e5e2_25 (xs : List Item) :
    check_6f620ce6e5e2_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6f620ce6e5e2_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6f620ce6e5e2_25 (List.replicate 3 .yes) = .clear := by decide
example : check_6f620ce6e5e2_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_6f620ce6e5e2_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第四十二条　物业服务合同应当包括下列事项：
（一）物业管理区域的范围及基本情况；
（二）物业服务合同期限；
（三）物业服务质量标准；
（四）物业服务费用的收取标准和方式、公布物业服务费用收支情况的时间；
（五）物业共用部位及共用设施设备的使用、管理和维护；
（六）环境卫生清扫保洁和公共绿化及其设施的养护、管理；
（七）对外来人员和车辆登记、定期巡逻，以及管理视频监控装置等维护小区秩序、安全防范事项；
（八）车辆的停放管理；
（九）物业维修、养护、更新、改造费用的管理；
（十）物业服务、财务档案和物业档案的保管；
（十一）物业服务合同终止、解除条件；
（十二）双方约定的其他物业管理事项；
（十三）违约责任。
分项义务 · 「物业服务合同应当包括下列事项：」
-/
def check_6f620ce6e5e2_42 := review .obligation 13
theorem rule_6f620ce6e5e2_42 (xs : List Item) :
    check_6f620ce6e5e2_42 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_6f620ce6e5e2_42 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_6f620ce6e5e2_42 (List.replicate 13 .yes) = .clear := by decide
example : check_6f620ce6e5e2_42 (List.replicate 13 .unknown) = .pending := by decide
example : check_6f620ce6e5e2_42 (List.replicate 12 .no) = .wrongCount := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第四十三条　物业服务企业应当履行下列义务：
（一）以服务业主为宗旨，提高服务质量和水平；
（二）按照物业服务合同，提供安全防范、卫生保洁、绿化、共用部位及共用设施设备日常维修养护等服务；
（三）定期向业主公布物业服务费用的收支情况；
（四）接受业主委员会和业主的监督；
（五）协助有关部门提供社区服务，开展社区文体活动；
（六）物业使用中对禁止行为的告知、劝阻、报告；
（七）为业主提供水、电、气维修等便民有偿服务；
（八）协助调解业主间的物业纠纷；
（九）法律、法规规定或者物业服务合同约定的其他义务。
分项义务 · 「物业服务企业应当履行下列义务：」
-/
def check_6f620ce6e5e2_43 := review .obligation 9
theorem rule_6f620ce6e5e2_43 (xs : List Item) :
    check_6f620ce6e5e2_43 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6f620ce6e5e2_43 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6f620ce6e5e2_43 (List.replicate 9 .yes) = .clear := by decide
example : check_6f620ce6e5e2_43 (List.replicate 9 .unknown) = .pending := by decide
example : check_6f620ce6e5e2_43 (List.replicate 8 .no) = .wrongCount := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第六十三条　业主、物业使用人装饰装修房屋应当遵守国家和省的规定以及管理规约，禁止下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构；
（二）违法搭建建筑物、构筑物；
（三）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（四）破坏或者擅自改变房屋外观；
（五）损坏房屋原有节能设施，降低节能效果；
（六）擅自改变暗埋、燃气管线等；
（七）挪用、损坏或者擅自拆除消防器材、设施；
（八）法律、法规和管理规约禁止的其他行为。
业主、物业使用人封闭阳台、露台以及安装空调外机、太阳能热水器、防盗网、遮阳罩等设施的，应当保持物业的整洁、美观。
分项禁止 · 「业主、物业使用人装饰装修房屋应当遵守国家和省的规定以及管理规约，禁止下列行为：」
-/
def check_6f620ce6e5e2_63 := review .prohibition 8
theorem rule_6f620ce6e5e2_63 (xs : List Item) :
    check_6f620ce6e5e2_63 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_6f620ce6e5e2_63 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_6f620ce6e5e2_63 (List.replicate 8 .no) = .clear := by decide
example : check_6f620ce6e5e2_63 (List.replicate 8 .unknown) = .pending := by decide
example : check_6f620ce6e5e2_63 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第二条　本省行政区域内特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测，以及特种设备安全的监督管理（以下统称特种设备活动），适用本条例。
本条例所称特种设备，是指国务院批准的特种设备目录确定的对人身和财产安全有较大危险性的锅炉、压力容器（含气瓶）、压力管道、电梯、起重机械、客运索道、大型游乐设施和场（厂）内专用机动车辆。
地域和事项 · 「本省行政区域内特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测，以及特种设备安全的监督管理（以下统称特种设备活动），适用本条例。」
-/
def domain_b111b306bc3f_2 : Domain := ⟨"江西省", "", "特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测，以及特种设备安全的监督管理（以下统称特种设备活动）", false⟩
def check_b111b306bc3f_2 := route domain_b111b306bc3f_2
theorem rule_b111b306bc3f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b111b306bc3f_2 p c fact other = .included ↔ territory domain_b111b306bc3f_2 p c ∧
    fact domain_b111b306bc3f_2.subject = .yes ∧ (domain_b111b306bc3f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b111b306bc3f_2 p c fact other
example : check_b111b306bc3f_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b111b306bc3f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b111b306bc3f_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第十一条　特种设备的制造活动应当符合下列要求：
（一）按照符合国家安全技术规范要求的设计文件组织制造；
（二）特种设备产品、部件或者试制的特种设备新产品、新部件以及特种设备采用的新材料，按照国家安全技术规范要求需要进行型式试验或者能效测试的，应当进行型式试验或者能效测试；
（三）按照国家安全技术规范要求，接受特种设备检验机构的监督检验，未经监督检验合格的特种设备不得出厂；
（四）特种设备出厂时，应当随附符合国家安全技术规范要求的设计文件、产品质量合格证明、安装及使用维护保养说明、监督检验证明等相关技术资料和文件，并在特种设备显著位置设置产品铭牌、安全警示标志及其说明；
（五）客运索道、大型游乐设施在出厂资料、产品铭牌等载体上应当明确整机和重要部件的使用期限。
分项义务 · 「特种设备的制造活动应当符合下列要求：」
-/
def check_b111b306bc3f_11 := review .obligation 5
theorem rule_b111b306bc3f_11 (xs : List Item) :
    check_b111b306bc3f_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b111b306bc3f_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b111b306bc3f_11 (List.replicate 5 .yes) = .clear := by decide
example : check_b111b306bc3f_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_b111b306bc3f_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第二十三条　移动式压力容器、气瓶充装单位的充装活动应当符合下列要求：
（一）充装前对移动式压力容器、气瓶的安全状况进行检查，并作出记录；
（二）气瓶充装液化气体前回收残液；
（三）不得对超期未检、翻新、报废或者存在安全隐患的移动式压力容器、气瓶进行充装；
（四）按照移动式压力容器、气瓶所标定的充装量以及介质充装，不得超量充装或者混装；
（五）不得将移动式压力容器直接向气瓶充装；
（六）不得对非重复充装的气瓶再次进行充装。
气瓶充装单位应当向气体使用者提供符合国家安全技术规范要求的气瓶，对气体使用者进行气瓶安全使用指导，并按照国家安全技术规范要求办理气瓶使用登记，及时申报定期检验。
分项义务 · 「移动式压力容器、气瓶充装单位的充装活动应当符合下列要求：」
-/
def check_b111b306bc3f_23 := review .obligation 6
theorem rule_b111b306bc3f_23 (xs : List Item) :
    check_b111b306bc3f_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b111b306bc3f_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b111b306bc3f_23 (List.replicate 6 .yes) = .clear := by decide
example : check_b111b306bc3f_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_b111b306bc3f_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第二十五条　气瓶使用应当符合下列要求：
（一）气瓶专用，充装的介质与钢印标记相一致；
（二）不得擅自更改气瓶的钢印和颜色标记；
（三）不得将气瓶内的气体向其他气瓶直接倒装；
（四）按照国家安全技术规范要求处理气瓶内的残余气体、液体。
分项义务 · 「气瓶使用应当符合下列要求：」
-/
def check_b111b306bc3f_25 := review .obligation 4
theorem rule_b111b306bc3f_25 (xs : List Item) :
    check_b111b306bc3f_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b111b306bc3f_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b111b306bc3f_25 (List.replicate 4 .yes) = .clear := by decide
example : check_b111b306bc3f_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_b111b306bc3f_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第二条　本省行政区域内水、大气、固体废物污染和其他污染的防治，适用本条例。
地域和事项 · 「本省行政区域内水、大气、固体废物污染和其他污染的防治，适用本条例。」
-/
def domain_d9d8aef24565_2 : Domain := ⟨"江西省", "", "水、大气、固体废物污染和其他污染的防治", false⟩
def check_d9d8aef24565_2 := route domain_d9d8aef24565_2
theorem rule_d9d8aef24565_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d9d8aef24565_2 p c fact other = .included ↔ territory domain_d9d8aef24565_2 p c ∧
    fact domain_d9d8aef24565_2.subject = .yes ∧ (domain_d9d8aef24565_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d9d8aef24565_2 p c fact other
example : check_d9d8aef24565_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d9d8aef24565_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d9d8aef24565_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第四十一条　市、县（区）城区饮食服务业经营者应当遵守下列规定：
（一）使用燃油、燃气、电、固硫型煤或者其他清洁能源，禁止原煤散烧；
（二）安装油烟净化装置，并保证使用期间正常运行，其排气筒出口朝向应当避开易受影响的建筑物；禁止未经净化处理的油烟排放；
（三）不得在露天燃用煤炭、木柴加工食品。
禁止在城市建成区无公共烟道或者未配建专用排烟道的综合楼、住宅楼内新建、扩建餐饮项目。
分项义务 · 「市、县（区）城区饮食服务业经营者应当遵守下列规定：」
-/
def check_d9d8aef24565_41 := review .obligation 3
theorem rule_d9d8aef24565_41 (xs : List Item) :
    check_d9d8aef24565_41 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d9d8aef24565_41 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d9d8aef24565_41 (List.replicate 3 .yes) = .clear := by decide
example : check_d9d8aef24565_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_d9d8aef24565_41 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第二条　本条例适用于本省行政区域内生活垃圾的管理活动。
地域和事项 · 「本条例适用于本省行政区域内生活垃圾的管理活动。」
-/
def domain_65e1f07e5d9b_2 : Domain := ⟨"江西省", "", "生活垃圾的管理活动", false⟩
def check_65e1f07e5d9b_2 := route domain_65e1f07e5d9b_2
theorem rule_65e1f07e5d9b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65e1f07e5d9b_2 p c fact other = .included ↔ territory domain_65e1f07e5d9b_2 p c ∧
    fact domain_65e1f07e5d9b_2.subject = .yes ∧ (domain_65e1f07e5d9b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65e1f07e5d9b_2 p c fact other
example : check_65e1f07e5d9b_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_65e1f07e5d9b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65e1f07e5d9b_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第三十条　生活垃圾分类投放管理责任人应当履行下列义务：
（一）组织开展生活垃圾分类知识宣传，指导责任范围内的单位、家庭和个人进行生活垃圾分类投放，及时制止对已分类生活垃圾进行混合的行为；
（二）按照规定，摆放生活垃圾分类收集容器，设置生活垃圾收集点，做好日常维护并保持整洁完好和标志统一；
（三）将分类投放的生活垃圾交给收集、运输单位；
（四）发现投放生活垃圾不符合分类标准的，要求其改正；对拒不改正的，及时向县（市、区）人民政府生活垃圾管理部门报告。
单位食堂、宾馆、饭店、食品加工企业等应当按照国家有关规定建立台账制度，记录厨余垃圾的种类、数量、去向等。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列义务：」
-/
def check_65e1f07e5d9b_30 := review .obligation 4
theorem rule_65e1f07e5d9b_30 (xs : List Item) :
    check_65e1f07e5d9b_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_65e1f07e5d9b_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_65e1f07e5d9b_30 (List.replicate 4 .yes) = .clear := by decide
example : check_65e1f07e5d9b_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_65e1f07e5d9b_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第三十四条　生活垃圾收集、运输单位应当履行下列义务：
（一）配备符合要求的专用运输工具和人员，运输工具按照国家和本省有关规定保持密闭、整洁、完好，有符合国家标准的标志；
（二）不得将已分类投放的生活垃圾混合收集、运输；
（三）按照规定的时间、路线和要求将分类后的生活垃圾运送至指定的场所，保持生活垃圾收集设施和周边环境干净整洁，运输过程中不得随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液；
（四）向社会公开服务电话，按照约定时间或者采取预约方式收集可回收物和有害垃圾，每天定时收集、运输厨余垃圾和其他垃圾，做到日产日清；
（五）建立健全台账管理制度，记录生活垃圾来源、类别、数量和去向等信息；
（六）制定生活垃圾污染突发事件应急预案，应对设施故障、事故等突发事件，并按照国家和本省有关规定及时向所在地人民政府或者有关部门报备；
（七）从事有害垃圾经营活动的，应当具有危险废物经营许可证，法律、行政法规另有规定的除外。
分项义务 · 「生活垃圾收集、运输单位应当履行下列义务：」
-/
def check_65e1f07e5d9b_34 := review .obligation 7
theorem rule_65e1f07e5d9b_34 (xs : List Item) :
    check_65e1f07e5d9b_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_65e1f07e5d9b_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_65e1f07e5d9b_34 (List.replicate 7 .yes) = .clear := by decide
example : check_65e1f07e5d9b_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_65e1f07e5d9b_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第三十七条　生活垃圾处理单位应当履行下列义务：
（一）按照规定配备生活垃圾管理员、操作员和处理设施，保持生活垃圾处理设施正常运转；
（二）按照规定接收生活垃圾，不得将已分类的生活垃圾混合处理；
（三）按照规定安装监控监测设备，并与所在地生态环境主管部门联网，按照有关要求开展自行监测，将污染排放数据实时公开；
（四）建立健全台账管理制度，每日记录生活垃圾处理数量、类别、去向和处理过程中产生的废物，并按照国家和本省有关规定向设区的市、县（市、区）人民政府生活垃圾管理部门报送台账信息；
（五）制定应急预案，并按照国家和本省有关规定及时向所在地人民政府或者有关部门报备。
分项义务 · 「生活垃圾处理单位应当履行下列义务：」
-/
def check_65e1f07e5d9b_37 := review .obligation 5
theorem rule_65e1f07e5d9b_37 (xs : List Item) :
    check_65e1f07e5d9b_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_65e1f07e5d9b_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_65e1f07e5d9b_37 (List.replicate 5 .yes) = .clear := by decide
example : check_65e1f07e5d9b_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_65e1f07e5d9b_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第二条　在本省行政区域内从事电信活动，以及与电信有关的规划、建设、服务、安全、监督管理等活动，适用本条例。
本条例所称电信，是指利用有线、无线的电磁系统或者光电系统，传送、发射、接收或者处理语音、文字、数据、图像以及其他形式信息的活动。
电信活动涉及广播电视、新闻出版、教育等网络信息服务的，还应当遵守相关法律、法规的规定。
地域和事项 · 「在本省行政区域内从事电信活动，以及与电信有关的规划、建设、服务、安全、监督管理等活动，适用本条例。」
-/
def domain_e12f1ac97a7b_2 : Domain := ⟨"江西省", "", "从事电信活动，以及与电信有关的规划、建设、服务、安全、监督管理等活动", false⟩
def check_e12f1ac97a7b_2 := route domain_e12f1ac97a7b_2
theorem rule_e12f1ac97a7b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e12f1ac97a7b_2 p c fact other = .included ↔ territory domain_e12f1ac97a7b_2 p c ∧
    fact domain_e12f1ac97a7b_2.subject = .yes ∧ (domain_e12f1ac97a7b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e12f1ac97a7b_2 p c fact other
example : check_e12f1ac97a7b_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e12f1ac97a7b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e12f1ac97a7b_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第六条　省通信管理机构对全省电信业实施监督管理，依法履行下列职责：
（一）贯彻执行电信行业管理的法律、法规，组织编制全省电信行业发展规划，对电信业实行行业管理；
（二）负责依法核发电信业务经营许可证和办理备案手续，负责电信设备进网管理，会同市场监督管理部门监督管理电信服务资费；
（三）依法受理电信用户和电信业务经营者的投诉，维护电信用户和经营者的合法权益；
（四）对电信网络建设以及电信市场实施监督管理；
（五）监督管理公用电信网、互联网、专用电信网的互联互通和公平接入，协调公用电信网与专用电信网之间、电信企业之间的业务关系；
（六）负责电信网码号及其他公共电信资源的分配与管理，组织协调通信与信息安全、专用通信和应急通信工作；
（七）承办国务院工业和信息化主管部门和省人民政府规定的其他与电信有关的工作。
省通信管理机构根据工作需要，可以会同设区的市人民政府建立通信管理协作配合机制，做好辖区内电信有关工作。
分项义务 · 「省通信管理机构对全省电信业实施监督管理，依法履行下列职责：」
-/
def check_e12f1ac97a7b_6 := review .obligation 7
theorem rule_e12f1ac97a7b_6 (xs : List Item) :
    check_e12f1ac97a7b_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e12f1ac97a7b_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e12f1ac97a7b_6 (List.replicate 7 .yes) = .clear := by decide
example : check_e12f1ac97a7b_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_e12f1ac97a7b_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第三十三条　电信业务经营者在电信服务中不得实施下列行为：
（一）无正当理由，对电信用户限制、拖延或者拒绝办理号码携转、入网、变更、退网等电信服务；
（二）欺骗、误导或者强迫电信用户选择其指定的电信服务、电信终端设备；
（三）限制电信用户选择其他电信业务经营者依法提供的电信服务；
（四）违背电信用户意愿搭售电信服务，附加其他不合理的条件，或者强制、误导电信用户接受资费服务。
分项禁止 · 「电信业务经营者在电信服务中不得实施下列行为：」
-/
def check_e12f1ac97a7b_33 := review .prohibition 4
theorem rule_e12f1ac97a7b_33 (xs : List Item) :
    check_e12f1ac97a7b_33 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e12f1ac97a7b_33 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e12f1ac97a7b_33 (List.replicate 4 .no) = .clear := by decide
example : check_e12f1ac97a7b_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_e12f1ac97a7b_33 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
