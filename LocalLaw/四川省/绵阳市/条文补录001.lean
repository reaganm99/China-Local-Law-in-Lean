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

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第十四条　个人在重点管理区内饲养犬只，每一户籍且每一固定居所限养一只，并应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有本市常住户口或者居住证；
（三）犬只属于非禁养犬只。
全部条件 · 「个人在重点管理区内饲养犬只，每一户籍且每一固定居所限养一只，并应当符合下列条件：」
-/
def check_f16a70cecd1a_14 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_f16a70cecd1a_14 (x1 x2 x3 : Bool) :
    check_f16a70cecd1a_14 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_f16a70cecd1a_14, and_assoc]
example : (check_f16a70cecd1a_14 true true true, check_f16a70cecd1a_14 true true false, check_f16a70cecd1a_14 false true true) =
    (true, false, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第十五条　单位在重点管理区内饲养犬只，应当符合下列条件：
（一）特定工作需要；
（二）犬只属于非禁养犬只；
（三）有安全牢固的犬笼、犬舍和围墙等圈养设施并设立明显的养犬标识；
（四）有专人管理。
全部条件 · 「单位在重点管理区内饲养犬只，应当符合下列条件：」
-/
def check_f16a70cecd1a_15 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_f16a70cecd1a_15 (x1 x2 x3 x4 : Bool) :
    check_f16a70cecd1a_15 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_f16a70cecd1a_15, and_assoc]
