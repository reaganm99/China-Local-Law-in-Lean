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

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文
第十七条　对规划预留的中小学校、幼儿园建设用地，任何单位或者个人不得有下列行为：
（一）擅自变更用地性质或者改变用途；
（二）侵占界限范围内的土地；
（三）建设与教育无关的建筑物、构筑物或者其他设施；
（四）进行与教育无关的生产经营活动。
禁止行为 · 「对规划预留的中小学校、幼儿园建设用地，任何单位或者个人不得有下列行为：」
-/
def check_0262f14c67f1_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0262f14c67f1_17 (x1 x2 x3 x4 : Bool) :
    check_0262f14c67f1_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0262f14c67f1_17, and_assoc]
example : (check_0262f14c67f1_17 false false false false, check_0262f14c67f1_17 false false false true, check_0262f14c67f1_17 true false false false) =
    (false, true, true) := by decide

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文
第四十一条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_0262f14c67f1_41 := reached 20240501
theorem rule_0262f14c67f1_41 (d : Nat) (h : check_0262f14c67f1_41 d) (later : Nat) (le : d ≤ later) :
    check_0262f14c67f1_41 later := reached_later h le
example : ¬ check_0262f14c67f1_41 20240430 ∧ check_0262f14c67f1_41 20240501 := by
  unfold check_0262f14c67f1_41 reached
  decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第十条　单位确因工作需要养犬的，应当具备下列条件：
（一）有犬笼、犬舍和围墙等圈养设施实行圈养；
（二）有看管犬只的专门人员；
（三）有健全的养犬安全管理制度；
（四）在公共写字楼、居民小区以外。
全部条件 · 「单位确因工作需要养犬的，应当具备下列条件：」
-/
def check_9dc1ad2a1490_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9dc1ad2a1490_10 (x1 x2 x3 x4 : Bool) :
    check_9dc1ad2a1490_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9dc1ad2a1490_10, and_assoc]
