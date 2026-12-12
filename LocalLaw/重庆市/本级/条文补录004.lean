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

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第六十一条　违反本条例规定，有下列行为之一的，由海事管理机构、农业农村部门根据职责分工，按照以下规定进行处理：
（一）船舶装载运输油类或者有毒有害货物，未制定防止船舶溢漏应急预案的，或者未采取防溢流、防渗漏、防坠落等措施的；发生海损事故或者货物落水事故未立即采取措施控制和消除污染以及迟报、谎报、漏报、瞒报的，责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由船舶承担。
（二）从事船舶清舱、洗舱、污染危害性货物过驳，进行船舶打捞或者其他水上、水下船舶施工作业，未按规定采取有效措施的，责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由船舶承担。
（三）向水体倾倒船舶垃圾或者排放残油、废油的，或者未经作业地海事管理机构批准，船舶进行散装液体污染危害性货物的过驳作业的，责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，指定有治理能力的单位代为治理，所需费用由船舶承担。
（四）未将餐厨垃圾贮存在专门的容器中，收集上岸集中处置的，或者未如实记录处置情况的，责令改正，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a2ce1adef102_61 := inBand 200000 2000000
theorem rule_a2ce1adef102_61 (fen : Nat) :
    check_a2ce1adef102_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a2ce1adef102_61 199999, check_a2ce1adef102_61 200000, check_a2ce1adef102_61 2000000, check_a2ce1adef102_61 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第六十二条　违反本条例规定，有下列行为之一的，按下列规定处罚：
（一）在长江干流和重要支流河道管理范围内非耕地上从事种植等生产经营活动，由生态环境、水行政、农业农村等部门按照职责分工责令停止违法行为，对单位处一万元以上十万元以下的罚款，对个人处二百元以上一千元以下的罚款；已有的种植等生产经营活动，由所在地区县（自治县）人民政府组织有序退出。
（二）使用农药及其他有毒物毒杀、捕捞水生物的，由农业农村部门依据有关法律法规予以处罚。
（三）从事对水体有污染的网箱、网栏养殖的，由农业农村部门责令停止违法行为，处二万元以上十万元以下的罚款，并责令拆除网箱养殖设施。
（四）向水体以投放化肥、粪便、动物尸体（肢体、内脏）、动物源性饲料等污染水体的方式从事水产养殖的，由农业农村部门责令停止违法行为，处一万元以上十万元以下的罚款。
（五）在本市生产、销售、使用总磷酸盐含量不符合国家环境标志产品技术要求的洗涤制品的，分别由市场监督管理、生态环境部门依据有关法律法规进行处罚。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_a2ce1adef102_62 := inBand 20000 100000
theorem rule_a2ce1adef102_62 (fen : Nat) :
    check_a2ce1adef102_62 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a2ce1adef102_62 19999, check_a2ce1adef102_62 20000, check_a2ce1adef102_62 100000, check_a2ce1adef102_62 100001) =
    (false, true, true, false) := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第六十三条　违反本条例规定，损毁、涂改或者擅自移动饮用水水源保护区的地理界标或者警示标志的，或者损毁、擅自移动视频监控、事故应急防护工程设施的，由生态环境主管部门责令恢复原状，对单位处五千元以上二万元以下罚款，对个人处二千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a2ce1adef102_63 := inBand 500000 2000000
theorem rule_a2ce1adef102_63 (fen : Nat) :
    check_a2ce1adef102_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a2ce1adef102_63 499999, check_a2ce1adef102_63 500000, check_a2ce1adef102_63 2000000, check_a2ce1adef102_63 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第六十四条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a2ce1adef102_64 := inBand 10000000 50000000
theorem rule_a2ce1adef102_64 (fen : Nat) :
    check_a2ce1adef102_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a2ce1adef102_64 9999999, check_a2ce1adef102_64 10000000, check_a2ce1adef102_64 50000000, check_a2ce1adef102_64 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第六十五条　违反本条例规定，在饮用水水源一级保护区内从事网箱养殖的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。
违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，对单位处二万元以上十万元以下的罚款，对个人可以处五百元以下的罚款：
（一）在饮用水水源一级保护区内，从事旅游、游泳、垂钓等活动的；
（二）在饮用水水源一级、二级保护区内，设置水上经营性餐饮、娱乐设施，从事采砂、对水体有污染的水产养殖、放养畜禽等活动的；
（三）在饮用水水源一级、二级以及准保护区内，堆放、存贮可能造成水体污染的物品的；
（四）在饮用水水源一级保护区内新增农业种植以及在饮用水水源二级保护区内新增使用农药、化肥的农业种植或者经济林的；
（五）在饮用水水源保护区内从事其他可能污染饮用水水体的活动的。
任一情形 · 「违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，对单位处二万元以上十万元以下的罚款，对个人可以处五百元以下的罚款：」
-/
def check_a2ce1adef102_65 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a2ce1adef102_65 (x1 x2 x3 x4 x5 : Bool) :
    check_a2ce1adef102_65 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a2ce1adef102_65, and_assoc]
example : (check_a2ce1adef102_65 false false false false false, check_a2ce1adef102_65 false false false false true, check_a2ce1adef102_65 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文
第十八条　分散式饮用水源保护范围内禁止下列行为：
（一）新建厕所、化粪池；
（二）设立粪便、生活垃圾的收集、转运站，堆放医疗垃圾，设立有毒有害化学品仓库、堆栈；
（三）施用高残留、高毒农药；
（四）从事规模畜禽养殖、网箱网栏养殖；
（五）排放工业污水；
（六）其他污染饮用水水体的行为。
禁止行为 · 「分散式饮用水源保护范围内禁止下列行为：」
-/
def check_53a67d8c3adb_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_53a67d8c3adb_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_53a67d8c3adb_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_53a67d8c3adb_18, and_assoc]
example : (check_53a67d8c3adb_18 false false false false false false, check_53a67d8c3adb_18 false false false false false true, check_53a67d8c3adb_18 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文
第三十九条　有本条例第十八条所列行为之一的，由当地乡（镇）人民政府、街道办事处责令限期改正或者采取补救措施；逾期不履行的，对个人处二百元以上五百元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_53a67d8c3adb_39 := inBand 20000 50000
theorem rule_53a67d8c3adb_39 (fen : Nat) :
    check_53a67d8c3adb_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_53a67d8c3adb_39 19999, check_53a67d8c3adb_39 20000, check_53a67d8c3adb_39 50000, check_53a67d8c3adb_39 50001) =
    (false, true, true, false) := by decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文
第四十二条　取水许可证持有人未按照规定安装取水计量设施的，由市、区县（自治县）水行政主管部门责令限期改正，逾期不改正的，处五千元以上一万元以下罚款；擅自拆除、停用取水计量设施的，由市、区县（自治县）水行政主管部门责令限期安装或者恢复使用，并按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处五千元以上二万元以下罚款。
取水单位或者个人、水工程管理单位不执行水资源调度命令或者决定的，由市、区县（自治县）水行政主管部门处一万元以上五万元以下罚款。
不执行取水量核减决定的，由市、区县（自治县）水行政主管部门处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_53a67d8c3adb_42 := inBand 500000 1000000
theorem rule_53a67d8c3adb_42 (fen : Nat) :
    check_53a67d8c3adb_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_53a67d8c3adb_42 499999, check_53a67d8c3adb_42 500000, check_53a67d8c3adb_42 1000000, check_53a67d8c3adb_42 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第十八条　申请经营水路运输业务应当向具有许可权限的交通运输主管部门提出申请。
具有许可权限的交通运输主管部门应当自受理申请之日起三十个工作日内审查完毕，作出准予许可或者不予许可的决定。准予许可的，发给水路运输业务经营许可证件，并为申请人投入运营的船舶配发船舶营运证件；不予许可的，应当书面通知申请人并说明理由。
工作日数余量 · 「自受理申请之日起三十个工作日内」
-/
def check_fe14586dbbc0_18 := remaining .workday 30
theorem rule_fe14586dbbc0_18 (used : Nat) :
    (∃ r : Int, check_fe14586dbbc0_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_fe14586dbbc0_18 .workday 29, check_fe14586dbbc0_18 .workday 30, check_fe14586dbbc0_18 .workday 31, check_fe14586dbbc0_18 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第二十三条　旅客班轮运输业务经营者应当自取得班轮航线经营许可之日起六十日内开航，并在开航十五日前公布所使用的船舶、班期、班次、票价等信息。
旅客班轮运输应当按照公布的班期、班次运行；变更班期、班次、票价的，应当在十五日前向社会公布；停止经营部分或者全部班轮航线的，应当在三十日前向社会公布并报原许可机关备案。
日数余量 · 「自取得班轮航线经营许可之日起六十日内」
-/
def check_fe14586dbbc0_23 := remaining .day 60
theorem rule_fe14586dbbc0_23 (used : Nat) :
    (∃ r : Int, check_fe14586dbbc0_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_fe14586dbbc0_23 .day 59, check_fe14586dbbc0_23 .day 60, check_fe14586dbbc0_23 .day 61, check_fe14586dbbc0_23 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第二十八条　经营水路运输业务，不得有下列行为：
（一）通过分割市场、联合限价等方式排除、限制竞争；
（二）客运船舶运输途中无正当理由将旅客转船；
（三）违反规定载客、载货；
（四）其他损害旅客或者货主合法权益、扰乱水路运输秩序的行为。
禁止行为 · 「经营水路运输业务，不得有下列行为：」
-/
def check_fe14586dbbc0_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fe14586dbbc0_28 (x1 x2 x3 x4 : Bool) :
    check_fe14586dbbc0_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fe14586dbbc0_28, and_assoc]
example : (check_fe14586dbbc0_28 false false false false, check_fe14586dbbc0_28 false false false true, check_fe14586dbbc0_28 true false false false) =
    (false, true, true) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第四十条　违反本条例第二十四条规定，旅客班轮运输以外的水路旅客运输业务经营者未按照规定向社会公布相关信息的，由交通运输主管部门责令改正，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_fe14586dbbc0_40 := inBand 200000 2000000
theorem rule_fe14586dbbc0_40 (fen : Nat) :
    check_fe14586dbbc0_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fe14586dbbc0_40 199999, check_fe14586dbbc0_40 200000, check_fe14586dbbc0_40 2000000, check_fe14586dbbc0_40 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第四十一条　违反本条例第二十八条第二项规定，客运船舶运输途中无正当理由将旅客转船的，由交通运输主管部门责令停止违法行为，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_fe14586dbbc0_41 := inBand 200000 2000000
theorem rule_fe14586dbbc0_41 (fen : Nat) :
    check_fe14586dbbc0_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fe14586dbbc0_41 199999, check_fe14586dbbc0_41 200000, check_fe14586dbbc0_41 2000000, check_fe14586dbbc0_41 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第四十二条　违反本条例第三十五条规定，载客十二人以下客运船舶运输经营者未按照规定取得许可的，由交通运输主管部门责令停止经营，没收违法所得，并处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_fe14586dbbc0_42 := inBand 300000 3000000
theorem rule_fe14586dbbc0_42 (fen : Nat) :
    check_fe14586dbbc0_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_fe14586dbbc0_42 299999, check_fe14586dbbc0_42 300000, check_fe14586dbbc0_42 3000000, check_fe14586dbbc0_42 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第四十三条　违反本条例第三十六条规定，载客十二人以下客运船舶运输经营者未按照公示的票价、航线、运行时间提供服务的，由交通运输主管部门责令改正，处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_fe14586dbbc0_43 := inBand 50000 300000
theorem rule_fe14586dbbc0_43 (fen : Nat) :
    check_fe14586dbbc0_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_fe14586dbbc0_43 49999, check_fe14586dbbc0_43 50000, check_fe14586dbbc0_43 300000, check_fe14586dbbc0_43 300001) =
    (false, true, true, false) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第四十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_fe14586dbbc0_44 := reached 20260101
theorem rule_fe14586dbbc0_44 (d : Nat) (h : check_fe14586dbbc0_44 d) (later : Nat) (le : d ≤ later) :
    check_fe14586dbbc0_44 later := reached_later h le
example : ¬ check_fe14586dbbc0_44 20251231 ∧ check_fe14586dbbc0_44 20260101 := by
  unfold check_fe14586dbbc0_44 reached
  decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文
第三十五条　违反本条例第二十四条、第二十五条第一款规定，未经批准或者不按照批准的位置、界限从事涉河建设项目施工的，由区县（自治县）水行政主管部门责令停止违法行为，限期申请补办有关手续；逾期不补办或者补办未被批准的，以及工程设施建设严重影响防洪的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由建设单位承担；影响行洪但尚可采取补救措施的，责令限期采取补救措施，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d67616795869_35 := inBand 1000000 10000000
theorem rule_d67616795869_35 (fen : Nat) :
    check_d67616795869_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d67616795869_35 999999, check_d67616795869_35 1000000, check_d67616795869_35 10000000, check_d67616795869_35 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文
第三十六条　违反本条例第三十二条规定，未经区县（自治县）水行政主管部门批准修筑临时性抗旱拦水坝的，由区县（自治县）水行政主管部门责令限期申请补办审批手续；抗旱结束后未及时拆除临时性抗旱拦水坝的，由区县（自治县）水行政主管部门责令限期拆除，逾期不拆除的，处五千元以上两万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_d67616795869_36 := inBand 500000 2000000
theorem rule_d67616795869_36 (fen : Nat) :
    check_d67616795869_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d67616795869_36 499999, check_d67616795869_36 500000, check_d67616795869_36 2000000, check_d67616795869_36 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文
第三十八条　违反本条例第十一条、第十四条、第十九条第二款、第二十三条第二款、第二十五条第二款、第三十一条规定之一的，由区县（自治县）水行政主管部门责令停止违法行为，限期清除、恢复原状或者采取其他补救措施，并处一万元以上五万元以下罚款；造成损失的，应当赔偿损失。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d67616795869_38 := inBand 1000000 5000000
theorem rule_d67616795869_38 (fen : Nat) :
    check_d67616795869_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d67616795869_38 999999, check_d67616795869_38 1000000, check_d67616795869_38 5000000, check_d67616795869_38 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文
第三十九条　违反本条例规定，有下列行为之一的，由区县（自治县）水行政主管部门责令停止违法行为，按照下列规定处罚：
（一）未依法取得河道采砂许可证，擅自在长江干流以外的河道采砂的，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款。
（二）虽依法取得河道采砂许可证，但在禁采区、禁采期采砂的，依照前项规定处罚，并吊销河道采砂许可证。
（三）不按照河道采砂许可证要求，在长江干流以外的河道采砂的，没收违法所得，处一万元以上五万元以下罚款，并吊销河道采砂许可证。
（四）伪造、涂改、买卖、出租、出借或者以其他方式转让开采范围在长江干流以外的河道采砂许可证的，没收违法所得，并处一万元以上五万元以下罚款，收缴伪造、涂改、买卖、出租、出借或者以其他方式转让的河道采砂许可证。
（五）不依法缴纳河道砂石资源出让收益的，责令限期缴纳；逾期未缴纳的，按日加收千分之三的滞纳金；拒不缴纳的，处应缴金额二倍以上五倍以下罚款，并吊销河道采砂许可证。
在长江干流河道违法采砂的，依照《中华人民共和国长江保护法》《长江河道采砂管理条例》予以处罚。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_d67616795869_39 := inBand 20000000 200000000
theorem rule_d67616795869_39 (fen : Nat) :
    check_d67616795869_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_d67616795869_39 19999999, check_d67616795869_39 20000000, check_d67616795869_39 200000000, check_d67616795869_39 200000001) =
    (false, true, true, false) := by decide

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文
第三十五条　本条例自2021年1月 1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_f39c581669da_35 := reached 20210101
theorem rule_f39c581669da_35 (d : Nat) (h : check_f39c581669da_35 d) (later : Nat) (le : d ≤ later) :
    check_f39c581669da_35 later := reached_later h le
