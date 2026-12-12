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

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文
第九条　违反本规定第二条第一款第一项至第三项，未取得海砂采矿权和海域使用权开采海砂，或者未按照许可的地点和范围、开采总量、开采期限等开采海砂，或者以清淤、疏浚等海洋、海岸工程名义违法开采海砂的，由自然资源、海洋等主管部门按照各自职责责令停止采挖活动，扣押违法作业工具，没收违法所得，并处一万元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款；情节特别严重的，并处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本规定第二条第二款，运输、销售、使用、储存非法开采的海砂的，由自然资源、住房城乡建设、交通运输、市场监督管理、海洋等主管部门按照各自职责，扣押违法作业工具，没收违法所得，并处一万元以上十万元以下罚款；情节轻微的，责令改正，可以并处一千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_95a4e6def065_9 := inBand 1000000 5000000
theorem rule_95a4e6def065_9 (fen : Nat) :
    check_95a4e6def065_9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_95a4e6def065_9 999999, check_95a4e6def065_9 1000000, check_95a4e6def065_9 5000000, check_95a4e6def065_9 5000001) =
    (false, true, true, false) := by decide

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文
第十条　违反本规定第五条第一款，开采海砂的单位和个人未按照要求做好台账记录，或者在销售海砂时未提供海砂来源证明的，由自然资源、海洋等主管部门按照各自职责责令限期改正，并处五千元以上五万元以下罚款。
违反本规定第五条第二款，销售海砂的单位和个人以及生产销售预拌混凝土、预拌砂浆和现场搅拌混凝土等企业未按照要求做好台账记录，或者销售、使用无海砂来源证明的海砂的，由住房城乡建设、交通运输、市场监督管理等主管部门按照各自职责责令限期改正，并处五千元以上五万元以下罚款；情节轻微的，责令限期改正，予以警告，可以并处五千元以下罚款。
违反本规定第五条第三款，单位和个人伪造、变造或者以买卖、出租、出借等方式非法转让海砂来源证明的，由自然资源、住房城乡建设、交通运输、市场监督管理、海洋等主管部门按照各自职责责令限期改正，予以警告，可以并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_95a4e6def065_10 := inBand 300000 3000000
theorem rule_95a4e6def065_10 (fen : Nat) :
    check_95a4e6def065_10 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_95a4e6def065_10 299999, check_95a4e6def065_10 300000, check_95a4e6def065_10 3000000, check_95a4e6def065_10 3000001) =
    (false, true, true, false) := by decide

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文
第二十条　本规定自2024年7月8日起施行。
施行日 · 「本规定自2024年7月8日起施行。」
-/
def check_cad716ad2233_20 := reached 20240708
theorem rule_cad716ad2233_20 (d : Nat) (h : check_cad716ad2233_20 d) (later : Nat) (le : d ≤ later) :
    check_cad716ad2233_20 later := reached_later h le
example : ¬ check_cad716ad2233_20 20240707 ∧ check_cad716ad2233_20 20240708 := by
  unfold check_cad716ad2233_20 reached
  decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第二十条　申请公共汽车线路运营权应当符合下列条件：
（一）具有企业法人营业执照；
（二）具有承担相应经营风险能力的注册资本；
（三）具有符合运营线路要求的运营车辆或者提供保证符合国家有关标准和规定车辆的承诺书；
（四）具有合理可行、符合安全运营要求的线路运营方案；
（五）具有健全的经营服务管理制度、安全生产管理制度和服务质量保障制度；
（六）具有与经营规模相适应的停车、保养和维修场地；
（七）具有相应的管理人员和与运营业务相适应的从业人员；
（八）法律法规规定的其他条件。
全部条件 · 「申请公共汽车线路运营权应当符合下列条件：」
-/
def check_3ef4a50c3a1c_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_3ef4a50c3a1c_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3ef4a50c3a1c_20 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_3ef4a50c3a1c_20, and_assoc]
example : (check_3ef4a50c3a1c_20 true true true true true true true true, check_3ef4a50c3a1c_20 true true true true true true true false, check_3ef4a50c3a1c_20 false true true true true true true true) =
    (true, false, false) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第二十四条　公共汽车线路运营权期限届满，运营企业如需延续线路运营权的，应当在期限届满六个月前书面向交通运输主管部门提出申请。
交通运输主管部门应当在受理申请之日起六十日内，对该运营企业的运营资质、运营期间的运营状况和服务质量等进行评价，并根据评价结果作出是否予以延续的决定。
交通运输主管部门评价合格的，应当作出予以延续的决定，并与该运营企业重新签订线路特许经营协议；评价不合格的，应当作出不予延续的决定，并书面告知理由。
日数余量 · 「六十日内」
-/
def check_3ef4a50c3a1c_24 := remaining .day 60
theorem rule_3ef4a50c3a1c_24 (used : Nat) :
    (∃ r : Int, check_3ef4a50c3a1c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_3ef4a50c3a1c_24 .day 59, check_3ef4a50c3a1c_24 .day 60, check_3ef4a50c3a1c_24 .day 61, check_3ef4a50c3a1c_24 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第三十七条　交通运输主管部门和运营企业应当建立公共汽车客运服务投诉受理制度，公布投诉渠道，接受社会公众投诉，并对投诉人的个人信息予以保密。
投诉人采取实名投诉的，交通运输主管部门、运营企业接受投诉后，应当在受理之日起七个工作日内将处理结果告知投诉人；情况复杂的，应当在受理之日起十五个工作日内将处理结果告知投诉人。
工作日数余量 · 「七个工作日内」
-/
def check_3ef4a50c3a1c_37 := remaining .workday 7
theorem rule_3ef4a50c3a1c_37 (used : Nat) :
    (∃ r : Int, check_3ef4a50c3a1c_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_3ef4a50c3a1c_37 .workday 6, check_3ef4a50c3a1c_37 .workday 7, check_3ef4a50c3a1c_37 .workday 8, check_3ef4a50c3a1c_37 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第四十条　违反本条例规定，未取得线路运营权、未按照要求与交通运输主管部门签订线路特许经营协议，擅自从事公共汽车客运线路运营的，由交通运输主管部门责令停止经营，并处二万元以上三万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_3ef4a50c3a1c_40 := inBand 2000000 3000000
theorem rule_3ef4a50c3a1c_40 (fen : Nat) :
    check_3ef4a50c3a1c_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_3ef4a50c3a1c_40 1999999, check_3ef4a50c3a1c_40 2000000, check_3ef4a50c3a1c_40 3000000, check_3ef4a50c3a1c_40 3000001) =
    (false, true, true, false) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第四十一条　运营企业违反本条例第二十六条第三项至第七项规定，有下列行为之一的，由交通运输主管部门责令改正，并处二千元以上一万元以下罚款：
（一）未对驾驶员、乘务员等从业人员进行职业道德、安全管理、应急处置等方面培训和考核的；
（二）未定期对公共汽车客运车辆及其安全设施设备进行检测、维护、更新的；
（三）强迫驾驶员、乘务员、调度员等从业人员违章作业的；
（四）擅自将公共汽车客运车辆用于非公共汽车客运运营的；
（五）擅自调整运营线路、站点、时间和班次的。
任一情形 · 「运营企业违反本条例第二十六条第三项至第七项规定，有下列行为之一的，由交通运输主管部门责令改正，并处二千元以上一万元以下罚款：」
-/
def check_3ef4a50c3a1c_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3ef4a50c3a1c_41 (x1 x2 x3 x4 x5 : Bool) :
    check_3ef4a50c3a1c_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3ef4a50c3a1c_41, and_assoc]
example : (check_3ef4a50c3a1c_41 false false false false false, check_3ef4a50c3a1c_41 false false false false true, check_3ef4a50c3a1c_41 true false false false false) =
    (false, true, true) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第四十二条　运营企业违反本条例第二十六条第八项、第九项规定，擅自停运、罢运，或者擅自转让、出租或者以承包、挂靠等方式变相转让、出租线路运营权的，由交通运输主管部门责令限期改正，并处一万元以上三万元以下罚款；有违法所得的，没收违法所得。
