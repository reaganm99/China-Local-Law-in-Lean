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

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文
第九条　报送备案的规范性文件，由市人大常委会办公室负责接收、登记、分送、存档。
市人大常委会办公室自收到备案的规范性文件及有关材料后，应当按照第八条规定进行形式审查。不符合规定的，采取退回、要求补充或者更正后重新报送等方式及时处理；符合规定的，予以登记，并在两个工作日内按照职责分工，分送法制工作委员会和有关委员会（以下统称备案审查机构）进行审查。
市人大常委会办公室应当对规范性文件制定机关的报送工作进行督促检查，并对瞒报、迟报、漏报等情况予以通报。
工作日数余量 · 「两个工作日内」
-/
def check_f87f02e04862_9 := remaining .workday 2
theorem rule_f87f02e04862_9 (used : Nat) :
    (∃ r : Int, check_f87f02e04862_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_f87f02e04862_9 .workday 1, check_f87f02e04862_9 .workday 2, check_f87f02e04862_9 .workday 3, check_f87f02e04862_9 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第十二条　重点管理区实行犬只登记管理制度。犬只取得免疫证明后，养犬人应当在十五日内到公安机关办理犬只登记手续。未经登记，不得养犬。
养犬登记证每年检验一次。
市、县（区）公安机关应当及时向社会公布养犬登记办理场所。
日数余量 · 「十五日内」
-/
def check_15b3136bd09d_12 := remaining .day 15
theorem rule_15b3136bd09d_12 (used : Nat) :
    (∃ r : Int, check_15b3136bd09d_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_15b3136bd09d_12 .day 14, check_15b3136bd09d_12 .day 15, check_15b3136bd09d_12 .day 16, check_15b3136bd09d_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第十五条　重点管理区内，有下列情形之一的，养犬人应当自相关事项发生之日起三十日内，向公安机关申请办理变更登记或者注销登记：
（一）养犬地、养犬人变更；
（二）犬只死亡；
（三）放弃饲养并将犬只送至犬只收容场所；
（四）其他需要办理变更、注销登记的情形。
任一情形 · 「重点管理区内，有下列情形之一的，养犬人应当自相关事项发生之日起三十日内，向公安机关申请办理变更登记或者注销登记：」
-/
def check_15b3136bd09d_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_15b3136bd09d_15 (x1 x2 x3 x4 : Bool) :
    check_15b3136bd09d_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_15b3136bd09d_15, and_assoc]
example : (check_15b3136bd09d_15 false false false false, check_15b3136bd09d_15 false false false true, check_15b3136bd09d_15 true false false false) =
    (false, true, true) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第三十五条　违反本条例第十条第一款规定，超过限养数量的，由公安机关责令限期改正；逾期不改正的，没收其超过限养数量的犬只，每超养一只可并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_15b3136bd09d_35 := inBand 5000 20000
theorem rule_15b3136bd09d_35 (fen : Nat) :
    check_15b3136bd09d_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_15b3136bd09d_35 4999, check_15b3136bd09d_35 5000, check_15b3136bd09d_35 20000, check_15b3136bd09d_35 20001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第三十六条　违反本条例第十一条第一款规定的，由公安机关责令限期改正，每只犬处二百元以上五百元以下罚款；逾期不改正的，没收其犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_15b3136bd09d_36 := inBand 20000 50000
theorem rule_15b3136bd09d_36 (fen : Nat) :
    check_15b3136bd09d_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_15b3136bd09d_36 19999, check_15b3136bd09d_36 20000, check_15b3136bd09d_36 50000, check_15b3136bd09d_36 50001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第三十七条　违反本条例第十二条第一、二款规定，饲养犬只未进行登记或者年检的，由公安机关责令限期改正，每只犬处二百元以上五百元以下罚款；逾期不改正的，没收其犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_15b3136bd09d_37 := inBand 20000 50000
theorem rule_15b3136bd09d_37 (fen : Nat) :
    check_15b3136bd09d_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_15b3136bd09d_37 19999, check_15b3136bd09d_37 20000, check_15b3136bd09d_37 50000, check_15b3136bd09d_37 50001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第三十八条　违反本条例第十七条第一款规定，对饲养的犬只未进行狂犬病免疫接种的,由农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_15b3136bd09d_38 := inBand 100000 500000
theorem rule_15b3136bd09d_38 (fen : Nat) :
    check_15b3136bd09d_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_15b3136bd09d_38 99999, check_15b3136bd09d_38 100000, check_15b3136bd09d_38 500000, check_15b3136bd09d_38 500001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第三十九条　违反本条例第十八条第一款规定，发现犬只染疫、疑似染疫未报告，或者未采取隔离等控制措施的，由农业农村主管部门责令改正，可以处一万元以下罚款；拒不改正的，处一万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_15b3136bd09d_39 := inBand 1000000 5000000
theorem rule_15b3136bd09d_39 (fen : Nat) :
    check_15b3136bd09d_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_15b3136bd09d_39 999999, check_15b3136bd09d_39 1000000, check_15b3136bd09d_39 5000000, check_15b3136bd09d_39 5000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第四十条　违反本条例第二十一条第一项规定，一般管理区内，未对烈性犬拴养或者圈养的，由公安机关责令改正；逾期不改正的，每只犬可处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_15b3136bd09d_40 := inBand 20000 50000
theorem rule_15b3136bd09d_40 (fen : Nat) :
    check_15b3136bd09d_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_15b3136bd09d_40 19999, check_15b3136bd09d_40 20000, check_15b3136bd09d_40 50000, check_15b3136bd09d_40 50001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第四十一条　违反本条例第二十一条第四项规定的，由公安机关处二百元以上五百元以下罚款，并没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_15b3136bd09d_41 := inBand 20000 50000
theorem rule_15b3136bd09d_41 (fen : Nat) :
    check_15b3136bd09d_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_15b3136bd09d_41 19999, check_15b3136bd09d_41 20000, check_15b3136bd09d_41 50000, check_15b3136bd09d_41 50001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第四十二条　违反本条例第二十一条第五项规定，乱弃犬只尸体的，由城市管理执法部门责令改正、采取补救措施、予以清理或者清除，根据情节轻重给予警告，并可对个人处五十元以上二百元以下、对单位处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_15b3136bd09d_42 := inBand 20000 200000
theorem rule_15b3136bd09d_42 (fen : Nat) :
    check_15b3136bd09d_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_15b3136bd09d_42 19999, check_15b3136bd09d_42 20000, check_15b3136bd09d_42 200000, check_15b3136bd09d_42 200001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第四十三条　违反本条例第二十二条规定，携犬进入犬只禁入区域的，由公安机关责令改正，每只犬可处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_15b3136bd09d_43 := inBand 5000 20000
theorem rule_15b3136bd09d_43 (fen : Nat) :
    check_15b3136bd09d_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_15b3136bd09d_43 4999, check_15b3136bd09d_43 5000, check_15b3136bd09d_43 20000, check_15b3136bd09d_43 20001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第四十四条　违反本条例第二十三条第一项规定的，由公安机关责令改正，可处五十元以上五百元以下罚款。拒不改正的，没收犬只。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_15b3136bd09d_44 := inBand 5000 50000
theorem rule_15b3136bd09d_44 (fen : Nat) :
    check_15b3136bd09d_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_15b3136bd09d_44 4999, check_15b3136bd09d_44 5000, check_15b3136bd09d_44 50000, check_15b3136bd09d_44 50001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第四十五条　违反本条例第二十三条第五项规定，犬只随地便溺不予清理的，由城市管理执法部门责令养犬人改正、采取补救措施、予以清理或者清除，根据情节轻重给予警告，并可处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_15b3136bd09d_45 := inBand 5000 10000
theorem rule_15b3136bd09d_45 (fen : Nat) :
    check_15b3136bd09d_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_15b3136bd09d_45 4999, check_15b3136bd09d_45 5000, check_15b3136bd09d_45 10000, check_15b3136bd09d_45 10001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第四十六条　违反本条例第二十四条规定，烈性犬、大型犬因免疫、诊疗需要外出，未带嘴套的或未将其装入犬笼的，由公安机关责令改正，每只犬可处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_15b3136bd09d_46 := inBand 5000 20000
theorem rule_15b3136bd09d_46 (fen : Nat) :
    check_15b3136bd09d_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_15b3136bd09d_46 4999, check_15b3136bd09d_46 5000, check_15b3136bd09d_46 20000, check_15b3136bd09d_46 20001) =
    (false, true, true, false) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第四十七条　违反本条例第二十九条规定的，由城市管理执法部门责令停止违法行为;拒不改正的, 可以暂扣犬只及与经营活动相关的物品,处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_15b3136bd09d_47 := inBand 5000 20000
