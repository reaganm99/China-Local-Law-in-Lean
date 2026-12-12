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

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文
第十四条　本规定自2024年12月1日起施行。
施行日 · 「本规定自2024年12月1日起施行。」
-/
def check_6d815f93018e_14 := reached 20241201
theorem rule_6d815f93018e_14 (d : Nat) (h : check_6d815f93018e_14 d) (later : Nat) (le : d ≤ later) :
    check_6d815f93018e_14 later := reached_later h le
example : ¬ check_6d815f93018e_14 20241130 ∧ check_6d815f93018e_14 20241201 := by
  unfold check_6d815f93018e_14 reached
  decide

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文
第二十八条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_004aaa24975e_28 := reached 20250601
theorem rule_004aaa24975e_28 (d : Nat) (h : check_004aaa24975e_28 d) (later : Nat) (le : d ≤ later) :
    check_004aaa24975e_28 later := reached_later h le
example : ¬ check_004aaa24975e_28 20250531 ∧ check_004aaa24975e_28 20250601 := by
  unfold check_004aaa24975e_28 reached
  decide

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文
第三十八条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_3a8e44e9d056_38 := reached 20230701
theorem rule_3a8e44e9d056_38 (d : Nat) (h : check_3a8e44e9d056_38 d) (later : Nat) (le : d ≤ later) :
    check_3a8e44e9d056_38 later := reached_later h le
example : ¬ check_3a8e44e9d056_38 20230630 ∧ check_3a8e44e9d056_38 20230701 := by
  unfold check_3a8e44e9d056_38 reached
  decide

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文
第三十六条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_880459fb8959_36 := reached 20220101
theorem rule_880459fb8959_36 (d : Nat) (h : check_880459fb8959_36 d) (later : Nat) (le : d ≤ later) :
    check_880459fb8959_36 later := reached_later h le
example : ¬ check_880459fb8959_36 20211231 ∧ check_880459fb8959_36 20220101 := by
  unfold check_880459fb8959_36 reached
  decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第十八条　具有下列情形之一的，养犬人应当持准养证和犬牌办理变更、注销登记：
（一）养犬人地址、联系方式等变更的，应当自变更之日起十日内办理变更登记；
（二）养犬人将犬只转让或者赠与他人的，受让人应当符合本条例规定的条件，并在十日内办理变更登记；
（三）养犬人死亡，继承人继续饲养犬只的，应当符合本条例规定的条件，并在十日内办理变更登记；
（四）放弃饲养犬只且无法自行妥善处置的，应当将犬只送交犬只收容留检场所，并在十日内办理注销登记；
（五）饲养的犬只死亡或者丢失的，应当自犬只死亡或者确定丢失之日起十日内办理注销登记。
准养证、犬牌遗失的，养犬人应当自遗失之日起十日内补办。
日数余量 · 「自变更之日起十日内」
-/
def check_997e8192ec38_18 := remaining .day 10
theorem rule_997e8192ec38_18 (used : Nat) :
    (∃ r : Int, check_997e8192ec38_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_997e8192ec38_18 .day 9, check_997e8192ec38_18 .day 10, check_997e8192ec38_18 .day 11, check_997e8192ec38_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第三十一条　违反本条例第十五条第一款规定，养犬人在限养区内养犬未办理初始登记的，由公安机关责令限期改正，处每只二千元以上五千元以下罚款；逾期不改正的，没收犬只。
违反本条例第十五条第二款、第十八条第一款规定，养犬人在限养区内养犬未办理延续登记或者变更登记的，由公安机关责令限期改正，处每只一千元以上二千元以下罚款。
前两款规定的处罚，可以委托给办理养犬登记的部门实施。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_997e8192ec38_31 := inBand 200000 500000
theorem rule_997e8192ec38_31 (fen : Nat) :
    check_997e8192ec38_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_997e8192ec38_31 199999, check_997e8192ec38_31 200000, check_997e8192ec38_31 500000, check_997e8192ec38_31 500001) =
    (false, true, true, false) := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第三十二条　违反本条例第十七条第一款规定，限养区内养犬单位未配置安全防护设施或者未安排专人饲养管理犬只的，由城市管理行政主管部门责令限期改正，可以处五千元以上二万元以下罚款；逾期不改正的，没收犬只。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_997e8192ec38_32 := inBand 500000 2000000
theorem rule_997e8192ec38_32 (fen : Nat) :
    check_997e8192ec38_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_997e8192ec38_32 499999, check_997e8192ec38_32 500000, check_997e8192ec38_32 2000000, check_997e8192ec38_32 2000001) =
    (false, true, true, false) := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第三十三条　违反本条例第十九条第一款第三项规定，携犬进入公共楼道、电梯以及其他人员密集场所未采取安全措施的，由公安机关责令改正；拒不改正的，处一百元以上五百元以下罚款。
违反本条例第十九条第一款第五项规定，在公共楼道、楼顶、绿地、地下室等公共区域饲养犬只的，由城市管理行政主管部门责令改正，处二百元以上二千元以下罚款；拒不改正的，没收犬只。
违反本条例第十九条第一款第六项规定，遗弃、虐待或者虐杀犬只的，由城市管理行政主管部门责令改正，处五百元以上五千元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_997e8192ec38_33 := inBand 10000 50000
theorem rule_997e8192ec38_33 (fen : Nat) :
    check_997e8192ec38_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_997e8192ec38_33 9999, check_997e8192ec38_33 10000, check_997e8192ec38_33 50000, check_997e8192ec38_33 50001) =
    (false, true, true, false) := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第三十四条　违反本条例第二十条规定，有下列情形之一的，由城市管理行政主管部门责令改正；拒不改正的，处二十元以上五十元以下罚款：
（一）由无民事能力人或者限制民事行为能力人携犬的；
（二）未在犬只颈部佩戴犬牌的；
（三）与行人争道抢行的。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_997e8192ec38_34 := inBand 2000 5000
theorem rule_997e8192ec38_34 (fen : Nat) :
    check_997e8192ec38_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_997e8192ec38_34 1999, check_997e8192ec38_34 2000, check_997e8192ec38_34 5000, check_997e8192ec38_34 5001) =
    (false, true, true, false) := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第三十五条　违反本条例第二十一条第一款第一项至第四项、第二款、第三款规定，携带犬只进入禁入区域的，由城市管理行政主管部门责令立即改正，处五百元以上二千元以下罚款。
违反本条例第二十一条第一款第五项规定，携带犬只进入公共交通工具的，由公安机关责令立即改正，处五百元以上二千元以下罚款。
违反本条例第二十一条第四款规定，上学放学期间在中小学及幼儿园周边道路携犬逗留的，由城市管理行政主管部门责令立即改正，可以处五百元以上二千元以下罚款。
违反本条例第二十一条第五款规定，携带限养区外饲养的烈性犬或者大型犬进入限养区内的，由城市管理行政主管部门责令改正，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_997e8192ec38_35 := inBand 200000 500000
theorem rule_997e8192ec38_35 (fen : Nat) :
    check_997e8192ec38_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_997e8192ec38_35 199999, check_997e8192ec38_35 200000, check_997e8192ec38_35 500000, check_997e8192ec38_35 500001) =
    (false, true, true, false) := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第三十八条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_997e8192ec38_38 := reached 20200701
theorem rule_997e8192ec38_38 (d : Nat) (h : check_997e8192ec38_38 d) (later : Nat) (le : d ≤ later) :
    check_997e8192ec38_38 later := reached_later h le
example : ¬ check_997e8192ec38_38 20200630 ∧ check_997e8192ec38_38 20200701 := by
  unfold check_997e8192ec38_38 reached
  decide

/- 《温州市危险住宅处置规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d
原文
第四条　市、县（市、区）住房城乡建设主管部门是本行政区域内危险住宅处置的主管部门，负责危险住宅的安全监督管理工作，履行下列职责：
（一）接到住宅安全隐患的反映、报告后，发现依法需要鉴定而住宅使用安全责任人未委托鉴定的，应当在七日内向住宅使用安全责任人发出限期委托鉴定通知书；住宅使用安全责任人未在规定期限内委托鉴定的，可以委托鉴定。
（二）对危险住宅设置警示标识和安全防护设施，并在收到鉴定报告之日起三日内，向住宅使用安全责任人发出督促解危通知书，提出对危险住宅的处理意见和解危期限。
（三）建立健全危险住宅信息录入管理制度，统计汇总危险住宅有关数据，发现成片危险住宅的，及时报告本级人民政府。
（四）法律、法规规定的其他职责。
其他有关部门应当依照各自职责，协助、配合住房城乡建设主管部门开展危险住宅处置工作。住房城乡建设主管部门应当及时将协助、配合通知书等送达给有关部门。
日数余量 · 「七日内」
-/
def check_23340c0303dc_4 := remaining .day 7
theorem rule_23340c0303dc_4 (used : Nat) :
    (∃ r : Int, check_23340c0303dc_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_23340c0303dc_4 .day 6, check_23340c0303dc_4 .day 7, check_23340c0303dc_4 .day 8, check_23340c0303dc_4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市危险住宅处置规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d
原文
第九条　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
违反本规定第五条第一款规定，住宅使用安全责任人破坏住宅承重结构的，由县（市、区）住房城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_23340c0303dc_9 := inBand 5000000 10000000
theorem rule_23340c0303dc_9 (fen : Nat) :
    check_23340c0303dc_9 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_23340c0303dc_9 4999999, check_23340c0303dc_9 5000000, check_23340c0303dc_9 10000000, check_23340c0303dc_9 10000001) =
    (false, true, true, false) := by decide

