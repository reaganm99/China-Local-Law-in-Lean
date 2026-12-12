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

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文
第七条　在会仙湿地公园内除相关法律法规规定的禁止行为外，还禁止下列行为：
（一）建设畜禽养殖场、养殖小区进行规模化畜禽养殖；
（二）使用网箱、拦网进行水产养殖；
（三）新建、改建、扩建坟墓；
（四）新种植速生桉树等轮伐期不足十年的用材林；
（五）燃放烟花爆竹；
（六）露天焚烧农业废弃物或者垃圾；
（七）损坏树木、绿地或者擅自采摘花草、果实；
（八）在非指定区域进行垂钓、烧烤、野炊、露营等活动。
禁止行为 · 「在会仙湿地公园内除相关法律法规规定的禁止行为外，还禁止下列行为：」
-/
def check_1cfadcd1bf7d_7 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1cfadcd1bf7d_7 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1cfadcd1bf7d_7 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1cfadcd1bf7d_7, and_assoc]
example : (check_1cfadcd1bf7d_7 false false false false false false false false, check_1cfadcd1bf7d_7 false false false false false false false true, check_1cfadcd1bf7d_7 true false false false false false false false) =
    (false, true, true) := by decide

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文
第十条　在会仙湿地公园内违反本规定第七条规定的，按照下列规定处罚：
（一）违反第二项规定，使用拦网进行水产养殖的，由农业农村主管部门责令停止违法行为，没收违法所得；拒不停止违法行为的，对个人处一千元以上一万元以下罚款，对单位处二万元以上十万元以下罚款；
（二）违反第三项规定，新建、改建、扩建坟墓的，由民政主管部门责令限期改正、恢复原状；拒不改正、恢复原状的，处每座新建坟墓一万元以上五万元以下罚款，每座改建、扩建坟墓五千元以上一万元以下罚款；
（三）违反第四项规定，新种植速生桉树等轮伐期不足十年的用材林的，由林业主管部门责令改正；拒不改正的，按照种植面积处每平方米五元以上五十元以下罚款；
（四）违反第五项规定，燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；
（五）违反第七项规定，损坏树木或者擅自采摘花草、果实的，由湿地公园管理机构责令停止违法行为；拒不停止的，处一百元以上一千元以下罚款；造成损失的，依法赔偿损失；
（六）违反第八项规定，在非指定区域进行垂钓、野炊、露营等活动的，由湿地公园管理机构责令停止违法行为；拒不停止的，处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1cfadcd1bf7d_10 := inBand 100000 1000000
theorem rule_1cfadcd1bf7d_10 (fen : Nat) :
    check_1cfadcd1bf7d_10 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1cfadcd1bf7d_10 99999, check_1cfadcd1bf7d_10 100000, check_1cfadcd1bf7d_10 1000000, check_1cfadcd1bf7d_10 1000001) =
    (false, true, true, false) := by decide

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文
第十二条　违反本规定第九条第一款规定，在会仙湿地公园内摆摊经营或者举办大型活动不服从湿地公园管理机构管理的，由湿地公园管理机构责令改正；拒不改正的，处一百元以上五百元以下罚款。
违反本规定第九条第二款规定，不在湿地公园管理机构指定区域内摆摊经营或者举办大型活动，或者不及时清理现场、恢复环境的，由湿地公园管理机构责令改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1cfadcd1bf7d_12 := inBand 10000 50000
theorem rule_1cfadcd1bf7d_12 (fen : Nat) :
    check_1cfadcd1bf7d_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1cfadcd1bf7d_12 9999, check_1cfadcd1bf7d_12 10000, check_1cfadcd1bf7d_12 50000, check_1cfadcd1bf7d_12 50001) =
    (false, true, true, false) := by decide

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文
第十四条　本规定自2023年1月1日起施行。
施行日 · 「本规定自2023年1月1日起施行。」
-/
def check_1cfadcd1bf7d_14 := reached 20230101
theorem rule_1cfadcd1bf7d_14 (d : Nat) (h : check_1cfadcd1bf7d_14 d) (later : Nat) (le : d ≤ later) :
    check_1cfadcd1bf7d_14 later := reached_later h le
example : ¬ check_1cfadcd1bf7d_14 20221231 ∧ check_1cfadcd1bf7d_14 20230101 := by
  unfold check_1cfadcd1bf7d_14 reached
  decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第十二条　限制养犬区内，每户家庭限养两只。所养犬只繁殖幼犬的，养犬人应当自幼犬出生之日起九十日内，对超过限养数量的犬只进行限量处理。
限制养犬区内接受临时寄养犬只的，寄养数量不得超过两只，寄养时间不得超过三十日。
限制养犬区内禁止饲养、繁殖、经营烈性犬和大型犬。禁养犬只的品种由市公安机关会同市农业农村部门确定并向社会公布。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_01e2342ef382_12 := remaining .day 90
theorem rule_01e2342ef382_12 (used : Nat) :
    (∃ r : Int, check_01e2342ef382_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_01e2342ef382_12 .day 89, check_01e2342ef382_12 .day 90, check_01e2342ef382_12 .day 91, check_01e2342ef382_12 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第十三条　个人申请养犬应当具备下列条件：
（一）具有完全民事行为能力；
（二）有固定住所；
（三）所养犬只符合本条例规定，并取得合法有效的犬只免疫证明；
（四）近三年内无遗弃、虐待犬只处罚记录。
全部条件 · 「个人申请养犬应当具备下列条件：」
-/
def check_01e2342ef382_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_01e2342ef382_13 (x1 x2 x3 x4 : Bool) :
    check_01e2342ef382_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_01e2342ef382_13, and_assoc]
example : (check_01e2342ef382_13 true true true true, check_01e2342ef382_13 true true true false, check_01e2342ef382_13 false true true true) =
    (true, false, false) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第十四条　单位申请养犬应当具备下列条件：
（一）有文物场所、仓库、施工场地看护需求或者其他合理用途；
（二）有健全的养犬管理制度和犬笼、犬舍等圈养设施；
（三）取得合法有效的犬只免疫证明。
全部条件 · 「单位申请养犬应当具备下列条件：」
-/
def check_01e2342ef382_14 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_01e2342ef382_14 (x1 x2 x3 : Bool) :
    check_01e2342ef382_14 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_01e2342ef382_14, and_assoc]
example : (check_01e2342ef382_14 true true true, check_01e2342ef382_14 true true false, check_01e2342ef382_14 false true true) =
    (true, false, false) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第十五条　养犬的单位和个人自取得犬只免疫证明之日起十五日内应当到所在地公安机关指定的地点申请登记，并提交下列材料：
