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

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文
第二十九条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_76077ec60450_29 := reached 20210901
theorem rule_76077ec60450_29 (d : Nat) (h : check_76077ec60450_29 d) (later : Nat) (le : d ≤ later) :
    check_76077ec60450_29 later := reached_later h le
example : ¬ check_76077ec60450_29 20210831 ∧ check_76077ec60450_29 20210901 := by
  unfold check_76077ec60450_29 reached
  decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文
第五十八条　本条例自2018年4月10日起施行。
施行日 · 「本条例自2018年4月10日起施行。」
-/
def check_d308f6e77b95_58 := reached 20180410
theorem rule_d308f6e77b95_58 (d : Nat) (h : check_d308f6e77b95_58 d) (later : Nat) (le : d ≤ later) :
    check_d308f6e77b95_58 later := reached_later h le
example : ¬ check_d308f6e77b95_58 20180409 ∧ check_d308f6e77b95_58 20180410 := by
  unfold check_d308f6e77b95_58 reached
  decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第十条　养犬人应当按照下列时限持动物诊疗机构出具的犬只免疫证明，到居住地公安机关办理养犬登记，取得养犬证：
（一）幼犬出生满九十日起三十日内；
（二）已经接种犬狂犬病免疫的，有效期届满前；
（三）其他犬只自养犬人取得犬只之日起十五日内。
养犬登记有效期为登记日至犬只狂犬病免疫有效期届满之日。期满后继续饲养的，养犬人应当在有效期届满前三十日内持犬只免疫证明办理养犬延续登记。
日数余量 · 「自养犬人取得犬只之日起十五日内」
-/
def check_3a41ff4b21d5_10 := remaining .day 15
theorem rule_3a41ff4b21d5_10 (used : Nat) :
    (∃ r : Int, check_3a41ff4b21d5_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3a41ff4b21d5_10 .day 14, check_3a41ff4b21d5_10 .day 15, check_3a41ff4b21d5_10 .day 16, check_3a41ff4b21d5_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第十一条　养犬人应当具备下列条件：
（一）有完全民事行为能力；
（二）有固定住所且独户居住；
（三）保证犬只正常活动和健康生长、不占用公共资源、不影响其他居民正常生活的必要条件；
（四）无遗弃、虐待犬只及其他涉犬违法行为；
（五）完成公安机关免费提供的养犬管理法规学习和养犬常识培训。
全部条件 · 「养犬人应当具备下列条件：」
-/
def check_3a41ff4b21d5_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_3a41ff4b21d5_11 (x1 x2 x3 x4 x5 : Bool) :
    check_3a41ff4b21d5_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_3a41ff4b21d5_11, and_assoc]
example : (check_3a41ff4b21d5_11 true true true true true, check_3a41ff4b21d5_11 true true true true false, check_3a41ff4b21d5_11 false true true true true) =
    (true, false, false) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第十三条　公安机关收到申请人提交的相关材料后，经审查符合养犬登记条件的，应当在五个工作日内作出准予登记的决定，发放养犬证、智能犬牌。不符合养犬登记条件的，应当说明理由，并告知申请人在七日内自行处理犬只或者送交犬留置所。
智能犬牌的成本费用由养犬人承担。
工作日数余量 · 「五个工作日内」
-/
def check_3a41ff4b21d5_13 := remaining .workday 5
theorem rule_3a41ff4b21d5_13 (used : Nat) :
    (∃ r : Int, check_3a41ff4b21d5_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3a41ff4b21d5_13 .workday 4, check_3a41ff4b21d5_13 .workday 5, check_3a41ff4b21d5_13 .workday 6, check_3a41ff4b21d5_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第十四条　养犬人将犬只转让、赠与的，受让者应当自受让之日起十五日内，持原养犬证到养犬登记办理点办理变更手续。
养犬人居住地变更的，应当自变更之日起七日内，到养犬登记办理点办理变更手续。
日数余量 · 「自受让之日起十五日内」
-/
def check_3a41ff4b21d5_14 := remaining .day 15
theorem rule_3a41ff4b21d5_14 (used : Nat) :
    (∃ r : Int, check_3a41ff4b21d5_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3a41ff4b21d5_14 .day 14, check_3a41ff4b21d5_14 .day 15, check_3a41ff4b21d5_14 .day 16, check_3a41ff4b21d5_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第十七条　犬只死亡或者失踪的，养犬人应当自犬只死亡或者失踪之日起十五日内，到养犬登记办理点办理养犬证注销手续。
养犬人因故放弃所饲养的犬只，应当将犬只送交犬留置所，并在十五日内到养犬登记办理点办理注销手续。
日数余量 · 「自犬只死亡或者失踪之日起十五日内」
-/
def check_3a41ff4b21d5_17 := remaining .day 15
theorem rule_3a41ff4b21d5_17 (used : Nat) :
    (∃ r : Int, check_3a41ff4b21d5_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3a41ff4b21d5_17 .day 14, check_3a41ff4b21d5_17 .day 15, check_3a41ff4b21d5_17 .day 16, check_3a41ff4b21d5_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第二十条　养犬人不得有下列行为：
（一）放任犬吠影响他人正常工作、生活；
（二）放任犬只在城市道路上影响交通秩序和安全；
（三）放任犬只影响环境卫生、破坏公共设施；
（四）放任、驱使犬只恐吓、伤害他人；
（五）在楼道等公共区域饲养犬只；
（六）中小学以及幼儿园上学放学时在校门周边遛犬；
（七）遗弃、虐待犬只；
（八）违反法律、法规规定的其他行为。
禁止行为 · 「养犬人不得有下列行为：」
-/
def check_3a41ff4b21d5_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3a41ff4b21d5_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3a41ff4b21d5_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3a41ff4b21d5_20, and_assoc]
example : (check_3a41ff4b21d5_20 false false false false false false false false, check_3a41ff4b21d5_20 false false false false false false false true, check_3a41ff4b21d5_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第三十三条　违反本条例第九条规定，养犬人未按照规定办理养犬登记擅自养犬的，责令限期办理养犬登记手续；逾期未办理的，由公安机关没收犬只，并处每只犬一千元罚款。养犬人未按规定对犬只进行狂犬病免疫的，由畜牧业管理部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由畜牧业管理部门委托动物诊疗机构、无害化处理场所等代作处理，所需处理费用由养犬人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3a41ff4b21d5_33 := inBand 100000 500000
theorem rule_3a41ff4b21d5_33 (fen : Nat) :
    check_3a41ff4b21d5_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3a41ff4b21d5_33 99999, check_3a41ff4b21d5_33 100000, check_3a41ff4b21d5_33 500000, check_3a41ff4b21d5_33 500001) =
    (false, true, true, false) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第三十四条　违反本条例第十四条规定，养犬人未按照规定办理变更手续的，责令限期办理相关手续；逾期未办理的，由公安机关没收犬只，注销养犬证，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3a41ff4b21d5_34 := inBand 50000 100000
theorem rule_3a41ff4b21d5_34 (fen : Nat) :
    check_3a41ff4b21d5_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3a41ff4b21d5_34 49999, check_3a41ff4b21d5_34 50000, check_3a41ff4b21d5_34 100000, check_3a41ff4b21d5_34 100001) =
    (false, true, true, false) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第三十五条　违反本条例第十九条第一项、第三项规定，携犬出户未遵守有关规定的，由公安机关予以警告，可并处五十元以上二百元以下罚款，情节严重的，没收犬只，注销养犬证。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3a41ff4b21d5_35 := inBand 5000 20000
theorem rule_3a41ff4b21d5_35 (fen : Nat) :
    check_3a41ff4b21d5_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3a41ff4b21d5_35 4999, check_3a41ff4b21d5_35 5000, check_3a41ff4b21d5_35 20000, check_3a41ff4b21d5_35 20001) =
    (false, true, true, false) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第三十六条　违反本条例第十九条第二项规定，养犬人未及时清除犬只粪便的，在居民住宅区以外的由城市管理行政执法部门责令改正；拒不改正的，处一百元以上二百元以下罚款。在居民住宅区内的，由物业服务企业劝其改正；拒不改正的，由物业服务企业向公安机关报告，由公安机关处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_3a41ff4b21d5_36 := inBand 10000 20000
