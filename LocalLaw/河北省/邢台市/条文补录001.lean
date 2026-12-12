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

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文
第十五条　传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的行为；
（二）破坏、占用传统村落保护规划确定保留的园林绿地、河塘水系、路桥涵垣、古树名木等的行为；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的行为；
（四）擅自拆除、迁移、改建、扩建传统建筑或者拆卸、转让、售卖传统建筑构件等破坏传统建筑保护的行为；
（五）在传统建筑上刻划、涂污、张贴广告等影响传统建筑保护的行为；
（六）法律法规禁止和违反保护规划的其他行为。
禁止行为 · 「传统村落保护范围内禁止下列行为：」
-/
def check_4c5890a747ac_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4c5890a747ac_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4c5890a747ac_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4c5890a747ac_15, and_assoc]
example : (check_4c5890a747ac_15 false false false false false false, check_4c5890a747ac_15 false false false false false true, check_4c5890a747ac_15 true false false false false false) =
    (false, true, true) := by decide

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文
第二十七条　违反本条例规定，地方人民政府有下列行为之一的，由上级人民政府责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未按照法定程序组织编制或者擅自修改传统村落保护发展规划的；
（二）发现违法行为不依法查处的；
（三）因保护不力造成传统村落格局严重破坏、传统建筑坍塌、毁损的或者导致从传统村落名录中除名的；
（四）未按照规定落实传统村落消防安全责任的；
（五）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「违反本条例规定，地方人民政府有下列行为之一的，由上级人民政府责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_4c5890a747ac_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4c5890a747ac_27 (x1 x2 x3 x4 x5 : Bool) :
    check_4c5890a747ac_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4c5890a747ac_27, and_assoc]
example : (check_4c5890a747ac_27 false false false false false, check_4c5890a747ac_27 false false false false true, check_4c5890a747ac_27 true false false false false) =
    (false, true, true) := by decide

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文
第二十八条　违反本条例第十二条规定，擅自设置、移动、涂改或者毁损传统村落标识牌的，由县级人民政府确定的部门责令限期改正；逾期不改正的，对单位处两千元以上一万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def check_4c5890a747ac_28 := inBand 200000 1000000
theorem rule_4c5890a747ac_28 (fen : Nat) :
    check_4c5890a747ac_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4c5890a747ac_28 199999, check_4c5890a747ac_28 200000, check_4c5890a747ac_28 1000000, check_4c5890a747ac_28 1000001) =
    (false, true, true, false) := by decide

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文
第二十九条　违反本条例第十五条第一项至第三项规定的，由市、县级人民政府确定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处一万元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_4c5890a747ac_29 := inBand 10000000 20000000
theorem rule_4c5890a747ac_29 (fen : Nat) :
    check_4c5890a747ac_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4c5890a747ac_29 9999999, check_4c5890a747ac_29 10000000, check_4c5890a747ac_29 20000000, check_4c5890a747ac_29 20000001) =
    (false, true, true, false) := by decide

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文
第三十条　违反本条例第十五条第四项规定的，由县级人民政府确定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，对单位处二万元以上五万元以下的罚款，对个人处三千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_4c5890a747ac_30 := inBand 2000000 5000000
theorem rule_4c5890a747ac_30 (fen : Nat) :
    check_4c5890a747ac_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_4c5890a747ac_30 1999999, check_4c5890a747ac_30 2000000, check_4c5890a747ac_30 5000000, check_4c5890a747ac_30 5000001) =
    (false, true, true, false) := by decide

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文
第三十二条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_4c5890a747ac_32 := reached 20210701
theorem rule_4c5890a747ac_32 (d : Nat) (h : check_4c5890a747ac_32 d) (later : Nat) (le : d ≤ later) :
    check_4c5890a747ac_32 later := reached_later h le
example : ¬ check_4c5890a747ac_32 20210630 ∧ check_4c5890a747ac_32 20210701 := by
  unfold check_4c5890a747ac_32 reached
  decide

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文
第二十二条　单位违反本规定，在住宅小区登高操作场地设置影响消防车通行、停靠、操作的障碍物，存在火灾隐患，经消防救援机构通知后不及时采取措施消除的，由消防救援机构责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7ea45063f623_22 := inBand 500000 5000000
theorem rule_7ea45063f623_22 (fen : Nat) :
    check_7ea45063f623_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7ea45063f623_22 499999, check_7ea45063f623_22 500000, check_7ea45063f623_22 5000000, check_7ea45063f623_22 5000001) =
    (false, true, true, false) := by decide

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文
第二十三条　单位违反本规定，占用电缆井、管道井，存在火灾隐患，经消防救援机构通知后不及时采取措施消除的，由消防救援机构责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7ea45063f623_23 := inBand 500000 5000000
theorem rule_7ea45063f623_23 (fen : Nat) :
    check_7ea45063f623_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7ea45063f623_23 499999, check_7ea45063f623_23 500000, check_7ea45063f623_23 5000000, check_7ea45063f623_23 5000001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第十七条　养犬人应当自取得狂犬病免疫证明之日起十日内，携犬到居住地公安机关申请办理养犬登记。