（一）养犬登记申请表；
（二）养犬人或者单位法定代表人的身份证明；
（三）养犬地和饲养场所证明；
（四）合法有效的犬只免疫证明；
（五）符合规定的犬只照片。
个人和单位饲养从境外进口的犬只，还应当提供出入境检验检疫机构出具的入境检疫证明。
日数余量 · 「自取得犬只免疫证明之日起十五日内」
-/
def check_01e2342ef382_15 := remaining .day 15
theorem rule_01e2342ef382_15 (used : Nat) :
    (∃ r : Int, check_01e2342ef382_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_01e2342ef382_15 .day 14, check_01e2342ef382_15 .day 15, check_01e2342ef382_15 .day 16, check_01e2342ef382_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第十六条　公安机关应当自收到养犬申请之日起五个工作日内对符合条件的犬只予以登记，并发放养犬登记证和犬牌；对不符合条件的，不予登记并书面说明理由。
公安机关在发放养犬登记证和犬牌时，应当告知养犬人养犬管理规定、文明养犬要求。
工作日数余量 · 「自收到养犬申请之日起五个工作日内」
-/
def check_01e2342ef382_16 := remaining .workday 5
theorem rule_01e2342ef382_16 (used : Nat) :
    (∃ r : Int, check_01e2342ef382_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_01e2342ef382_16 .workday 4, check_01e2342ef382_16 .workday 5, check_01e2342ef382_16 .workday 6, check_01e2342ef382_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第十九条　养犬地、养犬人变更的，应当自变更之日起十五日内向养犬登记机关申请办理养犬变更登记。符合法定条件的，养犬登记机关应当依法办理变更手续。
有下列情形之一的，养犬登记机关应当依法办理养犬登记注销手续：
（一）养犬登记证有效期届满未延续的；
（二）犬只死亡、失踪，申请办理注销登记的；
（三）放弃饲养，将犬只送交犬只收容救助场所，申请办理注销登记的；
（四）犬只免疫有效期满未对犬只进行狂犬病免疫接种的。
养犬登记证被注销后继续在本市饲养犬只的，应当重新申请办理养犬登记并按照规定补交养犬管理服务费。
日数余量 · 「自变更之日起十五日内」
-/
def check_01e2342ef382_19 := remaining .day 15
theorem rule_01e2342ef382_19 (used : Nat) :
    (∃ r : Int, check_01e2342ef382_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_01e2342ef382_19 .day 14, check_01e2342ef382_19 .day 15, check_01e2342ef382_19 .day 16, check_01e2342ef382_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第二十八条　犬只收容救助场所对收容的犬只应当采取免疫和必要的医疗措施，并按照规定申请登记。
犬只收容救助场所对收容救助的流浪犬能确定犬主的，应当及时通知犬主认领，犬主应当自收到通知之日起三日内认领，逾期不认领的，作为放弃饲养犬只进行收容处理。
犬只收容救助场所应当建立犬只领养制度，允许单位和个人按照规定领养收容救助的犬只。领养犬只应当按照规定申请登记。
日数余量 · 「自收到通知之日起三日内」
-/
def check_01e2342ef382_28 := remaining .day 3
theorem rule_01e2342ef382_28 (used : Nat) :
    (∃ r : Int, check_01e2342ef382_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_01e2342ef382_28 .day 2, check_01e2342ef382_28 .day 3, check_01e2342ef382_28 .day 4, check_01e2342ef382_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第三十条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：
（一）违反本条例第九条第一款规定，在禁止养犬区内饲养犬只的，责令限期改正，处每只一千元罚款；逾期不改正的，没收犬只；
（二）违反本条例第十一条第一款规定，在限制养犬区未经登记养犬的，责令限期改正，处每只五百元罚款；逾期不改正的，没收犬只；
（三）违反本条例第十二条第一款规定，在限制养犬区内超过数量饲养犬只的，责令限期改正，处每只一千元罚款；逾期不改正的，没收犬只；
（四）违反本条例第九条第一款、第十二条第三款规定，在禁止养犬区和限制养犬区内饲养、繁殖、经营烈性犬和大型犬的，责令限期改正，处每只五千元罚款；逾期不改正的，没收犬只；
（五）违反本条例第十八条规定，不依法办理养犬登记延续的，责令限期改正，处每只五百元罚款；逾期不改正的，没收犬只；
（六）违反本条例第十九条第一款规定，不依法办理养犬登记变更的，责令限期改正，处每只三百元罚款；逾期不改正的，没收犬只。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：」
-/
def check_01e2342ef382_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_01e2342ef382_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_01e2342ef382_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_01e2342ef382_30, and_assoc]
example : (check_01e2342ef382_30 false false false false false false, check_01e2342ef382_30 false false false false false true, check_01e2342ef382_30 true false false false false false) =
    (false, true, true) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第三十一条　违反本条例第二十条规定，有下列行为之一的，按照下列规定处理：
（一）违反第二项规定，在一般管理区内对烈性犬和大型犬不进行圈养或者拴养的，由公安机关责令改正，给予警告或者通报批评；拒不改正的，处二百元以上一千元以下罚款，并没收犬只；
（二）违反第四项规定，在住宅小区公共区域饲养犬只的，由公安机关责令改正，给予警告或者通报批评，处二百元以上二千元以下罚款；拒不改正的，没收犬只；
（三）违反第五项规定，虐待、遗弃犬只的，由公安机关处二百元以上五百元以下罚款；虐待犬只情节严重或者遗弃犬只的，没收犬只。
任一情形 · 「违反本条例第二十条规定，有下列行为之一的，按照下列规定处理：」
-/
def check_01e2342ef382_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_01e2342ef382_31 (x1 x2 x3 : Bool) :
    check_01e2342ef382_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_01e2342ef382_31, and_assoc]
example : (check_01e2342ef382_31 false false false, check_01e2342ef382_31 false false true, check_01e2342ef382_31 true false false) =
    (false, true, true) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第三十二条　违反本条例规定，有下列行为之一的，按照下列规定处理：
（一）违反第二十一条第一项、第二项、第四项规定，在限制养犬区携犬出户不为犬只佩戴犬牌、不用犬绳（链）牵引犬只、组织斗犬活动的，由公安机关责令改正，处一百元以上五百元以下罚款；情节严重的，没收犬只；
（二）违反第二十一条第五项规定，在限制养犬区不即时清除犬只粪便的，由城市管理部门责令清除，处二十元以上二百元以下罚款；
（三）违反第二十二条规定，携犬进入禁止养犬区以及本条规定禁止进入的区域的，由公安机关责令改正，处五十元以上五百元以下罚款；造成严重后果的，处五百元以上一千元以下罚款，并没收犬只。
任一情形 · 「违反本条例规定，有下列行为之一的，按照下列规定处理：」
-/
def check_01e2342ef382_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_01e2342ef382_32 (x1 x2 x3 : Bool) :
    check_01e2342ef382_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_01e2342ef382_32, and_assoc]
example : (check_01e2342ef382_32 false false false, check_01e2342ef382_32 false false true, check_01e2342ef382_32 true false false) =
    (false, true, true) := by decide

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文
第三十条　违反本条例第十七条第三款规定，未经批准擅自进入已设立封闭保护标志的岩溶洞穴的，在桂林喀斯特世界自然遗产地内的由桂林喀斯特世界自然遗产地管理机构责令停止违法行为，给予警告或者通报批评；情节严重的，处二千元以上二万元以下罚款。在其他喀斯特景观资源保护区的由自然资源行政主管部门责令停止违法行为，给予警告或者通报批评；情节严重的，处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1b515a7a18f3_30 := inBand 200000 2000000
theorem rule_1b515a7a18f3_30 (fen : Nat) :
    check_1b515a7a18f3_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1b515a7a18f3_30 199999, check_1b515a7a18f3_30 200000, check_1b515a7a18f3_30 2000000, check_1b515a7a18f3_30 2000001) =
    (false, true, true, false) := by decide

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文
第三十一条　违反本条例第二十三条第二款规定实施以下违法行为，按照下列规定处罚：
（一）违法放养山羊的，由林业行政主管部门责令停止违法行为，给予警告或者通报批评；情节严重的，处二百元以上二千元以下罚款；
（二）违法新种植桉树和其他轮伐期不足十年用材林的，由林业行政主管部门责令限期改正；逾期不改正的，按照种植面积对个人处每平方米五元以上十元以下罚款，对单位处每平方米十元以上五十元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1b515a7a18f3_31 := inBand 20000 200000
theorem rule_1b515a7a18f3_31 (fen : Nat) :
    check_1b515a7a18f3_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1b515a7a18f3_31 19999, check_1b515a7a18f3_31 20000, check_1b515a7a18f3_31 200000, check_1b515a7a18f3_31 200001) =
    (false, true, true, false) := by decide

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文
第三十二条　县级以上人民政府和有关行政主管部门、管理机构及其工作人员有下列行为之一的，由监察机关或者上级行政主管部门责令限期改正，给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第九条规定，擅自改变喀斯特景观资源保护管理规划；
（二）违反本条例第十三条第一款规定，擅自批准不符合喀斯特景观资源保护管理规划要求的开发建设、生产经营活动；
（三）违反本条例第十四条第三款规定，擅自批准未建立生态环境修复机制的矿山、采石场；
（四）违反本条例第十七条第一款规定，不按照规划批准岩溶洞穴开发利用；
（五）违反本条例第十七条第四款规定，未对人民防空和其他开发建设活动的喀斯特景观资源生态修复工程进行验收；
（六）违反本条例第十八条规定，擅自批准开采或者经营钟乳石；
（七）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「县级以上人民政府和有关行政主管部门、管理机构及其工作人员有下列行为之一的，由监察机关或者上级行政主管部门责令限期改正，给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1b515a7a18f3_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1b515a7a18f3_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1b515a7a18f3_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1b515a7a18f3_32, and_assoc]
example : (check_1b515a7a18f3_32 false false false false false false false, check_1b515a7a18f3_32 false false false false false false true, check_1b515a7a18f3_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文
第五十五条　地方性法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在作出解释之日起三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_fdd75db03942_55 := remaining .day 30
theorem rule_fdd75db03942_55 (used : Nat) :
    (∃ r : Int, check_fdd75db03942_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fdd75db03942_55 .day 29, check_fdd75db03942_55 .day 30, check_fdd75db03942_55 .day 31, check_fdd75db03942_55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第九条　建设单位或者个人应当自项目开工之日起至竣工规划核实通过之日止，在施工现场设置规划公布牌并保持完好，公布建设项目的名称、建设单位或者个人、用地性质、建设规模和建设范围，以及建设工程规划许可证和附图、投诉电话等内容。法律、法规规定不予公开的除外。
房地产开发项目应当在规划许可后七日内，在项目销售（招租）场所公布经审定的修建性详细规划、建设工程设计方案及总平面图以及建设工程规划许可证等内容。
日数余量 · 「七日内」
-/
def check_086cb1fe16be_9 := remaining .day 7
theorem rule_086cb1fe16be_9 (used : Nat) :
    (∃ r : Int, check_086cb1fe16be_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_086cb1fe16be_9 .day 6, check_086cb1fe16be_9 .day 7, check_086cb1fe16be_9 .day 8, check_086cb1fe16be_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第十一条　申请危旧房屋重建、改建应当符合下列条件：
（一）有权属证明文件；
（二）经房屋安全鉴定部门鉴定为D级危房；
（三）房屋所在区域无整体改造项目；
（四）符合国家防火规范要求；
（五）符合历史文化保护要求；
（六）不超出原土地使用权范围，不超过原产权建筑面积，不改变原房屋使用性质；
原建筑占据规划控制线的，应当退让规划控制线。
全部条件 · 「申请危旧房屋重建、改建应当符合下列条件：」
-/
def check_086cb1fe16be_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_086cb1fe16be_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_086cb1fe16be_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_086cb1fe16be_11, and_assoc]
example : (check_086cb1fe16be_11 true true true true true true, check_086cb1fe16be_11 true true true true true false, check_086cb1fe16be_11 false true true true true true) =
    (true, false, false) := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第二十一条　建设单位或者个人违反本条例第九条第一款规定，未按照规定在施工现场设置建设工程规划公布牌或者在工程建设期间未保持公布牌设置完好的，由城乡规划主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_086cb1fe16be_21 := inBand 100000 1000000
theorem rule_086cb1fe16be_21 (fen : Nat) :
    check_086cb1fe16be_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_086cb1fe16be_21 99999, check_086cb1fe16be_21 100000, check_086cb1fe16be_21 1000000, check_086cb1fe16be_21 1000001) =
    (false, true, true, false) := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第二十六条　建设单位或者个人违反本条例第十九条第一款规定，以虚假材料等不正当手段取得规划许可或者证明的，除可能对公共利益造成重大损害而无法撤销的外，城乡规划主管部门应当撤销该项行政许可或者证明，没收违法所得，并处一万元以上五万元以下的罚款。
设计单位违反本条例第十九条第二款规定，设计成果不具有真实性和准确性的，由城乡规划主管部门会同同级住房和城乡建设行政主管部门给予警告，没收违法所得；情节严重的，可以责令停业整顿、降低资质等级，并处十万元以上三十万元以下罚款；对直接责任人员给予警告，并处五千元以上五万元以下罚款；对注册建筑师、注册建造师和其他专业技术人员可以提请发证部门吊销资格证书。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_086cb1fe16be_26 := inBand 1000000 5000000
theorem rule_086cb1fe16be_26 (fen : Nat) :
    check_086cb1fe16be_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_086cb1fe16be_26 999999, check_086cb1fe16be_26 1000000, check_086cb1fe16be_26 5000000, check_086cb1fe16be_26 5000001) =
    (false, true, true, false) := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第二十八条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_086cb1fe16be_28 := reached 20200601