theorem rule_15b3136bd09d_47 (fen : Nat) :
    check_15b3136bd09d_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_15b3136bd09d_47 4999, check_15b3136bd09d_47 5000, check_15b3136bd09d_47 20000, check_15b3136bd09d_47 20001) =
    (false, true, true, false) := by decide

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文
第二十一条　在周原遗址保护范围内禁止下列行为：
（一）在文物及其保护设施上张贴、攀登、踩踏，损毁周原遗址文物保护单位标志的；
（二）在设有禁止拍摄标志区域内进行拍摄活动的；
（三）擅自取土、修建坟地、堆放垃圾及废弃物的；
（四）运输、倾倒或者存放易燃、易爆、剧毒、腐蚀性、放射性物品的；
（五）刻划、涂污或者以其他方式故意损坏国家保护文物的；
（六）其他可能危害遗址安全、破坏遗址历史风貌或者污染遗址自然环境活动的。
禁止行为 · 「在周原遗址保护范围内禁止下列行为：」
-/
def check_9abb529e6cd5_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9abb529e6cd5_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9abb529e6cd5_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9abb529e6cd5_21, and_assoc]
example : (check_9abb529e6cd5_21 false false false false false false, check_9abb529e6cd5_21 false false false false false true, check_9abb529e6cd5_21 true false false false false false) =
    (false, true, true) := by decide

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文
第二十二条　周原遗址建设控制地带内禁止下列行为：
（一）进行破坏遗址历史风貌建设工程的；
（二）建设污染遗址及其环境设施的；
（三）进行取土等可能影响遗址安全及其环境活动的；
（四）建设歪曲、损害遗址真实性的各类人造景观、景点的；
（五）其他可能影响周原遗址安全及其周边环境的行为。
禁止行为 · 「周原遗址建设控制地带内禁止下列行为：」
-/
def check_9abb529e6cd5_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9abb529e6cd5_22 (x1 x2 x3 x4 x5 : Bool) :
    check_9abb529e6cd5_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9abb529e6cd5_22, and_assoc]
