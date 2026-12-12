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

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文
第五十二条　市人民代表大会及其常务委员会审议通过的地方性法规，由市人民代表大会常务委员会报请自治区人民代表大会常务委员会批准。
市人民代表大会常务委员会应当在地方性法规审议通过后三十日内将报请批准的书面报告连同地方性法规文本及其说明和有关资料，提交自治区人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_9a8ce6c14dde_52 := remaining .day 30
theorem rule_9a8ce6c14dde_52 (used : Nat) :
    (∃ r : Int, check_9a8ce6c14dde_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9a8ce6c14dde_52 .day 29, check_9a8ce6c14dde_52 .day 30, check_9a8ce6c14dde_52 .day 31, check_9a8ce6c14dde_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文
第二十九条　任何单位和个人不得有下列行为：
（一）擅自改变停车场用途；
（二）擅自设置、撤除道路停车泊位；
（三）损坏、移动停车场的设施设备，涂改停车场的标志标线等交通设施；
（四）擅自设置地桩、地锁、锥桶、围栏立柱等障碍物占用公共停车泊位；
（五）在停车设施设备上涂抹、刻画或者张贴悬挂广告、招牌、标语等；
（六）擅自在停车场经营性展示车辆和摆摊设点等；
（七）用圈地、划片等方式侵占公共场地，作为停车泊位收费；
（八）违反法律、法规规定的其他情形。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_445459cded0a_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_445459cded0a_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_445459cded0a_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_445459cded0a_29, and_assoc]
example : (check_445459cded0a_29 false false false false false false false false, check_445459cded0a_29 false false false false false false false true, check_445459cded0a_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文
第三十六条　违反本条例第二十三条规定，停车场经营者未按照规定进行备案或者提供虚假备案材料的，由旗区人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_445459cded0a_36 := inBand 100000 500000
theorem rule_445459cded0a_36 (fen : Nat) :
    check_445459cded0a_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_445459cded0a_36 99999, check_445459cded0a_36 100000, check_445459cded0a_36 500000, check_445459cded0a_36 500001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文
第三十七条　停车场经营者违反本条例第二十七条规定，有下列行为之一的，由旗区人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处1000元以上5000元以下罚款。
（一）未在停车场出入口醒目位置设置公告牌的；
（二）未在停车场内醒目位置设置停车引导标志标识的；
（三）未向智慧停车信息管理平台实时上传停车泊位信息、车牌识别信息、车辆进出时间和收费标准的；
（四）未配备监控设施，未登记进出车辆，未按照规定妥善保管车辆出入、视频监控等记录的；
（五）未制定经营服务、车辆停放、安全保卫、消防、防汛、安全技术防范等管理制度的。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_445459cded0a_37 := inBand 100000 500000
theorem rule_445459cded0a_37 (fen : Nat) :
    check_445459cded0a_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_445459cded0a_37 99999, check_445459cded0a_37 100000, check_445459cded0a_37 500000, check_445459cded0a_37 500001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文
第三十八条　违反本条例第二十九条第二项和第三项规定，擅自设置、撤除道路停车泊位和损坏、移动停车场的设施设备的，由旗区人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处200元以上2000元以下罚款。
违反本条例第二十九条第四项规定，擅自设置地桩、地锁、锥桶、围栏立柱等障碍物占用公共停车泊位的，由旗区人民政府城市管理综合执法部门责令限期改正；逾期不改正的，对单位处500元以上2000元以下罚款，对个人处50元以上200元以下罚款。
违反本条例第二十九条第五项规定，在停车设施设备上涂抹、刻画或者张贴悬挂广告、招牌、标语的，由旗区人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处300元以上500元以下罚款。
违反本条例第二十九条第六项规定，擅自在停车场经营性展示车辆的，由旗区人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处每停车泊位200元以上500元以下罚款。擅自在停车场摆摊设点的，由旗区人民政府城市管理综合执法部门责令限期改正；逾期不改正的，处50元以上200元以下罚款。
违反本条例第二十九条第七项规定，用圈地、划片等方式侵占公共场地，作为停车泊位收费的，由旗区人民政府城市管理综合执法部门没收违法所得，并处500元以上3000元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_445459cded0a_38 := inBand 20000 200000
theorem rule_445459cded0a_38 (fen : Nat) :
    check_445459cded0a_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_445459cded0a_38 19999, check_445459cded0a_38 20000, check_445459cded0a_38 200000, check_445459cded0a_38 200001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文
第三十九条　违反本条例第三十条规定，将废弃的机动车或者长期无人维护、使用的机动车停放在公共停车场或者道路临时停车泊位的，由公安机关交通管理部门和旗区人民政府城市管理综合执法部门按照各自职责责令驶离或者搬移，拒不驶离或者搬移的，处50元以上200元以下罚款，并将车辆移至指定地点；无人认领的，可将车辆移至指定地点。
公安机关交通管理部门和旗区人民政府城市管理综合执法部门通知或者公告车辆所有人、管理人按期申领移至指定地点的车辆，逾期未申领的，依法予以处置。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_445459cded0a_39 := inBand 5000 20000
theorem rule_445459cded0a_39 (fen : Nat) :
    check_445459cded0a_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_445459cded0a_39 4999, check_445459cded0a_39 5000, check_445459cded0a_39 20000, check_445459cded0a_39 20001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文
第四十一条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_445459cded0a_41 := reached 20250301
theorem rule_445459cded0a_41 (d : Nat) (h : check_445459cded0a_41 d) (later : Nat) (le : d ≤ later) :
    check_445459cded0a_41 later := reached_later h le
example : ¬ check_445459cded0a_41 20250228 ∧ check_445459cded0a_41 20250301 := by
  unfold check_445459cded0a_41 reached
  decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第十四条　养犬人应当将饲养的犬只按照下列时限送至有资质的动物诊疗机构接受犬狂犬病免疫接种，并取得犬只免疫证明：
（一）幼犬出生满九十日起十五日内；
（二）已经接种犬狂犬病疫苗的，有效期届满前；
（三）其他犬只自养犬人取得犬只之日起十五日内。
日数余量 · 「自养犬人取得犬只之日起十五日内」
-/
def check_aa6199ec458d_14 := remaining .day 15
theorem rule_aa6199ec458d_14 (used : Nat) :
    (∃ r : Int, check_aa6199ec458d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aa6199ec458d_14 .day 14, check_aa6199ec458d_14 .day 15, check_aa6199ec458d_14 .day 16, check_aa6199ec458d_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第十五条　重点管理区内养犬实行名录化管理。烈性犬、大型犬的禁养品种名录、标准由市人民政府农牧主管部门会同市人民政府公安机关确定，并向社会公布。
在重点管理区内，禁止个人饲养禁养品种名录中的烈性犬、大型犬；除文物保护、危险物品存放地、重点仓储等单位外，其他单位不得饲养禁养品种名录中的烈性犬、大型犬。
个人在重点管理区内饲养犬只，每一户籍且每一固定居所不得超过两只。饲养犬只繁殖幼犬超过限养数量的，养犬人应当自幼犬出生之日起九十日内，将超出限养数量的犬只转让、赠与他人或者送交犬只收容场所。
本条例实施前已经饲养的犬只属于禁养范围的，养犬人应当在本条例实施后九十日内将犬只自行处置。
鼓励养犬人对饲养的犬只采取绝育措施。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_aa6199ec458d_15 := remaining .day 90
theorem rule_aa6199ec458d_15 (used : Nat) :
    (∃ r : Int, check_aa6199ec458d_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_aa6199ec458d_15 .day 89, check_aa6199ec458d_15 .day 90, check_aa6199ec458d_15 .day 91, check_aa6199ec458d_15 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第十六条　重点管理区实行养犬登记制度。养犬人应当在犬只接种狂犬疫苗并植入电子标识之日起三十日内，到居住地公安机关办理养犬登记。
公安机关负责养犬登记申请的审查，符合本条例养犬规定的，应当予以登记，采集、录入犬只信息，发放养犬登记证、犬牌。不符合养犬条件的，不予登记并说明理由，告知申请人在十五日内将犬只转让、赠与他人或者送至犬只收容场所。
公安机关可以根据便民原则在政务服务网或者政务服务窗口办理养犬登记。
提供虚假材料或者信息骗取的养犬登记证无效。
日数余量 · 「三十日内」
-/
def check_aa6199ec458d_16 := remaining .day 30
theorem rule_aa6199ec458d_16 (used : Nat) :
    (∃ r : Int, check_aa6199ec458d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aa6199ec458d_16 .day 29, check_aa6199ec458d_16 .day 30, check_aa6199ec458d_16 .day 31, check_aa6199ec458d_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第二十一条　有下列情形之一的，养犬人应当向公安机关申请办理注销手续：
（一）饲养的犬只死亡或者失踪的，应当自犬只死亡或者失踪之日起十五日内办理；
（二）放弃饲养犬只的，应当自转让、赠与他人或者送交收容场所之日起十五日内办理。
犬只被依法强制收容，或者养犬登记证逾期未年检经催告后仍未年检，由公安机关注销养犬登记证。
日数余量 · 「自犬只死亡或者失踪之日起十五日内」
-/
def check_aa6199ec458d_21 := remaining .day 15
theorem rule_aa6199ec458d_21 (used : Nat) :
    (∃ r : Int, check_aa6199ec458d_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aa6199ec458d_21 .day 14, check_aa6199ec458d_21 .day 15, check_aa6199ec458d_21 .day 16, check_aa6199ec458d_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第三十条　收容场所应当建立犬只收容档案。
依据犬只信息能确定养犬人的，应当通知养犬人认领，养犬人应当自收到通知之日起十五日内到收容场所认领。养犬人应当承担犬只收容期间的饲养费、诊疗费等必要费用；养犬人无正当理由逾期不认领的，按照遗弃犬处理。
日数余量 · 「自收到通知之日起十五日内」
-/
def check_aa6199ec458d_30 := remaining .day 15
theorem rule_aa6199ec458d_30 (used : Nat) :
    (∃ r : Int, check_aa6199ec458d_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aa6199ec458d_30 .day 14, check_aa6199ec458d_30 .day 15, check_aa6199ec458d_30 .day 16, check_aa6199ec458d_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第三十五条　违反本条例第十五条第二款、第三款规定，在重点管理区内饲养禁养犬只或者养犬超过限养数量的，由公安机关责令限期改正；逾期不改正的，强制收容犬只，并处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_aa6199ec458d_35 := inBand 20000 100000
theorem rule_aa6199ec458d_35 (fen : Nat) :
    check_aa6199ec458d_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_aa6199ec458d_35 19999, check_aa6199ec458d_35 20000, check_aa6199ec458d_35 100000, check_aa6199ec458d_35 100001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第三十六条　违反本条例第十六条第一款、第十九条规定，未经登记、年检养犬的，由公安机关责令限期改正；逾期不改正的，对单位处1000元以上2000元以下罚款，对个人处200元以上500元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_aa6199ec458d_36 := inBand 100000 200000
theorem rule_aa6199ec458d_36 (fen : Nat) :
    check_aa6199ec458d_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_aa6199ec458d_36 99999, check_aa6199ec458d_36 100000, check_aa6199ec458d_36 200000, check_aa6199ec458d_36 200001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第三十七条　违反本条例第二十二条第二款、第二十三条第七项规定，遗弃、虐待犬只或者组织、参与斗犬活动的，由公安机关处500元以上3000元以下罚款，并注销养犬登记证，养犬人三年内不得申请办理养犬登记证。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_aa6199ec458d_37 := inBand 50000 300000
theorem rule_aa6199ec458d_37 (fen : Nat) :
    check_aa6199ec458d_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_aa6199ec458d_37 49999, check_aa6199ec458d_37 50000, check_aa6199ec458d_37 300000, check_aa6199ec458d_37 300001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第三十八条　违反本条例第二十三条第四项、第二十四条第五项规定，放任犬只影响环境卫生、未及时清除犬只粪便的，由城市管理综合执法部门责令改正；拒不改正的，处50元以上500元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_aa6199ec458d_38 := inBand 5000 50000
theorem rule_aa6199ec458d_38 (fen : Nat) :
    check_aa6199ec458d_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_aa6199ec458d_38 4999, check_aa6199ec458d_38 5000, check_aa6199ec458d_38 50000, check_aa6199ec458d_38 50001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第三十九条　违反本条例第二十三条第五项规定，养犬人放任犬只在城市道路上影响交通秩序和安全的，由公安机关予以警告，并处200元罚款。
违反本条例第二十三条第六项规定，在住宅小区的公共通道、楼道、楼顶、绿地、地下室等公共区域养犬的，由公安机关责令改正，并处200元以上500元以下罚款；逾期拒不改正的，强制收容犬只。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_aa6199ec458d_39 := inBand 20000 50000
theorem rule_aa6199ec458d_39 (fen : Nat) :
    check_aa6199ec458d_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_aa6199ec458d_39 19999, check_aa6199ec458d_39 20000, check_aa6199ec458d_39 50000, check_aa6199ec458d_39 50001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第四十条　违反本条例第二十四条第一项、第二项规定，携带犬只出户未佩戴犬牌或者未由完全民事行为能力人用束犬绳（链）牵领犬只的，由公安机关责令改正；拒不改正的，处50元以上500元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_aa6199ec458d_40 := inBand 5000 50000
theorem rule_aa6199ec458d_40 (fen : Nat) :
    check_aa6199ec458d_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_aa6199ec458d_40 4999, check_aa6199ec458d_40 5000, check_aa6199ec458d_40 50000, check_aa6199ec458d_40 50001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第四十一条　违反本条例第二十五条规定，携带犬只进入禁止区域的，由公安机关责令改正；拒不改正的，处100元以上1000元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_aa6199ec458d_41 := inBand 10000 100000
theorem rule_aa6199ec458d_41 (fen : Nat) :
    check_aa6199ec458d_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_aa6199ec458d_41 9999, check_aa6199ec458d_41 10000, check_aa6199ec458d_41 100000, check_aa6199ec458d_41 100001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第四十二条　违反本条例第二十九条第三款规定，将收容的犬只用于经营活动的，由公安机关责令改正，并处1000元以上5000元以下罚款，没收违法所得。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_aa6199ec458d_42 := inBand 100000 500000
theorem rule_aa6199ec458d_42 (fen : Nat) :
    check_aa6199ec458d_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_aa6199ec458d_42 99999, check_aa6199ec458d_42 100000, check_aa6199ec458d_42 500000, check_aa6199ec458d_42 500001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第四十四条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_aa6199ec458d_44 := reached 20230901
theorem rule_aa6199ec458d_44 (d : Nat) (h : check_aa6199ec458d_44 d) (later : Nat) (le : d ≤ later) :
    check_aa6199ec458d_44 later := reached_later h le
example : ¬ check_aa6199ec458d_44 20230831 ∧ check_aa6199ec458d_44 20230901 := by
  unfold check_aa6199ec458d_44 reached
  decide

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文
第四十八条　违反本条例第四十五条第一项、第二项、第三项规定，有下列行为之一的，由苏木乡镇人民政府给予警告，并责令限期改正；逾期不改正的，对单位处200元以上500元以下罚款，对个人处50元以上100元以下罚款；造成损失的，依法予以赔偿：
（一）随地便溺、乱扔杂物；
（二）随处张贴、喷涂小广告；
（三）在公共场所打场晒粮。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_1a31f5ffe9b1_48 := inBand 20000 50000
theorem rule_1a31f5ffe9b1_48 (fen : Nat) :
    check_1a31f5ffe9b1_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1a31f5ffe9b1_48 19999, check_1a31f5ffe9b1_48 20000, check_1a31f5ffe9b1_48 50000, check_1a31f5ffe9b1_48 50001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文
第五十四条　违反本条例第二十八条第三项规定，未对检维修人员进行安全告知、技术交底，未经培训或者培训不合格而开展检维修作业的，由市、旗区人民政府应急管理部门责令限期改正，处10万元以下的罚款；逾期未改正的，责令停产停业整顿，并处10万元以上20万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处2万元以上5万元以下的罚款。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def check_7a0f5ab5fc11_54 := inBand 10000000 20000000
theorem rule_7a0f5ab5fc11_54 (fen : Nat) :
    check_7a0f5ab5fc11_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_7a0f5ab5fc11_54 9999999, check_7a0f5ab5fc11_54 10000000, check_7a0f5ab5fc11_54 20000000, check_7a0f5ab5fc11_54 20000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文
第五十六条　违反本条例第三十条规定，危险化学品单位对其生产、采购的危险特性尚未确定的化学品，未送至有关鉴定机构进行物理危险性、毒性和环境危害性鉴定的，由市、旗区人民政府应急管理部门责令限期改正，处2万元以上10万元以下的罚款，对其主要负责人、直接负责的主管人员处1万元以上5万元以下的罚款；拒不改正的，处10万元以上20万元以下的罚款；情节严重的，责令停产停业整顿，对其主要负责人、直接负责的主管人员和其他直接责任人员处5万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_7a0f5ab5fc11_56 := inBand 2000000 10000000
theorem rule_7a0f5ab5fc11_56 (fen : Nat) :
    check_7a0f5ab5fc11_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7a0f5ab5fc11_56 1999999, check_7a0f5ab5fc11_56 2000000, check_7a0f5ab5fc11_56 10000000, check_7a0f5ab5fc11_56 10000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文
第五十七条　违反本条例第三十五条第二款规定，拆除危险化学品生产装置、储存设施的施工单位不具备相应资质的，由市、旗区人民政府住房和城乡建设主管部门责令限期改正，处20万元以上50万元以下的罚款；造成重大安全事故，构成犯罪的，依法追究刑事责任。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_7a0f5ab5fc11_57 := inBand 20000000 50000000
theorem rule_7a0f5ab5fc11_57 (fen : Nat) :
    check_7a0f5ab5fc11_57 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_7a0f5ab5fc11_57 19999999, check_7a0f5ab5fc11_57 20000000, check_7a0f5ab5fc11_57 50000000, check_7a0f5ab5fc11_57 50000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文
第五十九条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_7a0f5ab5fc11_59 := reached 20250301
theorem rule_7a0f5ab5fc11_59 (d : Nat) (h : check_7a0f5ab5fc11_59 d) (later : Nat) (le : d ≤ later) :
    check_7a0f5ab5fc11_59 later := reached_later h le
example : ¬ check_7a0f5ab5fc11_59 20250228 ∧ check_7a0f5ab5fc11_59 20250301 := by
  unfold check_7a0f5ab5fc11_59 reached
  decide

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文
第二十一条　城市园林绿化工程和建设工程项目附属绿化工程竣工后，建设单位应当通知所在地人民政府城市园林绿化主管部门参加验收。验收合格后十五日内将城市园林绿化工程竣工验收资料报送所在地人民政府城市园林绿化主管部门。
日数余量 · 「十五日内」
-/
def check_0e45be31b32d_21 := remaining .day 15
theorem rule_0e45be31b32d_21 (used : Nat) :
    (∃ r : Int, check_0e45be31b32d_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0e45be31b32d_21 .day 14, check_0e45be31b32d_21 .day 15, check_0e45be31b32d_21 .day 16, check_0e45be31b32d_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文
第三十一条　在城市园林绿化范围内禁止下列行为：
（一）在树木上涂、写、刻、画，捆绑树身，悬挂物品或者张贴广告；
（二）损坏树木支架、座椅、园灯、园林小品等城市园林绿化配套设施；
（三）倾倒垃圾、污水、有害物质，堆放含有融雪剂的积雪、杂物，焚烧物品；
（四）种植农作物，采摘花草果实，挖根折枝，剥离树皮，踩踏草坪，放养家畜家禽、宠物；
（五）采石，挖沙取土，搭建建筑物、构筑物；
（六）硬化行道树的树穴（树池）；
（七）在禁止区内野炊、游泳、垂钓；
（八）在绿地内用火，燃放烟花爆竹；
（九）擅自行驶、停放车辆；
（十）其他破坏城市园林绿化及其设施的行为。
禁止行为 · 「在城市园林绿化范围内禁止下列行为：」
-/
def check_0e45be31b32d_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0e45be31b32d_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0e45be31b32d_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0e45be31b32d_31, and_assoc]
example : (check_0e45be31b32d_31 false false false false false false false false false false, check_0e45be31b32d_31 false false false false false false false false false true, check_0e45be31b32d_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文
第三十七条　违反本条例第三十一条规定，有下列行为之一的，责令停止侵害，可以按照下列规定处以罚款：
（一）损坏树木支架、座椅、园灯、园林小品等城市园林绿化配套设施的，处设施价值一倍以上三倍以下罚款；
（二）倾倒垃圾、污水，堆放含有融雪剂的积雪的，处1000元以上5000元以下的罚款；造成树木死亡的，处树木价值五倍以上十倍以下的罚款；
（三）采摘花草果实、挖根折枝、剥离树皮、踩踏草坪的，处200元以上500元以下的罚款；
（四）在绿化范围内种植农作物、放养家畜家禽和宠物的，处500元以上1000元以下的罚款；
（五）在绿化范围内搭建建筑物或者构筑物的，处1000元以上5000元以下的罚款；
（六）在绿地内用火、燃放烟花爆竹的，处1000元以上5000元以下的罚款；
（七）在绿化范围内擅自停放车辆的，处200元以上500元以下的罚款。
任一情形 · 「违反本条例第三十一条规定，有下列行为之一的，责令停止侵害，可以按照下列规定处以罚款：」
-/
def check_0e45be31b32d_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0e45be31b32d_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0e45be31b32d_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0e45be31b32d_37, and_assoc]
example : (check_0e45be31b32d_37 false false false false false false false, check_0e45be31b32d_37 false false false false false false true, check_0e45be31b32d_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文
第五十六条　违反本条例第二十八条第二款规定，排土场未及时按要求固化、覆土及绿化的，排土过程中高落式倾倒、超高排放的，由市、旗区人民政府自然资源主管部门责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_b092dfed780c_56 := inBand 1000000 10000000
theorem rule_b092dfed780c_56 (fen : Nat) :
    check_b092dfed780c_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b092dfed780c_56 999999, check_b092dfed780c_56 1000000, check_b092dfed780c_56 10000000, check_b092dfed780c_56 10000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文
第五十七条　违反本条例第三十一条规定，对不经过排气筒集中排放的，排放大气污染物的企业事业单位和其他生产经营者未采取密闭、封闭、集中收集、过滤、吸附和分解等处理措施，由市人民政府生态环境主管部门责令改正，处2万元以上20万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_b092dfed780c_57 := inBand 2000000 20000000
theorem rule_b092dfed780c_57 (fen : Nat) :
    check_b092dfed780c_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b092dfed780c_57 1999999, check_b092dfed780c_57 2000000, check_b092dfed780c_57 20000000, check_b092dfed780c_57 20000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文
第五十八条　违反本条例第四十一条第三款第三、四、五项规定，施工单位未按照规定采取扬尘防治措施的，由市人民政府住房城乡建设主管部门或者旗区人民政府城市管理综合执法部门按照职责分工责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_b092dfed780c_58 := inBand 1000000 10000000
theorem rule_b092dfed780c_58 (fen : Nat) :
    check_b092dfed780c_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b092dfed780c_58 999999, check_b092dfed780c_58 1000000, check_b092dfed780c_58 10000000, check_b092dfed780c_58 10000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文
第五十九条　违反本条例第四十二条第三款规定，矿山开采、煤炭洗选、电力、冶金、水泥、化工等企业未按要求安装、联网大气污染防治视频监控设施，或者不正常使用大气污染防治视频监控设施的，由市人民政府生态环境主管部门责令改正，处2万元以上20万元以下罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_b092dfed780c_59 := inBand 2000000 20000000
theorem rule_b092dfed780c_59 (fen : Nat) :
    check_b092dfed780c_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b092dfed780c_59 1999999, check_b092dfed780c_59 2000000, check_b092dfed780c_59 20000000, check_b092dfed780c_59 20000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文
第十九条　天然气开发过程中，有下列情形之一的，天然气开发单位应当按照规定开展土壤污染状况调查、风险评估，必要时实施风险管控、修复：
（一）监督管理部门在调查、监测、现场检查中发现存在土壤污染风险；
（二）天然气开发单位在钻井、压裂、固井、试井以及开采过程中造成井场及周边土壤污染；
（三）天然气开发单位关闭或者废弃气井、气站（场）等地面设施和工业固体废物集中处置设施；
（四）输气、输水管线破裂造成土壤污染；
（五）其他造成土壤污染的情形。
任一情形 · 「天然气开发过程中，有下列情形之一的，天然气开发单位应当按照规定开展土壤污染状况调查、风险评估，必要时实施风险管控、修复：」
-/
def check_f22cbfba19cb_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f22cbfba19cb_19 (x1 x2 x3 x4 x5 : Bool) :
    check_f22cbfba19cb_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f22cbfba19cb_19, and_assoc]
example : (check_f22cbfba19cb_19 false false false false false, check_f22cbfba19cb_19 false false false false true, check_f22cbfba19cb_19 true false false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文
第三十五条　违反本条例规定，出租人有下列行为的，由旗区人民政府城市综合执法部门责令限期改正，逾期不改正的，处5000元以上3万元以下的罚款：
（一）未以原设计的房间为最小出租单位，将房屋分隔搭建出租；
（二）将设计用途为厨房、卫生间、阳台、地下储藏室等非居住空间，出租供人员居住。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def check_15495d608bd7_35 := inBand 500000 3000000
theorem rule_15495d608bd7_35 (fen : Nat) :
    check_15495d608bd7_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_15495d608bd7_35 499999, check_15495d608bd7_35 500000, check_15495d608bd7_35 3000000, check_15495d608bd7_35 3000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文
第三十八条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_15495d608bd7_38 := reached 20251001
theorem rule_15495d608bd7_38 (d : Nat) (h : check_15495d608bd7_38 d) (later : Nat) (le : d ≤ later) :
    check_15495d608bd7_38 later := reached_later h le
example : ¬ check_15495d608bd7_38 20250930 ∧ check_15495d608bd7_38 20251001 := by
  unfold check_15495d608bd7_38 reached
  decide

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文
第四十八条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_3d709e33ad1e_48 := reached 20241201
theorem rule_3d709e33ad1e_48 (d : Nat) (h : check_3d709e33ad1e_48 d) (later : Nat) (le : d ≤ later) :
    check_3d709e33ad1e_48 later := reached_later h le
example : ¬ check_3d709e33ad1e_48 20241130 ∧ check_3d709e33ad1e_48 20241201 := by
  unfold check_3d709e33ad1e_48 reached
  decide

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文
第五十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_f34818534d4b_53 := reached 20260101
theorem rule_f34818534d4b_53 (d : Nat) (h : check_f34818534d4b_53 d) (later : Nat) (le : d ≤ later) :
    check_f34818534d4b_53 later := reached_later h le
example : ¬ check_f34818534d4b_53 20251231 ∧ check_f34818534d4b_53 20260101 := by
  unfold check_f34818534d4b_53 reached
  decide

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文
第三十二条　国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法追究责任：
（一）对民营经济组织设置不平等标准或者条件；
（二）违反合同约定拖欠民营经济组织账款，或者变相延长付款期限；
（三）越权收费、超标准收费、自立项目收费、对统一收费项目在法定期限内重复收费；
（四）利用职权指定或者变相指定中介服务机构；
（五）实施没有法律、法规依据的监督检查；
（六）其他侵害民营经济组织合法权益的行为。
任一情形 · 「国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法追究责任：」
-/
def check_031a5ec38e46_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_031a5ec38e46_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_031a5ec38e46_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_031a5ec38e46_32, and_assoc]
example : (check_031a5ec38e46_32 false false false false false false, check_031a5ec38e46_32 false false false false false true, check_031a5ec38e46_32 true false false false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文
第四十九条　实行节约用水奖励制度。
在节约用水方面取得显著成绩的单位和个人，有下列情形之一的，由市、旗区人民政府通过政策扶持、财政补贴或者优先配置水指标等方式予以奖励：
（一）通过调整种植结构、采用先进灌溉方式节约用水的；
（二）通过节水技术改造，节约水指标的；
（三）通过优先利用非常规水，节约常规水指标的；
（四）非常规水综合利用成效突出的；
（五）研发、推广节约用水技术、工艺、设备、产品的；
（六）其他节约用水成效显著的。
任一情形 · 「在节约用水方面取得显著成绩的单位和个人，有下列情形之一的，由市、旗区人民政府通过政策扶持、财政补贴或者优先配置水指标等方式予以奖励：」
-/
def check_50b22565abb8_49 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_50b22565abb8_49 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_50b22565abb8_49 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_50b22565abb8_49, and_assoc]
example : (check_50b22565abb8_49 false false false false false false, check_50b22565abb8_49 false false false false false true, check_50b22565abb8_49 true false false false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文
第五十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_50b22565abb8_53 := reached 20240101
theorem rule_50b22565abb8_53 (d : Nat) (h : check_50b22565abb8_53 d) (later : Nat) (le : d ≤ later) :
    check_50b22565abb8_53 later := reached_later h le
example : ¬ check_50b22565abb8_53 20231231 ∧ check_50b22565abb8_53 20240101 := by
  unfold check_50b22565abb8_53 reached
  decide

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文
第十九条　禁止下列影响海绵城市设施正常安全运行的行为：
（一）损坏或者擅自移动海绵城市设施区域的警示标识和监测预警装置；
（二）损坏或者擅自挖掘、拆除、改动、占用海绵城市设施；
（三）向海绵城市设施倾倒、抛撒、堆放生活垃圾或者建筑垃圾；
（四）向海绵城市设施排放或者倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（五）其他影响海绵城市设施正常安全运行的行为。
禁止行为 · 「禁止下列影响海绵城市设施正常安全运行的行为：」
-/
def check_3c3d3079b2da_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3c3d3079b2da_19 (x1 x2 x3 x4 x5 : Bool) :
    check_3c3d3079b2da_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3c3d3079b2da_19, and_assoc]
example : (check_3c3d3079b2da_19 false false false false false, check_3c3d3079b2da_19 false false false false true, check_3c3d3079b2da_19 true false false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文
第二十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_3c3d3079b2da_29 := reached 20240301
theorem rule_3c3d3079b2da_29 (d : Nat) (h : check_3c3d3079b2da_29 d) (later : Nat) (le : d ≤ later) :
    check_3c3d3079b2da_29 later := reached_later h le
example : ¬ check_3c3d3079b2da_29 20240229 ∧ check_3c3d3079b2da_29 20240301 := by
  unfold check_3c3d3079b2da_29 reached
  decide

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文
第五十六条　违反本条例第二十五条第二款规定，未回收处理废矿物油、散落油、油水混合液等含油污染物的，由生态环境主管部门责令改正，没收违法所得，并处5万元以上20万元以下罚款；拒不改正的，处20万元以上100万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_acf0f3999ed2_56 := inBand 5000000 20000000
theorem rule_acf0f3999ed2_56 (fen : Nat) :
    check_acf0f3999ed2_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_acf0f3999ed2_56 4999999, check_acf0f3999ed2_56 5000000, check_acf0f3999ed2_56 20000000, check_acf0f3999ed2_56 20000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第十九条　电梯有下列情形之一的，电梯使用管理单位或者电梯所有权人应当委托电梯检验、检测机构或者其他具备相应资质的单位进行检验或者安全评估，并在电梯的显著位置公布安全评估结论：
（一）电梯故障率高，影响正常使用的；
（二）受水灾、火灾、地震等灾害影响电梯安全运行的；
（三）达到设计使用年限或者次数，需要继续使用的；
（四）其他需要进行安全评估的。
任一情形 · 「电梯有下列情形之一的，电梯使用管理单位或者电梯所有权人应当委托电梯检验、检测机构或者其他具备相应资质的单位进行检验或者安全评估，并在电梯的显著位置公布安全评估结论：」
-/
def check_7071c553e9c2_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7071c553e9c2_19 (x1 x2 x3 x4 : Bool) :
    check_7071c553e9c2_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7071c553e9c2_19, and_assoc]
example : (check_7071c553e9c2_19 false false false false, check_7071c553e9c2_19 false false false true, check_7071c553e9c2_19 true false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第二十四条　电梯检验、检测机构依法从事电梯检验、检测工作，应当履行下列职责：
（一）受理检验、检测申请后，应当在十个工作日内实施现场检验、检测，并在检验、检测完成后十个工作日内客观、公正地出具检验、检测报告；
（二）建立电梯检验、检测数据库，在出具检验、检测报告后三个工作日内，向特种设备安全监督管理系统上传电梯检验、检测信息；
（三）在检验、检测时，对远程监测装置的安装、使用和维护保养情况进行检查；
（四）电梯经检验、检测不符合安全技术规范规定的，应当出具检验、检测意见通知书，提出整改项目和整改期限；逾期未整改的，自整改期限届满之日起十个工作日内出具检验、检测不合格报告，并向市场监督管理部门书面报告检验、检测不合格情况;
（五）在检验、检测活动中发现电梯存在严重事故隐患的，立即报告市场监督管理部门；
（六）法律、法规规定的其他职责。
工作日数余量 · 「三个工作日内」
-/
def check_7071c553e9c2_24 := remaining .workday 3
theorem rule_7071c553e9c2_24 (used : Nat) :
    (∃ r : Int, check_7071c553e9c2_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_7071c553e9c2_24 .workday 2, check_7071c553e9c2_24 .workday 3, check_7071c553e9c2_24 .workday 4, check_7071c553e9c2_24 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第三十四条　电梯生产、经营、使用、维护保养和检验、检测单位有下列情形之一的，市场监督管理部门应当约谈其主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患，约谈情况向社会公开：
（一）发生电梯事故的；
（二）存在违法违规行为的；
（三）存在严重安全隐患未及时消除的；
（四）其他需要约谈的情形。
任一情形 · 「电梯生产、经营、使用、维护保养和检验、检测单位有下列情形之一的，市场监督管理部门应当约谈其主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患，约谈情况向社会公开：」
-/
def check_7071c553e9c2_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7071c553e9c2_34 (x1 x2 x3 x4 : Bool) :
    check_7071c553e9c2_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7071c553e9c2_34, and_assoc]
example : (check_7071c553e9c2_34 false false false false, check_7071c553e9c2_34 false false false true, check_7071c553e9c2_34 true false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第四十三条　违反本条例第十条规定，电梯生产、经营、维护保养单位在电梯控制系统中设置或者变相设置技术障碍，影响电梯的正常使用和维护保养的，由市、旗区人民政府市场监督管理部门责令限期改正；逾期未改正的，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_7071c553e9c2_43 := inBand 1000000 5000000
theorem rule_7071c553e9c2_43 (fen : Nat) :
    check_7071c553e9c2_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7071c553e9c2_43 999999, check_7071c553e9c2_43 1000000, check_7071c553e9c2_43 5000000, check_7071c553e9c2_43 5000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第四十四条　违反本条例第十一条第三款规定，受委托单位转包、分包或者变相转包、分包电梯安装、改造、修理业务的，由市、旗区人民政府市场监督管理部门责令改正，处以2万元以上3万元以下罚款。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def check_7071c553e9c2_44 := inBand 2000000 3000000
theorem rule_7071c553e9c2_44 (fen : Nat) :
    check_7071c553e9c2_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_7071c553e9c2_44 1999999, check_7071c553e9c2_44 2000000, check_7071c553e9c2_44 3000000, check_7071c553e9c2_44 3000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第四十五条　违反本条例第十三条规定，电梯改造完成后，电梯改造单位未更换产品铭牌，标明相关信息的，由市、旗区人民政府市场监督管理部门责令限期改正；逾期未改正的，处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_7071c553e9c2_45 := inBand 200000 1000000
theorem rule_7071c553e9c2_45 (fen : Nat) :
    check_7071c553e9c2_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7071c553e9c2_45 199999, check_7071c553e9c2_45 200000, check_7071c553e9c2_45 1000000, check_7071c553e9c2_45 1000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第四十六条　电梯使用管理单位违反本条例第十六条规定，有下列情形之一的，由市、旗区人民政府市场监督管理部门责令限期改正；逾期未改正的，处以1万元以上3万元以下罚款：
（一）未保持应急救援通道畅通、保证紧急报警装置和通话装置有效使用的，未安排值班人员在电梯运行期间在岗值守的；
（二）未在电梯显著位置张贴本单位应急救援电话、使用标志的；
（三）未对电梯轿厢内、自动扶梯和自动人行道出入口实施实时监控或者监控数据保存不足一个月的；
（四）未对维护保养进行现场监督和确认的；
（五）未选装具有明确质量保证期限且符合安全技术规范、标准规定的电梯零部件和安全保护装置的；
（六）未按照规定组织应急演练的。
电梯发生困人故障或者事故后，电梯使用管理单位未按照本条例第三十九条规定开展应急救援或者组织排险抢救的，由市、旗区人民政府市场监督管理部门处以2万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_7071c553e9c2_46 := inBand 1000000 3000000
theorem rule_7071c553e9c2_46 (fen : Nat) :
    check_7071c553e9c2_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7071c553e9c2_46 999999, check_7071c553e9c2_46 1000000, check_7071c553e9c2_46 3000000, check_7071c553e9c2_46 3000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第四十七条　物业服务人违反本条例第十七条规定，有下列情形之一的，由市、旗区人民政府住房和城乡建设部门责令限期改正；逾期未改正的，处以1万元以上5万元以下罚款：
（一）未按照规定公布电梯安全管理相关记录或者电梯运行费用情况的；
（二）退出项目管理前，未按照规定移交符合安全技术规范的电梯或者电梯安全技术档案的；
（三）以业主未交纳物业服务费为由限制业主乘用电梯的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_7071c553e9c2_47 := inBand 1000000 5000000
theorem rule_7071c553e9c2_47 (fen : Nat) :
    check_7071c553e9c2_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7071c553e9c2_47 999999, check_7071c553e9c2_47 1000000, check_7071c553e9c2_47 5000000, check_7071c553e9c2_47 5000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第四十九条　电梯维护保养单位违反本条例第二十一条规定，有下列情形之一的，由市、旗区人民政府市场监督管理部门责令限期改正；逾期未改正的，处以1万元以上5万元以下罚款：
（一）未在电梯显著位置标明本单位的名称、应急救援和投诉电话号码的；
（二）未与电梯使用管理单位签订维护保养合同或者将电梯维护保养业务转包、分包给其他单位或者个人的；
（三）短接安全回路和安全保护装置，影响电梯安全运行的；
（四）未按照规定处置电梯故障或者事故隐患的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_7071c553e9c2_49 := inBand 1000000 5000000
theorem rule_7071c553e9c2_49 (fen : Nat) :
    check_7071c553e9c2_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7071c553e9c2_49 999999, check_7071c553e9c2_49 1000000, check_7071c553e9c2_49 5000000, check_7071c553e9c2_49 5000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第五十一条　电梯检验、检测机构违反本条例第二十四条规定，有下列情形之一的，由市、旗区人民政府市场监督管理部门责令限期改正；逾期未改正的，处以1万元以上3万元以下罚款：
（一）受理检验、检测申请后未按照规定时间实施现场检验、检测或者出具检验、检测报告的；
（二）未按照规定时间上传电梯检验、检测信息的；
（三）未向市场监督管理部门书面报告检验、检测不合格情况的。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_7071c553e9c2_51 := inBand 1000000 3000000
theorem rule_7071c553e9c2_51 (fen : Nat) :
    check_7071c553e9c2_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7071c553e9c2_51 999999, check_7071c553e9c2_51 1000000, check_7071c553e9c2_51 3000000, check_7071c553e9c2_51 3000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文
第三十二条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_64b1d751ff19_32 := reached 20240601
theorem rule_64b1d751ff19_32 (d : Nat) (h : check_64b1d751ff19_32 d) (later : Nat) (le : d ≤ later) :
    check_64b1d751ff19_32 later := reached_later h le
example : ¬ check_64b1d751ff19_32 20240531 ∧ check_64b1d751ff19_32 20240601 := by
  unfold check_64b1d751ff19_32 reached
  decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文
第十八条　在集中式饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建生物发酵、冶炼、炼焦、炼油、化工、制药、印染等对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）堆放、倾倒和填埋垃圾、工业废渣、粪便以及其他废弃物；
（三）从事可能严重影响集中式饮用水水源水量或者水质的矿产资源勘查、开采等活动；
（四）利用渗井、废弃矿井、废弃井孔等排放工业废水、生活污水、矿坑水；
（五）超过标准使用农药、化肥、含磷洗涤剂；
（六）法律、法规规定的其他可能污染集中式饮用水水源的行为。
禁止行为 · 「在集中式饮用水水源准保护区内，禁止下列行为：」
-/
def check_97982fe04933_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_97982fe04933_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_97982fe04933_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_97982fe04933_18, and_assoc]
example : (check_97982fe04933_18 false false false false false false, check_97982fe04933_18 false false false false false true, check_97982fe04933_18 true false false false false false) =
    (false, true, true) := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文
第三十九条　违反本条例第二十五条第一项规定，未按照河道采砂许可证规定的开采地点、期限、范围、深度、作业方式进行采砂的，由旗区人民政府水行政主管部门责令停止违法行为，没收违法开采的砂石和违法所得，并处违法开采的砂石货值金额一倍以上二倍以下的罚款。
违反本条例第二十五条第三项规定，未及时回填采砂坑道的，由旗区人民政府水行政主管部门责令改正，处1万元以上10万元以下的罚款；拒不改正的，处10万元以上50万元以下的罚款。
违反本条例第二十五条第五项规定，在禁采区、禁采期进行采砂活动的，由旗区人民政府水行政主管部门责令停止违法行为，没收开采的砂石和违法所得，并处货值金额二倍以上二十倍以下的罚款；货值金额不足10万元的，并处20万元以上200万元以下的罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_149fc2916d13_39 := inBand 1000000 10000000
theorem rule_149fc2916d13_39 (fen : Nat) :
    check_149fc2916d13_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_149fc2916d13_39 999999, check_149fc2916d13_39 1000000, check_149fc2916d13_39 10000000, check_149fc2916d13_39 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
