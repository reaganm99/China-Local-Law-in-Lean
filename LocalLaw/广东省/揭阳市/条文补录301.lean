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

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文
第六条　市人民政府设立揭阳古城保护委员会，负责对揭阳古城保护、管理和利用工作的统筹、指导、协调和监督，具体履行下列职责：
（一）研究揭阳古城保护、管理和利用等方面的重大政策；
（二）审议揭阳古城保护相关规划；
（三）督促揭阳古城保护专项资金的落实和使用；
（四）审议揭阳古城保护名录和相关调整方案；
（五）审议揭阳古城保护工作年度实施计划；
（六）指导、协调揭阳古城保护工作中的重大事项；
（七）本条例规定和市人民政府赋予的其他职责。
揭阳古城保护委员会由市人民政府、榕城区人民政府以及相关职能部门的负责人组成，其产生、任期和议事规则由市人民政府确定。
分项义务 · 「市人民政府设立揭阳古城保护委员会，负责对揭阳古城保护、管理和利用工作的统筹、指导、协调和监督，具体履行下列职责：」
-/
def check_be9b879c95b4_6 := review .obligation 7
theorem rule_be9b879c95b4_6 (xs : List Item) :
    check_be9b879c95b4_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_be9b879c95b4_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_be9b879c95b4_6 (List.replicate 7 .yes) = .clear := by decide