有前款规定情形之一，严重影响社会公共利益，或者经责令限期改正而拒不改正的，交通运输主管部门可以终止其线路运营权。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3ef4a50c3a1c_42 := inBand 1000000 3000000
theorem rule_3ef4a50c3a1c_42 (fen : Nat) :
    check_3ef4a50c3a1c_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3ef4a50c3a1c_42 999999, check_3ef4a50c3a1c_42 1000000, check_3ef4a50c3a1c_42 3000000, check_3ef4a50c3a1c_42 3000001) =
    (false, true, true, false) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第四十三条　运营企业违反本条例第二十七条规定，投放公共汽车客运车辆不符合要求的，由交通运输主管部门责令限期改正，逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3ef4a50c3a1c_43 := inBand 200000 1000000
theorem rule_3ef4a50c3a1c_43 (fen : Nat) :
    check_3ef4a50c3a1c_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3ef4a50c3a1c_43 199999, check_3ef4a50c3a1c_43 200000, check_3ef4a50c3a1c_43 1000000, check_3ef4a50c3a1c_43 1000001) =
    (false, true, true, false) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第四十四条　从事公共汽车客运的驾驶员、乘务员违反本条例第二十八条第一款规定，有下列行为之一的，由交通运输主管部门责令改正，并对运营企业处每次二百元罚款：
（一）未佩戴运营企业统一标志的；
（二）运营中有吸烟、闲聊、使用手机等妨碍安全驾驶行为的；
（三）拒载乘客、中途甩客、滞站揽客、到站不停、站外上下乘客的。
任一情形 · 「从事公共汽车客运的驾驶员、乘务员违反本条例第二十八条第一款规定，有下列行为之一的，由交通运输主管部门责令改正，并对运营企业处每次二百元罚款：」
-/
def check_3ef4a50c3a1c_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3ef4a50c3a1c_44 (x1 x2 x3 : Bool) :
    check_3ef4a50c3a1c_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3ef4a50c3a1c_44, and_assoc]
example : (check_3ef4a50c3a1c_44 false false false, check_3ef4a50c3a1c_44 false false true, check_3ef4a50c3a1c_44 true false false) =
    (false, true, true) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第四十六条　运营企业违反本条例第三十一条规定，设置车身广告覆盖车辆运营标志或者妨碍行车安全的，由交通运输主管部门责令改正，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3ef4a50c3a1c_46 := inBand 100000 500000
theorem rule_3ef4a50c3a1c_46 (fen : Nat) :
    check_3ef4a50c3a1c_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3ef4a50c3a1c_46 99999, check_3ef4a50c3a1c_46 100000, check_3ef4a50c3a1c_46 500000, check_3ef4a50c3a1c_46 500001) =
    (false, true, true, false) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第九条　重点管理区实行养犬准养登记制度。养犬人应当自取得犬只狂犬病免疫证明之日起十五日内到公安机关指定的养犬登记机构申请犬只准养登记，领取犬只准养证和犬只标识牌；不符合条件的，不予登记。
犬只准养证有效期为一年。期满需继续养犬的，养犬人应当在有效期届满十日前，持有效的犬只狂犬病免疫证明和犬只准养证申请办理延续登记。
养犬人、养犬地址发生变更或者所养犬只失踪、死亡的，养犬人应当自相关事项发生之日起十五日内申请办理变更或者注销登记。
日数余量 · 「自取得犬只狂犬病免疫证明之日起十五日内」
-/
def check_e51e5c80cafb_9 := remaining .day 15
theorem rule_e51e5c80cafb_9 (used : Nat) :
    (∃ r : Int, check_e51e5c80cafb_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e51e5c80cafb_9 .day 14, check_e51e5c80cafb_9 .day 15, check_e51e5c80cafb_9 .day 16, check_e51e5c80cafb_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第十三条　重点管理区内个人养犬的，每户不得超过二只，包括自养和寄养，残疾人等有特殊需要的除外。单位养犬数量由公安机关依照用途评估确定。犬只生育幼犬的，应当自幼犬出生之日起九十日内，将超过限养数量的犬只按照规定妥善处置。
重点管理区内禁止饲养、经营危险犬。危险犬的品种名录和大型犬的标准由市人民政府公安机关会同农业农村、城市管理综合执法等部门确定并向社会公布。
残疾人因导盲、导听、辅助等需要，可以在重点管理区内饲养大型服务犬，但是登记时应当提供残疾证明和犬只相关专业训练证明。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_e51e5c80cafb_13 := remaining .day 90
theorem rule_e51e5c80cafb_13 (used : Nat) :
    (∃ r : Int, check_e51e5c80cafb_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_e51e5c80cafb_13 .day 89, check_e51e5c80cafb_13 .day 90, check_e51e5c80cafb_13 .day 91, check_e51e5c80cafb_13 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第十七条　养犬人应当依法、文明养犬，不得有下列行为：
（一）在国家机关和医疗卫生、文化教育单位的办公、生产、教学、服务等场所，以及市、县（市、区）人民政府划定的其他禁止养犬场所饲养犬只或者从事犬只经营性活动；
（二）重点管理区内放任犬只自行出户；
（三）放任犬只干扰他人正常生活；
（四）放任犬只恐吓他人或者驱使犬只伤害他人；
（五）组织、参与斗犬活动；
（六）虐待、遗弃犬只；
（七）法律、法规规定的其他行为。
禁止行为 · 「养犬人应当依法、文明养犬，不得有下列行为：」
-/
def check_e51e5c80cafb_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e51e5c80cafb_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e51e5c80cafb_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e51e5c80cafb_17, and_assoc]
example : (check_e51e5c80cafb_17 false false false false false false false, check_e51e5c80cafb_17 false false false false false false true, check_e51e5c80cafb_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第二十四条　违反本规定，有下列行为之一的，由公安机关责令改正；拒不改正的，按照下列规定处罚：
（一）违反第九条第一款、第二款和第十二条规定，未依法办理犬只准养登记或者延续登记，或者外地犬只在本市重点管理区持续停留时间超过三十日未办理犬只准养登记的，按每只处三百元以上一千元以下罚款，可以并处没收犬只；
（二）违反第九条第三款规定，未依法办理变更登记的，按每只处二百元以上五百元以下罚款；
（三）违反第十三条第一款规定，在重点管理区饲养犬只超过限养数量的，每超养一只处五百元罚款，并处没收超养犬只；
（四）违反第十三条第二款和第十七条第一项规定，在重点管理区饲养、经营危险犬，或者在禁止养犬场所饲养犬只、从事犬只经营性活动的，按每只处一千元以上一万元以下罚款，并处没收犬只；
（五）违反第十七条第二项规定，在重点管理区内放任犬只自行出户的，按每只处一百元以上五百元以下罚款，可以并处没收犬只；
（六）违反第十八条第二款规定，非因疾病诊疗需要携带危险犬进入重点管理区，或者因疾病诊疗需要携带危险犬进入重点管理区未为犬只佩戴嘴套并使用犬绳（链）牵领或者装入犬笼（袋）的，处二百元以上二千元以下罚款，并处没收犬只。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_e51e5c80cafb_24 := inBand 30000 100000
theorem rule_e51e5c80cafb_24 (fen : Nat) :
    check_e51e5c80cafb_24 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_e51e5c80cafb_24 29999, check_e51e5c80cafb_24 30000, check_e51e5c80cafb_24 100000, check_e51e5c80cafb_24 100001) =
    (false, true, true, false) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第二十五条　违反本规定第十九条规定，携带犬只出户有下列情形之一的，由公安机关责令改正；拒不改正的，予以警告，或者处一百元以上五百元以下罚款；情节严重的，没收犬只：
（一）未使用犬绳（链）牵领或者未将犬只装入犬笼（袋）；
（二）未为犬只佩戴犬只标识牌，未为大型犬只佩戴嘴套；
（三）携带犬只乘坐电梯未收紧犬绳（链）或者未将犬只装入犬笼（袋）；
（四）未主动避让他人，未防止犬只攻击行为。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e51e5c80cafb_25 := inBand 10000 50000
theorem rule_e51e5c80cafb_25 (fen : Nat) :
    check_e51e5c80cafb_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e51e5c80cafb_25 9999, check_e51e5c80cafb_25 10000, check_e51e5c80cafb_25 50000, check_e51e5c80cafb_25 50001) =
    (false, true, true, false) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第二十六条　违反本规定第十九条第四项规定，未及时清理犬只排泄物的，由城市管理综合执法部门责令清除，处五十元罚款。
