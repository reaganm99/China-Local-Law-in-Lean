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

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文
第五十七条　本条例自2023年4月1日起施行。
施行日 · 「本条例自2023年4月1日起施行。」
-/
def check_51c0390a6eaf_57 := reached 20230401
theorem rule_51c0390a6eaf_57 (d : Nat) (h : check_51c0390a6eaf_57 d) (later : Nat) (le : d ≤ later) :
    check_51c0390a6eaf_57 later := reached_later h le
example : ¬ check_51c0390a6eaf_57 20230331 ∧ check_51c0390a6eaf_57 20230401 := by
  unfold check_51c0390a6eaf_57 reached
  decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第十四条　在重点管理区内养犬的，应当符合下列条件：
（一）本市户籍人口或者持有居住证的常住人口；
（二）具有完全民事行为能力；
（三）具有独户住所；
（四）犬只符合规定的要求，未列入禁养名录；
（五）对犬只进行狂犬病免疫接种并植入电子标识。
全部条件 · 「在重点管理区内养犬的，应当符合下列条件：」
-/
def check_1d38b14489e8_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_1d38b14489e8_14 (x1 x2 x3 x4 x5 : Bool) :
    check_1d38b14489e8_14 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_1d38b14489e8_14, and_assoc]
example : (check_1d38b14489e8_14 true true true true true, check_1d38b14489e8_14 true true true true false, check_1d38b14489e8_14 false true true true true) =
    (true, false, false) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第十五条　重点管理区的养犬人应当自取得犬只狂犬病免疫接种证明之日起十五日内，向公安机关申请办理养犬登记。
公安机关自收到养犬登记申请之日起一个工作日内，对符合养犬条件的，应当予以登记，核发养犬登记证、犬牌；不符合养犬条件的，不予登记，书面说明理由，并告知申请人于十五日内将犬只自行处置或者送到犬只收容救助留检场所。
公安机关和农业农村部门可以设立联合办公场所，实现犬只狂犬病免疫接种与养犬登记发证在同一场所办理。
违反第一款规定的，由公安机关责令限期改正，并按每只处一千元罚款；逾期未改正的，没收犬只。
日数余量 · 「自取得犬只狂犬病免疫接种证明之日起十五日内」
-/
def check_1d38b14489e8_15 := remaining .day 15
theorem rule_1d38b14489e8_15 (used : Nat) :
    (∃ r : Int, check_1d38b14489e8_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1d38b14489e8_15 .day 14, check_1d38b14489e8_15 .day 15, check_1d38b14489e8_15 .day 16, check_1d38b14489e8_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第十六条　禁止伪造、涂改、冒用、转让、买卖养犬登记证、犬牌、电子标识、犬只狂犬病免疫接种证明。
损毁、遗失养犬登记证、犬牌、电子标识的，应当在十五日内补办或补植。
违反第一款规定的，由公安机关处二千元罚款；构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》处罚；构成犯罪的，依法追究刑事责任。违反第二款规定的，由公安机关处二百元罚款。
日数余量 · 「十五日内」
-/
def check_1d38b14489e8_16 := remaining .day 15
theorem rule_1d38b14489e8_16 (used : Nat) :
    (∃ r : Int, check_1d38b14489e8_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1d38b14489e8_16 .day 14, check_1d38b14489e8_16 .day 15, check_1d38b14489e8_16 .day 16, check_1d38b14489e8_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第十七条　在重点管理区，犬只死亡、失踪、转让他人或者养犬人变动住（居）所、放弃饲养并妥善处理犬只的，养犬人应当在相关事项发生之日起十五日内到原登记地点办理注销、变更手续。
违反前款规定，逾期不办理注销、变更手续的，由公安机关处五百元罚款。
日数余量 · 「十五日内」
-/
def check_1d38b14489e8_17 := remaining .day 15
theorem rule_1d38b14489e8_17 (used : Nat) :
    (∃ r : Int, check_1d38b14489e8_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1d38b14489e8_17 .day 14, check_1d38b14489e8_17 .day 15, check_1d38b14489e8_17 .day 16, check_1d38b14489e8_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第二十四条　犬吠干扰他人正常生活的，养犬人应当采取有效措施即时制止。
违反前款规定，由公安机关给予警告；拒不改正的，处二百元以上五百元以下罚款；仍拒不改正的，注销养犬登记，二年内不予办理养犬登记。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_1d38b14489e8_24 := inBand 20000 50000
theorem rule_1d38b14489e8_24 (fen : Nat) :
    check_1d38b14489e8_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1d38b14489e8_24 19999, check_1d38b14489e8_24 20000, check_1d38b14489e8_24 50000, check_1d38b14489e8_24 50001) =
    (false, true, true, false) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第二十九条　禁止虐待，遗弃，组织、参与斗犬等伤害犬只的行为；禁止利用犬只从事赌博活动。
违反前款规定，虐待犬只的，由公安机关责令改正，情节严重的，处二百元以上五百元以下罚款；遗弃犬只的，由公安机关责令改正，拒不改正的，按每只处五百元罚款，五年内不予办理养犬登记；组织、参与斗犬的，由公安机关处一千元以上五千元以下罚款；利用犬只从事赌博活动的，由公安机关依法予以处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_1d38b14489e8_29 := inBand 20000 50000
theorem rule_1d38b14489e8_29 (fen : Nat) :
    check_1d38b14489e8_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1d38b14489e8_29 19999, check_1d38b14489e8_29 20000, check_1d38b14489e8_29 50000, check_1d38b14489e8_29 50001) =
    (false, true, true, false) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第三十四条　犬只收容救助留检场所应当制定工作规范，建立犬只信息查询平台供公众免费查询。
犬只收容救助留检场所应当对收留的犬只建立信息档案；对登记的流浪犬只，应当在三日内通知养犬人认领，无法通知或者未登记的，应当依法发布招领公告。
日数余量 · 「三日内」
-/
def check_1d38b14489e8_34 := remaining .day 3
theorem rule_1d38b14489e8_34 (used : Nat) :
    (∃ r : Int, check_1d38b14489e8_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1d38b14489e8_34 .day 2, check_1d38b14489e8_34 .day 3, check_1d38b14489e8_34 .day 4, check_1d38b14489e8_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第三十九条　在重点管理区内，禁止销售列入禁养名录的犬只。
违反前款规定的，由市场监管部门予以没收，并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_1d38b14489e8_39 := inBand 200000 500000
theorem rule_1d38b14489e8_39 (fen : Nat) :
    check_1d38b14489e8_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_1d38b14489e8_39 199999, check_1d38b14489e8_39 200000, check_1d38b14489e8_39 500000, check_1d38b14489e8_39 500001) =
    (false, true, true, false) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第四十八条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_1d38b14489e8_48 := reached 20190901
theorem rule_1d38b14489e8_48 (d : Nat) (h : check_1d38b14489e8_48 d) (later : Nat) (le : d ≤ later) :
    check_1d38b14489e8_48 later := reached_later h le
example : ¬ check_1d38b14489e8_48 20190831 ∧ check_1d38b14489e8_48 20190901 := by
  unfold check_1d38b14489e8_48 reached
  decide

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文
第二十九条　禁止侵占、损坏农村生活污水治理设施。
违反前款规定的，由农村生活污水治理主管部门责令改正，对单位处一千元以上一万元以下的罚款，对个人处一百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_83908b107ac3_29 := inBand 100000 1000000
theorem rule_83908b107ac3_29 (fen : Nat) :
    check_83908b107ac3_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_83908b107ac3_29 99999, check_83908b107ac3_29 100000, check_83908b107ac3_29 1000000, check_83908b107ac3_29 1000001) =
    (false, true, true, false) := by decide

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文
第三十七条　禁止侵占、损坏农村公共卫生厕所设施。
违反前款规定的，由县（市、区）人民政府确定的监督管理部门责令改正，对单位处一千元以上五千元以下的罚款，对个人处一百元以上五百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_83908b107ac3_37 := inBand 100000 500000
theorem rule_83908b107ac3_37 (fen : Nat) :
    check_83908b107ac3_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_83908b107ac3_37 99999, check_83908b107ac3_37 100000, check_83908b107ac3_37 500000, check_83908b107ac3_37 500001) =
    (false, true, true, false) := by decide

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文
第四十七条　禁止在村庄内公共区域随意堆放秸秆、柴草、粪便以及其他杂物。
违反前款规定的，由县（市、区）人民政府确定的监督管理部门责令限期改正；逾期不改正的，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_83908b107ac3_47 := inBand 10000 50000
theorem rule_83908b107ac3_47 (fen : Nat) :
    check_83908b107ac3_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_83908b107ac3_47 9999, check_83908b107ac3_47 10000, check_83908b107ac3_47 50000, check_83908b107ac3_47 50001) =
    (false, true, true, false) := by decide

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文
第四十九条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_83908b107ac3_49 := reached 20220501
theorem rule_83908b107ac3_49 (d : Nat) (h : check_83908b107ac3_49 d) (later : Nat) (le : d ≤ later) :
    check_83908b107ac3_49 later := reached_later h le
