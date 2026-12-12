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

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第五十五条　违反本条例第三十一条规定，涂改、出借或者出租导游证的，由旅游主管部门责令改正，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fd78f67ece92_55 := inBand 100000 500000
theorem rule_fd78f67ece92_55 (fen : Nat) :
    check_fd78f67ece92_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fd78f67ece92_55 99999, check_fd78f67ece92_55 100000, check_fd78f67ece92_55 500000, check_fd78f67ece92_55 500001) =
    (false, true, true, false) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第五十六条　违反本条例第四十一条第一款规定，未经依法许可擅自经营高风险旅游项目的，由法律法规规定的部门依法予以查处。
违反本条例第四十一条第二款规定，未配备全方位、全程监控设备或者不能保持正常使用的，由旅游主管部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fd78f67ece92_56 := inBand 100000 500000
theorem rule_fd78f67ece92_56 (fen : Nat) :
    check_fd78f67ece92_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fd78f67ece92_56 99999, check_fd78f67ece92_56 100000, check_fd78f67ece92_56 500000, check_fd78f67ece92_56 500001) =
    (false, true, true, false) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第五十七条　旅游主管部门或者其他有关单位及其工作人员违反本条例的规定，有下列情形之一的，对直接负责的主管人员和直接责任人员，由有权机关依法给予处分：
（一）不执行或者擅自变更旅游发展规划，造成旅游资源和旅游环境遭到破坏的；
（二）因监督管理不力，致使旅游用地改作他用的；
（三）发现违法行为不及时处理的；
（四）未按规定受理和处理旅游投诉的；
（五）违反安全监管制度的；
（六）其他违反本条例规定，不履行旅游监管职责的。
任一情形 · 「旅游主管部门或者其他有关单位及其工作人员违反本条例的规定，有下列情形之一的，对直接负责的主管人员和直接责任人员，由有权机关依法给予处分：」
-/
def check_fd78f67ece92_57 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fd78f67ece92_57 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fd78f67ece92_57 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fd78f67ece92_57, and_assoc]
example : (check_fd78f67ece92_57 false false false false false false, check_fd78f67ece92_57 false false false false false true, check_fd78f67ece92_57 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文
第二十九条　采供血机构、医疗机构出售无偿献血的血液的，由卫生健康行政部门予以取缔，没收其违法所得，并处一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5990905d99be_29 := inBand 1000000 10000000
theorem rule_5990905d99be_29 (fen : Nat) :
    check_5990905d99be_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5990905d99be_29 999999, check_5990905d99be_29 1000000, check_5990905d99be_29 10000000, check_5990905d99be_29 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文
第十七条　相关行政机关或者有关单位违反本条例规定，有下列行为之一的，由其主管机关或者监察机关责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）未经批准，占用景区国有建设用地或者改变其规划用途；
（二）未按照规定转让或者出租景区内国有建筑物；
（三）利用景区内国有建设用地和建筑物进行担保；
（四）对违法行为应予处理而不予处理；
（五）其他滥用职权、玩忽职守、徇私舞弊等行为。
任一情形 · 「相关行政机关或者有关单位违反本条例规定，有下列行为之一的，由其主管机关或者监察机关责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_60a15d8de365_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_60a15d8de365_17 (x1 x2 x3 x4 x5 : Bool) :
    check_60a15d8de365_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_60a15d8de365_17, and_assoc]
example : (check_60a15d8de365_17 false false false false false, check_60a15d8de365_17 false false false false true, check_60a15d8de365_17 true false false false false) =
    (false, true, true) := by decide

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文
第三十条　违反本条例规定，有下列行为之一的，由县（市）、区农业农村主管部门责令改正，对直接负责的主管人员和其他直接责任人员处以五百元以上三千元以下罚款；造成损失的，应当依法赔偿损失：
（一）未按照规定批准支出的；
（二）非生产性支出超出总量控制的；
（三）擅自借贷的；
（四）因公务活动借款在公务完毕后未按照规定时限结清账务的；
（五）擅自决定将村集体经济组织的资金向外借出的；
（六）擅自决定减免应收款项的；
（七）未按照规定变卖或者报废处理固定资产和产品物资的；
（八）村集体经济组织资产未按照规定进入农村产权流转交易市场公开交易的；
（九）侵占、挪用集体资产尚未构成犯罪的。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_430f518651dd_30 := inBand 50000 300000
theorem rule_430f518651dd_30 (fen : Nat) :
    check_430f518651dd_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_430f518651dd_30 49999, check_430f518651dd_30 50000, check_430f518651dd_30 300000, check_430f518651dd_30 300001) =
    (false, true, true, false) := by decide

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文
第三十一条　违反本条例规定公款私存、设小金库、坐收坐支的，由县（市）、区农业农村主管部门责令改正，没收违法所得，并对直接负责的主管人员和其他直接责任人员处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_430f518651dd_31 := inBand 200000 2000000
theorem rule_430f518651dd_31 (fen : Nat) :
    check_430f518651dd_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_430f518651dd_31 199999, check_430f518651dd_31 200000, check_430f518651dd_31 2000000, check_430f518651dd_31 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文