theorem rule_086cb1fe16be_28 (d : Nat) (h : check_086cb1fe16be_28 d) (later : Nat) (le : d ≤ later) :
    check_086cb1fe16be_28 later := reached_later h le
example : ¬ check_086cb1fe16be_28 20200531 ∧ check_086cb1fe16be_28 20200601 := by
  unfold check_086cb1fe16be_28 reached
  decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第三十七条　违反本条例第九条规定，市容和环境卫生责任人不履行保洁责任的，由市容环境卫生行政主管部门或者相关行政主管部门责令限期改正；逾期不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上五千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_ce749d8b58c7_37 := inBand 5000 20000
theorem rule_ce749d8b58c7_37 (fen : Nat) :
    check_ce749d8b58c7_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ce749d8b58c7_37 4999, check_ce749d8b58c7_37 5000, check_ce749d8b58c7_37 20000, check_ce749d8b58c7_37 20001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第三十八条　违反本条例第十一条第一款规定，擅自改变建（构）筑物原貌，擅自在建（构）筑物外墙开门窗，擅自改变屋顶结构，乱搭建的，由规划行政主管部门或者建设行政主管部门依法处理。
违反本条例第十一条第一款规定，乱堆放、乱设置影响市容的，由市容环境卫生行政主管部门责令其限期清理、拆除或者采取其他补救措施，并可处五百元以上五千元以下罚款。
违反本条例第十一条第二款规定，建（构）筑物的外立面破损影响市容的，由市容环境卫生行政主管部门责令建（构）筑物的所有者限期清理、拆除或者采取其他补救措施，并可处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_ce749d8b58c7_38 := inBand 50000 500000
theorem rule_ce749d8b58c7_38 (fen : Nat) :
    check_ce749d8b58c7_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ce749d8b58c7_38 49999, check_ce749d8b58c7_38 50000, check_ce749d8b58c7_38 500000, check_ce749d8b58c7_38 500001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第三十九条　违反本条例第十二条第一款的规定，堆放或者吊挂影响市容、危及安全的物品，超出墙体外立面安装防盗窗（网），擅自搭建遮阳雨棚的，由市容环境卫生行政主管部门责令其限期清理、拆除或者采取其他补救措施，并可处二百元以下罚款。
违反本条例第十二条第二款的规定，不按规定安装空调、热水器等设施影响市容的，由市容环境卫生行政主管部门责令其限期清理、拆除或者采取其他补救措施，并可处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_ce749d8b58c7_39 := inBand 10000 100000
theorem rule_ce749d8b58c7_39 (fen : Nat) :
    check_ce749d8b58c7_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_ce749d8b58c7_39 9999, check_ce749d8b58c7_39 10000, check_ce749d8b58c7_39 100000, check_ce749d8b58c7_39 100001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第四十条　违反本条例第十四条规定，责任人未在施工现场公示占道范围、占道期限和批准单位，擅自在道路路缘、道路隔离带以及人行道上搭斜坡的，由市政工程行政主管部门责令限期改正，并可处二百元以上五百元以下罚款。擅自开挖进出口或者通道的，由市政工程行政主管部门责令限期改正，并可处二万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_ce749d8b58c7_40 := inBand 20000 50000
theorem rule_ce749d8b58c7_40 (fen : Nat) :
    check_ce749d8b58c7_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ce749d8b58c7_40 19999, check_ce749d8b58c7_40 20000, check_ce749d8b58c7_40 50000, check_ce749d8b58c7_40 50001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第四十一条　违反本条例第十五条规定，架设有关线缆不符合城市容貌标准的，由市容环境卫生行政主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ce749d8b58c7_41 := inBand 100000 1000000
theorem rule_ce749d8b58c7_41 (fen : Nat) :
    check_ce749d8b58c7_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ce749d8b58c7_41 99999, check_ce749d8b58c7_41 100000, check_ce749d8b58c7_41 1000000, check_ce749d8b58c7_41 1000001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第四十二条　违反本条例第十六条规定，闲置用地或者待建用地未设置符合城市容貌标准围挡的，由市容环境卫生行政主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。装饰装修场地未设置符合城市容貌标准围挡的，由市容环境卫生行政主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ce749d8b58c7_42 := inBand 100000 1000000
theorem rule_ce749d8b58c7_42 (fen : Nat) :
    check_ce749d8b58c7_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ce749d8b58c7_42 99999, check_ce749d8b58c7_42 100000, check_ce749d8b58c7_42 1000000, check_ce749d8b58c7_42 1000001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第四十三条　违反本条例第十七条规定，不履行城市照明或者景观灯维护、修缮义务的，由市容环境卫生行政主管部门责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ce749d8b58c7_43 := inBand 20000 100000
theorem rule_ce749d8b58c7_43 (fen : Nat) :
    check_ce749d8b58c7_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ce749d8b58c7_43 19999, check_ce749d8b58c7_43 20000, check_ce749d8b58c7_43 100000, check_ce749d8b58c7_43 100001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第四十四条　违反本条例第十八条第一款规定，经营者超出门窗进行店外经营，在店外堆放、吊挂、展示、晾晒物品，摆放影响市容的物品的，由市容环境卫生行政主管部门责令改正，并可处五十元以上二百元以下罚款。
违反本条例第十八条第二款规定，占用城市道路、人行道和其他公共场所作业或者作业影响周围环境整洁的，由市容环境卫生行政主管部门责令改正，并可处二百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_ce749d8b58c7_44 := inBand 5000 20000
theorem rule_ce749d8b58c7_44 (fen : Nat) :
    check_ce749d8b58c7_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ce749d8b58c7_44 4999, check_ce749d8b58c7_44 5000, check_ce749d8b58c7_44 20000, check_ce749d8b58c7_44 20001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第四十五条　违反本条例第十九条第一款规定，在城市主要街道、重点区域和公共场所擅自设摊经营、兜售物品的，由市容环境卫生行政主管部门责令改正，并可处五十元以上五百元以下罚款。
违反本条例第十九条第二款规定，未经依法批准举办活动或者经依法批准举办活动后影响市容和环境卫生的，由市容环境卫生行政主管部门对个人处二十元以上二百元以下罚款，对单位处五百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ce749d8b58c7_45 := inBand 5000 50000
theorem rule_ce749d8b58c7_45 (fen : Nat) :
    check_ce749d8b58c7_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ce749d8b58c7_45 4999, check_ce749d8b58c7_45 5000, check_ce749d8b58c7_45 50000, check_ce749d8b58c7_45 50001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第四十六条　违反本条例第二十条第一款规定，停放非机动车辆超出停放线或者无序停放的，由市容环境卫生行政主管部门责令改正，并可对非机动车辆所有人或者使用人处二十元以下罚款。