example : (check_9abb529e6cd5_22 false false false false false, check_9abb529e6cd5_22 false false false false true, check_9abb529e6cd5_22 true false false false false) =
    (false, true, true) := by decide

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文
第二十八条　在周原遗址保护范围和建设控制地带内拍摄影视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办单位应当征得周原遗址保护管理机构同意。
市级文物行政主管部门应当对拍摄单位和活动举办单位进行监督。
周原遗址保护管理机构应当自拍摄工作完成或大型活动结束后十个工作日内，将拍摄或者活动举办情况向市级文物行政主管部门报告。
工作日数余量 · 「十个工作日内」
-/
def check_9abb529e6cd5_28 := remaining .workday 10
theorem rule_9abb529e6cd5_28 (used : Nat) :
    (∃ r : Int, check_9abb529e6cd5_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9abb529e6cd5_28 .workday 9, check_9abb529e6cd5_28 .workday 10, check_9abb529e6cd5_28 .workday 11, check_9abb529e6cd5_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文
第三十五条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_9abb529e6cd5_35 := reached 20250301
theorem rule_9abb529e6cd5_35 (d : Nat) (h : check_9abb529e6cd5_35 d) (later : Nat) (le : d ≤ later) :
    check_9abb529e6cd5_35 later := reached_later h le
example : ¬ check_9abb529e6cd5_35 20250228 ∧ check_9abb529e6cd5_35 20250301 := by
  unfold check_9abb529e6cd5_35 reached
  decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文
第七十七条　市人民政府规章有下列情形之一的，依照本条例第七十八条规定的权限予以改变或者撤销：
（一）超越权限的；
（二）违反宪法、法律、行政法规和省市地方性法规、省人民政府规章的；
（三）市人民政府规章的规定被认为不适当，应当予以改变或者撤销的；
（四）违背法定程序的。
任一情形 · 「市人民政府规章有下列情形之一的，依照本条例第七十八条规定的权限予以改变或者撤销：」
-/
def check_b74a5cc24ea3_77 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b74a5cc24ea3_77 (x1 x2 x3 x4 : Bool) :
    check_b74a5cc24ea3_77 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b74a5cc24ea3_77, and_assoc]