example : ¬ check_f39c581669da_35 20201231 ∧ check_f39c581669da_35 20210101 := by
  unfold check_f39c581669da_35 reached
  decide

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文
第十一条　除《中华人民共和国法律援助法》规定的情形外，当事人有下列情形之一的，申请法律援助不受经济困难条件的限制：
（一）军人、军属，烈士、因公牺牲军人、病故军人的遗属，六十周岁以上的退役士兵，参战参试、残疾、带病回乡的退役军人申请法律援助；
（二）因公牺牲人民警察、消防救援人员的遗属申请法律援助；
（三）孤儿、困境未成年人、残疾未成年人等特殊困难未成年人申请法律援助；
（四）通知辩护案件的被害人及其近亲属，需要申请法律援助提起刑事附带民事诉讼；
（五）刑事案件的未成年被害人及其法定代理人或者近亲属，需要申请法律援助提起刑事附带民事诉讼；
（六）务工人员申请支付劳动（劳务）报酬或者请求工伤保险待遇、因提供劳务造成的人身损害赔偿；
（七）农业种植（养殖）户因使用假冒伪劣生产资料请求损害赔偿；
（八）农村承包经营户因土地经营权流转纠纷主张民事权益；
（九）法律、法规、规章规定的其他情形。
任一情形 · 「除《中华人民共和国法律援助法》规定的情形外，当事人有下列情形之一的，申请法律援助不受经济困难条件的限制：」
-/
def check_f6e3715d753a_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f6e3715d753a_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f6e3715d753a_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f6e3715d753a_11, and_assoc]
example : (check_f6e3715d753a_11 false false false false false false false false false, check_f6e3715d753a_11 false false false false false false false false true, check_f6e3715d753a_11 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文
第十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_f6e3715d753a_19 := reached 20250101
theorem rule_f6e3715d753a_19 (d : Nat) (h : check_f6e3715d753a_19 d) (later : Nat) (le : d ≤ later) :
    check_f6e3715d753a_19 later := reached_later h le
example : ¬ check_f6e3715d753a_19 20241231 ∧ check_f6e3715d753a_19 20250101 := by
  unfold check_f6e3715d753a_19 reached
  decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文
第五十四条　违反本条例规定，擅自提供卫星导航定位基准信息公共服务的，由规划自然资源主管部门责令限期改正，处十万元以上三十万元以下的罚款。
对违规使用卫星导航定位基准信息的单位，由规划自然资源主管部门责令限期改正，给予通报批评；逾期未改正的，可以暂停其使用卫星导航定位基准信息公共服务。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_df27ece25c7e_54 := inBand 10000000 30000000
theorem rule_df27ece25c7e_54 (fen : Nat) :
    check_df27ece25c7e_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_df27ece25c7e_54 9999999, check_df27ece25c7e_54 10000000, check_df27ece25c7e_54 30000000, check_df27ece25c7e_54 30000001) =
    (false, true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第三十一条　房地产经营者应当严格执行有关房地产管理的法律、法规和规章，不得有下列行为：
（一）以虚假的销售宣传误导消费者；
（二）将未经验收合格的商品房交付使用或者虽经验收合格但未按期交付使用；
（三）拒绝履行法律、法规、规章规定或合同约定应当承担的通水、通电、通气、维修、保养及其他物业管理义务；
（四）其他违反房地产法律、法规、规章规定和违反房地产交易合同、预售合同、拆迁安置协议的行为。
禁止行为 · 「房地产经营者应当严格执行有关房地产管理的法律、法规和规章，不得有下列行为：」
-/
def check_04601ef9c3f2_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_04601ef9c3f2_31 (x1 x2 x3 x4 : Bool) :
    check_04601ef9c3f2_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_04601ef9c3f2_31, and_assoc]
example : (check_04601ef9c3f2_31 false false false false, check_04601ef9c3f2_31 false false false true, check_04601ef9c3f2_31 true false false false) =
    (false, true, true) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第三十七条　消费者向有关行政管理部门申诉的，有关行政管理部门应当自接到申诉之日起五日内作出是否受理的决定；不予受理的，应当书面通知申诉人，并告知其不予受理的理由；决定受理的，应当自受理之日起六十日内依法作出处理。