example : check_be9b879c95b4_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_be9b879c95b4_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。
本条例所称物业管理，是指业主通过选聘物业服务人或者自行管理的方式，对物业管理区域内的房屋及其配套的设施设备和相关场地进行维修、养护和管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。」
-/
def domain_a0526a89e243_2 : Domain := ⟨"广东省", "揭阳市", "住宅小区物业管理活动及其监督管理", false⟩
def check_a0526a89e243_2 := route domain_a0526a89e243_2
theorem rule_a0526a89e243_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0526a89e243_2 p c fact other = .included ↔ territory domain_a0526a89e243_2 p c ∧
    fact domain_a0526a89e243_2.subject = .yes ∧ (domain_a0526a89e243_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0526a89e243_2 p c fact other
example : check_a0526a89e243_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_a0526a89e243_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0526a89e243_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第五条　市人民政府住房城乡建设主管部门组织实施本条例，负责本市行政区域内住宅小区物业管理活动的指导、监督和管理工作，具体履行下列职责：
（一）制定本市物业管理相关政策并组织实施；
（二）建立本市物业管理信用制度；
（三）建立、维护本市物业管理信息平台；
（四）指导、监督本市住宅专项维修资金管理工作；
（五）引导、支持成立本市物业管理行业协会，指导、监督其依法开展行业自律和服务工作；
（六）制定管理规约、临时管理规约、业主大会议事规则、前期物业服务合同、物业服务合同等示范文本；
（七）制定并公布书面要求成立业主大会和组织成立物业管理委员会的程序指引；
（八）组织开展物业管理相关法律、法规的宣传和培训；
（九）法律、法规规定的其他职责。
分项义务 · 「市人民政府住房城乡建设主管部门组织实施本条例，负责本市行政区域内住宅小区物业管理活动的指导、监督和管理工作，具体履行下列职责：」
-/
def check_a0526a89e243_5 := review .obligation 9
theorem rule_a0526a89e243_5 (xs : List Item) :
    check_a0526a89e243_5 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a0526a89e243_5 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a0526a89e243_5 (List.replicate 9 .yes) = .clear := by decide
example : check_a0526a89e243_5 (List.replicate 9 .unknown) = .pending := by decide
example : check_a0526a89e243_5 (List.replicate 8 .no) = .wrongCount := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第六条　县（市、区）人民政府住房城乡建设主管部门负责本行政区域内住宅小区物业管理活动的指导、监督和管理工作，具体履行下列职责：
（一）依法确定、调整物业管理区域；
（二）指导、监督前期物业服务招标投标、物业承接查验、专项维修资金的使用等物业管理活动；
（三）办理业主委员会、物业管理委员会、前期物业服务合同、物业服务合同等事项的备案；
（四）指导、协助成立业主大会、选举业主委员会、组织成立物业管理委员会，监督业主大会、业主委员会、物业管理委员会依法履行职责；
（五）依法对物业服务人和从业人员的物业服务活动进行监督管理；
（六）指导乡镇人民政府（街道办事处）开展物业管理相关工作；
（七）组织开展物业管理相关法律、法规的宣传和培训；
（八）按照工作职责处理物业管理活动中的投诉和纠纷；
（九）法律、法规规定的其他职责。
分项义务 · 「县（市、区）人民政府住房城乡建设主管部门负责本行政区域内住宅小区物业管理活动的指导、监督和管理工作，具体履行下列职责：」
-/
def check_a0526a89e243_6 := review .obligation 9
theorem rule_a0526a89e243_6 (xs : List Item) :
    check_a0526a89e243_6 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a0526a89e243_6 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a0526a89e243_6 (List.replicate 9 .yes) = .clear := by decide
example : check_a0526a89e243_6 (List.replicate 9 .unknown) = .pending := by decide
example : check_a0526a89e243_6 (List.replicate 8 .no) = .wrongCount := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第八条　乡镇人民政府（街道办事处）对辖区内的物业管理活动履行下列职责：
（一）指导、协助成立业主大会、选举业主委员会；
（二）按照规定组织成立物业管理委员会；
（三）指导、监督业主大会、业主委员会、物业管理委员会依法履行职责；
（四）办理前期物业服务合同、物业服务合同等事项的备案；
（五）建立健全物业管理纠纷调解处理机制，协调处理物业管理纠纷；
（六）根据需要选定提供应急物业服务的物业服务人；
（七）协调处理住宅小区物业消防安全管理问题；
（八）法律、法规规定的其他职责。
分项义务 · 「乡镇人民政府（街道办事处）对辖区内的物业管理活动履行下列职责：」
-/
def check_a0526a89e243_8 := review .obligation 8
theorem rule_a0526a89e243_8 (xs : List Item) :
    check_a0526a89e243_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a0526a89e243_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a0526a89e243_8 (List.replicate 8 .yes) = .clear := by decide
example : check_a0526a89e243_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_a0526a89e243_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第二十七条　业主委员会委员、候补委员、专职工作人员应当遵守法律、法规和管理规约、业主大会议事规则，不得有下列行为：
（一）阻挠业主大会行使职权，拒绝执行业主大会决定；
（二）违反规定使用业主大会或者业主委员会印章，伪造或者指使他人伪造其他业主签名；
（三）转移、隐匿、篡改、毁弃有关文件、资料，或者拒绝、拖延提供业主有权查询的文件、资料；
（四）未经业主大会决定，擅自与物业服务人签订或者解除物业服务合同；
（五）骗取、挪用、侵占建筑物及其附属设施的维修资金或者物业公共收益等业主共有财产；
（六）索取或者非法接受建设单位、物业服务人或者有利害关系业主提供的财物或者其他利益；
（七）利用职务之便为自己或者他人在物业收费、停车等方面谋取不当利益；
（八）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（九）其他侵害业主共同利益或者可能影响其公正履职的行为。
业主委员会委员、候补委员出现前款禁止行为之一的，由业主大会或者业主委员会根据业主大会的授权终止其职务，并在物业管理区域的显著位置公告。
专职工作人员有第一款规定行为之一的，业主委员会应当及时终止其职务，并通告全体业主。
分项禁止 · 「业主委员会委员、候补委员、专职工作人员应当遵守法律、法规和管理规约、业主大会议事规则，不得有下列行为：」
-/
def check_a0526a89e243_27 := review .prohibition 9
theorem rule_a0526a89e243_27 (xs : List Item) :
    check_a0526a89e243_27 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_a0526a89e243_27 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_a0526a89e243_27 (List.replicate 9 .no) = .clear := by decide
example : check_a0526a89e243_27 (List.replicate 9 .unknown) = .pending := by decide
example : check_a0526a89e243_27 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第六十二条　任何单位和个人应当维护物业管理区域内建筑物安全，保护物业共用部位、共用设施设备，维护良好的秩序和环境，并禁止实施下列行为：
（一）损坏或者擅自变动房屋承重结构和主体结构；
（二）违反法律法规或者管理规约的规定，改变房屋用途，将住宅改变为经营性用房；
（三）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（四）破坏或者擅自改变房屋外观；
（五）违法搭建建筑物、构筑物；
（六）损坏或者擅自占用、改建物业共用部位；
（七）损坏或者擅自占用、移装共用设施设备；
（八）损毁树木、园林；
（九）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，存放、铺设超负荷物品；
（十）乱丢垃圾，高空抛物；
（十一）发出超过规定标准的噪声或者妨碍邻居采光、通风；
（十二）擅自设置停车泊位，在车辆出入口、消防车通道、消防车登高操作场地等处停放机动车辆，或者在物业管理区域内的道路上设置路障；
（十三）违反用电安全规定拉设电线和插座为电动车辆充电；
（十四）违反消防安全规定携带电动车辆及其电池进入电梯轿厢；
（十五）违法饲养动物；
（十六）法律法规和管理规约禁止的其他行为。
物业管理区域内发生上述行为时，业主、物业使用人有权投诉、举报，物业服务人、业主委员会应当根据物业服务合同或者管理规约及时予以劝阻、制止；劝阻、制止无效的，物业服务人、业主委员会应当及时报告有关部门，有关部门应当依法及时处理，相关业主、物业使用人应当予以配合。
分项禁止 · 「任何单位和个人应当维护物业管理区域内建筑物安全，保护物业共用部位、共用设施设备，维护良好的秩序和环境，并禁止实施下列行为：」
-/
def check_a0526a89e243_62 := review .prohibition 16
theorem rule_a0526a89e243_62 (xs : List Item) :
    check_a0526a89e243_62 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_a0526a89e243_62 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_a0526a89e243_62 (List.replicate 16 .no) = .clear := by decide
example : check_a0526a89e243_62 (List.replicate 16 .unknown) = .pending := by decide
example : check_a0526a89e243_62 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第十九条　公共停车场的经营者提供机动车停放服务应当履行下列义务：
（一）在停车场入口等显著位置设置公示牌，公示停车场名称、收费项目和标准、车位数量、收费依据、开放时间、免费时段以及监督投诉电话等信息；
（二）负责停车场内设施、设备的维修保养、更新，保持停车场内交通标志、标线清晰和完整，场地整洁，确保通风、照明、排水、消防、人防防护（化）等设施的正常运行；
（三）控制和减少停放过程中扬尘、噪声对周边环境的影响；
（四）对进出车辆进行登记，引导车辆有序进出和规范停放，维护停车秩序；
（五）确保停车场信息管理系统设施、设备正常运行，并将停车场泊位信息、车牌识别信息、车辆进出时间和收费标准上传至全市停车信息系统；
（六）采用停车计费设施计费的，应当符合国家技术标准，并在明显位置明示使用说明；
（七）按照规定妥善保管车辆出入和视频监控等记录；
（八）建立健全安全管理制度，采取防盗、防灾等安全防范措施，配备管理人员；
（九）法律、法规规定的其他义务。
分项义务 · 「公共停车场的经营者提供机动车停放服务应当履行下列义务：」
-/
def check_218ae6f58736_19 := review .obligation 9
theorem rule_218ae6f58736_19 (xs : List Item) :
    check_218ae6f58736_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_218ae6f58736_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_218ae6f58736_19 (List.replicate 9 .yes) = .clear := by decide
example : check_218ae6f58736_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_218ae6f58736_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第三十条　公安机关交通管理部门、城市管理和综合执法部门应当根据道路交通状况、停车位供求情况，每两年组织对道路临时停车泊位的施划进行评估，并根据评估结果对道路临时停车泊位进行调整。
已施划的道路临时停车泊位有下列情形之一的，应当及时调整或者撤除，并向社会公布：
（一）道路交通状况发生变化，道路停车已经影响车辆、行人正常通行的；
（二）道路需要改建、扩建以及维修、养护的；
（三）周边停车场已经能够满足停车需求的；
（四）使用率过低的；
（五）不符合设置技术标准或者条件的；
（六）其他应当及时调整或者撤除的情形。
单位或者个人认为已施划的道路临时停车泊位应当调整或者撤除的，可以向施划道路临时停车泊位的部门提出建议，相关部门收到建议后应当及时核实并依法作出处理。
列举情形之一 · 「已施划的道路临时停车泊位有下列情形之一的，应当及时调整或者撤除，并向社会公布：」
-/
def check_218ae6f58736_30 := review .alternative 6
theorem rule_218ae6f58736_30 (xs : List Item) :
    check_218ae6f58736_30 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_218ae6f58736_30 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_218ae6f58736_30 (List.replicate 6 .no) = .clear := by decide
example : check_218ae6f58736_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_218ae6f58736_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第三十七条　机动车驾驶人在停车场停放机动车，应当遵守下列规定：
（一）遵守停车场管理制度，按照标线停放车辆，不得压线、跨线停车；
（二）正确使用停车场设施、设备；
（三）不得在消防通道、停车场出入口停放车辆；
（四）不得装载易燃、易爆、有毒、有害等危险物品进入停车场；
（五）不得违规占用无障碍停车泊位；
（六）在收费停车场停放车辆的，按照规定支付停车费用；
（七）法律、法规规定的其他事项。
驾驶人不遵守前款第一项至第五项规定的，停车场管理者、经营者应当予以劝阻；对不听劝阻的，可以要求立即驶离停车场或者拒绝提供停放服务。
分项义务 · 「机动车驾驶人在停车场停放机动车，应当遵守下列规定：」
-/
def check_218ae6f58736_37 := review .obligation 7
theorem rule_218ae6f58736_37 (xs : List Item) :
    check_218ae6f58736_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_218ae6f58736_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_218ae6f58736_37 (List.replicate 7 .yes) = .clear := by decide
example : check_218ae6f58736_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_218ae6f58736_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第三十八条　机动车驾驶人在道路临时停车泊位停放机动车，除了遵守本条例第三十七条规定的停放行为规范，同时应当遵守下列规定：
（一）按照规定的停放时段停放车辆；
（二）按照允许的车辆类型停放车辆；
（三）在泊位标线内按照车辆顺行方向或者标示方向停放车辆；
（四）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在道路临时停车泊位停放机动车，除了遵守本条例第三十七条规定的停放行为规范，同时应当遵守下列规定：」
-/
def check_218ae6f58736_38 := review .obligation 4
theorem rule_218ae6f58736_38 (xs : List Item) :
    check_218ae6f58736_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_218ae6f58736_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_218ae6f58736_38 (List.replicate 4 .yes) = .clear := by decide
example : check_218ae6f58736_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_218ae6f58736_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文
第二条　本条例适用于本市行政区域内的全民义务植树活动。
本条例所称义务植树，是指公民为国土绿化无报酬地完成一定劳动量的种树、育苗、整地、管护等绿化任务。
地域和事项 · 「本条例适用于本市行政区域内的全民义务植树活动。」
-/
def domain_1c6400d2e016_2 : Domain := ⟨"广东省", "揭阳市", "的全民义务植树活动", false⟩
def check_1c6400d2e016_2 := route domain_1c6400d2e016_2
theorem rule_1c6400d2e016_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c6400d2e016_2 p c fact other = .included ↔ territory domain_1c6400d2e016_2 p c ∧
    fact domain_1c6400d2e016_2.subject = .yes ∧ (domain_1c6400d2e016_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c6400d2e016_2 p c fact other
example : check_1c6400d2e016_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_1c6400d2e016_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c6400d2e016_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文
第二条　本条例适用于本市行政区域内的全民阅读服务、推广、保障等促进活动。
地域和事项 · 「本条例适用于本市行政区域内的全民阅读服务、推广、保障等促进活动。」
-/
def domain_83cae6f57241_2 : Domain := ⟨"广东省", "揭阳市", "的全民阅读服务、推广、保障等促进活动", false⟩
def check_83cae6f57241_2 := route domain_83cae6f57241_2
theorem rule_83cae6f57241_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83cae6f57241_2 p c fact other = .included ↔ territory domain_83cae6f57241_2 p c ∧
    fact domain_83cae6f57241_2.subject = .yes ∧ (domain_83cae6f57241_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83cae6f57241_2 p c fact other
example : check_83cae6f57241_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_83cae6f57241_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83cae6f57241_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第二条　本条例适用于本市行政区域内扬尘污染的防治及其监督管理活动。
本条例所称扬尘污染，是指在建设工程施工（包括房屋建筑、建筑物拆除、道路与管线铺设、市政公用设施建设、港口建设等）、预拌混凝土生产、物料运输与堆放、公共场所与道路保洁、绿化作业、矿产资源开发等活动中以及因泥地裸露产生颗粒物对空气造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染的防治及其监督管理活动。」
-/
def domain_0657ce3964f6_2 : Domain := ⟨"广东省", "揭阳市", "扬尘污染的防治及其监督管理活动", false⟩
def check_0657ce3964f6_2 := route domain_0657ce3964f6_2
theorem rule_0657ce3964f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0657ce3964f6_2 p c fact other = .included ↔ territory domain_0657ce3964f6_2 p c ∧
    fact domain_0657ce3964f6_2.subject = .yes ∧ (domain_0657ce3964f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0657ce3964f6_2 p c fact other
example : check_0657ce3964f6_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_0657ce3964f6_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0657ce3964f6_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及相关活动。
本条例所称文明行为，是指遵守宪法和法律、法规，符合社会主义道德要求，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及相关活动。」
-/
def domain_649e66a8f6c7_2 : Domain := ⟨"广东省", "揭阳市", "的文明行为促进工作及相关活动", false⟩
def check_649e66a8f6c7_2 := route domain_649e66a8f6c7_2
theorem rule_649e66a8f6c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_649e66a8f6c7_2 p c fact other = .included ↔ territory domain_649e66a8f6c7_2 p c ∧
    fact domain_649e66a8f6c7_2.subject = .yes ∧ (domain_649e66a8f6c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_649e66a8f6c7_2 p c fact other
example : check_649e66a8f6c7_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_649e66a8f6c7_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_649e66a8f6c7_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文
第八条　单位和个人应当遵守下列文明行为规范：
（一）不随地吐痰，不乱扔乱倒废弃物；
（二）不乱涂乱划，不乱张贴发放小广告；
（三）饲养宠物不得干扰他人正常生活，携带宠物出行应当采取必要的安全和卫生措施，及时清理粪便；
（四）开展健身、娱乐、销售等活动时，不得违反噪声污染防治规定，不得干扰他人正常生活、工作和学习；
（五）驾驶机动车或者非机动车出行应当遵守交通规则，礼让行人，不得随意变道，不得以手持方式使用电子设备；
（六）按规定停放车辆，不得违规占用停车位或占用公共空间私设停车位，不得私设地桩、地锁等阻碍机动车正常停放和通行的设施；
（七）不得在建筑物的公共通道、电梯间、楼梯间、安全出口处等公共区域堆放杂物和停放电动自行车，不得私拉电线、管线或在上述区域为电动汽车、电动自行车充电；
（八）不得违规摆摊、占道经营，应当及时清理经营场地周边垃圾；
（九）不得在城市市区室内公共场所、公共电梯、公共交通工具等法律、法规规定的禁止吸烟场所或区域吸烟；在非禁止吸烟场所吸烟的，应当合理避开他人，不得乱弹烟灰和乱扔烟头；
（十）不得刻划、涂污或者以其他方式损坏文物古迹、风景名胜等文化旅游资源；
（十一）不得践踏公共绿地，违规移栽、攀折花木，乱刻划树木；
（十二）不得向河流、水库、沟渠等自然水体丢弃废弃物，或者从事其他污染水体的行为；
（十三）文明就医，患者应当遵守医疗机构秩序，不得侮辱、威胁、殴打医护人员；医疗机构应当尊重患者的知情权、选择权、同意权和隐私权；通过合法途径处理医疗纠纷；
（十四）诚信经营，不得强买强卖、弄虚作假、缺斤短两；
（十五）文明上网，不得编造、传播虚假信息或者违法信息，不得利用人工智能技术编造、传播虚假或者违法信息；自觉抵制暴力、恐怖、迷信、色情、低俗等有害信息，自觉维护网络安全和网络秩序；
（十六）其他文明行为规范。
分项义务 · 「单位和个人应当遵守下列文明行为规范：」
-/
def check_649e66a8f6c7_8 := review .obligation 16
theorem rule_649e66a8f6c7_8 (xs : List Item) :
    check_649e66a8f6c7_8 xs = .unmet ↔ xs.length = 16 ∧ Item.no ∈ xs :=
  finding_iff .obligation 16 xs
example : check_649e66a8f6c7_8 (.no :: List.replicate 15 .unknown) = .unmet := by decide
example : check_649e66a8f6c7_8 (List.replicate 16 .yes) = .clear := by decide
example : check_649e66a8f6c7_8 (List.replicate 16 .unknown) = .pending := by decide
example : check_649e66a8f6c7_8 (List.replicate 15 .no) = .wrongCount := by decide

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文
第二条　本条例适用于本市行政区域内潮剧的保护、传承、传播与发展。
地域和事项 · 「本条例适用于本市行政区域内潮剧的保护、传承、传播与发展。」
-/
def domain_2b20791d0025_2 : Domain := ⟨"广东省", "揭阳市", "潮剧的保护、传承、传播与发展", false⟩
def check_2b20791d0025_2 := route domain_2b20791d0025_2
theorem rule_2b20791d0025_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b20791d0025_2 p c fact other = .included ↔ territory domain_2b20791d0025_2 p c ∧
    fact domain_2b20791d0025_2.subject = .yes ∧ (domain_2b20791d0025_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b20791d0025_2 p c fact other
example : check_2b20791d0025_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_2b20791d0025_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b20791d0025_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文
第二条　本市行政区域内烟花爆竹的燃放以及相关安全管理活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的燃放以及相关安全管理活动，适用本条例。」
-/
def domain_8d1266d5c659_2 : Domain := ⟨"广东省", "揭阳市", "烟花爆竹的燃放以及相关安全管理活动", false⟩
def check_8d1266d5c659_2 := route domain_8d1266d5c659_2
theorem rule_8d1266d5c659_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d1266d5c659_2 p c fact other = .included ↔ territory domain_8d1266d5c659_2 p c ∧
    fact domain_8d1266d5c659_2.subject = .yes ∧ (domain_8d1266d5c659_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d1266d5c659_2 p c fact other
example : check_8d1266d5c659_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_8d1266d5c659_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d1266d5c659_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第二条　本条例适用于本市行政区域内城乡生活垃圾的源头减量、投放、清扫、收集、运输、处理以及相关监督管理等活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、法规规定视为生活垃圾的固体废物。
对危险废物、医疗废物、废弃电器电子产品、建筑垃圾等固体废物的管理，法律、法规和规章已有规定的，从其规定。
地域和事项 · 「本条例适用于本市行政区域内城乡生活垃圾的源头减量、投放、清扫、收集、运输、处理以及相关监督管理等活动。」
-/
def domain_f77949ce1559_2 : Domain := ⟨"广东省", "揭阳市", "城乡生活垃圾的源头减量、投放、清扫、收集、运输、处理以及相关监督管理等活动", false⟩
def check_f77949ce1559_2 := route domain_f77949ce1559_2
theorem rule_f77949ce1559_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f77949ce1559_2 p c fact other = .included ↔ territory domain_f77949ce1559_2 p c ∧
    fact domain_f77949ce1559_2.subject = .yes ∧ (domain_f77949ce1559_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f77949ce1559_2 p c fact other
example : check_f77949ce1559_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_f77949ce1559_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f77949ce1559_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第十七条　生活垃圾分类投放管理实行管理责任人制度。生活垃圾分类投放管理责任人按照《广东省城乡生活垃圾管理条例》的相关规定确定。
生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾日常分类管理制度和生活垃圾管理台账，记录产生的生活垃圾种类和去向；
（二）开展生活垃圾减量分类知识宣传，指导、监督单位和个人做好生活垃圾分类，接受单位和个人的投诉；
（三）根据生活垃圾产生量和分类指南，按照标准和分类标志设置生活垃圾分类收集点和收集容器，保持生活垃圾分类收集容器完好整洁、正常使用；
（四）合理确定生活垃圾的投放时间、地点，并组织责任区域内的分类收集工作；
（五）劝阻不按照分类规定投放生活垃圾，或者混合收集、运输已分类的生活垃圾的行为；
（六）将分类投放的生活垃圾分类集中收置，交由环境卫生等主管部门确定的单位收集、运输；
（七）法律、法规规定的其他职责。
生活垃圾分类投放管理责任人按照规定履行生活垃圾分类管理义务的，单位、家庭和个人应当予以配合。生活垃圾分类投放管理责任人可以采取购买服务等方式做好前款规定相关工作，但不免除其管理责任。
市、县（市、区）人民政府环境卫生主管部门应当对生活垃圾分类投放管理责任人的履职情况进行监督并给予指导。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_f77949ce1559_17 := review .obligation 7
theorem rule_f77949ce1559_17 (xs : List Item) :
    check_f77949ce1559_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f77949ce1559_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f77949ce1559_17 (List.replicate 7 .yes) = .clear := by decide
example : check_f77949ce1559_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_f77949ce1559_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第二十六条　生活垃圾收集、运输单位应当遵守下列规定：
（一）按时收集生活垃圾；
（二）生活垃圾应当分类收集、分类运输，不得混合收运；
（三）及时将生活垃圾运输至符合规定的转运或者处理设施；
（四）生活垃圾应当密闭化运输，运输过程中不得滴漏污水；
（五）垃圾运输线路应当避开饮用水水源一级保护区；
（六）生活垃圾需要经过中转站转运的，应当密闭存放并及时清运；
（七）收集、运输生活垃圾后，应当及时将生活垃圾收集容器复位、保洁，并清扫作业场地；
（八）定期对生活垃圾收运设备设施进行检查、维护及更新，保持设备设施正常运行；
（九）不得擅自将市外生活垃圾转移至本市或者将本市生活垃圾转移到市外处理；
（十）不得擅自将生活垃圾以外的固体废物收运至生活垃圾处理设施；
（十一）不得擅自停业、歇业；
（十二）法律、法规有关生活垃圾收集、运输的其他规定。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_f77949ce1559_26 := review .obligation 12
theorem rule_f77949ce1559_26 (xs : List Item) :
    check_f77949ce1559_26 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_f77949ce1559_26 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_f77949ce1559_26 (List.replicate 12 .yes) = .clear := by decide
example : check_f77949ce1559_26 (List.replicate 12 .unknown) = .pending := by decide
example : check_f77949ce1559_26 (List.replicate 11 .no) = .wrongCount := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第二十八条　生活垃圾处理单位作业应当遵守下列规定：
（一）按照规定的分类标准接收、处理生活垃圾，不得将已分类的生活垃圾混合处理；
（二）保持生活垃圾处理设施、设备正常运行，严格按照工程技术规范、操作规程、污染控制标准处理生活垃圾，对生活垃圾处理过程中产生的废水、废气、废渣、噪声、土壤采取污染防治措施；
（三）建立处理台账，记录每日生活垃圾的运输单位、种类、数量，并定期向市、县级人民政府环境卫生主管部门报送数据；
（四）按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
（五）制定应对设施故障、事故等突发事件的应急预案；
（六）国家、省和市有关生活垃圾处理的其他规定。
分项义务 · 「生活垃圾处理单位作业应当遵守下列规定：」
-/
def check_f77949ce1559_28 := review .obligation 6
theorem rule_f77949ce1559_28 (xs : List Item) :
    check_f77949ce1559_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f77949ce1559_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f77949ce1559_28 (List.replicate 6 .yes) = .clear := by decide
example : check_f77949ce1559_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_f77949ce1559_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文
第十五条　红色资源保护责任人应当履行下列责任：
（一）进行日常保养、维护；
（二）落实防火、防盗、防毁损等安全措施，发现重大安全隐患或者发生重大险情时，立即采取相应的抢救保护措施，并及时向有关部门或者乡镇人民政府、街道办事处报告；
（三）保持不可移动红色资源环境整洁，不得损毁或者擅自改建、拆除其所依存的建（构）筑物及其附属设施；
（四）配合有关部门开展监督检查、保养维护、宣传教育、保护利用和档案管理等工作；
（五）法律、法规规定或者保护协议约定的其他保护责任。
红色资源保护责任人享有参与制定保护方案、获得指导、接受培训、获得合法使用收益、申请修缮补助等权利。
分项义务 · 「红色资源保护责任人应当履行下列责任：」
-/
def check_07b05795941d_15 := review .obligation 5
theorem rule_07b05795941d_15 (xs : List Item) :
    check_07b05795941d_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_07b05795941d_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_07b05795941d_15 (List.replicate 5 .yes) = .clear := by decide
example : check_07b05795941d_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_07b05795941d_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《揭阳市练江流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b
原文
第二条　本规定适用于本市行政区域内揭阳市与汕头市对练江流域的协同保护及有关活动。
地域和事项 · 「本规定适用于本市行政区域内揭阳市与汕头市对练江流域的协同保护及有关活动。」
-/
def domain_7b6eb2075263_2 : Domain := ⟨"广东省", "揭阳市", "揭阳市与汕头市对练江流域的协同保护及有关活动", false⟩
def check_7b6eb2075263_2 := route domain_7b6eb2075263_2
theorem rule_7b6eb2075263_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b6eb2075263_2 p c fact other = .included ↔ territory domain_7b6eb2075263_2 p c ∧
    fact domain_7b6eb2075263_2.subject = .yes ∧ (domain_7b6eb2075263_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b6eb2075263_2 p c fact other
example : check_7b6eb2075263_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_7b6eb2075263_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b6eb2075263_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文
第二条　本条例适用于本市行政区域内重点流域的干流、支流、河涌、水库、山塘以及人工引水工程等地表水体的水环境保护活动。
本条例所称重点流域，是指榕江、练江和龙江流域。
地域和事项 · 「本条例适用于本市行政区域内重点流域的干流、支流、河涌、水库、山塘以及人工引水工程等地表水体的水环境保护活动。」
-/
def domain_ff3fc6fe5f77_2 : Domain := ⟨"广东省", "揭阳市", "重点流域的干流、支流、河涌、水库、山塘以及人工引水工程等地表水体的水环境保护活动", false⟩
def check_ff3fc6fe5f77_2 := route domain_ff3fc6fe5f77_2
theorem rule_ff3fc6fe5f77_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff3fc6fe5f77_2 p c fact other = .included ↔ territory domain_ff3fc6fe5f77_2 p c ∧
    fact domain_ff3fc6fe5f77_2.subject = .yes ∧ (domain_ff3fc6fe5f77_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff3fc6fe5f77_2 p c fact other
example : check_ff3fc6fe5f77_2 "广东省" "揭阳市" (fun _ => .yes) .no = .included := by decide
example : check_ff3fc6fe5f77_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff3fc6fe5f77_2 "广东省" "揭阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文
第四条　县级以上人民政府应当加强对本行政区域重点流域水环境保护工作的领导，督促有关职能部门依法履行职责，并对水环境质量负责，具体履行下列职责：
（一）将重点流域水环境保护工作纳入本级国民经济和社会发展规划；
（二）建立健全重点流域水污染防治区域协调机制；
（三）建立健全重点流域水环境保护联席会议制度；
（四）建立健全重点流域水环境综合整治长效机制；
（五）推进重点流域内重污染行业的统一规划和统一定点管理；
（六）加强城镇污水集中处理设施及配套管网的规划建设；
（七）统筹城镇和农村雨污分流工程的规划建设；
（八）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府应当加强对本行政区域重点流域水环境保护工作的领导，督促有关职能部门依法履行职责，并对水环境质量负责，具体履行下列职责：」
-/
def check_ff3fc6fe5f77_4 := review .obligation 8
theorem rule_ff3fc6fe5f77_4 (xs : List Item) :
    check_ff3fc6fe5f77_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ff3fc6fe5f77_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ff3fc6fe5f77_4 (List.replicate 8 .yes) = .clear := by decide
example : check_ff3fc6fe5f77_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_ff3fc6fe5f77_4 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