/- 《温州市危险住宅处置规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d
原文
第十条　本规定自2018年3月1日起施行。
施行日 · 「本规定自2018年3月1日起施行。」
-/
def check_23340c0303dc_10 := reached 20180301
theorem rule_23340c0303dc_10 (d : Nat) (h : check_23340c0303dc_10 d) (later : Nat) (le : d ≤ later) :
    check_23340c0303dc_10 later := reached_later h le
example : ¬ check_23340c0303dc_10 20180228 ∧ check_23340c0303dc_10 20180301 := by
  unfold check_23340c0303dc_10 reached
  decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文
第二十二条　禁止下列损坏城市绿化和绿化设施的行为：
（一）依树搭棚、架设天线，钉、拴树木，剥刮树皮，损害根系；
（二）以水泥、沥青等硬化树穴，向树穴倾倒热水、有害物质；
（三）在绿地内挖坑取土、堆物、停车、放牧、动用明火、开垦种植、倾倒废弃物；
（四）进入或者踩踏设有明示禁止标志的绿地；
（五）在公园绿地内洗涤；
（六）其他损坏城市绿化和绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化和绿化设施的行为：」
-/
def check_ef31bf28e3d3_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ef31bf28e3d3_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ef31bf28e3d3_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ef31bf28e3d3_22, and_assoc]
example : (check_ef31bf28e3d3_22 false false false false false false, check_ef31bf28e3d3_22 false false false false false true, check_ef31bf28e3d3_22 true false false false false false) =
    (false, true, true) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文
第二十四条　违反本条例第十八条规定，养护管理责任人未履行养护管理责任的，由城市绿化行政主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
责任人为城市绿化行政主管部门或者市、县(市、区)人民政府确定的街道办事处、镇人民政府的，由所在单位或者上级主管部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员给予处理。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_ef31bf28e3d3_24 := inBand 50000 500000
theorem rule_ef31bf28e3d3_24 (fen : Nat) :
    check_ef31bf28e3d3_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ef31bf28e3d3_24 49999, check_ef31bf28e3d3_24 50000, check_ef31bf28e3d3_24 500000, check_ef31bf28e3d3_24 500001) =
    (false, true, true, false) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文
第二十五条　违反本条例第十九条第一款规定，未经批准占用城市绿地的，由城市绿化行政主管部门责令改正，可以处所占用绿地面积每平方米五百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十九条第三款规定，不按照批准的位置、面积和期限占用城市绿地的，由城市绿化行政主管部门责令改正，可以处所占用绿地面积每平方米每日五十元以上二百元以下罚款。临时占用期满后未及时清理现场的，由城市绿化行政主管部门责令改正，可以处一千元以上一万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_ef31bf28e3d3_25 := inBand 50000 200000
theorem rule_ef31bf28e3d3_25 (fen : Nat) :
    check_ef31bf28e3d3_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ef31bf28e3d3_25 49999, check_ef31bf28e3d3_25 50000, check_ef31bf28e3d3_25 200000, check_ef31bf28e3d3_25 200001) =
    (false, true, true, false) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文
第二十七条　违反本条例第二十二条规定，损坏城市绿化及其设施的，由城市绿化行政主管部门责令改正，可以处一百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_ef31bf28e3d3_27 := inBand 10000 100000
theorem rule_ef31bf28e3d3_27 (fen : Nat) :
    check_ef31bf28e3d3_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_ef31bf28e3d3_27 9999, check_ef31bf28e3d3_27 10000, check_ef31bf28e3d3_27 100000, check_ef31bf28e3d3_27 100001) =
    (false, true, true, false) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文
第三十条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_ef31bf28e3d3_30 := reached 20180301
theorem rule_ef31bf28e3d3_30 (d : Nat) (h : check_ef31bf28e3d3_30 d) (later : Nat) (le : d ≤ later) :
    check_ef31bf28e3d3_30 later := reached_later h le
example : ¬ check_ef31bf28e3d3_30 20180228 ∧ check_ef31bf28e3d3_30 20180301 := by
  unfold check_ef31bf28e3d3_30 reached
  decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文
第二十七条　违反本条例第十一条第三项规定，家政服务机构指派或者介绍未按照规定参加体检的家政服务人员从事家政服务的，由人力资源和社会保障部门责令改正，可以处五千元以下罚款；家政服务机构指派或者介绍体检不合格的家政服务人员从事家政服务的，由人力资源和社会保障部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_a77f55251856_27 := inBand 200000 2000000
theorem rule_a77f55251856_27 (fen : Nat) :
    check_a77f55251856_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a77f55251856_27 199999, check_a77f55251856_27 200000, check_a77f55251856_27 2000000, check_a77f55251856_27 2000001) =
    (false, true, true, false) := by decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文
第二十八条　违反本条例第十五条第一款规定，家政服务机构隐瞒相关人员患有传染性疾病或者其他可能危及他人人身和财产安全的重要事实或者提供虚假情况的，由人力资源和社会保障部门责令改正，处二千元以上二万元以下罚款；家政服务人员、家政服务消费者隐瞒相关人员患有传染性疾病或者其他可能危及他人人身和财产安全的重要事实或者提供虚假情况的，由人力资源和社会保障部门责令改正，处五百元以上五千元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_a77f55251856_28 := inBand 200000 2000000
theorem rule_a77f55251856_28 (fen : Nat) :
    check_a77f55251856_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a77f55251856_28 199999, check_a77f55251856_28 200000, check_a77f55251856_28 2000000, check_a77f55251856_28 2000001) =
    (false, true, true, false) := by decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文
第三十一条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_a77f55251856_31 := reached 20210801
theorem rule_a77f55251856_31 (d : Nat) (h : check_a77f55251856_31 d) (later : Nat) (le : d ≤ later) :
    check_a77f55251856_31 later := reached_later h le
example : ¬ check_a77f55251856_31 20210731 ∧ check_a77f55251856_31 20210801 := by
  unfold check_a77f55251856_31 reached
  decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文
第四十一条　建设单位违反本条例第十五条第一款规定，未移交居家养老服务用房的，由民政部门责令限期改正，逾期不改正的，处以未移交居家养老服务用房套内建筑面积每平方米五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_bbae76bc49ab_41 := inBand 50000 500000
theorem rule_bbae76bc49ab_41 (fen : Nat) :
    check_bbae76bc49ab_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_bbae76bc49ab_41 49999, check_bbae76bc49ab_41 50000, check_bbae76bc49ab_41 500000, check_bbae76bc49ab_41 500001) =
    (false, true, true, false) := by decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文
第四十二条　违反本条例第十五条第二款规定，擅自拆除居家养老服务设施的，由民政部门责令限期改正，逾期不改正的，处以五万元以上五十万元以下罚款；情节严重的，处以五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_bbae76bc49ab_42 := inBand 5000000 50000000
theorem rule_bbae76bc49ab_42 (fen : Nat) :
    check_bbae76bc49ab_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_bbae76bc49ab_42 4999999, check_bbae76bc49ab_42 5000000, check_bbae76bc49ab_42 50000000, check_bbae76bc49ab_42 50000001) =
    (false, true, true, false) := by decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文
第四十五条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_bbae76bc49ab_45 := reached 20220701
theorem rule_bbae76bc49ab_45 (d : Nat) (h : check_bbae76bc49ab_45 d) (later : Nat) (le : d ≤ later) :
    check_bbae76bc49ab_45 later := reached_later h le
example : ¬ check_bbae76bc49ab_45 20220630 ∧ check_bbae76bc49ab_45 20220701 := by
  unfold check_bbae76bc49ab_45 reached
  decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第二十二条　沿街和广场周边的经营者不得有下列行为：
（一）超出门、窗进行店外经营、作业或者展示商品；
（二）在店外堆放、吊挂、晾晒有碍市容观瞻的物品；
（三）在道路路缘设置接坡。
禁止行为 · 「沿街和广场周边的经营者不得有下列行为：」
-/
def check_82ed56df4de1_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_82ed56df4de1_22 (x1 x2 x3 : Bool) :
    check_82ed56df4de1_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_82ed56df4de1_22, and_assoc]