违反本规定第二十条第一款规定，在重点管理区内携带犬只进入禁止进入区域的，由城市管理综合执法部门责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e51e5c80cafb_26 := inBand 10000 50000
theorem rule_e51e5c80cafb_26 (fen : Nat) :
    check_e51e5c80cafb_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e51e5c80cafb_26 9999, check_e51e5c80cafb_26 10000, check_e51e5c80cafb_26 50000, check_e51e5c80cafb_26 50001) =
    (false, true, true, false) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第二十七条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_e51e5c80cafb_27 := reached 20250501
theorem rule_e51e5c80cafb_27 (d : Nat) (h : check_e51e5c80cafb_27 d) (later : Nat) (le : d ≤ later) :
    check_e51e5c80cafb_27 later := reached_later h le
example : ¬ check_e51e5c80cafb_27 20250430 ∧ check_e51e5c80cafb_27 20250501 := by
  unfold check_e51e5c80cafb_27 reached
  decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文
第十六条　开办农贸市场应当具备下列条件：
（一）符合农贸市场专项规划；
（二）有符合农贸市场建设规范的场所、设施；
（三）有相应的管理机构和人员；
（四）法律、法规规定的其他条件。
全部条件 · 「开办农贸市场应当具备下列条件：」
-/
def check_46ffe9ea3ee1_16 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_46ffe9ea3ee1_16 (x1 x2 x3 x4 : Bool) :
    check_46ffe9ea3ee1_16 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_46ffe9ea3ee1_16, and_assoc]
example : (check_46ffe9ea3ee1_16 true true true true, check_46ffe9ea3ee1_16 true true true false, check_46ffe9ea3ee1_16 false true true true) =
    (true, false, false) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文
第二十一条　农贸市场经营者应当遵守法律法规以及市场管理规定，对其经营的产品质量安全负责，在指定的地点或者区域从事经营活动，在经营场所的显著位置悬挂营业执照、备案凭证和其他证件。
农贸市场经营者不得有下列行为：
（一）乱摆、乱搭、乱盖，超出摊（店）界线经营；
（二）乱泼污水，乱丢、乱倒垃圾；
（三）使用非统一配置的计量器具，破坏计量器具准确度，短斤少两，拒绝消费者对商品计量复核的要求；
（四）掺杂使假，将不合理的包装物、捆绑物、容器等非商品本身的物品计入商品净含量；
（五）欺行霸市，强买强卖，哄抬价格或者串通操纵价格；
（六）销售法律、法规禁止交易的野生动植物及其制品。
禁止行为 · 「农贸市场经营者不得有下列行为：」
-/
def check_46ffe9ea3ee1_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_46ffe9ea3ee1_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_46ffe9ea3ee1_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_46ffe9ea3ee1_21, and_assoc]
example : (check_46ffe9ea3ee1_21 false false false false false false, check_46ffe9ea3ee1_21 false false false false false true, check_46ffe9ea3ee1_21 true false false false false false) =
    (false, true, true) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文
第二十八条　农贸市场开办者违反本条例第二十条第四项规定，未在市场显著位置设置公示栏，或者未公布农贸市场开办者基本信息、服务项目、收费标准、市场管理制度、食品安全检测结果、投诉举报电话等信息的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_46ffe9ea3ee1_28 := inBand 500000 3000000
theorem rule_46ffe9ea3ee1_28 (fen : Nat) :
    check_46ffe9ea3ee1_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_46ffe9ea3ee1_28 499999, check_46ffe9ea3ee1_28 500000, check_46ffe9ea3ee1_28 3000000, check_46ffe9ea3ee1_28 3000001) =
    (false, true, true, false) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文
第三十条　农贸市场开办者违反本条例第二十二条规定，活禽经营区域未与其他经营区域分开，或者未实行活禽存放区、宰杀区和售卖区相分离制度，或者宰杀区未与销售区实行物理隔离的，由农业农村部门责令改正，处三千元以上三万元以下罚款。
农贸市场活禽经营者违反本条例第二十二条规定，有下列情形之一的，由农业农村部门责令改正；拒不改正的，处三百元以上三千元以下罚款；情节严重的，责令停业整顿：
（一）未在经营地点公示活禽检疫合格证明；
（二）未按照农贸市场开办者要求实行活禽存放区、宰杀区和售卖区相分离制度；
（三）未定期对活禽存放、代宰、销售摊位等场所和笼具、代宰器具等用具进行清洗消毒；
（四）在场内进行活禽宰杀未对废弃物、污水等集中收集或者进行无害化处理。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_46ffe9ea3ee1_30 := inBand 300000 3000000
theorem rule_46ffe9ea3ee1_30 (fen : Nat) :
    check_46ffe9ea3ee1_30 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_46ffe9ea3ee1_30 299999, check_46ffe9ea3ee1_30 300000, check_46ffe9ea3ee1_30 3000000, check_46ffe9ea3ee1_30 3000001) =
    (false, true, true, false) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文
第三十三条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_46ffe9ea3ee1_33 := reached 20221101
theorem rule_46ffe9ea3ee1_33 (d : Nat) (h : check_46ffe9ea3ee1_33 d) (later : Nat) (le : d ≤ later) :
    check_46ffe9ea3ee1_33 later := reached_later h le
example : ¬ check_46ffe9ea3ee1_33 20221031 ∧ check_46ffe9ea3ee1_33 20221101 := by
  unfold check_46ffe9ea3ee1_33 reached
  decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第二十五条　城市步行绿道是供市民休闲散步、运动健身的专用道路。在城市步行绿道禁止下列行为：
（一）驾驶、骑行各种车辆；
（二）遛带宠物；
（三）燃放烟花爆竹；
（四）其他损坏、妨碍城市步行绿道正常使用的行为。
禁止行为 · 「在城市步行绿道禁止下列行为：」
-/
def check_4ea739918036_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4ea739918036_25 (x1 x2 x3 x4 : Bool) :
    check_4ea739918036_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4ea739918036_25, and_assoc]
example : (check_4ea739918036_25 false false false false, check_4ea739918036_25 false false false true, check_4ea739918036_25 true false false false) =
    (false, true, true) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第二十八条　禁止下列影响城市绿化容貌的行为：
（一）破坏、擅自占用城市绿地或者挤占公共场地垦殖；
（二）损坏、擅自移植城市树木；
（三）损坏花草、攀折树木；
（四）其他损坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列影响城市绿化容貌的行为：」
-/
def check_4ea739918036_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4ea739918036_28 (x1 x2 x3 x4 : Bool) :
    check_4ea739918036_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4ea739918036_28, and_assoc]
example : (check_4ea739918036_28 false false false false, check_4ea739918036_28 false false false true, check_4ea739918036_28 true false false false) =
    (false, true, true) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第三十一条　禁止下列影响市容和环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢口香糖残渣、瓜果皮核、纸屑、饮料罐（瓶）、食品包装物和烟蒂等废弃物；