theorem rule_3a41ff4b21d5_36 (fen : Nat) :
    check_3a41ff4b21d5_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_3a41ff4b21d5_36 9999, check_3a41ff4b21d5_36 10000, check_3a41ff4b21d5_36 20000, check_3a41ff4b21d5_36 20001) =
    (false, true, true, false) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第三十八条　违反本条例第二十条第二项和第五项规定，养犬人放任犬只在城市道路上影响交通秩序和安全或者在楼道等公共区域饲养犬只的，由公安机关予以警告，可并处五十元以上二百元以下罚款，情节严重的，没收犬只，注销养犬证。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3a41ff4b21d5_38 := inBand 5000 20000
theorem rule_3a41ff4b21d5_38 (fen : Nat) :
    check_3a41ff4b21d5_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3a41ff4b21d5_38 4999, check_3a41ff4b21d5_38 5000, check_3a41ff4b21d5_38 20000, check_3a41ff4b21d5_38 20001) =
    (false, true, true, false) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第四十条　违反本条例第二十一条、第二十二条规定，携带犬只进入犬只禁入场所、区域，或者在临时禁止携犬进入的区域和时间内遛犬的，由公安机关予以警告，可并处二百元以上五百元以下罚款，情节严重的，没收犬只，注销养犬证。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3a41ff4b21d5_40 := inBand 20000 50000
theorem rule_3a41ff4b21d5_40 (fen : Nat) :
    check_3a41ff4b21d5_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3a41ff4b21d5_40 19999, check_3a41ff4b21d5_40 20000, check_3a41ff4b21d5_40 50000, check_3a41ff4b21d5_40 50001) =
    (false, true, true, false) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第四十一条　违反本条例第三十一条规定，未暂存犬只的养犬登记证并将复印件存入档案的，由公安机关责令限期整改；逾期未整改的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3a41ff4b21d5_41 := inBand 50000 100000
theorem rule_3a41ff4b21d5_41 (fen : Nat) :
    check_3a41ff4b21d5_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3a41ff4b21d5_41 49999, check_3a41ff4b21d5_41 50000, check_3a41ff4b21d5_41 100000, check_3a41ff4b21d5_41 100001) =
    (false, true, true, false) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第四十三条　负有养犬管理职责的部门及其工作人员有下列行为之一的，由监察机关或者上级主管部门依法给予处分：
（一）对符合条件的养犬登记申请人不予办理养犬登记或者故意拖延的；
（二）接到投诉、举报，不依法处理或者相互推诿的；
（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「负有养犬管理职责的部门及其工作人员有下列行为之一的，由监察机关或者上级主管部门依法给予处分：」
-/
def check_3a41ff4b21d5_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3a41ff4b21d5_43 (x1 x2 x3 : Bool) :
    check_3a41ff4b21d5_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3a41ff4b21d5_43, and_assoc]
example : (check_3a41ff4b21d5_43 false false false, check_3a41ff4b21d5_43 false false true, check_3a41ff4b21d5_43 true false false) =
    (false, true, true) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第四十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_3a41ff4b21d5_45 := reached 20240101
theorem rule_3a41ff4b21d5_45 (d : Nat) (h : check_3a41ff4b21d5_45 d) (later : Nat) (le : d ≤ later) :
    check_3a41ff4b21d5_45 later := reached_later h le