example : (check_82ed56df4de1_22 false false false, check_82ed56df4de1_22 false false true, check_82ed56df4de1_22 true false false) =
    (false, true, true) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第三十一条　新区开发、旧城改建、住宅小区建设、道路拓建以及其他大型公用建筑建设时，应当按照规定的标准配套建设公共厕所、垃圾转运站等环境卫生设施，并与主体工程同时设计、同时施工、同时投入使用。环境卫生设施的设计方案，应当征求市容环境卫生主管部门的意见。
环境卫生设施竣工验收合格后十五日内，建设单位应当报所在地市容环境卫生主管部门备案。
日数余量 · 「十五日内」
-/
def check_82ed56df4de1_31 := remaining .day 15
theorem rule_82ed56df4de1_31 (used : Nat) :
    (∃ r : Int, check_82ed56df4de1_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_82ed56df4de1_31 .day 14, check_82ed56df4de1_31 .day 15, check_82ed56df4de1_31 .day 16, check_82ed56df4de1_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第三十四条　任何单位和个人应当维护城市环境卫生，禁止下列行为：
（一）随地吐痰、便溺；
（二）乱丢果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；
（三）乱倒生活垃圾、污水、粪便；
（四）在露天场所或者垃圾收集容器内焚烧树叶、垃圾以及其他废弃物；
（五）法律、法规、规章规定的其他影响城市环境卫生的行为。
禁止行为 · 「任何单位和个人应当维护城市环境卫生，禁止下列行为：」
-/
def check_82ed56df4de1_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_82ed56df4de1_34 (x1 x2 x3 x4 x5 : Bool) :
    check_82ed56df4de1_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_82ed56df4de1_34, and_assoc]
example : (check_82ed56df4de1_34 false false false false false, check_82ed56df4de1_34 false false false false true, check_82ed56df4de1_34 true false false false false) =
    (false, true, true) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第四十四条　违反本条例第十二条规定，市容环境卫生责任人不履行环境卫生保洁责任、不按照规定设置环境卫生设施或者未保持环境卫生设施整洁、完好的，责令限期改正，对单位处五百元以上五千元以下罚款，对个人处五十元以上二百元以下罚款。
责任人为市容环境卫生主管部门、街道办事处、镇人民政府的，由所在单位或者上级主管部门对直接负责的主管人员给予处理。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_82ed56df4de1_44 := inBand 50000 500000
theorem rule_82ed56df4de1_44 (fen : Nat) :
    check_82ed56df4de1_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_82ed56df4de1_44 49999, check_82ed56df4de1_44 50000, check_82ed56df4de1_44 500000, check_82ed56df4de1_44 500001) =
    (false, true, true, false) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第四十五条　违反本条例第十四条第一款规定，街道两侧建（构）筑物外立面装修装饰不符合城市容貌标准的，责令限期改正，对单位处二千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_82ed56df4de1_45 := inBand 200000 2000000
theorem rule_82ed56df4de1_45 (fen : Nat) :
    check_82ed56df4de1_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_82ed56df4de1_45 199999, check_82ed56df4de1_45 200000, check_82ed56df4de1_45 2000000, check_82ed56df4de1_45 2000001) =
    (false, true, true, false) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第四十六条　违反本条例第十八条规定，隔离设施未设置或者设置不规范的，责令限期改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_82ed56df4de1_46 := inBand 50000 500000
theorem rule_82ed56df4de1_46 (fen : Nat) :
    check_82ed56df4de1_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_82ed56df4de1_46 49999, check_82ed56df4de1_46 50000, check_82ed56df4de1_46 500000, check_82ed56df4de1_46 500001) =
    (false, true, true, false) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第四十八条　违反本条例第二十二条规定，在道路路缘设置接坡的，责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_82ed56df4de1_48 := inBand 10000 100000
theorem rule_82ed56df4de1_48 (fen : Nat) :
    check_82ed56df4de1_48 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_82ed56df4de1_48 9999, check_82ed56df4de1_48 10000, check_82ed56df4de1_48 100000, check_82ed56df4de1_48 100001) =
    (false, true, true, false) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第四十九条　违反本条例第二十三条第一款规定，车辆带泥运行的，责令立即改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_82ed56df4de1_49 := inBand 20000 100000
theorem rule_82ed56df4de1_49 (fen : Nat) :
    check_82ed56df4de1_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_82ed56df4de1_49 19999, check_82ed56df4de1_49 20000, check_82ed56df4de1_49 100000, check_82ed56df4de1_49 100001) =
    (false, true, true, false) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第五十条　违反本条例第二十八条第二款规定，任意张挂的，责令限期改正；逾期不改正的，处五十元以上三百元以下罚款。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_82ed56df4de1_50 := inBand 5000 30000
theorem rule_82ed56df4de1_50 (fen : Nat) :
    check_82ed56df4de1_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_82ed56df4de1_50 4999, check_82ed56df4de1_50 5000, check_82ed56df4de1_50 30000, check_82ed56df4de1_50 30001) =
    (false, true, true, false) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文
第四十二条　违反本条例第二十九条第一款规定，新安装、更换的城镇排水管网窨井盖不具备防坠落或者防盗窃功能，或者不满足结构强度要求的，由城市管理部门责令限期改正，可以处二万元以上十万元以下罚款；造成严重后果的，处十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_dc034aa30139_42 := inBand 2000000 10000000
theorem rule_dc034aa30139_42 (fen : Nat) :
    check_dc034aa30139_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_dc034aa30139_42 1999999, check_dc034aa30139_42 2000000, check_dc034aa30139_42 10000000, check_dc034aa30139_42 10000001) =
    (false, true, true, false) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文
第四十三条　违反本条例第三十一条第一项或者第二项规定，擅自启闭城镇排水设施闸门或者从城镇排水设施内截流取水的，由城市管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_dc034aa30139_43 := inBand 10000000 30000000
theorem rule_dc034aa30139_43 (fen : Nat) :
    check_dc034aa30139_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_dc034aa30139_43 9999999, check_dc034aa30139_43 10000000, check_dc034aa30139_43 30000000, check_dc034aa30139_43 30000001) =
    (false, true, true, false) := by decide

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文
第十三条　经依法批准的教育设施布局专项规划不得擅自变更。
有下列情形之一的，教育主管部门经修改必要性评估，可以按照规定的权限和程序组织修改、报批教育设施布局专项规划：
（一）因依据的国土空间规划修改或者国家、省重大建设项目需要，对教育设施布局专项规划实施产生重大影响的；
（二）相关强制性标准发生变化，对教育设施空间布局、配置规模产生重大影响的；
（三）教育设施规划用地遭受重大自然灾害、人为破坏或者列入文物保护单位保护范围，导致教育设施布局专项规划无法实施的；
（四）经定期评估认为教育设施布局专项规划不再适应经济社会发展需要的；
（五）法律、法规规定确需修改教育设施布局专项规划的其他情形。
任一情形 · 「有下列情形之一的，教育主管部门经修改必要性评估，可以按照规定的权限和程序组织修改、报批教育设施布局专项规划：」
-/
def check_3a601538e98a_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3a601538e98a_13 (x1 x2 x3 x4 x5 : Bool) :
    check_3a601538e98a_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3a601538e98a_13, and_assoc]
example : (check_3a601538e98a_13 false false false false false, check_3a601538e98a_13 false false false false true, check_3a601538e98a_13 true false false false false) =
    (false, true, true) := by decide

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文
第二十八条　有下列情形之一的，市、县（市、区）人民政府应当开展督查、督导：
（一）编制和修改教育设施布局专项规划、施划学区或者撤并教育设施，引发较大舆情、造成不良社会影响的；
（二）上级人民政府及其所属部门或者本级人民代表大会常务委员会通报、反馈教育设施规划建设问题的；
（三）市、县（市、区）人民政府认为需要开展政府督查或者教育督导的其他情形。
任一情形 · 「有下列情形之一的，市、县（市、区）人民政府应当开展督查、督导：」
-/
def check_3a601538e98a_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3a601538e98a_28 (x1 x2 x3 : Bool) :
    check_3a601538e98a_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3a601538e98a_28, and_assoc]
example : (check_3a601538e98a_28 false false false, check_3a601538e98a_28 false false true, check_3a601538e98a_28 true false false) =
    (false, true, true) := by decide

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文
第二十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_3a601538e98a_29 := reached 20250101
theorem rule_3a601538e98a_29 (d : Nat) (h : check_3a601538e98a_29 d) (later : Nat) (le : d ≤ later) :
    check_3a601538e98a_29 later := reached_later h le