（三）乱倒生活垃圾、污水，乱扔动物尸体；
（四）从建（构）筑物或者车辆上向外泼撒液体、抛掷废弃物；
（五）在城市道路、绿地、广场、垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（六）在街道、广场屠宰家禽家畜，加工肉类或者水产品；
（七）其他影响市容和环境卫生的行为。
禁止行为 · 「禁止下列影响市容和环境卫生的行为：」
-/
def check_4ea739918036_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4ea739918036_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4ea739918036_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4ea739918036_31, and_assoc]
example : (check_4ea739918036_31 false false false false false false false, check_4ea739918036_31 false false false false false false true, check_4ea739918036_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第四十二条　违反本条例第十四条规定，责任人不履行市容和环境卫生义务的，责令限期改正；逾期不改正的，对单位处二百元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_4ea739918036_42 := inBand 20000 200000
theorem rule_4ea739918036_42 (fen : Nat) :
    check_4ea739918036_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_4ea739918036_42 19999, check_4ea739918036_42 20000, check_4ea739918036_42 200000, check_4ea739918036_42 200001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第四十三条　违反本条例第十五条第一款规定，临街建（构）筑物的外立面出现破损或者污损未及时维修的，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
违反本条例第十五条第二款、第三款规定，在临街建（构）筑物的阳台、窗口及外墙堆放、吊挂有碍市容或者危害安全的物品，或者建筑物上的安全网、空调设施托架、公用通讯设备等设施不按照市容和环境卫生标准设置的，责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_4ea739918036_43 := inBand 20000 200000
theorem rule_4ea739918036_43 (fen : Nat) :
    check_4ea739918036_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_4ea739918036_43 19999, check_4ea739918036_43 20000, check_4ea739918036_43 200000, check_4ea739918036_43 200001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第四十四条　违反本条例第十六条第一款规定，未经批准在城市道路、广场等公共场地堆放物料、搭建建（构）筑物或者其他设施的，责令限期清理、拆除或者采取其他补救措施，并可以处占用面积每平方米二百元以上五百元以下罚款。
违反本条例第十六条第二款规定，经批准临时占用城市道路、公共场地举办文化、体育、公益或者商业活动，未设置临时环境卫生设施，在活动结束后不及时清除活动场地上的临时设施和废弃物的，对单位处五百元以上二千元以下罚款，对个人处二百元以上五百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4ea739918036_44 := inBand 50000 200000
theorem rule_4ea739918036_44 (fen : Nat) :
    check_4ea739918036_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4ea739918036_44 49999, check_4ea739918036_44 50000, check_4ea739918036_44 200000, check_4ea739918036_44 200001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第四十五条　违反本条例第十七条规定，城市景观照明出现污损、残缺、严重褪色、显示不完整或者其他影响市容的情形，所有权人或者管理者不及时清洁、维修或者更换的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_4ea739918036_45 := inBand 50000 100000
theorem rule_4ea739918036_45 (fen : Nat) :
    check_4ea739918036_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_4ea739918036_45 49999, check_4ea739918036_45 50000, check_4ea739918036_45 100000, check_4ea739918036_45 100001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第四十六条　违反本条例第十八条规定，户外广告设施出现外型污损、残缺、灯光显示不完整等影响市容的情形，未及时维修或者更换的，责令限期改正；逾期不改正的，经县级以上人民政府批准，依法予以拆除，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4ea739918036_46 := inBand 50000 500000
theorem rule_4ea739918036_46 (fen : Nat) :
    check_4ea739918036_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4ea739918036_46 49999, check_4ea739918036_46 50000, check_4ea739918036_46 500000, check_4ea739918036_46 500001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第四十七条　违反本条例第十九条第二款规定，擅自在公共场所散发、张贴、悬挂广告和宣传品，或者在建（构）筑物、杆线、灯箱、路牌等设施以及树木上乱张贴、乱涂写、乱刻画的，责令清除，处五十元以上五百元以下罚款，并没收广告或者宣传品；组织他人从事上述行为的，处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_4ea739918036_47 := inBand 5000 50000
theorem rule_4ea739918036_47 (fen : Nat) :
    check_4ea739918036_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_4ea739918036_47 4999, check_4ea739918036_47 5000, check_4ea739918036_47 50000, check_4ea739918036_47 50001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第四十八条　违反本条例第二十条第一款规定，在城市主要道路和重点区域的公共场所上空新建架空管线设施的，责令限期改正，处二千元以上二万元以下罚款；逾期不改正的，经县级以上人民政府批准，依法予以拆除。
违反本条例第二十条第二款规定，对因特殊原因无法埋地敷设的管线，未隐蔽设置并注有明显标识的，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4ea739918036_48 := inBand 200000 2000000
theorem rule_4ea739918036_48 (fen : Nat) :
    check_4ea739918036_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4ea739918036_48 199999, check_4ea739918036_48 200000, check_4ea739918036_48 2000000, check_4ea739918036_48 2000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十条　违反本条例第二十二条第一款规定，城市道路和其他公共场地上设置的窨井盖出现破损、移位或者缺失，所有权人或者管理者不及时采取设置警示标志、护栏等临时防护措施，未在二十四小时内予以更换、正位或者补缺的，责令限期改正，处五百元以上二千元以下罚款。
违反本条例第二十二条第二款规定，损坏、移动城市道路和其他公共场地上设置的窨井盖的，责令立即改正，处一千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4ea739918036_50 := inBand 50000 200000
theorem rule_4ea739918036_50 (fen : Nat) :
    check_4ea739918036_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4ea739918036_50 49999, check_4ea739918036_50 50000, check_4ea739918036_50 200000, check_4ea739918036_50 200001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十一条　违反本条例第二十三条第一款规定，城市道路和其他公共场所设置的各种管、线、杆、箱、亭、体育健身器械、城市雕塑等设施出现脏污、破损、移位或者缺失，所有权人或者管理者不及时清理、修复、更换或者重置的，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
违反本条例第二十三条第二款规定，在城市道路和其他公共场所设置的各种设施以及树木上吊挂、晾晒物品的，责令限期改正；逾期不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_4ea739918036_51 := inBand 20000 200000
theorem rule_4ea739918036_51 (fen : Nat) :
    check_4ea739918036_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_4ea739918036_51 19999, check_4ea739918036_51 20000, check_4ea739918036_51 200000, check_4ea739918036_51 200001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十二条　违反本条例第二十四条第一款规定，未经批准占用城市道路、桥梁、人行天桥、地下通道、广场、城市沿海沙滩以及其他公共场所从事摆摊、兜售等经营活动的，处五十元以上五百元以下罚款；劝阻无效的，可以扣押经营的物品和与违法行为有关的工具。
违反本条例第二十四条第二款规定，临街店铺经营者超出门（窗）经营、作业以及摆放广告牌、灯箱或者展示商品、堆放物品的，责令立即改正；拒不改正的，处二百元以上一千元以下罚款，并可以扣押摆放、展示、堆放的广告牌、灯箱、商品、物品和与违法行为有关的工具。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_4ea739918036_52 := inBand 5000 50000
theorem rule_4ea739918036_52 (fen : Nat) :
    check_4ea739918036_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_4ea739918036_52 4999, check_4ea739918036_52 5000, check_4ea739918036_52 50000, check_4ea739918036_52 50001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十三条　违反本条例第二十五条规定，在城市步行绿道驾驶、骑行各种车辆，或者遛带宠物，或者燃放烟花爆竹，或者实施其他损坏、妨碍城市步行绿道正常使用行为的，责令立即改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4ea739918036_53 := inBand 5000 20000
theorem rule_4ea739918036_53 (fen : Nat) :
    check_4ea739918036_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4ea739918036_53 4999, check_4ea739918036_53 5000, check_4ea739918036_53 20000, check_4ea739918036_53 20001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十四条　违反本条例第二十六条第一款规定，在未划定停车泊位的区域停放车辆的，道路车行道内由公安机关交通管理部门、其他的由市容和环境卫生行政主管部门对机动车处二百元罚款，对非机动车处二十元罚款。
违反本条例第二十六条第二款规定，擅自占用城市公共区域设置停车场或者擅自施划、撤销停车泊位的，处五百元以上二千元以下罚款；阻碍或者设置障碍影响停车泊位正常使用的，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4ea739918036_54 := inBand 50000 200000
theorem rule_4ea739918036_54 (fen : Nat) :
    check_4ea739918036_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4ea739918036_54 49999, check_4ea739918036_54 50000, check_4ea739918036_54 200000, check_4ea739918036_54 200001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十五条　违反本条例第二十七条规定，海域及沿海沙滩、河道、湖泊等城市公共水域不符合容貌要求的，责令限期改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4ea739918036_55 := inBand 50000 500000
theorem rule_4ea739918036_55 (fen : Nat) :
    check_4ea739918036_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4ea739918036_55 49999, check_4ea739918036_55 50000, check_4ea739918036_55 500000, check_4ea739918036_55 500001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十七条　违反本条例第三十一条第一项、第二项、第七项规定，随地吐痰、便溺、乱丢废弃物或者实施其他影响市容和环境卫生行为的，责令立即改正或者采取其他补救措施，并可以处五十元以上二百元以下罚款；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第三十一条第三项至第六项规定，乱倒生活垃圾、污水，乱扔动物尸体，或者从建（构）筑物、车辆上向外泼撒液体、抛掷废弃物，或者在城市道路、绿地、广场、垃圾收集容器内焚烧树叶、垃圾或者其他废弃物，或者在街道、广场屠宰家禽家畜，加工肉类或者水产品的，责令立即改正，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4ea739918036_57 := inBand 5000 20000
theorem rule_4ea739918036_57 (fen : Nat) :
    check_4ea739918036_57 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4ea739918036_57 4999, check_4ea739918036_57 5000, check_4ea739918036_57 20000, check_4ea739918036_57 20001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十八条　违反本条例第三十二条规定，商品交易市场的所有权人或者管理者不按照垃圾产生量设置垃圾收集容器，未做到每日清理的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_4ea739918036_58 := inBand 20000 200000
theorem rule_4ea739918036_58 (fen : Nat) :
    check_4ea739918036_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_4ea739918036_58 19999, check_4ea739918036_58 20000, check_4ea739918036_58 200000, check_4ea739918036_58 200001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第五十九条　违反本条例第三十三条第二款、第三款规定，早市、夜市以及其他便民摊点不定时定点经营并保持摊点场地整洁，收市时不将垃圾、污渍清理干净，或者临时饮食摊点未放置垃圾收集容器，未采取措施防止油污、污水污染地面的，责令立即改正，处五十元以上二百元以下罚款；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第三十三条第四款规定，在市、县（市、区）人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4ea739918036_59 := inBand 5000 20000
theorem rule_4ea739918036_59 (fen : Nat) :
    check_4ea739918036_59 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4ea739918036_59 4999, check_4ea739918036_59 5000, check_4ea739918036_59 20000, check_4ea739918036_59 20001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第六十条　违反本条例第三十四条第一款规定，餐饮服务提供者未将餐厨垃圾交由专门单位收集、运输的，责令限期改正；拒不改正的，处一千元以上一万元以下罚款。
违反本条例第三十四条第二款规定，餐饮服务提供者未建立餐厨垃圾收集处理情况台账，未记录餐厨垃圾每日产生数量、处理时间和收集单位的名称、地址、联系方式等信息，未保存至少二年的，责令限期改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_4ea739918036_60 := inBand 100000 1000000
theorem rule_4ea739918036_60 (fen : Nat) :
    check_4ea739918036_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4ea739918036_60 99999, check_4ea739918036_60 100000, check_4ea739918036_60 1000000, check_4ea739918036_60 1000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第六十一条　违反本条例第三十五条第二款规定，化粪池、储粪池不按照有关技术规范定期维护、疏通、清掏，或者不按照市容和环境卫生行政主管部门规定的地点、方式倾倒、清运和处置粪便，或者粪池堵塞、粪便外溢时不及时疏通、清除的，责令限期改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_4ea739918036_61 := inBand 100000 1000000
theorem rule_4ea739918036_61 (fen : Nat) :
    check_4ea739918036_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4ea739918036_61 99999, check_4ea739918036_61 100000, check_4ea739918036_61 1000000, check_4ea739918036_61 1000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第六十二条　违反本条例第三十六条规定，宠物在城市道路以及其他公共场所排泄粪便，饲养人或者管理人不立即清除的，责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4ea739918036_62 := inBand 5000 20000
theorem rule_4ea739918036_62 (fen : Nat) :
    check_4ea739918036_62 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4ea739918036_62 4999, check_4ea739918036_62 5000, check_4ea739918036_62 20000, check_4ea739918036_62 20001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第六十三条　违反本条例第三十八条规定，从事车辆清洗、维修等经营活动的单位和个人，未采取措施防止废水、废油等液态污染物影响市容和环境卫生，或者占用城市道路清洗车辆的，责令限期改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_4ea739918036_63 := inBand 20000 100000
theorem rule_4ea739918036_63 (fen : Nat) :
    check_4ea739918036_63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4ea739918036_63 19999, check_4ea739918036_63 20000, check_4ea739918036_63 100000, check_4ea739918036_63 100001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第六十四条　违反本条例第三十九条规定，在城市道路行驶的车辆，运载散体、流体物质时，未采取严实密封的防护设施，造成泄漏、遗撒，或者施工车辆的轮胎带泥行驶，污染城市道路的，可以扣押车辆，责令立即清除，并处污染道路面积每平方米十五元以上四十元以下罚款；当事人拒不清除或者不能清除的，可以依法代为清除，所需费用由当事人承担。
罚款区间 · 「十五元以上四十元以下罚款」
-/
def check_4ea739918036_64 := inBand 1500 4000
theorem rule_4ea739918036_64 (fen : Nat) :
    check_4ea739918036_64 fen = true ↔ 1500 ≤ fen ∧ fen - 1500 ≤ 2500 :=
  offset_iff 1500 4000 fen (by decide)
example : (check_4ea739918036_64 1499, check_4ea739918036_64 1500, check_4ea739918036_64 4000, check_4ea739918036_64 4001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第六十五条　违反本条例第四十条规定，维修、清疏排水管道、沟渠，栽培、修剪树木花卉，或者维修、更换路灯、电杆以及其他公共设施所产生的废弃物，作业单位不及时清理的，责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4ea739918036_65 := inBand 10000 50000
theorem rule_4ea739918036_65 (fen : Nat) :
    check_4ea739918036_65 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4ea739918036_65 9999, check_4ea739918036_65 10000, check_4ea739918036_65 50000, check_4ea739918036_65 50001) =
    (false, true, true, false) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第六十七条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_4ea739918036_67 := reached 20180101
theorem rule_4ea739918036_67 (d : Nat) (h : check_4ea739918036_67 d) (later : Nat) (le : d ≤ later) :
    check_4ea739918036_67 later := reached_later h le
example : ¬ check_4ea739918036_67 20171231 ∧ check_4ea739918036_67 20180101 := by
  unfold check_4ea739918036_67 reached
  decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第十六条　管线铺设、道路开挖、管道清污、绿化等市政工程施工产生的建筑垃圾，施工单位应当及时清运，最迟在工程完工后二十四小时内清运完毕。
拆除工程产生的建筑垃圾，施工单位应当在拆除作业全部完成后十五日内清运完毕。
因抢险、救灾等特殊情况施工产生的建筑垃圾，城市管理主管部门应当在险情、灾情消除后，督促责任单位及时清运。
日数余量 · 「十五日内」
-/
def check_896600d8b3fc_16 := remaining .day 15
theorem rule_896600d8b3fc_16 (used : Nat) :
    (∃ r : Int, check_896600d8b3fc_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_896600d8b3fc_16 .day 14, check_896600d8b3fc_16 .day 15, check_896600d8b3fc_16 .day 16, check_896600d8b3fc_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第三十四条　违反本条例第十五条规定，由城市管理主管部门责令施工单位限期改正，处一万元以上十万元以下罚款；拒不整改或者限期内整改不合格的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_896600d8b3fc_34 := inBand 1000000 10000000
theorem rule_896600d8b3fc_34 (fen : Nat) :
    check_896600d8b3fc_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_896600d8b3fc_34 999999, check_896600d8b3fc_34 1000000, check_896600d8b3fc_34 10000000, check_896600d8b3fc_34 10000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第三十五条　违反本条例第十七条第一款规定，擅自倾倒、堆放建筑垃圾的，由城市管理主管部门责令改正，对单位处十万元以上一百万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_896600d8b3fc_35 := inBand 10000000 100000000
theorem rule_896600d8b3fc_35 (fen : Nat) :
    check_896600d8b3fc_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_896600d8b3fc_35 9999999, check_896600d8b3fc_35 10000000, check_896600d8b3fc_35 100000000, check_896600d8b3fc_35 100000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第三十六条　违反本条例第十八条规定，未取得建筑垃圾运输许可运输建筑垃圾的，由城市管理主管部门责令停止违法行为，每车次处二千元以上一万元以下罚款；使用未经核准的车辆从事建筑垃圾运输的，每车次处一千元以上五千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_896600d8b3fc_36 := inBand 200000 1000000
theorem rule_896600d8b3fc_36 (fen : Nat) :
    check_896600d8b3fc_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_896600d8b3fc_36 199999, check_896600d8b3fc_36 200000, check_896600d8b3fc_36 1000000, check_896600d8b3fc_36 1000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第三十七条　违反本条例第十九条规定，运输建筑垃圾有下列情形之一的，由城市管理主管部门责令停止违法行为，限期改正，并处罚款：
（一）运输车辆未随车携带建筑垃圾运输标识的，每车次处二百元罚款；
（二）运输车辆行驶记录仪、装卸记录仪及卫星定位等电子装置未正常使用的，处一千元以上五千元以下罚款。
未按照规定行驶路线、通行时段行驶的，由公安机关交通管理部门依法处置。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_896600d8b3fc_37 := inBand 100000 500000
theorem rule_896600d8b3fc_37 (fen : Nat) :
    check_896600d8b3fc_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_896600d8b3fc_37 99999, check_896600d8b3fc_37 100000, check_896600d8b3fc_37 500000, check_896600d8b3fc_37 500001) =
    (false, true, true, false) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第三十八条　违反本条例第二十条规定，将建筑垃圾交由未取得建筑垃圾运输许可的企业或者个人运输的，由城市管理主管部门责令停止违法行为，处一万元以上十万元以下罚款；属于零星建筑垃圾的，处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_896600d8b3fc_38 := inBand 1000000 10000000
theorem rule_896600d8b3fc_38 (fen : Nat) :
    check_896600d8b3fc_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_896600d8b3fc_38 999999, check_896600d8b3fc_38 1000000, check_896600d8b3fc_38 10000000, check_896600d8b3fc_38 10000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第三十九条　违反本条例第二十四条第一款规定，未取得建筑垃圾消纳许可擅自受纳建筑垃圾的，由城市管理主管部门责令停止违法行为，限期改正，没收违法所得，并处五千元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_896600d8b3fc_39 := inBand 500000 5000000
theorem rule_896600d8b3fc_39 (fen : Nat) :
    check_896600d8b3fc_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_896600d8b3fc_39 499999, check_896600d8b3fc_39 500000, check_896600d8b3fc_39 5000000, check_896600d8b3fc_39 5000001) =
    (false, true, true, false) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第四十条　违反本条例第二十五条、第二十六条规定，建筑垃圾消纳场有下列情形之一的，由城市管理主管部门责令改正，并处罚款：