example : ¬ check_3a41ff4b21d5_45 20231231 ∧ check_3a41ff4b21d5_45 20240101 := by
  unfold check_3a41ff4b21d5_45 reached
  decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第二十一条　热经营企业不得有下列行为：
（一）擅自转让、出租供热经营项目；
（二）擅自将运行的主要供热设施变卖；
（三）擅自停业、歇业、弃管；
（四）擅自转让、移交、接管供热设施、供热区域；
（五）对供热设施不履行养护、维修和更新改造义务；
（六）供热设施不符合环保、节能、安全技术规范和标准要求；
（七）在定期考核中供热质量不达标，热用户投诉量大，对存在问题长期不予解决，严重影响公共利益；
（八）法律、法规禁止的其他行为。
禁止行为 · 「热经营企业不得有下列行为：」
-/
def check_940757cafb8c_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_940757cafb8c_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_940757cafb8c_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_940757cafb8c_21, and_assoc]
example : (check_940757cafb8c_21 false false false false false false false false, check_940757cafb8c_21 false false false false false false false true, check_940757cafb8c_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第三十条　有下列情形之一的，不予办理停止用热：
（一）非分户供热的；
（二）新建建筑保修期第一年内的；
（三）危害公共供热设施安全运行的。
任一情形 · 「有下列情形之一的，不予办理停止用热：」
-/
def check_940757cafb8c_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_940757cafb8c_30 (x1 x2 x3 : Bool) :
    check_940757cafb8c_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_940757cafb8c_30, and_assoc]
example : (check_940757cafb8c_30 false false false, check_940757cafb8c_30 false false true, check_940757cafb8c_30 true false false) =
    (false, true, true) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第三十二条　未经热经营企业同意，热用户不得有下列行为：
（一）改动室内供热设施，影响其他热用户供热质量；
（二）故意损坏或者擅自拆改、连接、移动公共供热设施；
（三）增加水循环装置或者放水装置；
（四）改变热用途或者扩大用热面积；
（五）改动热计量及温控装置；
（六）阻碍热经营企业对供热设施进行维护、管理；
（七）其他影响供热设施正常运行和供热质量的行为。
禁止行为 · 「未经热经营企业同意，热用户不得有下列行为：」
-/
def check_940757cafb8c_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_940757cafb8c_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_940757cafb8c_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_940757cafb8c_32, and_assoc]
example : (check_940757cafb8c_32 false false false false false false false, check_940757cafb8c_32 false false false false false false true, check_940757cafb8c_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第四十四条　违反本条例规定，热生产企业或者热经营企业未按照供热主管部门根据供热专项规划统筹安排确定的管网布局，擅自为建设单位接入供热管网的，由城市供热主管部门处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_940757cafb8c_44 := inBand 5000000 10000000
theorem rule_940757cafb8c_44 (fen : Nat) :
    check_940757cafb8c_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_940757cafb8c_44 4999999, check_940757cafb8c_44 5000000, check_940757cafb8c_44 10000000, check_940757cafb8c_44 10000001) =
    (false, true, true, false) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第四十五条　违反本条例规定，建设单位未按照城市供热主管部门确定的供热方案配套建设供热设施的，由城市供热主管部门给予警告，责令限期改正；逾期不改正的，处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_940757cafb8c_45 := inBand 3000000 10000000
theorem rule_940757cafb8c_45 (fen : Nat) :
    check_940757cafb8c_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_940757cafb8c_45 2999999, check_940757cafb8c_45 3000000, check_940757cafb8c_45 10000000, check_940757cafb8c_45 10000001) =
    (false, true, true, false) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第四十七条　违反本条例规定，热经营企业未取得供热经营许可证擅自经营供热的，由城市供热主管部门责令停止经营，并处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_940757cafb8c_47 := inBand 5000000 10000000
theorem rule_940757cafb8c_47 (fen : Nat) :
    check_940757cafb8c_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_940757cafb8c_47 4999999, check_940757cafb8c_47 5000000, check_940757cafb8c_47 10000000, check_940757cafb8c_47 10000001) =
    (false, true, true, false) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第四十八条　违反本条例规定，热经营企业擅自变更供热区域、供热方式的，由城市供热主管部门责令改正，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_940757cafb8c_48 := inBand 1000000 3000000
theorem rule_940757cafb8c_48 (fen : Nat) :
    check_940757cafb8c_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_940757cafb8c_48 999999, check_940757cafb8c_48 1000000, check_940757cafb8c_48 3000000, check_940757cafb8c_48 3000001) =
    (false, true, true, false) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第五十一条　违反本条例规定，未经热经营企业同意，热用户有下列行为之一的，由城市供热主管部门给予警告，并责令限期改正；逾期未改正的，对个人处以五百元以上三千元以下的罚款，对单位处以三千元以上一万元以下的罚款；造成经济损失的，应当依法赔偿：
（一）改动室内供热设施，影响其他热用户供热质量；
（二）增加水循环装置或者放水装置；
（三）改变热用途或者扩大用热面积；
（四）改动热计量及温控装置；
（五）阻碍热经营企业对供热设施进行维护、管理；
（六）其他影响供热设施正常运行和供热质量的行为。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_940757cafb8c_51 := inBand 50000 300000
theorem rule_940757cafb8c_51 (fen : Nat) :
    check_940757cafb8c_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_940757cafb8c_51 49999, check_940757cafb8c_51 50000, check_940757cafb8c_51 300000, check_940757cafb8c_51 300001) =
    (false, true, true, false) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第五十二条　违反本条例规定，故意损坏或者擅自拆改、连接、移动公共供热设施的，由城市供热主管部门责令限期改正；逾期未改正的，对个人处以五百元以上三千元以下的罚款，对单位处以三千元以上一万元以下的罚款；造成经济损失的，应当依法赔偿。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_940757cafb8c_52 := inBand 50000 300000
