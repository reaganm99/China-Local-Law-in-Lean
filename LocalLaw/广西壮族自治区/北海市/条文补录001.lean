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

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第十一条　重点管理区内实行养犬登记制度。
养犬人应当在初次取得犬只狂犬病免疫证明之日起十五日内到公安机关确定的养犬登记服务场所办理养犬登记。对符合登记条件的，应当当场核发养犬登记证和犬只标识牌，依养犬人申请为犬只植入电子标识；对不符合登记条件的，不予登记，说明理由。
养犬登记有效期根据狂犬病免疫有效期确定。有效期届满十日前，养犬人应当凭犬只狂犬病免疫证明办理延续登记。
公安机关应当会同农业农村主管部门逐步实现养犬免疫和养犬登记在同一地点办理。已经实现同一地点办理的，应当同日办理完毕。
养犬登记证、犬只标识牌、犬只电子标识由公安机关统一制发，禁止伪造、变造、冒用或者买卖。
日数余量 · 「十五日内」
-/
def check_87a1d7fc743c_11 := remaining .day 15
theorem rule_87a1d7fc743c_11 (used : Nat) :
    (∃ r : Int, check_87a1d7fc743c_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_87a1d7fc743c_11 .day 14, check_87a1d7fc743c_11 .day 15, check_87a1d7fc743c_11 .day 16, check_87a1d7fc743c_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第十三条　重点管理区内，每户限养二只犬，包括自养和寄养。
重点管理区内饲养的犬只生育幼犬的，应当自幼犬出生之日起九十日内，将超过限养数量的犬只自行妥善处置。
重点管理区内禁止饲养、繁殖、经营烈性犬和大型犬。禁养犬只的品种名录由市公安机关会同市农业农村等部门根据国家有关规定和实际需要确定，自本条例生效之日起六个月内向社会公布。
重点管理区内个人因导盲、扶助等助残需要，可以饲养大型犬，在登记时应当提供养犬人的残疾证明和犬只相关专业训练证明。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_87a1d7fc743c_13 := remaining .day 90
theorem rule_87a1d7fc743c_13 (used : Nat) :
    (∃ r : Int, check_87a1d7fc743c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_87a1d7fc743c_13 .day 89, check_87a1d7fc743c_13 .day 90, check_87a1d7fc743c_13 .day 91, check_87a1d7fc743c_13 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第十四条　重点管理区内个人申请养犬登记的，应当符合下列条件：
（一）具有完全民事行为能力；
（二）有固定住所；
（三）三年内无被没收犬只的处罚记录。
全部条件 · 「重点管理区内个人申请养犬登记的，应当符合下列条件：」
-/
def check_87a1d7fc743c_14 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_87a1d7fc743c_14 (x1 x2 x3 : Bool) :
    check_87a1d7fc743c_14 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_87a1d7fc743c_14, and_assoc]
example : (check_87a1d7fc743c_14 true true true, check_87a1d7fc743c_14 true true false, check_87a1d7fc743c_14 false true true) =
    (true, false, false) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第十五条　重点管理区内单位申请养犬登记的，由公安机关进行实地核查，并应当符合下列条件：
（一）用于文物场所、仓库、施工场地看护或者其他合理用途；
（二）有健全的养犬管理制度，配备管理人员看管犬只；
（三）有犬笼、犬舍或者围墙等圈养设施，设置警示标识。
全部条件 · 「重点管理区内单位申请养犬登记的，由公安机关进行实地核查，并应当符合下列条件：」
-/
def check_87a1d7fc743c_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_87a1d7fc743c_15 (x1 x2 x3 : Bool) :
    check_87a1d7fc743c_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_87a1d7fc743c_15, and_assoc]
example : (check_87a1d7fc743c_15 true true true, check_87a1d7fc743c_15 true true false, check_87a1d7fc743c_15 false true true) =
    (true, false, false) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第十七条　重点管理区内，具有下列情形之一的，养犬人应当在十五日内持养犬登记证和犬只标识牌办理变更登记：