（一）未设置符合相关标准的围挡，或者未配备清洁运输车辆的相关设备设施，或者未硬化进出路口，或者未采用清洗除尘装置和覆盖措施的，处一万元以上十万元以下罚款，拒不整改或者限期内整改不合格的，责令停工整治；
（二）未制定安全管理制度，或者未安排专人进行现场管理，或者未建立完整的原始记录台账，或者未如实填报建筑垃圾处置相关报表的，处一千元以上五千元以下罚款；
（三）在运营期间擅自关闭或者拒绝消纳建筑垃圾的，处一万元以上十万元以下罚款；
（四）在封场后未按照封场方案采取平整、绿化等综合治理措施的，处五万元以上二十万元以下罚款。
任一情形 · 「违反本条例第二十五条、第二十六条规定，建筑垃圾消纳场有下列情形之一的，由城市管理主管部门责令改正，并处罚款：」
-/
def check_896600d8b3fc_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_896600d8b3fc_40 (x1 x2 x3 x4 : Bool) :
    check_896600d8b3fc_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_896600d8b3fc_40, and_assoc]
example : (check_896600d8b3fc_40 false false false false, check_896600d8b3fc_40 false false false true, check_896600d8b3fc_40 true false false false) =
    (false, true, true) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第四十二条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_896600d8b3fc_42 := reached 20210601