example : ¬ check_3a601538e98a_29 20241231 ∧ check_3a601538e98a_29 20250101 := by
  unfold check_3a601538e98a_29 reached
  decide

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文
第十二条　禁止下列影响交通的不文明行为：
（一）驾驶机动车不按规定车道行驶、随意变更车道或者变更车道、超车不提前开启转向灯；
（二）机动车在遇有交通阻塞或者前方车辆缓慢行驶时，随意穿插或者超越行驶；
（三）机动车行经积水路段未低速通行，影响其他车辆或者行人安全；
（四）机动车不按停车泊位的标识方向停放；
（五）驾驶机动车、电动自行车时以手持方式使用电话；
（六）驾驶电动自行车逆向行驶、闯红灯；
（七）驾驶电动自行车未佩戴安全头盔；
（八）行人跨越道路隔离设施；
（九）行人通过路口或者横穿道路时低头看手机、嬉戏等，影响其他车辆或者行人通行；
（十）占用公共免费停车泊位持续停放车辆或者在住宅小区等物业管理区域持续停放车辆影响其他业主。
禁止行为 · 「禁止下列影响交通的不文明行为：」
-/
def check_32d176ff7408_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_32d176ff7408_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_32d176ff7408_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_32d176ff7408_12, and_assoc]
example : (check_32d176ff7408_12 false false false false false false false false false false, check_32d176ff7408_12 false false false false false false false false false true, check_32d176ff7408_12 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文
第十三条　禁止下列影响公共环境的不文明行为：
（一）乱扔垃圾，随地吐痰、便溺；
（二）在树木、电杆、建（构）筑物外墙或者其他设施上张贴、涂写、刻画、张挂；
（三）驾驶人、乘车人向车外抛撒垃圾或者其他物品；
（四）未经同意或者请求，向住宅发送广告；
（五）在法律、法规、规章规定的禁止吸烟区域和市、县（市、区）人民政府划定的禁止吸烟区域吸烟；
（六）在法律、法规、规章规定的禁止燃放烟花爆竹的区域和市、县（市、区）人民政府规定的禁止燃放烟花爆竹的时间和区域燃放烟花爆竹。
禁止行为 · 「禁止下列影响公共环境的不文明行为：」
-/
def check_32d176ff7408_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_32d176ff7408_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_32d176ff7408_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_32d176ff7408_13, and_assoc]
example : (check_32d176ff7408_13 false false false false false false, check_32d176ff7408_13 false false false false false true, check_32d176ff7408_13 true false false false false false) =
    (false, true, true) := by decide

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文
第二十八条　下列行政处罚由公安机关实施：
（一）违反本条例第十二条第三项规定的，处一百元罚款。
（二）违反本条例第十二条第七项规定，属于非机动车的，处警告或者五元以上五十元以下罚款。
（三）违反本条例第十二条第九项规定的，处警告或者十元罚款。
（四）违反本条例第十二条第十项规定，在机动车道、非机动车道公共免费停车泊位持续停放车辆超过三十日的，责令驶离，拒不驶离的，处二十元以上二百元以下罚款，并将车辆拖移至指定地点；在住宅小区等物业管理区域持续停放车辆超过三十日影响其他业主的，协商解决，协商不成的，责令驶离，拒不驶离的，处二十元以上二百元以下罚款，并将车辆拖移至指定地点。
（五）违反本条例第十四条第一款第一项规定，在限养区饲养烈性犬、大型犬的，责令改正，拒不改正的，处二千元以上五千元以下罚款。
（六）违反本条例第十四条第一款第一项规定，携带犬只出户未采取束牵引带等安全措施的，责令改正，拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_32d176ff7408_28 := inBand 500 5000
theorem rule_32d176ff7408_28 (fen : Nat) :
    check_32d176ff7408_28 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_32d176ff7408_28 499, check_32d176ff7408_28 500, check_32d176ff7408_28 5000, check_32d176ff7408_28 5001) =
    (false, true, true, false) := by decide

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文
第二十九条　下列行政处罚由综合行政执法部门实施：
（一）违反本条例第十二条第十项规定，在人行道免费停车泊位持续停放车辆超过三十日的，责令驶离，拒不驶离的，处二十元以上二百元以下罚款，并将车辆拖移至指定地点。
（二）违反本条例第十三条第四项规定的，对广告主处五千元以上三万元以下罚款。
（三）违反本条例第十四条第一款第一项规定，未清理犬只粪便的，责令改正，拒不改正的，处二十元以上五十元以下罚款。
（四）违反本条例第十五条第一款规定，在人行道停放互联网租赁自行车影响通行或者市容市貌的，责令改正，拒不改正的，处警告或者五元以上五十元以下罚款。
（五）违反本条例第十五条第二款规定，互联网租赁自行车经营企业未及时整理随意停放的车辆，影响通行或者市容市貌的，责令改正，拒不改正的，处五千元以上一万元以下罚款。
（六）违反本条例第十五条第三款规定，在本市行政区域经营的互联网租赁自行车经营企业未依法进行备案登记的或者未及时提供变更信息的，责令改正，拒不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_32d176ff7408_29 := inBand 2000 20000
theorem rule_32d176ff7408_29 (fen : Nat) :
    check_32d176ff7408_29 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_32d176ff7408_29 1999, check_32d176ff7408_29 2000, check_32d176ff7408_29 20000, check_32d176ff7408_29 20001) =
    (false, true, true, false) := by decide

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文
第十八条　永嘉县人民政府划定并公布楠溪江滩林保护范围。
滩林保护范围内禁止下列行为：
（一）毁坏滩林林木；
（二）倾倒、堆放、贮存固体废物和其他污染物；
（三）法律、法规规定的其他污染环境、破坏生态的行为。
禁止行为 · 「滩林保护范围内禁止下列行为：」
-/
def check_081b90d7483a_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_081b90d7483a_18 (x1 x2 x3 : Bool) :
    check_081b90d7483a_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_081b90d7483a_18, and_assoc]
example : (check_081b90d7483a_18 false false false, check_081b90d7483a_18 false false true, check_081b90d7483a_18 true false false) =
    (false, true, true) := by decide

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文
第三十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_d245458ab8c0_33 := reached 20240501
theorem rule_d245458ab8c0_33 (d : Nat) (h : check_d245458ab8c0_33 d) (later : Nat) (le : d ≤ later) :
    check_d245458ab8c0_33 later := reached_later h le
example : ¬ check_d245458ab8c0_33 20240430 ∧ check_d245458ab8c0_33 20240501 := by
  unfold check_d245458ab8c0_33 reached
  decide

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文
第二十五条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_a4f1dc7cdb2e_25 := reached 20210801
theorem rule_a4f1dc7cdb2e_25 (d : Nat) (h : check_a4f1dc7cdb2e_25 d) (later : Nat) (le : d ≤ later) :
    check_a4f1dc7cdb2e_25 later := reached_later h le
example : ¬ check_a4f1dc7cdb2e_25 20210731 ∧ check_a4f1dc7cdb2e_25 20210801 := by
  unfold check_a4f1dc7cdb2e_25 reached
  decide

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文
第二十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_322ca1b35b72_23 := reached 20240701
theorem rule_322ca1b35b72_23 (d : Nat) (h : check_322ca1b35b72_23 d) (later : Nat) (le : d ≤ later) :
    check_322ca1b35b72_23 later := reached_later h le
