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

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文
第十八条　禁止下列损毁、破坏城墙本体的行为：
（一）在城墙墙体上打桩、挂线、凿孔、涂污、刻划、张贴、悬挂物品、攀爬；
（二）拆挖城墙砖，在城垣上取土、种植、焚烧、破坏植被；
（三）在城墙周围存放易燃易爆及腐蚀性物品；
（四）在城墙保护范围内倾倒、堆放垃圾和向墙体排放污物污水；
（五）在城墙本体修建与城墙保护无关的建筑物和构筑物；
（六）其他危害城墙安全的行为。
禁止行为 · 「禁止下列损毁、破坏城墙本体的行为：」
-/
def check_be6abbd573cf_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_be6abbd573cf_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_be6abbd573cf_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_be6abbd573cf_18, and_assoc]
example : (check_be6abbd573cf_18 false false false false false false, check_be6abbd573cf_18 false false false false false true, check_be6abbd573cf_18 true false false false false false) =
    (false, true, true) := by decide

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文
第三十六条　违反本条例第十八条第一项、第二项、第三项、第六项规定的，情节较轻的，责令恢复原状，处警告或者二百元以下罚款；情节较重的，处二百元以上五百元以下罚款。
违反本条例第十八条第五项规定的，由市文物部门责令限期恢复原状，造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_be6abbd573cf_36 := inBand 20000 50000
theorem rule_be6abbd573cf_36 (fen : Nat) :
    check_be6abbd573cf_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_be6abbd573cf_36 19999, check_be6abbd573cf_36 20000, check_be6abbd573cf_36 50000, check_be6abbd573cf_36 50001) =
    (false, true, true, false) := by decide

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文
第三十三条　违反本条例第十七条规定，建设单位以只售不租为由拒绝出租或者拒绝按月、按年等租期形式出租的，由住房和城乡建设部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e7e4a3396f0b_33 := inBand 1000000 5000000
theorem rule_e7e4a3396f0b_33 (fen : Nat) :
    check_e7e4a3396f0b_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e7e4a3396f0b_33 999999, check_e7e4a3396f0b_33 1000000, check_e7e4a3396f0b_33 5000000, check_e7e4a3396f0b_33 5000001) =
    (false, true, true, false) := by decide

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文
第三十四条　违反本条例第二十三条第二款规定，未将停车设施相关信息报送城市管理执法部门，接入智慧停车综合管理平台的，由城市管理执法部门责令限期改正，逾期未改正的，处一千元以上三千元以下罚款；仍未改正的，责令停止从事停车经营活动。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_e7e4a3396f0b_34 := inBand 100000 300000
theorem rule_e7e4a3396f0b_34 (fen : Nat) :
    check_e7e4a3396f0b_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_e7e4a3396f0b_34 99999, check_e7e4a3396f0b_34 100000, check_e7e4a3396f0b_34 300000, check_e7e4a3396f0b_34 300001) =
    (false, true, true, false) := by decide

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文
第三十五条　违反本条例第二十五条规定，对应当免收机动车停车服务费的车辆进行收费的，由市场监督管理部门责令改正，拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_e7e4a3396f0b_35 := inBand 50000 100000
theorem rule_e7e4a3396f0b_35 (fen : Nat) :
    check_e7e4a3396f0b_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e7e4a3396f0b_35 49999, check_e7e4a3396f0b_35 50000, check_e7e4a3396f0b_35 100000, check_e7e4a3396f0b_35 100001) =
    (false, true, true, false) := by decide

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文
第三十六条　违反本条例第二十六条规定，按下列规定处理：
违反第一项规定，未在显著位置公示停车场名称、营业执照、服务项目、收费标准、泊位数量和监督电话等信息的，由城市管理执法部门责令限期改正，逾期未改正的，处一千元以上三千元以下罚款。
违反第三项规定，无正当理由拒绝提供车辆停放服务的，由城市管理执法部门责令限期改正，逾期未改正的，处一千元以上三千元以下罚款。
违反第四项规定，擅自改变停车设施用途的，由城市管理执法部门责令限期改正，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e7e4a3396f0b_36 := inBand 500000 2000000
theorem rule_e7e4a3396f0b_36 (fen : Nat) :
    check_e7e4a3396f0b_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e7e4a3396f0b_36 499999, check_e7e4a3396f0b_36 500000, check_e7e4a3396f0b_36 2000000, check_e7e4a3396f0b_36 2000001) =
    (false, true, true, false) := by decide

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文
第三十八条　违反本条例第二十九条规定，按下列规定处理：
违反第一项规定，违规占用人行道、无障碍设施通道等停车的，由公安交通管理部门责令停止违法行为，并处一百元罚款；单位违规占用消防通道停车的，由消防救援机构责令改正，处五千元以上五万元以下罚款，个人违规占用消防通道停车的，由消防救援机构予以警告或者处五百元以下罚款。
违反第二项规定，擅自在道路临时停车泊位上设置地桩、地锁等障碍物的，由公安交通管理部门责令限期改正，逾期未改正的，按照有关法律规定强制执行，并处二百元以上一千元以下罚款；擅自在其他公共区域内设置地桩、地锁等障碍物的，由城市管理执法部门责令限期改正，逾期未改正的，按照有关法律规定强制执行，并处二百元以上一千元以下罚款。
违反第三项规定，擅自占用、设置、撤除道路临时停车泊位的，由公安交通管理部门责令限期改正，逾期未改正的，按照有关法律规定强制执行，并处二百元以上一千元以下罚款。
违反第四项规定，擅自挪移、破坏或者拆除道路停车管理设备设施的，由公安部门依照《中华人民共和国治安管理处罚法》予以处理。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_e7e4a3396f0b_38 := inBand 500000 5000000
theorem rule_e7e4a3396f0b_38 (fen : Nat) :
    check_e7e4a3396f0b_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e7e4a3396f0b_38 499999, check_e7e4a3396f0b_38 500000, check_e7e4a3396f0b_38 5000000, check_e7e4a3396f0b_38 5000001) =
    (false, true, true, false) := by decide

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文
第四十一条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_e7e4a3396f0b_41 := reached 20220301
theorem rule_e7e4a3396f0b_41 (d : Nat) (h : check_e7e4a3396f0b_41 d) (later : Nat) (le : d ≤ later) :
    check_e7e4a3396f0b_41 later := reached_later h le