有关行政管理部门受理申诉后，可以组织双方当事人进行调解。达成调解协议的，制作调解书，并送达双方当事人。调解不成或者当事人一方不执行调解协议的，按国家有关规定申请仲裁或提起诉讼。
消费者向两个以上有处理权的行政管理部门提出申诉的，由最先接受申诉的行政管理部门处理。
消费者协会提请有关行政管理部门处理的消费者投诉，有关行政管理部门应当自收到之日起十五日内予以答复，并书面通知消费者协会。
日数余量 · 「自接到申诉之日起五日内」
-/
def check_04601ef9c3f2_37 := remaining .day 5
theorem rule_04601ef9c3f2_37 (used : Nat) :
    (∃ r : Int, check_04601ef9c3f2_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_04601ef9c3f2_37 .day 4, check_04601ef9c3f2_37 .day 5, check_04601ef9c3f2_37 .day 6, check_04601ef9c3f2_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第五十一条　违反本条例第二十二条不按国家规定收费的，予以警告、没收违法所得、处以一万元以下罚款；情节严重的，处以一万元以上二十万元以下罚款。
罚款区间 · 「一万元以上二十万元以下罚款」
-/
def check_04601ef9c3f2_51 := inBand 1000000 20000000
theorem rule_04601ef9c3f2_51 (fen : Nat) :
    check_04601ef9c3f2_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_04601ef9c3f2_51 999999, check_04601ef9c3f2_51 1000000, check_04601ef9c3f2_51 20000000, check_04601ef9c3f2_51 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第六十二条　本条例自1998年7月1日起施行。
施行日 · 「本条例自1998年7月1日起施行。」
-/
def check_04601ef9c3f2_62 := reached 19980701
theorem rule_04601ef9c3f2_62 (d : Nat) (h : check_04601ef9c3f2_62 d) (later : Nat) (le : d ≤ later) :
    check_04601ef9c3f2_62 later := reached_later h le
example : ¬ check_04601ef9c3f2_62 19980630 ∧ check_04601ef9c3f2_62 19980701 := by
  unfold check_04601ef9c3f2_62 reached
  decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第三十一条　公众聚集场所投入使用、营业前，建设单位或者使用单位应当依法向场所所在地的区县（自治县）消防救援机构申请消防安全检查。申请人可以自主选择告知承诺或者非告知承诺方式办理。采取告知承诺方式的，消防救援机构应当及时进行核查；采取非告知承诺方式的，消防救援机构应当自受理申请之日起十个工作日内进行检查。
公众聚集场所名称、地址、消防安全责任人、使用性质等事项发生变化的，应当重新申请消防安全检查。
对小旅店、小餐饮、小商店等规模较小的公众聚集场所，可以优化办理投入使用、营业前消防安全检查手续。对公众聚集场所名称、消防安全责任人发生变化重新申请消防安全检查的，应当优化相关手续。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_e044c29a15fc_31 := remaining .workday 10
theorem rule_e044c29a15fc_31 (used : Nat) :
    (∃ r : Int, check_e044c29a15fc_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e044c29a15fc_31 .workday 9, check_e044c29a15fc_31 .workday 10, check_e044c29a15fc_31 .workday 11, check_e044c29a15fc_31 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第三十六条　消防产品生产者应当具有相应的生产条件和质量管理体系，消防产品出厂前应当经检验合格。
建设工程的消防产品在安装前，施工单位应当查验产品合格证明、产品标识和有关证书，按照规定对产品质量实施现场检查或者检验。检查或者检验不合格的，不得安装、使用。
消防救援机构发现使用不合格的消防产品或者国家明令淘汰的消防产品的，应当自检查发现之日起三个工作日内将情况通报市场监管部门。市场监管部门应当及时查处违法生产、销售行为，并在处理后五个工作日内通报消防救援机构。
工作日数余量 · 「自检查发现之日起三个工作日内」
-/
def check_e044c29a15fc_36 := remaining .workday 3
theorem rule_e044c29a15fc_36 (used : Nat) :
    (∃ r : Int, check_e044c29a15fc_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_e044c29a15fc_36 .workday 2, check_e044c29a15fc_36 .workday 3, check_e044c29a15fc_36 .workday 4, check_e044c29a15fc_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第六十八条　物业服务企业违反本条例第二十二条规定，有下列行为之一的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上二万元以下罚款：
（一）未定期对共用消防设施、器材、消防安全标志等进行维护管理并保持完好有效的；
（二）未落实消防车通道管理，保障疏散通道、安全出口、消防车通道畅通的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e044c29a15fc_68 := inBand 500000 2000000
theorem rule_e044c29a15fc_68 (fen : Nat) :
    check_e044c29a15fc_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e044c29a15fc_68 499999, check_e044c29a15fc_68 500000, check_e044c29a15fc_68 2000000, check_e044c29a15fc_68 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第六十九条　施工单位违反本条例第三十条规定，未制定消防安全管理制度、确定消防安全责任人的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
施工单位违反本条例第三十条规定，未落实用火、用电防范措施，保障消防车通道畅通，配备必要的灭火器具，按照国家标准设置临时消防给水系统的，由消防救援机构、住房城乡建设、交通、水利等部门按照有关法律、法规予以处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e044c29a15fc_69 := inBand 100000 500000
theorem rule_e044c29a15fc_69 (fen : Nat) :
    check_e044c29a15fc_69 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e044c29a15fc_69 99999, check_e044c29a15fc_69 100000, check_e044c29a15fc_69 500000, check_e044c29a15fc_69 500001) =
    (false, true, true, false) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第七十一条　设有消防控制室的单位违反本条例第三十五条第二款规定，未安排消防控制室值班人员，或者安排值班人员数量不符合要求的，由消防救援机构责令改正，对单位处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e044c29a15fc_71 := inBand 200000 1000000
theorem rule_e044c29a15fc_71 (fen : Nat) :
    check_e044c29a15fc_71 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e044c29a15fc_71 199999, check_e044c29a15fc_71 200000, check_e044c29a15fc_71 1000000, check_e044c29a15fc_71 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第七十二条　违反本条例第三十八条第三款规定，在建筑物内部公共区域随意焚烧物品的，由消防救援机构责令改正，对单位处二千元以上一万元以下罚款，对个人处五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e044c29a15fc_72 := inBand 200000 1000000
theorem rule_e044c29a15fc_72 (fen : Nat) :
    check_e044c29a15fc_72 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e044c29a15fc_72 199999, check_e044c29a15fc_72 200000, check_e044c29a15fc_72 1000000, check_e044c29a15fc_72 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第七十三条　违反本条例第四十四条第二款规定，在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及其他不符合消防安全要求的室内场所停放电动自行车、电动摩托车或者为其充电的，由消防救援机构责令改正；拒不改正的，对单位处二千元以上一万元以下罚款，对个人处五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e044c29a15fc_73 := inBand 200000 1000000
theorem rule_e044c29a15fc_73 (fen : Nat) :
    check_e044c29a15fc_73 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e044c29a15fc_73 199999, check_e044c29a15fc_73 200000, check_e044c29a15fc_73 1000000, check_e044c29a15fc_73 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第七十五条　单位未按照法律、法规规定履行消防安全职责，发生火灾事故的，由消防救援机构处一万元以上十万元以下罚款，对其直接负责的主管人员和其他直接责任人员给予警告或者由有关部门依法给予处分。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e044c29a15fc_75 := inBand 1000000 10000000
theorem rule_e044c29a15fc_75 (fen : Nat) :
    check_e044c29a15fc_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e044c29a15fc_75 999999, check_e044c29a15fc_75 1000000, check_e044c29a15fc_75 10000000, check_e044c29a15fc_75 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第七十八条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_e044c29a15fc_78 := reached 20240701
theorem rule_e044c29a15fc_78 (d : Nat) (h : check_e044c29a15fc_78 d) (later : Nat) (le : d ≤ later) :
    check_e044c29a15fc_78 later := reached_later h le
example : ¬ check_e044c29a15fc_78 20240630 ∧ check_e044c29a15fc_78 20240701 := by
  unfold check_e044c29a15fc_78 reached
  decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第七条　价格认定机构从事价格认定应当遵守职业道德、纪律规范，保障价格认定结论的客观、公正、及时。
价格认定机构不得有下列行为：
（一）转让价格认定工作；
（二）出具虚假的价格认定结论；
（三）给提出机关回扣或者购买认定物品；
（四）索取、收受当事人财物或者谋取其他不正当利益；
（五）泄露国家秘密、商业秘密或者个人隐私；
（六）法律、法规禁止的其他行为。
禁止行为 · 「价格认定机构不得有下列行为：」
-/
def check_8bf2674a0b5d_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8bf2674a0b5d_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8bf2674a0b5d_7 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8bf2674a0b5d_7, and_assoc]
example : (check_8bf2674a0b5d_7 false false false false false false, check_8bf2674a0b5d_7 false false false false false true, check_8bf2674a0b5d_7 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第八条　价格认定人员应当遵守职业道德、纪律规范，不得有下列行为：
（一）提供虚假的价格认定结论；
（二）购买认定物品；
（三）索取、收受当事人财物或者谋取其他不正当利益；
（四）泄露国家秘密、商业秘密或者个人隐私；
（五）法律、法规禁止的其他行为。
禁止行为 · 「价格认定人员应当遵守职业道德、纪律规范，不得有下列行为：」
-/
def check_8bf2674a0b5d_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8bf2674a0b5d_8 (x1 x2 x3 x4 x5 : Bool) :
    check_8bf2674a0b5d_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8bf2674a0b5d_8, and_assoc]
example : (check_8bf2674a0b5d_8 false false false false false, check_8bf2674a0b5d_8 false false false false true, check_8bf2674a0b5d_8 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第十四条　价格认定事项有下列情形之一的，价格认定机构可以不予受理：
（一）价格认定事项不属于本机构受理范围的；
（二）经提出机关补正后，协作书或者相关材料仍然不符合要求的；
（三）应当提供有效的技术、质量等鉴定报告而未提供的；
（四）价格认定物品灭失或者与基准日状况发生较大变化，提出机关不能确定其在基准日状况的；
（五）不以价格数额作为定罪量刑依据的刑事案件涉及的珍贵文物、濒危动物及其制品、珍稀植物及其制品、毒品、淫秽物品、枪支、弹药等，不需要进行价格认定的。
任一情形 · 「价格认定事项有下列情形之一的，价格认定机构可以不予受理：」
-/
def check_8bf2674a0b5d_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8bf2674a0b5d_14 (x1 x2 x3 x4 x5 : Bool) :
    check_8bf2674a0b5d_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8bf2674a0b5d_14, and_assoc]
example : (check_8bf2674a0b5d_14 false false false false false, check_8bf2674a0b5d_14 false false false false true, check_8bf2674a0b5d_14 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第二十二条　有下列情形之一的，应当补充价格认定：
（一）提出机关增加认定内容的；
（二）原价格认定结论有遗漏的。
任一情形 · 「有下列情形之一的，应当补充价格认定：」
-/
def check_8bf2674a0b5d_22 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8bf2674a0b5d_22 (x1 x2 : Bool) :
    check_8bf2674a0b5d_22 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8bf2674a0b5d_22]
example : (check_8bf2674a0b5d_22 false false, check_8bf2674a0b5d_22 false true, check_8bf2674a0b5d_22 true false) =
    (false, true, true) := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第二十五条　提出机关对价格认定结论或者复核有异议的，可以在提出机关收到价格认定结论或者复核决定之日起六十日内，向作出该价格认定结论或者复核决定的价格认定机构的上一级价格认定机构逐级提出复核。
日数余量 · 「六十日内」
-/
def check_8bf2674a0b5d_25 := remaining .day 60
theorem rule_8bf2674a0b5d_25 (used : Nat) :
    (∃ r : Int, check_8bf2674a0b5d_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8bf2674a0b5d_25 .day 59, check_8bf2674a0b5d_25 .day 60, check_8bf2674a0b5d_25 .day 61, check_8bf2674a0b5d_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第二十七条　提出机关提出补充认定、重新认定、价格认定复核，应当提交价格认定协作书。
价格认定复核在受理复核之日起六十日内作出复核决定；另有约定的，在约定期限内作出。
补充认定、重新认定的程序和时限，参照价格认定的程序和时限执行。
日数余量 · 「六十日内」
-/
def check_8bf2674a0b5d_27 := remaining .day 60
theorem rule_8bf2674a0b5d_27 (used : Nat) :
    (∃ r : Int, check_8bf2674a0b5d_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8bf2674a0b5d_27 .day 59, check_8bf2674a0b5d_27 .day 60, check_8bf2674a0b5d_27 .day 61, check_8bf2674a0b5d_27 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第二十八条　价格认定机构违反本条例规定，有下列情形之一的，作出的价格认定结论无效：
（一）违反本条例第九条规定，应当回避而没有回避的；
（二）违反本条例第十二条第三款规定，对珠宝、玉石、字画、手表、贵重金属等特定财物，应当送有关专业机构作出技术、质量鉴定而没有鉴定的。
任一情形 · 「价格认定机构违反本条例规定，有下列情形之一的，作出的价格认定结论无效：」
-/
def check_8bf2674a0b5d_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8bf2674a0b5d_28 (x1 x2 : Bool) :
    check_8bf2674a0b5d_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8bf2674a0b5d_28]
example : (check_8bf2674a0b5d_28 false false, check_8bf2674a0b5d_28 false true, check_8bf2674a0b5d_28 true false) =
    (false, true, true) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第十三条　从事液化气经营的，应当向所在区县（自治县）燃气管理部门提交书面申请。区县（自治县）燃气管理部门应当自受理之日起十五个工作日内进行审查。对符合第十二条规定条件的，颁发燃气经营许可证；不符合第十二条规定条件的，不予颁发燃气经营许可证，并书面说明理由。
区县（自治县）燃气管理部门应当自颁发燃气经营许可证之日起三十日内向市燃气管理部门备案。
液化气经营者变更燃气经营许可证登记事项，应当向区县（自治县）燃气管理部门办理有关变更手续。
工作日数余量 · 「自治县）燃气管理部门应当自受理之日起十五个工作日内」
-/
def check_cd55c1200222_13 := remaining .workday 15
theorem rule_cd55c1200222_13 (used : Nat) :
    (∃ r : Int, check_cd55c1200222_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_cd55c1200222_13 .workday 14, check_cd55c1200222_13 .workday 15, check_cd55c1200222_13 .workday 16, check_cd55c1200222_13 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第三十一条　未取得燃气经营许可证擅自经营液化气的，冒用、使用伪造或使用转让的燃气经营许可证的，由燃气管理部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
违反本条例规定，液化气经营者不按照燃气经营许可证的规定从事燃气经营活动的，由燃气管理部门责令限期改正，处三万元以上二十万元以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
燃气经营许可证有效期满未申请延期继续经营的，责令停止经营，限期补办手续；逾期仍不办理手续继续经营的，依照第一款规定处罚。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_cd55c1200222_31 := inBand 5000000 50000000
theorem rule_cd55c1200222_31 (fen : Nat) :
    check_cd55c1200222_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cd55c1200222_31 4999999, check_cd55c1200222_31 5000000, check_cd55c1200222_31 50000000, check_cd55c1200222_31 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第三十二条　违反本条例第十三条第三款规定，未办理燃气经营许可证登记事项变更手续的，由区县（自治县）燃气管理部门责令改正，拒不改正的处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_cd55c1200222_32 := inBand 200000 500000
theorem rule_cd55c1200222_32 (fen : Nat) :
    check_cd55c1200222_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_cd55c1200222_32 199999, check_cd55c1200222_32 200000, check_cd55c1200222_32 500000, check_cd55c1200222_32 500001) =
    (false, true, true, false) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第三十三条　违反本条例第十六条规定，改建、扩建期间未中止经营活动的，由区县（自治县）燃气管理部门责令停止经营，拒不执行的处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_cd55c1200222_33 := inBand 300000 1000000
theorem rule_cd55c1200222_33 (fen : Nat) :
    check_cd55c1200222_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_cd55c1200222_33 299999, check_cd55c1200222_33 300000, check_cd55c1200222_33 1000000, check_cd55c1200222_33 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第三十四条　违反本条例第十七条规定，液化气经营者停业、歇业期间未采取有效措施妥善处置液化气储存设备、库存液化气的，由区县（自治县）燃气管理部门责令限期改正，逾期不改正的处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cd55c1200222_34 := inBand 500000 2000000
theorem rule_cd55c1200222_34 (fen : Nat) :
    check_cd55c1200222_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cd55c1200222_34 499999, check_cd55c1200222_34 500000, check_cd55c1200222_34 2000000, check_cd55c1200222_34 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第三十五条　液化气经营者违反本条例规定，有下列行为之一的，由区县（自治县）燃气管理部门或有关行政管理部门责令限期改正，逾期不改正的处一万元以上五万元以下罚款；情节严重的，吊销燃气经营许可证：
（一）违反本条例第二十四条第二项、第三项、第五项、第六项规定的；
（二）未按照国家有关规定提取、使用安全费用的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cd55c1200222_35 := inBand 1000000 5000000
theorem rule_cd55c1200222_35 (fen : Nat) :
    check_cd55c1200222_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cd55c1200222_35 999999, check_cd55c1200222_35 1000000, check_cd55c1200222_35 5000000, check_cd55c1200222_35 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第三十六条　液化气经营者违反本条例第二十五条规定，运输瓶装液化气未随车携带燃气经营许可证复印件的由区县（自治县）燃气管理部门责令改正，并处二千元罚款；委托无危险货物运输资格的单位、个人运输瓶装液化气的，由区县（自治县）燃气管理部门责令改正，并处五千元以上二万元以下罚款；情节严重的，吊销燃气经营许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cd55c1200222_36 := inBand 500000 2000000
theorem rule_cd55c1200222_36 (fen : Nat) :
    check_cd55c1200222_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cd55c1200222_36 499999, check_cd55c1200222_36 500000, check_cd55c1200222_36 2000000, check_cd55c1200222_36 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第三十八条　燃气管理部门及其工作人员有下列情形之一，对有关责任人员给予行政处分：
（一）利用职务上的便利收受他人财物或谋取其他利益，对不符合本条例规定条件的给予行政许可或超越法定职权给予行政许可的；
（二）发现违反本条例规定行为不依法查处的；
（三）对依法取得行政许可的单位或个人不履行监督管理职责，发现不具备本条例规定条件不撤销行政许可的。
任一情形 · 「燃气管理部门及其工作人员有下列情形之一，对有关责任人员给予行政处分：」
-/
def check_cd55c1200222_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cd55c1200222_38 (x1 x2 x3 : Bool) :
    check_cd55c1200222_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cd55c1200222_38, and_assoc]
example : (check_cd55c1200222_38 false false false, check_cd55c1200222_38 false false true, check_cd55c1200222_38 true false false) =
    (false, true, true) := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文
第十四条　需要变更港口岸线使用主体，但不改变港口岸线用途的，由港口岸线使用权出让人与港口岸线使用权受让人向港口岸线审批机关提出变更申请，审批机关应当在十个工作日内作出决定。
改变港口岸线用途的，应当重新申请港口岸线使用许可。
工作日数余量 · 「十个工作日内」
-/
def check_cc0e1a55e400_14 := remaining .workday 10
theorem rule_cc0e1a55e400_14 (used : Nat) :
    (∃ r : Int, check_cc0e1a55e400_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_cc0e1a55e400_14 .workday 9, check_cc0e1a55e400_14 .workday 10, check_cc0e1a55e400_14 .workday 11, check_cc0e1a55e400_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文
第十六条　使用港口岸线禁止下列行为：
（一）擅自占用或者超出许可范围、用途及期限使用港口岸线；
（二）擅自转让港口岸线使用权；
（三）伪造、涂改港口岸线使用许可证；
（四）可能影响港口岸线稳定或者毁坏港口岸线的活动；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「使用港口岸线禁止下列行为：」
-/
def check_cc0e1a55e400_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cc0e1a55e400_16 (x1 x2 x3 x4 x5 : Bool) :
    check_cc0e1a55e400_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cc0e1a55e400_16, and_assoc]
example : (check_cc0e1a55e400_16 false false false false false, check_cc0e1a55e400_16 false false false false true, check_cc0e1a55e400_16 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文
第十九条　港口经营，禁止下列行为：
（一）不正当竞争；
（二）租借、转让、涂改港口经营许可证；
（三）强迫他人接受服务；
（四）违反国家规定收取港口经营服务费；
（五）损害旅客或者托（承）运人利益、扰乱港口经营秩序的其他行为。
禁止行为 · 「港口经营，禁止下列行为：」
-/
def check_cc0e1a55e400_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cc0e1a55e400_19 (x1 x2 x3 x4 x5 : Bool) :
    check_cc0e1a55e400_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cc0e1a55e400_19, and_assoc]
example : (check_cc0e1a55e400_19 false false false false false, check_cc0e1a55e400_19 false false false false true, check_cc0e1a55e400_19 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文
第二十六条　港区内禁止下列行为：
（一）放置障碍物；
（二）向港区水域倾倒泥土、砂石和其他固体废物；
（三）违反有关规定排放超过规定标准的有毒、有害物质；
（四）在港区水域内从事养殖、种植和捕捞活动；
（五）损坏港区内的公共标志、港口公用基础设施；
（六）擅自在港区从事采掘、爆破、挖砂等活动；
（七）影响港口安全、作业和破坏、污染港区的其他行为。
禁止行为 · 「港区内禁止下列行为：」
-/
def check_cc0e1a55e400_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cc0e1a55e400_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cc0e1a55e400_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cc0e1a55e400_26, and_assoc]
example : (check_cc0e1a55e400_26 false false false false false false false, check_cc0e1a55e400_26 false false false false false false true, check_cc0e1a55e400_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文
第二十七条　违反本条例规定有下列行为之一的，由港航管理机构责令限期改正，处五千元以上五万元以下罚款，没收违法所得；情节严重的，由批准其使用港口岸线的行政机关吊销港口岸线使用许可证：
（一）超出许可范围、用途及期限使用港口岸线；
（二）擅自转让港口岸线使用权；
（三）伪造、涂改港口岸线使用许可证；
（四）从事可能影响港口岸线稳定或者毁坏港口岸线的活动。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_cc0e1a55e400_27 := inBand 500000 5000000
theorem rule_cc0e1a55e400_27 (fen : Nat) :
    check_cc0e1a55e400_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cc0e1a55e400_27 499999, check_cc0e1a55e400_27 500000, check_cc0e1a55e400_27 5000000, check_cc0e1a55e400_27 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文
第二十八条　未依法取得港口岸线使用许可证占用、使用港口岸线的，由港航管理机构没收违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cc0e1a55e400_28 := inBand 1000000 5000000
theorem rule_cc0e1a55e400_28 (fen : Nat) :
    check_cc0e1a55e400_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cc0e1a55e400_28 999999, check_cc0e1a55e400_28 1000000, check_cc0e1a55e400_28 5000000, check_cc0e1a55e400_28 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文
第三十条　违反本条例规定，在港口内储存、装卸、过驳国家禁止通过水路运输的危险货物的，由港航管理机构责令停止违法行为，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cc0e1a55e400_30 := inBand 1000000 5000000
theorem rule_cc0e1a55e400_30 (fen : Nat) :
    check_cc0e1a55e400_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cc0e1a55e400_30 999999, check_cc0e1a55e400_30 1000000, check_cc0e1a55e400_30 5000000, check_cc0e1a55e400_30 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文
第二十五条　建立湿地公园，应当具备下列条件：
（一）保护管理机构明确；
（二）土地权属清晰，相关权利主体同意作为湿地公园；
（三）边界四至与自然保护区、森林公园等其他自然保护地无重叠或者无交叉。
全部条件 · 「建立湿地公园，应当具备下列条件：」
-/
def check_9640681e89ec_25 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_9640681e89ec_25 (x1 x2 x3 : Bool) :
    check_9640681e89ec_25 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_9640681e89ec_25, and_assoc]
example : (check_9640681e89ec_25 true true true, check_9640681e89ec_25 true true false, check_9640681e89ec_25 false true true) =
    (true, false, false) := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文
第二十七条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧、滥采野生植物，过度捕捞、灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_9640681e89ec_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9640681e89ec_27 (x1 x2 x3 x4 x5 : Bool) :
    check_9640681e89ec_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9640681e89ec_27, and_assoc]
example : (check_9640681e89ec_27 false false false false false, check_9640681e89ec_27 false false false false true, check_9640681e89ec_27 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文
第三十一条　违反本条例规定，破坏或者擅自改变重要湿地保护界标的，由界标所在地区县（自治县）林业主管部门责令停止违法行为，限期恢复原状，并处五百元以上两千元以下罚款；情节严重的，处两千元以上五千元以下罚款；造成损失的，应当予以赔偿。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_9640681e89ec_31 := inBand 50000 200000
theorem rule_9640681e89ec_31 (fen : Nat) :
    check_9640681e89ec_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9640681e89ec_31 49999, check_9640681e89ec_31 50000, check_9640681e89ec_31 200000, check_9640681e89ec_31 200001) =
    (false, true, true, false) := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文
第三十三条　违反本条例规定，建设项目擅自占用国家重要湿地，或者占用重要湿地未依法恢复、重建湿地的，依照《中华人民共和国湿地保护法》予以处罚。
擅自占用一般湿地的，由区县（自治县）林业等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，逾期未改正的，按照违法占用湿地的面积，处每平方米一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_9640681e89ec_33 := inBand 10000 50000
theorem rule_9640681e89ec_33 (fen : Nat) :
    check_9640681e89ec_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9640681e89ec_33 9999, check_9640681e89ec_33 10000, check_9640681e89ec_33 50000, check_9640681e89ec_33 50001) =
    (false, true, true, false) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文
第二十九条　  烟叶收购工作人员利用职务之便收受钱物或在烟叶收购中短斤少两、压级压价、提级提价的，由烟草专卖行政主管部门处以五百元以上五千元以下的罚款，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a833291cc530_29 := inBand 50000 500000
theorem rule_a833291cc530_29 (fen : Nat) :
    check_a833291cc530_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a833291cc530_29 49999, check_a833291cc530_29 50000, check_a833291cc530_29 500000, check_a833291cc530_29 500001) =
    (false, true, true, false) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文
第三十一条　  生产、销售假冒伪劣烟草制品的，由烟草专卖行政主管部门依法责令其停止生产、销售，没收其生产、销售的假冒伪劣烟草制品、违法所得以及用于生产假冒伪劣烟草制品的原辅材料、包装物、生产工具，并处违法生产、销售假冒伪劣烟草制品货值金额一倍以上三倍以下的罚款；情节严重的，由市场监督管理部门吊销营业执照；构成犯罪的，依法追究刑事责任。
为假冒伪劣烟草专卖品的生产、销售提供场地、存储、运输服务的，没收服务收入，并处服务收入一倍以上三倍以下的罚款；无服务收入或服务收入无法计算的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a833291cc530_31 := inBand 500000 5000000
theorem rule_a833291cc530_31 (fen : Nat) :
    check_a833291cc530_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a833291cc530_31 499999, check_a833291cc530_31 500000, check_a833291cc530_31 5000000, check_a833291cc530_31 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文
第三十三条　  烟草专卖零售经营者向未成年人出售烟草制品的，责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销相关许可证，可以并处五万元以上五十万元以下罚款。
烟草专卖零售经营者在经营地点未亮证经营的，处警告或五十元罚款。
烟草专卖零售经营者未在烟草专卖零售许可证核定地点经营的，责令在五日内改正，逾期不改的，处二百元以上二千元以下罚款。
零售未加贴（印）当地烟草专卖标识的卷烟、雪茄烟的，由烟草专卖行政主管部门责令其改正，并处五十元以上一千元以下的罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_a833291cc530_33 := inBand 5000000 50000000
theorem rule_a833291cc530_33 (fen : Nat) :
    check_a833291cc530_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a833291cc530_33 4999999, check_a833291cc530_33 5000000, check_a833291cc530_33 50000000, check_a833291cc530_33 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文