theorem rule_896600d8b3fc_42 (d : Nat) (h : check_896600d8b3fc_42 d) (later : Nat) (le : d ≤ later) :
    check_896600d8b3fc_42 later := reached_later h le
example : ¬ check_896600d8b3fc_42 20210531 ∧ check_896600d8b3fc_42 20210601 := by
  unfold check_896600d8b3fc_42 reached
  decide

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文
第二十条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_f2f61df2a5ee_20 := reached 20210801
theorem rule_f2f61df2a5ee_20 (d : Nat) (h : check_f2f61df2a5ee_20 d) (later : Nat) (le : d ≤ later) :
    check_f2f61df2a5ee_20 later := reached_later h le
example : ¬ check_f2f61df2a5ee_20 20210731 ∧ check_f2f61df2a5ee_20 20210801 := by
  unfold check_f2f61df2a5ee_20 reached
  decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第二十九条　任何单位和个人不得有下列行为：
（一）损坏停车设施、设备，涂改停车泊位标志、标线；
（二）在公共停车场、道路停车泊位设置地桩、地锁；
（三）设置障碍影响道路停车泊位和公共停车场使用；
（四）在道路停车泊位停放待售、待租等机动车；
（五）违法占用城市公共区域设置停车场或者擅自施划、撤销停车泊位；
（六）违法占用公共区域收取停车费用；
（七）违法停放载有易燃、易爆、有毒、有害等危险物品的机动车。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_834900aadf97_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_834900aadf97_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_834900aadf97_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_834900aadf97_29, and_assoc]
example : (check_834900aadf97_29 false false false false false false false, check_834900aadf97_29 false false false false false false true, check_834900aadf97_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第三十五条　违反本条例第二十八条第一项规定，未在划定的停车泊位、区域内停放的，由公安机关交通管理部门、城市管理主管部门根据各自权限责令改正；驾驶人不在现场或者虽在现场但拒绝改正的，处一百五十元罚款。
违反本条例第二十八条第二项或者第三项规定，在道路停车泊位内未按照规定的停放方向、时段、准停车型停放机动车，或者在道路停车泊位和免费的公共停车场一车占用两个以上停车泊位的，由公安机关交通管理部门、城市管理主管部门根据各自权限责令改正；驾驶人不在现场或者虽在现场但拒绝改正的，处五十元以上一百元以下罚款。
违反本条例第二十八条第四项规定，机动车在同一免费道路停车泊位持续停放时间超过四十八小时的，由公安机关交通管理部门责令改正，处一百五十元罚款；驾驶人不在现场或者虽在现场但拒绝立即驶离的，可以将该机动车拖移至指定地点停放，并及时告知机动车所有人或者驾驶人申领。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_834900aadf97_35 := inBand 5000 10000
theorem rule_834900aadf97_35 (fen : Nat) :
    check_834900aadf97_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_834900aadf97_35 4999, check_834900aadf97_35 5000, check_834900aadf97_35 10000, check_834900aadf97_35 10001) =
    (false, true, true, false) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第三十六条　违反本条例第二十九条第一项规定，损坏停车设施、设备或者涂改停车泊位标志、标线的，由公安机关交通管理部门、城市管理主管部门根据各自权限责令限期改正；造成危害后果的，处二百元以上二千元以下罚款。
