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

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第四十四条　违反本条例第三十二条第一款规定的，由市白蚁防治机构、县级市房屋行政主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_967f3f687f43_44 := inBand 1000000 5000000
theorem rule_967f3f687f43_44 (fen : Nat) :
    check_967f3f687f43_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_967f3f687f43_44 999999, check_967f3f687f43_44 1000000, check_967f3f687f43_44 5000000, check_967f3f687f43_44 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文
第十条　督学应当具备下列条件：
（一）坚持党的基本路线，热爱社会主义教育事业；
（二）熟悉教育法律、法规、规章和国家教育方针政策，具有相应的专业知识和业务能力；
（三）坚持原则，办事公道，品行端正，廉洁自律；
（四）具有大学本科以上学历或者高级以上的专业技术职称，有较高的教育理论水平；
（五）从事教育、教学或者教育管理工作十年以上，具有较强的组织协调和沟通表达能力，工作实绩突出；
（六）身心健康，能胜任督学工作；
（七）法律、法规规定的其他条件。
全部条件 · 「督学应当具备下列条件：」
-/
def check_b1ab4f580d0f_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_b1ab4f580d0f_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b1ab4f580d0f_10 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_b1ab4f580d0f_10, and_assoc]
example : (check_b1ab4f580d0f_10 true true true true true true true, check_b1ab4f580d0f_10 true true true true true true false, check_b1ab4f580d0f_10 false true true true true true true) =
    (true, false, false) := by decide

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文
第四十一条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_b1ab4f580d0f_41 := reached 20230701
theorem rule_b1ab4f580d0f_41 (d : Nat) (h : check_b1ab4f580d0f_41 d) (later : Nat) (le : d ≤ later) :
    check_b1ab4f580d0f_41 later := reached_later h le
example : ¬ check_b1ab4f580d0f_41 20230630 ∧ check_b1ab4f580d0f_41 20230701 := by
  unfold check_b1ab4f580d0f_41 reached
  decide

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文
第六十九条　违反本条例第三十九条第二款规定，在景区内从事经营活动的单位和个人，围追兜售或者拦截、围堵车辆强行揽客的，由景区主管部门责令改正，没收违法所得，可以并处二百元以上一千元以下罚款；情节严重的，并处一千元以上五千元以下罚款。构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
违反本条例第三十九条第三款规定，出租汽车驾驶员、导游与餐饮、购物场所经营者串通，欺骗、胁迫旅游者到指定场所消费的，对出租汽车驾驶员，由交通运输主管部门责令改正，没收违法所得，并处五百元以上五千元以下罚款；对导游，由文化和旅游主管部门依照有关法律法规处理；对餐饮、购物场所经营者，由市场监管部门责令改正，没收违法所得，并处五千元以上五万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_bf7935d78eee_69 := inBand 20000 100000
theorem rule_bf7935d78eee_69 (fen : Nat) :
    check_bf7935d78eee_69 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_bf7935d78eee_69 19999, check_bf7935d78eee_69 20000, check_bf7935d78eee_69 100000, check_bf7935d78eee_69 100001) =
    (false, true, true, false) := by decide

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文
第七十条　违反本条例第五十二条规定，海上旅游运动船艇的经营者未在规定的旅游码头、停靠站点、浮动设施或者下水点停靠和上下客的，由体育行政部门责令改正，逾期不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_bf7935d78eee_70 := inBand 300000 3000000
theorem rule_bf7935d78eee_70 (fen : Nat) :
    check_bf7935d78eee_70 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_bf7935d78eee_70 299999, check_bf7935d78eee_70 300000, check_bf7935d78eee_70 3000000, check_bf7935d78eee_70 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文
第二十六条　未办理无居民海岛开发利用审查批准手续，在无居民海岛擅自进行开发利用活动的，由海洋主管部门责令停止违法行为，没收违法所得，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_73d64131dfb5_26 := inBand 2000000 20000000
theorem rule_73d64131dfb5_26 (fen : Nat) :
    check_73d64131dfb5_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_73d64131dfb5_26 1999999, check_73d64131dfb5_26 2000000, check_73d64131dfb5_26 20000000, check_73d64131dfb5_26 20000001) =
    (false, true, true, false) := by decide

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文
第二十七条　改变许可用途、范围利用无居民海岛的，或者未按照规定保护海岛自然资源与生态环境的，由海洋主管部门责令改正，没收违法所得，并处五千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_73d64131dfb5_27 := inBand 500000 2000000
theorem rule_73d64131dfb5_27 (fen : Nat) :
    check_73d64131dfb5_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_73d64131dfb5_27 499999, check_73d64131dfb5_27 500000, check_73d64131dfb5_27 2000000, check_73d64131dfb5_27 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文
第二十八条　违反本条例规定，进行严重改变无居民海岛自然地形、地貌的活动的，由海洋主管部门责令停止违法行为，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_73d64131dfb5_28 := inBand 5000000 50000000
theorem rule_73d64131dfb5_28 (fen : Nat) :
    check_73d64131dfb5_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_73d64131dfb5_28 4999999, check_73d64131dfb5_28 5000000, check_73d64131dfb5_28 50000000, check_73d64131dfb5_28 50000001) =
    (false, true, true, false) := by decide

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文
第二十九条　违反本条例规定，在领海基点保护范围内进行工程建设或者其他可能改变该区域地形、地貌活动，在临时性利用的无居民海岛建造永久性建筑物或者设施，或者在依法确定为开展旅游活动的可利用无居民海岛建造居民定居场所的，由海洋主管部门责令停止违法行为，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_73d64131dfb5_29 := inBand 2000000 20000000
theorem rule_73d64131dfb5_29 (fen : Nat) :
    check_73d64131dfb5_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_73d64131dfb5_29 1999999, check_73d64131dfb5_29 2000000, check_73d64131dfb5_29 20000000, check_73d64131dfb5_29 20000001) =
    (false, true, true, false) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第三十四条　违反本条例规定，有下列行为之一的，由动物卫生监督机构责令改正，给予警告；拒不改正的，由动物卫生监督机构代作处理，所需处理费用由违法行为人承担，处五百元以上一千元以下罚款：
（一）对饲养的动物不按照动物疫病强制免疫计划进行免疫接种的；
（二）种用、乳用动物未经检测或者经检测不合格而不按照规定处理的。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_628777519e11_34 := inBand 50000 100000
theorem rule_628777519e11_34 (fen : Nat) :
    check_628777519e11_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_628777519e11_34 49999, check_628777519e11_34 50000, check_628777519e11_34 100000, check_628777519e11_34 100001) =
    (false, true, true, false) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第三十五条　违反本条例规定，有下列行为之一的，由动物卫生监督机构责令改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款：
（一）收购、加工未取得动物疫病检测健康证明的乳用动物生产的鲜奶的；
（二）使用宾馆、饭店和集体食堂的泔水、餐厨垃圾或者过期变质的食品、不符合国家规定的饲料喂养动物的；
（三）从无疫区外调入动物排泄物和以动物排泄物为主要原料的混合肥料的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_628777519e11_35 := inBand 100000 500000
theorem rule_628777519e11_35 (fen : Nat) :
    check_628777519e11_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_628777519e11_35 99999, check_628777519e11_35 100000, check_628777519e11_35 500000, check_628777519e11_35 500001) =
    (false, true, true, false) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第三十六条　违反本条例规定，有下列情形之一的，由动物卫生监督机构给予警告，处二千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款：
（一）动物饲养场（养殖小区）和隔离场所，动物屠宰加工场所，以及动物和动物产品无害化处理场所，未按照规定取得动物防疫条件合格证的；
（二）从无疫区外调入动物以及动物产品未经申报，或者未经指定通道进入检疫隔离场所重新检疫的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_628777519e11_36 := inBand 200000 1000000
theorem rule_628777519e11_36 (fen : Nat) :
    check_628777519e11_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_628777519e11_36 199999, check_628777519e11_36 200000, check_628777519e11_36 1000000, check_628777519e11_36 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第三十八条　违反本条例第二十九条规定，不按照规定对动物、动物产品以及相关物品进行无害化处理的，由动物卫生监督机构责令处理，所需处理费用由违法行为人承担，可以处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_628777519e11_38 := inBand 100000 300000