个人申请办理养犬登记的，应当提供下列材料：
（一）本人有效身份证明和居民户口簿；
（二）房产证明或房屋租赁合同；
（三）犬免疫证明及其全身照片。
对符合条件的，公安机关应当当场核发养犬登记证和犬牌；不符合条件的，公安机关不予登记，书面说明理由，并告知养犬人将犬十日内自行处置或者送至犬只收容所。
公安机关应当向社会公布养犬登记办理地点，建立养犬管理电子档案，具体管理办法由公安机关研究制定。
公安机关应会同农业农村部门采取措施，逐步实现养犬登记与犬只狂犬病免疫在同一地点办理。
日数余量 · 「自取得狂犬病免疫证明之日起十日内」
-/
def check_b4d157941a6c_17 := remaining .day 10
theorem rule_b4d157941a6c_17 (used : Nat) :
    (∃ r : Int, check_b4d157941a6c_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b4d157941a6c_17 .day 9, check_b4d157941a6c_17 .day 10, check_b4d157941a6c_17 .day 11, check_b4d157941a6c_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第十九条　养犬人或地点发生变更的，养犬人应当自变更之日起三十日内申请办理养犬变更登记。
犬只死亡、转让或者送交收容的，养犬人应当在三十日内办理养犬登记注销手续。
犬只被没收的，公安机关应当及时注销养犬登记。
养犬登记证、犬牌、犬只电子身份标识遗失或者毁损的，养犬人应当在十五日内向原登记机关申请补发、补植。
日数余量 · 「自变更之日起三十日内」
-/
def check_b4d157941a6c_19 := remaining .day 30
theorem rule_b4d157941a6c_19 (used : Nat) :
    (∃ r : Int, check_b4d157941a6c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b4d157941a6c_19 .day 29, check_b4d157941a6c_19 .day 30, check_b4d157941a6c_19 .day 31, check_b4d157941a6c_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第三十五条　违反本条例第十四条第一款规定，饲养犬只未进行狂犬病免疫的，由农业农村部门责令改正，给予警告；拒不改正的，由农业农村部门代免疫接种，所需处理费用由养犬人承担，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b4d157941a6c_35 := inBand 50000 100000
theorem rule_b4d157941a6c_35 (fen : Nat) :
    check_b4d157941a6c_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b4d157941a6c_35 49999, check_b4d157941a6c_35 50000, check_b4d157941a6c_35 100000, check_b4d157941a6c_35 100001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第三十六条　违反本条例第十五条第二款、第三款和第十六条规定的，由公安机关责令限期妥善处置；逾期不处置的，处二百元以上五百元以下罚款，并没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b4d157941a6c_36 := inBand 20000 50000
theorem rule_b4d157941a6c_36 (fen : Nat) :
    check_b4d157941a6c_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b4d157941a6c_36 19999, check_b4d157941a6c_36 20000, check_b4d157941a6c_36 50000, check_b4d157941a6c_36 50001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第三十七条　违反本条例第十七条第一款或者第二十条规定，在重点管理区内养犬未按规定办理养犬登记的，由公安机关责令限期改正；逾期不改正的，处二百元以上五百元以下罚款，并没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b4d157941a6c_37 := inBand 20000 50000
theorem rule_b4d157941a6c_37 (fen : Nat) :
    check_b4d157941a6c_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b4d157941a6c_37 19999, check_b4d157941a6c_37 20000, check_b4d157941a6c_37 50000, check_b4d157941a6c_37 50001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第三十八条　违反本条例第十八条、第十九条规定，养犬人逾期不办理养犬年检、变更、注销、补发、补植手续的，由公安机关责令限期改正；逾期不改正的，对个人处一百元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_b4d157941a6c_38 := inBand 10000 20000
theorem rule_b4d157941a6c_38 (fen : Nat) :
    check_b4d157941a6c_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b4d157941a6c_38 9999, check_b4d157941a6c_38 10000, check_b4d157941a6c_38 20000, check_b4d157941a6c_38 20001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第三十九条　违反本条例第二十三条第一款第一至五项规定的，由公安机关处以警告，并处一百元以上二百元以下罚款。
违反本条例第二十三条第一款第六项规定的，由城市管理部门责令改正，拒不改正的，处一百元以上二百元以下罚款。
违反本条例第二十三条第一款第七项规定的，由公安机关处以警告，警告后不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b4d157941a6c_39 := inBand 20000 50000
theorem rule_b4d157941a6c_39 (fen : Nat) :
    check_b4d157941a6c_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b4d157941a6c_39 19999, check_b4d157941a6c_39 20000, check_b4d157941a6c_39 50000, check_b4d157941a6c_39 50001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第四十条　违反本条例第二十四条第一款规定，由公安机关或者县级以上人民政府确定的其他行政主管部门处以警告，并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_b4d157941a6c_40 := inBand 10000 20000
theorem rule_b4d157941a6c_40 (fen : Nat) :
    check_b4d157941a6c_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b4d157941a6c_40 9999, check_b4d157941a6c_40 10000, check_b4d157941a6c_40 20000, check_b4d157941a6c_40 20001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第四十一条　违反本条例第二十八条规定，养犬人未将犬尸送至无害化处理场进行处理的，由农业农村部门责令无害化处理；拒不进行无害化处理的，由农业农村部门代作处理，所需处理费用由养犬人承担，可以对个人处二百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b4d157941a6c_41 := inBand 20000 50000
theorem rule_b4d157941a6c_41 (fen : Nat) :
    check_b4d157941a6c_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b4d157941a6c_41 19999, check_b4d157941a6c_41 20000, check_b4d157941a6c_41 50000, check_b4d157941a6c_41 50001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第四十二条　违反本条例第三十四条规定，在住宅区内从事犬只经营活动的，由市、县人民政府指定的部门责令改正，给予警告；拒不改正的，处五百元以上两千元以下罚款。在城市道路、桥梁、人行天桥、地下通道等公共场所摆摊设点经营犬只的，由城市管理部门责令改正；拒不改正的，每次处五十元以上一百元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_b4d157941a6c_42 := inBand 50000 200000
theorem rule_b4d157941a6c_42 (fen : Nat) :
    check_b4d157941a6c_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b4d157941a6c_42 49999, check_b4d157941a6c_42 50000, check_b4d157941a6c_42 200000, check_b4d157941a6c_42 200001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第四十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_b4d157941a6c_47 := reached 20210101
theorem rule_b4d157941a6c_47 (d : Nat) (h : check_b4d157941a6c_47 d) (later : Nat) (le : d ≤ later) :
    check_b4d157941a6c_47 later := reached_later h le
example : ¬ check_b4d157941a6c_47 20201231 ∧ check_b4d157941a6c_47 20210101 := by
  unfold check_b4d157941a6c_47 reached
  decide

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文
第三十五条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_30d470be526d_35 := reached 20240701
theorem rule_30d470be526d_35 (d : Nat) (h : check_30d470be526d_35 d) (later : Nat) (le : d ≤ later) :
    check_30d470be526d_35 later := reached_later h le
example : ¬ check_30d470be526d_35 20240630 ∧ check_30d470be526d_35 20240701 := by
  unfold check_30d470be526d_35 reached
  decide

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文
第三十一条　本规定自2026年7月1日起施行。
施行日 · 「本规定自2026年7月1日起施行。」
-/
def check_5a1d8e80f35b_31 := reached 20260701
theorem rule_5a1d8e80f35b_31 (d : Nat) (h : check_5a1d8e80f35b_31 d) (later : Nat) (le : d ≤ later) :
    check_5a1d8e80f35b_31 later := reached_later h le
example : ¬ check_5a1d8e80f35b_31 20260630 ∧ check_5a1d8e80f35b_31 20260701 := by
  unfold check_5a1d8e80f35b_31 reached
  decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文
第六十二条　市人民代表大会及其常务委员会制定的地方性法规，应当在公布后的十五日内，送省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
市政府规章应当在公布后的三十日内，报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
市政府规章及其他规范性文件的备案审查，按照法律法规和《邢台市人大常委会规范性文件备案审查工作规程》的有关规定执行。
日数余量 · 「十五日内」
-/
def check_fa1053320658_62 := remaining .day 15
theorem rule_fa1053320658_62 (used : Nat) :
    (∃ r : Int, check_fa1053320658_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fa1053320658_62 .day 14, check_fa1053320658_62 .day 15, check_fa1053320658_62 .day 16, check_fa1053320658_62 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文
第六十六条　有下列情形之一的，应当及时对本市地方性法规进行清理：
（一）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会明确要求进行清理的；
（二）因法律、行政法规、本省地方性法规的制定、修改或者废止，需要修改或者废止有关地方性法规的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适当情形的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他原因需要进行清理的。
任一情形 · 「有下列情形之一的，应当及时对本市地方性法规进行清理：」
-/
def check_fa1053320658_66 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fa1053320658_66 (x1 x2 x3 x4 x5 : Bool) :
    check_fa1053320658_66 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fa1053320658_66, and_assoc]
example : (check_fa1053320658_66 false false false false false, check_fa1053320658_66 false false false false true, check_fa1053320658_66 true false false false false) =
    (false, true, true) := by decide

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文
第六十八条　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。评估情况应当向市人民代表大会常务委员会报告。
地方性法规规定的有关主管部门应当于制定、修改的地方性法规施行满两年之日起九十日内，向市人民代表大会常务委员会书面报告地方性法规的施行情况。
市人民代表大会专门委员会和常务委员会有关工作机构在组织实施法律法规实施情况的执法检查中，发现地方性法规需要修改和完善的，应当提出意见和建议。
日数余量 · 「九十日内」
-/
def check_fa1053320658_68 := remaining .day 90
theorem rule_fa1053320658_68 (used : Nat) :
    (∃ r : Int, check_fa1053320658_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_fa1053320658_68 .day 89, check_fa1053320658_68 .day 90, check_fa1053320658_68 .day 91, check_fa1053320658_68 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文
第三十一条　市、县级人民政府相关部门违反本条例规定，未履行监督管理职责，有下列情形之一的，对主管人员和直接责任人员，依法予以处理：
（一）环境卫生设施建设项目未纳入土地规划即开展项目建设的；
（二）违反规定批准关闭、闲置或者拆除环境卫生设施的；
（三）挪用垃圾处理专项经费的；
（四）因监管不力造成影响公众健康和重大环境安全事故的。
任一情形 · 「市、县级人民政府相关部门违反本条例规定，未履行监督管理职责，有下列情形之一的，对主管人员和直接责任人员，依法予以处理：」
-/
def check_46c7c08395e7_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_46c7c08395e7_31 (x1 x2 x3 x4 : Bool) :
    check_46c7c08395e7_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_46c7c08395e7_31, and_assoc]
example : (check_46c7c08395e7_31 false false false false, check_46c7c08395e7_31 false false false true, check_46c7c08395e7_31 true false false false) =
    (false, true, true) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文
第三十三条　违反本条例第六条、第九条规定，未将生活垃圾投放到指定的收集点或者收集容器内，随意倾倒、抛撒、焚烧或者堆放的，由环境卫生行政主管部门责令停止违法行为，限期整改，并对单位处以二万元以上五万元以下的罚款，对个人处以一百元以上二百元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_46c7c08395e7_33 := inBand 2000000 5000000
theorem rule_46c7c08395e7_33 (fen : Nat) :
    check_46c7c08395e7_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_46c7c08395e7_33 1999999, check_46c7c08395e7_33 2000000, check_46c7c08395e7_33 5000000, check_46c7c08395e7_33 5000001) =
    (false, true, true, false) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文
第三十四条　违反本条例第十一条第二款规定，擅自处理餐厨废弃物，或将餐厨废弃物直接排入公共水域、厕所、市政管道或者混入其他生活垃圾收集设施的，由环境卫生行政主管部门对单位处以一千元以上三千元以下罚款，对个人处以五十元以上二百元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_46c7c08395e7_34 := inBand 100000 300000
theorem rule_46c7c08395e7_34 (fen : Nat) :
    check_46c7c08395e7_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_46c7c08395e7_34 99999, check_46c7c08395e7_34 100000, check_46c7c08395e7_34 300000, check_46c7c08395e7_34 300001) =
    (false, true, true, false) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文