example : (check_f16a70cecd1a_15 true true true true, check_f16a70cecd1a_15 true true true false, check_f16a70cecd1a_15 false true true true) =
    (true, false, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第十六条　重点管理区内，养犬人应当在取得犬只免疫证明之日起三十日内申请办理养犬登记。
符合本条例第十四条、第十五条规定的，各县（市、区）人民政府公安机关应当自收到申请五个工作日内予以登记，采集犬只生物识别信息，核发犬牌和养犬登记证。鼓励为犬只植入电子身份识别标识。
不符合本条例第十四条、第十五条规定的或者有下列情形之一的，公安机关不予登记并说明理由，告知申请人十五日内将犬只依法处理。
（一）近三年有遗弃犬只行为，被行政处罚的；
（二）近三年有违法养犬行为，犬只被没收的；
（三）近一年有违法养犬行为，被行政处罚达三次以上的。
日数余量 · 「三十日内」
-/
def check_f16a70cecd1a_16 := remaining .day 30
theorem rule_f16a70cecd1a_16 (used : Nat) :
    (∃ r : Int, check_f16a70cecd1a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f16a70cecd1a_16 .day 29, check_f16a70cecd1a_16 .day 30, check_f16a70cecd1a_16 .day 31, check_f16a70cecd1a_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第十九条　重点管理区内，有下列情形之一的，养犬人应当在三十日内提供养犬登记证、犬牌、养犬人身份证明办理变更、注销手续。
（一）犬只出售或者赠予他人的；
（二）登记的养犬人信息发生变化的；
（三）放弃饲养犬只，送收容留检场所的；
（四）犬只遗失、死亡的；
（五）不再符合养犬条件的。
已办理注销手续的遗失犬找回后应当重新按程序办理养犬登记。
犬只被没收的，公安机关应当注销养犬登记。
养犬人未按照规定办理注销登记的，由原登记机关注销养犬登记证、犬牌。公安机关不得为尚未办理注销手续的养犬人办理养犬登记。
日数余量 · 「三十日内」
-/
def check_f16a70cecd1a_19 := remaining .day 30
theorem rule_f16a70cecd1a_19 (used : Nat) :
    (∃ r : Int, check_f16a70cecd1a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f16a70cecd1a_19 .day 29, check_f16a70cecd1a_19 .day 30, check_f16a70cecd1a_19 .day 31, check_f16a70cecd1a_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第四十二条　违反本条例第五条规定，在重点管理区内饲养禁养犬只的，由公安机关责令限期改正，每只处二百元以上一千元以下罚款；逾期不改正的，没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_f16a70cecd1a_42 := inBand 20000 100000
theorem rule_f16a70cecd1a_42 (fen : Nat) :
    check_f16a70cecd1a_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f16a70cecd1a_42 19999, check_f16a70cecd1a_42 20000, check_f16a70cecd1a_42 100000, check_f16a70cecd1a_42 100001) =
    (false, true, true, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第四十四条　违反本条例第十四条规定，养犬超过限养数量的，由公安机关责令限期改正，每超养一只处二百元以上一千元以下罚款；逾期不改正的，没收超过限养数量的犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_f16a70cecd1a_44 := inBand 20000 100000
theorem rule_f16a70cecd1a_44 (fen : Nat) :
    check_f16a70cecd1a_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f16a70cecd1a_44 19999, check_f16a70cecd1a_44 20000, check_f16a70cecd1a_44 100000, check_f16a70cecd1a_44 100001) =
    (false, true, true, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第四十五条　违反本条例第十六条、第二十一条规定，在重点管理区内未在规定时间内申请登记的，由公安机关责令限期改正，处二百元以上一千元以下罚款；逾期不改正的，没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_f16a70cecd1a_45 := inBand 20000 100000
theorem rule_f16a70cecd1a_45 (fen : Nat) :
    check_f16a70cecd1a_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f16a70cecd1a_45 19999, check_f16a70cecd1a_45 20000, check_f16a70cecd1a_45 100000, check_f16a70cecd1a_45 100001) =
    (false, true, true, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第四十六条　违反本条例第十九条规定，未在规定时间内办理变更手续的，由公安机关责令限期改正；逾期不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f16a70cecd1a_46 := inBand 5000 20000
theorem rule_f16a70cecd1a_46 (fen : Nat) :
    check_f16a70cecd1a_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f16a70cecd1a_46 4999, check_f16a70cecd1a_46 5000, check_f16a70cecd1a_46 20000, check_f16a70cecd1a_46 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第四十七条　违反本条例第二十条规定，个人接收寄养犬只超过规定数量的，由公安机关责令送养人和接收人限期改正，分别对送养人和接收人处二百元以上五百元以下罚款；逾期不改正的，没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_f16a70cecd1a_47 := inBand 20000 50000
theorem rule_f16a70cecd1a_47 (fen : Nat) :
    check_f16a70cecd1a_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_f16a70cecd1a_47 19999, check_f16a70cecd1a_47 20000, check_f16a70cecd1a_47 50000, check_f16a70cecd1a_47 50001) =
    (false, true, true, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第四十八条　违反本条例第二十三条第二款和第二十五条第一款第七项规定，单位和个人未对饲养的烈性犬进行拴养或者圈养的，或者单位非因免疫、诊疗需要携带犬只外出的，由公安机关责令限期改正，处二百元以上一千元以下罚款；逾期不改正的，没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_f16a70cecd1a_48 := inBand 20000 100000
theorem rule_f16a70cecd1a_48 (fen : Nat) :
    check_f16a70cecd1a_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f16a70cecd1a_48 19999, check_f16a70cecd1a_48 20000, check_f16a70cecd1a_48 100000, check_f16a70cecd1a_48 100001) =
    (false, true, true, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第四十九条　违反本条例第二十四条第一款规定，有下列情形之一的，由公安机关按照以下规定处理：
（一）占用住宅小区楼顶、通道、绿化带等公共区域饲养犬只的，责令改正，处五十元以上二百元以下罚款；
（二）犬吠影响他人正常生活或者放任、驱使犬只恐吓、伤害他人的，按照《中华人民共和国治安管理处罚法》进行处理；
（三）遗弃犬只的，责令改正，处二百元以上五百元以下罚款。
任一情形 · 「违反本条例第二十四条第一款规定，有下列情形之一的，由公安机关按照以下规定处理：」
-/
def check_f16a70cecd1a_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f16a70cecd1a_49 (x1 x2 x3 : Bool) :
    check_f16a70cecd1a_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f16a70cecd1a_49, and_assoc]
example : (check_f16a70cecd1a_49 false false false, check_f16a70cecd1a_49 false false true, check_f16a70cecd1a_49 true false false) =
    (false, true, true) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第五十条　违反本条例第二十五条第一款规定，有下列情形之一的，由城市管理部门按照以下规定处理：
（一）携带犬只出户未为犬只佩戴犬牌的，责令改正，处二十元以上二百元以下罚款；
（二）将犬只交由无民事行为能力人单独携带出户的，或者携带犬只出户未束犬绳的，或者犬绳超过规定长度的，或者放任犬只在公共道路上活动，影响交通秩序和安全的，责令改正，处二十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款；
（三）未及时清理犬只粪便的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
任一情形 · 「违反本条例第二十五条第一款规定，有下列情形之一的，由城市管理部门按照以下规定处理：」
-/
def check_f16a70cecd1a_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f16a70cecd1a_50 (x1 x2 x3 : Bool) :
    check_f16a70cecd1a_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f16a70cecd1a_50, and_assoc]
example : (check_f16a70cecd1a_50 false false false, check_f16a70cecd1a_50 false false true, check_f16a70cecd1a_50 true false false) =
    (false, true, true) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第五十三条　违反本条例第三十三条规定，在从事犬只寄养、美容、繁殖、训练等经营性服务活动中，乱倒垃圾、污水、粪便等废弃物，破坏环境卫生的，由城市管理部门责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f16a70cecd1a_53 := inBand 5000 20000
theorem rule_f16a70cecd1a_53 (fen : Nat) :
    check_f16a70cecd1a_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f16a70cecd1a_53 4999, check_f16a70cecd1a_53 5000, check_f16a70cecd1a_53 20000, check_f16a70cecd1a_53 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第五十四条　违反本条例第三十四条第二款规定，占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只经营活动的，由城市管理部门批评教育，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。在查处过程中，可以对违法行为人的经营物品、工具实施扣押，并依法处理。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f16a70cecd1a_54 := inBand 5000 20000
theorem rule_f16a70cecd1a_54 (fen : Nat) :
    check_f16a70cecd1a_54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f16a70cecd1a_54 4999, check_f16a70cecd1a_54 5000, check_f16a70cecd1a_54 20000, check_f16a70cecd1a_54 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第五十五条　本条例施行前出生超过三个月的犬只尚未接种狂犬病疫苗的，养犬人应当自本条例施行之日起十五日内为犬只接种狂犬病疫苗，逾期未接种的，依照《中华人民共和国动物防疫法》进行处理。
本条例施行前，在重点管理区内已经饲养的烈性犬，养犬人应当自本条例施行之日起三个月内自行处理，逾期不处理的，按照本条例第四十二条规定进行处理；已经饲养的其他犬只，养犬人应当自本条例施行之日起三个月内办理登记手续，逾期不办理登记的，按照本条例第四十五条进行处理。
日数余量 · 「自本条例施行之日起十五日内」
-/
def check_f16a70cecd1a_55 := remaining .day 15
theorem rule_f16a70cecd1a_55 (used : Nat) :
    (∃ r : Int, check_f16a70cecd1a_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f16a70cecd1a_55 .day 14, check_f16a70cecd1a_55 .day 15, check_f16a70cecd1a_55 .day 16, check_f16a70cecd1a_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第五十六条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_f16a70cecd1a_56 := reached 20221201
theorem rule_f16a70cecd1a_56 (d : Nat) (h : check_f16a70cecd1a_56 d) (later : Nat) (le : d ≤ later) :
    check_f16a70cecd1a_56 later := reached_later h le
example : ¬ check_f16a70cecd1a_56 20221130 ∧ check_f16a70cecd1a_56 20221201 := by
  unfold check_f16a70cecd1a_56 reached
  decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文
第二十一条　在分散式饮用水水源保护区域内，不得有下列行为：
（一）新建渗水厕所、化粪池和渗水坑；
（二）设立粪污、生活垃圾的收集转运站；
（三）堆放医疗垃圾、有毒有害物质，设立有毒、有害化学物品仓库、堆栈；
（四）使用高毒高残留农药；
（五）新建墓地；
（六）改建增加排污量的建设项目；
（七）从事畜禽水产养殖等可能污染饮用水水体的活动；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在分散式饮用水水源保护区域内，不得有下列行为：」
-/
def check_6b618fdf92f3_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6b618fdf92f3_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6b618fdf92f3_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6b618fdf92f3_21, and_assoc]
example : (check_6b618fdf92f3_21 false false false false false false false false, check_6b618fdf92f3_21 false false false false false false false true, check_6b618fdf92f3_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文
第二十九条　在农村生活污水治理方面，不得有下列行为：
（一）向河道、水库、沟渠、饮用水水源等水体直接排放生活污水；
（二）向公共场所倾倒生活污水；
（三）损坏污水管网和污水处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；
（四）擅自闲置、关闭污水处理设施，或者不按相关技术规范处理生活污水；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在农村生活污水治理方面，不得有下列行为：」
-/
def check_6b618fdf92f3_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6b618fdf92f3_29 (x1 x2 x3 x4 x5 : Bool) :
    check_6b618fdf92f3_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6b618fdf92f3_29, and_assoc]
example : (check_6b618fdf92f3_29 false false false false false, check_6b618fdf92f3_29 false false false false true, check_6b618fdf92f3_29 true false false false false) =
    (false, true, true) := by decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文
第三十七条　在农业废弃物治理方面，不得有下列行为：
（一）未经无害化处理直接排放畜禽养殖废弃物；
（二）随意弃置和处理病死的畜禽；
（三）在禁烧区域或者禁烧时段露天焚烧秸秆；
（四）在河道、沟渠等场所堆放秸秆；
（五）在非指定地点丢弃或堆放农资包装废弃物；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在农业废弃物治理方面，不得有下列行为：」
-/
def check_6b618fdf92f3_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6b618fdf92f3_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6b618fdf92f3_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6b618fdf92f3_37, and_assoc]
example : (check_6b618fdf92f3_37 false false false false false false, check_6b618fdf92f3_37 false false false false false true, check_6b618fdf92f3_37 true false false false false false) =
    (false, true, true) := by decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文