example : (check_9dc1ad2a1490_10 true true true true, check_9dc1ad2a1490_10 true true true false, check_9dc1ad2a1490_10 false true true true) =
    (true, false, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第十二条　在重点管理区域内实行养犬登记制度和年检制度。饲养犬龄满三个月的犬只，养犬人应当办理养犬登记。未经登记，不得饲养犬龄满三个月的犬只。
养犬人应当自购买或者认养犬只之日起五个工作日内携犬只到公安机关设立的养犬登记服务场所办理养犬信息登记，领取养犬登记证和犬牌，并按期年检。已经在外地市办理登记的，需要在本市重新办理登记。
在重点管理区域内养犬应当缴纳管理服务费。养犬管理服务费的收费标准由市公安机关按照规定报省有关部门批准后实施。
工作日数余量 · 「自购买或者认养犬只之日起五个工作日内」
-/
def check_9dc1ad2a1490_12 := remaining .workday 5
theorem rule_9dc1ad2a1490_12 (used : Nat) :
    (∃ r : Int, check_9dc1ad2a1490_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9dc1ad2a1490_12 .workday 4, check_9dc1ad2a1490_12 .workday 5, check_9dc1ad2a1490_12 .workday 6, check_9dc1ad2a1490_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第十四条　公安机关应当自收到养犬登记申请材料之日起十个工作日内进行审核。符合条件的，准予登记，发放养犬登记证和犬牌；不符合条件的，不予登记并说明理由。
工作日数余量 · 「自收到养犬登记申请材料之日起十个工作日内」
-/
def check_9dc1ad2a1490_14 := remaining .workday 10
theorem rule_9dc1ad2a1490_14 (used : Nat) :
    (∃ r : Int, check_9dc1ad2a1490_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9dc1ad2a1490_14 .workday 9, check_9dc1ad2a1490_14 .workday 10, check_9dc1ad2a1490_14 .workday 11, check_9dc1ad2a1490_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第十六条　有下列情形之一的，养犬人应当持养犬登记证到公安机关办理注销登记：
（一）饲养的犬只死亡或者失踪的，应当自犬只死亡或者失踪之日起十五日内办理；
（二）放弃饲养犬只的，应当自送交他人饲养或者送交犬只收容所之日起十五日内办理。
任一情形 · 「有下列情形之一的，养犬人应当持养犬登记证到公安机关办理注销登记：」
-/
def check_9dc1ad2a1490_16 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9dc1ad2a1490_16 (x1 x2 : Bool) :
    check_9dc1ad2a1490_16 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9dc1ad2a1490_16]
example : (check_9dc1ad2a1490_16 false false, check_9dc1ad2a1490_16 false true, check_9dc1ad2a1490_16 true false) =
    (false, true, true) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第十七条　犬只免疫证明、养犬登记证、犬牌等损毁、遗失的，养犬人应当在十五日内到办证机构申请补发。
日数余量 · 「十五日内」
-/
def check_9dc1ad2a1490_17 := remaining .day 15
theorem rule_9dc1ad2a1490_17 (used : Nat) :
    (∃ r : Int, check_9dc1ad2a1490_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9dc1ad2a1490_17 .day 14, check_9dc1ad2a1490_17 .day 15, check_9dc1ad2a1490_17 .day 16, check_9dc1ad2a1490_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第二十五条　犬只收容所对佩带犬牌的走失犬只，应当自犬只被收容之日起三个工作日内通知养犬人认领；无法通知或者未佩戴犬牌的，应当及时发布招领公告；养犬人应当自收到通知之日起五个工作日内或者在招领公告规定的期限内到犬只收容所认领。
走失犬收容期间产生的费用由养犬人承担。
工作日数余量 · 「自犬只被收容之日起三个工作日内」
-/
def check_9dc1ad2a1490_25 := remaining .workday 3
theorem rule_9dc1ad2a1490_25 (used : Nat) :
    (∃ r : Int, check_9dc1ad2a1490_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9dc1ad2a1490_25 .workday 2, check_9dc1ad2a1490_25 .workday 3, check_9dc1ad2a1490_25 .workday 4, check_9dc1ad2a1490_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第二十七条　收容的犬只自被收容之日起三十日内无人领养的，视为无主犬只。
无主犬只和检疫不合格的犬只由犬只收容所按照有关规定处理。
日数余量 · 「自被收容之日起三十日内」
-/
def check_9dc1ad2a1490_27 := remaining .day 30
theorem rule_9dc1ad2a1490_27 (used : Nat) :
    (∃ r : Int, check_9dc1ad2a1490_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9dc1ad2a1490_27 .day 29, check_9dc1ad2a1490_27 .day 30, check_9dc1ad2a1490_27 .day 31, check_9dc1ad2a1490_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第三十一条　从事犬只销售经营活动的，应当依法办理工商登记注册手续，并自领取营业执照后五个工作日内到住所地的县（区）动物卫生监督机构备案。
犬只销售前，应当凭工商登记证明和相关免疫证明向动物卫生监督机构报检，经检疫合格取得检疫证明后方可销售。
犬龄满三个月但未接受狂犬病免疫接种的犬只禁止销售。
工作日数余量 · 「五个工作日内」
-/
def check_9dc1ad2a1490_31 := remaining .workday 5
theorem rule_9dc1ad2a1490_31 (used : Nat) :
    (∃ r : Int, check_9dc1ad2a1490_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9dc1ad2a1490_31 .workday 4, check_9dc1ad2a1490_31 .workday 5, check_9dc1ad2a1490_31 .workday 6, check_9dc1ad2a1490_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第三十九条　违反本条例第十二条规定，在重点管理区域内饲养犬只未登记的，或者未按规定对犬只进行年检的，由公安机关责令限期改正；逾期不改正的，对单位处五百元以上一千元以下罚款，对个人处一百元以上二百元以下罚款，并督促养犬人在规定的期限内进行登记或者年检。逾期仍不登记或者年检的，没收犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9dc1ad2a1490_39 := inBand 50000 100000
theorem rule_9dc1ad2a1490_39 (fen : Nat) :
    check_9dc1ad2a1490_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9dc1ad2a1490_39 49999, check_9dc1ad2a1490_39 50000, check_9dc1ad2a1490_39 100000, check_9dc1ad2a1490_39 100001) =
    (false, true, true, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第四十条　违反本条例第十八条第一款规定，饲养犬只干扰他人正常生活的，由公安机关依照《中华人民共和国治安管理处罚法》处警告；警告后不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9dc1ad2a1490_40 := inBand 20000 50000
theorem rule_9dc1ad2a1490_40 (fen : Nat) :
    check_9dc1ad2a1490_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9dc1ad2a1490_40 19999, check_9dc1ad2a1490_40 20000, check_9dc1ad2a1490_40 50000, check_9dc1ad2a1490_40 50001) =
    (false, true, true, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第四十二条　违反本条例第二十条第二款，放任犬只恐吓他人的，由公安机关处二百元以上五百元以下罚款；驱使犬只伤害他人的，由公安机关依据《中华人民共和国治安管理处罚法》的有关规定予以处罚。构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9dc1ad2a1490_42 := inBand 20000 50000
theorem rule_9dc1ad2a1490_42 (fen : Nat) :
    check_9dc1ad2a1490_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9dc1ad2a1490_42 19999, check_9dc1ad2a1490_42 20000, check_9dc1ad2a1490_42 50000, check_9dc1ad2a1490_42 50001) =
    (false, true, true, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第四十五条　违反本条例第三十条规定，未取得动物防疫条件合格证开设犬只养殖场所的，由动物卫生监督机构责令改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
未取得动物诊疗许可证从事犬只诊疗活动的，由动物卫生监督机构责令停止诊疗活动，没收违法所得；违法所得在三万元以上的，并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足三万元的，并处三千元以上三万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9dc1ad2a1490_45 := inBand 100000 1000000
theorem rule_9dc1ad2a1490_45 (fen : Nat) :
    check_9dc1ad2a1490_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9dc1ad2a1490_45 99999, check_9dc1ad2a1490_45 100000, check_9dc1ad2a1490_45 1000000, check_9dc1ad2a1490_45 1000001) =
    (false, true, true, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第四十八条　违反本条例第三十一条第一款和第三十三条规定，不按照规定办理备案登记的，由动物卫生监督机构对单位处五百元以上一千元以下罚款，对个人处一百元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9dc1ad2a1490_48 := inBand 50000 100000
theorem rule_9dc1ad2a1490_48 (fen : Nat) :
    check_9dc1ad2a1490_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9dc1ad2a1490_48 49999, check_9dc1ad2a1490_48 50000, check_9dc1ad2a1490_48 100000, check_9dc1ad2a1490_48 100001) =
    (false, true, true, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第四十九条　违反本条例第三十三条规定，参加展览、表演和比赛的犬只未附有检疫证明的，由动物卫生监督机构责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_9dc1ad2a1490_49 := inBand 100000 300000
theorem rule_9dc1ad2a1490_49 (fen : Nat) :
    check_9dc1ad2a1490_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9dc1ad2a1490_49 99999, check_9dc1ad2a1490_49 100000, check_9dc1ad2a1490_49 300000, check_9dc1ad2a1490_49 300001) =
    (false, true, true, false) := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第五十二条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_9dc1ad2a1490_52 := reached 20190701
theorem rule_9dc1ad2a1490_52 (d : Nat) (h : check_9dc1ad2a1490_52 d) (later : Nat) (le : d ≤ later) :
    check_9dc1ad2a1490_52 later := reached_later h le
example : ¬ check_9dc1ad2a1490_52 20190630 ∧ check_9dc1ad2a1490_52 20190701 := by
  unfold check_9dc1ad2a1490_52 reached
  decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文
第五十八条　违反本条例规定，单位或者个人采用虚报、冒领等手段，违规使用、骗取政府养老服务补助、补贴、奖励的，由市、县（区）人民政府有关部门责令改正，追回违反规定使用、骗取的有关资金，给予警告，没收违法所得，并处被骗取有关资金百分之十以上百分之五十以下的罚款或者被违规使用有关资金百分之十以上百分之三十以下的罚款；对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下的罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_2a31c16b0e0b_58 := inBand 500000 5000000
theorem rule_2a31c16b0e0b_58 (fen : Nat) :
    check_2a31c16b0e0b_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2a31c16b0e0b_58 499999, check_2a31c16b0e0b_58 500000, check_2a31c16b0e0b_58 5000000, check_2a31c16b0e0b_58 5000001) =
    (false, true, true, false) := by decide

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文
第二十二条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_812771473c87_22 := reached 20220701
theorem rule_812771473c87_22 (d : Nat) (h : check_812771473c87_22 d) (later : Nat) (le : d ≤ later) :
    check_812771473c87_22 later := reached_later h le
example : ¬ check_812771473c87_22 20220630 ∧ check_812771473c87_22 20220701 := by
  unfold check_812771473c87_22 reached
  decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文
第五十八条　市人民代表大会或者市人民代表大会常务委员会审议通过的地方性法规，应当在十五日内报请省人民代表大会常务委员会批准。
日数余量 · 「十五日内」
-/
def check_ff67299ea24b_58 := remaining .day 15
theorem rule_ff67299ea24b_58 (used : Nat) :
    (∃ r : Int, check_ff67299ea24b_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ff67299ea24b_58 .day 14, check_ff67299ea24b_58 .day 15, check_ff67299ea24b_58 .day 16, check_ff67299ea24b_58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文
第六十条　报请批准的法规，省人民代表大会常务委员会予以批准的，市人民代表大会常务委员会在收到省人民代表大会常务委员会办公厅表决结果函告后十五日内，由市人民代表大会常务委员会发布公告予以公布。
日数余量 · 「十五日内」
-/
def check_ff67299ea24b_60 := remaining .day 15
theorem rule_ff67299ea24b_60 (used : Nat) :
    (∃ r : Int, check_ff67299ea24b_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ff67299ea24b_60 .day 14, check_ff67299ea24b_60 .day 15, check_ff67299ea24b_60 .day 16, check_ff67299ea24b_60 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第二十三条　任何单位和个人不得擅自迁移、拆除、改动城市道路照明设施或者在已敷设于地下的城市道路照明管线上方开挖。
确需迁移、拆除、改动城市道路照明设施或者在已敷设于地下的城市道路照明管线上方开挖的，建设单位应当制定临时城市道路照明方案和施工安全防护方案，并与城市照明主管部门签订保护协议，明确双方责任后方可施工。工程竣工时，建设单位应当同时恢复城市道路照明设施；不能恢复的，应当新建城市道路照明设施并办理移交接管手续。
因应急抢险对城市道路照明设施造成损坏的，应急抢险单位应当及时通知城市照明主管部门，并在应急抢险结束后五日内补办手续并承担修复费用。
日数余量 · 「五日内」
-/
def check_d4a65dce4aa6_23 := remaining .day 5
theorem rule_d4a65dce4aa6_23 (used : Nat) :
    (∃ r : Int, check_d4a65dce4aa6_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d4a65dce4aa6_23 .day 4, check_d4a65dce4aa6_23 .day 5, check_d4a65dce4aa6_23 .day 6, check_d4a65dce4aa6_23 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第二十五条　城市功能照明设施发生故障的，单灯故障应当在二十四小时处理完毕，线路、设备故障等较复杂故障应当在三日内处理完毕；涉及改造、整治等原因不能按时修复的故障，应当采取设置公告牌提醒等措施预防事故发生。
城市照明主管部门应当制定城市道路照明设施突发事故应急预案，并组织演练，确保紧急情况下城市道路照明设施的正常、安全运行。
日数余量 · 「三日内」
-/
def check_d4a65dce4aa6_25 := remaining .day 3
theorem rule_d4a65dce4aa6_25 (used : Nat) :
    (∃ r : Int, check_d4a65dce4aa6_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d4a65dce4aa6_25 .day 2, check_d4a65dce4aa6_25 .day 3, check_d4a65dce4aa6_25 .day 4, check_d4a65dce4aa6_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第四十条　违反本条例规定，城市照明设施未与主体工程同步设计、施工、验收和使用的，由城市照明主管部门责令限期改正，对建设单位处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d4a65dce4aa6_40 := inBand 1000000 3000000
theorem rule_d4a65dce4aa6_40 (fen : Nat) :
    check_d4a65dce4aa6_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d4a65dce4aa6_40 999999, check_d4a65dce4aa6_40 1000000, check_d4a65dce4aa6_40 3000000, check_d4a65dce4aa6_40 3000001) =
    (false, true, true, false) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第四十二条　违反本条例规定，擅自迁移、拆除、改动城市道路照明设施的，或者在已敷设于地下的城市道路照明管线上方开挖的，由城市照明主管部门责令限期改正，对个人处以五百元以上一千元以下罚款，对单位处以五千元以上二万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d4a65dce4aa6_42 := inBand 50000 100000
theorem rule_d4a65dce4aa6_42 (fen : Nat) :
    check_d4a65dce4aa6_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d4a65dce4aa6_42 49999, check_d4a65dce4aa6_42 50000, check_d4a65dce4aa6_42 100000, check_d4a65dce4aa6_42 100001) =
    (false, true, true, false) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第四十四条　违反本条例规定，擅自在城市道路照明设施上设置装饰物的，由城市照明主管部门责令限期改正，对个人处以五百元以上一千元以下罚款，对单位处以五千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d4a65dce4aa6_44 := inBand 50000 100000
theorem rule_d4a65dce4aa6_44 (fen : Nat) :
    check_d4a65dce4aa6_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d4a65dce4aa6_44 49999, check_d4a65dce4aa6_44 50000, check_d4a65dce4aa6_44 100000, check_d4a65dce4aa6_44 100001) =
    (false, true, true, false) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第四十五条　有本条例第二十九条规定行为的，由城市照明主管部门责令限期改正、采取补救措施，对个人处以五百元以上一千元以下罚款，对单位处以五千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d4a65dce4aa6_45 := inBand 50000 100000
theorem rule_d4a65dce4aa6_45 (fen : Nat) :
    check_d4a65dce4aa6_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d4a65dce4aa6_45 49999, check_d4a65dce4aa6_45 50000, check_d4a65dce4aa6_45 100000, check_d4a65dce4aa6_45 100001) =
    (false, true, true, false) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第五十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_d4a65dce4aa6_50 := reached 20210701
theorem rule_d4a65dce4aa6_50 (d : Nat) (h : check_d4a65dce4aa6_50 d) (later : Nat) (le : d ≤ later) :
    check_d4a65dce4aa6_50 later := reached_later h le
example : ¬ check_d4a65dce4aa6_50 20210630 ∧ check_d4a65dce4aa6_50 20210701 := by
  unfold check_d4a65dce4aa6_50 reached
  decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第三十九条　违反本条例规定，有下列行为之一的，由市、县（区）人民政府生态环境主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）未依法取得排污许可证排放大气污染物的；
（二）超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放大气污染物的；
（三）通过逃避监管的方式排放大气污染物的。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_7d1c0d672e3e_39 := inBand 10000000 100000000
theorem rule_7d1c0d672e3e_39 (fen : Nat) :
    check_7d1c0d672e3e_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7d1c0d672e3e_39 9999999, check_7d1c0d672e3e_39 10000000, check_7d1c0d672e3e_39 100000000, check_7d1c0d672e3e_39 100000001) =
    (false, true, true, false) := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第四十一条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由市、县（区）人民政府市场监督管理部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7d1c0d672e3e_41 := inBand 500000 5000000
theorem rule_7d1c0d672e3e_41 (fen : Nat) :
    check_7d1c0d672e3e_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7d1c0d672e3e_41 499999, check_7d1c0d672e3e_41 500000, check_7d1c0d672e3e_41 5000000, check_7d1c0d672e3e_41 5000001) =
    (false, true, true, false) := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第四十二条　违反本条例规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务等项目的，由市、县（区）人民政府市场监督管理部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7d1c0d672e3e_42 := inBand 1000000 10000000
theorem rule_7d1c0d672e3e_42 (fen : Nat) :
    check_7d1c0d672e3e_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7d1c0d672e3e_42 999999, check_7d1c0d672e3e_42 1000000, check_7d1c0d672e3e_42 10000000, check_7d1c0d672e3e_42 10000001) =
    (false, true, true, false) := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第四十四条　违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由县（区）人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7d1c0d672e3e_44 := inBand 1000000 10000000
theorem rule_7d1c0d672e3e_44 (fen : Nat) :
    check_7d1c0d672e3e_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7d1c0d672e3e_44 999999, check_7d1c0d672e3e_44 1000000, check_7d1c0d672e3e_44 10000000, check_7d1c0d672e3e_44 10000001) =
    (false, true, true, false) := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第四十六条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_7d1c0d672e3e_46 := reached 20190701