（一）养犬人姓名或者名称、地址、联系方式变更的；
（二）养犬人将犬只转让或者赠与他人的；
（三）养犬人死亡，继承人继续饲养犬只的。
饲养犬只死亡、失踪的，应当自犬只死亡或者确定丢失之日起十五日内办理注销登记。
养犬登记证、犬只标识牌损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内申请补发，并缴纳相关牌证的成本费。
日数余量 · 「自犬只死亡或者确定丢失之日起十五日内」
-/
def check_87a1d7fc743c_17 := remaining .day 15
theorem rule_87a1d7fc743c_17 (used : Nat) :
    (∃ r : Int, check_87a1d7fc743c_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_87a1d7fc743c_17 .day 14, check_87a1d7fc743c_17 .day 15, check_87a1d7fc743c_17 .day 16, check_87a1d7fc743c_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第二十条　养犬人应当依法养犬、文明养犬，不得有下列行为：
（一）在禁止养犬区内饲养、繁殖、经营犬只；
（二）在重点管理区内放任犬只自行出户；
（三）在一般管理区内未对饲养的烈性犬和大型犬进行圈养或者拴养；
（四）占用楼道、楼顶、地下车库等住宅小区公共区域饲养犬只；
（五）放任犬只吠叫，干扰他人正常生活；
（六）放任、驱使犬只恐吓、伤害他人；
（七）组织、参与斗犬活动；
（八）虐待、遗弃犬只；
（九）法律、法规规定的其他违法行为。
禁止行为 · 「养犬人应当依法养犬、文明养犬，不得有下列行为：」
-/
def check_87a1d7fc743c_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_87a1d7fc743c_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_87a1d7fc743c_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_87a1d7fc743c_20, and_assoc]
example : (check_87a1d7fc743c_20 false false false false false false false false false, check_87a1d7fc743c_20 false false false false false false false false true, check_87a1d7fc743c_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第二十五条　犬只收容救助场所对接收的流浪犬只，能够查明养犬人的，应当立即通知其领回。养犬人应当承担犬只在收容救助场所饲养、医疗支出等必要费用。养犬人在收到通知后十五日内无正当理由未领回或者无法查明养犬人的，按照无主犬只处理。
犬只收容救助场所应当建立犬只领养制度，通过养犬管理信息系统等途径发布收容犬只信息，鼓励符合养犬条件的单位和个人领养经检疫合格的无主犬只，不得向其收取领养费用。领养人不得转赠、销售、宰杀领养的犬只。
日数余量 · 「十五日内」
-/
def check_87a1d7fc743c_25 := remaining .day 15
theorem rule_87a1d7fc743c_25 (used : Nat) :
    (∃ r : Int, check_87a1d7fc743c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_87a1d7fc743c_25 .day 14, check_87a1d7fc743c_25 .day 15, check_87a1d7fc743c_25 .day 16, check_87a1d7fc743c_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第二十九条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定处罚：
（一）违反第十一条第二款、第三款、第十二条规定，在重点管理区内未经登记养犬、未依法办理延续登记的，责令限期改正；逾期不改正的，处每只五百元罚款；情节严重的，没收犬只。
（二）违反第十七条第一款规定，在重点管理区内未依法办理变更登记的，责令限期改正；逾期不改正的，处每只二百元罚款。
（三）违反第十三条第一款规定，在重点管理区内超数量饲养犬只的，责令限期改正；逾期不改正的，对超过限养数量的犬只处每只五百元罚款，并没收超过限养数量的犬只。
（四）违反第十三条第三款规定，在重点管理区内饲养、繁殖、经营烈性犬或者大型犬的，责令限期改正；逾期不改正的，处每只二千元以上五千元以下罚款；情节严重的，没收犬只。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_87a1d7fc743c_29 := inBand 200000 500000
theorem rule_87a1d7fc743c_29 (fen : Nat) :
    check_87a1d7fc743c_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_87a1d7fc743c_29 199999, check_87a1d7fc743c_29 200000, check_87a1d7fc743c_29 500000, check_87a1d7fc743c_29 500001) =
    (false, true, true, false) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第三十条　违反本条例第二十条规定，有下列行为之一的，由公安机关按照下列规定处罚：
（一）违反第一项规定，在禁止养犬区内饲养、繁殖、经营烈性犬或者大型犬的，责令改正，处每只五千元罚款，拒不改正的，没收犬只；饲养、繁殖、经营其他犬只的，责令改正，处每只一千元罚款，拒不改正的，没收犬只。
（二）违反第二项规定，在重点管理区内放任犬只自行出户的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
（三）违反第三项规定，在一般管理区内未对饲养的烈性犬、大型犬实行圈养或者拴养的，责令改正；拒不改正的，处二百元以上一千元以下罚款。
（四）违反第四项规定，占用楼道、楼顶、地下车库等住宅小区公共区域饲养犬只的，责令改正；拒不改正的，处二百元以上五百元以下罚款；情节严重的，没收犬只。
（五）违反第七项规定，组织、参与斗犬活动的，处五百元以上一千元以下罚款，没收犬只。
（六）违反第八项规定，虐待、遗弃犬只的，责令改正，处二百元以上五百元以下罚款；虐待犬只情节严重的，没收犬只。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_87a1d7fc743c_30 := inBand 10000 50000
theorem rule_87a1d7fc743c_30 (fen : Nat) :
    check_87a1d7fc743c_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_87a1d7fc743c_30 9999, check_87a1d7fc743c_30 10000, check_87a1d7fc743c_30 50000, check_87a1d7fc743c_30 50001) =
    (false, true, true, false) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第三十二条　违反本条例第二十四条第四款规定，将收容救助的犬只用于经营活动的，由公安机关责令改正，处一千元以上五千元以下罚款，并没收违法所得和动物产品。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_87a1d7fc743c_32 := inBand 100000 500000
theorem rule_87a1d7fc743c_32 (fen : Nat) :
    check_87a1d7fc743c_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_87a1d7fc743c_32 99999, check_87a1d7fc743c_32 100000, check_87a1d7fc743c_32 500000, check_87a1d7fc743c_32 500001) =
    (false, true, true, false) := by decide

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第三十三条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_87a1d7fc743c_33 := reached 20241001
theorem rule_87a1d7fc743c_33 (d : Nat) (h : check_87a1d7fc743c_33 d) (later : Nat) (le : d ≤ later) :
    check_87a1d7fc743c_33 later := reached_later h le