example : ¬ check_83908b107ac3_49 20220430 ∧ check_83908b107ac3_49 20220501 := by
  unfold check_83908b107ac3_49 reached
  decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第十七条　禁止下列损害古树名木的行为：
（一）砍伐或者擅自迁移；
（二）在古树名木保护范围内新建扩建建筑物或者构筑物、非通透性硬化地面、挖坑取土、动用明火、堆放和倾倒有毒有害物品；
（三）刻划、钉钉、剥皮挖根、攀树折枝、悬挂重物；
（四）其他损害古树名木正常生长的行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_e692d64eda79_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e692d64eda79_17 (x1 x2 x3 x4 : Bool) :
    check_e692d64eda79_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e692d64eda79_17, and_assoc]
example : (check_e692d64eda79_17 false false false false, check_e692d64eda79_17 false false false true, check_e692d64eda79_17 true false false false) =
    (false, true, true) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第二十一条　古树名木发生病虫害，或者遭受人为和自然损伤，出现了明显的生长衰弱、濒危症状的，养护人应当及时报告当地古树名木主管部门。
古树名木主管部门应当自接到报告之日起二个工作日内，组织专家和技术人员进行现场调查，并采取相关措施对古树名木进行复壮和抢救。
工作日数余量 · 「自接到报告之日起二个工作日内」
-/
def check_e692d64eda79_21 := remaining .workday 2
theorem rule_e692d64eda79_21 (used : Nat) :
    (∃ r : Int, check_e692d64eda79_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_e692d64eda79_21 .workday 1, check_e692d64eda79_21 .workday 2, check_e692d64eda79_21 .workday 3, check_e692d64eda79_21 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第二十二条　古树名木死亡的，养护人应当及时报告县（市、区）人民政府古树名木主管部门。古树名木主管部门应当自接到报告之日起十个工作日内组织人员进行核实，并查明原因；确认已死亡的，应当按照原审核程序报上级古树名木主管部门备案。
已死亡的古树名木具有重要景观、文化、科研价值的，可以采取相应处理措施后予以保留。确需砍伐的，应当依法办理审批手续。
工作日数余量 · 「自接到报告之日起十个工作日内」
-/
def check_e692d64eda79_22 := remaining .workday 10
theorem rule_e692d64eda79_22 (used : Nat) :
    (∃ r : Int, check_e692d64eda79_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e692d64eda79_22 .workday 9, check_e692d64eda79_22 .workday 10, check_e692d64eda79_22 .workday 11, check_e692d64eda79_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第二十四条　违反本条例规定，擅自移动或者损毁古树名木保护标志和保护设施的，由古树名木主管部门责令改正，可以处二百元以上五百元以下的罚款；情节严重的，处五百元以上二千元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_e692d64eda79_24 := inBand 20000 50000
theorem rule_e692d64eda79_24 (fen : Nat) :
    check_e692d64eda79_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_e692d64eda79_24 19999, check_e692d64eda79_24 20000, check_e692d64eda79_24 50000, check_e692d64eda79_24 50001) =
    (false, true, true, false) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第二十五条　违反本条例规定，在古树名木保护范围内新建扩建建筑物或者构筑物、非通透性硬化地面、挖坑取土、动用明火、堆放和倾倒有毒有害物品的，由古树名木主管部门责令改正，可以处五百元以上二千元以下的罚款；情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_e692d64eda79_25 := inBand 50000 200000
theorem rule_e692d64eda79_25 (fen : Nat) :
    check_e692d64eda79_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e692d64eda79_25 49999, check_e692d64eda79_25 50000, check_e692d64eda79_25 200000, check_e692d64eda79_25 200001) =
    (false, true, true, false) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第二十六条　违反本办法规定，建设单位未在施工前制定古树名木保护方案，或者未按照古树名木保护方案施工的，由市、县（市、区）人民政府古树名木主管部门责令改正，可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_e692d64eda79_26 := inBand 1000000 3000000
theorem rule_e692d64eda79_26 (fen : Nat) :
    check_e692d64eda79_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e692d64eda79_26 999999, check_e692d64eda79_26 1000000, check_e692d64eda79_26 3000000, check_e692d64eda79_26 3000001) =
    (false, true, true, false) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第二十七条　违反本条例规定，在古树名木上刻划、钉钉、剥皮挖根、攀树折枝、悬挂重物或者有其他损害古树名木正常生长行为的，由古树名木主管部门责令改正，可以处五百元以上二千元以下的罚款；情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_e692d64eda79_27 := inBand 50000 200000
theorem rule_e692d64eda79_27 (fen : Nat) :
    check_e692d64eda79_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e692d64eda79_27 49999, check_e692d64eda79_27 50000, check_e692d64eda79_27 200000, check_e692d64eda79_27 200001) =
    (false, true, true, false) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第二十八条　违反本条例规定，砍伐或者擅自迁移古树名木的，由古树名木主管部门责令停止违法行为，没收违法砍伐的古树名木和违法所得，赔偿损失，并按下列规定处罚：
（一）砍伐或者擅自迁移名木和一级保护古树的，每株处十万元以上三十万元以下的罚款；
（二）砍伐或者擅自迁移二级保护古树的，每株处五万元以上十万元以下的罚款；
（三）砍伐或者擅自迁移三级保护古树的，每株处三万元以上五万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_e692d64eda79_28 := inBand 10000000 30000000
theorem rule_e692d64eda79_28 (fen : Nat) :
    check_e692d64eda79_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_e692d64eda79_28 9999999, check_e692d64eda79_28 10000000, check_e692d64eda79_28 30000000, check_e692d64eda79_28 30000001) =
    (false, true, true, false) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文
第三十三条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_e692d64eda79_33 := reached 20190701
theorem rule_e692d64eda79_33 (d : Nat) (h : check_e692d64eda79_33 d) (later : Nat) (le : d ≤ later) :
    check_e692d64eda79_33 later := reached_later h le
example : ¬ check_e692d64eda79_33 20190630 ∧ check_e692d64eda79_33 20190701 := by
  unfold check_e692d64eda79_33 reached
  decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第二十三条　各类城市绿化工程竣工验收合格之日起三十日内，建设单位应当在工程明显位置设置永久性标牌。标牌应当载明以下内容：
