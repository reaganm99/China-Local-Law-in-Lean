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

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文
第九条　中心城区规划建设中小学校、幼儿园，适龄人口数量、生均用地面积、服务半径应当符合下列标准：
（一）幼儿园按每千人口四十五名适龄幼儿计算，生均用地面积不低于十一平方米，服务半径不宜大于三百米；
（二）小学按每千人口一百名适龄学生计算，生均用地面积不低于二十平方米，服务半径不宜大于五百米；
（三）初级中学按每千人口五十名适龄学生计算，生均用地面积不低于二十平方米，服务半径不宜大于一千米；
（四）普通高中（含完全中学）、中等职业学校生均用地面积执行国家、省有关标准。
寄宿制学校生均用地面积应当增加四平方米以上。
学校用地条件受到限制的山区和旧城区等特殊地区，生均用地面积基本标准在满足教育需求的情况下可以适当降低。
分项义务 · 「中心城区规划建设中小学校、幼儿园，适龄人口数量、生均用地面积、服务半径应当符合下列标准：」
-/
def check_937947e8bcaf_9 := review .obligation 4
theorem rule_937947e8bcaf_9 (xs : List Item) :
    check_937947e8bcaf_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_937947e8bcaf_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_937947e8bcaf_9 (List.replicate 4 .yes) = .clear := by decide
example : check_937947e8bcaf_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_937947e8bcaf_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文
第二十四条　中小学校、幼儿园周边建设应当遵守下列规定：
（一）不得在周边一千米范围内新建殡仪馆、垃圾填埋场；
（二）不得在周边五百米范围内新建看守所、强制戒毒所、监狱等羁押场所；
（三）不得在周边三百米范围内新建车站、集贸市场等嘈杂场所；
（四）规划建设高压电线、长输天然气管道、输油管道等不得穿越或者跨越中小学校、幼儿园；
（五）新建易燃易爆、剧毒、放射性、腐蚀性等危险物品的生产、经营、储存、使用场所或者设施与中小学校、幼儿园的间隔距离应当符合国家和省有关规定；
（六）法律、法规规定的其他建设要求。
分项义务 · 「中小学校、幼儿园周边建设应当遵守下列规定：」
-/
def check_937947e8bcaf_24 := review .obligation 6
theorem rule_937947e8bcaf_24 (xs : List Item) :
    check_937947e8bcaf_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_937947e8bcaf_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_937947e8bcaf_24 (List.replicate 6 .yes) = .clear := by decide
