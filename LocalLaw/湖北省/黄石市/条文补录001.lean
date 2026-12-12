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

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文
第二十六条　市人民代表大会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_f063caa8ad81_26 := remaining .day 15
theorem rule_f063caa8ad81_26 (used : Nat) :
    (∃ r : Int, check_f063caa8ad81_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f063caa8ad81_26 .day 14, check_f063caa8ad81_26 .day 15, check_f063caa8ad81_26 .day 16, check_f063caa8ad81_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文
第四十七条　常务委员会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_f063caa8ad81_47 := remaining .day 15
theorem rule_f063caa8ad81_47 (used : Nat) :
    (∃ r : Int, check_f063caa8ad81_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f063caa8ad81_47 .day 14, check_f063caa8ad81_47 .day 15, check_f063caa8ad81_47 .day 16, check_f063caa8ad81_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文
第五十一条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。常务委员会的法规解释作出后，应当自公布之日起七日内报省人民代表大会常务委员会备案。法规解释的公布适用本条例第五章有关规定。
日数余量 · 「自公布之日起七日内」
-/
def check_f063caa8ad81_51 := remaining .day 7
theorem rule_f063caa8ad81_51 (used : Nat) :
    (∃ r : Int, check_f063caa8ad81_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f063caa8ad81_51 .day 6, check_f063caa8ad81_51 .day 7, check_f063caa8ad81_51 .day 8, check_f063caa8ad81_51 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文
第二十二条　停车场经营者应当依法办理市场主体登记，自领取营业执照之日起十五日内，持营业执照、停车场权属证明、停车场平面示意图和方位图、位置信息等材料向城市管理主管部门备案。
本条例施行前已经投入使用的停车场，停车场经营者应当在本条例施行之日起三十日内向城市管理主管部门备案。
备案事项发生变更的，经营者应当自变更之日起十日内向原备案机关变更备案。停车场停止使用的，经营者应当在停止使用前三十日向社会公告，并自停止使用之日起十日内向原备案机关注销备案。
日数余量 · 「自领取营业执照之日起十五日内」
-/
def check_526414e6e088_22 := remaining .day 15
theorem rule_526414e6e088_22 (used : Nat) :
    (∃ r : Int, check_526414e6e088_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_526414e6e088_22 .day 14, check_526414e6e088_22 .day 15, check_526414e6e088_22 .day 16, check_526414e6e088_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文
第二十四条　有下列情形之一的，应当免收机动车停车服务费：
（一）停车时间不超过三十分钟的车辆；
（二）在市人民政府批准的免费时段和场所停放的车辆；
（三）执行任务的军车、警车、消防车、救护车、救灾抢险车、邮政车、环卫车、市政设施维护维修车、殡葬车、救助管理车、献血车等；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，应当免收机动车停车服务费：」
-/
def check_526414e6e088_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_526414e6e088_24 (x1 x2 x3 x4 : Bool) :
    check_526414e6e088_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_526414e6e088_24, and_assoc]
example : (check_526414e6e088_24 false false false false, check_526414e6e088_24 false false false true, check_526414e6e088_24 true false false false) =
    (false, true, true) := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第十九条　运营企业取得线路运营权，应当符合下列条件：
（一）具有独立法人资格；
（二）具有线路运营要求的运营车辆或者相应的车辆购置资金；
（三）具有线路运营要求的停车场地和配套设施；
（四）具有合理、可行的线路运营方案和安全管理制度；
（五）具有相应的管理人员和具有客运服务资格的驾驶员、安全员等；
（六）法律、法规规定的其他条件。
全部条件 · 「运营企业取得线路运营权，应当符合下列条件：」
-/
def check_80299e21f8eb_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_80299e21f8eb_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_80299e21f8eb_19 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_80299e21f8eb_19, and_assoc]
example : (check_80299e21f8eb_19 true true true true true true, check_80299e21f8eb_19 true true true true true false, check_80299e21f8eb_19 false true true true true true) =
    (true, false, false) := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第三十八条　违反本条例第十四条第二款规定，管理单位对有关设施擅自停止使用或者改作他用的，由交通运输主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_80299e21f8eb_38 := inBand 200000 1000000
theorem rule_80299e21f8eb_38 (fen : Nat) :
    check_80299e21f8eb_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_80299e21f8eb_38 199999, check_80299e21f8eb_38 200000, check_80299e21f8eb_38 1000000, check_80299e21f8eb_38 1000001) =
    (false, true, true, false) := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第三十九条　违反本条例第十五条第一款规定，擅自占用、迁移、拆除公共交通设施的，由交通运输主管部门责令限期改正；逾期未改正的，对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款。造成公共交通设施破坏、损毁的，依法承担赔偿责任，构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_80299e21f8eb_39 := inBand 20000 100000
theorem rule_80299e21f8eb_39 (fen : Nat) :
    check_80299e21f8eb_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_80299e21f8eb_39 19999, check_80299e21f8eb_39 20000, check_80299e21f8eb_39 100000, check_80299e21f8eb_39 100001) =
    (false, true, true, false) := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第四十条　违反本条例第二十四条第三项、第五项规定的，由交通运输主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_80299e21f8eb_40 := inBand 200000 1000000