违反本条例第二十条第二款规定，擅自划定停车位或者设置地锁等装置的，由市容环境卫生行政主管部门责令行为人限期改正，并可处一百元以上一千元以下罚款。
违反本条例第二十条第三款规定，无序停放公共租赁自行车或者共享自行车的，使用人在现场的，由市容环境卫生行政主管部门责令改正；拒不改正的，对使用人处二十元以下罚款。经营公共租赁自行车或者共享自行车妨碍市容的，由市容环境卫生行政主管部门责令经营者限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_ce749d8b58c7_46 := inBand 10000 100000
theorem rule_ce749d8b58c7_46 (fen : Nat) :
    check_ce749d8b58c7_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_ce749d8b58c7_46 9999, check_ce749d8b58c7_46 10000, check_ce749d8b58c7_46 100000, check_ce749d8b58c7_46 100001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第四十七条　违反本条例第二十二条规定，在城市主要街道和重点区域建（构）筑物屋顶设置户外广告的，由市容环境卫生行政主管部门责令其限期清理、拆除或者采取其他补救措施，并可处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_ce749d8b58c7_47 := inBand 50000 500000
theorem rule_ce749d8b58c7_47 (fen : Nat) :
    check_ce749d8b58c7_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ce749d8b58c7_47 49999, check_ce749d8b58c7_47 50000, check_ce749d8b58c7_47 500000, check_ce749d8b58c7_47 500001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十条　违反本条例第二十五条第一款规定，任意发布广告，擅自散发宣传资料、悬挂条幅、张贴标语的，由市容环境卫生行政主管部门责令改正，采取补救措施，并可对个人处五十元以上五百元以下罚款，对单位处五百元以上五千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ce749d8b58c7_50 := inBand 5000 50000
theorem rule_ce749d8b58c7_50 (fen : Nat) :
    check_ce749d8b58c7_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ce749d8b58c7_50 4999, check_ce749d8b58c7_50 5000, check_ce749d8b58c7_50 50000, check_ce749d8b58c7_50 50001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十一条　违反本条例第二十九条第一项规定，从机动车内向外抛撒纸钱、鞭炮、垃圾等物品的，由公安机关交通管理部门对乘车人处二十元罚款。
违反本条例第二十九条第二项规定，在城市道路、公共场所、绿地和垃圾收集器内焚烧各种废弃物或者冥器、冥钞的，由市容环境卫生行政主管部门责令改正，处五十元以上五百元以下罚款；在公共场所烧烤食品的，由市容环境卫生行政主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
违反本条例第二十九条第三项、第四项、第五项、第六项规定，在街道上从事家禽家畜屠宰、肉类和水产品加工等活动，将生活垃圾丢进下水道和厕所管道，在道路两旁遗留污泥、枝叶，在公共区域丢弃、堆放大件垃圾的，由市容环境卫生行政主管部门责令改正，处五十元以上五百元以下罚款。
违反本条例第二十九条第七项、第八项、第九项规定，在城市道路上堆放建筑材料、谷物以及其他杂物，乱倒生活垃圾、随地吐痰、便溺等的，由市容环境卫生行政主管部门责令改正，处二十元以上二百元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_ce749d8b58c7_51 := inBand 50000 2000000
theorem rule_ce749d8b58c7_51 (fen : Nat) :
    check_ce749d8b58c7_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_ce749d8b58c7_51 49999, check_ce749d8b58c7_51 50000, check_ce749d8b58c7_51 2000000, check_ce749d8b58c7_51 2000001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十三条　违反本条例第三十二条第二款规定，将餐厨垃圾直接排入排水管网，随意倾倒、抛撒、堆放餐厨垃圾的，由市容环境卫生行政主管部门责令改正，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_ce749d8b58c7_53 := inBand 20000 200000
theorem rule_ce749d8b58c7_53 (fen : Nat) :
    check_ce749d8b58c7_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ce749d8b58c7_53 19999, check_ce749d8b58c7_53 20000, check_ce749d8b58c7_53 200000, check_ce749d8b58c7_53 200001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十四条　违反本条例第三十三条规定，造成化粪池外溢的，由市容环境卫生行政主管部门或者其委托的单位责令其限期清理，并可处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_ce749d8b58c7_54 := inBand 50000 500000
theorem rule_ce749d8b58c7_54 (fen : Nat) :
    check_ce749d8b58c7_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ce749d8b58c7_54 49999, check_ce749d8b58c7_54 50000, check_ce749d8b58c7_54 500000, check_ce749d8b58c7_54 500001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十五条　违反本条例第三十四条规定的，由市容环境卫生行政主管部门责令改正，并按照以下规定进行处罚：
1.  未依法办理建筑垃圾处置核准文件从事建筑垃圾运输、处置的，对运输单位处二千元以上二万元以下罚款；
（二）未随车携带建筑垃圾处置核准文件的，对车辆驾驶员处二百元以下罚款；
（三）未按照核定的路线、时间运输建筑垃圾的，对运输单位处每车次五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ce749d8b58c7_55 := inBand 200000 2000000
theorem rule_ce749d8b58c7_55 (fen : Nat) :
    check_ce749d8b58c7_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ce749d8b58c7_55 199999, check_ce749d8b58c7_55 200000, check_ce749d8b58c7_55 2000000, check_ce749d8b58c7_55 2000001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十六条　违反本条例第三十五条规定，未采取密闭、覆盖措施或者车辆带泥运行，影响市容和环境卫生的，由市容环境卫生行政主管部门责令改正，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_ce749d8b58c7_56 := inBand 20000 200000
theorem rule_ce749d8b58c7_56 (fen : Nat) :
    check_ce749d8b58c7_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ce749d8b58c7_56 19999, check_ce749d8b58c7_56 20000, check_ce749d8b58c7_56 200000, check_ce749d8b58c7_56 200001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十七条　市容环境卫生行政主管部门和其他有关职能部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对依法应当受理的许可申请、投诉、举报不受理，或者不依法处理的；
（二）对依法应当予以制止或者处罚的违法行为不予制止、处罚，或者不依法处理的；
（三）包庇、纵容违法行为人，或者泄露执法秘密的；
（四）有其他滥用职权、玩忽职守或者徇私舞弊行为的。
任一情形 · 「市容环境卫生行政主管部门和其他有关职能部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_ce749d8b58c7_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ce749d8b58c7_57 (x1 x2 x3 x4 : Bool) :
    check_ce749d8b58c7_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ce749d8b58c7_57, and_assoc]
example : (check_ce749d8b58c7_57 false false false false, check_ce749d8b58c7_57 false false false true, check_ce749d8b58c7_57 true false false false) =
    (false, true, true) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十八条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_ce749d8b58c7_58 := reached 20180101
theorem rule_ce749d8b58c7_58 (d : Nat) (h : check_ce749d8b58c7_58 d) (later : Nat) (le : d ≤ later) :
    check_ce749d8b58c7_58 later := reached_later h le
example : ¬ check_ce749d8b58c7_58 20171231 ∧ check_ce749d8b58c7_58 20180101 := by
  unfold check_ce749d8b58c7_58 reached
  decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文
第二十四条　因自然灾害或者突发事件等不可抗力致使树木危及人身财产和管线等公共设施安全时，有关单位和个人可以先行修剪、扶正或者砍伐树木。砍伐树木的，应当在五个工作日内报告城市绿化行政主管部门或者管理养护责任人。
因树木生长严重损坏城市道路或者严重妨碍车辆、行人交通安全的，管理养护责任人应当及时迁移。
工作日数余量 · 「五个工作日内」
-/
def check_745aa61d92a0_24 := remaining .workday 5
theorem rule_745aa61d92a0_24 (used : Nat) :
    (∃ r : Int, check_745aa61d92a0_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_745aa61d92a0_24 .workday 4, check_745aa61d92a0_24 .workday 5, check_745aa61d92a0_24 .workday 6, check_745aa61d92a0_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文
第二十六条　禁止下列损害城市绿化的行为：
（一）攀折、刻划树木，擅自采摘花果，践踏地被植物、剥损树皮、破坏植物根系等；
（二）借树木作为支撑物或者固定物，在树上拉线挂物、拴系牲畜、倚靠重物、围圈搭盖、架设电线电缆；
（三）擅自在城市绿地内铺设硬化地面、摆摊设点、停放车辆；
（四）在城市绿地内挖沙取土、造坟修墓、打砖、种菜、用火、烧烤、堆放物料，倾倒污水、垃圾、渣土，设置商业广告等；
（五）损坏树木支架、护栏、给排水等绿化设施；
（六）法律法规禁止的其他行为。
禁止行为 · 「禁止下列损害城市绿化的行为：」
-/
def check_745aa61d92a0_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_745aa61d92a0_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_745aa61d92a0_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_745aa61d92a0_26, and_assoc]
example : (check_745aa61d92a0_26 false false false false false false, check_745aa61d92a0_26 false false false false false true, check_745aa61d92a0_26 true false false false false false) =
    (false, true, true) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文