（一）建设、勘察、设计、施工、监理单位名称和项目负责人姓名；
（二）绿化平面图；
（三）绿地率、绿地面积及范围；
（四）应当载明的其他内容。
日数余量 · 「三十日内」
-/
def check_ff61b9dc1ac9_23 := remaining .day 30
theorem rule_ff61b9dc1ac9_23 (used : Nat) :
    (∃ r : Int, check_ff61b9dc1ac9_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ff61b9dc1ac9_23 .day 29, check_ff61b9dc1ac9_23 .day 30, check_ff61b9dc1ac9_23 .day 31, check_ff61b9dc1ac9_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第三十三条　任何单位和个人不得损坏城市树木花草和绿化设施。
城市绿地内禁止下列行为：
（一）放养家畜、家禽，种植蔬菜及其他农作物；
（二）在树木和绿化设施上刻字、钉钉、拴系牲畜等；
（三）偷盗、损毁花卉、树木，践踏草坪、攀折花木、摘果、剥树皮、挖根等；
（四）硬化树穴、就树搭棚、架设管线、设置广告等；
（五）挖坑、取土、焚烧；
（六）乱丢垃圾，倾倒腐蚀性液体、机油等损害树木正常生长的物质；
（七）停放车辆碾压绿地；
（八）其他损害城市绿地及其设施的行为。
禁止行为 · 「城市绿地内禁止下列行为：」
-/
def check_ff61b9dc1ac9_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ff61b9dc1ac9_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ff61b9dc1ac9_33 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ff61b9dc1ac9_33, and_assoc]
example : (check_ff61b9dc1ac9_33 false false false false false false false false, check_ff61b9dc1ac9_33 false false false false false false false true, check_ff61b9dc1ac9_33 true false false false false false false false) =
    (false, true, true) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第三十六条　因抢险救灾等紧急情况需要砍伐树木或者临时占用绿地的，相关单位或者个人可以先行处理，并在抢险救灾等紧急情况结束之日起三个工作日内补办相关手续。
因生产或者交通事故等原因损毁城市绿地树木花草或者绿化设施的，应当赔偿。
工作日数余量 · 「三个工作日内」
-/
def check_ff61b9dc1ac9_36 := remaining .workday 3
theorem rule_ff61b9dc1ac9_36 (used : Nat) :
    (∃ r : Int, check_ff61b9dc1ac9_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ff61b9dc1ac9_36 .workday 2, check_ff61b9dc1ac9_36 .workday 3, check_ff61b9dc1ac9_36 .workday 4, check_ff61b9dc1ac9_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第四十条　城市绿化行政主管部门应当建立投诉举报制度，及时处理关于城市绿化违法行为的投诉举报案件，并在办结后五日内向投诉举报人反馈。城市绿化行政主管部门应当对投诉举报人信息严格保密。
日数余量 · 「五日内」
-/
def check_ff61b9dc1ac9_40 := remaining .day 5
theorem rule_ff61b9dc1ac9_40 (used : Nat) :
    (∃ r : Int, check_ff61b9dc1ac9_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ff61b9dc1ac9_40 .day 4, check_ff61b9dc1ac9_40 .day 5, check_ff61b9dc1ac9_40 .day 6, check_ff61b9dc1ac9_40 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第四十二条　违反本条例第十七条规定，附属绿化工程未在主体工程竣工验收后第一个绿化季节完成的，责令限期完成，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ff61b9dc1ac9_42 := inBand 1000000 5000000
theorem rule_ff61b9dc1ac9_42 (fen : Nat) :
    check_ff61b9dc1ac9_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ff61b9dc1ac9_42 999999, check_ff61b9dc1ac9_42 1000000, check_ff61b9dc1ac9_42 5000000, check_ff61b9dc1ac9_42 5000001) =
    (false, true, true, false) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第四十三条　违反本条例第二十七条规定，城市绿地养护管理责任人未履行绿地管理责任或者养护不当造成绿地损害的，责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_ff61b9dc1ac9_43 := inBand 100000 1000000
theorem rule_ff61b9dc1ac9_43 (fen : Nat) :
    check_ff61b9dc1ac9_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ff61b9dc1ac9_43 99999, check_ff61b9dc1ac9_43 100000, check_ff61b9dc1ac9_43 1000000, check_ff61b9dc1ac9_43 1000001) =
    (false, true, true, false) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第四十七条　违反本条例第三十五条第一款规定，未按照国家、省、市标准和技术规范修剪城市树木的，责令停止违法行为，可以处每株二百元以上一千元以下的罚款；采取截除树木主干、去除树冠等方式过度修剪的，处树木评估价值一倍以上三倍以下的罚款；造成树木死亡的，处树木评估价值三倍以上五倍以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_ff61b9dc1ac9_47 := inBand 20000 100000
theorem rule_ff61b9dc1ac9_47 (fen : Nat) :
    check_ff61b9dc1ac9_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ff61b9dc1ac9_47 19999, check_ff61b9dc1ac9_47 20000, check_ff61b9dc1ac9_47 100000, check_ff61b9dc1ac9_47 100001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第二十三条　城镇道路两侧建筑物的阳台外、顶部、平台、窗外、外走廊等应当保持整洁，不得堆放、吊挂或者晾晒有碍城镇容貌的物品。
封闭建筑物阳台的，不得超出建筑物外墙面，其外型、规格、色彩应当符合城镇容貌标准。
违反第一款规定的，责令停止违法行为，限期清理或者采取其他补救措施；逾期未清理或者未采取其他补救措施的，处以五十元以上二百元以下的罚款。
违反第二款规定的，责令限期改正；逾期不改正的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_4142b0dcd456_23 := inBand 5000 20000
theorem rule_4142b0dcd456_23 (fen : Nat) :
    check_4142b0dcd456_23 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4142b0dcd456_23 4999, check_4142b0dcd456_23 5000, check_4142b0dcd456_23 20000, check_4142b0dcd456_23 20001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第二十五条　电力、有线电视、通信等各类管线、杆体、箱体，应当设置规范，安全有序，符合城镇容貌标准。废弃管线、杆体、箱体应当及时予以拆除。
运营单位应当对各自管线、杆体、箱体等设施的产权进行规范明晰标识；新建管线一般入地埋设，现有架空管线采取入地埋设、多杆合并等方式逐步改造，或者采取隐蔽措施。
违反第一款规定，管线、杆体、箱体设置不符合城镇容貌标准或者弃用后未拆除的，责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_4142b0dcd456_25 := inBand 100000 1000000
theorem rule_4142b0dcd456_25 (fen : Nat) :
    check_4142b0dcd456_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4142b0dcd456_25 99999, check_4142b0dcd456_25 100000, check_4142b0dcd456_25 1000000, check_4142b0dcd456_25 1000001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第二十七条　城镇道路两侧的经营者不得超出门窗或者外墙摆卖商品及从事维修、清洗等其他经营行为。
违反前款规定的，责令改正，对个人处以二百元以下的罚款，对单位处以二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_4142b0dcd456_27 := inBand 20000 200000
theorem rule_4142b0dcd456_27 (fen : Nat) :
    check_4142b0dcd456_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_4142b0dcd456_27 19999, check_4142b0dcd456_27 20000, check_4142b0dcd456_27 200000, check_4142b0dcd456_27 200001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第二十九条　任何单位和个人不得在街道两侧和公园、绿地、广场及其他公共场地堆放物料，放置物品。但因建设等特殊需要在街道两侧和公共场地临时堆放物料的，应当经行政审批服务部门批准并现场公示。
违反前款规定的，责令停止违法行为，限期清理或者采取其他补救措施；逾期未清理或者未采取其他补救措施的，处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_4142b0dcd456_29 := inBand 50000 500000
theorem rule_4142b0dcd456_29 (fen : Nat) :
    check_4142b0dcd456_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4142b0dcd456_29 49999, check_4142b0dcd456_29 50000, check_4142b0dcd456_29 500000, check_4142b0dcd456_29 500001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第三十条　城镇道路两侧建筑物退让道路红线的区域，铺设的道板砖等设施应保持完好、整洁，出现损坏、缺失时，所有权人或者使用权人应及时修复、更换。