theorem rule_80299e21f8eb_40 (fen : Nat) :
    check_80299e21f8eb_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_80299e21f8eb_40 199999, check_80299e21f8eb_40 200000, check_80299e21f8eb_40 1000000, check_80299e21f8eb_40 1000001) =
    (false, true, true, false) := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第四十一条　违反本条例第三十四条第一款规定，运营企业未制定应急预案并组织演练的，由交通运输主管部门责令限期改正，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_80299e21f8eb_41 := inBand 200000 1000000
theorem rule_80299e21f8eb_41 (fen : Nat) :
    check_80299e21f8eb_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_80299e21f8eb_41 199999, check_80299e21f8eb_41 200000, check_80299e21f8eb_41 1000000, check_80299e21f8eb_41 1000001) =
    (false, true, true, false) := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第四十三条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_80299e21f8eb_43 := reached 20251101
theorem rule_80299e21f8eb_43 (d : Nat) (h : check_80299e21f8eb_43 d) (later : Nat) (le : d ≤ later) :
    check_80299e21f8eb_43 later := reached_later h le
example : ¬ check_80299e21f8eb_43 20251031 ∧ check_80299e21f8eb_43 20251101 := by
  unfold check_80299e21f8eb_43 reached
  decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第十条　养犬人应当在以下时限将犬只送至犬只免疫接种点接种狂犬病疫苗，取得狂犬病免疫证明：
（一）幼犬自出生满三个月之日起十五日内；
（二）已经免疫的犬只在免疫间隔期满前；
（三）其他犬只，自养犬人取得犬只之日起十五日内。
境外进口的犬只应当取得入境检验检疫证明。
农业农村主管部门应当确定并公布狂犬病免疫接种点，建立犬只免疫数据库。
日数余量 · 「自出生满三个月之日起十五日内」
-/
def check_10b47653f684_10 := remaining .day 15
theorem rule_10b47653f684_10 (used : Nat) :
    (∃ r : Int, check_10b47653f684_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_10b47653f684_10 .day 14, check_10b47653f684_10 .day 15, check_10b47653f684_10 .day 16, check_10b47653f684_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第十一条　饲养犬只应当登记，出生不满三个月的幼犬除外。
养犬人应当自取得犬只初次免疫证明之日起十日内，向公安机关申请养犬登记，登记有效期为一年。养犬人应当在登记有效期满前三十日内持犬只免疫证明和养犬登记证申请办理延续登记。
携带未在本市登记的非禁养犬只进入本市犬只管理区域的，应当持有犬只狂犬病免疫证明，并在五个工作日内到公安机关备案；连续逗留超过三个月的，按照规定办理登记手续。
日数余量 · 「自取得犬只初次免疫证明之日起十日内」
-/
def check_10b47653f684_11 := remaining .day 10
theorem rule_10b47653f684_11 (used : Nat) :
    (∃ r : Int, check_10b47653f684_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_10b47653f684_11 .day 9, check_10b47653f684_11 .day 10, check_10b47653f684_11 .day 11, check_10b47653f684_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第十二条　个人申请养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）有固定住所且独户居住；
（三）犬只已按规定免疫；
（四）犬只品种、数量符合规定；
（五）法律、法规规定的其他条件。
全部条件 · 「个人申请养犬登记，应当符合下列条件：」
-/
def check_10b47653f684_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_10b47653f684_12 (x1 x2 x3 x4 x5 : Bool) :
    check_10b47653f684_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_10b47653f684_12, and_assoc]
example : (check_10b47653f684_12 true true true true true, check_10b47653f684_12 true true true true false, check_10b47653f684_12 false true true true true) =
    (true, false, false) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第十三条　因安保等工作需要，单位申请养犬登记，应当符合下列条件：
（一）犬只应当经过训练，并由专人负责管理；
（二）具有健全的养犬安全管理制度；
（三）有犬笼、犬舍、围墙等圈养设施和封闭条件；
（四）设置明显的养犬标志；
（五）犬只品种符合规定，且取得合法有效的犬只免疫证明；
（六）法律、法规规定的其他条件。
全部条件 · 「因安保等工作需要，单位申请养犬登记，应当符合下列条件：」
-/
def check_10b47653f684_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_10b47653f684_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_10b47653f684_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_10b47653f684_13, and_assoc]
example : (check_10b47653f684_13 true true true true true true, check_10b47653f684_13 true true true true true false, check_10b47653f684_13 false true true true true true) =
    (true, false, false) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第十四条　公安机关应当自受理养犬登记申请之日起五个工作日内完成审核。符合登记条件的，应当予以登记，发放养犬登记证、犬只识别牌，并为犬只植入电子标识。不符合登记条件的，不予登记，书面说明理由，并告知申请人十日内补正或者将犬只妥善处置。