第三十三条　违反本条例第十九条第一款、第二款规定，擅自占用城市绿地或者超过批准面积占用城市绿地的，由城市绿化行政主管部门责令限期改正、恢复原状，按照占用绿地面积每平方米每日三十元以上一百五十元以下计算处以罚款；造成损失的，应当承担赔偿责任。
违反本条例第十九条第三款规定，临时占用城市绿地施工期间不按规定在施工现场设立施工标牌、围挡等安全设施的，由城市绿化行政主管部门责令限期改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_745aa61d92a0_33 := inBand 50000 200000
theorem rule_745aa61d92a0_33 (fen : Nat) :
    check_745aa61d92a0_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_745aa61d92a0_33 49999, check_745aa61d92a0_33 50000, check_745aa61d92a0_33 200000, check_745aa61d92a0_33 200001) =
    (false, true, true, false) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文
第三十五条　违反本条例第二十一条第一款规定，擅自砍伐树木的，由城市绿化行政主管部门责令停止侵害，处每株五百元以上五千元以下罚款。造成损失的，依法承担赔偿责任。应当给予治安处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_745aa61d92a0_35 := inBand 50000 500000
theorem rule_745aa61d92a0_35 (fen : Nat) :
    check_745aa61d92a0_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_745aa61d92a0_35 49999, check_745aa61d92a0_35 50000, check_745aa61d92a0_35 500000, check_745aa61d92a0_35 500001) =
    (false, true, true, false) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文
第三十六条　违反本条例第二十三条第一款规定，截除树木主干、去除树冠的，由城市绿化行政主管部门责令停止侵害，处每株二百元以上二千元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_745aa61d92a0_36 := inBand 20000 200000
theorem rule_745aa61d92a0_36 (fen : Nat) :
    check_745aa61d92a0_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_745aa61d92a0_36 19999, check_745aa61d92a0_36 20000, check_745aa61d92a0_36 200000, check_745aa61d92a0_36 200001) =
    (false, true, true, false) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文
第三十九条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_745aa61d92a0_39 := reached 20210701
theorem rule_745aa61d92a0_39 (d : Nat) (h : check_745aa61d92a0_39 d) (later : Nat) (le : d ≤ later) :
    check_745aa61d92a0_39 later := reached_later h le
example : ¬ check_745aa61d92a0_39 20210630 ∧ check_745aa61d92a0_39 20210701 := by
  unfold check_745aa61d92a0_39 reached
  decide

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文
第二十五条　实施政务服务“好差评”制度。“好差评”覆盖全部政务服务事项、评价对象和服务渠道。评价结果应当在政务服务场所和一体化在线政务服务平台公开。
市、县（市、区）人民政府及其政务服务部门应当建立差评调查核实、督促整改和反馈机制。对实名差评事项，政务服务部门应当在一个工作日内回访核实。对于情况清楚、诉求合理的事项，立即整改；对于情况复杂、一时难以解决的事项，限期整改，必要时，由督查部门督促整改。整改情况及时向申请人反馈。
政务服务监督管理部门应当对实名差评整改情况进行跟踪回访、监督检查。
工作日数余量 · 「一个工作日内」
-/
def check_52a04dfa5f88_25 := remaining .workday 1
theorem rule_52a04dfa5f88_25 (used : Nat) :
    (∃ r : Int, check_52a04dfa5f88_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_52a04dfa5f88_25 .workday 0, check_52a04dfa5f88_25 .workday 1, check_52a04dfa5f88_25 .workday 2, check_52a04dfa5f88_25 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文
第二十八条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_52a04dfa5f88_28 := reached 20260701
theorem rule_52a04dfa5f88_28 (d : Nat) (h : check_52a04dfa5f88_28 d) (later : Nat) (le : d ≤ later) :
    check_52a04dfa5f88_28 later := reached_later h le
example : ¬ check_52a04dfa5f88_28 20260630 ∧ check_52a04dfa5f88_28 20260701 := by
  unfold check_52a04dfa5f88_28 reached
  decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第三十七条　违反本条例第十二条规定，旅行社未按要求通过旅游信息平台填报或者补充填报旅游电子行程单，或者旅行社为其他单位或者个人代为填报旅游电子行程单、填报虚假信息、伪造旅游电子行程单的，由旅游主管部门责令改正，处五千元以上五万元以下罚款；情节严重的，并可以责令停业整顿一个月至三个月。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_21f5f5333ce7_37 := inBand 500000 5000000
theorem rule_21f5f5333ce7_37 (fen : Nat) :
    check_21f5f5333ce7_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_21f5f5333ce7_37 499999, check_21f5f5333ce7_37 500000, check_21f5f5333ce7_37 5000000, check_21f5f5333ce7_37 5000001) =
    (false, true, true, false) := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第三十八条　违反本条例第十三条第二款规定，景区景点为未填报旅游电子行程单的旅游团队提供团队优惠价格的，由旅游主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，并可以责令停业整顿一个月至三个月。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_21f5f5333ce7_38 := inBand 300000 3000000
theorem rule_21f5f5333ce7_38 (fen : Nat) :
    check_21f5f5333ce7_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_21f5f5333ce7_38 299999, check_21f5f5333ce7_38 300000, check_21f5f5333ce7_38 3000000, check_21f5f5333ce7_38 3000001) =
    (false, true, true, false) := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第三十九条　违反本条例第十七条规定，按照下列规定处罚：
（一）违反第一项规定，旅行社在停业整顿期间继续招徕旅游者、签订旅游合同、提供地接服务的，由旅游主管部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下的罚款；对有关责任人处二千元以上二万元以下罚款；
（二）违反第二项规定，旅游经营者对旅游主管部门的监督检查不配合、隐瞒有关情况、故意提供虚假材料或者拒绝提供反映其活动情况的真实材料的，由旅游主管部门责令改正，处五千元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_21f5f5333ce7_39 := inBand 1000000 10000000
theorem rule_21f5f5333ce7_39 (fen : Nat) :
    check_21f5f5333ce7_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_21f5f5333ce7_39 999999, check_21f5f5333ce7_39 1000000, check_21f5f5333ce7_39 10000000, check_21f5f5333ce7_39 10000001) =
    (false, true, true, false) := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第四十条　违反本条例第二十条、第二十一条规定，旅行社安排购物活动或者增加另行付费旅游项目不与全体旅游者签订书面合同，或者签订的书面合同载明内容不符合规定的，由旅游主管部门责令改正，处二万元以上十万元以下罚款；情节严重的，并可以责令停业整顿一个月至三个月。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_21f5f5333ce7_40 := inBand 2000000 10000000
theorem rule_21f5f5333ce7_40 (fen : Nat) :
    check_21f5f5333ce7_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_21f5f5333ce7_40 1999999, check_21f5f5333ce7_40 2000000, check_21f5f5333ce7_40 10000000, check_21f5f5333ce7_40 10000001) =
    (false, true, true, false) := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第四十二条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_21f5f5333ce7_42 := reached 20251201
theorem rule_21f5f5333ce7_42 (d : Nat) (h : check_21f5f5333ce7_42 d) (later : Nat) (le : d ≤ later) :
    check_21f5f5333ce7_42 later := reached_later h le
example : ¬ check_21f5f5333ce7_42 20251130 ∧ check_21f5f5333ce7_42 20251201 := by
  unfold check_21f5f5333ce7_42 reached
  decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文
第二十五条　违反本条例第十条规定，从事城市公交、道路运输、船舶运输、环卫、邮政、快递、出租车以及非道路移动机械经营业务的企业事业单位和其他生产经营者，本单位注册车辆、船舶和非道路移动机械在一个自然年内经排放检验不合格的数量超过登记数量百分之十的，或者同一车辆、船舶和非道路移动机械经排放检验不合格超过三次以上的,由生态环境主管部门对其负责人处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8c644459e7ab_25 := inBand 100000 500000
theorem rule_8c644459e7ab_25 (fen : Nat) :
    check_8c644459e7ab_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8c644459e7ab_25 99999, check_8c644459e7ab_25 100000, check_8c644459e7ab_25 500000, check_8c644459e7ab_25 500001) =
    (false, true, true, false) := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文
第二十六条　机动车排放检验机构违反本条例第十三条第一款规定，有所列行为之一的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下罚款；情节严重的，由负责资质认定的部门取消检验资格。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_8c644459e7ab_26 := inBand 10000000 50000000
theorem rule_8c644459e7ab_26 (fen : Nat) :
    check_8c644459e7ab_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8c644459e7ab_26 9999999, check_8c644459e7ab_26 10000000, check_8c644459e7ab_26 50000000, check_8c644459e7ab_26 50000001) =
    (false, true, true, false) := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文
第二十七条　违反本条例第十七条第一款规定，使用未申报编码登记的非道路移动机械的，由生态环境主管部门责令所有人或者使用人限期改正，逾期不改正的，每台处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_8c644459e7ab_27 := inBand 50000 100000
theorem rule_8c644459e7ab_27 (fen : Nat) :
    check_8c644459e7ab_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_8c644459e7ab_27 49999, check_8c644459e7ab_27 50000, check_8c644459e7ab_27 100000, check_8c644459e7ab_27 100001) =
    (false, true, true, false) := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文
