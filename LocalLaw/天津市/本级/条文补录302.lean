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

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第十四条　客运出租汽车经营企业，应当遵守下列规定：
（一）遵守客运出租汽车管理的法律、法规、规章和有关规定；
（二）执行客运出租汽车行业服务标准和规范，制定和实施车辆维修、安全行车、治安防范、卫生防疫和文明服务等制度；
（三）保证运营车辆性能良好；
（四）对从业人员进行管理、教育、培训、考核；
（五）依法与从业人员签订劳动合同、经营合同；
（六）按照规定报送运营情况和有关资料；
（七）不将运营车辆交给无驾驶员客运资格证的人员运营；
（八）在许可的范围内从事经营活动；
（九）对客运出租汽车从业人员的违法经营行为，承担相应的法律责任。
分项义务 · 「客运出租汽车经营企业，应当遵守下列规定：」
-/
def check_1dfc1a041c05_14 := review .obligation 9
theorem rule_1dfc1a041c05_14 (xs : List Item) :
    check_1dfc1a041c05_14 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1dfc1a041c05_14 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1dfc1a041c05_14 (List.replicate 9 .yes) = .clear := by decide
example : check_1dfc1a041c05_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_1dfc1a041c05_14 (List.replicate 8 .no) = .wrongCount := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第十六条　客运出租汽车个体工商户，应当遵守下列规定：
（一）遵守客运出租汽车管理的法律、法规、规章和有关规定；
（二）执行客运出租汽车行业服务标准和规范；
（三）保证运营车辆性能良好；
（四）依法与其雇用的从业人员签订劳动合同；
（五）不将运营车辆交给无驾驶员客运资格证的人员运营；
（六）接受客运出租汽车服务管理组织的管理；
（七）在许可的范围内从事经营活动；
（八）对其雇用的从业人员的违法经营行为，承担相应的法律责任。
分项义务 · 「客运出租汽车个体工商户，应当遵守下列规定：」
-/
def check_1dfc1a041c05_16 := review .obligation 8
theorem rule_1dfc1a041c05_16 (xs : List Item) :
    check_1dfc1a041c05_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1dfc1a041c05_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1dfc1a041c05_16 (List.replicate 8 .yes) = .clear := by decide
example : check_1dfc1a041c05_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_1dfc1a041c05_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第十七条　客运出租汽车运营车辆，应当符合下列规定：
（一）在车辆顶部固定安装由交通运输管理部门监制的有完好照明装置的客运出租汽车标志，照明装置启闭时间以路灯启闭时间为准；
（二）在车内明显位置安装符合行业管理服务要求的合格里程计价器，保持铅封的完整和里程计价器的准确有效；
（三）在车前门喷刷企业、服务管理组织的名称和监督电话；
（四）明示计价标准和计价方法；
（五）不在车辆内饰以外的部位做广告；
（六）车辆标志设施完好，牌证齐全清晰；
（七）车辆整洁，符合卫生标准；
（八）车辆符合本市规定标准；
（九）符合本市对客运出租汽车车辆管理的其他要求。
分项义务 · 「客运出租汽车运营车辆，应当符合下列规定：」
-/
def check_1dfc1a041c05_17 := review .obligation 9
theorem rule_1dfc1a041c05_17 (xs : List Item) :
    check_1dfc1a041c05_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1dfc1a041c05_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1dfc1a041c05_17 (List.replicate 9 .yes) = .clear := by decide
example : check_1dfc1a041c05_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_1dfc1a041c05_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第二十条　客运出租汽车驾驶员应当遵守下列规定：
（一）执行服务标准，遵守职业道德；
（二）衣着整洁，语言文明，不在车内吸烟；
（三）按照本市规定的租价标准和里程计价器显示金额收费，出具客运出租汽车专用发票，不得多收费；
（四）按照规定设置客运出租汽车车辆运营证和驾驶员客运资格证；
（五）按照合理路线或者乘客要求的路线行驶；
（六）按照规定操作里程计价器，不得私自调整、改装里程计价器或者影响里程计价器正常使用；
（七）遵守客运出租汽车停靠秩序，按照顺序停车候客，不得离开车辆招揽业务；
（八）不将车辆交给无驾驶员客运资格证的人员运营；
（九）对老、弱、病、残和孕妇以及急需抢救的人员，优先提供服务；
（十）暂停载客时，应当明示暂停运营标志；
（十一）遵守交通法规，安全礼让行车；
（十二）遵守客运服务的其他规范。
分项义务 · 「客运出租汽车驾驶员应当遵守下列规定：」
-/
def check_1dfc1a041c05_20 := review .obligation 12
theorem rule_1dfc1a041c05_20 (xs : List Item) :
    check_1dfc1a041c05_20 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_1dfc1a041c05_20 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_1dfc1a041c05_20 (List.replicate 12 .yes) = .clear := by decide
example : check_1dfc1a041c05_20 (List.replicate 12 .unknown) = .pending := by decide
example : check_1dfc1a041c05_20 (List.replicate 11 .no) = .wrongCount := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第二十二条　有下列情形之一的，客运出租汽车驾驶员可以拒绝提供运营服务或者中途终止运营服务：
（一）乘客携带易燃、易爆、易碎等危险品或者违禁品、污染物品、动物乘车的；
（二）传染病患者或者无人监护的醉酒者、精神病患者要求乘车的；
（三）乘客要求出市但不按照规定随客运出租汽车驾驶员到指定地点进行登记的；
（四）乘客不愿承担规定的路、桥通行费的；
（五）乘客提出违反本条例或者道路交通管理、治安管理规定要求的。
除前款规定情形外，客运出租汽车驾驶员不得拒绝提供运营服务或者中途终止运营服务。
列举情形之一 · 「有下列情形之一的，客运出租汽车驾驶员可以拒绝提供运营服务或者中途终止运营服务：」
-/
def check_1dfc1a041c05_22 := review .alternative 5
theorem rule_1dfc1a041c05_22 (xs : List Item) :
    check_1dfc1a041c05_22 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_1dfc1a041c05_22 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_1dfc1a041c05_22 (List.replicate 5 .no) = .clear := by decide