第十一条　档案主管部门应当为主办单位提供档案技术咨询服务与指导，监督做好重大事项档案材料的收集、整理、保管和归档工作。综合档案馆可以派专业人员采取录音、录像、摄影等方式直接形成重大事项的声像档案。
新闻单位应当在宣传报道结束之日起十日内，将宣传报道工作中形成的声像、文稿等材料收集归档。
日数余量 · 「十日内」
-/
def check_e55ba3290d47_11 := remaining .day 10
theorem rule_e55ba3290d47_11 (used : Nat) :
    (∃ r : Int, check_e55ba3290d47_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e55ba3290d47_11 .day 9, check_e55ba3290d47_11 .day 10, check_e55ba3290d47_11 .day 11, check_e55ba3290d47_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文
第二十九条　禁止下列影响内河交通安全的行为：
（一）在装载易燃、易爆货物的船舶上使用明火；
（二）人力船、挂桨机船等攀吊船舶航行；
（三）从事船舶修造作业妨碍其他船舶航行；
（四）在船上从事临水作业活动未规范穿着救生衣；
（五）影响通航安全的垂钓、游泳、漂流以及驾驶自备设施从事水上游乐活动等行为；
（六）法律、法规规定的其他影响内河交通安全的行为。
禁止行为 · 「禁止下列影响内河交通安全的行为：」
-/
def check_ce61188afabf_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ce61188afabf_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ce61188afabf_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ce61188afabf_29, and_assoc]
example : (check_ce61188afabf_29 false false false false false false, check_ce61188afabf_29 false false false false false true, check_ce61188afabf_29 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文
第五十二条　违反本条例第二十九条规定，按照下列规定予以处罚：
（一）人力船、挂桨机船攀吊船舶航行的，责令改正；拒不改正的，处五百元以上二千元以下罚款。
（二）船舶修造作业妨碍其他船舶航行的，责令改正，并对船舶修造单位处一千元以上五千元以下罚款；拒不改正的，责令其停止作业。
（三）在船上从事临水作业活动未规范穿着救生衣的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_ce61188afabf_52 := inBand 50000 200000
theorem rule_ce61188afabf_52 (fen : Nat) :
    check_ce61188afabf_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ce61188afabf_52 49999, check_ce61188afabf_52 50000, check_ce61188afabf_52 200000, check_ce61188afabf_52 200001) =
    (false, true, true, false) := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文
第四十七条　开发利用河湖禁止下列行为：
（一）在河道、湖泊、水库内采取圈圩方式从事养殖活动；
（二）在河道内或者违反国家和省规定在湖泊内从事网箱、围网、围栏养殖；
（三）非因防洪需要截弯取直、硬化、缩窄河道；
（四）在河湖管理范围内违法设置围墙、围挡、院墙、栅栏等构筑物；
（五）在行洪河道内设置光伏发电设施、风力发电设施、广告牌、固定餐饮船、储物罐等妨碍行洪安全的设施；
（六）从事工程建设，将施工废水、泥浆、淤泥等直接排入河湖；
（七）其他侵占河湖、危害行洪安全和破坏河湖水环境的行为。
禁止行为 · 「开发利用河湖禁止下列行为：」
-/
def check_1e49854159e3_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1e49854159e3_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1e49854159e3_47 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1e49854159e3_47, and_assoc]
example : (check_1e49854159e3_47 false false false false false false false, check_1e49854159e3_47 false false false false false false true, check_1e49854159e3_47 true false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文
第四十九条　违反本条例第三十条规定，在河湖管理范围内建设住宅、商业用房、办公用房、厂房、宾馆、饭店以及其他与河湖管理无关、侵占水域岸线、破坏水环境的建筑物的，由水行政主管部门责令停止违法行为，限期改正，处二万元以上十万元以下罚款。
上述行为妨碍行洪的，依照相关法律、法规的规定处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_1e49854159e3_49 := inBand 2000000 10000000
theorem rule_1e49854159e3_49 (fen : Nat) :
    check_1e49854159e3_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1e49854159e3_49 1999999, check_1e49854159e3_49 2000000, check_1e49854159e3_49 10000000, check_1e49854159e3_49 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文
第五十条　违反本条例第三十七条第二款规定，在禁止区域内钓鱼的，由水行政主管部门责令停止违法行为，处二百元罚款；在禁止区域内游泳的，由水行政主管部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_1e49854159e3_50 := inBand 5000 20000
theorem rule_1e49854159e3_50 (fen : Nat) :
    check_1e49854159e3_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1e49854159e3_50 4999, check_1e49854159e3_50 5000, check_1e49854159e3_50 20000, check_1e49854159e3_50 20001) =
    (false, true, true, false) := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文
第五十二条　违反本条例第四十七条第三项规定，非因防洪需要截弯取直、硬化、缩窄河道的，由水行政主管部门责令停止违法行为，限期恢复原状，并处二万元以上二十万元以下罚款；逾期未恢复原状的，代为恢复，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_1e49854159e3_52 := inBand 2000000 20000000
theorem rule_1e49854159e3_52 (fen : Nat) :
    check_1e49854159e3_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1e49854159e3_52 1999999, check_1e49854159e3_52 2000000, check_1e49854159e3_52 20000000, check_1e49854159e3_52 20000001) =
    (false, true, true, false) := by decide

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文
第十二条　从事河道采砂应当具备下列条件：
（一）有符合规定的采砂作业方式和作业工具；
（二）用船舶采砂的，船舶、船员证书证件齐全有效；
（三）法律、法规规定的其他条件。
全部条件 · 「从事河道采砂应当具备下列条件：」
-/
def check_0080b88d8c11_12 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_0080b88d8c11_12 (x1 x2 x3 : Bool) :
    check_0080b88d8c11_12 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_0080b88d8c11_12, and_assoc]
example : (check_0080b88d8c11_12 true true true, check_0080b88d8c11_12 true true false, check_0080b88d8c11_12 false true true) =
    (true, false, false) := by decide

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文
第十八条　禁止下列行为：
（一）在河道禁采区或者禁采期采砂；
（二）未取得《河道采砂许可证》和《采矿许可证》，擅自在河道管理范围内采砂；
（三）未按照《河道采砂许可证》和《采矿许可证》规定采砂；
（四）伪造、变造、出租、出借、擅自转让《河道采砂许可证》或者《采矿许可证》。
禁止行为 · 「禁止下列行为：」
-/
def check_0080b88d8c11_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0080b88d8c11_18 (x1 x2 x3 x4 : Bool) :
    check_0080b88d8c11_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0080b88d8c11_18, and_assoc]