公安机关应当向社会公布养犬登记办理场所，并在发放养犬登记证时，开展依法养犬、文明养犬教育。
工作日数余量 · 「自受理养犬登记申请之日起五个工作日内」
-/
def check_10b47653f684_14 := remaining .workday 5
theorem rule_10b47653f684_14 (used : Nat) :
    (∃ r : Int, check_10b47653f684_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_10b47653f684_14 .workday 4, check_10b47653f684_14 .workday 5, check_10b47653f684_14 .workday 6, check_10b47653f684_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第十五条　养犬人发生变更的，应当自变更之日起十五日内办理变更登记。
犬只死亡、丢失或者放弃饲养的，养犬人应当自相关事项发生之日起十五日内申请办理注销登记。
养犬登记证、犬只识别牌、电子标识或者犬只免疫证明损毁、遗失的，养犬人应当自损毁、遗失之日起十五日内申请补办、补种。
日数余量 · 「自变更之日起十五日内」
-/
def check_10b47653f684_15 := remaining .day 15
theorem rule_10b47653f684_15 (used : Nat) :
    (∃ r : Int, check_10b47653f684_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_10b47653f684_15 .day 14, check_10b47653f684_15 .day 15, check_10b47653f684_15 .day 16, check_10b47653f684_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第二十六条　能够查明养犬人身份信息的犬只，犬只收容留检场所应当及时通知养犬人认领。养犬人应当自收到通知之日起七个工作日内认领，并承担犬只在收容留检期间所发生的相应费用。养犬人逾期不认领的，按照遗弃犬只处理。不能查明养犬人身份的犬只，按照无主犬只处理。
工作日数余量 · 「自收到通知之日起七个工作日内」
-/
def check_10b47653f684_26 := remaining .workday 7
theorem rule_10b47653f684_26 (used : Nat) :
    (∃ r : Int, check_10b47653f684_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_10b47653f684_26 .workday 6, check_10b47653f684_26 .workday 7, check_10b47653f684_26 .workday 8, check_10b47653f684_26 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第三十一条　违反本条例第十一条规定，养犬人未按期办理养犬登记的，由公安机关责令改正；拒不改正的，对个人处200元以上500元以下罚款，对单位处500元以上1千元以下罚款，没收犬只。
违反本条例第十五条第一款规定，养犬人未按期办理变更登记的，由公安机关责令改正；拒不改正的，对个人处50元以上200元以下罚款，对单位处200元以上500元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_10b47653f684_31 := inBand 5000 20000
theorem rule_10b47653f684_31 (fen : Nat) :
    check_10b47653f684_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_10b47653f684_31 4999, check_10b47653f684_31 5000, check_10b47653f684_31 20000, check_10b47653f684_31 20001) =
    (false, true, true, false) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第三十四条　违反本条例第二十条第一项规定，养犬人在住宅共有部分、小区公共区域饲养犬只的，由公安机关处200元以上500元以下罚款。
违反本条例第二十条第三项规定，养犬人遗弃犬只的，由公安机关收容犬只，并处1千元以上5千元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_10b47653f684_34 := inBand 20000 50000
theorem rule_10b47653f684_34 (fen : Nat) :
    check_10b47653f684_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_10b47653f684_34 19999, check_10b47653f684_34 20000, check_10b47653f684_34 50000, check_10b47653f684_34 50001) =
    (false, true, true, false) := by decide

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文
第三十八条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_10b47653f684_38 := reached 20230301
theorem rule_10b47653f684_38 (d : Nat) (h : check_10b47653f684_38 d) (later : Nat) (le : d ≤ later) :
    check_10b47653f684_38 later := reached_later h le
example : ¬ check_10b47653f684_38 20230228 ∧ check_10b47653f684_38 20230301 := by
  unfold check_10b47653f684_38 reached
  decide

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文
第二十九条　临街的商业网点违反本条例第二十四条第一款规定，出店经营、作业或者展示商品的，由城市管理行政执法部门责令停止违法行为；拒不改正，情节严重的，处200元以上1000元以下的罚款。
便民摊点违反本条例第二十四条第二款规定，超出经营区域、时段或者影响安全、交通、卫生的，由城市管理行政执法部门责令停止违法行为；拒不改正，情节严重的，处100元以上500元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_0b16ab7dc0c1_29 := inBand 20000 100000
theorem rule_0b16ab7dc0c1_29 (fen : Nat) :
    check_0b16ab7dc0c1_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0b16ab7dc0c1_29 19999, check_0b16ab7dc0c1_29 20000, check_0b16ab7dc0c1_29 100000, check_0b16ab7dc0c1_29 100001) =
    (false, true, true, false) := by decide

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文
第三十一条　本条例自2017年8月1日起施行。
施行日 · 「本条例自2017年8月1日起施行。」
-/
def check_0b16ab7dc0c1_31 := reached 20170801
theorem rule_0b16ab7dc0c1_31 (d : Nat) (h : check_0b16ab7dc0c1_31 d) (later : Nat) (le : d ≤ later) :
    check_0b16ab7dc0c1_31 later := reached_later h le
