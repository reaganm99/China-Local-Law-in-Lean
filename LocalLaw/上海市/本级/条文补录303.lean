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

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文
第二十九条　机动车驾驶员培训机构应当遵守下列规定：
（一）在经营场所的醒目位置公示经营许可证、收费标准、训练区域等；
（二）按照国务院交通主管部门规定的教学大纲进行培训；
（三）聘用取得教练员上岗资格证的人员从事教学工作；
（四）严格考试纪律；
（五）按规定做好培训记录，建立学员档案。
机动车驾驶员培训机构及其教练员在培训过程中不得弄虚作假，对结业考试不合格的学员，不得颁发培训结业证书。
分项义务 · 「机动车驾驶员培训机构应当遵守下列规定：」
-/
def check_2306ce51d710_29 := review .obligation 5
theorem rule_2306ce51d710_29 (xs : List Item) :
    check_2306ce51d710_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2306ce51d710_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2306ce51d710_29 (List.replicate 5 .yes) = .clear := by decide
example : check_2306ce51d710_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_2306ce51d710_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文
第三十一条　客运站经营者应当遵守下列规定：
（一）合理安排运行班次和发车时间；
（二）按照客运经营者根据政府指导价确定的票价售票；
（三）对无故停班或者连续三日不进站经营的，及时向市运输管理处或者所在地的区道路运输管理机构报告；
（四）严格执行各项站务收费规定；
（五）工作人员佩戴服务证上岗。
分项义务 · 「客运站经营者应当遵守下列规定：」
-/
def check_2306ce51d710_31 := review .obligation 5
theorem rule_2306ce51d710_31 (xs : List Item) :
    check_2306ce51d710_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2306ce51d710_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2306ce51d710_31 (List.replicate 5 .yes) = .clear := by decide
example : check_2306ce51d710_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_2306ce51d710_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文
第三十二条　货运站经营者应当遵守下列规定：
（一）按照国家规定的安全操作规程装卸、储存、保管货物；
（二）严禁有毒、易污染物品与食品混装；
（三）仓储等经营场所符合消防安全条件，各种消防器材、设施配备齐全有效；
（四）工作人员佩戴服务证上岗。
分项义务 · 「货运站经营者应当遵守下列规定：」
-/
def check_2306ce51d710_32 := review .obligation 4
theorem rule_2306ce51d710_32 (xs : List Item) :
    check_2306ce51d710_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2306ce51d710_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2306ce51d710_32 (List.replicate 4 .yes) = .clear := by decide
