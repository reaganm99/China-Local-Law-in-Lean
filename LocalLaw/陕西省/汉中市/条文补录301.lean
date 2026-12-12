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

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第二条　本条例适用于本市行政区域内住宅小区的物业服务监督活动。
地域和事项 · 「本条例适用于本市行政区域内住宅小区的物业服务监督活动。」
-/
def domain_6e1c84881818_2 : Domain := ⟨"陕西省", "汉中市", "住宅小区的物业服务监督活动", false⟩
def check_6e1c84881818_2 := route domain_6e1c84881818_2
theorem rule_6e1c84881818_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6e1c84881818_2 p c fact other = .included ↔ territory domain_6e1c84881818_2 p c ∧
    fact domain_6e1c84881818_2.subject = .yes ∧ (domain_6e1c84881818_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6e1c84881818_2 p c fact other
example : check_6e1c84881818_2 "陕西省" "汉中市" (fun _ => .yes) .no = .included := by decide
example : check_6e1c84881818_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6e1c84881818_2 "陕西省" "汉中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第八条　市、县（区）住房和城乡建设主管部门对住宅小区物业服务实施统一监督管理，具体履行下列职责：
（一）宣传贯彻执行物业服务管理相关法律法规、政策制度；
（二）监督管理辖区内物业服务人及其从业人员；
（三）指导、监督辖区内维修资金的筹集、管理和使用；
（四）组织对辖区内业主委员会、物业管理委员会成员和物业服务工作人员开展培训；
（五）指导街道办事处或者镇人民政府实施与物业服务管理相关的工作；
（六）监督建设单位履行建筑工程质量保修责任，监督检查建筑装饰装修等活动；
（七）指导、监督辖区内的物业服务行业协会依法开展活动；
（八）落实物业服务管理方面的其他监督管理职责。
分项义务 · 「市、县（区）住房和城乡建设主管部门对住宅小区物业服务实施统一监督管理，具体履行下列职责：」
-/
def check_6e1c84881818_8 := review .obligation 8
theorem rule_6e1c84881818_8 (xs : List Item) :
    check_6e1c84881818_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6e1c84881818_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6e1c84881818_8 (List.replicate 8 .yes) = .clear := by decide
example : check_6e1c84881818_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_6e1c84881818_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第十条　街道办事处、镇人民政府应当履行下列职责：
（一）组织、指导和协调本辖区内各物业服务区域业主大会的成立，业主委员会的选举和换届、物业管理委员会的组建；
（二）指导和监督业主大会、业主委员会和物业管理委员会依法履行职责；
（三）协调和监督老旧小区物业服务管理以及物业服务管理与社区建设之间的关系。
街道办事处、镇人民政府可以根据需要，明确相关机构，指定专（兼）职人员，负责指导和监督物业服务活动。
分项义务 · 「街道办事处、镇人民政府应当履行下列职责：」
-/
def check_6e1c84881818_10 := review .obligation 3
theorem rule_6e1c84881818_10 (xs : List Item) :
    check_6e1c84881818_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6e1c84881818_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6e1c84881818_10 (List.replicate 3 .yes) = .clear := by decide
example : check_6e1c84881818_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_6e1c84881818_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第十五条　业主委员会是业主大会的执行机构，由业主大会选举产生，向业主大会负责并报告工作，在社区党组织的指导下开展工作，受业主大会和业主监督。业主委员会应当履行下列职责：
（一）召集业主大会会议，报告物业服务的实施情况；
（二）代表业主与物业服务人签订物业服务合同；
（三）及时了解业主、其他物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施；
（五）业主大会赋予的其他职责。
分项义务 · 「业主委员会应当履行下列职责：」
-/
def check_6e1c84881818_15 := review .obligation 5
theorem rule_6e1c84881818_15 (xs : List Item) :
    check_6e1c84881818_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6e1c84881818_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6e1c84881818_15 (List.replicate 5 .yes) = .clear := by decide
example : check_6e1c84881818_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_6e1c84881818_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第三十条　物业服务人不得实施下列行为：
（一）采取停止供电、供水、供热、供气等方式催交物业服务费；
（二）以通知、声明、告示等方式作出对业主不公平、不合理的规定，或者减轻、免除其损害业主合法权益应当承担的责任；
（三）损坏、隐匿、销毁物业资料和财物；
（四）违法收集、保存和使用在物业服务过程中获取的业主个人信息；
（五）违反法律法规规定的其他行为。
分项禁止 · 「物业服务人不得实施下列行为：」
-/
def check_6e1c84881818_30 := review .prohibition 5
theorem rule_6e1c84881818_30 (xs : List Item) :
    check_6e1c84881818_30 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_6e1c84881818_30 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_6e1c84881818_30 (List.replicate 5 .no) = .clear := by decide
example : check_6e1c84881818_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_6e1c84881818_30 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文
第二十六条　供水单位应当履行下列义务：
（一）供水水量、水质和水压符合国家规定标准，供水安全稳定；
（二）依照核定的价格计量收费；
（三）定期检查、维护供水设施；
（四）设立供水事故抢修电话，并向社会公布；
（五）建立规范的供水档案管理制度；
（六）建立水源水、出厂水、管网末梢水水质定期检测制度，并向市、县（区）人民政府卫健部门和水行政主管部门报告检测结果；
（七）接受水行政主管部门、卫健、生态环境等部门和用水户的监督。
分项义务 · 「供水单位应当履行下列义务：」
-/
def check_30ee02ec2b22_26 := review .obligation 7
theorem rule_30ee02ec2b22_26 (xs : List Item) :
    check_30ee02ec2b22_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_30ee02ec2b22_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_30ee02ec2b22_26 (List.replicate 7 .yes) = .clear := by decide
example : check_30ee02ec2b22_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_30ee02ec2b22_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文
第二十七条　用水户应当遵守下列规定：
（一）节约用水；
（二）按时交纳水费，不得拖欠或者拒付；
（三）不得擅自改变用水性质；
（四）不得盗用或者擅自向其他单位和个人转供用水；
（五）不得在公共供水管道上直接装泵抽水；
（六）变更或者终止用水，应到供水单位办理相关手续；
（七）管好入户设施，防止漏水爆管等。
分项义务 · 「用水户应当遵守下列规定：」
-/
def check_30ee02ec2b22_27 := review .obligation 7
theorem rule_30ee02ec2b22_27 (xs : List Item) :
    check_30ee02ec2b22_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_30ee02ec2b22_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_30ee02ec2b22_27 (List.replicate 7 .yes) = .clear := by decide
example : check_30ee02ec2b22_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_30ee02ec2b22_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_dec71b6852e1_2 : Domain := ⟨"陕西省", "汉中市", "大气污染防治及其监督管理活动", false⟩
def check_dec71b6852e1_2 := route domain_dec71b6852e1_2
theorem rule_dec71b6852e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dec71b6852e1_2 p c fact other = .included ↔ territory domain_dec71b6852e1_2 p c ∧
    fact domain_dec71b6852e1_2.subject = .yes ∧ (domain_dec71b6852e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dec71b6852e1_2 p c fact other
example : check_dec71b6852e1_2 "陕西省" "汉中市" (fun _ => .yes) .no = .included := by decide
example : check_dec71b6852e1_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dec71b6852e1_2 "陕西省" "汉中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文
第二条　本条例适用于本市行政区域内文明行为促进工作及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作及其相关活动。」
-/
def domain_a28afd057b94_2 : Domain := ⟨"陕西省", "汉中市", "文明行为促进工作及其相关活动", false⟩
def check_a28afd057b94_2 := route domain_a28afd057b94_2
theorem rule_a28afd057b94_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a28afd057b94_2 p c fact other = .included ↔ territory domain_a28afd057b94_2 p c ∧
    fact domain_a28afd057b94_2.subject = .yes ∧ (domain_a28afd057b94_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a28afd057b94_2 p c fact other
example : check_a28afd057b94_2 "陕西省" "汉中市" (fun _ => .yes) .no = .included := by decide
example : check_a28afd057b94_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a28afd057b94_2 "陕西省" "汉中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文
第二十四条　公共停车场和向社会提供经营服务的专用停车场、临时停车场的经营者应当遵守下列规定：
（一）在出入口显著位置设置统一的停车场标志牌，标明停车场名称、车位数量、收费标准、开放时间、监督电话；
（二）制定车辆停放、安全保卫、消防、防汛等管理制度；
（三）禁止载有易燃、易爆、有毒、有害等危险物品的车辆入场停放；
（四）配置智能化停车管理系统，并确保照明、通讯、给水排水、通风、消防、视频监控、停车引导、新能源汽车充电等设施的正常使用；
（五）维护车辆停放和行驶秩序，规范设置停车标志、标线，并保持标志、标线清晰完整；
（六）保持停车场环境卫生整洁；
（七）法律、法规的其他规定。
分项义务 · 「公共停车场和向社会提供经营服务的专用停车场、临时停车场的经营者应当遵守下列规定：」
-/
def check_81c89f070323_24 := review .obligation 7
theorem rule_81c89f070323_24 (xs : List Item) :
    check_81c89f070323_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_81c89f070323_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_81c89f070323_24 (List.replicate 7 .yes) = .clear := by decide
example : check_81c89f070323_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_81c89f070323_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文
第二十九条　机动车驾驶人在停车场停放车辆应当遵守下列规定：
（一）服从引导，在划定的车位内按照标志有序停放；
（二）按照规定交纳停车费用；
（三）不得违规占用无障碍停车泊位、新能源汽车充电泊位；
（四）不得装载易燃、易爆、有毒、有害等危险物品进入停车场；
（五）不得占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散的行为；
（六）不得占用、堵塞、封闭消防车通道，妨碍消防车通行；
（七）法律、法规的其他规定。
分项义务 · 「机动车驾驶人在停车场停放车辆应当遵守下列规定：」
-/
def check_81c89f070323_29 := review .obligation 7
theorem rule_81c89f070323_29 (xs : List Item) :
    check_81c89f070323_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_81c89f070323_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_81c89f070323_29 (List.replicate 7 .yes) = .clear := by decide
example : check_81c89f070323_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_81c89f070323_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文
第三十条　任何单位和个人未经许可不得实施下列行为：
（一）设置地桩、地锁等障碍物等方式侵占公共场地，作为停车泊位使用；
（二）实施圈地、划片等方式侵占公共场地，作为停车泊位收费；
（三）利用免费的公共停车场、道路临时停车泊位收费；
（四）损坏停车设施；
（五）擅自在景区和村庄设置栏杆进行收费；
（六）违反法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人未经许可不得实施下列行为：」
-/
def check_81c89f070323_30 := review .prohibition 6
theorem rule_81c89f070323_30 (xs : List Item) :
    check_81c89f070323_30 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_81c89f070323_30 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_81c89f070323_30 (List.replicate 6 .no) = .clear := by decide
example : check_81c89f070323_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_81c89f070323_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文
第二条　本条例适用于本市行政区域内电动车的生产、销售、登记、通行以及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内电动车的生产、销售、登记、通行以及相关管理活动。」
-/
def domain_9a52990f049d_2 : Domain := ⟨"陕西省", "汉中市", "电动车的生产、销售、登记、通行以及相关管理活动", false⟩
def check_9a52990f049d_2 := route domain_9a52990f049d_2
theorem rule_9a52990f049d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a52990f049d_2 p c fact other = .included ↔ territory domain_9a52990f049d_2 p c ∧
    fact domain_9a52990f049d_2.subject = .yes ∧ (domain_9a52990f049d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a52990f049d_2 p c fact other
example : check_9a52990f049d_2 "陕西省" "汉中市" (fun _ => .yes) .no = .included := by decide
example : check_9a52990f049d_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a52990f049d_2 "陕西省" "汉中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文
第十五条　市、县（区）人民政府应当对陕南民歌代表性传承人给予场所、经费等支持，保障其开展传承传播活动。鼓励陕南民歌代表性传承人设立传习所（工作室）开展传承传播活动。
陕南民歌代表性传承人选按照非物质文化遗产代表性项目的代表性传承人认定程序执行。代表性传承人应当履行下列义务：
（一）开展传承活动、培养后续人才；
（二）妥善保存相关的实物、资料；
（三）配合文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传。
分项义务 · 「代表性传承人应当履行下列义务：」
-/
def check_9d6f774e93e3_15 := review .obligation 4
theorem rule_9d6f774e93e3_15 (xs : List Item) :
    check_9d6f774e93e3_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9d6f774e93e3_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9d6f774e93e3_15 (List.replicate 4 .yes) = .clear := by decide
example : check_9d6f774e93e3_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_9d6f774e93e3_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文
第四条　市人民政府、宁强县人民政府应当加强青木川名镇保护利用与管理工作，将其纳入国民经济和社会发展规划，所需保护经费列入本级财政预算。
宁强县人民政府应当建立青木川名镇保护工作协调机制，及时研究处理青木川名镇保护工作中的重大问题。
市、县住房和城乡建设行政主管部门会同文物主管部门，负责做好青木川名镇保护利用工作的指导协调、监督管理。市、县发展和改革、公安、民政、财政、自然资源、生态环境、交通运输、水利、农业农村、林业、应急管理、市场监督管理等部门在各自职责范围内，做好青木川名镇的保护利用相关工作。
青木川镇人民政府是青木川名镇的保护责任人，具体负责青木川名镇日常保护管理工作，履行下列职责：
（一）宣传、贯彻有关法律法规；
（二）参与编制和组织实施保护规划；
（三）组织或协助有关机构调查、收集、整理、研究名镇历史文化遗产；
（四）建设、管理和维护名镇基础设施和公共设施，组织名镇保护利用项目的实施；
（五）组织开展名镇的宣传推广、展览展示、对外交流；
（六）负责名镇保护、利用等日常管理工作，协调处理各类相关投诉和纠纷；
宁强县青木川景区管理委员会按照职责分工协助镇人民政府做好青木川名镇的保护管理工作。青木川镇所在地村民委员会按照镇人民政府工作安排，做好青木川名镇的保护管理工作。
分项义务 · 「青木川镇人民政府是青木川名镇的保护责任人，具体负责青木川名镇日常保护管理工作，履行下列职责：」
-/
def check_eba5f5834ae0_4 := review .obligation 6
theorem rule_eba5f5834ae0_4 (xs : List Item) :
    check_eba5f5834ae0_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_eba5f5834ae0_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_eba5f5834ae0_4 (List.replicate 6 .yes) = .clear := by decide
example : check_eba5f5834ae0_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_eba5f5834ae0_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文
第十条　市、县（区）文化主管部门应当确定汉中藤编项目保护单位。保护单位应当具备实施保护规划和开展传承展示活动的能力，并履行下列职责：
（一）依据汉中藤编专项保护规划制定年度保护计划；
（二）收集实物、资料，并登记、整理、建档；
（三）保护相关场所；
（四）开展传承、展示、交流和利用活动；
（五）按规定使用项目保护资金，为项目保护提供保障条件；
（六）推荐汉中藤编代表性传承人，支持其开展传承活动；
（七）定期报告项目保护实施情况。
项目保护单位不履行前款职责的，市、县（区）文化主管部门责令限期改正，逾期未改正的，可以撤销其项目保护单位资格，重新确定项目保护单位。
分项义务 · 「保护单位应当具备实施保护规划和开展传承展示活动的能力，并履行下列职责：」
-/
def check_b990a0f55b61_10 := review .obligation 7
theorem rule_b990a0f55b61_10 (xs : List Item) :
    check_b990a0f55b61_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b990a0f55b61_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b990a0f55b61_10 (List.replicate 7 .yes) = .clear := by decide
example : check_b990a0f55b61_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_b990a0f55b61_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文
第十二条　市、县（区）人民政府应当对汉中藤编代表性传承人给予场所、经费等支持，保障其开展传承传播活动。鼓励汉中藤编代表性传承人设立传习所（工作室）开展传承传播活动。
汉中藤编代表性传承人选按照非物质文化遗产代表性项目的代表性传承人认定程序执行。代表性传承人应当履行下列义务：
（一）开展传承活动、培养后续人才；
（二）妥善保存相关的实物、资料；
（三）配合文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）参与汉中藤编展示、传播等公益性宣传。
分项义务 · 「代表性传承人应当履行下列义务：」
-/
def check_b990a0f55b61_12 := review .obligation 4
theorem rule_b990a0f55b61_12 (xs : List Item) :
    check_b990a0f55b61_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b990a0f55b61_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b990a0f55b61_12 (List.replicate 4 .yes) = .clear := by decide
example : check_b990a0f55b61_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_b990a0f55b61_12 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