theorem rule_7d1c0d672e3e_46 (d : Nat) (h : check_7d1c0d672e3e_46 d) (later : Nat) (le : d ≤ later) :
    check_7d1c0d672e3e_46 later := reached_later h le
example : ¬ check_7d1c0d672e3e_46 20190630 ∧ check_7d1c0d672e3e_46 20190701 := by
  unfold check_7d1c0d672e3e_46 reached
  decide

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文
第六十七条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_44829883b391_67 := reached 20210701
theorem rule_44829883b391_67 (d : Nat) (h : check_44829883b391_67 d) (later : Nat) (le : d ≤ later) :
    check_44829883b391_67 later := reached_later h le
example : ¬ check_44829883b391_67 20210630 ∧ check_44829883b391_67 20210701 := by
  unfold check_44829883b391_67 reached
  decide

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文
第十七条　建设单位不得有下列行为：
（一）未按要求对新建、改建、扩建建设项目同步开展海绵化设计、建设；
（二）明示或者暗示设计、施工、监理、检测单位违反海绵化建设标准、规范，降低海绵城市建设管控指标或工程质量；
（三）明示或者暗示施工单位使用不合格的建筑材料、建筑构配件和设备；
（四）未按海绵城市建设技术标准和国家有关规定组织工程质量验收和工程竣工验收；
（五）法律法规规定的其他禁止性行为。
禁止行为 · 「建设单位不得有下列行为：」
-/
def check_f0ec535b201b_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f0ec535b201b_17 (x1 x2 x3 x4 x5 : Bool) :
    check_f0ec535b201b_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f0ec535b201b_17, and_assoc]