第三十四条　  销售走私烟草专卖品、出口倒流国产烟、未缴付关税而流出免税店和保税区的烟草专卖品的，由烟草专卖、海关或市场监督管理等行政部门没收走私烟草专卖品和销售收入，并处违法经营走私烟草专卖品货值一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
为走私烟草专卖品提供存储、运输服务的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a833291cc530_34 := inBand 500000 5000000
theorem rule_a833291cc530_34 (fen : Nat) :
    check_a833291cc530_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a833291cc530_34 499999, check_a833291cc530_34 500000, check_a833291cc530_34 5000000, check_a833291cc530_34 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文
第三十六条　  违法生产、销售、使用烟草专卖标识的，由烟草专卖行政主管部门责令停止生产、销售、使用烟草专卖标识，没收违法生产、销售、使用的烟草专卖标识、违法所得及用于生产、销售烟草专卖标识的工具、设备和其他相关物资，并处违法生产、销售烟草专卖标识货值金额或违法使用烟草专卖标识的烟草专卖品货值金额一倍以上三倍以下的罚款；违法所得无法计算的，处五千元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a833291cc530_36 := inBand 500000 5000000
theorem rule_a833291cc530_36 (fen : Nat) :
    check_a833291cc530_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a833291cc530_36 499999, check_a833291cc530_36 500000, check_a833291cc530_36 5000000, check_a833291cc530_36 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文
第十七条　违反本条例规定，有下列情形之一的，由公安机关责令停止燃放，处一百元以上两百元以下的罚款；情节严重的，处两百元以上五百元以下的罚款；构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚：
（一）在禁放区域或者场所燃放烟花爆竹的；
（二）违反本条例第十条安全燃放规定的。
罚款区间 · 「一百元以上两百元以下的罚款」
-/
def check_2ec2ddb23cfc_17 := inBand 10000 20000
theorem rule_2ec2ddb23cfc_17 (fen : Nat) :
    check_2ec2ddb23cfc_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_2ec2ddb23cfc_17 9999, check_2ec2ddb23cfc_17 10000, check_2ec2ddb23cfc_17 20000, check_2ec2ddb23cfc_17 20001) =
    (false, true, true, false) := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文
第十八条　从事烟花爆竹零售的经营者销售非法生产、经营的烟花爆竹的，由应急管理部门责令停止违法行为，没收非法经营的物品及违法所得，并处一千元以上五千元以下的罚款；情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_2ec2ddb23cfc_18 := inBand 100000 500000
theorem rule_2ec2ddb23cfc_18 (fen : Nat) :
    check_2ec2ddb23cfc_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2ec2ddb23cfc_18 99999, check_2ec2ddb23cfc_18 100000, check_2ec2ddb23cfc_18 500000, check_2ec2ddb23cfc_18 500001) =
    (false, true, true, false) := by decide

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文
第十四条　单位和个人应按照国家和市规定的标准，搞好室内卫生和规定范围内的室外环境卫生，爱护城市环境卫生。禁止下列行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟头及各种食品包装等废弃物；
（二）乱倒垃圾、建筑渣土、污水、粪便等；
（三）在市区内饲养家畜、家禽；
（四）携带犬、猫等宠物乘坐公共交通工具，进入区县（自治县）政府所在地城区市场、商场（店）、饭店、餐厅、医院、学校、展览馆、博物馆、影剧院、体育场（馆）、游乐场、候车厅、候机室及其他室内公共场所。
禁止行为 · 「禁止下列行为：」
-/
def check_bd80839530a4_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bd80839530a4_14 (x1 x2 x3 x4 : Bool) :
    check_bd80839530a4_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bd80839530a4_14, and_assoc]
example : (check_bd80839530a4_14 false false false false, check_bd80839530a4_14 false false false true, check_bd80839530a4_14 true false false false) =
    (false, true, true) := by decide

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文
第十八条　申请设立灭防老鼠、苍蝇、蚊子、蟑螂有偿服务专业机构的单位或个人，经工商行政部门登记注册后，应在五个工作日内持工商营业执照到所在地区县（自治县）爱卫会办公室备案。
工作日数余量 · 「五个工作日内」
-/
def check_bd80839530a4_18 := remaining .workday 5
theorem rule_bd80839530a4_18 (used : Nat) :
    (∃ r : Int, check_bd80839530a4_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bd80839530a4_18 .workday 4, check_bd80839530a4_18 .workday 5, check_bd80839530a4_18 .workday 6, check_bd80839530a4_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文
第二十九条　违反第十七条规定，不进行灭杀、灭防活动的，由市或区县（自治县）爱卫会办公室责令限期改正，逾期不改的，由爱卫会办公室指定专业机构代为灭杀、灭防，其发生的费用由相关单位承担，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_bd80839530a4_29 := inBand 50000 200000
theorem rule_bd80839530a4_29 (fen : Nat) :
    check_bd80839530a4_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_bd80839530a4_29 49999, check_bd80839530a4_29 50000, check_bd80839530a4_29 200000, check_bd80839530a4_29 200001) =
    (false, true, true, false) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第十条　新建物业在出售前，建设单位应当根据本条例第八条第一款、第九条的规定划定物业管理区域，并向物业所在地的区县（自治县）住房城乡建设主管部门备案。区县（自治县）住房城乡建设主管部门认为建设单位划定的物业管理区域不符合本条例第八条第一款、第九条规定的，应当自收到备案申请之日起二十日内书面通知建设单位重新划定。