违反前款规定的，责令限期改正；逾期不改正的，处以一千元以上三万元以下的罚款。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_4142b0dcd456_30 := inBand 100000 3000000
theorem rule_4142b0dcd456_30 (fen : Nat) :
    check_4142b0dcd456_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_4142b0dcd456_30 99999, check_4142b0dcd456_30 100000, check_4142b0dcd456_30 3000000, check_4142b0dcd456_30 3000001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第三十一条　市、县（市、区）、镇人民政府应当合理布局、规范设置临时经营场所，并对卫生、秩序、食品安全等事项加强监督管理。国家机关、主要道路、车站、医院、学校、幼儿园等周边不得设置临时经营场所。
任何单位和个人不得擅自占用城镇道路、公园、广场等公共场所摆摊设点或者作为集贸市场、停车场所；不得设置隔离桩、地锁等设施圈占公共场所。
违反第二款规定，擅自占用城镇道路、公园、广场等公共场所作为集贸市场或者停车场所的，或者设置隔离桩、地锁等设施圈占公共场所的，责令限期改正；逾期不改正的，处以一千元以上二万元以下的罚款。擅自占用城镇道路、公园、广场等公共场所摆摊设点的，责令限期改正；逾期不改正的，处以五十元以上二千元以下的罚款。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_4142b0dcd456_31 := inBand 100000 2000000
theorem rule_4142b0dcd456_31 (fen : Nat) :
    check_4142b0dcd456_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_4142b0dcd456_31 99999, check_4142b0dcd456_31 100000, check_4142b0dcd456_31 2000000, check_4142b0dcd456_31 2000001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第三十二条　窨井盖、沟盖、雨箅等设施出现破损、移位或者丢失的，产权单位或者管理单位应当及时设立警示标志，并予以补装、更换或者正位。
违反前款规定的，责令限期改正；逾期不改正的，处以一千元以上二万元以下的罚款。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_4142b0dcd456_32 := inBand 100000 2000000
theorem rule_4142b0dcd456_32 (fen : Nat) :
    check_4142b0dcd456_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_4142b0dcd456_32 99999, check_4142b0dcd456_32 100000, check_4142b0dcd456_32 2000000, check_4142b0dcd456_32 2000001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第三十六条　设置的户外广告应当符合广告设置规划要求，保持外形美观、安全牢固和亮化设施功能完好，不得妨碍交通、损坏公共设施、影响城镇容貌和居民生活。
对外形污损、图文残缺、灯光显示不完整等影响城镇容貌以及存在安全隐患的，应当及时维修、翻新或者更换。
违反前款规定的，限期维修、翻新或者更换；逾期未维修、翻新或者更换的，处以二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_4142b0dcd456_36 := inBand 20000 200000
theorem rule_4142b0dcd456_36 (fen : Nat) :
    check_4142b0dcd456_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_4142b0dcd456_36 19999, check_4142b0dcd456_36 20000, check_4142b0dcd456_36 200000, check_4142b0dcd456_36 200001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第三十七条　未经行政审批服务部门批准，不得在城市建筑物、设施上张贴、张挂宣传品。
违反前款规定的，责令停止违法行为，限期清理、拆除或者采取其他补救措施；逾期未清理、拆除或者采取其他补救措施的，处以二百元以上五千元以下的罚款。
罚款区间 · 「二百元以上五千元以下的罚款」
-/
def check_4142b0dcd456_37 := inBand 20000 500000
theorem rule_4142b0dcd456_37 (fen : Nat) :
    check_4142b0dcd456_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 480000 :=
  offset_iff 20000 500000 fen (by decide)
example : (check_4142b0dcd456_37 19999, check_4142b0dcd456_37 20000, check_4142b0dcd456_37 500000, check_4142b0dcd456_37 500001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第三十八条　设置大型户外广告应当经行政审批服务部门批准。
违反前款规定，擅自设置大型户外广告的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，可处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_4142b0dcd456_38 := inBand 200000 2000000
theorem rule_4142b0dcd456_38 (fen : Nat) :
    check_4142b0dcd456_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4142b0dcd456_38 199999, check_4142b0dcd456_38 200000, check_4142b0dcd456_38 2000000, check_4142b0dcd456_38 2000001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第四十条　户外广告设施空置超过十五日的，应当设置公益广告。招租广告可以与公益广告同时发布，招租广告面积所占比例不得超过广告设施面积的五分之一。
户外广告设置期间，每年连续发布公益广告的时间不得少于十五日；重大活动或者重要节日期间，户外广告经营者应当按照规定设置公益广告。
违反第一款或者第二款规定的，责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_4142b0dcd456_40 := inBand 100000 1000000
theorem rule_4142b0dcd456_40 (fen : Nat) :
    check_4142b0dcd456_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4142b0dcd456_40 99999, check_4142b0dcd456_40 100000, check_4142b0dcd456_40 1000000, check_4142b0dcd456_40 1000001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第四十一条　任何单位和个人不得擅自在道路两侧、过街天桥、公园、广场等公共场所涂写、刻画广告或者张贴、散发印刷品广告。
违反前款规定的，对具体行为实施者处以五十元以上二百元以下的罚款；对广告发布者没收非法财物和违法所得，处以二万元以上五万元以下的罚款。涉嫌伪造证件等违反治安管理规定的，由公安机关查处；涉嫌非法印刷、发布广告的，由文化旅游、市场监管部门查处；涉嫌非法行医的，由卫生健康部门查处。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_4142b0dcd456_41 := inBand 5000 20000
theorem rule_4142b0dcd456_41 (fen : Nat) :
    check_4142b0dcd456_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4142b0dcd456_41 4999, check_4142b0dcd456_41 5000, check_4142b0dcd456_41 20000, check_4142b0dcd456_41 20001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第四十四条　任何单位和个人不得擅自迁移、拆除、使用城镇照明设施。
违反前款规定的，责令限期改正，对个人处以二百元以上一千元以下的罚款；对单位处以一千元以上三万元以下的罚款；造成损失的，依法赔偿损失。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_4142b0dcd456_44 := inBand 20000 100000
theorem rule_4142b0dcd456_44 (fen : Nat) :
    check_4142b0dcd456_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4142b0dcd456_44 19999, check_4142b0dcd456_44 20000, check_4142b0dcd456_44 100000, check_4142b0dcd456_44 100001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第四十六条　城市建成区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜和食用鸽。因教学、科研以及其他特殊需要饲养的除外。
违反前款规定的，由所在地镇人民政府或者街道办事处责令饲养人限期处理；逾期不处理的，由市、县（市、区）人民政府确定的部门处以每只（头）二十元以上一百元以下的罚款，罚款总额最高不得超过二千元。
罚款区间 · 「二十元以上一百元以下的罚款」
-/
def check_4142b0dcd456_46 := inBand 2000 10000
theorem rule_4142b0dcd456_46 (fen : Nat) :
    check_4142b0dcd456_46 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_4142b0dcd456_46 1999, check_4142b0dcd456_46 2000, check_4142b0dcd456_46 10000, check_4142b0dcd456_46 10001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第五十一条　因栽培或者修剪树木、花草等作业产生树枝、树叶等废弃物的，作业单位应当及时清除。
清理窨井淤泥产生的废弃物，作业单位应当及时清运、处理，并清洗作业场地，不得随意堆放。
违反本条第一款或者第二款规定的，责令限期清除；逾期不清除的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_4142b0dcd456_51 := inBand 50000 200000
theorem rule_4142b0dcd456_51 (fen : Nat) :
    check_4142b0dcd456_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4142b0dcd456_51 49999, check_4142b0dcd456_51 50000, check_4142b0dcd456_51 200000, check_4142b0dcd456_51 200001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第五十八条　城市管理等部门应当建立信息化管理、执法巡查、投诉受理、有奖举报等制度，及时发现和查处违反城镇容貌和环境卫生管理规定的行为。
城市管理等部门应当对投诉、举报认真进行调查处理，并在十五日内将处理意见反馈投诉人、举报人。
日数余量 · 「十五日内」
-/
def check_4142b0dcd456_58 := remaining .day 15
theorem rule_4142b0dcd456_58 (used : Nat) :
    (∃ r : Int, check_4142b0dcd456_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4142b0dcd456_58 .day 14, check_4142b0dcd456_58 .day 15, check_4142b0dcd456_58 .day 16, check_4142b0dcd456_58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文
第二十七条　违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由城市管理部门或者生态环境主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
违反本条例规定，在禁止焚烧的区域和时段露天焚烧落叶等产生烟尘污染的物质的，由城市管理部门或者生态环境主管部门责令改正，可以处五百元以上二千元以下的罚款。
违反本条例规定，在禁止焚烧的区域和时段露天焚烧秸秆的，由农业农村主管部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_66b0fbec1776_27 := inBand 1000000 10000000
theorem rule_66b0fbec1776_27 (fen : Nat) :
    check_66b0fbec1776_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_66b0fbec1776_27 999999, check_66b0fbec1776_27 1000000, check_66b0fbec1776_27 10000000, check_66b0fbec1776_27 10000001) =
    (false, true, true, false) := by decide

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文
第二十八条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由城市管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_66b0fbec1776_28 := inBand 500000 5000000
theorem rule_66b0fbec1776_28 (fen : Nat) :
    check_66b0fbec1776_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_66b0fbec1776_28 499999, check_66b0fbec1776_28 500000, check_66b0fbec1776_28 5000000, check_66b0fbec1776_28 5000001) =
    (false, true, true, false) := by decide

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文
第三十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_461c8651c8b6_36 := reached 20240101
theorem rule_461c8651c8b6_36 (d : Nat) (h : check_461c8651c8b6_36 d) (later : Nat) (le : d ≤ later) :
    check_461c8651c8b6_36 later := reached_later h le