第三十六条　违反本条例第十五条第三款规定，单位和个人建设不符合技术规范的生活垃圾填埋场和焚烧炉的，由负有监管职责的主管部门责令限期改正，对单位处五千元以上三万元以下罚款，对个人处五百元以上三千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_46c7c08395e7_36 := inBand 500000 3000000
theorem rule_46c7c08395e7_36 (fen : Nat) :
    check_46c7c08395e7_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_46c7c08395e7_36 499999, check_46c7c08395e7_36 500000, check_46c7c08395e7_36 3000000, check_46c7c08395e7_36 3000001) =
    (false, true, true, false) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文
第三十八条　违反本条例第二十二条规定，任何单位和个人擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途的，由环境卫生行政主管部门责令恢复原状或者赔偿损失，并处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_46c7c08395e7_38 := inBand 500000 1000000
theorem rule_46c7c08395e7_38 (fen : Nat) :
    check_46c7c08395e7_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_46c7c08395e7_38 499999, check_46c7c08395e7_38 500000, check_46c7c08395e7_38 1000000, check_46c7c08395e7_38 1000001) =
    (false, true, true, false) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文
第四十一条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_46c7c08395e7_41 := reached 20190101
theorem rule_46c7c08395e7_41 (d : Nat) (h : check_46c7c08395e7_41 d) (later : Nat) (le : d ≤ later) :
    check_46c7c08395e7_41 later := reached_later h le