违反本条例第二十九条第二项规定，在公共停车场、道路停车泊位设置地桩、地锁的，由公安机关交通管理部门、城市管理主管部门根据各自权限责令限期改正，处二百元以上二千元以下罚款。
违反本条例第二十九条第三项规定，设置障碍影响道路停车泊位和公共停车场使用的，由公安机关交通管理部门、城市管理主管部门根据各自权限责令限期改正，处二百元以上一千元以下罚款。
违反本条例第二十九条第四项规定，在道路停车泊位停放待售、待租等机动车的，由城市管理主管部门责令改正；拒不改正的，可以扣押经营的物品，处二百元以上一千元以下罚款。
违反本条例第二十九条第六项规定，违法占用公共区域收取停车费用的，由市场监督管理部门责令改正，没收违法所得，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_834900aadf97_36 := inBand 50000 200000
theorem rule_834900aadf97_36 (fen : Nat) :
    check_834900aadf97_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_834900aadf97_36 49999, check_834900aadf97_36 50000, check_834900aadf97_36 200000, check_834900aadf97_36 200001) =
    (false, true, true, false) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第三十八条　本条例自2023年11月15日起施行。
施行日 · 「本条例自2023年11月15日起施行。」
-/
def check_834900aadf97_38 := reached 20231115
theorem rule_834900aadf97_38 (d : Nat) (h : check_834900aadf97_38 d) (later : Nat) (le : d ≤ later) :
    check_834900aadf97_38 later := reached_later h le
example : ¬ check_834900aadf97_38 20231114 ∧ check_834900aadf97_38 20231115 := by
  unfold check_834900aadf97_38 reached
  decide

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文
第十五条　违反本规定第九条第三款规定，未对使用岸滩范围内的垃圾进行清理的，由城市管理主管部门或者乡镇人民政府按照各自职责责令限期清理；逾期未清理的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_0afc9aad1b2a_15 := inBand 50000 500000
theorem rule_0afc9aad1b2a_15 (fen : Nat) :
    check_0afc9aad1b2a_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_0afc9aad1b2a_15 49999, check_0afc9aad1b2a_15 50000, check_0afc9aad1b2a_15 500000, check_0afc9aad1b2a_15 500001) =
    (false, true, true, false) := by decide

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文
第十六条　违反本规定第十三条规定，擅自在岸滩弃置、堆放和处理海产品相关垃圾的，由城市管理主管部门或者乡镇人民政府按照各自职责责令改正，对单位处一千元以上二万元以下罚款，情节严重的，处二万元以上十万元以下罚款；对个人按次处一百元以上一千元以下罚款。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_0afc9aad1b2a_16 := inBand 100000 2000000
theorem rule_0afc9aad1b2a_16 (fen : Nat) :
    check_0afc9aad1b2a_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_0afc9aad1b2a_16 99999, check_0afc9aad1b2a_16 100000, check_0afc9aad1b2a_16 2000000, check_0afc9aad1b2a_16 2000001) =
    (false, true, true, false) := by decide

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文
第二十一条　市、区（市）人民政府应当严格保护沙滩环境卫生，建立沙滩管护制度，保持沙滩清洁。
在市、区（市）人民政府划定的沙滩保护区域禁止下列行为：
（一）擅自摆卖兜售物品；
（二）擅自堆放物料；
（三）露天烧烤或者为露天烧烤提供场地；
（四）修造船舶影响沙滩环境卫生；
（五）其他影响沙滩环境卫生的行为。
禁止行为 · 「在市、区（市）人民政府划定的沙滩保护区域禁止下列行为：」
-/
def check_dde4cba85065_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dde4cba85065_21 (x1 x2 x3 x4 x5 : Bool) :
    check_dde4cba85065_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dde4cba85065_21, and_assoc]
example : (check_dde4cba85065_21 false false false false false, check_dde4cba85065_21 false false false false true, check_dde4cba85065_21 true false false false false) =
    (false, true, true) := by decide

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文
第三十二条　违反本条例第十六条规定，在禁养区开展各类水产养殖活动或者在限养区擅自新增水产养殖项目、改变养殖方式或者扩大养殖规模的，由农业农村主管部门责令停止违法行为，限期拆除养殖设施，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_dde4cba85065_32 := inBand 1000000 5000000
theorem rule_dde4cba85065_32 (fen : Nat) :
    check_dde4cba85065_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dde4cba85065_32 999999, check_dde4cba85065_32 1000000, check_dde4cba85065_32 5000000, check_dde4cba85065_32 5000001) =
    (false, true, true, false) := by decide

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文
第三十四条　违反本条例第二十条规定，在严格保护区域和限制开发区域开展洗砂活动的，由生态环境主管部门责令其停止违法行为并限期拆除设施设备，没收违法所得；处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_dde4cba85065_34 := inBand 1000000 10000000
theorem rule_dde4cba85065_34 (fen : Nat) :
    check_dde4cba85065_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_dde4cba85065_34 999999, check_dde4cba85065_34 1000000, check_dde4cba85065_34 10000000, check_dde4cba85065_34 10000001) =
    (false, true, true, false) := by decide

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文
第三十五条　违反本条例第二十一条第二款第一项至第四项规定，在市、区（市）人民政府划定的沙滩保护区域有下列行为之一的，城市建成区内由城市管理主管部门进行处罚，城市建成区外由乡镇人民政府进行处罚：
（一）擅自摆卖兜售物品的，处五十元以上五百元以下罚款。
（二）擅自堆放物料的，责令限期清理、拆除或者采取其他补救措施，可以处占用面积每平方米二百元以上五百元以下罚款。
（三）露天烧烤或者为露天烧烤提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上二千元以下罚款。
（四）修造船舶影响沙滩环境卫生的，责令限期清理或者采取其他补救措施，处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_dde4cba85065_35 := inBand 5000 50000
theorem rule_dde4cba85065_35 (fen : Nat) :
    check_dde4cba85065_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_dde4cba85065_35 4999, check_dde4cba85065_35 5000, check_dde4cba85065_35 50000, check_dde4cba85065_35 50001) =
    (false, true, true, false) := by decide

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文
第四十一条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_dde4cba85065_41 := reached 20200301
theorem rule_dde4cba85065_41 (d : Nat) (h : check_dde4cba85065_41 d) (later : Nat) (le : d ≤ later) :
    check_dde4cba85065_41 later := reached_later h le
example : ¬ check_dde4cba85065_41 20200229 ∧ check_dde4cba85065_41 20200301 := by
  unfold check_dde4cba85065_41 reached
  decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文
