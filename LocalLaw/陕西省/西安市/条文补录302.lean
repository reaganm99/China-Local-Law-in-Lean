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

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文
第二条　本条例适用于本市行政区域内知识产权创造、运用、保护、管理、服务以及相关活动。
本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利。
地域和事项 · 「本条例适用于本市行政区域内知识产权创造、运用、保护、管理、服务以及相关活动。」
-/
def domain_37092a90541d_2 : Domain := ⟨"陕西省", "西安市", "知识产权创造、运用、保护、管理、服务以及相关活动", false⟩
def check_37092a90541d_2 := route domain_37092a90541d_2
theorem rule_37092a90541d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_37092a90541d_2 p c fact other = .included ↔ territory domain_37092a90541d_2 p c ∧
    fact domain_37092a90541d_2.subject = .yes ∧ (domain_37092a90541d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_37092a90541d_2 p c fact other
example : check_37092a90541d_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_37092a90541d_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_37092a90541d_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文
第二条　本市行政区域内的科技创新以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内的科技创新以及相关活动，适用本条例。」
-/
def domain_545fe7bb1520_2 : Domain := ⟨"陕西省", "西安市", "的科技创新以及相关活动", false⟩
def check_545fe7bb1520_2 := route domain_545fe7bb1520_2
theorem rule_545fe7bb1520_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_545fe7bb1520_2 p c fact other = .included ↔ territory domain_545fe7bb1520_2 p c ∧
    fact domain_545fe7bb1520_2.subject = .yes ∧ (domain_545fe7bb1520_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_545fe7bb1520_2 p c fact other
example : check_545fe7bb1520_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_545fe7bb1520_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_545fe7bb1520_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文
第十一条　市秦岭生态环境保护管理部门主要履行下列职责：
（一）贯彻执行有关秦岭生态环境保护的法律法规；
（二）监督秦岭生态环境保护规划的实施；
（三）督促市级有关部门、相关区县人民政府落实秦岭生态环境保护责任，做好秦岭生态环境保护工作；
（四）组织拟订秦岭生态环境保护综合执法工作制度，统筹协调秦岭生态环境保护综合执法工作；
（五）组织协调秦岭生态环境保护重大案件、跨区域案件的查处；
（六）组织实施秦岭生态环境保护网格化管理制度；
（七）建立秦岭生态环境保护综合监管信息系统，发布秦岭生态环境相关信息；
（八）调研秦岭生态环境状况，提出秦岭生态环境保护政策的建议；
（九）组织秦岭生态环境保护宣传教育和培训；
（十）市人民政府规定的其他职责。
分项义务 · 「市秦岭生态环境保护管理部门主要履行下列职责：」
-/
def check_d3c2dd0ec7f5_11 := review .obligation 10
theorem rule_d3c2dd0ec7f5_11 (xs : List Item) :
    check_d3c2dd0ec7f5_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d3c2dd0ec7f5_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d3c2dd0ec7f5_11 (List.replicate 10 .yes) = .clear := by decide
example : check_d3c2dd0ec7f5_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_d3c2dd0ec7f5_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文
第二条　本条例适用于本市行政区域内的税收保障活动。
地域和事项 · 「本条例适用于本市行政区域内的税收保障活动。」
-/
def domain_a364d2d0eba5_2 : Domain := ⟨"陕西省", "西安市", "的税收保障活动", false⟩
def check_a364d2d0eba5_2 := route domain_a364d2d0eba5_2
theorem rule_a364d2d0eba5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a364d2d0eba5_2 p c fact other = .included ↔ territory domain_a364d2d0eba5_2 p c ∧
    fact domain_a364d2d0eba5_2.subject = .yes ∧ (domain_a364d2d0eba5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a364d2d0eba5_2 p c fact other
example : check_a364d2d0eba5_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_a364d2d0eba5_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a364d2d0eba5_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文
第十六条　有关部门和单位应当履行下列义务：
（一）不动产登记机关在办理土地使用权、房屋权属变更登记时，对不能提供税务机关出具的完税凭证、减免税证明、被查封不动产解封决定的，不予办理相关手续；
（二）机动车辆管理部门在办理车辆挂牌、审验手续时，对不能提供车辆购置税、车船税、二手车增值税等完税凭证或者免税证明的，不予办理相关手续；
（三）出入境管理部门应当根据税务机关的通知，依法阻止欠缴税款且未结清应纳税款、滞纳金，又不提供担保的纳税人或者其法定代表人出境；
（四）民政、人力资源和社会保障、科技等行政管理部门及相关社会组织，应当依照法定职责协同财政部门和税务机关对纳税人享受税收优惠政策资格进行认定和检查；
（五）人民银行、商业银行及其他金融机构在税务机关对纳税人、扣缴义务人的开立账户情况、存款账户或者涉嫌税收违法案件人员的储蓄存款依法实施查询、冻结、扣缴税款时，应当依法予以协助；
（六）审计机关应当将审计对象的涉税情况作为审计内容，并将审计发现的涉税问题反馈同级税务机关；
（七）法律、法规规定的其他税收协助事项。
分项义务 · 「有关部门和单位应当履行下列义务：」
-/
def check_a364d2d0eba5_16 := review .obligation 7
theorem rule_a364d2d0eba5_16 (xs : List Item) :
    check_a364d2d0eba5_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a364d2d0eba5_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a364d2d0eba5_16 (List.replicate 7 .yes) = .clear := by decide
example : check_a364d2d0eba5_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_a364d2d0eba5_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文
第十六条　统计调查表的制发必须遵守下列规定：
（一）全市性国民经济和社会发展情况的统计调查表，由市人民政府统计机构制定；
（二）市、区、县人民政府所属部门的专业统计调查表，发到本系统内的，须报同级人民政府统计机构备案；发到本系统外的，须经同级人民政府统计机构批准。
经批准或备案的统计调查表必须附有说明书，标明制表机关、表号、批准或备案部门、批准文号。
分项义务 · 「统计调查表的制发必须遵守下列规定：」
-/
def check_96b0e35bfeda_16 := review .obligation 2
theorem rule_96b0e35bfeda_16 (xs : List Item) :
    check_96b0e35bfeda_16 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_96b0e35bfeda_16 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_96b0e35bfeda_16 (List.replicate 2 .yes) = .clear := by decide
example : check_96b0e35bfeda_16 (List.replicate 2 .unknown) = .pending := by decide
example : check_96b0e35bfeda_16 (List.replicate 1 .no) = .wrongCount := by decide

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文
第五条　本市行政区域内城镇、乡村新建、改建的股份合作制企业，适用本条例。
地域和事项 · 「本市行政区域内城镇、乡村新建、改建的股份合作制企业，适用本条例。」
-/
def domain_76c98eb6d021_5 : Domain := ⟨"陕西省", "西安市", "城镇、乡村新建、改建的股份合作制企业", false⟩
def check_76c98eb6d021_5 := route domain_76c98eb6d021_5
theorem rule_76c98eb6d021_5 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76c98eb6d021_5 p c fact other = .included ↔ territory domain_76c98eb6d021_5 p c ∧
    fact domain_76c98eb6d021_5.subject = .yes ∧ (domain_76c98eb6d021_5.hasReferral = false ∨ other = .no) :=
  included_iff domain_76c98eb6d021_5 p c fact other
example : check_76c98eb6d021_5 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_76c98eb6d021_5 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76c98eb6d021_5 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文
第十条　股份合作制企业章程应当载明下列事项：
（一）企业名称和住所；
（二）企业的宗旨和经营范围；
（三）企业注册资本；
（四）股份设置和股东的出资方式、出资额，在册职工认购股份的数量的最高和最低限额；
（五）企业劳动管理、财务管理的原则；
（六）收益分配及亏损分担办法，优先股股利率；
（七）股东的权利和义务，集体股股权代表产生办法；
（八）股权转让的条件和程序；
（九）企业组织机构的设置、产生、职权和议事规则；
（十）企业的法定代表人产生的程序和职责范围；
（十一）企业终止的条件、程序和清算办法；
（十二）企业章程的修订程序；
（十三）股东大会认为需要规定的其他事项。
分项义务 · 「股份合作制企业章程应当载明下列事项：」
-/
def check_76c98eb6d021_10 := review .obligation 13
theorem rule_76c98eb6d021_10 (xs : List Item) :
    check_76c98eb6d021_10 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_76c98eb6d021_10 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_76c98eb6d021_10 (List.replicate 13 .yes) = .clear := by decide
example : check_76c98eb6d021_10 (List.replicate 13 .unknown) = .pending := by decide
example : check_76c98eb6d021_10 (List.replicate 12 .no) = .wrongCount := by decide

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文
第二条　本条例适用于本市行政区域内的节约用水及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的节约用水及其监督管理活动。」
-/
def domain_4cd559c5f47e_2 : Domain := ⟨"陕西省", "西安市", "的节约用水及其监督管理活动", false⟩
def check_4cd559c5f47e_2 := route domain_4cd559c5f47e_2
theorem rule_4cd559c5f47e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4cd559c5f47e_2 p c fact other = .included ↔ territory domain_4cd559c5f47e_2 p c ∧
    fact domain_4cd559c5f47e_2.subject = .yes ∧ (domain_4cd559c5f47e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4cd559c5f47e_2 p c fact other
example : check_4cd559c5f47e_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_4cd559c5f47e_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4cd559c5f47e_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第二十九条　在道路上驾驶机动车，应当遵守下列规定：
（一）同方向设有二条以上机动车道的，低速载货汽车、三轮汽车、摩托车、拖拉机、轮式自行机械车，在最右侧机动车道行驶；
（二）通过设有方向指示信号灯控制的交叉路口，同方向直行车辆放行时，有左转延长待转区的，左转弯的车辆应当进入待转区等待；
（三）行经人行横道时，应当减速行驶，遇到行人正在通过人行横道，应当停车让行；
（四）夜间在有照明的城市道路上行驶时，不得违规使用远光灯；
（五）载客汽车车厢内放置物品，不得遮挡车窗，不得从车窗、车门以及后备箱处突出到车身以外；
（六）不得有赤脚、穿拖鞋、穿跟高四厘米以上高跟鞋或者以手持方式使用电话及其他电子设备等妨碍安全驾驶的行为；
（七）驾驶二轮摩托车时不得在驾驶人身前载人，不得相互追逐和攀扶其他车辆；
（八）机动车遇有前方交叉路口交通阻塞时，应当依次停在路口以外等候，不得进入路口；已进入路口的车辆不得在路口内停车等候，应立即就近驶出路口；
（九）变更车道应当提前开启转向灯，不得一次性变更两条以上机动车道，但符合交通信号要求的除外；
（十）变更车道时应当让所借车道内行驶的车辆或者行人先行；
（十一）左右两侧车道的车辆向同一车道变更时，右侧车道的车辆让左侧车道的车辆先行；
（十二）右转弯时应当让同方向直行的行人或者直行、左转弯的非机动车先行；
（十三）牵引故障机动车的，在最右侧机动车道行驶。
分项义务 · 「在道路上驾驶机动车，应当遵守下列规定：」
-/
def check_7a974c3dd5b4_29 := review .obligation 13
theorem rule_7a974c3dd5b4_29 (xs : List Item) :
    check_7a974c3dd5b4_29 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_7a974c3dd5b4_29 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_7a974c3dd5b4_29 (List.replicate 13 .yes) = .clear := by decide
example : check_7a974c3dd5b4_29 (List.replicate 13 .unknown) = .pending := by decide
example : check_7a974c3dd5b4_29 (List.replicate 12 .no) = .wrongCount := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第三十二条　公交车进出站点，应当遵守下列规定：
（一）在站点内单排靠边停车；
（二）暂时不能进入站点的，依次单排等候进站；
（三）不得在站点以外的地点临时停车上下乘客；
（四）驶离站点时单排依次按顺序行驶。
分项义务 · 「公交车进出站点，应当遵守下列规定：」
-/
def check_7a974c3dd5b4_32 := review .obligation 4
theorem rule_7a974c3dd5b4_32 (xs : List Item) :
    check_7a974c3dd5b4_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7a974c3dd5b4_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7a974c3dd5b4_32 (List.replicate 4 .yes) = .clear := by decide
example : check_7a974c3dd5b4_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_7a974c3dd5b4_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第三十五条　机动车停放，应当遵守下列规定：
（一）在停车场或者道路停车泊位内按交通标志、标线规定停放，在道路停车泊位内，按顺行方向停放；不得在车行道、人行道、人行横道、禁停区域、导流带、无障碍设施和其他妨碍交通的地点停放；
（二）借道进出停车场或者道路停车泊位，不得妨碍其他车辆或者行人正常通行；
（三）进出停车场、客运站、商场、医院、学校等，遇有停车泊位已满无法进入时，不得占道排队等候。
分项义务 · 「机动车停放，应当遵守下列规定：」
-/
def check_7a974c3dd5b4_35 := review .obligation 3
theorem rule_7a974c3dd5b4_35 (xs : List Item) :
    check_7a974c3dd5b4_35 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7a974c3dd5b4_35 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7a974c3dd5b4_35 (List.replicate 3 .yes) = .clear := by decide
example : check_7a974c3dd5b4_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_7a974c3dd5b4_35 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第三十九条　行人应当遵守下列规定：
（一）按照道路交通信号指示通行，严禁闯红灯；
（二）在人行道内行走，没有人行道的，靠路边行走；
（三）横过道路时，有行人过街设施的，应当走行人过街设施；没有行人过街设施的，应当走人行横道；没有人行横道的，应当观察来往车辆的情况，确认安全后直行通过；遇有机动车让行的，应当快速通过；
（四）不得进入高速公路、城市快速路、机动车专用高架桥或者其他封闭的机动车专用道；
（五）不得在道路上使用电动平衡车、沙滩车、轮滑、滑板车、儿童自行车等运动娱乐和滑行工具；
（六）在车行道上不得拦车、带路、乞讨或者从事散发广告、兜售物品等妨碍交通安全的活动；
（七）不准翻越、倚坐、搬移、踩踏、污损交通隔离设施。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_7a974c3dd5b4_39 := review .obligation 7
theorem rule_7a974c3dd5b4_39 (xs : List Item) :
    check_7a974c3dd5b4_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7a974c3dd5b4_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7a974c3dd5b4_39 (List.replicate 7 .yes) = .clear := by decide
example : check_7a974c3dd5b4_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_7a974c3dd5b4_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第四十条　乘车人应当遵守下列规定：
（一）在机动车道上停车时，不得从机动车左侧上下车；
（二）开关车门不得妨碍其他车辆和行人通行；
（三）机动车行驶中，不得干扰驾驶，不得将身体任何部位伸出车外；
（四）明知驾驶人无驾驶证、饮酒或者有其他交通违法行为的，不得乘坐；
（五）不得违反规定搭乘残疾人机动轮椅车、电动自行车、自行车和人力三轮车；
（六）不得乘坐非法营运的车辆；
（七）乘坐两轮摩托车应当在后座正向骑坐，并戴安全头盔；
（八）乘坐公交车、出租车或者长途汽车应在站点或者指定地点依次候车，待车停稳后，先下后上。
分项义务 · 「乘车人应当遵守下列规定：」
-/
def check_7a974c3dd5b4_40 := review .obligation 8
theorem rule_7a974c3dd5b4_40 (xs : List Item) :
    check_7a974c3dd5b4_40 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7a974c3dd5b4_40 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7a974c3dd5b4_40 (List.replicate 8 .yes) = .clear := by decide
example : check_7a974c3dd5b4_40 (List.replicate 8 .unknown) = .pending := by decide
example : check_7a974c3dd5b4_40 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安市销售燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
原文
第二条　本市行政区域内销售、燃放烟花爆竹的安全管理，适用本条例。
地域和事项 · 「本市行政区域内销售、燃放烟花爆竹的安全管理，适用本条例。」
-/
def domain_f28e34783284_2 : Domain := ⟨"陕西省", "西安市", "销售、燃放烟花爆竹的安全管理", false⟩
def check_f28e34783284_2 := route domain_f28e34783284_2
theorem rule_f28e34783284_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f28e34783284_2 p c fact other = .included ↔ territory domain_f28e34783284_2 p c ∧
    fact domain_f28e34783284_2.subject = .yes ∧ (domain_f28e34783284_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f28e34783284_2 p c fact other
example : check_f28e34783284_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_f28e34783284_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f28e34783284_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第二条　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。」
-/
def domain_763c0c26e42b_2 : Domain := ⟨"陕西省", "西安市", "犬只的饲养、经营以及相关管理活动", false⟩
def check_763c0c26e42b_2 := route domain_763c0c26e42b_2
theorem rule_763c0c26e42b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_763c0c26e42b_2 p c fact other = .included ↔ territory domain_763c0c26e42b_2 p c ∧
    fact domain_763c0c26e42b_2.subject = .yes ∧ (domain_763c0c26e42b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_763c0c26e42b_2 p c fact other
example : check_763c0c26e42b_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_763c0c26e42b_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_763c0c26e42b_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第三十三条　社区居民委员会、村民委员会应当依法做好本居住区限制养犬的自治管理工作，履行下列职责：
（一）协助当地公安机关做好养犬登记监督工作；
（二）协助动物防疫部门做好犬只防疫监督工作；
（三）组织本居住区居民、村民依法制定限制养犬公约，并监督实施；
（四）接受居民、村民对违法养犬行为的举报、投诉，并及时向有关部门报告；
（五）调解因养犬引起的纠纷；
（六）开展依法文明养犬宣传教育，引导、督促养犬人遵守养犬行为规范。
分项义务 · 「社区居民委员会、村民委员会应当依法做好本居住区限制养犬的自治管理工作，履行下列职责：」
-/
def check_763c0c26e42b_33 := review .obligation 6
theorem rule_763c0c26e42b_33 (xs : List Item) :
    check_763c0c26e42b_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_763c0c26e42b_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_763c0c26e42b_33 (List.replicate 6 .yes) = .clear := by decide
example : check_763c0c26e42b_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_763c0c26e42b_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第二条　本市行政区域内集中供热的规划、建设、经营、使用和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内集中供热的规划、建设、经营、使用和管理等活动，适用本条例。」
-/
def domain_e4c0864c3966_2 : Domain := ⟨"陕西省", "西安市", "集中供热的规划、建设、经营、使用和管理等活动", false⟩
def check_e4c0864c3966_2 := route domain_e4c0864c3966_2
theorem rule_e4c0864c3966_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4c0864c3966_2 p c fact other = .included ↔ territory domain_e4c0864c3966_2 p c ∧
    fact domain_e4c0864c3966_2.subject = .yes ∧ (domain_e4c0864c3966_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4c0864c3966_2 p c fact other
example : check_e4c0864c3966_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_e4c0864c3966_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4c0864c3966_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第六十四条　市集中供热行政主管部门应当履行下列职责：
（一）制定全市集中供热管理的相关政策、规范；
（二）负责组织落实市集中供热联席会议的决定；
（三）监督、检查供热企业的运营活动；
（四）监督、指导区县集中供热行政主管部门和开发区管理委员会的集中供热管理工作；
（五）组织开展集中供热行业管理人员的培训；
（六）法律、法规规定的其他职责。
分项义务 · 「市集中供热行政主管部门应当履行下列职责：」
-/
def check_e4c0864c3966_64 := review .obligation 6
theorem rule_e4c0864c3966_64 (xs : List Item) :
    check_e4c0864c3966_64 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e4c0864c3966_64 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e4c0864c3966_64 (List.replicate 6 .yes) = .clear := by decide
example : check_e4c0864c3966_64 (List.replicate 6 .unknown) = .pending := by decide
example : check_e4c0864c3966_64 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第六十五条　区县集中供热行政主管部门和开发区管理委员会应当履行下列职责：
（一）监督、检查其管理范围内供热企业的运营活动；
（二）建立、健全集中供热运行台帐，定期向市集中供热行政主管部门报告；
（三）规范、监督其管理范围内的用户用热行为；
（四）依法查处其管理范围内影响供热设施安全的行为；
（五）组织开展集中供热宣传和专项执法检查。
分项义务 · 「区县集中供热行政主管部门和开发区管理委员会应当履行下列职责：」
-/
def check_e4c0864c3966_65 := review .obligation 5
theorem rule_e4c0864c3966_65 (xs : List Item) :
    check_e4c0864c3966_65 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e4c0864c3966_65 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e4c0864c3966_65 (List.replicate 5 .yes) = .clear := by decide
example : check_e4c0864c3966_65 (List.replicate 5 .unknown) = .pending := by decide
example : check_e4c0864c3966_65 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文
第二条　本条例适用于本市行政区域内的预防和制止家庭暴力工作。
地域和事项 · 「本条例适用于本市行政区域内的预防和制止家庭暴力工作。」
-/
def domain_0e210d04a60f_2 : Domain := ⟨"陕西省", "西安市", "的预防和制止家庭暴力工作", false⟩
def check_0e210d04a60f_2 := route domain_0e210d04a60f_2
theorem rule_0e210d04a60f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e210d04a60f_2 p c fact other = .included ↔ territory domain_0e210d04a60f_2 p c ∧
    fact domain_0e210d04a60f_2.subject = .yes ∧ (domain_0e210d04a60f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e210d04a60f_2 p c fact other
example : check_0e210d04a60f_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_0e210d04a60f_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e210d04a60f_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文
第八条　国家机关、社会团体、企事业单位开展预防和制止家庭暴力工作，应当履行下列职责：
（一）将预防和制止家庭暴力工作纳入社会治安综合治理工作范围；
（二）积极开展预防和制止家庭暴力工作法制宣传教育，加强公民道德建设；
（三）及时化解本单位职工的家庭纠纷。
分项义务 · 「国家机关、社会团体、企事业单位开展预防和制止家庭暴力工作，应当履行下列职责：」
-/
def check_0e210d04a60f_8 := review .obligation 3
theorem rule_0e210d04a60f_8 (xs : List Item) :
    check_0e210d04a60f_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0e210d04a60f_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0e210d04a60f_8 (List.replicate 3 .yes) = .clear := by decide
example : check_0e210d04a60f_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_0e210d04a60f_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文
第九条　社区居民委员会、村民委员会开展预防和制止家庭暴力工作，应当履行下列职责：
（一）制定预防和制止家庭暴力工作的具体措施；
（二）运用多种形式开展创建文明家庭活动；
（三）及时掌握和调解辖区内的家庭纠纷，化解矛盾。
分项义务 · 「社区居民委员会、村民委员会开展预防和制止家庭暴力工作，应当履行下列职责：」
-/
def check_0e210d04a60f_9 := review .obligation 3
theorem rule_0e210d04a60f_9 (xs : List Item) :
    check_0e210d04a60f_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0e210d04a60f_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0e210d04a60f_9 (List.replicate 3 .yes) = .clear := by decide
example : check_0e210d04a60f_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_0e210d04a60f_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文
第十六条　公安、民政、司法行政等部门在接到家庭暴力受害人投诉后，应当履行下列职责：
（一）及时受理；
（二）对不属于自己管辖的，应当移送主管机关处理；
（三）对不属于自己管辖而又必须采取紧急措施的，应当先采取措施制止家庭暴力行为，然后移送主管机关；
（四）为受害人提供必要救助。
分项义务 · 「公安、民政、司法行政等部门在接到家庭暴力受害人投诉后，应当履行下列职责：」
-/
def check_0e210d04a60f_16 := review .obligation 4
theorem rule_0e210d04a60f_16 (xs : List Item) :
    check_0e210d04a60f_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0e210d04a60f_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0e210d04a60f_16 (List.replicate 4 .yes) = .clear := by decide
example : check_0e210d04a60f_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_0e210d04a60f_16 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