example : ¬ check_46c7c08395e7_41 20181231 ∧ check_46c7c08395e7_41 20190101 := by
  unfold check_46c7c08395e7_41 reached
  decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第二十七条　供热管网及附属设备安全保护距离范围内，任何单位和个人不得有下列行为：
（一）倾倒、堆放危险废物；
（二）爆破作业；
（三）排放污废水、腐蚀性液体、气体；
（四）修建建筑物、构筑物或者敷设管线；
（五）堆放垃圾、杂物，挖坑、掘土、打桩、钻探、顶管；
（六）种植树木、埋设线杆；
（七）利用供热管道和支架敷设管线悬挂物体；在管网上方放置及建设任何遮蔽物；
（八）在供热管道穿越河流标志区域内抛锚或者进行其他危害供热管道安全的作业；
（九）其他影响供热管网设施安全的行为。
禁止行为 · 「供热管网及附属设备安全保护距离范围内，任何单位和个人不得有下列行为：」
-/
def check_80c65d310abd_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_80c65d310abd_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_80c65d310abd_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_80c65d310abd_27, and_assoc]
example : (check_80c65d310abd_27 false false false false false false false false false, check_80c65d310abd_27 false false false false false false false false true, check_80c65d310abd_27 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第三十四条　热源单位或者供热单位违反本条例规定，有下列行为之一的，由供热行政主管部门给予警告，责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款；给热用户造成损失的，依法承担赔偿责任：
1.  未经批准擅自停业或者歇业的；
2.  在供热期间未安全、稳定、连续、保质保量供热的；
3.  因部分热用户欠缴热费，停止向相邻热用户供热或者降低供热标准，以及擅自停止供热的；
4.  未按规定退还热用户热费的；
5.  发现供热事故或者接到供热事故报告后未立即抢修的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_80c65d310abd_34 := inBand 1000000 3000000
theorem rule_80c65d310abd_34 (fen : Nat) :
    check_80c65d310abd_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_80c65d310abd_34 999999, check_80c65d310abd_34 1000000, check_80c65d310abd_34 3000000, check_80c65d310abd_34 3000001) =
    (false, true, true, false) := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第三十五条　有下列行为之一的，由供热行政主管部门给予警告，责令限期改正；逾期不改正的，按下列规定予以罚款；造成损失的，依法予以赔偿：
1.  没有取得供热企业经营许可证从事供热经营活动的，处一万元以上二万元以下的罚款；
（二）擅自改装、移动、覆盖、拆除、损坏供热设施的，对个人可以处一千元以下罚款，对单位可以处二万元以下罚款；
（三）违反本条例第二十一条、第二十七条第二项至第九项规定，对个人可以处一千元以下罚款，对单位可以处一万元以下罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_80c65d310abd_35 := inBand 1000000 2000000
theorem rule_80c65d310abd_35 (fen : Nat) :
    check_80c65d310abd_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_80c65d310abd_35 999999, check_80c65d310abd_35 1000000, check_80c65d310abd_35 2000000, check_80c65d310abd_35 2000001) =
    (false, true, true, false) := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第三十七条　违反本条例第二十八条规定，建设单位或施工单位在施工中未会同供热单位制定安全保护施工方案的，由供热行政主管部门责令限期改正；逾期未改正或者拒不改正的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_80c65d310abd_37 := inBand 1000000 5000000
theorem rule_80c65d310abd_37 (fen : Nat) :
    check_80c65d310abd_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_80c65d310abd_37 999999, check_80c65d310abd_37 1000000, check_80c65d310abd_37 5000000, check_80c65d310abd_37 5000001) =
    (false, true, true, false) := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第四十一条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_80c65d310abd_41 := reached 20210901
theorem rule_80c65d310abd_41 (d : Nat) (h : check_80c65d310abd_41 d) (later : Nat) (le : d ≤ later) :
    check_80c65d310abd_41 later := reached_later h le
example : ¬ check_80c65d310abd_41 20210831 ∧ check_80c65d310abd_41 20210901 := by
  unfold check_80c65d310abd_41 reached
  decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第五十二条　违反本条例第十条规定，城市市容和环境卫生责任人不履行环境卫生责任的，由城市市容和环境卫生行政主管部门予以警告，并责令限期改正;逾期不改正的,对单位处二百元以上五百元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b29cbe1416e3_52 := inBand 20000 50000
theorem rule_b29cbe1416e3_52 (fen : Nat) :
    check_b29cbe1416e3_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b29cbe1416e3_52 19999, check_b29cbe1416e3_52 20000, check_b29cbe1416e3_52 50000, check_b29cbe1416e3_52 50001) =
    (false, true, true, false) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第五十三条　违反本条例第二十一条规定，在城市建筑物、构筑物和其他设施以及树木上涂写、刻画或者擅自张挂、张贴宣传品等的，按照有关法律、法规的规定予以处罚；擅自在城市道路及其两侧、公园、公共广场等公共场所散发商业性广告、传单，影响城市市容和环境卫生的，由城市市容和环境卫生行政主管部门予以警告，并责令改正；拒不改正的，对广告、传单散发者处二百元以上五百元以下罚款，对散发活动组织者处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b29cbe1416e3_53 := inBand 20000 50000
theorem rule_b29cbe1416e3_53 (fen : Nat) :
    check_b29cbe1416e3_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b29cbe1416e3_53 19999, check_b29cbe1416e3_53 20000, check_b29cbe1416e3_53 50000, check_b29cbe1416e3_53 50001) =
    (false, true, true, false) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第五十四条　违反本条例第二十四条规定，临时占用城市道路或公共场地摆设摊点，未按照规定地段、时限和范围从事相关经营活动，影响城市市容和环境卫生的，由城市市容和环境卫生行政主管部门责令改正；拒不改正的，每次处二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_b29cbe1416e3_54 := inBand 2000 10000