example : ¬ check_0b16ab7dc0c1_31 20170731 ∧ check_0b16ab7dc0c1_31 20170801 := by
  unfold check_0b16ab7dc0c1_31 reached
  decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文
第三十九条　禁止下列危及城镇排水设施安全的行为：
（一）损毁、盗窃城镇排水设施；
（二）填埋、堵塞或者擅自拆卸、穿凿、移动、接入城镇排水设施；
（三）向城镇排水设施排放或者倾倒剧毒、易燃易爆、放射性腐蚀性废液和废渣以及有害气体和烹饪油烟；
（四）向城镇排水设施排放、倾倒垃圾、渣土、施工泥浆、油脂、污泥等易堵塞物；
（五）建设占压城镇排水设施的建（构）筑物或者其他设施；
（六）擅自启闭闸门或者向城镇排水设施加压排放污水；
（七）其他危及城镇排水设施安全的行为。
禁止行为 · 「禁止下列危及城镇排水设施安全的行为：」
-/
def check_81ad4ce469b3_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_81ad4ce469b3_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_81ad4ce469b3_39 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_81ad4ce469b3_39, and_assoc]
example : (check_81ad4ce469b3_39 false false false false false false false, check_81ad4ce469b3_39 false false false false false false true, check_81ad4ce469b3_39 true false false false false false false) =
    (false, true, true) := by decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文
第四十一条　违反本条例第十九条第二款规定，建设单位未按照规定报送相关资料的，由城镇排水主管部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_81ad4ce469b3_41 := inBand 500000 2000000
theorem rule_81ad4ce469b3_41 (fen : Nat) :
    check_81ad4ce469b3_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_81ad4ce469b3_41 499999, check_81ad4ce469b3_41 500000, check_81ad4ce469b3_41 2000000, check_81ad4ce469b3_41 2000001) =
    (false, true, true, false) := by decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文
