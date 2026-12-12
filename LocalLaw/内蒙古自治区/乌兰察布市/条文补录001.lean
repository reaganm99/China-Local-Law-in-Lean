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

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文
第三十六条　有下列情形之一的，组织编制机关方可按照规定权限和程序修改控制性详细规划：
（一）因总体规划修改对城镇布局和功能产生重大影响的；
（二）规划实施中经论证认为确需修改并经原审批机关审查同意的；
（三）因实施国家、自治区、乌兰察布市重点工程项目涉及公共利益需要修改的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关方可按照规定权限和程序修改控制性详细规划：」
-/
def check_4e29d5ce8ad7_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4e29d5ce8ad7_36 (x1 x2 x3 x4 : Bool) :
    check_4e29d5ce8ad7_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4e29d5ce8ad7_36, and_assoc]
example : (check_4e29d5ce8ad7_36 false false false false, check_4e29d5ce8ad7_36 false false false true, check_4e29d5ce8ad7_36 true false false false) =
    (false, true, true) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第二十八条　因自然灾害等突发事件或者抢险救灾等紧急情况确需采取必要措施的，可以先行扶正、修剪、移植、砍伐树木，险情排除后应当及时通知所属人民政府城市园林绿化主管部门，并在五个工作日内补办审批手续。
工作日数余量 · 「五个工作日内」
-/
def check_3b4c1bf9b062_28 := remaining .workday 5
theorem rule_3b4c1bf9b062_28 (used : Nat) :
    (∃ r : Int, check_3b4c1bf9b062_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3b4c1bf9b062_28 .workday 4, check_3b4c1bf9b062_28 .workday 5, check_3b4c1bf9b062_28 .workday 6, check_3b4c1bf9b062_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第二十九条　在城市绿地范围内，禁止下列行为：
（一）在树木和绿地设施上涂写、刻画，利用树木作为支撑物或者固定物；
（二）行驶、停放车辆；
（三）倾倒垃圾、排放污水、堆放杂物以及有毒有害物质；
（四）种植蔬菜等农作物；
（五）攀、折、腐蚀树木，穿行绿篱，踩踏草坪，采摘花草、果实；挖根、剥离树皮；
（六）使用明火、燃放烟花爆竹；
（七）损坏树木支架、座椅、照明等绿地设施；
（八）拦河截溪、挖沙取土；
（九）其他破坏城市绿地及其设施的行为。
禁止行为 · 「在城市绿地范围内，禁止下列行为：」
-/
def check_3b4c1bf9b062_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_3b4c1bf9b062_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_3b4c1bf9b062_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_3b4c1bf9b062_29, and_assoc]
example : (check_3b4c1bf9b062_29 false false false false false false false false false, check_3b4c1bf9b062_29 false false false false false false false false true, check_3b4c1bf9b062_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第四十七条　违反本条例第二十九条规定，有下列情形之一的，责令停止违法行为，并按照下列规定予以处罚：
违反第一项、第二项规定的，处200元以上500元以下罚款；
违反第三项、第四项、第五项、第六项规定的，处500元以上1000元以下罚款；
违反第七项规定的，处1000元罚款；
违反第八项规定的，处5000元以上3万元以下罚款；有违法所得的，没收违法所得。
违反本条例规定造成绿化植物损伤或者绿地设施损坏的，依法承担赔偿责任。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_3b4c1bf9b062_47 := inBand 20000 50000
theorem rule_3b4c1bf9b062_47 (fen : Nat) :
    check_3b4c1bf9b062_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3b4c1bf9b062_47 19999, check_3b4c1bf9b062_47 20000, check_3b4c1bf9b062_47 50000, check_3b4c1bf9b062_47 50001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第四十九条　违反本条例第三十一条规定，在古树名木保护范围内铺设各种管线的，责令限期改正，恢复原状，处5000元以上1万元以下罚款；逾期未恢复原状的，处1万元以上5万元以下罚款；造成其他损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_3b4c1bf9b062_49 := inBand 500000 1000000
theorem rule_3b4c1bf9b062_49 (fen : Nat) :
    check_3b4c1bf9b062_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3b4c1bf9b062_49 499999, check_3b4c1bf9b062_49 500000, check_3b4c1bf9b062_49 1000000, check_3b4c1bf9b062_49 1000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第五十条　市、旗县级人民政府城市园林绿化主管部门、城市管理执法部门和其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责人和其他直接责任人员，依法给予处分，构成犯罪的，依法追究刑事责任：
（一）未组织编制城市绿地系统规划或者未按规定划定城市绿线的；
（二）未按照规定的园林绿地率指标批准建设项目的；
（三）违反规定改变规划绿地性质、用途或者调整城市绿线的；
（四）对未达到绿地率指标或者未按照园林绿化工程设计方案建设而办理建设工程竣工验收备案手续的；
（五）不履行城市园林绿地保护管理责任造成严重后果的；
（六）对破坏城市园林绿地行为未及时制止或者依法应当作出行政处罚而未作出的；
（七）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「市、旗县级人民政府城市园林绿化主管部门、城市管理执法部门和其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责人和其他直接责任人员，依法给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_3b4c1bf9b062_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3b4c1bf9b062_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3b4c1bf9b062_50 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3b4c1bf9b062_50, and_assoc]
example : (check_3b4c1bf9b062_50 false false false false false false false, check_3b4c1bf9b062_50 false false false false false false true, check_3b4c1bf9b062_50 true false false false false false false) =
    (false, true, true) := by decide

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文
第三十四条　在两湖流域使用高毒、高残留农药的，由市以及两湖流域所在地农业主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处5万元以上10万元以下的罚款，农药使用者为个人的，处1万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_2eef9ef52d6b_34 := inBand 5000000 10000000
theorem rule_2eef9ef52d6b_34 (fen : Nat) :
    check_2eef9ef52d6b_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2eef9ef52d6b_34 4999999, check_2eef9ef52d6b_34 5000000, check_2eef9ef52d6b_34 10000000, check_2eef9ef52d6b_34 10000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文