example : ¬ check_87a1d7fc743c_33 20240930 ∧ check_87a1d7fc743c_33 20241001 := by
  unfold check_87a1d7fc743c_33 reached
  decide

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文
第二十三条　市场开办者有违反本条例第十七条规定情形的，依照下列规定处罚：
（一）违反第一项规定，未配备密闭式垃圾分类收集容器或者未履行垃圾日产日清的，由综合行政执法部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
（二）违反第二项规定，未保持农贸市场环境整洁卫生的，由市场监督管理部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
（三）违反第三项规定，农贸市场不实行休市消毒或者市场区域轮休消毒制度的，由市场监督管理部门责令限期改正；逾期不改正的，处一千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1ceda34ac6d6_23 := inBand 20000 200000
theorem rule_1ceda34ac6d6_23 (fen : Nat) :
    check_1ceda34ac6d6_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1ceda34ac6d6_23 19999, check_1ceda34ac6d6_23 20000, check_1ceda34ac6d6_23 200000, check_1ceda34ac6d6_23 200001) =
    (false, true, true, false) := by decide

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文
第二十四条　市场开办者违反本条例第十八条规定情形的，依照下列规定处罚：
（一）违反第一项规定，活禽经营不具备动物防疫条件的，由农业农村部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
（二）违反第二项规定，未指定人员负责病媒生物预防控制工作或者未完善和落实防范、消除病媒生物的制度和措施的，由卫生健康部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_1ceda34ac6d6_24 := inBand 300000 3000000
theorem rule_1ceda34ac6d6_24 (fen : Nat) :
    check_1ceda34ac6d6_24 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_1ceda34ac6d6_24 299999, check_1ceda34ac6d6_24 300000, check_1ceda34ac6d6_24 3000000, check_1ceda34ac6d6_24 3000001) =
    (false, true, true, false) := by decide

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文
第二十五条　经营者违反本条例第二十条规定情形的，由市场监督管理部门依照下列规定处罚：
（一）未在划定的区域内经营或者超出摊位堆放的，责令限期改正；逾期不改正的，处五十元以上二百元以下罚款。
（二）在农贸市场内乱泼乱倒，乱扔垃圾的，责令立即改正，可处五十元以上二百元以下罚款；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1ceda34ac6d6_25 := inBand 20000 100000
theorem rule_1ceda34ac6d6_25 (fen : Nat) :
    check_1ceda34ac6d6_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1ceda34ac6d6_25 19999, check_1ceda34ac6d6_25 20000, check_1ceda34ac6d6_25 100000, check_1ceda34ac6d6_25 100001) =
    (false, true, true, false) := by decide

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文
第十九条　在合浦汉墓群的保护范围内禁止下列行为：
（一）刻划、涂污、损坏、攀登、踩踏墓葬及其保护设施；
（二）擅自移动、损坏保护标志及其说明、界标、标志碑；
（三）擅自改变墓葬的原状；
（四）擅自迁移、挖掘墓葬；
（五）擅自在原址重建已全部毁坏的墓葬，造成文物破坏；
（六）葬坟、建窑、取土、采石、捞（挖）沙、开矿、毁林；
（七）排放污染物、堆放垃圾；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在合浦汉墓群的保护范围内禁止下列行为：」
-/
def check_8db319d20e08_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8db319d20e08_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8db319d20e08_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8db319d20e08_19, and_assoc]
example : (check_8db319d20e08_19 false false false false false false false false, check_8db319d20e08_19 false false false false false false false true, check_8db319d20e08_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文
第二十一条　在合浦汉墓群的建设控制地带内禁止下列行为：
（一）建设污染合浦汉墓群及其环境的设施；
（二）建设歪曲、损害合浦汉墓群真实性的各类人造景观、景点；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在合浦汉墓群的建设控制地带内禁止下列行为：」
-/
def check_8db319d20e08_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8db319d20e08_21 (x1 x2 x3 : Bool) :
    check_8db319d20e08_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8db319d20e08_21, and_assoc]
example : (check_8db319d20e08_21 false false false, check_8db319d20e08_21 false false true, check_8db319d20e08_21 true false false) =
    (false, true, true) := by decide

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文
第三十条　违反本条例第十九条规定，在合浦汉墓群的保护范围内有下列行为之一的，按照下列规定给予处罚；构成犯罪的，依法追究刑事责任：
（一）违反第一项规定，刻划、涂污、损坏、攀登、踩踏墓葬及其保护设施，尚不严重的，由公安机关或者文物行政部门责令赔偿损失，处二百元以下罚款；
（二）违反第二项，擅自移动保护标志及其说明、界标、标志碑的，由文物行政部门责令限期改正，恢复原状；损坏保护标志及其说明、界标、标志碑的，由公安机关或者文物行政部门给予警告，责令赔偿损失，处二百元以下罚款；
（三）违反第三项、第四项、第五项规定，擅自改变墓葬的原状、擅自迁移或者挖掘墓葬、擅自在原址重建已全部毁坏的墓葬，造成文物破坏的，由文物行政部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书；
（四）违反第六项规定，葬坟、建窑、取土、采石、开矿、捞（挖）沙、毁林的，由文物行政部门责令改正，限期拆除、恢复原状，可以处一万元以上五万元以下罚款；
（五）违反第七项规定，排放污染物、堆放垃圾的，由环境保护行政部门依照有关法律、法规的规定给予处罚。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_8db319d20e08_30 := inBand 5000000 50000000
theorem rule_8db319d20e08_30 (fen : Nat) :
    check_8db319d20e08_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8db319d20e08_30 4999999, check_8db319d20e08_30 5000000, check_8db319d20e08_30 50000000, check_8db319d20e08_30 50000001) =
    (false, true, true, false) := by decide

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文
第三十三条　违反本条例第二十二条规定，进行工程建设时，其工程设计方案未经文物行政部门同意、报城乡建设规划部门批准，对合浦汉墓群历史风貌造成破坏的，由文物行政部门责令改正、恢复原状；造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_8db319d20e08_33 := inBand 5000000 50000000
theorem rule_8db319d20e08_33 (fen : Nat) :
    check_8db319d20e08_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8db319d20e08_33 4999999, check_8db319d20e08_33 5000000, check_8db319d20e08_33 50000000, check_8db319d20e08_33 50000001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第二十六条　任何单位和个人应当保持城市绿化整洁、完好、美观，禁止下列影响城市绿化容貌的行为：
（一）在树木上钉、刻、划或者吊挂物品；
（二）在绿地内堆放垃圾、沙土、杂物或者晾晒；
（三）在绿地内饲养禽畜；
（四）在绿地内挖坑、取土；
（五）其他影响城市绿化容貌的行为。
禁止行为 · 「任何单位和个人应当保持城市绿化整洁、完好、美观，禁止下列影响城市绿化容貌的行为：」
-/
def check_1a2c3b94b74e_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1a2c3b94b74e_26 (x1 x2 x3 x4 x5 : Bool) :
    check_1a2c3b94b74e_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1a2c3b94b74e_26, and_assoc]