example : (check_f0ec535b201b_17 false false false false false, check_f0ec535b201b_17 false false false false true, check_f0ec535b201b_17 true false false false false) =
    (false, true, true) := by decide

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文
第三十二条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_f0ec535b201b_32 := reached 20230501
theorem rule_f0ec535b201b_32 (d : Nat) (h : check_f0ec535b201b_32 d) (later : Nat) (le : d ≤ later) :
    check_f0ec535b201b_32 later := reached_later h le
example : ¬ check_f0ec535b201b_32 20230430 ∧ check_f0ec535b201b_32 20230501 := by
  unfold check_f0ec535b201b_32 reached
  decide

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文
第四十七条　违反本条例规定，有下列行为之一，构成犯罪的，依照刑法的有关规定追究刑事责任；尚不够刑事处罚，且防洪法未作规定的，由县级以上地方人民政府水行政主管部门或者流域管理机构依据职权，责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任：
（一）侵占、毁坏水工程及堤防、护岸等有关设施，毁坏防汛、水文监测、水文地质监测设施的；
（二）在水利工程管理与保护范围内，从事影响水工程运行和危害水工程安全的爆破、打井、采石、取土等活动的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c4f8107887d8_47 := inBand 1000000 5000000
theorem rule_c4f8107887d8_47 (fen : Nat) :
    check_c4f8107887d8_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c4f8107887d8_47 999999, check_c4f8107887d8_47 1000000, check_c4f8107887d8_47 5000000, check_c4f8107887d8_47 5000001) =
    (false, true, true, false) := by decide

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文
第五十二条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_c4f8107887d8_52 := reached 20230301
theorem rule_c4f8107887d8_52 (d : Nat) (h : check_c4f8107887d8_52 d) (later : Nat) (le : d ≤ later) :
    check_c4f8107887d8_52 later := reached_later h le