example : check_2306ce51d710_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_2306ce51d710_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文
第三条　本条例适用于本市行政区域内的遗体捐献及其管理活动。
地域和事项 · 「本条例适用于本市行政区域内的遗体捐献及其管理活动。」
-/
def domain_ab8a3b0368e8_3 : Domain := ⟨"上海市", "", "的遗体捐献及其管理活动", false⟩
def check_ab8a3b0368e8_3 := route domain_ab8a3b0368e8_3
theorem rule_ab8a3b0368e8_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ab8a3b0368e8_3 p c fact other = .included ↔ territory domain_ab8a3b0368e8_3 p c ∧
    fact domain_ab8a3b0368e8_3.subject = .yes ∧ (domain_ab8a3b0368e8_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ab8a3b0368e8_3 p c fact other
example : check_ab8a3b0368e8_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_ab8a3b0368e8_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ab8a3b0368e8_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文
第九条　从事遗体捐献接受工作的单位（以下简称接受单位），应当具备下列条件：
（一）有开展医学科研、教学业务能力的医学大专院校、医学科研单位以及医疗机构；
（二）有专门从事遗体接受工作的机构和人员；
（三）有与开展遗体接受工作相适应的设备、场地。
分项义务 · 「从事遗体捐献接受工作的单位（以下简称接受单位），应当具备下列条件：」
-/
def check_ab8a3b0368e8_9 := review .obligation 3
theorem rule_ab8a3b0368e8_9 (xs : List Item) :
    check_ab8a3b0368e8_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ab8a3b0368e8_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ab8a3b0368e8_9 (List.replicate 3 .yes) = .clear := by decide
example : check_ab8a3b0368e8_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_ab8a3b0368e8_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文
第二条　本条例适用于本市行政区域内铁路的安全管理活动。
本条例所称的铁路，包括国家铁路和地方铁路。
地域和事项 · 「本条例适用于本市行政区域内铁路的安全管理活动。」
-/
def domain_3e5067337c17_2 : Domain := ⟨"上海市", "", "铁路的安全管理活动", false⟩
def check_3e5067337c17_2 := route domain_3e5067337c17_2
theorem rule_3e5067337c17_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3e5067337c17_2 p c fact other = .included ↔ territory domain_3e5067337c17_2 p c ∧
    fact domain_3e5067337c17_2.subject = .yes ∧ (domain_3e5067337c17_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3e5067337c17_2 p c fact other
example : check_3e5067337c17_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_3e5067337c17_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3e5067337c17_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文
第二十七条　禁止实施下列危害铁路安全的行为：
（一）擅自进入铁路线路封闭区域以及其他禁止、限制进入的区域；
（二）攀爬或者翻越围墙、栅栏、站台、闸机等；
（三）在铁路列车禁烟区域使用诱发列车烟雾报警的物品；
（四）采取阻碍列车车门关闭等方式影响列车运行；
（五）法律、法规规定的其他行为。
分项禁止 · 「禁止实施下列危害铁路安全的行为：」
-/
def check_3e5067337c17_27 := review .prohibition 5
theorem rule_3e5067337c17_27 (xs : List Item) :
    check_3e5067337c17_27 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_3e5067337c17_27 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_3e5067337c17_27 (List.replicate 5 .no) = .clear := by decide
example : check_3e5067337c17_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_3e5067337c17_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文
第二条　本市行政区域内防御和减轻台风、暴雨、高潮和洪水引起的灾害的活动，适用本条例。
地域和事项 · 「本市行政区域内防御和减轻台风、暴雨、高潮和洪水引起的灾害的活动，适用本条例。」
-/
def domain_80cb2a349fed_2 : Domain := ⟨"上海市", "", "防御和减轻台风、暴雨、高潮和洪水引起的灾害的活动", false⟩
def check_80cb2a349fed_2 := route domain_80cb2a349fed_2
theorem rule_80cb2a349fed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80cb2a349fed_2 p c fact other = .included ↔ territory domain_80cb2a349fed_2 p c ∧
    fact domain_80cb2a349fed_2.subject = .yes ∧ (domain_80cb2a349fed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80cb2a349fed_2 p c fact other
example : check_80cb2a349fed_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_80cb2a349fed_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80cb2a349fed_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文
第二十二条　在防汛墙保护范围内，禁止下列危害防汛墙安全的行为：
（一）擅自改变防汛墙主体结构；
（二）在不具备码头作业条件的防汛墙岸段内进行装卸作业，在不具备船舶靠泊条件的防汛墙岸段内带缆泊船；
（三）违反规定堆放货物、安装大型设备、搭建建筑物或者构筑物；
（四）违反规定疏浚河道；
（五）其他危害防汛墙安全的行为。
装卸作业单位或者防汛墙养护责任单位需要利用防汛墙岸段从事装卸作业的，应当按照市水行政主管部门规定的防汛要求对防汛墙进行加固或者改造。
分项禁止 · 「在防汛墙保护范围内，禁止下列危害防汛墙安全的行为：」
-/
def check_80cb2a349fed_22 := review .prohibition 5
theorem rule_80cb2a349fed_22 (xs : List Item) :
    check_80cb2a349fed_22 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_80cb2a349fed_22 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_80cb2a349fed_22 (List.replicate 5 .no) = .clear := by decide
example : check_80cb2a349fed_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_80cb2a349fed_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第二条　本市行政区域内的企业与职工一方就劳动关系有关事项进行集体协商和签订、履行集体合同，适用本条例。
地域和事项 · 「本市行政区域内的企业与职工一方就劳动关系有关事项进行集体协商和签订、履行集体合同，适用本条例。」
-/
def domain_1a6e6038a7bd_2 : Domain := ⟨"上海市", "", "的企业与职工一方就劳动关系有关事项进行集体协商和签订、履行集体合同", false⟩
def check_1a6e6038a7bd_2 := route domain_1a6e6038a7bd_2
theorem rule_1a6e6038a7bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1a6e6038a7bd_2 p c fact other = .included ↔ territory domain_1a6e6038a7bd_2 p c ∧
    fact domain_1a6e6038a7bd_2.subject = .yes ∧ (domain_1a6e6038a7bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1a6e6038a7bd_2 p c fact other
example : check_1a6e6038a7bd_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_1a6e6038a7bd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1a6e6038a7bd_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第九条　协商代表应当履行下列职责：
（一）参加集体协商；
（二）搜集与集体协商有关的情况和资料；
（三）听取本方人员的意见，回答本方人员的询问；
（四）参加集体协商争议的处理；
（五）其他需要履行的集体协商职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_1a6e6038a7bd_9 := review .obligation 5
theorem rule_1a6e6038a7bd_9 (xs : List Item) :
    check_1a6e6038a7bd_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1a6e6038a7bd_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1a6e6038a7bd_9 (List.replicate 5 .yes) = .clear := by decide
example : check_1a6e6038a7bd_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_1a6e6038a7bd_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第十一条　协商代表应当履行下列义务：
（一）维护企业正常的生产、工作秩序；
（二）保守在集体协商过程中知悉的企业的商业秘密；
（三）遵守集体协商双方约定的纪律，不散布协商过程中不宜外传的信息。
分项义务 · 「协商代表应当履行下列义务：」
-/
def check_1a6e6038a7bd_11 := review .obligation 3
theorem rule_1a6e6038a7bd_11 (xs : List Item) :
    check_1a6e6038a7bd_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1a6e6038a7bd_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1a6e6038a7bd_11 (List.replicate 3 .yes) = .clear := by decide
example : check_1a6e6038a7bd_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_1a6e6038a7bd_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第二条　本市行政区域内非机动车的生产、销售、登记、通行、停放、充电以及相关安全管理活动，适用本条例。
地域和事项 · 「本市行政区域内非机动车的生产、销售、登记、通行、停放、充电以及相关安全管理活动，适用本条例。」
-/
def domain_6ce655c35f24_2 : Domain := ⟨"上海市", "", "非机动车的生产、销售、登记、通行、停放、充电以及相关安全管理活动", false⟩
def check_6ce655c35f24_2 := route domain_6ce655c35f24_2
theorem rule_6ce655c35f24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ce655c35f24_2 p c fact other = .included ↔ territory domain_6ce655c35f24_2 p c ∧
    fact domain_6ce655c35f24_2.subject = .yes ∧ (domain_6ce655c35f24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ce655c35f24_2 p c fact other
example : check_6ce655c35f24_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_6ce655c35f24_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ce655c35f24_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第三十六条　非机动车驾驶人受到行政处罚、有下列情形之一的，将其相关信息纳入本市公共信用信息服务平台：
（一）电动自行车驾驶人一年内有不按交通信号指示行驶、逆向行驶等严重道路交通违法行为十次以上的；
（二）驶入高速公路、城市快速路、越江桥隧等禁止非机动车通行区域三次以上的；
（三）驾驶加装动力装置的人力三轮车上道路行驶三次以上的；
（四）使用伪造、变造或者其他车辆的非机动车号牌的；
（五）一年内逾期不履行道路交通违法行政处罚决定累积达到五次以上的。
使用电动自行车从事快递、外卖等网约配送活动的企业未按规定履行交通安全或者消防安全管理义务，被责令停业整顿或者一年内被处以三次以上数额较大罚款的，将其相关信息纳入本市公共信用信息服务平台。
列举情形之一 · 「非机动车驾驶人受到行政处罚、有下列情形之一的，将其相关信息纳入本市公共信用信息服务平台：」
-/
def check_6ce655c35f24_36 := review .alternative 5
theorem rule_6ce655c35f24_36 (xs : List Item) :
    check_6ce655c35f24_36 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_6ce655c35f24_36 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_6ce655c35f24_36 (List.replicate 5 .no) = .clear := by decide
example : check_6ce655c35f24_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_6ce655c35f24_36 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文
第二条　本市行政区域内非物质文化遗产的调查、保存、认定、利用、传承、传播等保护活动及相关管理工作，适用本条例。
地域和事项 · 「本市行政区域内非物质文化遗产的调查、保存、认定、利用、传承、传播等保护活动及相关管理工作，适用本条例。」
-/
def domain_866ab8169fa6_2 : Domain := ⟨"上海市", "", "非物质文化遗产的调查、保存、认定、利用、传承、传播等保护活动及相关管理工作", false⟩
def check_866ab8169fa6_2 := route domain_866ab8169fa6_2
theorem rule_866ab8169fa6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_866ab8169fa6_2 p c fact other = .included ↔ territory domain_866ab8169fa6_2 p c ∧
    fact domain_866ab8169fa6_2.subject = .yes ∧ (domain_866ab8169fa6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_866ab8169fa6_2 p c fact other
example : check_866ab8169fa6_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_866ab8169fa6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_866ab8169fa6_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文
第二十八条　市和区、县文化行政管理部门对本级人民政府批准、公布的非物质文化遗产代表性项目，可以认定代表性传承人。代表性传承人包括个人和团体。
非物质文化遗产代表性项目的代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产；
（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
（三）积极开展传承活动。
认定非物质文化遗产代表性项目的代表性传承人，应当参照执行本条例有关非物质文化遗产代表性项目评审的规定。
市和区、县文化行政管理部门应当将认定的非物质文化遗产代表性项目的代表性传承人名单向社会公布，并建立代表性传承人档案。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当符合下列条件：」
-/
def check_866ab8169fa6_28 := review .obligation 3
theorem rule_866ab8169fa6_28 (xs : List Item) :
    check_866ab8169fa6_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_866ab8169fa6_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_866ab8169fa6_28 (List.replicate 3 .yes) = .clear := by decide
example : check_866ab8169fa6_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_866ab8169fa6_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文
第二条　本条例适用于本市行政区域内录有内容的录音带、唱片、激光唱盘、录像带、激光视盘（含数码激光视盘）、激光唱视盘等音像制品的出版、制作、复制、进口、批发、零售、出租和放映等经营活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内录有内容的录音带、唱片、激光唱盘、录像带、激光视盘（含数码激光视盘）、激光唱视盘等音像制品的出版、制作、复制、进口、批发、零售、出租和放映等经营活动及其管理。」
-/
def domain_1b77d9107148_2 : Domain := ⟨"上海市", "", "录有内容的录音带、唱片、激光唱盘、录像带、激光视盘（含数码激光视盘）、激光唱视盘等音像制品的出版、制作、复制、进口、批发、零售、出租和放映等经营活动及其管理", false⟩
def check_1b77d9107148_2 := route domain_1b77d9107148_2
theorem rule_1b77d9107148_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b77d9107148_2 p c fact other = .included ↔ territory domain_1b77d9107148_2 p c ∧
    fact domain_1b77d9107148_2.subject = .yes ∧ (domain_1b77d9107148_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b77d9107148_2 p c fact other
example : check_1b77d9107148_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_1b77d9107148_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b77d9107148_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文
第九条　从事音像制品出版、制作、复制、批发和零售业务，应当具备下列条件：
（一）有音像制品相关经营单位的名称、章程；
（二）有确定的业务范围；
（三）有适应业务范围需要的组织机构和人员；
（四）有适应业务范围需要的资金、设备和场所；
（五）法律、行政法规规定的其他条件。
分项义务 · 「从事音像制品出版、制作、复制、批发和零售业务，应当具备下列条件：」
-/
def check_1b77d9107148_9 := review .obligation 5
theorem rule_1b77d9107148_9 (xs : List Item) :
    check_1b77d9107148_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1b77d9107148_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1b77d9107148_9 (List.replicate 5 .yes) = .clear := by decide
example : check_1b77d9107148_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_1b77d9107148_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文
第四十二条　市、区人大财经委向本级人大常委会提出关于本级预算调整方案的审查结果报告。
审查结果报告应当包括下列内容：
（一）对预算调整方案是否符合《中华人民共和国预算法》作出评价；
（二）预算调整收入和支出的基本情况；
（三）对调整的项目和资金安排等事项是否合理作出评价；
（四）对本级人大常委会批准预算调整方案提出建议；
（五）对执行调整后的预算提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_9b22b1f1488f_42 := review .obligation 5
theorem rule_9b22b1f1488f_42 (xs : List Item) :
    check_9b22b1f1488f_42 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9b22b1f1488f_42 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9b22b1f1488f_42 (List.replicate 5 .yes) = .clear := by decide
example : check_9b22b1f1488f_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_9b22b1f1488f_42 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文
第四十八条　市、区人大财经委向本级人大常委会提出关于本级决算草案的审查结果报告。
审查结果报告应当包括下列内容：
（一）本级决算收入和支出的基本情况；
（二）对本级决算的总体评价；
（三）对本级人大常委会批准决算提出建议；
（四）对本级决算中存在的问题提出改进意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_9b22b1f1488f_48 := review .obligation 4
theorem rule_9b22b1f1488f_48 (xs : List Item) :
    check_9b22b1f1488f_48 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9b22b1f1488f_48 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9b22b1f1488f_48 (List.replicate 4 .yes) = .clear := by decide
example : check_9b22b1f1488f_48 (List.replicate 4 .unknown) = .pending := by decide
example : check_9b22b1f1488f_48 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文
第二条　本市行政区域内未成年人犯罪的预防，适用本条例。
地域和事项 · 「本市行政区域内未成年人犯罪的预防，适用本条例。」
-/
def domain_861079669184_2 : Domain := ⟨"上海市", "", "未成年人犯罪的预防", false⟩
def check_861079669184_2 := route domain_861079669184_2
theorem rule_861079669184_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_861079669184_2 p c fact other = .included ↔ territory domain_861079669184_2 p c ∧
    fact domain_861079669184_2.subject = .yes ∧ (domain_861079669184_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_861079669184_2 p c fact other
example : check_861079669184_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_861079669184_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_861079669184_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文
第四条　市、区人民政府在预防未成年人犯罪方面履行下列职责：
（一）制定预防未成年人犯罪工作规划，将预防未成年人犯罪工作纳入同级国民经济和社会发展规划，相关经费列入同级财政预算；
（二）推进实施预防未成年人犯罪相关法律、法规、规划、计划，制定完善相关政策，组织开展检查、监测评估和考核；
（三）建立健全预防未成年人犯罪工作支持体系；
（四）组织开展预防未成年人犯罪宣传教育；
（五）其他预防未成年人犯罪工作职责。
乡镇人民政府和街道办事处按照本条例规定，建立健全预防未成年人犯罪工作协调制度，定期召开专题会议，掌握基础数据，建立重点个案研究和快速处置机制，保障专门工作和项目经费，整合各方资源，做好本辖区内的预防未成年人犯罪工作。
分项义务 · 「市、区人民政府在预防未成年人犯罪方面履行下列职责：」
-/
def check_861079669184_4 := review .obligation 5
theorem rule_861079669184_4 (xs : List Item) :
    check_861079669184_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_861079669184_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_861079669184_4 (List.replicate 5 .yes) = .clear := by decide
example : check_861079669184_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_861079669184_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第三十七条　生产、销售散装食品应当遵守下列要求：
（一）设立专区或者专柜；
（二）使用防尘遮盖、设置隔离设施、提供专用容器和取用工具，并定期清洗消毒；
（三）不得混装不同批次的散装食品；
（四）符合保证食品安全所需的温度、湿度等特殊要求；
（五）在散装食品的容器、外包装上标明食品的名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式等内容；
（六）法律、法规、规章规定的其他要求。
食品经营者应当使用符合食品安全标准要求的包装材料销售直接入口食品。
分项义务 · 「生产、销售散装食品应当遵守下列要求：」
-/
def check_aabc3adf7d85_37 := review .obligation 6
theorem rule_aabc3adf7d85_37 (xs : List Item) :
    check_aabc3adf7d85_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aabc3adf7d85_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aabc3adf7d85_37 (List.replicate 6 .yes) = .clear := by decide
example : check_aabc3adf7d85_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_aabc3adf7d85_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第三十九条　餐饮服务提供者提供餐饮服务时应当符合下列要求：
（一）经营场所符合公共场所卫生要求；
（二）营业时段安排食品安全管理人员开展监督管理工作；
（三）食品加工制作关键区域安装视频监控设备的，确保设备安装、运行符合相关技术规范和管理要求；
（四）提供公筷、公匙等公用餐具；不得向消费者提供不符合食品安全标准和要求的餐具、饮具；
（五）法律、法规、规章规定的其他要求。
鼓励餐饮服务提供者采用电子显示屏、透明玻璃墙、互联网等方式，公开食品加工过程、食品原料及其来源信息。
分项义务 · 「餐饮服务提供者提供餐饮服务时应当符合下列要求：」
-/
def check_aabc3adf7d85_39 := review .obligation 5
theorem rule_aabc3adf7d85_39 (xs : List Item) :
    check_aabc3adf7d85_39 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aabc3adf7d85_39 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aabc3adf7d85_39 (List.replicate 5 .yes) = .clear := by decide
example : check_aabc3adf7d85_39 (List.replicate 5 .unknown) = .pending := by decide
example : check_aabc3adf7d85_39 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第四十一条　从事餐饮配送服务的，应当遵守下列要求：
（一）配送人员应当依法取得健康证明；
（二）配送膳食的箱（包）应当专用，定期清洁、消毒；
（三）符合保证食品安全所需的温度等特殊要求；
（四）使用符合食品安全标准的餐具、饮具、容器和包装材料；
（五）法律、法规、规章规定的其他要求。
餐饮服务提供者应当对配送的直接入口食品使用封签或者使用具备封签功能的食品包装物予以封口。未封口或者封签损坏的，配送人员有权拒绝配送，消费者有权拒绝接收。
分项义务 · 「从事餐饮配送服务的，应当遵守下列要求：」
-/
def check_aabc3adf7d85_41 := review .obligation 5
theorem rule_aabc3adf7d85_41 (xs : List Item) :
    check_aabc3adf7d85_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aabc3adf7d85_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aabc3adf7d85_41 (List.replicate 5 .yes) = .clear := by decide
example : check_aabc3adf7d85_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_aabc3adf7d85_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第六十五条　食品摊贩从事食品经营，应当具备下列条件：
（一）摊位与公共厕所、倒粪池、化粪池、污水池、垃圾场（站）等污染源直线距离在二十五米以上；
（二）有与经营的食品品种、数量相适应的生产、加工、贮存、清洗、消毒、冷藏等设施或者设备；
（三）需要在现场对食品或者工具、容器进行清洗的，应当配备具有给排水条件的清洁设施或者设备；
（四）配有防雨、防尘、防污染、防虫、防蝇等设施以及加盖或者密闭的废弃物收集容器。
禁止食品摊贩在距离幼儿园、中小学校门口一百米范围内设摊经营。
分项义务 · 「食品摊贩从事食品经营，应当具备下列条件：」
-/
def check_aabc3adf7d85_65 := review .obligation 4
theorem rule_aabc3adf7d85_65 (xs : List Item) :
    check_aabc3adf7d85_65 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_aabc3adf7d85_65 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_aabc3adf7d85_65 (List.replicate 4 .yes) = .clear := by decide
example : check_aabc3adf7d85_65 (List.replicate 4 .unknown) = .pending := by decide
example : check_aabc3adf7d85_65 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第六十六条　食品摊贩从事食品经营，应当遵循下列要求：
（一）持有并公示有效健康证明；
（二）悬挂食品摊贩临时经营公示卡，并按照公示卡所载明的事项从事经营活动；
（三）不得经营生食水产品等生食类食品以及不符合法律、法规、规章或者食品安全标准规定的其他食品；
（四）使用无毒、无害、清洁的食品包装材料、容器和售货工具；
（五）从业人员应当保持个人卫生，将手洗净，穿戴清洁的工作衣、帽；
（六）用水应当符合国家规定的生活饮用水卫生标准，使用的洗涤剂、消毒剂应当对人体安全、无害，防止对食品造成污染；
（七）法律、法规、规章规定的其他要求。
食品摊贩应当在区人民政府划定的临时区域（点）和固定时段内经营，遵守市容环境卫生管理的有关规定，保证市容环境整洁。
分项义务 · 「食品摊贩从事食品经营，应当遵循下列要求：」
-/
def check_aabc3adf7d85_66 := review .obligation 7
theorem rule_aabc3adf7d85_66 (xs : List Item) :
    check_aabc3adf7d85_66 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_aabc3adf7d85_66 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_aabc3adf7d85_66 (List.replicate 7 .yes) = .clear := by decide
example : check_aabc3adf7d85_66 (List.replicate 7 .unknown) = .pending := by decide
example : check_aabc3adf7d85_66 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护及其相关的管理活动。
前款所称的饮用水水源，是指向自来水供水企业提供原水的地表水水源。包括黄浦江上游饮用水水源、青草沙饮用水水源、陈行饮用水水源、崇明东风西沙饮用水水源和其他饮用水水源。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护及其相关的管理活动。」
-/
def domain_7cffcf441d6c_2 : Domain := ⟨"上海市", "", "饮用水水源的保护及其相关的管理活动", false⟩
def check_7cffcf441d6c_2 := route domain_7cffcf441d6c_2
theorem rule_7cffcf441d6c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cffcf441d6c_2 p c fact other = .included ↔ territory domain_7cffcf441d6c_2 p c ∧
    fact domain_7cffcf441d6c_2.subject = .yes ∧ (domain_7cffcf441d6c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cffcf441d6c_2 p c fact other
example : check_7cffcf441d6c_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_7cffcf441d6c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cffcf441d6c_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文
第十二条　在饮用水水源二级保护区内，禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）设置固体废物贮存、堆放场所；
（四）设置畜禽养殖场、养殖小区；
（五）危险品水上过驳作业；
（六）向水体排放生活垃圾、污水；
（七）在水体清洗车辆；
（八）在水体清洗装贮过油类或者有毒有害污染物的容器和包装器材；
（九）冲洗船舶甲板，向水体排放船舶洗舱水、压舱水；
（十）在黄浦江上游饮用水水源保护区中的淀山湖、元荡内从事投饵养殖；
（十一）向水体排放其他各类可能污染水体的物质。
市和区人民政府应当在饮用水水源二级保护区内，组织建设污水收集管网。
在饮用水水源二级保护区内，已建成的排放污染物的建设项目，由市或者区人民政府责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，禁止下列行为：」
-/
def check_7cffcf441d6c_12 := review .prohibition 11
theorem rule_7cffcf441d6c_12 (xs : List Item) :
    check_7cffcf441d6c_12 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_7cffcf441d6c_12 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_7cffcf441d6c_12 (List.replicate 11 .no) = .clear := by decide
example : check_7cffcf441d6c_12 (List.replicate 11 .unknown) = .pending := by decide
example : check_7cffcf441d6c_12 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文
第二条　本市行政区域内促进高等教育发展以及相关保障、服务和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内促进高等教育发展以及相关保障、服务和管理等活动，适用本条例。」
-/
def domain_5afeaa5b644d_2 : Domain := ⟨"上海市", "", "促进高等教育发展以及相关保障、服务和管理等活动", false⟩
def check_5afeaa5b644d_2 := route domain_5afeaa5b644d_2
theorem rule_5afeaa5b644d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5afeaa5b644d_2 p c fact other = .included ↔ territory domain_5afeaa5b644d_2 p c ∧
    fact domain_5afeaa5b644d_2.subject = .yes ∧ (domain_5afeaa5b644d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5afeaa5b644d_2 p c fact other
example : check_5afeaa5b644d_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_5afeaa5b644d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5afeaa5b644d_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