example : (check_1a2c3b94b74e_26 false false false false false, check_1a2c3b94b74e_26 false false false false true, check_1a2c3b94b74e_26 true false false false false) =
    (false, true, true) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第二十九条　禁止下列破坏城市环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢果皮、纸屑、烟蒂、饮料罐、口香糖、包装袋等废弃物；
（三）乱倒污水、粪便；
（四）在露天场所或者垃圾收集容器内焚烧树叶以及其他废弃物；
（五）其他影响城市环境卫生的行为。
禁止行为 · 「禁止下列破坏城市环境卫生的行为：」
-/
def check_1a2c3b94b74e_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1a2c3b94b74e_29 (x1 x2 x3 x4 x5 : Bool) :
    check_1a2c3b94b74e_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1a2c3b94b74e_29, and_assoc]
example : (check_1a2c3b94b74e_29 false false false false false, check_1a2c3b94b74e_29 false false false false true, check_1a2c3b94b74e_29 true false false false false) =
    (false, true, true) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第三十九条　违反本条例第十二条的规定，市容和环境卫生责任人不履行环境卫生责任的，责令限期改正；逾期不改正的，对单位处一百元以上一千元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_1a2c3b94b74e_39 := inBand 10000 100000
theorem rule_1a2c3b94b74e_39 (fen : Nat) :
    check_1a2c3b94b74e_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_1a2c3b94b74e_39 9999, check_1a2c3b94b74e_39 10000, check_1a2c3b94b74e_39 100000, check_1a2c3b94b74e_39 100001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十条　违反本条例第十三条的规定，建（构）筑物外立面不符合城市容貌标准或者污损、破损未及时维修的，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1a2c3b94b74e_40 := inBand 20000 200000
theorem rule_1a2c3b94b74e_40 (fen : Nat) :
    check_1a2c3b94b74e_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1a2c3b94b74e_40 19999, check_1a2c3b94b74e_40 20000, check_1a2c3b94b74e_40 200000, check_1a2c3b94b74e_40 200001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十一条　违反本条例第十四条的规定，擅自在街道两侧和公共场地堆放物料或者搭建非永久性建（构）筑物或者其他设施的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可按占用面积每平方米处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_1a2c3b94b74e_41 := inBand 20000 50000
theorem rule_1a2c3b94b74e_41 (fen : Nat) :
    check_1a2c3b94b74e_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1a2c3b94b74e_41 19999, check_1a2c3b94b74e_41 20000, check_1a2c3b94b74e_41 50000, check_1a2c3b94b74e_41 50001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十二条　违反本条例第十六条第二款的规定，临时摊点的经营者未采取措施造成污染或者未及时清理垃圾、污渍的，责令改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_1a2c3b94b74e_42 := inBand 10000 100000
theorem rule_1a2c3b94b74e_42 (fen : Nat) :
    check_1a2c3b94b74e_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_1a2c3b94b74e_42 9999, check_1a2c3b94b74e_42 10000, check_1a2c3b94b74e_42 100000, check_1a2c3b94b74e_42 100001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十三条　违反本条例第十七条的规定，在庆典、宣传、促销、表演等活动结束后未及时清除活动场地上的临时设施和废弃物的，责令改正；拒不改正的，对个人处二百元以上五百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_1a2c3b94b74e_43 := inBand 20000 50000
theorem rule_1a2c3b94b74e_43 (fen : Nat) :
    check_1a2c3b94b74e_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1a2c3b94b74e_43 19999, check_1a2c3b94b74e_43 20000, check_1a2c3b94b74e_43 50000, check_1a2c3b94b74e_43 50001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十四条　违反本条例第十八条的规定，擅自占用公共区域或者开放式场地从事经营活动的，责令改正；拒不改正的，可以扣押经营物品和与违法行为有关的工具，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_1a2c3b94b74e_44 := inBand 5000 50000
theorem rule_1a2c3b94b74e_44 (fen : Nat) :
    check_1a2c3b94b74e_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1a2c3b94b74e_44 4999, check_1a2c3b94b74e_44 5000, check_1a2c3b94b74e_44 50000, check_1a2c3b94b74e_44 50001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十五条　违反本条例第十九条的规定，在主要街道两侧的店铺门（窗）垂直投影线以外和骑楼公共通道从事经营活动，摆放广告牌、灯箱，或者展示商品、堆放货物的，责令改正；拒不改正的，可以扣押跨范围经营物品和与违法行为有关的工具，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1a2c3b94b74e_45 := inBand 20000 100000
theorem rule_1a2c3b94b74e_45 (fen : Nat) :
    check_1a2c3b94b74e_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1a2c3b94b74e_45 19999, check_1a2c3b94b74e_45 20000, check_1a2c3b94b74e_45 100000, check_1a2c3b94b74e_45 100001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十六条　违反本条例第二十条第一款的规定，擅自挖掘城市道路，未设置明显标志和安全防围设施，以及挖掘后未及时拆除临时设施、清理现场、恢复原状的，责令限期改正，可以处二千元以上二万元以下罚款。
违反本条例第二十条第二款的规定，擅自在道路和路缘石之间修建路阶的，责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1a2c3b94b74e_46 := inBand 200000 2000000
theorem rule_1a2c3b94b74e_46 (fen : Nat) :
    check_1a2c3b94b74e_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1a2c3b94b74e_46 199999, check_1a2c3b94b74e_46 200000, check_1a2c3b94b74e_46 2000000, check_1a2c3b94b74e_46 2000001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十七条　违反本条例第二十一条第一款的规定，所有权人或者经营管理人对缺损、废弃的设施未及时修复、更换或者清除的，责令限期改正，可以处二百元以上二千元以下罚款。