theorem rule_940757cafb8c_52 (fen : Nat) :
    check_940757cafb8c_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_940757cafb8c_52 49999, check_940757cafb8c_52 50000, check_940757cafb8c_52 300000, check_940757cafb8c_52 300001) =
    (false, true, true, false) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第五十三条　违反本条例规定，有下列行为之一的，由城市供热主管部门责令停止危害行为，未造成供热设施损坏但拒不停止危害行为的，处以二千元罚款；造成供热设施损坏的，除责令赔偿外，处以五千元以上三万元以下罚款：
（一）修建建筑物、构筑物；
（二）挖掘、打桩、植树、爆破、钻探等；
（三）向供热管线地沟排放污水、倾倒废弃物；
（四）压埋供热管线、井盖，破坏或者擅自移动、拆除供热管线、阀门、仪表、热计量等供热设施；
（五）利用供热管线及支架架设线路或者悬挂物体。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_940757cafb8c_53 := inBand 500000 3000000
theorem rule_940757cafb8c_53 (fen : Nat) :
    check_940757cafb8c_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_940757cafb8c_53 499999, check_940757cafb8c_53 500000, check_940757cafb8c_53 3000000, check_940757cafb8c_53 3000001) =
    (false, true, true, false) := by decide

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文
第三十一条　违反本条例第二十八条规定，由城市管理行政执法部门按下列办法处罚：
（一）违反第一项规定，随地吐痰、便溺的，责令自行清除；拒不清除的，处二十元以上一百元以下罚款。
（二）违反第二项规定，乱扔瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等废弃物，乱倒个人产生的生活垃圾的，责令改正，处一百元以上一千元以下罚款。
（三）违反第三项规定，攀折树木，在树木上钉栓刻划，践踏草坪、采摘花果的，责令停止侵害，可以并处五十元以上二百元以下罚款；造成损失的，依法承担赔偿责任。
（四）违反第四项规定，焚烧枯枝落叶、杂物及其他产生烟尘污染的物质的，责令改正，可以处五百元以上两千元以下罚款。
（五）违反第十项规定，采用刻画、喷涂、胶贴等难以清除的方式进行广告宣传的，责令清除，对行为人处一千元以上五千元以下罚款；对组织者处五千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下罚款；在刻画、喷涂、胶贴的广告中标明其通信工具号码的，通知违法行为人到指定地点接受处理，并通知电信部门暂停该通信工具号码的使用，有关电信部门应当在接到通知后予以暂停使用。违法行为人接受处理的，应当及时通知有关电信部门予以恢复使用。暂停及重新开通号码等所需费用由违法行为人承担。
（六）违反第十三项规定，携带准入宠物进入公园和广场时，未及时清理宠物排泄物的，责令改正；拒不改正的，处一百元以上二百元以下罚款。
（七）违反第十五项规定，擅自设置大型户外广告牌影响市容的，责令停止违法行为，限期清理或者采取其他补救措施，并处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_eabaa9c45c24_31 := inBand 2000 10000
theorem rule_eabaa9c45c24_31 (fen : Nat) :
    check_eabaa9c45c24_31 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_eabaa9c45c24_31 1999, check_eabaa9c45c24_31 2000, check_eabaa9c45c24_31 10000, check_eabaa9c45c24_31 10001) =
    (false, true, true, false) := by decide

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文
第三十二条　公园和广场管理机构及其工作人员未履行本条例规定的职责，有下列行为之一的，由住房和城乡建设部门责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违规在公园和广场范围内进行建设，或者非法开设商业服务项目的；
（二）擅自改变公园和广场功能，进行过度经营性开发的；
（三）将公园和广场管理用房用于经营的；
（四）滥用职权、玩忽职守、徇私舞弊等其他违法行为。
任一情形 · 「公园和广场管理机构及其工作人员未履行本条例规定的职责，有下列行为之一的，由住房和城乡建设部门责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_eabaa9c45c24_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eabaa9c45c24_32 (x1 x2 x3 x4 : Bool) :
    check_eabaa9c45c24_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eabaa9c45c24_32, and_assoc]
example : (check_eabaa9c45c24_32 false false false false, check_eabaa9c45c24_32 false false false true, check_eabaa9c45c24_32 true false false false) =
    (false, true, true) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文
第二十九条　违反本条例第九条第二款规定,责任区的责任人未履行清扫保洁责任的,由城市市容和环境卫生行政主管部门予以警告、责令限期改正;逾期不改正的,处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_aa906319a45d_29 := inBand 20000 100000
theorem rule_aa906319a45d_29 (fen : Nat) :
    check_aa906319a45d_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_aa906319a45d_29 19999, check_aa906319a45d_29 20000, check_aa906319a45d_29 100000, check_aa906319a45d_29 100001) =
    (false, true, true, false) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文
第三十一条　违反本条例第十五条第一款规定,在城市建筑物、构筑物、其他设施、道路张贴宣传品、涂写广告，利用条幅、旗帜、充气装置、实物造型等载体设置宣传品的,由城市市容和环境卫生行政主管部门予以警告、责令限期改正;逾期不改正的,处以五百元以上二千元以下罚款;情节严重的,处以二千元以上一万元以下罚款。
违反本条例第十五条第三款规定，未经城市市容和环境卫生行政主管部门同意,设置大型户外广告，由城市市容和环境卫生行政主管部门责令停止违法行为、限期清理或者采取其他补救措施,并处以一千元以上五千元以下罚款;情节严重的,处以五千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_aa906319a45d_31 := inBand 50000 200000
theorem rule_aa906319a45d_31 (fen : Nat) :
    check_aa906319a45d_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_aa906319a45d_31 49999, check_aa906319a45d_31 50000, check_aa906319a45d_31 200000, check_aa906319a45d_31 200001) =
    (false, true, true, false) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文
