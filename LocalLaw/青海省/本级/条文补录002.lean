import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文
第三十三条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_fe9300b3a859_33 := reached 20260201
theorem rule_fe9300b3a859_33 (d : Nat) (h : check_fe9300b3a859_33 d) (later : Nat) (le : d ≤ later) :
    check_fe9300b3a859_33 later := reached_later h le
example : ¬ check_fe9300b3a859_33 20260131 ∧ check_fe9300b3a859_33 20260201 := by
  unfold check_fe9300b3a859_33 reached
  decide

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文
第二十三条　禁止下列扰乱运输机场秩序的行为：
（一）攀（钻）越、损毁机场防护围栏以及其他安全防护设施；
（二）无机场控制区通行证或者未经过安全检查擅自进入机场控制区；
（三）非法拦截或者强行登、占航空器，强占机场设施、设备或者飞行区；
（四）冲击或者堵塞值机、安全检查、登机、应急、货运等通道；
（五）随意穿越航空器跑道、滑行道、联络道；
（六）携带危险品进入航站楼、停车场、乘坐航空器或者在托运行李、货物中夹带危险品；
（七）在机场控制区内狩猎、放牧、晾晒谷物、驾驶车辆进行教练活动；
（八）谎报险情，制造混乱；
（九）其他扰乱运输机场秩序的行为。
禁止行为 · 「禁止下列扰乱运输机场秩序的行为：」
-/
def check_a87929740bc3_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a87929740bc3_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a87929740bc3_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a87929740bc3_23, and_assoc]
example : (check_a87929740bc3_23 false false false false false false false false false, check_a87929740bc3_23 false false false false false false false false true, check_a87929740bc3_23 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文
第二十四条　禁止下列破坏运输机场场容环境和设施的行为：
（一）建筑工地不设置护栏或者不作遮挡，随意倾倒、抛撒、堆放建筑垃圾或者竣工后不及时清理、平整场地；
（二）堵塞、侵占机场排洪渠道、排水设施；
（三）擅自占用或者破坏机场道路设施；
（四）损毁标志、标牌、电子显示屏、公用照明等公共设施；
（五）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（六）损坏花草树木和绿化设施；
（七）擅自设摊经营、兜售物品；
（八）禁烟区域内吸烟；
（九）其他破坏运输机场场容环境和设施的行为。
禁止行为 · 「禁止下列破坏运输机场场容环境和设施的行为：」
-/
def check_a87929740bc3_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a87929740bc3_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a87929740bc3_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a87929740bc3_24, and_assoc]
example : (check_a87929740bc3_24 false false false false false false false false false, check_a87929740bc3_24 false false false false false false false false true, check_a87929740bc3_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文
第五十六条　本条例自2019年8月1日起施行。
施行日 · 「本条例自2019年8月1日起施行。」
-/
def check_a87929740bc3_56 := reached 20190801
theorem rule_a87929740bc3_56 (d : Nat) (h : check_a87929740bc3_56 d) (later : Nat) (le : d ≤ later) :
    check_a87929740bc3_56 later := reached_later h le
example : ¬ check_a87929740bc3_56 20190731 ∧ check_a87929740bc3_56 20190801 := by
  unfold check_a87929740bc3_56 reached
  decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文
第三十九条　违反本条例规定，升放气球未指定专人值守的，由县级以上气象主管机构责令改正，给予警告，可以处一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；造成重大事故或者严重后果的，依照《中华人民共和国安全生产法》有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_88d50fc3e043_39 := inBand 1000000 3000000
theorem rule_88d50fc3e043_39 (fen : Nat) :
    check_88d50fc3e043_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_88d50fc3e043_39 999999, check_88d50fc3e043_39 1000000, check_88d50fc3e043_39 3000000, check_88d50fc3e043_39 3000001) =
    (false, true, true, false) := by decide

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文
第四十五条　违反本条例规定，应当进行气候可行性论证或者气象灾害风险评估的建设项目，未进行气候可行性论证或者气象灾害风险评估的，由县级以上气象主管机构责令限期改正，逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6da46b3c6fbf_45 := inBand 1000000 3000000
theorem rule_6da46b3c6fbf_45 (fen : Nat) :
    check_6da46b3c6fbf_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6da46b3c6fbf_45 999999, check_6da46b3c6fbf_45 1000000, check_6da46b3c6fbf_45 3000000, check_6da46b3c6fbf_45 3000001) =
    (false, true, true, false) := by decide

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文
第四十七条　违反本条例规定，广播、电视、报纸、网络等媒体及通信运营单位未按照要求播发或者刊发气象灾害预警信息的，由县级以上气象主管机构责令改正，给予警告，可以处一万元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6da46b3c6fbf_47 := inBand 1000000 5000000
theorem rule_6da46b3c6fbf_47 (fen : Nat) :
    check_6da46b3c6fbf_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6da46b3c6fbf_47 999999, check_6da46b3c6fbf_47 1000000, check_6da46b3c6fbf_47 5000000, check_6da46b3c6fbf_47 5000001) =
    (false, true, true, false) := by decide

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文
第二十五条　在水利工程管理范围内禁止下列行为：
（一）破坏、损毁、擅自占用水利工程的建筑物及其附属设施；
（二）擅自建设影响水利工程安全运行的建筑物、构筑物；
（三）设置影响行洪和输水的障碍物或者种植林木、高秆作物；
（四）打井、爆破、葬坟、采石、取土、放牧、开采地下资源；
（五）倾倒、堆放影响水利工程正常运行或者危害工程安全的弃渣、弃土等废弃物；
（六）法律法规规定的其他禁止性行为。
禁止行为 · 「在水利工程管理范围内禁止下列行为：」
-/
def check_a5ccae2ed23d_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a5ccae2ed23d_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a5ccae2ed23d_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a5ccae2ed23d_25, and_assoc]
example : (check_a5ccae2ed23d_25 false false false false false false, check_a5ccae2ed23d_25 false false false false false true, check_a5ccae2ed23d_25 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第十六条　货运源头单位不得有下列行为：
（一）放行超限超载货物运输车辆出场（站）；
（二）为无号牌或者无车辆行驶证、营运证的货物运输车辆装载、配载货物；
（三）为拼装或者非法改装的货物运输车辆装载、配载货物；
（四）为超限超载货物运输车辆提供虚假装载、配载证明；
（五）篡改或者擅自删除货物运输车辆称重检测数据；
（六）擅自拆除、损坏技术监控设备或者以其他方式干扰技术监控设备正常运行。
禁止行为 · 「货运源头单位不得有下列行为：」
-/
def check_673cae17021f_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_673cae17021f_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_673cae17021f_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_673cae17021f_16, and_assoc]
example : (check_673cae17021f_16 false false false false false false, check_673cae17021f_16 false false false false false true, check_673cae17021f_16 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第二十九条　货物运输车辆驾驶人经过不停车检测技术监控路段时，应当按照交通标志、标线行驶，不得有下列行为：
（一）超速行驶；
（二）急刹车、多车并排、首尾紧随或者偏离称重装置边轮通过；
（三）不按照规定车道行驶；
（四）故意遮挡、污损机动车号牌，或者使用伪造、变造的机动车号牌；
（五）违法驶入禁行区域；
（六）法律法规规定的其他行为。
禁止行为 · 「货物运输车辆驾驶人经过不停车检测技术监控路段时，应当按照交通标志、标线行驶，不得有下列行为：」
-/
def check_673cae17021f_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_673cae17021f_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_673cae17021f_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_673cae17021f_29, and_assoc]
example : (check_673cae17021f_29 false false false false false false, check_673cae17021f_29 false false false false false true, check_673cae17021f_29 true false false false false false) =
    (false, true, true) := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第三十六条　违反本条例规定，货运源头单位有下列行为之一的，由县级以上人民政府交通运输主管部门按照下列规定给予处罚：
（一）为无号牌、无车辆行驶证或者营运证以及拼装、非法改装的货物运输车辆装载、配载货物或者放行超限超载货物运输车辆出场（站）的，责令改正，处三千元以上三万元以下罚款；
（二）为超限超载货物运输车辆提供虚假装载、配载证明的，责令改正，每辆次处一千元罚款，但最高不得超过三万元；
（三）篡改或者擅自删除货物运输车辆称重检测数据的，责令改正，处五百元以上二千元以下罚款；
（四）擅自拆除、损坏技术监控设备或者以其他方式干扰技术监控设备正常运行的，责令改正，处五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
任一情形 · 「违反本条例规定，货运源头单位有下列行为之一的，由县级以上人民政府交通运输主管部门按照下列规定给予处罚：」
-/
def check_673cae17021f_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_673cae17021f_36 (x1 x2 x3 x4 : Bool) :
    check_673cae17021f_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_673cae17021f_36, and_assoc]
example : (check_673cae17021f_36 false false false false, check_673cae17021f_36 false false false true, check_673cae17021f_36 true false false false) =
    (false, true, true) := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第三十八条　违反本条例规定，货物运输车辆驾驶人采取急刹车、多车并排、首尾紧随、偏离称重装置边轮通过等方式干扰检测的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_673cae17021f_38 := inBand 100000 300000
theorem rule_673cae17021f_38 (fen : Nat) :
    check_673cae17021f_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_673cae17021f_38 99999, check_673cae17021f_38 100000, check_673cae17021f_38 300000, check_673cae17021f_38 300001) =
    (false, true, true, false) := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第四十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_673cae17021f_42 := reached 20240101
theorem rule_673cae17021f_42 (d : Nat) (h : check_673cae17021f_42 d) (later : Nat) (le : d ≤ later) :
    check_673cae17021f_42 later := reached_later h le
example : ¬ check_673cae17021f_42 20231231 ∧ check_673cae17021f_42 20240101 := by
  unfold check_673cae17021f_42 reached
  decide

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文
第十八条　除《中华人民共和国法律援助法》规定的情形外，有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：
（一）因公牺牲人民警察和消防救援人员的遗属主张民事权益；
（二）未成年人遭受校园欺凌造成人身伤害、财产损失或者精神损害主张相关民事权益；
（三）遭受性侵害或者暴力伤害的刑事案件未成年被害人及其法定代理人或者近亲属主张相关权益。
任一情形 · 「除《中华人民共和国法律援助法》规定的情形外，有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：」
-/
def check_b5aace081283_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b5aace081283_18 (x1 x2 x3 : Bool) :
    check_b5aace081283_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b5aace081283_18, and_assoc]
example : (check_b5aace081283_18 false false false, check_b5aace081283_18 false false true, check_b5aace081283_18 true false false) =
    (false, true, true) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文
第三十条　公众聚集场所投入使用、营业前消防安全检查实行告知承诺管理。公众聚集场所在投入使用、营业前，建设单位或者使用单位应当向场所所在地的县级以上人民政府消防救援机构申请消防安全检查，作出场所符合消防技术标准和管理规定的承诺，提交规定的材料，并对其承诺和材料的真实性负责。
申请人选择采用告知承诺方式办理的，消防救援机构应当向申请人告知虚假承诺所应承担的法律责任，对申请人提交的材料进行审查，申请材料齐全、符合法定形式的，根据消防技术标准和管理规定当场作出许可决定，并及时对作出承诺的公众聚集场所进行核查。
申请人选择不采用告知承诺方式办理的，消防救援机构应当自受理申请之日起十个工作日内，根据消防技术标准和管理规定进行实地检查，经检查符合消防安全要求的，应当作出许可决定。
公众聚集场所未经消防救援机构许可的，不得投入使用、营业。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_355d2b53d59e_30 := remaining .workday 10
theorem rule_355d2b53d59e_30 (used : Nat) :
    (∃ r : Int, check_355d2b53d59e_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_355d2b53d59e_30 .workday 9, check_355d2b53d59e_30 .workday 10, check_355d2b53d59e_30 .workday 11, check_355d2b53d59e_30 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文
第五十七条　在消防监督检查中，消防救援机构对具有下列情形之一、不及时消除可能严重威胁公共安全的，应当对危险部位或者场所予以临时查封，并限期要求消除火灾隐患：
（一）疏散通道、安全出口数量不足或者严重堵塞，已不具备安全疏散条件的；
（二）建筑消防设施严重损坏，不具备防火灭火功能的；
（三）人员密集场所违反消防安全规定，使用、储存、经营易燃易爆危险品的；
（四）公众聚集场所违反消防技术标准，采用易燃、可燃材料装修装饰的；
（五）其他可能严重威胁公共安全的情形。
任一情形 · 「在消防监督检查中，消防救援机构对具有下列情形之一、不及时消除可能严重威胁公共安全的，应当对危险部位或者场所予以临时查封，并限期要求消除火灾隐患：」
-/
def check_355d2b53d59e_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_355d2b53d59e_57 (x1 x2 x3 x4 x5 : Bool) :
    check_355d2b53d59e_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_355d2b53d59e_57, and_assoc]