违反本条例第二十一条第二款的规定，在公共区域的设施上晾晒、吊挂物品的，责令立即改正；拒不改正的，可以处五十元以上五百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1a2c3b94b74e_47 := inBand 20000 200000
theorem rule_1a2c3b94b74e_47 (fen : Nat) :
    check_1a2c3b94b74e_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1a2c3b94b74e_47 19999, check_1a2c3b94b74e_47 20000, check_1a2c3b94b74e_47 200000, check_1a2c3b94b74e_47 200001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十八条　违反本条例第二十二条第二款的规定，未及时对检查井（箱）盖、沟盖予以正位、修复或者补缺的，责令改正，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1a2c3b94b74e_48 := inBand 200000 2000000
theorem rule_1a2c3b94b74e_48 (fen : Nat) :
    check_1a2c3b94b74e_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1a2c3b94b74e_48 199999, check_1a2c3b94b74e_48 200000, check_1a2c3b94b74e_48 2000000, check_1a2c3b94b74e_48 2000001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第四十九条　违反本条例第二十三条第二款的规定，擅自占用公共区域设置停车场或者擅自施划、撤销停车泊位的，处五百元以上二千元以下罚款；阻碍停车泊位正常使用的，处二百元以上一千元以下罚款。
违反本条例第二十三条第四款的规定，互联网租赁自行车挤占人行道、车行道、绿化带等道路、区域停放，互联网租赁自行车运营企业未及时整理、规范车辆停放或者予以清理的，责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_1a2c3b94b74e_49 := inBand 50000 200000
theorem rule_1a2c3b94b74e_49 (fen : Nat) :
    check_1a2c3b94b74e_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1a2c3b94b74e_49 49999, check_1a2c3b94b74e_49 50000, check_1a2c3b94b74e_49 200000, check_1a2c3b94b74e_49 200001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十条　违反本条例第二十四条的规定，户外广告设施影响市容或者存在安全隐患未及时维修、更换或者拆除的，责令限期改正；逾期不改正的，经县（区）人民政府批准，依法组织强制拆除，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1a2c3b94b74e_50 := inBand 100000 1000000
theorem rule_1a2c3b94b74e_50 (fen : Nat) :
    check_1a2c3b94b74e_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1a2c3b94b74e_50 99999, check_1a2c3b94b74e_50 100000, check_1a2c3b94b74e_50 1000000, check_1a2c3b94b74e_50 1000001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十一条　违反本条例第二十五条第二款的规定，擅自在公共场所悬挂、张贴广告、宣传品，散发广告、传单，或者在建（构）筑物、路灯、杆线、灯箱、路牌等处刻画、涂写的，责令清除，没收广告、宣传品、传单，可以并处五十元以上五百元以下罚款。组织他人从事上述行为的，处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_1a2c3b94b74e_51 := inBand 5000 50000
theorem rule_1a2c3b94b74e_51 (fen : Nat) :
    check_1a2c3b94b74e_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1a2c3b94b74e_51 4999, check_1a2c3b94b74e_51 5000, check_1a2c3b94b74e_51 50000, check_1a2c3b94b74e_51 50001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十二条　违反本条例第二十六条的规定，影响城市绿化容貌的，责令停止侵害，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_1a2c3b94b74e_52 := inBand 5000 50000
theorem rule_1a2c3b94b74e_52 (fen : Nat) :
    check_1a2c3b94b74e_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1a2c3b94b74e_52 4999, check_1a2c3b94b74e_52 5000, check_1a2c3b94b74e_52 50000, check_1a2c3b94b74e_52 50001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十三条　违反本条例第二十七条的规定，管护人对受损、裸露的区域未及时补植补种的，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1a2c3b94b74e_53 := inBand 20000 200000
theorem rule_1a2c3b94b74e_53 (fen : Nat) :
    check_1a2c3b94b74e_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1a2c3b94b74e_53 19999, check_1a2c3b94b74e_53 20000, check_1a2c3b94b74e_53 200000, check_1a2c3b94b74e_53 200001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十四条　违反本条例第二十八条第一项的规定，擅自在海滩上摆卖物品的，责令改正；拒不改正的，可以扣押物品和与违法行为有关的工具，处五十元以上五百元以下罚款。
违反本条例第二十八条第四项的规定，擅自在海滩上堆放物料或者其他物品的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可按占用面积每平方米处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_1a2c3b94b74e_54 := inBand 5000 50000
theorem rule_1a2c3b94b74e_54 (fen : Nat) :
    check_1a2c3b94b74e_54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1a2c3b94b74e_54 4999, check_1a2c3b94b74e_54 5000, check_1a2c3b94b74e_54 50000, check_1a2c3b94b74e_54 50001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十五条　违反本条例第二十九条的规定，影响城市环境卫生的，责令改正，可以处五十元以上二百元以下罚款；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_1a2c3b94b74e_55 := inBand 5000 20000
theorem rule_1a2c3b94b74e_55 (fen : Nat) :
    check_1a2c3b94b74e_55 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1a2c3b94b74e_55 4999, check_1a2c3b94b74e_55 5000, check_1a2c3b94b74e_55 20000, check_1a2c3b94b74e_55 20001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十六条　违反本条例第三十条的规定，影响经营场地周围市容和环境卫生的，责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1a2c3b94b74e_56 := inBand 20000 100000
theorem rule_1a2c3b94b74e_56 (fen : Nat) :
    check_1a2c3b94b74e_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1a2c3b94b74e_56 19999, check_1a2c3b94b74e_56 20000, check_1a2c3b94b74e_56 100000, check_1a2c3b94b74e_56 100001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十七条　违反本条例第三十一条的规定，商品交易市场的经营管理者未按规定设置密闭式垃圾收集容器、对垃圾实行日产日清的，责令改正，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1a2c3b94b74e_57 := inBand 20000 200000