example : ¬ check_c4f8107887d8_52 20230228 ∧ check_c4f8107887d8_52 20230301 := by
  unfold check_c4f8107887d8_52 reached
  decide

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文
第十四条　漳泽湖重点保护区内禁止下列行为：
（一）擅自取水或者违反取水许可规定取水；
（二）向水体排放未经处理或者虽经处理但未达到排放标准的污水，新建、改建、扩建排污口；
（三）影响水体安全的爆破、采石、采砂、取土等行为；
（四）向水体及岸坡倾倒、堆放、贮存固体废弃物；
（五）滥采野生植物，滥捕、滥杀野生动物；
（六）使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
（七）擅自引进、释放或者丢弃外来物种；
（八）破坏、侵占、毁损水库大坝、堤防、水闸、护岸、抽水站、排水渠系等防洪工程和水文、通信设施以及防汛备用的器材、物料等；
（九）规模化畜禽养殖；
（十）其他法律法规规定的禁止性行为。
禁止行为 · 「漳泽湖重点保护区内禁止下列行为：」
-/
def check_a782ba9ca328_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_a782ba9ca328_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_a782ba9ca328_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_a782ba9ca328_14, and_assoc]
example : (check_a782ba9ca328_14 false false false false false false false false false false, check_a782ba9ca328_14 false false false false false false false false false true, check_a782ba9ca328_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文
第二十五条　本条例自2023年7月1日起施行 。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_a782ba9ca328_25 := reached 20230701
theorem rule_a782ba9ca328_25 (d : Nat) (h : check_a782ba9ca328_25 d) (later : Nat) (le : d ≤ later) :
    check_a782ba9ca328_25 later := reached_later h le
example : ¬ check_a782ba9ca328_25 20230630 ∧ check_a782ba9ca328_25 20230701 := by
  unfold check_a782ba9ca328_25 reached
  decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文
第五十五条　违反本条例规定，生活垃圾分类投放管理责任人有下列行为之一的，由生活垃圾分类管理部门责令改正；拒不改正的，处以罚款:
（一）未建立日常管理制度或者未公告生活垃圾投放时间、投放地点和投放方式的；
（二）未按照规定配置生活垃圾分类收集容器的；
（三）未能尽到本责任区生活垃圾分类投放的监督职责，致使本责任区生活垃圾投放工作严重混乱的；
（四）未保持生活垃圾分类收集容器完好和正常使用的；
（五）法律、法规对有害垃圾、厨余垃圾和其他垃圾的收集、运输有资质要求，分类投放管理责任人移交给没有相应资质的收运单位的。
有前款第一项行为，处五百元以上一千元以下罚款；有前款第二项、第三项行为之一，处一千元以上五千元以下罚款；有前款第四项行为，处一千元以上三千元以下罚款；有前款第五项行为，处三千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_49cfae28f287_55 := inBand 50000 100000
theorem rule_49cfae28f287_55 (fen : Nat) :
    check_49cfae28f287_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_49cfae28f287_55 49999, check_49cfae28f287_55 50000, check_49cfae28f287_55 100000, check_49cfae28f287_55 100001) =
    (false, true, true, false) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文