第四十九条　在村容村貌治理方面，不得有下列行为：
（一）在公共设施、道路上擅自张贴和喷涂广告；
（二）侵占、损毁公共绿地、广场及其配套设施；
（三）违规搭建生产生活用房、畜禽养殖圈舍；
（四）乱停乱放车辆、农用机械，擅自占用道路和公共场地摆摊经营，影响车辆和行人正常通行；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在村容村貌治理方面，不得有下列行为：」
-/
def check_6b618fdf92f3_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6b618fdf92f3_49 (x1 x2 x3 x4 x5 : Bool) :
    check_6b618fdf92f3_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6b618fdf92f3_49, and_assoc]
example : (check_6b618fdf92f3_49 false false false false false, check_6b618fdf92f3_49 false false false false true, check_6b618fdf92f3_49 true false false false false) =
    (false, true, true) := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文
第十九条　历史建筑保护责任人应当履行以下保护责任：
（一）对历史建筑进行日常维护和修缮，保持原有建筑的外部造型、风貌特征、反映时代特点的标语；
（二）保障结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施，并向所在地的人民政府住房和城乡建设主管部门报告；
（三）转让、出租、出借时，告知受让人、承租人、使用人对历史建筑的保护责任。
法律、法规及保护规划对保护责任人的责任有特别规定的，从其规定。
县（市、区）人民政府住房和城乡建设主管部门应当在历史建筑保护名录公布后十个工作日内将保护责任书面告知保护责任人。
工作日数余量 · 「十个工作日内」
-/
def check_08d775fd3901_19 := remaining .workday 10
theorem rule_08d775fd3901_19 (used : Nat) :
    (∃ r : Int, check_08d775fd3901_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_08d775fd3901_19 .workday 9, check_08d775fd3901_19 .workday 10, check_08d775fd3901_19 .workday 11, check_08d775fd3901_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文
第四十五条　违反本条例第三十一条规定，损坏或者擅自迁移、拆除历史建筑的，由市、县（市）人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_08d775fd3901_45 := inBand 20000000 50000000
theorem rule_08d775fd3901_45 (fen : Nat) :
    check_08d775fd3901_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_08d775fd3901_45 19999999, check_08d775fd3901_45 20000000, check_08d775fd3901_45 50000000, check_08d775fd3901_45 50000001) =
    (false, true, true, false) := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文
第四十七条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_08d775fd3901_47 := reached 20200601
theorem rule_08d775fd3901_47 (d : Nat) (h : check_08d775fd3901_47 d) (later : Nat) (le : d ≤ later) :
    check_08d775fd3901_47 later := reached_later h le
example : ¬ check_08d775fd3901_47 20200531 ∧ check_08d775fd3901_47 20200601 := by
  unfold check_08d775fd3901_47 reached
  decide

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文
第三十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_c2bddb678f07_33 := reached 20240701
theorem rule_c2bddb678f07_33 (d : Nat) (h : check_c2bddb678f07_33 d) (later : Nat) (le : d ≤ later) :
    check_c2bddb678f07_33 later := reached_later h le
example : ¬ check_c2bddb678f07_33 20240630 ∧ check_c2bddb678f07_33 20240701 := by
  unfold check_c2bddb678f07_33 reached
  decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第二十一条　任何单位和个人不得有下列行为：