example : (check_355d2b53d59e_57 false false false false false, check_355d2b53d59e_57 false false false false true, check_355d2b53d59e_57 true false false false false) =
    (false, true, true) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文
第六十二条　违反本条例第二十一条规定的，由消防救援机构责令限期改正；逾期不改正的，处以警告或者五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_355d2b53d59e_62 := inBand 50000 500000
theorem rule_355d2b53d59e_62 (fen : Nat) :
    check_355d2b53d59e_62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_355d2b53d59e_62 49999, check_355d2b53d59e_62 50000, check_355d2b53d59e_62 500000, check_355d2b53d59e_62 500001) =
    (false, true, true, false) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文
第六十三条　违反本条例第二十二条规定的，由消防救援机构责令改正，对单位处以警告或者五百元以上五千元以下罚款，对其直接负责的主管人员和其他直接责任人员依法处以警告或者给予处分。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_355d2b53d59e_63 := inBand 50000 500000
theorem rule_355d2b53d59e_63 (fen : Nat) :
    check_355d2b53d59e_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_355d2b53d59e_63 49999, check_355d2b53d59e_63 50000, check_355d2b53d59e_63 500000, check_355d2b53d59e_63 500001) =
    (false, true, true, false) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文
第六十四条　违反本条例第三十三条规定的，由消防救援机构责令停止违法行为，处以警告或者一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_355d2b53d59e_64 := inBand 10000 50000
theorem rule_355d2b53d59e_64 (fen : Nat) :
    check_355d2b53d59e_64 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_355d2b53d59e_64 9999, check_355d2b53d59e_64 10000, check_355d2b53d59e_64 50000, check_355d2b53d59e_64 50001) =
    (false, true, true, false) := by decide

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文
第二十五条　违反本条例规定，涉及国家安全事项的建设项目所有人、管理人、使用人有下列行为之一的，由国家安全机关予以警告，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）未按规定落实国家安全防范措施的；
（二）擅自变更、拆除、损毁或者停止使用国家安全防范设施、设备的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_74002ef5e9ea_25 := inBand 1000000 3000000
theorem rule_74002ef5e9ea_25 (fen : Nat) :
    check_74002ef5e9ea_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_74002ef5e9ea_25 999999, check_74002ef5e9ea_25 1000000, check_74002ef5e9ea_25 3000000, check_74002ef5e9ea_25 3000001) =
    (false, true, true, false) := by decide

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文
第二十七条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_74002ef5e9ea_27 := reached 20231101
theorem rule_74002ef5e9ea_27 (d : Nat) (h : check_74002ef5e9ea_27 d) (later : Nat) (le : d ≤ later) :
    check_74002ef5e9ea_27 later := reached_later h le
example : ¬ check_74002ef5e9ea_27 20231031 ∧ check_74002ef5e9ea_27 20231101 := by
  unfold check_74002ef5e9ea_27 reached
  decide

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文
第二十四条　省人民政府生态环境主管部门对超过重点水污染物排放总量控制指标的市（州）予以公布，市（州）人民政府生态环境主管部门对超过重点水污染物排放总量控制指标的县（区）予以公布。
湟水流域县级以上人民政府生态环境主管部门，应当向社会公布水污染物排放超过排放标准或者超过重点水污染物排放总量控制指标的企业名单。列入名单的企业应当在名单公布后三十日内，在所在地主要媒体上公布水污染物排放状况等相关信息。
日数余量 · 「三十日内」
-/
def check_886bc59cec07_24 := remaining .day 30
theorem rule_886bc59cec07_24 (used : Nat) :
    (∃ r : Int, check_886bc59cec07_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_886bc59cec07_24 .day 29, check_886bc59cec07_24 .day 30, check_886bc59cec07_24 .day 31, check_886bc59cec07_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文
第五十三条　违反本条例第三十七条规定，不实施强制性清洁生产审核或者在清洁生产审核中弄虚作假的，或者实施强制性清洁生产审核的企业不报告或者不如实报告审核结果的，由县级以上人民政府生态环境、工业和信息化等部门按照职责分工责令限期改正；拒不改正的，处以十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_886bc59cec07_53 := inBand 10000000 30000000
theorem rule_886bc59cec07_53 (fen : Nat) :
    check_886bc59cec07_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_886bc59cec07_53 9999999, check_886bc59cec07_53 10000000, check_886bc59cec07_53 30000000, check_886bc59cec07_53 30000001) =
    (false, true, true, false) := by decide

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文
第二十六条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）擅自修建阻水、排水设施；
（四）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物；
（五）在泥炭沼泽湿地开采泥炭或者擅自开采地下水，除防灾减灾需要外将泥炭沼泽湿地蓄水向外排放；
（六）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（七）在以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动；
（八）破坏野生动物栖息地和迁徙通道、鱼类洄游通道；
（九）擅自采伐湿地上生长的林木；
（十）法律法规规定的其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_5b2da4494e73_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_5b2da4494e73_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_5b2da4494e73_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_5b2da4494e73_26, and_assoc]
example : (check_5b2da4494e73_26 false false false false false false false false false false, check_5b2da4494e73_26 false false false false false false false false false true, check_5b2da4494e73_26 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文
第四十六条　违反本条例规定，建设项目擅自占用省级重要湿地或者一般湿地的，由县级以上人民政府林业草原等有关部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，其中占用省级重要湿地的，按照违法占用湿地的面积，处每平方米三百元以上二千元以下的罚款；占用一般湿地的，按照违法占用湿地面积，处每平方米一百元以上一千元以下的罚款。
罚款区间 · 「三百元以上二千元以下的罚款」
-/
def check_5b2da4494e73_46 := inBand 30000 200000
theorem rule_5b2da4494e73_46 (fen : Nat) :
    check_5b2da4494e73_46 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (check_5b2da4494e73_46 29999, check_5b2da4494e73_46 30000, check_5b2da4494e73_46 200000, check_5b2da4494e73_46 200001) =
    (false, true, true, false) := by decide

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文
第四十七条　违反本条例规定，在重要湿地范围内擅自修建阻水、排水设施的，由县级以上人民政府林业草原主管部门责令停止违法行为，限期改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5b2da4494e73_47 := inBand 1000000 5000000
theorem rule_5b2da4494e73_47 (fen : Nat) :
    check_5b2da4494e73_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5b2da4494e73_47 999999, check_5b2da4494e73_47 1000000, check_5b2da4494e73_47 5000000, check_5b2da4494e73_47 5000001) =
    (false, true, true, false) := by decide

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文
第四十九条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_5b2da4494e73_49 := reached 20261101
theorem rule_5b2da4494e73_49 (d : Nat) (h : check_5b2da4494e73_49 d) (later : Nat) (le : d ≤ later) :
    check_5b2da4494e73_49 later := reached_later h le
example : ¬ check_5b2da4494e73_49 20261031 ∧ check_5b2da4494e73_49 20261101 := by
  unfold check_5b2da4494e73_49 reached
  decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第九条　建设单位应当在取得商品房预售许可或者现房销售前，向项目所在地县级人民政府房地产行政主管部门提出划分物业管理区域的申请，房地产行政主管部门应当自受理申请之日起二十日内，在征求街道办事处、乡（镇）人民政府、城乡规划行政主管部门等单位的意见后划分物业管理区域，并书面告知项目所在地街道办事处、乡（镇）人民政府。
建设单位应当将物业管理区域核定内容在商品房销售现场进行公示。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_e5747f0801cf_9 := remaining .day 20
theorem rule_e5747f0801cf_9 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e5747f0801cf_9 .day 19, check_e5747f0801cf_9 .day 20, check_e5747f0801cf_9 .day 21, check_e5747f0801cf_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第二十一条　符合成立业主大会条件的，街道办事处、乡（镇）人民政府应当在收到建设单位或者百分之十以上业主联名提出成立业主大会申请后三十日内，会同县级人民政府房地产行政主管部门组建首次业主大会筹备组。
筹备召开新建住宅小区首次业主大会会议所需费用由建设单位承担。
日数余量 · 「三十日内」
-/
def check_e5747f0801cf_21 := remaining .day 30
theorem rule_e5747f0801cf_21 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e5747f0801cf_21 .day 29, check_e5747f0801cf_21 .day 30, check_e5747f0801cf_21 .day 31, check_e5747f0801cf_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第二十三条　筹备组由业主代表、建设单位代表、街道办事处、乡（镇）人民政府代表和社区居（村）民委员会代表组成。筹备组人数应当为单数，其中业主代表应当不低于筹备组人数的一半，筹备组组长由街道办事处、乡（镇）人民政府代表担任。
筹备组中业主代表的产生，由街道办事处、乡（镇）人民政府或者社区居（村）民委员会组织业主推荐。
筹备组应当自成立之日起七日内，将成员名单在物业管理区域内公告。业主对筹备组成员有异议的，由街道办事处、乡（镇）人民政府协调解决。
日数余量 · 「自成立之日起七日内」
-/
def check_e5747f0801cf_23 := remaining .day 7
theorem rule_e5747f0801cf_23 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e5747f0801cf_23 .day 6, check_e5747f0801cf_23 .day 7, check_e5747f0801cf_23 .day 8, check_e5747f0801cf_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第二十八条　业主委员会不按照规定组织召开业主大会会议的，街道办事处、乡（镇）人民政府应当责令业主委员会限期组织召开；业主委员会逾期仍不组织召开的，业主可以请求街道办事处、乡（镇）人民政府组织召开；街道办事处、乡（镇）人民政府应当在接到请求之日起十日内通知业主，并在三十日内组织召开。
日数余量 · 「三十日内」
-/
def check_e5747f0801cf_28 := remaining .day 30
theorem rule_e5747f0801cf_28 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e5747f0801cf_28 .day 29, check_e5747f0801cf_28 .day 30, check_e5747f0801cf_28 .day 31, check_e5747f0801cf_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第三十三条　业主委员会应当自选举产生之日起三十日内，持以下资料向物业所在地县级人民政府房地产行政主管部门和街道办事处、乡（镇）人民政府备案：
（一）业主大会成立和业主委员会选举情况的报告；
（二）业主大会决议；
（三）管理规约、业主大会议事规则；
（四）业主委员会委员名单；
（五）其他必要资料。
业主委员会持备案证明向公安机关申请刻制业主大会印章和业主委员会印章。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_e5747f0801cf_33 := remaining .day 30
theorem rule_e5747f0801cf_33 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e5747f0801cf_33 .day 29, check_e5747f0801cf_33 .day 30, check_e5747f0801cf_33 .day 31, check_e5747f0801cf_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第三十六条　业主委员会委员有下列情形之一的，由业主委员会三分之一以上委员或者百分之二十以上的业主提议，业主大会或者业主委员会根据业主大会的授权，决定是否终止其委员资格：
（一）以书面方式提出辞职请求的；
（二）不履行业主委员会委员职责和业主义务的；
（三）利用委员资格谋取私利的；
（四）侵害他人合法权益的；
（五）因其他原因不宜担任业主委员会委员的。
任一情形 · 「业主委员会委员有下列情形之一的，由业主委员会三分之一以上委员或者百分之二十以上的业主提议，业主大会或者业主委员会根据业主大会的授权，决定是否终止其委员资格：」
-/
def check_e5747f0801cf_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e5747f0801cf_36 (x1 x2 x3 x4 x5 : Bool) :
    check_e5747f0801cf_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e5747f0801cf_36, and_assoc]
example : (check_e5747f0801cf_36 false false false false false, check_e5747f0801cf_36 false false false false true, check_e5747f0801cf_36 true false false false false) =
    (false, true, true) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第三十七条　业主委员会委员有下列情形之一的，其委员职务自行终止：