建设单位在销售物业时，应当将经备案确认的物业管理区域在商品房买卖合同中明示。
日数余量 · 「自收到备案申请之日起二十日内」
-/
def check_53b44a05d5c7_10 := remaining .day 20
theorem rule_53b44a05d5c7_10 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_53b44a05d5c7_10 .day 19, check_53b44a05d5c7_10 .day 20, check_53b44a05d5c7_10 .day 21, check_53b44a05d5c7_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第十七条　街道办事处、乡（镇）人民政府应当自收到书面申请后三十日内通知建设单位或者物业服务企业报送物业建筑面积、物业出售时间、业主清册和联系方式、共有设施设备交接资料等材料，并负责核对材料和指导成立首次业主大会会议筹备组。
建设单位或者物业服务企业应当自收到街道办事处、乡（镇）人民政府通知后十日内报送材料，协助成立筹备组，并在物业管理区域内为筹备组和业主大会的活动提供相应的人力、场地支持。
筹备组成员由业主代表、街道办事处、乡（镇）人民政府、社区党组织、辖区公安派出所、居（村）民委员会和建设单位派员共同组成。其中，业主代表应当符合本条例第二十六条的规定要求，且人数所占比例不低于筹备组总人数的百分之五十。筹备组成员中的业主代表，应当由街道办事处、乡（镇）人民政府组织业主推荐产生，并告知全体业主。筹备组组长由街道办事处、乡（镇）人民政府派员担任。
筹备组成员名单应当自成立之日起三日内予以公示。业主对筹备组成员有异议的，由街道办事处、乡（镇）人民政府协调解决。筹备组成员名单确定后，应当予以公告。
日数余量 · 「三十日内」
-/
def check_53b44a05d5c7_17 := remaining .day 30
theorem rule_53b44a05d5c7_17 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53b44a05d5c7_17 .day 29, check_53b44a05d5c7_17 .day 30, check_53b44a05d5c7_17 .day 31, check_53b44a05d5c7_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第十九条　筹备组应当自成立之日起三十日内组织召开首次筹备工作会议。
筹备组应当自成立之日起六个月内组织召开首次业主大会会议。业主委员会选举产生之日起，筹备组自行解散。
筹备组成员连续三次无故不参加筹备会议的，其成员资格自动终止。逾期未召开首次业主大会会议的，或者半数以上筹备组成员提出辞职或者成员资格终止的，筹备组自行解散。
筹备组按期组织召开首次业主大会会议但选举产生的业主委员会成员人数低于规定人数下限时，筹备组决定在未当选的候选人中及时补选一次的，筹备组工作期限可以延长三十日。
日数余量 · 「自成立之日起三十日内」
-/
def check_53b44a05d5c7_19 := remaining .day 30
theorem rule_53b44a05d5c7_19 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53b44a05d5c7_19 .day 29, check_53b44a05d5c7_19 .day 30, check_53b44a05d5c7_19 .day 31, check_53b44a05d5c7_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第二十四条　业主大会会议分为定期会议和临时会议。业主大会定期会议应当按照业主大会议事规则的规定召开。有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）占总人数百分之二十以上业主以书面形式提议的；
（二）发生重大事故或者紧急事件需要业主大会决定的；
（三）管理规约或者业主大会议事规则规定的其他情形。
召开业主大会会议，业主委员会应当邀请物业所在地街道办事处、乡（镇）人民政府和居（村）民委员会参加。
业主委员会不依法及时组织召开业主大会会议的，街道办事处、乡（镇）人民政府应当责令其限期组织召开。业主委员会逾期未组织召开的，街道办事处、乡（镇）人民政府或者受其委托的居（村）民委员会应当自业主委员会逾期之日起三十日内组织召开。
业主大会对物业管理事项已作出决定的，业主委员会在业主大会决定之日起一年内不得就同一事项组织召开业主大会会议；但是，业主大会决定被依法撤销的除外。
日数余量 · 「自业主委员会逾期之日起三十日内」
-/
def check_53b44a05d5c7_24 := remaining .day 30
theorem rule_53b44a05d5c7_24 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53b44a05d5c7_24 .day 29, check_53b44a05d5c7_24 .day 30, check_53b44a05d5c7_24 .day 31, check_53b44a05d5c7_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第二十七条　业主委员会应当自选举产生之日起三十日内，持下列文件向物业所在地街道办事处、乡（镇）人民政府备案，并予以公示：
（一）业主委员会名称，业主委员会主任、副主任、成员名单和身份证明；
（二）管理规约；
（三）业主大会议事规则；
（四）业主委员会办公场地、联系方式；
（五）业主大会会议表决结果及决议。
公示期内，业主认为业主委员会的产生过程违反程序或者存在弄虚作假等情况的，可以向物业所在地街道办事处、乡（镇）人民政府申请核实。街道办事处、乡（镇）人民政府应当自收到申请之日起三十日内进行核实，根据核实情况作出处理决定，并及时向申请人反馈。
本条第一款第一项至第四项发生变更的，业主委员会应当自变更之日起三十日内重新备案和公示。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_53b44a05d5c7_27 := remaining .day 30
theorem rule_53b44a05d5c7_27 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53b44a05d5c7_27 .day 29, check_53b44a05d5c7_27 .day 30, check_53b44a05d5c7_27 .day 31, check_53b44a05d5c7_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第三十四条　业主委员会成员有下列情形之一的，其成员职务自行终止：
（一）不再是业主的；
（二）丧失民事行为能力的；
（三）任职期间被依法追究刑事责任的；
（四）存在本条例第三十三条规定的禁止性行为且受到行政处罚的；
（五）以书面形式向业主大会或者业主委员会提出辞职的；
（六）法律、法规以及管理规约、业主大会议事规则规定的其他情形。
任一情形 · 「业主委员会成员有下列情形之一的，其成员职务自行终止：」
-/
def check_53b44a05d5c7_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_53b44a05d5c7_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_53b44a05d5c7_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_53b44a05d5c7_34, and_assoc]
example : (check_53b44a05d5c7_34 false false false false false false, check_53b44a05d5c7_34 false false false false false true, check_53b44a05d5c7_34 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第三十五条　业主委员会成员受业主监督。业主大会有权罢免业主委员会成员。
百分之二十以上业主联名，可以向街道办事处、乡（镇）人民政府书面提出对业主委员会成员的罢免要求。街道办事处、乡（镇）人民政府应当自接到罢免要求之日起三十日内书面通知业主委员会限期召开业主大会会议，由业主大会作出是否予以罢免的决定。业主委员会逾期不组织召开的，由街道办事处、乡（镇）人民政府组织召开。
日数余量 · 「自接到罢免要求之日起三十日内」
-/
def check_53b44a05d5c7_35 := remaining .day 30
theorem rule_53b44a05d5c7_35 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53b44a05d5c7_35 .day 29, check_53b44a05d5c7_35 .day 30, check_53b44a05d5c7_35 .day 31, check_53b44a05d5c7_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第三十八条　业主委员会任期届满前九十日，应当书面报告街道办事处、乡（镇）人民政府。街道办事处、乡（镇）人民政府应当自收到报告之日起三十日内成立换届改选筹备组，由换届改选筹备组组织召开业主大会会议，选举新一届业主委员会。换届改选筹备组人员构成依照本条例第十七条第三款、第四款规定执行。
换届改选筹备组组织选举新一届业主委员会未成功的，可以在九十日内补选一次；补选仍未成功的，换届改选筹备组自行解散。自换届改选筹备组解散之日起满六个月后，占总人数百分之二十以上的业主书面申请物业所在地街道办事处、乡（镇）人民政府重新选举业主委员会的，街道办事处、乡（镇）人民政府应当在收到申请后组织召开业主大会会议，重新选举产生新一届业主委员会。
自换届改选筹备组产生至新一届业主委员会选举产生期间，业主委员会不得组织召开业主大会会议对下列事项作出决定：
（一）选聘、解聘物业服务企业；
（二）除管理规约规定情形之外的物业维修、更新、改造等重大事项；
（三）处分业主共有财产；
（四）其他重大事项。
业主委员会任期届满，应当自行解散。业主委员会逾期未自行解散的，由街道办事处、乡（镇）人民政府公告业主委员会解散。
日数余量 · 「自收到报告之日起三十日内」
-/
def check_53b44a05d5c7_38 := remaining .day 30
theorem rule_53b44a05d5c7_38 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53b44a05d5c7_38 .day 29, check_53b44a05d5c7_38 .day 30, check_53b44a05d5c7_38 .day 31, check_53b44a05d5c7_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第四十一条　业主委员会成员职务终止或者被罢免的，或者业主委员会解散的，应当在十日内移交其保管的有关财务凭证、业主清册、会议纪要等档案资料、印章及其他属于全体业主所有的财物。
业主委员会成员职务终止或者被罢免的，向业主委员会移交。业主委员会解散的，向新一届业主委员会移交；未选举产生新一届业主委员会的，向物业所在地居（村）民委员会移交，由其暂时代管。
未在规定时间内移交的，由物业所在地街道办事处、乡（镇）人民政府责令其七日内移交，物业所在地公安机关应当协助解决。
日数余量 · 「十日内」
-/
def check_53b44a05d5c7_41 := remaining .day 10
theorem rule_53b44a05d5c7_41 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_53b44a05d5c7_41 .day 9, check_53b44a05d5c7_41 .day 10, check_53b44a05d5c7_41 .day 11, check_53b44a05d5c7_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第四十五条　建设单位应当参照市住房城乡建设主管部门会同市市场监督管理部门制定的前期物业服务合同示范文本与选聘的物业服务企业签订书面前期物业服务合同，并自签订后十五日内报物业所在地区县（自治县）住房城乡建设主管部门备案。
业主委员会或者暂时代行业主委员会职责的物业所在地居（村）民委员会与业主大会决定选聘的物业服务企业依法签订的物业服务合同生效时，前期物业服务合同终止。
日数余量 · 「十五日内」
-/
def check_53b44a05d5c7_45 := remaining .day 15
theorem rule_53b44a05d5c7_45 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_53b44a05d5c7_45 .day 14, check_53b44a05d5c7_45 .day 15, check_53b44a05d5c7_45 .day 16, check_53b44a05d5c7_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第五十条　物业服务企业应当自物业交接后三十日内，按照市住房城乡建设主管部门制定的示范文本，持下列资料向区县（自治县）住房城乡建设主管部门办理物业承接查验备案：
（一）物业承接查验协议；
（二）建设单位移交资料清单；
（三）查验记录；
（四）交接记录；
（五）其他承接查验有关的文件。
物业交付时，物业服务企业应当将物业承接查验备案情况书面告知业主。物业服务企业应当将物业承接查验资料建档保存。物业承接查验档案属于全体业主所有，业主有权免费查询。
建设单位将不符合交付条件的物业交付使用，或者物业服务企业擅自承接未经查验的物业，因房屋质量、物业共有部位、共有设施设备缺陷给业主造成损害的，应当依法承担赔偿责任。
日数余量 · 「三十日内」
-/
def check_53b44a05d5c7_50 := remaining .day 30
theorem rule_53b44a05d5c7_50 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53b44a05d5c7_50 .day 29, check_53b44a05d5c7_50 .day 30, check_53b44a05d5c7_50 .day 31, check_53b44a05d5c7_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第五十七条　业主委员会应当参照市住房城乡建设主管部门会同市市场监督管理部门制定的物业服务合同示范文本与业主大会选聘的物业服务企业签订书面物业服务合同，并移交物业档案。
物业服务合同需经业主大会审议通过。在提交业主大会审议前，业主委员会应当将物业服务合同草案予以公示，充分听取业主意见。
物业服务企业应当自物业服务合同订立或者变更之日起十五日内，报物业所在地区县（自治县）住房城乡建设主管部门备案，并予以公告，同时抄送街道办事处、乡（镇）人民政府。
日数余量 · 「自物业服务合同订立或者变更之日起十五日内」
-/
def check_53b44a05d5c7_57 := remaining .day 15
theorem rule_53b44a05d5c7_57 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_53b44a05d5c7_57 .day 14, check_53b44a05d5c7_57 .day 15, check_53b44a05d5c7_57 .day 16, check_53b44a05d5c7_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第八十二条　业主转让或者出租物业时，应当将管理规约内容、物业服务费用标准等事项告知受让人或者承租人，并自物业转让合同或者租赁合同签订之日起十五日内，将物业转让或者出租情况告知业主委员会和物业服务企业。业主转让物业的，应当结清物业服务费。
日数余量 · 「自物业转让合同或者租赁合同签订之日起十五日内」
-/
def check_53b44a05d5c7_82 := remaining .day 15
theorem rule_53b44a05d5c7_82 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_82 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_53b44a05d5c7_82 .day 14, check_53b44a05d5c7_82 .day 15, check_53b44a05d5c7_82 .day 16, check_53b44a05d5c7_82 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第九十二条　业主、物业使用人对物业服务企业在物业管理活动中侵害自己合法权益的行为，可以向物业所在地街道办事处、乡（镇）人民政府、区县（自治县）住房城乡建设主管部门投诉，街道办事处、乡（镇）人民政府、区县（自治县）住房城乡建设主管部门应当及时受理，并自受理之日起三十日内将处理结果回复投诉人。属于其他部门职责的，告知投诉人向相关部门投诉。
日数余量 · 「自受理之日起三十日内」
-/
def check_53b44a05d5c7_92 := remaining .day 30
theorem rule_53b44a05d5c7_92 (used : Nat) :
    (∃ r : Int, check_53b44a05d5c7_92 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53b44a05d5c7_92 .day 29, check_53b44a05d5c7_92 .day 30, check_53b44a05d5c7_92 .day 31, check_53b44a05d5c7_92 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第一百条　建设单位有下列行为之一的，由物业所在地区县（自治县）住房城乡建设主管部门予以处罚：
（一）违反本条例第十条、第四十五条、第四十六条，未按照规定备案或者公示的，责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。
（二）违反本条例第十七条，未按照规定报送有关资料的，责令限期改正；逾期未改正的，予以通报，处一万元以上十万元以下罚款。
（三）违反本条例第四十四条，建设单位未通过公开招标方式或者未经批准擅自采用协议方式选聘物业服务企业，责令限期改正，给予警告，可以并处十万元以下罚款。
（四）违反本条例第五十一条，建设单位在物业管理区域内未按照规定配置物业服务用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
（五）违反本条例第五十二条，未按照规定移交资料的，责令限期改正；逾期未改正的，予以通报，处一万元以上十万元以下罚款。
（六）违反本条例第七十七条第二款、第三款，违反规定销售车位（库）的，或者对业主要求承租的车位（库）只售不租的，责令限期改正；逾期未改正的，处五万元以上二十五万元以下罚款。
（七）违反本条例第七十七条第二款、第四款，将未出售的车位（库）不优先出租给本区域内业主，或者出租给业主以外的单位或者个人期限超过六个月的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_53b44a05d5c7_100 := inBand 500000 5000000
theorem rule_53b44a05d5c7_100 (fen : Nat) :
    check_53b44a05d5c7_100 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_53b44a05d5c7_100 499999, check_53b44a05d5c7_100 500000, check_53b44a05d5c7_100 5000000, check_53b44a05d5c7_100 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第一百零一条　物业服务企业有下列行为之一的，由物业所在地区县（自治县）住房城乡建设主管部门予以处罚：
（一）违反本条例第十七条，未按照规定报送有关资料的，责令限期改正；逾期未改正的，予以通报，处一万元以上十万元以下罚款。
（二）违反本条例第五十条，未按照规定办理物业承接查验备案的，责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
（三）违反本条例第五十二条，未按照规定移交资料的，责令限期改正；逾期未改正的，予以通报，处一万元以上十万元以下罚款。
（四）违反本条例第五十四条、第六十一条，未按照规定填报或者公示信息的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
（五）违反本条例第五十七条，未将物业服务合同报送备案的，责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。
（六）违反本条例第六十四条，未制定安全防范应急预案的，责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
（七）违反本条例第六十六条、第六十八条，擅自停止物业服务的，或者被解聘的物业服务企业、物业服务合同终止的物业服务企业拒不退出物业管理区域或者退出时不履行相关义务的，责令限期改正；逾期未改正的，处十万元以上三十万元以下罚款，并在一年内不得参加物业管理招标投标活动。
（八）违反本条例第六十条、第八十四条，擅自利用物业共有部位、共有设施设备进行广告宣传和经营等活动的，擅自设置或者允许他人设置临时摊点的，责令限期改正，给予警告，并处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_53b44a05d5c7_101 := inBand 1000000 3000000
theorem rule_53b44a05d5c7_101 (fen : Nat) :
    check_53b44a05d5c7_101 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_53b44a05d5c7_101 999999, check_53b44a05d5c7_101 1000000, check_53b44a05d5c7_101 3000000, check_53b44a05d5c7_101 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第十六条　特种设备使用单位应当在特种设备投入使用前或者投入使用后三十日内，到特种设备使用地区县（自治县）特种设备安全监督管理部门办理使用登记，取得特种设备使用登记证书。
特种设备使用登记证书的登记事项发生变更的，特种设备使用单位应当依法办理变更登记，方可继续使用。
跨登记机关行政区域移装特种设备，使用单位应当向移入地区县（自治县）特种设备安全监督管理部门重新申请使用登记。
日数余量 · 「三十日内」
-/
def check_27101f8a98b3_16 := remaining .day 30
theorem rule_27101f8a98b3_16 (used : Nat) :
    (∃ r : Int, check_27101f8a98b3_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27101f8a98b3_16 .day 29, check_27101f8a98b3_16 .day 30, check_27101f8a98b3_16 .day 31, check_27101f8a98b3_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第二十二条　特种设备使用单位应当对拟停用一年以上的特种设备采取有效的保护措施，设置停用标志，并在停用后三十日内告知原使用登记机关。
重新启用停用的特种设备时应当自行检查，并告知原使用登记机关。超过定期检验有效期的，应当按照定期检验的规定进行检验。
日数余量 · 「三十日内」
-/
def check_27101f8a98b3_22 := remaining .day 30
theorem rule_27101f8a98b3_22 (used : Nat) :
    (∃ r : Int, check_27101f8a98b3_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27101f8a98b3_22 .day 29, check_27101f8a98b3_22 .day 30, check_27101f8a98b3_22 .day 31, check_27101f8a98b3_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第四十一条　公众乘坐或者操作电梯、客运索道、大型游乐设施，应当遵守安全使用说明和安全注意事项的要求，服从有关工作人员的管理和指挥；遇有运行不正常时，应当按照安全指引，有序撤离。
乘坐电梯、客运索道、大型游乐设施不得有下列行为：
（一）使用明示处于非正常状态或者停用的电梯、客运索道、大型游乐设施；
（二）强行开启电梯、客运索道、大型游乐设施的层门、轿门、箱门或者强行阻挡关门；
（三）携带易燃易爆物品或者危险化学品搭乘乘客电梯、客运索道、大型游乐设施；
（四）破坏电梯、客运索道、大型游乐设施及其安全附件、安全保护装置、警示标志等相关设施设备；
（五）其他危及人身安全或者特种设备安全运行的行为。
禁止行为 · 「乘坐电梯、客运索道、大型游乐设施不得有下列行为：」
-/
def check_27101f8a98b3_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_27101f8a98b3_41 (x1 x2 x3 x4 x5 : Bool) :
    check_27101f8a98b3_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_27101f8a98b3_41, and_assoc]
example : (check_27101f8a98b3_41 false false false false false, check_27101f8a98b3_41 false false false false true, check_27101f8a98b3_41 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第四十九条　违反本条例第十条规定，特种设备生产单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款：
（一）法定代表人或者主要负责人变更后未按照规定备案的；
（二）单位名称或者单位地址变更后未按照规定申请办理变更手续的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_27101f8a98b3_49 := inBand 100000 500000
theorem rule_27101f8a98b3_49 (fen : Nat) :
    check_27101f8a98b3_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_27101f8a98b3_49 99999, check_27101f8a98b3_49 100000, check_27101f8a98b3_49 500000, check_27101f8a98b3_49 500001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十条　违反本条例第十二条第一项规定，特种设备销售单位未向购买人提供完整齐全出厂资料的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
违反本条例第十二条第二项规定，特种设备销售单位检查验收和销售记录保存时间不符合要求的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处三千元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_27101f8a98b3_50 := inBand 1000000 10000000
theorem rule_27101f8a98b3_50 (fen : Nat) :
    check_27101f8a98b3_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_27101f8a98b3_50 999999, check_27101f8a98b3_50 1000000, check_27101f8a98b3_50 10000000, check_27101f8a98b3_50 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十一条　违反本条例第十三条第三款规定，特种设备出租单位未向承租单位提供相关技术资料的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_27101f8a98b3_51 := inBand 1000000 10000000
theorem rule_27101f8a98b3_51 (fen : Nat) :
    check_27101f8a98b3_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_27101f8a98b3_51 999999, check_27101f8a98b3_51 1000000, check_27101f8a98b3_51 10000000, check_27101f8a98b3_51 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十二条　违反本条例第十四条第二项规定，特种设备使用单位超过允许的工作参数范围使用特种设备的，由特种设备安全监督管理部门责令停止使用有关特种设备，处三万元以上十五万元以下罚款；情节严重的，处十五万元以上三十万元以下罚款。
违反本条例第十四条第九项规定，特种设备使用单位委托未取得特种设备生产许可的单位进行安装、改造、修理的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「三万元以上十五万元以下罚款」
-/
def check_27101f8a98b3_52 := inBand 3000000 15000000
theorem rule_27101f8a98b3_52 (fen : Nat) :
    check_27101f8a98b3_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_27101f8a98b3_52 2999999, check_27101f8a98b3_52 3000000, check_27101f8a98b3_52 15000000, check_27101f8a98b3_52 15000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十三条　违反本条例第十九条第二款规定，特种设备销售单位销售、转让旧有特种设备未提供完整的安全技术档案的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_27101f8a98b3_53 := inBand 1000000 10000000
theorem rule_27101f8a98b3_53 (fen : Nat) :
    check_27101f8a98b3_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_27101f8a98b3_53 999999, check_27101f8a98b3_53 1000000, check_27101f8a98b3_53 10000000, check_27101f8a98b3_53 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十四条　违反本条例第二十一条规定，特种设备使用单位未将安全使用说明、安全注意事项和警示标志置于易于为公众注意的显著位置的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用有关特种设备或者停产停业整顿，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_27101f8a98b3_54 := inBand 2000000 10000000
theorem rule_27101f8a98b3_54 (fen : Nat) :
    check_27101f8a98b3_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_27101f8a98b3_54 1999999, check_27101f8a98b3_54 2000000, check_27101f8a98b3_54 10000000, check_27101f8a98b3_54 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十五条　违反本条例第二十二条规定，特种设备使用单位未遵守特种设备停用、重新启用要求的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_27101f8a98b3_55 := inBand 2000000 10000000
theorem rule_27101f8a98b3_55 (fen : Nat) :
    check_27101f8a98b3_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_27101f8a98b3_55 1999999, check_27101f8a98b3_55 2000000, check_27101f8a98b3_55 10000000, check_27101f8a98b3_55 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十六条　违反本条例第二十四条第二款规定，场地的经营管理单位允许证明文件不齐全或者过期的特种设备进场使用的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_27101f8a98b3_56 := inBand 200000 1000000
theorem rule_27101f8a98b3_56 (fen : Nat) :
    check_27101f8a98b3_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_27101f8a98b3_56 199999, check_27101f8a98b3_56 200000, check_27101f8a98b3_56 1000000, check_27101f8a98b3_56 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十七条　违反本条例第二十六条第二款规定，锅炉定型产品未进行能效测试和国家规定的主要大气污染物初始排放浓度测试的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_27101f8a98b3_57 := inBand 1000000 10000000
theorem rule_27101f8a98b3_57 (fen : Nat) :
    check_27101f8a98b3_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_27101f8a98b3_57 999999, check_27101f8a98b3_57 1000000, check_27101f8a98b3_57 10000000, check_27101f8a98b3_57 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第五十八条　违反本条例第二十七条规定，改造单位使用未经鉴定的改造设计文件对锅炉实施改造的，由特种设备安全监督管理部门责令改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_27101f8a98b3_58 := inBand 2000000 20000000
theorem rule_27101f8a98b3_58 (fen : Nat) :
    check_27101f8a98b3_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_27101f8a98b3_58 1999999, check_27101f8a98b3_58 2000000, check_27101f8a98b3_58 20000000, check_27101f8a98b3_58 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第六十一条　违反本条例第三十二条规定，氨制冷压力容器、氨制冷压力管道的使用单位未在使用场所配备氨气泄漏检测报警装置，或者未设置安全警示标志的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_27101f8a98b3_61 := inBand 1000000 10000000
theorem rule_27101f8a98b3_61 (fen : Nat) :
    check_27101f8a98b3_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_27101f8a98b3_61 999999, check_27101f8a98b3_61 1000000, check_27101f8a98b3_61 10000000, check_27101f8a98b3_61 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第六十二条　违反本条例第三十五条第一款规定，电梯层门钥匙、场（厂）内专用机动车辆启动钥匙未由特种设备使用单位统一管理的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_27101f8a98b3_62 := inBand 500000 3000000
theorem rule_27101f8a98b3_62 (fen : Nat) :
    check_27101f8a98b3_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_27101f8a98b3_62 499999, check_27101f8a98b3_62 500000, check_27101f8a98b3_62 3000000, check_27101f8a98b3_62 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第六十三条　违反本条例第三十六条第一款第一项规定，电梯使用单位未对电梯机房进行防尘和防高温处理的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款。
违反本条例第三十六条第一款第二项规定，电梯使用单位未开展日常巡查或者未按要求安排值守的，由特种设备安全监督管理部门责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_27101f8a98b3_63 := inBand 1000000 10000000
theorem rule_27101f8a98b3_63 (fen : Nat) :
    check_27101f8a98b3_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_27101f8a98b3_63 999999, check_27101f8a98b3_63 1000000, check_27101f8a98b3_63 10000000, check_27101f8a98b3_63 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第六十四条　违反本条例第三十六条第二款规定，电梯使用单位、电梯维保人员采取短接门锁回路、短接安全回路方式将故障电梯投入使用的，由特种设备安全监督管理部门责令改正，按照下列规定处理：
（一）对电梯使用单位处一万元以上十万元以下罚款；
（二）对电梯维保人员给予警告；造成事故的，吊销特种设备作业人员资格证书。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_27101f8a98b3_64 := inBand 1000000 10000000
theorem rule_27101f8a98b3_64 (fen : Nat) :
    check_27101f8a98b3_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_27101f8a98b3_64 999999, check_27101f8a98b3_64 1000000, check_27101f8a98b3_64 10000000, check_27101f8a98b3_64 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第六十五条　违反本条例第三十七条规定，电梯使用单位对应该开展安全评估的电梯未实施安全评估，或者未按照安全评估结论采取相应措施的，由特种设备安全监督管理部门责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_27101f8a98b3_65 := inBand 500000 3000000
theorem rule_27101f8a98b3_65 (fen : Nat) :
    check_27101f8a98b3_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_27101f8a98b3_65 499999, check_27101f8a98b3_65 500000, check_27101f8a98b3_65 3000000, check_27101f8a98b3_65 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第六十六条　违反本条例第四十一条第二款规定，乘坐电梯、客运索道、大型游乐设施不遵守相关规定的，由特种设备安全监督管理部门责令改正；情节严重的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_27101f8a98b3_66 := inBand 20000 100000
theorem rule_27101f8a98b3_66 (fen : Nat) :
    check_27101f8a98b3_66 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_27101f8a98b3_66 19999, check_27101f8a98b3_66 20000, check_27101f8a98b3_66 100000, check_27101f8a98b3_66 100001) =
    (false, true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第六十七条　违反本条例第四十五条第二款规定，未向特种设备安全监管信息平台上传相关信息的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_27101f8a98b3_67 := inBand 200000 1000000
theorem rule_27101f8a98b3_67 (fen : Nat) :
    check_27101f8a98b3_67 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_27101f8a98b3_67 199999, check_27101f8a98b3_67 200000, check_27101f8a98b3_67 1000000, check_27101f8a98b3_67 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文
第三十八条　违反本条例规定，冒用他人名义或者雇佣他人献血的，由卫生计生行政部门处以二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_fb96d22bf72a_38 := inBand 200000 1000000
theorem rule_fb96d22bf72a_38 (fen : Nat) :
    check_fb96d22bf72a_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fb96d22bf72a_38 199999, check_fb96d22bf72a_38 200000, check_fb96d22bf72a_38 1000000, check_fb96d22bf72a_38 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文
第三十九条　违反本条例规定，出租、出借无偿献血证的，由卫生计生行政部门处以一千元以上五千元以下的罚款；伪造、变造、买卖或者使用伪造、变造的无偿献血证的，按照《中华人民共和国治安管理处罚法》的规定进行处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_fb96d22bf72a_39 := inBand 100000 500000
theorem rule_fb96d22bf72a_39 (fen : Nat) :
    check_fb96d22bf72a_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fb96d22bf72a_39 99999, check_fb96d22bf72a_39 100000, check_fb96d22bf72a_39 500000, check_fb96d22bf72a_39 500001) =
    (false, true, true, false) := by decide

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文
第四十一条　违反本条例规定，医疗机构未依法执行临床用血规定的，由卫生计生行政部门责令限期改正；逾期未改正的，给予警告；情节严重的，并处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fb96d22bf72a_41 := inBand 1000000 3000000
theorem rule_fb96d22bf72a_41 (fen : Nat) :
    check_fb96d22bf72a_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fb96d22bf72a_41 999999, check_fb96d22bf72a_41 1000000, check_fb96d22bf72a_41 3000000, check_fb96d22bf72a_41 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第十七条　规划编制机关对可能造成不良生态环境影响并直接涉及公众生态环境权益的专项规划，除国家规定不予公开的情形外，应当在规划草案报送审批前，采取问卷调查、座谈会、论证会、听证会等形式，公开征求有关单位、专家和公众对生态环境影响报告书草案的意见。规划编制机关对征求社会意见情况的真实性负责。
规划编制机关应当在报规划审批机关前，将生态环境影响报告书报送生态环境主管部门审查。报送生态环境影响报告书时应当附具对有关单位、专家和公众意见采纳与不采纳情况及其理由的说明，并同时报送规划草案。
生态环境主管部门在收到生态环境影响报告书后，应当召集有关部门代表和专家组成审查小组，对生态环境影响报告书进行审查，审查小组应当提出书面审查意见。生态环境主管部门应当在审查小组提出书面审查意见之日起十日内将审查意见提交规划编制机关。
规划编制机关应当根据生态环境影响报告书结论和审查小组提出的审查意见，对规划草案进行修改完善，并对生态环境影响报告书结论和审查意见的采纳情况作出说明；不采纳的，应当说明理由。
日数余量 · 「十日内」
-/
def check_35b3ceb95a12_17 := remaining .day 10
theorem rule_35b3ceb95a12_17 (used : Nat) :
    (∃ r : Int, check_35b3ceb95a12_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_35b3ceb95a12_17 .day 9, check_35b3ceb95a12_17 .day 10, check_35b3ceb95a12_17 .day 11, check_35b3ceb95a12_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第十九条　依法应当进行生态环境影响评价的建设项目（以下统称建设项目），建设单位应当如实提供相关资料，自行或者委托技术单位对可能产生的生态环境影响进行全面或者专项评价，编制生态环境影响报告书或者生态环境影响报告表，在建设项目开工建设前报生态环境主管部门审批。
生态环境主管部门在收到建设项目生态环境影响报告书后，除国家规定不予公开的情形外，应当全文公开；发现建设项目未充分征求公众意见的，应当责成建设单位征求公众意见。
生态环境主管部门应当自收到建设项目生态环境影响报告书之日起六十日内，收到生态环境影响报告表之日起三十日内，作出审批决定并书面通知建设单位。符合条件的，核发建设项目生态环境影响报告书或者生态环境影响报告表批准书；不符合条件的，书面回复并说明理由。
生态环境主管部门受理建设项目生态环境影响评价申请后，可以对生态环境影响报告书或者生态环境影响报告表进行技术评估。技术评估的时间最长不超过三十日，不计入审批期限。
依法应当填报生态环境影响登记表的建设项目，建设单位应当在建设项目建成并投入生产运营前将生态环境影响登记表报生态环境主管部门备案。
日数余量 · 「自收到建设项目生态环境影响报告书之日起六十日内」
-/
def check_35b3ceb95a12_19 := remaining .day 60
theorem rule_35b3ceb95a12_19 (used : Nat) :
    (∃ r : Int, check_35b3ceb95a12_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_35b3ceb95a12_19 .day 59, check_35b3ceb95a12_19 .day 60, check_35b3ceb95a12_19 .day 61, check_35b3ceb95a12_19 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第四十二条　有下列情形之一的企业，应当实施强制性清洁生产审核：
（一）使用有毒、有害原料进行生产或者在生产中排放有毒、有害物质的；
（二）污染物排放超过国家或者本市规定的标准，或者虽未超过国家或者本市规定的排放标准，但超过重点污染物排放总量控制指标的；
（三）国家规定应当实施强制性清洁生产审核的其他情形。
任一情形 · 「有下列情形之一的企业，应当实施强制性清洁生产审核：」
-/
def check_35b3ceb95a12_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_35b3ceb95a12_42 (x1 x2 x3 : Bool) :
    check_35b3ceb95a12_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_35b3ceb95a12_42, and_assoc]
example : (check_35b3ceb95a12_42 false false false, check_35b3ceb95a12_42 false false true, check_35b3ceb95a12_42 true false false) =
    (false, true, true) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第六十七条　转让放射性同位素，其转入单位和其他生产经营者应当按照有关规定报市生态环境主管部门批准，转出市外的，应当在转出前向市生态环境主管部门报告。
转让活动完成后，转入、转出单位和其他生产经营者以及装备有放射性同位素的仪表的单位和其他生产经营者应当在二十日内持放射性同位素检定证书、放射源编码卡、放射性同位素使用场所辐射环境监测报告、放射性货包运输剂量证明等资料到市生态环境主管部门备案。
日数余量 · 「二十日内」
-/
def check_35b3ceb95a12_67 := remaining .day 20
theorem rule_35b3ceb95a12_67 (used : Nat) :
    (∃ r : Int, check_35b3ceb95a12_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_35b3ceb95a12_67 .day 19, check_35b3ceb95a12_67 .day 20, check_35b3ceb95a12_67 .day 21, check_35b3ceb95a12_67 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第六十八条　市外辐射工作单位需要将放射性同位素转移到本市使用的，应当在放射性同位素进入本市后辐射工作实施前持辐射安全许可证、放射性同位素检定证书、放射源编码卡以及在本市临时工作场所的辐射环境监测报告等资料到市生态环境主管部门办理放射性同位素异地使用备案手续，使用结束后二十日内，办理注销手续。
本市辐射工作单位需要将放射性同位素转移到市外使用的，应当于转移前十日内将放射性同位素的核素、活度、放射源编码、转移时间和地点、辐射安全负责人和经办人的联系方式、放射性货包运输剂量证明等内容向市生态环境主管部门报告。
日数余量 · 「二十日内」
-/
def check_35b3ceb95a12_68 := remaining .day 20
theorem rule_35b3ceb95a12_68 (used : Nat) :
    (∃ r : Int, check_35b3ceb95a12_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_35b3ceb95a12_68 .day 19, check_35b3ceb95a12_68 .day 20, check_35b3ceb95a12_68 .day 21, check_35b3ceb95a12_68 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第七十二条　Ⅰ类、Ⅱ类、Ⅲ类废旧放射源（含退役放射源，下同）应当及时交回生产单位或者返回原出口方。
Ⅳ类、Ⅴ类废旧放射源和无法交回生产单位或者返回原出口方的Ⅰ类、Ⅱ类、Ⅲ类废旧放射源以及其他放射性废物，应当及时送交有资质的放射性废物库集中贮存，并承担收贮费用。交回、返回或者送贮活动完成后二十日内，持废旧放射源回收证明或者放射性废物收贮证明向市生态环境主管部门备案。闲置三个月以上的放射源按照废旧放射源处理。
日数余量 · 「二十日内」
-/
def check_35b3ceb95a12_72 := remaining .day 20
theorem rule_35b3ceb95a12_72 (used : Nat) :
    (∃ r : Int, check_35b3ceb95a12_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_35b3ceb95a12_72 .day 19, check_35b3ceb95a12_72 .day 20, check_35b3ceb95a12_72 .day 21, check_35b3ceb95a12_72 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第九十条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款：
（一）生态环境风险隐患单位未按照规定落实生态环境风险防范措施的；
（二）事故责任单位未按照要求开展突发生态环境事件后评估、消除突发生态环境事件遗留的生态环境问题以及未根据后评估结论完善突发生态环境事件应急预案的。
擅自圈围、侵占、填堵城区范围内自然形成的水面、滩涂的，由水利部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_35b3ceb95a12_90 := inBand 1000000 10000000
theorem rule_35b3ceb95a12_90 (fen : Nat) :
    check_35b3ceb95a12_90 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_35b3ceb95a12_90 999999, check_35b3ceb95a12_90 1000000, check_35b3ceb95a12_90 10000000, check_35b3ceb95a12_90 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第九十一条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工：
（一）超过噪声排放标准排放建筑施工噪声的；
（二）未按照规定取得证明，在噪声敏感建筑物集中区域夜间进行产生噪声的建筑施工作业的。
因特殊需要必须连续施工作业，建设单位未按照规定公告附近居民的，由生态环境主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_35b3ceb95a12_91 := inBand 1000000 10000000
theorem rule_35b3ceb95a12_91 (fen : Nat) :
    check_35b3ceb95a12_91 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_35b3ceb95a12_91 999999, check_35b3ceb95a12_91 1000000, check_35b3ceb95a12_91 10000000, check_35b3ceb95a12_91 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第九十二条　违反本条例规定，造成社会生活噪声污染的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_35b3ceb95a12_92 := inBand 20000 100000
theorem rule_35b3ceb95a12_92 (fen : Nat) :
    check_35b3ceb95a12_92 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_35b3ceb95a12_92 19999, check_35b3ceb95a12_92 20000, check_35b3ceb95a12_92 100000, check_35b3ceb95a12_92 100001) =
    (false, true, true, false) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第九十三条　违反本条例规定，有下列情形之一的，由生态环境主管部门按照下列规定处理：
（一）放射性同位素转移到市外使用或者从市外转移到本市使用，未按照规定报告和备案的；
（二）运输放射性同位素、包装过放射性同位素的容器以及放射性废物未按照规定进行收集、包装、贮存的；
（三）辐射工作场所及其外环境的辐射剂量超过规定限值的。
对前款第一项行为，由生态环境主管部门责令限期改正，给予警告；逾期不改正的，由原发证机关暂扣或者吊销许可证。对前款第二项、第三项行为，由生态环境主管部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_35b3ceb95a12_93 := inBand 1000000 10000000
theorem rule_35b3ceb95a12_93 (fen : Nat) :
    check_35b3ceb95a12_93 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_35b3ceb95a12_93 999999, check_35b3ceb95a12_93 1000000, check_35b3ceb95a12_93 10000000, check_35b3ceb95a12_93 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第九十四条　违反本条例规定，擅自将未经生态环境风险评估的污染地块土壤或者经生态环境风险评估认定的污染土壤转移倾倒的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
前款规定的土壤为危险废物的，处二十万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下的罚款；造成严重后果的，处二百万元以上五百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_35b3ceb95a12_94 := inBand 10000000 100000000
theorem rule_35b3ceb95a12_94 (fen : Nat) :
    check_35b3ceb95a12_94 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_35b3ceb95a12_94 9999999, check_35b3ceb95a12_94 10000000, check_35b3ceb95a12_94 100000000, check_35b3ceb95a12_94 100000001) =
    (false, true, true, false) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第九十五条　违反本条例规定，有下列情形之一的，由生态环境主管部门报经有批准权的人民政府批准，责令停业、关闭：
（一）处罚之日起两年内因排放含重金属、持久性有机污染物等有毒物质超过污染物排放标准受到两次以上行政处罚，又实施前列行为的；
（二）被责令停产整治后拒不停产或者擅自恢复生产的；
（三）停产整治决定解除后，又实施同一违法行为的；
（四）法律法规规定的其他严重环境违法情节的。
任一情形 · 「违反本条例规定，有下列情形之一的，由生态环境主管部门报经有批准权的人民政府批准，责令停业、关闭：」
-/
def check_35b3ceb95a12_95 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_35b3ceb95a12_95 (x1 x2 x3 x4 : Bool) :
    check_35b3ceb95a12_95 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_35b3ceb95a12_95, and_assoc]
example : (check_35b3ceb95a12_95 false false false false, check_35b3ceb95a12_95 false false false true, check_35b3ceb95a12_95 true false false false) =
    (false, true, true) := by decide

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文
第三十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_37dd5b3ab33a_34 := reached 20251001
theorem rule_37dd5b3ab33a_34 (d : Nat) (h : check_37dd5b3ab33a_34 d) (later : Nat) (le : d ≤ later) :
    check_37dd5b3ab33a_34 later := reached_later h le
example : ¬ check_37dd5b3ab33a_34 20250930 ∧ check_37dd5b3ab33a_34 20251001 := by
  unfold check_37dd5b3ab33a_34 reached
  decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第五十八条　新建、改建或者扩建的建设项目配套生活垃圾分类收集设施未达到规划设计要求，或者未与主体工程、首期工程同时交付使用的，由城市管理主管部门、规划自然资源部门根据职责分工，责令限期改正，可以处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_087a2ec4ec71_58 := inBand 3000000 10000000
theorem rule_087a2ec4ec71_58 (fen : Nat) :
    check_087a2ec4ec71_58 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_087a2ec4ec71_58 2999999, check_087a2ec4ec71_58 3000000, check_087a2ec4ec71_58 10000000, check_087a2ec4ec71_58 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第五十九条　违反本条例规定，单位未在指定地点分类投放生活垃圾的，由城市管理主管部门责令改正；拒不改正的，处五万元以上五十万元以下罚款。
违反本条例规定，个人未在指定地点分类投放生活垃圾的，由城市管理主管部门责令改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_087a2ec4ec71_59 := inBand 5000000 50000000
theorem rule_087a2ec4ec71_59 (fen : Nat) :
    check_087a2ec4ec71_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_087a2ec4ec71_59 4999999, check_087a2ec4ec71_59 5000000, check_087a2ec4ec71_59 50000000, check_087a2ec4ec71_59 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第六十条　违反本条例规定，餐厨垃圾产生单位未定期向所在地的区县（自治县）城市管理主管部门申报餐厨垃圾的种类、数量等基本情况的，由城市管理主管部门责令限期申报；逾期未申报的，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_087a2ec4ec71_60 := inBand 50000 500000
theorem rule_087a2ec4ec71_60 (fen : Nat) :
    check_087a2ec4ec71_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_087a2ec4ec71_60 49999, check_087a2ec4ec71_60 50000, check_087a2ec4ec71_60 500000, check_087a2ec4ec71_60 500001) =
    (false, true, true, false) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第六十一条　违反本条例规定，管理责任人未按照要求设置收集容器或者指定投放地点的，由城市管理主管部门责令立即改正，处一千元以上一万元以下罚款。
违反本条例规定，管理责任人将其他垃圾交由不符合规定的单位进行经营性收集、运输或者处理的，由城市管理主管部门责令立即改正，处二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_087a2ec4ec71_61 := inBand 100000 1000000
theorem rule_087a2ec4ec71_61 (fen : Nat) :
    check_087a2ec4ec71_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_087a2ec4ec71_61 99999, check_087a2ec4ec71_61 100000, check_087a2ec4ec71_61 1000000, check_087a2ec4ec71_61 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第六十三条　违反本条例规定，生活垃圾收集、运输、处理单位将已分类投放的生活垃圾混合收集、运输，或者未分类接收并分类处理生活垃圾的，由城市管理主管部门责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_087a2ec4ec71_63 := inBand 500000 3000000
theorem rule_087a2ec4ec71_63 (fen : Nat) :
    check_087a2ec4ec71_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_087a2ec4ec71_63 499999, check_087a2ec4ec71_63 500000, check_087a2ec4ec71_63 3000000, check_087a2ec4ec71_63 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第六十四条　违反本条例规定，生活垃圾清扫、收集、运输单位有下列情形之一的，由城市管理主管部门责令限期改正，并按照下列规定进行处罚：
（一）未在运输工具显著位置标明所运输生活垃圾类别的，处一千元以上五千元以下的罚款；
（二）未将生活垃圾运输到指定转运站或者处理场所的，处五千元以上三万元以下的罚款；
（三）未建立或者未如实记录管理台账的，处五千元以上三万元以下的罚款。
任一情形 · 「违反本条例规定，生活垃圾清扫、收集、运输单位有下列情形之一的，由城市管理主管部门责令限期改正，并按照下列规定进行处罚：」
-/
def check_087a2ec4ec71_64 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_087a2ec4ec71_64 (x1 x2 x3 : Bool) :
    check_087a2ec4ec71_64 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_087a2ec4ec71_64, and_assoc]
example : (check_087a2ec4ec71_64 false false false, check_087a2ec4ec71_64 false false true, check_087a2ec4ec71_64 true false false) =
    (false, true, true) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第六十五条　违反本条例规定，生活垃圾集中转运设施的运营管理单位未按照规定密闭存放厨余垃圾和其他垃圾，或者存放时间超过二十四小时的，由城市管理主管部门责令限期改正，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_087a2ec4ec71_65 := inBand 100000 1000000
theorem rule_087a2ec4ec71_65 (fen : Nat) :
    check_087a2ec4ec71_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_087a2ec4ec71_65 99999, check_087a2ec4ec71_65 100000, check_087a2ec4ec71_65 1000000, check_087a2ec4ec71_65 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第六十六条　违反本条例规定，生活垃圾处理单位有下列情形之一的，由城市管理主管部门责令限期改正，并按照下列规定进行处罚：
（一）未建立或者未如实记录管理台账的，处五千元以上三万元以下的罚款；
（二）擅自处理市外生活垃圾或者生活垃圾以外的其他固体废物的，处五万元以上十万元以下的罚款。
任一情形 · 「违反本条例规定，生活垃圾处理单位有下列情形之一的，由城市管理主管部门责令限期改正，并按照下列规定进行处罚：」
-/
def check_087a2ec4ec71_66 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_087a2ec4ec71_66 (x1 x2 : Bool) :
    check_087a2ec4ec71_66 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_087a2ec4ec71_66]
example : (check_087a2ec4ec71_66 false false, check_087a2ec4ec71_66 false true, check_087a2ec4ec71_66 true false) =
    (false, true, true) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第二十条　电信服务应当接受公众的监督。
电信业务经营者应当对外公布投诉电话，设立电信服务投诉机构或者指定专人受理用户投诉，并应当在收到投诉之日起十五个工作日内处理结束并答复投诉者。
工作日数余量 · 「十五个工作日内」
-/
def check_e02e0e62e5fa_20 := remaining .workday 15
theorem rule_e02e0e62e5fa_20 (used : Nat) :
    (∃ r : Int, check_e02e0e62e5fa_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_e02e0e62e5fa_20 .workday 14, check_e02e0e62e5fa_20 .workday 15, check_e02e0e62e5fa_20 .workday 16, check_e02e0e62e5fa_20 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第二十五条　市电信主管部门在对电信业务经营者、电信用户以及其他有关单位或人员遵守国家有关电信管理的法律、法规的情况实施监督检查或者对电信用户的申诉案件进行调查时享有下列权力：
（一）询问受检查单位的有关人员并要求提供相关材料；
（二）进入受检查单位的工作场所，查阅、复印有关文件、记录、单据以及其他有关资料。
市电信主管部门进行调查或检查时，执法人员不得少于二人。执行调查或检查任务的执法人员，应当向当事人或其他有关人员出示证件。执法人员收集证据可以采取抽样取证的方法；在证据可能灭失或者以后难以取得的情况下，经市电信主管部门负责人批准，可以先行登记保存，但应当在七日内作出处理决定，在此期间，任何人不得擅自销毁或者转移证据。
市电信主管部门及其工作人员对涉及受调查当事人的商业秘密或隐私的信息负有保密义务。
日数余量 · 「七日内」
-/
def check_e02e0e62e5fa_25 := remaining .day 7
theorem rule_e02e0e62e5fa_25 (used : Nat) :
    (∃ r : Int, check_e02e0e62e5fa_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e02e0e62e5fa_25 .day 6, check_e02e0e62e5fa_25 .day 7, check_e02e0e62e5fa_25 .day 8, check_e02e0e62e5fa_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第二十六条　市电信主管部门的电信用户申诉受理机构（以下称申诉受理机构），受理电信用户在接受电信服务过程中与电信业务经营者发生的争议。
电信用户在使用电信业务或接受电信服务过程中与电信业务经营者发生争议，对电信业务经营者的答复不满意或者电信业务经营者在受理投诉之日起十五个工作日内不予答复的，可以向申诉受理机构申诉。
申诉受理机构应当在收到申诉之日作出是否受理的决定并通知申诉人。不予受理的应当说明理由。
申诉受理机构应当在受理申诉案件之日起三十日内进行调解，调解不成的，申诉人可以就所申诉的事项对被申诉人提起民事诉讼。
电信用户可以不经投诉、申诉程序，直接申请消费者权益保护组织处理，或者根据仲裁协议申请仲裁机构仲裁，或者直接向人民法院起诉。
工作日数余量 · 「十五个工作日内」
-/
def check_e02e0e62e5fa_26 := remaining .workday 15
theorem rule_e02e0e62e5fa_26 (used : Nat) :
    (∃ r : Int, check_e02e0e62e5fa_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_e02e0e62e5fa_26 .workday 14, check_e02e0e62e5fa_26 .workday 15, check_e02e0e62e5fa_26 .workday 16, check_e02e0e62e5fa_26 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第二十七条　有下列情形之一的，由市电信主管部门依照有关法律、法规的规定查处：
（一）电信建设项目未按规定办理审批手续或未按规定实行招投标；
（二）将电信建设项目肢解发包；
（三）电信建设项目未按规定办理质量监督手续；
（四）无通信工程设计及建设监理资质证或超越资质等级承接电信建设工程。
任一情形 · 「有下列情形之一的，由市电信主管部门依照有关法律、法规的规定查处：」
-/
def check_e02e0e62e5fa_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e02e0e62e5fa_27 (x1 x2 x3 x4 : Bool) :
    check_e02e0e62e5fa_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e02e0e62e5fa_27, and_assoc]
example : (check_e02e0e62e5fa_27 false false false false, check_e02e0e62e5fa_27 false false false true, check_e02e0e62e5fa_27 true false false false) =
    (false, true, true) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第二十八条　擅自改动或迁移他人电信线路或设施的，由市电信主管部门责令改正，处一万元以上十万元以下罚款。
在电信设施上擅自搭挂非电信管线的，由市电信主管部门责令限期拆除，可并处五千元以上一万元以下罚款；擅自进行施工作业危害电信设施安全的，由市电信主管部门配合规划、市政、公安等部门依法查处。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e02e0e62e5fa_28 := inBand 1000000 10000000
theorem rule_e02e0e62e5fa_28 (fen : Nat) :
    check_e02e0e62e5fa_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e02e0e62e5fa_28 999999, check_e02e0e62e5fa_28 1000000, check_e02e0e62e5fa_28 10000000, check_e02e0e62e5fa_28 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第二十九条　有下列情形之一的，由市电信主管部门责令改正，处十万元以上一百万元以下罚款；情节严重的，责令停业整顿：
（一）通过协议、一致行动或其他方式，限制其他经营者进入市场；
（二）通过协议建立价格联盟或利用市场支配地位垄断价格、限制其他经营者的转售价格或限制其他经营者在法定范围内进行价格调整；
（三）利用市场支配地位限制经销商经营其他经营者提供的商品或服务。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_e02e0e62e5fa_29 := inBand 10000000 100000000
theorem rule_e02e0e62e5fa_29 (fen : Nat) :
    check_e02e0e62e5fa_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_e02e0e62e5fa_29 9999999, check_e02e0e62e5fa_29 10000000, check_e02e0e62e5fa_29 100000000, check_e02e0e62e5fa_29 100000001) =
    (false, true, true, false) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第三十条　有下列情形之一的，由市电信主管部门责令改正，并向电信用户赔礼道歉、赔偿损失；拒不改正的，处一万元以上十万元以下罚款；情节严重的，责令停业整顿：
（一）强制或误导用户使用高资费服务，或对用户取消电信服务的要求不予受理或受理后仍不取消；
（二）未经用户同意向用户提供超出其要求范围的电信服务；
（三）违背用户意愿，搭售电信产品或服务，或者附加其他不合理的条件；
（四）散布虚假涨价或降价信息，误导用户。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e02e0e62e5fa_30 := inBand 1000000 10000000
theorem rule_e02e0e62e5fa_30 (fen : Nat) :
    check_e02e0e62e5fa_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e02e0e62e5fa_30 999999, check_e02e0e62e5fa_30 1000000, check_e02e0e62e5fa_30 10000000, check_e02e0e62e5fa_30 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第三十一条　未将服务质量标准、收费标准、业务流程及办理时限等资料在营业场所的醒目位置张贴，或拒不向用户免费提供的，责令改正，并可处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e02e0e62e5fa_31 := inBand 100000 500000
theorem rule_e02e0e62e5fa_31 (fen : Nat) :
    check_e02e0e62e5fa_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e02e0e62e5fa_31 99999, check_e02e0e62e5fa_31 100000, check_e02e0e62e5fa_31 500000, check_e02e0e62e5fa_31 500001) =
    (false, true, true, false) := by decide

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文
第十三条　电动自行车使用人不得有下列行为：
（一）在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所充换电；
（二）使用改装、破损等不符合安全要求的蓄电池充换电；
（三）破坏电动自行车充换电设施；
（四）在电动自行车充换电场所放置易燃易爆等危险物品；
（五）其他影响充换电安全的行为。
禁止行为 · 「电动自行车使用人不得有下列行为：」
-/
def check_f728c9b64678_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f728c9b64678_13 (x1 x2 x3 x4 x5 : Bool) :
    check_f728c9b64678_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f728c9b64678_13, and_assoc]
