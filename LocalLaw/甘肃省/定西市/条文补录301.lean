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

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文
第十五条　起草的法规草案说明应当包括下列事项：
（一）立法的必要性、可行性；
（二）法规案的起草、论证和征求意见情况；
（三）解决的具体问题和补充细化上位法的内容；
（四）涉及合法性问题的相关意见；
（五）对涉及两个以上部门行政管理权限或者有分歧意见的其他重大问题的协调处理情况；
（六）法规案设定行政许可、行政收费、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况；
（七）应当向市人民代表大会或者常务委员会说明的其他重要问题。
分项义务 · 「起草的法规草案说明应当包括下列事项：」
-/
def check_fe4c05c628f2_15 := review .obligation 7
theorem rule_fe4c05c628f2_15 (xs : List Item) :
    check_fe4c05c628f2_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fe4c05c628f2_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fe4c05c628f2_15 (List.replicate 7 .yes) = .clear := by decide
example : check_fe4c05c628f2_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_fe4c05c628f2_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文
第九条　汪氏家族墓地保护管理机构依法履行下列职责：
（一）实施墓地保护规划和相关保护管理制度；
（二）负责墓地的技防监测和实地昼夜巡查；
（三）设置、维护、修复墓地保护管理设施设备；
（四）开展文物资源调查、检测、评价、登记，建立文物保护记录档案；
（五）组织实施墓地及其文物的展示利用、科学研究、文化交流；
（六）依法制止盗掘、破坏墓葬行为；
（七）其他与汪氏家族墓地保护有关的工作。
分项义务 · 「汪氏家族墓地保护管理机构依法履行下列职责：」
-/
def check_cc4364dfccc8_9 := review .obligation 7
theorem rule_cc4364dfccc8_9 (xs : List Item) :
    check_cc4364dfccc8_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cc4364dfccc8_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cc4364dfccc8_9 (List.replicate 7 .yes) = .clear := by decide
example : check_cc4364dfccc8_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_cc4364dfccc8_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文
第二十条　在汪氏家族墓地保护范围内不得有下列行为：
（一）燃放烟花爆竹、焚烧纸钱和燃烧其他物品等产生明火的；
（二）在建筑物、构筑物和保护设施上涂写、刻画、张贴、设置广告或标语的；
（三）擅自立碑、擅自组织大型祭扫活动的；
（四）擅自移动、毁坏界桩、围墙等设施的；
（五）倾倒、堆放垃圾和废弃物、排放污水的；
（六）放牧、垦荒、取土、采砂、种植、养殖的；
（七）擅自低空放行飞行器、孔明灯的；
（八）葬坟，存放易燃、易爆物品和其他危险品的；
（九）其他危害墓地本体及保护设施的行为。
违反上述规定，法律、法规已有处罚规定的，依照其规定执行。
分项禁止 · 「在汪氏家族墓地保护范围内不得有下列行为：」
-/
def check_cc4364dfccc8_20 := review .prohibition 9
theorem rule_cc4364dfccc8_20 (xs : List Item) :
    check_cc4364dfccc8_20 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_cc4364dfccc8_20 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_cc4364dfccc8_20 (List.replicate 9 .no) = .clear := by decide