（一）擅自占用城市道路、广场等城市公共场地设置停车场或者施划停车泊位；
（二）擅自占用城市道路、广场等城市公共场地设置地桩、地锁或者其他障碍物影响车辆停放；
（三）擅自涂改、撤除道路临时停车泊位的标志、标线。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_cf3157517ad5_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cf3157517ad5_21 (x1 x2 x3 : Bool) :
    check_cf3157517ad5_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cf3157517ad5_21, and_assoc]
example : (check_cf3157517ad5_21 false false false, check_cf3157517ad5_21 false false true, check_cf3157517ad5_21 true false false) =
    (false, true, true) := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第三十五条　违反本条例第二十一条第一项规定，擅自占用城市道路、广场等城市公共场地设置停车场或者施划停车泊位的，责令限期改正；拒不改正的，每一停车泊位处二百元的罚款。有违法所得的，没收违法所得。
违反本条例第二十一条第二项、第三项规定，擅自占用城市道路、广场等城市公共场地设置地桩、地锁或者其他障碍物影响车辆停放的，或者擅自涂改、撤除道路临时停车泊位的标志、标线的，责令限期改正，对单位处五百元以上二千元以下的罚款，对个人处五十元以上二百元以下的罚款。
本条第一款、第二款所述情形，涉及城市道路规划红线内的行政执法由公安机关交通管理部门负责，其余由城市管理执法部门负责。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_cf3157517ad5_35 := inBand 50000 200000
theorem rule_cf3157517ad5_35 (fen : Nat) :
    check_cf3157517ad5_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cf3157517ad5_35 49999, check_cf3157517ad5_35 50000, check_cf3157517ad5_35 200000, check_cf3157517ad5_35 200001) =
    (false, true, true, false) := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第三十七条　违反本条例第二十五条规定，由城市管理执法部门予以处罚：
（一）违反第一款第一项规定，擅自将配建停车场改作他用的，责令限期改正；逾期未改正的，处一万元以上十万元以下的罚款。
（二）违反第一款第二项规定，擅自减少机动车停放车位的，责令限期改正；逾期未改正的，每减少一个机动车停车泊位处二百元的罚款。
（三）违反第一款第三项规定，擅自减少非机动车停放使用面积，责令限期改正；逾期未改正的，每减少一平方米处十元的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_cf3157517ad5_37 := inBand 1000000 10000000
theorem rule_cf3157517ad5_37 (fen : Nat) :
    check_cf3157517ad5_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cf3157517ad5_37 999999, check_cf3157517ad5_37 1000000, check_cf3157517ad5_37 10000000, check_cf3157517ad5_37 10000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第三十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_cf3157517ad5_39 := reached 20230701
theorem rule_cf3157517ad5_39 (d : Nat) (h : check_cf3157517ad5_39 d) (later : Nat) (le : d ≤ later) :
    check_cf3157517ad5_39 later := reached_later h le
example : ¬ check_cf3157517ad5_39 20230630 ∧ check_cf3157517ad5_39 20230701 := by
  unfold check_cf3157517ad5_39 reached
  decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第十四条　市容和环境卫生责任人应当承担下列责任：
（一）保持责任区内市容整洁，无乱停车、乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
（三）保持水域洁净，无漂浮垃圾，岸边无堆放垃圾；
（四）保持无扬尘，无焚烧烟尘污染，无恶臭污染，噪声、餐饮油烟排放达标；
（五）按照规定设置环境卫生设施，保持其整洁、完好；
（六）按照规定指定建筑垃圾收集点，收纳居（村）民产生的建筑垃圾；
（七）法律、法规规定的其他责任。
市容和环境卫生责任人对责任区内违反市容和环境卫生管理规定的行为，应当予以制止、要求行为人清理；不听制止的，应当向市容环卫等行政主管部门举报，并协助查处。
违反本条第一款规定，责任人不履行义务，责任区容貌秩序、环境卫生不符合有关标准的，予以警告，责令改正；拒不改正的，可对个人处一百元以上二百元以下罚款，可对单位处五百元以上二千元以下罚款，或者建议其上级主管部门对直接责任人及其主管人员给予处分。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_76429ab315e3_14 := inBand 10000 20000
theorem rule_76429ab315e3_14 (fen : Nat) :
    check_76429ab315e3_14 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_76429ab315e3_14 9999, check_76429ab315e3_14 10000, check_76429ab315e3_14 20000, check_76429ab315e3_14 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第十六条　建（构）筑物、城市雕塑应当保持外形完好、整洁。外立面破损、污秽影响市容的，其产权所有人、管理人或者使用人应当及时整修、清洁。
禁止在建（构）筑物、城市雕塑或其他设施的外立面和临街的门窗、阳台、平台、屋顶、观景台、外走廊及其附属设施堆放、悬挂、张贴影响市容的物品、宣传品。确需在建（构）筑物、设施上悬挂、张贴宣传品等，应当办理审批手续。
违反本条第一款、第二款规定，未及时整修、清洁城市雕塑、建（构）筑物外立面，或违规堆放、悬挂、张贴影响市容的物品、宣传品的，责令改正；拒不改正的，可处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_16 := inBand 5000 20000
theorem rule_76429ab315e3_16 (fen : Nat) :
    check_76429ab315e3_16 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_16 4999, check_76429ab315e3_16 5000, check_76429ab315e3_16 20000, check_76429ab315e3_16 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第十九条　任何单位和个人不得擅自占用城市道路、广场以及其他公共场地。
经批准临时占用城市道路、地下通道、广场以及其他公共场地举办文化、公益、商业等活动的，应当符合审批内容。按要求设置环境卫生设施的，在活动结束后及时清除，保持周围市容和环境卫生整洁。
违反本条第一款、第二款规定的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款；需要立即清除遗洒物、障碍物或者污染物，当事人不能清除的，可决定立即实施代履行。当事人不在场的，应当在事后立即通知当事人，并依法作出处理。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_19 := inBand 5000 20000
theorem rule_76429ab315e3_19 (fen : Nat) :
    check_76429ab315e3_19 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_19 4999, check_76429ab315e3_19 5000, check_76429ab315e3_19 20000, check_76429ab315e3_19 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第二十条　市、县（市、区）人民政府应当科学规划和合理布局集贸市场，完善配套设施，引导农产品、日用小商品经营者进入经营场所从事经营活动。根据需要，可以设置早市、夜市、摊区、临时农副产品市场等，经营者应当按照规定的地点、时限有序经营。