example : (check_0080b88d8c11_18 false false false false, check_0080b88d8c11_18 false false false true, check_0080b88d8c11_18 true false false false) =
    (false, true, true) := by decide

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文
第二十条　有下列行为之一的，由市、县（市）国土资源行政主管部门按照下列规定处理：
（一）未取得《采矿许可证》，擅自在河道管理范围内采砂的，责令停止开采、赔偿损失，没收所采产品和违法所得，并处违法所得百分之五十以下罚款；
（二）超越《采矿许可证》范围采砂的，责令停止开采、赔偿损失，没收所采产品和违法所得，并处违法所得百分之三十以下罚款；
（三）出租、出借、擅自转让《采矿许可证》的，责令改正，并处违法所得一倍以下的罚款。
任一情形 · 「有下列行为之一的，由市、县（市）国土资源行政主管部门按照下列规定处理：」
-/
def check_0080b88d8c11_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0080b88d8c11_20 (x1 x2 x3 : Bool) :
    check_0080b88d8c11_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0080b88d8c11_20, and_assoc]
example : (check_0080b88d8c11_20 false false false, check_0080b88d8c11_20 false false true, check_0080b88d8c11_20 true false false) =
    (false, true, true) := by decide

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文
第三十六条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_352ab8a51149_36 := reached 20260201
theorem rule_352ab8a51149_36 (d : Nat) (h : check_352ab8a51149_36 d) (later : Nat) (le : d ≤ later) :
    check_352ab8a51149_36 later := reached_later h le
example : ¬ check_352ab8a51149_36 20260131 ∧ check_352ab8a51149_36 20260201 := by
  unfold check_352ab8a51149_36 reached
  decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第四十八条　违反本条例规定，有下列行为之一的，由消防救援机构、住房和城乡建设部门按照各自职权责令限期改正；逾期不改正的，处一千元以上五千元以下罚款：
（一）违反本条例第十一条第一款第三项规定，未设置提示说明或者示意图的；
（二）违反本条例第十五条第一款规定，在交付使用前未按规定设置消防车通道、消防车登高操作场地标识的；
（三）违反本条例第十九条第二款第二项规定，未每年开展消防安全评估的；
（四）违反本条例第二十条规定，宾馆客房内未设置逃生路线示意图，或者未配备必要的逃生救助工具和设施的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_87418de26d2b_48 := inBand 100000 500000
theorem rule_87418de26d2b_48 (fen : Nat) :
    check_87418de26d2b_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_87418de26d2b_48 99999, check_87418de26d2b_48 100000, check_87418de26d2b_48 500000, check_87418de26d2b_48 500001) =
    (false, true, true, false) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第四十九条　违反本条例规定，有下列行为之一的，由消防救援机构、住房和城乡建设部门按照各自职权责令改正，处五千元以上五万元以下罚款：
（一）违反本条例第十一条第二款规定，未设置自动排烟窗的；
（二）违反本条例第十三条规定，施工现场使用的模板、支模架、脚手架、防护网不符合工程建设消防技术标准的；
（三）违反本条例第二十一条规定，公共交通运输工具、单位自备班车、校车未配备必要的应急设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由消防救援机构、住房和城乡建设部门按照各自职权责令改正，处五千元以上五万元以下罚款：」
-/
def check_87418de26d2b_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_87418de26d2b_49 (x1 x2 x3 : Bool) :
    check_87418de26d2b_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_87418de26d2b_49, and_assoc]
example : (check_87418de26d2b_49 false false false, check_87418de26d2b_49 false false true, check_87418de26d2b_49 true false false) =
    (false, true, true) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第五十条　违反本条例第十一条第一款第二项规定，疏散通道、楼梯间及前室的门，未按照规定保持常闭，或者不能保证在火灾时自动关闭的，由消防救援机构责令改正，处警告或者一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_87418de26d2b_50 := inBand 100000 200000
theorem rule_87418de26d2b_50 (fen : Nat) :
    check_87418de26d2b_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_87418de26d2b_50 99999, check_87418de26d2b_50 100000, check_87418de26d2b_50 200000, check_87418de26d2b_50 200001) =
    (false, true, true, false) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第五十三条　违反本条例规定，有下列行为之一的，由消防救援机构、住房和城乡建设部门按照各自职权责令限期改正；逾期不改正的，责令停止施工或者停止使用，对单位处五千元以上五万元以下罚款，并对有关责任人员处五百元以上二千元以下罚款，对个人处一千元以上五千元以下罚款：
（一）违反本条例第十一条第一款第一项规定，建筑工程装修、装饰使用燃烧性能为易燃性材料的；
（二）违反本条例第十二条第一款规定，新建、改建、扩建工程的外墙保温材料使用燃烧性能为易燃性材料的；
（三）违反本条例第十二条第二款规定，建设工程使用的夹芯材料燃烧性能不符合工程建设消防技术标准的；
（四）违反本条例第二十四条第二款规定，在车间、仓库、集贸市场、商场以及公共娱乐场所内安排员工集体住宿的；
（五）违反本条例第二十七条规定，未确定责任人进行统一管理的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_87418de26d2b_53 := inBand 500000 5000000
theorem rule_87418de26d2b_53 (fen : Nat) :
    check_87418de26d2b_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_87418de26d2b_53 499999, check_87418de26d2b_53 500000, check_87418de26d2b_53 5000000, check_87418de26d2b_53 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第五十四条　违反本条例规定，有下列行为之一的，由消防救援机构责令停止施工、停止使用，对单位处五千元以上五万元以下罚款，对个人处五百元以上二千元以下罚款：