example : check_cc4364dfccc8_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_cc4364dfccc8_20 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文
第二条　本市行政区域内从事城镇供热规划、建设、经营、用热及相关管理活动，适用本条例。
本条例所称供热服务，是指为满足热用户用热的需要，供热经营企业向热用户提供供热产品的相关活动。
本条例所称供热经营企业，是指利用热源单位提供的或者自身生产的热能从事供热经营的企业总称。
本条例所称热用户是指从供热系统获得热能的单位或者居民用户。
地域和事项 · 「本市行政区域内从事城镇供热规划、建设、经营、用热及相关管理活动，适用本条例。」
-/
def domain_f61ebcd47d51_2 : Domain := ⟨"甘肃省", "定西市", "从事城镇供热规划、建设、经营、用热及相关管理活动", false⟩
def check_f61ebcd47d51_2 := route domain_f61ebcd47d51_2
theorem rule_f61ebcd47d51_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f61ebcd47d51_2 p c fact other = .included ↔ territory domain_f61ebcd47d51_2 p c ∧
    fact domain_f61ebcd47d51_2.subject = .yes ∧ (domain_f61ebcd47d51_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f61ebcd47d51_2 p c fact other
example : check_f61ebcd47d51_2 "甘肃省" "定西市" (fun _ => .yes) .no = .included := by decide
example : check_f61ebcd47d51_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f61ebcd47d51_2 "甘肃省" "定西市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文
第十一条　气象灾害防御重点单位应当履行下列职责：
（一）明确气象灾害防御责任人及其职责，制定和完善应急预案；
（二）确定防御重点部位，设置安全警示标志，定期开展巡查；
（三）配备必要的救援装备，并根据需要组建应急救援队伍；
（四）开展气象灾害防御培训，定期组织应急演练，及时传播预警及防御信息；
（五）法律、法规规定的其他防御职责。
分项义务 · 「气象灾害防御重点单位应当履行下列职责：」
-/
def check_4ab5d237a6d7_11 := review .obligation 5
theorem rule_4ab5d237a6d7_11 (xs : List Item) :
    check_4ab5d237a6d7_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4ab5d237a6d7_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4ab5d237a6d7_11 (List.replicate 5 .yes) = .clear := by decide
example : check_4ab5d237a6d7_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_4ab5d237a6d7_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第二条　本条例适用于本市行政区域内的物业管理及其监督活动。
本条例所称物业管理，是指业主通过自行管理或者共同决定委托物业服务人的形式，对物业管理区域内的建筑物及其附属设施和相关场地进行维修、养护、管理，维护环境卫生和秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内的物业管理及其监督活动。」
-/
def domain_a5538cdc7801_2 : Domain := ⟨"甘肃省", "定西市", "的物业管理及其监督活动", false⟩
def check_a5538cdc7801_2 := route domain_a5538cdc7801_2
theorem rule_a5538cdc7801_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a5538cdc7801_2 p c fact other = .included ↔ territory domain_a5538cdc7801_2 p c ∧
    fact domain_a5538cdc7801_2.subject = .yes ∧ (domain_a5538cdc7801_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a5538cdc7801_2 p c fact other
example : check_a5538cdc7801_2 "甘肃省" "定西市" (fun _ => .yes) .no = .included := by decide
example : check_a5538cdc7801_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a5538cdc7801_2 "甘肃省" "定西市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第二十条　住宅小区有下列情形之一的，可以成立物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但是未成立，经物业所在地的县、区人民政府房地产行政主管部门或者街道办事处、乡镇人民政府指导后仍不能成立的。
列举情形之一 · 「住宅小区有下列情形之一的，可以成立物业管理委员会：」
-/
def check_a5538cdc7801_20 := review .alternative 2
theorem rule_a5538cdc7801_20 (xs : List Item) :
    check_a5538cdc7801_20 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_a5538cdc7801_20 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_a5538cdc7801_20 (List.replicate 2 .no) = .clear := by decide
example : check_a5538cdc7801_20 (List.replicate 2 .unknown) = .pending := by decide
example : check_a5538cdc7801_20 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第二十三条　业主、物业使用人在住宅内不得从事下列行为：
（一）擅自从事经营活动；
（二）擅自改变房屋用途；
（三）改变房屋承重结构；
（四）将无防水设施的房间和阳台改为卫生间或厨房；
（五）改变供气、供暖、供排水结构；
（六）加装妨碍消防、安全应急通道的防护栏；
（七）存放危害公共安全的易燃、易爆、有毒、放射性、腐蚀性等物品；
（八）超荷载存放物品；
（九）向室外抛物；
（十）排放有毒、有害气体等；
（十一）产生超过规定标准的噪声、振动，影响居民正常生活；
（十二）从室内引电线用于动力及交通工具充电；
（十三）法律、法规和管理规约禁止的其他行为。
分项禁止 · 「业主、物业使用人在住宅内不得从事下列行为：」
-/
def check_a5538cdc7801_23 := review .prohibition 13
theorem rule_a5538cdc7801_23 (xs : List Item) :
    check_a5538cdc7801_23 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_a5538cdc7801_23 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_a5538cdc7801_23 (List.replicate 13 .no) = .clear := by decide
example : check_a5538cdc7801_23 (List.replicate 13 .unknown) = .pending := by decide
example : check_a5538cdc7801_23 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第二十五条　商住混合楼使用商业用房的经营者，不得从事下列行为：
（一）改变房屋承重结构，超荷载存放物品；
（二）生产、销售、贮藏有毒、易燃、易爆、腐蚀等危险物品；
（三）产生不符合排放标准的油烟、废气或者有害的气体；
（四）产生超过规定标准的噪声、振动；
（五）影响他人正常生活的其他行为。
分项禁止 · 「商住混合楼使用商业用房的经营者，不得从事下列行为：」
-/
def check_a5538cdc7801_25 := review .prohibition 5
theorem rule_a5538cdc7801_25 (xs : List Item) :
    check_a5538cdc7801_25 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_a5538cdc7801_25 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_a5538cdc7801_25 (List.replicate 5 .no) = .clear := by decide
example : check_a5538cdc7801_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_a5538cdc7801_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第三十一条　物业服务人提供物业服务，应当遵守下列规定：
（一）遵守有关法律、法规和规章的规定；
（二）符合国家、省、市规定的技术标准和操作规范；
（三）向业主、物业使用人书面告知物业共用部位、共用设施设备使用的方法、要求及注意事项；
（四）定期听取业主的意见和建议，改进和完善物业服务，及时办理业主诉求；
（五）未经业主本人同意或者法定事项，不得向其他单位和个人透露业主及家庭成员的身份、住宅等信息；
（六）配置与物业管理区域相适应的垃圾存放设备，及时清运垃圾，保持卫生清洁；
（七）不得限制专业经营单位的经营服务；
（八）协助公安机关、应急管理部门做好物业管理区域内的安全防范、消防工作；
（九）接受社区居民委员会监督指导，配合做好社区管理相关工作；
（十）保安人员必须符合有关规定的条件，保安人员应当二十四小时值班、巡查；
（十一）及时处理水、电、气、热的故障，对业主反映的在水、电、气、热等方面问题，应当入户核实登记，并及时协调有关部门予以解决；
（十二）提供其他保证业主正常使用物业的服务。
分项义务 · 「物业服务人提供物业服务，应当遵守下列规定：」
-/
def check_a5538cdc7801_31 := review .obligation 12
theorem rule_a5538cdc7801_31 (xs : List Item) :
    check_a5538cdc7801_31 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_a5538cdc7801_31 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_a5538cdc7801_31 (List.replicate 12 .yes) = .clear := by decide
example : check_a5538cdc7801_31 (List.replicate 12 .unknown) = .pending := by decide
example : check_a5538cdc7801_31 (List.replicate 11 .no) = .wrongCount := by decide

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文
第六条　市红色资源行政主管部门负责对县（区）红色资源保护传承工作的指导、协调和监督，并在其职责权限范围内做好其他红色资源保护传承工作。
县（区）红色资源行政主管部门负责本行政区域内红色资源的保护传承工作，履行下列职责：
（一）贯彻执行红色资源保护传承的法律、法规和政策；
（二）会同有关部门编制并执行红色资源保护传承规划、计划；
（三）组织开展红色资源的调查、认定、建档和申报；
（四）组织实施红色资源的抢救、修缮、修复、建设；
（五）设置、管理、维护红色资源保护标志、设施；
（六）组织开展红色资源的宣传教育、展示利用、科学研究、文化交流；
（七）负责红色资源的安全管理，依法查处违法行为；
（八）其他与红色资源保护传承有关的工作。
市、县（区）退役军人事务行政主管部门负责红色资源中烈士纪念设施、史料的保护利用及烈士褒扬工作。
市、县（区）教育行政主管部门负责监督和指导学校开展红色资源保护传承相关工作。
分项义务 · 「县（区）红色资源行政主管部门负责本行政区域内红色资源的保护传承工作，履行下列职责：」
-/
def check_36b7e20ad8e0_6 := review .obligation 8
theorem rule_36b7e20ad8e0_6 (xs : List Item) :
    check_36b7e20ad8e0_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_36b7e20ad8e0_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_36b7e20ad8e0_6 (List.replicate 8 .yes) = .clear := by decide
example : check_36b7e20ad8e0_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_36b7e20ad8e0_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文
第十八条　列入保护名录的红色资源实行保护责任人制度。红色资源的所有人或者使用人是保护责任人，履行下列职责：
（一）对红色资源及其保护标志、设施进行日常管理、养护和修缮；
（二）落实防火、防汛、防雷、防震等安全措施，防止人为损毁，做好技术防范，及时排除安全隐患；
（三）组织或者协助开展红色资源修缮、环境整治、征集、数字化管理、展示利用等项目；
（四）组织或者协助做好游客、访客等的服务和管理。
红色资源的所有人或者使用人不明确的，县（区）红色资源行政主管部门为保护责任人。
分项义务 · 「红色资源的所有人或者使用人是保护责任人，履行下列职责：」
-/
def check_36b7e20ad8e0_18 := review .obligation 4
theorem rule_36b7e20ad8e0_18 (xs : List Item) :
    check_36b7e20ad8e0_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_36b7e20ad8e0_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_36b7e20ad8e0_18 (List.replicate 4 .yes) = .clear := by decide
example : check_36b7e20ad8e0_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_36b7e20ad8e0_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文
第八条　马家窑遗址、辛店遗址和寺洼遗址保护管理机构承担遗址的日常保护、管理和利用工作，负责或者协助、配合政府及其相关部门履行下列职责：
（一）实施遗址保护规划和保护管理制度；
（二）对涉及遗址的规划、建设项目提出意见建议；
（三）设置、管理、维护遗址保护标志、标牌、界桩等设施设备；
（四）开展文物资源调查、检测、评价、登记，建立文物保护记录档案；
（五）组织开展遗址及其文物的展示利用、科学研究、文化交流；
（六）配备防火、防盗、防洪、防震等设施设备，对遗址进行日常巡查、监测、依法维护和抢救修复；
（七）制定遗址安全保护应急预案，依法制止影响或者可能影响遗址及其环境安全的活动；
（八）法律、法规规定的其他与遗址保护、管理和利用相关的工作。
分项义务 · 「马家窑遗址、辛店遗址和寺洼遗址保护管理机构承担遗址的日常保护、管理和利用工作，负责或者协助、配合政府及其相关部门履行下列职责：」
-/
def check_d193f1f3c781_8 := review .obligation 8
theorem rule_d193f1f3c781_8 (xs : List Item) :
    check_d193f1f3c781_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d193f1f3c781_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d193f1f3c781_8 (List.replicate 8 .yes) = .clear := by decide
example : check_d193f1f3c781_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_d193f1f3c781_8 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