example : ¬ check_461c8651c8b6_36 20231231 ∧ check_461c8651c8b6_36 20240101 := by
  unfold check_461c8651c8b6_36 reached
  decide

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文
第十七条　禁止下列破坏大运河文化遗产的行为：
（一）刻划、涂污或者损坏文物；
（二）擅自迁移、拆除不可移动文物；
（三）涂污、损坏、擅自移动或者拆除保护标识标志和界桩；
（四）擅自在文物保护单位的保护范围内进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；
（五）在文物保护单位的保护范围内进行建窑、取土、采石、挖砂、开矿、排污、深翻土地、建造坟墓等危害文物安全的活动；
（六）在文物保护单位的保护范围和建设控制地带内建设污染文物保护单位及其环境的设施；
（七）在文物保护单位的保护范围内倾倒或者存放易燃、易爆、有毒有害、腐蚀性、放射性等危害文物安全的物品；
（八）向运河及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物；
（九）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（十）破坏大运河非物质文化遗产的实物和场所，以歪曲、贬损等方式使用非物质文化遗产；
（十一）法律法规规定的其他破坏大运河文化遗产及其环境景观的行为。
禁止行为 · 「禁止下列破坏大运河文化遗产的行为：」
-/
def check_1f90e138c4ab_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1f90e138c4ab_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1f90e138c4ab_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1f90e138c4ab_17, and_assoc]
example : (check_1f90e138c4ab_17 false false false false false false false false false false false, check_1f90e138c4ab_17 false false false false false false false false false false true, check_1f90e138c4ab_17 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
原文
第七条　乘客应当安全、文明乘车，按照计价支付车费和乘车过程中发生的过路、过桥等费用。有下列情形之一的，客运出租汽车驾驶员有权拒绝或者中止提供运营服务，中止服务时已经产生的费用由乘客据实支付：
（一）携带体积、重量超过客运出租汽车承载能力的物品乘车的；
（二）携带宠物等动物乘车，未征得驾驶员同意的；
（三）在禁止停车的路段上下车的；
（四）不明确告知目的地或者前往目的地的道路无法行驶的；
（五）夜间乘坐客运出租汽车驶离本地或者到偏僻地区时，不配合驾驶员办理相关登记手续的；
（六）醉酒或者精神疾病患者丧失自控能力且无人陪同的；
（七）携带管制刀具、武器或者易燃、易爆、有毒等危险品、违禁品的；
（八）实施或者要求驾驶员做出违法违规行为的；
（九）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，客运出租汽车驾驶员有权拒绝或者中止提供运营服务，中止服务时已经产生的费用由乘客据实支付：」
-/
def check_f02bc510ed2c_7 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f02bc510ed2c_7 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f02bc510ed2c_7 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f02bc510ed2c_7, and_assoc]
example : (check_f02bc510ed2c_7 false false false false false false false false false, check_f02bc510ed2c_7 false false false false false false false false true, check_f02bc510ed2c_7 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
原文
第八条　客运出租汽车驾驶员有下列情形之一的，乘客有权拒绝支付车费：
（一）未经乘客允许另载他人的；
（二）巡游车驾驶员不按照规定使用计价器的；
（三）巡游车驾驶员不按照规定向乘客出具相应车费票据的；
（四）法律、法规规定的其他情形。
任一情形 · 「客运出租汽车驾驶员有下列情形之一的，乘客有权拒绝支付车费：」
-/
def check_f02bc510ed2c_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f02bc510ed2c_8 (x1 x2 x3 x4 : Bool) :
    check_f02bc510ed2c_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f02bc510ed2c_8, and_assoc]
example : (check_f02bc510ed2c_8 false false false false, check_f02bc510ed2c_8 false false false true, check_f02bc510ed2c_8 true false false false) =
    (false, true, true) := by decide

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文
第五十二条　本条例自2019年9月20日起施行。
施行日 · 「本条例自2019年9月20日起施行。」
-/
def check_cc49fe915bac_52 := reached 20190920
theorem rule_cc49fe915bac_52 (d : Nat) (h : check_cc49fe915bac_52 d) (later : Nat) (le : d ≤ later) :
    check_cc49fe915bac_52 later := reached_later h le
example : ¬ check_cc49fe915bac_52 20190919 ∧ check_cc49fe915bac_52 20190920 := by
  unfold check_cc49fe915bac_52 reached
  decide

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文
第三十三条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_7ab21dc29727_33 := reached 20260901
theorem rule_7ab21dc29727_33 (d : Nat) (h : check_7ab21dc29727_33 d) (later : Nat) (le : d ≤ later) :
    check_7ab21dc29727_33 later := reached_later h le
example : ¬ check_7ab21dc29727_33 20260831 ∧ check_7ab21dc29727_33 20260901 := by
  unfold check_7ab21dc29727_33 reached
  decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文
第六十八条　违反本条例规定，城镇排水与污水处理设施覆盖范围内的排水单位和个人，未按照国家有关规定将污水排入城镇排水设施，或者在雨水、污水分流地区将污水排入雨水管网的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_037a28b8c8f0_68 := inBand 10000000 20000000
theorem rule_037a28b8c8f0_68 (fen : Nat) :
    check_037a28b8c8f0_68 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_037a28b8c8f0_68 9999999, check_037a28b8c8f0_68 10000000, check_037a28b8c8f0_68 20000000, check_037a28b8c8f0_68 20000001) =
    (false, true, true, false) := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文