theorem rule_628777519e11_38 (fen : Nat) :
    check_628777519e11_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_628777519e11_38 99999, check_628777519e11_38 100000, check_628777519e11_38 300000, check_628777519e11_38 300001) =
    (false, true, true, false) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第三十九条　违反本条例规定，出场、屠宰、运输、销售的动物未附有检疫证明，生产、经营、加工、运输、贮藏的动物产品未附有检疫证明、检疫标志的，由动物卫生监督机构责令改正，处同类检疫合格动物、动物产品货值金额百分之十以上百分之五十以下罚款；对货主以外的承运人处运输费用一倍以上三倍以下罚款。
违反本条例规定，参加展览、演出和比赛的动物未附有检疫证明的，由动物卫生监督机构责令改正，处一千元以上三千元以下罚款。
违反本条例规定，销售、收购国家规定应当加施畜禽标识而没有标识的动物的，由兽医主管部门或者工商行政管理部门责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_628777519e11_39 := inBand 100000 300000
theorem rule_628777519e11_39 (fen : Nat) :
    check_628777519e11_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_628777519e11_39 99999, check_628777519e11_39 100000, check_628777519e11_39 300000, check_628777519e11_39 300001) =
    (false, true, true, false) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第四十二条　兽医主管部门、动物卫生监督机构、动物疫病预防控制机构及其工作人员有下列行为之一的，由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分，构成犯罪的，依法追究刑事责任：
（一）不按照规定实施检疫、检测造成严重后果的；
（二）出具虚假检疫证明或者动物疫病检测健康证明的；
（三）不履行动物防疫、检疫、防疫监督、动物疫病监测、检测职责的；
（四）擅自处理没收的物品的；
（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「兽医主管部门、动物卫生监督机构、动物疫病预防控制机构及其工作人员有下列行为之一的，由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_628777519e11_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_628777519e11_42 (x1 x2 x3 x4 x5 : Bool) :
    check_628777519e11_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_628777519e11_42, and_assoc]
example : (check_628777519e11_42 false false false false false, check_628777519e11_42 false false false false true, check_628777519e11_42 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第四十三条　本条例自2008年1月1日起施行。
施行日 · 「本条例自2008年1月1日起施行。」
-/
def check_628777519e11_43 := reached 20080101
theorem rule_628777519e11_43 (d : Nat) (h : check_628777519e11_43 d) (later : Nat) (le : d ≤ later) :
    check_628777519e11_43 later := reached_later h le
example : ¬ check_628777519e11_43 20071231 ∧ check_628777519e11_43 20080101 := by
  unfold check_628777519e11_43 reached
  decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第八条　从事机动车驾驶员培训业务，应当具备下列条件：
（一）取得企业法人资格；
（二）有健全的培训机构和管理制度；
（三）有与培训业务相适应的教学人员、管理人员；
（四）有必要的教学车辆和其他教学设施、设备、场地。
全部条件 · 「从事机动车驾驶员培训业务，应当具备下列条件：」
-/
def check_9b9ed1827e16_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9b9ed1827e16_8 (x1 x2 x3 x4 : Bool) :
    check_9b9ed1827e16_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9b9ed1827e16_8, and_assoc]
example : (check_9b9ed1827e16_8 true true true true, check_9b9ed1827e16_8 true true true false, check_9b9ed1827e16_8 false true true true) =
    (true, false, false) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第十二条　机动车驾驶员培训经营者（以下简称培训经营者）的教学车辆应当与自身培训能力、教学场地条件相适应。
教学车辆应当取得公安机关交通管理部门核发的教练车牌证和道路运输管理机构核发的车辆营运证，并按照规定统一车身颜色、喷涂单位名称和监督电话。
教学车辆增加、报废、更新或者变更使用性质的，应当在十五日内到道路运输管理机构办理相关手续。
日数余量 · 「十五日内」
-/
def check_9b9ed1827e16_12 := remaining .day 15
theorem rule_9b9ed1827e16_12 (used : Nat) :
    (∃ r : Int, check_9b9ed1827e16_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9b9ed1827e16_12 .day 14, check_9b9ed1827e16_12 .day 15, check_9b9ed1827e16_12 .day 16, check_9b9ed1827e16_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第三十九条　道路运输管理机构应当建立投诉举报制度。对受理的投诉举报，应当在七个工作日内核查处理并反馈投诉举报人。
工作日数余量 · 「七个工作日内」
-/
def check_9b9ed1827e16_39 := remaining .workday 7
theorem rule_9b9ed1827e16_39 (used : Nat) :
    (∃ r : Int, check_9b9ed1827e16_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9b9ed1827e16_39 .workday 6, check_9b9ed1827e16_39 .workday 7, check_9b9ed1827e16_39 .workday 8, check_9b9ed1827e16_39 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第四十一条　经营者未经批准变更许可事项的，由道路运输管理机构或者交通稽查机构责令改正，处三千元以上一万元以下罚款；逾期未改正的，吊销其许可证。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9b9ed1827e16_41 := inBand 300000 1000000
theorem rule_9b9ed1827e16_41 (fen : Nat) :
    check_9b9ed1827e16_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9b9ed1827e16_41 299999, check_9b9ed1827e16_41 300000, check_9b9ed1827e16_41 1000000, check_9b9ed1827e16_41 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第四十二条　教学车辆增加、报废、更新或者变更使用性质未按照规定办理手续的，由道路运输管理机构或者交通稽查机构责令改正，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_9b9ed1827e16_42 := inBand 200000 500000
theorem rule_9b9ed1827e16_42 (fen : Nat) :
    check_9b9ed1827e16_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_9b9ed1827e16_42 199999, check_9b9ed1827e16_42 200000, check_9b9ed1827e16_42 500000, check_9b9ed1827e16_42 500001) =
    (false, true, true, false) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第四十三条　经营者违反本条例规定有下列行为之一的，由道路运输管理机构或者交通稽查机构责令改正，处三千元以上一万元以下罚款；逾期未改正的，吊销其许可证：
（一）未按照国家教学大纲进行培训的；
（二）使用未经检验、检测或者检验、检测不合格的教学车辆从事培训活动的；
（三）使用非教学车辆从事培训活动的；
（四）为未经其培训的人员提供机动车驾驶证考试报名的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9b9ed1827e16_43 := inBand 300000 1000000
theorem rule_9b9ed1827e16_43 (fen : Nat) :
    check_9b9ed1827e16_43 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9b9ed1827e16_43 299999, check_9b9ed1827e16_43 300000, check_9b9ed1827e16_43 1000000, check_9b9ed1827e16_43 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第四十四条　经营者违反本条例规定有下列行为之一的，由道路运输管理机构或者交通稽查机构责令改正；逾期未改正的，处二千元以上五千元以下罚款：
（一）未按照规定悬挂许可证件的；
（二）未按照规定公示经营项目、范围以及教练员、教学场地、监督电话等信息的；
（三）未与学员签订书面培训协议的；
（四）未按照规定建立、使用培训计时管理系统的；
（五）未实行学时预约制度的；
（六）未按照规定的人数安排学员培训的；
（七）未按照规定报送培训记录的；
（八）未按照规定颁发结业证书的；
（九）未按照规定报送统计资料的。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_9b9ed1827e16_44 := inBand 200000 500000
theorem rule_9b9ed1827e16_44 (fen : Nat) :
    check_9b9ed1827e16_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_9b9ed1827e16_44 199999, check_9b9ed1827e16_44 200000, check_9b9ed1827e16_44 500000, check_9b9ed1827e16_44 500001) =
    (false, true, true, false) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第四十五条　经营者违反本条例规定有下列行为之一的，由道路运输管理机构或者交通稽查机构责令改正；逾期未改正的，处一千元以上三千元以下罚款：
（一）未按照规定建立、保存学员或者教学车辆档案的；
（二）教学车辆未按照规定统一车身颜色、喷涂单位名称或者监督电话的；
（三）未按照规定将聘用或者解聘教练员的名单报送备案的；
（四）未按照规定对教练员进行教育活动的。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_9b9ed1827e16_45 := inBand 100000 300000
theorem rule_9b9ed1827e16_45 (fen : Nat) :
    check_9b9ed1827e16_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9b9ed1827e16_45 99999, check_9b9ed1827e16_45 100000, check_9b9ed1827e16_45 300000, check_9b9ed1827e16_45 300001) =
    (false, true, true, false) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第四十六条　教练员违反本条例规定的，由道路运输管理机构或者交通稽查机构责令改正；情节严重的，按照以下规定处理：