任何单位和个人不得擅自在城市道路、广场以及其他公共场所从事摆摊设点、兜售物品等经营活动。
违反本条第二款规定的，批评教育，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。在查处过程中，可对违法行为人的经营物品、工具实施扣押，并依法处理。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_20 := inBand 5000 20000
theorem rule_76429ab315e3_20 (fen : Nat) :
    check_76429ab315e3_20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_20 4999, check_76429ab315e3_20 5000, check_76429ab315e3_20 20000, check_76429ab315e3_20 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第二十一条　任何单位和个人不得擅自在城市道路、广场以及其他公共场所悬挂、张贴宣传品。
禁止在城市道路散发经营性广告及宣传品。
禁止在城市建（构）筑物、城市道路、护栏、路牌、电线杆、路灯杆、绿篱等设施及树木上喷涂、刻画、粘贴、晾晒。
违反本条第一款、第二款、第三款规定的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_21 := inBand 5000 20000
theorem rule_76429ab315e3_21 (fen : Nat) :
    check_76429ab315e3_21 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_21 4999, check_76429ab315e3_21 5000, check_76429ab315e3_21 20000, check_76429ab315e3_21 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第二十二条　临街和广场周边的经营者不得超出门、窗、外墙进行店外经营、作业或者展示、堆放物品。
违反前款规定的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_22 := inBand 5000 20000
theorem rule_76429ab315e3_22 (fen : Nat) :
    check_76429ab315e3_22 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_22 4999, check_76429ab315e3_22 5000, check_76429ab315e3_22 20000, check_76429ab315e3_22 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第二十三条　机动车停车场、非机动车停放点（亭、棚）应当按照规划合理布局，规范设置。
任何单位和个人不得擅自拆除、移动、遮蔽或者涂改停车设施、设备和标识。
任何单位和个人不得擅自占用城市道路设置停车场、停放点（亭、棚）或者施划停车位。
违反本条第二款规定的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。违反本条第三款规定的，责令改正；拒不改正的，处二万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_23 := inBand 5000 20000
theorem rule_76429ab315e3_23 (fen : Nat) :
    check_76429ab315e3_23 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_23 4999, check_76429ab315e3_23 5000, check_76429ab315e3_23 20000, check_76429ab315e3_23 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第二十五条　闲置用地或者待建用地的临街一侧土地使用权人或者管理人应当规范设置围墙、围挡等隔离设施，其外观应当与周边环境相协调。
违反前款规定，未设置隔离设施或设置不规范的，责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_76429ab315e3_25 := inBand 1000000 5000000
theorem rule_76429ab315e3_25 (fen : Nat) :
    check_76429ab315e3_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_76429ab315e3_25 999999, check_76429ab315e3_25 1000000, check_76429ab315e3_25 5000000, check_76429ab315e3_25 5000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第二十八条　设置户外广告应当符合城市容貌标准和有关技术规范。
有下列情形之一的，不得设置户外广告：
（一）利用建筑物屋顶的；
（二）利用违法建（构）筑物的；
（三）利用交通安全设施、交通标志的；
（四）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（五）妨碍生产或者人民生活，损害市容市貌的；
（六）在国家机关、文物保护单位、风景名胜区等的建筑控制地带，或者市、县（市、区）人民政府禁止设置户外广告的区域设置的。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_76429ab315e3_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_76429ab315e3_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_76429ab315e3_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_76429ab315e3_28, and_assoc]
example : (check_76429ab315e3_28 false false false false false false, check_76429ab315e3_28 false false false false false true, check_76429ab315e3_28 true false false false false false) =
    (false, true, true) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第二十九条　设置大型户外广告必须征得市容环卫行政主管部门同意后，按照有关规定办理审批手续，不得擅自设置或变更。
占用城乡用地和空间修建建（构）筑物设置大型户外广告设施的，应当依法办理规划审批手续。
违反本条第一款规定，未经批准设置大型户外广告、未按批准要求设置或应自行拆除而未拆除的，责令限期拆除，可处一千元以上一万元以下罚款。违反本条第二款规定的，由负有规划行政执法职责的部门依照《中华人民共和国城乡规划法》的相关规定处理。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_76429ab315e3_29 := inBand 100000 1000000
theorem rule_76429ab315e3_29 (fen : Nat) :
    check_76429ab315e3_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_76429ab315e3_29 99999, check_76429ab315e3_29 100000, check_76429ab315e3_29 1000000, check_76429ab315e3_29 1000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第三十条　户外广告设置人应当保持广告及其设施外形美观、安全牢固和亮化设施功能完好。户外广告出现外形污损、图文残缺、灯光显示不完整等影响市容以及存在安全隐患的，应当及时维修或更换，修复前暂停使用。
违反前款规定的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_76429ab315e3_30 := inBand 20000 200000
theorem rule_76429ab315e3_30 (fen : Nat) :
    check_76429ab315e3_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_76429ab315e3_30 19999, check_76429ab315e3_30 20000, check_76429ab315e3_30 200000, check_76429ab315e3_30 200001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第三十三条　招牌设置人应当保持招牌的清洁、美观、完好，文字规范，并确保其牢固、安全。招牌残缺破损、污渍明显的，设置人应当及时更换、修复。