theorem rule_1a2c3b94b74e_57 (fen : Nat) :
    check_1a2c3b94b74e_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1a2c3b94b74e_57 19999, check_1a2c3b94b74e_57 20000, check_1a2c3b94b74e_57 200000, check_1a2c3b94b74e_57 200001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第五十八条　违反本条例第三十二条的规定，管理单位、个人或者作业者对产生的废弃物未及时清除的，责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1a2c3b94b74e_58 := inBand 20000 100000
theorem rule_1a2c3b94b74e_58 (fen : Nat) :
    check_1a2c3b94b74e_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1a2c3b94b74e_58 19999, check_1a2c3b94b74e_58 20000, check_1a2c3b94b74e_58 100000, check_1a2c3b94b74e_58 100001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第六十条　违反本条例第三十五条第二款的规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的建筑垃圾的，责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_1a2c3b94b74e_60 := inBand 10000000 100000000
theorem rule_1a2c3b94b74e_60 (fen : Nat) :
    check_1a2c3b94b74e_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_1a2c3b94b74e_60 9999999, check_1a2c3b94b74e_60 10000000, check_1a2c3b94b74e_60 100000000, check_1a2c3b94b74e_60 100000001) =
    (false, true, true, false) := by decide

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文
第六十一条　违反本条例第三十七条的规定，车辆运输过程中出现泄漏、遗撒或者施工车辆轮胎带泥运行，造成城市道路污染的，责令立即清除，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。当事人拒不清除或者不能清除的，可以依法代为清除，所需费用由当事人承担。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1a2c3b94b74e_61 := inBand 200000 2000000
theorem rule_1a2c3b94b74e_61 (fen : Nat) :
    check_1a2c3b94b74e_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1a2c3b94b74e_61 199999, check_1a2c3b94b74e_61 200000, check_1a2c3b94b74e_61 2000000, check_1a2c3b94b74e_61 2000001) =
    (false, true, true, false) := by decide

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文
第八条　市规划行政主管部门应当划定城市绿线，向社会公布，接受公众监督。
城市绿线不得擅自调整。确需调整的，市规划行政主管部门应当按照原批准程序审批。因调整城市绿线而减少的绿地面积，应当同步落实新的规划绿地予以补足。
城市绿线调整后，市规划行政主管部门应当在十个工作日内将调整结果送市城市绿化行政主管部门存档。
工作日数余量 · 「十个工作日内」
-/
def check_5beb8b9688e2_8 := remaining .workday 10
theorem rule_5beb8b9688e2_8 (used : Nat) :
    (∃ r : Int, check_5beb8b9688e2_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_5beb8b9688e2_8 .workday 9, check_5beb8b9688e2_8 .workday 10, check_5beb8b9688e2_8 .workday 11, check_5beb8b9688e2_8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文
第二十二条　在应对自然灾害、突发事件、抢险救灾时需要修剪、砍伐、移植树木或者临时占用城市绿地的，相关单位或者个人可以先行处理，并在险情排除后五个工作日内报告行政审批部门，补办相关手续。
工作日数余量 · 「五个工作日内」
-/
def check_5beb8b9688e2_22 := remaining .workday 5
theorem rule_5beb8b9688e2_22 (used : Nat) :
    (∃ r : Int, check_5beb8b9688e2_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5beb8b9688e2_22 .workday 4, check_5beb8b9688e2_22 .workday 5, check_5beb8b9688e2_22 .workday 6, check_5beb8b9688e2_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文
第二十六条　禁止下列损坏城市绿化和绿化设施的行为：
（一）攀折树枝、依树搭建屋棚或者围圈树木；
（二）践踏地被植物、剥损树皮、破坏植物根系、偷盗植物，擅自采摘花果；
（三）在绿地开设路口；
（四）损坏护栏、座椅、园灯、建筑小品、给排水设备等绿化设施或者擅自改变其功能；
（五）其他损坏城市绿化和绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化和绿化设施的行为：」
-/
def check_5beb8b9688e2_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5beb8b9688e2_26 (x1 x2 x3 x4 x5 : Bool) :
    check_5beb8b9688e2_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5beb8b9688e2_26, and_assoc]
example : (check_5beb8b9688e2_26 false false false false false, check_5beb8b9688e2_26 false false false false true, check_5beb8b9688e2_26 true false false false false) =
    (false, true, true) := by decide

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文
第三十四条　违反本条例第二十六条规定之一的，由综合行政执法部门责令停止侵害，可以处五十元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上二千元以下罚款」
-/
def check_5beb8b9688e2_34 := inBand 5000 200000
theorem rule_5beb8b9688e2_34 (fen : Nat) :
    check_5beb8b9688e2_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 195000 :=
  offset_iff 5000 200000 fen (by decide)
example : (check_5beb8b9688e2_34 4999, check_5beb8b9688e2_34 5000, check_5beb8b9688e2_34 200000, check_5beb8b9688e2_34 200001) =
    (false, true, true, false) := by decide

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文
第三十七条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_5beb8b9688e2_37 := reached 20210501
theorem rule_5beb8b9688e2_37 (d : Nat) (h : check_5beb8b9688e2_37 d) (later : Nat) (le : d ≤ later) :
    check_5beb8b9688e2_37 later := reached_later h le
example : ¬ check_5beb8b9688e2_37 20210430 ∧ check_5beb8b9688e2_37 20210501 := by
  unfold check_5beb8b9688e2_37 reached
  decide

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文
第二十八条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_81b656b923e3_28 := reached 20230701
theorem rule_81b656b923e3_28 (d : Nat) (h : check_81b656b923e3_28 d) (later : Nat) (le : d ≤ later) :
    check_81b656b923e3_28 later := reached_later h le
example : ¬ check_81b656b923e3_28 20230630 ∧ check_81b656b923e3_28 20230701 := by
  unfold check_81b656b923e3_28 reached
  decide

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文
第十六条　在建设工程、水下作业及其他生产活动中，任何单位和个人发现海丝史迹的，应当立即停工，保护现场，同时报告所在地人民政府文物行政部门。
文物行政部门接到报告后，应当依法采取保护措施，并可以报请当地人民政府通知公安机关协助保护现场。除特殊情况外，应当在二十四小时内赶赴现场，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_cdb6d0aa831b_16 := remaining .day 7
theorem rule_cdb6d0aa831b_16 (used : Nat) :
    (∃ r : Int, check_cdb6d0aa831b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cdb6d0aa831b_16 .day 6, check_cdb6d0aa831b_16 .day 7, check_cdb6d0aa831b_16 .day 8, check_cdb6d0aa831b_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文
第二十六条　违反本条例第十五条规定，有下列行为之一，尚不构成犯罪的，由县级以上人民政府文物主管部门责令停止违法行为，限期改正，造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书：
（一）擅自在海丝史迹的保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；
（二）在海丝史迹的建设控制地带内进行建设工程，其工程设计方案未经依法批准，对文物保护单位的历史风貌造成破坏的。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_cdb6d0aa831b_26 := inBand 5000000 50000000
theorem rule_cdb6d0aa831b_26 (fen : Nat) :
    check_cdb6d0aa831b_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cdb6d0aa831b_26 4999999, check_cdb6d0aa831b_26 5000000, check_cdb6d0aa831b_26 50000000, check_cdb6d0aa831b_26 50000001) =
    (false, true, true, false) := by decide

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文
第二十八条　违反本条例第十七条规定，在海丝史迹保护范围内有下列行为之一的，按照下列规定给予处罚,
构成犯罪的，依法追究刑事责任：
（一）违反第一项规定，刻划、涂污、损坏、攀登、踩踏海丝史迹本体及其保护设施，尚不严重的，由公安机关或者文物行政部门责令赔偿损失，处二百元以下罚款；
（二）违反第二项规定，擅自移动海丝史迹保护标志及其说明、界标、标志碑（牌）的，由文物行政部门责令停止违法行为，限期改正、恢复原状；损坏海丝史迹保护标志及其说明、界标、标志碑（牌）的，由公安机关或者文物行政部门给予警告，责令赔偿损失，处二百元以下罚款；
（三）违反第三项、第四项规定，擅自迁移或者拆除海丝史迹本体、擅自在原址重建已全部毁坏的海丝史迹并造成文物破坏的，由文物行政部门责令停止违法行为，限期改正；造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书；
（四）违反第五项规定，葬坟、建窑、取土、采石、采砂、开矿、毁林的，由文物行政部门责令改正，依法限期拆除、恢复原状，可以处一万元以上五万元以下罚款。对海丝史迹造成损坏的，责令赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_cdb6d0aa831b_28 := inBand 5000000 50000000
theorem rule_cdb6d0aa831b_28 (fen : Nat) :
    check_cdb6d0aa831b_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cdb6d0aa831b_28 4999999, check_cdb6d0aa831b_28 5000000, check_cdb6d0aa831b_28 50000000, check_cdb6d0aa831b_28 50000001) =
    (false, true, true, false) := by decide

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文
第三十条　本条例自2019年12月30日起施行。
施行日 · 「本条例自2019年12月30日起施行。」
-/
def check_cdb6d0aa831b_30 := reached 20191230
theorem rule_cdb6d0aa831b_30 (d : Nat) (h : check_cdb6d0aa831b_30 d) (later : Nat) (le : d ≤ later) :
    check_cdb6d0aa831b_30 later := reached_later h le