（一）不再具备业主身份的；
（二）丧失履行职责能力的；
（三）任职期间被追究刑事责任的；
（四）法律、法规以及管理规约规定的其他情形。
任一情形 · 「业主委员会委员有下列情形之一的，其委员职务自行终止：」
-/
def check_e5747f0801cf_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e5747f0801cf_37 (x1 x2 x3 x4 : Bool) :
    check_e5747f0801cf_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e5747f0801cf_37, and_assoc]
example : (check_e5747f0801cf_37 false false false false, check_e5747f0801cf_37 false false false true, check_e5747f0801cf_37 true false false false) =
    (false, true, true) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第四十条　业主委员会应当自任期届满之日起十日内，将其保管的档案资料、印章及其他属于全体业主所有的财物，移交新一届业主委员会。拒不移交的，可以请求物业所在地街道办事处、乡（镇）人民政府督促移交，物业所在地公安机关应当予以协助。
业主委员会委员资格在任期内终止的，应当自终止之日起三日内将其保管的前款所列财物移交给业主委员会。
日数余量 · 「自任期届满之日起十日内」
-/
def check_e5747f0801cf_40 := remaining .day 10
theorem rule_e5747f0801cf_40 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e5747f0801cf_40 .day 9, check_e5747f0801cf_40 .day 10, check_e5747f0801cf_40 .day 11, check_e5747f0801cf_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第四十七条　物业服务企业应当自物业交接后三十日内，持下列资料向物业所在地县级人民政府房地产行政主管部门办理备案手续：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验记录；
（六）交接记录；
（七）其他与承接查验有关的资料。
物业服务企业应当将物业承接查验备案情况书面告知业主。
日数余量 · 「三十日内」
-/
def check_e5747f0801cf_47 := remaining .day 30
theorem rule_e5747f0801cf_47 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e5747f0801cf_47 .day 29, check_e5747f0801cf_47 .day 30, check_e5747f0801cf_47 .day 31, check_e5747f0801cf_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第四十八条　物业服务企业应当将承接查验有关的文件、资料和记录建立档案，并妥善保管。
物业承接查验档案属于全体业主所有。前期物业服务合同终止，业主大会选聘新的物业服务企业的，原物业服务企业应当在前期物业服务合同终止之日起十日内，向业主委员会移交物业承接查验档案。
日数余量 · 「十日内」
-/
def check_e5747f0801cf_48 := remaining .day 10
theorem rule_e5747f0801cf_48 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e5747f0801cf_48 .day 9, check_e5747f0801cf_48 .day 10, check_e5747f0801cf_48 .day 11, check_e5747f0801cf_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第五十一条　业主委员会应当与业主大会选聘的物业服务企业订立书面的物业服务合同。
物业服务合同应当对物业管理事项、服务标准、服务费用、双方的权利义务、物业服务用房、专项维修资金的管理与使用、合同期限、违约责任等内容进行约定。
物业服务合同应当对物业服务企业在有关业主、物业使用人人身、财产安全防范方面的义务和责任作出约定。
物业服务企业应当自物业服务合同签订之日起十五日内，将物业服务合同报县级人民政府房地产行政主管部门和街道办事处、乡（镇）人民政府备案。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_e5747f0801cf_51 := remaining .day 15
theorem rule_e5747f0801cf_51 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e5747f0801cf_51 .day 14, check_e5747f0801cf_51 .day 15, check_e5747f0801cf_51 .day 16, check_e5747f0801cf_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第六十条　物业服务企业应当自物业合同终止之日起十五日内，向业主委员会履行下列交接义务：
（一）移交物业服务用房等共有部分及其附属设施设备；
（二）移交本条例第四十六条规定的资料；
（三）移交物业档案、维修和保养物业形成的技术资料及保养记录；
（四）结清预收、代收和预付、代付的有关费用；
（五）法律、法规规定和物业服务合同约定的其他事项。
物业服务企业未办理退出交接手续，不得擅自撤离物业管理区域、停止物业服务；不得损坏、隐匿、销毁有关资料和财物。
日数余量 · 「自物业合同终止之日起十五日内」
-/
def check_e5747f0801cf_60 := remaining .day 15
theorem rule_e5747f0801cf_60 (used : Nat) :
    (∃ r : Int, check_e5747f0801cf_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e5747f0801cf_60 .day 14, check_e5747f0801cf_60 .day 15, check_e5747f0801cf_60 .day 16, check_e5747f0801cf_60 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第七十八条　建设单位有下列行为之一的，由县级以上人民政府房地产行政主管部门予以处罚：
（一）违反本条例第十二条规定，未按照要求配置物业服务用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
（二）违反本条例第四十二条规定，未通过招投标方式选聘物业服务企业或者未经批准擅自采用协议方式选聘物业服务企业的，责令限期改正，给予警告，可以并处十万元以下罚款。
（三）违反本条例第七十四条规定，在保修期内未按国家规定履行保修责任的，责令限期改正；逾期未改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e5747f0801cf_78 := inBand 10000000 50000000
theorem rule_e5747f0801cf_78 (fen : Nat) :
    check_e5747f0801cf_78 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e5747f0801cf_78 9999999, check_e5747f0801cf_78 10000000, check_e5747f0801cf_78 50000000, check_e5747f0801cf_78 50000001) =
    (false, true, true, false) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第七十九条　物业服务企业有下列行为之一的，由县级以上人民政府房地产行政主管部门予以处罚：
（一）违反本条例第四十四条规定，承接物业未进行查验的，责令限期改正，并记入物业服务企业信用档案。
（二）违反本条例第四十七条、第四十九条、第五十一条规定，未按照规定进行备案的，责令限期改正；逾期未改正的，处二千元以上五千元以下罚款。
（三）违反本条例第五十六条规定，未按规定公示有关物业管理事项的，责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
（四）违反本条例第五十七条规定，未能履行物业服务合同的约定，减少物业服务内容、降低物业服务质量和标准的，责令限期改正，逾期未改正的，降低其等级，并记入物业服务企业信用档案；采取中断供水、供电、供气、供热等方式限制或者变相限制专业服务的，责令限期改正，逾期未改正的，处五千元以上二万元以下罚款；造成损失的，承担赔偿责任。
（五）违反本条例第六十条规定，被解聘的物业服务企业未履行交接义务擅自撤离物业管理区域、停止物业服务的，责令限期改正，逾期未改正的，处一万元以上五万元以下罚款；损坏、隐匿、销毁有关资料和财物的，责令限期改正，逾期未改正的，处一万元以上五万元以下罚款；造成损失的，承担赔偿责任。
（六）违反本条例第七十条第二款规定，未按照要求公布经营所得收益收支情况的，责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e5747f0801cf_79 := inBand 200000 500000
theorem rule_e5747f0801cf_79 (fen : Nat) :
    check_e5747f0801cf_79 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e5747f0801cf_79 199999, check_e5747f0801cf_79 200000, check_e5747f0801cf_79 500000, check_e5747f0801cf_79 500001) =
    (false, true, true, false) := by decide

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文
第六十六条　违反本条例规定，排放污染物的企业事业单位和其他生产经营者未建立环境管理台账记录制度，或者未按照排污许可证规定记录的，由县级以上人民政府生态环境主管部门责令改正，处每次五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_d11045ed66cf_66 := inBand 500000 2000000
theorem rule_d11045ed66cf_66 (fen : Nat) :
    check_d11045ed66cf_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d11045ed66cf_66 499999, check_d11045ed66cf_66 500000, check_d11045ed66cf_66 2000000, check_d11045ed66cf_66 2000001) =
    (false, true, true, false) := by decide

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文
第六十七条　违反本条例规定，随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由县级以上人民政府环境卫生主管部门责令改正，没收违法所得，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_d11045ed66cf_67 := inBand 5000000 50000000
theorem rule_d11045ed66cf_67 (fen : Nat) :
    check_d11045ed66cf_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d11045ed66cf_67 4999999, check_d11045ed66cf_67 5000000, check_d11045ed66cf_67 50000000, check_d11045ed66cf_67 50000001) =
    (false, true, true, false) := by decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文
第二十九条　在电信设施安全保护范围内禁止下列行为：
（一）采石、挖沙、挖沟、取土、钻探；
（二）倾倒或者堆放垃圾、草垛、土堆及建筑用料，烧荒、焚烧物品；
（三）搭建附属物，设置水池（窖）、粪池、牲畜圈、沼气池；
（四）爆破，倾倒或者堆放易燃易爆、腐蚀性、有毒有害等物品；
（五）其他危害电信设施的行为。
禁止行为 · 「在电信设施安全保护范围内禁止下列行为：」
-/
def check_78c568db1442_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_78c568db1442_29 (x1 x2 x3 x4 x5 : Bool) :
    check_78c568db1442_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_78c568db1442_29, and_assoc]
example : (check_78c568db1442_29 false false false false false, check_78c568db1442_29 false false false false true, check_78c568db1442_29 true false false false false) =
    (false, true, true) := by decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文
第三十六条　违反本条例规定，电信业务经营者将未经验收或者验收不合格的电信设施接入公用电信网络的，由省电信管理机构责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_78c568db1442_36 := inBand 1000000 10000000
theorem rule_78c568db1442_36 (fen : Nat) :
    check_78c568db1442_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_78c568db1442_36 999999, check_78c568db1442_36 1000000, check_78c568db1442_36 10000000, check_78c568db1442_36 10000001) =
    (false, true, true, false) := by decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文
第三十八条　违反本条例规定，有下列情形之一的，由省电信管理机构按照下列规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）在电信设施安全保护范围内采石、挖沙、挖沟、取土、钻探的，责令改正；拒不改正的，处五千元以上五万元以下罚款。
（二）在电信设施安全保护范围内倾倒或者堆放垃圾、草垛、土堆、建筑用料，烧荒、焚烧物品，搭建附属物，设置水池（窖）、粪池、牲畜圈、沼气池的，责令改正；拒不改正的，处二千元以上一万元以下罚款。
（三）在电信设施安全保护范围内爆破，倾倒或者堆放易燃易爆、腐蚀性、有毒有害等物品的，责令改正；拒不改正的，处一万元以上十万元以下罚款。
（四）向电信设施射击或者抛掷物体的，责令改正；拒不改正的，处一千元以上五千元以下罚款。
（五）在电信设施上附挂物体、攀附农作物、拴系牲畜、摇晃拉线、攀爬杆塔的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_78c568db1442_38 := inBand 500000 5000000
theorem rule_78c568db1442_38 (fen : Nat) :
    check_78c568db1442_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_78c568db1442_38 499999, check_78c568db1442_38 500000, check_78c568db1442_38 5000000, check_78c568db1442_38 5000001) =
    (false, true, true, false) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第十四条　电梯安装、改造、修理施工单位应当按照法律法规以及安全技术规范的要求进行施工，并在竣工验收后三十日内将监督检验报告、施工过程记录、重大技术问题处理文件等技术资料移交给电梯所有权人或者其委托的使用管理人。