example : (check_f728c9b64678_13 false false false false false, check_f728c9b64678_13 false false false false true, check_f728c9b64678_13 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文
第十九条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_f728c9b64678_19 := reached 20250501
theorem rule_f728c9b64678_19 (d : Nat) (h : check_f728c9b64678_19 d) (later : Nat) (le : d ≤ later) :
    check_f728c9b64678_19 later := reached_later h le
example : ¬ check_f728c9b64678_19 20250430 ∧ check_f728c9b64678_19 20250501 := by
  unfold check_f728c9b64678_19 reached
  decide

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文
第四十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_1200e13e8daf_40 := reached 20240501
theorem rule_1200e13e8daf_40 (d : Nat) (h : check_1200e13e8daf_40 d) (later : Nat) (le : d ≤ later) :
    check_1200e13e8daf_40 later := reached_later h le
example : ¬ check_1200e13e8daf_40 20240430 ∧ check_1200e13e8daf_40 20240501 := by
  unfold check_1200e13e8daf_40 reached
  decide

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文
第五十五条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_cadb0a146849_55 := reached 20250901
theorem rule_cadb0a146849_55 (d : Nat) (h : check_cadb0a146849_55 d) (later : Nat) (le : d ≤ later) :
    check_cadb0a146849_55 later := reached_later h le
example : ¬ check_cadb0a146849_55 20250831 ∧ check_cadb0a146849_55 20250901 := by
  unfold check_cadb0a146849_55 reached
  decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第十二条　探矿权申请人申请探矿权，应当按照国家规定向市规划自然资源主管部门提交申请材料。市规划自然资源主管部门应当自收到探矿权申请之日起三十日内作出审批决定。
日数余量 · 「自然资源主管部门应当自收到探矿权申请之日起三十日内」
-/
def check_6a8481b08d26_12 := remaining .day 30
theorem rule_6a8481b08d26_12 (used : Nat) :
    (∃ r : Int, check_6a8481b08d26_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6a8481b08d26_12 .day 29, check_6a8481b08d26_12 .day 30, check_6a8481b08d26_12 .day 31, check_6a8481b08d26_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第十五条　探矿权人有下列情形之一的，应当向市规划自然资源主管部门申请变更登记：
（一）变更勘查区块范围的；
（二）变更勘查工作对象的；
（三）变更探矿权人名称或者地址的；
（四）经依法批准转让探矿权的。
任一情形 · 「探矿权人有下列情形之一的，应当向市规划自然资源主管部门申请变更登记：」
-/
def check_6a8481b08d26_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a8481b08d26_15 (x1 x2 x3 x4 : Bool) :
    check_6a8481b08d26_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a8481b08d26_15, and_assoc]
example : (check_6a8481b08d26_15 false false false false, check_6a8481b08d26_15 false false false true, check_6a8481b08d26_15 true false false false) =
    (false, true, true) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第十九条　有下列情形之一的，市规划自然资源主管部门应当依法办理勘查许可证注销手续：
（一）勘查许可证有效期届满，未申请延续或者申请未获批准的；
（二）未申请探矿权保留，或者探矿权保留期届满的；
（三）已依法取得采矿权的；
（四）勘查项目被撤销的。
任一情形 · 「有下列情形之一的，市规划自然资源主管部门应当依法办理勘查许可证注销手续：」
-/
def check_6a8481b08d26_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a8481b08d26_19 (x1 x2 x3 x4 : Bool) :
    check_6a8481b08d26_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a8481b08d26_19, and_assoc]