第四十二条　违反本条例第二十六条规定，建设单位在排水许可证有效期届满后，未拆除临时接驳设施并恢复原状的，由城镇排水主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_81ad4ce469b3_42 := inBand 1000000 5000000
theorem rule_81ad4ce469b3_42 (fen : Nat) :
    check_81ad4ce469b3_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_81ad4ce469b3_42 999999, check_81ad4ce469b3_42 1000000, check_81ad4ce469b3_42 5000000, check_81ad4ce469b3_42 5000001) =
    (false, true, true, false) := by decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文
第四十四条　违反本条例第三十七条规定，城镇排水设施运营维护单位未履行维护管理责任的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_81ad4ce469b3_44 := inBand 10000000 50000000
theorem rule_81ad4ce469b3_44 (fen : Nat) :
    check_81ad4ce469b3_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_81ad4ce469b3_44 9999999, check_81ad4ce469b3_44 10000000, check_81ad4ce469b3_44 50000000, check_81ad4ce469b3_44 50000001) =
    (false, true, true, false) := by decide

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文
第二十条　禁止下列破坏或者危害工业遗产的行为：
（一）盗窃、哄抢、私分或者擅自迁移、拆除工业遗产；
（二）在工业遗产或者保护设施上涂污、刻划、张贴、攀登；
（三）存放易燃、易爆、放射性、腐蚀性等危害工业遗产安全的物品；
（四）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施；
（五）违规倾倒、堆放垃圾或者排放污水；
（六）违规采矿、采砂、采石、取土、打井、挖建沟渠池塘、深翻土地等改变地形地貌的行为；
（七）擅自进入未开放区域；
（八）在禁止拍摄的区域或者对禁止拍照的工业遗产进行拍摄、拍照；
（九）其他有损于工业遗产保护的行为。
禁止行为 · 「禁止下列破坏或者危害工业遗产的行为：」
-/
def check_50efdab57984_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_50efdab57984_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_50efdab57984_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_50efdab57984_20, and_assoc]
example : (check_50efdab57984_20 false false false false false false false false false, check_50efdab57984_20 false false false false false false false false true, check_50efdab57984_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文
第三十条　违反本条例第十一条第二款、第三款规定的，由文物行政主管部门责令改正或者采取其他补救措施；属于国家机关工作人员的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
企业事业单位或者其他组织违反本条例第十一条第三款规定的，文物行政主管部门可以对其并处1万元以下的罚款；情节严重的，并处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_50efdab57984_30 := inBand 1000000 5000000
theorem rule_50efdab57984_30 (fen : Nat) :
    check_50efdab57984_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_50efdab57984_30 999999, check_50efdab57984_30 1000000, check_50efdab57984_30 5000000, check_50efdab57984_30 5000001) =
    (false, true, true, false) := by decide

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文
第三十一条　违反本条例第二十条规定的，由文物行政主管部门或者公安机关给予警告，并责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任；逾期不恢复原状或者不采取其他补救措施的，文物行政主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
其中，违反第一项、第三项、第五项、第六项、第九项规定，情节较轻的，对单位并处2000元以上1万元以下的罚款，对个人并处200元以下的罚款；情节较重的，对单位并处1万元以上5万元以下的罚款，对个人并处200元以上1000元以下的罚款；造成严重后果的，对单位并处5万元以上20万元以下的罚款，对个人并处1000元以上5000元以下的罚款。
违反第二项、第四项、第七项、第八项规定的，可以并处200元以下的罚款；情节较重的，并处200元以上500元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_50efdab57984_31 := inBand 200000 1000000
theorem rule_50efdab57984_31 (fen : Nat) :
    check_50efdab57984_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_50efdab57984_31 199999, check_50efdab57984_31 200000, check_50efdab57984_31 1000000, check_50efdab57984_31 1000001) =
    (false, true, true, false) := by decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文