违反前款规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_76429ab315e3_33 := inBand 10000 50000
theorem rule_76429ab315e3_33 (fen : Nat) :
    check_76429ab315e3_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_76429ab315e3_33 9999, check_76429ab315e3_33 10000, check_76429ab315e3_33 50000, check_76429ab315e3_33 50001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第四十条　禁止下列影响城市照明设施正常运行的行为：
（一）在城市照明设施上刻划、涂污；
（二）在城市照明设施安全距离内，擅自植树、挖坑、取土或者设置其他物体，或者倾倒腐蚀性物品；
（三）擅自在城市照明设施上悬挂、张贴、设置广告、宣传品或者其他物品；
（四）擅自在城市照明设施上架设管线、安装其他设施或者接用电源；
（五）擅自迁移、拆除、利用城市照明设施；
（六）其他可能影响城市照明设施正常运行的行为。
违反前款规定行为之一的，责令改正，可对个人处二百元以上一千元以下罚款，可对单位处一千元以上三万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_76429ab315e3_40 := inBand 20000 100000
theorem rule_76429ab315e3_40 (fen : Nat) :
    check_76429ab315e3_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_76429ab315e3_40 19999, check_76429ab315e3_40 20000, check_76429ab315e3_40 100000, check_76429ab315e3_40 100001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第四十二条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、吐口香糖、便溺，乱扔果皮、果核、纸屑、烟蒂、饮料罐、玻璃瓶（渣）、包装袋（盒）等废弃物；
（二）从建（构）筑物内向外抛掷杂物、废弃物；
（三）乱丢废电池、荧光灯管、电子显示屏等有毒有害废弃物；
（四）在非指定地点倾倒生活污水、污油、粪便，乱扔动物尸体等废弃物或将废弃物扫入、排入城市排水沟、地下管道、河道；
（五）在城市道路、广场、居民小区、河道内外两侧等非公共祭扫场所或非指定场所抛撒、焚烧冥器及冥钞等祭祀用品；
（六）其他影响城市环境卫生的行为。
违反前款规定之一的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_42 := inBand 5000 20000
theorem rule_76429ab315e3_42 (fen : Nat) :
    check_76429ab315e3_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_42 4999, check_76429ab315e3_42 5000, check_76429ab315e3_42 20000, check_76429ab315e3_42 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第四十三条　临街各类经营场所在经营活动中或进行装修、装饰作业时，应当保持周围环境卫生整洁，产生的污水、渣土或者废弃物应当妥善处置，不得污染环境卫生。
违反前款规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_76429ab315e3_43 := inBand 10000 50000
theorem rule_76429ab315e3_43 (fen : Nat) :
    check_76429ab315e3_43 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_76429ab315e3_43 9999, check_76429ab315e3_43 10000, check_76429ab315e3_43 50000, check_76429ab315e3_43 50001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第四十四条　禁止在住宅区内饲养家禽、家畜或者食用鸽。
饲养信鸽的，应当遵守体育行政主管部门、民航管理部门的有关规定，并采取措施防止影响市容和环境卫生。
禁止在住宅楼阳台、窗台、观景台、公共通道（楼梯、走廊）等影响公共环境的地方搭建鸽舍。
违反本条第一款规定的，责令限期处理；逾期不处理的，予以没收，可并处五十元以上二百元以下罚款。违反本条第三款规定的，责令限期拆除搭建的鸽舍；逾期不拆除的，处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_44 := inBand 5000 20000
theorem rule_76429ab315e3_44 (fen : Nat) :
    check_76429ab315e3_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_44 4999, check_76429ab315e3_44 5000, check_76429ab315e3_44 20000, check_76429ab315e3_44 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第四十六条　单位或个人设置机动车停车场应当对场地及出入口地面作硬化处理等措施，防止出场车辆带泥污染环境。
违反前款规定，未对场地及出入口地面作硬化处理的，责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_76429ab315e3_46 := inBand 100000 500000
theorem rule_76429ab315e3_46 (fen : Nat) :
    check_76429ab315e3_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_76429ab315e3_46 99999, check_76429ab315e3_46 100000, check_76429ab315e3_46 500000, check_76429ab315e3_46 500001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第四十七条　运输垃圾、渣土、砂石、土方、水泥、混凝土、灰浆、煤炭等散装、流体物料的车辆应当采取密闭或者其他有效措施，防止物料遗撒造成扬尘污染，并按照规定路线行驶。
上述车辆应当保持轮胎整洁，不得带泥上道路行驶。
违反本条第一款规定，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
违反本条第二款规定，轮胎带泥行驶的，责令改正，处一百元以上一千元以下的罚款。
违反本条第一款、第二款规定，需要立即清除污染路面，当事人不能清除的，可决定立即实施代履行。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_76429ab315e3_47 := inBand 200000 2000000
theorem rule_76429ab315e3_47 (fen : Nat) :
    check_76429ab315e3_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_76429ab315e3_47 199999, check_76429ab315e3_47 200000, check_76429ab315e3_47 2000000, check_76429ab315e3_47 2000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第四十八条　市、县（市、区）、乡镇人民政府、街道办事处应当加强对餐饮服务业布局和设置的引导，在经营主体登记注册环节提示选址禁止性要求。
排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
禁止通过下水管道、私挖地沟等方式排放油烟。
排放油烟污染物的餐饮服务业经营者应当采取有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染。
违反本条第二款、第三款、第四款规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者通过下水管道、私挖地沟等方式排放油烟，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条第二款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由市、县（市、区）人民政府确定的监督管理部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_76429ab315e3_48 := inBand 500000 5000000
theorem rule_76429ab315e3_48 (fen : Nat) :
    check_76429ab315e3_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_76429ab315e3_48 499999, check_76429ab315e3_48 500000, check_76429ab315e3_48 5000000, check_76429ab315e3_48 5000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第五十条　从事生活垃圾经营性清扫、收集、运输、处置服务活动和餐厨垃圾经营性收集、运输、处置服务活动的，应当依法取得相应的经营服务许可证。