example : (check_b74a5cc24ea3_77 false false false false, check_b74a5cc24ea3_77 false false false true, check_b74a5cc24ea3_77 true false false false) =
    (false, true, true) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文
第七十九条　市人民代表大会及其常务委员会应当在地方性法规公布后的五日内，将公布地方性法规的公告、地方性法规文本和有关资料报省人民代表大会常务委员会。
日数余量 · 「五日内」
-/
def check_b74a5cc24ea3_79 := remaining .day 5
theorem rule_b74a5cc24ea3_79 (used : Nat) :
    (∃ r : Int, check_b74a5cc24ea3_79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b74a5cc24ea3_79 .day 4, check_b74a5cc24ea3_79 .day 5, check_b74a5cc24ea3_79 .day 6, check_b74a5cc24ea3_79 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文
第八十条　市人民政府制定的规章应当在公布后的三十日内报国务院备案，并报市人民代表大会常务委员会备案，同时报省人民代表大会常务委员会和省人民政府备案。
日数余量 · 「三十日内」
-/
def check_b74a5cc24ea3_80 := remaining .day 30
theorem rule_b74a5cc24ea3_80 (used : Nat) :
    (∃ r : Int, check_b74a5cc24ea3_80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b74a5cc24ea3_80 .day 29, check_b74a5cc24ea3_80 .day 30, check_b74a5cc24ea3_80 .day 31, check_b74a5cc24ea3_80 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文
第十八条　在公交专用道范围内，不得有下列行为：
（一）违法停车；
（二）九座以下（不含九座）客车在限行时段内通行；
（三）故意损毁、移动、涂改公交专用道设施；
（四）占用公交专用道堆放物料、摆摊设点；
（五）其他违反公交专用道规定的行为。
禁止行为 · 「在公交专用道范围内，不得有下列行为：」
-/
def check_9eb9a0c108b6_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9eb9a0c108b6_18 (x1 x2 x3 x4 x5 : Bool) :
    check_9eb9a0c108b6_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9eb9a0c108b6_18, and_assoc]
example : (check_9eb9a0c108b6_18 false false false false false, check_9eb9a0c108b6_18 false false false false true, check_9eb9a0c108b6_18 true false false false false) =
    (false, true, true) := by decide

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文
第四十六条　城市公共交通企业擅自变更运营线路、停靠站点、运营时间的，由市交通运输主管部门责令改正；拒不改正的，处1万元以上5万元以下的罚款。
城市公共交通企业擅自中断运营服务的，由市交通运输主管部门责令改正；拒不改正的，处5万元以上20万元以下的罚款。
城市公共交通企业因特殊原因变更运营线路、停靠站点、运营时间或者暂时中断运营服务，未按照规定向社会公告并向市交通运输主管部门报告的，由市交通运输主管部门责令改正，可以处1万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_9eb9a0c108b6_46 := inBand 1000000 5000000
theorem rule_9eb9a0c108b6_46 (fen : Nat) :
    check_9eb9a0c108b6_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9eb9a0c108b6_46 999999, check_9eb9a0c108b6_46 1000000, check_9eb9a0c108b6_46 5000000, check_9eb9a0c108b6_46 5000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文
第五十条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_9eb9a0c108b6_50 := reached 20251201
theorem rule_9eb9a0c108b6_50 (d : Nat) (h : check_9eb9a0c108b6_50 d) (later : Nat) (le : d ≤ later) :
    check_9eb9a0c108b6_50 later := reached_later h le
example : ¬ check_9eb9a0c108b6_50 20251130 ∧ check_9eb9a0c108b6_50 20251201 := by
  unfold check_9eb9a0c108b6_50 reached
  decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文
第三十五条　违反本条例第十七条第二款规定，擅自占用、挖掘道路和占用桥涵的，由市容环卫行政主管部门责令停止违法行为，处警告，处二百元以上一千元以下罚款；情节严重的处二千元以上一万元以下罚款；造成重大危害后果的处一万元以上二万元以下罚款。
违反本条例第十七条第三款规定的，由县级以上市政公用行政主管部门责令改正，处以警告，并可处以五百元以上五千元以下的罚款；造成他人人身伤害和财产损失的，应当承担相应的法律责任；对直接负责的主管人员和其他直接责任人员由其所在单位或其主管部门给予行政处分。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_17caea9dfeb5_35 := inBand 20000 100000
theorem rule_17caea9dfeb5_35 (fen : Nat) :
    check_17caea9dfeb5_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_17caea9dfeb5_35 19999, check_17caea9dfeb5_35 20000, check_17caea9dfeb5_35 100000, check_17caea9dfeb5_35 100001) =
    (false, true, true, false) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文