example : ¬ check_322ca1b35b72_23 20240630 ∧ check_322ca1b35b72_23 20240701 := by
  unfold check_322ca1b35b72_23 reached
  decide

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文
第十六条　禁止任何单位和个人实施下列行为：
（一）违法拆除泰顺廊桥或者列入泰顺廊桥保护名录的附属物；
（二）在泰顺廊桥或者列入泰顺廊桥保护名录的附属物上刻划、涂污或者实施其他毁损行为；
（三）在泰顺廊桥上燃放烟花爆竹、焚烧祭祀品等使用明火的行为；
（四）在泰顺廊桥上设置、张贴广告，堆放杂物或者晾晒物品；
（五）在泰顺廊桥上安装、敷设与保护无关的设备、管线；
（六）破坏、污损或者擅自拆除、移动泰顺廊桥保护标志碑、界桩界标；
（七）危害泰顺廊桥安全的其他行为。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_b8aa228f2dde_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b8aa228f2dde_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b8aa228f2dde_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b8aa228f2dde_16, and_assoc]
example : (check_b8aa228f2dde_16 false false false false false false false, check_b8aa228f2dde_16 false false false false false false true, check_b8aa228f2dde_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文
第二十三条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_b8aa228f2dde_23 := reached 20210801
theorem rule_b8aa228f2dde_23 (d : Nat) (h : check_b8aa228f2dde_23 d) (later : Nat) (le : d ≤ later) :
    check_b8aa228f2dde_23 later := reached_later h le
example : ¬ check_b8aa228f2dde_23 20210731 ∧ check_b8aa228f2dde_23 20210801 := by
  unfold check_b8aa228f2dde_23 reached
  decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第十五条　符合成立业主大会条件的，街道办事处、乡镇人民政府应当在收到建设单位或者十人以上的业主联名提出筹备业主大会的书面申请之日起六十日内，指导业主成立业主大会筹备组。筹备组具体负责下列工作：
（一）确认业主身份、人数及所拥有的专有部分面积；
（二）确定首次业主大会会议召开时间、地点、方式和议题；
（三）拟订业主大会议事规则和管理规约草案；
（四）制定业主委员会成员候选人产生办法，确定候选人名单；
（五）拟定首届业主委员会选举办法；
（六）召开首次业主大会会议的其他准备工作。
前款所列内容应当在首次业主大会会议召开十五日前公示。业主对公示内容有异议的，筹备组应当自收到异议之日起五日内答复。
划分为一个物业管理区域的分期开发的建设项目，先期开发部分符合业主大会成立条件的，可以按照本条第一款规定成立筹备组；首次业主大会会议应当在业主大会议事规则中明确增补业主委员会成员的办法。
日数余量 · 「六十日内」
-/
def check_a02c5e47175c_15 := remaining .day 60
theorem rule_a02c5e47175c_15 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a02c5e47175c_15 .day 59, check_a02c5e47175c_15 .day 60, check_a02c5e47175c_15 .day 61, check_a02c5e47175c_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第十六条　筹备组由业主代表和街道办事处或者乡镇人民政府、社区居民委员会或者村民委员会、建设单位的代表组成，一般为五至九人单数。其中业主代表人数比例不得低于总人数的二分之一，具体由街道办事处、乡镇人民政府在民主推荐的基础上从业主中确定。建设单位经书面通知后未派员参加的，不影响筹备组成立。筹备组组长由街道办事处、乡镇人民政府指定。
筹备组应当自成立之日起三日内公示成员名单。业主对筹备组成员有异议的，由街道办事处、乡镇人民政府协调解决。
筹备组成员中的业主代表依据本条例第二十二条规定被推荐为业主委员会成员候选人的，应当退出筹备组。
日数余量 · 「自成立之日起三日内」
-/
def check_a02c5e47175c_16 := remaining .day 3
theorem rule_a02c5e47175c_16 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a02c5e47175c_16 .day 2, check_a02c5e47175c_16 .day 3, check_a02c5e47175c_16 .day 4, check_a02c5e47175c_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第十七条　建设单位应当自筹备组成立之日起七日内向筹备组提供下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，分幢分层平面图和套型图，物业区域内道路、地下停车库、地下管网工程竣工图等竣工验收资料；
（二）共用设施设备清单；
（三）业主名册。
建设单位已经注销的，由物业服务人按照前款规定提供相关资料。
日数余量 · 「自筹备组成立之日起七日内」
-/
def check_a02c5e47175c_17 := remaining .day 7
theorem rule_a02c5e47175c_17 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a02c5e47175c_17 .day 6, check_a02c5e47175c_17 .day 7, check_a02c5e47175c_17 .day 8, check_a02c5e47175c_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第十八条　筹备组应当自成立之日起九十日内召开首次业主大会会议。逾期未能召开首次业主大会会议的，可以向街道办事处、乡镇人民政府申请延期，延期最长不得超过六十日。
有下列情形之一的，街道办事处、乡镇人民政府应当公告筹备组解散：
（一）首届业主委员会已经依法备案的；
（二）首次业主大会会议未能选举产生业主委员会的；
（三）未能在本条第一款规定期限内召开首次业主大会会议的；
（四）街道办事处、乡镇人民政府认为应当解散的其他情形。
任一情形 · 「有下列情形之一的，街道办事处、乡镇人民政府应当公告筹备组解散：」
-/
def check_a02c5e47175c_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a02c5e47175c_18 (x1 x2 x3 x4 : Bool) :
    check_a02c5e47175c_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a02c5e47175c_18, and_assoc]
example : (check_a02c5e47175c_18 false false false false, check_a02c5e47175c_18 false false false true, check_a02c5e47175c_18 true false false false) =
    (false, true, true) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第十九条　首次业主大会会议的筹备经费由建设单位承担，具体标准由市物业管理主管部门根据业主人数、专有部分面积等因素确定并向社会公布。
建设单位应当在房屋竣工验收后三十日内，将筹备经费存入街道办事处、乡镇人民政府指定的银行账户。筹备经费应当专款专用。
筹备组应当制定筹备经费开支预算方案报街道办事处、乡镇人民政府。
筹备组应当在首次业主大会会议上向全体业主公布筹备经费的使用情况。筹备经费的结余部分应当根据业主大会的决定用于物业管理。
日数余量 · 「三十日内」
-/
def check_a02c5e47175c_19 := remaining .day 30
theorem rule_a02c5e47175c_19 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a02c5e47175c_19 .day 29, check_a02c5e47175c_19 .day 30, check_a02c5e47175c_19 .day 31, check_a02c5e47175c_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第二十二条　业主委员会成员候选人通过下列方式推荐：
（一）业主自荐或者十人以上业主联名推荐；
（二）社区（村）党组织、社区居民委员会、村民委员会推荐；
（三）街道办事处、乡镇人民政府推荐；
（四）法律、法规规定的其他渠道推荐。
鼓励具有中国共产党党员身份的业主积极参选业主委员会成员。
筹备组、即将届满的业主委员会、物业管理委员会应当在街道办事处、乡镇人民政府、社区（村）党组织的指导下，根据法律、法规和业主大会议事规则、管理规约的规定，对被推荐人的资格进行审查，确认候选人名单。
业主委员会成员候选人名单应当公示，公示期不少于七日。业主对候选人有异议的，应当在公示期间书面提出；筹备组、即将届满的业主委员会或者物业管理委员会应当自收到异议之日起五日内答复。
日数余量 · 「自收到异议之日起五日内」
-/
def check_a02c5e47175c_22 := remaining .day 5
theorem rule_a02c5e47175c_22 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a02c5e47175c_22 .day 4, check_a02c5e47175c_22 .day 5, check_a02c5e47175c_22 .day 6, check_a02c5e47175c_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第二十五条　业主委员会自选举产生之日起三十日内，持下列资料向街道办事处、乡镇人民政府备案：
（一）业主大会会议记录和会议决定及其表决汇总表、明细表；
（二）业主大会议事规则；
（三）管理规约；
（四）业主委员会成员名单及其基本情况。
备案内容发生变更的，业主委员会应当自变更之日起十五日内变更备案；未及时变更的，以原备案记载内容为准。
业主委员会应当对报送备案资料的真实性负责。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_a02c5e47175c_25 := remaining .day 30
theorem rule_a02c5e47175c_25 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a02c5e47175c_25 .day 29, check_a02c5e47175c_25 .day 30, check_a02c5e47175c_25 .day 31, check_a02c5e47175c_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第二十六条　街道办事处、乡镇人民政府对于备案资料齐全的，应当在三个工作日内在报送的业主大会议事规则和管理规约文本上加盖备案印章并出具由街道办事处、乡镇人民政府盖章的书面备案证明，业主大会议事规则、管理规约以及业主委员会选举的表决结果不符合法定条件的除外。
业主可以向街道办事处、乡镇人民政府申请查询业主委员会备案事项，街道办事处、乡镇人民政府应当提供查询服务。
工作日数余量 · 「三个工作日内」
-/
def check_a02c5e47175c_26 := remaining .workday 3
theorem rule_a02c5e47175c_26 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a02c5e47175c_26 .workday 2, check_a02c5e47175c_26 .workday 3, check_a02c5e47175c_26 .workday 4, check_a02c5e47175c_26 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第三十条　业主委员会会议由主任或者其委托的副主任按照业主大会的决定或者业主大会议事规则的规定组织召开。经三分之一以上业主委员会成员提议召开业主委员会会议的，由提议的成员按照业主大会议事规则的规定组织召开。
业主委员会召开会议，应当提前告知社区（村）党组织、社区居民委员会、村民委员会。街道办事处、乡镇人民政府、社区（村）党组织、社区居民委员会、村民委员会可以派代表列席业主委员会会议。
业主委员会会议应当有过半数的成员出席，作出的决定应当经全体成员过半数同意并签字确认。业主委员会成员不得委托他人参加会议。业主委员会应当自作出决定之日起三日内将决定内容向全体业主公布。
业主委员会会议应当制作会议记录，并由出席的成员签字确认。业主委员会会议记录应当妥善保存，保存时间按照业主大会的决定或者业主大会议事规则的规定确定。
日数余量 · 「自作出决定之日起三日内」
-/
def check_a02c5e47175c_30 := remaining .day 3
theorem rule_a02c5e47175c_30 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a02c5e47175c_30 .day 2, check_a02c5e47175c_30 .day 3, check_a02c5e47175c_30 .day 4, check_a02c5e47175c_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第三十一条　业主委员会成员有下列情形之一的，其成员职务自行终止，由业主委员会确认并向全体业主公布：
（一）不再是本物业管理区域业主的；
（二）因健康或者其他原因丧失履行职责能力的；
（三）以书面形式向业主大会提出辞职的；
（四）法律、法规、业主大会议事规则、管理规约规定的其他情形。
任一情形 · 「业主委员会成员有下列情形之一的，其成员职务自行终止，由业主委员会确认并向全体业主公布：」
-/
def check_a02c5e47175c_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a02c5e47175c_31 (x1 x2 x3 x4 : Bool) :
    check_a02c5e47175c_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a02c5e47175c_31, and_assoc]