第五十六条　违反本条例规定，生活垃圾投放单位和个人未在指定的地点或者指定收集容器、设施分类投放生活垃圾的，生活垃圾分类投放管理责任人应当及时劝阻；不听劝阻的，由生活垃圾分类管理部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_49cfae28f287_56 := inBand 5000000 50000000
theorem rule_49cfae28f287_56 (fen : Nat) :
    check_49cfae28f287_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_49cfae28f287_56 4999999, check_49cfae28f287_56 5000000, check_49cfae28f287_56 50000000, check_49cfae28f287_56 50000001) =
    (false, true, true, false) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文
第五十七条　违反本条例规定，生活垃圾收集、运输单位有下列行为之一的，由生活垃圾分类管理部门责令改正；拒不改正的，处以罚款:
（一）将分类投放的生活垃圾混合收集、混合运输的；
（二）生活垃圾在转运站未密闭存放的；
（三）运输车辆未标识相应标志的；
（四）未建立台账记录生活垃圾来源、种类、数量和去向的。
有前款第一项、第二项行为之一，处五千元以上三万元以下罚款；有前款第三项、第四项行为之一，处两千元以上一万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_49cfae28f287_57 := inBand 500000 3000000
theorem rule_49cfae28f287_57 (fen : Nat) :
    check_49cfae28f287_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_49cfae28f287_57 499999, check_49cfae28f287_57 500000, check_49cfae28f287_57 3000000, check_49cfae28f287_57 3000001) =
    (false, true, true, false) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文
第五十八条　违反本条例规定，生活垃圾处理单位有下列行为之一的，由生活垃圾分类管理部门责令改正，处以五千元以上三万元以下罚款:
（一）未按照处理规范对已分类的生活垃圾进行分类处理的；
（二）未制定应急预案的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_49cfae28f287_58 := inBand 500000 3000000
theorem rule_49cfae28f287_58 (fen : Nat) :
    check_49cfae28f287_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_49cfae28f287_58 499999, check_49cfae28f287_58 500000, check_49cfae28f287_58 3000000, check_49cfae28f287_58 3000001) =
    (false, true, true, false) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文
第六十一条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_49cfae28f287_61 := reached 20210701
theorem rule_49cfae28f287_61 (d : Nat) (h : check_49cfae28f287_61 d) (later : Nat) (le : d ≤ later) :
    check_49cfae28f287_61 later := reached_later h le
example : ¬ check_49cfae28f287_61 20210630 ∧ check_49cfae28f287_61 20210701 := by
  unfold check_49cfae28f287_61 reached
  decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文
第十七条　禁止任何单位和个人从事下列行为：
（一）改装或者改动电动机，使其超过原车出厂设置的额定功率；
（二）改装或者拆除限速装置、脚踏骑行设备；
（三）拆除车速提示音装置；
（四）加装蓄电池或者更换不符合原车出厂设置额定电压的蓄电池；
（五）其他影响通行安全的拼装、改装、加装行为。
禁止行为 · 「禁止任何单位和个人从事下列行为：」
-/
def check_f3ddab4cf500_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f3ddab4cf500_17 (x1 x2 x3 x4 x5 : Bool) :
    check_f3ddab4cf500_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f3ddab4cf500_17, and_assoc]
example : (check_f3ddab4cf500_17 false false false false false, check_f3ddab4cf500_17 false false false false true, check_f3ddab4cf500_17 true false false false false) =
    (false, true, true) := by decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文