第七十条　违反本条例规定，有下列情形之一的，由交通运输主管部门按照职责分工责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，指定有治理能力的单位代为治理，所需费用由船舶承担：
（一）船舶向水体倾倒垃圾或者排放船舶的残油、废油、含油污水、生活污水；
（二）船舶装载运输油类或者有毒有害货物未采取防止溢流和渗漏的措施。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_037a28b8c8f0_70 := inBand 1000000 10000000
theorem rule_037a28b8c8f0_70 (fen : Nat) :
    check_037a28b8c8f0_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_037a28b8c8f0_70 999999, check_037a28b8c8f0_70 1000000, check_037a28b8c8f0_70 10000000, check_037a28b8c8f0_70 10000001) =
    (false, true, true, false) := by decide

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文
第二十六条　使用电动车辆不得有下列行为：
（一）电动车辆或者其蓄电池进入乘客电梯；
（二）在人员密集场所内为电动车辆充电；
（三）在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及其他不符合消防安全要求的室内场所停放电动车辆或者为其充电；
（四）法律、法规规定的其他违反消防安全的行为。
禁止行为 · 「使用电动车辆不得有下列行为：」
-/
def check_63a70e1be7d2_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_63a70e1be7d2_26 (x1 x2 x3 x4 : Bool) :
    check_63a70e1be7d2_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_63a70e1be7d2_26, and_assoc]
example : (check_63a70e1be7d2_26 false false false false, check_63a70e1be7d2_26 false false false true, check_63a70e1be7d2_26 true false false false) =
    (false, true, true) := by decide

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文
第四十一条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_63a70e1be7d2_41 := reached 20250301
theorem rule_63a70e1be7d2_41 (d : Nat) (h : check_63a70e1be7d2_41 d) (later : Nat) (le : d ≤ later) :
    check_63a70e1be7d2_41 later := reached_later h le
example : ¬ check_63a70e1be7d2_41 20250228 ∧ check_63a70e1be7d2_41 20250301 := by
  unfold check_63a70e1be7d2_41 reached
  decide

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文
第三十一条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_868d250f2187_31 := reached 20260301
theorem rule_868d250f2187_31 (d : Nat) (h : check_868d250f2187_31 d) (later : Nat) (le : d ≤ later) :
    check_868d250f2187_31 later := reached_later h le
example : ¬ check_868d250f2187_31 20260228 ∧ check_868d250f2187_31 20260301 := by
  unfold check_868d250f2187_31 reached
  decide

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文
第十八条　在禁止燃放烟花爆竹的时间、地点和区域或者以禁止的方式燃放烟花爆竹的，由公安部门责令停止燃放，处二百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_99903a929475_18 := inBand 20000 50000
theorem rule_99903a929475_18 (fen : Nat) :
    check_99903a929475_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_99903a929475_18 19999, check_99903a929475_18 20000, check_99903a929475_18 50000, check_99903a929475_18 50001) =
    (false, true, true, false) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第八条　建设单位办理商品房预售许可证或者商品房现售备案前，应当依法向建设项目所在地的县（市、区）物业主管部门申请划分物业服务区域。
物业主管部门应当自受理申请之日起二十日内，在征求街道办事处、乡镇人民政府等单位的意见后，进行划分登记，并告知建设单位，建设单位应当将划定的物业服务区域向物业买受人明示。
已划定的物业服务区域确需调整的，经物业服务区域内业主依法表决同意后，由县（市、区）物业主管部门按照本条例的规定重新划分登记。
已投入使用但尚未划分物业服务区域的，经人数占比百分之十以上的业主书面申请，由物业所在地的县（市、区）物业主管部门会同街道办事处、乡镇人民政府征求业主意见后，提出物业服务区域划分的建议方案，由业主共同决定后划定物业服务区域并公告。
非住宅物业服务区域划分，参照住宅物业服务区域划分程序进行。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_c8b7975faa86_8 := remaining .day 20
theorem rule_c8b7975faa86_8 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c8b7975faa86_8 .day 19, check_c8b7975faa86_8 .day 20, check_c8b7975faa86_8 .day 21, check_c8b7975faa86_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第十三条　在办理物业承接查验手续时，建设单位应当在县（市、区）物业主管部门、街道办事处、乡镇人民政府的监督下，依法向前期物业服务人移交物业服务用房和资料。
建设单位应当自物业交接后三十日内，在物业管理信息平台上填报承接查验资料。承接查验资料应当包括临时管理规约、建设单位移交资料清单、承接查验协议、查验记录、交接记录等。
日数余量 · 「三十日内」
-/
def check_c8b7975faa86_13 := remaining .day 30
theorem rule_c8b7975faa86_13 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c8b7975faa86_13 .day 29, check_c8b7975faa86_13 .day 30, check_c8b7975faa86_13 .day 31, check_c8b7975faa86_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第十八条　业主大会筹备组由七人以上单数组成，组长由街道办事处、乡镇人民政府派员担任，负责召集和主持筹备组工作，其他成员由业主、社区居民委员会、建设单位、前期物业服务人代表组成，其中业主所占比例不得低于筹备组总人数的二分之一。建设单位、前期物业服务人未参加筹备组的，不影响筹备组成立。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。
日数余量 · 「自成立之日起九十日内」
-/
def check_c8b7975faa86_18 := remaining .day 90
theorem rule_c8b7975faa86_18 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_c8b7975faa86_18 .day 89, check_c8b7975faa86_18 .day 90, check_c8b7975faa86_18 .day 91, check_c8b7975faa86_18 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第二十四条　业主委员会由五人以上单数组成。业主委员会成员应当由物业服务区域内的业主担任，每届任期不超过五年，可以连选连任。业主委员会成员的资格、具体人数以及增补规则在业主大会议事规则中规定。
业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会成员中推选主任、副主任和执行成员，主任、副主任可以兼任执行成员。
执行成员负责业主委员会的日常事务工作。
物业主管部门、街道办事处、乡镇人民政府应当定期组织开展业主委员会成员培训。
日数余量 · 「自选举产生之日起七日内」
-/
def check_c8b7975faa86_24 := remaining .day 7
theorem rule_c8b7975faa86_24 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c8b7975faa86_24 .day 6, check_c8b7975faa86_24 .day 7, check_c8b7975faa86_24 .day 8, check_c8b7975faa86_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第二十六条　业主委员会应当自选举产生之日起三十日内，依法向物业所在地的县（市、区）物业主管部门和街道办事处、乡镇人民政府备案。
县（市、区）物业主管部门自收到备案材料之日起十日内，对符合条件的发给业主委员会备案证明，并出具业主委员会刻制印章证明。业主委员会应当依法刻制、使用、管理印章和开立账户。
业主大会议事规则、管理规约、业主委员会成员发生变更的，业主委员会应当自变更之日起三十日内书面告知县（市、区）物业主管部门和街道办事处、乡镇人民政府。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_c8b7975faa86_26 := remaining .day 30
theorem rule_c8b7975faa86_26 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c8b7975faa86_26 .day 29, check_c8b7975faa86_26 .day 30, check_c8b7975faa86_26 .day 31, check_c8b7975faa86_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第二十七条　业主委员会应当按照业主大会的决定及议事规则召开会议。业主委员会会议应当有三分之二以上成员出席，作出决定时应当经全体成员过半数同意并签字确认。
业主委员会应当自业主大会、业主委员会作出决定之日起三日内，将业主大会、业主委员会的决定及会议情况以书面形式在物业服务区域内显著位置公告，并告知物业所在地社区居民委员会。
业主可以查阅业主委员会会议资料，并就涉及自身利益的事项向业主委员会提出询问，业主委员会应当予以答复。
日数余量 · 「自业主大会、业主委员会作出决定之日起三日内」
-/
def check_c8b7975faa86_27 := remaining .day 3
theorem rule_c8b7975faa86_27 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c8b7975faa86_27 .day 2, check_c8b7975faa86_27 .day 3, check_c8b7975faa86_27 .day 4, check_c8b7975faa86_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第二十八条　业主委员会及其成员不得有下列行为：
（一）拒不履行职责；
（二）越权行使业主大会职权或者不执行业主大会决定；
（三）挪用、侵占住宅专项维修资金、业主公共收益；
（四）利用职务便利索取、收受建设单位、物业服务人以及有利害关系业主提供的利益或者报酬，减免物业服务费、停车费等相关费用；
（五）虚构、转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理活动中形成的文件、资料；
（六）非法收集、使用、传输、买卖、泄露在物业管理活动中获取的业主、物业使用人个人以及家庭信息；
（七）拒不公示住宅专项维修资金使用管理、业主公共收益使用管理、物业服务用房使用管理等物业服务信息；
（八）擅自使用业主大会、业主委员会印章；
（九）打击、报复、诽谤、陷害有关投诉举报人；
（十）伪造业主签名、弄虚作假等其他违反法律法规的行为。
禁止行为 · 「业主委员会及其成员不得有下列行为：」
-/
def check_c8b7975faa86_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c8b7975faa86_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c8b7975faa86_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c8b7975faa86_28, and_assoc]
example : (check_c8b7975faa86_28 false false false false false false false false false false, check_c8b7975faa86_28 false false false false false false false false false true, check_c8b7975faa86_28 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第二十九条　业主委员会成员有下列情形之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员职务：
（一）以书面方式向业主大会提出辞职请求的；
（二）业主委员会过半数成员或者百分之二十以上业主提议撤销其成员职务的；
（三）存在本条例第二十八条规定情形的；
（四）法律、法规以及管理规约、业主大会议事规则规定的其他情形。
任一情形 · 「业主委员会成员有下列情形之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员职务：」
-/
def check_c8b7975faa86_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c8b7975faa86_29 (x1 x2 x3 x4 : Bool) :
    check_c8b7975faa86_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c8b7975faa86_29, and_assoc]
