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

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第二十三条　停车场经营者备案时，应当如实提供下列材料：
（一）营业执照和经营者的身份证明；
（二）停车场设施清单和停车场相关图则；
（三）停车场竣工验收合格证明；
（四）停车场管理制度；
（五）土地使用权证明；
（六）法律、法规规定的其他备案材料。
住宅小区专用停车场为社会公众提供有偿服务的，应当提供经业主共同决定的证明材料和前款规定除第五项以外的备案材料。
备案材料齐全且符合法定形式的，公安机关应当在三日内予以备案；备案材料不全或者不符合法定形式的，应当一次性告知需要补正的材料。
备案内容发生变更的，应当将变更内容重新备案。
日数余量 · 「三日内」
-/
def check_3a606ca755fe_23 := remaining .day 3
theorem rule_3a606ca755fe_23 (used : Nat) :
    (∃ r : Int, check_3a606ca755fe_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3a606ca755fe_23 .day 2, check_3a606ca755fe_23 .day 3, check_3a606ca755fe_23 .day 4, check_3a606ca755fe_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第二十八条　经营性停车场工作人员有下列情形之一的，机动车驾驶人有权拒付停车费：
（一）未佩戴统一服务标志的；
（二）不出具税务部门监制发票的；
（三）超过价格主管部门核定的标准收取停车费的。
任一情形 · 「经营性停车场工作人员有下列情形之一的，机动车驾驶人有权拒付停车费：」
-/
def check_3a606ca755fe_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3a606ca755fe_28 (x1 x2 x3 : Bool) :
    check_3a606ca755fe_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3a606ca755fe_28, and_assoc]