example : ¬ check_e7e4a3396f0b_41 20220228 ∧ check_e7e4a3396f0b_41 20220301 := by
  unfold check_e7e4a3396f0b_41 reached
  decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第二十八条　市人民代表大会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_76a43f957cc2_28 := remaining .day 15
theorem rule_76a43f957cc2_28 (used : Nat) :
    (∃ r : Int, check_76a43f957cc2_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_76a43f957cc2_28 .day 14, check_76a43f957cc2_28 .day 15, check_76a43f957cc2_28 .day 16, check_76a43f957cc2_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第四十八条　常务委员会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_76a43f957cc2_48 := remaining .day 15
theorem rule_76a43f957cc2_48 (used : Nat) :
    (∃ r : Int, check_76a43f957cc2_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_76a43f957cc2_48 .day 14, check_76a43f957cc2_48 .day 15, check_76a43f957cc2_48 .day 16, check_76a43f957cc2_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第五十二条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。常务委员会的法规解释作出后，应当自公布之日起七日内报省人民代表大会常务委员会备案。法规解释的公布适用本条例第五章有关规定。
日数余量 · 「自公布之日起七日内」
-/
def check_76a43f957cc2_52 := remaining .day 7
theorem rule_76a43f957cc2_52 (used : Nat) :
    (∃ r : Int, check_76a43f957cc2_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_76a43f957cc2_52 .day 6, check_76a43f957cc2_52 .day 7, check_76a43f957cc2_52 .day 8, check_76a43f957cc2_52 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第五十八条　法规实施机关应当在法规公布之日起六十日内，制定法规实施工作方案，明确责任主体、工作任务、完成时限等内容，并征求法制委员会、有关专门委员会、常务委员会工作机构和有关部门、单位的意见。
法规实施机关应当按照工作方案的要求及时跟踪、评估法规实施情况。
有关专门委员会、常务委员会工作机构应当将法规实施工作方案的落实情况作为执法检查的重要内容。
日数余量 · 「六十日内」
-/
def check_76a43f957cc2_58 := remaining .day 60
theorem rule_76a43f957cc2_58 (used : Nat) :
    (∃ r : Int, check_76a43f957cc2_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_76a43f957cc2_58 .day 59, check_76a43f957cc2_58 .day 60, check_76a43f957cc2_58 .day 61, check_76a43f957cc2_58 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第十条　本市禁止饲养烈性犬、大型犬。烈性犬、大型犬名录由市公安机关会同市农业农村部门制定，并向社会公布。本条例施行前已饲养的烈性犬、大型犬，养犬人应当在本条例施行之日起九十日内妥善处置或者送交犬只收容留检场所。
日数余量 · 「九十日内」
-/
def check_7050ce6b1e91_10 := remaining .day 90
theorem rule_7050ce6b1e91_10 (used : Nat) :
    (∃ r : Int, check_7050ce6b1e91_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_7050ce6b1e91_10 .day 89, check_7050ce6b1e91_10 .day 90, check_7050ce6b1e91_10 .day 91, check_7050ce6b1e91_10 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第十一条　重点管理区内个人饲养犬只的，每户限养一只。本条例施行前已饲养的超过限养数量的犬只，养犬人在本条例施行之日起九十日内为其办理养犬登记的，可以继续饲养，但饲养犬只的总数不得超过三只。
重点管理区内犬只繁殖幼犬的，养犬人应当自幼犬出生之日起九十日内，将超过限养数量的犬只送交符合本条例规定的其他个人、单位饲养或者送交犬只收容留检场所。
鼓励养犬人对饲养的犬只实施绝育。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_7050ce6b1e91_11 := remaining .day 90
theorem rule_7050ce6b1e91_11 (used : Nat) :
    (∃ r : Int, check_7050ce6b1e91_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_7050ce6b1e91_11 .day 89, check_7050ce6b1e91_11 .day 90, check_7050ce6b1e91_11 .day 91, check_7050ce6b1e91_11 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第十二条　饲养犬只的单位和个人应当履行犬只狂犬病强制免疫义务。养犬人应当在以下时限内将犬只送至农业农村部门确定的狂犬病免疫接种点接种狂犬病疫苗：
（一）幼犬自出生满九十日起十五日内；
（二）已经免疫的犬只在免疫有效期届满前；
（三）其他未接种狂犬病疫苗的犬只，自养犬人获得犬只之日起十五日内。
农业农村部门应当按照合理布局、方便接种的原则设置并公布狂犬病免疫接种点。狂犬病免疫接种点对已经接种疫苗的犬只发放统一的狂犬病免疫证明。
禁止饲养未经狂犬病免疫的犬只。
日数余量 · 「自养犬人获得犬只之日起十五日内」
-/
def check_7050ce6b1e91_12 := remaining .day 15
theorem rule_7050ce6b1e91_12 (used : Nat) :
    (∃ r : Int, check_7050ce6b1e91_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7050ce6b1e91_12 .day 14, check_7050ce6b1e91_12 .day 15, check_7050ce6b1e91_12 .day 16, check_7050ce6b1e91_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第十六条　公安机关应当自受理养犬登记申请之日起五个工作日内进行审核，符合登记条件的，应当予以登记，发放统一制式的养犬登记证、犬只识别牌，并为犬只植入电子标识；不符合登记条件的，不予登记并说明理由。
养犬人发生变更的，应当自变更之日起三十日内办理变更登记；登记的犬只死亡、失踪、被没收的，养犬人应当在三十日内申请办理注销登记。
养犬登记证、犬只识别牌、电子标识损毁、遗失的，养犬人应当在三十日内申请补办或者补植。
工作日数余量 · 「自受理养犬登记申请之日起五个工作日内」
-/
def check_7050ce6b1e91_16 := remaining .workday 5
theorem rule_7050ce6b1e91_16 (used : Nat) :
    (∃ r : Int, check_7050ce6b1e91_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7050ce6b1e91_16 .workday 4, check_7050ce6b1e91_16 .workday 5, check_7050ce6b1e91_16 .workday 6, check_7050ce6b1e91_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第二十四条　城市管理执法部门应当加强巡查，及时捕捉或者委托第三方捕捉、转运流浪犬，送交犬只收容留检场所。任何单位和个人发现流浪犬，可以将其送交犬只收容留检场所或者报告城市管理执法部门进行处置。
犬只收容留检场所能够查明犬只养犬人身份信息的，应当及时通知养犬人认领。养犬人应当自收到通知之日起七日内认领。养犬人逾期不认领的，按照遗弃犬只处理。不能查明养犬人身份信息的犬只，按照流浪犬处置。
日数余量 · 「自收到通知之日起七日内」
-/
def check_7050ce6b1e91_24 := remaining .day 7
theorem rule_7050ce6b1e91_24 (used : Nat) :
    (∃ r : Int, check_7050ce6b1e91_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7050ce6b1e91_24 .day 6, check_7050ce6b1e91_24 .day 7, check_7050ce6b1e91_24 .day 8, check_7050ce6b1e91_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第二十九条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
（一）违反本条例第十一条第一款规定，重点管理区内饲养犬只超过限养数量的，责令改正，予以警告；拒不改正的，没收超过限养数量的犬只，每超养一只处五百元以上一千元以下罚款。
（二）违反本条例第十四条规定，重点管理区内饲养犬只未依法办理养犬登记的，责令改正，予以警告；拒不改正的，对个人养犬的，处二百元以上五百元以下罚款，对单位养犬的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，并处没收犬只。
（三）违反本条例第十九条第三项规定，遗弃、虐待犬只的，没收犬只，并处一千元以上五千元以下罚款。
（四）违反本条例第二十条第一款第一项规定，重点管理区内，在小区楼道、楼顶、绿化带、地下停车场等共有区域饲养犬只的，责令改正，予以警告；拒不改正的，处二百元以上五百元以下罚款。
（五）违反本条例第二十条第一款第二项规定，重点管理区内未采取有效措施制止犬吠，影响他人的，说服教育，责令改正；拒不改正的，予以警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
（六）违反本条例第二十条第一款第三项、第四项规定，重点管理区内携犬只外出，未佩戴犬只识别牌、未束犬链（绳）牵引，携犬只进入公用电梯等密闭空间或者人员密集场所未戴嘴套或者装入犬袋（笼）的，责令改正，予以警告；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，并处没收犬只。
（七）违反本条例第二十条第一款第五项、第六项规定，重点管理区内携犬只进入禁止进入的公共场所、乘坐公共交通工具的，责令改正，予以警告；拒不改正的，处二百元以上五百元以下罚款。
（八）违反本条例第二十条第四款规定，重点管理区内单位非必要携犬只外出或者确需外出未将犬只装入犬袋（笼）的，责令改正，予以警告；拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7050ce6b1e91_29 := inBand 100000 500000
theorem rule_7050ce6b1e91_29 (fen : Nat) :
    check_7050ce6b1e91_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7050ce6b1e91_29 99999, check_7050ce6b1e91_29 100000, check_7050ce6b1e91_29 500000, check_7050ce6b1e91_29 500001) =
    (false, true, true, false) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第三十条　违反本条例第十二条第一款规定，饲养犬只未依法接种狂犬病疫苗的，由农业农村部门责令限期改正，可以处二百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构等代为处理，所需费用由违法行为人承担。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_7050ce6b1e91_30 := inBand 20000 100000
theorem rule_7050ce6b1e91_30 (fen : Nat) :
    check_7050ce6b1e91_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7050ce6b1e91_30 19999, check_7050ce6b1e91_30 20000, check_7050ce6b1e91_30 100000, check_7050ce6b1e91_30 100001) =
    (false, true, true, false) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第三十一条　违反本条例第二十条第一款第七项规定，重点管理区内未即时清除犬只粪便的，由城市管理执法部门责令予以清除，可以并处警告、五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7050ce6b1e91_31 := inBand 5000 20000
theorem rule_7050ce6b1e91_31 (fen : Nat) :
    check_7050ce6b1e91_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7050ce6b1e91_31 4999, check_7050ce6b1e91_31 5000, check_7050ce6b1e91_31 20000, check_7050ce6b1e91_31 20001) =
    (false, true, true, false) := by decide

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文
第二十九条　违反本条例规定，有下列情形之一的，由住房和城乡建设等部门按照职责责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）违反第十二条第一项规定，未在施工工地周围设置围挡的；
（二）违反第十二条第四项规定，未采用防尘网、防尘布等措施完全覆盖的；
（三）违反第十二条第七项规定，未对施工工地的出入口、车行道路以及材料加工、堆放区的地面作硬化处理的；
（四）违反第十三条第一项规定，未在建筑施工脚手架外侧设置符合标准的密目防尘安全网的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7c25b2964ba1_29 := inBand 1000000 5000000
theorem rule_7c25b2964ba1_29 (fen : Nat) :
    check_7c25b2964ba1_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7c25b2964ba1_29 999999, check_7c25b2964ba1_29 1000000, check_7c25b2964ba1_29 5000000, check_7c25b2964ba1_29 5000001) =
    (false, true, true, false) := by decide

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文
第三十条　违反本条例第十六条第四项规定，未对裸露场地和集中堆放的物料采取防尘措施的，由生态环境等部门按照职责责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7c25b2964ba1_30 := inBand 1000000 5000000
theorem rule_7c25b2964ba1_30 (fen : Nat) :
    check_7c25b2964ba1_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7c25b2964ba1_30 999999, check_7c25b2964ba1_30 1000000, check_7c25b2964ba1_30 5000000, check_7c25b2964ba1_30 5000001) =
    (false, true, true, false) := by decide

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文
第三十七条　有下列行为之一的，由城市管理部门给予警告，责令改正，拒不改正的，处二百元以下罚款：
（一）随地吐痰，随地大小便，乱发小广告的；
（二）在树木、地面、建筑物、构筑物等公共设施和文物古迹上刻画、涂写、张贴的；
（三）攀折花木，占用、毁坏公共绿地的；
（四）不及时清理宠物户外粪便的；
（五）高空抛物的。
任一情形 · 「有下列行为之一的，由城市管理部门给予警告，责令改正，拒不改正的，处二百元以下罚款：」
-/
def check_de46115e1705_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_de46115e1705_37 (x1 x2 x3 x4 x5 : Bool) :
    check_de46115e1705_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_de46115e1705_37, and_assoc]
example : (check_de46115e1705_37 false false false false false, check_de46115e1705_37 false false false false true, check_de46115e1705_37 true false false false false) =
    (false, true, true) := by decide

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文
第三十八条　有下列行为之一的，由公安机关予以处罚：
（一）驾驶机动车违反规定鸣笛的，处二十元罚款；驾驶机动车使用手持电话、违反规定使用远光灯的，处五十元以下罚款；
（二）驾乘机动车向车窗外抛洒物品的，处五十元以下罚款；
（三）驾驶非机动车进入机动车专用道路通行、不按交通信号指示灯通行、横过道路的，处五十元以下罚款；
（四）机动车乱停乱靠、穿插等候车辆、不按照规定礼让行人的，处一百元罚款；
（五）采取威胁、侮辱等方式打击报复劝阻人、举报人，尚未构成违反治安管理行为的，处二百元以下罚款。
任一情形 · 「有下列行为之一的，由公安机关予以处罚：」
-/
def check_de46115e1705_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_de46115e1705_38 (x1 x2 x3 x4 x5 : Bool) :
    check_de46115e1705_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_de46115e1705_38, and_assoc]
example : (check_de46115e1705_38 false false false false false, check_de46115e1705_38 false false false false true, check_de46115e1705_38 true false false false false) =
    (false, true, true) := by decide

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文
第四十九条　违反本条例第十五条第二款规定，水利工程管理者未将生态用水调度纳入日常运行调度规程的，由水行政主管部门责令停止违法行为，给予警告，并处一万元以上十万元以下罚款；情节严重的，并处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_eec162da5149_49 := inBand 1000000 10000000
theorem rule_eec162da5149_49 (fen : Nat) :
    check_eec162da5149_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_eec162da5149_49 999999, check_eec162da5149_49 1000000, check_eec162da5149_49 10000000, check_eec162da5149_49 10000001) =
    (false, true, true, false) := by decide

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文
第五十一条　违反本条例第三十条第三款规定，在沮漳河流域生产、销售含磷洗涤用品的，由市场监督管理主管部门责令停止生产、销售，没收违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额等值以上三倍以下罚款。服务业经营者以及工业企业使用含磷洗涤用品的，由生态环境主管部门责令停止使用，给予警告，并处二千元以上一万元以下罚款；情节严重的，并处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_eec162da5149_51 := inBand 200000 1000000
theorem rule_eec162da5149_51 (fen : Nat) :
    check_eec162da5149_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_eec162da5149_51 199999, check_eec162da5149_51 200000, check_eec162da5149_51 1000000, check_eec162da5149_51 1000001) =
    (false, true, true, false) := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文