第二十八条　违反本条例第十九条第一款，非道路移动机械排放检验机构未与生态环境主管部门联网，开展检验业务的，由生态环境主管部门责令限期改正,处一万元以上五万元以下罚款。
违反本条例第十九条第二款，伪造非道路移动机械排放检验结果或者出具虚假排放检验报告的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，由负责资质认定的部门取消检验资格。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8c644459e7ab_28 := inBand 1000000 5000000
theorem rule_8c644459e7ab_28 (fen : Nat) :
    check_8c644459e7ab_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8c644459e7ab_28 999999, check_8c644459e7ab_28 1000000, check_8c644459e7ab_28 5000000, check_8c644459e7ab_28 5000001) =
    (false, true, true, false) := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文
第三十一条　违反本条例第二十二条第一款规定，在禁止区域内使用高排放非道路移动机械的，由生态环境主管部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8c644459e7ab_31 := inBand 100000 500000
theorem rule_8c644459e7ab_31 (fen : Nat) :
    check_8c644459e7ab_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8c644459e7ab_31 99999, check_8c644459e7ab_31 100000, check_8c644459e7ab_31 500000, check_8c644459e7ab_31 500001) =
    (false, true, true, false) := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文
第三十三条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_8c644459e7ab_33 := reached 20201201
theorem rule_8c644459e7ab_33 (d : Nat) (h : check_8c644459e7ab_33 d) (later : Nat) (le : d ≤ later) :
    check_8c644459e7ab_33 later := reached_later h le
example : ¬ check_8c644459e7ab_33 20201130 ∧ check_8c644459e7ab_33 20201201 := by
  unfold check_8c644459e7ab_33 reached
  decide

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文
第十八条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_a67b02c10b18_18 := reached 20250701
theorem rule_a67b02c10b18_18 (d : Nat) (h : check_a67b02c10b18_18 d) (later : Nat) (le : d ≤ later) :
    check_a67b02c10b18_18 later := reached_later h le
example : ¬ check_a67b02c10b18_18 20250630 ∧ check_a67b02c10b18_18 20250701 := by
  unfold check_a67b02c10b18_18 reached
  decide

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文
第十一条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_72284afa040c_11 := reached 20250101
theorem rule_72284afa040c_11 (d : Nat) (h : check_72284afa040c_11 d) (later : Nat) (le : d ≤ later) :
    check_72284afa040c_11 later := reached_later h le
example : ¬ check_72284afa040c_11 20241231 ∧ check_72284afa040c_11 20250101 := by
  unfold check_72284afa040c_11 reached
  decide

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文
第二十六条　违反本条例第十二条规定，未经漓江风景名胜区管理机构审核，设置、张贴商业广告，举办大型游乐、演艺等活动，改变水资源、水环境自然状态，利用岩溶石山开展蹦极、攀岩等活动，或者开展其他影响生态和景观活动的，由漓江风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_fdd725fcc9f1_26 := inBand 5000000 10000000
theorem rule_fdd725fcc9f1_26 (fen : Nat) :
    check_fdd725fcc9f1_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fdd725fcc9f1_26 4999999, check_fdd725fcc9f1_26 5000000, check_fdd725fcc9f1_26 10000000, check_fdd725fcc9f1_26 10000001) =
    (false, true, true, false) := by decide

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文
第二十七条　违反本条例第十三条规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源、地形地貌、名胜古迹、地质遗迹造成破坏的，由漓江风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，由漓江风景名胜区管理机构责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_fdd725fcc9f1_27 := inBand 2000000 10000000
theorem rule_fdd725fcc9f1_27 (fen : Nat) :
    check_fdd725fcc9f1_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fdd725fcc9f1_27 1999999, check_fdd725fcc9f1_27 2000000, check_fdd725fcc9f1_27 10000000, check_fdd725fcc9f1_27 10000001) =
    (false, true, true, false) := by decide

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文
第二十八条　违反本条例第十四条第二项规定，在漓江干流两岸五百米范围内露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由县级人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款；露天焚烧秸秆、树枝叶、枯草等产生烟尘污染的农林废弃物的，由县级人民政府确定的监督管理部门责令改正，并可以处五百元以上二千元以下罚款。
违反本条例第十四条第三项规定，在漓江干流水域进行船舶拆解作业的，由海事管理机构责令限期改正，并处一万元以上十万元以下罚款。
违反本条例第十四条第四项规定，在漓江干流水域泊靠以居住为目的的生活船舶或者排筏的，由漓江风景名胜区管理机构责令限期改正，逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_fdd725fcc9f1_28 := inBand 20000 200000
theorem rule_fdd725fcc9f1_28 (fen : Nat) :
    check_fdd725fcc9f1_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_fdd725fcc9f1_28 19999, check_fdd725fcc9f1_28 20000, check_fdd725fcc9f1_28 200000, check_fdd725fcc9f1_28 200001) =
    (false, true, true, false) := by decide

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文
第三十条　违反本条例第二十二条规定，在漓江风景名胜区内驾驶未经漓江风景名胜区管理机构登记的排筏从事水上游览经营活动的，由漓江风景名胜区管理机构责令停止经营，拒不停止的，扣押排筏，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_fdd725fcc9f1_30 := inBand 100000 1000000
theorem rule_fdd725fcc9f1_30 (fen : Nat) :
    check_fdd725fcc9f1_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_fdd725fcc9f1_30 99999, check_fdd725fcc9f1_30 100000, check_fdd725fcc9f1_30 1000000, check_fdd725fcc9f1_30 1000001) =
    (false, true, true, false) := by decide

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文
第三十一条　违反本条例第二十三条规定，游览排筏不按规定路线、时间和停靠点游览、停靠的，由漓江风景名胜区管理机构责令驾驶员停止违法行为，拒不停止的，扣押排筏，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_fdd725fcc9f1_31 := inBand 20000 200000
theorem rule_fdd725fcc9f1_31 (fen : Nat) :
    check_fdd725fcc9f1_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_fdd725fcc9f1_31 19999, check_fdd725fcc9f1_31 20000, check_fdd725fcc9f1_31 200000, check_fdd725fcc9f1_31 200001) =
    (false, true, true, false) := by decide

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文
第三十二条　违反本条例第二十四条规定，在漓江风景名胜区水域驾乘排筏游览时，驾驶员和乘客未规范穿戴救生衣，驾驶两张以上排筏捆绑游览，在封航期游览，强行追越、横越在航的船舶、排筏，饮酒后驾驶，或者有其他影响游览安全的情形，在通航水域的由海事管理机构责令驾驶员停止违法行为，处二百元以上二千元以下罚款；在非通航水域的由漓江风景名胜区管理机构责令驾驶员停止违法行为，处一百元以上一千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_fdd725fcc9f1_32 := inBand 20000 200000
theorem rule_fdd725fcc9f1_32 (fen : Nat) :
    check_fdd725fcc9f1_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_fdd725fcc9f1_32 19999, check_fdd725fcc9f1_32 20000, check_fdd725fcc9f1_32 200000, check_fdd725fcc9f1_32 200001) =
    (false, true, true, false) := by decide

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文
第三十四条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_fdd725fcc9f1_34 := reached 20200801
theorem rule_fdd725fcc9f1_34 (d : Nat) (h : check_fdd725fcc9f1_34 d) (later : Nat) (le : d ≤ later) :
    check_fdd725fcc9f1_34 later := reached_later h le
example : ¬ check_fdd725fcc9f1_34 20200731 ∧ check_fdd725fcc9f1_34 20200801 := by
  unfold check_fdd725fcc9f1_34 reached
  decide

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文
第十七条　在灵渠水利工程文物本体不得有下列行为：
（一）在大天平坝、小天平坝上新建码头或者在坝顶通行机动车辆；
（二）在铧嘴上擅自新建码头或者从事与文物保护无关的建设活动；
（三）在南渠、北渠上擅自修建跨渠通行桥梁、新开引水口、筑坝、建设取水泵站或者从事与渠、堤岸保护无关的其他建设活动；
（四）撬取、毁坏陡门、堰坝、堤岸、桥梁、水涵构件，以及在其周边从事取土等破坏自然风貌的活动；
（五）其他损害灵渠本体的行为。
禁止行为 · 「在灵渠水利工程文物本体不得有下列行为：」
-/
def check_7d08e748f54f_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7d08e748f54f_17 (x1 x2 x3 x4 x5 : Bool) :
    check_7d08e748f54f_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7d08e748f54f_17, and_assoc]
example : (check_7d08e748f54f_17 false false false false false, check_7d08e748f54f_17 false false false false true, check_7d08e748f54f_17 true false false false false) =
    (false, true, true) := by decide

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文
第十八条　在灵渠伴生历史文化遗存，不得有下列行为：
（一）在秦城遗址上修路，搭建建筑物、构筑物和开道、取土、挖沙、深耕、种植、建坟以及养殖等；
（二）在石马坪古墓群修建与文物保护无关的建筑物、构筑物，以及在石马坪古墓群封土堆上取土、种植、建坟等；
（三）涂绘、刻画、损毁石刻以及在飞来石上新刻、补刻作品；
（四）其他损害灵渠伴生历史文化遗存的行为。
禁止行为 · 「在灵渠伴生历史文化遗存，不得有下列行为：」
-/
def check_7d08e748f54f_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7d08e748f54f_18 (x1 x2 x3 x4 : Bool) :
    check_7d08e748f54f_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7d08e748f54f_18, and_assoc]