example : (check_3a606ca755fe_28 false false false, check_3a606ca755fe_28 false false true, check_3a606ca755fe_28 true false false) =
    (false, true, true) := by decide

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第三十三条　公安机关统一受理与停车场有关的投诉举报事项，协调配合相应执法部门依法处理，并于三十日内向投诉举报人反馈处理结果。
日数余量 · 「三十日内」
-/
def check_3a606ca755fe_33 := remaining .day 30
theorem rule_3a606ca755fe_33 (used : Nat) :
    (∃ r : Int, check_3a606ca755fe_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a606ca755fe_33 .day 29, check_3a606ca755fe_33 .day 30, check_3a606ca755fe_33 .day 31, check_3a606ca755fe_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第三十七条　停车场经营者违反本条例第二十六条第一项、第二项、第三项、第四项规定的，由公安机关责令限期改正；逾期未改正的，处以五百元以上一千元以下罚款；
违反第五项规定的，由价格主管部门责令改正，并依照《价格违法行为行政处罚规定》的相关规定处罚；
违反第六项规定的，由税务主管部门责令改正，并依照税收、发票管理的相关法律法规处罚。
违反第八项规定的，由公安机关责令改正，并依照《中华人民共和国治安管理处罚法》的相关规定处罚。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3a606ca755fe_37 := inBand 50000 100000
theorem rule_3a606ca755fe_37 (fen : Nat) :
    check_3a606ca755fe_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3a606ca755fe_37 49999, check_3a606ca755fe_37 50000, check_3a606ca755fe_37 100000, check_3a606ca755fe_37 100001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第三十九条　单位和个人违反本条例第二十九条规定，擅自将按照规划要求建设的停车场改作他用或者减少停车泊位数量的，由规划执法部门责令限期改正；逾期未改正的，对单位处以一万元以上三万元以下罚款，对个人处以二千元以上五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3a606ca755fe_39 := inBand 1000000 3000000
theorem rule_3a606ca755fe_39 (fen : Nat) :
    check_3a606ca755fe_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3a606ca755fe_39 999999, check_3a606ca755fe_39 1000000, check_3a606ca755fe_39 3000000, check_3a606ca755fe_39 3000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文
第四十一条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_81b68c1c9d14_41 := reached 20260501
theorem rule_81b68c1c9d14_41 (d : Nat) (h : check_81b68c1c9d14_41 d) (later : Nat) (le : d ≤ later) :
    check_81b68c1c9d14_41 later := reached_later h le
example : ¬ check_81b68c1c9d14_41 20260430 ∧ check_81b68c1c9d14_41 20260501 := by
  unfold check_81b68c1c9d14_41 reached
  decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第十五条　重点管理区内，实行养犬登记和年检制度。养犬人应当在犬只进行犬狂犬病免疫并植入电子标识后五日内，向县（区）公安机关申请办理养犬登记证和犬牌，养犬登记证应当按期年检。
日数余量 · 「五日内」
-/
def check_f0827efcffa1_15 := remaining .day 5
theorem rule_f0827efcffa1_15 (used : Nat) :
    (∃ r : Int, check_f0827efcffa1_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f0827efcffa1_15 .day 4, check_f0827efcffa1_15 .day 5, check_f0827efcffa1_15 .day 6, check_f0827efcffa1_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第三十三条　犬只留检所和其他收容救助犬只的社会团体，可以将无主犬、流浪犬和弃养犬交由符合本条例规定条件的个人或者单位领养。领养人不得销售或者转赠所领养的犬只。
犬只留检所收容的无主犬、流浪犬、弃养犬以及没收的犬只，自犬只被收容之日起十五日内无人领养的，按照有关规定处理。
扣押的犬只扣押依法解除后，应当告知当事人领回犬只。当事人五日内不领回犬只的，按照弃养犬处理。
日数余量 · 「自犬只被收容之日起十五日内」
-/
def check_f0827efcffa1_33 := remaining .day 15
theorem rule_f0827efcffa1_33 (used : Nat) :
    (∃ r : Int, check_f0827efcffa1_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f0827efcffa1_33 .day 14, check_f0827efcffa1_33 .day 15, check_f0827efcffa1_33 .day 16, check_f0827efcffa1_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第三十六条　养犬人违反本条例规定，有下列情形之一的，由公安机关责令改正，并处一千元以上二千元以下罚款，可以没收犬只：
（一）重点管理区内，饲养或者销售烈性犬、大型犬的；
（二）一般管理区内，未拴养或者圈（笼）养烈性犬、大型犬的；
（三）一般管理区内，出院遛放烈性犬、大型犬，或者因免疫、诊疗等原因外出时，未对烈性犬、大型犬佩戴嘴套并束犬绳（链）或者装入犬笼的。
任一情形 · 「养犬人违反本条例规定，有下列情形之一的，由公安机关责令改正，并处一千元以上二千元以下罚款，可以没收犬只：」
-/
def check_f0827efcffa1_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f0827efcffa1_36 (x1 x2 x3 : Bool) :
    check_f0827efcffa1_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f0827efcffa1_36, and_assoc]
example : (check_f0827efcffa1_36 false false false, check_f0827efcffa1_36 false false true, check_f0827efcffa1_36 true false false) =
    (false, true, true) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第三十七条　违反本条例第二十条或者第二十二条第（一）项、第（二）项规定的，由公安机关处警告，并处五十元以上二百元以下罚款；拒不改正的，可以扣押犬只。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f0827efcffa1_37 := inBand 5000 20000
theorem rule_f0827efcffa1_37 (fen : Nat) :
    check_f0827efcffa1_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f0827efcffa1_37 4999, check_f0827efcffa1_37 5000, check_f0827efcffa1_37 20000, check_f0827efcffa1_37 20001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第三十八条　违反本条例第二十四条规定，遗弃犬只的，由公安机关责令改正，拒不改正的，按每只处五百元罚款；虐待犬只的，由公安机关责令改正，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_f0827efcffa1_38 := inBand 20000 50000
theorem rule_f0827efcffa1_38 (fen : Nat) :
    check_f0827efcffa1_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_f0827efcffa1_38 19999, check_f0827efcffa1_38 20000, check_f0827efcffa1_38 50000, check_f0827efcffa1_38 50001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第三十九条　违反本条例第二十七条规定，犬只伤害他人，养犬人为个人的，由公安机关处一千元以上二千元以下罚款；养犬人为单位的，由公安机关处三千元以上五千元以下罚款。犬只两次以上伤害他人或者一次伤害两人以上的，由公安机关没收犬只，注销养犬登记证，养犬人为个人的，并处三千元以上五千元以下罚款；养犬人为单位的，并处五千元以上一万元以下罚款。
犬只伤人后，养犬人未立即将被伤害人送至医疗机构就医并先行垫付全部医疗费用的，由公安机关扣押犬只，养犬人为个人的，处三千元以上五千元以下罚款；养犬人为单位的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_f0827efcffa1_39 := inBand 100000 200000
theorem rule_f0827efcffa1_39 (fen : Nat) :
    check_f0827efcffa1_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_f0827efcffa1_39 99999, check_f0827efcffa1_39 100000, check_f0827efcffa1_39 200000, check_f0827efcffa1_39 200001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第四十条　违反本条例第三十一条规定，从事犬只销售、美容、寄养未建立登记档案或者不如实记录信息的，由农业农村部门责令改正，处一千元以上二千元以下罚款；逾期不改正或者再次违反规定的，处三千元以上五千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_f0827efcffa1_40 := inBand 100000 200000
theorem rule_f0827efcffa1_40 (fen : Nat) :
    check_f0827efcffa1_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_f0827efcffa1_40 99999, check_f0827efcffa1_40 100000, check_f0827efcffa1_40 200000, check_f0827efcffa1_40 200001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第四十一条　违反本条例第三十三条规定，领养人销售或者转赠所领养犬只的，由公安机关处警告，并处五十元以上二百元以下罚款；拒不改正的，可以没收犬只。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f0827efcffa1_41 := inBand 5000 20000
theorem rule_f0827efcffa1_41 (fen : Nat) :
    check_f0827efcffa1_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f0827efcffa1_41 4999, check_f0827efcffa1_41 5000, check_f0827efcffa1_41 20000, check_f0827efcffa1_41 20001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文
第十四条　立法规划和年度立法计划需要进行调整的，由常务委员会法制工作机构提出调整意见，提请主任会议通过后向社会公布，并在通过之日起十五日内报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_cc8a510eee99_14 := remaining .day 15
theorem rule_cc8a510eee99_14 (used : Nat) :
    (∃ r : Int, check_cc8a510eee99_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cc8a510eee99_14 .day 14, check_cc8a510eee99_14 .day 15, check_cc8a510eee99_14 .day 16, check_cc8a510eee99_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文
第五十三条　常务委员会应当在地方性法规公布后的十五日内将常务委员会发布的公告、地方性法规正式文本及其说明报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_cc8a510eee99_53 := remaining .day 15
theorem rule_cc8a510eee99_53 (used : Nat) :
    (∃ r : Int, check_cc8a510eee99_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cc8a510eee99_53 .day 14, check_cc8a510eee99_53 .day 15, check_cc8a510eee99_53 .day 16, check_cc8a510eee99_53 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文
第五十八条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_c2c9a1e27bee_58 := reached 20240501
theorem rule_c2c9a1e27bee_58 (d : Nat) (h : check_c2c9a1e27bee_58 d) (later : Nat) (le : d ≤ later) :
    check_c2c9a1e27bee_58 later := reached_later h le
example : ¬ check_c2c9a1e27bee_58 20240430 ∧ check_c2c9a1e27bee_58 20240501 := by
  unfold check_c2c9a1e27bee_58 reached
  decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文
第四十三条　违反本条例第二十二条第一款规定，向城镇污水处理设施转运污水的单位和个人，未按照规定将污水转运至城镇排水与污水处理主管部门指定的污水处理设施，擅自向管网、泵站、窨井等排水设施倾倒、排放的，由城镇排水与污水处理主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十二条第二款规定，未经预处理向城镇排水与污水处理设施转运船舶含油污水的，由城镇排水与污水处理主管部门、生态环境主管部门和其他负有生态保护职责的部门依法处理。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_fad214dbd945_43 := inBand 10000000 20000000
theorem rule_fad214dbd945_43 (fen : Nat) :
    check_fad214dbd945_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_fad214dbd945_43 9999999, check_fad214dbd945_43 10000000, check_fad214dbd945_43 20000000, check_fad214dbd945_43 20000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文
第四十四条　违反本条例第三十二条第二款规定的，由城镇排水与污水处理主管部门责令限期改正；逾期不改正的，对单位处五万元以上十万元以下罚款，对个人处一万元以上三万元以下罚款；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_fad214dbd945_44 := inBand 5000000 10000000
theorem rule_fad214dbd945_44 (fen : Nat) :
    check_fad214dbd945_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fad214dbd945_44 4999999, check_fad214dbd945_44 5000000, check_fad214dbd945_44 10000000, check_fad214dbd945_44 10000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文
第四十五条　违反本条例第四十条规定，从事危及城镇排水与污水处理设施安全活动的，由城镇排水与污水处理主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_fad214dbd945_45 := inBand 10000000 30000000
theorem rule_fad214dbd945_45 (fen : Nat) :
    check_fad214dbd945_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_fad214dbd945_45 9999999, check_fad214dbd945_45 10000000, check_fad214dbd945_45 30000000, check_fad214dbd945_45 30000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文
第二十九条　违反本条例第十四条第二款规定，在历史风貌区和历史街巷沿街建（构）筑物的临街立面安装、使用与山海关古城传统风貌冲突的设施和建筑材料，对传统格局、历史风貌构成破坏性影响的，由区资源规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0dc296fb761a_29 := inBand 5000000 10000000
theorem rule_0dc296fb761a_29 (fen : Nat) :
    check_0dc296fb761a_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0dc296fb761a_29 4999999, check_0dc296fb761a_29 5000000, check_0dc296fb761a_29 10000000, check_0dc296fb761a_29 10000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文
第三十条　违反本条例第十六条第二款规定，擅自对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由区住建主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，区住建主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0dc296fb761a_30 := inBand 5000000 10000000
theorem rule_0dc296fb761a_30 (fen : Nat) :
    check_0dc296fb761a_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0dc296fb761a_30 4999999, check_0dc296fb761a_30 5000000, check_0dc296fb761a_30 10000000, check_0dc296fb761a_30 10000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文
第三十一条　违反本条例第十七条第二款规定，改变传统风貌建筑外观特色和院落格局，对传统格局、历史风貌构成破坏性影响的，由区资源规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0dc296fb761a_31 := inBand 5000000 10000000
theorem rule_0dc296fb761a_31 (fen : Nat) :
    check_0dc296fb761a_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0dc296fb761a_31 4999999, check_0dc296fb761a_31 5000000, check_0dc296fb761a_31 10000000, check_0dc296fb761a_31 10000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文
第三十七条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_0dc296fb761a_37 := reached 20220901
theorem rule_0dc296fb761a_37 (d : Nat) (h : check_0dc296fb761a_37 d) (later : Nat) (le : d ≤ later) :
    check_0dc296fb761a_37 later := reached_later h le
example : ¬ check_0dc296fb761a_37 20220831 ∧ check_0dc296fb761a_37 20220901 := by
  unfold check_0dc296fb761a_37 reached
  decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第三十七条　违反本条例第八条第二款规定，擅自改变建（构）筑物的样式、材料、色彩的，由城市管理综合执法部门或者市、县（区）人民政府指定的部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8187ee855d7d_37 := inBand 1000000 3000000
theorem rule_8187ee855d7d_37 (fen : Nat) :
    check_8187ee855d7d_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8187ee855d7d_37 999999, check_8187ee855d7d_37 1000000, check_8187ee855d7d_37 3000000, check_8187ee855d7d_37 3000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第三十八条　违反本条例第十一条规定的，由城市管理综合执法部门责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。需要拆除的，经县（区）人民政府批准，依法强制拆除。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_8187ee855d7d_38 := inBand 100000 300000
theorem rule_8187ee855d7d_38 (fen : Nat) :
    check_8187ee855d7d_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_8187ee855d7d_38 99999, check_8187ee855d7d_38 100000, check_8187ee855d7d_38 300000, check_8187ee855d7d_38 300001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第三十九条　违反本条例第十四条第三项规定的，由城市管理综合执法部门责令改正；拒不改正的，处一千元以上二千元以下罚款。
违反本条例第十四条第四项规定的，由城市管理综合执法部门按照《河北省城市市容和环境卫生条例》的规定处罚。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_8187ee855d7d_39 := inBand 100000 200000
theorem rule_8187ee855d7d_39 (fen : Nat) :
    check_8187ee855d7d_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_8187ee855d7d_39 99999, check_8187ee855d7d_39 100000, check_8187ee855d7d_39 200000, check_8187ee855d7d_39 200001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第四十条　违反本条例第十五条第一项规定张贴小广告的，由城市管理综合执法部门责令改正，对具体行为实施者处五十元以上二百元以下罚款；对组织者没收非法财物和违法所得，处二万元以上五万元以下罚款。涉及伪造证件、印章、票据等违法行为的，移交公安机关依法查处。
违反本条例第十五条第二项规定悬挂横幅、条幅或者设置过街门楣的，由城市管理综合执法部门责令改正；拒不改正的，处一千元以上二千元以下罚款。
违反本条例第十五条第三项规定张贴、涂写、刻画、吊挂商业广告或者发布信息的，由城市管理综合执法部门责令改正；拒不改正的，每处处一百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8187ee855d7d_40 := inBand 5000 20000
theorem rule_8187ee855d7d_40 (fen : Nat) :
    check_8187ee855d7d_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8187ee855d7d_40 4999, check_8187ee855d7d_40 5000, check_8187ee855d7d_40 20000, check_8187ee855d7d_40 20001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第四十四条　违反本条例第二十一条第一款规定，在城市道路上空和住宅楼、杆柱之间擅自新建架空管线设施的，由城市管理综合执法部门责令限期改正；逾期不改正的，可以处五千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8187ee855d7d_44 := inBand 500000 2000000
theorem rule_8187ee855d7d_44 (fen : Nat) :
    check_8187ee855d7d_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8187ee855d7d_44 499999, check_8187ee855d7d_44 500000, check_8187ee855d7d_44 2000000, check_8187ee855d7d_44 2000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第四十五条　违反本条例第二十二条第二款规定，运输渣土、砂石、建筑垃圾等的车辆，未采取密闭措施防止物料遗撒的，由城市管理综合执法部门责令改正，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；拒不改正的，不得上道路行驶。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_8187ee855d7d_45 := inBand 200000 500000
theorem rule_8187ee855d7d_45 (fen : Nat) :
    check_8187ee855d7d_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_8187ee855d7d_45 199999, check_8187ee855d7d_45 200000, check_8187ee855d7d_45 500000, check_8187ee855d7d_45 500001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第四十七条　违反本条例第二十六条规定，未向城市管理综合执法部门备案，擅自在城市道路两侧和公共场地摆设摊点或者未按备案的时间、地点和范围从事相关经营活动的，由城市管理综合执法部门责令停止经营；拒不停止经营的，每次处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_8187ee855d7d_47 := inBand 5000 10000
theorem rule_8187ee855d7d_47 (fen : Nat) :
    check_8187ee855d7d_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_8187ee855d7d_47 4999, check_8187ee855d7d_47 5000, check_8187ee855d7d_47 10000, check_8187ee855d7d_47 10001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第四十八条　违反本条例第二十七条规定，超出门（窗）或者墙体外立面进行店外经营的，由城市管理综合执法部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8187ee855d7d_48 := inBand 20000 100000
theorem rule_8187ee855d7d_48 (fen : Nat) :
    check_8187ee855d7d_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8187ee855d7d_48 19999, check_8187ee855d7d_48 20000, check_8187ee855d7d_48 100000, check_8187ee855d7d_48 100001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第五十条　违反本条例第二十九条第二款规定，擅自利用公共场地从事机动车经营活动的，由城市管理综合执法部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8187ee855d7d_50 := inBand 1000000 3000000
theorem rule_8187ee855d7d_50 (fen : Nat) :
    check_8187ee855d7d_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8187ee855d7d_50 999999, check_8187ee855d7d_50 1000000, check_8187ee855d7d_50 3000000, check_8187ee855d7d_50 3000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第五十一条　违反本条例第三十条规定，在室外从事烧烤经营活动或者在道路两侧和其他公共区域露天烧烤食品的，由城市管理综合执法部门责令改正，没收烧烤工具和违法所得，处五百元以上一千五百元以下罚款；情节较重的，处一千五百元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8187ee855d7d_51 := inBand 500000 2000000
theorem rule_8187ee855d7d_51 (fen : Nat) :
    check_8187ee855d7d_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8187ee855d7d_51 499999, check_8187ee855d7d_51 500000, check_8187ee855d7d_51 2000000, check_8187ee855d7d_51 2000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第五十二条　违反本条例第三十一条规定，擅自占用城市道路以及其他公共场所招揽生意的，由城市管理综合执法部门责令改正；拒不改正的，每次处二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_8187ee855d7d_52 := inBand 2000 10000
theorem rule_8187ee855d7d_52 (fen : Nat) :
    check_8187ee855d7d_52 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_8187ee855d7d_52 1999, check_8187ee855d7d_52 2000, check_8187ee855d7d_52 10000, check_8187ee855d7d_52 10001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第五十五条　违反本条例第三十六条规定，未在规定的时间、区域以及指定的焚烧炉内焚烧祭祀用品的，由城市管理综合执法部门责令改正，处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8187ee855d7d_55 := inBand 5000 20000
theorem rule_8187ee855d7d_55 (fen : Nat) :
    check_8187ee855d7d_55 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8187ee855d7d_55 4999, check_8187ee855d7d_55 5000, check_8187ee855d7d_55 20000, check_8187ee855d7d_55 20001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文
第三十条　违反本条例规定，在各种禁止吸烟的场所（区域）内吸烟的，由卫生健康行政主管部门及其依法委托的组织责令改正，并处五十元以上一百元以下罚款；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_c340d8a07de7_30 := inBand 5000 10000
theorem rule_c340d8a07de7_30 (fen : Nat) :
    check_c340d8a07de7_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_c340d8a07de7_30 4999, check_c340d8a07de7_30 5000, check_c340d8a07de7_30 10000, check_c340d8a07de7_30 10001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文
第三十二条　违反本条例规定，擅自在建（构）筑物的外墙、树木、电线杆、户外管线以及其他公共设施上张贴、涂写、刻画、喷涂以及挂置宣传物品的，由城管执法行政主管部门责令改正；拒不改正的，每处处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_c340d8a07de7_32 := inBand 10000 50000
theorem rule_c340d8a07de7_32 (fen : Nat) :
    check_c340d8a07de7_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c340d8a07de7_32 9999, check_c340d8a07de7_32 10000, check_c340d8a07de7_32 50000, check_c340d8a07de7_32 50001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文
第三十三条　违反本条例规定，有下列影响公共环境卫生行为的，由城管执法行政主管部门或者市、县（区）人民政府确定的其他行政主管部门予以处罚：
（一）乱发广告、传单的，责令改正；拒不改正的，处二百元以上五百元以下罚款，情节严重的，处五百元以上一千元以下罚款；
（二）随地吐痰、便溺，乱扔口香糖、塑料袋、果皮、纸屑、烟蒂等废弃物的，责令改正，并处二十元以上五十元以下罚款；乱倒生活垃圾、污水的，责令改正，并处三十元以上五十元以下罚款；
（三）随意在城区道路抛撒、焚烧丧葬祭奠物品的，责令改正，并处警告或者五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c340d8a07de7_33 := inBand 20000 50000
theorem rule_c340d8a07de7_33 (fen : Nat) :
    check_c340d8a07de7_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c340d8a07de7_33 19999, check_c340d8a07de7_33 20000, check_c340d8a07de7_33 50000, check_c340d8a07de7_33 50001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文
第三十四条　违反本条例规定，在建筑物楼道、平台等公共区域堆放、吊挂影响他人生活、危害他人安全的物品的，由市、县（区）人民政府确定的行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c340d8a07de7_34 := inBand 5000 20000
theorem rule_c340d8a07de7_34 (fen : Nat) :
    check_c340d8a07de7_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c340d8a07de7_34 4999, check_c340d8a07de7_34 5000, check_c340d8a07de7_34 20000, check_c340d8a07de7_34 20001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第二十三条　景区经营者应当在售票处等显著位置公示景区门票以及景区内的另行收费项目价格，注明优惠政策，并不得有下列行为：
（一）收取公示的价格以外的其他费用；
（二）捆绑销售保险、商品；
（三）使用虚假或者容易造成误解的标价内容以及标价方式；
（四）法律、法规禁止的其他不正当价格行为。
禁止行为 · 「景区经营者应当在售票处等显著位置公示景区门票以及景区内的另行收费项目价格，注明优惠政策，并不得有下列行为：」
-/
def check_c815a808ddc9_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c815a808ddc9_23 (x1 x2 x3 x4 : Bool) :
    check_c815a808ddc9_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c815a808ddc9_23, and_assoc]
example : (check_c815a808ddc9_23 false false false false, check_c815a808ddc9_23 false false false true, check_c815a808ddc9_23 true false false false) =
    (false, true, true) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第四十条　旅行社未经旅游者同意，擅自在行程中安排旅游购物场所或者另行付费旅游项目的，旅游者有权在旅游行程结束后三十日内，要求旅行社为其办理退货并先行垫付退货货款，或者退还另行付费旅游项目的费用。
日数余量 · 「三十日内」
-/
def check_c815a808ddc9_40 := remaining .day 30
theorem rule_c815a808ddc9_40 (used : Nat) :
    (∃ r : Int, check_c815a808ddc9_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c815a808ddc9_40 .day 29, check_c815a808ddc9_40 .day 30, check_c815a808ddc9_40 .day 31, check_c815a808ddc9_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第四十一条　旅游者在与旅行社协商一致的购物场所内购买商品，销售者在商品中掺杂掺假，以假充真，以次充好，以不合格商品冒充合格商品，或者销售失效、变质的商品的，旅游者可以在旅游行程结束之日起三十日内要求旅行社办理退换货；所购商品对旅游者造成损害的，旅游者可以要求旅行社先行赔偿；旅行社赔偿后，有权向商品销售者追偿。
日数余量 · 「三十日内」
-/
def check_c815a808ddc9_41 := remaining .day 30
theorem rule_c815a808ddc9_41 (used : Nat) :
    (∃ r : Int, check_c815a808ddc9_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c815a808ddc9_41 .day 29, check_c815a808ddc9_41 .day 30, check_c815a808ddc9_41 .day 31, check_c815a808ddc9_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第四十九条　违反本条例第十四条第二款规定，旅行社选择不具备合法经营资格和接待服务能力的景区、住宿、餐饮、客运经营者作为服务提供方和业务合作方的，由旅游主管部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c815a808ddc9_49 := inBand 500000 5000000
theorem rule_c815a808ddc9_49 (fen : Nat) :
    check_c815a808ddc9_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c815a808ddc9_49 499999, check_c815a808ddc9_49 500000, check_c815a808ddc9_49 5000000, check_c815a808ddc9_49 5000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五十条　违反本条例第十五条规定，旅行社与旅游者订立旅游合同时，采用模糊或者不确定用语误导、欺骗旅游者的，由旅游主管部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c815a808ddc9_50 := inBand 500000 5000000
theorem rule_c815a808ddc9_50 (fen : Nat) :
    check_c815a808ddc9_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c815a808ddc9_50 499999, check_c815a808ddc9_50 500000, check_c815a808ddc9_50 5000000, check_c815a808ddc9_50 5000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五十二条　违反本条例第十八条规定，未取得业务经营许可从事旅行社业务的，由旅游主管部门责令改正，没收违法所得，并处四万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款；对有关责任人员，处一万元以上二万元以下罚款。
罚款区间 · 「四万元以上十万元以下罚款」
-/
def check_c815a808ddc9_52 := inBand 4000000 10000000
theorem rule_c815a808ddc9_52 (fen : Nat) :
    check_c815a808ddc9_52 fen = true ↔ 4000000 ≤ fen ∧ fen - 4000000 ≤ 6000000 :=
  offset_iff 4000000 10000000 fen (by decide)
example : (check_c815a808ddc9_52 3999999, check_c815a808ddc9_52 4000000, check_c815a808ddc9_52 10000000, check_c815a808ddc9_52 10000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五十三条　违反本条例第十九条规定，导游未按照规定参加旅游主管部门组织的业务知识和职业技能培训的，由旅游主管部门责令改正，并可以处一千元以下罚款；情节严重的，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c815a808ddc9_53 := inBand 100000 500000
theorem rule_c815a808ddc9_53 (fen : Nat) :
    check_c815a808ddc9_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c815a808ddc9_53 99999, check_c815a808ddc9_53 100000, check_c815a808ddc9_53 500000, check_c815a808ddc9_53 500001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五十四条　违反本条例第二十条规定，导游人员私自承揽业务的，由旅游主管部门责令改正，没收违法所得，处一千元以上一万元以下罚款，并暂扣或者吊销导游证；导游人员在执业过程中未佩戴导游证的，由旅游主管部门责令改正；拒不改正的，处二百元以上五百元以下罚款；导游人员在导游活动中向旅游者兜售物品的，由旅游主管部门依照《导游人员管理条例》的规定处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c815a808ddc9_54 := inBand 100000 1000000
theorem rule_c815a808ddc9_54 (fen : Nat) :
    check_c815a808ddc9_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c815a808ddc9_54 99999, check_c815a808ddc9_54 100000, check_c815a808ddc9_54 1000000, check_c815a808ddc9_54 1000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五十五条　违反本条例第二十一条规定，新建景区和既有景区改建、扩建后不具备相应开放条件而接待旅游者的，由景区主管部门责令停业整顿直至符合开放条件，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_c815a808ddc9_55 := inBand 2000000 20000000
theorem rule_c815a808ddc9_55 (fen : Nat) :
    check_c815a808ddc9_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_c815a808ddc9_55 1999999, check_c815a808ddc9_55 2000000, check_c815a808ddc9_55 20000000, check_c815a808ddc9_55 20000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五十七条　违反本条例第二十六条第一款规定，没有固定的经营场所或者摊位，在景区及其周边和海水浴场内从事销售旅游纪念品、食品饮料等经营活动的，由城管执法主管部门责令改正，拒不改正的，每次处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_c815a808ddc9_57 := inBand 5000 10000
theorem rule_c815a808ddc9_57 (fen : Nat) :
    check_c815a808ddc9_57 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_c815a808ddc9_57 4999, check_c815a808ddc9_57 5000, check_c815a808ddc9_57 10000, check_c815a808ddc9_57 10001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五十九条　违反本条例第二十九条规定，以拦截车辆和纠缠、围堵、追逐等方式向旅游者提供信息咨询、交通、餐饮、住宿等服务或者推销商品和旅游项目的，由市场监督管理部门处五千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款。
上述行为违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_c815a808ddc9_59 := inBand 500000 1000000
theorem rule_c815a808ddc9_59 (fen : Nat) :
    check_c815a808ddc9_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c815a808ddc9_59 499999, check_c815a808ddc9_59 500000, check_c815a808ddc9_59 1000000, check_c815a808ddc9_59 1000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第六十条　违反本条例第三十七条、第三十八条和第三十九条规定的，由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处三万元以上三十万元以下罚款；违法所得三十万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，没收违法所得，处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_c815a808ddc9_60 := inBand 3000000 30000000
theorem rule_c815a808ddc9_60 (fen : Nat) :
    check_c815a808ddc9_60 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_c815a808ddc9_60 2999999, check_c815a808ddc9_60 3000000, check_c815a808ddc9_60 30000000, check_c815a808ddc9_60 30000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第六十二条　违反本条例第四十五条规定，巡游出租汽车驾驶员故意绕道行驶或者拒载、议价的，由交通运输主管部门责令改正，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c815a808ddc9_62 := inBand 20000 50000
theorem rule_c815a808ddc9_62 (fen : Nat) :
    check_c815a808ddc9_62 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c815a808ddc9_62 19999, check_c815a808ddc9_62 20000, check_c815a808ddc9_62 50000, check_c815a808ddc9_62 50001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文
第二十六条　禁止下列破坏沿海防护林的行为：
（一）毁林开垦、采石、采砂、采土、建坟、修建建（构）筑物等毁坏林木和林地的行为；
（二）非法采伐林木的行为；
（三）在幼林地砍柴、毁苗、放牧的行为；
（四）向林地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成林地污染的清淤底泥、尾矿、矿渣等行为；
（五）其他破坏沿海防护林的行为。
禁止行为 · 「禁止下列破坏沿海防护林的行为：」
-/
def check_ca4279ab4aa8_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ca4279ab4aa8_26 (x1 x2 x3 x4 x5 : Bool) :
    check_ca4279ab4aa8_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ca4279ab4aa8_26, and_assoc]
example : (check_ca4279ab4aa8_26 false false false false false, check_ca4279ab4aa8_26 false false false false true, check_ca4279ab4aa8_26 true false false false false) =
    (false, true, true) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文
第三十七条　市、县（区）林业行政主管部门和其他国家机关、单位的公职人员有下列行为之一的，由监察机关或者有关机关、单位依法给予处分：
（一）未依照上位法和本条例规定编制、调整沿海防护林保护利用规划的；
（二）违反法律、法规规定和生态环境保护政策要求，对不符合占用沿海防护林林地条件的建设项目予以立项、审批、核准或者备案的；
（三）未依法查处破坏沿海防护林森林资源的；
（四）其他玩忽职守、徇私舞弊、滥用职权，导致沿海防护林生态环境遭受破坏的行为。
任一情形 · 「市、县（区）林业行政主管部门和其他国家机关、单位的公职人员有下列行为之一的，由监察机关或者有关机关、单位依法给予处分：」
-/
def check_ca4279ab4aa8_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ca4279ab4aa8_37 (x1 x2 x3 x4 : Bool) :
    check_ca4279ab4aa8_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ca4279ab4aa8_37, and_assoc]
example : (check_ca4279ab4aa8_37 false false false false, check_ca4279ab4aa8_37 false false false true, check_ca4279ab4aa8_37 true false false false) =
    (false, true, true) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第二十三条　海水浴场经营管理单位应当编制海水浴场突发事件应急预案，预案实施或者修订后二十个工作日内报县、区人民政府海水浴场主管部门和市海上搜救部门备案。
海水浴场经营管理单位每年应当定期组织突发事件应急演练。发生突发事件时，应当立即启动应急预案。
工作日数余量 · 「二十个工作日内」
-/
def check_89e5066661fc_23 := remaining .workday 20
theorem rule_89e5066661fc_23 (used : Nat) :
    (∃ r : Int, check_89e5066661fc_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_89e5066661fc_23 .workday 19, check_89e5066661fc_23 .workday 20, check_89e5066661fc_23 .workday 21, check_89e5066661fc_23 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第二十七条　海水浴场范围内的经营者应当依法办理相关手续，在规定的地点和划定的范围从事经营活动，经营过程中不得有下列行为：
（一）擅自占用公共场地设置经营摊点，或者未按批准的时间、地点和范围从事有关经营活动；
（二）不明码标价；
（三）更衣、冲淋等主要服务项目价格超出经营协议约定价格；
（四）诱导、欺骗、纠缠、强迫、变相强迫游客购买商品或者接受有偿服务；
（五）机动船只进入、侵占游泳区或者其他限定只能使用非机动设施设备的娱乐区；
（六）娱乐经营项目违反安全生产规定；
（七）其他违法违规的经营行为。
禁止行为 · 「海水浴场范围内的经营者应当依法办理相关手续，在规定的地点和划定的范围从事经营活动，经营过程中不得有下列行为：」
-/
def check_89e5066661fc_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_89e5066661fc_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_89e5066661fc_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_89e5066661fc_27, and_assoc]
example : (check_89e5066661fc_27 false false false false false false false, check_89e5066661fc_27 false false false false false false true, check_89e5066661fc_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第三十三条　违反本条例第十八条第一款规定，经营管理单位收取或者变相收取海水浴场门票的，由县、区人民政府海水浴场主管部门责令限期改正，没收违法所得。违法所得在五千元以下的，并处五千元以上一万元以下的罚款；违法所得超过五千元的，并处违法所得两倍以上五倍以下的罚款。
违反本条例第十八条第二款、第三款规定，经营管理单位未按规定时间开放或者夜间开放的海水浴场不具备适宜照明条件的，由县、区人民政府海水浴场主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_89e5066661fc_33 := inBand 500000 1000000
theorem rule_89e5066661fc_33 (fen : Nat) :
    check_89e5066661fc_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_89e5066661fc_33 499999, check_89e5066661fc_33 500000, check_89e5066661fc_33 1000000, check_89e5066661fc_33 1000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第三十四条　违反本条例第二十条规定，拒绝或者阻挠检查人员履行职责的，由检查部门对单位处一千元以上二千元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_89e5066661fc_34 := inBand 100000 200000
theorem rule_89e5066661fc_34 (fen : Nat) :
    check_89e5066661fc_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_89e5066661fc_34 99999, check_89e5066661fc_34 100000, check_89e5066661fc_34 200000, check_89e5066661fc_34 200001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第三十五条　违反本条例第二十二条、第二十三条第一款规定，经营管理单位未按规定报送年度综合报告、突发事件应急预案的，由县、区人民政府海水浴场主管部门责令限期改正；逾期不改正的，处一千元以上三千元以下的罚款。
违反本条例第二十三条第二款规定，经营管理单位未组织突发事件应急演练的，由县、区人民政府海水浴场主管部门责令限期改正；逾期不改正的，处三千元以上一万元以下的罚款。发生突发事件未及时启动应急预案，尚未造成严重后果的，处一万元以上三万元以下的罚款；造成严重后果的，按照有关法律、行政法规的规定处理。
违反本条例第二十四条第一款规定，使用的设施设备未取得合格证书的，由县、区人民政府海水浴场主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款，并对其直接负责的主管人员和其他直接责任人员处五百元以上一千元以下的罚款。违反本条例第二十四条第二款规定的，由特种设备安全监管部门依照《中华人民共和国特种设备安全法》的规定处理。
违反本条例第二十五条规定，在海水浴场内设置入海排污口或者生活污水未排入城镇污水管网的，由生态环境、城市管理综合行政执法等部门依照《中华人民共和国海洋环境保护法》《城镇排水与污水处理条例》等法律、法规的有关规定处理。在游泳区内设置雨水排放口的，由城市管理综合行政执法部门责令改正；拒不改正的，处三千元以上一万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_89e5066661fc_35 := inBand 100000 300000
theorem rule_89e5066661fc_35 (fen : Nat) :
    check_89e5066661fc_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_89e5066661fc_35 99999, check_89e5066661fc_35 100000, check_89e5066661fc_35 300000, check_89e5066661fc_35 300001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第三十六条　违反本条例第二十六条第一项至第五项规定的，由县、区人民政府海水浴场主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款；情节严重的，责令停业整顿。违反本条例第二十六条第六项至第八项规定的，由县、区人民政府海水浴场主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款。
违反本条例第二十七条第一项规定的，由城市管理综合行政执法部门依照《河北省城市市容和环境卫生管理条例》等有关法规的规定处理。
违反本条例第二十七条第二项规定的，由价格主管部门依照《中华人民共和国价格法》等法律、法规的有关规定处理。
违反本条例第二十七条第三项规定的，由海水浴场主管部门依照《基础设施和公用事业特许经营管理办法》的规定处理。
违反本条例第二十七条第四项规定，诱导、欺骗、纠缠游客购买商品、接受有偿服务的，由市场监督管理部门依照《河北省旅游条例》的规定处理；强迫、变相强迫游客购买商品、接受有偿服务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理。
违反本条例第二十七条第五项规定的，由县、区人民政府海水浴场主管部门会同有关部门依照《中华人民共和国海上交通安全法》等法律、法规的有关规定处理。
违反本条例第二十七条第六项规定的，由海水浴场主管部门和相关职能部门依照《中华人民共和国安全生产法》等法律、法规的有关规定处理。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_89e5066661fc_36 := inBand 1000000 3000000
theorem rule_89e5066661fc_36 (fen : Nat) :
    check_89e5066661fc_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_89e5066661fc_36 999999, check_89e5066661fc_36 1000000, check_89e5066661fc_36 3000000, check_89e5066661fc_36 3000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第三十七条　违反本条例第二十八条第一项至第四项规定的，县、区人民政府海水浴场主管部门应当予以劝阻，不听劝阻的，对组织处三千元以上一万元以下的罚款，对个人处三百元以上一千元以下的罚款；造成损失的，应当予以赔偿。
违反本条例第二十八条第五项规定的，由公安机关依照管控规定处理。
违反本条例第二十八条第六项至第十四项规定的，县、区人民政府海水浴场主管部门应当予以劝阻，不听劝阻的，对组织处一千元以上二千元以下的罚款，对个人处五十元以上二百元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_89e5066661fc_37 := inBand 300000 1000000
theorem rule_89e5066661fc_37 (fen : Nat) :
    check_89e5066661fc_37 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_89e5066661fc_37 299999, check_89e5066661fc_37 300000, check_89e5066661fc_37 1000000, check_89e5066661fc_37 1000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第四十三条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_89e5066661fc_43 := reached 20190701
theorem rule_89e5066661fc_43 (d : Nat) (h : check_89e5066661fc_43 d) (later : Nat) (le : d ≤ later) :
    check_89e5066661fc_43 later := reached_later h le
example : ¬ check_89e5066661fc_43 20190630 ∧ check_89e5066661fc_43 20190701 := by
  unfold check_89e5066661fc_43 reached
  decide

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文
第三十一条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_0b9e448314bf_31 := reached 20240901
theorem rule_0b9e448314bf_31 (d : Nat) (h : check_0b9e448314bf_31 d) (later : Nat) (le : d ≤ later) :
    check_0b9e448314bf_31 later := reached_later h le
example : ¬ check_0b9e448314bf_31 20240831 ∧ check_0b9e448314bf_31 20240901 := by
  unfold check_0b9e448314bf_31 reached
  decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第三十六条　违反本条例第二十条第一项、第二项规定的，由城市管理综合执法行政主管部门责令改正，并处二十元以上五十元以下罚款。
违反本条例第二十条第三项规定，未按照规定倾倒生活垃圾的，由城市管理综合执法行政主管部门责令改正，并处一百元以上五百元以下的罚款，没收违法所得；未按照规定倾倒其他垃圾的，由城市管理综合执法行政主管部门按照有关法律法规的规定处罚；未按照规定倾倒污水的，由城市管理综合执法行政主管部门责令改正，并处二十元以上五十元以下罚款。
违反本条例第二十条第四项规定的，由卫生健康行政主管部门及其依法委托的组织责令改正，并处五十元以上一百元以下罚款；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_56ab34e53f30_36 := inBand 10000 50000
theorem rule_56ab34e53f30_36 (fen : Nat) :
    check_56ab34e53f30_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_56ab34e53f30_36 9999, check_56ab34e53f30_36 10000, check_56ab34e53f30_36 50000, check_56ab34e53f30_36 50001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第三十七条　违反本条例第二十二条第二款规定，二次供水设施的管理单位未按照规定对二次供水设施的水箱等储水设施进行清洗、消毒的，由卫生健康行政主管部门责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。二次供水单位供应的饮用水不符合国家规定的生活饮用水卫生标准的，由卫生健康行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
违反本条例第二十二条第三款规定，二次供水设施的管理单位未在清洗、消毒前发布公告或者未在清洗、消毒后公示水质检验报告的，由卫生健康行政主管部门处二百元以上五百元以下罚款。
违反本条例第二十二条第四款规定，二次供水设施未独立设置或者不符合卫生和安全防范标准要求的，由卫生健康行政主管部门责令责任单位限期改正；逾期不改正的，处三万元以上五万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_56ab34e53f30_37 := inBand 50000 100000
theorem rule_56ab34e53f30_37 (fen : Nat) :
    check_56ab34e53f30_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_56ab34e53f30_37 49999, check_56ab34e53f30_37 50000, check_56ab34e53f30_37 100000, check_56ab34e53f30_37 100001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第三十八条　违反本条例第二十四条第一款规定，在城市市区内饲养家畜家禽的，由城市管理综合执法行政主管部门给予警告，责令限期处理；逾期不处理的，予以没收，并处每只二十元以上一百元以下罚款。
违反本条例第二十四条第二款规定，未对饲养的动物依法进行疫病检疫免疫或者携带应当依法强制免疫而未免疫的动物外出的，由农业农村行政主管部门依照《中华人民共和国动物防疫法》的相关规定处罚。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_56ab34e53f30_38 := inBand 2000 10000
theorem rule_56ab34e53f30_38 (fen : Nat) :
    check_56ab34e53f30_38 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_56ab34e53f30_38 1999, check_56ab34e53f30_38 2000, check_56ab34e53f30_38 10000, check_56ab34e53f30_38 10001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第三十九条　违反本条例第二十五条、第二十六条规定，单位不参加消杀老鼠、苍蝇、蚊子、蟑螂等病媒生物活动或者病媒生物密度超出国家规定标准的，由卫生健康行政主管部门责令限期改正；逾期不改正的，给予警告，并可处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_56ab34e53f30_39 := inBand 20000 200000
theorem rule_56ab34e53f30_39 (fen : Nat) :
    check_56ab34e53f30_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_56ab34e53f30_39 19999, check_56ab34e53f30_39 20000, check_56ab34e53f30_39 200000, check_56ab34e53f30_39 200001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第四十条　违反本条例第二十七条规定，人员密集、易招致或者孳生病媒生物的场所未规范设置病媒生物防范和消杀设施的，由卫生健康行政主管部门责令管理单位或者经营单位限期设置；逾期未设置的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_56ab34e53f30_40 := inBand 100000 300000
theorem rule_56ab34e53f30_40 (fen : Nat) :
    check_56ab34e53f30_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_56ab34e53f30_40 99999, check_56ab34e53f30_40 100000, check_56ab34e53f30_40 300000, check_56ab34e53f30_40 300001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第四十一条　违反本条例第三十条第四款规定，禁止吸烟场所的管理单位未按照规定开展禁止吸烟活动的，由卫生健康行政主管部门责令限期改正；逾期不改正的，给予警告，并可处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_56ab34e53f30_41 := inBand 10000 50000
theorem rule_56ab34e53f30_41 (fen : Nat) :
    check_56ab34e53f30_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_56ab34e53f30_41 9999, check_56ab34e53f30_41 10000, check_56ab34e53f30_41 50000, check_56ab34e53f30_41 50001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第十五条　物业管理区域内，已交付的专有部分面积占比超过二分之一时，建设单位应当在三十日内书面告知街道办事处、乡（镇）人民政府，并报送下列筹备首次业主大会会议所需的文件资料：
（一）物业管理区域证明材料；
（二）房屋以及建筑物面积清册；
（三）业主名册；
（四）建筑规划总平面图；
（五）共用设施设备交付使用证明材料；
（六）物业服务用房配置证明材料；
（七）其他有关的文件资料。
日数余量 · 「三十日内」
-/
def check_a896823fe225_15 := remaining .day 30
theorem rule_a896823fe225_15 (used : Nat) :
    (∃ r : Int, check_a896823fe225_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a896823fe225_15 .day 29, check_a896823fe225_15 .day 30, check_a896823fe225_15 .day 31, check_a896823fe225_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第十六条　物业管理区域内，已交付的专有部分面积占比超过二分之一时，三十名以上业主或者占业主总人数百分之五以上的业主可以向街道办事处、乡（镇）人民政府提出筹备业主大会的书面申请。街道办事处、乡（镇）人民政府应当自收到业主书面申请之日起六十日内，组织、指导成立首次业主大会会议筹备组。
物业管理区域内，具备成立首次业主大会会议筹备组条件，而业主未提出申请的，街道办事处、乡（镇）人民政府应当组织、指导业主推荐业主代表并成立首次业主大会会议筹备组。
日数余量 · 「自收到业主书面申请之日起六十日内」
-/
def check_a896823fe225_16 := remaining .day 60
theorem rule_a896823fe225_16 (used : Nat) :
    (∃ r : Int, check_a896823fe225_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a896823fe225_16 .day 59, check_a896823fe225_16 .day 60, check_a896823fe225_16 .day 61, check_a896823fe225_16 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第二十条　筹备组应当自组成之日起九十日内完成筹备工作，组织召开首次业主大会会议。
业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则并选举产生业主委员会之日起成立。业主大会成立后，筹备组应当在五日内向业主委员会移交筹备期间的全部资料后自动解散。
划分为一个物业管理区域的分期开发建设项目，先期开发部分符合条件的，可以成立业主大会，选举产生业主委员会。首次业主大会会议应当根据分期开发的物业面积和进度等因素，在业主大会议事规则中明确增补业主委员会委员的办法。
日数余量 · 「自组成之日起九十日内」
-/
def check_a896823fe225_20 := remaining .day 90
theorem rule_a896823fe225_20 (used : Nat) :
    (∃ r : Int, check_a896823fe225_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_a896823fe225_20 .day 89, check_a896823fe225_20 .day 90, check_a896823fe225_20 .day 91, check_a896823fe225_20 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第二十六条　业主委员会应当自选举产生之日起三十日内，持下列文件向街道办事处、乡（镇）人民政府办理备案手续：
（一）业主大会成立和业主委员会选举的情况；
（二）管理规约；
（三）业主大会议事规则；
（四）业主大会决定的其他重大事项。
业主委员会办理备案手续后，可持备案证明向公安机关申请刻制业主大会印章和业主委员会印章。
业主委员会任期内，备案内容发生变更的，业主委员会应当自变更之日起三十日内将变更内容书面报告备案部门。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_a896823fe225_26 := remaining .day 30
theorem rule_a896823fe225_26 (used : Nat) :
    (∃ r : Int, check_a896823fe225_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a896823fe225_26 .day 29, check_a896823fe225_26 .day 30, check_a896823fe225_26 .day 31, check_a896823fe225_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第三十八条　建设单位与物业买受人签订的商品房买卖合同的附件应当包括前期物业服务合同和临时管理规约。
签订前期物业服务合同应当符合法律法规有关规定，并参照省、市政府主管部门制定的《前期物业服务合同示范文本》。
临时管理规约应当载明下列事项：
（一）业主定期交纳物业服务费用的义务；
（二）业主使用、出租房屋的规定；
（三）建设单位履行监督物业服务企业服务质量的义务；
（四）对物业服务企业服务质量的评估标准和评估办法；
（五）共用部位、共用设施设备产生的供水、供电、供气、供热等费用的分摊方式；
（六）与物业管理有关的其他事项。
物业服务企业应当自前期物业服务合同签订之日起十五日内，将前期物业服务合同报县（区）住建主管部门备案。
日数余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def check_a896823fe225_38 := remaining .day 15
theorem rule_a896823fe225_38 (used : Nat) :
    (∃ r : Int, check_a896823fe225_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a896823fe225_38 .day 14, check_a896823fe225_38 .day 15, check_a896823fe225_38 .day 16, check_a896823fe225_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第五十条　物业服务合同期满九十日前，业主委员会应当组织召开业主大会会议，决定续聘或者选聘新的物业服务企业。业主大会决定续聘的，业主委员会应当在物业服务合同期满前与物业服务企业续签物业服务合同。业主大会决定选聘新的物业服务企业的，原物业服务企业应当自物业服务合同终止之日起十五日内撤出物业管理区域，并配合新选聘的物业服务企业办理交接手续。
物业服务企业提前解除物业服务合同的，应当与业主委员会协商；协商不成的，按照合同约定的争议解决方式解决。双方协商或者争议解决期间不得单方终止履行合同约定的义务。
物业服务合同期满双方不续约或者提前解除合同的，业主委员会应当书面告知街道办事处、乡（镇）人民政府；物业服务企业应当书面告知县（区）住建主管部门。物业服务企业或者业主委员会对不续约或者提前解除合同有异议的，街道办事处、乡（镇）人民政府可以在接到告知后五日内在物业管理区域内显著位置公告，并及时协调解决争议事项。
日数余量 · 「自物业服务合同终止之日起十五日内」
-/
def check_a896823fe225_50 := remaining .day 15
theorem rule_a896823fe225_50 (used : Nat) :
    (∃ r : Int, check_a896823fe225_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a896823fe225_50 .day 14, check_a896823fe225_50 .day 15, check_a896823fe225_50 .day 16, check_a896823fe225_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第五十二条　原物业服务企业不得以业主欠交物业服务费、对业主共同决定有异议等为由拒绝办理交接。原物业服务企业在办理交接至撤出物业管理区域期间内，应当维持正常的物业管理秩序。
原物业服务企业拒不撤出物业管理区域的，新物业服务企业和业主委员会应当与原物业服务企业协商或者提交物业管理委员会协调解决；协商或者协调不成的，可以依法申请仲裁或者提起诉讼。
街道办事处、乡（镇）人民政府、县（区）住建主管部门应当加强对物业服务企业交接工作的监管。
原物业服务企业撤出物业管理区域，尚未选聘新物业服务企业的，街道办事处、乡（镇）人民政府应当会同县（区）住建、城管执法、公安、卫健、市场监督等主管部门组织提供应急服务。应急服务内容仅限于垃圾清运、二次供水、电梯运行等维持业主基本生活秩序的服务事项，应急服务所需费用由业主共同承担。街道办事处、乡（镇）人民政府应当在九十日内，指导或者组织业主依法选聘物业服务企业。
日数余量 · 「九十日内」
-/
def check_a896823fe225_52 := remaining .day 90
theorem rule_a896823fe225_52 (used : Nat) :
    (∃ r : Int, check_a896823fe225_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_a896823fe225_52 .day 89, check_a896823fe225_52 .day 90, check_a896823fe225_52 .day 91, check_a896823fe225_52 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第六十一条　住宅专项维修资金划转业主大会管理前，住建主管部门收到物业服务企业或者相关业主的列支申请后，应当在十个工作日内完成审核。
住宅专项维修资金划转业主大会管理后，需要列支的，业主大会、业主委员会应当履行报住建主管部门备案等国家、省、市规定的相关程序。住建主管部门发现列支事项不符合法律、法规、规章和使用方案的，应当责令改正。业主大会、业主委员会通知专户管理银行划转住宅专项维修资金时，应当持有住建主管部门出具的备案证明。
工作日数余量 · 「十个工作日内」
-/
def check_a896823fe225_61 := remaining .workday 10
theorem rule_a896823fe225_61 (used : Nat) :
    (∃ r : Int, check_a896823fe225_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a896823fe225_61 .workday 9, check_a896823fe225_61 .workday 10, check_a896823fe225_61 .workday 11, check_a896823fe225_61 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第六十二条　物业保修期满后，发生下列危及房屋安全和人身财产安全等紧急情形的，物业服务企业、业主委员会应当先行采取应急措施，经街道办事处、乡（镇）人民政府确认后，向住建主管部门书面提出应急维修资金使用申请：
（一）屋面、外墙损坏、渗漏严重的；
（二）电梯存在重大安全隐患、发生故障危及人身安全或者严重影响居民正常生活的；
（三）消防设施损坏严重，存在重大安全隐患的；
（四）楼体外立面有脱落危险的；
（五）共用排水设施因坍塌、堵塞、爆裂等原因造成功能障碍的；
（六）二次供水水泵运行中断造成用水困难的；
（七）危及房屋安全和人身财产安全的其他情形。
发生前款第二项、第三项规定情形之一的，物业服务企业、业主委员会应当提交专业技术机构出具的书面检测、鉴定意见。
住建主管部门应当自收到应急维修资金使用书面申请之日起两个工作日内完成审核。应急维修工程竣工验收后，应当将应急维修资金使用总额以及业主分摊情况在物业管理区域内显著位置公布。
单次使用应急维修资金金额超过两万元的维修项目，应当进行审价、监理，保障资金安全。
工作日数余量 · 「自收到应急维修资金使用书面申请之日起两个工作日内」
-/
def check_a896823fe225_62 := remaining .workday 2
theorem rule_a896823fe225_62 (used : Nat) :
    (∃ r : Int, check_a896823fe225_62 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_a896823fe225_62 .workday 1, check_a896823fe225_62 .workday 2, check_a896823fe225_62 .workday 3, check_a896823fe225_62 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第六十九条　本条例第六十八条所列各有关部门应当在物业管理区域内显著位置公布投诉、举报方式。相关单位和个人可以通过市政务服务热线或者各有关部门公布的投诉、举报受理方式，针对物业管理活动中的违法违规行为投诉、举报。
有关部门在接到投诉、举报后应当登记并及时受理。不属于本部门职权范围的事项，应当及时移交给有关主管部门并告知投诉人、举报人。被移交部门对管辖权有异议的，由属地人民政府指定管辖，不得再自行移交。有关部门自受理之日起五个工作日内向投诉人、举报人回复办理情况。
工作日数余量 · 「自受理之日起五个工作日内」
-/
def check_a896823fe225_69 := remaining .workday 5
theorem rule_a896823fe225_69 (used : Nat) :
    (∃ r : Int, check_a896823fe225_69 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a896823fe225_69 .workday 4, check_a896823fe225_69 .workday 5, check_a896823fe225_69 .workday 6, check_a896823fe225_69 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第七十一条　建设单位违反本条例规定，有下列情形之一的，由县（区）住建主管部门责令限期改正；逾期不改正的，按照下列规定进行处罚：
（一）未报送筹备首次业主大会会议所需的文件资料或者未移交物业服务相关资料的，予以通报，处二万元以上五万元以下罚款；
（二）未履行承接查验义务的，处五万元以上十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_a896823fe225_71 := inBand 2000000 5000000
theorem rule_a896823fe225_71 (fen : Nat) :
    check_a896823fe225_71 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a896823fe225_71 1999999, check_a896823fe225_71 2000000, check_a896823fe225_71 5000000, check_a896823fe225_71 5000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第七十四条　业主和物业使用人违反本条例第五十六条第一款第一项规定的，由住建主管部门责令改正，处五万元以上十万元以下罚款。
违反本条例第五十六条第一款第二项至第五项规定的，由城管执法主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
违反本条例第五十六条第一款第六项规定的，由城管执法主管部门责令限期改正；逾期不改正的，处两千元以上五千元以下罚款。
违反本条例第五十六条第一款第七项、第八项和第九项规定的，由公安机关查处。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a896823fe225_74 := inBand 5000000 10000000
theorem rule_a896823fe225_74 (fen : Nat) :
    check_a896823fe225_74 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a896823fe225_74 4999999, check_a896823fe225_74 5000000, check_a896823fe225_74 10000000, check_a896823fe225_74 10000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第七十五条　物业服务第三方评估机构违反本条例规定，出具的评估报告含有虚假内容、误导性陈述或者出现重大遗漏的，由市住建主管部门责令限期改正，没收违法所得，并处三万元以上五万元以下罚款；造成当事人损失的，依法承担赔偿责任。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_a896823fe225_75 := inBand 3000000 5000000
theorem rule_a896823fe225_75 (fen : Nat) :
    check_a896823fe225_75 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_a896823fe225_75 2999999, check_a896823fe225_75 3000000, check_a896823fe225_75 5000000, check_a896823fe225_75 5000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文
第十四条　任何单位和个人不得有下列行为：
（一）擅自使用已经在电力企业办理暂停使用手续的电力设备，或者擅自启用已经被电力企业查封的电力设备；
（二）擅自移动、更改、操作电力企业的用电计量装置、电力负荷控制装置、供电设施以及约定由电力企业调度的用户电力设备或者加装其他影响计量的装置；
（三）擅自拆卸、损坏电力企业在建筑物、构筑物外墙等处设置的电表箱等电力设施。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_c52397c7c526_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c52397c7c526_14 (x1 x2 x3 : Bool) :
    check_c52397c7c526_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c52397c7c526_14, and_assoc]
example : (check_c52397c7c526_14 false false false, check_c52397c7c526_14 false false true, check_c52397c7c526_14 true false false) =
    (false, true, true) := by decide

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文
第十五条　产区内葡萄酒生产企业禁止下列行为：
（一）使用不符合食品安全标准的酿酒葡萄作原料；
（二）违反法律、法规使用食品添加剂；
（三）掺杂、掺假、以假充真、以次充好，或者以不合格产品冒充合格产品；
（四）未按照法律法规规定制定并实施葡萄酒生产控制要求；
（五）伪造葡萄酒生产记录和产地，伪造或者冒用他人厂名厂址；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「产区内葡萄酒生产企业禁止下列行为：」
-/
def check_f0eaa9326ff2_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f0eaa9326ff2_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f0eaa9326ff2_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f0eaa9326ff2_15, and_assoc]
example : (check_f0eaa9326ff2_15 false false false false false false, check_f0eaa9326ff2_15 false false false false false true, check_f0eaa9326ff2_15 true false false false false false) =
    (false, true, true) := by decide

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文
第二十八条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_f0eaa9326ff2_28 := reached 20230901
theorem rule_f0eaa9326ff2_28 (d : Nat) (h : check_f0eaa9326ff2_28 d) (later : Nat) (le : d ≤ later) :
    check_f0eaa9326ff2_28 later := reached_later h le
example : ¬ check_f0eaa9326ff2_28 20230831 ∧ check_f0eaa9326ff2_28 20230901 := by
  unfold check_f0eaa9326ff2_28 reached
  decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文
第二十二条　违反本条例规定，有下列情形之一的，由市、县（区）人民政府文物主管部门责令改正；造成严重后果的，处十万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书：
在禁止工程建设的长城段落的保护范围内进行工程建设的；
在长城保护范围或者建设控制地带内进行工程建设，未依法报批的；
因工程建设拆除、穿越、迁移长城的，或者未采取本条例规定的方式进行工程建设的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_c9e49466a76d_22 := inBand 10000000 50000000
theorem rule_c9e49466a76d_22 (fen : Nat) :
    check_c9e49466a76d_22 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c9e49466a76d_22 9999999, check_c9e49466a76d_22 10000000, check_c9e49466a76d_22 50000000, check_c9e49466a76d_22 50000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文
第二十五条　违反本条例第十九条第一项规定的，由市、县（区）公安机关依照《中华人民共和国治安管理处罚法》第六十三条的规定予以处罚。
违反本条例第十九条第二项、第三项规定的，由市、县（区）人民政府文物主管部门责令改正；拒不改正的，对个人处二百元以上五百元以下罚款，对单位处一千元以上三千元以下罚款；情节严重的，对个人处五百元以上一千元以下罚款，对单位处三千元以上一万元以下罚款。
违反本条例第十九条第四项至第九项规定的，由市、县（区）人民政府文物主管部门依照《中华人民共和国文物保护法》《长城保护条例》等法律、法规的有关规定予以处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c9e49466a76d_25 := inBand 20000 50000
theorem rule_c9e49466a76d_25 (fen : Nat) :
    check_c9e49466a76d_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c9e49466a76d_25 19999, check_c9e49466a76d_25 20000, check_c9e49466a76d_25 50000, check_c9e49466a76d_25 50001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文
第二十六条　违反本条例第二十条第一项规定的，由市、县（区）人民政府文物主管部门依照《中华人民共和国文物保护法》第六十六条的规定予以处罚。
违反本条例第二十条第二项至第四项规定的，由市、县（区）人民政府文物主管部门责令限期改正，处二千元以上五千元以下罚款；情节较重的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_c9e49466a76d_26 := inBand 200000 500000
theorem rule_c9e49466a76d_26 (fen : Nat) :
    check_c9e49466a76d_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c9e49466a76d_26 199999, check_c9e49466a76d_26 200000, check_c9e49466a76d_26 500000, check_c9e49466a76d_26 500001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文
第二十七条　擅自在长城保护范围内进行影视、广告拍摄以及举办大型活动的，由市、县（区）人民政府文物主管部门责令停止违法行为，没收违法所得，并处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_c9e49466a76d_27 := inBand 2000000 5000000
theorem rule_c9e49466a76d_27 (fen : Nat) :
    check_c9e49466a76d_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_c9e49466a76d_27 1999999, check_c9e49466a76d_27 2000000, check_c9e49466a76d_27 5000000, check_c9e49466a76d_27 5000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第二十二条　任何单位和个人都有权对违反本条例的行为进行投诉和举报。
市、县级人民政府市容和环境卫生主管部门以及其他对餐厨废弃物负有监督管理职责的部门应当建立投诉举报制度，接受公众对餐厨废弃物投放、收集、运输、处置违法活动的投诉和举报，并为投诉人或者举报人保密。受理投诉或者举报后，相关部门应当及时到现场检查处理，并在受理投诉或者举报后十五个工作日内将处理结果告知投诉人或者举报人。
工作日数余量 · 「十五个工作日内」
-/
def check_20ee58507ca0_22 := remaining .workday 15
theorem rule_20ee58507ca0_22 (used : Nat) :
    (∃ r : Int, check_20ee58507ca0_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_20ee58507ca0_22 .workday 14, check_20ee58507ca0_22 .workday 15, check_20ee58507ca0_22 .workday 16, check_20ee58507ca0_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第二十五条　违反本条例规定，单位和个人随意倾倒、抛撒、堆放或者焚烧餐厨废弃物的，由市、县级人民政府市容和环境卫生主管部门责令改正，没收违法所得，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_20ee58507ca0_25 := inBand 5000000 50000000
theorem rule_20ee58507ca0_25 (fen : Nat) :
    check_20ee58507ca0_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_20ee58507ca0_25 4999999, check_20ee58507ca0_25 5000000, check_20ee58507ca0_25 50000000, check_20ee58507ca0_25 50000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第二十六条　违反本条例规定，餐厨废弃物产生者将餐厨废弃物交由不具备相应资质条件的企业进行收集、运输的，由市、县级人民政府市容和环境卫生主管部门责令改正；拒不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_20ee58507ca0_26 := inBand 500000 5000000
theorem rule_20ee58507ca0_26 (fen : Nat) :
    check_20ee58507ca0_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_20ee58507ca0_26 499999, check_20ee58507ca0_26 500000, check_20ee58507ca0_26 5000000, check_20ee58507ca0_26 5000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第二十七条　违反本条例规定，收集、运输企业未将餐厨废弃物交由具备相应资质条件的处置企业进行无害化处理的，由市、县级人民政府市容和环境卫生主管部门责令改正，没收违法所得，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_20ee58507ca0_27 := inBand 10000000 100000000
theorem rule_20ee58507ca0_27 (fen : Nat) :
    check_20ee58507ca0_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_20ee58507ca0_27 9999999, check_20ee58507ca0_27 10000000, check_20ee58507ca0_27 100000000, check_20ee58507ca0_27 100000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第三十条　违反本条例规定，餐厨废弃物收集、运输企业擅自停业、歇业的，由市、县级人民政府市容和环境卫生主管部门责令改正，处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
餐厨废弃物处置企业擅自关闭、闲置或者拆除餐厨废弃物处置设施、场所的，由市、县级人民政府市容和环境卫生主管部门责令改正，没收违法所得，处十万元以上一百万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_20ee58507ca0_30 := inBand 1000000 3000000
theorem rule_20ee58507ca0_30 (fen : Nat) :
    check_20ee58507ca0_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_20ee58507ca0_30 999999, check_20ee58507ca0_30 1000000, check_20ee58507ca0_30 3000000, check_20ee58507ca0_30 3000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第三十一条　违反本条例规定，畜禽养殖场、养殖小区利用未经无害化处理的餐厨废弃物饲喂畜禽的，由市、县级人民政府市容和环境卫生主管部门责令改正，没收违法所得，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_20ee58507ca0_31 := inBand 10000000 100000000
theorem rule_20ee58507ca0_31 (fen : Nat) :
    check_20ee58507ca0_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_20ee58507ca0_31 9999999, check_20ee58507ca0_31 10000000, check_20ee58507ca0_31 100000000, check_20ee58507ca0_31 100000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第三十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_20ee58507ca0_33 := reached 20260101
theorem rule_20ee58507ca0_33 (d : Nat) (h : check_20ee58507ca0_33 d) (later : Nat) (le : d ≤ later) :
    check_20ee58507ca0_33 later := reached_later h le
example : ¬ check_20ee58507ca0_33 20251231 ∧ check_20ee58507ca0_33 20260101 := by
  unfold check_20ee58507ca0_33 reached
  decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第十条　市、县级人民政府及负有饮用水水源地监督管理职责的部门、单位应当依法公开饮用水水源地环境信息，公布举报电话、电子邮箱和网络平台等，完善公众参与渠道。
任何单位和个人都有保护饮用水水源地的义务，有权制止、举报污染或者破坏饮用水水源地的行为。实名举报的，受理单位应当在七个工作日内回复举报人。
对保护饮用水水源地做出突出贡献的单位和个人，由市、县级人民政府给予奖励。
工作日数余量 · 「七个工作日内」
-/
def check_52659eff2075_10 := remaining .workday 7
theorem rule_52659eff2075_10 (used : Nat) :
    (∃ r : Int, check_52659eff2075_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_52659eff2075_10 .workday 6, check_52659eff2075_10 .workday 7, check_52659eff2075_10 .workday 8, check_52659eff2075_10 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第三十一条　违反本条例第十五条第三款、第十六条第三款、第十七条第三款规定的，由生态环境主管部门、水行政主管部门按照各自职责责令停止违法行为，恢复原状，可以处三千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_52659eff2075_31 := inBand 300000 1000000
theorem rule_52659eff2075_31 (fen : Nat) :
    check_52659eff2075_31 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_52659eff2075_31 299999, check_52659eff2075_31 300000, check_52659eff2075_31 1000000, check_52659eff2075_31 1000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第三十三条　违反本条例第二十一条规定，在饮用水水源保护区内建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第二十一条规定，在饮用水水源一级保护区内采用设置网箱、围栏的方式进行水产养殖的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_52659eff2075_33 := inBand 10000000 50000000
theorem rule_52659eff2075_33 (fen : Nat) :
    check_52659eff2075_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_52659eff2075_33 9999999, check_52659eff2075_33 10000000, check_52659eff2075_33 50000000, check_52659eff2075_33 50000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第三十四条　违反本条例第二十二条规定，在饮用水水源保护区内设置排污口的，由市、县级人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
违反本条例第二十二条规定，在饮用水水源一级保护区内组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_52659eff2075_34 := inBand 10000000 50000000
theorem rule_52659eff2075_34 (fen : Nat) :
    check_52659eff2075_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_52659eff2075_34 9999999, check_52659eff2075_34 10000000, check_52659eff2075_34 50000000, check_52659eff2075_34 50000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第三十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_52659eff2075_38 := reached 20250101
theorem rule_52659eff2075_38 (d : Nat) (h : check_52659eff2075_38 d) (later : Nat) (le : d ≤ later) :
    check_52659eff2075_38 later := reached_later h le
example : ¬ check_52659eff2075_38 20241231 ∧ check_52659eff2075_38 20250101 := by
  unfold check_52659eff2075_38 reached
  decide

end LocalLaw.Supplement
