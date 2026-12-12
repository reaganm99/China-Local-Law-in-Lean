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

/- 《西安市销售燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
原文
第十五条　对未经许可举办焰火晚会以及其他大型焰火燃放
活动的，由公安机关责令停止燃放，对责任单位处1万元以上5
万元以下罚款。
违反本条例规定燃放烟花爆竹的，由公安机关责令停止燃放，处100元以上500元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_f28e34783284_15 := inBand 1000000 5000000
theorem rule_f28e34783284_15 (fen : Nat) :
    check_f28e34783284_15 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f28e34783284_15 999999, check_f28e34783284_15 1000000, check_f28e34783284_15 5000000, check_f28e34783284_15 5000001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第十五条　公安机关应当自收到养犬登记申请材料之日起五个工作日内进行审核。符合条件的，准予登记，发放《养犬登记证》和犬牌，并为犬只植入电子标识；不符合条件的，不予登记，并说明理由。
工作日数余量 · 「自收到养犬登记申请材料之日起五个工作日内」
-/
def check_763c0c26e42b_15 := remaining .workday 5
theorem rule_763c0c26e42b_15 (used : Nat) :
    (∃ r : Int, check_763c0c26e42b_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_763c0c26e42b_15 .workday 4, check_763c0c26e42b_15 .workday 5, check_763c0c26e42b_15 .workday 6, check_763c0c26e42b_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第十六条　经登记所养的犬只，因搬迁、出售、赠与等原因发生变更的，养犬、购犬和受赠的个人、单位应当在三十日内到公安机关办理变更登记手续。
犬只死亡或者失踪的，养犬人、养犬单位应当持《养犬登记证》到公安机关办理注销手续。
日数余量 · 「三十日内」
-/
def check_763c0c26e42b_16 := remaining .day 30
theorem rule_763c0c26e42b_16 (used : Nat) :
    (∃ r : Int, check_763c0c26e42b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_763c0c26e42b_16 .day 29, check_763c0c26e42b_16 .day 30, check_763c0c26e42b_16 .day 31, check_763c0c26e42b_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第四十六条　违反本条例第十条规定，超数量饲养犬只的，由公安机关责令限期处理，每只犬可并处五十元以上二百元以下罚款；逾期不处理的或者处理后犬只返回的，没收其犬只。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_763c0c26e42b_46 := inBand 5000 20000
theorem rule_763c0c26e42b_46 (fen : Nat) :
    check_763c0c26e42b_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_763c0c26e42b_46 4999, check_763c0c26e42b_46 5000, check_763c0c26e42b_46 20000, check_763c0c26e42b_46 20001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第四十八条　违反本条例第十二条规定，个人和单位饲养犬只未进行登记或者年检的，由公安机关收容其犬只或者暂扣其《养犬登记证》，责令限期补办手续，每只犬可处五百元以上一千元以下罚款；逾期未补办手续的，没收其犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_763c0c26e42b_48 := inBand 50000 100000
theorem rule_763c0c26e42b_48 (fen : Nat) :
    check_763c0c26e42b_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_763c0c26e42b_48 49999, check_763c0c26e42b_48 50000, check_763c0c26e42b_48 100000, check_763c0c26e42b_48 100001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第四十九条　违反本条例第十六条、第十七条规定，逾期不办理变更、注销手续或者养犬登记证、犬牌损毁或者遗失不补办的，由公安机关责令限期改正；逾期未改正的，每只犬可处五十元以上二百元以下罚款；拒不改正的，没收其犬只。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_763c0c26e42b_49 := inBand 5000 20000
theorem rule_763c0c26e42b_49 (fen : Nat) :
    check_763c0c26e42b_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_763c0c26e42b_49 4999, check_763c0c26e42b_49 5000, check_763c0c26e42b_49 20000, check_763c0c26e42b_49 20001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第五十一条　违反本条例第二十七条第二、三、四、五项规定，由公安机关责令改正，可并处二百元以上五百元以下罚款。
违反本条例第二十七条第六项规定，由城市管理综合执法主管部门责令清除污物，并可处五十元以上一百元以下罚款。
违反本条例第二十七条第七项规定，虐待、遗弃犬只的，由公安机关处二百元以上五百元以下罚款，并吊销《养犬登记证》，收容犬只。养犬人五年内不得申请办理《养犬登记证》。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_763c0c26e42b_51 := inBand 5000 10000
theorem rule_763c0c26e42b_51 (fen : Nat) :
    check_763c0c26e42b_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_763c0c26e42b_51 4999, check_763c0c26e42b_51 5000, check_763c0c26e42b_51 10000, check_763c0c26e42b_51 10001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第五十二条　违反本条例第二十八条、第二十九条规定，携犬进入禁止犬只进入区域或者烈性犬、大型犬因免疫、诊疗需要外出，未将其装入犬笼的或者未带嘴套的，由公安机关责令改正，每只犬可并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_763c0c26e42b_52 := inBand 5000 20000
theorem rule_763c0c26e42b_52 (fen : Nat) :
    check_763c0c26e42b_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_763c0c26e42b_52 4999, check_763c0c26e42b_52 5000, check_763c0c26e42b_52 20000, check_763c0c26e42b_52 20001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第五十三条　违反本条例第四十一条规定，开设相关经营活动场所影响居民生活和破坏市容环境卫生的，由公安机关责令限期改正，可并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_763c0c26e42b_53 := inBand 50000 200000
theorem rule_763c0c26e42b_53 (fen : Nat) :
    check_763c0c26e42b_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_763c0c26e42b_53 49999, check_763c0c26e42b_53 50000, check_763c0c26e42b_53 200000, check_763c0c26e42b_53 200001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第五十四条　违反本条例第四十二条规定，在指定交易场所以外进行犬类交易的，由公安机关没收其犬，并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_763c0c26e42b_54 := inBand 100000 300000
theorem rule_763c0c26e42b_54 (fen : Nat) :
    check_763c0c26e42b_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_763c0c26e42b_54 99999, check_763c0c26e42b_54 100000, check_763c0c26e42b_54 300000, check_763c0c26e42b_54 300001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第五十六条　违反本条例第四十四条规定，举办犬类展览、竞赛、表演活动，未办理审批手续的，由公安机关责令停办活动，并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_763c0c26e42b_56 := inBand 100000 300000
theorem rule_763c0c26e42b_56 (fen : Nat) :
    check_763c0c26e42b_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_763c0c26e42b_56 99999, check_763c0c26e42b_56 100000, check_763c0c26e42b_56 300000, check_763c0c26e42b_56 300001) =
    (false, true, true, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第十七条　新建、改建、扩建民用建筑需要实行集中供热的，建设单位应当向建设工程所在区域的供热企业提出申请。供热企业应当在接到申请之日起七个工作日内作出答复。
既有民用建筑需要实行集中供热的，按照前款规定征求所在区域的供热企业意见。不符合集中供热条件的，应当按照既有民用建筑节能改造标准进行节能改造。
工作日数余量 · 「七个工作日内」
-/
def check_e4c0864c3966_17 := remaining .workday 7
theorem rule_e4c0864c3966_17 (used : Nat) :
    (∃ r : Int, check_e4c0864c3966_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e4c0864c3966_17 .workday 6, check_e4c0864c3966_17 .workday 7, check_e4c0864c3966_17 .workday 8, check_e4c0864c3966_17 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第二十条　建设项目配套建设的供热设施竣工后，建设单位应当依法组织竣工验收，验收时应当有建设项目所在区域的供热企业参加。
建设单位应当在供热设施竣工验收合格之日起十五日内将竣工验收资料报住房建设行政主管部门备案。
住房建设行政主管部门应当将供热设施竣工验收备案意见告知建设项目所在地的区县集中供热行政主管部门或者开发区管理委员会。
日数余量 · 「十五日内」
-/
def check_e4c0864c3966_20 := remaining .day 15
theorem rule_e4c0864c3966_20 (used : Nat) :
    (∃ r : Int, check_e4c0864c3966_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e4c0864c3966_20 .day 14, check_e4c0864c3966_20 .day 15, check_e4c0864c3966_20 .day 16, check_e4c0864c3966_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第二十三条　申请集中供热经营许可证，应当符合下列条件：
（一）符合集中供热专项规划的要求；
（二）具有稳定的热源；
（三）具有与供热规模相适应且符合国家节能环保要求的供热设施；
（四）具有供热专业技术人员和安全管理人员；
（五）具有固定的经营场所、完善的管理体系和安全责任制度；
（六）具有健全的供热事故抢险预案和应急保障措施；
（七）法律、法规规定的其他条件。
全部条件 · 「申请集中供热经营许可证，应当符合下列条件：」
-/
def check_e4c0864c3966_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_e4c0864c3966_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e4c0864c3966_23 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_e4c0864c3966_23, and_assoc]
example : (check_e4c0864c3966_23 true true true true true true true, check_e4c0864c3966_23 true true true true true true false, check_e4c0864c3966_23 false true true true true true true) =
    (true, false, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第四十一条　未经集中供热行政主管部门或者开发区管理委员会批准，供热企业不得擅自停业、歇业。确需停业、歇业的，应当于当年集中供热开始之日的六个月前向集中供热行政主管部门或者开发区管理委员会提出申请。集中供热行政主管部门或者开发区管理委员会应当在接到申请之日起十个工作日内作出是否批准的决定。
经批准停业、歇业的供热企业应当对其供热范围内的用户、热费和供热设施管护等事宜作出妥善安排，在收到批准决定之日起二十个工作日内与承接的供热企业完成供热设施及技术档案、用户资料、热费等事项的交接工作，并书面报告集中供热行政主管部门或者开发区管理委员会。
工作日数余量 · 「二十个工作日内」
-/
def check_e4c0864c3966_41 := remaining .workday 20
theorem rule_e4c0864c3966_41 (used : Nat) :
    (∃ r : Int, check_e4c0864c3966_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_e4c0864c3966_41 .workday 19, check_e4c0864c3966_41 .workday 20, check_e4c0864c3966_41 .workday 21, check_e4c0864c3966_41 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第四十三条　用户用热应当向供热企业提出申请，供热企业应当在接到用热申请之日起七个工作日内作出答复。符合用热条件的，供热企业应当与申请人签订供用热合同并办理相关手续；不符合用热条件的，应当向申请人告知原因。
工作日数余量 · 「七个工作日内」
-/
def check_e4c0864c3966_43 := remaining .workday 7
theorem rule_e4c0864c3966_43 (used : Nat) :
    (∃ r : Int, check_e4c0864c3966_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e4c0864c3966_43 .workday 6, check_e4c0864c3966_43 .workday 7, check_e4c0864c3966_43 .workday 8, check_e4c0864c3966_43 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第四十五条　用户停止用热或者恢复用热，应当于当年集中供热开始之日的十五日前向供热企业提出申请，供热企业应当在接到申请之日起五个工作日内作出答复。
停止用热的用户，应当向供热企业交纳基本热费。
工作日数余量 · 「五个工作日内」
-/
def check_e4c0864c3966_45 := remaining .workday 5
theorem rule_e4c0864c3966_45 (used : Nat) :
    (∃ r : Int, check_e4c0864c3966_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e4c0864c3966_45 .workday 4, check_e4c0864c3966_45 .workday 5, check_e4c0864c3966_45 .workday 6, check_e4c0864c3966_45 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第五十条　用户违反本条例第四十七条和第四十九条规定或者有下列行为之一，导致室温不达标的，供热企业不承担责任：
（一）擅自改变房屋结构的；
（二）遮蔽散热器严重影响供热效果的；
（三）未采取正常保温措施的。
任一情形 · 「用户违反本条例第四十七条和第四十九条规定或者有下列行为之一，导致室温不达标的，供热企业不承担责任：」
-/
def check_e4c0864c3966_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e4c0864c3966_50 (x1 x2 x3 : Bool) :
    check_e4c0864c3966_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e4c0864c3966_50, and_assoc]
example : (check_e4c0864c3966_50 false false false, check_e4c0864c3966_50 false false true, check_e4c0864c3966_50 true false false) =
    (false, true, true) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第六十三条　集中供热行政主管部门和开发区管理委员会应当建立供热用热投诉举报制度，公开受理方式。受理投诉举报后，应当及时调查处理，并在接到投诉、举报之日起五个工作日内将处理情况告知投诉、举报人。
工作日数余量 · 「五个工作日内」
-/
def check_e4c0864c3966_63 := remaining .workday 5
theorem rule_e4c0864c3966_63 (used : Nat) :
    (∃ r : Int, check_e4c0864c3966_63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e4c0864c3966_63 .workday 4, check_e4c0864c3966_63 .workday 5, check_e4c0864c3966_63 .workday 6, check_e4c0864c3966_63 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第六十八条　违反本条例规定，供热企业有下列行为之一的，由集中供热行政主管部门或者开发区管理委员会责令限期改正；逾期未改正或者拒不改正的，处二千元以上一万元以下罚款；造成损失的，依法承担赔偿责任：
（一）未按照集中供热经营许可证的规定从事供热经营活动的；
（二）未在集中供热期前对供热设施注水、试压和排气的；
（三）未设置测温点或者未进行测温的；
（四）未按照规定及时处理用户报修或者投诉的；
（五）未按照规定报送供热统计表及其他相关资料的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e4c0864c3966_68 := inBand 200000 1000000
theorem rule_e4c0864c3966_68 (fen : Nat) :
    check_e4c0864c3966_68 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e4c0864c3966_68 199999, check_e4c0864c3966_68 200000, check_e4c0864c3966_68 1000000, check_e4c0864c3966_68 1000001) =
    (false, true, true, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第六十九条　违反本条例第三十八条规定，因供热设施故障或者突发事件导致停热后未及时采取抢修措施和通知用户、报告主管部门的，由集中供热行政主管部门或者开发区管理委员会责令限期改正，并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_e4c0864c3966_69 := inBand 5000000 10000000
theorem rule_e4c0864c3966_69 (fen : Nat) :
    check_e4c0864c3966_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e4c0864c3966_69 4999999, check_e4c0864c3966_69 5000000, check_e4c0864c3966_69 10000000, check_e4c0864c3966_69 10000001) =
    (false, true, true, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第七十条　违反本条例第四十条第一款或者第四十一条规定，供热企业未按照规定报告或者擅自停业、歇业的，由集中供热行政主管部门或者开发区管理委员会给予警告，责令限期改正；逾期未改正或者拒不改正的，处十万元以上五十万元以下罚款；情节严重的，吊销集中供热经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e4c0864c3966_70 := inBand 10000000 50000000
theorem rule_e4c0864c3966_70 (fen : Nat) :
    check_e4c0864c3966_70 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e4c0864c3966_70 9999999, check_e4c0864c3966_70 10000000, check_e4c0864c3966_70 50000000, check_e4c0864c3966_70 50000001) =
    (false, true, true, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第七十一条　违反本条例第四十七条规定，影响供热设施正常运行的，由集中供热行政主管部门或者开发区管理委员会责令限期改正；逾期未改正或者拒不改正的，对单位用户处一万元以上五万元以下罚款，对个人用户处五百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e4c0864c3966_71 := inBand 1000000 5000000
theorem rule_e4c0864c3966_71 (fen : Nat) :
    check_e4c0864c3966_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e4c0864c3966_71 999999, check_e4c0864c3966_71 1000000, check_e4c0864c3966_71 5000000, check_e4c0864c3966_71 5000001) =
    (false, true, true, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第七十二条　违反本条例第五十四条规定，供热企业和供热设施管理单位未设置保护装置和安全警示标志的，由集中供热行政主管部门或者开发区管理委员会责令限期改正；逾期未改正或者拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e4c0864c3966_72 := inBand 50000 200000
theorem rule_e4c0864c3966_72 (fen : Nat) :
    check_e4c0864c3966_72 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e4c0864c3966_72 49999, check_e4c0864c3966_72 50000, check_e4c0864c3966_72 200000, check_e4c0864c3966_72 200001) =
    (false, true, true, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第七十三条　违反本条例第五十七条规定，影响供热设施安全的，由集中供热行政主管部门或者开发区管理委员会责令停止违法行为、限期恢复原状或者采取其他补救措施，并对单位处二万元以上十万元以下罚款，对个人处五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e4c0864c3966_73 := inBand 2000000 10000000
theorem rule_e4c0864c3966_73 (fen : Nat) :
    check_e4c0864c3966_73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e4c0864c3966_73 1999999, check_e4c0864c3966_73 2000000, check_e4c0864c3966_73 10000000, check_e4c0864c3966_73 10000001) =
    (false, true, true, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第七十四条　违反本条例第五十八条第二款规定，建设单位未会同施工单位、供热企业制定供热设施保护方案的，由集中供热行政主管部门或者开发区管理委员会责令限期改正；逾期未改正或者拒不改正的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e4c0864c3966_74 := inBand 1000000 5000000
theorem rule_e4c0864c3966_74 (fen : Nat) :
    check_e4c0864c3966_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e4c0864c3966_74 999999, check_e4c0864c3966_74 1000000, check_e4c0864c3966_74 5000000, check_e4c0864c3966_74 5000001) =
    (false, true, true, false) := by decide

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文
第十一条　市人大财经委员会会议初步审查预算草案时，市政府财政部门及其他有关部门的主要负责人应当列席会议，说明预算草案的主要内容，听取审议意见并回答询问。
市政府财政部门应当在会后十五日内，将落实审议意见的情况向市人大财经委员会报告。
日数余量 · 「十五日内」
-/
def check_e4794d8d1fb3_11 := remaining .day 15
theorem rule_e4794d8d1fb3_11 (used : Nat) :
    (∃ r : Int, check_e4794d8d1fb3_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e4794d8d1fb3_11 .day 14, check_e4794d8d1fb3_11 .day 15, check_e4794d8d1fb3_11 .day 16, check_e4794d8d1fb3_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文
第十三条　市政府财政部门应当自市人民代表大会批准市政府预算之日起二十日内，批复市级各部门预算。各部门应当在接到市政府财政部门批复的本部门预算后十五日内，批复所属各单位预算。
日数余量 · 「自市人民代表大会批准市政府预算之日起二十日内」
-/
def check_e4794d8d1fb3_13 := remaining .day 20
theorem rule_e4794d8d1fb3_13 (used : Nat) :
    (∃ r : Int, check_e4794d8d1fb3_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e4794d8d1fb3_13 .day 19, check_e4794d8d1fb3_13 .day 20, check_e4794d8d1fb3_13 .day 21, check_e4794d8d1fb3_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文
第三十一条　违反本条例规定，有下列行为之一的，由市政府或者有关机关、部门对负有直接责任的主管人员及其他直接责任人员给予行政处分：
（一）不按规定报送预算草案、预算调整方案、决算草案、审计工作报告及相关材料的；
（二）不提供情况或者不如实提供情况的；
（三）无正当理由不到会听取意见、回答询问的；
（四）不协助或者不配合调查、视察的。
任一情形 · 「违反本条例规定，有下列行为之一的，由市政府或者有关机关、部门对负有直接责任的主管人员及其他直接责任人员给予行政处分：」
-/
def check_e4794d8d1fb3_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e4794d8d1fb3_31 (x1 x2 x3 x4 : Bool) :
    check_e4794d8d1fb3_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e4794d8d1fb3_31, and_assoc]
example : (check_e4794d8d1fb3_31 false false false false, check_e4794d8d1fb3_31 false false false true, check_e4794d8d1fb3_31 true false false false) =
    (false, true, true) := by decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文
第九条　黑河引水管渠保护区范围内，禁止下列行为：
（一）修建建筑物、构筑物；
（二）覆盖、拆除、损坏有关标志、排气孔、通讯设备及其他工程设施；
（三）倾倒、排放污染物、废弃物及其他有毒有害物质；
（四）植树、打桩、凿井、钻探、爆破、采石、挖坑、取土、挖砂、淘金、修建墓地；
（五）擅自从引水管渠及其附属设施中截流取水；
（六）危及引水管渠输水安全和原水水质的其他行为。
禁止行为 · 「黑河引水管渠保护区范围内，禁止下列行为：」
-/
def check_f1c3fa3435d7_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f1c3fa3435d7_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f1c3fa3435d7_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f1c3fa3435d7_9, and_assoc]
example : (check_f1c3fa3435d7_9 false false false false false false, check_f1c3fa3435d7_9 false false false false false true, check_f1c3fa3435d7_9 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文
第十七条　黑河引水系统水源准保护区范围内，禁止下列行为：
（一）破坏水源、植被、护岸林，毒鱼、炸鱼、电鱼及其他破坏水生态环境的行为；
（二）储存、堆放、掩埋城市垃圾、工业废渣、粪便及其他有毒有害废弃物；
（三）倾倒、排放含有汞、镉、铬、砷、铅、镍、苯并芘、氰化物、黄磷等可溶性剧毒废渣和污水；
（四）排放油类、酸液、碱液及其他剧毒废液和含放射性物质的废水；
（五）清洗装储油类及其他有毒物品的车辆和容器；
（六）新建、扩建排污口；
（七）新建、扩建化工、电镀、造纸、冶炼、印染、制革、炼油及其他有严重污染的建设项目；
（八）使用剧毒、高残留农药及其他化学危险品；
（九）法律法规禁止的其他行为。
禁止行为 · 「黑河引水系统水源准保护区范围内，禁止下列行为：」
-/
def check_f1c3fa3435d7_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f1c3fa3435d7_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f1c3fa3435d7_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f1c3fa3435d7_17, and_assoc]
example : (check_f1c3fa3435d7_17 false false false false false false false false false, check_f1c3fa3435d7_17 false false false false false false false false true, check_f1c3fa3435d7_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文
第二十七条　违反本条例第九条规定的，由水行政主管部门责令停止违法行为，并处五百元以上五千元以下罚款；情节严重的，处五千元以上五万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_f1c3fa3435d7_27 := inBand 50000 500000
theorem rule_f1c3fa3435d7_27 (fen : Nat) :
    check_f1c3fa3435d7_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f1c3fa3435d7_27 49999, check_f1c3fa3435d7_27 50000, check_f1c3fa3435d7_27 500000, check_f1c3fa3435d7_27 500001) =
    (false, true, true, false) := by decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文
第二十九条　违反本条例第十二条规定的，由水行政主管部门责令停止违法行为，采取补救措施，并处一万元以上五万元以下罚款；造成损失的，依法予以赔偿；应当给予治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f1c3fa3435d7_29 := inBand 1000000 5000000
theorem rule_f1c3fa3435d7_29 (fen : Nat) :
    check_f1c3fa3435d7_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f1c3fa3435d7_29 999999, check_f1c3fa3435d7_29 1000000, check_f1c3fa3435d7_29 5000000, check_f1c3fa3435d7_29 5000001) =
    (false, true, true, false) := by decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文
第三十条　违反本条例第十三条第二款规定的，由水行政主管部门责令停止违法行为，赔偿损失，采取补救措施。在水库坝体修建码头、渠道的，可以并处一万元以上十万元以下罚款；在水库坝体堆放杂物、晾晒粮草的，可以并处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f1c3fa3435d7_30 := inBand 1000000 10000000
theorem rule_f1c3fa3435d7_30 (fen : Nat) :
    check_f1c3fa3435d7_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f1c3fa3435d7_30 999999, check_f1c3fa3435d7_30 1000000, check_f1c3fa3435d7_30 10000000, check_f1c3fa3435d7_30 10000001) =
    (false, true, true, false) := by decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文
第三十二条　违反本条例第二十条规定的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_f1c3fa3435d7_32 := inBand 10000000 50000000
theorem rule_f1c3fa3435d7_32 (fen : Nat) :
    check_f1c3fa3435d7_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_f1c3fa3435d7_32 9999999, check_f1c3fa3435d7_32 10000000, check_f1c3fa3435d7_32 50000000, check_f1c3fa3435d7_32 50000001) =
    (false, true, true, false) := by decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文
第三十三条　违反本条例第二十一条规定的，由公安机关责令改正，处五万元以上十万元以下罚款；违反《中华人民共和国治安管理处罚法》的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f1c3fa3435d7_33 := inBand 5000000 10000000
theorem rule_f1c3fa3435d7_33 (fen : Nat) :
    check_f1c3fa3435d7_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f1c3fa3435d7_33 4999999, check_f1c3fa3435d7_33 5000000, check_f1c3fa3435d7_33 10000000, check_f1c3fa3435d7_33 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