example : (check_a02c5e47175c_31 false false false false, check_a02c5e47175c_31 false false false true, check_a02c5e47175c_31 true false false false) =
    (false, true, true) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第三十四条　业主委员会应当在任期届满或者终止之日起十日内，将其保管的属于全体业主所有的财产、印章和账簿、文书等资料移交新一届业主委员会。新一届业主委员会尚未选举产生的，应当移交给街道办事处、乡镇人民政府保管。
业主大会、业主委员会、物业管理委员会依法需要使用前款规定的财产、印章和账簿、文书等资料的，街道办事处、乡镇人民政府应当及时提供。街道办事处、乡镇人民政府应当在新一届业主委员会选举产生并办理备案手续后十日内移交新一届业主委员会；成立物业管理委员会的，街道办事处、乡镇人民政府可以在物业管理委员会成立之日起十日内移交物业管理委员会。
业主委员会成员资格终止的，应当自终止之日起三日内将其保管的属于全体业主所有的财产、印章和账簿、文书等资料移交业主委员会。
日数余量 · 「自终止之日起三日内」
-/
def check_a02c5e47175c_34 := remaining .day 3
theorem rule_a02c5e47175c_34 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a02c5e47175c_34 .day 2, check_a02c5e47175c_34 .day 3, check_a02c5e47175c_34 .day 4, check_a02c5e47175c_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第三十七条　物业管理委员会由业主代表和街道办事处或者乡镇人民政府、社区居民委员会或者村民委员会的代表等五至九人单数组成。其中业主代表人数比例不得低于总人数的二分之一，具体由街道办事处、乡镇人民政府在民主推荐的基础上从业主中确定。物业管理委员会主任由街道办事处、乡镇人民政府指定。
物业管理委员会应当自成立之日起三日内公示成员名单。业主对物业管理委员会成员有异议的，由街道办事处、乡镇人民政府协调解决。
物业管理委员会可以凭街道办事处、乡镇人民政府开具的证明，按照国家和省有关规定向经公安机关批准设立的公章刻制企业刻制公章，向金融机构申请开立账户或者变更账户。
日数余量 · 「自成立之日起三日内」
-/
def check_a02c5e47175c_37 := remaining .day 3
theorem rule_a02c5e47175c_37 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a02c5e47175c_37 .day 2, check_a02c5e47175c_37 .day 3, check_a02c5e47175c_37 .day 4, check_a02c5e47175c_37 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第三十八条　物业管理委员会组织业主共同决定物业管理事项，代行业主委员会职责，推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
物业管理委员会应当维护业主合法权益，不得作出与物业管理无关的决定，不得从事与物业管理无关的活动。
街道办事处、乡镇人民政府应当自业主委员会依法备案之日起，公告解散物业管理委员会。被公告解散的物业管理委员会应当自公告之日起十日内将其保管的属于全体业主所有的财产、印章和账簿、文书等资料移交业主委员会。
物业管理委员会自成立之日起两年内未能推动成立业主大会、选举产生业主委员会的，街道办事处、乡镇人民政府应当重新组建物业管理委员会。
日数余量 · 「自公告之日起十日内」
-/
def check_a02c5e47175c_38 := remaining .day 10
theorem rule_a02c5e47175c_38 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a02c5e47175c_38 .day 9, check_a02c5e47175c_38 .day 10, check_a02c5e47175c_38 .day 11, check_a02c5e47175c_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第四十六条　提倡通过公开、公平、公正的市场竞争机制选聘物业服务人。
业主委员会应当与业主大会选聘的物业服务人订立书面的物业服务合同。
物业服务人应当自物业服务合同签订或者变更之日起十五日内向县（市、区）物业管理主管部门备案。
物业服务期限届满前解除合同或者续聘的，应当由业主共同决定，业主委员会不得擅自决定解聘或者续聘物业服务人。
日数余量 · 「自物业服务合同签订或者变更之日起十五日内」
-/
def check_a02c5e47175c_46 := remaining .day 15
theorem rule_a02c5e47175c_46 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a02c5e47175c_46 .day 14, check_a02c5e47175c_46 .day 15, check_a02c5e47175c_46 .day 16, check_a02c5e47175c_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第五十四条　物业管理区域内供水、供电等专业经营单位应当向最终用户收取有关费用；确需委托物业服务人代收有关费用的，应当签订委托代收协议，并支付相应的代收手续费。业主委员会或者新物业服务人应当自原物业服务合同终止或者原物业服务人停止处理物业服务事项之日起十五日内，持街道办事处、乡镇人民政府出具的备案证明或者新物业服务合同，办理相关户名变更手续或者重新签订委托代收协议，相关专业经营单位不得拒绝办理。业主委员会或者新物业服务人未在规定时间内办理的，相关专业经营单位应当督促其及时办理。
日数余量 · 「自原物业服务合同终止或者原物业服务人停止处理物业服务事项之日起十五日内」
-/
def check_a02c5e47175c_54 := remaining .day 15
theorem rule_a02c5e47175c_54 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a02c5e47175c_54 .day 14, check_a02c5e47175c_54 .day 15, check_a02c5e47175c_54 .day 16, check_a02c5e47175c_54 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第五十八条　发生下列紧急情况，业主组织、物业服务人应当采取必要的应急安全措施，并及时组织修缮：
（一）电梯严重故障或者存在严重安全隐患的；
（二）消防设施故障，经消防救援机构出具整改通知书的；
（三）二次供水水泵运行中断的；
（四）较大面积建筑幕墙、外墙墙面以及建筑附属构件脱落或者有脱落危险的；
（五）排水、排污设施爆裂或者严重堵塞的；
（六）其他危及房屋安全和人身、财产安全的紧急情况。
发生前款所列紧急情况需要维修建筑物及其附属设施的，业主组织可以申请使用物业专项维修资金。业主组织未及时实施的，街道办事处、乡镇人民政府可以组织代修，维修费用由相关业主共同承担，可以在物业专项维修资金中列支。
紧急维修工程项目由申请人组织实施。申请人应当提出紧急维修工程项目和工程实施方案，在物业管理区域内显著位置向全体业主公布。物业专项维修资金管理机构应当在收到申请后两个工作日内作出审核决定。
申请人应当在工程竣工验收合格后，将工程结算在物业管理区域内显著位置向全体业主公示，公示时间不得少于七日，并将工程完成情况报送物业专项维修资金管理机构。
工作日数余量 · 「两个工作日内」
-/
def check_a02c5e47175c_58 := remaining .workday 2
theorem rule_a02c5e47175c_58 (used : Nat) :
    (∃ r : Int, check_a02c5e47175c_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_a02c5e47175c_58 .workday 1, check_a02c5e47175c_58 .workday 2, check_a02c5e47175c_58 .workday 3, check_a02c5e47175c_58 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第六十三条　建设单位或者物业服务人违反本条例第十七条规定，不提供相关资料的，由物业管理主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a02c5e47175c_63 := inBand 1000000 10000000
theorem rule_a02c5e47175c_63 (fen : Nat) :
    check_a02c5e47175c_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a02c5e47175c_63 999999, check_a02c5e47175c_63 1000000, check_a02c5e47175c_63 10000000, check_a02c5e47175c_63 10000001) =
    (false, true, true, false) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第六十四条　业主组织及其成员违反本条例第三十二条第一款规定的，由物业管理主管部门责令限期改正，没收违法所得；违反其中第一项至第八项规定之一的，对直接责任人处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_a02c5e47175c_64 := inBand 500000 5000000
theorem rule_a02c5e47175c_64 (fen : Nat) :
    check_a02c5e47175c_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a02c5e47175c_64 499999, check_a02c5e47175c_64 500000, check_a02c5e47175c_64 5000000, check_a02c5e47175c_64 5000001) =
    (false, true, true, false) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第六十五条　业主委员会及其成员违反本条例第三十四条第一款或者第三款规定，拒不移交其保管的属于全体业主所有的财产、印章和账簿、文书等资料的，由物业管理主管部门责令限期改正；逾期不改正的，对直接责任人处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a02c5e47175c_65 := inBand 100000 1000000
theorem rule_a02c5e47175c_65 (fen : Nat) :
    check_a02c5e47175c_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a02c5e47175c_65 99999, check_a02c5e47175c_65 100000, check_a02c5e47175c_65 1000000, check_a02c5e47175c_65 1000001) =
    (false, true, true, false) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第六十六条　建设单位或者物业服务人违反本条例第四十二条第二款第三项规定，调整前期物业服务收费标准未经专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意的，由物业管理主管部门责令改正，处五万元以上二十五万元以下罚款。
罚款区间 · 「五万元以上二十五万元以下罚款」
-/
def check_a02c5e47175c_66 := inBand 5000000 25000000
theorem rule_a02c5e47175c_66 (fen : Nat) :
    check_a02c5e47175c_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (check_a02c5e47175c_66 4999999, check_a02c5e47175c_66 5000000, check_a02c5e47175c_66 25000000, check_a02c5e47175c_66 25000001) =
    (false, true, true, false) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第六十七条　物业服务人违反本条例第四十五条第一款和第二款规定，未按照要求公布相关信息的，由物业管理主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a02c5e47175c_67 := inBand 1000000 3000000