（一）违反本条例第十四条第一款规定，在营业、使用时对公共建筑进行外墙保温施工作业的；
（二）违反本条例第十四条第一款规定，居住建筑外墙保温施工作业时未安排专人进行消防安全巡逻的；
（三）违反本条例第十四条第二款规定，公众聚集场所营业、使用时进行电焊、气焊、气割、油漆粉刷等施工、维修作业的。
任一情形 · 「违反本条例规定，有下列行为之一的，由消防救援机构责令停止施工、停止使用，对单位处五千元以上五万元以下罚款，对个人处五百元以上二千元以下罚款：」
-/
def check_87418de26d2b_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_87418de26d2b_54 (x1 x2 x3 : Bool) :
    check_87418de26d2b_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_87418de26d2b_54, and_assoc]
example : (check_87418de26d2b_54 false false false, check_87418de26d2b_54 false false true, check_87418de26d2b_54 true false false) =
    (false, true, true) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第五十五条　违反本条例第二十四条第一款规定，在未竣工的建筑物内设置员工宿舍的，由住房和城乡建设部门责令限期改正；逾期未改正的，责令停业整顿，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_87418de26d2b_55 := inBand 5000000 10000000
theorem rule_87418de26d2b_55 (fen : Nat) :
    check_87418de26d2b_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_87418de26d2b_55 4999999, check_87418de26d2b_55 5000000, check_87418de26d2b_55 10000000, check_87418de26d2b_55 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第五十六条　违反本条例第二十五条规定，生产、在固定经营场所销售孔明灯等产生明火且不可控制的空中飘移物的，由市场监督管理部门予以取缔、没收，并处五百元以上二千元以下罚款。燃放或者在无固定经营场所销售孔明灯等产生明火且不可控制的空中飘移物的，由城管部门予以没收，可以并处五十元以上二百元以下罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法实施处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_87418de26d2b_56 := inBand 50000 200000
theorem rule_87418de26d2b_56 (fen : Nat) :
    check_87418de26d2b_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_87418de26d2b_56 49999, check_87418de26d2b_56 50000, check_87418de26d2b_56 200000, check_87418de26d2b_56 200001) =
    (false, true, true, false) := by decide

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文
第四十七条　在园区保护范围内应当遵守本条例关于淮海战役红色资源保护的相关规定。禁止下列行为：
（一）携带易燃易爆、有毒、危险物品进入园区；
（二）损毁树木地被、采摘花果；
（三）开展有损园区环境氛围的商业、娱乐等活动；
（四）在园区水面垂钓、游泳、嬉戏；
（五）携带兽类宠物进入园区；
（六）其他有损园区安全、环境和历史风貌的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_735915ceab09_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_735915ceab09_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_735915ceab09_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_735915ceab09_47, and_assoc]
example : (check_735915ceab09_47 false false false false false false, check_735915ceab09_47 false false false false false true, check_735915ceab09_47 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文
第五十七条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_735915ceab09_57 := reached 20250701
theorem rule_735915ceab09_57 (d : Nat) (h : check_735915ceab09_57 d) (later : Nat) (le : d ≤ later) :
    check_735915ceab09_57 later := reached_later h le
example : ¬ check_735915ceab09_57 20250630 ∧ check_735915ceab09_57 20250701 := by
  unfold check_735915ceab09_57 reached
  decide

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文
第三十条　有下列行为之一的，由环卫、环保、工商、卫生等部门按照各自职责，依法查处：
（一）未按照卫生城市标准设置和完善卫生基础设施的；
（二）未按照规定处理有毒、有害废弃物的。
任一情形 · 「有下列行为之一的，由环卫、环保、工商、卫生等部门按照各自职责，依法查处：」
-/
def check_e049e6c4dd10_30 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e049e6c4dd10_30 (x1 x2 : Bool) :
    check_e049e6c4dd10_30 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e049e6c4dd10_30]
example : (check_e049e6c4dd10_30 false false, check_e049e6c4dd10_30 false true, check_e049e6c4dd10_30 true false) =
    (false, true, true) := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文
第四十七条　生活垃圾收集、运输单位违反本条例第三十条规定，有下列情形之一的，由环境卫生主管部门责令改正；拒不改正的，处五千元以上三万元以下的罚款：
（一）未保持收集、运输设备功能完好、标识规范明显、外观整洁的；
（二）收集作业后未将收集容器复位、保洁的；
（三）未设置车载在线监测系统，或者未保持其正常运行的；
（四）未将生活垃圾来源、种类、数量、去向、车辆行驶信息等数据录入生活垃圾管理信息系统的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_ccf36245318f_47 := inBand 500000 3000000
theorem rule_ccf36245318f_47 (fen : Nat) :
    check_ccf36245318f_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_ccf36245318f_47 499999, check_ccf36245318f_47 500000, check_ccf36245318f_47 3000000, check_ccf36245318f_47 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文
第四十八条　生活垃圾处理单位违反本条例第三十二条第二项规定，未对接收的生活垃圾进行分类处理的，由环境卫生主管部门责令改正；拒不改正的，处五万元以上五十万元以下的罚款，没收违法所得。
生活垃圾处理单位违反本条例第三十二条第三项规定，未如实计量、记录每日接收、处理生活垃圾的来源、数量、类别等信息，或者未录入生活垃圾管理信息系统的，由环境卫生主管部门责令改正；拒不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_ccf36245318f_48 := inBand 5000000 50000000
theorem rule_ccf36245318f_48 (fen : Nat) :
    check_ccf36245318f_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_ccf36245318f_48 4999999, check_ccf36245318f_48 5000000, check_ccf36245318f_48 50000000, check_ccf36245318f_48 50000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第十六条　电梯使用单位应当在电梯投入使用前或者投入使用后三十日内，向当地特种设备安全监督管理部门登记。