example : (check_6a8481b08d26_19 false false false false, check_6a8481b08d26_19 false false false true, check_6a8481b08d26_19 true false false false) =
    (false, true, true) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第二十七条　采矿权人有下列情形之一的，应当向规划自然资源主管部门申请变更登记：
（一）变更矿区范围的；
（二）变更主要开采矿种、开采方式的；
（三）变更矿山企业名称的；
（四）经依法批准转让采矿权的。
任一情形 · 「采矿权人有下列情形之一的，应当向规划自然资源主管部门申请变更登记：」
-/
def check_6a8481b08d26_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a8481b08d26_27 (x1 x2 x3 x4 : Bool) :
    check_6a8481b08d26_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a8481b08d26_27, and_assoc]
example : (check_6a8481b08d26_27 false false false false, check_6a8481b08d26_27 false false false true, check_6a8481b08d26_27 true false false false) =
    (false, true, true) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第二十九条　有下列情形之一的，规划自然资源主管部门应当依法办理采矿许可证注销手续：
（一）采矿许可证有效期届满，未申请延续或者申请未获批准的；
（二）采矿许可证有效期内停办、关闭矿山的。
任一情形 · 「有下列情形之一的，规划自然资源主管部门应当依法办理采矿许可证注销手续：」
-/
def check_6a8481b08d26_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6a8481b08d26_29 (x1 x2 : Bool) :
    check_6a8481b08d26_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6a8481b08d26_29]