example : ¬ check_cdb6d0aa831b_30 20191229 ∧ check_cdb6d0aa831b_30 20191230 := by
  unfold check_cdb6d0aa831b_30 reached
  decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文
第十九条　任何单位和个人都应当保护涠洲岛地质地貌，禁止下列行为：
（一）采挖、买卖海砂、火山石、标本化石等；
（二）买卖、使用珊瑚礁及其制品、碎体；
（三）运输、邮寄、携带火山石、标本化石、珊瑚礁及其制品、碎体等离岛；
（四）采挖、破坏珊瑚和珊瑚礁；
（五）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人都应当保护涠洲岛地质地貌，禁止下列行为：」
-/
def check_f3bf2095b7ad_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f3bf2095b7ad_19 (x1 x2 x3 x4 x5 : Bool) :
    check_f3bf2095b7ad_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f3bf2095b7ad_19, and_assoc]
example : (check_f3bf2095b7ad_19 false false false false false, check_f3bf2095b7ad_19 false false false false true, check_f3bf2095b7ad_19 true false false false false) =
    (false, true, true) := by decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文
第四十条　违反本条例第十八条第一项规定，由涠洲岛保护管理机构责令限期改正;逾期未改正的，对单位处一千元以上一万元以下罚款，对个人处二十元以上二百元以下罚款;情节严重的，对单位处一万元以上五万元以下罚款，对个人处二百元以上一千元以下罚款。
违反本条例第十八条第二项、第六项规定，由涠洲岛保护管理机构责令限期改正；逾期未改正的，对单位处五十元以上五百元以下罚款，对个人处五十元以下罚款；多次有前述行为的，对单位处五百元以上五千元以下罚款，对个人处五十元以上二百元以下罚款。
违反本条例第十八条第四项规定，由涠洲岛保护管理机构责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f3bf2095b7ad_40 := inBand 100000 1000000
theorem rule_f3bf2095b7ad_40 (fen : Nat) :
    check_f3bf2095b7ad_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f3bf2095b7ad_40 99999, check_f3bf2095b7ad_40 100000, check_f3bf2095b7ad_40 1000000, check_f3bf2095b7ad_40 1000001) =
    (false, true, true, false) := by decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文
