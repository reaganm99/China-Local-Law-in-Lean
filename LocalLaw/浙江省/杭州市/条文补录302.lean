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

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文
第七条　市人民政府确定的良渚古城遗址保护管理机构，依照本条例规定实施良渚古城遗址保护管理等工作，依法履行下列职责：
（一）负责《中华人民共和国文物保护法》等相关法律、法规的实施工作；
（二）组织实施良渚古城遗址保护管理规划、良渚遗址和鲤鱼山—老虎岭水坝遗址保护总体规划等规划；
（三）对良渚古城遗址保护区域内的建设项目提出意见；
（四）负责良渚古城遗址的日常保护、管理、监测等工作；
（五）组织良渚古城遗址出土文物的征集、收藏和宣传展示工作，开展良渚文化学术研究和交流工作；
（六）指导和组织良渚古城遗址相关的文化产业发展工作；
（七）其他与良渚古城遗址保护管理相关的工作。
分项义务 · 「市人民政府确定的良渚古城遗址保护管理机构，依照本条例规定实施良渚古城遗址保护管理等工作，依法履行下列职责：」
-/
def check_89cebb83f849_7 := review .obligation 7
theorem rule_89cebb83f849_7 (xs : List Item) :
    check_89cebb83f849_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_89cebb83f849_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_89cebb83f849_7 (List.replicate 7 .yes) = .clear := by decide
example : check_89cebb83f849_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_89cebb83f849_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文
第四条　萧山区人民政府统一负责湘湖度假区的保护、建设和管理工作。
杭州市萧山湘湖旅游度假区管理委员会（以下简称度假区管委会）具体负责湘湖度假区的保护、建设和管理，履行下列职责：
（一）参与编制湘湖度假区总体规划和控制性详细规划；
（二）确定湘湖度假区产业发展导向；
（三）依法制定湘湖度假区的各项行政管理措施，并组织实施；
（四）依照本条例规定，对违法行为实施行政处罚；
（五）协调、配合有关主管部门派驻湘湖度假区的分支机构、派出机构的工作；
（六）萧山区人民政府依法授予的其他职责。
分项义务 · 「杭州市萧山湘湖旅游度假区管理委员会（以下简称度假区管委会）具体负责湘湖度假区的保护、建设和管理，履行下列职责：」
-/
def check_88206e577cde_4 := review .obligation 6
theorem rule_88206e577cde_4 (xs : List Item) :
    check_88206e577cde_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_88206e577cde_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_88206e577cde_4 (List.replicate 6 .yes) = .clear := by decide