前款所称电梯使用单位，是指在电梯使用过程中实际行使电梯管理权利、履行电梯管理义务的单位或者个人。
日数余量 · 「三十日内」
-/
def check_5df0436db855_16 := remaining .day 30
theorem rule_5df0436db855_16 (used : Nat) :
    (∃ r : Int, check_5df0436db855_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5df0436db855_16 .day 29, check_5df0436db855_16 .day 30, check_5df0436db855_16 .day 31, check_5df0436db855_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第十九条　电梯有下列情形之一，电梯使用单位可以委托电梯制造单位或者电梯检验、检测机构进行安全评估：
（一）因电梯故障导致人员伤亡的；
（二）受水浸、火灾、地震等灾害影响的；
（三）故障频率高，电梯使用单位认为需要安全评估的；
（四）其他需要进行安全评估的。
任一情形 · 「电梯有下列情形之一，电梯使用单位可以委托电梯制造单位或者电梯检验、检测机构进行安全评估：」
-/
def check_5df0436db855_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5df0436db855_19 (x1 x2 x3 x4 : Bool) :
    check_5df0436db855_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5df0436db855_19, and_assoc]
example : (check_5df0436db855_19 false false false false, check_5df0436db855_19 false false false true, check_5df0436db855_19 true false false false) =
    (false, true, true) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第二十条　电梯安全评估机构应当按照安全评估规则作出客观、公正、明确的评估结论，对评估结论的真实性、完整性负责，并于评估结论作出之日起五日内，向负责登记的特种设备安全监督管理部门提交评估信息。