example : (check_7d08e748f54f_18 false false false false, check_7d08e748f54f_18 false false false true, check_7d08e748f54f_18 true false false false) =
    (false, true, true) := by decide

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文
第二十二条　在灵渠保护范围水域内不得有下列行为：
（一）排放工业污水、含病原体的污水等污染物；
（二）倾倒矿渣、有毒有害物质、垃圾、农业生产投入品废弃物，丢弃动物尸体；
（三）在灵渠南渠、北渠、分水塘、湘江故道等水体炸鱼、电鱼、毒鱼，以及从事网箱养鱼、畜禽养殖等危害灵渠安全的活动；
（四）在灵渠南渠、北渠渠道内洗刷机动车辆、农业机械；
（五）擅自围垦；
（六）其他危害灵渠安全的行为。
禁止行为 · 「在灵渠保护范围水域内不得有下列行为：」
-/
def check_7d08e748f54f_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7d08e748f54f_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7d08e748f54f_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7d08e748f54f_22, and_assoc]
example : (check_7d08e748f54f_22 false false false false false false, check_7d08e748f54f_22 false false false false false true, check_7d08e748f54f_22 true false false false false false) =
    (false, true, true) := by decide

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文
第三十六条　违反本条例第二十二条第三项规定，在灵渠南渠、北渠、分水塘、湘江故道等水体炸鱼、电鱼、毒鱼的，由渔业行政主管部门没收渔获物和违法所得，并处二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例第二十二条第三项规定，从事网箱养鱼的，由农业农村行政主管部门责令停止违法行为；拒不停止违法行为的，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款。
违反本条例第二十二条第三项规定，养殖专业户从事禽畜养殖的，由乡（镇）人民政府或者其委托的综合执法机构责令停止违法行为；拒不停止违法行为的，处三千元以上三万元以下的罚款，报经有批准权的人民政府批准责令拆除或者关闭。
违反本条例第二十二条第四项规定在灵渠南渠、北渠渠道内洗刷机动车辆、农业机械的，由灵渠保护管理机构责令停止违法行为；拒不停止违法行为的，处二十元以上二百元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_7d08e748f54f_36 := inBand 200000 1000000
theorem rule_7d08e748f54f_36 (fen : Nat) :
    check_7d08e748f54f_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7d08e748f54f_36 199999, check_7d08e748f54f_36 200000, check_7d08e748f54f_36 1000000, check_7d08e748f54f_36 1000001) =
    (false, true, true, false) := by decide

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文
第三十条　禁止对石刻本体实施下列行为：
（一）刻划、涂污、损毁石刻；
（二）新刻造像、符号及文字；
（三）擅自拓印石刻；
（四）其他损坏石刻本体的行为。
禁止行为 · 「禁止对石刻本体实施下列行为：」
-/
def check_3054a57c1cae_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3054a57c1cae_30 (x1 x2 x3 x4 : Bool) :
    check_3054a57c1cae_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3054a57c1cae_30, and_assoc]
example : (check_3054a57c1cae_30 false false false false, check_3054a57c1cae_30 false false false true, check_3054a57c1cae_30 true false false false) =
    (false, true, true) := by decide

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文
第四十条　石刻所在地的景点、景区、公园、人防设施的管理机构，违反本条例第十四条第一款规定，未履行保护职责致使石刻被涂污、破坏、毁损的，由石刻所在地的市、县级人民政府文物行政主管部门予以处罚，情节轻微的，给予警告，可以并处五千元以下罚款；情节较重的，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3054a57c1cae_40 := inBand 500000 2000000
theorem rule_3054a57c1cae_40 (fen : Nat) :
    check_3054a57c1cae_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3054a57c1cae_40 499999, check_3054a57c1cae_40 500000, check_3054a57c1cae_40 2000000, check_3054a57c1cae_40 2000001) =
    (false, true, true, false) := by decide

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文
第四十一条　对石刻本体实施下列行为之一的，由石刻所在地的市、县级人民政府文物行政主管部门按照下列规定给予处罚，对石刻造成损坏的，责令赔偿损失：
（一）违反本条例第三十条第一、二、四项规定，对石刻本体刻划、涂污、损毁、新刻或者进行其他损坏行为的，情节轻微的，给予警告，并处二百元以下罚款；情节较重的，处二百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款；
（二）违反本条例第三十条第三项规定，擅自进行石刻拓印的，给予警告，并处五百元以上一千元以下罚款，没收拓片及拓印工具。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3054a57c1cae_41 := inBand 20000 200000
theorem rule_3054a57c1cae_41 (fen : Nat) :
    check_3054a57c1cae_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3054a57c1cae_41 19999, check_3054a57c1cae_41 20000, check_3054a57c1cae_41 200000, check_3054a57c1cae_41 200001) =
    (false, true, true, false) := by decide

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文
第四十二条　有下列行为之一的，由石刻所在地的市、县级人民政府文物行政主管部门按照下列规定给予处罚：
（一）违反本条例第三十一条第一、二、三项规定，在保护范围内毁坏林木、葬坟、建窑、开矿、取土、取水、开山、采石、采砂或者修建破坏石刻历史文化风貌的建筑物、构筑物以及其他设施的，责令改正，可以处一万元以上五万元以下罚款;
（二）违反本条例第三十一条第四项规定，在保护范围内擅自新刻造像、符号及文字的，责令改正，可以处一万元以上五万元以下罚款;
（三）违反本条例第三十一条第六、七、八、九、十、十一项规定，在保护范围内实施倾倒、堆放垃圾等危害石刻安全或者环境行为的，责令改正，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3054a57c1cae_42 := inBand 20000 200000
theorem rule_3054a57c1cae_42 (fen : Nat) :
    check_3054a57c1cae_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3054a57c1cae_42 19999, check_3054a57c1cae_42 20000, check_3054a57c1cae_42 200000, check_3054a57c1cae_42 200001) =
    (false, true, true, false) := by decide

/- 《桂林市禁止乱挖滥采砂石土矿产资源规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3
原文
第八条　本规定自2023年12月1日起施行。
施行日 · 「本规定自2023年12月1日起施行。」
-/
def check_0e38b0e07293_8 := reached 20231201
theorem rule_0e38b0e07293_8 (d : Nat) (h : check_0e38b0e07293_8 d) (later : Nat) (le : d ≤ later) :
    check_0e38b0e07293_8 later := reached_later h le
example : ¬ check_0e38b0e07293_8 20231130 ∧ check_0e38b0e07293_8 20231201 := by
  unfold check_0e38b0e07293_8 reached
  decide

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文
第二十条　本规定自2023年12月1日起施行。
施行日 · 「本规定自2023年12月1日起施行。」
-/
def check_dc4a1faa0598_20 := reached 20231201
theorem rule_dc4a1faa0598_20 (d : Nat) (h : check_dc4a1faa0598_20 d) (later : Nat) (le : d ≤ later) :
    check_dc4a1faa0598_20 later := reached_later h le
example : ¬ check_dc4a1faa0598_20 20231130 ∧ check_dc4a1faa0598_20 20231201 := by
  unfold check_dc4a1faa0598_20 reached
  decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第十二条　有下列情形之一的，可以认定为尚可采取改正措施消除对规划实施影响的违法建设，城乡规划主管部门应当责令采取改正措施，并依法作出处罚：
（一）取得建设工程规划许可证或者乡村建设规划许可证，但未按照许可证的要求进行建设，在限期内采取改正措施能够符合规划许可证要求的；
（二）未取得建设工程规划许可证或者乡村建设规划许可证即开工建设，但建设工程设计方案已经城乡规划主管部门依法审定，建设内容符合或者采取改正措施后符合经审定的建设工程设计方案要求的；
（三）未取得建设工程规划许可证或者乡村建设规划许可证，且建设工程设计方案未经城乡规划主管部门依法审定，但建设内容符合用地规划、控制性详细规划、修建性详细规划要求且不影响公共利益和他人合法权益的。
任一情形 · 「有下列情形之一的，可以认定为尚可采取改正措施消除对规划实施影响的违法建设，城乡规划主管部门应当责令采取改正措施，并依法作出处罚：」
-/
def check_7dd1fb7a5705_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7dd1fb7a5705_12 (x1 x2 x3 : Bool) :
    check_7dd1fb7a5705_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7dd1fb7a5705_12, and_assoc]
example : (check_7dd1fb7a5705_12 false false false, check_7dd1fb7a5705_12 false false true, check_7dd1fb7a5705_12 true false false) =
    (false, true, true) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第十三条　有下列情形之一的，城乡规划主管部门应当认定为无法采取改正措施消除对规划实施影响的违法建设：