example : (check_c8b7975faa86_29 false false false false, check_c8b7975faa86_29 false false false true, check_c8b7975faa86_29 true false false false) =
    (false, true, true) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第三十一条　新一届业主委员会选举产生后，应当按照本条例第二十六条规定进行备案。
自新一届业主委员会选举产生之日起三日内，在街道办事处、乡镇人民政府的监督下，业主委员会的印章、资金、办公用房、物品、资料的管理人员应当将其移交给新一届业主委员会。未及时移交的，街道办事处、乡镇人民政府应当协调督促其移交。
日数余量 · 「自新一届业主委员会选举产生之日起三日内」
-/
def check_c8b7975faa86_31 := remaining .day 3
theorem rule_c8b7975faa86_31 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c8b7975faa86_31 .day 2, check_c8b7975faa86_31 .day 3, check_c8b7975faa86_31 .day 4, check_c8b7975faa86_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第三十三条　街道办事处、乡镇人民政府应当在有下列情形之一的住宅小区组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）连续两次组建筹备组失败的；
（三）具备首次业主大会会议召开条件，经筹备组两次组织仍未能召开的；
（四）筹备组两次组织召开首次业主大会会议仍未选举产生业主委员会的；
（五）业主委员会因任期届满、成员缺额、被罢免等情形，需要重新选举，经两次选举仍不能产生新的业主委员会的。
任一情形 · 「街道办事处、乡镇人民政府应当在有下列情形之一的住宅小区组建物业管理委员会：」
-/
def check_c8b7975faa86_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c8b7975faa86_33 (x1 x2 x3 x4 x5 : Bool) :
    check_c8b7975faa86_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c8b7975faa86_33, and_assoc]
example : (check_c8b7975faa86_33 false false false false false, check_c8b7975faa86_33 false false false false true, check_c8b7975faa86_33 true false false false false) =
    (false, true, true) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第三十五条　物业管理委员会组织业主依法共同决定物业管理事项，推动符合条件的物业服务区域成立业主大会、选举产生业主委员会。
物业管理委员会履行职责应当接受街道办事处、乡镇人民政府的指导和监督，并保障业主的知情权和监督权。
物业管理委员会自业主委员会选举产生之日起停止履行职责，并在三日内向业主委员会移交相关资料和财物，移交后自动解散。
日数余量 · 「三日内」
-/
def check_c8b7975faa86_35 := remaining .day 3
theorem rule_c8b7975faa86_35 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c8b7975faa86_35 .day 2, check_c8b7975faa86_35 .day 3, check_c8b7975faa86_35 .day 4, check_c8b7975faa86_35 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第三十六条　鼓励业主大会通过公开、公平、公正的市场竞争机制，采取招投标的方式选聘物业服务人。市物业主管部门应当建立全市统一的物业管理服务招投标平台，为物业管理服务招投标当事人提供指导和服务。
业主委员会应当与业主大会选聘的物业服务人签订书面物业服务合同，约定服务事项、服务质量、服务费用的标准和收取办法、双方的权利义务、专项维修资金的管理与使用、物业服务用房、服务期限、服务交接、违约责任等事项。物业服务人公开作出的有利于业主的服务承诺，为物业服务合同的组成部分。
物业服务人提供的服务达不到合同约定的等级和标准的，不得按照约定的等级和标准收取费用。物业服务人不得以通知、声明、告示等方式作出对业主不公平、不合理的规定，或者减轻、免除其损害业主合法权益应当承担的责任。
物业服务人应当自签订物业服务合同之日起十日内，将物业服务合同报物业所在地的县（市、区）物业主管部门备案；县（市、区）物业主管部门应当将相关信息推送街道办事处、乡镇人民政府。
日数余量 · 「自签订物业服务合同之日起十日内」
-/
def check_c8b7975faa86_36 := remaining .day 10
theorem rule_c8b7975faa86_36 (used : Nat) :
    (∃ r : Int, check_c8b7975faa86_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c8b7975faa86_36 .day 9, check_c8b7975faa86_36 .day 10, check_c8b7975faa86_36 .day 11, check_c8b7975faa86_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第四十条　物业服务人不得有下列行为：
（一）违反物业服务合同减少物业服务事项、降低物业服务标准；
（二）采取停止或者限制供电、供水、供热、供气、通信以及利用电梯、门禁控制系统限制车辆、人员出入等方式催交物业服务费；
（三）以指定装修人和限定装修材料等方式变相约束业主；
（四）擅自改变物业服务用房等业主共有部分的用途和权属；
（五）将人脸、指纹等生物识别技术作为开展物业服务相关活动的唯一方式；
（六）擅自拆除、损坏物业服务区域内的共用设施设备；
（七）擅自撤出物业服务区域、停止物业服务；
（八）挪用、侵占住宅专项维修资金、业主公共收益等共有资金；
（九）擅自扩大收费范围、提高收费标准或者重复收费；
（十）物业服务合同终止后，拒不撤出物业服务区域或者拒不移交有关财物、档案、资料等；
（十一）非法收集、使用、传输、买卖在物业服务活动中获取的业主、物业使用人的信息；
（十二）侵害业主合法权益的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_c8b7975faa86_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_c8b7975faa86_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_c8b7975faa86_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_c8b7975faa86_40, and_assoc]
example : (check_c8b7975faa86_40 false false false false false false false false false false false false, check_c8b7975faa86_40 false false false false false false false false false false false true, check_c8b7975faa86_40 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第六十五条　违反本条例第四十条第二项规定，物业服务人采取停止或者限制供电、供水、供热、供气、通信以及利用电梯、门禁控制系统限制车辆、人员出入等方式催交物业服务费的，由物业主管部门给予警告，并责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_c8b7975faa86_65 := inBand 200000 1000000
theorem rule_c8b7975faa86_65 (fen : Nat) :
    check_c8b7975faa86_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c8b7975faa86_65 199999, check_c8b7975faa86_65 200000, check_c8b7975faa86_65 1000000, check_c8b7975faa86_65 1000001) =
    (false, true, true, false) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第六十七条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_c8b7975faa86_67 := reached 20240501
