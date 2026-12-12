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

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文
第二十一条　环城水带内禁止下列行为：
（一）倾倒垃圾、排放污水、堆放有毒有害物质；
（二）在河道中洗涤污物、清洗机动车辆等；
（三）非法捕捞水生动植物资源，伤害、捕捉保护范围内的动物；
（四）擅自引进、释放或者丢弃外来物种；
（五）非划定区域内的游泳、垂钓；
（六）践踏、损毁树木花草，偷盗、损坏园林绿化附属设施；
（七）翻越围墙、栏杆、绿篱，擅自攀登、移动围栏、亭、廊、雕塑、标牌以及其他公共设施；
（八）损坏或者擅自移动、拆除公告牌、警示标志等设施；
（九）擅自流动兜售物品、摆摊设点等影响正常管理秩序的行为；
（十）组织、举办活动产生的噪声超过国家声环境质量标准规定的声环境功能区环境噪声限值，干扰周围生活环境；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「环城水带内禁止下列行为：」
-/
def check_40258fe1ead0_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_40258fe1ead0_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_40258fe1ead0_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_40258fe1ead0_21, and_assoc]
example : (check_40258fe1ead0_21 false false false false false false false false false false false, check_40258fe1ead0_21 false false false false false false false false false false true, check_40258fe1ead0_21 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文
第二十四条　违反本条例第二十一条第三项规定，伤害、捕捉保护范围内动物的，由市人民政府林业和草原行政主管部门、农牧行政主管部门责令停止违法行为，处200元以上500元以下罚款。
违反本条例第二十一条第五项规定，在环城水带非划定区域内游泳、垂钓的，由属地区人民政府城市管理综合执法部门责令停止违法行为，处100元罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_40258fe1ead0_24 := inBand 20000 50000
theorem rule_40258fe1ead0_24 (fen : Nat) :
    check_40258fe1ead0_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_40258fe1ead0_24 19999, check_40258fe1ead0_24 20000, check_40258fe1ead0_24 50000, check_40258fe1ead0_24 50001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文
第二十七条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_40258fe1ead0_27 := reached 20240901
theorem rule_40258fe1ead0_27 (d : Nat) (h : check_40258fe1ead0_27 d) (later : Nat) (le : d ≤ later) :
    check_40258fe1ead0_27 later := reached_later h le
example : ¬ check_40258fe1ead0_27 20240831 ∧ check_40258fe1ead0_27 20240901 := by
  unfold check_40258fe1ead0_27 reached
  decide

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文
第三十四条　代表有下列情形之一的，应当辞去代表职务：
（一）本人不愿意继续担任代表职务的；
（二）因工作需要由组织推荐当选市人大代表的领导干部工作岗位变动后确需辞去代表职务的；
（三）违纪违法或者违反社会公德在社会上造成严重不良影响的；
（四）不认真履行代表职务，未经批准一年内两次不参加闭会期间代表小组或者人大代表之家（室）活动的；
（五）因健康等原因不能正常执行代表职务的；
（六）其他确需辞去代表职务的情形。
任一情形 · 「代表有下列情形之一的，应当辞去代表职务：」
-/
def check_271db2382d6f_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_271db2382d6f_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_271db2382d6f_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_271db2382d6f_34, and_assoc]
example : (check_271db2382d6f_34 false false false false false false, check_271db2382d6f_34 false false false false false true, check_271db2382d6f_34 true false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文
第三十六条　代表有下列情形之一的，其代表资格终止：
（一）代表迁出或者调离本行政区域的；
（二）辞职被接受的；
（三）未经批准两次不出席市人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
任一情形 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_271db2382d6f_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_271db2382d6f_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_271db2382d6f_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_271db2382d6f_36, and_assoc]
example : (check_271db2382d6f_36 false false false false false false false, check_271db2382d6f_36 false false false false false false true, check_271db2382d6f_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文
第六十七条　本规则自2023年5月1日起施行。
施行日 · 「本规则自2023年5月1日起施行。」
-/
def check_c55ad1cb84af_67 := reached 20230501
theorem rule_c55ad1cb84af_67 (d : Nat) (h : check_c55ad1cb84af_67 d) (later : Nat) (le : d ≤ later) :
    check_c55ad1cb84af_67 later := reached_later h le
example : ¬ check_c55ad1cb84af_67 20230430 ∧ check_c55ad1cb84af_67 20230501 := by
  unfold check_c55ad1cb84af_67 reached
  decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第十七条　物业服务人承接的前期物业服务项目，应当具备下列条件：
（一）取得建设工程竣工验收、消防验收等合格证明文件；
（二）供水、排水、供电、供热、供气、通信、安防、公共照明等设施设备已按照规划设计要求建成，专有部分和共有部分的供水、供电、供气、供热等设施设备已安装经检验合格的独立计量器具，且已依法办理手续；
（三）道路、绿地、安防和物业服务用房等公共配套设施和生活垃圾分类投放以及收运等公共服务设施已按照规划设计要求建成，并满足使用功能要求；
（四）电梯、二次供水、高压供电、消防设施、压力容器、电子监控系统等设施设备取得使用合格证书；
（五）物业使用、维护、管理的相关技术资料完整齐全；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「物业服务人承接的前期物业服务项目，应当具备下列条件：」
-/
def check_09efb66b2d87_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_09efb66b2d87_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_09efb66b2d87_17 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_09efb66b2d87_17, and_assoc]
example : (check_09efb66b2d87_17 true true true true true true, check_09efb66b2d87_17 true true true true true false, check_09efb66b2d87_17 false true true true true true) =
    (true, false, false) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第十九条　符合成立业主大会条件的住宅小区，应当坚持党建引领，在旗县区人民政府物业行政主管部门指导下，由物业项目所在地乡镇人民政府、街道办事处以及居民委员会、村民委员会组织成立业主大会筹备组。筹备组组长由乡镇人民政府、街道办事处代表担任。筹备组中的业主代表应当由五名以上业主联名推荐，也可以由乡镇人民政府、街道办事处以及居民委员会、村民委员会组织业主联名推荐；业主代表按照推荐业主人数确定顺序。