电梯安装、改造、修理工程经监督检验合格并竣工验收后，电梯施工单位将电梯钥匙以及技术资料移交给电梯所有权人或者其委托的使用管理人的，即为交付使用。在交付使用前，电梯施工单位应当采取措施防止电梯被他人使用。
日数余量 · 「三十日内」
-/
def check_f59bb485620d_14 := remaining .day 30
theorem rule_f59bb485620d_14 (used : Nat) :
    (∃ r : Int, check_f59bb485620d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f59bb485620d_14 .day 29, check_f59bb485620d_14 .day 30, check_f59bb485620d_14 .day 31, check_f59bb485620d_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第二十六条　电梯的维护保养单位应当在维护保养中严格执行安全技术规范的要求，保证其维护保养的电梯的安全性能，负责落实现场安全防护措施，保证施工安全，并遵守下列规定：
（一）及时公示电梯的维护保养项目、内容、周期以及维护保养质量目标等信息；
（二）不得将电梯维护保养业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包；
（三）在签订电梯维护保养合同之日起五个工作日内，将相关信息上传至特种设备安全监管平台；
（四）无法消除电梯故障、事故隐患的，及时书面通知电梯使用单位停止使用电梯，采取围蔽、警示等安全防护措施，防止意外发生，并联系电梯制造单位进行技术指导；
（五）实施维护保养工作时现场作业人员不得少于两人，并做好自身安全防护；
（六）合理设置维保站点，实行二十四小时值班，接到电梯困人故障通知后，主城区抵达时间不超过三十分钟，主城区以外区域一般不超过六十分钟，并采取应急措施实施现场救援；
（七）法律、法规和安全技术规范规定的其他职责。
工作日数余量 · 「五个工作日内」
-/
def check_f59bb485620d_26 := remaining .workday 5
theorem rule_f59bb485620d_26 (used : Nat) :
    (∃ r : Int, check_f59bb485620d_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f59bb485620d_26 .workday 4, check_f59bb485620d_26 .workday 5, check_f59bb485620d_26 .workday 6, check_f59bb485620d_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第四十四条　违反本条例规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）公众聚集场所的电梯和居民住宅新安装的电梯，未设置视频监控设施的；
（二）公众聚集场所的电梯和居民住宅新安装的电梯，未按照规定配置双回路供电系统、备用电源或者电梯应急平层装置的；
（三）电梯制造单位对新安装的乘客电梯未配备具有运行参数采集和网络远程传输功能监测装置的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f59bb485620d_44 := inBand 1000000 3000000
theorem rule_f59bb485620d_44 (fen : Nat) :
    check_f59bb485620d_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f59bb485620d_44 999999, check_f59bb485620d_44 1000000, check_f59bb485620d_44 3000000, check_f59bb485620d_44 3000001) =
    (false, true, true, false) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第四十五条　电梯使用单位违反本条例规定，有下列行为之一的，由县级以上人民政府市场监督管理部门依照下列规定给予处罚：
（一）未保证视频监控设施正常运行或者视频信息保存日期未满三十日的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；
（二）委托未取得相应许可的单位实施电梯改造、修理和维护保养的，责令限期改正，并处一万元以上三万元以下罚款；
（三）未保证紧急报警装置有效使用的，责令限期改正；逾期未改正的，处二千元以上一万元以下罚款；
（四）接到乘客被困电梯轿厢报告后，未按照规定通知电梯维护保养单位或者专业救援队伍实施救援的，处二千元以上一万元以下罚款；
（五）自行购买的电梯零部件，其质量和安全性能不符合安全技术规范和标准的，责令限期改正，并处一万元以上三万元以下罚款。
任一情形 · 「电梯使用单位违反本条例规定，有下列行为之一的，由县级以上人民政府市场监督管理部门依照下列规定给予处罚：」
-/
def check_f59bb485620d_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f59bb485620d_45 (x1 x2 x3 x4 x5 : Bool) :
    check_f59bb485620d_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f59bb485620d_45, and_assoc]
example : (check_f59bb485620d_45 false false false false false, check_f59bb485620d_45 false false false false true, check_f59bb485620d_45 true false false false false) =
    (false, true, true) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第四十七条　电梯维护保养单位违反本条例规定，有下列行为之一的，由县级以上人民政府市场监督管理部门依照下列规定给予处罚：
（一）将电梯维护保养业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包的，责令限期改正，并处二万元以上五万元以下罚款；情节严重的，责令停产停业；
（二）签订电梯维护保养合同后，未按照规定将相关信息上传至特种设备安全监管平台的，责令限期改正；逾期未改正的，处一千元以上三千元以下罚款；
（三）实施维护保养工作时现场作业人员少于两人的，责令停止违法行为，并处一万元以上三万元以下罚款；
（四）电梯维护保养单位跨市（州）从事电梯维护保养业务，未在业务所在地设置固定办公场所的，或者未配备与电梯维护保养业务相适应的专业人员和仪器设备的，责令限期改正，并处二万元以上五万元以下罚款；情节严重的，责令停产停业；
（五）电梯维护保养单位跨市（州）从事电梯维护保养业务，未书面告知业务所在地市（州）人民政府市场监督管理部门的，责令限期改正，并处一万元以上三万元以下罚款。
任一情形 · 「电梯维护保养单位违反本条例规定，有下列行为之一的，由县级以上人民政府市场监督管理部门依照下列规定给予处罚：」
-/
def check_f59bb485620d_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f59bb485620d_47 (x1 x2 x3 x4 x5 : Bool) :
    check_f59bb485620d_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f59bb485620d_47, and_assoc]
example : (check_f59bb485620d_47 false false false false false, check_f59bb485620d_47 false false false false true, check_f59bb485620d_47 true false false false false) =
    (false, true, true) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第四十八条　违反本条例规定，电梯制造、维护保养单位通过更改软件程序、设定密码等方式设置技术障碍的，由县级以上人民政府市场监督管理部门责令限期改正，并处二万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f59bb485620d_48 := inBand 2000000 5000000
theorem rule_f59bb485620d_48 (fen : Nat) :
    check_f59bb485620d_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f59bb485620d_48 1999999, check_f59bb485620d_48 2000000, check_f59bb485620d_48 5000000, check_f59bb485620d_48 5000001) =
    (false, true, true, false) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第四十九条　违反本条例规定，电梯检验检测机构未按照要求及时上传检验检测数据的，由县级以上人民政府市场监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f59bb485620d_49 := inBand 1000000 3000000
theorem rule_f59bb485620d_49 (fen : Nat) :
    check_f59bb485620d_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f59bb485620d_49 999999, check_f59bb485620d_49 1000000, check_f59bb485620d_49 3000000, check_f59bb485620d_49 3000001) =
    (false, true, true, false) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第十条　在边远和交通不便的农村牧区，可以设置仅限于供应本地市场畜禽产品的小型畜禽定点屠宰点。
小型畜禽定点屠宰点应当具备下列条件：
（一）有符合环境保护、卫生健康和动物防疫要求的屠宰场所；
（二）有依法取得健康证明的屠宰技术人员；
（三）有经考核合格的专（兼）职兽医卫生检验人员；
（四）法律法规规定的其他条件。
全部条件 · 「小型畜禽定点屠宰点应当具备下列条件：」
-/
def check_0c10d2f0eeb1_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_0c10d2f0eeb1_10 (x1 x2 x3 x4 : Bool) :
    check_0c10d2f0eeb1_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_0c10d2f0eeb1_10, and_assoc]
example : (check_0c10d2f0eeb1_10 true true true true, check_0c10d2f0eeb1_10 true true true false, check_0c10d2f0eeb1_10 false true true true) =
    (true, false, false) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第三十条　违反本条例规定，畜禽定点屠宰厂（场）点屠宰注水、注入其他物质的畜禽的，由县级以上人民政府农业农村主管部门责令停业整顿，没收注水、注入其他物质的畜禽、畜禽产品以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；情节严重的，由市（州）人民政府吊销畜禽定点屠宰证书。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0c10d2f0eeb1_30 := inBand 5000000 10000000
theorem rule_0c10d2f0eeb1_30 (fen : Nat) :
    check_0c10d2f0eeb1_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0c10d2f0eeb1_30 4999999, check_0c10d2f0eeb1_30 5000000, check_0c10d2f0eeb1_30 10000000, check_0c10d2f0eeb1_30 10000001) =
    (false, true, true, false) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第三十一条　违反本条例规定，畜禽定点屠宰厂（场）点未按照规定建立并执行畜禽以及畜禽产品进出厂（场）点查验登记制度，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，由市（州）人民政府吊销畜禽定点屠宰证书。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_0c10d2f0eeb1_31 := inBand 500000 5000000
theorem rule_0c10d2f0eeb1_31 (fen : Nat) :
    check_0c10d2f0eeb1_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0c10d2f0eeb1_31 499999, check_0c10d2f0eeb1_31 500000, check_0c10d2f0eeb1_31 5000000, check_0c10d2f0eeb1_31 5000001) =
    (false, true, true, false) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第三十二条　违反本条例规定，畜禽定点屠宰厂（场）点将未经肉品品质检验或者经检验不合格的畜禽产品出厂（场）点的，由县级以上人民政府农业农村主管部门责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；情节严重的，由市（州）人民政府吊销畜禽定点屠宰证书，并可以由公安机关依照《中华人民共和国食品安全法》的规定，对其直接负责的主管人员和其他直接责任人员予以处罚。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_0c10d2f0eeb1_32 := inBand 10000000 15000000
theorem rule_0c10d2f0eeb1_32 (fen : Nat) :
    check_0c10d2f0eeb1_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_0c10d2f0eeb1_32 9999999, check_0c10d2f0eeb1_32 10000000, check_0c10d2f0eeb1_32 15000000, check_0c10d2f0eeb1_32 15000001) =
    (false, true, true, false) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第三十三条　违反本条例规定，未在出厂（场）点的种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等肉品上加盖专用检验标识，或者未在肉品品质检验合格证上标明相关信息的，由县级以上人民政府农业农村主管部门责令改正，并处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_0c10d2f0eeb1_33 := inBand 500000 1000000
theorem rule_0c10d2f0eeb1_33 (fen : Nat) :
    check_0c10d2f0eeb1_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0c10d2f0eeb1_33 499999, check_0c10d2f0eeb1_33 500000, check_0c10d2f0eeb1_33 1000000, check_0c10d2f0eeb1_33 1000001) =
    (false, true, true, false) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第三十四条　违反本条例规定，畜禽定点屠宰厂（场）点以及其他任何单位和个人对畜禽、畜禽产品注水或者注入其他物质的，由县级以上人民政府农业农村主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。注入其他物质的，还可以由公安机关依照《中华人民共和国食品安全法》的规定，对其直接负责的主管人员和其他直接责任人员予以处罚。
畜禽定点屠宰厂（场）点对畜禽、畜禽产品注水或者注入其他物质的，除依照前款的规定处罚外，还应当由县级以上人民政府农业农村主管部门责令停业整顿；情节严重的，由市（州）人民政府吊销畜禽定点屠宰证书。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0c10d2f0eeb1_34 := inBand 5000000 10000000
theorem rule_0c10d2f0eeb1_34 (fen : Nat) :
    check_0c10d2f0eeb1_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0c10d2f0eeb1_34 4999999, check_0c10d2f0eeb1_34 5000000, check_0c10d2f0eeb1_34 10000000, check_0c10d2f0eeb1_34 10000001) =
    (false, true, true, false) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第三十五条　违反本条例规定，为未经定点违法从事畜禽屠宰活动的单位或者个人提供屠宰场所以及畜禽产品储存设施，或者为畜禽以及畜禽产品注水、注入其他物质的单位或者个人提供场所的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0c10d2f0eeb1_35 := inBand 5000000 10000000
theorem rule_0c10d2f0eeb1_35 (fen : Nat) :
    check_0c10d2f0eeb1_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0c10d2f0eeb1_35 4999999, check_0c10d2f0eeb1_35 5000000, check_0c10d2f0eeb1_35 10000000, check_0c10d2f0eeb1_35 10000001) =
    (false, true, true, false) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第十四条　省人民政府地质矿产主管部门自受理探矿权申请之日起四十日内，应当征求勘查项目所在地的州（地、市）人民政府地质矿产主管部门的意见，并作出准予登记或者不准予登记的决定。准予登记的，探矿权申请人应当自收到通知之日起三十日内到审批发证机关按规定缴纳探矿权使用费和国家出资勘查形成的探矿权价款或者办理减缴、免缴手续，进行登记并领取勘查许可证，成为探矿权人；不准予登记的，审批发证机关应当向探矿权申请人书面说明理由。
日数余量 · 「自受理探矿权申请之日起四十日内」
-/
def check_06a1ef19c08b_14 := remaining .day 40
theorem rule_06a1ef19c08b_14 (used : Nat) :
    (∃ r : Int, check_06a1ef19c08b_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_06a1ef19c08b_14 .day 39, check_06a1ef19c08b_14 .day 40, check_06a1ef19c08b_14 .day 41, check_06a1ef19c08b_14 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第二十条　有下列情形之一的，探矿权人应当在勘查许可证有效期内，向原审批发证机关申请办理变更登记：
（一）扩大或者缩小勘查区块范围的；
（二）改变勘查对象的；
（三）经依法批准转让探矿权的；
（四）探矿权人改变名称或者地址的；
探矿权延续登记和变更登记，其勘查年度、探矿权使用费和最低勘查投入连续计算。
任一情形 · 「有下列情形之一的，探矿权人应当在勘查许可证有效期内，向原审批发证机关申请办理变更登记：」
-/
def check_06a1ef19c08b_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_06a1ef19c08b_20 (x1 x2 x3 x4 : Bool) :
    check_06a1ef19c08b_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_06a1ef19c08b_20, and_assoc]