市、县（市、区）市容环卫行政主管部门应当编制已取得许可的餐厨垃圾收集、运输、处理单位名单目录，并定期向社会公布。
违反本条第一款规定，擅自从事生活垃圾经营性清扫、收集、运输、处置服务活动或者擅自从事餐厨垃圾经营性收集、运输、处置服务活动的，责令停止违法行为，情节轻微的，对个人并处五十元以上二百元以下罚款，对单位并处一万元以上二万元以下罚款；情节严重的，对个人并处二百元以上一千元以下罚款，对单位并处二万元以上三万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76429ab315e3_50 := inBand 5000 20000
theorem rule_76429ab315e3_50 (fen : Nat) :
    check_76429ab315e3_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76429ab315e3_50 4999, check_76429ab315e3_50 5000, check_76429ab315e3_50 20000, check_76429ab315e3_50 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第五十一条　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
违反前款规定的，责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款；对个人处一百元以上五百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_76429ab315e3_51 := inBand 10000000 100000000
theorem rule_76429ab315e3_51 (fen : Nat) :
    check_76429ab315e3_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_76429ab315e3_51 9999999, check_76429ab315e3_51 10000000, check_76429ab315e3_51 100000000, check_76429ab315e3_51 100000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第五十二条　运输生活垃圾、餐厨垃圾不得污染城市道路和环境，运输车辆应当及时清洗、消毒。
违反前款规定，在运输过程中外溢污水的，或沿途丢弃、遗洒生活垃圾、餐厨垃圾的，责令改正，对个人处二百元以下罚款，对单位处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_76429ab315e3_52 := inBand 500000 5000000
theorem rule_76429ab315e3_52 (fen : Nat) :
    check_76429ab315e3_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_76429ab315e3_52 499999, check_76429ab315e3_52 500000, check_76429ab315e3_52 5000000, check_76429ab315e3_52 5000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第五十四条　处置建筑垃圾的单位应当经市容环卫行政主管部门核准，并按核准内容进行处置。
违反前款规定，未经核准擅自处置建筑垃圾或未按核准内容处置建筑垃圾的，责令改正，给予警告，并对施工单位处一万元以上十万元以下罚款，对建设单位、运输建筑垃圾的单位处五千元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_76429ab315e3_54 := inBand 1000000 10000000
theorem rule_76429ab315e3_54 (fen : Nat) :
    check_76429ab315e3_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_76429ab315e3_54 999999, check_76429ab315e3_54 1000000, check_76429ab315e3_54 10000000, check_76429ab315e3_54 10000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第五十五条　居（村）民委员会、物业服务企业应当指定建筑垃圾收集地点，收纳居（村）民产生的建筑垃圾。装饰装修房屋过程中产生的建筑垃圾应当与生活垃圾分别收集，并堆放到指定地点。
任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
危险废物的处置应当按照国家、省有关规定进行。不得将危险废物混入建筑垃圾擅自倾倒、堆放。
违反本条第二款规定的，对个人责令改正，处一百元以上一千元以下的罚款；对单位的处罚，依照有关法律、法规的规定处理。
违反本条第三款规定的，由市人民政府生态环境主管部门或者其设立的派出机构依照有关法律、法规的规定处理。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_76429ab315e3_55 := inBand 10000 100000
theorem rule_76429ab315e3_55 (fen : Nat) :
    check_76429ab315e3_55 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_76429ab315e3_55 9999, check_76429ab315e3_55 10000, check_76429ab315e3_55 100000, check_76429ab315e3_55 100001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第五十九条　环境卫生作业推行社会化服务。
从事环境卫生作业服务的企业应当履行以下义务：
（一）遵守环境卫生作业服务规范，达到城市容貌标准和城市环境卫生质量标准；
（二）按照市容环卫行政主管部门规定的时间进行环卫作业，避开高峰时段，减少对道路交通和市民生产、生活的影响；
（三）从事垃圾处置的单位应当委托具有资质的机构，定期进行水、气、土壤等环境影响监测，进行垃圾处置设施的性能和环保指标的检测评价，并向市容环卫行政主管部门报告检测、评价结果。市容环卫行政主管部门应当定期对其检测、评价结果进行复查。
从事城市生活垃圾、餐厨垃圾经营性清扫、收集、运输的单位不履行前款规定义务的，责令改正，可处五千元以上三万元以下罚款；从事城市生活垃圾、餐厨垃圾经营性处置的单位不履行前款规定义务的，责令改正，可处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_76429ab315e3_59 := inBand 500000 3000000
theorem rule_76429ab315e3_59 (fen : Nat) :
    check_76429ab315e3_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_76429ab315e3_59 499999, check_76429ab315e3_59 500000, check_76429ab315e3_59 3000000, check_76429ab315e3_59 3000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第六十一条　禁止擅自关闭、闲置或者拆除生活垃圾处理设施、场所；确有必要关闭、闲置或者拆除的，应当经市、县（市、区）人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