第十二条　货物运输源头单位不得有下列行为：
（一）对没有车辆行驶证、道路运输证或者其他未注册登记的货物运输车辆装载、配载货物；
（二）对未取得道路运输从业资格的驾驶人员驾驶的货物运输车辆装载、配载货物；
（三）对拼装、擅自改变外形和已登记的有关技术数据的货物运输车辆装载、配载货物；
（四）超过标准装载、配载货物；
（五）擅自放行超限超载货物运输车辆；
（六）为超限超载的货物运输车辆提供虚假装载、配载证明。
禁止行为 · 「货物运输源头单位不得有下列行为：」
-/
def check_bdf1d6c99213_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bdf1d6c99213_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bdf1d6c99213_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bdf1d6c99213_12, and_assoc]
example : (check_bdf1d6c99213_12 false false false false false false, check_bdf1d6c99213_12 false false false false false true, check_bdf1d6c99213_12 true false false false false false) =
    (false, true, true) := by decide

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文
第十六条　市、旗县级人民政府交通运输主管部门和公安机关现场检测认定的违法超限超载货物运输车辆，应当按照下列规定处理：
（一）对运载可分载货物且具备现场卸载条件的，应当责令当事人采取自行卸载、分装等改正措施，消除违法状态。卸载、分装后的货物运输车辆应当经过复检，符合规定标准后可以上路行驶；
（二）对运载可分载货物但不具备现场卸载条件的，应当责令当事人到就近的具备卸载条件的场所进行卸载、分装，消除违法状态。卸载、分装后的货物运输车辆应当经过复检，符合规定标准后可以上路行驶；
（三）对运载不可解体大件物品未办理超限运输许可手续的，应当责令当事人消除违法状态，接受调查处理，并告知当事人向有关部门申请办理超限运输许可手续，按照指定的时间、路线、速度行驶，并悬挂明显标志；
（四）对运载或者混装易燃、易爆、剧毒、放射性等危险物品的，应当依照有关法律、法规执行。
承运人应当在五日内对卸载货物进行处置；逾期不处置的，交通运输主管部门可以依照国家和自治区有关规定处置。
日数余量 · 「五日内」
-/
def check_bdf1d6c99213_16 := remaining .day 5
theorem rule_bdf1d6c99213_16 (used : Nat) :
    (∃ r : Int, check_bdf1d6c99213_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_bdf1d6c99213_16 .day 4, check_bdf1d6c99213_16 .day 5, check_bdf1d6c99213_16 .day 6, check_bdf1d6c99213_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文
第二十条　路面动态检测不停车超限超载检测技术监控设备采集的车辆称重数据、照片、视频监控等记录资料应当真实、清晰、完整、准确。交通运输主管部门和公安机关交通管理部门等执法单位应当对记录资料依法进行审核。审核认定真实有效的，可以作为认定违法超限超载运输行为的证据。
货物运输车辆所有人或者车辆驾驶人应当自接到违法事实、行为处罚信息告知或者公告通知之日起三十日内进行处理。逾期不接受调查处理的，可以将记录的违法超限超载信息向社会公告，并由交通运输主管部门会同公安机关交通管理部门按照各自职责依法处理。
日数余量 · 「自接到违法事实、行为处罚信息告知或者公告通知之日起三十日内」
-/
def check_bdf1d6c99213_20 := remaining .day 30
theorem rule_bdf1d6c99213_20 (used : Nat) :
    (∃ r : Int, check_bdf1d6c99213_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bdf1d6c99213_20 .day 29, check_bdf1d6c99213_20 .day 30, check_bdf1d6c99213_20 .day 31, check_bdf1d6c99213_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文
第二十一条　货物运输车辆经过流动检测、不停车超限超载检测技术监控设备的监控区域、收费站称重检测设备和技术监控设备时，不得有下列行为：
（一）采取短途驳载、急刹车、多辆车并排、首尾紧随、超低速行驶、逆行、绕行或者偏离称重装置等方式干扰逃避检测；
（二）采取跨道、压线、开启强光灯、故意遮挡、污损、未悬挂车辆号牌或者使用伪造、变造的车辆号牌等方式逃避检测；
（三）采取故意堵塞固定超限检测站点通行车道、强行通过固定超限检测站点；
（四）其他逃避检测、扰乱检测秩序的行为。
禁止行为 · 「货物运输车辆经过流动检测、不停车超限超载检测技术监控设备的监控区域、收费站称重检测设备和技术监控设备时，不得有下列行为：」
-/
def check_bdf1d6c99213_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bdf1d6c99213_21 (x1 x2 x3 x4 : Bool) :
    check_bdf1d6c99213_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bdf1d6c99213_21, and_assoc]
example : (check_bdf1d6c99213_21 false false false false, check_bdf1d6c99213_21 false false false true, check_bdf1d6c99213_21 true false false false) =
    (false, true, true) := by decide

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文
第二十五条　违反本条例第十一条第一项、第三项、第四项、第五项、第六项规定的，由市、旗县级人民政府交通运输主管部门责令改正，处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_bdf1d6c99213_25 := inBand 1000000 3000000
theorem rule_bdf1d6c99213_25 (fen : Nat) :
    check_bdf1d6c99213_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bdf1d6c99213_25 999999, check_bdf1d6c99213_25 1000000, check_bdf1d6c99213_25 3000000, check_bdf1d6c99213_25 3000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第十六条　业主大会、业主代表大会和业主委员会作出的决定有下列情形之一的，旗县级人民政府物业行政主管部门或者苏木乡镇人民政府、街道办事处应当责令限期改正或者予以撤销，并通告全体业主：
（一）侵害业主合法权益的；
（二）危害社区安定、损害社会公共利益的；
（三）违反法律、法规和政策的。
任一情形 · 「业主大会、业主代表大会和业主委员会作出的决定有下列情形之一的，旗县级人民政府物业行政主管部门或者苏木乡镇人民政府、街道办事处应当责令限期改正或者予以撤销，并通告全体业主：」
-/
def check_2220f4bfd8f0_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2220f4bfd8f0_16 (x1 x2 x3 : Bool) :
    check_2220f4bfd8f0_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2220f4bfd8f0_16, and_assoc]