theorem rule_b29cbe1416e3_54 (fen : Nat) :
    check_b29cbe1416e3_54 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_b29cbe1416e3_54 1999, check_b29cbe1416e3_54 2000, check_b29cbe1416e3_54 10000, check_b29cbe1416e3_54 10001) =
    (false, true, true, false) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第五十五条　违反本条例第二十六条规定，沿街门店经营者擅自超出门、窗或墙体外立面进行店外经营、作业或者展示、宣传、推广商品或者服务，影响城市市容和环境卫生的，由城市市容和环境卫生行政主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b29cbe1416e3_55 := inBand 20000 100000
theorem rule_b29cbe1416e3_55 (fen : Nat) :
    check_b29cbe1416e3_55 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b29cbe1416e3_55 19999, check_b29cbe1416e3_55 20000, check_b29cbe1416e3_55 100000, check_b29cbe1416e3_55 100001) =
    (false, true, true, false) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第五十六条　违反本条例第二十七条规定，机动车经营者擅自利用城市道路及其两侧、公共停车场（位）或者其他公共场地从事机动车展销和拍卖等经营活动，影响城市市容和环境卫生的，由城市市容和环境卫生行政主管部门、公安机关交通管理部门按照职责划分责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b29cbe1416e3_56 := inBand 1000000 3000000
theorem rule_b29cbe1416e3_56 (fen : Nat) :
    check_b29cbe1416e3_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b29cbe1416e3_56 999999, check_b29cbe1416e3_56 1000000, check_b29cbe1416e3_56 3000000, check_b29cbe1416e3_56 3000001) =
    (false, true, true, false) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第五十七条　违反本条例第二十九条规定，在城市道路和公共场地擅自设置、取消停车泊位或者擅自设置隔离墩、地桩、地锁、升降杆等障碍物阻挠、妨碍他人正常使用公共停车泊位的，由城市市容和环境卫生行政主管部门、公安机关交通管理部门按照职责划分责令限期改正，对没有违法所得的，处二百元以上五百元以下罚款；对有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下最高不超过三万元罚款；对有违法所得但不能计算的，处五千元以上一万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b29cbe1416e3_57 := inBand 20000 50000
theorem rule_b29cbe1416e3_57 (fen : Nat) :
    check_b29cbe1416e3_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b29cbe1416e3_57 19999, check_b29cbe1416e3_57 20000, check_b29cbe1416e3_57 50000, check_b29cbe1416e3_57 50001) =
    (false, true, true, false) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第五十八条　违反本条例第三十条规定，占用公共场地的停车泊位地面硬化铺装或者标志标线出现缺损、剥落，其所有人、管理人未及时维护、修整，影响城市市容和环境卫生的，由城市市容和环境卫生行政主管部门责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b29cbe1416e3_58 := inBand 50000 100000
theorem rule_b29cbe1416e3_58 (fen : Nat) :
    check_b29cbe1416e3_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b29cbe1416e3_58 49999, check_b29cbe1416e3_58 50000, check_b29cbe1416e3_58 100000, check_b29cbe1416e3_58 100001) =
    (false, true, true, false) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第六十二条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_b29cbe1416e3_62 := reached 20230501
theorem rule_b29cbe1416e3_62 (d : Nat) (h : check_b29cbe1416e3_62 d) (later : Nat) (le : d ≤ later) :
    check_b29cbe1416e3_62 later := reached_later h le
example : ¬ check_b29cbe1416e3_62 20230430 ∧ check_b29cbe1416e3_62 20230501 := by
  unfold check_b29cbe1416e3_62 reached
  decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文
第四十八条　任何单位和个人违反本条例规定，有下列行为之一的，由城镇供水主管部门责令限期改正，并处罚款；造成损失的，依法赔偿损失：
（一）在城镇公共供水管道及其附属设施的安全保护范围内进行危害供水设施安全行为的，处三万元以上五万元以下的罚款；
（二）擅自将工业生产用水、再生水、污水、排水、自备水等管道系统与城镇供水管网直接连接的，处三万元以上五万元以下的罚款；
（三）擅自将换热设备与城镇供水管网直接连接，造成城镇公共供水管网水质污染的，处一万元以上三万元以下的罚款；
（四）擅自改装、迁移或者拆除城镇供水设施的，处三万元以上五万元以下的罚款；
（五）擅自在城镇公共供水管网、公共消火栓、庭院供水管网系统上取水的，处五千元以上一万元以下的罚款；
（六）擅自转供城镇公共供水或者改变用水性质的，处三千元以上一万元以下的罚款；
（七）擅自安装、毁坏结算水表或者干扰结算水表正常计量以及绕过结算水表接管取水的，处一千元以上三千元以下的罚款；
（八）擅自启闭城镇公共供水管道阀门的，处一千元以上三千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_70730fdfe497_48 := inBand 1000000 3000000
theorem rule_70730fdfe497_48 (fen : Nat) :
    check_70730fdfe497_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_70730fdfe497_48 999999, check_70730fdfe497_48 1000000, check_70730fdfe497_48 3000000, check_70730fdfe497_48 3000001) =
    (false, true, true, false) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文
第五十条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_70730fdfe497_50 := reached 20200701
theorem rule_70730fdfe497_50 (d : Nat) (h : check_70730fdfe497_50 d) (later : Nat) (le : d ≤ later) :
    check_70730fdfe497_50 later := reached_later h le
example : ¬ check_70730fdfe497_50 20200630 ∧ check_70730fdfe497_50 20200701 := by
  unfold check_70730fdfe497_50 reached
  decide

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文
第四十八条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_bae0cf870a55_48 := reached 20260701
theorem rule_bae0cf870a55_48 (d : Nat) (h : check_bae0cf870a55_48 d) (later : Nat) (le : d ≤ later) :
    check_bae0cf870a55_48 later := reached_later h le
example : ¬ check_bae0cf870a55_48 20260630 ∧ check_bae0cf870a55_48 20260701 := by
  unfold check_bae0cf870a55_48 reached
  decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文