第三十二条　违反本条例第十六条规定,
单位和个人擅自占用城市道路、广场、桥梁、地下通道及其他公共场地摆摊设点、经营、生产加工、堆放商品物品等，由城市市容和环境卫生行政主管部门责令限期改正;逾期不改正的,处以五十元以上二百元以下罚款。擅自开办集贸市场的,
由城市市容和环境卫生行政主管部门责令限期改正;逾期不改正的,处以五百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_aa906319a45d_32 := inBand 5000 20000
theorem rule_aa906319a45d_32 (fen : Nat) :
    check_aa906319a45d_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_aa906319a45d_32 4999, check_aa906319a45d_32 5000, check_aa906319a45d_32 20000, check_aa906319a45d_32 20001) =
    (false, true, true, false) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文
第三十四条　违反本条例第二十五条规定，作业单位在建设、维修、清疏、更换各类公共设施未及时清除、随意乱堆乱放废弃物的，由城市市容和环境卫生行政主管部门责令限期改正;逾期不改正的,处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_aa906319a45d_34 := inBand 5000 20000
theorem rule_aa906319a45d_34 (fen : Nat) :
    check_aa906319a45d_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_aa906319a45d_34 4999, check_aa906319a45d_34 5000, check_aa906319a45d_34 20000, check_aa906319a45d_34 20001) =
    (false, true, true, false) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文
第三十五条　违反本条例第二十七条规定，由城市市容和环境卫生行政主管部门责令限期改正,拒不改正的,按以下规定处以罚款:
(一)随地吐痰、便溺;乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等，处以二十元以上一百元以下罚款;
(二)乱倒垃圾、污水、粪便,乱弃动物尸体及各类废弃物，抛撒、焚烧祭祀物品的;
车内的垃圾、废弃物向公共道路及其他非垃圾收纳场所抛撒、倾倒的，处以一百元以上五百元以下罚款;
(三)在露天场所或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物，处以二百元以上五百元以下罚款。其他有关环境保护的法律、行政法规另有规定的,从其规定。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_aa906319a45d_35 := inBand 2000 10000
theorem rule_aa906319a45d_35 (fen : Nat) :
    check_aa906319a45d_35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_aa906319a45d_35 1999, check_aa906319a45d_35 2000, check_aa906319a45d_35 10000, check_aa906319a45d_35 10001) =
    (false, true, true, false) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文
第三十六条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_aa906319a45d_36 := reached 20211201
theorem rule_aa906319a45d_36 (d : Nat) (h : check_aa906319a45d_36 d) (later : Nat) (le : d ≤ later) :
    check_aa906319a45d_36 later := reached_later h le
example : ¬ check_aa906319a45d_36 20211130 ∧ check_aa906319a45d_36 20211201 := by
  unfold check_aa906319a45d_36 reached
  decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第七条　建筑垃圾的处置实行核准制度。
处置建筑垃圾的单位，应当依法向所在地县级以上城市管理部门提出申请。城市管理部门应当自接到申请之日起十个工作日内作出决定。符合条件的，予以核准，并颁发核准文件；不符合条件的，不予颁发，书面告知申请人并说明理由。
建筑垃圾处置核准的具体条件按照《建设部关于纳入国务院决定的十五项行政许可的条件的规定》及相关法律、法规的规定执行。
未经核准不得擅自处置建筑垃圾，不得处置超出核准范围的建筑垃圾。
禁止涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置核准文件。
工作日数余量 · 「自接到申请之日起十个工作日内」
-/
def check_3ab3ac688d78_7 := remaining .workday 10
theorem rule_3ab3ac688d78_7 (used : Nat) :
    (∃ r : Int, check_3ab3ac688d78_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3ab3ac688d78_7 .workday 9, check_3ab3ac688d78_7 .workday 10, check_3ab3ac688d78_7 .workday 11, check_3ab3ac688d78_7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第二十一条　违反本条例第七条规定，未经核准擅自处置建筑垃圾或者处置超出核准范围的建筑垃圾的，由城市管理部门责令限期改正，给予警告，对施工单位处一万元以上十万元以下罚款，对建设单位、运输建筑垃圾的单位处五千元以上三万元以下罚款。
涂改、倒卖、出租、出借或者以其他形式非法转让涉及建筑垃圾处置核准文件的，由城市管理部门予以警告、责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3ab3ac688d78_21 := inBand 1000000 10000000
theorem rule_3ab3ac688d78_21 (fen : Nat) :
    check_3ab3ac688d78_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3ab3ac688d78_21 999999, check_3ab3ac688d78_21 1000000, check_3ab3ac688d78_21 10000000, check_3ab3ac688d78_21 10000001) =
    (false, true, true, false) := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第二十二条　违反本条例第八条规定，由城市管理部门按照以下规定予以处罚：
（一）随意倾倒、抛撒或者堆放建筑垃圾的，责令限期改正；逾期不改正的，对单位处五千元以上三万元以下罚款，对个人处五十元以上二百元以下罚款。
（二）将建筑垃圾混入生活垃圾或者将危险废物混入建筑垃圾的，责令限期改正，给予警告，对单位处三千元以下罚款；对个人处二百元以下罚款。
工程施工单位擅自倾倒、抛撒或者堆放工程施工过程中产生的建筑垃圾的，依照《中华人民共和国固体废物污染环境防治法》的规定处罚。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_3ab3ac688d78_22 := inBand 500000 3000000
theorem rule_3ab3ac688d78_22 (fen : Nat) :
    check_3ab3ac688d78_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3ab3ac688d78_22 499999, check_3ab3ac688d78_22 500000, check_3ab3ac688d78_22 3000000, check_3ab3ac688d78_22 3000001) =
    (false, true, true, false) := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第二十三条　违反本条例第九条第一款规定，工程施工单位未编制建筑垃圾处理方案报备案的，由城市管理部门责令改正，处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_3ab3ac688d78_23 := inBand 10000000 100000000