第三十六条　违反本条例第十九条第一款规定的，由市容环卫行政主管部门责令停止违法行为；拒不改正的，可处二十元以上二百元以下罚款。
违反本条例第十九条第二款规定的，由市容环卫行政主管部门责令停止违法行为，并处一百元以上五百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_17caea9dfeb5_36 := inBand 2000 20000
theorem rule_17caea9dfeb5_36 (fen : Nat) :
    check_17caea9dfeb5_36 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_17caea9dfeb5_36 1999, check_17caea9dfeb5_36 2000, check_17caea9dfeb5_36 20000, check_17caea9dfeb5_36 20001) =
    (false, true, true, false) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文
第三十八条　违反本条例第二十二条第一款规定的，由市容环卫行政主管部门责令限期改正；逾期不改正的，可处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_17caea9dfeb5_38 := inBand 300000 3000000
theorem rule_17caea9dfeb5_38 (fen : Nat) :
    check_17caea9dfeb5_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_17caea9dfeb5_38 299999, check_17caea9dfeb5_38 300000, check_17caea9dfeb5_38 3000000, check_17caea9dfeb5_38 3000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文
第四十条　违反本条例第二十四条规定，设置户外广告不符合规划要求或者到期后未拆除的，由户外广告设施行政主管部门责令限期改正，可以并处一千元以上三万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_17caea9dfeb5_40 := inBand 100000 3000000
theorem rule_17caea9dfeb5_40 (fen : Nat) :
    check_17caea9dfeb5_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_17caea9dfeb5_40 99999, check_17caea9dfeb5_40 100000, check_17caea9dfeb5_40 3000000, check_17caea9dfeb5_40 3000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文
第四十一条　违反本条例第三十条规定，张贴、悬挂商业性宣传品的，由市容环卫行政主管部门责令行为人限期清除，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_17caea9dfeb5_41 := inBand 10000 50000
theorem rule_17caea9dfeb5_41 (fen : Nat) :
    check_17caea9dfeb5_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_17caea9dfeb5_41 9999, check_17caea9dfeb5_41 10000, check_17caea9dfeb5_41 50000, check_17caea9dfeb5_41 50001) =
    (false, true, true, false) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文
第四十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_17caea9dfeb5_44 := reached 20240501
theorem rule_17caea9dfeb5_44 (d : Nat) (h : check_17caea9dfeb5_44 d) (later : Nat) (le : d ≤ later) :
    check_17caea9dfeb5_44 later := reached_later h le
example : ¬ check_17caea9dfeb5_44 20240430 ∧ check_17caea9dfeb5_44 20240501 := by
  unfold check_17caea9dfeb5_44 reached
  decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第五十二条　违反本条例第十四条第一款、第二款规定，有下列行为之一的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
（一）未按照规定对所排放的工业废气和有毒有害大气污染物进行监测并保存原始监测记录的；
（二）未按照规定安装、使用大气污染物排放自动监测设备或者未按照规定与生态环境主管部门的监控设备联网，并保证监测设备正常运行的。
违反本条例第十四条第四款规定，单位和个人以侵占、损毁或者擅自移动、改变等方式干扰、破坏生态环境监测设施、设备或者指使干扰、破坏生态环境监测设施、设备的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
违反本条例第十七条第一款规定，未按照规定设置大气污染物排放口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_0af3265117b0_52 := inBand 2000000 10000000
theorem rule_0af3265117b0_52 (fen : Nat) :
    check_0af3265117b0_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0af3265117b0_52 1999999, check_0af3265117b0_52 2000000, check_0af3265117b0_52 10000000, check_0af3265117b0_52 10000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第五十三条　违反本条例第十二条，未依法取得排污许可证排放大气污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留；情节较轻的，处五日以上十日以下拘留。