example : check_937947e8bcaf_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_937947e8bcaf_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第二条　本条例适用于本市行政区域内住宅物业服务及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内住宅物业服务及其监督管理等活动。」
-/
def domain_704841aea4cf_2 : Domain := ⟨"山西省", "吕梁市", "住宅物业服务及其监督管理等活动", false⟩
def check_704841aea4cf_2 := route domain_704841aea4cf_2
theorem rule_704841aea4cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_704841aea4cf_2 p c fact other = .included ↔ territory domain_704841aea4cf_2 p c ∧
    fact domain_704841aea4cf_2.subject = .yes ∧ (domain_704841aea4cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_704841aea4cf_2 p c fact other
example : check_704841aea4cf_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_704841aea4cf_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_704841aea4cf_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第五条　市人民政府住房和城乡建设主管部门负责全市范围内住宅物业管理活动的指导、监督和管理工作。
县（市、区）住房和城乡建设主管部门负责本辖区内住宅物业管理活动的指导、监督和管理工作，履行下列职责：
（一）指导、监督前期物业管理招投标、物业服务合同和项目负责人的报备登记等工作；
（二）指导、监督住宅专项维修资金的筹集、管理和使用；
（三）会同相关部门指导开展物业服务等级评定；
（四）建立健全物业服务人信用档案，并提供查询服务；
（五）建立并推广使用智慧物业管理服务平台；
（六）组织开展物业管理相关法律、法规的宣传和培训；
（七）依法查处违反住宅物业管理法律、法规的行为；
（八）法律、法规规定的其他职责。
分项义务 · 「县（市、区）住房和城乡建设主管部门负责本辖区内住宅物业管理活动的指导、监督和管理工作，履行下列职责：」
-/
def check_704841aea4cf_5 := review .obligation 8
theorem rule_704841aea4cf_5 (xs : List Item) :
    check_704841aea4cf_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_704841aea4cf_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_704841aea4cf_5 (List.replicate 8 .yes) = .clear := by decide
example : check_704841aea4cf_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_704841aea4cf_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第七条　街道办事处、乡镇人民政府对辖区内的住宅物业管理活动履行下列职责：
（一）指导设立业主大会、选举业主委员会、组建物业管理委员会，办理相关备案手续；
（二）指导、监督业主大会、业主委员会、物业管理委员会、物业服务人依法履行职责；
（三）指导物业承接查验，监督物业服务人规范管理和使用共有部分、共用设施设备；
（四）协助做好住宅专项维修资金的使用审核；
（五）开展物业服务质量评价；
（六）根据需要选定提供应急物业服务的物业服务人；
（七）协调处理住宅物业消防安全管理问题；
（八）建立健全社区综合治理工作制度，协调解决物业管理重点难点问题；
（九）法律、法规规定的其他职责。
分项义务 · 「街道办事处、乡镇人民政府对辖区内的住宅物业管理活动履行下列职责：」
-/
def check_704841aea4cf_7 := review .obligation 9
theorem rule_704841aea4cf_7 (xs : List Item) :
    check_704841aea4cf_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_704841aea4cf_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_704841aea4cf_7 (List.replicate 9 .yes) = .clear := by decide
example : check_704841aea4cf_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_704841aea4cf_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第二十四条　业主委员会委员不得有下列行为：
（一）违反规定使用业主大会或者业主委员会印章；
（二）鼓动业主拒交物业费，散布不利于物业服务管理的虚假信息，打击、报复有关投诉人、举报人；
（三）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（四）未经业主大会决定，擅自与物业服务人签订或者解除物业服务合同；
（五）骗取、挪用、侵占住宅专项维修资金或者公共收益；
（六）索取或者收受建设单位、物业服务人、维修保养等单位或者有利害关系的业主提供的财物或者其他利益；
（七）向物业服务人销售商品、承揽业务，牟取不当利益；
（八）损坏共用设施设备，违法搭建，破坏房屋外观和承重结构，擅自利用共有部分、共有设施设备进行经营活动；
（九）其他侵害业主合法权益或者可能影响其公正履职的行为。
业主委员会委员违反前款规定的，经业主大会决定终止其委员资格，并在物业服务区域内显著位置公示。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_704841aea4cf_24 := review .prohibition 9
theorem rule_704841aea4cf_24 (xs : List Item) :
    check_704841aea4cf_24 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_704841aea4cf_24 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_704841aea4cf_24 (List.replicate 9 .no) = .clear := by decide
example : check_704841aea4cf_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_704841aea4cf_24 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第三十三条　物业服务人应当履行下列义务：
（一）向业主和物业使用人提供符合规范和标准的物业服务；
（二）向业主、物业使用人告知安全合理使用物业设施设备的注意事项；
（三）加强电梯、消防设施等涉及人身安全以及其他有特定要求设施设备的管理，及时委托专业机构检验、维修、养护，做好安全防范等工作；
（四）加强共有部分、共用设施设备的维修养护，公共绿地的养护，环境卫生的维护；
（五）常态化开展安全隐患巡查、排查，对违反治安、环保等法律、法规或者其他可能损害公共利益、侵害业主权益的行为，采取合理措施进行劝阻、制止，劝阻、制止无效的，及时向有关部门报告并协助处理；
（六）接受业主、业主委员会、物业管理委员会以及相关单位和部门的监督，及时处理业主的投诉、质疑，反馈处理情况；
（七）建档保管业主名册、设施设备管理运行记录、小区共有部分经营管理账册等档案资料，做好物业服务记录；
（八）接入市智慧物业管理服务平台，配合做好社区建设和治理工作；
（九）法律、法规规定以及物业服务合同约定的其他义务。
分项义务 · 「物业服务人应当履行下列义务：」
-/
def check_704841aea4cf_33 := review .obligation 9
theorem rule_704841aea4cf_33 (xs : List Item) :
    check_704841aea4cf_33 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_704841aea4cf_33 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_704841aea4cf_33 (List.replicate 9 .yes) = .clear := by decide
example : check_704841aea4cf_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_704841aea4cf_33 (List.replicate 8 .no) = .wrongCount := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第四十三条　业主、物业使用人使用物业时，不得有下列行为：
（一）擅自改变专有部分的用途；
（二）损坏或者擅自改变房屋主体、承重结构和外观；
（三）违法搭建建（构）筑物、障碍物；
（四）擅自在楼道、门厅、电缆井内堆放杂物；
（五）违反安全管理规定存放易燃、易爆、剧毒、腐蚀性、放射性等危险物品；
（六）占用、堵塞、封闭消防通道、消防登高面，损坏消防设施及器材；
（七）违反规定在楼道、门厅等非规定存放点停放电动自行车，以及在以上场所进行充电；
（八）擅自占用绿地、人防工程；
（九）违反规定饲养动物或者饲养动物干扰他人正常生活；
（十）使用地桩、地锁以及其他障碍物占用道路、公共停车泊位，违反规定停放车辆；
（十一）制造超过规定标准的噪音或者影响邻居采光、通风、日照；
（十二）违反规定倾倒垃圾、污水；
（十三）高空抛掷物品；
（十四）法律、法规、规章规定以及管理规约禁止的其他行为。
分项禁止 · 「业主、物业使用人使用物业时，不得有下列行为：」
-/
def check_704841aea4cf_43 := review .prohibition 14
theorem rule_704841aea4cf_43 (xs : List Item) :
    check_704841aea4cf_43 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_704841aea4cf_43 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_704841aea4cf_43 (List.replicate 14 .no) = .clear := by decide
example : check_704841aea4cf_43 (List.replicate 14 .unknown) = .pending := by decide
example : check_704841aea4cf_43 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文
第二条　本条例适用于本市行政区域内，经依法认定和公布
的古树名木的保护和管理。
地域和事项 · 「本条例适用于本市行政区域内，经依法认定和公布的古树名木的保护和管理。」
-/
def domain_b1187f136563_2 : Domain := ⟨"山西省", "吕梁市", "，经依法认定和公布的古树名木的保护和管理", false⟩
def check_b1187f136563_2 := route domain_b1187f136563_2
theorem rule_b1187f136563_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1187f136563_2 p c fact other = .included ↔ territory domain_b1187f136563_2 p c ∧
    fact domain_b1187f136563_2.subject = .yes ∧ (domain_b1187f136563_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1187f136563_2 p c fact other
example : check_b1187f136563_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_b1187f136563_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1187f136563_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文
第十七条　养护责任人应当履行下列职责：
（一）按照养护技术规范做好松土、浇水、施肥等日常养护
工作，并防止对古树名木的人为损害；
（二）对古树名木进行日常看护和观察，发现病虫害、自然
损害、人为损害等异常情况及时向县（市、区）人民政府古树名
木主管部门报告；
（三）接受市、县（市、区）人民政府古树名木主管部门的 指导和监督检查。
分项义务 · 「养护责任人应当履行下列职责：」
-/
def check_b1187f136563_17 := review .obligation 3
theorem rule_b1187f136563_17 (xs : List Item) :
    check_b1187f136563_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b1187f136563_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b1187f136563_17 (List.replicate 3 .yes) = .clear := by decide
example : check_b1187f136563_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_b1187f136563_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文
第十九条　城市绿化主管部门在城市绿化管护中履行下列职责：
（一）市城市绿化主管部门制定城市绿地养护技术规范；
（二）监督、指导和检查城市绿化管护工作；
（三）定期组织开展城市绿化资源调查，建立城市绿化资源档案；
（四）建立健全植物疫情监测预警防控体系，编制绿化防灾应急预案；
（五）法律、法规规定的其他职责。
分项义务 · 「城市绿化主管部门在城市绿化管护中履行下列职责：」
-/
def check_a7dab256e405_19 := review .obligation 5
theorem rule_a7dab256e405_19 (xs : List Item) :
    check_a7dab256e405_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a7dab256e405_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a7dab256e405_19 (List.replicate 5 .yes) = .clear := by decide
example : check_a7dab256e405_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_a7dab256e405_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文
第二十一条　城市绿化管护责任人应当建立、健全管护制度，履行下列职责：
（一）执行绿化养护技术规范并做好记录；
（二）建立日常巡查制度，对损坏绿化及其设施的行为及时劝阻并报告城市绿化主管部门；
（三）定期检查树木的生长情况，发现树木死亡的，报城市绿化主管部门确认后，及时清理并补植更新；
（四）及时进行病虫害防治；
（五）及时修复、更换毁损或者存在安全隐患的绿化设施；
（六）法律、法规规定的其他管护职责。
分项义务 · 「城市绿化管护责任人应当建立、健全管护制度，履行下列职责：」
-/
def check_a7dab256e405_21 := review .obligation 6
theorem rule_a7dab256e405_21 (xs : List Item) :
    check_a7dab256e405_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a7dab256e405_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a7dab256e405_21 (List.replicate 6 .yes) = .clear := by decide
example : check_a7dab256e405_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7dab256e405_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文
第二条　在本市行政区域内，因敷设、维修地下管线或者进行其他建设工程，需要挖掘城市道路的，适用本条例。
本条例所称城市道路，是指城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施。
地域和事项 · 「在本市行政区域内，因敷设、维修地下管线或者进行其他建设工程，需要挖掘城市道路的，适用本条例。」
-/
def domain_05e8330a2d58_2 : Domain := ⟨"山西省", "吕梁市", "，因敷设、维修地下管线或者进行其他建设工程，需要挖掘城市道路的", false⟩
def check_05e8330a2d58_2 := route domain_05e8330a2d58_2
theorem rule_05e8330a2d58_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05e8330a2d58_2 p c fact other = .included ↔ territory domain_05e8330a2d58_2 p c ∧
    fact domain_05e8330a2d58_2.subject = .yes ∧ (domain_05e8330a2d58_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05e8330a2d58_2 p c fact other
example : check_05e8330a2d58_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_05e8330a2d58_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05e8330a2d58_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文
第十一条　城市道路挖掘的单位或者个人，应当遵守下列规定：
(一)按照批准的位置、面积、期限和技术标准挖掘，不得擅自变更；因气候、地质条件等特殊原因需要变更的，在挖掘期限届满前办理变更审批手续；
（二）在施工现场规范设置封闭围挡、明显标志、交通安全设施、临时通道；
（三）施工前通知相关单位，不得擅自移动、拆除、压占城市道路附属设施、交通安全设施和地下管线；
（四）合理安排施工时序，加快施工进度，采取分段施工、 错峰施工等方式进行；
（五）横断挖掘的，在夜间十时后施工，次日五时前恢复道路安全通行；
（六）施工现场管理符合环保标准，统筹做好扬尘、噪声、 污水、固体废物污染防治工作；
（七）遇到不明测量标志、地下管线、文物保护标志、历史遗存时，立即停止施工，采取保护措施，并报告相关部门，不得擅自移位、损坏；
（八）完工后及时按照有关技术标准和规范要求进行道路修复和场地清理，并通知市政管理部门、公安交通管理部门、地下设施权属单位检查验收。
分项义务 · 「城市道路挖掘的单位或者个人，应当遵守下列规定：」
-/
def check_05e8330a2d58_11 := review .obligation 8
theorem rule_05e8330a2d58_11 (xs : List Item) :
    check_05e8330a2d58_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_05e8330a2d58_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_05e8330a2d58_11 (List.replicate 8 .yes) = .clear := by decide
example : check_05e8330a2d58_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_05e8330a2d58_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文
第五条　生态环境主管部门对大气污染防治实施统一监督管理，履行下列职责：
（一）贯彻实施有关大气污染防治的法律法规和政策措施；
（二）依法编制大气环境质量限期达标规划；
（三）建立大气污染网格化监管制度，明确网格管理对象、管理标准和责任人；
（四）组织开展大气环境质量和大气污染源监测、预警，发布本行政区域大气环境质量状况信息；
（五）组织实施重点大气污染物排放总量控制；
（六）依法开展大气污染防治执法；
（七）将企业事业单位和其他生产经营者的大气环境违法信息纳入社会诚信档案，并向社会公布；
（八）法律法规规定的其他职责。
市、县（市、区）人民政府其他有关部门按照各自职责对大气污染防治实施监督管理。
分项义务 · 「生态环境主管部门对大气污染防治实施统一监督管理，履行下列职责：」
-/
def check_b0b99f4349c8_5 := review .obligation 8
theorem rule_b0b99f4349c8_5 (xs : List Item) :
    check_b0b99f4349c8_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b0b99f4349c8_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b0b99f4349c8_5 (List.replicate 8 .yes) = .clear := by decide
example : check_b0b99f4349c8_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_b0b99f4349c8_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文
第十八条　任何单位和个人应当遵守下列规定：
（一）不得在市、县（市、区）人民政府禁止的时段和区域燃放烟花爆竹和露天烧烤；
（二）在市、县（市、区）人民政府启动重污染天气应急预案后，不得在本行政区域内燃放烟花爆竹和从事露天烧烤；
（三）不得在本行政区域内露天焚烧秸秆、树枝、落叶等产生烟尘污染的物质；不得露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
分项义务 · 「任何单位和个人应当遵守下列规定：」
-/
def check_b0b99f4349c8_18 := review .obligation 3
theorem rule_b0b99f4349c8_18 (xs : List Item) :
    check_b0b99f4349c8_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b0b99f4349c8_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b0b99f4349c8_18 (List.replicate 3 .yes) = .clear := by decide
example : check_b0b99f4349c8_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_b0b99f4349c8_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文
第二条　本条例适用于本市行政区域内工业固体废物利用及其监督管理。
本条例所称工业固体废物利用，是指在环境风险可控的前提下，利用一般工业固体废物开展生产加工等活动，具体包括但不限于以下情形：用于发电、制造建筑材料、提取有价组分、回收矿产品、制取化工产品、生产生态土壤、修建道路、进行井下充填等。
关于危险工业固体废物的利用，适用相关法律法规。
地域和事项 · 「本条例适用于本市行政区域内工业固体废物利用及其监督管理。」
-/
def domain_f4bb120028fc_2 : Domain := ⟨"山西省", "吕梁市", "工业固体废物利用及其监督管理", false⟩
def check_f4bb120028fc_2 := route domain_f4bb120028fc_2
theorem rule_f4bb120028fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4bb120028fc_2 p c fact other = .included ↔ territory domain_f4bb120028fc_2 p c ∧
    fact domain_f4bb120028fc_2.subject = .yes ∧ (domain_f4bb120028fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4bb120028fc_2 p c fact other
example : check_f4bb120028fc_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_f4bb120028fc_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4bb120028fc_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文
第四条　市、县（市、区）志愿服务管理机构负责志愿服务工作的统筹规划、协调指导、督促检查，履行下列职责：
（一）指导依法成立志愿服务行业组织；
（二）指导开展社会工作服务和志愿服务培训；
（三）做好志愿服务信息系统的管理使用；
（四）推动志愿服务站点等基层平台建设；
（五）开展志愿服务组织星级评定；
（六）组织示范性志愿服务活动；
（七）开展志愿服务其他工作。
分项义务 · 「市、县（市、区）志愿服务管理机构负责志愿服务工作的统筹规划、协调指导、督促检查，履行下列职责：」
-/
def check_7909668449e0_4 := review .obligation 7
theorem rule_7909668449e0_4 (xs : List Item) :
    check_7909668449e0_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7909668449e0_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7909668449e0_4 (List.replicate 7 .yes) = .clear := by decide
example : check_7909668449e0_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_7909668449e0_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染，是指在工业生产、建设工程施工、建(构)筑物的拆除、物料运输与堆放、采石取土、道路保洁、绿化养护等活动以及泥地裸露产生颗粒物对大气造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_c3575f281dbf_2 : Domain := ⟨"山西省", "吕梁市", "扬尘污染防治及其监督管理活动", false⟩
def check_c3575f281dbf_2 := route domain_c3575f281dbf_2
theorem rule_c3575f281dbf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c3575f281dbf_2 p c fact other = .included ↔ territory domain_c3575f281dbf_2 p c ∧
    fact domain_c3575f281dbf_2.subject = .yes ∧ (domain_c3575f281dbf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c3575f281dbf_2 p c fact other
example : check_c3575f281dbf_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_c3575f281dbf_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c3575f281dbf_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第九条　市、县（市、区）环境保护主管部门负责本辖区内扬尘污染防治的统一监督管理工作，履行下列职责：
（一）加强扬尘污染监控，建立扬尘污染环境监测网络，实施信息共享，定期发布扬尘污染信息；
（二）加强对重点扬尘污染源的巡视和监管，会同有关管理部门确定和公布重点扬尘污染源；
（三）会同有关管理部门考核大气环境改善目标、扬尘污染重点防治任务完成情况；
（四）监督管理物料堆场以及预拌混凝土生产单位等的扬尘污染防治工作；
（五）监督管理码头、矿山、填埋场和消纳场的扬尘污染防治工作。
分项义务 · 「市、县（市、区）环境保护主管部门负责本辖区内扬尘污染防治的统一监督管理工作，履行下列职责：」
-/
def check_c3575f281dbf_9 := review .obligation 5
theorem rule_c3575f281dbf_9 (xs : List Item) :
    check_c3575f281dbf_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c3575f281dbf_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c3575f281dbf_9 (List.replicate 5 .yes) = .clear := by decide
example : check_c3575f281dbf_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_c3575f281dbf_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第二十一条　房屋建筑及其附属设施建设工程施工除符合本条例第二十条的规定外，还应当遵守下列规定：
（一）施工工地的作业区、生活区采取砼硬化，道路强度、厚度、宽度满足安全通行、卫生保洁的需要；
（二）建筑施工脚手架外侧设置符合标准的密目防尘网，拆除时采取洒水喷雾等防尘措施；
（三）对楼层、高处平台等进行建筑垃圾清理时，采取洒水、喷淋等防尘措施；楼层内清扫出的建筑垃圾，应当密封清运，禁止高空抛掷、扬撒。
分项义务 · 「房屋建筑及其附属设施建设工程施工除符合本条例第二十条的规定外，还应当遵守下列规定：」
-/
def check_c3575f281dbf_21 := review .obligation 3
theorem rule_c3575f281dbf_21 (xs : List Item) :
    check_c3575f281dbf_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c3575f281dbf_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c3575f281dbf_21 (List.replicate 3 .yes) = .clear := by decide
example : check_c3575f281dbf_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_c3575f281dbf_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第二十二条　市政设施、城市道路及地下管线敷设施工除符合本条例第二十条的规定外，还应当遵守下列规定：
（一）实施路面切割、破碎等作业时，采取洒水、喷淋等防尘措施；
（二）采取分段开挖、分段回填的方式施工，回填后的沟槽采取覆盖、洒水等防尘措施；
（三）使用风钻挖掘地面和清扫施工现场时，进行洒水防尘；
（四）及时修复破损路面。
分项义务 · 「市政设施、城市道路及地下管线敷设施工除符合本条例第二十条的规定外，还应当遵守下列规定：」
-/
def check_c3575f281dbf_22 := review .obligation 4
theorem rule_c3575f281dbf_22 (xs : List Item) :
    check_c3575f281dbf_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c3575f281dbf_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c3575f281dbf_22 (List.replicate 4 .yes) = .clear := by decide
example : check_c3575f281dbf_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_c3575f281dbf_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第二十三条　建（构）筑物拆除工程除符合本条例第二十条的规定外，还应当遵守下列规定：
（一）拆除施工现场采取湿法作业；
（二）拆除工程的建筑垃圾集中堆放，采取覆盖、密封、洒水等防尘措施，及时清运，不得在工地围挡外堆放；
（三）城市建成区内的拆除工程，逐步采取全封闭作业。
分项义务 · 「建（构）筑物拆除工程除符合本条例第二十条的规定外，还应当遵守下列规定：」
-/
def check_c3575f281dbf_23 := review .obligation 3
theorem rule_c3575f281dbf_23 (xs : List Item) :
    check_c3575f281dbf_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c3575f281dbf_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c3575f281dbf_23 (List.replicate 3 .yes) = .clear := by decide
example : check_c3575f281dbf_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_c3575f281dbf_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第二十四条　绿化施工和养护作业除符合本条例第二十条的规定外，还应当遵守下列规定：
（一）种植土、弃土及时清运，不能及时清运的，采取覆盖、洒水等防尘措施；
（二）栽植行道树所挖树穴在四十八小时内不能栽植的，对种植土和树穴采取覆盖、洒水等防尘措施；
（三）道路中心隔离带、分车带以及路边绿化时，回填土边缘低于道牙；
（四）绿化带、行道树下的裸露土地覆盖或者绿化；
（五）实施翻土施肥、消毒等工序导致裸露土地的，采取有效措施防治扬尘污染。
分项义务 · 「绿化施工和养护作业除符合本条例第二十条的规定外，还应当遵守下列规定：」
-/
def check_c3575f281dbf_24 := review .obligation 5
theorem rule_c3575f281dbf_24 (xs : List Item) :
    check_c3575f281dbf_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c3575f281dbf_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c3575f281dbf_24 (List.replicate 5 .yes) = .clear := by decide
example : check_c3575f281dbf_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_c3575f281dbf_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第十三条　相关单位和个人应当遵守下列规定：
（一）市政公用服务单位不得为认定的违法建设工程办理供水、供电、供气、供热等服务手续，其他任何单位和个人不得提供水、电等接驳；
（二）建设工程设计、施工、监理等单位和个人不得承揽违法建设工程的设计、施工、监理等业务；
（三）商品混凝土供应企业不得向认定的违法建设工程供应混凝土。
分项义务 · 「相关单位和个人应当遵守下列规定：」
-/
def check_100b8614b602_13 := review .obligation 3
theorem rule_100b8614b602_13 (xs : List Item) :
    check_100b8614b602_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_100b8614b602_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_100b8614b602_13 (List.replicate 3 .yes) = .clear := by decide
example : check_100b8614b602_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_100b8614b602_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第十四条　违法建设有下列情形之一的，认定为尚可采取改正措施消除对规划实施的影响：
（一）取得建设工程规划许可证或者乡村建设规划许可证，但未按规划许可规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合规划许可要求的；
（二）未取得建设工程规划许可证、乡村建设规划许可证即开工建设，但已取得建设工程设计方案审核决定，且建设内容符合或采取局部拆除等整改措施后能够符合审核决定要求的。
前款规定以外的违法建设，应当认定为无法采取改正措施消除对规划实施的影响。
列举情形之一 · 「违法建设有下列情形之一的，认定为尚可采取改正措施消除对规划实施的影响：」
-/
def check_100b8614b602_14 := review .alternative 2
theorem rule_100b8614b602_14 (xs : List Item) :
    check_100b8614b602_14 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_100b8614b602_14 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_100b8614b602_14 (List.replicate 2 .no) = .clear := by decide
example : check_100b8614b602_14 (List.replicate 2 .unknown) = .pending := by decide
example : check_100b8614b602_14 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第十五条　违法建设有下列情形之一的，应当认定为无法采取改正措施消除对规划实施影响但不能拆除：
（一）拆除违法建设工程影响相邻建筑安全，且无法采取结构安全措施的；
（二）现有拆除技术条件和地理环境无法实施拆除的；
（三）拆除将对公共利益造成重大损害的，或者将严重损害无过错利害关系人合法权益的；
（四）法律、法规规定的其他无法拆除的情形。
违法建设属于前款规定情形的，应当由规划主管部门或者乡（镇）人民政府报请市、县（市、区）人民政府认定，并向社会公示。
列举情形之一 · 「违法建设有下列情形之一的，应当认定为无法采取改正措施消除对规划实施影响但不能拆除：」
-/
def check_100b8614b602_15 := review .alternative 4
theorem rule_100b8614b602_15 (xs : List Item) :
    check_100b8614b602_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_100b8614b602_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_100b8614b602_15 (List.replicate 4 .no) = .clear := by decide
example : check_100b8614b602_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_100b8614b602_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，遵守宪法和法律、法规规定，恪守社会主义道德，维护公序良俗，促进社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_bc072e6bf9dd_2 : Domain := ⟨"山西省", "吕梁市", "的文明行为促进工作", false⟩
def check_bc072e6bf9dd_2 := route domain_bc072e6bf9dd_2
theorem rule_bc072e6bf9dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc072e6bf9dd_2 p c fact other = .included ↔ territory domain_bc072e6bf9dd_2 p c ∧
    fact domain_bc072e6bf9dd_2.subject = .yes ∧ (domain_bc072e6bf9dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc072e6bf9dd_2 p c fact other
example : check_bc072e6bf9dd_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_bc072e6bf9dd_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc072e6bf9dd_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文
第二条　本市行政区域内机动车和非道路移动机械排气污染防治，适用本条例。
地域和事项 · 「本市行政区域内机动车和非道路移动机械排气污染防治，适用本条例。」
-/
def domain_5b4100ec8d2b_2 : Domain := ⟨"山西省", "吕梁市", "机动车和非道路移动机械排气污染防治", false⟩
def check_5b4100ec8d2b_2 := route domain_5b4100ec8d2b_2
theorem rule_5b4100ec8d2b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b4100ec8d2b_2 p c fact other = .included ↔ territory domain_5b4100ec8d2b_2 p c ∧
    fact domain_5b4100ec8d2b_2.subject = .yes ∧ (domain_5b4100ec8d2b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b4100ec8d2b_2 p c fact other
example : check_5b4100ec8d2b_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_5b4100ec8d2b_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b4100ec8d2b_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文
第四条　市、县（市、区）人民政府在本行政区域内的机动车和非道路移动机械排气污染防治工作中履行下列职责：
（一）组织制定、实施防治规划和总体方案，明确目标和措施；
（二）建立联席会议、数据信息综合管理系统和资金投入保障机制；
（三）建立应对重污染天气应急机制；
（四）提前公告防治工作重大措施；
（五）建立目标考核、挂牌督办和约谈等制度；
（六）对工作成绩显著的单位和个人给予表彰奖励；
（七）法律、法规规定的其他职责。
乡（镇）人民政府、街道办事处协助做好本区域的机动车和非道路移动机械排气污染防治工作。
分项义务 · 「市、县（市、区）人民政府在本行政区域内的机动车和非道路移动机械排气污染防治工作中履行下列职责：」
-/
def check_5b4100ec8d2b_4 := review .obligation 7
theorem rule_5b4100ec8d2b_4 (xs : List Item) :
    check_5b4100ec8d2b_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5b4100ec8d2b_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5b4100ec8d2b_4 (List.replicate 7 .yes) = .clear := by decide
example : check_5b4100ec8d2b_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_5b4100ec8d2b_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文
第六条　市、县（市、区）人民政府环境保护主管部门对本行政区域机动车和非道路移动机械排气污染防治实施统一监督管理,并履行下列职责：
（一）建立机动车和非道路移动机械排气污染检验网络监控系统，定期发布排气污染信息；
（二）加强对机动车排放检验机构的监督管理；
（三）在机动车集中停放地、维修地对在用机动车污染物排放状况进行监督抽测，采取遥感监测对在道路上行驶的机动车排气污染状况进行监督检测；
（四）实施对非道路移动机械的备案、排污检测工作；
（五）调查处理机动车和非道路移动机械排污投诉举报；
（六）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）人民政府环境保护主管部门对本行政区域机动车和非道路移动机械排气污染防治实施统一监督管理,并履行下列职责：」
-/
def check_5b4100ec8d2b_6 := review .obligation 6
theorem rule_5b4100ec8d2b_6 (xs : List Item) :
    check_5b4100ec8d2b_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5b4100ec8d2b_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5b4100ec8d2b_6 (List.replicate 6 .yes) = .clear := by decide
example : check_5b4100ec8d2b_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_5b4100ec8d2b_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文
第十八条　机动车排气污染检验机构应当遵守下列规定：
（一）按照规定的排气污染检验方法、技术规范和排放标准进行检验，并且如实出具检验报告；
（二）排放检验设备符合规定的标准并且经市场监督管理部门检定合格；
（三）建立检验数据信息传输网络，实时向环境保护主管部门上传检验数据，接受监督管理；
（四）建立质量、技术管理制度和机动车排气污染检验档案；
（五）不得从事机动车排气污染维修治理业务；
（六）法律、法规规定的其他事项。
分项义务 · 「机动车排气污染检验机构应当遵守下列规定：」
-/
def check_5b4100ec8d2b_18 := review .obligation 6
theorem rule_5b4100ec8d2b_18 (xs : List Item) :
    check_5b4100ec8d2b_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5b4100ec8d2b_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5b4100ec8d2b_18 (List.replicate 6 .yes) = .clear := by decide
example : check_5b4100ec8d2b_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_5b4100ec8d2b_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文
第二条　本市行政区域内，村民在农村宅基地上的自建房用作经营场所质量安全管理，适用本条例。
本条例所称的村民是指依法取得农村宅基地审批手续时，具有农村集体经济组织成员资格的人员。
地域和事项 · 「本市行政区域内，村民在农村宅基地上的自建房用作经营场所质量安全管理，适用本条例。」
-/
def domain_5dbc1ac5490f_2 : Domain := ⟨"山西省", "吕梁市", "，村民在农村宅基地上的自建房用作经营场所质量安全管理", false⟩
def check_5dbc1ac5490f_2 := route domain_5dbc1ac5490f_2
theorem rule_5dbc1ac5490f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5dbc1ac5490f_2 p c fact other = .included ↔ territory domain_5dbc1ac5490f_2 p c ∧
    fact domain_5dbc1ac5490f_2.subject = .yes ∧ (domain_5dbc1ac5490f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5dbc1ac5490f_2 p c fact other
example : check_5dbc1ac5490f_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_5dbc1ac5490f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5dbc1ac5490f_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文
第十二条　村民自建房用作经营场所改建、扩建、翻建的，应当依照有关规定履行程序。
禁止下列危害村民自建房用作经营场所质量安全的行为：
（一）擅自拆改房屋基础、梁、柱、楼板、墙体（屋内填充墙体除外）等建筑主体和承重结构构件；
（二）擅自在楼面板上砌墙、堆放重物等超过设计标准，增加房屋使用荷载；
（三）擅自在承重墙体、梁柱构件和楼面、楼梯结构层凿槽、钻孔，危害结构安全和耐久性；
（四）擅自将不具备防水要求的房间、阳台改为卫生间、厨房间；
（五）擅自挖建地下室或者降低房屋地坪标准；
（六）擅自在房屋顶面上加层建房搭棚；
（七）违反法律法规和设计要求，破坏房屋结构、危害房屋质量安全的其他行为。
分项禁止 · 「禁止下列危害村民自建房用作经营场所质量安全的行为：」
-/
def check_5dbc1ac5490f_12 := review .prohibition 7
theorem rule_5dbc1ac5490f_12 (xs : List Item) :
    check_5dbc1ac5490f_12 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_5dbc1ac5490f_12 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_5dbc1ac5490f_12 (List.replicate 7 .no) = .clear := by decide
example : check_5dbc1ac5490f_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_5dbc1ac5490f_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第十三条　一、二级保护区外的其他保护区，应当遵守下列规定：
（一）控制岩溶地下水开采；
（二）合理开发孔隙裂隙地下水；
（三）严格控制兴建耗水量大或对水资源有污染的建设项目；
（四）不得利用渗坑、渗井、溶洞、废弃钻孔等排放工业废水、城市生活污水，倾倒污物、废渣和城市生活垃圾；
（五）禁止不同含水层地下水混合开采；
（六）在地表水工程供水范围内，实施地下水关井压采。
分项义务 · 「一、二级保护区外的其他保护区，应当遵守下列规定：」
-/
def check_df5ebb7a5476_13 := review .obligation 6
theorem rule_df5ebb7a5476_13 (xs : List Item) :
    check_df5ebb7a5476_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_df5ebb7a5476_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_df5ebb7a5476_13 (List.replicate 6 .yes) = .clear := by decide
example : check_df5ebb7a5476_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_df5ebb7a5476_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第十四条　在地面标高低于八百零五米的区域内，应当遵守下列规定：
（一）严禁新开凿岩溶地下水井；
（二）对现有自流井进行封孔；
（三）揭露到岩溶地下水的勘探孔，必须在工程结束前封孔。
分项义务 · 「在地面标高低于八百零五米的区域内，应当遵守下列规定：」
-/
def check_df5ebb7a5476_14 := review .obligation 3
theorem rule_df5ebb7a5476_14 (xs : List Item) :
    check_df5ebb7a5476_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_df5ebb7a5476_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_df5ebb7a5476_14 (List.replicate 3 .yes) = .clear := by decide
example : check_df5ebb7a5476_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_df5ebb7a5476_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第二十五条　符合本条例规定，需排水采矿的，生产单位应当向县（区）水行政主管部门提交水文地质勘探成果和水资源论证报告，并办理登记手续。
各类矿井应当遵循下列规定：
（一）不得在矿井坑道内开凿水井；
（二）不得向奥陶系地层排水；
（三）带压开采煤矿不得降压排水采煤；
（四）采矿排水应当处理回用。
分项义务 · 「各类矿井应当遵循下列规定：」
-/
def check_df5ebb7a5476_25 := review .obligation 4
theorem rule_df5ebb7a5476_25 (xs : List Item) :
    check_df5ebb7a5476_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_df5ebb7a5476_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_df5ebb7a5476_25 (List.replicate 4 .yes) = .clear := by decide
example : check_df5ebb7a5476_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_df5ebb7a5476_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文
第十二条　在一级保护区内禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）设置排污口；
（三）放养畜禽、网箱养殖、旅游、游泳、垂钓或者其他可能污染水体的活动；
（四）新增农业种植和经济林。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在一级保护区内禁止下列行为：」
-/
def check_d1f860fe7ac5_12 := review .prohibition 4
theorem rule_d1f860fe7ac5_12 (xs : List Item) :
    check_d1f860fe7ac5_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_d1f860fe7ac5_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_d1f860fe7ac5_12 (List.replicate 4 .no) = .clear := by decide
example : check_d1f860fe7ac5_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_d1f860fe7ac5_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文
第十三条　在二级保护区内禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）处置城镇生活垃圾；
（四）建设未采取防渗漏措施的城镇生活垃圾转运站；
（五）建设易溶性、有毒有害废弃物暂存和转运站；
（六）建设化工原料、危险化学品、矿物油类及有毒有害矿产品的堆放场所。
在饮用水水源二级保护区内从事网箱养殖、畜禽养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在二级保护区内禁止下列行为：」
-/
def check_d1f860fe7ac5_13 := review .prohibition 6
theorem rule_d1f860fe7ac5_13 (xs : List Item) :
    check_d1f860fe7ac5_13 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_d1f860fe7ac5_13 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_d1f860fe7ac5_13 (List.replicate 6 .no) = .clear := by decide
example : check_d1f860fe7ac5_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_d1f860fe7ac5_13 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文
第二条　本条例适用于本市行政区域内开展水土保持工作以及从事可能造成水土流失的自然资源开发利用、生产建设等活动。
地域和事项 · 「本条例适用于本市行政区域内开展水土保持工作以及从事可能造成水土流失的自然资源开发利用、生产建设等活动。」
-/
def domain_c433522ff25f_2 : Domain := ⟨"山西省", "吕梁市", "开展水土保持工作以及从事可能造成水土流失的自然资源开发利用、生产建设等活动", false⟩
def check_c433522ff25f_2 := route domain_c433522ff25f_2
theorem rule_c433522ff25f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c433522ff25f_2 p c fact other = .included ↔ territory domain_c433522ff25f_2 p c ∧
    fact domain_c433522ff25f_2.subject = .yes ∧ (domain_c433522ff25f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c433522ff25f_2 p c fact other
example : check_c433522ff25f_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_c433522ff25f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c433522ff25f_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文
第二条　本条例适用于本市行政区域内的河流、水库、渠道等地表水体以及地下水体的污染防治。
地域和事项 · 「本条例适用于本市行政区域内的河流、水库、渠道等地表水体以及地下水体的污染防治。」
-/
def domain_f9920f949fbf_2 : Domain := ⟨"山西省", "吕梁市", "的河流、水库、渠道等地表水体以及地下水体的污染防治", false⟩
def check_f9920f949fbf_2 := route domain_f9920f949fbf_2
theorem rule_f9920f949fbf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9920f949fbf_2 p c fact other = .included ↔ territory domain_f9920f949fbf_2 p c ∧
    fact domain_f9920f949fbf_2.subject = .yes ∧ (domain_f9920f949fbf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9920f949fbf_2 p c fact other
example : check_f9920f949fbf_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_f9920f949fbf_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9920f949fbf_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第二条　在本市行政区域内电动自行车的生产、销售、维修、回收、登记、通行、停放、充电及其他管理活动，适用本条例。
地域和事项 · 「在本市行政区域内电动自行车的生产、销售、维修、回收、登记、通行、停放、充电及其他管理活动，适用本条例。」
-/
def domain_a5576143d476_2 : Domain := ⟨"山西省", "吕梁市", "电动自行车的生产、销售、维修、回收、登记、通行、停放、充电及其他管理活动", false⟩
def check_a5576143d476_2 := route domain_a5576143d476_2
theorem rule_a5576143d476_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a5576143d476_2 p c fact other = .included ↔ territory domain_a5576143d476_2 p c ∧
    fact domain_a5576143d476_2.subject = .yes ∧ (domain_a5576143d476_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a5576143d476_2 p c fact other
example : check_a5576143d476_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_a5576143d476_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a5576143d476_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第十一条　电动自行车销售者，应当遵守下列规定：
（一）建立进货、实名制销售台账；
（二）在销售场所醒目位置公示所售电动自行车符合国家标准并获得强制性产品认证的相关信息；
（三）向消费者提供产品合格证和购车发票，并在发票中载明所销售的电动自行车的品牌、型号、整车编码、电动机编码。
分项义务 · 「电动自行车销售者，应当遵守下列规定：」
-/
def check_a5576143d476_11 := review .obligation 3
theorem rule_a5576143d476_11 (xs : List Item) :
    check_a5576143d476_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a5576143d476_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a5576143d476_11 (List.replicate 3 .yes) = .clear := by decide
example : check_a5576143d476_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_a5576143d476_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第十二条　电动自行车维修者，应当遵守下列规定：
（一）使用质量检验合格、符合相应标准的电动自行车零配件；
（二）维修或者更换的电动机符合原车出厂设置的额定功率，在发票中载明更换的电动机编码；
（三）维修或者更换的蓄电池符合原车出厂设置的额定电压。
分项义务 · 「电动自行车维修者，应当遵守下列规定：」
-/
def check_a5576143d476_12 := review .obligation 3
theorem rule_a5576143d476_12 (xs : List Item) :
    check_a5576143d476_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a5576143d476_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a5576143d476_12 (List.replicate 3 .yes) = .clear := by decide
example : check_a5576143d476_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_a5576143d476_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文
第二条　本条例适用于本市行政区域内的电梯使用以及与使用安全相关的销售、安装、改造、修理、维护保养、检验检测、安全评估、监督管理等活动。
本条例所称电梯包括载人（载货）电梯、自动扶梯和自动人行道、杂物电梯等，具体范围按照国家规定的特种设备目录执行。
地域和事项 · 「本条例适用于本市行政区域内的电梯使用以及与使用安全相关的销售、安装、改造、修理、维护保养、检验检测、安全评估、监督管理等活动。」
-/
def domain_b33ce7ed29b7_2 : Domain := ⟨"山西省", "吕梁市", "的电梯使用以及与使用安全相关的销售、安装、改造、修理、维护保养、检验检测、安全评估、监督管理等活动", false⟩
def check_b33ce7ed29b7_2 := route domain_b33ce7ed29b7_2
theorem rule_b33ce7ed29b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b33ce7ed29b7_2 p c fact other = .included ↔ territory domain_b33ce7ed29b7_2 p c ∧
    fact domain_b33ce7ed29b7_2.subject = .yes ∧ (domain_b33ce7ed29b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b33ce7ed29b7_2 p c fact other
example : check_b33ce7ed29b7_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_b33ce7ed29b7_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b33ce7ed29b7_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文
第十二条　电梯改造除遵守法律、行政法规的规定外，还应当遵守下列规定：
（一）电梯改造应当由电梯制造单位或其委托的依法取得相应资质的改造单位进行；
（二）改造单位在电梯制造单位已经注销或者无法取得制造单位委托的情况下，经电梯产权单位同意后方可改造；
（三）改造单位应当出具改造合格证、更换电梯铭牌，校验调试电梯，并承担相关责任和义务。
分项义务 · 「电梯改造除遵守法律、行政法规的规定外，还应当遵守下列规定：」
-/
def check_b33ce7ed29b7_12 := review .obligation 3
theorem rule_b33ce7ed29b7_12 (xs : List Item) :
    check_b33ce7ed29b7_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b33ce7ed29b7_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b33ce7ed29b7_12 (List.replicate 3 .yes) = .clear := by decide
example : check_b33ce7ed29b7_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_b33ce7ed29b7_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文
第二十二条　电梯有下列情形之一，可能影响使用安全的，电梯使用单位可以委托安全评估机构进行安全评估：
（一）使用年限超过十五年的；
（二）因电梯故障导致人员伤亡的；
（三）遭受水灾、火灾、地震等灾害影响的；
（四）故障频率高的；
（五）移装的；
（六）其他需要安全评估的。
安全评估机构应当提出继续使用、缩短定期检验周期、维修、改造或者报废的意见。
列举情形之一 · 「电梯有下列情形之一，可能影响使用安全的，电梯使用单位可以委托安全评估机构进行安全评估：」
-/
def check_b33ce7ed29b7_22 := review .alternative 6
theorem rule_b33ce7ed29b7_22 (xs : List Item) :
    check_b33ce7ed29b7_22 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_b33ce7ed29b7_22 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_b33ce7ed29b7_22 (List.replicate 6 .no) = .clear := by decide
example : check_b33ce7ed29b7_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_b33ce7ed29b7_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文
第十八条　古镇建设控制区内禁止下列行为：
（一）本条例第十七条所列行为；
（二）拆除、损毁确定保护的建筑物、构筑物；
（三）擅自拆除历史建筑中的门、窗、牌、匾以及其他装饰构件；
（四）建设与古镇整体风貌、建筑风格不相协调的建筑物、构筑物。
古镇核心保护区内鼓励使用清洁能源，逐步替代原煤、秸秆等污染环境的传统能源。
分项禁止 · 「古镇建设控制区内禁止下列行为：」
-/
def check_f835dac31e6c_18 := review .prohibition 4
theorem rule_f835dac31e6c_18 (xs : List Item) :
    check_f835dac31e6c_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f835dac31e6c_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f835dac31e6c_18 (List.replicate 4 .no) = .clear := by decide
example : check_f835dac31e6c_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_f835dac31e6c_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第二条　本市行政区域内集中供热的规划、建设、经营、用热及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内集中供热的规划、建设、经营、用热及其相关管理活动，适用本条例。」
-/
def domain_a3c4bd92e616_2 : Domain := ⟨"山西省", "吕梁市", "集中供热的规划、建设、经营、用热及其相关管理活动", false⟩
def check_a3c4bd92e616_2 := route domain_a3c4bd92e616_2
theorem rule_a3c4bd92e616_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3c4bd92e616_2 p c fact other = .included ↔ territory domain_a3c4bd92e616_2 p c ∧
    fact domain_a3c4bd92e616_2.subject = .yes ∧ (domain_a3c4bd92e616_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3c4bd92e616_2 p c fact other
example : check_a3c4bd92e616_2 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_a3c4bd92e616_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3c4bd92e616_2 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第十八条　供热单位应当履行下列义务：
（一）供热前进行供热系统注水、试压、排气、试运行等工作，并提前在供热范围内公告；
（二）供热期间安全、稳定、连续供热；
（三）建立供热设施巡检制度，对管理范围内的供热设施进行定期检查，发现隐患及时消除；
（四）建立热用户室温抽测制度，实行定期检测；
（五）定期检定供热计量装置，检定费用由同级财政保障；
（六）按照安全生产法律规定和标准，组织安全生产，编制安全风险分级管控、隐患排查治理双重预防机制和应急预案，并向供热行政主管部门备案；
（七）建立供热服务承诺制度，向社会公示服务内容、服务标准、办事程序、收费标准、服务电话和投诉电话，在供热期间实行二十四小时服务，及时处理用户合理诉求；
（八）接受供热行政主管部门的监督检查；
（九）法律、法规规定的其他义务。
分项义务 · 「供热单位应当履行下列义务：」
-/
def check_a3c4bd92e616_18 := review .obligation 9
theorem rule_a3c4bd92e616_18 (xs : List Item) :
    check_a3c4bd92e616_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a3c4bd92e616_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a3c4bd92e616_18 (List.replicate 9 .yes) = .clear := by decide
example : check_a3c4bd92e616_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_a3c4bd92e616_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第三十三条　热用户不得实施下列行为：
（一）擅自接通供热管网；
（二）擅自增加供热管线、增设散热器、扩大用热面积、改变房屋结构影响供热效果；
（三）擅自改变供热设计采暖方式；
（四）锁闭管道井；
（五）擅自在供热设施上加装水泵和换热器；
（六）擅自安装、调节、移动、拆除、破坏、启闭供热分户控制阀门或者热计量装置；
（七）擅自排放、取用供热管道内的循环水；
（八）其他有损供热设施或者影响供热的行为。
分项禁止 · 「热用户不得实施下列行为：」
-/
def check_a3c4bd92e616_33 := review .prohibition 8
theorem rule_a3c4bd92e616_33 (xs : List Item) :
    check_a3c4bd92e616_33 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_a3c4bd92e616_33 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_a3c4bd92e616_33 (List.replicate 8 .no) = .clear := by decide
example : check_a3c4bd92e616_33 (List.replicate 8 .unknown) = .pending := by decide
example : check_a3c4bd92e616_33 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文
第三条　本条例适用于本市行政区域内非物质文化遗产的调查、认定、传承、传播、利用等保护活动。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的调查、认定、传承、传播、利用等保护活动。」
-/
def domain_ee9e0fdf7f8b_3 : Domain := ⟨"山西省", "吕梁市", "非物质文化遗产的调查、认定、传承、传播、利用等保护活动", false⟩
def check_ee9e0fdf7f8b_3 := route domain_ee9e0fdf7f8b_3
theorem rule_ee9e0fdf7f8b_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee9e0fdf7f8b_3 p c fact other = .included ↔ territory domain_ee9e0fdf7f8b_3 p c ∧
    fact domain_ee9e0fdf7f8b_3.subject = .yes ∧ (domain_ee9e0fdf7f8b_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee9e0fdf7f8b_3 p c fact other
example : check_ee9e0fdf7f8b_3 "山西省" "吕梁市" (fun _ => .yes) .no = .included := by decide
example : check_ee9e0fdf7f8b_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee9e0fdf7f8b_3 "山西省" "吕梁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文
第六条　市、县（市、区）文化主管部门负责本行政区域内非物质文化遗产保护的组织指导、管理协调和监督检查，履行下列职责：
（一）宣传实施非物质文化遗产法律、法规、政策；
（二）组织实施本级非物质文化遗产保护规划；
（三）组织非物质文化遗产的调查、收集、整理和研究；
（四）组织申报、评审非物质文化遗产保护项目，认定保护单位和代表性传承人；
（五）监督非物质文化遗产保护经费的使用；
（六）依法查处违反非物质文化遗产保护规定的行为；
（七）开展与非物质文化遗产保护有关的其他工作。
非物质文化遗产保护机构在同级文化主管部门的领导下，具体实施非物质文化遗产的保护工作。
分项义务 · 「市、县（市、区）文化主管部门负责本行政区域内非物质文化遗产保护的组织指导、管理协调和监督检查，履行下列职责：」
-/
def check_ee9e0fdf7f8b_6 := review .obligation 7
theorem rule_ee9e0fdf7f8b_6 (xs : List Item) :
    check_ee9e0fdf7f8b_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ee9e0fdf7f8b_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ee9e0fdf7f8b_6 (List.replicate 7 .yes) = .clear := by decide
example : check_ee9e0fdf7f8b_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_ee9e0fdf7f8b_6 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