example : (check_2220f4bfd8f0_16 false false false, check_2220f4bfd8f0_16 false false true, check_2220f4bfd8f0_16 true false false) =
    (false, true, true) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第十七条　新建物业在交付物业服务人进行物业管理时，应当符合下列条件：
（一）所有建设项目按照批准的规划和有关专业管理设计要求全部建成，经竣工验收合格；
（二）供水、供电、供热、供气、排水、电梯、消防等设施设备和道路、绿化、物业服务用房等公共配套设施按照规划设计要求建成，并且达到有关建设标准，具备使用条件，其中绿化可以在物业验收合格后的第一个绿化季节内完成；
（三）施工机具、临时设施、建筑垃圾、剩余构件等全部清运完毕；
（四）具备物业管理的其他条件。
全部条件 · 「新建物业在交付物业服务人进行物业管理时，应当符合下列条件：」
-/
def check_2220f4bfd8f0_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_2220f4bfd8f0_17 (x1 x2 x3 x4 : Bool) :
    check_2220f4bfd8f0_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_2220f4bfd8f0_17, and_assoc]
example : (check_2220f4bfd8f0_17 true true true true, check_2220f4bfd8f0_17 true true true false, check_2220f4bfd8f0_17 false true true true) =
    (true, false, false) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第二十七条　物业服务合同期限届满九十日前，业主委员会应当作出续聘或者另聘物业服务人的决定，并将决定书面告知物业服务人。