违反本条例第十五条规定，超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十七条第二款规定，通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放大气污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治，并将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处五日以上十日以下拘留；情节严重的，吊销排污许可证，报经有批准权的地方人民政府批准，责令停业、关闭，并由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_0af3265117b0_53 := inBand 20000000 100000000
theorem rule_0af3265117b0_53 (fen : Nat) :
    check_0af3265117b0_53 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_0af3265117b0_53 19999999, check_0af3265117b0_53 20000000, check_0af3265117b0_53 100000000, check_0af3265117b0_53 100000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第五十四条　违反本条例第二十一条第一款、第二十四条第二款规定，有下列行为之一的，由市、县（区）人民政府能源主管部门责令改正，处十万元以上一百万元以下的罚款；拒不改正的，报经有批准权的人民政府批准，责令停业、关闭。
（一）煤矿未配套建设煤炭洗选设施；
（二）燃煤电厂和其他燃煤单位未配套建设除尘、脱硫、脱硝等装置或者未采取技术改造等其他控制大气污染物排放的措施。
违反本条例第二十一条第二款规定，开采含放射性和砷等有毒有害物质超过规定标准的煤炭的，由市、县（区）人民政府按照国务院规定的权限责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_0af3265117b0_54 := inBand 10000000 100000000
theorem rule_0af3265117b0_54 (fen : Nat) :
    check_0af3265117b0_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_0af3265117b0_54 9999999, check_0af3265117b0_54 10000000, check_0af3265117b0_54 100000000, check_0af3265117b0_54 100000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第五十五条　违反本条例第二十二条第二款、第四十一条第一款规定，有下列行为之一的，由市、县（区）市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款：（一）在禁燃区内销售高污染燃料；（二）生产、销售挥发性有机物含量不符合质量标准或者要求的原辅材料和产品。
任一情形 · 「违反本条例第二十二条第二款、第四十一条第一款规定，有下列行为之一的，由市、县（区）市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款：」
-/
def check_0af3265117b0_55 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0af3265117b0_55 (x1 x2 : Bool) :
    check_0af3265117b0_55 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0af3265117b0_55]
example : (check_0af3265117b0_55 false false, check_0af3265117b0_55 false true, check_0af3265117b0_55 true false) =
    (false, true, true) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第五十七条　违反本条例第二十二条第二款、第二十四条第一款规定，有下列行为之一的，由生态环境主管部门没收燃用高污染燃料的设施，组织拆除燃煤供热锅炉，并处二万元以上二十万元以下的罚款。
在禁燃区内新建、扩建燃用高污染燃料的设施或者未按照规定停止燃用高污染燃料的；
在城市集中供热管网覆盖地区新建、扩建分散燃煤供热锅炉或者未按照规定拆除已建成的不能达标排放的燃煤供热锅炉的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0af3265117b0_57 := inBand 2000000 20000000
theorem rule_0af3265117b0_57 (fen : Nat) :
    check_0af3265117b0_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0af3265117b0_57 1999999, check_0af3265117b0_57 2000000, check_0af3265117b0_57 20000000, check_0af3265117b0_57 20000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第五十九条　违反本条例第三十四条规定，有下列行为之一的，依据监管职责由市、县（区）人民政府住房城乡建设、城管执法等行政主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
（一）施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的；
（二）建筑土方、工程渣土、建筑垃圾未及时清运，或者未采用密闭式防尘网遮盖的；
（三）建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0af3265117b0_59 := inBand 1000000 10000000
theorem rule_0af3265117b0_59 (fen : Nat) :
    check_0af3265117b0_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0af3265117b0_59 999999, check_0af3265117b0_59 1000000, check_0af3265117b0_59 10000000, check_0af3265117b0_59 10000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第六十条　违反本条例第三十七条规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由市、县（区）人民政府公安机关交通管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_0af3265117b0_60 := inBand 200000 2000000
theorem rule_0af3265117b0_60 (fen : Nat) :
    check_0af3265117b0_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0af3265117b0_60 199999, check_0af3265117b0_60 200000, check_0af3265117b0_60 2000000, check_0af3265117b0_60 2000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第六十一条　违反本条例第四十条、第四十一条第三款、第四十二条规定，有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