（一）违反本条例第二十八条第一项至第四项规定行为之一的，对经营者处一千元以上三千元以下罚款；
（二）违反本条例第二十八条第五项至第七项规定行为之一的，对教练员处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_9b9ed1827e16_46 := inBand 100000 300000
theorem rule_9b9ed1827e16_46 (fen : Nat) :
    check_9b9ed1827e16_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9b9ed1827e16_46 99999, check_9b9ed1827e16_46 100000, check_9b9ed1827e16_46 300000, check_9b9ed1827e16_46 300001) =
    (false, true, true, false) := by decide

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文
第四十一条　有下列情形之一的,由档案行政管理部门给予警告,对单位可以并处二千元以上二万元以下罚款,对个人可以并处二百元以上五百元以下罚款:
(一)擅自公布属于国家所有的档案的;
(二)擅自销毁属于国家所有的档案的;
(三)涂改、伪造档案的;
(四)擅自提供、抄录、复制属于国家所有的档案的;
(五)损毁、分散、丢失属于国家所有的档案的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_51c366a4ef51_41 := inBand 200000 2000000
theorem rule_51c366a4ef51_41 (fen : Nat) :
    check_51c366a4ef51_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_51c366a4ef51_41 199999, check_51c366a4ef51_41 200000, check_51c366a4ef51_41 2000000, check_51c366a4ef51_41 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文
第四十二条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_b8060134f688_42 := reached 20250901
theorem rule_b8060134f688_42 (d : Nat) (h : check_b8060134f688_42 d) (later : Nat) (le : d ≤ later) :
    check_b8060134f688_42 later := reached_later h le
example : ¬ check_b8060134f688_42 20250831 ∧ check_b8060134f688_42 20250901 := by
  unfold check_b8060134f688_42 reached
  decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文
第四十一条　河道采砂申请人应当具备下列条件：
（一）有完全民事行为能力或者法人资格；
（二）有符合规定的采砂作业工具；
（三）没有违法采砂记录。
全部条件 · 「河道采砂申请人应当具备下列条件：」
-/
def check_a4849ce809c9_41 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_a4849ce809c9_41 (x1 x2 x3 : Bool) :
    check_a4849ce809c9_41 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_a4849ce809c9_41, and_assoc]
example : (check_a4849ce809c9_41 true true true, check_a4849ce809c9_41 true true false, check_a4849ce809c9_41 false true true) =
    (true, false, false) := by decide

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文
第二十七条　禁止下列破坏浮山和太平山公园生态环境的行为：
（一）填埋、占用湖、池、溪等水域；
（二）毁绿开垦、采石、采砂、取土或者其他破坏山体的行为；
（三）倾倒、堆放、排放污染物；
（四）擅自栽种、放生、丢弃外来物种；
（五）丢弃、掩埋动物尸体以及染疫污染物；
（六）猎捕、伤害野生动物或者破坏野生动物的窝、巢及其他生息繁衍场所；
（七）损坏花草树木，擅自砍伐树木、采挖花草、采摘果实；
（八）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列破坏浮山和太平山公园生态环境的行为：」
-/
def check_a10912f5ae98_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a10912f5ae98_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a10912f5ae98_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a10912f5ae98_27, and_assoc]
example : (check_a10912f5ae98_27 false false false false false false false false, check_a10912f5ae98_27 false false false false false false false true, check_a10912f5ae98_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文
第三十九条　禁止下列妨害浮山和太平山公园管理秩序的行为：
（一）毁损或者擅自移动围栏、视频监控以及其他设施设备、标志标识；
（二）非法携带易燃易爆物品和管制器具等危险品入园；
（三）吸烟、野炊、升放孔明灯、燃放烟花爆竹以及其他违规用火行为；
（四）焚烧、抛撒丧葬祭奠物品；
（五）擅自摆摊设点、兜售物品、散发广告传单等；
（六）在建（构）筑物、设施、树木、岩石上刻画、涂写或者擅自张挂、张贴宣传品等；
（七）垂钓、游泳、滑冰、攀岩；
（八）破坏文物、遗址、遗迹、纪念地；
（九）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列妨害浮山和太平山公园管理秩序的行为：」
-/
def check_a10912f5ae98_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a10912f5ae98_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a10912f5ae98_39 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a10912f5ae98_39, and_assoc]
example : (check_a10912f5ae98_39 false false false false false false false false false, check_a10912f5ae98_39 false false false false false false false false true, check_a10912f5ae98_39 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文
第四十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_a10912f5ae98_48 := reached 20260101
theorem rule_a10912f5ae98_48 (d : Nat) (h : check_a10912f5ae98_48 d) (later : Nat) (le : d ≤ later) :
    check_a10912f5ae98_48 later := reached_later h le
example : ¬ check_a10912f5ae98_48 20251231 ∧ check_a10912f5ae98_48 20260101 := by
  unfold check_a10912f5ae98_48 reached
  decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文
第四十二条　在海岸带范围内进行建设活动，应当符合相关规划要求。建设单位应当向自然资源和规划主管部门申请海岸带规划条件后，按照程序申请办理海域、土地等相关手续。
海岸带范围内的重大建设利用项目，应当在规划许可前提交市城乡规划委员会审议；其他建设利用项目，应当在许可后三十日内报市自然资源和规划主管部门备案。
前款所称重大建设利用项目，包括：
（一）使用岸线一百米以上的建设利用项目；
（二）本条例第二十六条规定的赖水项目；
（三）各种规模的港口、码头、船厂、岸边油库,滨海电厂、钢铁企业,跨海桥梁和隧道工程、海底电缆管道铺设、海堤工程以及其他改变海岸、滩涂自然属性的建设利用项目；
（四）国家、省、市确定的重大项目。
日数余量 · 「三十日内」
-/
def check_c4af96de9cfd_42 := remaining .day 30
theorem rule_c4af96de9cfd_42 (used : Nat) :
    (∃ r : Int, check_c4af96de9cfd_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c4af96de9cfd_42 .day 29, check_c4af96de9cfd_42 .day 30, check_c4af96de9cfd_42 .day 31, check_c4af96de9cfd_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文
第五十五条　违反本条例第二十四条第二款规定，改变沙滩自然属性的，由自然资源和规划主管部门、海洋行政主管部门按照各自职责，责令限期恢复原状或者采取补救措施，处每平方米五千元罚款。
违反本条例第二十四条第二款规定，擅自占用沙滩的，由自然资源和规划主管部门、海洋行政主管部门按照各自职责责令改正、限期拆除，处每平方米五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_c4af96de9cfd_55 := inBand 50000 200000
theorem rule_c4af96de9cfd_55 (fen : Nat) :
    check_c4af96de9cfd_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c4af96de9cfd_55 49999, check_c4af96de9cfd_55 50000, check_c4af96de9cfd_55 200000, check_c4af96de9cfd_55 200001) =
    (false, true, true, false) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文
第五十六条　违反本条例第二十八条规定，非法设置户外广告设施的，由城管执法（综合执法）部门责令限期改正，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c4af96de9cfd_56 := inBand 500000 2000000
theorem rule_c4af96de9cfd_56 (fen : Nat) :
    check_c4af96de9cfd_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c4af96de9cfd_56 499999, check_c4af96de9cfd_56 500000, check_c4af96de9cfd_56 2000000, check_c4af96de9cfd_56 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文
第五十七条　违反本条例第二十九条第一款、第二款规定的，对新建项目，由生态环境主管部门报经有批准权的人民政府批准，责令关闭，处十万元以上二十万元以下罚款；对扩建项目，由生态环境主管部门报经有批准权的人民政府批准，责令限期拆除扩建部分，处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_c4af96de9cfd_57 := inBand 10000000 20000000
theorem rule_c4af96de9cfd_57 (fen : Nat) :
    check_c4af96de9cfd_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_c4af96de9cfd_57 9999999, check_c4af96de9cfd_57 10000000, check_c4af96de9cfd_57 20000000, check_c4af96de9cfd_57 20000001) =
    (false, true, true, false) := by decide

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文
第九条　渔业行政主管部门应当自收到养殖申请之日起二十日内进行审查,提出意见,报本级人民政府。本级人民政府应当在十日内作出是否批准的决定。对作出不予批准决定的,应当书面向申请人说明理由。
日数余量 · 「自收到养殖申请之日起二十日内」
-/
def check_0072a0012f50_9 := remaining .day 20
theorem rule_0072a0012f50_9 (used : Nat) :
    (∃ r : Int, check_0072a0012f50_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_0072a0012f50_9 .day 19, check_0072a0012f50_9 .day 20, check_0072a0012f50_9 .day 21, check_0072a0012f50_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文
第三十九条　违反本条例第六条规定,在禁止养殖区域从事养殖生产的,由渔业行政主管部门责令改正,没收违法所得,并处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_0072a0012f50_39 := inBand 500000 1000000
theorem rule_0072a0012f50_39 (fen : Nat) :
    check_0072a0012f50_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0072a0012f50_39 499999, check_0072a0012f50_39 500000, check_0072a0012f50_39 1000000, check_0072a0012f50_39 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文
第四十条　有下列行为之一的,由渔业行政主管部门责令改正,并处以一千元以上三千元以下的罚款:
（一）不按照养殖证规定的养殖品种、方式、范围、期限等从事养殖生产的;
（二）未按照规定配备通信导航设备或者通信导航设备不符合规定擅自出海作业的。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_0072a0012f50_40 := inBand 100000 300000
theorem rule_0072a0012f50_40 (fen : Nat) :
    check_0072a0012f50_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0072a0012f50_40 99999, check_0072a0012f50_40 100000, check_0072a0012f50_40 300000, check_0072a0012f50_40 300001) =
    (false, true, true, false) := by decide

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文
第四十一条　有下列行为之一的,由渔业行政主管部门责令改正,并处以三百元以上一千元以下的罚款:
（一）在其使用的养殖海区未设置明显位置标志或牌告的;
（二）从事底播养殖,妨碍其他船舶在其养殖海域内无害通过或者在回捕增殖资源品种期间,不允许他人合法进入该养殖海域内捕捞增殖资源品种的;
（三）不在渔港、渔业码头卸售渔获物的。
罚款区间 · 「三百元以上一千元以下的罚款」
-/
def check_0072a0012f50_41 := inBand 30000 100000
theorem rule_0072a0012f50_41 (fen : Nat) :
    check_0072a0012f50_41 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_0072a0012f50_41 29999, check_0072a0012f50_41 30000, check_0072a0012f50_41 100000, check_0072a0012f50_41 100001) =
    (false, true, true, false) := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文