第十四条　任何单位和个人都有权劝告、制止、投诉和举报破坏市容和环境卫生的行为。
市、县（市、区）城市管理部门应当依法处理有关投诉、举报，对投诉、举报人信息予以保密，并于受理后七日内反馈处理情况。投诉、举报经调查属实的，可以给予奖励。
日数余量 · 「七日内」
-/
def check_87aa5a181f3a_14 := remaining .day 7
theorem rule_87aa5a181f3a_14 (used : Nat) :
    (∃ r : Int, check_87aa5a181f3a_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_87aa5a181f3a_14 .day 6, check_87aa5a181f3a_14 .day 7, check_87aa5a181f3a_14 .day 8, check_87aa5a181f3a_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第四十二条　违反本条例第十六条第一项、第二项、第三项规定的，由市、县（市）城乡建设或者房地产等行政主管部门责令改正，处5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_706422380809_42 := inBand 5000000 10000000
theorem rule_706422380809_42 (fen : Nat) :
    check_706422380809_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_706422380809_42 4999999, check_706422380809_42 5000000, check_706422380809_42 10000000, check_706422380809_42 10000001) =
    (false, true, true, false) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第四十三条　违反本条例第十七条第一款第二项、第三项规定的，由市、县（市）城乡建设或者城乡规划等行政主管部门责令限期改正；逾期不改正的，处5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_706422380809_43 := inBand 5000000 10000000
theorem rule_706422380809_43 (fen : Nat) :
    check_706422380809_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_706422380809_43 4999999, check_706422380809_43 5000000, check_706422380809_43 10000000, check_706422380809_43 10000001) =
    (false, true, true, false) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第四十四条　违反本条例第二十三条第一款、第二款规定，应当委托鉴定而未委托的，由市、县（市）房地产行政主管部门责令其限期委托；逾期未委托的，由市、县（市）房地产行政主管部门委托鉴定，鉴定费用由房屋安全责任人承担。
大中型公共建筑的房屋安全责任人未按照规定委托鉴定的，由市、县（市）房地产行政主管部门责令其限期委托；逾期未委托的，处1万元以上3万元以下的罚款；情节严重的，处3万元以上15万元以下的罚款，并由市、县（市）房地产行政主管部门委托鉴定，鉴定费用由房屋安全责任人承担。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_706422380809_44 := inBand 1000000 3000000
theorem rule_706422380809_44 (fen : Nat) :
    check_706422380809_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_706422380809_44 999999, check_706422380809_44 1000000, check_706422380809_44 3000000, check_706422380809_44 3000001) =
    (false, true, true, false) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第四十五条　违反本条例第二十四条规定，没有采取有效措施保障周边房屋安全的，由市、县（市）城乡建设行政主管部门责令限期改正；逾期未改正的，责令停工整改，并处5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_706422380809_45 := inBand 5000000 10000000
theorem rule_706422380809_45 (fen : Nat) :
    check_706422380809_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_706422380809_45 4999999, check_706422380809_45 5000000, check_706422380809_45 10000000, check_706422380809_45 10000001) =
    (false, true, true, false) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第四十六条　违反本条例第二十六条规定的，由市、县（市）房地产行政主管部门责令限期改正；逾期未改正的，处200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_706422380809_46 := inBand 20000 100000
theorem rule_706422380809_46 (fen : Nat) :
    check_706422380809_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_706422380809_46 19999, check_706422380809_46 20000, check_706422380809_46 100000, check_706422380809_46 100001) =
    (false, true, true, false) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第四十九条　违反本条例第三十五条规定的，由市、县（市）房地产行政主管部门责令限期改正，有违法所得的没收违法所得，可以并处2000元以上1万元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_706422380809_49 := inBand 200000 1000000