第四十一条　违反本条例第十九条第一项规定，由涠洲岛保护管理机构责令停止违法行为，限期恢复原状或者采取其他补救措施，并处一千元以上一万元以下罚款，没收违法所得。
违反本条例第十九条第二项、第三项规定，由涠洲岛保护管理机构处珊瑚礁及其制品、碎体价值二倍以上十倍以下的罚款，没收违法所得。
违反本条例第十九条第四项规定，由海洋环境部门责令限期改正和采取补救措施，并处一万元以上十万元以下罚款，没收违法所得。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f3bf2095b7ad_41 := inBand 100000 1000000
theorem rule_f3bf2095b7ad_41 (fen : Nat) :
    check_f3bf2095b7ad_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f3bf2095b7ad_41 99999, check_f3bf2095b7ad_41 100000, check_f3bf2095b7ad_41 1000000, check_f3bf2095b7ad_41 1000001) =
    (false, true, true, false) := by decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文
第四十四条　违反本条例第三十四条第二款规定，单位和个人在进行文艺演出、影视拍摄、教学科研、参观考察等活动时，违反有关管理制度破坏生态环境的，由涠洲岛保护管理机构责令停止违法行为，限期恢复原状，或者采取其他补救措施，并可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f3bf2095b7ad_44 := inBand 1000000 10000000
theorem rule_f3bf2095b7ad_44 (fen : Nat) :
    check_f3bf2095b7ad_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f3bf2095b7ad_44 999999, check_f3bf2095b7ad_44 1000000, check_f3bf2095b7ad_44 10000000, check_f3bf2095b7ad_44 10000001) =
    (false, true, true, false) := by decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文
第四十五条　违反本条例第三十五条规定，在涠洲岛销售和在经营中使用一次性发泡餐盒、不可降解的塑料袋和塑料膜等污染生态环境的物品的，由市场监督管理部门责令停止违法行为，没收物品和违法所得，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_f3bf2095b7ad_45 := inBand 200000 1000000
theorem rule_f3bf2095b7ad_45 (fen : Nat) :
    check_f3bf2095b7ad_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f3bf2095b7ad_45 199999, check_f3bf2095b7ad_45 200000, check_f3bf2095b7ad_45 1000000, check_f3bf2095b7ad_45 1000001) =
    (false, true, true, false) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文
第五十二条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准法规的书面报告、法规文本及其说明、有关材料的准备和报送工作，由常务委员会法制工作机构负责。
日数余量 · 「自通过之日起三十日内」
-/
def check_321b9ca12ad7_52 := remaining .day 30
theorem rule_321b9ca12ad7_52 (used : Nat) :
    (∃ r : Int, check_321b9ca12ad7_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_321b9ca12ad7_52 .day 29, check_321b9ca12ad7_52 .day 30, check_321b9ca12ad7_52 .day 31, check_321b9ca12ad7_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文
第五十九条　地方性法规解释草案表决稿，由主任会议决定提请常务委员会会议表决，以常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在作出解释后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_321b9ca12ad7_59 := remaining .day 30
theorem rule_321b9ca12ad7_59 (used : Nat) :
    (∃ r : Int, check_321b9ca12ad7_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_321b9ca12ad7_59 .day 29, check_321b9ca12ad7_59 .day 30, check_321b9ca12ad7_59 .day 31, check_321b9ca12ad7_59 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文
第六十一条　市人民政府制定的规章，应当自公布之日起三十日内，报国务院和本级人民代表大会常务委员会备案，同时报自治区人民代表大会常务委员会和自治区人民政府备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_321b9ca12ad7_61 := remaining .day 30
theorem rule_321b9ca12ad7_61 (used : Nat) :
    (∃ r : Int, check_321b9ca12ad7_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_321b9ca12ad7_61 .day 29, check_321b9ca12ad7_61 .day 30, check_321b9ca12ad7_61 .day 31, check_321b9ca12ad7_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文
第六条　市网格化服务管理机构根据地域面积、人口分布、产业布局、社会发展等因素制定网格划分办法。
乡镇人民政府、街道办事处根据网格划分办法对网格进行划分或者调整，经县（区）网格化服务管理机构同意后报市网格化服务管理机构备案。其他部门、单位不得在村（社区）另行划分网格。
有下列情形之一的，网格应当适时调整：
（一）网格所在村（社区）规模调整的；
（二）网格内出现人员流动重大变化的；
（三）其他需要调整的情形。
任一情形 · 「有下列情形之一的，网格应当适时调整：」
-/
def check_bd1c3c02e585_6 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bd1c3c02e585_6 (x1 x2 x3 : Bool) :
    check_bd1c3c02e585_6 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bd1c3c02e585_6, and_assoc]
example : (check_bd1c3c02e585_6 false false false, check_bd1c3c02e585_6 false false true, check_bd1c3c02e585_6 true false false) =
    (false, true, true) := by decide

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文
第二十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_bd1c3c02e585_24 := reached 20250901
theorem rule_bd1c3c02e585_24 (d : Nat) (h : check_bd1c3c02e585_24 d) (later : Nat) (le : d ≤ later) :
    check_bd1c3c02e585_24 later := reached_later h le
example : ¬ check_bd1c3c02e585_24 20250831 ∧ check_bd1c3c02e585_24 20250901 := by
  unfold check_bd1c3c02e585_24 reached
  decide

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文
第二十八条　本条例自2022年12月20日起施行。
施行日 · 「本条例自2022年12月20日起施行。」
-/
def check_167d3175d0d2_28 := reached 20221220
theorem rule_167d3175d0d2_28 (d : Nat) (h : check_167d3175d0d2_28 d) (later : Nat) (le : d ≤ later) :
    check_167d3175d0d2_28 later := reached_later h le
example : ¬ check_167d3175d0d2_28 20221219 ∧ check_167d3175d0d2_28 20221220 := by
  unfold check_167d3175d0d2_28 reached
  decide

end LocalLaw.Supplement