第三十六条　违反本条例第二十一条第二项、第三项规定的，由渔业行政主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
违反本条例第二十一条第四项规定的，由渔业行政主管部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_639bd327ba7c_36 := inBand 500000 1000000
theorem rule_639bd327ba7c_36 (fen : Nat) :
    check_639bd327ba7c_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_639bd327ba7c_36 499999, check_639bd327ba7c_36 500000, check_639bd327ba7c_36 1000000, check_639bd327ba7c_36 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文
第三十九条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_639bd327ba7c_39 := reached 20220501
theorem rule_639bd327ba7c_39 (d : Nat) (h : check_639bd327ba7c_39 d) (later : Nat) (le : d ≤ later) :
    check_639bd327ba7c_39 later := reached_later h le
example : ¬ check_639bd327ba7c_39 20220430 ∧ check_639bd327ba7c_39 20220501 := by
  unfold check_639bd327ba7c_39 reached
  decide

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文
第二十二条　入海排污口位置的选择，应当根据国土空间规划、海水动力条件和有关规定，经科学论证后，报市生态环境主管部门备案。
市生态环境主管部门应当在完成备案后十五个工作日内将入海排污口设置情况通报自然资源和规划、海洋与渔业、海事部门和海警机构、军队生态环境保护部门。
在本规定第二十一条第一款规定区域以外新建工业排污口和城镇污水集中处理设施排污口的，应当将排污口深海设置，实行离岸排放。设置陆源污染物深海离岸排放排污口，应当根据国土空间规划、海水动力条件和海底工程设施的有关情况确定。
工作日数余量 · 「十五个工作日内」
-/
def check_aaa49c3aa5b6_22 := remaining .workday 15
theorem rule_aaa49c3aa5b6_22 (used : Nat) :
    (∃ r : Int, check_aaa49c3aa5b6_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_aaa49c3aa5b6_22 .workday 14, check_aaa49c3aa5b6_22 .workday 15, check_aaa49c3aa5b6_22 .workday 16, check_aaa49c3aa5b6_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文
第三十八条　违反本规定，在海上从事旅游、垂钓等活动的单位和个人，将产生的废弃物弃置海域的，由海洋与渔业主管部门责令改正，处二百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_aaa49c3aa5b6_38 := inBand 20000 200000
theorem rule_aaa49c3aa5b6_38 (fen : Nat) :
    check_aaa49c3aa5b6_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_aaa49c3aa5b6_38 19999, check_aaa49c3aa5b6_38 20000, check_aaa49c3aa5b6_38 200000, check_aaa49c3aa5b6_38 200001) =
    (false, true, true, false) := by decide

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文
第五十五条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_911482436ee2_55 := reached 20251101
theorem rule_911482436ee2_55 (d : Nat) (h : check_911482436ee2_55 d) (later : Nat) (le : d ≤ later) :
    check_911482436ee2_55 later := reached_later h le
example : ¬ check_911482436ee2_55 20251031 ∧ check_911482436ee2_55 20251101 := by
  unfold check_911482436ee2_55 reached
  decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文
第四十九条　违反第十五条第三款规定，燃气经营者未按照规定变更燃气经营许可的，由城市管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_802428894222_49 := inBand 1000000 5000000
theorem rule_802428894222_49 (fen : Nat) :
    check_802428894222_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_802428894222_49 999999, check_802428894222_49 1000000, check_802428894222_49 5000000, check_802428894222_49 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文
第五十条　燃气经营者违反第十九条第十项、第十一项规定的，由城市管理部门责令限期改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_802428894222_50 := inBand 2000000 10000000
theorem rule_802428894222_50 (fen : Nat) :
    check_802428894222_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_802428894222_50 1999999, check_802428894222_50 2000000, check_802428894222_50 10000000, check_802428894222_50 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文
第五十一条　违反第二十一条规定，机动车加气经营者未在规定场地内对车用气瓶加气的，由城市管理部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_802428894222_51 := inBand 1000000 10000000
theorem rule_802428894222_51 (fen : Nat) :
    check_802428894222_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_802428894222_51 999999, check_802428894222_51 1000000, check_802428894222_51 10000000, check_802428894222_51 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文
第五十二条　违反第三十七条规定，在燃气设施安全控制范围内从事爆破、动用明火、开挖深基坑作业以及其他影响燃气设施安全活动，未与燃气经营者共同制定燃气设施保护方案、采取相应的安全保护措施的，由城市管理部门责令改正，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_802428894222_52 := inBand 5000000 10000000
theorem rule_802428894222_52 (fen : Nat) :
    check_802428894222_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_802428894222_52 4999999, check_802428894222_52 5000000, check_802428894222_52 10000000, check_802428894222_52 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文
第五十三条　违反第四十二条规定，燃气经营者未实行二十四小时值班制度的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_802428894222_53 := inBand 100000 1000000
theorem rule_802428894222_53 (fen : Nat) :
    check_802428894222_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_802428894222_53 99999, check_802428894222_53 100000, check_802428894222_53 1000000, check_802428894222_53 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第十一条　建设单位办理商品房预售许可或者商品房现售备案前，应当向区（市）物业主管部门申请划分物业管理区域。