theorem rule_706422380809_49 (fen : Nat) :
    check_706422380809_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_706422380809_49 199999, check_706422380809_49 200000, check_706422380809_49 1000000, check_706422380809_49 1000001) =
    (false, true, true, false) := by decide

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文
第四十条　违反本条例第十条第三项规定，在禁止吸烟的公共场所吸烟的，由卫生健康主管部门责令改正，并可处50元罚款；拒不改正的，处50元以上200元以下罚款。
公共场所的经营管理单位对违反规定的吸烟行为不予劝阻、制止的，由卫生健康主管部门予以警告，可以并处200元以上2000元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_c5c7a528b6c9_40 := inBand 5000 20000
theorem rule_c5c7a528b6c9_40 (fen : Nat) :
    check_c5c7a528b6c9_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c5c7a528b6c9_40 4999, check_c5c7a528b6c9_40 5000, check_c5c7a528b6c9_40 20000, check_c5c7a528b6c9_40 20001) =
    (false, true, true, false) := by decide

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文
第十五条　居民委员会出具公示符合有关规定的意见后，加装人应当向所在地县（市、区）住房和城乡建设部门提出加装电梯书面申请。
县（市、区）住房和城乡建设部门收到申请后，应当组织自然资源和规划、市场监督管理等部门联合审查，并在10个工作日内出具联合审查意见。
工作日数余量 · 「10个工作日内」
-/
def check_5f2d3d3fe0f5_15 := remaining .workday 10
theorem rule_5f2d3d3fe0f5_15 (used : Nat) :
    (∃ r : Int, check_5f2d3d3fe0f5_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_5f2d3d3fe0f5_15 .workday 9, check_5f2d3d3fe0f5_15 .workday 10, check_5f2d3d3fe0f5_15 .workday 11, check_5f2d3d3fe0f5_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文
第三十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_5f2d3d3fe0f5_35 := reached 20240301
theorem rule_5f2d3d3fe0f5_35 (d : Nat) (h : check_5f2d3d3fe0f5_35 d) (later : Nat) (le : d ≤ later) :
    check_5f2d3d3fe0f5_35 later := reached_later h le
example : ¬ check_5f2d3d3fe0f5_35 20240229 ∧ check_5f2d3d3fe0f5_35 20240301 := by
  unfold check_5f2d3d3fe0f5_35 reached
  decide

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文
第三十六条　违反本条例第二十七条第一款规定，单位或者个人损坏或者擅自占用、改动、挖掘、拆除海绵城市设施的，由城市管理、水利和湖泊、交通运输等部门按照职责分工责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期未恢复原状或者采取其他补救措施的，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1dc2b558c1ff_36 := inBand 1000000 5000000
theorem rule_1dc2b558c1ff_36 (fen : Nat) :
    check_1dc2b558c1ff_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1dc2b558c1ff_36 999999, check_1dc2b558c1ff_36 1000000, check_1dc2b558c1ff_36 5000000, check_1dc2b558c1ff_36 5000001) =
    (false, true, true, false) := by decide

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文
第三十八条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_1dc2b558c1ff_38 := reached 20240901
theorem rule_1dc2b558c1ff_38 (d : Nat) (h : check_1dc2b558c1ff_38 d) (later : Nat) (le : d ≤ later) :
    check_1dc2b558c1ff_38 later := reached_later h le
example : ¬ check_1dc2b558c1ff_38 20240831 ∧ check_1dc2b558c1ff_38 20240901 := by
  unfold check_1dc2b558c1ff_38 reached
  decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文
第三十四条　违反本条例第十九条第一款规定，故意遮挡、污损、转借、涂改号牌的，由公安机关交通管理部门责令改正，并处20元以上50元以下罚款。
罚款区间 · 「20元以上50元以下罚款」
-/
def check_0f57e5f208ac_34 := inBand 2000 5000
theorem rule_0f57e5f208ac_34 (fen : Nat) :
    check_0f57e5f208ac_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_0f57e5f208ac_34 1999, check_0f57e5f208ac_34 2000, check_0f57e5f208ac_34 5000, check_0f57e5f208ac_34 5001) =
    (false, true, true, false) := by decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文
第三十九条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_0f57e5f208ac_39 := reached 20220301
theorem rule_0f57e5f208ac_39 (d : Nat) (h : check_0f57e5f208ac_39 d) (later : Nat) (le : d ≤ later) :
    check_0f57e5f208ac_39 later := reached_later h le