theorem rule_3ab3ac688d78_23 (fen : Nat) :
    check_3ab3ac688d78_23 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_3ab3ac688d78_23 9999999, check_3ab3ac688d78_23 10000000, check_3ab3ac688d78_23 100000000, check_3ab3ac688d78_23 100000001) =
    (false, true, true, false) := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第二十四条　违反本条例第十条规定，工程施工单位未及时清运施工过程中产生的建筑垃圾的，由城市管理部门责令改正，处十万元以上一百万元以下罚款，没收违法所得。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_3ab3ac688d78_24 := inBand 10000000 100000000
theorem rule_3ab3ac688d78_24 (fen : Nat) :
    check_3ab3ac688d78_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_3ab3ac688d78_24 9999999, check_3ab3ac688d78_24 10000000, check_3ab3ac688d78_24 100000000, check_3ab3ac688d78_24 100000001) =
    (false, true, true, false) := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第二十五条　违反本条例第十六条第一款第三项规定，运输建筑垃圾沿途丢弃、遗撒的，由城市管理部门予以警告，责令限期改正，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3ab3ac688d78_25 := inBand 500000 2000000
theorem rule_3ab3ac688d78_25 (fen : Nat) :
    check_3ab3ac688d78_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3ab3ac688d78_25 499999, check_3ab3ac688d78_25 500000, check_3ab3ac688d78_25 2000000, check_3ab3ac688d78_25 2000001) =
    (false, true, true, false) := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文
第二十七条　城市管理部门核发建筑垃圾处置核准文件，有下列情形之一的，由其上级行政机关或者其他有权机关责令纠正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对不符合法定条件的申请人核发建筑垃圾处置核准文件或者超越法定职权核发建筑垃圾处置核准文件的；
（二）对符合条件的申请人不予核发建筑垃圾处置核准文件或者不在法定期限内核发建筑垃圾处置核准文件的。
任一情形 · 「城市管理部门核发建筑垃圾处置核准文件，有下列情形之一的，由其上级行政机关或者其他有权机关责令纠正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_3ab3ac688d78_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3ab3ac688d78_27 (x1 x2 : Bool) :
    check_3ab3ac688d78_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3ab3ac688d78_27]
example : (check_3ab3ac688d78_27 false false, check_3ab3ac688d78_27 false true, check_3ab3ac688d78_27 true false) =
    (false, true, true) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第二十五条　禁止下列损坏城市绿化和绿化设施的行为：
（一）损坏树木花草，践踏绿篱和草坪；
（二）利用树木、绿化设施作为支撑物或者固定物；
（三）在公园绿地的非指定区域轮滑、烧烤食品；
（四）损坏城市亭、台、廊、榭、置石等城市绿化设施；
（五）在城市绿地上擅自挖坑、采石、取土、焚烧；
（六）在城市绿地上停放车辆，设置摊点，堆放杂物，倾倒垃圾，排放污水、污物；
（七）在城市绿地内放养禽畜、打猎、种植蔬菜或者其他农作物；
（八）其他破坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列损坏城市绿化和绿化设施的行为：」
-/
def check_30543a89d603_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_30543a89d603_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_30543a89d603_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_30543a89d603_25, and_assoc]
example : (check_30543a89d603_25 false false false false false false false false, check_30543a89d603_25 false false false false false false false true, check_30543a89d603_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第三十四条　违反本条例第二十五条第一项至第三项规定的，责令停止违法行为，限期改正，可以并处五十元以上二百元以下罚款；情节严重的，可以并处二百元以上一千元以下罚款。
违反本条例第二十五条第四项至第八项规定的，责令停止违法行为，限期改正，可以并处二百元以上一千元以下罚款；情节严重的，可以并处一千元以上五千元以下罚款。
违反本条例第二十五条规定，造成损失的，责令其赔偿损失或者恢复原状。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_30543a89d603_34 := inBand 5000 20000
theorem rule_30543a89d603_34 (fen : Nat) :
    check_30543a89d603_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_30543a89d603_34 4999, check_30543a89d603_34 5000, check_30543a89d603_34 20000, check_30543a89d603_34 20001) =
    (false, true, true, false) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第三十六条　城市绿化主管部门和其他有关管理部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或上级主管部门给予处分：
（一）擅自改变规划绿地或者其他绿地性质和用途；
（二）擅自降低绿地率指标批准建设项目有关手续；
（三）擅自调整城市绿线；
（四）违法实施行政许可；
（五）违法实施行政处罚；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「城市绿化主管部门和其他有关管理部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或上级主管部门给予处分：」
-/
def check_30543a89d603_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_30543a89d603_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_30543a89d603_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_30543a89d603_36, and_assoc]
example : (check_30543a89d603_36 false false false false false false, check_30543a89d603_36 false false false false false true, check_30543a89d603_36 true false false false false false) =
    (false, true, true) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第三十七条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_30543a89d603_37 := reached 20200501
theorem rule_30543a89d603_37 (d : Nat) (h : check_30543a89d603_37 d) (later : Nat) (le : d ≤ later) :
    check_30543a89d603_37 later := reached_later h le