第三十四条　法规案先交市人民代表大会常务委员会有关的专门委员会审议的，专门委员会应当在交办之日起六十日内完成审议，并提出报告。
审议报告的内容应当包括制定该法规的必要性，法规草案的可行性，有关方面在主要问题上的不同意见，有无执法主体和职责权限划分等未能协调一致的问题，有无需要研究的重大问题，本委员会对法规案是否列入常务委员会会议议程的意见。
日数余量 · 「六十日内」
-/
def check_738e59bdae18_34 := remaining .day 60
theorem rule_738e59bdae18_34 (used : Nat) :
    (∃ r : Int, check_738e59bdae18_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_738e59bdae18_34 .day 59, check_738e59bdae18_34 .day 60, check_738e59bdae18_34 .day 61, check_738e59bdae18_34 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文
第五十一条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起三十日内由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准法规的工作，由常务委员会法制工作机构负责。
日数余量 · 「自通过之日起三十日内」
-/
def check_738e59bdae18_51 := remaining .day 30
theorem rule_738e59bdae18_51 (used : Nat) :
    (∃ r : Int, check_738e59bdae18_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_738e59bdae18_51 .day 29, check_738e59bdae18_51 .day 30, check_738e59bdae18_51 .day 31, check_738e59bdae18_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第二十条　在合理利用区内，禁止下列行为：
（一）新建、扩建造纸、制革、印染、染料、炼焦、炼砷、炼油、电镀、农药等严重污染水环境的建设项目，改建增加排污量的项目；
（二）使用高毒、高残留农药，滥用化肥、农药；
（三）向水体排放含重金属、油类、酸碱类等有毒有害废液、废渣或者含病原体的污水，在水体清洗装贮过油类或者有毒有害物品的运输工具、容器；
（四）在河道、河堤范围内倾倒、堆放工业固体废物以及其他废物；
（五）向水体倾倒船舶垃圾或者排放船舶残油、废油、污水；
（六）在干流、支流、渠道等水体内进行养殖；
（七）法律法规规定的其他可能污染水环境的行为。
禁止行为 · 「在合理利用区内，禁止下列行为：」
-/
def check_dd01acd33b9b_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_dd01acd33b9b_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_dd01acd33b9b_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_dd01acd33b9b_20, and_assoc]
example : (check_dd01acd33b9b_20 false false false false false false false, check_dd01acd33b9b_20 false false false false false false true, check_dd01acd33b9b_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第二十一条　在一般保护区内，除第二十条规定的禁止行为以外，还禁止下列行为：
（一）新建、扩建屠宰场及纺织品、肥料、日用化学品、化学药品、水泥、玻璃制造等对水体污染较大的建设项目，改建增加排污量的项目；
（二）毁林开垦、全垦整地、炼山；
（三）非更新、非抚育采伐和其他破坏水源涵养林、护岸林以及其他植被的行为；
（四）新种植轮伐期不足十年的用材林；
（五）设置化工原料、矿物油类以及有毒有害矿产品及其废物的存放场所和转运站；
（六）采选矿、采石；
（七）使用国家和自治区限制使用的农药；
（八）在水库内进行畜禽养殖和网箱养殖；
（九）建设垃圾填埋场、垃圾堆肥场、垃圾焚烧炉等垃圾处理设施；
（十）在干流、支流从事漂流等水上娱乐活动；
（十一）在河堤、河滩、洲岛、水库消落区烧烤或者野炊；
（十二）法律法规规定的其他可能污染水环境的行为。
禁止行为 · 「在一般保护区内，除第二十条规定的禁止行为以外，还禁止下列行为：」
-/
def check_dd01acd33b9b_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_dd01acd33b9b_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_dd01acd33b9b_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_dd01acd33b9b_21, and_assoc]
example : (check_dd01acd33b9b_21 false false false false false false false false false false false false, check_dd01acd33b9b_21 false false false false false false false false false false false true, check_dd01acd33b9b_21 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第三十六条　违反本条例第十三条第二款规定，损毁、涂改或者擅自移动地理界标、宣传牌、警示标志或者防护设施的，由生态环境主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法赔偿损失，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_dd01acd33b9b_36 := inBand 100000 1000000
theorem rule_dd01acd33b9b_36 (fen : Nat) :
    check_dd01acd33b9b_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_dd01acd33b9b_36 99999, check_dd01acd33b9b_36 100000, check_dd01acd33b9b_36 1000000, check_dd01acd33b9b_36 1000001) =
    (false, true, true, false) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第三十七条　违反本条例规定，使用高毒、高残留农药，滥用化肥、农药，使用国家和自治区限制使用的农药的，由农业农村、林业主管部门按照管理权限责令改正，对个人处一千元以上一万元以下罚款，对单位处五万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_dd01acd33b9b_37 := inBand 100000 1000000
theorem rule_dd01acd33b9b_37 (fen : Nat) :
    check_dd01acd33b9b_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_dd01acd33b9b_37 99999, check_dd01acd33b9b_37 100000, check_dd01acd33b9b_37 1000000, check_dd01acd33b9b_37 1000001) =
    (false, true, true, false) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第三十八条　违反本条例规定，毁林开垦、全垦整地、炼山的，由林业、农业农村等主管部门责令停止违法行为，按照面积对个人处每平方米五元以上十元以下罚款，对单位处每平方米十元以上五十元以下罚款。
罚款区间 · 「五元以上十元以下罚款」
-/
def check_dd01acd33b9b_38 := inBand 500 1000
theorem rule_dd01acd33b9b_38 (fen : Nat) :
    check_dd01acd33b9b_38 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_dd01acd33b9b_38 499, check_dd01acd33b9b_38 500, check_dd01acd33b9b_38 1000, check_dd01acd33b9b_38 1001) =
    (false, true, true, false) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第三十九条　违反本条例规定，有下列行为之一的，由农业农村主管部门责令停止违法行为，对个人处一千元以上一万元以下罚款，对单位处二万元以上十万元以下罚款：
（一）在干流、支流、渠道等水体内养殖的；
（二）在水库内进行畜禽养殖或者网箱养殖的。
任一情形 · 「违反本条例规定，有下列行为之一的，由农业农村主管部门责令停止违法行为，对个人处一千元以上一万元以下罚款，对单位处二万元以上十万元以下罚款：」
-/
def check_dd01acd33b9b_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_dd01acd33b9b_39 (x1 x2 : Bool) :
    check_dd01acd33b9b_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_dd01acd33b9b_39]
example : (check_dd01acd33b9b_39 false false, check_dd01acd33b9b_39 false true, check_dd01acd33b9b_39 true false) =
    (false, true, true) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第四十条　违反本条例规定，新种植轮伐期不足十年用材林的，由林业主管部门责令限期改正；逾期不改正的，对单位处每平方米五元以上五十元以下罚款，对个人处每平方米一元以上十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_dd01acd33b9b_40 := inBand 500 5000
theorem rule_dd01acd33b9b_40 (fen : Nat) :
    check_dd01acd33b9b_40 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_dd01acd33b9b_40 499, check_dd01acd33b9b_40 500, check_dd01acd33b9b_40 5000, check_dd01acd33b9b_40 5001) =
    (false, true, true, false) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第四十一条　违反本条例规定，在干流、支流从事漂流等水上娱乐活动的，由生态环境主管部门责令停止违法行为，处一万元以上十万元以下罚款。
违反本条例规定，在河堤、河滩、洲岛、水库消落区烧烤或者野炊的，城市建成区内由城市管理主管部门、城市建成区外由乡镇人民政府责令改正，没收烧烤工具，并处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_dd01acd33b9b_41 := inBand 1000000 10000000
theorem rule_dd01acd33b9b_41 (fen : Nat) :
    check_dd01acd33b9b_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_dd01acd33b9b_41 999999, check_dd01acd33b9b_41 1000000, check_dd01acd33b9b_41 10000000, check_dd01acd33b9b_41 10000001) =
    (false, true, true, false) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第四十三条　违反本条例第三十一条规定，依照下列规定处罚：
（一）在禁养区新建、扩建畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为，处三万元以上十万元以下罚款，报经有批准权的人民政府批准，责令拆除或者关闭；在限养区新建、扩建畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为，处二万元以上八万元以下罚款，拒不停止违法行为的，报经有批准权的人民政府批准，责令拆除或者关闭；
（二）在禁养区新增畜禽养殖专业户的，由乡镇人民政府责令停止违法行为，处三千元以上三万元以下罚款；在限养区新增畜禽养殖专业户的，由乡镇人民政府责令停止违法行为，处二千元以上二万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_dd01acd33b9b_43 := inBand 3000000 10000000
theorem rule_dd01acd33b9b_43 (fen : Nat) :
    check_dd01acd33b9b_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_dd01acd33b9b_43 2999999, check_dd01acd33b9b_43 3000000, check_dd01acd33b9b_43 10000000, check_dd01acd33b9b_43 10000001) =
    (false, true, true, false) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第四十四条　负有防城江流域水环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照河长制要求履行职责的；
（二）发现监测断面水环境质量未达到水质控制目标，未及时报告造成严重后果的；
（三）发现污染和破坏防城江流域水环境违法行为不依法调查处理的；
（四）截留、挪用水环境保护专项经费的；
（五）其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「负有防城江流域水环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_dd01acd33b9b_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dd01acd33b9b_44 (x1 x2 x3 x4 x5 : Bool) :
    check_dd01acd33b9b_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dd01acd33b9b_44, and_assoc]
example : (check_dd01acd33b9b_44 false false false false false, check_dd01acd33b9b_44 false false false false true, check_dd01acd33b9b_44 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