example : ¬ check_0f57e5f208ac_39 20220228 ∧ check_0f57e5f208ac_39 20220301 := by
  unfold check_0f57e5f208ac_39 reached
  decide

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文
第二十九条　违反本条例第二十条第二款规定，以牟利为目的，违反矿山生态修复方案开采土石料的，由市、县（市）自然资源主管部门责令停止开采，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下罚款；没有采出矿产品或者违法采出的矿产品市场价值不足10万元的，并处10万元以上100万元以下罚款；拒不停止违法行为的，可以责令停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_8b5312fe23c7_29 := inBand 10000000 100000000
theorem rule_8b5312fe23c7_29 (fen : Nat) :
    check_8b5312fe23c7_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8b5312fe23c7_29 9999999, check_8b5312fe23c7_29 10000000, check_8b5312fe23c7_29 100000000, check_8b5312fe23c7_29 100000001) =
    (false, true, true, false) := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文
第三十三条　违反本条例规定，在饮用水水源准保护区和一级、二级保护区有下列行为的，按照下列规定处理：
（一）新建、扩建冶炼、化工、制药、电镀、电子制造、纺织等对水体污染严重的建设项目或者改建建设项目增加排污量的，由生态环境主管部门责令停止违法行为，处10万元以上50万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处10万元以上100万元以下罚款，可以责令采取限制生产、停产整治等措施；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法行为人承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（三）破坏水源涵养林、护岸林、与水源保护相关的其他植被的，由林业主管部门责令停止违法行为，依法赔偿损失，补种毁坏株数1倍以上3倍以下的树木，可以处毁坏涵养林、护岸林、植被价值1倍以上5倍以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_915e26d67ffc_33 := inBand 10000000 50000000
theorem rule_915e26d67ffc_33 (fen : Nat) :
    check_915e26d67ffc_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_915e26d67ffc_33 9999999, check_915e26d67ffc_33 10000000, check_915e26d67ffc_33 50000000, check_915e26d67ffc_33 50000001) =
    (false, true, true, false) := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文
第三十四条　违反本条例规定，在饮用水水源一级、二级保护区内有下列行为的，按照下列规定处理：
（一）堆放、贮存、填埋工业废渣、垃圾、粪便或者其他污染物的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处10万元以上100万元以下罚款，可以责令采取限制生产、停产整治等措施；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法行为人承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（二）设立装卸垃圾、粪便、油类或者有毒有害物品等的码头的，由交通运输主管部门责令限期改正，处10万元以上50万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（三）从事取土、采砂或者矿产勘查、开采活动的，由自然资源主管部门责令停止违法行为、赔偿损失，没收采出的产品和违法所得，可以并处违法所得20%以上50%以下罚款；
（四）建造墓地的，由民政部门责令限期改正。
未按照规定采取防护性措施，在饮用水水源二级保护区内从事餐饮、娱乐或者组织进行旅游活动的，由生态环境保护主管部门责令停止违法行为，处2万元以上10万元以下罚款。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_915e26d67ffc_34 := inBand 10000000 100000000
theorem rule_915e26d67ffc_34 (fen : Nat) :
    check_915e26d67ffc_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_915e26d67ffc_34 9999999, check_915e26d67ffc_34 10000000, check_915e26d67ffc_34 100000000, check_915e26d67ffc_34 100000001) =
    (false, true, true, false) := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文
第三十五条　违反本条例规定，在饮用水水源一级保护区有下列行为的，按照下列规定处理：
（一）设置与供水需要无关的码头或者设置油库的，由生态环境主管部门责令停止违法行为，处10万元以上50万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）停靠与保护水源无关的船舶的，由海事管理机构责令其立即驶离，处2000元以上1万元以下罚款；
（三）放养畜禽的，由农业农村主管部门责令停止违法行为，处200元以上1000元以下罚款。种植农作物、经济林的，由农业农村、林业主管部门按照各自职责责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，可以对个人处每平方米2元以下罚款、对单位处每平方米10元以下罚款；
（四）从事餐饮、娱乐或者组织进行旅游、游泳、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处2万元以上10万元以下罚款；个人游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处500元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_915e26d67ffc_35 := inBand 10000000 50000000
theorem rule_915e26d67ffc_35 (fen : Nat) :
    check_915e26d67ffc_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_915e26d67ffc_35 9999999, check_915e26d67ffc_35 10000000, check_915e26d67ffc_35 50000000, check_915e26d67ffc_35 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