example : (check_06a1ef19c08b_20 false false false false, check_06a1ef19c08b_20 false false false true, check_06a1ef19c08b_20 true false false false) =
    (false, true, true) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第二十一条　探矿权人因故撤销勘查项目、完成勘查工作或者申请采矿权，以及勘查许可证有效期届满，不办理延续登记或者不申请保留探矿权的，应当在勘查许可证有效期限内向原审批发证机关报告，并按照规定报送有关资料，办理勘查许可证注销登记手续。
勘查许可证自注销之日起九十日内，原探矿权人不得申请已经注销区块范围内的探矿权。
日数余量 · 「自注销之日起九十日内」
-/
def check_06a1ef19c08b_21 := remaining .day 90
theorem rule_06a1ef19c08b_21 (used : Nat) :
    (∃ r : Int, check_06a1ef19c08b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_06a1ef19c08b_21 .day 89, check_06a1ef19c08b_21 .day 90, check_06a1ef19c08b_21 .day 91, check_06a1ef19c08b_21 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第二十四条　开采下列矿产资源，由省人民政府地质矿产主管部门审批登记，颁发采矿许可证：
（一）国务院《矿产资源开采登记管理办法》第三条第一款、第二款规定以外的矿产储量规模中型以上的矿产资源；
（二）国务院地质矿产主管部门授权省人民政府地质矿产主管部门审批发证的矿产资源；
（三）锂、硼、汞、冰洲石、宝石、玉石、水晶；
（四）由省人民政府授权审批的其他矿种。
由省人民政府地质矿产主管部门审批的部分矿产，可以委托矿产资源所在地的州（地、市）人民政府地质矿产主管部门审批登记，颁发采矿许可证。
县级人民政府地质矿产主管部门审批登记前两款规定以外的其他可供开采的矿产储量规模为小型、零星分散的矿产资源和只能用作普通建筑材料的砂、石、粘土。
矿区范围跨县级以上行政区域的，由共同的上一级地质矿产主管部门审批登记，颁发采矿许可证。
个人自用采挖少量砂、石、粘土的，可以不办理采矿许可证。
县级人民政府地质矿产主管部门审批发证后，应在十五日内分别向省、州（地、市）人民政府地质矿产主管部门备案；州（地、市）人民政府地质矿产主管部门审批发证后，应当在十日内向省人民政府地质矿产主管部门备案。
日数余量 · 「十五日内」
-/
def check_06a1ef19c08b_24 := remaining .day 15
theorem rule_06a1ef19c08b_24 (used : Nat) :
    (∃ r : Int, check_06a1ef19c08b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_06a1ef19c08b_24 .day 14, check_06a1ef19c08b_24 .day 15, check_06a1ef19c08b_24 .day 16, check_06a1ef19c08b_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第三十三条　地质矿产主管部门自受理采矿权申请之日起四十日内，应当征求矿产资源所在地下一级地质矿产主管部门的意见，并作出准予登记或者不准予登记的决定。准予登记的，采矿权申请人应当自收到通知之日起三十日内，到审批发证机关按规定缴纳采矿权使用费和国家出资勘查形成的采矿权价款或者依法办理减缴、免缴手续，进行登记并领取采矿许可证，成为采矿权人；不准予登记的，审批发证机关应当向采矿权申请人书面说明理由。
地质矿产主管部门应当自颁发采矿许可证之日起十日内，通知矿区范围所在地的有关县级人民政府地质矿产主管部门，并向上级地质矿产主管部门备案。
日数余量 · 「自受理采矿权申请之日起四十日内」
-/
def check_06a1ef19c08b_33 := remaining .day 40
theorem rule_06a1ef19c08b_33 (used : Nat) :
    (∃ r : Int, check_06a1ef19c08b_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_06a1ef19c08b_33 .day 39, check_06a1ef19c08b_33 .day 40, check_06a1ef19c08b_33 .day 41, check_06a1ef19c08b_33 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第四十二条　转让探矿权，应当具备下列条件：
（一）自颁发勘查许可证之日起满二年，或者在勘查作业区内发现可供进一步勘查或者开采的矿产资源；
（二）完成规定的最低勘查投入；
（三）探矿权属无争议；
（四）按照国家规定已经缴纳探矿权使用费、探矿权价款；
（五）国务院地质矿产主管部门规定的其他条件。
全部条件 · 「转让探矿权，应当具备下列条件：」
-/
def check_06a1ef19c08b_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_06a1ef19c08b_42 (x1 x2 x3 x4 x5 : Bool) :
    check_06a1ef19c08b_42 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_06a1ef19c08b_42, and_assoc]
example : (check_06a1ef19c08b_42 true true true true true, check_06a1ef19c08b_42 true true true true false, check_06a1ef19c08b_42 false true true true true) =
    (true, false, false) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第三十五条　县级以上人民政府卫生健康主管部门应当会同公安、市场监管、医疗保障等部门，合理布局、科学设置戒毒药物维持治疗机构和延伸服务点，方便吸毒人员就近治疗。
符合参加戒毒药物维持治疗条件的戒毒人员，由本人向戒毒药物维持治疗机构提出申请并经登记后，可以参加戒毒药物维持治疗，自觉接受吸毒检测和其他相关医学检测。
戒毒药物维持治疗机构应当将参加戒毒药物维持治疗人员的个人信息，自登记之日起五日内报治疗机构所在地县级人民政府公安机关备案。
日数余量 · 「自登记之日起五日内」
-/
def check_dc3f6704bba5_35 := remaining .day 5
theorem rule_dc3f6704bba5_35 (used : Nat) :
    (∃ r : Int, check_dc3f6704bba5_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_dc3f6704bba5_35 .day 4, check_dc3f6704bba5_35 .day 5, check_dc3f6704bba5_35 .day 6, check_dc3f6704bba5_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第三十九条　对吸毒成瘾人员，县级、市（州）级人民政府公安机关可以责令其接受社区戒毒，出具责令社区戒毒决定书，于二十四小时内送达本人及其家属，并在三日内通知社区戒毒执行地的乡（镇）人民政府、街道办事处。
戒毒人员应当在户籍所在地接受社区戒毒；在户籍所在地以外的现居住地有固定住所的，可以在现居住地接受社区戒毒。
日数余量 · 「三日内」
-/
def check_dc3f6704bba5_39 := remaining .day 3
theorem rule_dc3f6704bba5_39 (used : Nat) :
    (∃ r : Int, check_dc3f6704bba5_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_dc3f6704bba5_39 .day 2, check_dc3f6704bba5_39 .day 3, check_dc3f6704bba5_39 .day 4, check_dc3f6704bba5_39 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第四十九条　对于被解除强制隔离戒毒的人员，强制隔离戒毒决定机关可以责令其接受社区康复。强制隔离戒毒决定机关应当出具社区康复决定书，于二十四小时内送达本人及其家属，并在三日内通知社区康复执行地乡（镇）人民政府、街道办事处。
被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议，并再次吸食、注射毒品的，县级、市（州）级公安机关依法对其作出强制隔离戒毒决定，强制隔离戒毒不得提前解除。
日数余量 · 「三日内」
-/
def check_dc3f6704bba5_49 := remaining .day 3
theorem rule_dc3f6704bba5_49 (used : Nat) :
    (∃ r : Int, check_dc3f6704bba5_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_dc3f6704bba5_49 .day 2, check_dc3f6704bba5_49 .day 3, check_dc3f6704bba5_49 .day 4, check_dc3f6704bba5_49 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第五十四条　违反本条例规定，旅馆、洗浴、会所、茶馆、酒吧、歌舞厅、网吧等服务和娱乐场所未在其经营场所显著位置设立禁毒警示标识，公布举报方式的，由县级人民政府文化和旅游主管部门、公安机关依据法定职权责令改正，给予警告；逾期未改正的，处一千元以上一万元以下罚款；未对其场所从业人员进行禁毒宣传教育培训的，由县级人民政府文化和旅游主管部门、公安机关依据法定职权责令改正，给予警告；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_dc3f6704bba5_54 := inBand 100000 1000000
theorem rule_dc3f6704bba5_54 (fen : Nat) :
    check_dc3f6704bba5_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_dc3f6704bba5_54 99999, check_dc3f6704bba5_54 100000, check_dc3f6704bba5_54 1000000, check_dc3f6704bba5_54 1000001) =
    (false, true, true, false) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第五十五条　违反本条例规定，旅馆、洗浴、会所、茶馆、酒吧、歌舞厅、网吧等服务和娱乐场所发现有毒品违法犯罪行为或者可疑情况，未向公安机关报告的，由县级公安机关责令改正，给予警告；情节严重的，责令停业整顿一个月至三个月，可以并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_dc3f6704bba5_55 := inBand 500000 3000000
theorem rule_dc3f6704bba5_55 (fen : Nat) :
    check_dc3f6704bba5_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_dc3f6704bba5_55 499999, check_dc3f6704bba5_55 500000, check_dc3f6704bba5_55 3000000, check_dc3f6704bba5_55 3000001) =
    (false, true, true, false) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第五十六条　违反本条例规定，药品零售企业发现含麻黄碱类复方制剂超过正常医疗需求，大量、多次购买，未立即停止销售并向相关部门报告的，由市场监督管理部门给予警告，并处一万元以上五万元以下罚款。
违反本条例规定，药品生产、批发企业发现出售的含麻黄碱类复方制剂被用于非法目的，未立即停止销售并向相关部门报告的，由市场监督管理部门给予警告，并处二万元以上八万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_dc3f6704bba5_56 := inBand 1000000 5000000
theorem rule_dc3f6704bba5_56 (fen : Nat) :
    check_dc3f6704bba5_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dc3f6704bba5_56 999999, check_dc3f6704bba5_56 1000000, check_dc3f6704bba5_56 5000000, check_dc3f6704bba5_56 5000001) =
    (false, true, true, false) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第五十七条　违反本条例规定，物流、邮政、快递、仓储等单位发现托运、寄递、仓储疑似毒品或者非法托运、寄递麻醉药品、精神药品、易制毒化学品，未按规定报告的，由公安机关给予警告，并处一万元以上五万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_dc3f6704bba5_57 := inBand 1000000 5000000
theorem rule_dc3f6704bba5_57 (fen : Nat) :
    check_dc3f6704bba5_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dc3f6704bba5_57 999999, check_dc3f6704bba5_57 1000000, check_dc3f6704bba5_57 5000000, check_dc3f6704bba5_57 5000001) =
    (false, true, true, false) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第五十八条　违反本条例规定，房屋出租人、管理人、物业服务人发现房屋内有毒品违法犯罪行为或者可疑情况，未按规定报告的，由公安机关对个人处二百元以上五百元以下罚款，对单位给予警告，并处二千元以上一万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_dc3f6704bba5_58 := inBand 20000 50000
theorem rule_dc3f6704bba5_58 (fen : Nat) :
    check_dc3f6704bba5_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_dc3f6704bba5_58 19999, check_dc3f6704bba5_58 20000, check_dc3f6704bba5_58 50000, check_dc3f6704bba5_58 50001) =
    (false, true, true, false) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第五十九条　违反本条例规定，交通运输经营单位未建立驾驶人员吸毒筛查制度的，由交通运输管理部门责令改正，逾期未改正的，给予警告，并处五千元以上二万元以下罚款；交通运输经营单位发现驾驶人员有吸毒行为，未责令其停止驾驶行为并向相关部门报告的，由交通运输管理部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_dc3f6704bba5_59 := inBand 500000 2000000
theorem rule_dc3f6704bba5_59 (fen : Nat) :
    check_dc3f6704bba5_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_dc3f6704bba5_59 499999, check_dc3f6704bba5_59 500000, check_dc3f6704bba5_59 2000000, check_dc3f6704bba5_59 2000001) =
    (false, true, true, false) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第六十一条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_dc3f6704bba5_61 := reached 20211001