example : check_1dfc1a041c05_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_1dfc1a041c05_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文
第二条　本条例适用于本市行政区域内家庭教育的实施、指导、支持、服务等活动。
本条例所称家庭教育，是指父母或者其他监护人为促进未成年人全面健康成长，对其实施的道德品质、身体素质、生活技能、文化修养、行为习惯等方面的培育、引导和影响。
地域和事项 · 「本条例适用于本市行政区域内家庭教育的实施、指导、支持、服务等活动。」
-/
def domain_c3fd5a83cc88_2 : Domain := ⟨"天津市", "", "家庭教育的实施、指导、支持、服务等活动", false⟩
def check_c3fd5a83cc88_2 := route domain_c3fd5a83cc88_2
theorem rule_c3fd5a83cc88_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c3fd5a83cc88_2 p c fact other = .included ↔ territory domain_c3fd5a83cc88_2 p c ∧
    fact domain_c3fd5a83cc88_2.subject = .yes ∧ (domain_c3fd5a83cc88_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c3fd5a83cc88_2 p c fact other
example : check_c3fd5a83cc88_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_c3fd5a83cc88_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c3fd5a83cc88_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文
第二条　本市行政区域内实施工会劳动法律监督，适用本条例。
本条例所称工会劳动法律监督，是指工会依法对用人单位遵守劳动法律法规、保障劳动者合法权益情况进行的群众性监督。
地域和事项 · 「本市行政区域内实施工会劳动法律监督，适用本条例。」
-/
def domain_6583d99f1c45_2 : Domain := ⟨"天津市", "", "实施工会劳动法律监督", false⟩
def check_6583d99f1c45_2 := route domain_6583d99f1c45_2
theorem rule_6583d99f1c45_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6583d99f1c45_2 p c fact other = .included ↔ territory domain_6583d99f1c45_2 p c ∧
    fact domain_6583d99f1c45_2.subject = .yes ∧ (domain_6583d99f1c45_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6583d99f1c45_2 p c fact other
example : check_6583d99f1c45_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_6583d99f1c45_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6583d99f1c45_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文
第二条　本规定适用于本市行政区域内市场主体登记及其管理等活动。
地域和事项 · 「本规定适用于本市行政区域内市场主体登记及其管理等活动。」
-/
def domain_7ca75783b055_2 : Domain := ⟨"天津市", "", "市场主体登记及其管理等活动", false⟩
def check_7ca75783b055_2 := route domain_7ca75783b055_2
theorem rule_7ca75783b055_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ca75783b055_2 p c fact other = .included ↔ territory domain_7ca75783b055_2 p c ∧
    fact domain_7ca75783b055_2.subject = .yes ∧ (domain_7ca75783b055_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ca75783b055_2 p c fact other
example : check_7ca75783b055_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_7ca75783b055_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ca75783b055_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第二条　本条例适用于本市行政区域内市容和环境卫生管理及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内市容和环境卫生管理及其相关活动。」
-/
def domain_d33e5e249ba3_2 : Domain := ⟨"天津市", "", "市容和环境卫生管理及其相关活动", false⟩
def check_d33e5e249ba3_2 := route domain_d33e5e249ba3_2
theorem rule_d33e5e249ba3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d33e5e249ba3_2 p c fact other = .included ↔ territory domain_d33e5e249ba3_2 p c ∧
    fact domain_d33e5e249ba3_2.subject = .yes ∧ (domain_d33e5e249ba3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d33e5e249ba3_2 p c fact other
example : check_d33e5e249ba3_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_d33e5e249ba3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d33e5e249ba3_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文
第二条　本条例适用于本市行政区域内平安建设以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内平安建设以及相关监督管理活动。」
-/
def domain_28bde0b0a6f8_2 : Domain := ⟨"天津市", "", "平安建设以及相关监督管理活动", false⟩
def check_28bde0b0a6f8_2 := route domain_28bde0b0a6f8_2
theorem rule_28bde0b0a6f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28bde0b0a6f8_2 p c fact other = .included ↔ territory domain_28bde0b0a6f8_2 p c ∧
    fact domain_28bde0b0a6f8_2.subject = .yes ∧ (domain_28bde0b0a6f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28bde0b0a6f8_2 p c fact other
example : check_28bde0b0a6f8_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_28bde0b0a6f8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28bde0b0a6f8_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第二十二条　建设工程交易市场的管理服务机构应当遵守下列规定：
（一）不得从事工程项目招标代理活动；
（二）不得与任何招标代理机构有隶属关系或者经济利益；
（三）不得以任何方式限制和排斥本地区、本系统以外的企业参加投标活动；
（四）不得以任何方式干预招标投标活动；
（五）不得发布虚假信息；
（六）不得违反规定收取费用；
（七）对在服务活动中接触的招标投标当事人的商业秘密，负有保密义务。
分项义务 · 「建设工程交易市场的管理服务机构应当遵守下列规定：」
-/
def check_11269947277d_22 := review .obligation 7
theorem rule_11269947277d_22 (xs : List Item) :
    check_11269947277d_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_11269947277d_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_11269947277d_22 (List.replicate 7 .yes) = .clear := by decide
example : check_11269947277d_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_11269947277d_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第二十三条　建设工程交易市场工作人员应当遵守下列规定：
（一）不得参与评标、定标等活动；
（二）不得向招标人推荐投标人；
（三）不得以任何方式泄露招标投标活动的内部信息；
（四）在履行服务职责时，遇到与本人或者近亲属有利害关系的情形，应当回避。
分项义务 · 「建设工程交易市场工作人员应当遵守下列规定：」
-/
def check_11269947277d_23 := review .obligation 4
theorem rule_11269947277d_23 (xs : List Item) :
    check_11269947277d_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_11269947277d_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_11269947277d_23 (List.replicate 4 .yes) = .clear := by decide
example : check_11269947277d_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_11269947277d_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文
第四十七条　市墙体材料革新和建筑节能管理机构受市建设行政主管部门委托，履行下列监督管理职责：
（一）检查建筑节能法律、法规、规章和管理制度执行情况；
（二）检查民用建筑用能分项计量、数据采集传输和能源审计实施情况；
（三）检查建设工程节能管理措施执行情况；
（四）检查新建建筑节能工程和节能改造工程实施情况；
（五）负责民用建筑运行能耗的监督管理；
（六）负责民用建筑用能统计和能耗调查，组织建筑节能技术培训和指导；
（七）市建设行政主管部门委托的其他建筑节能监督管理事项。
分项义务 · 「市墙体材料革新和建筑节能管理机构受市建设行政主管部门委托，履行下列监督管理职责：」
-/
def check_733c1a1fa6bb_47 := review .obligation 7
theorem rule_733c1a1fa6bb_47 (xs : List Item) :
    check_733c1a1fa6bb_47 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_733c1a1fa6bb_47 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_733c1a1fa6bb_47 (List.replicate 7 .yes) = .clear := by decide
example : check_733c1a1fa6bb_47 (List.replicate 7 .unknown) = .pending := by decide
example : check_733c1a1fa6bb_47 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第四十二条　建设工程安全监督管理机构应当履行下列监督管理职责：
（一）按照国家和本市有关建设工程安全法律、法规、规章及标准，监督检查工程建设各方主体相关安全生产责任制、安全生产教育培训制度落实情况；
（二）监督检查建设工程施工过程中各方主体施工安全行为和安全措施落实情况；
（三）参与建设工程施工安全事故调查；
（四）组织建设工程施工安全宣传、教育和培训；
（五）受建设行政主管部门委托，依法查处相关的施工安全违法违规行为。
分项义务 · 「建设工程安全监督管理机构应当履行下列监督管理职责：」
-/
def check_a0e88c5e36be_42 := review .obligation 5
theorem rule_a0e88c5e36be_42 (xs : List Item) :
    check_a0e88c5e36be_42 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a0e88c5e36be_42 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a0e88c5e36be_42 (List.replicate 5 .yes) = .clear := by decide
example : check_a0e88c5e36be_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_a0e88c5e36be_42 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第三十一条　建设工程质量监督机构应当履行下列监督管理职责：
（一）监督建设、勘察、设计、施工、工程监理等工程建设主体的质量行为；
（二）检查工程项目法定建设程序、企业及其有关人员的资质或者资格，抽查有关质量文件和技术资料，检查质量保证体系和质量责任制落实情况；
（三）抽查建设工程的地基、基础、主体结构、建筑节能工程和其他涉及结构安全重要部位的质量，抽查用于工程建设的主要建筑材料、建筑构配件和设备的质量；
（四）组织或者参与工程质量事故的调查处理，依法查处对有关工程质量的举报；
（五）法律、法规和规章规定建设工程质量监督管理的其他职责。
分项义务 · 「建设工程质量监督机构应当履行下列监督管理职责：」
-/
def check_300eb0c46c61_31 := review .obligation 5
theorem rule_300eb0c46c61_31 (xs : List Item) :
    check_300eb0c46c61_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_300eb0c46c61_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_300eb0c46c61_31 (List.replicate 5 .yes) = .clear := by decide
example : check_300eb0c46c61_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_300eb0c46c61_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文
第十二条　志愿者应当履行下列义务：
（一）维护志愿服务形象和声誉；
（二）履行志愿服务承诺，完成志愿服务工作；
（三）服从志愿服务组织管理；
（四）保守志愿服务中接触到的国家秘密、商业秘密、个人隐私或者其他依法受到保护的信息；
（五）法律、法规、规章和志愿服务组织章程规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_b53dc4842997_12 := review .obligation 5
theorem rule_b53dc4842997_12 (xs : List Item) :
    check_b53dc4842997_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b53dc4842997_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b53dc4842997_12 (List.replicate 5 .yes) = .clear := by decide
example : check_b53dc4842997_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_b53dc4842997_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第二十一条　评标专家应当履行下列义务：
（一）客观、公正的评标；
（二）成为评标委员会成员后，对其身份和评标项目保密；
（三）在中标结果确定之前，不得与投标人及其利害关系人私下接触，不得收受财物或者其他好处；
（四）对提出的评审意见承担个人责任；
（五）对行政监督部门的监督、检查活动予以协助和配合。
分项义务 · 「评标专家应当履行下列义务：」
-/
def check_ace1addfd1ec_21 := review .obligation 5
theorem rule_ace1addfd1ec_21 (xs : List Item) :
    check_ace1addfd1ec_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ace1addfd1ec_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ace1addfd1ec_21 (List.replicate 5 .yes) = .clear := by decide
example : check_ace1addfd1ec_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_ace1addfd1ec_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第二十三条　招标人发布招标公告或者发出招标邀请书，应当载明下列事项：
（一）招标人的名称和地址；
（二）招标项目范围、性质和数量；
（三）招标项目实施的地点和时间；
（四）获取招标文件的办法；
（五）法律、法规规定应当载明的其他事项。
分项义务 · 「招标人发布招标公告或者发出招标邀请书，应当载明下列事项：」
-/
def check_ace1addfd1ec_23 := review .obligation 5
theorem rule_ace1addfd1ec_23 (xs : List Item) :
    check_ace1addfd1ec_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ace1addfd1ec_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ace1addfd1ec_23 (List.replicate 5 .yes) = .clear := by decide
example : check_ace1addfd1ec_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_ace1addfd1ec_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文
第二条　本市行政区域内公共场所、工作场所、公共交通工具控制吸烟工作，适用本条例。
本条例所称吸烟，包括携带燃着的卷烟、雪茄烟、烟斗。
地域和事项 · 「本市行政区域内公共场所、工作场所、公共交通工具控制吸烟工作，适用本条例。」
-/
def domain_50f9571e3ab5_2 : Domain := ⟨"天津市", "", "公共场所、工作场所、公共交通工具控制吸烟工作", false⟩
def check_50f9571e3ab5_2 := route domain_50f9571e3ab5_2
theorem rule_50f9571e3ab5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50f9571e3ab5_2 p c fact other = .included ↔ territory domain_50f9571e3ab5_2 p c ∧
    fact domain_50f9571e3ab5_2.subject = .yes ∧ (domain_50f9571e3ab5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_50f9571e3ab5_2 p c fact other
example : check_50f9571e3ab5_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_50f9571e3ab5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50f9571e3ab5_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文
第四条　市和区、县人民政府设立的健康促进委员会，负责组织、协调、监督本行政区域内的控制吸烟工作，具体履行下列职责：
（一）研究拟定控制吸烟工作的政策措施；
（二）指导、组织、协调各部门、各单位的控制吸烟工作，审核有关行政管理部门控制吸烟工作年度报告，监督检查控制吸烟工作各项措施落实；
（三）定期召开会议，研究、解决控制吸烟工作中的重大问题；
（四）向社会公布本行政区域的控制吸烟情况。
健康促进委员会的日常办事机构设在同级卫生行政管理部门。
分项义务 · 「市和区、县人民政府设立的健康促进委员会，负责组织、协调、监督本行政区域内的控制吸烟工作，具体履行下列职责：」
-/
def check_50f9571e3ab5_4 := review .obligation 4
theorem rule_50f9571e3ab5_4 (xs : List Item) :
    check_50f9571e3ab5_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_50f9571e3ab5_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_50f9571e3ab5_4 (List.replicate 4 .yes) = .clear := by decide
example : check_50f9571e3ab5_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_50f9571e3ab5_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文
第十一条　禁止吸烟场所所在单位的法定代表人或者非法人单位的主要负责人是本单位控制吸烟工作的第一责任人，全面负责本单位控制吸烟工作。
禁止吸烟场所的所在单位应当履行下列职责：
（一）建立禁止吸烟管理制度，设置禁止吸烟检查员，并做好禁止吸烟宣传教育工作；
（二）在禁止吸烟区域设置醒目的禁止吸烟标志，公布监管电话号码；
（三）在禁止吸烟区域内不得设置烟缸等与吸烟有关的器具；
（四）对在禁止吸烟区域内吸烟者予以劝阻，对不听劝阻的，向有关行政管理部门报告。
分项义务 · 「禁止吸烟场所的所在单位应当履行下列职责：」
-/
def check_50f9571e3ab5_11 := review .obligation 4
theorem rule_50f9571e3ab5_11 (xs : List Item) :
    check_50f9571e3ab5_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_50f9571e3ab5_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_50f9571e3ab5_11 (List.replicate 4 .yes) = .clear := by decide
example : check_50f9571e3ab5_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_50f9571e3ab5_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文
第二十六条　市级政府投资年度计划草案应当包括下列内容：
（一）年度政府投资总额；
（二）项目名称、建设内容及规模、建设工期、项目总投资、年度投资额以及资金来源；
（三）待安排项目以及预留资金；
（四）拟安排的项目前期费用等相关经费；
（五）其他应当明确的事项。
分项义务 · 「市级政府投资年度计划草案应当包括下列内容：」
-/
def check_b1a2fea0e82d_26 := review .obligation 5
theorem rule_b1a2fea0e82d_26 (xs : List Item) :
    check_b1a2fea0e82d_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b1a2fea0e82d_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b1a2fea0e82d_26 (List.replicate 5 .yes) = .clear := by decide
example : check_b1a2fea0e82d_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_b1a2fea0e82d_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文
第四条　教育督导委员会履行下列职责：
（一）统筹规划、组织实施教育督导工作，制定教育督导工作制度和实施方案；
（二）对本级人民政府的有关部门和下级人民政府及其教育行政部门贯彻执行教育法律、法规、规章和国家教育方针、政策的情况进行督导；
（三）对实施素质教育，义务教育均衡发展，各级各类教育的规划布局和协调发展，以及社会普遍关注的教育问题的解决和重大教育政策项目进行督导；
（四）对校长队伍建设和教师管理制度等情况进行督导；
（五）对本行政区域内学校的办学方向、办学条件、学校管理、教学质量和办学效益进行督导；
（六）对各级各类教育的质量进行监测；
（七）对教育工作中的重大问题进行调查研究，并向本级人民政府报告情况，提出意见和建议；
（八）对督学进行培训、考核，组织开展经验交流和教育督导科学理论研究活动；
（九）法律、法规规定和本级人民政府确定的其他职责。
分项义务 · 「教育督导委员会履行下列职责：」
-/
def check_3335d2aa1361_4 := review .obligation 9
theorem rule_3335d2aa1361_4 (xs : List Item) :
    check_3335d2aa1361_4 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3335d2aa1361_4 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3335d2aa1361_4 (List.replicate 9 .yes) = .clear := by decide
example : check_3335d2aa1361_4 (List.replicate 9 .unknown) = .pending := by decide
example : check_3335d2aa1361_4 (List.replicate 8 .no) = .wrongCount := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文
第七条　处理涉及未成年人事项，应当符合下列要求：
（一）给予未成年人特殊、优先保护；
（二）尊重未成年人人格尊严；
（三）保护未成年人隐私权和个人信息；
（四）适应未成年人身心健康发展的规律和特点；
（五）听取未成年人的意见；
（六）保护与教育相结合。
分项义务 · 「处理涉及未成年人事项，应当符合下列要求：」
-/
def check_e3984df81cb9_7 := review .obligation 6
theorem rule_e3984df81cb9_7 (xs : List Item) :
    check_e3984df81cb9_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e3984df81cb9_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e3984df81cb9_7 (List.replicate 6 .yes) = .clear := by decide
example : check_e3984df81cb9_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_e3984df81cb9_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文
第十三条　未成年人的父母或者其他监护人不得实施下列行为：
（一）歧视、虐待、遗弃、非法送养未成年人或者对未成年人实施家庭暴力；
（二）教唆、诱骗、胁迫、纵容和包庇未成年人实施违法犯罪行为；
（三）放任、唆使未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害；
（四）放任、唆使未成年人吸烟（含电子烟，下同）、饮酒、赌博、文身、流浪乞讨或者欺凌他人；
（五）放任或者迫使应当接受义务教育的未成年人失学、辍学；
（六）放任未成年人沉迷网络，接触宣扬危害国家安全、淫秽、色情、暴力、邪教、迷信等内容的影视节目、音像制品、图书、报刊、电子出版物和网络信息等；
（七）放任未成年人进入营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所；
（八）允许或者迫使未成年人违反国家规定从事相关劳动，强迫未成年人从事影响其身心健康的劳作和活动；
（九）允许、迫使未成年人结婚、同居或者为未成年人订立婚约；
（十）违法处分、侵吞未成年人的财产或者利用未成年人牟取不正当利益；
（十一）其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
分项禁止 · 「未成年人的父母或者其他监护人不得实施下列行为：」
-/
def check_e3984df81cb9_13 := review .prohibition 11
theorem rule_e3984df81cb9_13 (xs : List Item) :
    check_e3984df81cb9_13 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_e3984df81cb9_13 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_e3984df81cb9_13 (List.replicate 11 .no) = .clear := by decide
example : check_e3984df81cb9_13 (List.replicate 11 .unknown) = .pending := by decide
example : check_e3984df81cb9_13 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第二条　本条例适用于本市行政区域内机动车和非道路移动机械排放大气污染物的防治。
地域和事项 · 「本条例适用于本市行政区域内机动车和非道路移动机械排放大气污染物的防治。」
-/
def domain_2f951d25b636_2 : Domain := ⟨"天津市", "", "机动车和非道路移动机械排放大气污染物的防治", false⟩
def check_2f951d25b636_2 := route domain_2f951d25b636_2
theorem rule_2f951d25b636_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f951d25b636_2 p c fact other = .included ↔ territory domain_2f951d25b636_2 p c ∧
    fact domain_2f951d25b636_2.subject = .yes ∧ (domain_2f951d25b636_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f951d25b636_2 p c fact other
example : check_2f951d25b636_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_2f951d25b636_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f951d25b636_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第三十一条　从事机动车发动机、机动车污染控制装置维修的单位应当遵守下列规定：
（一）严格按照机动车排放污染防治的要求和有关技术规范、标准进行维修，使维修后的机动车达到规定的排放标准，并提供相应的维修服务质量保证；
（二）与交通运输部门联网，实时传输维修车辆的机动车号牌、车辆识别代号、排放达标维修项目等信息，记录并备份维修情况；
（三）建立完整的维修档案，并实行档案电子化管理。
禁止机动车所有人以临时更换机动车污染控制装置等弄虚作假的方式通过机动车排放检验。禁止机动车维修单位提供该类维修服务。禁止破坏机动车车载排放诊断系统。
分项义务 · 「从事机动车发动机、机动车污染控制装置维修的单位应当遵守下列规定：」
-/
def check_2f951d25b636_31 := review .obligation 3
theorem rule_2f951d25b636_31 (xs : List Item) :
    check_2f951d25b636_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f951d25b636_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f951d25b636_31 (List.replicate 3 .yes) = .clear := by decide
example : check_2f951d25b636_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f951d25b636_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第八条　村民委员会换届选举时，区和乡、民族乡、镇应当成立村民委员会选举工作领导小组。
村民委员会选举工作领导小组履行下列职责：
（一）宣传和贯彻有关村民委员会选举工作的法律、法规和政策；
（二）制定村民委员会选举工作计划，并组织实施；
（三）领导村民选举委员会工作；
（四）培训选举工作人员；
（五）受理选举工作中的申诉、投诉；
（六）印制选票、选民证、委托书；
（七）总结、交流换届选举工作经验；
（八）整理、建立选举工作档案；
（九）承办选举工作中的其他事项。
分项义务 · 「村民委员会选举工作领导小组履行下列职责：」
-/
def check_86e101a0c174_8 := review .obligation 9
theorem rule_86e101a0c174_8 (xs : List Item) :
    check_86e101a0c174_8 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_86e101a0c174_8 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_86e101a0c174_8 (List.replicate 9 .yes) = .clear := by decide
example : check_86e101a0c174_8 (List.replicate 9 .unknown) = .pending := by decide
example : check_86e101a0c174_8 (List.replicate 8 .no) = .wrongCount := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第十二条　村民选举委员会履行下列职责：
（一）宣传贯彻有关村民委员会选举工作的法律、法规和政策；
（二）拟订选举工作方案，经村民会议或者村民代表会议讨论通过后公布实施；
（三）组织提名、推选和培训选举工作人员；
（四）组织选民登记，审查选民资格，公布选民名单；
（五）宣传候选人、竞选人应当具备的条件；
（六）组织提名候选人，公布正式候选人名单，介绍候选人情况，组织候选人演讲并回答村民提出的问题；
（七）接受竞选报名，公布竞选人名单，组织竞选演讲；
（八）组织投票选举；
（九）公布选举结果；
（十）建立选举工作档案；
（十一）承办选举工作中的其他事项。
村民选举委员会履行职责至新一届村民委员会召开第一次会议时止。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_86e101a0c174_12 := review .obligation 11
theorem rule_86e101a0c174_12 (xs : List Item) :
    check_86e101a0c174_12 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_86e101a0c174_12 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_86e101a0c174_12 (List.replicate 11 .yes) = .clear := by decide
example : check_86e101a0c174_12 (List.replicate 11 .unknown) = .pending := by decide
example : check_86e101a0c174_12 (List.replicate 10 .no) = .wrongCount := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第二十条　村民委员会成员候选人应当具备下列条件：
（一）遵守法律、法规和政策；
（二）勤奋敬业，工作认真，办事公道，廉洁奉公，热心为村民服务；
（三）团结广大村民，不搞宗族派性，维护文明村风，不搞迷信活动；
（四）身体健康，有一定的文化水平和组织、管理能力。
村民选举委员会根据前款条件，结合本村的实际情况以及村民委员会的工作需要，可以拟订村民委员会成员候选人的具体条件，提请村民会议或者村民代表会议讨论通过，并向全体村民公布。
分项义务 · 「村民委员会成员候选人应当具备下列条件：」
-/
def check_86e101a0c174_20 := review .obligation 4
theorem rule_86e101a0c174_20 (xs : List Item) :
    check_86e101a0c174_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_86e101a0c174_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_86e101a0c174_20 (List.replicate 4 .yes) = .clear := by decide
example : check_86e101a0c174_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_86e101a0c174_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文
第二条　在本市行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。」
-/
def domain_a01d2347a516_2 : Domain := ⟨"天津市", "", "从事档案收集、整理、保护、利用及其监督管理活动", false⟩
def check_a01d2347a516_2 := route domain_a01d2347a516_2
theorem rule_a01d2347a516_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a01d2347a516_2 p c fact other = .included ↔ territory domain_a01d2347a516_2 p c ∧
    fact domain_a01d2347a516_2.subject = .yes ∧ (domain_a01d2347a516_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a01d2347a516_2 p c fact other
example : check_a01d2347a516_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_a01d2347a516_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a01d2347a516_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文
第十条　市档案主管部门主管全市档案工作，负责本市档案事业的统筹规划和组织协调。区档案主管部门主管本行政区域档案工作。
市和区档案主管部门对本行政区域内机关、团体、企业事业单位和其他组织的档案工作实行监督和指导，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）制定本行政区域档案事业发展规划和档案工作制度规范，并组织实施；
（三）监督、指导本行政区域档案工作，对有关法律、法规、规章和国家有关方针政策的实施情况进行监督检查，依法查处档案违法行为；
（四）组织、指导本行政区域档案理论与科学技术研究、档案信息化建设、档案宣传教育、档案工作人员培训；
（五）法律、法规规定的其他职责。
分项义务 · 「市和区档案主管部门对本行政区域内机关、团体、企业事业单位和其他组织的档案工作实行监督和指导，依法履行下列职责：」
-/
def check_a01d2347a516_10 := review .obligation 5
theorem rule_a01d2347a516_10 (xs : List Item) :
    check_a01d2347a516_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a01d2347a516_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a01d2347a516_10 (List.replicate 5 .yes) = .clear := by decide
example : check_a01d2347a516_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_a01d2347a516_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文
第十三条　本条例所称档案馆包括国家档案馆、部门档案馆、企业事业单位档案馆。各级各类档案馆业务上受同级和上级档案主管部门的监督和指导。
国家档案馆包括综合档案馆和专门档案馆。国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：
（一）收集本馆分管范围内的档案；
（二）按照规定整理、保管档案；
（三）依法向社会开放档案，并采取各种形式研究、开发档案资源，为各方面利用档案资源提供服务；
（四）开展宣传教育，发挥爱国主义教育和历史文化教育功能。
按照国家有关规定设置的其他各类档案馆，参照前款规定依法履行相应职责。
鼓励和支持各级各类档案馆加强馆际之间档案业务交流合作、资源共享开发、人才培养等。
分项义务 · 「国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：」
-/
def check_a01d2347a516_13 := review .obligation 4
theorem rule_a01d2347a516_13 (xs : List Item) :
    check_a01d2347a516_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a01d2347a516_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a01d2347a516_13 (List.replicate 4 .yes) = .clear := by decide
example : check_a01d2347a516_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_a01d2347a516_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文
第二条　本条例适用于本市行政区域内促进民营经济发展工作。
地域和事项 · 「本条例适用于本市行政区域内促进民营经济发展工作。」
-/
def domain_faf73ea8e947_2 : Domain := ⟨"天津市", "", "促进民营经济发展工作", false⟩
def check_faf73ea8e947_2 := route domain_faf73ea8e947_2
theorem rule_faf73ea8e947_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_faf73ea8e947_2 p c fact other = .included ↔ territory domain_faf73ea8e947_2 p c ∧
    fact domain_faf73ea8e947_2.subject = .yes ∧ (domain_faf73ea8e947_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_faf73ea8e947_2 p c fact other
example : check_faf73ea8e947_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_faf73ea8e947_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_faf73ea8e947_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文
第五十五条　民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护。
任何单位和个人不得实施下列行为：
（一）干预依法应当由民营经济组织自主决策的事项；
（二）利用行政或者刑事手段违法干预经济纠纷；
（三）强制或者变相强制民营经济组织赞助捐赠或者向民营经济组织摊派财物；
（四）没有法律、法规依据，强制或者变相强制民营经济组织参加评比、达标、表彰、培训、考核、考试以及类似活动，或者借前述活动向民营经济组织收费或者变相收费；
（五）强制或者变相强制民营经济组织参加行业协会商会等社会组织、接受指定服务、订购报刊、接受有偿新闻、购买指定产品或者购买法律、行政法规规定强制保险以外的保险；
（六）其他侵犯民营经济组织及其经营者合法权益的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_faf73ea8e947_55 := review .prohibition 6
theorem rule_faf73ea8e947_55 (xs : List Item) :
    check_faf73ea8e947_55 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_faf73ea8e947_55 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_faf73ea8e947_55 (List.replicate 6 .no) = .clear := by decide
example : check_faf73ea8e947_55 (List.replicate 6 .unknown) = .pending := by decide
example : check_faf73ea8e947_55 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文
第五十六条　民营经济组织的名称权、名誉权、荣誉权和民营经济组织经营者的名誉权、荣誉权、隐私权、个人信息等人格权益受法律保护。
任何单位和个人不得实施下列行为：
（一）利用互联网等传播渠道对民营经济组织及其经营者进行侮辱、诽谤等；
（二）编造、传播或者指使他人编造、传播民营经济组织及其经营者的虚假信息或者误导性信息；
（三）恶意发布民营经济组织及其经营者的负面报道、评论，并以删帖、消除影响为名索要财物、要求投放广告和开展商业合作等；
（四）法律、法规规定的其他侵害民营经济组织及其经营者人格权益的行为。
人格权益受到恶意侵害的民营经济组织及其经营者有权依法向人民法院申请采取责令行为人停止有关行为的措施。民营经济组织及其经营者的人格权益受到恶意侵害致使民营经济组织生产经营、投资融资等活动遭受实际损失的，侵权人依法承担赔偿责任。
网络服务提供者应当依据有关法律法规规定，加强网络信息内容管理，建立健全投诉、举报机制，及时处置恶意侵害当事人合法权益的违法信息，并向有关主管部门报告。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_faf73ea8e947_56 := review .prohibition 4
theorem rule_faf73ea8e947_56 (xs : List Item) :
    check_faf73ea8e947_56 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_faf73ea8e947_56 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_faf73ea8e947_56 (List.replicate 4 .no) = .clear := by decide
example : check_faf73ea8e947_56 (List.replicate 4 .unknown) = .pending := by decide
example : check_faf73ea8e947_56 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文
第二条　在本市行政区域内从事气候资源保护和开发利用活动，适用本条例。
本条例所称气候资源，是指能为人类活动提供可利用的气候要素中的物质、能量的总称，包括太阳能、风能、云水、降水、热量、大气成分等资源。
地域和事项 · 「在本市行政区域内从事气候资源保护和开发利用活动，适用本条例。」
-/
def domain_b1d0296d60e2_2 : Domain := ⟨"天津市", "", "从事气候资源保护和开发利用活动", false⟩
def check_b1d0296d60e2_2 := route domain_b1d0296d60e2_2
theorem rule_b1d0296d60e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1d0296d60e2_2 p c fact other = .included ↔ territory domain_b1d0296d60e2_2 p c ∧
    fact domain_b1d0296d60e2_2.subject = .yes ∧ (domain_b1d0296d60e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1d0296d60e2_2 p c fact other
example : check_b1d0296d60e2_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_b1d0296d60e2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1d0296d60e2_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文
第二条　本条例适用于本市行政区域内的气象灾害防御活动。
本条例所称气象灾害，是指由于台风、暴雨(雪)、寒潮、大风（沙尘暴）、低温、高温、干旱、雷电、冰雹、霜冻、大雾、霾等所造成的灾害。
水旱灾害、地质灾害、海洋灾害、森林火灾等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内的气象灾害防御活动。」
-/
def domain_33053375771f_2 : Domain := ⟨"天津市", "", "的气象灾害防御活动", false⟩
def check_33053375771f_2 := route domain_33053375771f_2
theorem rule_33053375771f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_33053375771f_2 p c fact other = .included ↔ territory domain_33053375771f_2 p c ∧
    fact domain_33053375771f_2.subject = .yes ∧ (domain_33053375771f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_33053375771f_2 p c fact other
example : check_33053375771f_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_33053375771f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_33053375771f_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第三十七条　饮用水水源一级保护区内禁止下列行为：
（一）新建、改建、扩建与供水和保护水源无关的建设项目；
（二）设置排污口，或者排放污水、工业废水；
（三）堆放、存贮工业废渣、固体废弃物和其他污染物；
（四）饲养畜禽、水产养殖和擅自放生水生生物；
（五）使用炸鱼、毒鱼、电鱼的方法以及使用机动船只进行水产捕捞；
（六）组织或者进行游泳、垂钓、水上体育或者其他可能污染饮用水水源的活动；
（七）开办旅游观光、游船游览等活动；
（八）乱砍滥伐树木，破坏植被，采砂、取土等。
已建成的与供水和保护水源无关的建设项目、公园、旅游景区，由区人民政府责令拆除或者关闭。
分项禁止 · 「饮用水水源一级保护区内禁止下列行为：」
-/
def check_6796228f520e_37 := review .prohibition 8
theorem rule_6796228f520e_37 (xs : List Item) :
    check_6796228f520e_37 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_6796228f520e_37 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_6796228f520e_37 (List.replicate 8 .no) = .clear := by decide
example : check_6796228f520e_37 (List.replicate 8 .unknown) = .pending := by decide
example : check_6796228f520e_37 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第三十八条　饮用水水源二级保护区内禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目，新建存贮液体化学原料、油类或者其他含有毒污染物物质的工程设施；
（二）设置排污口，或者向城镇污水管网以外排放污水、工业废水；
（三）堆放、存贮工业废渣、固体废弃物和其他污染物；
（四）乱砍滥伐树木，破坏植被，擅自采砂、取土等。
已建成的排放污染物的建设项目和存贮液体化学原料、油类或者其他含有毒污染物物质的工程设施，由区人民政府责令拆除或者关闭。
分项禁止 · 「饮用水水源二级保护区内禁止下列行为：」
-/
def check_6796228f520e_38 := review .prohibition 4
theorem rule_6796228f520e_38 (xs : List Item) :
    check_6796228f520e_38 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_6796228f520e_38 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_6796228f520e_38 (List.replicate 4 .no) = .clear := by decide
example : check_6796228f520e_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_6796228f520e_38 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第五条　市公安机关是本市沿海边防治安管理的主管部门。
公安边防部门具体负责本市沿海边防治安管理工作，履行下列职责：
(一)对出海船舶和出海作业人员发放、查验边防证件；
(二)对河口、码头、停泊点等重点区域实施治安防控；
(三)在沿海地区进行边防治安巡查；
(四)预防、制止和查处管辖海域和沿海地区的违法犯罪活动；
(五)法律、法规、规章规定的其他职责。
交通运输、海洋、海事、海关、渔业、市场监管、旅游等部门，在各自职责范围内配合做好沿海边防治安管理工作。
分项义务 · 「公安边防部门具体负责本市沿海边防治安管理工作，履行下列职责：」
-/
def check_93b9635b56c0_5 := review .obligation 5
theorem rule_93b9635b56c0_5 (xs : List Item) :
    check_93b9635b56c0_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_93b9635b56c0_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_93b9635b56c0_5 (List.replicate 5 .yes) = .clear := by decide
example : check_93b9635b56c0_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_93b9635b56c0_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文
第二条　本规定适用于本市行政区域内的法律援助工作。
本规定所称法律援助，是依法为经济困难公民和符合法定条件的其他当事人无偿提供法律咨询、代理、刑事辩护等法律服务的制度，是公共法律服务体系的组成部分。
地域和事项 · 「本规定适用于本市行政区域内的法律援助工作。」
-/
def domain_8a4910fa2c92_2 : Domain := ⟨"天津市", "", "的法律援助工作", false⟩
def check_8a4910fa2c92_2 := route domain_8a4910fa2c92_2
theorem rule_8a4910fa2c92_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8a4910fa2c92_2 p c fact other = .included ↔ territory domain_8a4910fa2c92_2 p c ∧
    fact domain_8a4910fa2c92_2.subject = .yes ∧ (domain_8a4910fa2c92_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8a4910fa2c92_2 p c fact other
example : check_8a4910fa2c92_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_8a4910fa2c92_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8a4910fa2c92_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文
第二条　本条例适用于本市行政区域内法治宣传教育活动。
地域和事项 · 「本条例适用于本市行政区域内法治宣传教育活动。」
-/
def domain_aac27703cae1_2 : Domain := ⟨"天津市", "", "法治宣传教育活动", false⟩
def check_aac27703cae1_2 := route domain_aac27703cae1_2
theorem rule_aac27703cae1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aac27703cae1_2 p c fact other = .included ↔ territory domain_aac27703cae1_2 p c ∧
    fact domain_aac27703cae1_2.subject = .yes ∧ (domain_aac27703cae1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aac27703cae1_2 p c fact other
example : check_aac27703cae1_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_aac27703cae1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aac27703cae1_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文
第十三条　机关、团体、企业、事业等单位确定的消防安全责任人应当履行下列职责：
（一）执行消防法律、法规、规章以及政策文件规定，保障单位消防安全符合规定，掌握本单位的消防安全情况；
（二）将消防工作与本单位的生产、科研、经营、管理等活动统筹安排，批准实施年度消防工作计划；
（三）为本单位的消防安全提供必要的经费和组织保障；
（四）确定逐级消防安全责任，批准实施消防安全制度和保障消防安全的操作规程；
（五）组织制定本单位灭火和应急疏散预案，并实施演练；
（六）组织防火检查，督促落实火灾隐患整改，及时处理涉及消防安全的重大问题。
分项义务 · 「机关、团体、企业、事业等单位确定的消防安全责任人应当履行下列职责：」
-/
def check_cc42897975d9_13 := review .obligation 6
theorem rule_cc42897975d9_13 (xs : List Item) :
    check_cc42897975d9_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cc42897975d9_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cc42897975d9_13 (List.replicate 6 .yes) = .clear := by decide
example : check_cc42897975d9_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_cc42897975d9_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文
第十五条　容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等火灾高危单位，除履行本条例第十二条、第十四条规定的职责外，还应当履行下列职责：
（一）按照国家标准配备应急逃生设施设备和疏散引导器材；
（二）定期召开消防安全工作例会，研究本单位消防工作，处理涉及消防经费投入、消防设施设备购置、火灾隐患整改等重大问题；
（三）参加火灾公众责任保险；
（四）建立消防安全评估制度，定期开展评估，评估结果向社会公开；
（五）根据本单位火灾危险特性，为专职消防队或者微型消防站配备相应的消防装备器材，储备足够的灭火救援药剂和物资，定期组织消防业务学习和灭火技能训练；
（六）鼓励本单位消防安全管理人取得注册消防工程师执业资格。
消防安全责任人和特有工种人员应当经过消防安全培训，自动消防设施操作人员应当取得相应资格证书。
火灾高危单位由市消防救援机构依法确定并向社会公布。
分项义务 · 「容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等火灾高危单位，除履行本条例第十二条、第十四条规定的职责外，还应当履行下列职责：」
-/
def check_cc42897975d9_15 := review .obligation 6
theorem rule_cc42897975d9_15 (xs : List Item) :
    check_cc42897975d9_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cc42897975d9_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cc42897975d9_15 (List.replicate 6 .yes) = .clear := by decide
example : check_cc42897975d9_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_cc42897975d9_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第三十一条　本市加强对燃气经营企业销售瓶装燃气的管理，推动瓶装燃气市场规范化、专业化发展。
燃气经营企业销售瓶装燃气，应当遵守下列规定：
（一）向燃气用户提供的气瓶、气质和气量应当符合国家和本市相关规定，不得使用非法制造、报废、改装的气瓶或者未经检验、检验不合格、无气瓶信息标识的气瓶充装燃气；
（二）按照国家和本市有关标准和规范充装、储存气瓶，不得擅自充装非自有产权的气瓶；
（三）对气瓶进行建档登记，并按照要求在气瓶上设置条码、二维码或者射频标签等信息标识，对气瓶进行动态溯源，实现气瓶充装、检验、储存、销售、配送、接装、安全检查等全过程跟踪管理；
（四）在气瓶上设置符合规定的企业专有标记，标明充装单位和服务电话；
（五）按照规定对气瓶进行维护、保养，定期将气瓶送检验机构进行检验；
（六）实行实名制销售，如实记录燃气用户基本信息、持有气瓶数量等，并对燃气用户用气场所和气瓶、调压器、连接管、紧固件及燃气燃烧器具等进行安全检查；
（七）不得销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（八）瓶装燃气的运输应当符合国家和本市有关危险货物运输的规定；
（九）实行瓶装燃气统一配送模式，设立瓶装燃气供应站销售的，应当提供点对点配送服务。
分项义务 · 「燃气经营企业销售瓶装燃气，应当遵守下列规定：」
-/
def check_df29656f29ec_31 := review .obligation 9
theorem rule_df29656f29ec_31 (xs : List Item) :
    check_df29656f29ec_31 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_df29656f29ec_31 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_df29656f29ec_31 (List.replicate 9 .yes) = .clear := by decide
example : check_df29656f29ec_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_df29656f29ec_31 (List.replicate 8 .no) = .wrongCount := by decide

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文
第五条　市和区爱国卫生运动委员会（以下简称爱卫会）由同级人民政府主要负责人和相关部门、社会团体、有关单位的负责人组成，在同级人民政府领导下，履行下列职责：
（一）领导、协调本行政区内的爱国卫生工作；
（二）组织实施爱国卫生相关法律、法规和规章；
（三）制定爱国卫生工作的规划、规范和标准；
（四）组织开展爱国卫生宣传和全民健康教育、健康促进活动；
（五）组织动员全社会的爱国卫生活动；
（六）组织与境内外有关方面的交流与合作；
（七）决定有关爱国卫生方面的重大事项。
市和区爱卫会办公室是本级爱卫会的常设办事机构，负责本条例的组织实施和执法监督工作。
分项义务 · 「市和区爱国卫生运动委员会（以下简称爱卫会）由同级人民政府主要负责人和相关部门、社会团体、有关单位的负责人组成，在同级人民政府领导下，履行下列职责：」
-/
def check_cdf1fbc5e57d_5 := review .obligation 7
theorem rule_cdf1fbc5e57d_5 (xs : List Item) :
    check_cdf1fbc5e57d_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cdf1fbc5e57d_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cdf1fbc5e57d_5 (List.replicate 7 .yes) = .clear := by decide
example : check_cdf1fbc5e57d_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_cdf1fbc5e57d_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文
第九条　乡、镇人民政府和街道办事处负责本辖区的爱国卫生工作，并履行下列职责：
（一）按照爱国卫生工作的计划和标准，制定本辖区爱国卫生工作的实施方案，组织开展爱国卫生工作；
（二）宣传有关爱国卫生工作的规定和标准，开展健康教育和健康促进活动，普及科学卫生知识；
（三）建设卫生基础设施，综合治理卫生环境，改进卫生条件；
（四）组织辖区内的单位和居民、村民防治病媒生物，消除病媒生物的孳生和栖息环境；
（五）组织指导居民委员会、村民委员会和驻乡镇、街道的单位制定爱国卫生制度和措施，开展爱国卫生活动；
（六）组织病媒生物防治机构开展社区病媒生物防治工作。
分项义务 · 「乡、镇人民政府和街道办事处负责本辖区的爱国卫生工作，并履行下列职责：」
-/
def check_cdf1fbc5e57d_9 := review .obligation 6
theorem rule_cdf1fbc5e57d_9 (xs : List Item) :
    check_cdf1fbc5e57d_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cdf1fbc5e57d_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cdf1fbc5e57d_9 (List.replicate 6 .yes) = .clear := by decide
example : check_cdf1fbc5e57d_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_cdf1fbc5e57d_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文
第三十七条　各级爱卫会办公室聘任的爱国卫生协管员，协助履行下列职责：
（一）宣传有关爱国卫生的法律、法规、规章和政策；
（二）对违反有关爱国卫生的法律、法规、规章的行为进行劝导、制止或者举报；
（三）协助爱卫会办公室工作人员进行爱国卫生监督检查。
爱国卫生协管员在履行职责时，应当佩带标志。
分项义务 · 「各级爱卫会办公室聘任的爱国卫生协管员，协助履行下列职责：」
-/
def check_cdf1fbc5e57d_37 := review .obligation 3
theorem rule_cdf1fbc5e57d_37 (xs : List Item) :
    check_cdf1fbc5e57d_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cdf1fbc5e57d_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cdf1fbc5e57d_37 (List.replicate 3 .yes) = .clear := by decide
example : check_cdf1fbc5e57d_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_cdf1fbc5e57d_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第二条　本条例适用于本市行政区域内的物业管理活动。
地域和事项 · 「本条例适用于本市行政区域内的物业管理活动。」
-/
def domain_d020bc3e5b24_2 : Domain := ⟨"天津市", "", "的物业管理活动", false⟩
def check_d020bc3e5b24_2 := route domain_d020bc3e5b24_2
theorem rule_d020bc3e5b24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d020bc3e5b24_2 p c fact other = .included ↔ territory domain_d020bc3e5b24_2 p c ∧
    fact domain_d020bc3e5b24_2.subject = .yes ∧ (domain_d020bc3e5b24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d020bc3e5b24_2 p c fact other
example : check_d020bc3e5b24_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_d020bc3e5b24_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d020bc3e5b24_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第十二条　业主应当履行下列义务：
（一）遵守业主大会议事规则和管理规约；
（二）执行业主大会通过的决定和业主大会授权业主委员会作出的决定；
（三）配合物业服务企业按照物业服务合同和管理规约实施的物业管理活动；
（四）按照物业服务合同的约定，按时交纳物业管理服务费；
（五）维护物业管理区域内公共秩序和环境卫生；
（六）按照规定交存或者续交专项维修资金；
（七）法律、法规规定的其他义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_d020bc3e5b24_12 := review .obligation 7
theorem rule_d020bc3e5b24_12 (xs : List Item) :
    check_d020bc3e5b24_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d020bc3e5b24_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d020bc3e5b24_12 (List.replicate 7 .yes) = .clear := by decide
example : check_d020bc3e5b24_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_d020bc3e5b24_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第十八条　筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点、形式和内容；
（二）确认业主身份和业主人数；
（三）确定业主委员会成员候选人产生方案和名单，并公示征询意见；
（四）拟定业主大会议事规则草案，提出临时管理规约的修订意见；
（五）确定业主代表产生的条件、方式和人数，组织推选业主代表；
（六）做好召开首次业主大会会议的其他准备工作。
前款规定的各项内容，应当在首次业主大会会议召开十五日前，以书面形式在物业管理区域内公告。
筹备组履行职责的期限，应当到首次业主大会会议选举产生业主委员会之日终止。
分项义务 · 「筹备组履行下列职责：」
-/
def check_d020bc3e5b24_18 := review .obligation 6
theorem rule_d020bc3e5b24_18 (xs : List Item) :
    check_d020bc3e5b24_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d020bc3e5b24_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d020bc3e5b24_18 (List.replicate 6 .yes) = .clear := by decide
example : check_d020bc3e5b24_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_d020bc3e5b24_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第二十五条　业主委员会成员在业主中选举产生。业主委员会的成员人数应为单数，由五至十五人组成。业主委员会主任、副主任在业主委员会成员中推举产生。
业主委员会成员应当符合下列条件：
（一）遵守国家有关法律、法规；
（二）具有完全民事行为能力；
（三）遵守业主大会议事规则和管理规约；
（四）热心公益事业，责任心强，公正廉洁，具有社会公信力；
（五）具有一定的组织能力和协调沟通能力；
（六）身体健康，能保证必要的工作时间。
业主委员会不得从事经营活动。
分项义务 · 「业主委员会成员应当符合下列条件：」
-/
def check_d020bc3e5b24_25 := review .obligation 6
theorem rule_d020bc3e5b24_25 (xs : List Item) :
    check_d020bc3e5b24_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d020bc3e5b24_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d020bc3e5b24_25 (List.replicate 6 .yes) = .clear := by decide
example : check_d020bc3e5b24_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_d020bc3e5b24_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第二十九条　业主委员会成员有下列情形之一的，其业主委员会成员职务自行终止：
（一）不再是本物业管理区域业主或者连续一年以上不在本物业管理区域居住的；
（二）以书面形式提出辞职的；
（三）因身体健康原因丧失工作能力的；
（四）在为本物业管理区域提供服务的物业服务企业中任职的。
业主委员会成员有上述情形之一的，业主委员会应当在物业管理区域内公告。
列举情形之一 · 「业主委员会成员有下列情形之一的，其业主委员会成员职务自行终止：」
-/
def check_d020bc3e5b24_29 := review .alternative 4
theorem rule_d020bc3e5b24_29 (xs : List Item) :
    check_d020bc3e5b24_29 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_d020bc3e5b24_29 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_d020bc3e5b24_29 (List.replicate 4 .no) = .clear := by decide
example : check_d020bc3e5b24_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_d020bc3e5b24_29 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第二条　本条例适用于本市行政区域内特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理。
本条例所称特种设备，是指对人身和财产安全有较大危险性的锅炉、压力容器（含气瓶）、压力管道、电梯、起重机械、客运索道、大型游乐设施和场（厂）内专用机动车辆等。
特种设备的具体范围依照国务院批准的特种设备目录确定。
地域和事项 · 「本条例适用于本市行政区域内特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理。」
-/
def domain_d171608ee244_2 : Domain := ⟨"天津市", "", "特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理", false⟩
def check_d171608ee244_2 := route domain_d171608ee244_2
theorem rule_d171608ee244_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d171608ee244_2 p c fact other = .included ↔ territory domain_d171608ee244_2 p c ∧
    fact domain_d171608ee244_2.subject = .yes ∧ (domain_d171608ee244_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d171608ee244_2 p c fact other
example : check_d171608ee244_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_d171608ee244_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d171608ee244_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第十五条　依法取得许可的特种设备生产单位应当遵守下列规定：
（一）保持取得生产许可所应具备的条件并符合安全技术规范及相关标准的要求，对其生产的特种设备的安全性能负责；
（二）法定代表人或者主要负责人变更的，应当自变更之日起三十日内报原发证部门备案；单位名称或者单位地址变更的，应当自变更之日起三十日内提出申请，由原发证部门办理变更手续；
（三）不得超出许可的范围和期限从事生产活动；
（四）不得伪造、变造、倒卖、出租、出借生产许可证。
分项义务 · 「依法取得许可的特种设备生产单位应当遵守下列规定：」
-/
def check_d171608ee244_15 := review .obligation 4
theorem rule_d171608ee244_15 (xs : List Item) :
    check_d171608ee244_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d171608ee244_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d171608ee244_15 (List.replicate 4 .yes) = .clear := by decide
example : check_d171608ee244_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_d171608ee244_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第二十四条　特种设备使用单位应当遵守下列规定：
（一）不得使用未经许可生产的特种设备；
（二）不得使用未经检验或者检验不合格的特种设备；
（三）不得超过允许工作参数、范围使用特种设备；
（四）不得使用国家或者本市明令淘汰、已经报废的特种设备。
分项义务 · 「特种设备使用单位应当遵守下列规定：」
-/
def check_d171608ee244_24 := review .obligation 4
theorem rule_d171608ee244_24 (xs : List Item) :
    check_d171608ee244_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d171608ee244_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d171608ee244_24 (List.replicate 4 .yes) = .clear := by decide
example : check_d171608ee244_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_d171608ee244_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第三十六条　电梯投入使用后，电梯制造单位应当履行下列义务：
（一）对其制造的电梯的安全运行情况进行跟踪调查和了解，并作出记录；
（二）对电梯的维护保养单位或者使用单位在维护保养和安全运行方面存在的问题，提出改进建议，并提供技术升级、技术培训、技术资料和必需的电梯部件；
（三）发现电梯存在严重事故隐患时，及时告知电梯使用单位和电梯所在地的区特种设备安全监督管理部门。
分项义务 · 「电梯投入使用后，电梯制造单位应当履行下列义务：」
-/
def check_d171608ee244_36 := review .obligation 3
theorem rule_d171608ee244_36 (xs : List Item) :
    check_d171608ee244_36 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d171608ee244_36 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d171608ee244_36 (List.replicate 3 .yes) = .clear := by decide
example : check_d171608ee244_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_d171608ee244_36 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文
第二十七条　医疗机构临床用血应当遵守下列规范：
（一）使用市卫生行政部门指定的血站提供的血液，不得从外地调剂血液；
（二）储存运输血液必须符合国家规定的卫生标准和要求；
（三）依照卫生行政部门规定的项目，对临床用血进行核查；未经核查或者经核查不符合国家规定标准的，不得用于临床；
（四）执行卫生行政部门规定的输血技术规范和制度，坚持科学、合理用血，不得浪费和滥用血液；
（五）不得擅自从事采供血业务或者自采医疗用血；
（六）不得出售血液或者将单采原料血浆用于临床；
（七）按照国家和本市规定收取用血费用，不得任意加价。
医疗机构应当制定临床用血的规范和标准，实行责任制管理。
分项义务 · 「医疗机构临床用血应当遵守下列规范：」
-/
def check_56e5d664e1ad_27 := review .obligation 7
theorem rule_56e5d664e1ad_27 (xs : List Item) :
    check_56e5d664e1ad_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_56e5d664e1ad_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_56e5d664e1ad_27 (List.replicate 7 .yes) = .clear := by decide
example : check_56e5d664e1ad_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_56e5d664e1ad_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文
第二条　本市行政区域内开展生态文明教育促进活动，适用本条例。
本条例所称生态文明教育，是指通过多种形式宣传生态文明相关法律法规和政策，普及生态文明基本知识，培养生态环境保护技能，提升公民生态文明素质，促进全社会牢固树立生态文明价值观念和行为准则的教育活动。
地域和事项 · 「本市行政区域内开展生态文明教育促进活动，适用本条例。」
-/
def domain_23eba352c589_2 : Domain := ⟨"天津市", "", "开展生态文明教育促进活动", false⟩
def check_23eba352c589_2 := route domain_23eba352c589_2
theorem rule_23eba352c589_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23eba352c589_2 p c fact other = .included ↔ territory domain_23eba352c589_2 p c ∧
    fact domain_23eba352c589_2.subject = .yes ∧ (domain_23eba352c589_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23eba352c589_2 p c fact other
example : check_23eba352c589_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_23eba352c589_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23eba352c589_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第八十二条　企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正拒不改正的，依法作出处罚决定的行政主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）未依法取得排污许可证排放污染物的；
（二）超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的；
（三）通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行污染防治设施等逃避监管的方式违法排放污染物的；
（四）法律、法规规定的其他实施按日连续处罚的行为。
存在按日连续处罚情形的，作出行政处罚决定的行政主管部门应当约谈排污单位的主要负责人，并将约谈情况向社会公开。
列举情形之一 · 「企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正拒不改正的，依法作出处罚决定的行政主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_bff3b40f8659_82 := review .alternative 4
theorem rule_bff3b40f8659_82 (xs : List Item) :
    check_bff3b40f8659_82 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bff3b40f8659_82 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bff3b40f8659_82 (List.replicate 4 .no) = .clear := by decide
example : check_bff3b40f8659_82 (List.replicate 4 .unknown) = .pending := by decide
example : check_bff3b40f8659_82 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第八十三条　企业事业单位和其他生产经营者有下列行为之一，尚不构成犯罪的，除按照有关法律、法规规定予以处罚外，由生态环境主管部门或者其他有关部门将案件移送公安机关，并由公安机关对其直接负责的主管人员和其他直接责任人员依照环境保护法的规定予以拘留：
（一）建设项目未依法进行环境影响评价，被责令停止建设，拒不执行的；
（二）未依法取得排污许可证排放污染物，被责令停止排污，拒不执行的；
（三）通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行污染防治设施等逃避监管的方式违法排放污染物的；
（四）生产、使用国家明令禁止生产、使用的农药，被责令改正，拒不改正的。
列举情形之一 · 「企业事业单位和其他生产经营者有下列行为之一，尚不构成犯罪的，除按照有关法律、法规规定予以处罚外，由生态环境主管部门或者其他有关部门将案件移送公安机关，并由公安机关对其直接负责的主管人员和其他直接责任人员依照环境保护法的规定予以拘留：」
-/
def check_bff3b40f8659_83 := review .alternative 4
theorem rule_bff3b40f8659_83 (xs : List Item) :
    check_bff3b40f8659_83 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bff3b40f8659_83 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bff3b40f8659_83 (List.replicate 4 .no) = .clear := by decide
example : check_bff3b40f8659_83 (List.replicate 4 .unknown) = .pending := by decide
example : check_bff3b40f8659_83 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第二条　本条例适用于本市行政区域内生活垃圾的源头减量、投放、收集、运输、处理、资源化利用以及监督管理等活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾的源头减量、投放、收集、运输、处理、资源化利用以及监督管理等活动。」
-/
def domain_97e8557f0368_2 : Domain := ⟨"天津市", "", "生活垃圾的源头减量、投放、收集、运输、处理、资源化利用以及监督管理等活动", false⟩
def check_97e8557f0368_2 := route domain_97e8557f0368_2
theorem rule_97e8557f0368_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97e8557f0368_2 p c fact other = .included ↔ territory domain_97e8557f0368_2 p c ∧
    fact domain_97e8557f0368_2.subject = .yes ∧ (domain_97e8557f0368_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97e8557f0368_2 p c fact other
example : check_97e8557f0368_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_97e8557f0368_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97e8557f0368_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第三十条　从事生活垃圾收集、运输的单位应当遵守下列规定：
（一）按时分类收集生活垃圾并分类运输至规定的转运站或者处理场所，不得将已分类投放的生活垃圾混合收集、混合运输，不得将危险废物、工业固体废物、建筑垃圾、绿化垃圾等混入生活垃圾；
（二）配备符合标准的收集工具、运输车辆，运输车辆应当安装行驶和装卸记录仪，标示明显的生活垃圾分类标志，保持车容整洁、车体完整、密闭无渗漏；
（三）作业人员将生活垃圾倒运至运输车辆后，应当将生活垃圾收集容器复位，清扫作业场地，保持生活垃圾收集设施和周边环境的干净整洁，并按照规定的时间、运行线路和收集点位收集、运输生活垃圾；
（四）不得在收集、运输过程中随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；
（五）建立生活垃圾管理台账，记录生活垃圾来源、种类、数量、去向等情况，并定期向区城市管理部门报告；
（六）国家和本市的其他规定。
生活垃圾不符合分类标准的，收集、运输单位可以要求生活垃圾分类投放管理责任人改正；拒不改正的，收集、运输单位应当向区城市管理部门报告。
分项义务 · 「从事生活垃圾收集、运输的单位应当遵守下列规定：」
-/
def check_97e8557f0368_30 := review .obligation 6
theorem rule_97e8557f0368_30 (xs : List Item) :
    check_97e8557f0368_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_97e8557f0368_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_97e8557f0368_30 (List.replicate 6 .yes) = .clear := by decide
example : check_97e8557f0368_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_97e8557f0368_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第三十四条　生活垃圾处理单位应当遵守下列规定：
（一）保持生活垃圾处理设施、设备正常运行；
（二）按照有关规定接收生活垃圾；
（三）按照有关规定和技术标准分类处理生活垃圾，不得将已分类的生活垃圾混合处理；
（四）生活垃圾处理过程中排放污水、废气、废渣等污染物的，应当符合国家和本市有关标准；
（五）通过生活垃圾管理信息系统实时向城市管理部门报送接收、处理生活垃圾的来源、数量、类别等；
（六）制定应急预案，应对设施故障、事故等突发事件；
（七）保持生活垃圾处理场所环境整洁；
（八）国家和本市的其他规定。
生活垃圾处理单位发现收集、运输单位运送的生活垃圾不符合分类要求的，有权要求改正；拒不改正的，应当向区城市管理部门报告，由区城市管理部门及时处理。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_97e8557f0368_34 := review .obligation 8
theorem rule_97e8557f0368_34 (xs : List Item) :
    check_97e8557f0368_34 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_97e8557f0368_34 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_97e8557f0368_34 (List.replicate 8 .yes) = .clear := by decide
example : check_97e8557f0368_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_97e8557f0368_34 (List.replicate 7 .no) = .wrongCount := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文
第二条　本条例适用于本市行政区域内已建和在建电力设施的保护。
本条例所称电力设施，是指对社会提供服务的发电设施、变电设施、电力线路设施及其有关辅助设施，包括风力、太阳能等新能源发电设施及其辅助设施，充电站、换电站、充电桩及其辅助设施。
地域和事项 · 「本条例适用于本市行政区域内已建和在建电力设施的保护。」
-/
def domain_42d4e63e4bc2_2 : Domain := ⟨"天津市", "", "已建和在建电力设施的保护", false⟩
def check_42d4e63e4bc2_2 := route domain_42d4e63e4bc2_2
theorem rule_42d4e63e4bc2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_42d4e63e4bc2_2 p c fact other = .included ↔ territory domain_42d4e63e4bc2_2 p c ∧
    fact domain_42d4e63e4bc2_2.subject = .yes ∧ (domain_42d4e63e4bc2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_42d4e63e4bc2_2 p c fact other
example : check_42d4e63e4bc2_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_42d4e63e4bc2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_42d4e63e4bc2_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文
第十三条　任何单位和个人不得从事下列危害发电设施、变电设施的行为：
(一)擅自进入发电厂、风力及太阳能等新能源发电场所、变电站内扰乱生产和工作秩序；
(二)擅自移动或者损害计量装置、充电站、换电站、充电桩及其附属设施；
(三)擅自在变电站围墙向外延伸三米的区域内，搭建建筑物、开挖坑渠和堆放易燃易爆物品；
(四)危及发电专用的输水、输油、供热、排灰等管道(沟)的安全运行；
(五)影响发电、变电专用的铁路、公路、桥梁、码头的使用；
(六)法律法规规定的其他危害发电、变电设施的行为。
分项禁止 · 「任何单位和个人不得从事下列危害发电设施、变电设施的行为：」
-/
def check_42d4e63e4bc2_13 := review .prohibition 6
theorem rule_42d4e63e4bc2_13 (xs : List Item) :
    check_42d4e63e4bc2_13 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_42d4e63e4bc2_13 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_42d4e63e4bc2_13 (List.replicate 6 .no) = .clear := by decide
example : check_42d4e63e4bc2_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_42d4e63e4bc2_13 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文
第十八条　进行可能危及架空电力线路杆塔、拉线基础安全的取土、堆物、打桩、钻探、开挖等作业时，应当遵守下列规定：
(一)预留通往杆塔、拉线基础的道路，用于巡视和检修人员、车辆的通行；
(二)不得影响杆塔、拉线基础的稳定，可能导致基础不稳定的，有关单位和个人应当修筑符合技术标准或者安全要求的加固护坡；
(三)不得损坏电力设施接地装置或者改变其埋设深度。
分项义务 · 「进行可能危及架空电力线路杆塔、拉线基础安全的取土、堆物、打桩、钻探、开挖等作业时，应当遵守下列规定：」
-/
def check_42d4e63e4bc2_18 := review .obligation 3
theorem rule_42d4e63e4bc2_18 (xs : List Item) :
    check_42d4e63e4bc2_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_42d4e63e4bc2_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_42d4e63e4bc2_18 (List.replicate 3 .yes) = .clear := by decide
example : check_42d4e63e4bc2_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_42d4e63e4bc2_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文
第十九条　任何单位和个人不得从事下列行为：
(一)侵占电力设施建设项目依法征收的土地；
(二)涂改、移动、损坏、拔除电力设施建设的测量标桩和标记；
(三)破坏、封堵电力设施建设施工道路，截断施工水源或者电源；
(四)其他阻挠或者危害电力设施建设的行为。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_42d4e63e4bc2_19 := review .prohibition 4
theorem rule_42d4e63e4bc2_19 (xs : List Item) :
    check_42d4e63e4bc2_19 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_42d4e63e4bc2_19 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_42d4e63e4bc2_19 (List.replicate 4 .no) = .clear := by decide
example : check_42d4e63e4bc2_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_42d4e63e4bc2_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第二条　在本市行政区域内从事畜禽繁育、饲养、经营、运输以及畜禽和畜禽产品质量安全管理等活动，适用本条例。
本条例所称畜禽，是指依法列入国家公布的畜禽遗传资源目录的畜禽。
本条例所称畜禽产品，是指来源于畜牧业的可供人类食用的肉、蛋、乳、脏器等畜禽初级产品。
地域和事项 · 「在本市行政区域内从事畜禽繁育、饲养、经营、运输以及畜禽和畜禽产品质量安全管理等活动，适用本条例。」
-/
def domain_51f6bbf57ecc_2 : Domain := ⟨"天津市", "", "从事畜禽繁育、饲养、经营、运输以及畜禽和畜禽产品质量安全管理等活动", false⟩
def check_51f6bbf57ecc_2 := route domain_51f6bbf57ecc_2
theorem rule_51f6bbf57ecc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_51f6bbf57ecc_2 p c fact other = .included ↔ territory domain_51f6bbf57ecc_2 p c ∧
    fact domain_51f6bbf57ecc_2.subject = .yes ∧ (domain_51f6bbf57ecc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_51f6bbf57ecc_2 p c fact other
example : check_51f6bbf57ecc_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_51f6bbf57ecc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_51f6bbf57ecc_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第十四条　畜禽养殖场、养殖小区备案时应当提交下列材料：
（一）备案登记表；
（二）负责人身份证原件及复印件；
（三）动物防疫条件合格证原件及复印件；
（四）区位图、平面布局图；
（五）生产管理、畜禽防疫制度。
分项义务 · 「畜禽养殖场、养殖小区备案时应当提交下列材料：」
-/
def check_51f6bbf57ecc_14 := review .obligation 5
theorem rule_51f6bbf57ecc_14 (xs : List Item) :
    check_51f6bbf57ecc_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_51f6bbf57ecc_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_51f6bbf57ecc_14 (List.replicate 5 .yes) = .clear := by decide
example : check_51f6bbf57ecc_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_51f6bbf57ecc_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文
第四条　本市矛盾纠纷多元化解应当遵循下列原则：
（一）尊重当事人意愿；
（二）遵守法律法规，遵循国家政策，尊重公序良俗；
（三）公平公正，便民高效，诚实守信；
（四）和解、调解优先；
（五）标本兼治，预防与化解相结合。
分项义务 · 「本市矛盾纠纷多元化解应当遵循下列原则：」
-/
def check_2aa8d306f41a_4 := review .obligation 5
theorem rule_2aa8d306f41a_4 (xs : List Item) :
    check_2aa8d306f41a_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2aa8d306f41a_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2aa8d306f41a_4 (List.replicate 5 .yes) = .clear := by decide
example : check_2aa8d306f41a_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_2aa8d306f41a_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文
第二条　本条例适用于本市行政区域内知识产权保护、管理及相关活动。
本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
地域和事项 · 「本条例适用于本市行政区域内知识产权保护、管理及相关活动。」
-/
def domain_9845eba9a994_2 : Domain := ⟨"天津市", "", "知识产权保护、管理及相关活动", false⟩
def check_9845eba9a994_2 := route domain_9845eba9a994_2
theorem rule_9845eba9a994_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9845eba9a994_2 p c fact other = .included ↔ territory domain_9845eba9a994_2 p c ∧
    fact domain_9845eba9a994_2.subject = .yes ∧ (domain_9845eba9a994_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9845eba9a994_2 p c fact other
example : check_9845eba9a994_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_9845eba9a994_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9845eba9a994_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文
第二条　本条例适用于本市行政区域内促进实现碳达峰、碳中和目标的相关活动。
地域和事项 · 「本条例适用于本市行政区域内促进实现碳达峰、碳中和目标的相关活动。」
-/
def domain_c4127df071bb_2 : Domain := ⟨"天津市", "", "促进实现碳达峰、碳中和目标的相关活动", false⟩
def check_c4127df071bb_2 := route domain_c4127df071bb_2
theorem rule_c4127df071bb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4127df071bb_2 p c fact other = .included ↔ territory domain_c4127df071bb_2 p c ∧
    fact domain_c4127df071bb_2.subject = .yes ∧ (domain_c4127df071bb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4127df071bb_2 p c fact other
example : check_c4127df071bb_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_c4127df071bb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4127df071bb_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文
第七条　市、区禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，履行下列职责：
（一）制定禁毒工作规划、年度主要工作任务和工作措施；
（二）宣传禁毒法律、法规、政策；
（三）监督检查禁毒法律、法规、政策的实施情况；
（四）组织开展毒情监测评估，定期发布毒情形势；
（五）协调有关部门和单位解决禁毒工作中的重大问题；
（六）指导成员单位和下级禁毒委员会的禁毒工作；
（七）完成上级禁毒委员会和本级人民政府规定的其他禁毒工作。
禁毒委员会办公室负责禁毒委员会的日常工作。
分项义务 · 「市、区禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，履行下列职责：」
-/
def check_059695ed251c_7 := review .obligation 7
theorem rule_059695ed251c_7 (xs : List Item) :
    check_059695ed251c_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_059695ed251c_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_059695ed251c_7 (List.replicate 7 .yes) = .clear := by decide
example : check_059695ed251c_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_059695ed251c_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文
第二条　本市行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动，适用本条例。
本条例所称突发事件，是指突然发生，造成或者可能造成严重社会危害，需要采取应急处置措施予以应对的自然灾害、事故灾难、公共卫生事件和社会安全事件。
法律、法规对突发公共卫生事件应对作出规定的，适用其规定；没有规定的，适用本条例。
地域和事项 · 「本市行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动，适用本条例。」
-/
def domain_17aebc376d83_2 : Domain := ⟨"天津市", "", "突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动", false⟩
def check_17aebc376d83_2 := route domain_17aebc376d83_2
theorem rule_17aebc376d83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17aebc376d83_2 p c fact other = .included ↔ territory domain_17aebc376d83_2 p c ∧
    fact domain_17aebc376d83_2.subject = .yes ∧ (domain_17aebc376d83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17aebc376d83_2 p c fact other
example : check_17aebc376d83_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_17aebc376d83_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17aebc376d83_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文
第二条　本办法适用于本市行政区域内对突发公共卫生事件的预防、报告、控制、处置等工作。
本办法所称突发公共卫生事件，是指突然发生，造成或者可能造成社会公众健康严重损害的重大传染病疫情、群体性不明原因疾病、重大食物和职业中毒以及其他严重影响公众健康的事件。
突发公共卫生事件划分为特别重大（Ⅰ级）、重大（Ⅱ级）、较大（Ⅲ级）和一般（Ⅳ级）四级，分级标准按照国家有关规定执行。
地域和事项 · 「本办法适用于本市行政区域内对突发公共卫生事件的预防、报告、控制、处置等工作。」
-/
def domain_65f63c8970f6_2 : Domain := ⟨"天津市", "", "对突发公共卫生事件的预防、报告、控制、处置等工作", false⟩
def check_65f63c8970f6_2 := route domain_65f63c8970f6_2
theorem rule_65f63c8970f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65f63c8970f6_2 p c fact other = .included ↔ territory domain_65f63c8970f6_2 p c ∧
    fact domain_65f63c8970f6_2.subject = .yes ∧ (domain_65f63c8970f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65f63c8970f6_2 p c fact other
example : check_65f63c8970f6_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_65f63c8970f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65f63c8970f6_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文
第九条　突发公共卫生事件应急报告应当包括下列内容：
（一）事件名称、类别、发生时间、地点、涉及的地域和人数；
（二）事件的主要特征和可能的原因；
（三）已经采取的紧急措施；
（四）需要报告的其他事项。
分项义务 · 「突发公共卫生事件应急报告应当包括下列内容：」
-/
def check_65f63c8970f6_9 := review .obligation 4
theorem rule_65f63c8970f6_9 (xs : List Item) :
    check_65f63c8970f6_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_65f63c8970f6_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_65f63c8970f6_9 (List.replicate 4 .yes) = .clear := by decide
example : check_65f63c8970f6_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_65f63c8970f6_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文
第二条　本市行政区域内粮食生产、储备、流通、加工、应急、节约以及相关监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内粮食生产、储备、流通、加工、应急、节约以及相关监督管理等活动，适用本条例。」
-/
def domain_23a30bbbffe6_2 : Domain := ⟨"天津市", "", "粮食生产、储备、流通、加工、应急、节约以及相关监督管理等活动", false⟩
def check_23a30bbbffe6_2 := route domain_23a30bbbffe6_2
theorem rule_23a30bbbffe6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23a30bbbffe6_2 p c fact other = .included ↔ territory domain_23a30bbbffe6_2 p c ∧
    fact domain_23a30bbbffe6_2.subject = .yes ∧ (domain_23a30bbbffe6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23a30bbbffe6_2 p c fact other
example : check_23a30bbbffe6_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_23a30bbbffe6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23a30bbbffe6_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文
第二条　本市行政区域内红色资源的发掘、保护、运用、传承以及相关管理活动，适用本条例。
本条例所称的红色资源，是指中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有重要历史价值、教育意义和纪念意义的下列物质资源和精神资源：
（一）重要历史事件和活动的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施；
（二）重要历史事件和活动的档案资料；
（三）反映中国共产党和中国人民英勇奋斗历程、伟大革命精神、辉煌建设成就的实物；
（四）重要口述历史、回忆记录、手稿等。
地域和事项 · 「本市行政区域内红色资源的发掘、保护、运用、传承以及相关管理活动，适用本条例。」
-/
def domain_73ae437a02ae_2 : Domain := ⟨"天津市", "", "红色资源的发掘、保护、运用、传承以及相关管理活动", false⟩
def check_73ae437a02ae_2 := route domain_73ae437a02ae_2
theorem rule_73ae437a02ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73ae437a02ae_2 p c fact other = .included ↔ territory domain_73ae437a02ae_2 p c ∧
    fact domain_73ae437a02ae_2.subject = .yes ∧ (domain_73ae437a02ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73ae437a02ae_2 p c fact other
example : check_73ae437a02ae_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_73ae437a02ae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73ae437a02ae_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文
第二十二条　本市实行红色资源保护责任人制度。
红色资源的所有权人或者管理人、使用权人为红色资源的保护责任人，应当履行下列职责：
（一）按照红色资源保护要求，做好日常的保护工作；
（二）制定保护红色资源安全预案，并落实保护措施；
（三）发现红色资源有灭失、毁损的重大险情或者隐患，立即向有关部门报告并采取相应的抢救保护措施；
（四）配合有关部门和单位运用红色资源开展宣传、教育、纪念等工作；
（五）法律、法规规定的与红色资源保护与传承有关的其他责任。
没有所有权人、管理人、使用权人，或者所有权人、管理人、使用权人无保护能力的，由红色资源所在地的区人民政府指定保护责任人。
分项义务 · 「红色资源的所有权人或者管理人、使用权人为红色资源的保护责任人，应当履行下列职责：」
-/
def check_73ae437a02ae_22 := review .obligation 5
theorem rule_73ae437a02ae_22 (xs : List Item) :
    check_73ae437a02ae_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_73ae437a02ae_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_73ae437a02ae_22 (List.replicate 5 .yes) = .clear := by decide
example : check_73ae437a02ae_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_73ae437a02ae_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第二条　本条例适用于本市行政区域内绿化的规划、建设、保护、管理和监督。
地域和事项 · 「本条例适用于本市行政区域内绿化的规划、建设、保护、管理和监督。」
-/
def domain_99faa2112e8c_2 : Domain := ⟨"天津市", "", "绿化的规划、建设、保护、管理和监督", false⟩
def check_99faa2112e8c_2 := route domain_99faa2112e8c_2
theorem rule_99faa2112e8c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_99faa2112e8c_2 p c fact other = .included ↔ territory domain_99faa2112e8c_2 p c ∧
    fact domain_99faa2112e8c_2.subject = .yes ∧ (domain_99faa2112e8c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_99faa2112e8c_2 p c fact other
example : check_99faa2112e8c_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_99faa2112e8c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_99faa2112e8c_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文
第二条　本市行政区域内的网络运行安全、网络信息安全以及促进信息化发展等活动，适用本条例。
地域和事项 · 「本市行政区域内的网络运行安全、网络信息安全以及促进信息化发展等活动，适用本条例。」
-/
def domain_b60a6dd5fd31_2 : Domain := ⟨"天津市", "", "的网络运行安全、网络信息安全以及促进信息化发展等活动", false⟩
def check_b60a6dd5fd31_2 := route domain_b60a6dd5fd31_2
theorem rule_b60a6dd5fd31_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b60a6dd5fd31_2 p c fact other = .included ↔ territory domain_b60a6dd5fd31_2 p c ∧
    fact domain_b60a6dd5fd31_2.subject = .yes ∧ (domain_b60a6dd5fd31_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b60a6dd5fd31_2 p c fact other
example : check_b60a6dd5fd31_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_b60a6dd5fd31_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b60a6dd5fd31_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文
第二条　本市行政区域内职业教育产教融合以及相关活动，适用本条例。
本条例所称职业教育产教融合，是指政府、行业、企业、学校协同推进，促进职业教育供给侧和产业需求侧的人才、创新、技术、资本、管理等要素双向融合，培养高素质技术技能人才，服务经济社会高质量发展的活动。
地域和事项 · 「本市行政区域内职业教育产教融合以及相关活动，适用本条例。」
-/
def domain_d81165adba48_2 : Domain := ⟨"天津市", "", "职业教育产教融合以及相关活动", false⟩
def check_d81165adba48_2 := route domain_d81165adba48_2
theorem rule_d81165adba48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d81165adba48_2 p c fact other = .included ↔ territory domain_d81165adba48_2 p c ∧
    fact domain_d81165adba48_2.subject = .yes ∧ (domain_d81165adba48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d81165adba48_2 p c fact other
example : check_d81165adba48_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_d81165adba48_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d81165adba48_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文
第二条　本市行政区域内节约能源（以下简称节能）管理、能源使用和节能技术开发、利用等活动，适用本条例。
地域和事项 · 「本市行政区域内节约能源（以下简称节能）管理、能源使用和节能技术开发、利用等活动，适用本条例。」
-/
def domain_bd5974a5473a_2 : Domain := ⟨"天津市", "", "节约能源（以下简称节能）管理、能源使用和节能技术开发、利用等活动", false⟩
def check_bd5974a5473a_2 := route domain_bd5974a5473a_2
theorem rule_bd5974a5473a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd5974a5473a_2 p c fact other = .included ↔ territory domain_bd5974a5473a_2 p c ∧
    fact domain_bd5974a5473a_2.subject = .yes ∧ (domain_bd5974a5473a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd5974a5473a_2 p c fact other
example : check_bd5974a5473a_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_bd5974a5473a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd5974a5473a_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文
第二十条　使用计量器具的单位和个人，不得有下列行为：
（一）破坏计量器具准确度；
（二）伪造、盗用、倒卖计量检定合格印、证；
（三）使用不合格的计量器具；
（四）使用国家和本市明令淘汰的计量器具；
（五）使用以欺骗消费者为目的的计量器具；
（六）伪造计量数据。
在教学示范中使用计量器具不适用前款规定。
分项禁止 · 「使用计量器具的单位和个人，不得有下列行为：」
-/
def check_7a93d9ae69e7_20 := review .prohibition 6
theorem rule_7a93d9ae69e7_20 (xs : List Item) :
    check_7a93d9ae69e7_20 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_7a93d9ae69e7_20 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_7a93d9ae69e7_20 (List.replicate 6 .no) = .clear := by decide
example : check_7a93d9ae69e7_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_7a93d9ae69e7_20 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第四十一条　车辆、行人应当各行其道，机动车还应当遵守下列规定：
（一）在同方向划有两条以上机动车道的道路上，公共汽车、低速载货汽车、三轮汽车、摩托车、轮式专用机械车、牵引机动车在最右侧机动车道行驶；
（二）在设有主路、辅路的道路上，低速载货汽车、三轮汽车、摩托车、轮式专用机械车、牵引机动车在辅路上行驶；
（三）在划有公共汽车专用车道的道路上，公共汽车在专用车道顺序行驶，其他机动车可以在公安机关交通管理部门公告的时段内使用公共汽车专用车道。
分项义务 · 「车辆、行人应当各行其道，机动车还应当遵守下列规定：」
-/
def check_a97898b6f428_41 := review .obligation 3
theorem rule_a97898b6f428_41 (xs : List Item) :
    check_a97898b6f428_41 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a97898b6f428_41 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a97898b6f428_41 (List.replicate 3 .yes) = .clear := by decide
example : check_a97898b6f428_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_a97898b6f428_41 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第四十四条　行人应当遵守下列规定：
（一）不得在交叉路口、车行道等地点散发宣传品、兜售商品或者乞讨；
（二）不得进入高速公路、城市快速路；
（三）不得在车行道上等候车辆或者招呼营运车辆；
（四）通过路口或者横过道路时，不得浏览电子设备；
（五）不得穿越、跨越、倚坐道路隔离设施；
（六）道路交通安全法律、法规的其他规定。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_a97898b6f428_44 := review .obligation 6
theorem rule_a97898b6f428_44 (xs : List Item) :
    check_a97898b6f428_44 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a97898b6f428_44 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a97898b6f428_44 (List.replicate 6 .yes) = .clear := by decide
example : check_a97898b6f428_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_a97898b6f428_44 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第四十五条　公共汽车进出站点应当遵守下列规定：
（一）在站点一侧单排靠边停车；
（二）暂时不能进入站点的，在最右侧机动车道单排等候进站；
（三）不得在站点以外停车上下乘客；
（四）驶离站点时单排依次顺序行驶；
（五）需要借道通行的，避让该车道正常行驶的车辆。
分项义务 · 「公共汽车进出站点应当遵守下列规定：」
-/
def check_a97898b6f428_45 := review .obligation 5
theorem rule_a97898b6f428_45 (xs : List Item) :
    check_a97898b6f428_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a97898b6f428_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a97898b6f428_45 (List.replicate 5 .yes) = .clear := by decide
example : check_a97898b6f428_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_a97898b6f428_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第二条　在本市行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动，适用本条例。
本条例所称道路运输经营，包括道路旅客运输经营（以下简称客运经营）和道路货物运输经营（以下简称货运经营）。道路运输相关业务包括道路运输站（场）经营、机动车维修经营、机动车驾驶员培训。
地域和事项 · 「在本市行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动，适用本条例。」
-/
def domain_b31ded5f9ff3_2 : Domain := ⟨"天津市", "", "从事道路运输经营、道路运输相关业务和道路运输管理活动", false⟩
def check_b31ded5f9ff3_2 := route domain_b31ded5f9ff3_2
theorem rule_b31ded5f9ff3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b31ded5f9ff3_2 p c fact other = .included ↔ territory domain_b31ded5f9ff3_2 p c ∧
    fact domain_b31ded5f9ff3_2.subject = .yes ∧ (domain_b31ded5f9ff3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b31ded5f9ff3_2 p c fact other
example : check_b31ded5f9ff3_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_b31ded5f9ff3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b31ded5f9ff3_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第十一条　道路运输经营者应当遵守下列规定：
（一）按照许可的经营范围从事道路运输活动；
（二）按照道路运输证注明的范围从事道路运输活动；
（三）按照规定对道路运输车辆进行维护、检测，并参加审验，确保车辆符合国家规定的技术标准；
（四）对从业人员加强法治教育、职业道德教育和专业技能培训；
（五）对服务对象提出的服务质量问题及时调查处理；
（六）法律、法规、规章的其他有关规定。
国家对道路运输从业人员取得相应从业资格有规定的，道路运输经营者应当聘用取得从业资格的人员从事相应的道路运输活动。
分项义务 · 「道路运输经营者应当遵守下列规定：」
-/
def check_b31ded5f9ff3_11 := review .obligation 6
theorem rule_b31ded5f9ff3_11 (xs : List Item) :
    check_b31ded5f9ff3_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b31ded5f9ff3_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b31ded5f9ff3_11 (List.replicate 6 .yes) = .clear := by decide
example : check_b31ded5f9ff3_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_b31ded5f9ff3_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第三十四条　货运站（场）经营者应当遵守下列规定：
（一）在明显位置公布货运经营者的名称、经营范围、位置平面图和投诉电话；
（二）按照货物的性质、保管要求进行分类存放保管，保证货物完好无损，不得违规存放危险货物；
（三）按照国家规定的货物运输包装标准进行包装作业，包装物和包装技术、质量符合运输要求；
（四）按照规定的业务操作规程进行货物的搬运装卸；
（五）查验进入货运站经营的货运经营者和车辆的经营手续；
（六）法律、法规、规章的其他有关规定。
分项义务 · 「货运站（场）经营者应当遵守下列规定：」
-/
def check_b31ded5f9ff3_34 := review .obligation 6
theorem rule_b31ded5f9ff3_34 (xs : List Item) :
    check_b31ded5f9ff3_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b31ded5f9ff3_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b31ded5f9ff3_34 (List.replicate 6 .yes) = .clear := by decide
example : check_b31ded5f9ff3_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_b31ded5f9ff3_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第三十六条　机动车驾驶员培训机构应当遵守下列规定：
（一）与学员依法签订培训合同，明确双方权利义务；
（二）按照全国统一的教学大纲开展培训教学，确保培训质量；
（三）建立学员档案，培训结业的，向学员颁发培训结业证书；
（四）建立培训记录，不得伪造、篡改培训记录；
（五）在其备案的教练场地开展基础和场地驾驶培训，按照公安机关交通管理部门指定的路线和时间开展道路驾驶培训；
（六）所属教练员应当在基础和场地驾驶培训中随车或者现场指导，在道路驾驶培训中随车指导；
（七）加强教练员管理，并按照规定将教练员档案主要信息报送交通运输主管部门；
（八）法律、法规、规章的其他有关规定。
分项义务 · 「机动车驾驶员培训机构应当遵守下列规定：」
-/
def check_b31ded5f9ff3_36 := review .obligation 8
theorem rule_b31ded5f9ff3_36 (xs : List Item) :
    check_b31ded5f9ff3_36 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b31ded5f9ff3_36 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b31ded5f9ff3_36 (List.replicate 8 .yes) = .clear := by decide
example : check_b31ded5f9ff3_36 (List.replicate 8 .unknown) = .pending := by decide
example : check_b31ded5f9ff3_36 (List.replicate 7 .no) = .wrongCount := by decide

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文
第二条　本市行政区域内长城的保护、利用及其监督管理活动，适用本条例。
本条例所称长城，包括长城的墙体、敌台、烽火台、关城、寨堡等。
本条例所称长城点段是经国务院文物主管部门认定并公布的长城点段。
地域和事项 · 「本市行政区域内长城的保护、利用及其监督管理活动，适用本条例。」
-/
def domain_64f87b800f49_2 : Domain := ⟨"天津市", "", "长城的保护、利用及其监督管理活动", false⟩
def check_64f87b800f49_2 := route domain_64f87b800f49_2
theorem rule_64f87b800f49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64f87b800f49_2 p c fact other = .included ↔ territory domain_64f87b800f49_2 p c ∧
    fact domain_64f87b800f49_2.subject = .yes ∧ (domain_64f87b800f49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64f87b800f49_2 p c fact other
example : check_64f87b800f49_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_64f87b800f49_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64f87b800f49_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文
第二条　在本市行政区域内从事防治洪水、沥涝，防御风暴潮和抗旱的有关活动，适用本条例。
地域和事项 · 「在本市行政区域内从事防治洪水、沥涝，防御风暴潮和抗旱的有关活动，适用本条例。」
-/
def domain_9a1738c56eb8_2 : Domain := ⟨"天津市", "", "从事防治洪水、沥涝，防御风暴潮和抗旱的有关活动", false⟩
def check_9a1738c56eb8_2 := route domain_9a1738c56eb8_2
theorem rule_9a1738c56eb8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a1738c56eb8_2 p c fact other = .included ↔ territory domain_9a1738c56eb8_2 p c ∧
    fact domain_9a1738c56eb8_2.subject = .yes ∧ (domain_9a1738c56eb8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a1738c56eb8_2 p c fact other
example : check_9a1738c56eb8_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_9a1738c56eb8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a1738c56eb8_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文
第二条　本市行政区域内的院前医疗急救服务及其保障、监督管理等活动，适用本条例。
本条例所称院前医疗急救服务，是指院前医疗急救机构安排救护车和院前医疗急救人员，将拨打院前医疗急救呼叫电话、需要医疗急救的患者送至医疗机构接受救治，并在送达医疗机构之前开展紧急救治以及监护为主的医疗服务活动。
本条例所称院前医疗急救机构，是指依法取得执业许可证，主要提供院前医疗急救服务的医疗机构，包括市级院前医疗急救机构和区级院前医疗急救机构。
本条例所称急救站点，是指用于院前医疗急救人员值守备勤的固定场所。
地域和事项 · 「本市行政区域内的院前医疗急救服务及其保障、监督管理等活动，适用本条例。」
-/
def domain_846e66bfed8a_2 : Domain := ⟨"天津市", "", "的院前医疗急救服务及其保障、监督管理等活动", false⟩
def check_846e66bfed8a_2 := route domain_846e66bfed8a_2
theorem rule_846e66bfed8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_846e66bfed8a_2 p c fact other = .included ↔ territory domain_846e66bfed8a_2 p c ∧
    fact domain_846e66bfed8a_2.subject = .yes ∧ (domain_846e66bfed8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_846e66bfed8a_2 p c fact other
example : check_846e66bfed8a_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_846e66bfed8a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_846e66bfed8a_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动及相关管理工作。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动及相关管理工作。」
-/
def domain_15cc1f10c5cf_2 : Domain := ⟨"天津市", "", "非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动及相关管理工作", false⟩
def check_15cc1f10c5cf_2 := route domain_15cc1f10c5cf_2
theorem rule_15cc1f10c5cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_15cc1f10c5cf_2 p c fact other = .included ↔ territory domain_15cc1f10c5cf_2 p c ∧
    fact domain_15cc1f10c5cf_2.subject = .yes ∧ (domain_15cc1f10c5cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_15cc1f10c5cf_2 p c fact other
example : check_15cc1f10c5cf_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_15cc1f10c5cf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_15cc1f10c5cf_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文
第五条　市和区人民政府应当将预防未成年人犯罪工作纳入相关规划并组织实施，为预防未成年人犯罪工作提供政策支持和经费保障，并履行下列职责：
（一）组织公安、教育、民政、文化和旅游、市场监督管理、网信、卫生健康、新闻出版、电影、广播电视、司法行政等有关部门开展预防未成年人犯罪工作；
（二）对预防未成年人犯罪相关法律、法规实施情况和相关工作规划的执行情况进行检查；
（三）组织开展预防未成年人犯罪宣传教育；
（四）其他预防未成年人犯罪工作职责。
乡镇人民政府、街道办事处在辖区内组织开展预防未成年人犯罪宣传教育，按照市和区的部署安排做好预防未成年人犯罪工作。
分项义务 · 「市和区人民政府应当将预防未成年人犯罪工作纳入相关规划并组织实施，为预防未成年人犯罪工作提供政策支持和经费保障，并履行下列职责：」
-/
def check_7748fcb17c58_5 := review .obligation 4
theorem rule_7748fcb17c58_5 (xs : List Item) :
    check_7748fcb17c58_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7748fcb17c58_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7748fcb17c58_5 (List.replicate 4 .yes) = .clear := by decide
example : check_7748fcb17c58_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_7748fcb17c58_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第二十四条　食品经营者销售散装食品，应当遵守下列规定：
（一）设立专区或者专柜；
（二）在散装食品的容器、外包装上标明食品的名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式等内容；
（三）销售直接入口的散装食品，采取合理有效的卫生防护措施，设置隔离设施、提供专用容器和专门取用工具并定期清洗消毒；
（四）不得混装不同批次的散装食品；
（五）符合保证食品安全所需的温度、湿度等特殊要求；
（六）法律、法规、规章规定的其他要求。
食品经营者应当使用符合食品安全标准要求的包装材料销售直接入口的散装食品。
分项义务 · 「食品经营者销售散装食品，应当遵守下列规定：」
-/
def check_19272fb95564_24 := review .obligation 6
theorem rule_19272fb95564_24 (xs : List Item) :
    check_19272fb95564_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_19272fb95564_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_19272fb95564_24 (List.replicate 6 .yes) = .clear := by decide
example : check_19272fb95564_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_19272fb95564_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第二十五条　食品展销会举办者应当在举办日的三个工作日前向举办地的区食品安全监督管理部门报告举办地点、举办时间、经营范围、经营规模、管理措施、举办者和食品经营者情况等信息。
食品展销会举办者应当履行下列职责：
（一）在与食品经营者签订的合同中明确其食品安全管理责任；
（二）建立并执行食品安全管理制度，核验并留存入场食品经营者的主体资格证明文件、许可证件或者备案证明等信息，记录食品经营者的基本情况，定期对其经营环境和条件进行检查；
（三）按照食品与非食品、生食与熟食、鲜活产品与其他食品、待加工食品与无包装的直接入口食品分开的原则，合理划定功能区域，分类设置摊位；
（四）设置必要的检验和消毒、杀菌、清洁、防腐、防尘等设施，根据需要配备冷冻、冷藏等设备设施；
（五）对参展食品进行品种审核，杜绝国家禁止的食品或者参会场所无法满足参展食品经营条件的食品入场经营；
（六）发现入场食品经营者有违反食品安全管理规定的，应当及时制止并立即报告食品安全监督管理部门；
（七）协助、配合食品安全监督管理部门开展监督管理工作。
分项义务 · 「食品展销会举办者应当履行下列职责：」
-/
def check_19272fb95564_25 := review .obligation 7
theorem rule_19272fb95564_25 (xs : List Item) :
    check_19272fb95564_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_19272fb95564_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_19272fb95564_25 (List.replicate 7 .yes) = .clear := by decide
example : check_19272fb95564_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_19272fb95564_25 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