住宅小区电梯经安全评估后，电梯使用单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
电梯使用单位应当根据评估结论对电梯进行相应的更新、改造、修理，并办理变更使用登记后，方可使用。
日数余量 · 「五日内」
-/
def check_5df0436db855_20 := remaining .day 5
theorem rule_5df0436db855_20 (used : Nat) :
    (∃ r : Int, check_5df0436db855_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5df0436db855_20 .day 4, check_5df0436db855_20 .day 5, check_5df0436db855_20 .day 6, check_5df0436db855_20 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第二十三条　在电梯安全检验合格有效期内变更电梯维护保养单位的，电梯使用单位应当在合同生效后十五日内，持合同原件到特种设备安全监督管理部门办理信息变更手续。
电梯制造、安装、改造、修理单位在本市行政区域内从事电梯维护保养业务的，应当向市特种设备安全监督管理部门备案，并在本市设置固定办公场所和配备相应资格的作业人员。
市特种设备安全监督管理部门应当向社会公开已备案的电梯维护保养单位的相关信息。
日数余量 · 「十五日内」
-/
def check_5df0436db855_23 := remaining .day 15
theorem rule_5df0436db855_23 (used : Nat) :
    (∃ r : Int, check_5df0436db855_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5df0436db855_23 .day 14, check_5df0436db855_23 .day 15, check_5df0436db855_23 .day 16, check_5df0436db855_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第三十二条　电梯使用单位对电梯检验结果有异议的，可以在收到电梯检验报告之日起十五个工作日内以书面形式向电梯检验机构提出，电梯检验机构应当在十五个工作日内向电梯使用单位作出书面答复。
电梯使用单位对电梯检验机构的书面答复有异议的，可以自收到书面答复之日起十五个工作日内，以书面形式向市特种设备安全监督管理部门提出，市特种设备安全监督管理部门应当在十日内组织复检并作出书面答复。
工作日数余量 · 「自收到书面答复之日起十五个工作日内」
-/
def check_5df0436db855_32 := remaining .workday 15
theorem rule_5df0436db855_32 (used : Nat) :
    (∃ r : Int, check_5df0436db855_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_5df0436db855_32 .workday 14, check_5df0436db855_32 .workday 15, check_5df0436db855_32 .workday 16, check_5df0436db855_32 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第四十条　电梯制造、安装、改造、修理、维护保养单位违反本条例第五条规定，委派未取得相应资格的人员从事电梯安装、改造、修理、维护保养作业的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停产停业整顿，并处一万元以上五万元以下罚款。
电梯检验、检测机构及其检验、检测人员违反本条例第五条规定，委派未取得相应资格的人员从事检验、检测的，由特种设备安全监督管理部门责令改正，对机构处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款；情节严重的，吊销机构资质和有关人员的资格。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5df0436db855_40 := inBand 1000000 5000000
theorem rule_5df0436db855_40 (fen : Nat) :
    check_5df0436db855_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5df0436db855_40 999999, check_5df0436db855_40 1000000, check_5df0436db855_40 5000000, check_5df0436db855_40 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第四十一条　电梯制造单位违反本条例第八条第一项、第二项、第三项规定的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
违反本条例第八条第四项规定，明知电梯存在同一性缺陷，未立即停止生产并召回的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停产，处五万元以上五十万元以下罚款；情节严重的，吊销生产许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5df0436db855_41 := inBand 1000000 5000000
theorem rule_5df0436db855_41 (fen : Nat) :
    check_5df0436db855_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5df0436db855_41 999999, check_5df0436db855_41 1000000, check_5df0436db855_41 5000000, check_5df0436db855_41 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第四十三条　电梯改造单位违反本条例第十二条第二款规定，在电梯改造完成后未更换产品铭牌，标明本单位名称、改造日期、改造资质证件编号等相关信息的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5df0436db855_43 := inBand 1000000 3000000
theorem rule_5df0436db855_43 (fen : Nat) :
    check_5df0436db855_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5df0436db855_43 999999, check_5df0436db855_43 1000000, check_5df0436db855_43 3000000, check_5df0436db855_43 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第四十四条　电梯安装、改造、修理、维护保养单位违反本条例第十二条第三款、第二十二条第二款规定，将相关业务转包、分包的，由特种设备安全监督管理部门责令改正，没收违法所得，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5df0436db855_44 := inBand 2000000 10000000
theorem rule_5df0436db855_44 (fen : Nat) :
    check_5df0436db855_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5df0436db855_44 1999999, check_5df0436db855_44 2000000, check_5df0436db855_44 10000000, check_5df0436db855_44 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第四十五条　电梯使用单位违反本条例第二十一条规定，有下列情形之一，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；情节严重的，责令停止使用有关设备：
（一）未建立、执行电梯安全运行管理制度的；
（二）未长期保存电梯安全技术档案的；
（三）电梯紧急报警装置和紧急呼救系统不能够正常使用的；
（四）发生乘客被困故障时，未迅速采取救援措施，并按照规定及时报告的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5df0436db855_45 := inBand 1000000 3000000
theorem rule_5df0436db855_45 (fen : Nat) :
    check_5df0436db855_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5df0436db855_45 999999, check_5df0436db855_45 1000000, check_5df0436db855_45 3000000, check_5df0436db855_45 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第四十六条　电梯使用单位违反本条例第二十二条第一款规定，委托未取得相应许可的单位维护保养电梯的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用有关设备，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5df0436db855_46 := inBand 1000000 5000000
theorem rule_5df0436db855_46 (fen : Nat) :
    check_5df0436db855_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5df0436db855_46 999999, check_5df0436db855_46 1000000, check_5df0436db855_46 5000000, check_5df0436db855_46 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第四十七条　电梯使用单位违反本条例第二十三条第一款规定，变更电梯维护保养单位而未办理信息变更手续的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
电梯维护保养单位违反本条例第二十三条第二款规定，未在本市设置固定办公场所、配备相应资格的作业人员的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停产停业整顿，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5df0436db855_47 := inBand 1000000 3000000
theorem rule_5df0436db855_47 (fen : Nat) :
    check_5df0436db855_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5df0436db855_47 999999, check_5df0436db855_47 1000000, check_5df0436db855_47 3000000, check_5df0436db855_47 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第四十九条　电梯制造单位或者维护保养单位违反本条例第二十七条规定，在电梯中设置技术障碍影响电梯正常运行的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5df0436db855_49 := inBand 1000000 5000000
theorem rule_5df0436db855_49 (fen : Nat) :
    check_5df0436db855_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5df0436db855_49 999999, check_5df0436db855_49 1000000, check_5df0436db855_49 5000000, check_5df0436db855_49 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第五十条　电梯检验机构违反本条例第三十一条规定，未按照规定期限安排检验、出具报告的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5df0436db855_50 := inBand 1000000 5000000
theorem rule_5df0436db855_50 (fen : Nat) :
    check_5df0436db855_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5df0436db855_50 999999, check_5df0436db855_50 1000000, check_5df0436db855_50 5000000, check_5df0436db855_50 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文
第五十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a94ebaa7eec6_54 := reached 20240101
theorem rule_a94ebaa7eec6_54 (d : Nat) (h : check_a94ebaa7eec6_54 d) (later : Nat) (le : d ≤ later) :
    check_a94ebaa7eec6_54 later := reached_later h le
example : ¬ check_a94ebaa7eec6_54 20231231 ∧ check_a94ebaa7eec6_54 20240101 := by
  unfold check_a94ebaa7eec6_54 reached
  decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第十三条　计划用水户确因生产经营发展需要，可以申请增加年度用水计划。
水行政主管部门应当按照本条例第十二条规定，在接到申请之日起十个工作日内下达。对用水量高于行业用水定额的，不得增加用水计划。
工作日数余量 · 「十个工作日内」
-/
def check_0ff0dd7d5023_13 := remaining .workday 10
theorem rule_0ff0dd7d5023_13 (used : Nat) :
    (∃ r : Int, check_0ff0dd7d5023_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_0ff0dd7d5023_13 .workday 9, check_0ff0dd7d5023_13 .workday 10, check_0ff0dd7d5023_13 .workday 11, check_0ff0dd7d5023_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第三十七条　水行政主管部门及其工作人员在节约用水管理工作中，有下列行为之一的，依法给予处分：
（一）未按规定下达用水计划；
（二）未依法征收加价水费；
（三）发现用水违法行为不予查处；
（四）未依法履行节约用水技术指导、服务职责；
（五）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「水行政主管部门及其工作人员在节约用水管理工作中，有下列行为之一的，依法给予处分：」
-/
def check_0ff0dd7d5023_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0ff0dd7d5023_37 (x1 x2 x3 x4 x5 : Bool) :
    check_0ff0dd7d5023_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0ff0dd7d5023_37, and_assoc]
example : (check_0ff0dd7d5023_37 false false false false false, check_0ff0dd7d5023_37 false false false false true, check_0ff0dd7d5023_37 true false false false false) =
    (false, true, true) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第三十八条　有下列行为之一的，由水行政主管部门责令限期改正，给予警告；逾期未改正的，处二千元以上二万元以下罚款：
（一）违反本条例第十八条第二款规定，供水企业未按月向水行政主管部门报送居民生活用水总量和非居民用水户的用水情况统计资料的；
（二）违反本条例第十八条第三款、第十九条规定，故意提供虚假资料的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0ff0dd7d5023_38 := inBand 200000 2000000
theorem rule_0ff0dd7d5023_38 (fen : Nat) :
    check_0ff0dd7d5023_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0ff0dd7d5023_38 199999, check_0ff0dd7d5023_38 200000, check_0ff0dd7d5023_38 2000000, check_0ff0dd7d5023_38 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第三十九条　违反本条例第二十二条第二款规定，建设项目的节水设施未建成或者未达到国家规定的要求，擅自投入使用的，由水行政主管部门责令停止使用，限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0ff0dd7d5023_39 := inBand 5000000 10000000
theorem rule_0ff0dd7d5023_39 (fen : Nat) :
    check_0ff0dd7d5023_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0ff0dd7d5023_39 4999999, check_0ff0dd7d5023_39 5000000, check_0ff0dd7d5023_39 10000000, check_0ff0dd7d5023_39 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第四十条　违反本条例第二十四条规定，用水单位未循环利用或者回收利用工业间接冷却水、冷凝水的，由水行政主管部门责令限期改正，处一万元以上五万元以下罚款；逾期未改正的，削减用水计划。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0ff0dd7d5023_40 := inBand 1000000 5000000
theorem rule_0ff0dd7d5023_40 (fen : Nat) :
    check_0ff0dd7d5023_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0ff0dd7d5023_40 999999, check_0ff0dd7d5023_40 1000000, check_0ff0dd7d5023_40 5000000, check_0ff0dd7d5023_40 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第四十一条　违反本条例第二十七条第三款规定，违法侵占、毁损农业节水灌溉设施的，由水行政主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0ff0dd7d5023_41 := inBand 1000000 5000000
theorem rule_0ff0dd7d5023_41 (fen : Nat) :
    check_0ff0dd7d5023_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0ff0dd7d5023_41 999999, check_0ff0dd7d5023_41 1000000, check_0ff0dd7d5023_41 5000000, check_0ff0dd7d5023_41 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第四十二条　违反本条例第三十五条规定，再生水经营单位擅自停止供水的，由水行政主管部门责令限期改正，并可以处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_0ff0dd7d5023_42 := inBand 3000000 10000000
theorem rule_0ff0dd7d5023_42 (fen : Nat) :
    check_0ff0dd7d5023_42 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_0ff0dd7d5023_42 2999999, check_0ff0dd7d5023_42 3000000, check_0ff0dd7d5023_42 10000000, check_0ff0dd7d5023_42 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第四十三条　违反本条例第三十六条第一款规定，擅自将再生水管道与公共供水管道连接的，由水行政主管部门责令改正，并处五万元以上十万元以下罚款；造成损失的，赔偿损失。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0ff0dd7d5023_43 := inBand 5000000 10000000
theorem rule_0ff0dd7d5023_43 (fen : Nat) :
    check_0ff0dd7d5023_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0ff0dd7d5023_43 4999999, check_0ff0dd7d5023_43 5000000, check_0ff0dd7d5023_43 10000000, check_0ff0dd7d5023_43 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文
第十八条　具体行政行为有下列情形之一的，政府法制工作机构应当提出限期改正的意见，逾期不改正的，报请本级人民政府予以变更、撤销：
（一）主要事实不清、证据不足的；
（二）适用法律依据错误的；
（三）违反法定程序的；
（四）超越或者滥用职权的；
（五）具体行政行为明显不当的。
任一情形 · 「具体行政行为有下列情形之一的，政府法制工作机构应当提出限期改正的意见，逾期不改正的，报请本级人民政府予以变更、撤销：」
-/
def check_e3947e19bafc_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e3947e19bafc_18 (x1 x2 x3 x4 x5 : Bool) :
    check_e3947e19bafc_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e3947e19bafc_18, and_assoc]
example : (check_e3947e19bafc_18 false false false false false, check_e3947e19bafc_18 false false false false true, check_e3947e19bafc_18 true false false false false) =
    (false, true, true) := by decide

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文
第二十六条　政府法制工作机构和部门法制工作机构及其工作人员在行政执法监督工作中有下列行为之一的，依法追究行政责任：
（一）不履行或者不正确履行行政执法监督职责造成严重后果的；
（二）利用行政执法监督职权谋取私利的；
（三）有其他失职渎职行为的。
任一情形 · 「政府法制工作机构和部门法制工作机构及其工作人员在行政执法监督工作中有下列行为之一的，依法追究行政责任：」
-/
def check_e3947e19bafc_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e3947e19bafc_26 (x1 x2 x3 : Bool) :
    check_e3947e19bafc_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e3947e19bafc_26, and_assoc]
example : (check_e3947e19bafc_26 false false false, check_e3947e19bafc_26 false false true, check_e3947e19bafc_26 true false false) =
    (false, true, true) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第二十二条　在轨道交通控制保护区内进行本条例第二十一条规定的建设（作业）活动，依法需要行政许可的，相关行政许可机关应当在作出行政许可决定前征求轨道交通经营单位的意见，轨道交通经营单位应当在收到征求意见之日起五个工作日内作出答复。
工作日数余量 · 「五个工作日内」
-/
def check_9394495c249c_22 := remaining .workday 5
theorem rule_9394495c249c_22 (used : Nat) :
    (∃ r : Int, check_9394495c249c_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9394495c249c_22 .workday 4, check_9394495c249c_22 .workday 5, check_9394495c249c_22 .workday 6, check_9394495c249c_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第三十七条　禁止下列损害轨道交通设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、管线、护栏护网等设施；
（二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等系统；
（三）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（四）损坏、移动、遮盖安全标志、监测设施以及安全防护设备；
（五）损坏、冒用轨道交通标识、标志；
（六）其他损害轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列损害轨道交通设施设备安全的行为：」
-/
def check_9394495c249c_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9394495c249c_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9394495c249c_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9394495c249c_37, and_assoc]
example : (check_9394495c249c_37 false false false false false false, check_9394495c249c_37 false false false false false true, check_9394495c249c_37 true false false false false false) =
    (false, true, true) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第三十八条　禁止下列危害或者可能危害轨道交通运营安全的行为：
（一）在轨道上放置、丢弃障碍物或者向轨道线路、车辆投掷物品；
（二）非法拦截列车；
（三）强行上下车；
（四）擅自进入隧道、轨道或者其他禁入区域；
（五）攀爬或者跨越围栏、护栏、护网、站台门等；
（六）擅自操作有警示标志的按钮和开关装置，在非紧急状态下动用紧急或者安全装置；
（七）在轨道交通车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（八）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（九）携带管制刀具、易燃、易爆、有毒和有放射性、腐蚀性以及其他可能危及人身和财产安全的危险物品进站、乘车；
（十）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（十一）在地面线路或者高架线路两侧各一百米范围内升放风筝、气球等低空飘浮物体和无人机等低空飞行器；
（十二）其他影响运营安全的行为。
禁止行为 · 「禁止下列危害或者可能危害轨道交通运营安全的行为：」
-/
def check_9394495c249c_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_9394495c249c_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_9394495c249c_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_9394495c249c_38, and_assoc]
example : (check_9394495c249c_38 false false false false false false false false false false false false, check_9394495c249c_38 false false false false false false false false false false false true, check_9394495c249c_38 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第四十九条　违反本条例第二十一条第二款规定，建设（作业）单位或者个人未按照要求委托有相关资质的单位进行安全评估的，或者经安全评估可能危及轨道交通安全仍擅自施工的，由住房和城乡建设等有关主管部门责令改正，处三万元以上十万元以下罚款；逾期未改正的，处十万元以上三十万元以下罚款，并对单位直接负责的主管人员和其他直接责任人员处二千元以上一万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_9394495c249c_49 := inBand 3000000 10000000
theorem rule_9394495c249c_49 (fen : Nat) :
    check_9394495c249c_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_9394495c249c_49 2999999, check_9394495c249c_49 3000000, check_9394495c249c_49 10000000, check_9394495c249c_49 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第五十条　轨道交通经营单位违反本条例第二十四条、第二十八条、第二十九条、第三十条、第四十三条、第四十四条、第四十六条规定，有下列行为之一的，由市交通运输主管部门责令改正，处五千元以上三万元以下罚款，并可以对其主要负责人处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）未对轨道交通控制保护区进行日常巡查；
（二）未按照轨道交通服务规范提供服务；
（三）未对轨道交通设施进行维护、保养和定期检查；
（四）未依法处理乘客投诉；
（五）未按照本条例规定提供信息服务；
（六）列车运行图未报市交通运输主管部门备案；
（七）未制定突发事件应急预案或者未组织演练；
（八）未按照有关规定完善风险分级管控和隐患排查治理预防制度；
（九）未建立风险数据库和隐患排查手册；
（十）采取封站、暂停运营等措施未向市交通运输主管部门报告；
（十一）在客流量激增时，未采取相应措施组织疏散客流。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9394495c249c_50 := inBand 500000 3000000
theorem rule_9394495c249c_50 (fen : Nat) :
    check_9394495c249c_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9394495c249c_50 499999, check_9394495c249c_50 500000, check_9394495c249c_50 3000000, check_9394495c249c_50 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第五十二条　违反本条例第三十八条规定，轨道交通经营单位有权予以制止，由市交通运输主管部门责令改正，可以对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款；情节严重的，对个人处一千元以上五千元以下罚款，对单位处一万元以上三万元以下罚款；造成损失的，依法承担民事责任；违反治安管理规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9394495c249c_52 := inBand 20000 100000
theorem rule_9394495c249c_52 (fen : Nat) :
    check_9394495c249c_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9394495c249c_52 19999, check_9394495c249c_52 20000, check_9394495c249c_52 100000, check_9394495c249c_52 100001) =
    (false, true, true, false) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第五十四条　违反本条例第四十条规定，使用高架线路桥下的空间可能危害轨道交通运营安全，或者地面、高架线路沿线建（构）筑物或者植物妨碍行车瞭望、侵入轨道交通线路限界的，由市交通运输主管部门责令相关责任人和单位限期改正、消除影响；逾期未改正的，可以对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款；情节严重的，对个人处一千元以上五千元以下罚款，对单位处一万元以上三万元以下罚款；造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9394495c249c_54 := inBand 20000 100000