theorem rule_a02c5e47175c_67 (fen : Nat) :
    check_a02c5e47175c_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a02c5e47175c_67 999999, check_a02c5e47175c_67 1000000, check_a02c5e47175c_67 3000000, check_a02c5e47175c_67 3000001) =
    (false, true, true, false) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第六十八条　非业主使用人违反本条例第五十一条第一款规定，擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益的，由物业管理主管部门责令限期改正，给予警告，对个人处一千元以上一万元以下罚款，对单位处五万元以上二十万元以下罚款。
业主、非业主使用人、物业服务人违反本条例第五十一条第二款规定，擅自占用、利用公共过道、楼梯间等共用部位、共用设施设备，影响其他业主生产生活的，由物业管理主管部门责令限期改正；逾期不改正的，对个人处警告或者五百元以下罚款，对单位处五千元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a02c5e47175c_68 := inBand 100000 1000000
theorem rule_a02c5e47175c_68 (fen : Nat) :
    check_a02c5e47175c_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a02c5e47175c_68 99999, check_a02c5e47175c_68 100000, check_a02c5e47175c_68 1000000, check_a02c5e47175c_68 1000001) =
    (false, true, true, false) := by decide

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文
第十二条　核心保护区、重点保护区内不得有下列行为：
（一）砍伐、损毁正常生长、结果的瓯柑植株的；
（二）闲置、荒芜瓯柑用地或者改种其他农作物、林木的；
（三）建坟、露天采矿、挖砂、取土、挖塘养殖，破坏种植条件的；
（四）倾倒、堆放和处置固体废弃物的；
（五）法律、法规规定的其他行为。
禁止行为 · 「核心保护区、重点保护区内不得有下列行为：」
-/
def check_0c1985eb45d7_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0c1985eb45d7_12 (x1 x2 x3 x4 x5 : Bool) :
    check_0c1985eb45d7_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0c1985eb45d7_12, and_assoc]
example : (check_0c1985eb45d7_12 false false false false false, check_0c1985eb45d7_12 false false false false true, check_0c1985eb45d7_12 true false false false false) =
    (false, true, true) := by decide

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文
第三十七条　违反本条例第十二条第一项、第二项的规定，擅自砍伐、损毁瓯柑植株或者闲置、荒芜瓯柑用地或者改种其他农作物、林木的，由农业农村主管部门责令限期改正；逾期不改正的，不再享受相关扶持政策。
违反本条例第十二条第三项的规定，有建坟、挖砂、取土、挖塘养殖行为，破坏园地种植条件的，由自然资源和规划主管部门责令限期恢复原状，可以处被毁坏土地每平方米十元以上三十元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「十元以上三十元以下的罚款」
-/
def check_0c1985eb45d7_37 := inBand 1000 3000
theorem rule_0c1985eb45d7_37 (fen : Nat) :
    check_0c1985eb45d7_37 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_0c1985eb45d7_37 999, check_0c1985eb45d7_37 1000, check_0c1985eb45d7_37 3000, check_0c1985eb45d7_37 3001) =
    (false, true, true, false) := by decide

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文
第三十八条　违反本条例第二十二条第四款的规定，瓯柑生产者未落实木虱防控措施，及时清除黄龙病病株，做好黄龙病病株无害化处理工作，引起柑橘黄龙病疫情扩散，情节严重的，由农业农村主管部门责令限期除治，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0c1985eb45d7_38 := inBand 100000 500000
theorem rule_0c1985eb45d7_38 (fen : Nat) :
    check_0c1985eb45d7_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0c1985eb45d7_38 99999, check_0c1985eb45d7_38 100000, check_0c1985eb45d7_38 500000, check_0c1985eb45d7_38 500001) =
    (false, true, true, false) := by decide

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文
第三十九条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_0c1985eb45d7_39 := reached 20260601
theorem rule_0c1985eb45d7_39 (d : Nat) (h : check_0c1985eb45d7_39 d) (later : Nat) (le : d ≤ later) :
    check_0c1985eb45d7_39 later := reached_later h le
example : ¬ check_0c1985eb45d7_39 20260531 ∧ check_0c1985eb45d7_39 20260601 := by
  unfold check_0c1985eb45d7_39 reached
  decide

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文
第十五条　市生态环境主管部门应当依托公共数据平台建立生态环境服务信息管理系统，运用大数据采集分析，开展违法风险监测预警，实施精准监管。
除法律、法规另有规定的外，生态环境服务机构在信息产生或者变更后七个工作日内将下列信息传送生态环境服务信息管理系统：
（一）承接的生态环境服务项目名称、双方当事人、有关从业人员等基本信息；
（二）生态环境服务中产生的检测监测数据以及相关设施设备信息；
（三）生态环境服务结果信息；
（四）法律、法规以及规章规定的其他信息。
生态环境主管部门可以通过共享获取的信息，不得要求生态环境服务机构重复报送。
工作日数余量 · 「七个工作日内」
-/
def check_ab14418ded0d_15 := remaining .workday 7
theorem rule_ab14418ded0d_15 (used : Nat) :
    (∃ r : Int, check_ab14418ded0d_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ab14418ded0d_15 .workday 6, check_ab14418ded0d_15 .workday 7, check_ab14418ded0d_15 .workday 8, check_ab14418ded0d_15 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第十八条　有下列情形之一的，电梯使用管理单位、电梯维护保养单位应当增加电梯维护保养频次和维护保养项目：
（一）公众聚集场所的电梯；
（二）使用超过十五年的电梯；
（三）多次发生故障或者乘客被困事件的电梯；
（四）运行速度超过每秒四米的载人电梯。
任一情形 · 「有下列情形之一的，电梯使用管理单位、电梯维护保养单位应当增加电梯维护保养频次和维护保养项目：」
-/
def check_66a98cf0ce13_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_66a98cf0ce13_18 (x1 x2 x3 x4 : Bool) :
    check_66a98cf0ce13_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_66a98cf0ce13_18, and_assoc]
example : (check_66a98cf0ce13_18 false false false false, check_66a98cf0ce13_18 false false false true, check_66a98cf0ce13_18 true false false false) =
    (false, true, true) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第二十六条　违反本条例第十四条第一项、第三项规定，电梯使用管理单位未办理变更使用登记的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
违反本条例第十四条第七项规定，电梯使用管理单位未按要求配备、管理和维护电梯安全智能监测装置的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
违反本条例第十四条第九项规定，电梯使用管理单位未设置停用标识或者未采取安全防护措施的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_66a98cf0ce13_26 := inBand 1000000 10000000
theorem rule_66a98cf0ce13_26 (fen : Nat) :
    check_66a98cf0ce13_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_66a98cf0ce13_26 999999, check_66a98cf0ce13_26 1000000, check_66a98cf0ce13_26 10000000, check_66a98cf0ce13_26 10000001) =
    (false, true, true, false) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第二十八条　违反本条例规定，负有电梯安全监督管理职责的部门及其工作人员有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法对电梯安全工作开展监督检查的；
（二）发现在用电梯存在事故隐患未依法进行处理的；
（三）接到投诉、举报后未依法及时进行处理的；
（四）发现违法行为未依法进行查处的；
（五）在应急救援工作中失职的；
（六）其他不依法履行本条例规定职责的。
任一情形 · 「违反本条例规定，负有电梯安全监督管理职责的部门及其工作人员有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_66a98cf0ce13_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_66a98cf0ce13_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_66a98cf0ce13_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_66a98cf0ce13_28, and_assoc]
example : (check_66a98cf0ce13_28 false false false false false false, check_66a98cf0ce13_28 false false false false false true, check_66a98cf0ce13_28 true false false false false false) =
    (false, true, true) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第二十九条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_66a98cf0ce13_29 := reached 20180501
theorem rule_66a98cf0ce13_29 (d : Nat) (h : check_66a98cf0ce13_29 d) (later : Nat) (le : d ≤ later) :
    check_66a98cf0ce13_29 later := reached_later h le
example : ¬ check_66a98cf0ce13_29 20180430 ∧ check_66a98cf0ce13_29 20180501 := by
  unfold check_66a98cf0ce13_29 reached
  decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第二十八条　禁止下列危害轨道交通设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、车辆、通风亭、冷却塔、变电站、管线、护栏、护网等；
（二）损坏、盗窃机电设备、电缆、监控设备等，侵入或者干扰通信系统、信号系统、自动售检票系统等；
（三）故意损坏或者擅自移动、遮挡轨道交通站牌、安全警示标志、导向标识、安全防护设备等；
（四）其他危害轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列危害轨道交通设施设备安全的行为：」
-/
def check_c206b574bfef_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c206b574bfef_28 (x1 x2 x3 x4 : Bool) :
    check_c206b574bfef_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c206b574bfef_28, and_assoc]