example : check_88206e577cde_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_88206e577cde_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文
第二条　本市行政区域内的街道居民议事工作，适用本规定。
地域和事项 · 「本市行政区域内的街道居民议事工作，适用本规定。」
-/
def domain_5cd558f4c739_2 : Domain := ⟨"浙江省", "杭州市", "的街道居民议事工作", false⟩
def check_5cd558f4c739_2 := route domain_5cd558f4c739_2
theorem rule_5cd558f4c739_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5cd558f4c739_2 p c fact other = .included ↔ territory domain_5cd558f4c739_2 p c ∧
    fact domain_5cd558f4c739_2.subject = .yes ∧ (domain_5cd558f4c739_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5cd558f4c739_2 p c fact other
example : check_5cd558f4c739_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_5cd558f4c739_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5cd558f4c739_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文
第二条　本条例适用于本市行政区域内西湖龙井茶的保护和管理及相关活动。
地域和事项 · 「本条例适用于本市行政区域内西湖龙井茶的保护和管理及相关活动。」
-/
def domain_102a912afffd_2 : Domain := ⟨"浙江省", "杭州市", "西湖龙井茶的保护和管理及相关活动", false⟩
def check_102a912afffd_2 := route domain_102a912afffd_2
theorem rule_102a912afffd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_102a912afffd_2 p c fact other = .included ↔ territory domain_102a912afffd_2 p c ∧
    fact domain_102a912afffd_2.subject = .yes ∧ (domain_102a912afffd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_102a912afffd_2 p c fact other
example : check_102a912afffd_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_102a912afffd_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_102a912afffd_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文
第三十三条　西湖龙井专用标识使用人应当按照规定规范使用西湖龙井专用标识，不得从事下列行为：
（一）转让、赠与、借用西湖龙井专用标识；
（二）故意遮挡、污损西湖龙井专用标识；
（三）其他违反规定的行为。
分项禁止 · 「西湖龙井专用标识使用人应当按照规定规范使用西湖龙井专用标识，不得从事下列行为：」
-/
def check_102a912afffd_33 := review .prohibition 3
theorem rule_102a912afffd_33 (xs : List Item) :
    check_102a912afffd_33 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_102a912afffd_33 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_102a912afffd_33 (List.replicate 3 .no) = .clear := by decide
example : check_102a912afffd_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_102a912afffd_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文
第七条　市人民政府设立的中国（杭州）跨境电子商务综合试验区管理办公室（以下简称市跨境电商综试办），负责杭州跨境电商综试区的建设和统筹管理工作，依照本条例规定履行下列职责：
（一）执行有关跨境电子商务综合试验工作的法律法规以及国家、省和市有关政策，研究跨境电子商务发展的有关问题，与海关、检验检疫、外汇管理、税务等部门配合协作，简化优化监管流程，推动体制机制创新，探索构建促进跨境电子商务发展的管理制度和规则；
（二）编制杭州跨境电商综试区的发展规划，经市人民政府批准后组织实施；
（三）统筹杭州跨境电商综试区线下园区的功能布局，协调、督促线下园区的建设与管理，负责杭州跨境电商综试区招商网络建设工作，指导全市跨境电子商务招商引资工作；
（四）组织开展跨境电子商务领域交易、支付、物流、通关、退税、结汇等环节的技术标准、业务流程、监管模式等方面的创新研究，推动跨境电子商务交易规则和标准的形成；
（五）负责跨境电子商务信息化工作，组织实施单一窗口综合服务平台的建设和管理，建立信息交换共享机制，构建跨境电子商务信用评价和统计监测体系，实施信用评价、分类分级监管，推动信息流、资金流、货物流之间的信息互联互通；
（六）负责跨境电子商务风险防控体系建设工作，组织开展跨境电子商务全流程的专业风险分析，防控经济风险、技术风险和交易风险；
（七）组织开展跨境电子商务金融服务和智能物流体系建设工作，推动跨境电子商务与仓储、物流、金融等产业的融合发展；
（八）负责跨境电子商务人才体系建设；
（九）履行市人民政府赋予的其他职责。
区、县（市）人民政府应当明确跨境电子商务主管部门，具体负责推动本行政区域内跨境电子商务的发展。
分项义务 · 「市人民政府设立的中国（杭州）跨境电子商务综合试验区管理办公室（以下简称市跨境电商综试办），负责杭州跨境电商综试区的建设和统筹管理工作，依照本条例规定履行下列职责：」
-/
def check_1397956036ca_7 := review .obligation 9
theorem rule_1397956036ca_7 (xs : List Item) :
    check_1397956036ca_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1397956036ca_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1397956036ca_7 (List.replicate 9 .yes) = .clear := by decide
example : check_1397956036ca_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_1397956036ca_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第三十三条　机动车所有人、管理人、驾驶人应当遵守下列规定：
（一）不得出借或者借用他人机动车驾驶证；
（二）不得违反规定进入非机动车道、人行道行驶；
（三）载货的机动车在行驶过程中应当防止货物脱落、泄漏、遗撒；
（四）非牵引车不得牵引货运用途的拖斗；
（五）全挂拖斗车、载运危险物品的机动车不得牵引故障机动车；
（六）轮式专用机械车上道路应当按照公安机关交通管理部门指定的时间和路线行驶；
（七）开关车门不得妨碍其他车辆和行人通行。
分项义务 · 「机动车所有人、管理人、驾驶人应当遵守下列规定：」
-/
def check_77762c64847f_33 := review .obligation 7
theorem rule_77762c64847f_33 (xs : List Item) :
    check_77762c64847f_33 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_77762c64847f_33 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_77762c64847f_33 (List.replicate 7 .yes) = .clear := by decide
example : check_77762c64847f_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_77762c64847f_33 (List.replicate 6 .no) = .wrongCount := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第四十二条　非机动车驾驶人应当遵守下列规定：
（一）在夜间或者遇有雾、雨、雪、冰雹、沙尘等低能见度情况下，驾驶电动自行车、残疾人机动轮椅车应当开启照明灯光；
（二）进入环形路口时，应当按照交通信号指示方向行驶，并让已在路口内的车辆先行；
（三）不得驾驶非机动车从事营运；
（四）不得将残疾人机动轮椅车交由非下肢残疾人驾驶；
（五）不得超过国家规定的行驶时速。
分项义务 · 「非机动车驾驶人应当遵守下列规定：」
-/
def check_77762c64847f_42 := review .obligation 5
theorem rule_77762c64847f_42 (xs : List Item) :
    check_77762c64847f_42 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_77762c64847f_42 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_77762c64847f_42 (List.replicate 5 .yes) = .clear := by decide
example : check_77762c64847f_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_77762c64847f_42 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文
第二条　本条例适用于本市行政区域内的院前医疗急救活动。
本条例所称院前医疗急救，是指院前医疗急救机构按照统一指挥调度，在伤病员送达医疗机构救治前开展的以现场抢救、转运途中紧急救治以及医疗监护为主的医疗活动。
本条例所称院前医疗急救机构，是指急救中心和其他承担院前医疗急救任务的医疗机构（以下简称其他院前医疗急救机构）。
纳入统一管理的社会力量参与院前医疗急救的，适用本条例。
地域和事项 · 「本条例适用于本市行政区域内的院前医疗急救活动。」
-/
def domain_599f0ad5879f_2 : Domain := ⟨"浙江省", "杭州市", "的院前医疗急救活动", false⟩
def check_599f0ad5879f_2 := route domain_599f0ad5879f_2
theorem rule_599f0ad5879f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_599f0ad5879f_2 p c fact other = .included ↔ territory domain_599f0ad5879f_2 p c ∧
    fact domain_599f0ad5879f_2.subject = .yes ∧ (domain_599f0ad5879f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_599f0ad5879f_2 p c fact other
example : check_599f0ad5879f_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_599f0ad5879f_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_599f0ad5879f_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文
第十一条　急救中心应当符合医疗机构基本标准，并履行下列职责：
（一）通过院前医疗急救呼救专用电话等方式接受呼救，收集、处理和贮存院前医疗急救信息；
（二）承担院前医疗急救，指挥、调度本行政区域急救点执行院前医疗急救；
（三）建立、健全院前医疗急救网络管理，完善统计报告等制度，保障院前医疗急救网络的正常运作；
（四）组织开展急救知识、技能的宣传培训和急救医学科研及其学术交流；
（五）接受本级人民政府或者卫生健康主管部门的指派，参与大型活动的院前医疗急救保障及突发事件的紧急医疗救援工作；
（六）法律、法规和规章规定的院前医疗急救的其他相关职责。
分项义务 · 「急救中心应当符合医疗机构基本标准，并履行下列职责：」
-/
def check_599f0ad5879f_11 := review .obligation 6
theorem rule_599f0ad5879f_11 (xs : List Item) :
    check_599f0ad5879f_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_599f0ad5879f_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_599f0ad5879f_11 (List.replicate 6 .yes) = .clear := by decide
example : check_599f0ad5879f_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_599f0ad5879f_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文
第十二条　其他院前医疗急救机构应当履行下列义务：
（一）服从本级急救中心的指挥、调度，完成院前医疗急救任务；
（二）及时接收、救治急、危、重伤病员；
（三）做好院前医疗急救资料的登记、保管和上报工作，并逐步与居（村）民就诊信息、电子健康档案对接；
（四）遵守院前医疗急救的救治、转送等相关规定；
（五）对本机构从事院前医疗急救的工作人员、相关设施设备和院前医疗急救行为进行管理，并承担相应法律责任；
（六）法律、法规和规章规定的院前医疗急救的其他相关义务。
分项义务 · 「其他院前医疗急救机构应当履行下列义务：」
-/
def check_599f0ad5879f_12 := review .obligation 6
theorem rule_599f0ad5879f_12 (xs : List Item) :
    check_599f0ad5879f_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_599f0ad5879f_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_599f0ad5879f_12 (List.replicate 6 .yes) = .clear := by decide
example : check_599f0ad5879f_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_599f0ad5879f_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文
第三条　本市行政区域内预防和制止家庭暴力工作，适用本条例。
地域和事项 · 「本市行政区域内预防和制止家庭暴力工作，适用本条例。」
-/
def domain_2b9df8162897_3 : Domain := ⟨"浙江省", "杭州市", "预防和制止家庭暴力工作", false⟩
def check_2b9df8162897_3 := route domain_2b9df8162897_3
theorem rule_2b9df8162897_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b9df8162897_3 p c fact other = .included ↔ territory domain_2b9df8162897_3 p c ∧
    fact domain_2b9df8162897_3.subject = .yes ∧ (domain_2b9df8162897_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b9df8162897_3 p c fact other
example : check_2b9df8162897_3 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_2b9df8162897_3 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b9df8162897_3 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文
第三十二条　杭州老字号市场主体有下列情形之一的，市商务主管部门应当会同相关部门撤销杭州老字号认定，移出杭州老字号名录并向社会公布：
（一）通过提供虚假资料等方式骗取杭州老字号认定的；
（二）发生严重损害消费者合法权益事件的；
（三）出现重大质量问题或者发生重大生产安全事故的；
（四）严重侵害他人知识产权的；
（五）严重扰乱市场秩序或者有其他严重违法行为的。
依照前款规定被撤销杭州老字号认定的，自撤销决定作出之日起两个申报周期内不得再次申报杭州老字号。
列举情形之一 · 「杭州老字号市场主体有下列情形之一的，市商务主管部门应当会同相关部门撤销杭州老字号认定，移出杭州老字号名录并向社会公布：」
-/
def check_c161619ed6b6_32 := review .alternative 5
theorem rule_c161619ed6b6_32 (xs : List Item) :
    check_c161619ed6b6_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_c161619ed6b6_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_c161619ed6b6_32 (List.replicate 5 .no) = .clear := by decide
example : check_c161619ed6b6_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_c161619ed6b6_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五条　市人民政府确定的杭州西溪国家湿地公园管理机构（以下简称管理机构），对湿地公园实施统一管理，依法履行下列职责：
（一）贯彻执行有关湿地保护的法律、法规、规章；
（二）负责湿地公园的保护、管理、研究、宣传、科普和合理利用，制定并实施湿地公园管理制度；
（三）负责湿地公园内生态环境保护、城乡建设、城市管理和林业、水利、农业、文物、园林、文化、旅游、房产管理、应急管理、卫生健康等行政管理工作；
（四）承担湿地公园保护和管理统筹协调的具体工作；
（五）承担本条例以及市人民政府授予的其他职责。
分项义务 · 「市人民政府确定的杭州西溪国家湿地公园管理机构（以下简称管理机构），对湿地公园实施统一管理，依法履行下列职责：」
-/
def check_4a4ad3f009f2_5 := review .obligation 5
theorem rule_4a4ad3f009f2_5 (xs : List Item) :
    check_4a4ad3f009f2_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4a4ad3f009f2_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4a4ad3f009f2_5 (List.replicate 5 .yes) = .clear := by decide
example : check_4a4ad3f009f2_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_4a4ad3f009f2_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第四十三条　在湿地公园内举办赛事、演艺、节庆、展览等活动，应当征得管理机构同意。活动承办者应当采取保护措施，避免对湿地资源和生态环境造成不利影响。
在湿地公园内举办前款规定的活动应当符合下列条件：
（一）承办者是依法成立的法人或者其他组织；
（二）活动内容合法、健康、文明，符合湿地公园总体规划和管理规定；
（三）具有详细的活动方案，明确活动时间、地点、内容、规模、组织方式、安全措施、应急预案等，安全责任明确、措施有效；
（四）具有符合安全要求的活动场地和设施。
举办大型群众性活动，应当遵守有关法律、法规的规定。
分项义务 · 「在湿地公园内举办前款规定的活动应当符合下列条件：」
-/
def check_4a4ad3f009f2_43 := review .obligation 4
theorem rule_4a4ad3f009f2_43 (xs : List Item) :
    check_4a4ad3f009f2_43 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4a4ad3f009f2_43 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4a4ad3f009f2_43 (List.replicate 4 .yes) = .clear := by decide
example : check_4a4ad3f009f2_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_4a4ad3f009f2_43 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