（一）未依法取得建设工程规划许可证，且不符合控制性详细规划的强制性内容或者超过规划条件的；
（二）超过建设工程规划许可证确定的建筑面积（计算容积率部分）或者建筑高度，且超出合理误差的建设部分；
（三）存在建筑安全隐患、影响相邻建筑安全，或者导致相邻建筑的通风、采光、日照无法满足国家和地方有关强制性标准的；
（四）在已竣工验收的建筑上擅自扩建、搭建，或者利用建设工程擅自新建、扩建的；
（五）侵占城镇道路、消防通道、防洪安全、广场、公共绿地等公共设施、公共场所用地的；
（六）其他无法采取改正措施消除对规划实施影响的。
任一情形 · 「有下列情形之一的，城乡规划主管部门应当认定为无法采取改正措施消除对规划实施影响的违法建设：」
-/
def check_7dd1fb7a5705_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7dd1fb7a5705_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7dd1fb7a5705_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7dd1fb7a5705_13, and_assoc]
example : (check_7dd1fb7a5705_13 false false false false false false, check_7dd1fb7a5705_13 false false false false false true, check_7dd1fb7a5705_13 true false false false false false) =
    (false, true, true) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第十六条　实施强制拆除前，应当责令当事人限期自行搬出违法建设内的物品。当事人逾期不搬出物品的，应当通知当事人同时邀请基层组织代表或者公证机关到场见证，对相关物品进行登记，并将物品和清单当场交付当事人。当事人拒不领取的，通知其十日内到指定地点领取搬出的物品。逾期不领取的，实施强制拆除的机关应当在十个工作日内移交同级人民政府指定的部门依照有关规定进行处置。鲜活物品和其他不易保管的物品，可先行拍卖或者变卖。
工作日数余量 · 「十个工作日内」
-/
def check_7dd1fb7a5705_16 := remaining .workday 10
theorem rule_7dd1fb7a5705_16 (used : Nat) :
    (∃ r : Int, check_7dd1fb7a5705_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_7dd1fb7a5705_16 .workday 9, check_7dd1fb7a5705_16 .workday 10, check_7dd1fb7a5705_16 .workday 11, check_7dd1fb7a5705_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第十七条　各级人民政府、城乡规划主管部门以及其他有关行政主管部门有下列情形之一的，责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行违法建设防控和查处联动职责的，为违法建设办理相关证照以及其他建设、使用手续的；或者在强制拆除违法建设时，拒不提供协助、配合的；
（二）未按照要求及时提供相关违法建设防控和查处共享信息的；
（三）日常巡查责任单位不履行日常巡查职责，未及时发现违法建设或者发现后不报告、不制止的；
（四）有关行政主管部门以及乡（镇）人民政府发现违法建设或者接到疑似违法建设报告，不登记、不依法及时核查处理的；
（五）存在其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「各级人民政府、城乡规划主管部门以及其他有关行政主管部门有下列情形之一的，责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_7dd1fb7a5705_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7dd1fb7a5705_17 (x1 x2 x3 x4 x5 : Bool) :
    check_7dd1fb7a5705_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7dd1fb7a5705_17, and_assoc]
example : (check_7dd1fb7a5705_17 false false false false false, check_7dd1fb7a5705_17 false false false false true, check_7dd1fb7a5705_17 true false false false false) =
    (false, true, true) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第二十条　违反本条例第八条第二项、第三项规定，为没有规划许可证件或者不动产登记证明的建筑物、构筑物提供自来水、电力、燃气、电信、有线电视等服务或者转接服务的，由城乡规划主管部门责令改正，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_7dd1fb7a5705_20 := inBand 500000 3000000
theorem rule_7dd1fb7a5705_20 (fen : Nat) :
    check_7dd1fb7a5705_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_7dd1fb7a5705_20 499999, check_7dd1fb7a5705_20 500000, check_7dd1fb7a5705_20 3000000, check_7dd1fb7a5705_20 3000001) =
    (false, true, true, false) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第二十一条　违反本条例第八条第四项规定，自用或者向他人提供没有规划许可证件或者不动产登记证明的建筑物、构筑物作为生产经营场所的，由城乡规划主管部门责令改正，没收违法所得，并处三千元以上一万元以下罚款；承租人明知是没有规划许可证件或者不动产登记证明的建筑物、构筑物而使用该场所作为生产经营场所的，责令改正，没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_7dd1fb7a5705_21 := inBand 300000 1000000
theorem rule_7dd1fb7a5705_21 (fen : Nat) :
    check_7dd1fb7a5705_21 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_7dd1fb7a5705_21 299999, check_7dd1fb7a5705_21 300000, check_7dd1fb7a5705_21 1000000, check_7dd1fb7a5705_21 1000001) =
    (false, true, true, false) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第二十三条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_7dd1fb7a5705_23 := reached 20200601
theorem rule_7dd1fb7a5705_23 (d : Nat) (h : check_7dd1fb7a5705_23 d) (later : Nat) (le : d ≤ later) :
    check_7dd1fb7a5705_23 later := reached_later h le
example : ¬ check_7dd1fb7a5705_23 20200531 ∧ check_7dd1fb7a5705_23 20200601 := by
  unfold check_7dd1fb7a5705_23 reached
  decide

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文
第十六条　违反本条例第五条、第六条、第七条第一款规定，在禁止燃放烟花爆竹的时间、区域或者地点燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
违反本条例第七条第二款规定，在禁止燃放烟花爆竹的区域或者地点，未经许可举办焰火晚会以及其他大型焰火燃放活动，或者燃放作业单位和工作人员违反燃放安全规程、燃放作业方案进行燃放的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_a10ba7c18188_16 := inBand 10000 50000
theorem rule_a10ba7c18188_16 (fen : Nat) :
    check_a10ba7c18188_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_a10ba7c18188_16 9999, check_a10ba7c18188_16 10000, check_a10ba7c18188_16 50000, check_a10ba7c18188_16 50001) =
    (false, true, true, false) := by decide

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文
第十七条　违反本条例第八条第一款规定，在禁止燃放烟花爆竹的区域或者地点销售烟花爆竹的，由应急管理部门责令停止销售活动，处二万元以上十万元以下罚款，并没收销售物品及违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a10ba7c18188_17 := inBand 2000000 10000000
theorem rule_a10ba7c18188_17 (fen : Nat) :
    check_a10ba7c18188_17 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a10ba7c18188_17 1999999, check_a10ba7c18188_17 2000000, check_a10ba7c18188_17 10000000, check_a10ba7c18188_17 10000001) =
    (false, true, true, false) := by decide

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文
第十九条　违反本条例第十四条规定，在禁止燃放烟花爆竹区域或者地点的旅馆、饭店、影剧院、娱乐场、运动场、展览馆等社会公众活动场所的经营管理者，未履行劝阻或者报告义务，并发生燃放烟花爆竹行为的，由公安机关对经营管理者处一百元以上三百元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_a10ba7c18188_19 := inBand 10000 30000
theorem rule_a10ba7c18188_19 (fen : Nat) :
    check_a10ba7c18188_19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_a10ba7c18188_19 9999, check_a10ba7c18188_19 10000, check_a10ba7c18188_19 30000, check_a10ba7c18188_19 30001) =
    (false, true, true, false) := by decide

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文
第十条　在青狮潭水库饮用水水源保护区内，除相关法律法规规定的禁止行为外，还禁止下列行为：
（一）在饮用水水源一级保护区内驶入、停靠与水质监测和保护、防汛、抢险救灾或者水利工程管理无关的船舶、快艇、橡皮艇、冲锋舟、排筏等水上交通运输工具；
（二）在饮用水水源一级保护区内捕捞；
（三）在饮用水水源二级保护区内使用放网或者建造渔床、"迷魂阵"等切断鱼、虾、蟹洄游通道的方式进行捕捞；
（四）在饮用水水源二级保护区内擅自使用灯光诱捕、拖网等方法进行捕捞；
（五）在水库消落区种植农作物；
（六）在水库消落区驶入车辆、烧烤、野炊、露营。
禁止行为 · 「在青狮潭水库饮用水水源保护区内，除相关法律法规规定的禁止行为外，还禁止下列行为：」
-/
def check_d6a1c16629ae_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d6a1c16629ae_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d6a1c16629ae_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d6a1c16629ae_10, and_assoc]
example : (check_d6a1c16629ae_10 false false false false false false, check_d6a1c16629ae_10 false false false false false true, check_d6a1c16629ae_10 true false false false false false) =
    (false, true, true) := by decide

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文
第十八条　本规定自2023年1月1日起施行。
施行日 · 「本规定自2023年1月1日起施行。」
-/
def check_d6a1c16629ae_18 := reached 20230101
theorem rule_d6a1c16629ae_18 (d : Nat) (h : check_d6a1c16629ae_18 d) (later : Nat) (le : d ≤ later) :
    check_d6a1c16629ae_18 later := reached_later h le
example : ¬ check_d6a1c16629ae_18 20221231 ∧ check_d6a1c16629ae_18 20230101 := by
  unfold check_d6a1c16629ae_18 reached
  decide

end LocalLaw.Supplement