example : ¬ check_30543a89d603_37 20200430 ∧ check_30543a89d603_37 20200501 := by
  unfold check_30543a89d603_37 reached
  decide

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文
第二十八条　违反本条例第十九条规定，石油、化工及其他使用有机溶剂的化工企业未建立泄漏检测与修复制度的，由县级以上人民政府生态环境主管部门责令限期改正；逾期不改正的，处两万元以下的罚款；未采取措施对管道、设备、贮罐进行日常维护、维修，或者未采取措施减少物料泄漏，或者对泄漏的物料未及时收集处理的，由县级以上人民政府生态环境主管部门责令限期改正，处两万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「两万元以上二十万元以下的罚款」
-/
def check_ccb20c851112_28 := inBand 2000000 20000000
theorem rule_ccb20c851112_28 (fen : Nat) :
    check_ccb20c851112_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ccb20c851112_28 1999999, check_ccb20c851112_28 2000000, check_ccb20c851112_28 20000000, check_ccb20c851112_28 20000001) =
    (false, true, true, false) := by decide

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文
第二十九条　违反本条例第二十一条规定，石油勘探、开发、储运单位有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）对石油开发作业产生的套管气（伴生气）及其他可燃性气体未进行回收、处理或者综合利用的；
（二）油气集输过程未采用密闭集输工艺、未安装套管气回收装置的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_ccb20c851112_29 := inBand 2000000 20000000
theorem rule_ccb20c851112_29 (fen : Nat) :
    check_ccb20c851112_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ccb20c851112_29 1999999, check_ccb20c851112_29 2000000, check_ccb20c851112_29 20000000, check_ccb20c851112_29 20000001) =
    (false, true, true, false) := by decide

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文
第三十三条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_6158e2e1cca6_33 := reached 20211201
theorem rule_6158e2e1cca6_33 (d : Nat) (h : check_6158e2e1cca6_33 d) (later : Nat) (le : d ≤ later) :
    check_6158e2e1cca6_33 later := reached_later h le
example : ¬ check_6158e2e1cca6_33 20211130 ∧ check_6158e2e1cca6_33 20211201 := by
  unfold check_6158e2e1cca6_33 reached
  decide

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文
第三十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_cf90b48eede3_38 := reached 20240101
theorem rule_cf90b48eede3_38 (d : Nat) (h : check_cf90b48eede3_38 d) (later : Nat) (le : d ≤ later) :
    check_cf90b48eede3_38 later := reached_later h le
example : ¬ check_cf90b48eede3_38 20231231 ∧ check_cf90b48eede3_38 20240101 := by
  unfold check_cf90b48eede3_38 reached
  decide

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文
第四十条　违反本条例第十八条规定的，由县级以上爱卫会进行处罚。对吸烟者进行批评教育，并处五十元以上二百元以下的罚款；对禁烟场所经营者、管理者予以警告，责令限期改正，并可以处五十元以上五百元以下的罚款，逾期不整改的，处一千元以上五千元以下罚款；对未按要求开展禁烟的单位，由爱卫会责令限期改正，逾期不整改的，处以一千元以上五千元以下罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_a3af22f897c6_40 := inBand 5000 20000
theorem rule_a3af22f897c6_40 (fen : Nat) :
    check_a3af22f897c6_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a3af22f897c6_40 4999, check_a3af22f897c6_40 5000, check_a3af22f897c6_40 20000, check_a3af22f897c6_40 20001) =
    (false, true, true, false) := by decide

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文
第四十一条　违反本条例第十九条规定，有下列行为之一的，由县级以上爱卫会予以处罚：
(一)未按要求采取有效预防控制措施，致使病媒生物密度超过国家和省规定标准范围的，责令限期改正;逾期不改正的，处一千元以上五千元以下的罚款。
(二)病媒生物预防控制重点场所未设置病媒生物防制设施或者未进行经常性病媒生物灭杀的，责令其限期改正；逾期不改正的，处一千元以上三千元以下的罚款；
(三)从事病媒生物预防控制服务的单位开展病媒生物预防控制，不符合规定技术标准和操作规程的，责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_a3af22f897c6_41 := inBand 100000 500000
theorem rule_a3af22f897c6_41 (fen : Nat) :
    check_a3af22f897c6_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a3af22f897c6_41 99999, check_a3af22f897c6_41 100000, check_a3af22f897c6_41 500000, check_a3af22f897c6_41 500001) =
    (false, true, true, false) := by decide

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文
第四十六条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_a3af22f897c6_46 := reached 20220601
theorem rule_a3af22f897c6_46 (d : Nat) (h : check_a3af22f897c6_46 d) (later : Nat) (le : d ≤ later) :
    check_a3af22f897c6_46 later := reached_later h le
example : ¬ check_a3af22f897c6_46 20220531 ∧ check_a3af22f897c6_46 20220601 := by
  unfold check_a3af22f897c6_46 reached
  decide

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文
第三十二条　违反本条例第十六条规定，单位和个人未在指定的地点分类投放生活垃圾的，由市、县（市、区）城市管理主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_ce6447a3e0bb_32 := inBand 5000000 50000000
theorem rule_ce6447a3e0bb_32 (fen : Nat) :
    check_ce6447a3e0bb_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_ce6447a3e0bb_32 4999999, check_ce6447a3e0bb_32 5000000, check_ce6447a3e0bb_32 50000000, check_ce6447a3e0bb_32 50000001) =
    (false, true, true, false) := by decide

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文
第三十五条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_ce6447a3e0bb_35 := reached 20250901
theorem rule_ce6447a3e0bb_35 (d : Nat) (h : check_ce6447a3e0bb_35 d) (later : Nat) (le : d ≤ later) :
    check_ce6447a3e0bb_35 later := reached_later h le