（一）钢铁、建材、有色金属、石油、化工、制药、矿产开采企业和其他工业生产企业，未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物的排放；
（二）生产和使用产生含挥发性有机物原辅材料和产品，未在密闭空间或者设备中进行并安装、使用污染防治设施或者未采取减少废气排放措施；
（三）储油库、加油站和油罐车等，未按照国家有关规定安装并正常使用油气回收装置。
违反本条例规定，铁路罐车未按照国家规定安装并正常使用油气回收装置的，由生态环境、交通运输、海事管理等部门按照职责分工，依照前款规定予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0af3265117b0_61 := inBand 2000000 20000000
theorem rule_0af3265117b0_61 (fen : Nat) :
    check_0af3265117b0_61 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0af3265117b0_61 1999999, check_0af3265117b0_61 2000000, check_0af3265117b0_61 20000000, check_0af3265117b0_61 20000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第六十二条　违反本条例第四十五条第一款规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由市、县（区）人民政府城管执法行政主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，由市、县（区）人民政府市场监督管理部门责令停业整治。
在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由市、县（区）人民政府城管执法行政主管部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_0af3265117b0_62 := inBand 500000 5000000
theorem rule_0af3265117b0_62 (fen : Nat) :
    check_0af3265117b0_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0af3265117b0_62 499999, check_0af3265117b0_62 500000, check_0af3265117b0_62 5000000, check_0af3265117b0_62 5000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第六十三条　违反本条例第四十五条第三款规定，在市、县（区）人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（区）人民政府城管执法行政主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下的罚款。
罚款区间 · 「五百元以上二万元以下的罚款」
-/
def check_0af3265117b0_63 := inBand 50000 2000000
theorem rule_0af3265117b0_63 (fen : Nat) :
    check_0af3265117b0_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_0af3265117b0_63 49999, check_0af3265117b0_63 50000, check_0af3265117b0_63 2000000, check_0af3265117b0_63 2000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第六十四条　违反本条例第四十六条第一款规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，依据监管职责由市、县（区）人民政府城管执法、生态环境行政主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0af3265117b0_64 := inBand 1000000 10000000
theorem rule_0af3265117b0_64 (fen : Nat) :
    check_0af3265117b0_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0af3265117b0_64 999999, check_0af3265117b0_64 1000000, check_0af3265117b0_64 10000000, check_0af3265117b0_64 10000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第六十五条　违反本条例第四十六条第二款规定，在市、县（区）人民政府禁止燃放的时段和区域内燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_0af3265117b0_65 := inBand 10000 50000
theorem rule_0af3265117b0_65 (fen : Nat) :
    check_0af3265117b0_65 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0af3265117b0_65 9999, check_0af3265117b0_65 10000, check_0af3265117b0_65 50000, check_0af3265117b0_65 50001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第六十八条　违反本条例规定，造成环境污染、生态破坏事故的，除依法承担赔偿责任外，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令限期采取治理措施，适用本条第二款、第三款的规定处以罚款；对直接负责的主管人员和其他直接责任人员可以处上一年度从本企业事业单位取得收入百分之五十以下的罚款；对造成重大或者特别重大环境污染、生态破坏事故的，报经有批准权的人民政府批准，责令停业、关闭。未按照要求采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
对造成一般环境污染、生态破坏事故的，处三十万元以上一百万元以下的罚款；对造成较大环境污染、生态破坏事故的，处一百万元以上二百万元以下的罚款；对造成重大大气环境污染、生态破坏事故的，处二百万元以上一千万元以下的罚款；对造成特别重大环境污染、生态破坏事故的，处一千万元以上二千万元以下的罚款。
发生环境污染、生态破坏事故，情节特别严重、影响特别恶劣的，负有生态环境保护监督管理职责的部门、机构可以按照前款罚款数额的二倍以上五倍以下对负有责任的企业事业单位或者其他生产经营者处以罚款。
罚款区间 · 「三十万元以上一百万元以下的罚款」
-/
def check_0af3265117b0_68 := inBand 30000000 100000000
theorem rule_0af3265117b0_68 (fen : Nat) :
    check_0af3265117b0_68 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 70000000 :=
  offset_iff 30000000 100000000 fen (by decide)
example : (check_0af3265117b0_68 29999999, check_0af3265117b0_68 30000000, check_0af3265117b0_68 100000000, check_0af3265117b0_68 100000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文
第十七条　餐厨废弃物收集、运输单位禁止下列行为：
（一）随意倾倒、遗撒、丢弃餐厨废弃物；
（二）擅自停业、歇业；
（三）将餐厨废弃物交给无餐厨废弃物处置特许经营许可证的单位或者个人；
（四）法律法规规定的其他禁止行为。
禁止行为 · 「餐厨废弃物收集、运输单位禁止下列行为：」
-/
def check_61bfda2ad365_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_61bfda2ad365_17 (x1 x2 x3 x4 : Bool) :
    check_61bfda2ad365_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_61bfda2ad365_17, and_assoc]