theorem rule_dc3f6704bba5_61 (d : Nat) (h : check_dc3f6704bba5_61 d) (later : Nat) (le : d ≤ later) :
    check_dc3f6704bba5_61 later := reached_later h le
example : ¬ check_dc3f6704bba5_61 20210930 ∧ check_dc3f6704bba5_61 20211001 := by
  unfold check_dc3f6704bba5_61 reached
  decide

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文
第五十三条　科技、税务等相关行政部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对符合条件的科技型企业、高新技术企业和创新型企业不予认定的；
（二）泄露申报认定科技型企业、高新技术企业和创新型企业的有关资料信息并造成重大不良影响的；
（三）未按规定提供有关查询、指导等服务的；
（四）对符合条件的企业未落实相关优惠待遇的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「科技、税务等相关行政部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_522700cae99f_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_522700cae99f_53 (x1 x2 x3 x4 x5 : Bool) :
    check_522700cae99f_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_522700cae99f_53, and_assoc]
example : (check_522700cae99f_53 false false false false false, check_522700cae99f_53 false false false false true, check_522700cae99f_53 true false false false false) =
    (false, true, true) := by decide

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文
第五十四条　科学技术人员有下列行为之一的，除依法承担法律责任外，由有关单位记入诚信档案，自该行为被记入档案之日起三年内取消申报科学技术项目或者科学技术奖励的资格：
（一）在科学技术成果鉴定、专业技术职务（职称）评定、重大项目咨询论证或者科学技术项目实施中弄虚作假、徇私舞弊的；
（二）剽窃、篡改、假冒他人知识产权和其他科学技术成果的；
（三）骗取科学技术项目立项和经费的；
（四）泄露国家科学技术秘密的。
任一情形 · 「科学技术人员有下列行为之一的，除依法承担法律责任外，由有关单位记入诚信档案，自该行为被记入档案之日起三年内取消申报科学技术项目或者科学技术奖励的资格：」
-/
def check_522700cae99f_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_522700cae99f_54 (x1 x2 x3 x4 : Bool) :
    check_522700cae99f_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_522700cae99f_54, and_assoc]
example : (check_522700cae99f_54 false false false false, check_522700cae99f_54 false false false true, check_522700cae99f_54 true false false false) =
    (false, true, true) := by decide

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文
第十五条　县级以上人民政府统计机构等有关部门应当对国家统计基本单位名录库中，已达到规上单位规模标准且具备报送数据条件但尚未纳入规上单位统计调查的单位发出告知书，相关单位应当自收到告知书之日起三十日内按照国家有关规定向所在地统计机构提供达到规上单位库入库规模标准的资料。
日数余量 · 「自收到告知书之日起三十日内」
-/
def check_2cfdc4feda78_15 := remaining .day 30
theorem rule_2cfdc4feda78_15 (used : Nat) :
    (∃ r : Int, check_2cfdc4feda78_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2cfdc4feda78_15 .day 29, check_2cfdc4feda78_15 .day 30, check_2cfdc4feda78_15 .day 31, check_2cfdc4feda78_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文
第五十五条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_c62b7ada4f1a_55 := reached 20251201
theorem rule_c62b7ada4f1a_55 (d : Nat) (h : check_c62b7ada4f1a_55 d) (later : Nat) (le : d ≤ later) :
    check_c62b7ada4f1a_55 later := reached_later h le
example : ¬ check_c62b7ada4f1a_55 20251130 ∧ check_c62b7ada4f1a_55 20251201 := by
  unfold check_c62b7ada4f1a_55 reached
  decide

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文
第二十一条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_5b672b06cc6b_21 := reached 20260601
theorem rule_5b672b06cc6b_21 (d : Nat) (h : check_5b672b06cc6b_21 d) (later : Nat) (le : d ≤ later) :
    check_5b672b06cc6b_21 later := reached_later h le
example : ¬ check_5b672b06cc6b_21 20260531 ∧ check_5b672b06cc6b_21 20260601 := by
  unfold check_5b672b06cc6b_21 reached
  decide

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文
第三十条　行政许可实施机关和行政许可服务平台管理机构及其工作人员违反本条例规定，有下列情形之一的，由其上级行政机关或者监察机关责令限期改正，予以通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）实施法律、行政法规、国务院决定、地方性法规或者省人民政府规章未设定的行政许可事项的；
（二）以备案、登记、年检、监制、认定、认证、审定等形式变相实施法律、行政法规、国务院决定、地方性法规或者省人民政府规章未设定的行政许可事项的；
（三）实施或者变相实施已经取消的行政许可事项的；
（四）擅自变更法定行政许可条件或者将同一行政许可事项、环节、步骤拆分实施的；
（五）要求申请人提交行政许可事项服务指南公布的申请材料之外的其他材料或者要求申请人重复提供申请材料的；
（六）要求申请人购买指定商品或者接受指定人员、组织提供有偿服务的；
（七）指定或者变相指定人员、机构开展中介服务的。
任一情形 · 「行政许可实施机关和行政许可服务平台管理机构及其工作人员违反本条例规定，有下列情形之一的，由其上级行政机关或者监察机关责令限期改正，予以通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_3b67ee5ada2f_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3b67ee5ada2f_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3b67ee5ada2f_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3b67ee5ada2f_30, and_assoc]
example : (check_3b67ee5ada2f_30 false false false false false false false, check_3b67ee5ada2f_30 false false false false false false true, check_3b67ee5ada2f_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第二十五条　邮政企业及其从业人员不得有下列行为：
（一）收寄禁止寄递或者限制寄递的邮件；
（二）擅自变更邮政普遍服务收费标准或者增加收费项目，强迫、误导用户使用高资费邮政业务；
（三）无故拒绝、拖延、中断邮政服务；
（四）违法向他人提供用户信息和用户使用邮政业务的信息；
（五）出租、出借和出售带有邮政专用标志的车辆或者利用带有邮政专用标志的车辆从事邮件运递以外的活动；
（六）冒领、扣压用户汇款或者强迫用户将汇款转为储蓄；
（七）强行搭售邮品、搭载其他服务项目及商品或者强迫订阅报刊杂志等；
（八）限定用户对信件、印刷品和包裹等邮件的资费支付方式；
（九）转让、出租、出借邮政专用品；
（十）采取抛扔、踢踹等方式野蛮分拣邮件；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_66dc5d6ff3a0_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_66dc5d6ff3a0_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_66dc5d6ff3a0_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_66dc5d6ff3a0_25, and_assoc]
example : (check_66dc5d6ff3a0_25 false false false false false false false false false false false, check_66dc5d6ff3a0_25 false false false false false false false false false false true, check_66dc5d6ff3a0_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第二十六条　在本省范围内经营快递业务的，应当依法取得快递业务经营许可，并按照许可的范围、有效期限经营。未经许可，任何单位和个人不得经营快递业务。
申请快递业务经营许可，应当向省邮政管理部门提出申请，省邮政管理部门自受理申请之日起四十五日内进行审查，作出批准或者不予批准的决定。予以批准的，颁发快递业务经营许可证；不予批准的，书面通知申请人并说明理由。
邮政管理部门审查快递业务经营许可的申请，应当考虑国家安全等因素，并征求有关部门的意见。
快递业务经营许可事项发生变更的，应当报省邮政管理部门办理许可变更手续。
日数余量 · 「自受理申请之日起四十五日内」
-/
def check_66dc5d6ff3a0_26 := remaining .day 45
theorem rule_66dc5d6ff3a0_26 (used : Nat) :
    (∃ r : Int, check_66dc5d6ff3a0_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_66dc5d6ff3a0_26 .day 44, check_66dc5d6ff3a0_26 .day 45, check_66dc5d6ff3a0_26 .day 46, check_66dc5d6ff3a0_26 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第三十条　经营快递业务的企业不得擅自中断或者停止提供快递业务。确需临时歇业或者停止经营的，应当提前十日向邮政管理部门书面报告，在营业场所或者有关媒体上公告，并按照规定及时妥善处理未投递的快件。停止经营快递业务后应当在五日内交回快递业务经营许可证。
日数余量 · 「五日内」
-/
def check_66dc5d6ff3a0_30 := remaining .day 5
theorem rule_66dc5d6ff3a0_30 (used : Nat) :
    (∃ r : Int, check_66dc5d6ff3a0_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_66dc5d6ff3a0_30 .day 4, check_66dc5d6ff3a0_30 .day 5, check_66dc5d6ff3a0_30 .day 6, check_66dc5d6ff3a0_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第三十二条　经营快递业务的企业及其从业人员不得有下列行为：
（一）收寄禁止寄递或者限制寄递的快件；
（二）相互串通操纵市场价格，损害其他经营快递业务的企业和用户的合法权益；
（三）冒用他人名称、商标标识和企业标识，扰乱市场经营秩序；
（四）违法提供从事快递服务过程中知悉的用户信息；
（五）采取抛扔、踢踹等方式野蛮分拣快件；
（六）扣留、倒卖、盗窃快件；
（七）法律、法规禁止的其他行为。
禁止行为 · 「经营快递业务的企业及其从业人员不得有下列行为：」
-/
def check_66dc5d6ff3a0_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_66dc5d6ff3a0_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_66dc5d6ff3a0_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_66dc5d6ff3a0_32, and_assoc]
example : (check_66dc5d6ff3a0_32 false false false false false false false, check_66dc5d6ff3a0_32 false false false false false false true, check_66dc5d6ff3a0_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第三十九条　任何单位和个人不得有下列行为：
（一）扰乱邮政、快递企业营业场所和邮件、快件处理场所正常秩序；
（二）冒用邮政企业、快递企业名义，或者伪造、冒用邮政和快递专用标志；
（三）妨碍邮政、快递企业从业人员收寄、运输和投递邮件、快件；
（四）非法拦截、强登、扒乘运递邮件和快件的专用车辆；
（五）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_66dc5d6ff3a0_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_66dc5d6ff3a0_39 (x1 x2 x3 x4 x5 : Bool) :
    check_66dc5d6ff3a0_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_66dc5d6ff3a0_39, and_assoc]
example : (check_66dc5d6ff3a0_39 false false false false false, check_66dc5d6ff3a0_39 false false false false true, check_66dc5d6ff3a0_39 true false false false false) =
    (false, true, true) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第四十四条　邮政企业和快递企业应当建立和完善服务质量管理制度，设置用户监督信箱、公布监督电话号码，接受社会和用户对服务质量的监督。
邮政企业和快递企业接到用户投诉，应当自接到投诉之日起十五日内，将处理结果答复用户。
用户对邮政企业、快递企业投诉处理结果不满意的，可以向邮政管理部门申诉，邮政管理部门应当自收到申诉之日起三十日内予以答复。
邮政企业、快递企业对邮政管理部门转办的用户申诉，应当及时、妥善处理，自收到转办申诉之日起十五日内向邮政管理部门答复处理结果。
日数余量 · 「自接到投诉之日起十五日内」
-/
def check_66dc5d6ff3a0_44 := remaining .day 15
theorem rule_66dc5d6ff3a0_44 (used : Nat) :
    (∃ r : Int, check_66dc5d6ff3a0_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_66dc5d6ff3a0_44 .day 14, check_66dc5d6ff3a0_44 .day 15, check_66dc5d6ff3a0_44 .day 16, check_66dc5d6ff3a0_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第五十三条　违反本条例第十八条第三款和第三十一条第一款规定，邮政企业、快递企业未按照要求公示、公布、标明有关内容的，由邮政管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_66dc5d6ff3a0_53 := inBand 200000 1000000
theorem rule_66dc5d6ff3a0_53 (fen : Nat) :
    check_66dc5d6ff3a0_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_66dc5d6ff3a0_53 199999, check_66dc5d6ff3a0_53 200000, check_66dc5d6ff3a0_53 1000000, check_66dc5d6ff3a0_53 1000001) =
    (false, true, true, false) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第五十四条　违反本条例第二十一条规定，邮政企业对具备投递邮件条件的用户不按规定时限安排投递的，由邮政管理部门责令限期改正；逾期未改正的，可以处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_66dc5d6ff3a0_54 := inBand 300000 1000000
theorem rule_66dc5d6ff3a0_54 (fen : Nat) :
    check_66dc5d6ff3a0_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_66dc5d6ff3a0_54 299999, check_66dc5d6ff3a0_54 300000, check_66dc5d6ff3a0_54 1000000, check_66dc5d6ff3a0_54 1000001) =
    (false, true, true, false) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第五十五条　违反本条例第二十五条第四项、第三十二条第四项规定，邮政企业、快递企业违法提供用户使用邮政服务或者快递服务的信息，尚不构成犯罪的，由邮政管理部门责令改正，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款；对邮政企业直接负责的主管人员和其他直接责任人员给予处分；对快递企业，可以责令停业整顿直至吊销其快递业务经营许可证。
邮政企业、快递企业从业人员有前款规定的违法行为，尚不构成犯罪的，由邮政管理部门责令改正，没收违法所得，并处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_66dc5d6ff3a0_55 := inBand 1000000 3000000
theorem rule_66dc5d6ff3a0_55 (fen : Nat) :
    check_66dc5d6ff3a0_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_66dc5d6ff3a0_55 999999, check_66dc5d6ff3a0_55 1000000, check_66dc5d6ff3a0_55 3000000, check_66dc5d6ff3a0_55 3000001) =
    (false, true, true, false) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第五十六条　违反本条例第二十六条第四款、第二十七条、第二十八条第一款、第三十七条规定，未按照要求办理许可变更手续或者未向邮政管理部门备案的，可以处三千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_66dc5d6ff3a0_56 := inBand 300000 1000000