第十八条　在革命遗存保护范围内禁止下列行为：
（一）刻划、涂污、损坏革命遗存；
（二）刻划、涂污、损坏、擅自迁移、拆除革命遗存纪念标识；
（三）擅自设置商业广告设施；
（四）从事有损革命遗存环境和氛围的商业、娱乐等活动；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在革命遗存保护范围内禁止下列行为：」
-/
def check_cf7f1cc76ff7_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cf7f1cc76ff7_18 (x1 x2 x3 x4 x5 : Bool) :
    check_cf7f1cc76ff7_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cf7f1cc76ff7_18, and_assoc]
example : (check_cf7f1cc76ff7_18 false false false false false, check_cf7f1cc76ff7_18 false false false false true, check_cf7f1cc76ff7_18 true false false false false) =
    (false, true, true) := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文
第三十一条　违反本条例规定，损毁或者擅自迁移、拆除未被公布为文物的革命遗存的，由县级以上文化和旅游部门责令改正，造成严重后果的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_cf7f1cc76ff7_31 := inBand 5000000 20000000
theorem rule_cf7f1cc76ff7_31 (fen : Nat) :
    check_cf7f1cc76ff7_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_cf7f1cc76ff7_31 4999999, check_cf7f1cc76ff7_31 5000000, check_cf7f1cc76ff7_31 20000000, check_cf7f1cc76ff7_31 20000001) =
    (false, true, true, false) := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文