第二十二条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止排污或者限制生产、停产整治，并处十万元以上三十万元以下罚款；情节较重的，并处三十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。受到罚款处罚，被责令改正，拒不改正的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）未依法取得排污许可证排放大气污染物的；
（二）超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放大气污染物的；
（三）通过偷排、偷放等逃避监管的方式排放大气污染物的。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_f05aa59b9a07_22 := inBand 10000000 30000000
theorem rule_f05aa59b9a07_22 (fen : Nat) :
    check_f05aa59b9a07_22 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_f05aa59b9a07_22 9999999, check_f05aa59b9a07_22 10000000, check_f05aa59b9a07_22 30000000, check_f05aa59b9a07_22 30000001) =
    (false, true, true, false) := by decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文
第二十三条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）破坏、损毁或者擅自拆除、闲置大气污染物排放自动监测设备的；
（二）未按照规定安装大气污染物排放自动监测、监控等设备或者未按照规定与环境保护主管部门的监控设备联网，并保证监测设备正常运行的；
（三）重点排污单位自动监测数据不公开或者篡改、伪造数据的；
（四）未按照规定设置大气污染物排放口的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f05aa59b9a07_23 := inBand 2000000 5000000
theorem rule_f05aa59b9a07_23 (fen : Nat) :
    check_f05aa59b9a07_23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f05aa59b9a07_23 1999999, check_f05aa59b9a07_23 2000000, check_f05aa59b9a07_23 5000000, check_f05aa59b9a07_23 5000001) =
    (false, true, true, false) := by decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文
第二十四条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治或者报经有批准权的人民政府批准，责令停业、关闭：
（一）产生含挥发性有机物废气的生产和服务活动，未在密闭空间或者设备中进行，未按照规定安装、使用污染防治设施，或者未采取减少废气排放措施的；
（二）在人口集中地区从事露天喷漆、喷涂、喷砂、制作玻璃钢以及其他散发有毒有害气体作业的；
（三）工业生产、垃圾填埋或者其他活动中产生的可燃性气体未回收利用，不具备回收利用条件未进行防治污染处理，或者可燃性气体回收利用装置不能正常作业，未及时修复或者更新的；
（四）工业涂装企业未使用低挥发性有机物含量涂料或者未建立、保存台账的；
（五）石油、化工以及其他生产和使用有机溶剂的企业，未采取措施对管道、设备进行日常维护、维修，减少物料泄漏或者对泄漏的物料未及时收集处理的；
（六）储油库、储气库、加油加气站和油罐车、气罐车等，未按照国家有关规定安装并正常使用油气回收装置的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f05aa59b9a07_24 := inBand 2000000 5000000
theorem rule_f05aa59b9a07_24 (fen : Nat) :
    check_f05aa59b9a07_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f05aa59b9a07_24 1999999, check_f05aa59b9a07_24 2000000, check_f05aa59b9a07_24 5000000, check_f05aa59b9a07_24 5000001) =
    (false, true, true, false) := by decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文
第二十六条　违反本条例规定，未按照规定要求编制重污染天气应急响应操作方案的重点企业，由生态环境主管部门责令改正；拒不改正的，处二千元以上一万元以下的罚款。
违反本条例规定，未按照规定落实重污染天气应急减排措施的工业企业，由生态环境主管部门责令立即改正，并处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_f05aa59b9a07_26 := inBand 200000 1000000
theorem rule_f05aa59b9a07_26 (fen : Nat) :
    check_f05aa59b9a07_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f05aa59b9a07_26 199999, check_f05aa59b9a07_26 200000, check_f05aa59b9a07_26 1000000, check_f05aa59b9a07_26 1000001) =
    (false, true, true, false) := by decide

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文
第三十九条　违反本条例第二十五条规定，对工业遗产的安全和历史文化风貌造成破坏的，由工业和信息化行政主管部门责令改正，并处五万元以上十五万元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_fe9b8ebaac3c_39 := inBand 5000000 15000000
theorem rule_fe9b8ebaac3c_39 (fen : Nat) :
    check_fe9b8ebaac3c_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_fe9b8ebaac3c_39 4999999, check_fe9b8ebaac3c_39 5000000, check_fe9b8ebaac3c_39 15000000, check_fe9b8ebaac3c_39 15000001) =
    (false, true, true, false) := by decide

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文
第四十条　违反本条例第二十七条第一款、第二款规定的，由工业和信息化行政主管部门责令改正；拒不改正的，处二百元以上五百元以下罚款；情节严重的，处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_fe9b8ebaac3c_40 := inBand 20000 50000
theorem rule_fe9b8ebaac3c_40 (fen : Nat) :
    check_fe9b8ebaac3c_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_fe9b8ebaac3c_40 19999, check_fe9b8ebaac3c_40 20000, check_fe9b8ebaac3c_40 50000, check_fe9b8ebaac3c_40 50001) =
    (false, true, true, false) := by decide

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文
第四十一条　违反本条例第二十七条第三款规定的，由工业和信息化行政主管部门责令改正；情节较轻的，对单位处二万元以上五万元以下罚款，对个人处二千元以上五千元以下罚款；情节较重的，对单位处五万元以上十万元以下罚款，对个人处五千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_fe9b8ebaac3c_41 := inBand 2000000 5000000
theorem rule_fe9b8ebaac3c_41 (fen : Nat) :
    check_fe9b8ebaac3c_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_fe9b8ebaac3c_41 1999999, check_fe9b8ebaac3c_41 2000000, check_fe9b8ebaac3c_41 5000000, check_fe9b8ebaac3c_41 5000001) =
    (false, true, true, false) := by decide

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文
第四十五条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_fe9b8ebaac3c_45 := reached 20200101
theorem rule_fe9b8ebaac3c_45 (d : Nat) (h : check_fe9b8ebaac3c_45 d) (later : Nat) (le : d ≤ later) :
    check_fe9b8ebaac3c_45 later := reached_later h le