第十九条　电动车所有人应当自车辆购置之日起三十日内向公安机关交通管理部门申请登记。
对符合登记条件的，公安机关交通管理部门应当当场办理登记，并发放号牌、行驶证；对不符合登记条件的，不予登记并向申请人一次性说明不予登记的理由。
日数余量 · 「自车辆购置之日起三十日内」
-/
def check_f3ddab4cf500_19 := remaining .day 30
theorem rule_f3ddab4cf500_19 (used : Nat) :
    (∃ r : Int, check_f3ddab4cf500_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3ddab4cf500_19 .day 29, check_f3ddab4cf500_19 .day 30, check_f3ddab4cf500_19 .day 31, check_f3ddab4cf500_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文
第四十九条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_f3ddab4cf500_49 := reached 20220301
theorem rule_f3ddab4cf500_49 (d : Nat) (h : check_f3ddab4cf500_49 d) (later : Nat) (le : d ≤ later) :
    check_f3ddab4cf500_49 later := reached_later h le
example : ¬ check_f3ddab4cf500_49 20220228 ∧ check_f3ddab4cf500_49 20220301 := by
  unfold check_f3ddab4cf500_49 reached
  decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文
第十九条　从事电梯维护保养工作的单位应当取得许可，符合法律、法规和安全技术规范的规定，在许可范围内开展工作，对其维护保养的电梯安全性能负责。
开展电梯维护保养业务的单位，应当符合相应资质要求，设置固定的办公场所，配备具有相应资格的作业人员和相应的工具仪器设备，并在首次开展电梯维护保养工作前，书面告知市场监督管理部门。信息发生变更的，应当在变更之日起十五日内，告知市场监督管理部门。
日数余量 · 「十五日内」
-/
def check_c8d1b7493e21_19 := remaining .day 15
theorem rule_c8d1b7493e21_19 (used : Nat) :
    (∃ r : Int, check_c8d1b7493e21_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c8d1b7493e21_19 .day 14, check_c8d1b7493e21_19 .day 15, check_c8d1b7493e21_19 .day 16, check_c8d1b7493e21_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文
第三十八条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_c8d1b7493e21_38 := reached 20250701
theorem rule_c8d1b7493e21_38 (d : Nat) (h : check_c8d1b7493e21_38 d) (later : Nat) (le : d ≤ later) :
    check_c8d1b7493e21_38 later := reached_later h le
example : ¬ check_c8d1b7493e21_38 20250630 ∧ check_c8d1b7493e21_38 20250701 := by
  unfold check_c8d1b7493e21_38 reached
  decide

/- 《长治市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
原文
第十二条　本规定自2019年7月1日起施行。
施行日 · 「本规定自2019年7月1日起施行。」
-/
def check_59d2ef7b74be_12 := reached 20190701
theorem rule_59d2ef7b74be_12 (d : Nat) (h : check_59d2ef7b74be_12 d) (later : Nat) (le : d ≤ later) :
    check_59d2ef7b74be_12 later := reached_later h le
example : ¬ check_59d2ef7b74be_12 20190630 ∧ check_59d2ef7b74be_12 20190701 := by
  unfold check_59d2ef7b74be_12 reached
  decide

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文
第四十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_510a1c28f8af_44 := reached 20240501
theorem rule_510a1c28f8af_44 (d : Nat) (h : check_510a1c28f8af_44 d) (later : Nat) (le : d ≤ later) :
    check_510a1c28f8af_44 later := reached_later h le
example : ¬ check_510a1c28f8af_44 20240430 ∧ check_510a1c28f8af_44 20240501 := by
  unfold check_510a1c28f8af_44 reached
  decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第十四条　在辛安泉饮用水水源地准保护区范围内禁止下列行为：
（一）直接或者间接向水域排放不符合国家以及地方规定排放标准的废水；
（二）新建、扩建对水体污染严重的建设项目，改建建设项目增加排污量；
（三）使用不符合《农田灌溉水质标准》的污水灌溉农田；
（四）利用渗井、废弃矿井、废弃井孔等排放工业废水、生活污水和矿坑水；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「在辛安泉饮用水水源地准保护区范围内禁止下列行为：」
-/
def check_2d76088cec0c_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2d76088cec0c_14 (x1 x2 x3 x4 x5 : Bool) :
    check_2d76088cec0c_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2d76088cec0c_14, and_assoc]
example : (check_2d76088cec0c_14 false false false false false, check_2d76088cec0c_14 false false false false true, check_2d76088cec0c_14 true false false false false) =
    (false, true, true) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第十五条　在辛安泉饮用水水源地二级保护区除禁止本条例第十四条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建炼焦、化工、炼油、冶炼、电镀、皮革、造纸、制浆、印染、染料、放射性以及其他排放污染物的建设项目；
（二）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（三）建设畜禽养殖场、养殖小区；
（四）利用未经净化的污水灌溉农田；
（五）倾倒、堆放、储存危险化学品和有毒有害废弃物；
（六）建设工业固体废物、粪便和易溶、有毒有害废弃物集中贮存、处置的设施、场所和生活垃圾填埋场、转运站；
（七）可能对辛安泉饮用水水源地二级保护区水环境安全造成危害的其他行为。
禁止行为 · 「在辛安泉饮用水水源地二级保护区除禁止本条例第十四条规定的行为外，还禁止下列行为：」
-/
def check_2d76088cec0c_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2d76088cec0c_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2d76088cec0c_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2d76088cec0c_15, and_assoc]
example : (check_2d76088cec0c_15 false false false false false false false, check_2d76088cec0c_15 false false false false false false true, check_2d76088cec0c_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第十六条　在辛安泉饮用水水源地一级保护区内除禁止本条例第十四条和第十五条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施、防洪设施和保护水源无关的建设项目；
（二）倾倒、堆放工业废渣、废液、垃圾、粪便、油类和其他有害废弃物；
（三）新增农业种植和经济林；
（四）放养禽畜、网箱养殖、旅游、游泳、垂钓、水上训练或者其他可能污染饮用水水体的活动；
（五）设置与供水需要无关的码头、停靠船舶；
（六）设置旅游娱乐设施、餐饮服务项目；
（七）可能对辛安泉饮用水水源地一级保护区水环境安全造成危害的其他行为。
禁止行为 · 「在辛安泉饮用水水源地一级保护区内除禁止本条例第十四条和第十五条规定的行为外，还禁止下列行为：」
-/
def check_2d76088cec0c_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2d76088cec0c_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2d76088cec0c_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2d76088cec0c_16, and_assoc]
example : (check_2d76088cec0c_16 false false false false false false false, check_2d76088cec0c_16 false false false false false false true, check_2d76088cec0c_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第三十三条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在一级保护区内新建、改建、扩建与供水设施、防洪设施和保护水源无关的建设项目的；
（二）在一级、二级保护区内新建、改建、扩建炼焦、化工、炼油、冶炼、电镀、皮革、造纸、制浆、印染、染料、放射性以及其他排放污染物的建设项目的；
（三）在一级、二级保护区内建设畜禽养殖场、养殖小区的。
任一情形 · 「违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：」
-/
def check_2d76088cec0c_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2d76088cec0c_33 (x1 x2 x3 : Bool) :
    check_2d76088cec0c_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2d76088cec0c_33, and_assoc]