第三十二条　违反本条例第十七条第一款规定，抵押、转让、拍卖国有革命遗存或者擅自改变其用途的，由县级以上文化和旅游部门责令改正，没收违法所得，违法所得一万元以上的，并处违法所得二倍以上五倍以下的罚款；违法所得不足一万元的，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_cf7f1cc76ff7_32 := inBand 500000 2000000
theorem rule_cf7f1cc76ff7_32 (fen : Nat) :
    check_cf7f1cc76ff7_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cf7f1cc76ff7_32 499999, check_cf7f1cc76ff7_32 500000, check_cf7f1cc76ff7_32 2000000, check_cf7f1cc76ff7_32 2000001) =
    (false, true, true, false) := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文
第三十三条　违反本条例第十八条第一项规定，刻划、涂污或者损坏革命遗存尚不严重的，由县级以上文化和旅游部门给予警告，并处五十元以上二百元以下罚款。
违反本条例第十八条第二项规定，刻划、涂污、损坏革命遗存纪念标识的，由县级文化和旅游部门给予警告，并处五十元以上二百元以下罚款；擅自迁移、拆除革命遗存纪念标识的，由县级文化和旅游部门给予警告，责令改正，并处二千元以上五千元以下罚款。
违反本条例第十八条第三项规定，在革命遗存保护范围内擅自设置商业广告设施的，由县级以上城市管理部门责令改正，并处二千元以上二万元以下罚款。
违反本条例第十八条第四项规定，从事有损革命遗存环境和氛围的商业、娱乐等活动，涉及到烈士纪念设施的，由县级以上退役军人事务部门给予批评教育，责令改正，可以并处二百元以上二千元以下罚款；在其他革命遗存保护范围内从事上述活动的，由县级以上文化和旅游部门给予批评教育，责令改正，可以并处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_cf7f1cc76ff7_33 := inBand 200000 500000
theorem rule_cf7f1cc76ff7_33 (fen : Nat) :
    check_cf7f1cc76ff7_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_cf7f1cc76ff7_33 199999, check_cf7f1cc76ff7_33 200000, check_cf7f1cc76ff7_33 500000, check_cf7f1cc76ff7_33 500001) =
    (false, true, true, false) := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文