example : ¬ check_fe9b8ebaac3c_45 20191231 ∧ check_fe9b8ebaac3c_45 20200101 := by
  unfold check_fe9b8ebaac3c_45 reached
  decide

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文
第二十七条　快递企业违反本条例第十三条规定，存在直接着地处理快件、露天场地堆放快件等行为的，由邮政管理部门责令改正；拒不改正的，予以警告或者通报批评，可以并处五百元以上三千元以下罚款。
快递企业违反本条例第十三条规定，以抛扔、踩踏等危害快件安全的方法处理快件的，由邮政管理部门责令改正，予以警告或者通报批评，可以并处一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_34e1cbc683f0_27 := inBand 50000 300000
theorem rule_34e1cbc683f0_27 (fen : Nat) :
    check_34e1cbc683f0_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_34e1cbc683f0_27 49999, check_34e1cbc683f0_27 50000, check_34e1cbc683f0_27 300000, check_34e1cbc683f0_27 300001) =
    (false, true, true, false) := by decide

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文
第二十八条　快递企业违反本条例第十四条第二款规定，未按快递运单上注明要求上门投递，或者未按收件人电话或者信息回复要求上门投递的，由邮政管理部门责令改正，可以处五百元以下罚款；情节严重的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_34e1cbc683f0_28 := inBand 50000 200000
theorem rule_34e1cbc683f0_28 (fen : Nat) :
    check_34e1cbc683f0_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_34e1cbc683f0_28 49999, check_34e1cbc683f0_28 50000, check_34e1cbc683f0_28 200000, check_34e1cbc683f0_28 200001) =
    (false, true, true, false) := by decide

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文
第二十九条　快递企业违反本条例第二十条规定，未制定本单位包装操作规范的，由邮政管理部门责令限期改正，可以处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_34e1cbc683f0_29 := inBand 300000 1000000
theorem rule_34e1cbc683f0_29 (fen : Nat) :
    check_34e1cbc683f0_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_34e1cbc683f0_29 299999, check_34e1cbc683f0_29 300000, check_34e1cbc683f0_29 1000000, check_34e1cbc683f0_29 1000001) =
    (false, true, true, false) := by decide

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文
第三十三条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_34e1cbc683f0_33 := reached 20240601
theorem rule_34e1cbc683f0_33 (d : Nat) (h : check_34e1cbc683f0_33 d) (later : Nat) (le : d ≤ later) :
    check_34e1cbc683f0_33 later := reached_later h le
example : ¬ check_34e1cbc683f0_33 20240531 ∧ check_34e1cbc683f0_33 20240601 := by
  unfold check_34e1cbc683f0_33 reached
  decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文
第十九条　通过在线政务服务平台提出申请的，政务服务机构应当在一个工作日内对申请材料进行审查，一次性告知申请人审查结果，并出具电子凭证。
推行在线联合办理机制，对依法由两个以上政务服务机构办理的政务服务事项，同级人民政府应当确定由其中一个机构牵头接受网上申请，并转告有关机构分别提出办理意见，统一反馈办理结果。
工作日数余量 · 「一个工作日内」
-/
def check_f181d0377f91_19 := remaining .workday 1
theorem rule_f181d0377f91_19 (used : Nat) :
    (∃ r : Int, check_f181d0377f91_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_f181d0377f91_19 .workday 0, check_f181d0377f91_19 .workday 1, check_f181d0377f91_19 .workday 2, check_f181d0377f91_19 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文
第五十九条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_f181d0377f91_59 := reached 20230901
theorem rule_f181d0377f91_59 (d : Nat) (h : check_f181d0377f91_59 d) (later : Nat) (le : d ≤ later) :
    check_f181d0377f91_59 later := reached_later h le
example : ¬ check_f181d0377f91_59 20230831 ∧ check_f181d0377f91_59 20230901 := by
  unfold check_f181d0377f91_59 reached
  decide

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文
第三十六条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_21bfd8a7fbb4_36 := reached 20220101
theorem rule_21bfd8a7fbb4_36 (d : Nat) (h : check_21bfd8a7fbb4_36 d) (later : Nat) (le : d ≤ later) :
    check_21bfd8a7fbb4_36 later := reached_later h le
example : ¬ check_21bfd8a7fbb4_36 20211231 ∧ check_21bfd8a7fbb4_36 20220101 := by
  unfold check_21bfd8a7fbb4_36 reached
  decide

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文
第二十八条　违反本条例规定，未取得采砂许可证采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状；有违法所得的，没收违法所得，可并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得无法计算的，可并处五千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f451e0e16617_28 := inBand 500000 1000000
theorem rule_f451e0e16617_28 (fen : Nat) :
    check_f451e0e16617_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f451e0e16617_28 499999, check_f451e0e16617_28 500000, check_f451e0e16617_28 1000000, check_f451e0e16617_28 1000001) =
    (false, true, true, false) := by decide

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文
第二十九条　违反本条例规定，伪造、倒卖、涂改、出租、出借或者以其他形式非法转让河道采砂许可证的，由县级以上人民政府水行政主管部门没收违法所得，处违法所得一倍以上三倍以下罚款，并由有关部门暂扣或者吊销河道采砂许可证；没有违法所得或者违法所得无法计算的，处五千元以上一万元以下罚款，并由有关部门暂扣或者吊销河道采砂许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f451e0e16617_29 := inBand 500000 1000000
theorem rule_f451e0e16617_29 (fen : Nat) :
    check_f451e0e16617_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f451e0e16617_29 499999, check_f451e0e16617_29 500000, check_f451e0e16617_29 1000000, check_f451e0e16617_29 1000001) =
    (false, true, true, false) := by decide

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文
第三十条　违反本条例第二十条第（一）至第（五）项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状；有违法所得的，没收违法所得，可并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得无法计算的，可并处五千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任；造成损失的，依法赔偿损失。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f451e0e16617_30 := inBand 500000 1000000
theorem rule_f451e0e16617_30 (fen : Nat) :
    check_f451e0e16617_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f451e0e16617_30 499999, check_f451e0e16617_30 500000, check_f451e0e16617_30 1000000, check_f451e0e16617_30 1000001) =
    (false, true, true, false) := by decide

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文
第三十二条　本条例自2018年6月1日起施行。
施行日 · 「本条例自2018年6月1日起施行。」
-/
def check_f451e0e16617_32 := reached 20180601
theorem rule_f451e0e16617_32 (d : Nat) (h : check_f451e0e16617_32 d) (later : Nat) (le : d ≤ later) :
    check_f451e0e16617_32 later := reached_later h le