物业主管部门应当自受理申请之日起二十日内，在征求街道办事处（镇人民政府）、房地产开发主管部门等单位的意见后进行划分登记，并告知建设单位。建设单位应当将划定的物业管理区域向物业买受人明示。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_8eaa158c8689_11 := remaining .day 20
theorem rule_8eaa158c8689_11 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8eaa158c8689_11 .day 19, check_8eaa158c8689_11 .day 20, check_8eaa158c8689_11 .day 21, check_8eaa158c8689_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第二十一条　达到召开首次业主大会会议条件的，建设单位或者前期物业服务企业应当在物业管理区域内公示，并向物业所在地街道办事处（镇人民政府）书面报告。书面报告应当包含物业建筑面积、物业出售并交付时间、业主名册等内容。
达到召开首次业主大会会议条件的，专有部分面积占比百分之五以上或者人数占比百分之五以上的业主，可以向街道办事处（镇人民政府）提出成立业主大会筹备组的申请。
街道办事处（镇人民政府）应当自收到前两款规定的报告或者申请之日起三十日内组建业主大会筹备组，也可以根据物业管理区域实际情况主动组织成立筹备组。
日数余量 · 「自收到前两款规定的报告或者申请之日起三十日内」
-/
def check_8eaa158c8689_21 := remaining .day 30
theorem rule_8eaa158c8689_21 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8eaa158c8689_21 .day 29, check_8eaa158c8689_21 .day 30, check_8eaa158c8689_21 .day 31, check_8eaa158c8689_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第二十二条　筹备组由七人以上单数组成，其中业主所占比例不得低于筹备组总人数的二分之一，其他成员由街道办事处（镇人民政府）、社区党组织、居（村）民委员会和建设单位、前期物业服务企业等派员担任。建设单位、前期物业服务企业无法参加或者拒不参加的，不影响筹备组成立。
筹备组组长由街道办事处（镇人民政府）代表担任。筹备组中的业主代表，可以由业主自荐或者社区党组织、居（村）民委员会推荐产生，由街道办事处（镇人民政府）确定；有下列情形之一的，不得担任业主代表：
（一）违章搭建建筑物和构筑物或者有其他违反临时管理规约、侵害业主合法权益行为且未改正的；
（二）本人、配偶及其直系亲属与提供服务的物业服务人有利害关系的；
（三）有法律、法规规定的其他不宜担任业主代表的情形的。
筹备组应当自成立之日起三日内，将成员名单在物业管理区域内公示。
日数余量 · 「自成立之日起三日内」
-/
def check_8eaa158c8689_22 := remaining .day 3
theorem rule_8eaa158c8689_22 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8eaa158c8689_22 .day 2, check_8eaa158c8689_22 .day 3, check_8eaa158c8689_22 .day 4, check_8eaa158c8689_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第二十三条　筹备组应当开展以下筹备工作：
（一）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（二）确定首次业主大会会议召开的时间、地点、方式和内容；
（三）拟定管理规约、业主大会议事规则草案；
（四）提出首届业主委员会成员候选人条件、名单和选举办法；
（五）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当于首次业主大会会议召开十五日前在物业管理区域内公示。业主对公示内容有异议的，筹备组应当在首次业主大会会议召开前作出答复。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。
日数余量 · 「自成立之日起九十日内」
-/
def check_8eaa158c8689_23 := remaining .day 90
theorem rule_8eaa158c8689_23 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_8eaa158c8689_23 .day 89, check_8eaa158c8689_23 .day 90, check_8eaa158c8689_23 .day 91, check_8eaa158c8689_23 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第三十一条　管理规约应当对有关物业的使用、维护、管理，业主的共同利益，业主应当履行的义务，违反管理规约应当承担的责任等事项依法作出约定。管理规约对全体业主具有约束力。
业主大会议事规则应当就业主大会的议事方式、表决程序、议题提出以及确定方式、业主投票权确定办法和业主委员会的工作规则、组成、任期、换届以及成员的条件、增补、更换等事项依法作出规定。
管理规约和业主大会议事规则应当弘扬社会主义核心价值观，不得违反法律、法规，不得违背公序良俗，不得损害国家利益和社会公共利益，不得含有对部分业主显失公平的内容。市物业主管部门应当制定管理规约和业主大会议事规则示范文本，并向社会公布。
管理规约和业主大会议事规则应当自通过之日起三日内予以公示，相关材料由业主委员会保管。
日数余量 · 「自通过之日起三日内」
-/
def check_8eaa158c8689_31 := remaining .day 3
theorem rule_8eaa158c8689_31 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8eaa158c8689_31 .day 2, check_8eaa158c8689_31 .day 3, check_8eaa158c8689_31 .day 4, check_8eaa158c8689_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第三十五条　业主委员会应当自选举产生之日起三日内召开会议，在业主委员会成员中推选业主委员会主任和副主任，并自推选完成之日起三日内，在物业管理区域内公示业主委员会的办公地点、办公电话、工作制度以及主任、副主任、委员名单等信息。
日数余量 · 「自选举产生之日起三日内」
-/
def check_8eaa158c8689_35 := remaining .day 3
theorem rule_8eaa158c8689_35 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8eaa158c8689_35 .day 2, check_8eaa158c8689_35 .day 3, check_8eaa158c8689_35 .day 4, check_8eaa158c8689_35 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第三十七条　业主委员会会议应当有过半数成员出席，作出决定应当经全体成员过半数同意。业主委员会应当在会议结束后三日内，将会议情况以及确定事项在物业管理区域内公示。
日数余量 · 「三日内」
-/
def check_8eaa158c8689_37 := remaining .day 3
theorem rule_8eaa158c8689_37 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8eaa158c8689_37 .day 2, check_8eaa158c8689_37 .day 3, check_8eaa158c8689_37 .day 4, check_8eaa158c8689_37 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第三十八条　业主委员会及其成员应当遵守法律、法规和管理规约，诚实守信、勤勉尽责，不得有下列行为：
（一）挪用、侵占房屋专项维修资金和共有部分经营收益等共有资金；
（二）利用职务便利索取、收受建设单位、物业服务人以及有利害关系业主提供的利益或者报酬；
（三）利用职务便利减免物业费、停车费等相关费用；
（四）篡改、隐匿、毁弃保管的文件、物品；
（五）违规泄露业主信息；
（六）其他损害业主共同利益或者可能影响其公正履行职责的行为。
禁止行为 · 「业主委员会及其成员应当遵守法律、法规和管理规约，诚实守信、勤勉尽责，不得有下列行为：」
-/
def check_8eaa158c8689_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8eaa158c8689_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8eaa158c8689_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8eaa158c8689_38, and_assoc]
example : (check_8eaa158c8689_38 false false false false false false, check_8eaa158c8689_38 false false false false false true, check_8eaa158c8689_38 true false false false false false) =
    (false, true, true) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第四十三条　业主大会或者业主委员会的决定对业主具有法律约束力。
业主委员会应当自业主大会或者业主委员会的决定作出之日起三日内将决定予以公示，并应当定期向全体业主通报工作情况。
业主大会、业主委员会作出的决定违反法律、法规的，街道办事处（镇人民政府）应当责令限期改正或者撤销其决定，并向全体业主公示。业主大会、业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
日数余量 · 「自业主大会或者业主委员会的决定作出之日起三日内」
-/
def check_8eaa158c8689_43 := remaining .day 3
theorem rule_8eaa158c8689_43 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8eaa158c8689_43 .day 2, check_8eaa158c8689_43 .day 3, check_8eaa158c8689_43 .day 4, check_8eaa158c8689_43 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第四十八条　建设单位与前期物业服务企业应当对物业管理区域内的建筑物及其配套设施设备和相关场地进行承接查验，确认现场查验结果，形成查验记录，并向业主公示查验的结果。
对于承接查验发现的问题，建设单位应当在三十日内予以整改，或者委托前期物业服务企业整改。
日数余量 · 「三十日内」
-/
def check_8eaa158c8689_48 := remaining .day 30
theorem rule_8eaa158c8689_48 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8eaa158c8689_48 .day 29, check_8eaa158c8689_48 .day 30, check_8eaa158c8689_48 .day 31, check_8eaa158c8689_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第五十四条　业主大会选聘物业服务人，应当签订书面物业服务合同，约定服务事项、服务质量、服务费用的标准和收取办法、房屋专项维修资金的使用、物业服务用房的管理和使用、服务期限、服务交接等事项。物业服务人应当在签订物业服务合同之日起十日内，将物业服务合同报物业所在地的区（市）物业主管部门备案，区（市）物业主管部门应当将相关信息推送街道办事处（镇人民政府）。
市物业主管部门应当发布住宅小区物业服务指导标准，明确物业服务内容。物业服务合同对物业服务事项、服务质量约定不明确的，参照物业服务指导标准执行。
市物业主管部门应当会同有关部门、协会制定物业服务合同示范文本，并向社会公布。
日数余量 · 「十日内」
-/
def check_8eaa158c8689_54 := remaining .day 10
theorem rule_8eaa158c8689_54 (used : Nat) :
    (∃ r : Int, check_8eaa158c8689_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8eaa158c8689_54 .day 9, check_8eaa158c8689_54 .day 10, check_8eaa158c8689_54 .day 11, check_8eaa158c8689_54 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第六十条　物业服务人及其工作人员不得有下列行为：
（一）挪用、侵占共有部分经营收益等共有资金；
（二）擅自改变物业服务用房等共有物业用途；
（三）违规泄露业主信息或者将业主信息用于与物业服务无关的活动；
（四）其他违反相关规定、损害业主利益的行为。
禁止行为 · 「物业服务人及其工作人员不得有下列行为：」
-/
def check_8eaa158c8689_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8eaa158c8689_60 (x1 x2 x3 x4 : Bool) :
    check_8eaa158c8689_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8eaa158c8689_60, and_assoc]
example : (check_8eaa158c8689_60 false false false false, check_8eaa158c8689_60 false false false true, check_8eaa158c8689_60 true false false false) =
    (false, true, true) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第八十六条　违反本条例规定，建设单位有下列行为之一的，由物业主管部门责令限期改正；逾期未改正的，按照下列规定予以处罚：