example : (check_6a8481b08d26_29 false false, check_6a8481b08d26_29 false true, check_6a8481b08d26_29 true false) =
    (false, true, true) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第三十三条　转让探矿权，应当具备下列条件：
（一）自颁发勘查许可证之日起满二年，或者在勘查作业区内发现可供进一步勘查或者开采的矿产资源；
（二）完成规定的最低勘查投入；
（三）探矿权属无争议；
（四）按照国家规定缴纳矿业权出让收益和矿业权占用费，并履行其他法定义务。
全部条件 · 「转让探矿权，应当具备下列条件：」
-/
def check_6a8481b08d26_33 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6a8481b08d26_33 (x1 x2 x3 x4 : Bool) :
    check_6a8481b08d26_33 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6a8481b08d26_33, and_assoc]
example : (check_6a8481b08d26_33 true true true true, check_6a8481b08d26_33 true true true false, check_6a8481b08d26_33 false true true true) =
    (true, false, false) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第三十六条　探矿权人或者采矿权人申请转让探矿权或者采矿权，应当按照国家规定向原审批机关提交申请材料。原审批机关应当自收到转让申请之日起三十日内作出审批决定。
准予转让的，受让人按照国家规定缴纳有关费用后，领取勘查许可证或者采矿许可证。
日数余量 · 「自收到转让申请之日起三十日内」
-/
def check_6a8481b08d26_36 := remaining .day 30
theorem rule_6a8481b08d26_36 (used : Nat) :
    (∃ r : Int, check_6a8481b08d26_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6a8481b08d26_36 .day 29, check_6a8481b08d26_36 .day 30, check_6a8481b08d26_36 .day 31, check_6a8481b08d26_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第五十九条　未按照要求报送矿山地质环境保护与土地复垦年度实施情况报告或者矿山地质环境监测资料的，由规划自然资源主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_6a8481b08d26_59 := inBand 2000000 5000000
theorem rule_6a8481b08d26_59 (fen : Nat) :
    check_6a8481b08d26_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_6a8481b08d26_59 1999999, check_6a8481b08d26_59 2000000, check_6a8481b08d26_59 5000000, check_6a8481b08d26_59 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第六十二条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_6a8481b08d26_62 := reached 20200801
theorem rule_6a8481b08d26_62 (d : Nat) (h : check_6a8481b08d26_62 d) (later : Nat) (le : d ≤ later) :
    check_6a8481b08d26_62 later := reached_later h le
example : ¬ check_6a8481b08d26_62 20200731 ∧ check_6a8481b08d26_62 20200801 := by
  unfold check_6a8481b08d26_62 reached
  decide

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文
第二十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_c0ee4c4494de_23 := reached 20250101
theorem rule_c0ee4c4494de_23 (d : Nat) (h : check_c0ee4c4494de_23 d) (later : Nat) (le : d ≤ later) :
    check_c0ee4c4494de_23 later := reached_later h le
example : ¬ check_c0ee4c4494de_23 20241231 ∧ check_c0ee4c4494de_23 20250101 := by
  unfold check_c0ee4c4494de_23 reached
  decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文
第五十五条　市场信用服务机构违反征信业、评级业管理规定的，由征信业监督管理机构依法处理。
市场信用服务机构违反本条例第四十九条第二款规定的，由发展改革部门责令限期改正；逾期未改正或者情节严重的，处五万元以上十万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_380fb232551f_55 := inBand 5000000 10000000
theorem rule_380fb232551f_55 (fen : Nat) :
    check_380fb232551f_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_380fb232551f_55 4999999, check_380fb232551f_55 5000000, check_380fb232551f_55 10000000, check_380fb232551f_55 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文
第五十七条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_380fb232551f_57 := reached 20210701
theorem rule_380fb232551f_57 (d : Nat) (h : check_380fb232551f_57 d) (later : Nat) (le : d ≤ later) :
    check_380fb232551f_57 later := reached_later h le
example : ¬ check_380fb232551f_57 20210630 ∧ check_380fb232551f_57 20210701 := by
  unfold check_380fb232551f_57 reached
  decide

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文
第二十四条　有管辖权的部门收到投诉、举报，应当在收到投诉、举报之日起五个工作日内作出受理或不受理的决定，并书面答复投诉、举报者。对不予受理的，应当说明理由。对不属于本部门管辖的投诉、举报，自收到投诉、举报之日起五个工作日内移交有管辖权的部门或企业负担监督机构。
企业负担监督机构自收到投诉、举报之日起十五个工作日内提出意见并移交有管辖权的部门。受移交的部门不得再移交。
工作日数余量 · 「自收到投诉、举报之日起五个工作日内」
-/
def check_e2af3ded93f5_24 := remaining .workday 5
theorem rule_e2af3ded93f5_24 (used : Nat) :
    (∃ r : Int, check_e2af3ded93f5_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e2af3ded93f5_24 .workday 4, check_e2af3ded93f5_24 .workday 5, check_e2af3ded93f5_24 .workday 6, check_e2af3ded93f5_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文
第二十七条　投诉、举报者对不接受投诉、举报的，可以向其上一级行政主管部门或企业负担监督机构投诉。
投诉、举报者对不予受理不服的，可以向上一级企业负担监督机构和物价、财政、监察、审计等部门再投诉、举报。
投诉、举报者对投诉、举报案件处理结果不服的，可以自收到答复之日起十个工作日内向查处机关的上一级行政主管部门申请复查。复查机关应当自收到复查申请之日起十五个工作日内作出复查决定。
工作日数余量 · 「自收到答复之日起十个工作日内」
-/
def check_e2af3ded93f5_27 := remaining .workday 10
theorem rule_e2af3ded93f5_27 (used : Nat) :
    (∃ r : Int, check_e2af3ded93f5_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e2af3ded93f5_27 .workday 9, check_e2af3ded93f5_27 .workday 10, check_e2af3ded93f5_27 .workday 11, check_e2af3ded93f5_27 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第二十二条　使用易制毒化学品的企业之间因转产、停产或者生产急需可以转让、赠送、出借第一类易制毒化学品（药品除外）和第二类、第三类易制毒化学品。
根据前款规定转让、赠送、出借易制毒化学品的，转让、赠送、出借企业应当在交付易制毒化学品之后三日内将转让、赠送、出借易制毒化学品的品种、数量和受让、受赠、借入企业名称报所在地区县（自治县）公安机关备案。
日数余量 · 「三日内」
-/
def check_ed1e06f43f4a_22 := remaining .day 3
theorem rule_ed1e06f43f4a_22 (used : Nat) :
    (∃ r : Int, check_ed1e06f43f4a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ed1e06f43f4a_22 .day 2, check_ed1e06f43f4a_22 .day 3, check_ed1e06f43f4a_22 .day 4, check_ed1e06f43f4a_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第二十九条　公安机关对查处的吸毒人员应当进行吸毒成瘾认定。公安机关认定吸毒成瘾应当由两名以上人民警察进行，在作出人体生物样本检测结论二十四小时内提出认定意见。
公安机关因技术原因不能对吸毒成瘾进行认定的，应当委托有资质的戒毒医疗机构进行认定。公安机关的委托应当在吸毒人员末次吸毒后七十二小时内进行，戒毒医疗机构应当在接受委托之日起三个工作日内出具吸毒成瘾认定报告。
因进行吸毒成瘾认定需要提取人体生物检测样本的，提取的时间、程序等应当符合国家有关规定。
工作日数余量 · 「三个工作日内」
-/
def check_ed1e06f43f4a_29 := remaining .workday 3
theorem rule_ed1e06f43f4a_29 (used : Nat) :
    (∃ r : Int, check_ed1e06f43f4a_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ed1e06f43f4a_29 .workday 2, check_ed1e06f43f4a_29 .workday 3, check_ed1e06f43f4a_29 .workday 4, check_ed1e06f43f4a_29 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第三十条　鼓励吸毒成瘾人员自行戒除毒瘾。吸毒人员可以自行到具有戒毒治疗资质的戒毒医疗机构接受戒毒治疗。
戒毒医疗机构应当与自愿戒毒人员或者其监护人签订自愿戒毒协议，并在签订协议之日起三日内，将自愿戒毒协议、戒毒人员身份信息等向公安机关备案。
自愿戒毒人员应当遵守自愿戒毒协议，配合戒毒治疗，遵守戒毒医疗机构的管理制度。戒毒医疗机构应当尊重戒毒人员的隐私权，遵守国家关于戒毒治疗的规定。
日数余量 · 「三日内」
-/
def check_ed1e06f43f4a_30 := remaining .day 3
theorem rule_ed1e06f43f4a_30 (used : Nat) :
    (∃ r : Int, check_ed1e06f43f4a_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ed1e06f43f4a_30 .day 2, check_ed1e06f43f4a_30 .day 3, check_ed1e06f43f4a_30 .day 4, check_ed1e06f43f4a_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第三十一条　对吸毒成瘾人员，公安机关可以责令其在本人户籍所在地或者现居住地接受社区戒毒。不具备社区戒毒条件的，也可以责令其到实行社区化管理的戒毒康复场所戒毒。
对依照本条例第三十九条、第四十条规定不适用强制隔离戒毒的吸毒成瘾严重人员，公安机关应当责令其接受社区戒毒。不具备社区戒毒条件的，应当责令其到实行社区化管理的戒毒康复场所戒毒。
公安机关对需要社区戒毒的吸毒成瘾人员，应当在作出吸毒成瘾认定后及时制作责令社区戒毒或者到戒毒康复场所接受戒毒的决定书，在二十四小时内送达本人及其家属，并在送达后三个工作日内通知本人户籍所在地或者现居住地乡（镇）人民政府或者街道办事处。
工作日数余量 · 「三个工作日内」
-/
def check_ed1e06f43f4a_31 := remaining .workday 3
theorem rule_ed1e06f43f4a_31 (used : Nat) :
    (∃ r : Int, check_ed1e06f43f4a_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ed1e06f43f4a_31 .workday 2, check_ed1e06f43f4a_31 .workday 3, check_ed1e06f43f4a_31 .workday 4, check_ed1e06f43f4a_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第四十九条　在销售的食品中添加罂粟壳、罂粟籽、罂粟苗等毒品、毒品原植物（含种子、幼苗）及其制品的，由工商行政管理和食品药品监督管理部门按照各自职责没收违法所得、违法生产经营的食品和用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处二千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，依《中华人民共和国食品安全法》吊销相关许可证。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_ed1e06f43f4a_49 := inBand 200000 5000000
theorem rule_ed1e06f43f4a_49 (fen : Nat) :
    check_ed1e06f43f4a_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_ed1e06f43f4a_49 199999, check_ed1e06f43f4a_49 200000, check_ed1e06f43f4a_49 5000000, check_ed1e06f43f4a_49 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第五十条　除本条例第二十二条第一款规定的情形外，未依法取得易制毒化学品生产、经营许可证的单位转让、赠送、出借第一类易制毒化学品（药品除外）和第二、三类易制毒品化学品的，由公安机关没收转让、赠送、出借的易制毒化学品，处转让、赠送、出借的易制毒化学品货值十倍以上二十倍以下且不低于一万元的罚款；有违法所得的，没收违法所得。
违反本条例第二十二条第二款规定，转让、赠送、出借第一类易制毒化学品（药品除外）、第二类和第三类易制毒化学品的企业未履行备案手续的，由公安机关责令改正；拒不改正的，处一千元以上五千元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ed1e06f43f4a_50 := inBand 100000 500000
theorem rule_ed1e06f43f4a_50 (fen : Nat) :
    check_ed1e06f43f4a_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ed1e06f43f4a_50 99999, check_ed1e06f43f4a_50 100000, check_ed1e06f43f4a_50 500000, check_ed1e06f43f4a_50 500001) =
    (false, true, true, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第五十三条　邮政、快递、物流企业发现货物中夹带毒品、毒品原植物及其种子、幼苗或者非法寄递、托运易制毒化学品，不及时向公安机关或者有关主管部门报告的，由公安机关处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ed1e06f43f4a_53 := inBand 100000 500000
theorem rule_ed1e06f43f4a_53 (fen : Nat) :
    check_ed1e06f43f4a_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ed1e06f43f4a_53 99999, check_ed1e06f43f4a_53 100000, check_ed1e06f43f4a_53 500000, check_ed1e06f43f4a_53 500001) =
    (false, true, true, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第五十四条　网络信息服务提供者发现利用网络实施毒品违法犯罪活动，不及时向公安机关报告的，由公安机关处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ed1e06f43f4a_54 := inBand 100000 500000
theorem rule_ed1e06f43f4a_54 (fen : Nat) :
    check_ed1e06f43f4a_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ed1e06f43f4a_54 99999, check_ed1e06f43f4a_54 100000, check_ed1e06f43f4a_54 500000, check_ed1e06f43f4a_54 500001) =
    (false, true, true, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第五十六条　戒毒药物维持治疗机构发现接受药物维持治疗人员在治疗期间又吸食、注射毒品，不及时向公安机关报告的，由卫生主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_ed1e06f43f4a_56 := inBand 500000 1000000
theorem rule_ed1e06f43f4a_56 (fen : Nat) :
    check_ed1e06f43f4a_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ed1e06f43f4a_56 499999, check_ed1e06f43f4a_56 500000, check_ed1e06f43f4a_56 1000000, check_ed1e06f43f4a_56 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第五十七条　明知他人吸食、注射毒品，为其提供器具的，由公安机关处两百元以上两千元以下罚款；有违法所得的，没收违法所得。
吸食、注射毒品的器具由公安机关收缴并按照规定处理。
罚款区间 · 「两百元以上两千元以下罚款」
-/
def check_ed1e06f43f4a_57 := inBand 20000 200000
theorem rule_ed1e06f43f4a_57 (fen : Nat) :
    check_ed1e06f43f4a_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ed1e06f43f4a_57 19999, check_ed1e06f43f4a_57 20000, check_ed1e06f43f4a_57 200000, check_ed1e06f43f4a_57 200001) =
    (false, true, true, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第五十八条　胁迫、欺骗实验研究、生产、经营、运输、储存、使用麻醉药品、精神药品和易制毒化学品的单位及其人员为自己或者他人提供、使用麻醉药品、精神药品和易制毒化学品的，由公安机关处两百元以上两千元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「两百元以上两千元以下罚款」
-/
def check_ed1e06f43f4a_58 := inBand 20000 200000
theorem rule_ed1e06f43f4a_58 (fen : Nat) :
    check_ed1e06f43f4a_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ed1e06f43f4a_58 19999, check_ed1e06f43f4a_58 20000, check_ed1e06f43f4a_58 200000, check_ed1e06f43f4a_58 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