筹备组的成员名单应当自筹备组成立之日起三日内在物业管理区域内显著位置公告七日以上。业主对筹备组成员有异议的，由乡镇人民政府、街道办事处协调解决。
筹备组成员不得有下列情形：
（一）在本住宅小区的物业服务人中任职或者兼职；
（二）与本住宅小区的物业服务人有利害关系；
（三）损害业主共同利益、影响公正履职的行为。
日数余量 · 「自筹备组成立之日起三日内」
-/
def check_09efb66b2d87_19 := remaining .day 3
theorem rule_09efb66b2d87_19 (used : Nat) :
    (∃ r : Int, check_09efb66b2d87_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_09efb66b2d87_19 .day 2, check_09efb66b2d87_19 .day 3, check_09efb66b2d87_19 .day 4, check_09efb66b2d87_19 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第二十二条　业主大会筹备组工作期间收集的信息和文件资料应当妥善保管，并于业主委员会选举产生后五日内移交业主委员会。
首次业主大会未能召开或者未能选举产生业主委员会的，筹备组应当在解散前三日内将相关信息和文件资料移交至物业项目所在地居民委员会、村民委员会。
日数余量 · 「五日内」
-/
def check_09efb66b2d87_22 := remaining .day 5
theorem rule_09efb66b2d87_22 (used : Nat) :
    (∃ r : Int, check_09efb66b2d87_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_09efb66b2d87_22 .day 4, check_09efb66b2d87_22 .day 5, check_09efb66b2d87_22 .day 6, check_09efb66b2d87_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第三十九条　物业服务合同终止，业主大会依法选聘新的物业服务人并签订新物业服务合同的，原物业服务人应当按照规定和合同约定办理移交手续，在物业服务合同终止之日起十五日内退出住宅小区。
日数余量 · 「十五日内」
-/
def check_09efb66b2d87_39 := remaining .day 15
theorem rule_09efb66b2d87_39 (used : Nat) :
    (∃ r : Int, check_09efb66b2d87_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_09efb66b2d87_39 .day 14, check_09efb66b2d87_39 .day 15, check_09efb66b2d87_39 .day 16, check_09efb66b2d87_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第四十一条　物业服务人不得有下列行为：
（一）向业主、物业使用人指派装饰装修企业或者强行推销装饰装修材料；
（二）泄露业主信息；
（三）违反物业服务合同约定，擅自扩大收费范围、提高收费标准或者重复收费；
（四）采取停止或者限制供水、供电、供热、供气以及限制业主进入小区、入户、使用电梯、车辆进出车位等方式催交或者变相催交物业服务费；
（五）物业服务合同期满或者依法终止后，以业主欠交物业服务费或者投入基础建设等费用为理由拒绝退出该小区；
（六）在退出住宅小区时拆除、损坏公用设施设备或者遗失、损毁物业管理档案资料。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_09efb66b2d87_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_09efb66b2d87_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_09efb66b2d87_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_09efb66b2d87_41, and_assoc]
example : (check_09efb66b2d87_41 false false false false false false, check_09efb66b2d87_41 false false false false false true, check_09efb66b2d87_41 true false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第四十九条　违反本条例第十六条规定，物业服务人未在住宅小区内显著位置如实公示相关信息的，由物业行政主管部门责令限期改正；逾期未改正的，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_09efb66b2d87_49 := inBand 100000 500000
theorem rule_09efb66b2d87_49 (fen : Nat) :
    check_09efb66b2d87_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_09efb66b2d87_49 99999, check_09efb66b2d87_49 100000, check_09efb66b2d87_49 500000, check_09efb66b2d87_49 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第五十条　违反本条例第三十九条第一项规定，物业服务人向业主、物业使用人指派装饰装修企业或者强行推销装饰装修材料，由市场监督管理部门责令限期改正；逾期未改正的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_09efb66b2d87_50 := inBand 1000000 5000000
theorem rule_09efb66b2d87_50 (fen : Nat) :
    check_09efb66b2d87_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_09efb66b2d87_50 999999, check_09efb66b2d87_50 1000000, check_09efb66b2d87_50 5000000, check_09efb66b2d87_50 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第五十三条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_09efb66b2d87_53 := reached 20231001
theorem rule_09efb66b2d87_53 (d : Nat) (h : check_09efb66b2d87_53 d) (later : Nat) (le : d ≤ later) :
    check_09efb66b2d87_53 later := reached_later h le
example : ¬ check_09efb66b2d87_53 20230930 ∧ check_09efb66b2d87_53 20231001 := by
  unfold check_09efb66b2d87_53 reached
  decide

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文
第二十条　各级绿化委员会和有关部门、单位的工作人员有下列行为之一的，由所在单位或者上级主管部门给予行政处分，构成犯罪的，依法追究刑事责任：
(一)在义务植树的规划设计、苗木准备、组织施工、检查验收中玩忽职守、弄虚作假、徇私舞弊的；
(二)提供的苗木不符合规定标准造成损失的；
(三)瞒报、拒报义务植树适龄公民人数和义务植树任务完成情况统计报表的。
任一情形 · 「各级绿化委员会和有关部门、单位的工作人员有下列行为之一的，由所在单位或者上级主管部门给予行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_8b889ea7ac66_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8b889ea7ac66_20 (x1 x2 x3 : Bool) :
    check_8b889ea7ac66_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8b889ea7ac66_20, and_assoc]
example : (check_8b889ea7ac66_20 false false false, check_8b889ea7ac66_20 false false true, check_8b889ea7ac66_20 true false false) =
    (false, true, true) := by decide

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文
第九条　在公路及公路用地范围内禁止下列行为：
（一）打谷晒粮、积肥制坯、放养牲畜、种植农作物；
（二）摆摊设点、堆放物品、焚烧物品、排放污水、倾倒垃圾；
（三）在公路试刹车；
（四）设置障碍、棚屋、厕所、加油站及其他建筑物、构筑物；
（五）挖沟引水、打穴、截水冲路，采石、取土、采空作业，填埋、堵塞、损坏公路排水系统或者利用桥涵、边沟、排水沟筑坝蓄水、设置闸门；
（六）公路桥梁、隧道内铺设易燃、易爆和有毒液、气体管道；
（七）其他损害公路路产的行为。
禁止行为 · 「在公路及公路用地范围内禁止下列行为：」
-/
def check_36fb88c595ba_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_36fb88c595ba_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_36fb88c595ba_9 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_36fb88c595ba_9, and_assoc]
example : (check_36fb88c595ba_9 false false false false false false false, check_36fb88c595ba_9 false false false false false false true, check_36fb88c595ba_9 true false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文
第十九条　养犬人住所地变更的、将犬只转让给他人的以及养犬登记证丢失的，应当在30日内通过犬类信息化管理服务系统或者登记机关办理变更登记或者申请补发。
日数余量 · 「30日内」
-/
def check_56534298c201_19 := remaining .day 30
theorem rule_56534298c201_19 (used : Nat) :
    (∃ r : Int, check_56534298c201_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_56534298c201_19 .day 29, check_56534298c201_19 .day 30, check_56534298c201_19 .day 31, check_56534298c201_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文
第二十四条　违反本规定第十八条第一款，未经登记、年检、免疫养犬的，由公安机关责令其限期办理，逾期不办理的，没收其犬只，并对单位处以1000元以上2000元以下的罚款，对个人处以300元以上500元以下的罚款。
罚款区间 · 「1000元以上2000元以下的罚款」
-/
def check_56534298c201_24 := inBand 100000 200000
theorem rule_56534298c201_24 (fen : Nat) :
    check_56534298c201_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_56534298c201_24 99999, check_56534298c201_24 100000, check_56534298c201_24 200000, check_56534298c201_24 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文
第二十五条　违反本规定第十九条，逾期未办理养犬变更登记的或者丢失养犬登记证逾期不补办的，由公安机关责令限期改正，并对单位处以500元以上1000元以下的罚款，对个人处以100元以上300元以下的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_56534298c201_25 := inBand 50000 100000
theorem rule_56534298c201_25 (fen : Nat) :
    check_56534298c201_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_56534298c201_25 49999, check_56534298c201_25 50000, check_56534298c201_25 100000, check_56534298c201_25 100001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文
第二十七条　违反本规定第二十一条第一项、第二项、第四项，携犬只进入公共场所、乘坐公共交通工具或者携犬出户的，由公安机关予以警告，并对单位处以500元罚款，对个人处以200元罚款；情节严重的，没收其犬只，吊销养犬登记证。
违反本规定第二十一条第三项、第五项，携犬人对犬只在户外排泄粪便不立即清除的，由城市管理综合执法部门责令改正，并可处以50元以上200元以下罚款。
违反本规定第二十一条第六项，由公安机关对养犬人处以100元罚款。
违反本规定第二十一条第七项，由公安机关处以500元以上2000元以下罚款，并吊销养犬登记证，养犬人5年内不得申请办理养犬登记证。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_56534298c201_27 := inBand 5000 20000
theorem rule_56534298c201_27 (fen : Nat) :
    check_56534298c201_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_56534298c201_27 4999, check_56534298c201_27 5000, check_56534298c201_27 20000, check_56534298c201_27 20001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文
第二十八条　违反本规定第二十二条，犬只伤害他人的，养犬人为个人的，由公安机关处以500元以上1000元以下罚款；养犬人为单位的，由公安机关处以3000元以上5000元以下罚款。犬只两次以上伤害他人或者一次伤害两人以上的，由公安机关没收犬只，吊销养犬登记证，养犬人为个人的，并处3000元以上5000元以下罚款；养犬人为单位的，并处5000元以上1万元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_56534298c201_28 := inBand 50000 100000
theorem rule_56534298c201_28 (fen : Nat) :
    check_56534298c201_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_56534298c201_28 49999, check_56534298c201_28 50000, check_56534298c201_28 100000, check_56534298c201_28 100001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第二十条　禁止下列损害再生水利用设施和危害使用安全的行为：
（一）擅自占压、拆卸、移动再生水利用设施；
（二）在再生水利用设施保护范围内挖坑取土、爆破、打桩、埋设线杆、倾倒垃圾、建设建筑物或者构筑物；
（三）私装、改装、拆卸、倒装、毁坏计量设施；
（四）擅自接入再生水管网，转供、扩大再生水使用范围或者改变再生水用途的；
（五）向再生水管网排放污水、有毒有害物质；
（六）其他损害再生水利用设施和危害使用安全的行为。
禁止行为 · 「禁止下列损害再生水利用设施和危害使用安全的行为：」
-/
def check_f939f8f6d0f4_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f939f8f6d0f4_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f939f8f6d0f4_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f939f8f6d0f4_20, and_assoc]
example : (check_f939f8f6d0f4_20 false false false false false false, check_f939f8f6d0f4_20 false false false false false true, check_f939f8f6d0f4_20 true false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第二十一条　再生水经营单位违反本条例规定，有下列情形之一的，由住房和城乡建设主管部门责令限期改正，处2万元以上20万元以下罚款：
（一）再生水水质不符合国家规定标准的；
（二）未按照规定时间提前通知用户，擅自停止供水的；
（三）未按照规定检修再生水利用设施或者在再生水利用设施发生故障后未及时抢修的。
任一情形 · 「再生水经营单位违反本条例规定，有下列情形之一的，由住房和城乡建设主管部门责令限期改正，处2万元以上20万元以下罚款：」
-/
def check_f939f8f6d0f4_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f939f8f6d0f4_21 (x1 x2 x3 : Bool) :
    check_f939f8f6d0f4_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f939f8f6d0f4_21, and_assoc]
example : (check_f939f8f6d0f4_21 false false false, check_f939f8f6d0f4_21 false false true, check_f939f8f6d0f4_21 true false false) =
    (false, true, true) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第二十二条　违反本条例第九条规定，在新建、改建、扩建项目中，应当建设但是没有配套建设再生水利用设施的，由住房和城乡建设主管部门责令限期改正，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_f939f8f6d0f4_22 := inBand 5000000 10000000
theorem rule_f939f8f6d0f4_22 (fen : Nat) :
    check_f939f8f6d0f4_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f939f8f6d0f4_22 4999999, check_f939f8f6d0f4_22 5000000, check_f939f8f6d0f4_22 10000000, check_f939f8f6d0f4_22 10000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第二十四条　违反本条例第十六条规定，擅自将再生水管道与自来水供水管道连接的，由住房和城乡建设主管部门责令拆除，处20万元以上50万元以下罚款；情节严重的，处50万元以上100万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_f939f8f6d0f4_24 := inBand 20000000 50000000
theorem rule_f939f8f6d0f4_24 (fen : Nat) :
    check_f939f8f6d0f4_24 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_f939f8f6d0f4_24 19999999, check_f939f8f6d0f4_24 20000000, check_f939f8f6d0f4_24 50000000, check_f939f8f6d0f4_24 50000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第二十五条　违反本条例第二十条规定，由住房和城乡建设主管部门责令限期改正，造成损失的，依法承担赔偿责任，并按下列规定处罚：
（一）违反第一、二、三项规定，损害再生水利用设施的，处5000元以上5万元以下罚款；情节严重的，处5万元以上10万元以下罚款；
（二）违反第四、五项规定，危害再生水使用安全的，处2万元以上10万元以下罚款；情节严重的，处10万元以上50万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_f939f8f6d0f4_25 := inBand 500000 5000000
theorem rule_f939f8f6d0f4_25 (fen : Nat) :
    check_f939f8f6d0f4_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f939f8f6d0f4_25 499999, check_f939f8f6d0f4_25 500000, check_f939f8f6d0f4_25 5000000, check_f939f8f6d0f4_25 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文
第四十五条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_088866b86a31_45 := reached 20240701
theorem rule_088866b86a31_45 (d : Nat) (h : check_088866b86a31_45 d) (later : Nat) (le : d ≤ later) :
    check_088866b86a31_45 later := reached_later h le
example : ¬ check_088866b86a31_45 20240630 ∧ check_088866b86a31_45 20240701 := by
  unfold check_088866b86a31_45 reached
  decide

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文
第十四条　古树名木实行养护责任制。旗县区人民政府古树名木主管部门应当按照下列规定确定古树名木的日常养护责任单位或者个人（以下简称日常养护责任人）：
（一）机关、团体、企业事业单位和文物保护单位、宗教活动场所以及其他公共设施用地范围内的古树名木，由所在单位负责日常养护；
（二）机场、铁路、公路、江河堤坝和水库湖渠用地范围内的古树名木，由机场、铁路、公路和水利工程管理单位负责日常养护；
（三）自然保护区、风景名胜区和森林公园、地质公园、湿地公园等用地范围内的古树名木，由其管理机构负责日常养护；
（四）城市公园、城市道路、街巷、绿地、广场等用地范围内的古树名木，由其管理机构或者城市绿化主管部门负责日常养护；
（五）城镇居住区范围内除个人所有的古树名木外，由乡镇人民政府或者街道办事处负责日常养护；
（六）乡镇街道、绿地、广场等用地范围内的古树名木，由乡镇人民政府负责日常养护；
（七）农村承包土地上的古树名木，由承包人、经营者负责日常养护；农村宅基地上的古树名木，由宅基地使用权人负责日常养护；其他农村土地范围内的古树名木，由村民委员会或者村民小组负责日常养护；
（八）个人所有的古树名木，由个人负责日常养护；
（九）建设项目范围内的古树名木，在建设期间由建设单位负责日常养护。
前款规定以外的古树名木，日常养护责任人由旗县区人民政府古树名木主管部门根据具体情况确定。
有关单位和个人对确定的日常养护责任人有异议的，可以向旗县区人民政府古树名木主管部门申请复查，对复查结果不服的，可以向市人民政府古树名木主管部门申请复核。古树名木主管部门应当自收到申请之日起三十日内作出决定。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_0f193815e908_14 := remaining .day 30
theorem rule_0f193815e908_14 (used : Nat) :
    (∃ r : Int, check_0f193815e908_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0f193815e908_14 .day 29, check_0f193815e908_14 .day 30, check_0f193815e908_14 .day 31, check_0f193815e908_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文
第二十一条　禁止下列损害古树名木的行为：
（一）买卖、运输、加工非法采伐、移植的古树名木；
（二）挖根、剥损树皮、过度修剪枝干；
（三）向古树名木灌注有毒有害物质；
（四）在古树名木上刻划、架设线缆、缠绕或者悬挂物体等，攀爬古树名木；
（五）攀树折枝，在树身上敲打、钉钉、借用树干做支撑物、采摘果实；
（六）其他损害古树名木的行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_0f193815e908_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0f193815e908_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0f193815e908_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0f193815e908_21, and_assoc]
example : (check_0f193815e908_21 false false false false false false, check_0f193815e908_21 false false false false false true, check_0f193815e908_21 true false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文
第二十六条　违反本条例规定，擅自移动或者破坏古树名木保护标志、保护设施的，由市、旗县区地方人民政府古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处1万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处1万元以上10万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_0f193815e908_26 := inBand 1000000 10000000
theorem rule_0f193815e908_26 (fen : Nat) :
    check_0f193815e908_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0f193815e908_26 999999, check_0f193815e908_26 1000000, check_0f193815e908_26 10000000, check_0f193815e908_26 10000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文
第二十七条　违反本条例规定，在古树名木保护范围内挖坑取土、焚烧、排放烟气、倾倒融雪剂的，由旗县区人民政府古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并处1万元以上10万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处5万元以上20万元以下的罚款。
违反本条例规定，在古树名木上攀树折枝、敲打、钉钉、借用树干做支撑物、采摘果实的，由旗县区人民政府古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处1万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处1万元以上10万元以下的罚款。
罚款区间 · 「5万元以上20万元以下的罚款」
-/
def check_0f193815e908_27 := inBand 5000000 20000000
theorem rule_0f193815e908_27 (fen : Nat) :
    check_0f193815e908_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0f193815e908_27 4999999, check_0f193815e908_27 5000000, check_0f193815e908_27 20000000, check_0f193815e908_27 20000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文
第十三条　市和旗县区人民政府审批的地名向上一级人民政府备案，由市和旗县区人民政府地名行政主管部门代为完成备案公告。市和旗县区人民政府其他部门审批的地名向同级人民政府地名行政主管部门备案。
市和旗县区人民政府地名行政主管部门应当对备案主体和备案材料进行审查。备案主体不符合规定的，应当指导地名批准机关重新报送；备案材料不齐全或者不符合规定的，应当指导地名批准机关补正。
市和旗县区人民政府批准的地名，自批准之日起15日内，由同级人民政府地名行政主管部门向社会公告；市和旗县区人民政府其他有关部门批准的地名，自按规定报送备案之日起15日内，由同级人民政府地名行政主管部门向社会公告。
日数余量 · 「自批准之日起15日内」
-/
def check_9eac690d36ba_13 := remaining .day 15
theorem rule_9eac690d36ba_13 (used : Nat) :
    (∃ r : Int, check_9eac690d36ba_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9eac690d36ba_13 .day 14, check_9eac690d36ba_13 .day 15, check_9eac690d36ba_13 .day 16, check_9eac690d36ba_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文
第二十六条　地名标志有下列情形之一的，市和旗县区人民政府地名行政主管部门应当通知责任单位在10日内进行修复、更换或者调整：
（一）样式、规格不符合国家标准的；
（二）未使用标准地名的；
（三）破损、缺失或者字迹不清、残缺不全的；
（四）设置位置不规范的。
任一情形 · 「地名标志有下列情形之一的，市和旗县区人民政府地名行政主管部门应当通知责任单位在10日内进行修复、更换或者调整：」
-/
def check_9eac690d36ba_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9eac690d36ba_26 (x1 x2 x3 x4 : Bool) :
    check_9eac690d36ba_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9eac690d36ba_26, and_assoc]
example : (check_9eac690d36ba_26 false false false false, check_9eac690d36ba_26 false false false true, check_9eac690d36ba_26 true false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文
第二十七条　任何单位和个人都有权对地名标志设置与管理的不规范行为进行监督。市和旗县区人民政府地名行政主管部门在接到投诉或举报后，应当在15个工作日内给予答复，并及时处理。
工作日数余量 · 「15个工作日内」
-/
def check_9eac690d36ba_27 := remaining .workday 15
theorem rule_9eac690d36ba_27 (used : Nat) :
    (∃ r : Int, check_9eac690d36ba_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_9eac690d36ba_27 .workday 14, check_9eac690d36ba_27 .workday 15, check_9eac690d36ba_27 .workday 16, check_9eac690d36ba_27 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文
第三十一条　违反本条例的规定，在公共场所和有关载体上使用非标准地名或者未按国家规范拼写、译写标准地名的，由市和旗县区人民政府地名行政主管部门责令其限期改正；逾期不改的，对违法单位通报批评，并通知有关主管部门依法处理；对违法单位的法定代表人或者主要负责人、直接负责的主管人员和其他直接责任人员，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_9eac690d36ba_31 := inBand 200000 1000000
theorem rule_9eac690d36ba_31 (fen : Nat) :
    check_9eac690d36ba_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9eac690d36ba_31 199999, check_9eac690d36ba_31 200000, check_9eac690d36ba_31 1000000, check_9eac690d36ba_31 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文
第三十四条　违反本条例的规定，擅自设置、拆除、移动、涂改、遮挡、损毁地名标志的，由地名标志设置、维护和管理部门责令改正并对责任人员处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_9eac690d36ba_34 := inBand 100000 500000
theorem rule_9eac690d36ba_34 (fen : Nat) :
    check_9eac690d36ba_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9eac690d36ba_34 99999, check_9eac690d36ba_34 100000, check_9eac690d36ba_34 500000, check_9eac690d36ba_34 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第五十八条　经批准的控制性详细规划不得擅自修改。组织编制机关应当组织有关部门和专家定期对规划实施情况进行评估论证，通过网站等形式征求公众意见。
有下列情形之一的，组织编制机关可以向原审批机关申请修改控制性详细规划：
（一）编制依据发生变更，确需修改的；
（二）因公共利益需要，确需修改的；
（三）经评估论证确需修改的；
（四）原审批机关认为应当修改的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关可以向原审批机关申请修改控制性详细规划：」
-/
def check_24cb41f81f3e_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_24cb41f81f3e_58 (x1 x2 x3 x4 : Bool) :
    check_24cb41f81f3e_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_24cb41f81f3e_58, and_assoc]
example : (check_24cb41f81f3e_58 false false false false, check_24cb41f81f3e_58 false false false true, check_24cb41f81f3e_58 true false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第十五条　市人民政府住房和城乡建设主管部门按照城市道路设施建设规划和年度建设计划，负责统筹城市道路地下管线施工。供水管网实施竣工验收时，应当邀请供水企业等相关单位参加。
建设工程配套建设的供水设施，建设单位依法对供水工程及设施组织竣工验收时，应当通知供水企业参加。未经验收或者验收不合格的供水工程及设施，不得投入使用。验收合格的，建设单位应当向供水企业办理管理维护手续后，方可投入使用。
建设单位在供水工程及设施竣工验收合格之日起三十日内，应当向市人民政府供水行政主管部门备案，将消防设施位置标识资料向消防部门备案，并在三个月内向城乡建设档案管理机构及公共供水企业移交完整的供水工程档案。
日数余量 · 「三十日内」
-/
def check_b3d531296679_15 := remaining .day 30
theorem rule_b3d531296679_15 (used : Nat) :
    (∃ r : Int, check_b3d531296679_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b3d531296679_15 .day 29, check_b3d531296679_15 .day 30, check_b3d531296679_15 .day 31, check_b3d531296679_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第三十四条　供水企业应当建立并公布供水服务承诺制度和受理投诉制度、供水服务标准、设置经营和维修服务网点，接受公众监督。
供水企业应当设立二十四小时服务专线，受理用水户的报修、查询、投诉、举报，及时处理、答复用水户反映的用水问题。用水户反映供水设施跑漏水的，应当立即派人维修，其他故障应当在十二小时内派人维修；非技术性投诉应当在三个工作日内答复，服务质量问题应当在二个工作日内答复。
工作日数余量 · 「三个工作日内」
-/
def check_b3d531296679_34 := remaining .workday 3
theorem rule_b3d531296679_34 (used : Nat) :
    (∃ r : Int, check_b3d531296679_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b3d531296679_34 .workday 2, check_b3d531296679_34 .workday 3, check_b3d531296679_34 .workday 4, check_b3d531296679_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第三十九条　用水户应当在用水缴费通知单确认的截止之日起十五日内缴纳水费；逾期不缴纳水费的，供水企业可以按日收取千分之五违约金。经供水企业催缴逾期一个月以上不缴纳水费的，可暂停或者限制供水；用户缴清欠费后，供水企业应当在二十四小时内恢复供水。报装对户用水，应当在水费全部结清之后办理对户手续。
日数余量 · 「十五日内」
-/
def check_b3d531296679_39 := remaining .day 15
theorem rule_b3d531296679_39 (used : Nat) :
    (∃ r : Int, check_b3d531296679_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b3d531296679_39 .day 14, check_b3d531296679_39 .day 15, check_b3d531296679_39 .day 16, check_b3d531296679_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第四十三条　非居民用水户改变用水类别、扩大用水范围、变更户名、水表分户、移表、停止或者暂停用水的，应当向供水企业办理变更手续，供水企业应当在十个工作日内办理完毕具体业务。
工作日数余量 · 「十个工作日内」
-/
def check_b3d531296679_43 := remaining .workday 10
theorem rule_b3d531296679_43 (used : Nat) :
    (∃ r : Int, check_b3d531296679_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b3d531296679_43 .workday 9, check_b3d531296679_43 .workday 10, check_b3d531296679_43 .workday 11, check_b3d531296679_43 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第五十六条　违反本条例规定，拒绝、阻挠供水企业抢修作业的，由供水行政主管部门责令改正，处2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_b3d531296679_56 := inBand 200000 500000
theorem rule_b3d531296679_56 (fen : Nat) :
    check_b3d531296679_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_b3d531296679_56 199999, check_b3d531296679_56 200000, check_b3d531296679_56 500000, check_b3d531296679_56 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第五十七条　违反本条例规定，供水企业对其负责维修养护的供水设施发生事故未进行抢修的，由供水行政主管部门责令立即抢修，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_b3d531296679_57 := inBand 500000 2000000
theorem rule_b3d531296679_57 (fen : Nat) :
    check_b3d531296679_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b3d531296679_57 499999, check_b3d531296679_57 500000, check_b3d531296679_57 2000000, check_b3d531296679_57 2000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第五十八条　违反本条例规定，对供水设施造成损坏，严重影响正常供水的，由供水行政主管部门责令停止违法行为，处10万元以上20万元以下罚款；造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_b3d531296679_58 := inBand 10000000 20000000
theorem rule_b3d531296679_58 (fen : Nat) :
    check_b3d531296679_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_b3d531296679_58 9999999, check_b3d531296679_58 10000000, check_b3d531296679_58 20000000, check_b3d531296679_58 20000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第五十九条　违反本条例规定，妨碍供水设施正常运行的，由供水行政主管部门责令停止违法行为，对公民处1000元以上3000元以下罚款，对法人或者其他组织处5000元以上1万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_b3d531296679_59 := inBand 100000 300000
theorem rule_b3d531296679_59 (fen : Nat) :
    check_b3d531296679_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_b3d531296679_59 99999, check_b3d531296679_59 100000, check_b3d531296679_59 300000, check_b3d531296679_59 300001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第六十条　违反本条例规定，擅自连接城市供水管道非法取用、转供公共供水、擅自开启消火栓等闸阀取水、绕过结算水表接管取水或者在结算水表内外直接装泵取水的，由供水行政主管部门责令限期改正，对公民处1000元以上5000元以下罚款，对法人或者其他组织处5000元以上2万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_b3d531296679_60 := inBand 100000 500000
theorem rule_b3d531296679_60 (fen : Nat) :
    check_b3d531296679_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b3d531296679_60 99999, check_b3d531296679_60 100000, check_b3d531296679_60 500000, check_b3d531296679_60 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第六十二条　违反本条例规定，供水企业擅自停止供水的，由供水行政主管部门责令限期改正，处5万元以上10万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_b3d531296679_62 := inBand 5000000 10000000
theorem rule_b3d531296679_62 (fen : Nat) :
    check_b3d531296679_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b3d531296679_62 4999999, check_b3d531296679_62 5000000, check_b3d531296679_62 10000000, check_b3d531296679_62 10000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第六十三条　违反本条例规定，供水企业未在规定时间内处理用水户投诉或者反映的问题的，由供水行政主管部门责令限期改正，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_b3d531296679_63 := inBand 100000 500000
theorem rule_b3d531296679_63 (fen : Nat) :
    check_b3d531296679_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b3d531296679_63 99999, check_b3d531296679_63 100000, check_b3d531296679_63 500000, check_b3d531296679_63 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第六十四条　违反本条例规定，供水企业未按规定对供水设施进行清洗、消毒的，由供水行政主管部门责令限期改正，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b3d531296679_64 := inBand 1000000 5000000
theorem rule_b3d531296679_64 (fen : Nat) :
    check_b3d531296679_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b3d531296679_64 999999, check_b3d531296679_64 1000000, check_b3d531296679_64 5000000, check_b3d531296679_64 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文
第十八条　在供热主管网及其附属设施安全保护范围内禁止下列行为：
（一）修建建筑物、构筑物、敷设管线；
（二）挖坑、掘土、打桩、顶进作业；
（三）爆破作业；
（四）堆放垃圾、杂物、易燃易爆物品；
（五）排放污水、废水，倾倒腐蚀性物品；
（六）擅自改变、拆卸或者移动供热管网、井盖、阀门、仪表及标志等设施；
（七）其他可能危害供热设施安全的行为。
禁止行为 · 「在供热主管网及其附属设施安全保护范围内禁止下列行为：」
-/
def check_56ef24c27cfe_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_56ef24c27cfe_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_56ef24c27cfe_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_56ef24c27cfe_18, and_assoc]
example : (check_56ef24c27cfe_18 false false false false false false false, check_56ef24c27cfe_18 false false false false false false true, check_56ef24c27cfe_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文
第二十三条　热用户需要停止用热的，应当在供热期开始三十日前向供热单位提出申请，并办理相关手续。供热单位应当在接到申请后十日内给予书面答复；对不同意停止供热的，应当说明理由。
停止用热期限由供用热双方约定。停止用热后，在约定期限内热用户不得擅自恢复用热。
未分户控制的热用户提出停止供热的申请经供热单位同意后，应当自行清理供热设施周边障碍物，由供热单位对供热系统进行施工处理。
停止用热的热用户应当向供热单位交纳热费总额百分之三十的基本热费。
供热单位不得向办理停热或者恢复供热的热用户收取或者变相收取施工材料费以及人工费。
日数余量 · 「十日内」
-/
def check_56ef24c27cfe_23 := remaining .day 10
theorem rule_56ef24c27cfe_23 (used : Nat) :
    (∃ r : Int, check_56ef24c27cfe_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_56ef24c27cfe_23 .day 9, check_56ef24c27cfe_23 .day 10, check_56ef24c27cfe_23 .day 11, check_56ef24c27cfe_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文
第三十条　任何单位或者个人不得有下列行为：
（一）擅自入网用热；
（二）擅自连接或者隔断供热设施；
（三）擅自挪动、改动热力计量仪表及其他附件；
（四）擅自在室内采暖设施上安装水嘴、水泵、排气阀、加装散热器和取用供热管道内的循环水；
（五）其他损害供热设施或者影响供热质量的行为。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_56ef24c27cfe_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_56ef24c27cfe_30 (x1 x2 x3 x4 x5 : Bool) :
    check_56ef24c27cfe_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_56ef24c27cfe_30, and_assoc]
example : (check_56ef24c27cfe_30 false false false false false, check_56ef24c27cfe_30 false false false false true, check_56ef24c27cfe_30 true false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文
第四十三条　违反第七条第二款规定，擅自占用供热设施用地或者改变其用途的，由供热行政主管部门责令限期改正，退出所占用地，并处2万元以上3万元以下罚款。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def check_56ef24c27cfe_43 := inBand 2000000 3000000
theorem rule_56ef24c27cfe_43 (fen : Nat) :
    check_56ef24c27cfe_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_56ef24c27cfe_43 1999999, check_56ef24c27cfe_43 2000000, check_56ef24c27cfe_43 3000000, check_56ef24c27cfe_43 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文
第四十四条　违反本条例第十一条规定，新建房屋供热设施设计方案达不到要求的，责令其限期改正，拒不改正的，不予发放建筑工程施工许可证。未按照设计方案施工的，由供热行政主管部门责令限期改正，处2万元以上3万元以下罚款，拒不改正的，不予验收备案。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def check_56ef24c27cfe_44 := inBand 2000000 3000000
theorem rule_56ef24c27cfe_44 (fen : Nat) :
    check_56ef24c27cfe_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_56ef24c27cfe_44 1999999, check_56ef24c27cfe_44 2000000, check_56ef24c27cfe_44 3000000, check_56ef24c27cfe_44 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文
第四十五条　供热单位违反本条例规定，由供热行政主管部门按照下列规定予以处罚：
（一）违反第十六条第一款规定，热源单位、建设单位和供热单位，未对其管理的供热设施进行定期检查、维护和更新改造，影响供热设施安全运行的，责令限期改正，处1万元以上3万元以下罚款；
（二）违反第十八条规定的，责令限期改正、采取补救措施；逾期未改正、补救的，对单位处1万元以上5万元以下罚款，对个人处500元以上5000元以下罚款；造成损失的，依法承担赔偿责任；
（三）违反第十九条规定，未取得供热经营许可证从事供热经营活动的，责令停止违法行为，限期改正，处1万元以上5万元以下罚款；
（四）违反第二十一条、第二十六条第一款、第二十八条规定，未提前做好供热准备工作、不按规定测温、对热用户反映的问题未及时处理、不向社会公布承诺服务质量和标准的，责令限期改正；逾期未改正的，处1000元以上5000元以下罚款；
（五）违反第二十四条第三款规定，未经批准，推迟或者擅自停止供热的，责令改正，退还热用户相应热费，处5万元以上10万元以下罚款；
（六）违反第二十五条第一款规定的，责令限期改正；因供热单位责任导致室内温度低于18℃，二十四小时内仍未改正的，供热单位应当退还室内温度未达到规定温度期间的热费；未按照规定给予热用户补偿或者退还热费的，处5万元以上10万元以下罚款；
（七）违反第三十条规定的，责令限期改正、采取补救措施；逾期未改正、补救的，对单位处5000元以下罚款，对个人处500元以下罚款；造成损失的，依法承担赔偿责任；
（八）违反第三十八条第一款、第三十九条规定，停热八小时以上未及时通知热用户的，处1000元以上5000元以下罚款；供热设施发生故障，未立即组织抢修恢复供热的，责令限期恢复，处5000元以上2万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_56ef24c27cfe_45 := inBand 1000000 3000000
theorem rule_56ef24c27cfe_45 (fen : Nat) :
    check_56ef24c27cfe_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_56ef24c27cfe_45 999999, check_56ef24c27cfe_45 1000000, check_56ef24c27cfe_45 3000000, check_56ef24c27cfe_45 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文
第四十六条　违反本条例第十六条第二款规定，供热单位违反规定挪用设施折旧费的，由供热行政主管部门责令限期返还，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_56ef24c27cfe_46 := inBand 1000000 3000000
theorem rule_56ef24c27cfe_46 (fen : Nat) :
    check_56ef24c27cfe_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_56ef24c27cfe_46 999999, check_56ef24c27cfe_46 1000000, check_56ef24c27cfe_46 3000000, check_56ef24c27cfe_46 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第二十六条　乘客享有获得安全、便捷客运服务的权利。经营者及其从业人员有下列情形之一的，乘客可以拒绝支付或者要求退还车费：
（一）未明码标价或者未按照规定票价收费的；
（二）装有电子读卡机的车辆因电子读卡机未开启或者发生故障，导致持有电子乘车卡的乘客无法使用电子乘车卡的；
（三）车辆运营中发生故障不能正常行驶时，驾驶员、乘务员无法安排换乘同线路同方向车辆的。
任一情形 · 「经营者及其从业人员有下列情形之一的，乘客可以拒绝支付或者要求退还车费：」
-/
def check_207b63113ee8_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_207b63113ee8_26 (x1 x2 x3 : Bool) :
    check_207b63113ee8_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_207b63113ee8_26, and_assoc]
example : (check_207b63113ee8_26 false false false, check_207b63113ee8_26 false false true, check_207b63113ee8_26 true false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第三十一条　违反本条例第十六条规定，未经许可擅自从事城市公共汽车经营活动的，由监管部门责令改正，并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_207b63113ee8_31 := inBand 1000000 3000000
theorem rule_207b63113ee8_31 (fen : Nat) :
    check_207b63113ee8_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_207b63113ee8_31 999999, check_207b63113ee8_31 1000000, check_207b63113ee8_31 3000000, check_207b63113ee8_31 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第三十二条　违反本条例规定，城市公共汽车经营者有下列行为之一的，由监管部门责令改正，并处5000元以上1万元以下罚款：
(一)违反第十八条第一款规定，经营者安排未取得驾驶员客运服务资格证人员从事城市公共汽车驾驶活动的；
(二)违反第十九条规定，涂改、出租、出借或者转让运营证和驾驶员客运服务资格证的；
(三)违反第二十一条第(五)、(九)项规定，未按照审批的线路、班次、站点和时间组织运营的，擅自停业、歇业或者终止运营的。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_207b63113ee8_32 := inBand 500000 1000000
theorem rule_207b63113ee8_32 (fen : Nat) :
    check_207b63113ee8_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_207b63113ee8_32 499999, check_207b63113ee8_32 500000, check_207b63113ee8_32 1000000, check_207b63113ee8_32 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第三十三条　违反本条例第二十四条第(二)、(五)项规定，城市公共汽车从业人员越站或者在站点滞留等候乘客的，抢客、中途逐客、无正当理由拒载的，由监管部门责令改正，并对所属经营者处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_207b63113ee8_33 := inBand 100000 500000
theorem rule_207b63113ee8_33 (fen : Nat) :
    check_207b63113ee8_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_207b63113ee8_33 99999, check_207b63113ee8_33 100000, check_207b63113ee8_33 500000, check_207b63113ee8_33 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第三十四条　违反本条例第三十条规定，有下列行为之一的，由监管部门责令改正，并处500元以上3000元以下罚款；造成损失的，依法承担赔偿责任：
(一)损坏、关闭、拆除城市公共汽车客运服务设施或者移做他用的；
(二)覆盖、涂改、污损、毁坏或者迁移、拆除站牌的。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_207b63113ee8_34 := inBand 50000 300000
theorem rule_207b63113ee8_34 (fen : Nat) :
    check_207b63113ee8_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_207b63113ee8_34 49999, check_207b63113ee8_34 50000, check_207b63113ee8_34 300000, check_207b63113ee8_34 300001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文
第十条　商品房销售包括商品房预售和商品房现售，鼓励和推行商品房现售。
房地产开发企业销售商品房，应当自商品房买卖合同签订之日起三十日内向住房城乡建设主管部门和自然资源主管部门登记备案。经备案的商品房买卖合同可以作为当事人办理不动产登记、银行贷款、住房公积金提取、涉税业务等的依据。
日数余量 · 「自商品房买卖合同签订之日起三十日内」
-/
def check_fc7e751185bc_10 := remaining .day 30
theorem rule_fc7e751185bc_10 (used : Nat) :
    (∃ r : Int, check_fc7e751185bc_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fc7e751185bc_10 .day 29, check_fc7e751185bc_10 .day 30, check_fc7e751185bc_10 .day 31, check_fc7e751185bc_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文
第二十五条　从事房地产中介业务，应当设立相应的房地产中介服务机构。设立房地产中介服务机构应当具备下列条件：
（一）有自己的名称、组织机构、固定的服务场所、符合法定数量的财产和经费；
（二）有足够数量的专业人员；
（三）法律、行政法规规定的其他条件。
全部条件 · 「设立房地产中介服务机构应当具备下列条件：」
-/
def check_fc7e751185bc_25 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_fc7e751185bc_25 (x1 x2 x3 : Bool) :
    check_fc7e751185bc_25 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_fc7e751185bc_25, and_assoc]
example : (check_fc7e751185bc_25 true true true, check_fc7e751185bc_25 true true false, check_fc7e751185bc_25 false true true) =
    (true, false, false) := by decide

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文
第三十一条　房地产中介服务机构及中介服务人员在房地产中介服务活动中不得有下列行为：
（一）索取、收受委托合同以外的酬金或者其他财物，或者利用工作之便，牟取其他不正当的利益；
（二）允许他人以自己的名义从事房地产中介业务；
（三）同时在两个或者两个以上中介服务机构执业；
（四）与一方当事人串通损害另一方当事人利益；
（五）法律、法规禁止的其他行为。
禁止行为 · 「房地产中介服务机构及中介服务人员在房地产中介服务活动中不得有下列行为：」
-/
def check_fc7e751185bc_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fc7e751185bc_31 (x1 x2 x3 x4 x5 : Bool) :
    check_fc7e751185bc_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fc7e751185bc_31, and_assoc]
example : (check_fc7e751185bc_31 false false false false false, check_fc7e751185bc_31 false false false false true, check_fc7e751185bc_31 true false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文
第二十八条　树木有下列情形之一的，经城市绿化主管部门批准可以砍伐：
（一）已经死亡的；
（二）危及人身或者公共安全的；
（三）发生检疫性病虫害或者其他严重病虫害；
（四）郁闭林间伐或者更新改造需要且无移植价值的。
任一情形 · 「树木有下列情形之一的，经城市绿化主管部门批准可以砍伐：」
-/
def check_e4c762e9c138_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e4c762e9c138_28 (x1 x2 x3 x4 : Bool) :
    check_e4c762e9c138_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e4c762e9c138_28, and_assoc]
example : (check_e4c762e9c138_28 false false false false, check_e4c762e9c138_28 false false false true, check_e4c762e9c138_28 true false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文
第二十九条　除城市绿化主管部门承担的绿化建设改造任务外，树木有下列情形之一的，经行政审批部门批准，可以移植：
（一）城市基础设施维护需要；
（二）发现检疫性或者新传入的危险性有害生物；
（三）严重影响居民采光、通风和居住安全；
（四）对人身安全、交通安全或者其他设施构成威胁；
（五）其他城市建设需要。
任一情形 · 「除城市绿化主管部门承担的绿化建设改造任务外，树木有下列情形之一的，经行政审批部门批准，可以移植：」
-/
def check_e4c762e9c138_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e4c762e9c138_29 (x1 x2 x3 x4 x5 : Bool) :
    check_e4c762e9c138_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e4c762e9c138_29, and_assoc]
example : (check_e4c762e9c138_29 false false false false false, check_e4c762e9c138_29 false false false false true, check_e4c762e9c138_29 true false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文
第三十一条　在城市绿地范围内，不得有下列行为：
（一）倾倒垃圾、排放污水，堆放杂物及有毒有害物质；
（二）利用树木作为支撑物或者固定物；
（三）在树木和绿化设施上涂写、刻画、悬挂物品；
（四）攀、折、钉、拴、腐蚀树木，采摘花草果实，挖根、剥离树皮，踩踏草坪；
（五）放养家禽、家畜；
（六）用火、燃放烟花爆竹；
（七）行驶、停放车辆；
（八）擅自进行经营活动；
（九）擅自拦河截溪、挖砂取土；
（十）其他破坏城市绿化及其设施的行为。
禁止行为 · 「在城市绿地范围内，不得有下列行为：」
-/
def check_e4c762e9c138_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e4c762e9c138_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e4c762e9c138_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e4c762e9c138_31, and_assoc]
example : (check_e4c762e9c138_31 false false false false false false false false false false, check_e4c762e9c138_31 false false false false false false false false false true, check_e4c762e9c138_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文
第三十二条　因抢险救灾等紧急情况确需砍伐、移植、修剪树木或者采取其他必要行为的，可以先行砍伐、移植、修剪或者采取其他必要行为，险情排除后应当及时通知城市绿化主管部门，并在五日内补办审批手续。
日数余量 · 「五日内」
-/
def check_e4c762e9c138_32 := remaining .day 5
theorem rule_e4c762e9c138_32 (used : Nat) :
    (∃ r : Int, check_e4c762e9c138_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e4c762e9c138_32 .day 4, check_e4c762e9c138_32 .day 5, check_e4c762e9c138_32 .day 6, check_e4c762e9c138_32 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文
第五十二条　违反本条例第三十一条规定的，责令改正。倾倒垃圾、排放污水、堆放杂物及有毒有害物质、利用树木作为支撑物或者固定物的，在树木和绿化设施上涂写、刻画、悬挂物品的，攀、折、钉、拴、腐蚀树木，采摘花草果实，挖根、剥离树皮，踩踏草坪，放养家禽、家畜，用火、燃放烟花爆竹，行驶、停放车辆的，擅自进行经营活动的，每次或者每处可以处一百元以上五百元以下罚款；擅自挖砂取土的，处一万元以上三万元以下罚款。有以上行为，造成绿化设施损坏和绿化植物损伤的，处该设施或者该植物价值三倍的罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e4c762e9c138_52 := inBand 10000 50000
theorem rule_e4c762e9c138_52 (fen : Nat) :
    check_e4c762e9c138_52 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e4c762e9c138_52 9999, check_e4c762e9c138_52 10000, check_e4c762e9c138_52 50000, check_e4c762e9c138_52 50001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文
第五十三条　违反本条例第三十四条规定的，责令停止侵害；造成树木损坏的，处三万元以上五万元以下罚款；造成树木死亡的，处该树木价值十倍罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_e4c762e9c138_53 := inBand 3000000 5000000
theorem rule_e4c762e9c138_53 (fen : Nat) :
    check_e4c762e9c138_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_e4c762e9c138_53 2999999, check_e4c762e9c138_53 3000000, check_e4c762e9c138_53 5000000, check_e4c762e9c138_53 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第二十条　在城市道路设施管理范围内禁止下列行为：
（一）擅自挖掘、占用城市道路的；
（二）擅自拆除、迁移城市道路设施的；
（三）擅自接用城市道路照明设施电源的；
（四）货车散装运输垃圾、沙石等物品以致运输品掉落、遗撒污损道路的； 
（五）其他损坏城市道路设施的行为。
禁止行为 · 「在城市道路设施管理范围内禁止下列行为：」
-/
def check_096d2dc21377_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_096d2dc21377_20 (x1 x2 x3 x4 x5 : Bool) :
    check_096d2dc21377_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_096d2dc21377_20, and_assoc]
example : (check_096d2dc21377_20 false false false false false, check_096d2dc21377_20 false false false false true, check_096d2dc21377_20 true false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第二十三条　  经批准挖掘城市道路的，应当按照下列规定施工；
 (一)按批准的地域、范围、时间和要求进行施工，对线路较长的应当分段进行，工程量较小的应当在夜间施工；
 (二)在主干道路上进行横穿道路施工的,优先采用顶管等不破坏路面的先进技术；  
(三)挖掘现场应当设置交通安全护栏和警示标志,确保现场安全；
 (四)工程竣工时,应当将回填土分层夯实,并及时清理余土废料；
 (五)挖掘形成的地下设施检查井盖应当与路面保持平整；
 (六)施工结束后,应当及时通知市市政设施管理部门验收。
市市政设施管理部门应当对经批准挖掘城市道路的施工现场进行全程监管,施工结束经验收合格的，应当在三日内修复路面。
日数余量 · 「三日内」
-/
def check_096d2dc21377_23 := remaining .day 3
theorem rule_096d2dc21377_23 (used : Nat) :
    (∃ r : Int, check_096d2dc21377_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_096d2dc21377_23 .day 2, check_096d2dc21377_23 .day 3, check_096d2dc21377_23 .day 4, check_096d2dc21377_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第二十六条　城市供水、排水、燃气、供热、供电、通信等部门因紧急抢修未能事先办理城市道路挖掘批准手续的，应当在抢修的同时通知市市政设施管理部门和公安交通管理部门，并于故障发生后的两个工作日内办理城市道路挖掘批准手续。
工作日数余量 · 「两个工作日内」
-/
def check_096d2dc21377_26 := remaining .workday 2
theorem rule_096d2dc21377_26 (used : Nat) :
    (∃ r : Int, check_096d2dc21377_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_096d2dc21377_26 .workday 1, check_096d2dc21377_26 .workday 2, check_096d2dc21377_26 .workday 3, check_096d2dc21377_26 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第三十一条　违反本条例规定，开发区、住宅小区内道路设施规划、建设与城市道路设施专业规划要求不符的，由市城乡建设行政主管部门责令限期改正，可以并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_096d2dc21377_31 := inBand 100000 500000
theorem rule_096d2dc21377_31 (fen : Nat) :
    check_096d2dc21377_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_096d2dc21377_31 99999, check_096d2dc21377_31 100000, check_096d2dc21377_31 500000, check_096d2dc21377_31 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第三十六条　  违反本条例规定,未经批准挖掘或者占用城市道路设施的,由市城乡建设行政主管部门责令限期改正,恢复原状,赔偿损失,并补缴道路挖掘修复费,可以并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_096d2dc21377_36 := inBand 200000 1000000
theorem rule_096d2dc21377_36 (fen : Nat) :
    check_096d2dc21377_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_096d2dc21377_36 199999, check_096d2dc21377_36 200000, check_096d2dc21377_36 1000000, check_096d2dc21377_36 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第三十七条　  违反本条例规定，有下列行为之一的，由市城乡建设行政主管部门责令限期改正，并处一千元以上二千元以下罚款；
对城市道路设施造成损害的，承担赔偿责任：
（一）擅自拆除、迁移城市道路设施的；
（二）擅自接用城市道路照明设施电源的；
（三）货车散装运输垃圾、沙石等物品以致运输品掉落、遗撒污损道路的；
（四）其他损坏城市道路设施的行为。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_096d2dc21377_37 := inBand 100000 200000
theorem rule_096d2dc21377_37 (fen : Nat) :
    check_096d2dc21377_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_096d2dc21377_37 99999, check_096d2dc21377_37 100000, check_096d2dc21377_37 200000, check_096d2dc21377_37 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第四十条　违反本条例规定，擅自超过原设计标准使用城市道路设施的，由市城乡建设行政主管部门责令改正，可以并处二千元以上一万元以下罚款；造成城市道路设施损坏的，承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_096d2dc21377_40 := inBand 200000 1000000
theorem rule_096d2dc21377_40 (fen : Nat) :
    check_096d2dc21377_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_096d2dc21377_40 199999, check_096d2dc21377_40 200000, check_096d2dc21377_40 1000000, check_096d2dc21377_40 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文
第二十六条　违反本条例第二十三条规定，擅自移动、毁损保护区域边界标志和保护设施的，由属地旗、区城管执法主管部门责令限期整改、恢复原状或者采取其他补救措施，并处500元以上2000元以下罚款，造成损失的，依法承担赔偿责任。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_ccca55c5d98f_26 := inBand 50000 200000
theorem rule_ccca55c5d98f_26 (fen : Nat) :
    check_ccca55c5d98f_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ccca55c5d98f_26 49999, check_ccca55c5d98f_26 50000, check_ccca55c5d98f_26 200000, check_ccca55c5d98f_26 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文
第二十七条　违反本条例第二十三条规定，在禁火区内吸烟、烧烤，焚烧垃圾、秸秆、落叶，燃放孔明灯、明火祭奠，由属地旗、区林业和草原主管部门责令停止违法行为，并处500元以上3000元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条规定，携带动植物疫原体进入大青山前坡生态保护区域的，由属地旗、区林业和草原主管部门责令停止违法行为，并处5000元以上1万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_ccca55c5d98f_27 := inBand 50000 300000
theorem rule_ccca55c5d98f_27 (fen : Nat) :
    check_ccca55c5d98f_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_ccca55c5d98f_27 49999, check_ccca55c5d98f_27 50000, check_ccca55c5d98f_27 300000, check_ccca55c5d98f_27 300001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文
第十六条　在大黑河郊野公园游览区域内，禁止下列行为：
（一）擅自移动、损毁保护标志和保护设施；
（二）设置养殖场、放牧，捕猎鸟兽、捕捞鱼类，在规定区域外垂钓；
（三）洗涤污物、清洗机动车辆，在规定区域外游泳、洗澡；
（四）露天焚烧垃圾、秸秆、落叶，明火祭奠，在规定区域外搭建帐篷、烧烤野炊；
（五）随地吐痰、便溺，随意涂写、刻划、张贴；
（六）乱扔、乱倒垃圾及废弃物，排放、倾倒污水，贮存、倾倒、堆放、丢弃、遗撒固体废物；
（七）砍伐、损坏树木，占用、破坏绿地植被；
（八）破坏各类基础设施和休闲景观设施，在规定区域外停放机动车辆；
（九）携带动植物疫原体进入大黑河郊野公园；
（十）在开放水域养殖、投放外来物种和其他非本地物种种质资源；
（十一）使用剧毒、高毒、高残留农药；
（十二）其他破坏生态环境的行为。
禁止行为 · 「在大黑河郊野公园游览区域内，禁止下列行为：」
-/
def check_e2fa5d33bf04_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_e2fa5d33bf04_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_e2fa5d33bf04_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_e2fa5d33bf04_16, and_assoc]
example : (check_e2fa5d33bf04_16 false false false false false false false false false false false false, check_e2fa5d33bf04_16 false false false false false false false false false false false true, check_e2fa5d33bf04_16 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文
第二十九条　违反本条例第十六条第一项规定，擅自移动、损毁保护标志和保护设施的，由属地旗、区人民政府城市管理综合执法部门责令改正，处500元以上2000元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十六条第九项规定，携带动植物疫原体进入大黑河郊野公园生态保护区域的，由属地旗、区人民政府林业草原主管部门责令停止违法行为，处5000元以上1万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_e2fa5d33bf04_29 := inBand 50000 200000
theorem rule_e2fa5d33bf04_29 (fen : Nat) :
    check_e2fa5d33bf04_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e2fa5d33bf04_29 49999, check_e2fa5d33bf04_29 50000, check_e2fa5d33bf04_29 200000, check_e2fa5d33bf04_29 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文
第三十一条　市人民政府住房城乡建设、自然资源、城市管理综合执法、文化旅游、水务、林业草原、生态环境、应急管理、市场监督管理、农牧以及园林建设等相关部门，土默特左旗、玉泉区、赛罕区人民政府及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照要求编制大黑河郊野公园总体规划、专项规划，未经批准擅自变更或者调整大黑河郊野公园总体规划、专项规划；
（二）批准禁止的建设项目；
（三）未制定管理制度，未尽到管理责任；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「市人民政府住房城乡建设、自然资源、城市管理综合执法、文化旅游、水务、林业草原、生态环境、应急管理、市场监督管理、农牧以及园林建设等相关部门，土默特左旗、玉泉区、赛罕区人民政府及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_e2fa5d33bf04_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e2fa5d33bf04_31 (x1 x2 x3 x4 : Bool) :
    check_e2fa5d33bf04_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e2fa5d33bf04_31, and_assoc]
example : (check_e2fa5d33bf04_31 false false false false, check_e2fa5d33bf04_31 false false false true, check_e2fa5d33bf04_31 true false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第十条　经营者按照规定的条件取得出租汽车经营权并签订经营协议后，持相关材料到交通运输主管部门办理道路运输经营许可证；交通运输主管部门应当在十日内核发道路运输经营许可证。
日数余量 · 「十日内」
-/
def check_36f1bc958b6e_10 := remaining .day 10
theorem rule_36f1bc958b6e_10 (used : Nat) :
    (∃ r : Int, check_36f1bc958b6e_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_36f1bc958b6e_10 .day 9, check_36f1bc958b6e_10 .day 10, check_36f1bc958b6e_10 .day 11, check_36f1bc958b6e_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第十三条　有下列情形之一的，交通运输主管部门应当收回相应的经营权：
（一）取得经营许可后无正当理由超过一百八十天不投入符合要求的车辆运营或者运营后连续一百八十天以上停运的；
（二）违反经营协议有关条款的；
（三）与车辆经营权相对应的车辆被吊销巡游车运输证的；
（四）巡游车车辆经营权期限届满未申请延续或者未被准许延续的。
任一情形 · 「有下列情形之一的，交通运输主管部门应当收回相应的经营权：」
-/
def check_36f1bc958b6e_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_36f1bc958b6e_13 (x1 x2 x3 x4 : Bool) :
    check_36f1bc958b6e_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_36f1bc958b6e_13, and_assoc]
example : (check_36f1bc958b6e_13 false false false false, check_36f1bc958b6e_13 false false false true, check_36f1bc958b6e_13 true false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第二十四条　乘客有下列情形之一的，出租汽车驾驶员可以拒绝或者中途终止服务：
（一）要求进入交通管理禁行路段、交通管制路段行驶的；
（二）要求超员或者超速行驶的；
（三）携带物品超过车辆行李箱的容积或者负荷的；
（四）携带易燃、易爆、有毒等危险物品的；
（五）携带污损车辆物品的；
（六）不愿按规定的计费标准支付租费或者不愿承担经过依法收费的设施和路段发生的费用的；
（七）在禁止乘车的路段要求租车的；
（八）侮辱、殴打驾驶员的；
（九）其他违反出租汽车管理、道路交通安全管理和治安管理规定行为的。
任一情形 · 「乘客有下列情形之一的，出租汽车驾驶员可以拒绝或者中途终止服务：」
-/
def check_36f1bc958b6e_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_36f1bc958b6e_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_36f1bc958b6e_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_36f1bc958b6e_24, and_assoc]
example : (check_36f1bc958b6e_24 false false false false false false false false false, check_36f1bc958b6e_24 false false false false false false false false true, check_36f1bc958b6e_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第二十五条　有下列情形之一的，乘客可以拒绝支付租费：
（一）巡游车无计程计价器、不使用计程计价器、计程计价器显示金额不清、不按照计程计价器显示金额收费或者不按照乘客要求出具租费发票的；
（二）出租汽车在起步价里程内发生故障或者事故，无法完成运送服务的；
（三）驾驶员未经乘客同意搭载其他乘客的。
任一情形 · 「有下列情形之一的，乘客可以拒绝支付租费：」
-/
def check_36f1bc958b6e_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_36f1bc958b6e_25 (x1 x2 x3 : Bool) :
    check_36f1bc958b6e_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_36f1bc958b6e_25, and_assoc]
example : (check_36f1bc958b6e_25 false false false, check_36f1bc958b6e_25 false false true, check_36f1bc958b6e_25 true false false) =
    (false, true, true) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第三十九条　违反本条例规定，未取得巡游车道路运输经营许可证从事经营活动或者使用伪造、变造的道路运输经营许可证从事巡游车经营活动的，由交通运输主管部门责令改正，可以扣押车辆，处5000元以上2万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，未取得网约车经营许可证从事经营活动或者使用伪造、变造的网约车经营许可证从事网约车经营活动的，由交通运输主管部门责令改正，处1万元以上3万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，未取得运输证从事经营活动或者使用伪造、变造的运输证从事经营活动的，由交通运输主管部门责令改正，可以扣押车辆，处3000元以上1万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，未取得出租汽车驾驶员从业资格证从事经营活动或者使用伪造、变造的出租汽车驾驶员从业资格证从事经营活动的，由交通运输主管部门责令改正，处200元以上2000元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，出租汽车经营者提前预设目的地和时间，从事经营活动的，由交通运输主管部门责令改正，处1万元以上3万元以下罚款。
违反本条例规定，网约车聚合平台接入未经交通运输主管部门许可的网约车经营者的，由市场监督管理部门责令改正，对每次违法行为处1万元以上3万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_36f1bc958b6e_39 := inBand 500000 2000000
theorem rule_36f1bc958b6e_39 (fen : Nat) :
    check_36f1bc958b6e_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_36f1bc958b6e_39 499999, check_36f1bc958b6e_39 500000, check_36f1bc958b6e_39 2000000, check_36f1bc958b6e_39 2000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第四十条　违反本条例规定，出租汽车提供起点、终点均不在许可的经营区域内经营活动的，由交通运输主管部门责令改正，对巡游车处1000元以上5000元以下罚款，可以扣押车辆；对网约车处3000元以上1万元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_36f1bc958b6e_40 := inBand 100000 500000
theorem rule_36f1bc958b6e_40 (fen : Nat) :
    check_36f1bc958b6e_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_36f1bc958b6e_40 99999, check_36f1bc958b6e_40 100000, check_36f1bc958b6e_40 500000, check_36f1bc958b6e_40 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第四十一条　巡游车公司疏于管理，所属出租汽车三个月内违章车辆台次达到该公司车辆总数百分之五的，由交通运输主管部门责令限期整改，处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_36f1bc958b6e_41 := inBand 500000 1000000
theorem rule_36f1bc958b6e_41 (fen : Nat) :
    check_36f1bc958b6e_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_36f1bc958b6e_41 499999, check_36f1bc958b6e_41 500000, check_36f1bc958b6e_41 1000000, check_36f1bc958b6e_41 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第四十二条　违反本条例规定，网约车经营者有下列行为之一的，由交通运输主管部门责令改正，对每次违法行为处5000元以上1万元以下罚款；情节严重的，处1万元以上3万元以下罚款：
（一）不按照要求向市人民政府交通运输主管部门监管系统实时全量准确传输车辆运营信息，或者不配合相关部门监督检查，未按照规定如实提供与经营活动有关信息的；
（二）实际提供服务的车辆、驾驶员与线上预约的车辆、驾驶员不一致，未如实向乘客提供为其服务的车辆牌照和驾驶员姓名的。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_36f1bc958b6e_42 := inBand 500000 1000000
theorem rule_36f1bc958b6e_42 (fen : Nat) :
    check_36f1bc958b6e_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_36f1bc958b6e_42 499999, check_36f1bc958b6e_42 500000, check_36f1bc958b6e_42 1000000, check_36f1bc958b6e_42 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第四十五条　违反本条例规定，出租汽车驾驶员有下列行为之一的，由交通运输主管部门责令改正，处100元以上500元以下罚款：
（一）未按照规定保证运营设施完好有效的；
（二）未保持车内清洁卫生的；
（三）未在规定位置设置、张贴公司名称、价格标准、服务监督卡（牌）、监督举报电话等服务标志的；
（四）擅自粘贴、悬挂广告、宣传品和其他个性化装饰的。
任一情形 · 「违反本条例规定，出租汽车驾驶员有下列行为之一的，由交通运输主管部门责令改正，处100元以上500元以下罚款：」
-/
def check_36f1bc958b6e_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_36f1bc958b6e_45 (x1 x2 x3 x4 : Bool) :
    check_36f1bc958b6e_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_36f1bc958b6e_45, and_assoc]
example : (check_36f1bc958b6e_45 false false false false, check_36f1bc958b6e_45 false false false true, check_36f1bc958b6e_45 true false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第四十六条　违反本条例规定，出租汽车驾驶员有下列行为之一的，由交通运输主管部门责令改正，处200元以上500元以下罚款：
（一）故意绕道行驶的；
（二）得知乘客去向后拒绝载客或者途中甩客的；
（三）载客后未经乘客同意搭载其他乘客的；
（四）损坏、擅自改动、遮挡、不按照规定使用车载设施设备的；
（五）巡游车进入出租汽车服务管理站点不服从调度，未按照规定上下乘客和停车候客，擅自招揽乘客的；网约车驾驶员违反规定巡游揽客、站点候客的；诱导乘客取消线上订单进行线下交易的；
（六）对举报投诉其服务质量或者对其服务作出不满意评价的乘客实施报复的。
以上同一行为在一年内被查处三次以上的，由交通运输主管部门吊销出租汽车驾驶员从业资格证。
本条例所称一年内是指从当次查处之日起向前推算十二个月。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_36f1bc958b6e_46 := inBand 20000 50000
theorem rule_36f1bc958b6e_46 (fen : Nat) :
    check_36f1bc958b6e_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_36f1bc958b6e_46 19999, check_36f1bc958b6e_46 20000, check_36f1bc958b6e_46 50000, check_36f1bc958b6e_46 50001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第四十七条　违反本条例规定，出租汽车驾驶员不按照计程计价器或者平台显示金额收取租费、擅自提价或者改变计费方法的，由交通运输主管部门责令改正，处500元以上1000元以下罚款。
以上行为在一年内被查处三次以上的，由交通运输主管部门吊销其出租汽车驾驶员从业资格证。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_36f1bc958b6e_47 := inBand 50000 100000
theorem rule_36f1bc958b6e_47 (fen : Nat) :
    check_36f1bc958b6e_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_36f1bc958b6e_47 49999, check_36f1bc958b6e_47 50000, check_36f1bc958b6e_47 100000, check_36f1bc958b6e_47 100001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文
第五十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_b867e2a67988_57 := reached 20260101
theorem rule_b867e2a67988_57 (d : Nat) (h : check_b867e2a67988_57 d) (later : Nat) (le : d ≤ later) :
    check_b867e2a67988_57 later := reached_later h le
example : ¬ check_b867e2a67988_57 20251231 ∧ check_b867e2a67988_57 20260101 := by
  unfold check_b867e2a67988_57 reached
  decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文
第八条　产生排放单位不得有下列行为：
（一）分离后的废弃食用油脂交有环保手续的收集加工单位进行处置，不得擅自转给其它单位和个人处置；
（二）禁止将废弃食用油脂及含废弃食用油脂废水直接排入下水管网或者擅自倾倒；
（三）在生产经营期间，不得擅自闲置或者拆除废弃食用油脂污染防治设施。
禁止行为 · 「产生排放单位不得有下列行为：」
-/
def check_cea6d59afd3e_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cea6d59afd3e_8 (x1 x2 x3 : Bool) :
    check_cea6d59afd3e_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cea6d59afd3e_8, and_assoc]
example : (check_cea6d59afd3e_8 false false false, check_cea6d59afd3e_8 false false true, check_cea6d59afd3e_8 true false false) =
    (false, true, true) := by decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文
第十条　收集加工单位不得有下列行为：
（一）未经生态环境主管部门批准不得擅自销售废弃食用油品；
（二）禁止将废弃食用油脂加工后，再作为食用油脂销售；
（三）在加工生产期间，不得擅自闲置、拆除、关闭污染防治设施或者产生二次污染。
禁止行为 · 「收集加工单位不得有下列行为：」
-/
def check_cea6d59afd3e_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cea6d59afd3e_10 (x1 x2 x3 : Bool) :
    check_cea6d59afd3e_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cea6d59afd3e_10, and_assoc]
example : (check_cea6d59afd3e_10 false false false, check_cea6d59afd3e_10 false false true, check_cea6d59afd3e_10 true false false) =
    (false, true, true) := by decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文
第十一条　违反本条例，有下列行为之一的，由市、旗县生态环境主管部门责令其限期改正，并处3000元以上1万元以下罚款：
（一）未履行废弃食用油脂排放申报登记或者未建立生产经营台账、未执行生产经营月报制度的；
（二）逾期未完成污染治理任务或者未有效将油水分离的；
（三）未按规定使用“废弃食用油脂”识别标志的；
（四）未取得清收证件擅自从事废弃食用油脂收集的。
违反本条例规定，将废弃食用油脂及含油废水直接排入下水管网或者擅自倾倒的，由市、旗县生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处2万元以上20万元以下的罚款。
单位违反本条例规定，在生产经营期间擅自闲置、拆除或者关闭废弃食用油脂污染防治设施或者产生二次污染的，由市、旗县生态环境主管部门责令改正，处10万元以上100万元以下的罚款。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def check_cea6d59afd3e_11 := inBand 300000 1000000
theorem rule_cea6d59afd3e_11 (fen : Nat) :
    check_cea6d59afd3e_11 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_cea6d59afd3e_11 299999, check_cea6d59afd3e_11 300000, check_cea6d59afd3e_11 1000000, check_cea6d59afd3e_11 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文
第十三条　废弃食用油脂加工后再作为食用油脂销售的，由市场监督管理主管部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足1万元的，并处10万元以上15万元以下罚款；货值金额1万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「10万元以上15万元以下罚款」
-/
def check_cea6d59afd3e_13 := inBand 10000000 15000000
theorem rule_cea6d59afd3e_13 (fen : Nat) :
    check_cea6d59afd3e_13 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_cea6d59afd3e_13 9999999, check_cea6d59afd3e_13 10000000, check_cea6d59afd3e_13 15000000, check_cea6d59afd3e_13 15000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文
第十四条　生态环境主管部门和其他相关部门及其工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分，构成犯罪的，依法追究刑事责任：
（一）不按照规定办理环保审批手续或者违反规定进行审批的；
（二）发现违法行为或者接到对违法的举报后不及时予以查处的；　　（三）不按照法定条件或者违反法定程序实施行政处罚的；
（四）有其他不履行环境保护监督管理职责，失职、渎职造成后果的；
（五）有其他滥用职权、循私舞弊行为的。
任一情形 · 「生态环境主管部门和其他相关部门及其工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_cea6d59afd3e_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cea6d59afd3e_14 (x1 x2 x3 x4 x5 : Bool) :
    check_cea6d59afd3e_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cea6d59afd3e_14, and_assoc]
example : (check_cea6d59afd3e_14 false false false false false, check_cea6d59afd3e_14 false false false false true, check_cea6d59afd3e_14 true false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第十七条　招标人或者招标代理机构不得以不合理的条件限制、排斥潜在投标人或者投标人，不得对潜在投标人或者投标人实行歧视待遇。
招标人或者招标代理机构在招标投标活动中有下列情形之一的，视为存在以不合理的条件限制、排斥潜在投标人或者投标人的行为：
（一）未在指定媒介发布招标公告或者在两个以上媒介发布的同一项目的招标公告内容不一致的；
（二）要求投标人在指定地区注册或者设有分支机构、子公司的；
（三）要求投标人购买指定工程保险、使用指定的检验检测等服务机构的；
（四）法律、法规规定的其他以不合理条件限制、排斥潜在投标人的情形。
任一情形 · 「招标人或者招标代理机构在招标投标活动中有下列情形之一的，视为存在以不合理的条件限制、排斥潜在投标人或者投标人的行为：」
-/
def check_ec59706402f5_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ec59706402f5_17 (x1 x2 x3 x4 : Bool) :
    check_ec59706402f5_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ec59706402f5_17, and_assoc]
example : (check_ec59706402f5_17 false false false false, check_ec59706402f5_17 false false false true, check_ec59706402f5_17 true false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第二十二条　投标人在招标投标活动中有下列情形之一的，视为存在串通投标行为：
（一）不同投标人的投标文件由同一电子设备编制、修改、加密或者上传的；
（二）不同投标人的投标文件电子文档记录的网卡（MAC）地址、中央处理器（CPU）序列号或者硬盘序列号等硬件信息相同的；
（三）不同投标人的投标文件（包括电子资料、电子签章）相互混装的；
（四）法律、法规规定的其他串通投标行为。
任一情形 · 「投标人在招标投标活动中有下列情形之一的，视为存在串通投标行为：」
-/
def check_ec59706402f5_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ec59706402f5_22 (x1 x2 x3 x4 : Bool) :
    check_ec59706402f5_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ec59706402f5_22, and_assoc]
example : (check_ec59706402f5_22 false false false false, check_ec59706402f5_22 false false false true, check_ec59706402f5_22 true false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第二十三条　招标投标交易平台运营管理机构以及相关人员在招标投标活动中不得有下列行为：
（一）直接或者间接向他人透露已获取招标文件的潜在投标人的名称、数量、投标文件内容或者对投标文件的评审以及其他可能影响公平竞争的招标投标信息；
（二）向投标人泄露资格审查委员会或者评标委员会成员名单、资格审查或者评标情况等招标投标活动中应当保密的信息或者电子数据信息；
（三）在评标时对评标委员会进行倾向性引导、指使、暗示干预正常评标；
（四）伪造、篡改、损毁平台招标投标数据信息，影响、改变招标投标结果；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「招标投标交易平台运营管理机构以及相关人员在招标投标活动中不得有下列行为：」
-/
def check_ec59706402f5_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ec59706402f5_23 (x1 x2 x3 x4 x5 : Bool) :
    check_ec59706402f5_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ec59706402f5_23, and_assoc]
example : (check_ec59706402f5_23 false false false false false, check_ec59706402f5_23 false false false false true, check_ec59706402f5_23 true false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第二十九条　评标委员会成员应当客观、公正地履行职务，遵守职业道德，对所提出的评审意见承担个人责任。
评标委员会成员在招标投标活动中不得有下列行为：
（一）私下接触投标人，收受投标人或者中介人、其他利害关系人的财物或者其他好处；
（二）评标委员会成员明知与投标人有利害关系而不主动提出回避；
（三）向招标人征询确定中标人的意向或者接受任何单位或者个人明示或者暗示做出倾向或者排斥其他投标人行为；
（四）在评标过程中发表带有倾向性、误导性的言论或者暗示性的意见建议，对特定投标人做出倾向或者排斥其他投标人行为，干扰或者影响其他评标委员会成员公正独立评标；
（五）暗示或者诱导投标人作出澄清、说明或者接受投标人主动提出的澄清、说明；
（六）组建或者加入可能影响公正评标的网络通讯群组，影响评标结果；
（七）法律、法规规定的其他不客观、不公正履行职务的行为。
禁止行为 · 「评标委员会成员在招标投标活动中不得有下列行为：」
-/
def check_ec59706402f5_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ec59706402f5_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ec59706402f5_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ec59706402f5_29, and_assoc]
example : (check_ec59706402f5_29 false false false false false false false, check_ec59706402f5_29 false false false false false false true, check_ec59706402f5_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第三十九条　依法必须进行招标的建设工程，招标人应当自确定中标人之日起十五日内，向住房和城乡建设行政主管部门提交招标投标情况的书面报告。书面报告包括下列内容：
（一）招标投标的基本情况，包括招标范围、招标方式、资格审查、开评标过程和确定中标人的方式及理由等；
（二）相关的文件资料，包括招标公告或者投标邀请书、开标记录表、资格预审文件、招标文件、评标委员会的评标报告、中标人的投标文件。委托办理招标事宜的，还应当附建设工程招标代理委托合同。
日数余量 · 「自确定中标人之日起十五日内」
-/
def check_ec59706402f5_39 := remaining .day 15
theorem rule_ec59706402f5_39 (used : Nat) :
    (∃ r : Int, check_ec59706402f5_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ec59706402f5_39 .day 14, check_ec59706402f5_39 .day 15, check_ec59706402f5_39 .day 16, check_ec59706402f5_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第四十四条　投诉有下列情形之一的，住房和城乡建设行政主管部门不予受理：
（一）投诉人不是招标投标活动的参与者，或者与投诉项目无任何利害关系；
（二）投诉事项不具体，并且未提供有效线索难以查证；
（三）投诉书未按照规定签名或者加盖公章，未提供有效联系方式；
（四）投诉事项已经作出处理决定，并且投诉人没有提出新的证据；
（五）超过投诉时效；
（六）投诉事项应当先提出异议没有提出异议、投诉事项已经进入行政复议或者行政诉讼程序。
任一情形 · 「投诉有下列情形之一的，住房和城乡建设行政主管部门不予受理：」
-/
def check_ec59706402f5_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ec59706402f5_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ec59706402f5_44 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ec59706402f5_44, and_assoc]
example : (check_ec59706402f5_44 false false false false false false, check_ec59706402f5_44 false false false false false true, check_ec59706402f5_44 true false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第五十条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_ec59706402f5_50 := reached 20250901
theorem rule_ec59706402f5_50 (d : Nat) (h : check_ec59706402f5_50 d) (later : Nat) (le : d ≤ later) :
    check_ec59706402f5_50 later := reached_later h le
example : ¬ check_ec59706402f5_50 20250831 ∧ check_ec59706402f5_50 20250901 := by
  unfold check_ec59706402f5_50 reached
  decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第四十三条　违反本条例第十一条第一款第一项规定擅自拆改建筑主体和承重结构，在建筑主体上开设洞口、增设门窗，拆改或者扩大原有门窗尺寸的，责令改正，处5万元以上10万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第十条、第十一条第一款第二项规定擅自实施超过涉及标准和规范增加房屋使用荷载影响房屋使用安全行为的，由旗县区房屋使用安全管理行政主管部门责令限期改正，恢复原状，造成损失的依法承担赔偿责任；逾期不改正的，对房屋使用安全责任人处2万元罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_c6254c05db57_43 := inBand 5000000 10000000
theorem rule_c6254c05db57_43 (fen : Nat) :
    check_c6254c05db57_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c6254c05db57_43 4999999, check_c6254c05db57_43 5000000, check_c6254c05db57_43 10000000, check_c6254c05db57_43 10000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第四十四条　违反本条例第十一条第一款第三项规定擅自实施在房屋顶层搭建建筑物、构筑物影响房屋使用安全行为的，由城市管理行政执法部门责令限期改正，恢复原状，并处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_c6254c05db57_44 := inBand 200000 2000000
theorem rule_c6254c05db57_44 (fen : Nat) :
    check_c6254c05db57_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c6254c05db57_44 199999, check_c6254c05db57_44 200000, check_c6254c05db57_44 2000000, check_c6254c05db57_44 2000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第四十五条　房屋安全鉴定机构违反本条例的规定，有下列行为之一的，由市房屋使用安全管理行政主管部门责令改正，并处4000元以上2万元以下罚款；造成严重后果的，提请有关机关取消其鉴定资格，并处2万元以上10万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）不具备条件而从事房屋安全鉴定活动的；
（二）不按照技术规范程序和标准进行鉴定的；
（三）出具虚假房屋安全鉴定报告的。
房屋安全鉴定机构未依照本条例第二十四条的规定向市房屋使用安全管理行政主管部门报送鉴定报告的，由市房屋使用安全管理行政主管部门责令限期改正；逾期不改正的，处1000元以上5000元以下罚款。
罚款区间 · 「4000元以上2万元以下罚款」
-/
def check_c6254c05db57_45 := inBand 400000 2000000
theorem rule_c6254c05db57_45 (fen : Nat) :
    check_c6254c05db57_45 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_c6254c05db57_45 399999, check_c6254c05db57_45 400000, check_c6254c05db57_45 2000000, check_c6254c05db57_45 2000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第四十六条　违反本条例第二十七条规定，房屋使用安全责任人将未依照规定采取治理措施的危险房屋出租、出借的，由房屋所在地旗县区房屋使用安全管理行政主管部门责令限期改正，没收违法所得；逾期不改正的，处违法所得一倍以上五倍以下罚款，没有违法所得或者违法所得不足1000元的，处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_c6254c05db57_46 := inBand 100000 1000000
theorem rule_c6254c05db57_46 (fen : Nat) :
    check_c6254c05db57_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c6254c05db57_46 99999, check_c6254c05db57_46 100000, check_c6254c05db57_46 1000000, check_c6254c05db57_46 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第四十七条　房屋使用安全责任人拒绝或者拖延履行危险房屋治理责任的，由所在地房屋使用安全管理行政主管部门责令其限期治理；逾期仍不治理的，可以对个人处1000元以上5000元以下罚款，对单位处5000元以上3万元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_c6254c05db57_47 := inBand 100000 500000
theorem rule_c6254c05db57_47 (fen : Nat) :
    check_c6254c05db57_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c6254c05db57_47 99999, check_c6254c05db57_47 100000, check_c6254c05db57_47 500000, check_c6254c05db57_47 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文
第二十九条　旅游行政主管部门及其工作人员应当依法履行职责，对旅游经营办证申请及其他申办事项，法律、法规有规定期限的，应当在规定期限内予以答复;没有规定期限的，应当在三十个工作日内予以答复。
工作日数余量 · 「三十个工作日内」
-/
def check_664afed4335e_29 := remaining .workday 30
theorem rule_664afed4335e_29 (used : Nat) :
    (∃ r : Int, check_664afed4335e_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_664afed4335e_29 .workday 29, check_664afed4335e_29 .workday 30, check_664afed4335e_29 .workday 31, check_664afed4335e_29 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文
第三十条　旅游行政主管部门应当建立健全旅游投诉受理制度，公布旅游投诉电话，认真处理旅游投诉。
旅游行政主管部门接到旅游投诉后，应当在二十四小时内作出是否受理的书面答复。经审查决定受理的，应当在四十五日内作出处理决定，并书面答复投诉者;对不属于本部门管理的，应当在五个工作日内转交有关部门处理，并告知投诉者。
日数余量 · 「四十五日内」
-/
def check_664afed4335e_30 := remaining .day 45
theorem rule_664afed4335e_30 (used : Nat) :
    (∃ r : Int, check_664afed4335e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_664afed4335e_30 .day 44, check_664afed4335e_30 .day 45, check_664afed4335e_30 .day 46, check_664afed4335e_30 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文
第三十六条　违反本条例规定，有下列情形之一的，由旅游行政主管部门会同有关部门予以处罚:
(一)在旅游区(点)及其规划控制区内倾倒垃圾、污水，烧荒、捕猎、放牧、筑坟的，给予警告，责令限期恢复，可以并处300元以上5000元以下的罚款;
(二)在旅游区(点)及其规划控制区内采石、开矿、挖沙、毁林或者超标准排放污染物，造成旅游区(点)生态环境、旅游景观和旅游资源破坏的，给予警告，责令限期恢复，可以并处2000元以上2万元以下的罚款，情节严重的，处以2万元以上5万元以下的罚款;
(三)未取得《旅行社经营许可证》从事旅游经营的，有违法所得的，没收违法所得，可以并处1万元以上5万元以下的罚款;
(四)经营特种旅游项目未取得安全许可证的，责令限期改正，有违法所得的，没收违法所得，可以并处1万元以上2万元以下的罚款。
罚款区间 · 「300元以上5000元以下的罚款」
-/
def check_664afed4335e_36 := inBand 30000 500000
theorem rule_664afed4335e_36 (fen : Nat) :
    check_664afed4335e_36 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 470000 :=
  offset_iff 30000 500000 fen (by decide)
example : (check_664afed4335e_36 29999, check_664afed4335e_36 30000, check_664afed4335e_36 500000, check_664afed4335e_36 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文
第三十七条　违反本条例规定，有下列行为之一的，由旅游行政主管部门给予警告，责令限期改正;逾期不改正的，可以并处200元以上2000元以下的罚款:
(一)未依照有关法律、法规的规定向旅游行政主管部门和有关部门如实报送财务、统计报表，或者不接受、不配合监督检查的;
(二)未评定A级的旅游区(点)使用A级称谓或者标志进行宣传、经营的;
(三)非星级饭店(宾馆)使用星级称谓或者标志进行宣传、经营的。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_664afed4335e_37 := inBand 20000 200000
theorem rule_664afed4335e_37 (fen : Nat) :
    check_664afed4335e_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_664afed4335e_37 19999, check_664afed4335e_37 20000, check_664afed4335e_37 200000, check_664afed4335e_37 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文
第三十八条　旅行社有下列行为之一的，由旅游行政主管部门责令限期改正，有违法所得的，没收违法所得，可以并处1000元以上5000元以下的罚款:
(一)超出核定范围经营的;
(二)擅自改变旅游计划，增加或者减少旅游项目的;
(三)未经旅游者书面同意，擅自将已经签订合同的旅游者转给其他旅行社接待的;
(四)委派未取得导游证的人员从事导游业务的。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_664afed4335e_38 := inBand 100000 500000
theorem rule_664afed4335e_38 (fen : Nat) :
    check_664afed4335e_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_664afed4335e_38 99999, check_664afed4335e_38 100000, check_664afed4335e_38 500000, check_664afed4335e_38 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文
第十五条　建设单位或个人申请《村庄、集镇规划选址意见书》应当具备下列条件：
（一）申请用地书面报告；
（二）用地地形图（１∶５００）；
（三）新建的乡（镇）企业，投资额在５０万元以上的，必须持旗县级以上计划部门年度批准文件。
全部条件 · 「建设单位或个人申请《村庄、集镇规划选址意见书》应当具备下列条件：」
-/
def check_5da3b8f500b4_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_5da3b8f500b4_15 (x1 x2 x3 : Bool) :
    check_5da3b8f500b4_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_5da3b8f500b4_15, and_assoc]
example : (check_5da3b8f500b4_15 true true true, check_5da3b8f500b4_15 true true false, check_5da3b8f500b4_15 false true true) =
    (true, false, false) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第十八条　在城镇办理丧事活动，应当遵守城市市容、环境卫生和交通管理的有关规定，不得有下列行为：
（一）在公共场所搭设灵棚（堂）、停放遗体、摆放花圈、抛撒纸钱；
（二）在公共场所高声播放或者吹奏祭祀乐曲；
（三）在规定区域外进行明火祭奠。
禁止行为 · 「在城镇办理丧事活动，应当遵守城市市容、环境卫生和交通管理的有关规定，不得有下列行为：」
-/
def check_8804e5c6d0ff_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8804e5c6d0ff_18 (x1 x2 x3 : Bool) :
    check_8804e5c6d0ff_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8804e5c6d0ff_18, and_assoc]
example : (check_8804e5c6d0ff_18 false false false, check_8804e5c6d0ff_18 false false true, check_8804e5c6d0ff_18 true false false) =
    (false, true, true) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第三十九条　公墓经营许可事项发生变更的，公墓经营者应当在三十日内向市人民政府民政部门提出申请。
日数余量 · 「三十日内」
-/
def check_8804e5c6d0ff_39 := remaining .day 30
theorem rule_8804e5c6d0ff_39 (used : Nat) :
    (∃ r : Int, check_8804e5c6d0ff_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8804e5c6d0ff_39 .day 29, check_8804e5c6d0ff_39 .day 30, check_8804e5c6d0ff_39 .day 31, check_8804e5c6d0ff_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第四十六条　违反本条例规定，医疗卫生机构擅自将遗体交由家属处置的，由民政部门处1万元以上3万元以下罚款；死者家属偷运遗体，擅自拉运、抢运遗体离开医疗卫生机构的，由民政部门责令改正；拒不改正的，处2000元以上1万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_8804e5c6d0ff_46 := inBand 1000000 3000000
theorem rule_8804e5c6d0ff_46 (fen : Nat) :
    check_8804e5c6d0ff_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8804e5c6d0ff_46 999999, check_8804e5c6d0ff_46 1000000, check_8804e5c6d0ff_46 3000000, check_8804e5c6d0ff_46 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第四十九条　违反本条例规定，阻挠、干涉他人进行火葬的，由民政部门责令改正；拒不改正的，处1000元以上3000元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_8804e5c6d0ff_49 := inBand 100000 300000
theorem rule_8804e5c6d0ff_49 (fen : Nat) :
    check_8804e5c6d0ff_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_8804e5c6d0ff_49 99999, check_8804e5c6d0ff_49 100000, check_8804e5c6d0ff_49 300000, check_8804e5c6d0ff_49 300001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第五十五条　本条例自2025年6月20日起施行。
施行日 · 「本条例自2025年6月20日起施行。」
-/
def check_8804e5c6d0ff_55 := reached 20250620
theorem rule_8804e5c6d0ff_55 (d : Nat) (h : check_8804e5c6d0ff_55 d) (later : Nat) (le : d ≤ later) :
    check_8804e5c6d0ff_55 later := reached_later h le
example : ¬ check_8804e5c6d0ff_55 20250619 ∧ check_8804e5c6d0ff_55 20250620 := by
  unfold check_8804e5c6d0ff_55 reached
  decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文
第四十八条　违反本条例规定，矿产资源开采和地下工程建设疏干排水、建设项目施工降水未办理取水许可，或者未依照批准的取水许可规定条件疏干排水的，由市、旗县区人民政府水行政主管部门责令限期采取补救措施，处10万元以上50万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_254c8a2a0995_48 := inBand 10000000 50000000
theorem rule_254c8a2a0995_48 (fen : Nat) :
    check_254c8a2a0995_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_254c8a2a0995_48 9999999, check_254c8a2a0995_48 10000000, check_254c8a2a0995_48 50000000, check_254c8a2a0995_48 50000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文
第四十九条　违反本条例规定，矿产资源开采和地下工程建设疏干排水、建设项目施工降水未安装计量设施的，由市、旗县区人民政府水行政主管部门责令限期安装，并按照日最大取水能力计算的取水量计征相关费用，处10万元以上50万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_254c8a2a0995_49 := inBand 10000000 50000000
theorem rule_254c8a2a0995_49 (fen : Nat) :
    check_254c8a2a0995_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_254c8a2a0995_49 9999999, check_254c8a2a0995_49 10000000, check_254c8a2a0995_49 50000000, check_254c8a2a0995_49 50000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文
第五十一条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_254c8a2a0995_51 := reached 20251101
theorem rule_254c8a2a0995_51 (d : Nat) (h : check_254c8a2a0995_51 d) (later : Nat) (le : d ≤ later) :
    check_254c8a2a0995_51 later := reached_later h le
example : ¬ check_254c8a2a0995_51 20251031 ∧ check_254c8a2a0995_51 20251101 := by
  unfold check_254c8a2a0995_51 reached
  decide

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文
第三十三条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_ca3361116b48_33 := reached 20240901
theorem rule_ca3361116b48_33 (d : Nat) (h : check_ca3361116b48_33 d) (later : Nat) (le : d ≤ later) :
    check_ca3361116b48_33 later := reached_later h le
example : ¬ check_ca3361116b48_33 20240831 ∧ check_ca3361116b48_33 20240901 := by
  unfold check_ca3361116b48_33 reached
  decide

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文
第二十九条　违反本条例规定，烟花爆竹零售经营者超限量存放烟花爆竹的，由应急管理部门责令其限期改正，处1000元以上5000元以下的罚款；情节严重的，处5000元以上3万元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_f589ed6a6f43_29 := inBand 100000 500000
theorem rule_f589ed6a6f43_29 (fen : Nat) :
    check_f589ed6a6f43_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f589ed6a6f43_29 99999, check_f589ed6a6f43_29 100000, check_f589ed6a6f43_29 500000, check_f589ed6a6f43_29 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文
第三十一条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_f589ed6a6f43_31 := reached 20260901
theorem rule_f589ed6a6f43_31 (d : Nat) (h : check_f589ed6a6f43_31 d) (later : Nat) (le : d ≤ later) :
    check_f589ed6a6f43_31 later := reached_later h le
example : ¬ check_f589ed6a6f43_31 20260831 ∧ check_f589ed6a6f43_31 20260901 := by
  unfold check_f589ed6a6f43_31 reached
  decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第十四条　建设单位在燃气工程竣工时，应当依法组织验收。未经验收或者验收不合格的燃气工程不得投入使用。重大燃气工程的验收，建设单位可以邀请有关专家参加。
燃气工程验收合格后十五日内，建设单位应当将竣工验收报告和有关部门出具的验收合格文本报燃气管理部门备案。建设单位应当在燃气工程竣工验收合格后九十日内，按照国家有关规定向城建档案管理机构移交完整的工程项目档案。
日数余量 · 「十五日内」
-/
def check_88d370355f8e_14 := remaining .day 15
theorem rule_88d370355f8e_14 (used : Nat) :
    (∃ r : Int, check_88d370355f8e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_88d370355f8e_14 .day 14, check_88d370355f8e_14 .day 15, check_88d370355f8e_14 .day 16, check_88d370355f8e_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第三十五条　燃气用户以及相关单位和个人不得有下列行为：
（一）购买和使用未取得燃气经营许可的单位提供的燃气；
（二）在不具备安全条件的场所使用、储存燃气；在同一房间内混合使用管道燃气和瓶装燃气；在使用燃气的同一房间同时使用炉火等其他火源或者存放易燃易爆物品；在高层建筑和地下、半地下空间使用、储存瓶装燃气；
（三）加热、摔砸、倒卧、曝晒燃气气瓶，倾倒燃气气瓶残液，气瓶之间倒气；
（四）擅自安装、改装、拆除、损坏燃气计量装置和燃气设施；
（五）将燃气管道或者其他燃气设施作为负重支架或者接地引线；
（六）改变燃气用途或者转供燃气，擅自扩大用气范围、擅自改变民用燃气用途，将民用燃气用作工业原料、替代乙炔等作为切割用气体等；
（七）私自通气，擅自启封、动用、调整燃气经营者密闭的燃气设施；
（八）干涉、阻挠燃气管理部门或者燃气经营者开展燃气设施设备巡查、检测、维修、维护作业；
（九）自行涂改燃气气瓶检验标识、识别标识，拆修瓶阀、附件；
（十）使用超期未检验、检验不合格或者报废气瓶；
（十一）购买和使用非法充装、非法经营的瓶装燃气；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户以及相关单位和个人不得有下列行为：」
-/
def check_88d370355f8e_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_88d370355f8e_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_88d370355f8e_35 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_88d370355f8e_35, and_assoc]
example : (check_88d370355f8e_35 false false false false false false false false false false false false, check_88d370355f8e_35 false false false false false false false false false false false true, check_88d370355f8e_35 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第四十一条　在燃气设施安全保护范围内禁止下列行为：
（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
（二）倾倒、排放腐蚀性物质；
（三）放置易燃易爆危险物品或者种植树木等深根植物；
（四）进行爆破、取土等作业或者动用明火；
（五）在管道燃气设施上牵挂电线、绳索；
（六）其他损坏燃气设施或者危害燃气设施安全的行为。
禁止行为 · 「在燃气设施安全保护范围内禁止下列行为：」
-/
def check_88d370355f8e_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_88d370355f8e_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_88d370355f8e_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_88d370355f8e_41, and_assoc]
example : (check_88d370355f8e_41 false false false false false false, check_88d370355f8e_41 false false false false false true, check_88d370355f8e_41 true false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第四十二条　因工程建设需要，在燃气设施保护范围内确需从事敷设管道、打桩、顶进、挖掘、钻探等危及燃气设施安全的，建设单位或者施工单位应当与燃气经营者协商采取燃气设施安全保护措施，并在专业技术人员的监督下施工，严格落实燃气设施安全保护措施。
（一）建设单位应当在工程开工前向城乡规划主管部门、管道燃气经营者查询施工范围内地下燃气管网线位和高程等信息，城乡规划主管部门和管道燃气经营者应当在五日内提供有关地下管线信息资料；
（二）建设单位应当按照城乡规划主管部门和管道燃气经营者提供的地下管线信息资料，委托具有相应资质的机构现场探测核实燃气管网分布，与施工单位、管道燃气经营者商定燃气设施安全保护方案，签订燃气管网设施安全保护协议，报燃气管理部门备案；
（三）建设单位应当在施工前通知管道燃气经营者派专人现场指导施工，管道燃气经营者应当安排专业技术人员及时到现场进行旁站式指导，监督落实安全施工要求和燃气设施安全保护措施，确保燃气设施运行安全，施工作业应当严格执行燃气设施安全保护方案，不得擅自使用机械设备挖掘，不得压挤、碰撞燃气设施。
由于施工不当造成燃气设施损坏的，建设单位或者施工单位应当协助燃气经营者采取相应措施进行抢修，并赔偿由此造成的经济损失。
日数余量 · 「五日内」
-/
def check_88d370355f8e_42 := remaining .day 5
theorem rule_88d370355f8e_42 (used : Nat) :
    (∃ r : Int, check_88d370355f8e_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_88d370355f8e_42 .day 4, check_88d370355f8e_42 .day 5, check_88d370355f8e_42 .day 6, check_88d370355f8e_42 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第五十四条　燃气用户以及相关单位和个人违反本条例第三十五条规定，有下列行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对单位燃气用户处2000元以上1万元以下的罚款，对个人处200元以上1000元以下的罚款；造成损失的，依法承担赔偿责任：
（一）曝晒燃气气瓶的；
（二）擅自扩大用气范围、擅自改变民用燃气用途，将民用燃气用作工业原料、替代乙炔等作为切割用气体等；
（三）私自通气，擅自启封、动用、调整燃气经营者密闭的燃气设施；
（四）干涉、阻挠燃气管理部门或者燃气经营者开展燃气设施设备巡查、检测、维修、维护作业。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_88d370355f8e_54 := inBand 200000 1000000
theorem rule_88d370355f8e_54 (fen : Nat) :
    check_88d370355f8e_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_88d370355f8e_54 199999, check_88d370355f8e_54 200000, check_88d370355f8e_54 1000000, check_88d370355f8e_54 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第五十五条　单位和个人违反本条例第四十一条规定的，由燃气管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处5万元以上10万元以下罚款，对个人处5000元以上5万元以下罚款，造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_88d370355f8e_55 := inBand 5000000 10000000
theorem rule_88d370355f8e_55 (fen : Nat) :
    check_88d370355f8e_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_88d370355f8e_55 4999999, check_88d370355f8e_55 5000000, check_88d370355f8e_55 10000000, check_88d370355f8e_55 10000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第五十六条　燃气经营者违反本条例规定有下列行为的，由燃气管理部门按照下列规定予以处罚：
（一）擅自给不符合用气条件用户供气的，责令限期改正，逾期未改正的，处1万元以上10万元以下罚款；
（二）未对燃气设施定期进行巡查和检测，及时维修保养，造成安全隐患的，责令限期改正，处1万元以上10万元以下罚款；
（三）聘用未取得相应岗位证书的人员从事燃气安装、维修的，责令限期改正，对无证上岗的当事人可以处1000元以下罚款，对所属企业可以处10万元以下罚款；
（四）汽车加气经营者向汽车储气瓶以外的其他气瓶或者装置加气的，责令限期改正，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_88d370355f8e_56 := inBand 1000000 3000000
theorem rule_88d370355f8e_56 (fen : Nat) :
    check_88d370355f8e_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_88d370355f8e_56 999999, check_88d370355f8e_56 1000000, check_88d370355f8e_56 3000000, check_88d370355f8e_56 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文
第四十一条　市和旗县区爱国卫生工作机构应当设立公开投诉举报电话、电子信箱。属于爱国卫生工作职责范围内的投诉举报，应当及时办理；属于同级爱卫会成员单位工作职责范围内的，应当及时移交，并督促办理；实名投诉举报的，应当将办理结果反馈投诉举报人，并对举报人身份信息保密。
爱卫会成员单位应当及时办理同级爱国卫生工作机构移交的投诉举报，并于五日内反馈办理结果。
日数余量 · 「五日内」
-/
def check_0efe65f382f1_41 := remaining .day 5
theorem rule_0efe65f382f1_41 (used : Nat) :
    (∃ r : Int, check_0efe65f382f1_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0efe65f382f1_41 .day 4, check_0efe65f382f1_41 .day 5, check_0efe65f382f1_41 .day 6, check_0efe65f382f1_41 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文
第四十三条　  违反本条例第二十六条规定，病媒生物密度不符合国家规定标准的，由爱国卫生工作机构责令限期改正；逾期不改正的，处1000元以上3000元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_0efe65f382f1_43 := inBand 100000 300000
theorem rule_0efe65f382f1_43 (fen : Nat) :
    check_0efe65f382f1_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0efe65f382f1_43 99999, check_0efe65f382f1_43 100000, check_0efe65f382f1_43 300000, check_0efe65f382f1_43 300001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文
第四十四条　  违反本条例第二十七条第二款规定，未经培训合格从事病媒生物预防控制服务活动的，由爱国卫生工作机构予以警告，责令限期改正；逾期不改正的，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_0efe65f382f1_44 := inBand 100000 500000
theorem rule_0efe65f382f1_44 (fen : Nat) :
    check_0efe65f382f1_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0efe65f382f1_44 99999, check_0efe65f382f1_44 100000, check_0efe65f382f1_44 500000, check_0efe65f382f1_44 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文
第四十五条　  违反本条例第二十八条第二款规定，单位和个人开展病媒生物预防控制活动时使用国家禁止使用的杀虫药剂和急性剧毒灭鼠药剂的，由爱国卫生工作机构没收违法所得和药品，并处违法所得一倍以上三倍以下罚款；没有违法所得的，对单位处5000元以上3万元以下罚款，对个人处1000元以上5000元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_0efe65f382f1_45 := inBand 500000 3000000
theorem rule_0efe65f382f1_45 (fen : Nat) :
    check_0efe65f382f1_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0efe65f382f1_45 499999, check_0efe65f382f1_45 500000, check_0efe65f382f1_45 3000000, check_0efe65f382f1_45 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文
第二十三条　电动自行车所有人、使用人应当遵守消防法律、法规，规范电动自行车停放、充电、维修、保养等行为。不得有下列行为：
（一）在公共门厅、疏散走道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电；
（二）在人员密集场所内停放电动自行车或者为电动自行车充电；
（三）在居住场所内停放电动自行车或者为电动自行车充电；
（四）在未落实防火分隔、监护等防范措施的地下车库和地下室、半地下室内停放电动自行车或者为电动自行车充电；
（五）违反安全用电要求私拉乱接电线或者使用老化、破损、功率不匹配的充电器、插座为电动自行车充电；
（六）携带电动自行车或者其蓄电池进入电梯轿厢等其他违反电动自行车消防安全管理的行为。
禁止行为 · 「不得有下列行为：」
-/
def check_fd4f3347fa18_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fd4f3347fa18_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fd4f3347fa18_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fd4f3347fa18_23, and_assoc]
example : (check_fd4f3347fa18_23 false false false false false false, check_fd4f3347fa18_23 false false false false false true, check_fd4f3347fa18_23 true false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文
第二十六条　违反本条例第十二条规定，电动自行车销售者、维修者拆除或者改变电动自行车限速器，导致电动自行车最高时速超过强制性国家标准的，或者对电动自行车外设蓄电池托架、更换大功率蓄电池等改装关键性组件的，由市场监督管理部门责令改正，没收违法所得，并处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_fd4f3347fa18_26 := inBand 500000 5000000
theorem rule_fd4f3347fa18_26 (fen : Nat) :
    check_fd4f3347fa18_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fd4f3347fa18_26 499999, check_fd4f3347fa18_26 500000, check_fd4f3347fa18_26 5000000, check_fd4f3347fa18_26 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文
第二十八条　违反本条例第二十三条第二项、第三项、第四项、第五项、第六项规定的，由消防救援机构责令改正；拒不改正的，对经营性单位和个人处2000元以上1万元以下罚款，对非经营性单位和个人处500元以上1000元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_fd4f3347fa18_28 := inBand 200000 1000000
theorem rule_fd4f3347fa18_28 (fen : Nat) :
    check_fd4f3347fa18_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fd4f3347fa18_28 199999, check_fd4f3347fa18_28 200000, check_fd4f3347fa18_28 1000000, check_fd4f3347fa18_28 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文
第六十三条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_926fa9078f70_63 := reached 20221101
theorem rule_926fa9078f70_63 (d : Nat) (h : check_926fa9078f70_63 d) (later : Nat) (le : d ≤ later) :
    check_926fa9078f70_63 later := reached_later h le
example : ¬ check_926fa9078f70_63 20221031 ∧ check_926fa9078f70_63 20221101 := by
  unfold check_926fa9078f70_63 reached
  decide

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文
第二十六条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_fd355c1b82ca_26 := reached 20260901
theorem rule_fd355c1b82ca_26 (d : Nat) (h : check_fd355c1b82ca_26 d) (later : Nat) (le : d ≤ later) :
    check_fd355c1b82ca_26 later := reached_later h le
example : ¬ check_fd355c1b82ca_26 20260831 ∧ check_fd355c1b82ca_26 20260901 := by
  unfold check_fd355c1b82ca_26 reached
  decide

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文
第二十五条　违反本办法第二十条规定的，按下列规定给予处罚：
（一）向耕地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成耕地污染的清淤底泥、尾矿、矿渣等的，或者将城镇生活垃圾、污泥、工业废物直接用作肥料的，由市人民政府生态环境主管部门责令限期改正，并处10万元以上50万元以下罚款；情节严重的，处50万元以上200万元以下罚款；有违法所得的，没收违法所得。
（二）向永久基本农田施用砂砾致使耕地物理性状变差的，由市、旗县区人民政府自然资源主管部门责令改正或者治理，恢复原种植条件，处占用永久基本农田的耕地开垦费1倍以上2倍以下的罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_869544b9b7d2_25 := inBand 10000000 50000000
theorem rule_869544b9b7d2_25 (fen : Nat) :
    check_869544b9b7d2_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_869544b9b7d2_25 9999999, check_869544b9b7d2_25 10000000, check_869544b9b7d2_25 50000000, check_869544b9b7d2_25 50000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文
第三十四条　供水企业有下列行为之一的，由市、旗县区人民政府供水行政主管部门责令限期改正，可以处5万元以上10万元以下罚款：
（一）未依法执行居民生活用水阶梯水价和非居民用水超量加价制度的；
（二）将居民生活用水阶梯水价和非居民用水超量加价增加的收入，用于日常开支或者人员工资奖金等支出的。
任一情形 · 「供水企业有下列行为之一的，由市、旗县区人民政府供水行政主管部门责令限期改正，可以处5万元以上10万元以下罚款：」
-/
def check_f1a076bad943_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f1a076bad943_34 (x1 x2 : Bool) :
    check_f1a076bad943_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f1a076bad943_34]
example : (check_f1a076bad943_34 false false, check_f1a076bad943_34 false true, check_f1a076bad943_34 true false) =
    (false, true, true) := by decide

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文
第三十六条　违反本条例规定有下列行为之一的，由市、旗县区人民政府水行政主管部门责令限期改正，处1万元以上5万元以下罚款；情节严重的，可以扣减用水指标：
（一）非居民用水人未安装、使用节水设施和节水器具的；
（二）取用自来水进行水产养殖或者农业灌溉的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_f1a076bad943_36 := inBand 1000000 5000000
theorem rule_f1a076bad943_36 (fen : Nat) :
    check_f1a076bad943_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f1a076bad943_36 999999, check_f1a076bad943_36 1000000, check_f1a076bad943_36 5000000, check_f1a076bad943_36 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文
第二十八条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_81a747b44da5_28 := reached 20241201
theorem rule_81a747b44da5_28 (d : Nat) (h : check_81a747b44da5_28 d) (later : Nat) (le : d ≤ later) :
    check_81a747b44da5_28 later := reached_later h le
example : ¬ check_81a747b44da5_28 20241130 ∧ check_81a747b44da5_28 20241201 := by
  unfold check_81a747b44da5_28 reached
  decide

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文
第四十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_f0d140b1bfe4_49 := reached 20230701
theorem rule_f0d140b1bfe4_49 (d : Nat) (h : check_f0d140b1bfe4_49 d) (later : Nat) (le : d ≤ later) :
    check_f0d140b1bfe4_49 later := reached_later h le
example : ¬ check_f0d140b1bfe4_49 20230630 ∧ check_f0d140b1bfe4_49 20230701 := by
  unfold check_f0d140b1bfe4_49 reached
  decide

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文
第三十条　违反本条例第二十五条第一款规定，擅自挪动和损毁、刻划、涂污长城保护标志及其保护设施的，由公安机关或者市、长城所在地旗县区人民政府文物主管部门给予警告，可以并处200元以下的罚款。
违反本条例第二十五条第二款规定，倒卖长城砖、石碑石刻等长城文物的，尚不构成犯罪的，由市人民政府文物主管部门或者长城所在地旗县区人民政府文物主管部门责令改正，没收违法所得；违法经营额1万元以上的，并处违法经营额三倍以上五倍以下的罚款；违法经营额不足1万元的，并处5000元以上1万元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_c3a324e72b22_30 := inBand 500000 1000000
theorem rule_c3a324e72b22_30 (fen : Nat) :
    check_c3a324e72b22_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c3a324e72b22_30 499999, check_c3a324e72b22_30 500000, check_c3a324e72b22_30 1000000, check_c3a324e72b22_30 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文
第三十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_c3a324e72b22_32 := reached 20230101
theorem rule_c3a324e72b22_32 (d : Nat) (h : check_c3a324e72b22_32 d) (later : Nat) (le : d ≤ later) :
    check_c3a324e72b22_32 later := reached_later h le
example : ¬ check_c3a324e72b22_32 20221231 ∧ check_c3a324e72b22_32 20230101 := by
  unfold check_c3a324e72b22_32 reached
  decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第二十九条　禁止下列扰乱院前医疗急救秩序的行为：
（一）擅自设立急救站（点）；
（二）擅自使用“120”的名称、急救标志、标识；
（三）擅自设置其他形式的急救服务电话，从事院前医疗急救服务；
（四）假冒救护车名义从事转运活动；
（五）占用“120”呼救电话谎报、恶意呼叫等干扰正常工作秩序；
（六）恶意逃费或者拒绝支付院前急救费用；
（七）阻碍执行院前医疗急救任务救护车通行；
（八）侮辱、殴打、阻挠急救工作人员，或者以其他方式妨碍施救工作；
（九）其他扰乱院前医疗急救秩序、违反治安管理规定的行为。
禁止行为 · 「禁止下列扰乱院前医疗急救秩序的行为：」
-/
def check_46212efc5109_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_46212efc5109_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_46212efc5109_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_46212efc5109_29, and_assoc]
example : (check_46212efc5109_29 false false false false false false false false false, check_46212efc5109_29 false false false false false false false false true, check_46212efc5109_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第三十三条　违反本条例规定，院前医疗急救机构及其工作人员有下列情形之一，由卫生健康主管部门责令改正；情节严重的，处1万元以上3万元以下的罚款，并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不服从指挥调度、未按照规定出车的；
（二）擅自使用从事院前医疗急救服务的救护车开展院前医疗急救服务以外的其他活动的；
（三）未按照院前医疗急救服务规范救治患者的。
违反本条例规定，120医疗急救（指挥）中心、旗县急救分中心及其工作人员未及时受理呼救信息、发出调度指令的，由卫生健康主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_46212efc5109_33 := inBand 1000000 3000000
theorem rule_46212efc5109_33 (fen : Nat) :
    check_46212efc5109_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_46212efc5109_33 999999, check_46212efc5109_33 1000000, check_46212efc5109_33 3000000, check_46212efc5109_33 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第三十四条　违反本条例规定，120医疗急救（指挥）中心、旗县急救分中心、急救站（点）停业、中断服务前未按照规定报告的，由卫生健康主管部门处1万元以上5万元以下的罚款；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_46212efc5109_34 := inBand 1000000 5000000
theorem rule_46212efc5109_34 (fen : Nat) :
    check_46212efc5109_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_46212efc5109_34 999999, check_46212efc5109_34 1000000, check_46212efc5109_34 5000000, check_46212efc5109_34 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第三十六条　违反本条例规定，医疗机构拒绝、拖延、推诿患者交接，或者占用车载急救设施、设备的，由卫生健康主管部门予以警告，并处1万元以上3万元以下的罚款；造成严重后果的，处3万元以上5万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_46212efc5109_36 := inBand 1000000 3000000
theorem rule_46212efc5109_36 (fen : Nat) :
    check_46212efc5109_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_46212efc5109_36 999999, check_46212efc5109_36 1000000, check_46212efc5109_36 3000000, check_46212efc5109_36 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第三十七条　违反本条例规定，单位和个人有下列情形之一，由卫生健康主管部门予以没收违法所得，并处1万元以上5万元以下的罚款；情节严重的，处5万元以上10万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）擅自使用“120”的名称、急救标志、标识的；
（二）擅自设置其他形式的急救服务电话，从事院前医疗急救服务的；
（三）假冒救护车名义从事转运活动的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_46212efc5109_37 := inBand 1000000 5000000
theorem rule_46212efc5109_37 (fen : Nat) :
    check_46212efc5109_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_46212efc5109_37 999999, check_46212efc5109_37 1000000, check_46212efc5109_37 5000000, check_46212efc5109_37 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第四十条　本条例自2025年12月30日起施行。
施行日 · 「本条例自2025年12月30日起施行。」
-/
def check_46212efc5109_40 := reached 20251230
theorem rule_46212efc5109_40 (d : Nat) (h : check_46212efc5109_40 d) (later : Nat) (le : d ≤ later) :
    check_46212efc5109_40 later := reached_later h le
example : ¬ check_46212efc5109_40 20251229 ∧ check_46212efc5109_40 20251230 := by
  unfold check_46212efc5109_40 reached
  decide

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文
第四十九条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_0cf026b22bab_49 := reached 20250701
theorem rule_0cf026b22bab_49 (d : Nat) (h : check_0cf026b22bab_49 d) (later : Nat) (le : d ≤ later) :
    check_0cf026b22bab_49 later := reached_later h le
example : ¬ check_0cf026b22bab_49 20250630 ∧ check_0cf026b22bab_49 20250701 := by
  unfold check_0cf026b22bab_49 reached
  decide

end LocalLaw.Supplement