theorem rule_66dc5d6ff3a0_56 (fen : Nat) :
    check_66dc5d6ff3a0_56 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_66dc5d6ff3a0_56 299999, check_66dc5d6ff3a0_56 300000, check_66dc5d6ff3a0_56 1000000, check_66dc5d6ff3a0_56 1000001) =
    (false, true, true, false) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第五十七条　违反本条例第三十条规定，经营快递业务的企业擅自中断或者停止提供快递服务的，由邮政管理部门责令改正；逾期未改正的，可以处三千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_66dc5d6ff3a0_57 := inBand 300000 1000000
theorem rule_66dc5d6ff3a0_57 (fen : Nat) :
    check_66dc5d6ff3a0_57 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_66dc5d6ff3a0_57 299999, check_66dc5d6ff3a0_57 300000, check_66dc5d6ff3a0_57 1000000, check_66dc5d6ff3a0_57 1000001) =
    (false, true, true, false) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第五十八条　违反本条例第二十五条第十项、第三十二条第五项规定，邮政企业、快递企业野蛮分拣邮件、快件的，由邮政管理部门责令改正，可以处三千元以上二万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_66dc5d6ff3a0_58 := inBand 300000 2000000
theorem rule_66dc5d6ff3a0_58 (fen : Nat) :
    check_66dc5d6ff3a0_58 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_66dc5d6ff3a0_58 299999, check_66dc5d6ff3a0_58 300000, check_66dc5d6ff3a0_58 2000000, check_66dc5d6ff3a0_58 2000001) =
    (false, true, true, false) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第五十九条　违反本条例第三十五条第二款、第三款规定的，由邮政管理部门责令改正；逾期未改正的，可以处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_66dc5d6ff3a0_59 := inBand 300000 1000000
theorem rule_66dc5d6ff3a0_59 (fen : Nat) :
    check_66dc5d6ff3a0_59 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_66dc5d6ff3a0_59 299999, check_66dc5d6ff3a0_59 300000, check_66dc5d6ff3a0_59 1000000, check_66dc5d6ff3a0_59 1000001) =
    (false, true, true, false) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第六十条　违反本条例第四十三条规定，未按照邮政管理部门的要求如实报告，隐匿、销毁、转移原始资料的，由邮政管理部门责令限期改正；逾期未改正的，可以处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_66dc5d6ff3a0_60 := inBand 300000 1000000
theorem rule_66dc5d6ff3a0_60 (fen : Nat) :
    check_66dc5d6ff3a0_60 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_66dc5d6ff3a0_60 299999, check_66dc5d6ff3a0_60 300000, check_66dc5d6ff3a0_60 1000000, check_66dc5d6ff3a0_60 1000001) =
    (false, true, true, false) := by decide

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文
第二十一条　违反本条例规定，人工繁育省重点保护野生动物未向县级人民政府野生动物保护主管部门备案的，由县级人民政府野生动物保护主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3080f840915f_21 := inBand 50000 200000
theorem rule_3080f840915f_21 (fen : Nat) :
    check_3080f840915f_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3080f840915f_21 49999, check_3080f840915f_21 50000, check_3080f840915f_21 200000, check_3080f840915f_21 200001) =
    (false, true, true, false) := by decide

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文
第二十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_3080f840915f_24 := reached 20260101
theorem rule_3080f840915f_24 (d : Nat) (h : check_3080f840915f_24 d) (later : Nat) (le : d ≤ later) :
    check_3080f840915f_24 later := reached_later h le
example : ¬ check_3080f840915f_24 20251231 ∧ check_3080f840915f_24 20260101 := by
  unfold check_3080f840915f_24 reached
  decide

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文
第四十七条　违反本条例规定，建设单位未按照要求建设专用地震监测台网或者未设置强震动监测设施的，由县级以上地震工作主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_53400582515a_47 := inBand 500000 5000000
theorem rule_53400582515a_47 (fen : Nat) :
    check_53400582515a_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_53400582515a_47 499999, check_53400582515a_47 500000, check_53400582515a_47 5000000, check_53400582515a_47 5000001) =
    (false, true, true, false) := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第十四条　境外组织或者个人在本省行政区域内进行非物质文化遗产调查，应当经省人民政府文化和旅游主管部门批准，并自调查结束之日起三十日内，向省人民政府文化和旅游主管部门提交调查报告和调查中取得的实物图片、资料复制件。
境外组织在本省行政区域内进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。
日数余量 · 「自调查结束之日起三十日内」
-/
def check_5c83bb455641_14 := remaining .day 30
theorem rule_5c83bb455641_14 (used : Nat) :
    (∃ r : Int, check_5c83bb455641_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5c83bb455641_14 .day 29, check_5c83bb455641_14 .day 30, check_5c83bb455641_14 .day 31, check_5c83bb455641_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第二十三条　县级以上人民政府文化和旅游主管部门应当将拟列入本级代表性项目名录的项目予以公示，征求公众意见。公示时间不得少于二十日。
公示期间，公民、法人和其他组织书面提出异议的，县级以上人民政府文化和旅游主管部门应当进行核查。经核查，认为异议成立的，应当重新组织评审；认为异议不成立的，应当自收到异议之日起二十日内书面告知异议人并说明理由。
日数余量 · 「自收到异议之日起二十日内」
-/
def check_5c83bb455641_23 := remaining .day 20
theorem rule_5c83bb455641_23 (used : Nat) :
    (∃ r : Int, check_5c83bb455641_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5c83bb455641_23 .day 19, check_5c83bb455641_23 .day 20, check_5c83bb455641_23 .day 21, check_5c83bb455641_23 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第五十二条　违反本条例规定，侵占、破坏代表性项目相关资料、实物和场所的，依法承担民事责任，并由县级以上人民政府文化和旅游主管部门给予警告或者通报批评；情节严重的，处以一万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5c83bb455641_52 := inBand 1000000 5000000
theorem rule_5c83bb455641_52 (fen : Nat) :
    check_5c83bb455641_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5c83bb455641_52 999999, check_5c83bb455641_52 1000000, check_5c83bb455641_52 5000000, check_5c83bb455641_52 5000001) =
    (false, true, true, false) := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第五十四条　违反本条例规定，以歪曲、贬损等方式使用非物质文化遗产的，由县级以上人民政府文化和旅游主管部门责令停止违法行为，给予警告或者通报批评；情节严重的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5c83bb455641_54 := inBand 1000000 5000000
theorem rule_5c83bb455641_54 (fen : Nat) :
    check_5c83bb455641_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5c83bb455641_54 999999, check_5c83bb455641_54 1000000, check_5c83bb455641_54 5000000, check_5c83bb455641_54 5000001) =
    (false, true, true, false) := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第五十六条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_5c83bb455641_56 := reached 20211201
theorem rule_5c83bb455641_56 (d : Nat) (h : check_5c83bb455641_56 d) (later : Nat) (le : d ≤ later) :
    check_5c83bb455641_56 later := reached_later h le
example : ¬ check_5c83bb455641_56 20211130 ∧ check_5c83bb455641_56 20211201 := by
  unfold check_5c83bb455641_56 reached
  decide

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文
第三十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_90d2ae39de53_35 := reached 20230101
theorem rule_90d2ae39de53_35 (d : Nat) (h : check_90d2ae39de53_35 d) (later : Nat) (le : d ≤ later) :
    check_90d2ae39de53_35 later := reached_later h le
example : ¬ check_90d2ae39de53_35 20221231 ∧ check_90d2ae39de53_35 20230101 := by
  unfold check_90d2ae39de53_35 reached
  decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第十条　申请食品小作坊许可应当具备下列条件：
（一）具有与生产经营的食品品种、数量相适应的食品原料处理和食品加工、贮存场所，并与有毒、有害场所以及其他污染源保持规定的距离；
（二）具有与生产经营的食品品种、数量相适应的食品加工、保存等设施、设备以及废弃物处理、存放等卫生防护设施；
（三）具有保证食品安全的工艺技术和管理制度；
（四）法律、法规规定的其他条件。
全部条件 · 「申请食品小作坊许可应当具备下列条件：」
-/
def check_356f829d330f_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_356f829d330f_10 (x1 x2 x3 x4 : Bool) :
    check_356f829d330f_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_356f829d330f_10, and_assoc]