example : (check_c206b574bfef_28 false false false false, check_c206b574bfef_28 false false false true, check_c206b574bfef_28 true false false false) =
    (false, true, true) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第四十二条　在轨道交通在建、运营线路安全保护区内实施下列施工作业活动，作业单位或者个人应当制定安全防护方案，并书面征得轨道交通建设或者运营单位同意：
（一）新建、改建、扩建或者拆除建（构）筑物；
（二）钻探、挖掘、爆破、基坑施工、桩基础施工、地基加固、地下顶进、灌浆、锚杆作业、地面堆卸载；
（三）新建塘坝、开挖河道水渠、泄洪排水、打井取水、吹填、驳岸、取土、采石、采砂；
（四）在过海上、江（河、湖）隧道、桥梁周围疏浚清淤、抛锚停靠等活动；
（五）埋设、敷设、架设管线（廊）或者跨越、穿越轨道交通设施设备的施工作业；
（六）大面积增加或者减少建（构）筑物荷载的活动；
（七）电焊、气焊和使用明火等具有火灾危险作业；
（八）使用塔吊、起重机开展吊装作业，或者吊装悬臂进入安全保护区的作业；
（九）其他施工作业活动。
轨道交通建设单位或者运营单位应当在收到书面征求意见材料之日起十五个工作日内给予书面回复。不同意施工作业的，应当说明理由。作业单位或者个人可以在收到书面回复的三十个工作日内向市交通运输主管部门提出申诉。
在轨道交通安全保护区内实施应急抢修的，作业单位应当及时告知轨道交通运营单位。
工作日数余量 · 「十五个工作日内」
-/
def check_c206b574bfef_42 := remaining .workday 15
theorem rule_c206b574bfef_42 (used : Nat) :
    (∃ r : Int, check_c206b574bfef_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c206b574bfef_42 .workday 14, check_c206b574bfef_42 .workday 15, check_c206b574bfef_42 .workday 16, check_c206b574bfef_42 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第四十六条　违反本条例第二十九条第五项至第十五项规定之一，实施危害或者可能危害轨道交通运营安全行为的，由交通运输主管部门按照职责责令限期改正，并对个人处五百元以上五千元以下罚款，对单位处五千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c206b574bfef_46 := inBand 50000 500000
theorem rule_c206b574bfef_46 (fen : Nat) :
    check_c206b574bfef_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c206b574bfef_46 49999, check_c206b574bfef_46 50000, check_c206b574bfef_46 500000, check_c206b574bfef_46 500001) =
    (false, true, true, false) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第四十七条　轨道交通运营单位违反第三十一条、第三十三条第三款规定，有下列行为之一的，由市交通运输主管部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款：
（一）未对轨道交通地面线路、车辆段（停车场）实行封闭管理；
（二）未对高架线路设施设置警示标志；
（三）未组织对轨道交通设施关键部位和关键设备进行监测、定期评估。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c206b574bfef_47 := inBand 1000000 10000000
theorem rule_c206b574bfef_47 (fen : Nat) :
    check_c206b574bfef_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c206b574bfef_47 999999, check_c206b574bfef_47 1000000, check_c206b574bfef_47 10000000, check_c206b574bfef_47 10000001) =
    (false, true, true, false) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第四十八条　轨道交通运营单位违反本条例第三十四条规定，有下列行为之一的，由市交通运输主管部门责令限期改正；逾期未改正的，处五万元以上五十万元以下罚款：
（一）未编制设施设备大修、更新改造项目规划和年度实施计划；
（二）未编制设施设备大修、更新改造项目实施方案。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_c206b574bfef_48 := inBand 5000000 50000000
theorem rule_c206b574bfef_48 (fen : Nat) :
    check_c206b574bfef_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c206b574bfef_48 4999999, check_c206b574bfef_48 5000000, check_c206b574bfef_48 50000000, check_c206b574bfef_48 50000001) =
    (false, true, true, false) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第四十九条　相关单位或者个人违反本条例第四十条第四款规定，损毁或者擅自移动保护区标志的，由交通运输主管部门责令限期改正；逾期未改正的，对个人处二百元以上二千元以下罚款，对单位处三千元以上三万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_c206b574bfef_49 := inBand 20000 200000
theorem rule_c206b574bfef_49 (fen : Nat) :
    check_c206b574bfef_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c206b574bfef_49 19999, check_c206b574bfef_49 20000, check_c206b574bfef_49 200000, check_c206b574bfef_49 200001) =
    (false, true, true, false) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第五十条　在轨道交通安全保护区内的作业单位或者个人，违反第四十二条第一款、第四十三条第二款规定，有下列行为之一的，由交通运输主管部门责令改正，暂时停止作业，对单位可以处五万元以下罚款，对个人可以处三千元以下罚款；拒不改正的，责令停止作业，对单位处五万元以上二十万元以下罚款，对个人处三千元以上一万元以下罚款；造成轨道交通设施设备损坏或者影响运营安全的，对单位处二十万元以上一百万元以下罚款，对个人处一万元以上三万元以下罚款：
（一）未征得轨道交通建设或者运营单位同意进行作业；
（二）未制定或者未落实安全防护方案；
（三）未在作业过程中对作业影响区域进行动态监测或者未及时消除发现的安全隐患。
前款所列违法行为造成损害的，依法承担民事责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_c206b574bfef_50 := inBand 5000000 20000000
theorem rule_c206b574bfef_50 (fen : Nat) :
    check_c206b574bfef_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c206b574bfef_50 4999999, check_c206b574bfef_50 5000000, check_c206b574bfef_50 20000000, check_c206b574bfef_50 20000001) =
    (false, true, true, false) := by decide

/- 《温州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
原文
第九条　为庆典、殡葬等活动提供服务的经营者应当告知服务对象禁止燃放烟花爆竹的规定，并对服务对象非法燃放烟花爆竹的行为予以劝阻；对不听劝阻的，应当及时报告公安机关。
为庆典、殡葬等活动提供服务的经营者不得有下列行为：
（一）非法销售烟花爆竹；
（二）无偿提供烟花爆竹用于非法燃放；
（三）在禁止燃放烟花爆竹区域（地点）为非法燃放烟花爆竹提供其他协助或者便利。
禁止行为 · 「为庆典、殡葬等活动提供服务的经营者不得有下列行为：」
-/
def check_1944cb4d62f2_9 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1944cb4d62f2_9 (x1 x2 x3 : Bool) :
    check_1944cb4d62f2_9 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1944cb4d62f2_9, and_assoc]
example : (check_1944cb4d62f2_9 false false false, check_1944cb4d62f2_9 false false true, check_1944cb4d62f2_9 true false false) =
    (false, true, true) := by decide

/- 《温州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
原文
第十一条　为庆典、殡葬等活动提供服务的经营者违反本规定第九条第一款规定，未履行告知、劝阻或者报告义务，放任服务对象非法燃放烟花爆竹的，由公安机关给予警告或者通报批评，并处二百元以上五百元以下罚款。
为庆典、殡葬等活动提供服务的经营者违反本规定第九条第二款第二项、第三项规定的，由公安机关给予警告或者通报批评，并处一千元以上三千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_1944cb4d62f2_11 := inBand 20000 50000
theorem rule_1944cb4d62f2_11 (fen : Nat) :
    check_1944cb4d62f2_11 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1944cb4d62f2_11 19999, check_1944cb4d62f2_11 20000, check_1944cb4d62f2_11 50000, check_1944cb4d62f2_11 50001) =
    (false, true, true, false) := by decide

/- 《温州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
原文
第十二条　本规定自2021年12月1日起施行。
施行日 · 「本规定自2021年12月1日起施行。」
-/
def check_1944cb4d62f2_12 := reached 20211201
theorem rule_1944cb4d62f2_12 (d : Nat) (h : check_1944cb4d62f2_12 d) (later : Nat) (le : d ≤ later) :
    check_1944cb4d62f2_12 later := reached_later h le
example : ¬ check_1944cb4d62f2_12 20211130 ∧ check_1944cb4d62f2_12 20211201 := by
  unfold check_1944cb4d62f2_12 reached
  decide

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文
第三十条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_6ea74613f973_30 := reached 20250501
theorem rule_6ea74613f973_30 (d : Nat) (h : check_6ea74613f973_30 d) (later : Nat) (le : d ≤ later) :
    check_6ea74613f973_30 later := reached_later h le
example : ¬ check_6ea74613f973_30 20250430 ∧ check_6ea74613f973_30 20250501 := by
  unfold check_6ea74613f973_30 reached
  decide

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文
第二十条　本条例自2023年9月25日起施行。
施行日 · 「本条例自2023年9月25日起施行。」
-/
def check_54ff592ae76a_20 := reached 20230925
theorem rule_54ff592ae76a_20 (d : Nat) (h : check_54ff592ae76a_20 d) (later : Nat) (le : d ≤ later) :
    check_54ff592ae76a_20 later := reached_later h le
example : ¬ check_54ff592ae76a_20 20230924 ∧ check_54ff592ae76a_20 20230925 := by
  unfold check_54ff592ae76a_20 reached
  decide

end LocalLaw.Supplement