决定续聘并且物业服务人接受的，在物业服务合同届满前与物业服务人重新签订物业服务合同；物业服务人决定不再提供物业服务的，应当在物业服务合同期限届满九十日前书面告知业主委员会，并在物业服务合同终止后三十日内向业主委员会或者新选聘的物业服务人移交本条例第二十一条规定的有关资料和物业服务用房以及有关财物。因特殊原因无法向业主委员会移交或者无业主委员会的，应当向苏木乡镇人民政府、街道办事处以及所属嘎查村民委员会、社区居民委员会移交。
日数余量 · 「三十日内」
-/
def check_2220f4bfd8f0_27 := remaining .day 30
theorem rule_2220f4bfd8f0_27 (used : Nat) :
    (∃ r : Int, check_2220f4bfd8f0_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2220f4bfd8f0_27 .day 29, check_2220f4bfd8f0_27 .day 30, check_2220f4bfd8f0_27 .day 31, check_2220f4bfd8f0_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第三十八条　按照属地管理的原则，旗县级人民政府物业行政主管部门应当及时处理业主、业主委员会、物业使用人和物业服务人等当事人在物业管理活动中的投诉。
旗县级人民政府物业行政主管部门受理投诉后，应当及时进行调查处理，并自受理投诉之日起十五日内答复投诉人。
日数余量 · 「自受理投诉之日起十五日内」
-/
def check_2220f4bfd8f0_38 := remaining .day 15
theorem rule_2220f4bfd8f0_38 (used : Nat) :
    (∃ r : Int, check_2220f4bfd8f0_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2220f4bfd8f0_38 .day 14, check_2220f4bfd8f0_38 .day 15, check_2220f4bfd8f0_38 .day 16, check_2220f4bfd8f0_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第四十一条　违反本条例第二十一条、第二十八条规定，建设单位、物业服务企业不移交有关资料、物业服务用房和有关财物的，由旗县级以上人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处5万元以上10万元以下罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_2220f4bfd8f0_41 := inBand 5000000 10000000
theorem rule_2220f4bfd8f0_41 (fen : Nat) :
    check_2220f4bfd8f0_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2220f4bfd8f0_41 4999999, check_2220f4bfd8f0_41 5000000, check_2220f4bfd8f0_41 10000000, check_2220f4bfd8f0_41 10000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第四十二条　违反本条例第二十二条规定，建设单位不按照规定配置物业服务用房、业主委员会办公用房的，由旗县级以上人民政府城市管理综合执法部门责令限期改正，给予警告，没收违法所得，处10万元以上50万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_2220f4bfd8f0_42 := inBand 10000000 50000000
theorem rule_2220f4bfd8f0_42 (fen : Nat) :
    check_2220f4bfd8f0_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2220f4bfd8f0_42 9999999, check_2220f4bfd8f0_42 10000000, check_2220f4bfd8f0_42 50000000, check_2220f4bfd8f0_42 50000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第四十三条　违反本条例第二十四条规定，由旗县级以上人民政府城市管理综合执法部门责令限期改正，给予警告，处3万元以上10万元以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_2220f4bfd8f0_43 := inBand 3000000 10000000
theorem rule_2220f4bfd8f0_43 (fen : Nat) :
    check_2220f4bfd8f0_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2220f4bfd8f0_43 2999999, check_2220f4bfd8f0_43 3000000, check_2220f4bfd8f0_43 10000000, check_2220f4bfd8f0_43 10000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第四十四条　违反本条例第二十五条规定，建设单位未在房屋销售现场向房屋买受人明示前期物业服务合同和临时管理规约并予以说明的，由旗县级以上人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2220f4bfd8f0_44 := inBand 1000000 5000000
theorem rule_2220f4bfd8f0_44 (fen : Nat) :
    check_2220f4bfd8f0_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2220f4bfd8f0_44 999999, check_2220f4bfd8f0_44 1000000, check_2220f4bfd8f0_44 5000000, check_2220f4bfd8f0_44 5000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第四十五条　任何单位或者个人违反本条例第三十二条第一款规定，在物业管理区域内有下列行为之一的，按照以下规定给予处罚，造成损失的，依法承担赔偿责任：
（一）违反第一项规定的，由旗县级人民政府建设行政主管部门责令改正，处5万元以上10万元以下罚款；
（二）违反第二项、第三项规定的，由旗县级人民政府建设行政主管部门责令限期改正；逾期不改正的，对装修人处500元以上1000元以下罚款，对装饰装修企业处1000元以上1万元以下罚款；
（三）违反第六项规定的，由旗县级以上人民政府城市管理综合执法部门责令限期改正；逾期不改正的，对个人处1000元以上1万元以下罚款，对单位处5万元以上20万元以下罚款；
（四）违反第九项、第十项、第十二项、第十四项规定的，由旗县级以上人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处1000元以上1万元以下罚款；
（五）违反第七项、第八项、第十三项规定的，由城乡规划主管部门依法予以处罚；
（六）违反第十五项规定的，由旗县级以上人民政府城市管理综合执法部门责令改正；拒不改正的，处50元以上200元以下罚款；
（七）违反第十七项、第十八项、第二十项至第二十二项规定的，由公安机关依法予以处罚。
任一情形 · 「任何单位或者个人违反本条例第三十二条第一款规定，在物业管理区域内有下列行为之一的，按照以下规定给予处罚，造成损失的，依法承担赔偿责任：」
-/
def check_2220f4bfd8f0_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2220f4bfd8f0_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2220f4bfd8f0_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2220f4bfd8f0_45, and_assoc]
example : (check_2220f4bfd8f0_45 false false false false false false false, check_2220f4bfd8f0_45 false false false false false false true, check_2220f4bfd8f0_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第二十七条　违反本条例第八条第二款规定，在禁燃区内新建、改建、扩建燃用高污染燃料设施，或者未按照规定拆除高污染燃料设施，或者已使用天然气、液化气、电等能源的各类设施改用民用洁净型煤、生物质成型燃料的，由市人民政府生态环境主管部门没收燃用高污染燃料的设施、燃煤供热锅炉并组织拆除，处5万元以上20万元以下罚款。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_0caaa235db99_27 := inBand 5000000 20000000
theorem rule_0caaa235db99_27 (fen : Nat) :
    check_0caaa235db99_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0caaa235db99_27 4999999, check_0caaa235db99_27 5000000, check_0caaa235db99_27 20000000, check_0caaa235db99_27 20000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第二十九条　违反本条例第十条规定，工业企业未采取保护措施防治粉尘污染的，由市人民政府生态环境主管部门责令改正，处5万元以上20万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_0caaa235db99_29 := inBand 5000000 20000000
theorem rule_0caaa235db99_29 (fen : Nat) :
    check_0caaa235db99_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0caaa235db99_29 4999999, check_0caaa235db99_29 5000000, check_0caaa235db99_29 20000000, check_0caaa235db99_29 20000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第三十条　违反本条例第十一条第一款规定，煤炭生产和供应企业未采取防尘措施的，由生态环境等部门按照职责分工责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治或者停业整治。
违反本条例第十一条第二款规定，销售不符合质量标准煤炭的，由市，旗县级人民政府市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0caaa235db99_30 := inBand 1000000 10000000
theorem rule_0caaa235db99_30 (fen : Nat) :
    check_0caaa235db99_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0caaa235db99_30 999999, check_0caaa235db99_30 1000000, check_0caaa235db99_30 10000000, check_0caaa235db99_30 10000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第三十一条　违反本条例第十四条规定，贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生污染的物料堆场、露天仓库未采取保护措施防治粉尘污染的，由市人民政府生态环境部门责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0caaa235db99_31 := inBand 1000000 10000000
theorem rule_0caaa235db99_31 (fen : Nat) :
    check_0caaa235db99_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0caaa235db99_31 999999, check_0caaa235db99_31 1000000, check_0caaa235db99_31 10000000, check_0caaa235db99_31 10000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第三十二条　违反本条例第十五条规定，建筑工程施工未采取保护措施防治粉尘污染的，由市、旗县级人民政府住房城乡建设部门责令改正，处1万元以上10万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_0caaa235db99_32 := inBand 1000000 10000000
theorem rule_0caaa235db99_32 (fen : Nat) :
    check_0caaa235db99_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0caaa235db99_32 999999, check_0caaa235db99_32 1000000, check_0caaa235db99_32 10000000, check_0caaa235db99_32 10000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第三十三条　违反本条例第十六条规定，运输车辆未采取密闭或者其他有效措施防止物料遗撒的，由市、旗县级人民政府公安机关交通管理部门会同城市管理或者交通运输部门责令改正，处2000元以上2万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_0caaa235db99_33 := inBand 200000 2000000
theorem rule_0caaa235db99_33 (fen : Nat) :
    check_0caaa235db99_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0caaa235db99_33 199999, check_0caaa235db99_33 200000, check_0caaa235db99_33 2000000, check_0caaa235db99_33 2000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文
第十条　具有下列情形之一的，可以确认为见义勇为行为：
（一）制止正在危害国家安全、公共安全或者扰乱社会秩序的违法犯罪行为；
（二）制止正在侵害国家、集体财产或者他人人身、财产安全的违法犯罪行为；
（三）实施救人、抢险、救灾等行为；
（四）协助抓捕犯罪嫌疑人、侦破重大刑事犯罪案件的行为；
（五）根据法律法规可以确认为见义勇为的其他行为。
任一情形 · 「具有下列情形之一的，可以确认为见义勇为行为：」
-/
def check_9905b1f4c055_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9905b1f4c055_10 (x1 x2 x3 x4 x5 : Bool) :
    check_9905b1f4c055_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9905b1f4c055_10, and_assoc]
example : (check_9905b1f4c055_10 false false false false false, check_9905b1f4c055_10 false false false false true, check_9905b1f4c055_10 true false false false false) =
    (false, true, true) := by decide

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文
第二十八条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_9905b1f4c055_28 := reached 20251001
theorem rule_9905b1f4c055_28 (d : Nat) (h : check_9905b1f4c055_28 d) (later : Nat) (le : d ≤ later) :
    check_9905b1f4c055_28 later := reached_later h le
example : ¬ check_9905b1f4c055_28 20250930 ∧ check_9905b1f4c055_28 20251001 := by
  unfold check_9905b1f4c055_28 reached
  decide

end LocalLaw.Supplement