example : (check_356f829d330f_10 true true true true, check_356f829d330f_10 true true true false, check_356f829d330f_10 false true true true) =
    (true, false, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第十一条　食品小作坊应当在取得营业执照之日起三十日内，向所在地县级人民政府食品安全监管部门申请食品小作坊许可，并提交下列材料：
（一）申请书；
（二）营业执照复印件；
（三）申请人身份证复印件；
（四）从业人员健康证明；
（五）生产经营食品的工艺技术、食品品种、食品原料、食品添加剂清单；
（六）生产加工场所的有权使用证明；
（七）保证食品安全的管理制度。
日数余量 · 「三十日内」
-/
def check_356f829d330f_11 := remaining .day 30
theorem rule_356f829d330f_11 (used : Nat) :
    (∃ r : Int, check_356f829d330f_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_356f829d330f_11 .day 29, check_356f829d330f_11 .day 30, check_356f829d330f_11 .day 31, check_356f829d330f_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第三十一条　食品安全监管部门应当对食品小作坊和食品摊贩生产经营的食品定期或者不定期抽样检验，对流通范围广、消费量大或者消费者反映问题多的食品，应当重点抽样检验。抽样检验结果依据有关规定向社会公布。
抽样检验样品应当委托有资质的食品检验机构进行检验。当事人对检验结果有异议的，可以在收到检验结论之日起七个工作日内向组织抽样检验的部门申请复检。复检机构不得为初检机构，复检结论为最终检验结论。
抽样检验时应当购买样品，不得收取检验费用和其他费用。
食品安全监管部门采用国家规定的快速检测方法实施抽查检测，确定有关食品不符合食品安全标准的，检测结果可以作为行政处罚和采取管理措施的依据。
工作日数余量 · 「七个工作日内」
-/
def check_356f829d330f_31 := remaining .workday 7
theorem rule_356f829d330f_31 (used : Nat) :
    (∃ r : Int, check_356f829d330f_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_356f829d330f_31 .workday 6, check_356f829d330f_31 .workday 7, check_356f829d330f_31 .workday 8, check_356f829d330f_31 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第三十四条　有下列情形之一的，食品安全监管部门应当采用公告或者通知的方式，向社会发布食品安全风险提示，防范食品安全事故发生：
（一）食品安全风险监测及风险评估结果表明可能存在食品安全隐患的；
（二）日常监管巡查中发现存在食品安全隐患的；
（三）本辖区消费者投诉举报较多,可能存在食品安全隐患的。
任一情形 · 「有下列情形之一的，食品安全监管部门应当采用公告或者通知的方式，向社会发布食品安全风险提示，防范食品安全事故发生：」
-/
def check_356f829d330f_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_356f829d330f_34 (x1 x2 x3 : Bool) :
    check_356f829d330f_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_356f829d330f_34, and_assoc]
example : (check_356f829d330f_34 false false false, check_356f829d330f_34 false false true, check_356f829d330f_34 true false false) =
    (false, true, true) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第四十二条　违反本条例规定，食品小作坊有下列情形之一，从事食品生产经营活动的，由食品安全监管部门没收违法所得和违法生产经营的食品，以及直接用于违法生产经营的器具、设备、原料等物品；违法生产加工的食品货值金额不足一万元的，并处以二千元以上一万元以下的罚款；货值金额超过一万元的，并处货值金额一倍以上五倍以下的罚款：
（一）未取得食品小作坊许可证；
（二）以隐瞒有关情况或者提供虚假材料等不正当手段取得食品小作坊许可证；
（三）使用伪造、变造、出租、出借的食品小作坊许可证。
明知未取得食品小作坊许可证，仍为其提供生产经营场所的，由食品安全监管部门没收违法所得，并处以一千元以上五千元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_356f829d330f_42 := inBand 200000 1000000
theorem rule_356f829d330f_42 (fen : Nat) :
    check_356f829d330f_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_356f829d330f_42 199999, check_356f829d330f_42 200000, check_356f829d330f_42 1000000, check_356f829d330f_42 1000001) =
    (false, true, true, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第四十三条　违反本条例规定，出租、出借或者以其他形式转让食品小作坊许可证的，由食品安全监管部门没收违法所得，并处以五百元以上三千元以下罚款，由原发证部门吊销其食品小作坊许可证。
对通过骗取、变造、租借等方式取得的食品小作坊许可证，由食品安全监管部门依法予以撤销。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_356f829d330f_43 := inBand 50000 300000
theorem rule_356f829d330f_43 (fen : Nat) :
    check_356f829d330f_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_356f829d330f_43 49999, check_356f829d330f_43 50000, check_356f829d330f_43 300000, check_356f829d330f_43 300001) =
    (false, true, true, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第四十五条　违反本条例第十七条规定的，由食品安全监管部门给予警告，责令限期改正；逾期未改正的，处以一千元以上五千元以下的罚款；情节严重的，责令停产停业，直至吊销食品小作坊许可证。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_356f829d330f_45 := inBand 100000 500000
theorem rule_356f829d330f_45 (fen : Nat) :
    check_356f829d330f_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_356f829d330f_45 99999, check_356f829d330f_45 100000, check_356f829d330f_45 500000, check_356f829d330f_45 500001) =
    (false, true, true, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第四十六条　违反本条例规定，生产经营禁止食品小作坊生产加工的食品的，由食品安全监管部门没收违法所得、违法生产经营的食品和直接用于违法生产经营的器具、设备、原料等物品；违法生产加工的食品货值金额不足一万元的，并处以五千元以上五万元以下的罚款；货值金额超过一万元的，并处货值金额五倍以上十倍以下的罚款；情节严重的，吊销食品小作坊许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_356f829d330f_46 := inBand 500000 5000000
theorem rule_356f829d330f_46 (fen : Nat) :
    check_356f829d330f_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_356f829d330f_46 499999, check_356f829d330f_46 500000, check_356f829d330f_46 5000000, check_356f829d330f_46 5000001) =
    (false, true, true, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第四十七条　违反本条例规定，食品小作坊发现其生产经营的食品不符合食品安全标准时，不立即停止生产经营、不主动召回、不履行报告义务或者不按照规定处置不符合食品安全标准食品的，由食品安全监管部门责令改正，并处以一万元以上五万元以下的罚款；情节严重的，责令停产停业，直至吊销食品小作坊许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_356f829d330f_47 := inBand 1000000 5000000
theorem rule_356f829d330f_47 (fen : Nat) :
    check_356f829d330f_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_356f829d330f_47 999999, check_356f829d330f_47 1000000, check_356f829d330f_47 5000000, check_356f829d330f_47 5000001) =
    (false, true, true, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第四十八条　违反本条例规定，未取得食品摊贩登记卡擅自从事食品经营活动的，由食品安全监管部门责令限期改正；逾期未改正的，没收违法所得和违法经营的食品，并处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_356f829d330f_48 := inBand 20000 100000
theorem rule_356f829d330f_48 (fen : Nat) :
    check_356f829d330f_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_356f829d330f_48 19999, check_356f829d330f_48 20000, check_356f829d330f_48 100000, check_356f829d330f_48 100001) =
    (false, true, true, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第五十条　违反本条例第二十三条规定的，由食品安全监管部门给予警告，责令限期改正；逾期未改正的，没收违法所得和违法经营的食品及其原料，并处以二百元以上一千元以下的罚款；情节严重的，撤销食品摊贩登记卡。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_356f829d330f_50 := inBand 20000 100000
theorem rule_356f829d330f_50 (fen : Nat) :
    check_356f829d330f_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_356f829d330f_50 19999, check_356f829d330f_50 20000, check_356f829d330f_50 100000, check_356f829d330f_50 100001) =
    (false, true, true, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第五十三条　商场、超市、集贸市场、早（夜）市、集中经营区、展销会、美食节等开办者、组织者不履行本条例规定的义务，由食品安全监管部门给予警告，责令限期改正；逾期未改正的，处以二千元以上一万元以下的罚款；发生食品安全事故的，处以一万元以上三万元以下的罚款；使消费者合法权益受到损害的，依法承担民事责任。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_356f829d330f_53 := inBand 200000 1000000
theorem rule_356f829d330f_53 (fen : Nat) :
    check_356f829d330f_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_356f829d330f_53 199999, check_356f829d330f_53 200000, check_356f829d330f_53 1000000, check_356f829d330f_53 1000001) =
    (false, true, true, false) := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第四十条　违反本条例规定，在饮用水水源二级保护区使用农药、化肥、含磷洗涤剂的，由县级以上人民政府生态环境主管部门会同有关部门责令其停止违法行为，情节严重的，处一千元以上一万元以下的罚款。
违反本条例规定，在饮用水水源一级保护区使用农药、化肥、含磷洗涤剂的，由县级以上人民政府生态环境主管部门会同有关部门责令其停止违法行为，处五千元以上二万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_138ffd036f79_40 := inBand 100000 1000000
theorem rule_138ffd036f79_40 (fen : Nat) :
    check_138ffd036f79_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_138ffd036f79_40 99999, check_138ffd036f79_40 100000, check_138ffd036f79_40 1000000, check_138ffd036f79_40 1000001) =
    (false, true, true, false) := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第四十一条　违反本条例规定，新建、改建、扩建畜禽养殖场的，由县级以上人民政府生态环境主管部门会同有关部门责令停止违法行为，处二千元以上一万元以下的罚款。
违反本条例规定，在饮用水水源一级保护区放养畜禽的，由县级以上人民政府生态环境主管部门责令停止违法行为，可以处一千元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_138ffd036f79_41 := inBand 200000 1000000
theorem rule_138ffd036f79_41 (fen : Nat) :
    check_138ffd036f79_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_138ffd036f79_41 199999, check_138ffd036f79_41 200000, check_138ffd036f79_41 1000000, check_138ffd036f79_41 1000001) =
    (false, true, true, false) := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第四十二条　违反本条例规定，向水体倾倒生活垃圾，或者向水体排放含低放射性物质的废水、含热废水、含病原体污水的，由县级以上人民政府生态环境主管部门责令其停止违法行为，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_138ffd036f79_42 := inBand 1000000 10000000
theorem rule_138ffd036f79_42 (fen : Nat) :
    check_138ffd036f79_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_138ffd036f79_42 999999, check_138ffd036f79_42 1000000, check_138ffd036f79_42 10000000, check_138ffd036f79_42 10000001) =
    (false, true, true, false) := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第四十三条　违反本条例规定，贮存、堆放可能造成水体污染的固体废弃物和其他污染物，或者设置存放可溶性剧毒废渣等污染物场所的，由县级以上人民政府生态环境主管部门责令其停止违法行为，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_138ffd036f79_43 := inBand 1000000 5000000
theorem rule_138ffd036f79_43 (fen : Nat) :
    check_138ffd036f79_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_138ffd036f79_43 999999, check_138ffd036f79_43 1000000, check_138ffd036f79_43 5000000, check_138ffd036f79_43 5000001) =
    (false, true, true, false) := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第四十四条　违反本条例规定，从事淘金、采石、采砂、采矿活动，或者进行可能严重影响饮用水水源水质的矿产勘查、开采等活动的，由县级以上人民政府生态环境主管部门会同有关部门责令其停止违法行为，没收违法所得，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_138ffd036f79_44 := inBand 1000000 10000000
theorem rule_138ffd036f79_44 (fen : Nat) :
    check_138ffd036f79_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_138ffd036f79_44 999999, check_138ffd036f79_44 1000000, check_138ffd036f79_44 10000000, check_138ffd036f79_44 10000001) =
    (false, true, true, false) := by decide

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文
第五十四条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_c25e3eea7ada_54 := reached 20210301
theorem rule_c25e3eea7ada_54 (d : Nat) (h : check_c25e3eea7ada_54 d) (later : Nat) (le : d ≤ later) :
    check_c25e3eea7ada_54 later := reached_later h le
example : ¬ check_c25e3eea7ada_54 20210228 ∧ check_c25e3eea7ada_54 20210301 := by
  unfold check_c25e3eea7ada_54 reached
  decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文
第五十条　违反本条例规定，擅自开启中央分隔带活动护栏的，由省人民政府交通运输主管部门责令停止违法行为，可以处以二千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_32250ed8d37c_50 := inBand 200000 1000000
theorem rule_32250ed8d37c_50 (fen : Nat) :
    check_32250ed8d37c_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_32250ed8d37c_50 199999, check_32250ed8d37c_50 200000, check_32250ed8d37c_50 1000000, check_32250ed8d37c_50 1000001) =
    (false, true, true, false) := by decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文
第五十四条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_32250ed8d37c_54 := reached 20200101
theorem rule_32250ed8d37c_54 (d : Nat) (h : check_32250ed8d37c_54 d) (later : Nat) (le : d ≤ later) :
    check_32250ed8d37c_54 later := reached_later h le
example : ¬ check_32250ed8d37c_54 20191231 ∧ check_32250ed8d37c_54 20200101 := by
  unfold check_32250ed8d37c_54 reached
  decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文
第三十二条　违反本条例规定，猎捕旱獭等鼠疫疫源动物的，由县级以上人民政府林业草原或者卫生健康主管部门按照职责分工责令停止违法行为，没收旱獭等鼠疫疫源动物、猎捕工具及违法所得，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_58cc30052bb3_32 := inBand 200000 1000000
theorem rule_58cc30052bb3_32 (fen : Nat) :
    check_58cc30052bb3_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_58cc30052bb3_32 199999, check_58cc30052bb3_32 200000, check_58cc30052bb3_32 1000000, check_58cc30052bb3_32 1000001) =
    (false, true, true, false) := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文
第三十四条　违反本条例规定，展示旱獭等鼠疫疫源动物及其制品的，由县级以上人民政府卫生健康主管部门责令停止违法行为，没收旱獭等鼠疫疫源动物及其制品，并处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_58cc30052bb3_34 := inBand 500000 3000000
theorem rule_58cc30052bb3_34 (fen : Nat) :
    check_58cc30052bb3_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_58cc30052bb3_34 499999, check_58cc30052bb3_34 500000, check_58cc30052bb3_34 3000000, check_58cc30052bb3_34 3000001) =
    (false, true, true, false) := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文
第三十五条　违反本条例规定，食用旱獭等鼠疫疫源动物及其制品的，由县级以上人民政府林业草原或者市场监管等部门按照职责分工责令停止违法行为，没收旱獭等鼠疫疫源动物及其制品，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_58cc30052bb3_35 := inBand 200000 1000000
theorem rule_58cc30052bb3_35 (fen : Nat) :
    check_58cc30052bb3_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_58cc30052bb3_35 199999, check_58cc30052bb3_35 200000, check_58cc30052bb3_35 1000000, check_58cc30052bb3_35 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