example : (check_61bfda2ad365_17 false false false false, check_61bfda2ad365_17 false false false true, check_61bfda2ad365_17 true false false false) =
    (false, true, true) := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文
第二十一条　餐厨废弃物处置单位禁止下列行为：
（一）向食品生产经营者提供餐厨废弃物，或者将餐厨废弃物中提取的油脂作为食用油销售；
（二）将餐厨废弃物作为原料生产食品，或者将餐厨废弃物中提取的油脂作为原料加工食用油；
（三）向养殖企业、个人提供未经无害化处理的餐厨废弃物；
（四）利用未经无害化处理的餐厨废弃物从事畜禽、水产品养殖；
（五）擅自停业、歇业；
（六）法律法规规定的其他禁止行为。
禁止行为 · 「餐厨废弃物处置单位禁止下列行为：」
-/
def check_61bfda2ad365_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_61bfda2ad365_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_61bfda2ad365_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_61bfda2ad365_21, and_assoc]
example : (check_61bfda2ad365_21 false false false false false false, check_61bfda2ad365_21 false false false false false true, check_61bfda2ad365_21 true false false false false false) =
    (false, true, true) := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文
第三十条　市、区城市管理执法主管部门和其他有关管理部门及其工作人员违反本条例，有下列行为之一的，对主管负责人和直接责任人依法给予行政处分：
（一）违反规定的职权和程序，核发餐厨废弃物收集、运输和处置特许经营许可证的；
（二）对餐厨废弃物产生、收集、运输、处置单位和个人违反本条例的行为，不依法查处的；
（三）对餐厨废弃物处置过程中导致或者可能导致环境污染的行为，不及时采取监管措施的；
（四）接到违法行为举报、投诉，不依法查处的；
（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「市、区城市管理执法主管部门和其他有关管理部门及其工作人员违反本条例，有下列行为之一的，对主管负责人和直接责任人依法给予行政处分：」
-/
def check_61bfda2ad365_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_61bfda2ad365_30 (x1 x2 x3 x4 x5 : Bool) :
    check_61bfda2ad365_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_61bfda2ad365_30, and_assoc]
example : (check_61bfda2ad365_30 false false false false false, check_61bfda2ad365_30 false false false false true, check_61bfda2ad365_30 true false false false false) =
    (false, true, true) := by decide

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文
第三十四条　违反本条例第十八条规定，有下列情形之一的，由生态环境主管部门责令停止违法行为，采取治理措施，消除污染，处以罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担，情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）向水体排放油类、酸液、碱液；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（三）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器；
（四）违反国家规定或者标准，向水体排放含热废水或者含病原体的污水；
（五）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物。
有前款第三项、第四项情形之一的，处二万元以上二十万元以下的罚款；有前款第一项、第五项情形之一的，处十万元以上一百万元以下的罚款；有前款第二项情形的，处二十万元以上二百万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5fac70c1f092_34 := inBand 2000000 20000000
theorem rule_5fac70c1f092_34 (fen : Nat) :
    check_5fac70c1f092_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5fac70c1f092_34 1999999, check_5fac70c1f092_34 2000000, check_5fac70c1f092_34 20000000, check_5fac70c1f092_34 20000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文
第三十五条　违反本条例第十九条第一款规定，在饮用水水源保护区内设置排污口的，由市、县（区）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
违反本条例第十九条第二款规定，在饮用水水源保护区内使用农药的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_5fac70c1f092_35 := inBand 10000000 50000000
theorem rule_5fac70c1f092_35 (fen : Nat) :
    check_5fac70c1f092_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5fac70c1f092_35 9999999, check_5fac70c1f092_35 10000000, check_5fac70c1f092_35 50000000, check_5fac70c1f092_35 50000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文
第三十六条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_5fac70c1f092_36 := inBand 10000000 50000000
theorem rule_5fac70c1f092_36 (fen : Nat) :
    check_5fac70c1f092_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5fac70c1f092_36 9999999, check_5fac70c1f092_36 10000000, check_5fac70c1f092_36 50000000, check_5fac70c1f092_36 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