example : ¬ check_ce6447a3e0bb_35 20250831 ∧ check_ce6447a3e0bb_35 20250901 := by
  unfold check_ce6447a3e0bb_35 reached
  decide

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文
第五条　本行政区域内自媒体和自然人应当成为弘扬正能量、服务本地经济社会发展的宣传力量，在利用和使用互联网过程中不得有下列行为：
（一）散布谣言，扰乱社会秩序或经济秩序，破坏社会稳定；
（二）捏造或歪曲事实评述交通、燃爆等重大事故灾难，重大突发公共卫生事件，地震、水灾、旱灾等自然灾害；
（三）发布传播损害国家机关信誉、肆意抹黑营商环境和城市形象的不实信息；
（四）对已经依法处理的信访问题捏造歪曲事实、诬告陷害他人；
（五）以发帖、回复、留言、弹幕等形式进行地域歧视，侮辱他人或捏造事实诽谤他人；
（六）宣扬封建迷信、暴力、恐怖，炒作绯闻、丑闻、劣迹或传播低俗、庸俗、媚俗等内容；
（七）为博取流量关注，故意制造热点话题，使用夸张标题编造和散布虚假信息，扰乱正常网络秩序；
（八）发布传播含有危害未成年人身心健康内容；
（九）其他影响网络文明环境的行为。
禁止行为 · 「本行政区域内自媒体和自然人应当成为弘扬正能量、服务本地经济社会发展的宣传力量，在利用和使用互联网过程中不得有下列行为：」
-/
def check_9cefe34b2d1a_5 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9cefe34b2d1a_5 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9cefe34b2d1a_5 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9cefe34b2d1a_5, and_assoc]
example : (check_9cefe34b2d1a_5 false false false false false false false false false, check_9cefe34b2d1a_5 false false false false false false false false true, check_9cefe34b2d1a_5 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文
第十五条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_9cefe34b2d1a_15 := reached 20230801
theorem rule_9cefe34b2d1a_15 (d : Nat) (h : check_9cefe34b2d1a_15 d) (later : Nat) (le : d ≤ later) :
    check_9cefe34b2d1a_15 later := reached_later h le
example : ¬ check_9cefe34b2d1a_15 20230731 ∧ check_9cefe34b2d1a_15 20230801 := by
  unfold check_9cefe34b2d1a_15 reached
  decide

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文
第四十四条　违反本条例第二十五条规定的行为，按下列规定处罚：
（一）在百人以上分散式饮用水水源保护范围内堆放人或兽用医疗垃圾的，由县级以上人民政府环境保护行政主管部门、卫生计生行政主管部门责令限期改正，可以处一千元以上一万元以下罚款； 
（二）在百人以上分散式饮用水水源保护范围内施用高残留、高毒农药的，由县级以上人民政府农业行政主管部门责令改正，并处一万元以上十万元以下罚款；
（三）在百人以上分散式饮用水水源保护范围内从事洗涤、游泳、旅游、放牧、水产养殖或者其他可能污染饮用水水体的活动的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，可以处一千元以上一万元以下罚款；
（四）在百人以上分散式饮用水水源保护范围内设立粪便、生活垃圾的收集、转运站的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，限期改正，可以处五百元以上五千元以下罚款；
（五）在百人以上分散式饮用水水源保护范围内建设畜禽养殖设施的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，可以处五百元以上五千元以下罚款。在饮用水水源保护范围内建设畜禽养殖场、养殖小区的，由县级以上地方人民政府环境保护行政主管部门责令停止违法行为，可以处一万元以上十万元以下罚款。
（六）在百人以上分散式饮用水水源保护范围内新建、改建、扩建排放污染物的其他建设项目的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b01c60b5529a_44 := inBand 2000000 10000000
theorem rule_b01c60b5529a_44 (fen : Nat) :
    check_b01c60b5529a_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b01c60b5529a_44 1999999, check_b01c60b5529a_44 2000000, check_b01c60b5529a_44 10000000, check_b01c60b5529a_44 10000001) =
    (false, true, true, false) := by decide

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文
第四十五条　各级人民政府、有关主管部门和饮用水水源经营管理单位有下列情形之一的，对直接负责的主管人员和其他直接责任人员由其任免机关或监察机关依法调查处置：
（一）未制定本级人民政府饮用水水源保护目标和年度计划的，未将饮用水水源保护工作纳入本级国民经济和社会发展规划、城乡规划、土地利用总体规划的；
（二）未依法将饮用水水源保护经费纳入本级年度财政预算予以保障的；
（三）未依法申报划定饮用水水源保护区的；
（四）未依法设置饮用水水源保护区地理界标、警示标志、隔离防护设施以及其他防止饮用水水源污染设施的；
（五）未依法建立健全饮用水水源保护巡查制度的；
（六）未依法监测饮用水水源水质，不报送或未及时报送检测资料，未及时公开饮用水水源水质监测信息的；
（七）未依法制定饮用水水源突发环境事件应急预案或应急方案的；
（八）未按照规定处置饮用水水源污染事故，造成严重后果的；
（九）未及时处理检举或者控告的；
（十）未依法履行职责的其他情形。
任一情形 · 「各级人民政府、有关主管部门和饮用水水源经营管理单位有下列情形之一的，对直接负责的主管人员和其他直接责任人员由其任免机关或监察机关依法调查处置：」
-/
def check_b01c60b5529a_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_b01c60b5529a_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_b01c60b5529a_45 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_b01c60b5529a_45, and_assoc]
example : (check_b01c60b5529a_45 false false false false false false false false false false, check_b01c60b5529a_45 false false false false false false false false false true, check_b01c60b5529a_45 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文
第四十六条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_b01c60b5529a_46 := reached 20190101
theorem rule_b01c60b5529a_46 (d : Nat) (h : check_b01c60b5529a_46 d) (later : Nat) (le : d ≤ later) :
    check_b01c60b5529a_46 later := reached_later h le
example : ¬ check_b01c60b5529a_46 20181231 ∧ check_b01c60b5529a_46 20190101 := by
  unfold check_b01c60b5529a_46 reached
  decide

end LocalLaw.Supplement