第三十六条　本条例自2021年4月1日起施行。
施行日 · 「本条例自2021年4月1日起施行。」
-/
def check_cf7f1cc76ff7_36 := reached 20210401
theorem rule_cf7f1cc76ff7_36 (d : Nat) (h : check_cf7f1cc76ff7_36 d) (later : Nat) (le : d ≤ later) :
    check_cf7f1cc76ff7_36 later := reached_later h le
example : ¬ check_cf7f1cc76ff7_36 20210331 ∧ check_cf7f1cc76ff7_36 20210401 := by
  unfold check_cf7f1cc76ff7_36 reached
  decide

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文
第十五条　电动自行车所有人应当自购车之日起三十日内，向公安机关交通管理部门申请登记；本条例施行前购买的电动自行车未经登记的，应当自本条例施行之日起三个月内申请登记；在申请登记期限届满前，可以凭有效购车发票或者其他合法来源凭证临时上道路行驶。
公安机关交通管理部门办理电动自行车登记时，应当查验车辆，核实车辆所有人身份证明、购车发票等车辆来历证明、车辆产品合格证，对符合登记条件的予以登记，并发放电动自行车行驶证和统一式样的号牌。
日数余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def check_158a42322335_15 := remaining .day 30
theorem rule_158a42322335_15 (used : Nat) :
    (∃ r : Int, check_158a42322335_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_158a42322335_15 .day 29, check_158a42322335_15 .day 30, check_158a42322335_15 .day 31, check_158a42322335_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文
第三十条　违反本条例第二十一条第二款规定，互联网租赁电动自行车经营者未随车配备安全头盔，未及时维修破损车辆、回收废弃车辆，未及时对禁停区域内车辆进行清理的，由城市管理执法部门责令改正，拒不改正的，处警告或者二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_158a42322335_30 := inBand 200000 2000000
theorem rule_158a42322335_30 (fen : Nat) :
    check_158a42322335_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_158a42322335_30 199999, check_158a42322335_30 200000, check_158a42322335_30 2000000, check_158a42322335_30 2000001) =
    (false, true, true, false) := by decide

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文
第二十九条　在长湖保护范围和长湖主要入湖河道管理范围内禁止下列行为：
（一）排放未达到国家和本省规定排放标准的污水；
（二）排放、倾倒工业废渣、城镇垃圾和其他废弃物，或者在最高水位线以下的滩地、岸坡堆放、贮存固体废弃物或者其他污染物；
（三）在水体清洗车辆或者装贮过油类、有毒有害污染物的容器；
（四）围网、网箱、围栏养殖，投肥、投粪养殖，养殖珍珠；
（五）使用电鱼、毒鱼、炸鱼等捕捞方法或者不符合规定的网具捕捞；
（六）法律、法规规定的其他污染水体的行为。
禁止行为 · 「在长湖保护范围和长湖主要入湖河道管理范围内禁止下列行为：」
-/
def check_da85bf6c716e_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_da85bf6c716e_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_da85bf6c716e_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_da85bf6c716e_29, and_assoc]
example : (check_da85bf6c716e_29 false false false false false false, check_da85bf6c716e_29 false false false false false true, check_da85bf6c716e_29 true false false false false false) =
    (false, true, true) := by decide

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文
第四十四条　违反本条例第二十九条第三项规定，由市长湖生态管理机构或者生态环境主管部门按照下列规定予以处罚：
（一）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器的，责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
（二）在水体清洗前项规定以外的车辆的，责令停止违法行为，并处五百元以上一千元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_da85bf6c716e_44 := inBand 2000000 20000000
theorem rule_da85bf6c716e_44 (fen : Nat) :
    check_da85bf6c716e_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_da85bf6c716e_44 1999999, check_da85bf6c716e_44 2000000, check_da85bf6c716e_44 20000000, check_da85bf6c716e_44 20000001) =
    (false, true, true, false) := by decide

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文
第十九条　违反本条例第七条规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_de020c3de45f_19 := inBand 1000000 10000000
theorem rule_de020c3de45f_19 (fen : Nat) :
    check_de020c3de45f_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_de020c3de45f_19 999999, check_de020c3de45f_19 1000000, check_de020c3de45f_19 10000000, check_de020c3de45f_19 10000001) =
    (false, true, true, false) := by decide

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文
第二十一条　违反本条例第十六条第二款规定，在禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_de020c3de45f_21 := inBand 50000 500000
theorem rule_de020c3de45f_21 (fen : Nat) :
    check_de020c3de45f_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_de020c3de45f_21 49999, check_de020c3de45f_21 50000, check_de020c3de45f_21 500000, check_de020c3de45f_21 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