（一）拒不移交物业服务用房的，处五万元以上二十万元以下罚款；
（二）在房屋预售或者现售时，未将本物业管理区域用于出售、附赠、出租的车位、车库的数量和位置予以公示的，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_8eaa158c8689_86 := inBand 5000000 20000000
theorem rule_8eaa158c8689_86 (fen : Nat) :
    check_8eaa158c8689_86 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8eaa158c8689_86 4999999, check_8eaa158c8689_86 5000000, check_8eaa158c8689_86 20000000, check_8eaa158c8689_86 20000001) =
    (false, true, true, false) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第八十七条　物业服务合同终止后，物业服务人拒不退出物业管理区域或者不移交有关资金、资料和物品的，由物业主管部门责令限期改正；逾期未改正的，对物业服务人予以通报，处一万元以上十万元以下罚款。物业服务人有违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8eaa158c8689_87 := inBand 1000000 10000000
theorem rule_8eaa158c8689_87 (fen : Nat) :
    check_8eaa158c8689_87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8eaa158c8689_87 999999, check_8eaa158c8689_87 1000000, check_8eaa158c8689_87 10000000, check_8eaa158c8689_87 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第八十八条　违反本条例规定，物业服务人有下列行为之一的，由物业主管部门予以处罚；构成犯罪的，依法追究刑事责任：
（一）擅自撤离物业管理区域、停止物业服务的，处一万元以上五万元以下罚款；
（二）挪用、侵占共有部分经营收益以及代管的其他共有资金的，依法追回，给予警告，并处被挪用或者侵占资金金额两倍的罚款。
（三）未按照规定公示、更新本条例第五十九条第一项至第四项有关信息的，责令限期改正；逾期未改正的，处五千元以上一万元以下罚款；
（四）物业服务人采取中断供水、供电、供气、供热或者限制业主及其车辆出入等方式催收物业服务费用的，责令限期改正，处一万元以上五万元以下罚款；
（五）对物业管理区域内违反消防安全法律、法规的行为，未及时采取合理措施制止并向有关行政主管部门报告的，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8eaa158c8689_88 := inBand 500000 1000000
theorem rule_8eaa158c8689_88 (fen : Nat) :
    check_8eaa158c8689_88 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8eaa158c8689_88 499999, check_8eaa158c8689_88 500000, check_8eaa158c8689_88 1000000, check_8eaa158c8689_88 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文
第三十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_1136f1144e33_33 := reached 20250101
theorem rule_1136f1144e33_33 (d : Nat) (h : check_1136f1144e33_33 d) (later : Nat) (le : d ≤ later) :
    check_1136f1144e33_33 later := reached_later h le
example : ¬ check_1136f1144e33_33 20241231 ∧ check_1136f1144e33_33 20250101 := by
  unfold check_1136f1144e33_33 reached
  decide

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文
第七十一条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_ab0717cf7995_71 := reached 20241101
theorem rule_ab0717cf7995_71 (d : Nat) (h : check_ab0717cf7995_71 d) (later : Nat) (le : d ≤ later) :
    check_ab0717cf7995_71 later := reached_later h le
example : ¬ check_ab0717cf7995_71 20241031 ∧ check_ab0717cf7995_71 20241101 := by
  unfold check_ab0717cf7995_71 reached
  decide

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文
第四十九条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_4cd48f082797_49 := reached 20180101
theorem rule_4cd48f082797_49 (d : Nat) (h : check_4cd48f082797_49 d) (later : Nat) (le : d ≤ later) :
    check_4cd48f082797_49 later := reached_later h le
example : ¬ check_4cd48f082797_49 20171231 ∧ check_4cd48f082797_49 20180101 := by
  unfold check_4cd48f082797_49 reached
  decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文
第五十五条　职业学校违反本条例第二十二条第一款规定的，由教育、人力资源社会保障部门责令限期改正；情节严重的，处一万元以上五万元以下罚款，并对直接负责的主管人员和其他直接责任人员依法给予处分；有违法所得的，退还所收费用后没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7b4a8b7eb0a5_55 := inBand 1000000 5000000
theorem rule_7b4a8b7eb0a5_55 (fen : Nat) :
    check_7b4a8b7eb0a5_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7b4a8b7eb0a5_55 999999, check_7b4a8b7eb0a5_55 1000000, check_7b4a8b7eb0a5_55 5000000, check_7b4a8b7eb0a5_55 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第二十四条　在胶州湾湿地保护范围内，禁止下列行为：
（一）房地产开发；
（二）工业生产；
（三）建设宾馆、饭店、招待所、疗养院等永久性建筑和大型游乐设施；
（四）开（围）垦、填埋湿地，采石、采砂、取土；
（五）倾倒、堆放、丢弃、抛撒、遗撒废弃物；
（六）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水；
（七）擅自排放湿地蓄水或者修建阻水、排水设施；
（八）擅自向湿地引进、释放或者丢弃外来生物物种；
（九）放牧，猎捕陆生野生动物，捡拾卵、蛋，滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为；
（十）破坏湿地保护设施；
（十一）其他改变湿地属性、破坏湿地的行为。
禁止行为 · 「在胶州湾湿地保护范围内，禁止下列行为：」
-/
def check_d42550b1628a_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_d42550b1628a_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_d42550b1628a_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_d42550b1628a_24, and_assoc]
example : (check_d42550b1628a_24 false false false false false false false false false false false, check_d42550b1628a_24 false false false false false false false false false false true, check_d42550b1628a_24 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第六十条　违反本条例第二十条第一项、第三项、第四项以及第三十一条规定的，由海洋与渔业主管部门责令改正，恢复原状，按照下列规定予以处罚：
（一）围海、填海的，处非法占用海域期间内该海域面积应缴纳的海域使用金十五倍以上二十倍以下罚款；
（二）从事筑池、网箱、浮筏等设施养殖或者建设人工鱼礁的，处非法占用海域期间内该海域面积应缴纳的海域使用金五倍以上十五倍以下罚款；
（三）非法占用胶州湾海域建设输油管线的，处非法占用海域期间内该海域面积应缴纳的海域使用金十倍以上十五倍以下罚款。
违反本条例第二十条第二项规定的，由海洋与渔业、自然资源和规划部门按照各自职责，责令改正，处货值金额二倍以上二十倍以下罚款，货值金额不足十万元的，处二十万元以上二百万元以下罚款。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_d42550b1628a_60 := inBand 20000000 200000000
theorem rule_d42550b1628a_60 (fen : Nat) :
    check_d42550b1628a_60 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_d42550b1628a_60 19999999, check_d42550b1628a_60 20000000, check_d42550b1628a_60 200000000, check_d42550b1628a_60 200000001) =
    (false, true, true, false) := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第六十一条　违反本条例规定，有下列行为之一的，由海洋与渔业、自然资源和规划部门按照各自职责，责令恢复原状或者采取补救措施，处每平方米五千元罚款：
（一）破坏胶州湾自然岸线保护范围内的礁石、滩涂等自然地貌和景观的；
（二）毁坏胶州湾保护范围内的山体的。
任一情形 · 「违反本条例规定，有下列行为之一的，由海洋与渔业、自然资源和规划部门按照各自职责，责令恢复原状或者采取补救措施，处每平方米五千元罚款：」
-/
def check_d42550b1628a_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d42550b1628a_61 (x1 x2 : Bool) :
    check_d42550b1628a_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d42550b1628a_61]
example : (check_d42550b1628a_61 false false, check_d42550b1628a_61 false true, check_d42550b1628a_61 true false) =
    (false, true, true) := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第六十二条　有下列行为之一的，由生态环境主管部门责令限期改正，处五万元以上二十万元以下罚款：
（一）海水淡化项目以及其他海水利用项目违反本条例规定向胶州湾排放浓盐水的；
（二）采用海水脱硫工艺处理废气所排废水未经处理或者处理后不符合要求即向胶州湾海域排放的。
任一情形 · 「有下列行为之一的，由生态环境主管部门责令限期改正，处五万元以上二十万元以下罚款：」
-/
def check_d42550b1628a_62 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d42550b1628a_62 (x1 x2 : Bool) :
    check_d42550b1628a_62 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d42550b1628a_62]
example : (check_d42550b1628a_62 false false, check_d42550b1628a_62 false true, check_d42550b1628a_62 true false) =
    (false, true, true) := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第六十四条　违反本条例第三十三条规定，新建、扩建易产生扬尘污染的露天物料堆场的，由生态环境、住房城乡建设部门或者其他负有监督管理职责的部门按照各自职责，责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d42550b1628a_64 := inBand 1000000 10000000