example : (check_2d76088cec0c_33 false false false, check_2d76088cec0c_33 false false true, check_2d76088cec0c_33 true false false) =
    (false, true, true) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第三十四条　违反本条例规定，在各级保护区和准保护区内直接或者间接向水域排放不符合国家以及地方规定排放标准的废水的，利用渗井、废弃矿井、废弃井孔等排放工业废水、生活污水和矿坑水的，由生态环境主管部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下罚款，情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例规定，在准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_2d76088cec0c_34 := inBand 10000000 100000000
theorem rule_2d76088cec0c_34 (fen : Nat) :
    check_2d76088cec0c_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_2d76088cec0c_34 9999999, check_2d76088cec0c_34 10000000, check_2d76088cec0c_34 100000000, check_2d76088cec0c_34 100000001) =
    (false, true, true, false) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第三十五条　在一级保护区内网箱养殖的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。
在一级、二级保护区内使用农药，丢弃农药、农药包装物或者清洗施药器械，由农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款；农药使用者为个人的，处一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_2d76088cec0c_35 := inBand 2000000 10000000
theorem rule_2d76088cec0c_35 (fen : Nat) :
    check_2d76088cec0c_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2d76088cec0c_35 1999999, check_2d76088cec0c_35 2000000, check_2d76088cec0c_35 10000000, check_2d76088cec0c_35 10000001) =
    (false, true, true, false) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第三十六条　违反本条例规定，在一级保护区内组织进行旅游、游泳、垂钓、水上训练或者其他可能污染饮用水水体的活动的，设置旅游娱乐设施、餐饮服务项目的，在一级保护区内设置与供水需要无关的码头、停靠船舶的，由生态环境主管部门责令停止违法行为、恢复原状，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_2d76088cec0c_36 := inBand 2000000 10000000
theorem rule_2d76088cec0c_36 (fen : Nat) :
    check_2d76088cec0c_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2d76088cec0c_36 1999999, check_2d76088cec0c_36 2000000, check_2d76088cec0c_36 10000000, check_2d76088cec0c_36 10000001) =
    (false, true, true, false) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第三十八条　违反本条例规定，石化生产、存贮、销售企业以及工业园区、矿山开采区、矿山渣场、垃圾填埋场以及危险废物堆放场等的运营、管理单位未进行必要的防渗处理的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_2d76088cec0c_38 := inBand 2000000 20000000
theorem rule_2d76088cec0c_38 (fen : Nat) :
    check_2d76088cec0c_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2d76088cec0c_38 1999999, check_2d76088cec0c_38 2000000, check_2d76088cec0c_38 20000000, check_2d76088cec0c_38 20000001) =
    (false, true, true, false) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第四十条　违反本条例规定，可能造成辛安泉饮用水水源地水污染事故的企业事业单位未按照规定制定水污染事故应急预案，或者发生水污染事故时未及时启动水污染事故应急预案的，由生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下罚款。
辛安泉饮用水水源地供水单位供水水质不符合国家规定标准的，由住房城乡建设主管部门责令改正，处二万元以上二十万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_2d76088cec0c_40 := inBand 2000000 10000000
theorem rule_2d76088cec0c_40 (fen : Nat) :
    check_2d76088cec0c_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2d76088cec0c_40 1999999, check_2d76088cec0c_40 2000000, check_2d76088cec0c_40 10000000, check_2d76088cec0c_40 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