违反前款规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，责令改正，并处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_76429ab315e3_61 := inBand 10000000 100000000
theorem rule_76429ab315e3_61 (fen : Nat) :
    check_76429ab315e3_61 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_76429ab315e3_61 9999999, check_76429ab315e3_61 10000000, check_76429ab315e3_61 100000000, check_76429ab315e3_61 100000001) =
    (false, true, true, false) := by decide

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文
第四十六条　互联网租赁自行车使用人违规停放互联网租赁自行车，影响交通秩序的，由公安机关交通管理部门依法予以处理。
互联网租赁自行车运营企业未采取有效措施规范车辆停放，影响市容市貌的，由城市管理行政执法部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b44bda08991f_46 := inBand 100000 1000000
theorem rule_b44bda08991f_46 (fen : Nat) :
    check_b44bda08991f_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b44bda08991f_46 99999, check_b44bda08991f_46 100000, check_b44bda08991f_46 1000000, check_b44bda08991f_46 1000001) =
    (false, true, true, false) := by decide

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文
第四十九条　水电站运营单位、水库管理单位在非汛期排放库底水体，违反本条例第三十六条第二款规定，未在七日前向所在地生态环境和水行政主管部门报告的，由市人民政府生态环境主管部门或者其设立的派出机构处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_958467b713fd_49 := inBand 500000 2000000
theorem rule_958467b713fd_49 (fen : Nat) :
    check_958467b713fd_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_958467b713fd_49 499999, check_958467b713fd_49 500000, check_958467b713fd_49 2000000, check_958467b713fd_49 2000001) =
    (false, true, true, false) := by decide

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文
第十四条　建设项目有下列情形之一的，市、县（市、区）人民政府住房和城乡建设主管部门应当会同同级自然资源和规划主管部门，组织有关部门和专家对其海绵城市建设内容进行论证：
（一）国家、省、市级重点建设项目；
（二）对排水流域影响较大的河、湖、渠、公园、绿地的建设项目；
（三）对原有自然生态、地形地貌影响较大的建设项目；
（四）其他应当进行论证的建设项目。
任一情形 · 「建设项目有下列情形之一的，市、县（市、区）人民政府住房和城乡建设主管部门应当会同同级自然资源和规划主管部门，组织有关部门和专家对其海绵城市建设内容进行论证：」
-/
def check_660871b695af_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_660871b695af_14 (x1 x2 x3 x4 : Bool) :
    check_660871b695af_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_660871b695af_14, and_assoc]
example : (check_660871b695af_14 false false false false, check_660871b695af_14 false false false true, check_660871b695af_14 true false false false) =
    (false, true, true) := by decide

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文
第二十条　建设项目有下列情形之一的，对其海绵城市建设管控指标不作强制性要求：
（一）位于易发生滑坡、崩塌、泥石流、地面塌陷等地质条件不适宜进行海绵城市建设区域的；
（二）石油化工生产基地、加油站、大量生产或者使用重金属企业、垃圾填埋场、综合性医院、传染病医院、危险化学品仓储区等因水污染防治需要无法进行海绵城市建设的；
（三）对已有建筑物进行翻新、改建等不涉及室外工程的；
（四）因场地条件、项目类型等因素制约，无法进行海绵城市建设的；
（五）法律法规规定的其他情形。
任一情形 · 「建设项目有下列情形之一的，对其海绵城市建设管控指标不作强制性要求：」
-/
def check_660871b695af_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_660871b695af_20 (x1 x2 x3 x4 x5 : Bool) :
    check_660871b695af_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_660871b695af_20, and_assoc]
example : (check_660871b695af_20 false false false false false, check_660871b695af_20 false false false false true, check_660871b695af_20 true false false false false) =
    (false, true, true) := by decide

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文
第三十三条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_660871b695af_33 := reached 20240901
theorem rule_660871b695af_33 (d : Nat) (h : check_660871b695af_33 d) (later : Nat) (le : d ≤ later) :
    check_660871b695af_33 later := reached_later h le
example : ¬ check_660871b695af_33 20240831 ∧ check_660871b695af_33 20240901 := by
  unfold check_660871b695af_33 reached
  decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文
第十七条　物业服务区域内符合下列情形之一的，可以申请组建物业管理委员会：
（一）符合《四川省物业管理条例》规定的召开首次业主大会会议情形，经物业所在地街道办事处（乡镇人民政府）指导后，不能选举产生业主委员会的；
（二）业主委员会任期内，业主委员会成员不足总数的二分之一或者存在无法正常履行职责的其他情形，需要提前换届，经物业所在地街道办事处（乡镇人民政府）组织后，不能选举产生新的业主委员会的；
（三）业主委员会任期届满，不能选举产生新一届业主委员会的。
具有前款情形之一的，专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当在收到书面申请后十日内进行核实是否符合组建物业管理委员会的情形。符合的，应当在收到书面申请后六十日内组建物业管理委员会；不符合的，应当告知原因，并在该物业服务区域内显著位置公示。
物业管理委员会作为临时机构，任期一般不超过两年，依照《四川省物业管理条例》的规定履行业主委员会相应职责，组织业主共同决定物业管理事项，推进选举产生业主委员会。
日数余量 · 「六十日内」
-/
def check_f64256987074_17 := remaining .day 60
theorem rule_f64256987074_17 (used : Nat) :
    (∃ r : Int, check_f64256987074_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f64256987074_17 .day 59, check_f64256987074_17 .day 60, check_f64256987074_17 .day 61, check_f64256987074_17 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文
第三十二条　物业服务人或者业主委员会利用共有部分开展经营活动的，收支情况应当单独列账，至少每半年公示一次收支情况。
业主对收支情况有异议的，物业服务人或者业主委员会应当及时答复。业主有权查阅、复制相关收支明细、合同等材料。
已经设立业主共有资金账户的，物业服务人应当按照合同约定的时间和方式将业主共有部分收益转入业主共有资金账户；前期物业服务合同未约定的，物业服务人应当在业主共有资金账户设立之日起十五日内转入。
物业服务区域专有部分面积占比百分之二十以上的业主或者人数占比百分之二十以上的业主对共有部分收益收支情况提出书面异议的，可以组织业主审计小组或者委托第三方机构进行财务审计，物业服务人、业主委员会不得拒绝或者阻碍。街道办事处（乡镇人民政府）应当进行指导监督。
街道办事处（乡镇人民政府）应当每年开展一次对共有资金使用和收支情况的检查，检查情况应当在物业服务区域内显著位置公示。
日数余量 · 「十五日内」
-/
def check_f64256987074_32 := remaining .day 15
theorem rule_f64256987074_32 (used : Nat) :
    (∃ r : Int, check_f64256987074_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f64256987074_32 .day 14, check_f64256987074_32 .day 15, check_f64256987074_32 .day 16, check_f64256987074_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