theorem rule_c8b7975faa86_67 (d : Nat) (h : check_c8b7975faa86_67 d) (later : Nat) (le : d ≤ later) :
    check_c8b7975faa86_67 later := reached_later h le
example : ¬ check_c8b7975faa86_67 20240430 ∧ check_c8b7975faa86_67 20240501 := by
  unfold check_c8b7975faa86_67 reached
  decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第十条　电梯的安装、改造、修理，应当由电梯制造单位或者其委托的依法取得相应资质的单位进行。受委托单位不得转包、分包或者变相转包、分包电梯的安装、改造、修理业务。
原电梯制造单位已经注销或者不再具备相应资质的，电梯的改造、修理应当由电梯使用单位委托依法取得相应资质的单位进行。承担电梯改造、修理的单位，对电梯质量安全负责，并向电梯使用单位提供电梯改造、修理的技术资料。改造单位应当更换电梯产品铭牌，并承担电梯制造单位的义务。
电梯的安装、改造、重大修理竣工并经监督检验合格后三十日内，施工单位应当向使用单位移交有关技术资料、监督检验报告，并办理书面交接手续。
日数余量 · 「三十日内」
-/
def check_a42c22527636_10 := remaining .day 30
theorem rule_a42c22527636_10 (used : Nat) :
    (∃ r : Int, check_a42c22527636_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a42c22527636_10 .day 29, check_a42c22527636_10 .day 30, check_a42c22527636_10 .day 31, check_a42c22527636_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第十二条　电梯使用单位应当依法办理电梯使用登记。使用单位变更的，原使用单位应当在变更之日起三十日内向新使用单位移交电梯安全技术档案。新使用单位应当按照特种设备使用管理相关规定办理使用单位变更登记。
日数余量 · 「三十日内」
-/
def check_a42c22527636_12 := remaining .day 30
theorem rule_a42c22527636_12 (used : Nat) :
    (∃ r : Int, check_a42c22527636_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a42c22527636_12 .day 29, check_a42c22527636_12 .day 30, check_a42c22527636_12 .day 31, check_a42c22527636_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第十三条　电梯使用单位是电梯使用安全的责任主体，应当履行下列义务：
（一）建立电梯安全管理制度、设备台账和安全技术档案；
（二）制定电梯应急救援预案，定期组织应急救援演练；
（三）在电梯显著位置张贴电梯安全应急救援标志；
（四）保持电梯紧急照明装置有效运行，紧急报警装置24小时有效应答，应急救援通道畅通；
（五）组织电梯日常检查，保持电梯机房、轿厢环境卫生整洁，保持底坑干燥；
（六）委托并监督具有相应资质的单位对电梯进行维护保养；
（七）引导安全、正确乘用电梯，制止危险乘用行为和损坏电梯的行为；
（八）电梯发生故障或者发现事故隐患，立即停用电梯并及时通知电梯维护保养单位检修；
（九）停用电梯的，在电梯口的显著位置设置停用标志，并采取必要的安全防护措施；
（十）发生困人故障时，立即通知维护保养单位救援，并做好被困人员的安抚和救援配合工作；
（十一）在电梯维护保养单位变更后三十日内办理变更手续，并更换电梯相关标识、标志；
（十二）法律法规、安全技术规范及相关标准规定的其他义务。
日数余量 · 「三十日内」
-/
def check_a42c22527636_13 := remaining .day 30
theorem rule_a42c22527636_13 (used : Nat) :
    (∃ r : Int, check_a42c22527636_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a42c22527636_13 .day 29, check_a42c22527636_13 .day 30, check_a42c22527636_13 .day 31, check_a42c22527636_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第十九条　电梯检验、检测机构应当在检验、检测完毕后十个工作日内出具检验、检测报告，并在出具检验、检测报告当日，按照特种设备安全监督管理部门的要求传输检验、检测数据。
工作日数余量 · 「十个工作日内」
-/
def check_a42c22527636_19 := remaining .workday 10
theorem rule_a42c22527636_19 (used : Nat) :
    (∃ r : Int, check_a42c22527636_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a42c22527636_19 .workday 9, check_a42c22527636_19 .workday 10, check_a42c22527636_19 .workday 11, check_a42c22527636_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第三十三条　违反本条例第十条第二款规定，改造单位未更换电梯产品铭牌的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a42c22527636_33 := inBand 1000000 3000000
theorem rule_a42c22527636_33 (fen : Nat) :
    check_a42c22527636_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a42c22527636_33 999999, check_a42c22527636_33 1000000, check_a42c22527636_33 3000000, check_a42c22527636_33 3000001) =
    (false, true, true, false) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第三十四条　违反本条例第十二条规定，使用单位变更的，原使用单位未在变更之日起三十日内向新使用单位移交电梯安全技术档案的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a42c22527636_34 := inBand 1000000 10000000
theorem rule_a42c22527636_34 (fen : Nat) :
    check_a42c22527636_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a42c22527636_34 999999, check_a42c22527636_34 1000000, check_a42c22527636_34 10000000, check_a42c22527636_34 10000001) =
    (false, true, true, false) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第三十五条　违反本条例第十三条规定，电梯使用单位未委托具有相应资质的单位对电梯进行维护保养的，由特种设备安全监督管理部门责令停止使用并限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a42c22527636_35 := inBand 1000000 10000000
theorem rule_a42c22527636_35 (fen : Nat) :
    check_a42c22527636_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a42c22527636_35 999999, check_a42c22527636_35 1000000, check_a42c22527636_35 10000000, check_a42c22527636_35 10000001) =
    (false, true, true, false) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第三十七条　违反本条例第十六条规定，电梯维护保养单位有下列情形的，由特种设备安全监督管理部门责令改正，并处一万元以上五万元以下罚款：
（一）未设立24小时维护保养值班电话并保持畅通的；
（二）更换的电梯零部件无产品质量合格证明或者安全保护装置无型式试验证书的；
（三）设置技术障碍影响电梯正常运行的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a42c22527636_37 := inBand 1000000 5000000
theorem rule_a42c22527636_37 (fen : Nat) :
    check_a42c22527636_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a42c22527636_37 999999, check_a42c22527636_37 1000000, check_a42c22527636_37 5000000, check_a42c22527636_37 5000001) =
    (false, true, true, false) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第三十八条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_a42c22527636_38 := reached 20230501
theorem rule_a42c22527636_38 (d : Nat) (h : check_a42c22527636_38 d) (later : Nat) (le : d ≤ later) :
    check_a42c22527636_38 later := reached_later h le
example : ¬ check_a42c22527636_38 20230430 ∧ check_a42c22527636_38 20230501 := by
  unfold check_a42c22527636_38 reached
  decide

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文
第二十八条　本条例自2023年4月1日起施行。
施行日 · 「本条例自2023年4月1日起施行。」
-/
def check_3cd031aac6db_28 := reached 20230401
theorem rule_3cd031aac6db_28 (d : Nat) (h : check_3cd031aac6db_28 d) (later : Nat) (le : d ≤ later) :
    check_3cd031aac6db_28 later := reached_later h le
example : ¬ check_3cd031aac6db_28 20230331 ∧ check_3cd031aac6db_28 20230401 := by
  unfold check_3cd031aac6db_28 reached
  decide

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文
第十六条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_5592ea641fa4_16 := reached 20260701
theorem rule_5592ea641fa4_16 (d : Nat) (h : check_5592ea641fa4_16 d) (later : Nat) (le : d ≤ later) :
    check_5592ea641fa4_16 later := reached_later h le
example : ¬ check_5592ea641fa4_16 20260630 ∧ check_5592ea641fa4_16 20260701 := by
  unfold check_5592ea641fa4_16 reached
  decide

end LocalLaw.Supplement