example : ¬ check_f451e0e16617_32 20180531 ∧ check_f451e0e16617_32 20180601 := by
  unfold check_f451e0e16617_32 reached
  decide

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文
第四十四条　违反本条例规定，在百泉泉域保护范围内，有下列行为之一的，由市或者县级人民政府水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；情节严重的，吊销其取水许可证：
（一）未经批准擅自取水的；
（二）未依照批准的取水许可规定条件取水的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_256c269c871b_44 := inBand 2000000 10000000
theorem rule_256c269c871b_44 (fen : Nat) :
    check_256c269c871b_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_256c269c871b_44 1999999, check_256c269c871b_44 2000000, check_256c269c871b_44 10000000, check_256c269c871b_44 10000001) =
    (false, true, true, false) := by decide

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文
第四十六条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_256c269c871b_46 := reached 20250701
theorem rule_256c269c871b_46 (d : Nat) (h : check_256c269c871b_46 d) (later : Nat) (le : d ≤ later) :
    check_256c269c871b_46 later := reached_later h le
example : ¬ check_256c269c871b_46 20250630 ∧ check_256c269c871b_46 20250701 := by
  unfold check_256c269c871b_46 reached
  decide

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文
第三十六条　信用信息提供单位发现其提供的信息存在错误、遗漏的，应当及时更正，并将更正后的信息及时报送社会信用主管部门。
信用主体认为其信用信息的归集、采集、存储、披露存在错误、遗漏或者侵犯其商业秘密、个人隐私等合法权益的，可以向社会信用主管部门、信用信息提供单位或者信用服务机构等提出书面异议申请，并提交相关证明材料。
受理单位应当在收到异议申请之日起两个工作日内，对异议信息进行标注，同时进行信息比对，并在规定时间内作出处理。经核查，对于确实有误的，应当予以更正或者撤销，并将核查处理情况及结果一并告知申请人。
因信息有误导致错误采取失信联合惩戒措施，损害信用主体合法权益的，有关单位和部门应当积极采取措施恢复其信誉、消除不良影响。
工作日数余量 · 「两个工作日内」
-/
def check_14e16e130e0d_36 := remaining .workday 2
theorem rule_14e16e130e0d_36 (used : Nat) :
    (∃ r : Int, check_14e16e130e0d_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_14e16e130e0d_36 .workday 1, check_14e16e130e0d_36 .workday 2, check_14e16e130e0d_36 .workday 3, check_14e16e130e0d_36 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文
第三十七条　信用主体向社会信用主管部门申请对其表彰奖励、志愿服务、慈善捐赠、见义勇为等良好信息作不公开处理或者删除的，社会信用主管部门应当在收到申请之日起三个工作日内停止提供对外查询服务或者删除该信息，并告知原信用信息提供单位。
工作日数余量 · 「三个工作日内」
-/
def check_14e16e130e0d_37 := remaining .workday 3
theorem rule_14e16e130e0d_37 (used : Nat) :
    (∃ r : Int, check_14e16e130e0d_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_14e16e130e0d_37 .workday 2, check_14e16e130e0d_37 .workday 3, check_14e16e130e0d_37 .workday 4, check_14e16e130e0d_37 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文
第四十条　在失信信息查询期限内，信用主体主动依法纠正失信行为、消除不利影响的，可以向信用信息提供单位提出信用修复申请。经审查符合信用修复条件的，信用信息提供单位应当在三个工作日内完成信用修复审核并报社会信用主管部门。信用主体的信用信息修复后，社会信用主管部门和信用信息提供单位要按照有关规定终止共享公开相关失信信息，或者对相关失信信息进行标注、屏蔽或删除；已将相关信用主体列为失信惩戒对象的，及时从惩戒名单中移除。
工作日数余量 · 「三个工作日内」
-/
def check_14e16e130e0d_40 := remaining .workday 3
theorem rule_14e16e130e0d_40 (used : Nat) :
    (∃ r : Int, check_14e16e130e0d_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_14e16e130e0d_40 .workday 2, check_14e16e130e0d_40 .workday 3, check_14e16e130e0d_40 .workday 4, check_14e16e130e0d_40 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文
第四十九条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_14e16e130e0d_49 := reached 20220701
theorem rule_14e16e130e0d_49 (d : Nat) (h : check_14e16e130e0d_49 d) (later : Nat) (le : d ≤ later) :
    check_14e16e130e0d_49 later := reached_later h le
example : ¬ check_14e16e130e0d_49 20220630 ∧ check_14e16e130e0d_49 20220701 := by
  unfold check_14e16e130e0d_49 reached
  decide

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文
第十六条　违反本规定第十条规定，在禁止燃放烟花爆竹区域内，提供餐饮、住宿、婚庆典礼、殡葬服务的单位或者个人未履行告知、劝阻或者报告义务，并在其市容和环境卫生责任区内发生燃放烟花爆竹行为的，由公安机关责令改正，处二百元以上五百元以下罚款。\
违反本规定第十条规定，在禁止燃放烟花爆竹区域内，提供餐饮、住宿、婚庆典礼、殡葬服务的单位或者个人提供代为燃放烟花爆竹相关服务的，由公安机关责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2e91f1077eee_16 := inBand 20000 50000
theorem rule_2e91f1077eee_16 (fen : Nat) :
    check_2e91f1077eee_16 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2e91f1077eee_16 19999, check_2e91f1077eee_16 20000, check_2e91f1077eee_16 50000, check_2e91f1077eee_16 50001) =
    (false, true, true, false) := by decide

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文
第三十六条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_fe77a4f81f68_36 := reached 20241101
theorem rule_fe77a4f81f68_36 (d : Nat) (h : check_fe77a4f81f68_36 d) (later : Nat) (le : d ≤ later) :
    check_fe77a4f81f68_36 later := reached_later h le
example : ¬ check_fe77a4f81f68_36 20241031 ∧ check_fe77a4f81f68_36 20241101 := by
  unfold check_fe77a4f81f68_36 reached
  decide

end LocalLaw.Supplement