theorem rule_d42550b1628a_64 (fen : Nat) :
    check_d42550b1628a_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d42550b1628a_64 999999, check_d42550b1628a_64 1000000, check_d42550b1628a_64 10000000, check_d42550b1628a_64 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第六十五条　违反本条例第三十六条第二款规定，直接向胶州湾排放工业废水、生活污水的，由生态环境主管部门按照权限责令停止违法行为、限期改正或者责令采取限制生产、停产整治等措施，并处十万元以上一百万元以下罚款；拒不改正的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_d42550b1628a_65 := inBand 10000000 100000000
theorem rule_d42550b1628a_65 (fen : Nat) :
    check_d42550b1628a_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_d42550b1628a_65 9999999, check_d42550b1628a_65 10000000, check_d42550b1628a_65 100000000, check_d42550b1628a_65 100000001) =
    (false, true, true, false) := by decide

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文
第四条　公民有下列行为之一的，市人民政府可以授予其"青岛市见义勇为公民"称号：
(一)勇于同违法犯罪行为作斗争，制止违法犯罪行为，事迹突出的；
(二)在国家、集体和个人的合法权益受到侵害时，进行保护或援救，使之免遭或减轻损失，事迹突出的；
(三)协助公安、司法机关和其他安全保卫部门追捕脱逃犯或违法犯罪嫌疑人，贡献较大的；
(四)向公安、司法机关和安全保卫部门揭发、检举或提供线索，协助破获特大案件，贡献较大的；
(五)排除治安灾害，有突出贡献的；
(六)有其他见义勇为行为，表现突出的。
任一情形 · 「公民有下列行为之一的，市人民政府可以授予其"青岛市见义勇为公民"称号：」
-/
def check_e96743a807c9_4 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e96743a807c9_4 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e96743a807c9_4 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e96743a807c9_4, and_assoc]
example : (check_e96743a807c9_4 false false false false false false, check_e96743a807c9_4 false false false false false true, check_e96743a807c9_4 true false false false false false) =
    (false, true, true) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文
第五十一条　轨道交通经营单位有下列情形之一的，由轨道交通运输管理机构责令限期改正，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款：\
（一）未按照本条例第二十一条规定提供信息服务的；\
（二）违反本条例第三十二条第二款规定，未建立投诉受理制度或者未依法处理乘客投诉的；\
（三）未按照本条例第四十一条第一款规定配置安全设备或者未定期检查、维护、更新的；\
（四）未按照本条例第四十三条第一款规定组织运营安全综合评价或者专项评价的；\
（五）违反本条例第四十七条规定，出现暂停运营情况未报告或者未向社会公告的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b80a31a8a63a_51 := inBand 200000 1000000
theorem rule_b80a31a8a63a_51 (fen : Nat) :
    check_b80a31a8a63a_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b80a31a8a63a_51 199999, check_b80a31a8a63a_51 200000, check_b80a31a8a63a_51 1000000, check_b80a31a8a63a_51 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文
第五十二条　对违反本条例第二十五条第一款规定乘车的，由轨道交通经营单位责令下车，处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b80a31a8a63a_52 := inBand 5000 20000
theorem rule_b80a31a8a63a_52 (fen : Nat) :
    check_b80a31a8a63a_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b80a31a8a63a_52 4999, check_b80a31a8a63a_52 5000, check_b80a31a8a63a_52 20000, check_b80a31a8a63a_52 20001) =
    (false, true, true, false) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文
第五十三条　对违反本条例第二十七条规定的，由轨道交通经营单位责令改正，可以处以下罚款：\
（一）有第一项行为的，按照每处五十元计算罚款；\
（二）有第三项至六项行为之一的，处五十元以上一百元以下罚款；\
（三）有第七项至十一项行为之一的，处一百元以上二百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_b80a31a8a63a_53 := inBand 5000 10000
theorem rule_b80a31a8a63a_53 (fen : Nat) :
    check_b80a31a8a63a_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_b80a31a8a63a_53 4999, check_b80a31a8a63a_53 5000, check_b80a31a8a63a_53 10000, check_b80a31a8a63a_53 10001) =
    (false, true, true, false) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文
第五十四条　违反本条例第二十八条规定，擅自在轨道交通车站、车辆等设施内拍摄电影、电视作品、广告等的，由轨道交通经营单位责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b80a31a8a63a_54 := inBand 1000000 3000000
theorem rule_b80a31a8a63a_54 (fen : Nat) :
    check_b80a31a8a63a_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b80a31a8a63a_54 999999, check_b80a31a8a63a_54 1000000, check_b80a31a8a63a_54 3000000, check_b80a31a8a63a_54 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文
第五十六条　违反本条例第三十六条规定，未停止作业、采取补救措施或者未进行评估、消除安全影响的，由城乡建设、海事、水利、公安、国土资源等部门按照各自职责，责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b80a31a8a63a_56 := inBand 5000000 10000000
theorem rule_b80a31a8a63a_56 (fen : Nat) :
    check_b80a31a8a63a_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b80a31a8a63a_56 4999999, check_b80a31a8a63a_56 5000000, check_b80a31a8a63a_56 10000000, check_b80a31a8a63a_56 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文
第六十二条　本条例自2015年9月1日起施行。
施行日 · 「本条例自2015年9月1日起施行。」
-/
def check_b80a31a8a63a_62 := reached 20150901
theorem rule_b80a31a8a63a_62 (d : Nat) (h : check_b80a31a8a63a_62 d) (later : Nat) (le : d ≤ later) :
    check_b80a31a8a63a_62 later := reached_later h le
example : ¬ check_b80a31a8a63a_62 20150831 ∧ check_b80a31a8a63a_62 20150901 := by
  unfold check_b80a31a8a63a_62 reached
  decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文
第十八条　市、区（市）人民政府应当组织建立本行政区域内违法建设处置工作信息共享机制，通过政务信息共享平台实现信息数据共享互通。
相关行政管理部门应当及时与查处机关共享城乡规划、用地、施工、房屋交易与租赁、市场主体登记、经营场所相关证照核发等管理信息。
查处机关应当及时将违法建设信息以及违法建设处理决定书面告知相关部门和单位。相关部门和单位应当采取下列措施：
（一）不动产登记、交易部门不得为违法建筑物办理不动产登记和交易、租赁备案等手续；
（二）对存在违法建设的建设项目，不得办理规划核实手续，不得进行建设工程竣工验收备案；
（三）对利用违法建筑物作为经营场所的，行政审批、市场监管、教育、公安、文化和旅游、卫生健康等部门，依照法律、法规不予核发相关证照；
（四）对违法建设工程或者利用违法建筑物从事生产经营的，市政公用服务单位根据查处机关处理决定不得提供供水、供电、供气、供热等服务。
违法建设情形消除后，查处机关应当在五个工作日内告知相关部门和单位。
工作日数余量 · 「五个工作日内」
-/
def check_c24146af72c0_18 := remaining .workday 5
theorem rule_c24146af72c0_18 (used : Nat) :
    (∃ r : Int, check_c24146af72c0_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c24146af72c0_18 .workday 4, check_c24146af72c0_18 .workday 5, check_c24146af72c0_18 .workday 6, check_c24146af72c0_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文
第二十条　城市、镇规划区内的违法建设，尚可采取改正措施消除对规划实施影响的，由查处机关责令停止建设，限期改正。
有下列情形之一的，属于前款规定的尚可采取改正措施消除对规划实施影响的违法建设：
（一）未取得建设工程规划许可证即开工建设，但已取得自然资源和规划部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的；
（二）取得建设工程规划许可证，但未按照建设工程规划许可证的规定进行建设，采取局部拆除等整改措施，能够使建设工程符合建设工程规划许可证要求的。
任一情形 · 「有下列情形之一的，属于前款规定的尚可采取改正措施消除对规划实施影响的违法建设：」
-/
def check_c24146af72c0_20 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c24146af72c0_20 (x1 x2 : Bool) :
    check_c24146af72c0_20 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c24146af72c0_20]
example : (check_c24146af72c0_20 false false, check_c24146af72c0_20 false true, check_c24146af72c0_20 true false) =
    (false, true, true) := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文