theorem rule_9394495c249c_54 (fen : Nat) :
    check_9394495c249c_54 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9394495c249c_54 19999, check_9394495c249c_54 20000, check_9394495c249c_54 100000, check_9394495c249c_54 100001) =
    (false, true, true, false) := by decide

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文
第三十九条　违反本条例第十七条第一款第六项规定，在骆马湖湖区内设置住家船的，由相关县级人民政府指定的部门责令限期拖离或者拆除，逾期不拖离的，予以拖离；不能拖离或者逾期不拆除的，代为拆除，所需费用由违法者承担，可以处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1933e621584d_39 := inBand 500000 2000000
theorem rule_1933e621584d_39 (fen : Nat) :
    check_1933e621584d_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1933e621584d_39 499999, check_1933e621584d_39 500000, check_1933e621584d_39 2000000, check_1933e621584d_39 2000001) =
    (false, true, true, false) := by decide

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文
第四十条　违反本条例第十七条第一款第六项规定，在骆马湖湖区内设置水上餐饮设施的，由相关县级人民政府指定的部门责令限期拖离或者拆除，逾期不拖离的，予以拖离；不能拖离或者逾期不拆除的，代为拆除，所需费用由违法者承担，可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_1933e621584d_40 := inBand 2000000 10000000
theorem rule_1933e621584d_40 (fen : Nat) :
    check_1933e621584d_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1933e621584d_40 1999999, check_1933e621584d_40 2000000, check_1933e621584d_40 10000000, check_1933e621584d_40 10000001) =
    (false, true, true, false) := by decide

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文
第二十条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_7d45c635e10f_20 := reached 20240201
theorem rule_7d45c635e10f_20 (d : Nat) (h : check_7d45c635e10f_20 d) (later : Nat) (le : d ≤ later) :
    check_7d45c635e10f_20 later := reached_later h le
example : ¬ check_7d45c635e10f_20 20240131 ∧ check_7d45c635e10f_20 20240201 := by
  unfold check_7d45c635e10f_20 reached
  decide

end LocalLaw.Supplement