第二十一条　城市、镇规划区内的违法建设，无法采取改正措施消除对规划实施影响的，由查处机关责令限期拆除。
有下列情形之一的，属于前款规定的无法采取改正措施消除对规划实施影响的违法建设：
（一）擅自占用规划确定的道路、广场、绿地、河湖水面、海岸带、轨道交通、公交场站、燃气设施、供热设施、给水排水设施、公共服务设施用地等进行建设的；
（二）违反建筑间距、建筑退让等技术规范、标准或者规划条件确定的强制性内容进行建设的；
（三）擅自占用物业管理区域内业主共有的道路、绿地或者其他场地进行建设的；
（四）擅自在建筑物顶部、底层或者退层平台进行建设的；
（五）未经批准进行临时建设、未按照批准内容进行临时建设，或者临时建（构）筑物超过批准期限不拆除的；
（六）其他对规划实施造成严重影响的违法建设行为。
任一情形 · 「有下列情形之一的，属于前款规定的无法采取改正措施消除对规划实施影响的违法建设：」
-/
def check_c24146af72c0_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c24146af72c0_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c24146af72c0_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c24146af72c0_21, and_assoc]
example : (check_c24146af72c0_21 false false false false false false, check_c24146af72c0_21 false false false false false true, check_c24146af72c0_21 true false false false false false) =
    (false, true, true) := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文
第二十五条　对有关建设行为是否应当办理规划许可、是否符合规划许可、是否可采取改正措施消除对规划实施影响以及房产登记相关档案资料难以认定等问题，查处机关可以向自然资源和规划部门书面征询，同时提供相关影像等资料。自然资源和规划部门应当在七个工作日内以书面形式出具明确意见。特殊情况下难以明确意见的，双方应当会商处置意见。
工作日数余量 · 「七个工作日内」
-/
def check_c24146af72c0_25 := remaining .workday 7
theorem rule_c24146af72c0_25 (used : Nat) :
    (∃ r : Int, check_c24146af72c0_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_c24146af72c0_25 .workday 6, check_c24146af72c0_25 .workday 7, check_c24146af72c0_25 .workday 8, check_c24146af72c0_25 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文
第四十二条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_c24146af72c0_42 := reached 20230301
theorem rule_c24146af72c0_42 (d : Nat) (h : check_c24146af72c0_42 d) (later : Nat) (le : d ≤ later) :
    check_c24146af72c0_42 later := reached_later h le
example : ¬ check_c24146af72c0_42 20230228 ∧ check_c24146af72c0_42 20230301 := by
  unfold check_c24146af72c0_42 reached
  decide

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文
第二十六条　对设定的执行期限超过三年的专项资金，财政部门在进行项目支出绩效评价时，应当一并组织对专项资金进行中期绩效评估。
经中期绩效评估，专项资金有下列情形之一的，按照规定程序予以调整或者撤销：
（一）客观情况发生变化，专项资金设立的目标失去意义或者需要完成的特定任务已经不存在的；
（二）专项资金的绩效达不到主要预期目标，整体使用效益不高、绩效不明显的；
（三）专项资金管理使用有违法违规情形，情节严重或者经整改无效的；
（四）专项资金支持的绩效目标已经提前实现，不需要继续安排的；
（五）根据法律、法规、规章以及规范性文件的规定应当调整或者撤销的。
任一情形 · 「经中期绩效评估，专项资金有下列情形之一的，按照规定程序予以调整或者撤销：」
-/
def check_a4cb8e30f921_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a4cb8e30f921_26 (x1 x2 x3 x4 x5 : Bool) :
    check_a4cb8e30f921_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a4cb8e30f921_26, and_assoc]
example : (check_a4cb8e30f921_26 false false false false false, check_a4cb8e30f921_26 false false false false true, check_a4cb8e30f921_26 true false false false false) =
    (false, true, true) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第二十条　在饮用水水源准保护区内，禁止下列行为：
（一）使用剧毒、高毒、高残留农药；
（二）使用炸药、化学药品捕杀鱼类；
（三）建设工业固体废物集中贮存、利用、处置设施、场所或者生活垃圾填埋场；
（四）设置易溶性、有毒有害废弃物堆放场所或者转运场所；
（五）可能影响饮用水水源水质的矿产勘查、开采活动；
（六）使用含磷洗涤剂；
（七）破坏湿地、毁林开荒、损坏植被和非更新性砍伐水源涵养林、护岸林等破坏水环境生态平衡的行为；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_018cd44129b4_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_018cd44129b4_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_018cd44129b4_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_018cd44129b4_20, and_assoc]
example : (check_018cd44129b4_20 false false false false false false false false, check_018cd44129b4_20 false false false false false false false true, check_018cd44129b4_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第二十一条　在饮用水水源二级保护区内，除禁止本条例第十九条、第二十条规定的行为以外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）设立装卸垃圾、粪便、油类和有毒物品的码头；
（四）设置危险化学品仓库；
（五）围垦河道、滩地，或者在河道、水库等采石、采砂、取土、弃置砂石；
（六）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（七）从事农家乐、宾馆、酒店等经营性餐饮活动；
（八）建设畜禽养殖场、养殖小区；
（九）从事围网养殖、网箱养殖、投饵养殖；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源二级保护区内，除禁止本条例第十九条、第二十条规定的行为以外，还禁止下列行为：」
-/
def check_018cd44129b4_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_018cd44129b4_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_018cd44129b4_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_018cd44129b4_21, and_assoc]
example : (check_018cd44129b4_21 false false false false false false false false false false, check_018cd44129b4_21 false false false false false false false false false true, check_018cd44129b4_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第二十二条　在饮用水水源一级保护区内，除禁止本条例第十九条、第二十条、第二十一条规定的行为以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）堆置和存放工业废渣、垃圾、粪便或者其他废弃物；
（三）设置与供水需要无关的码头；
（四）新增农业种植和经济林；
（五）从事畜禽养殖、餐饮、旅游、垂钓或者在水域内洗涤物品、体育娱乐、游泳以及其他可能污染饮用水水体的活动；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源一级保护区内，除禁止本条例第十九条、第二十条、第二十一条规定的行为以外，还禁止下列行为：」
-/
def check_018cd44129b4_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_018cd44129b4_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_018cd44129b4_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_018cd44129b4_22, and_assoc]
example : (check_018cd44129b4_22 false false false false false false, check_018cd44129b4_22 false false false false false true, check_018cd44129b4_22 true false false false false false) =
    (false, true, true) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第二十四条　在分散式饮用水水源保护范围内，禁止下列行为：
（一）建设畜禽养殖场、养殖小区；
（二）使用剧毒、高毒、高残留农药；
（三）向水体倾倒、排放垃圾、粪便以及其他可能污染饮用水水体的物质；
（四）法律、法规规定的其他可能污染饮用水水体的行为。
禁止行为 · 「在分散式饮用水水源保护范围内，禁止下列行为：」
-/
def check_018cd44129b4_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_018cd44129b4_24 (x1 x2 x3 x4 : Bool) :
    check_018cd44129b4_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_018cd44129b4_24, and_assoc]
example : (check_018cd44129b4_24 false false false false, check_018cd44129b4_24 false false false true, check_018cd44129b4_24 true false false false) =
    (false, true, true) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第四十条　违反本条例规定，在饮用水水源保护区、准保护区内设置易溶性、有毒有害废弃物堆放场所或者转运场所的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_018cd44129b4_40 := inBand 10000000 50000000
theorem rule_018cd44129b4_40 (fen : Nat) :
    check_018cd44129b4_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_018cd44129b4_40 9999999, check_018cd44129b4_40 10000000, check_018cd44129b4_40 50000000, check_018cd44129b4_40 50000001) =
    (false, true, true, false) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第四十一条　违反本条例规定，在饮用水水源保护区、准保护区内使用含磷洗涤剂的，由生态环境主管部门予以警告，责令停止违法行为，对单位并处五千元以上三万元以下罚款，对个人可以并处五百元以上二千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_018cd44129b4_41 := inBand 500000 3000000
theorem rule_018cd44129b4_41 (fen : Nat) :
    check_018cd44129b4_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_018cd44129b4_41 499999, check_018cd44129b4_41 500000, check_018cd44129b4_41 3000000, check_018cd44129b4_41 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第四十四条　违反本条例规定，在分散式饮用水水源保护范围内有下列行为的，按照下列规定处理：
（一）建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）使用剧毒、高毒、高残留农药的，由农业农村主管部门或者区（市）人民政府确定的部门责令改正，对单位处五万元以上十万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_018cd44129b4_44 := inBand 10000000 50000000
theorem rule_018cd44129b4_44 (fen : Nat) :
    check_018cd44129b4_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_018cd44129b4_44 9999999, check_018cd44129b4_44 10000000, check_018cd44129b4_44 50000000, check_018cd44129b4_44 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
