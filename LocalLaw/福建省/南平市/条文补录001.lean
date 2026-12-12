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

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第四十四条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起三十日内报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起三十日内」
-/
def check_650a97aa7304_44 := remaining .day 30
theorem rule_650a97aa7304_44 (used : Nat) :
    (∃ r : Int, check_650a97aa7304_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_650a97aa7304_44 .day 29, check_650a97aa7304_44 .day 30, check_650a97aa7304_44 .day 31, check_650a97aa7304_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第五十四条　市人民政府制定的规章，应当自公布之日起三十日内，报送市人民代表大会常务委员会备案。
报送备案的规章包括规章文本、起草说明和备案报告，一式十份，并同时附送电子文本。
日数余量 · 「自公布之日起三十日内」
-/
def check_650a97aa7304_54 := remaining .day 30
theorem rule_650a97aa7304_54 (used : Nat) :
    (∃ r : Int, check_650a97aa7304_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_650a97aa7304_54 .day 29, check_650a97aa7304_54 .day 30, check_650a97aa7304_54 .day 31, check_650a97aa7304_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第五十五条　常务委员会法制工作委员会负责备案规章的接收、登记、分送和存档等日常工作。
常务委员会法制工作委员会根据规章的内容，应当在五个工作日内分送有关专门委员会、常务委员会有关工作机构审查，提出意见后，交由常务委员会法制工作委员会进一步研究、论证，必要时，送法制委员会进行审查。
工作日数余量 · 「五个工作日内」
-/
def check_650a97aa7304_55 := remaining .workday 5
theorem rule_650a97aa7304_55 (used : Nat) :
    (∃ r : Int, check_650a97aa7304_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_650a97aa7304_55 .workday 4, check_650a97aa7304_55 .workday 5, check_650a97aa7304_55 .workday 6, check_650a97aa7304_55 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第五十六条　规章有下列情形之一的，常务委员会应当依法予以改变或者撤销：
（一）超越法定权限，没有法律、行政法规、地方性法规的依据，减损公民、法人和其他组织的合法权利，或者增加其义务的；
（二）同法律、行政法规和本省、市地方性法规相抵触的；
（三）规章之间对同一事项的规定不一致，经裁决应当改变或者撤销一方的规定的；
（四）规章的规定与本行政区域客观情况严重相悖的；
（五）违反法定程序的；
（六）其他不适当情形，应当予以改变或者撤销的。
任一情形 · 「规章有下列情形之一的，常务委员会应当依法予以改变或者撤销：」
-/
def check_650a97aa7304_56 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_650a97aa7304_56 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_650a97aa7304_56 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_650a97aa7304_56, and_assoc]
example : (check_650a97aa7304_56 false false false false false false, check_650a97aa7304_56 false false false false false true, check_650a97aa7304_56 true false false false false false) =
    (false, true, true) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第五十八条　有关专门委员会或者常务委员会有关工作机构收到分送的审查要求或者审查建议后，应当在六十日内提出初步审查意见，认为存在本条例第五十六条所列情形之一的，提请法制委员会进行审查；认为不存在本条例第五十六条所列情形之一的，应当作出说明，由常务委员会法制工作委员会告知提出审查要求或者审查建议的国家机关、社会团体、企业事业组织或者公民。
日数余量 · 「六十日内」
-/
def check_650a97aa7304_58 := remaining .day 60
theorem rule_650a97aa7304_58 (used : Nat) :
    (∃ r : Int, check_650a97aa7304_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_650a97aa7304_58 .day 59, check_650a97aa7304_58 .day 60, check_650a97aa7304_58 .day 61, check_650a97aa7304_58 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第六十一条　法制委员会审查认为规章存在本条例第五十六条所列情形之一的，经主任会议决定，向市人民政府发出书面审查意见，提出修改或者废止该规章的建议。
市人民政府收到书面审查意见后，应当在六十日内研究提出是否修改或者废止的意见，书面向法制委员会反馈。
日数余量 · 「六十日内」
-/
def check_650a97aa7304_61 := remaining .day 60
theorem rule_650a97aa7304_61 (used : Nat) :
    (∃ r : Int, check_650a97aa7304_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_650a97aa7304_61 .day 59, check_650a97aa7304_61 .day 60, check_650a97aa7304_61 .day 61, check_650a97aa7304_61 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第六十六条　主任会议根据工作需要，可以决定有关专门委员会、常务委员会有关工作机构组织对法规或法规中有关规定进行立法后评估。
评估报告经主任会议决定，提请常务委员会会议审议。审议意见建议修改、废止地方性法规的，专门委员会、常务委员会工作机构应当组织研究；审议意见建议完善配套制度或者法规实施工作的，有关国家机关应当在六十日内向有关专门委员会、常务委员会有关工作机构反馈处理情况；研究及处理情况应当向主任会议报告。
日数余量 · 「六十日内」
-/
def check_650a97aa7304_66 := remaining .day 60
theorem rule_650a97aa7304_66 (used : Nat) :
    (∃ r : Int, check_650a97aa7304_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_650a97aa7304_66 .day 59, check_650a97aa7304_66 .day 60, check_650a97aa7304_66 .day 61, check_650a97aa7304_66 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文
第三十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_1337f75b0e61_38 := reached 20260101
theorem rule_1337f75b0e61_38 (d : Nat) (h : check_1337f75b0e61_38 d) (later : Nat) (le : d ≤ later) :
    check_1337f75b0e61_38 later := reached_later h le
example : ¬ check_1337f75b0e61_38 20251231 ∧ check_1337f75b0e61_38 20260101 := by
  unfold check_1337f75b0e61_38 reached
  decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文
第三十四条　违反本办法第二十四条规定，停车场经营者未按照规定进行备案，或者提供虚假备案材料的，由城市管理行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c885bab9d078_34 := inBand 100000 500000
theorem rule_c885bab9d078_34 (fen : Nat) :
    check_c885bab9d078_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c885bab9d078_34 99999, check_c885bab9d078_34 100000, check_c885bab9d078_34 500000, check_c885bab9d078_34 500001) =
    (false, true, true, false) := by decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文
第三十五条　违反本办法第二十八条第一、二、三、五项和第三十条第一、二、三项规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反本办法第二十八条第七项和第三十条第五项规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c885bab9d078_35 := inBand 100000 500000
theorem rule_c885bab9d078_35 (fen : Nat) :
    check_c885bab9d078_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c885bab9d078_35 99999, check_c885bab9d078_35 100000, check_c885bab9d078_35 500000, check_c885bab9d078_35 500001) =
    (false, true, true, false) := by decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文
第三十八条　违反本办法第三十一条第一、二、四、五项规定的，由公安机关交通管理部门责令改正，机动车驾驶人不在现场或者虽在现场但拒绝改正的，处以二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_c885bab9d078_38 := inBand 2000 20000
theorem rule_c885bab9d078_38 (fen : Nat) :
    check_c885bab9d078_38 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_c885bab9d078_38 1999, check_c885bab9d078_38 2000, check_c885bab9d078_38 20000, check_c885bab9d078_38 20001) =
    (false, true, true, false) := by decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文
第四十一条　本办法自2021年1月1日起施行。
施行日 · 「本办法自2021年1月1日起施行。」
-/
def check_c885bab9d078_41 := reached 20210101
theorem rule_c885bab9d078_41 (d : Nat) (h : check_c885bab9d078_41 d) (later : Nat) (le : d ≤ later) :
    check_c885bab9d078_41 later := reached_later h le
example : ¬ check_c885bab9d078_41 20201231 ∧ check_c885bab9d078_41 20210101 := by
  unfold check_c885bab9d078_41 reached
  decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文
第十二条　任何单位和个人不得占用城市绿地。因建设或者其他特殊需要临时占用城市绿地的，应当征得城市园林绿化行政主管部门同意，按照有关规定办理临时占用绿地手续。经批准临时占用城市绿地的，占用者应当按照批准的位置、面积和期限占用，并在现场设立告示牌，向社会公示。
临时占用期限不得超过二年。占用期满后，占用者应当按照规定及时清理现场，恢复原状；由城市园林绿化行政主管部门组织进行恢复的，占用者应当承担相应恢复费用。对城市绿地及其设施造成损坏的，占用者应当依法赔偿损失。
因抢险救灾或者处置突发事件等紧急情况需要临时占用绿地的，可以先行占用，并在占用之日起五日内书面报告城市园林绿化行政主管部门。
日数余量 · 「五日内」
-/
def check_fb5617368fec_12 := remaining .day 5
theorem rule_fb5617368fec_12 (used : Nat) :
    (∃ r : Int, check_fb5617368fec_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_fb5617368fec_12 .day 4, check_fb5617368fec_12 .day 5, check_fb5617368fec_12 .day 6, check_fb5617368fec_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文
第十四条　城市绿地范围内禁止下列行为：
（一）损坏树木、花卉、草坪、绿篱和其他植被；
（二）倾倒、堆放、焚烧废弃物，排放污水，填埋、侵占水域；
（三）挖土、采砂、取石，开垦种植，饲养家禽家畜或者其他动物；
（四）违反规定驾驶或者停放车辆、用火、宿营、游泳、垂钓，非法设置营业摊点；
（五）损毁护栏、标识牌、地面铺装等绿地配套设施；
（六）擅自修建建筑物、构筑物或者违反规定进行临时建设；
（七）其他损毁城市绿地及其配套设施的行为。
禁止行为 · 「城市绿地范围内禁止下列行为：」
-/
def check_fb5617368fec_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fb5617368fec_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fb5617368fec_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fb5617368fec_14, and_assoc]
example : (check_fb5617368fec_14 false false false false false false false, check_fb5617368fec_14 false false false false false false true, check_fb5617368fec_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文
第十七条　违反本办法第十一条第三款规定，城市绿地养护责任人未履行养护管理责任，不按照相关规范进行养护的，由城市园林绿化行政主管部门责令限期改正；逾期不改的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_fb5617368fec_17 := inBand 200000 1000000
theorem rule_fb5617368fec_17 (fen : Nat) :
    check_fb5617368fec_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fb5617368fec_17 199999, check_fb5617368fec_17 200000, check_fb5617368fec_17 1000000, check_fb5617368fec_17 1000001) =
    (false, true, true, false) := by decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文
第十八条　违反本办法第十三条规定，由城市园林绿化行政主管部门处罚：
（一）未经批准移植或者非正常修剪树木的，责令停止违法行为，并处五百元以上一千元以下罚款；
（二）未经批准砍伐或者因移植、非正常修剪树木造成死亡的，责令按树木评估价赔偿损失，并处以该评估价的百分之五十罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_fb5617368fec_18 := inBand 50000 100000
theorem rule_fb5617368fec_18 (fen : Nat) :
    check_fb5617368fec_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_fb5617368fec_18 49999, check_fb5617368fec_18 50000, check_fb5617368fec_18 100000, check_fb5617368fec_18 100001) =
    (false, true, true, false) := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第二十四条　禁止下列行为：
（一）擅自占用、拆卸、穿凿、挖掘、堵塞、填埋水库大坝、堤防、护岸、水闸、泵站、排涝管渠等城市防洪排涝工程设施；
（二）擅自在河道和湖泊、水库以及行洪和排涝通道等管理和保护范围内建设和安放妨碍行洪的建筑物、构筑物；
（三）擅自在防洪排涝工程设施管理和保护范围内进行爆破、挖塘、打井、钻探、采砂、采石、取土、倾倒垃圾和渣土等危害防洪排涝工程设施安全的活动；
（四）破坏、侵占、毁损气象、水文、通信、监测设施以及城市防洪排涝备用的器材、物料等；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止下列行为：」
-/
def check_1d6a08926a99_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1d6a08926a99_24 (x1 x2 x3 x4 x5 : Bool) :
    check_1d6a08926a99_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1d6a08926a99_24, and_assoc]
example : (check_1d6a08926a99_24 false false false false false, check_1d6a08926a99_24 false false false false true, check_1d6a08926a99_24 true false false false false) =
    (false, true, true) := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第三十一条　违反本办法规定，有下列行为的，由水行政主管部门和城市排水主管部门等依据职责责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；造成损坏的，依法承担民事责任；违反治安管理处罚法的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：
（一）擅自占用、拆卸、穿凿、挖掘、堵塞、填埋水库大坝、堤防、护岸、水闸、泵站、排涝管渠等城市防洪排涝工程设施的；
（二）擅自在防洪排涝工程设施管理和保护范围内进行爆破、挖塘、打井、钻探、采石、取土、倾倒垃圾和渣土的；
（三）破坏、侵占、毁损气象、水文、通信、监测设施以及城市防洪排涝备用的器材、物料的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1d6a08926a99_31 := inBand 1000000 5000000
theorem rule_1d6a08926a99_31 (fen : Nat) :
    check_1d6a08926a99_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1d6a08926a99_31 999999, check_1d6a08926a99_31 1000000, check_1d6a08926a99_31 5000000, check_1d6a08926a99_31 5000001) =
    (false, true, true, false) := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第三十二条　违反本办法规定，城市防洪排涝工程设施运营维护单位未按规定履行日常监测、巡查、养护和维修责任，由水行政主管部门和城市排水主管部门依据职责责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_1d6a08926a99_32 := inBand 10000000 50000000
theorem rule_1d6a08926a99_32 (fen : Nat) :
    check_1d6a08926a99_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_1d6a08926a99_32 9999999, check_1d6a08926a99_32 10000000, check_1d6a08926a99_32 50000000, check_1d6a08926a99_32 50000001) =
    (false, true, true, false) := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第三十六条　本办法自2024年3月1日起施行。
施行日 · 「本办法自2024年3月1日起施行。」
-/
def check_1d6a08926a99_36 := reached 20240301
theorem rule_1d6a08926a99_36 (d : Nat) (h : check_1d6a08926a99_36 d) (later : Nat) (le : d ≤ later) :
    check_1d6a08926a99_36 later := reached_later h le
example : ¬ check_1d6a08926a99_36 20240229 ∧ check_1d6a08926a99_36 20240301 := by
  unfold check_1d6a08926a99_36 reached
  decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文
第二十五条　公民应当自觉维护城市环境卫生，不得有下列行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮核、纸屑、烟蒂、饮料罐、玻璃瓶（渣）、包装袋（盒）等废弃物；
（三）从建筑物高处和行驶中的机动车辆内向外抛掷物品；
（四）随地倾倒垃圾、污水、污油、粪便等废弃物；
（五）乱丢电池、荧光灯管、电子显示屏等含有毒有害物质的废弃物；
（六）在露天场所焚烧生活垃圾以及其他废弃物；
（七）其他影响环境卫生的行为。
禁止行为 · 「公民应当自觉维护城市环境卫生，不得有下列行为：」
-/
def check_0d5594b6f57e_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0d5594b6f57e_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0d5594b6f57e_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0d5594b6f57e_25, and_assoc]
example : (check_0d5594b6f57e_25 false false false false false false false, check_0d5594b6f57e_25 false false false false false false true, check_0d5594b6f57e_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文
第三十七条　违反本办法市容管理规定的，按照下列规定予以处罚：
（一）违反本办法第十四条规定的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款；
（二）违反本办法第十五条规定的，责令改正，处一百元以上一千元以下罚款；
（三）违反本办法第十六条规定的，责令限期改正；逾期未改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款；
（四）违反本办法第十七条第二款、第十八条第二款规定的，责令限期改正；逾期未改正的，对个人处二百元以上一千元以下罚款，对单位处五百元以上二千元以下罚款；
（五）违反本办法第十九条第三款规定的，责令限期改正；逾期未改正的，处二千元以上一万元以下罚款；
（六）违反本办法第二十条、第二十一条规定的，责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款；
（七）违反本办法第二十二条第一款规定的，依据《中华人民共和国道路交通安全法》有关规定处罚；
（八）违反本办法第二十三条第一款规定的，责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶；
（九）违反本办法第二十四条第二款规定的，责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_0d5594b6f57e_37 := inBand 10000 100000
theorem rule_0d5594b6f57e_37 (fen : Nat) :
    check_0d5594b6f57e_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_0d5594b6f57e_37 9999, check_0d5594b6f57e_37 10000, check_0d5594b6f57e_37 100000, check_0d5594b6f57e_37 100001) =
    (false, true, true, false) := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文
第三十八条　违反本办法环境卫生管理规定的，按照下列规定予以处罚：
（一）违反本办法第二十五条第一项、第二项、第四项、第五项、第六项规定的，处五十元以上二百元以下罚款；
（二）违反本办法第二十六条规定的，予以警告，责令限期改正；逾期未改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款；
（三）违反本办法第二十七条第二款规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款；
（四）违反本办法第二十八条第一款、第二款规定的，责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治；
（五）违反本办法第二十八条第三款规定的，责令改正；拒不改正的，处五千元以上五万元以下罚款；
（六）违反本办法第二十八条第四款规定的，责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款；
（七）违反本办法第二十八条第五款规定的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款；
（八）违反本办法第三十一条第一款第一项、第二项规定的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治；
（九）违反本办法第三十一条第一款第三项、第二款规定的，责令改正，没收违法所得，并对工程施工单位处十万元以上一百万元以下的罚款；
（十）违反本办法第三十四条规定，从事生活垃圾经营性清扫、收集、运输的企业，擅自停业、歇业的，责令改正，并处一万元以上三万元以下罚款；从事生活垃圾、餐厨垃圾经营性处置的企业，擅自停业、歇业的，责令改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_0d5594b6f57e_38 := inBand 50000 200000
theorem rule_0d5594b6f57e_38 (fen : Nat) :
    check_0d5594b6f57e_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0d5594b6f57e_38 49999, check_0d5594b6f57e_38 50000, check_0d5594b6f57e_38 200000, check_0d5594b6f57e_38 200001) =
    (false, true, true, false) := by decide

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文
第十九条　禁止任何单位和个人实施下列行为：
（一）擅自迁移、拆除廊桥及其附属物；
（二）以刻划、涂污等方式故意损坏廊桥及其附属物；
（三）在廊桥上安装、铺设与保护无关的设备、管线等；
（四）在廊桥上焚烧祭祀品、燃放烟花爆竹等使用明火的行为；
（五）损毁或者擅自移动、涂改、拆除廊桥保护标志、界桩界标；
（六）其他危害廊桥及其附属物的行为。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_9abaa1212eef_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9abaa1212eef_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9abaa1212eef_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9abaa1212eef_19, and_assoc]
example : (check_9abaa1212eef_19 false false false false false false, check_9abaa1212eef_19 false false false false false true, check_9abaa1212eef_19 true false false false false false) =
    (false, true, true) := by decide

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文
第二十三条　违反本办法第十九条规定，按照下列规定予以处罚：
（一）擅自迁移、拆除廊桥及其附属物，由文化和旅游主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任；
（二）以刻划、涂污等方式故意损坏廊桥及其附属物，由公安机关处警告或者二百元以上五百元以下罚款；
（三）在廊桥上安装、铺设与保护无关的设备、管线等，由文化和旅游主管部门责令停止违法行为，限期拆除或者恢复原状，对单位并处一万元以上五万元以下的罚款，对个人并处二千元以上一万元以下的罚款；
（四）在廊桥上燃放烟花爆竹，由公安部门责令停止违法行为，处一百元以上五百元以下罚款；在廊桥上焚烧祭祀品等其他使用明火行为，由公安部门责令停止违法行为，处警告或者五百元以下罚款；
（五）损毁或者擅自移动、涂改、拆除廊桥保护标志、界桩界标，由文化和旅游主管部门责令限期恢复原状，给予警告；逾期不恢复原状的，对单位处一千元以上五千元以下的罚款，对个人处五百元以上一千元以下的罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9abaa1212eef_23 := inBand 5000000 10000000
theorem rule_9abaa1212eef_23 (fen : Nat) :
    check_9abaa1212eef_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9abaa1212eef_23 4999999, check_9abaa1212eef_23 5000000, check_9abaa1212eef_23 10000000, check_9abaa1212eef_23 10000001) =
    (false, true, true, false) := by decide

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文
第二十八条　在历史文化名城保护范围内禁止进行下列行为：
（一）开山、采石、采砂、开矿、毁林开荒等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、古树名木、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库、码头等；
（四）修建损害传统格局和历史风貌的建筑物、构筑物和其他设施；
（五）设置破坏或者影响风貌的广告、标牌、招贴；
（六）随处倾倒垃圾、排放污水、油烟等污染环境的；
（七）损毁非物质文化遗产组成部分的实物和场所；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在历史文化名城保护范围内禁止进行下列行为：」
-/
def check_9db674fea313_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9db674fea313_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9db674fea313_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9db674fea313_28, and_assoc]
example : (check_9db674fea313_28 false false false false false false false false, check_9db674fea313_28 false false false false false false false true, check_9db674fea313_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文
第三十六条　禁止任何单位或者个人进行下列行为：
（一）在历史建筑上刻划、涂污；
（二）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
（三）擅自拆卸、转让历史建筑的构件；
（四）擅自对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质；
（五）擅自改变历史建筑原有的高度、体量、外观形象及色彩；
（六）擅自迁移、拆除历史建筑；
（七）其他损坏历史建筑的行为。
禁止行为 · 「禁止任何单位或者个人进行下列行为：」
-/
def check_9db674fea313_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9db674fea313_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9db674fea313_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9db674fea313_36, and_assoc]
example : (check_9db674fea313_36 false false false false false false false, check_9db674fea313_36 false false false false false false true, check_9db674fea313_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文
第四十四条　违反本条例第十二条规定，擅自设置、移动、涂改或者损毁历史文化名城保护对象的保护标志的，由建瓯市城市管理部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9db674fea313_44 := inBand 1000000 5000000
theorem rule_9db674fea313_44 (fen : Nat) :
    check_9db674fea313_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9db674fea313_44 999999, check_9db674fea313_44 1000000, check_9db674fea313_44 5000000, check_9db674fea313_44 5000001) =
    (false, true, true, false) := by decide

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文
第四十五条　违反本条例第十九条第二款规定，破坏保护规划确定的历史街巷走向、尺度和传统界面特征的，由建瓯市城市管理部门责令限期恢复原状；造成严重后果的，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9db674fea313_45 := inBand 5000000 10000000
theorem rule_9db674fea313_45 (fen : Nat) :
    check_9db674fea313_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9db674fea313_45 4999999, check_9db674fea313_45 5000000, check_9db674fea313_45 10000000, check_9db674fea313_45 10000001) =
    (false, true, true, false) := by decide

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文
第四十六条　违反本条例第三十条第一款规定，历史建筑保护责任人未按照历史建筑保护图则和修缮技术规范的要求对其进行维护、修缮和使用，由建瓯市城市管理部门责令停止违法行为、限期恢复原状；造成严重后果的，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9db674fea313_46 := inBand 5000000 10000000
theorem rule_9db674fea313_46 (fen : Nat) :
    check_9db674fea313_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9db674fea313_46 4999999, check_9db674fea313_46 5000000, check_9db674fea313_46 10000000, check_9db674fea313_46 10000001) =
    (false, true, true, false) := by decide

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文
第四十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_9db674fea313_48 := reached 20260101
theorem rule_9db674fea313_48 (d : Nat) (h : check_9db674fea313_48 d) (later : Nat) (le : d ≤ later) :
    check_9db674fea313_48 later := reached_later h le
example : ¬ check_9db674fea313_48 20251231 ∧ check_9db674fea313_48 20260101 := by
  unfold check_9db674fea313_48 reached
  decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第十三条　有下列情形之一的，不得设置户外广告设施：
（一）利用交通安全设施、交通标志；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志、无障碍设施使用；
（三）国家机关、文化教育场所、文物保护单位、名胜风景点及其建筑控制地带；
（四）妨碍生产或者人民生活，损害市容市貌；
（五）利用违法建筑物、构筑物和其他设施，以及危险建筑物、构筑物和其他设施；
（六）破坏城市容貌和建筑风貌，影响建筑物采光、通风和消防救援等功能；
（七）利用行道树或者损毁城市公共绿地；
（八）法律、法规和有关强制性标准禁止的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_2d0f699c5cce_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2d0f699c5cce_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2d0f699c5cce_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2d0f699c5cce_13, and_assoc]
example : (check_2d0f699c5cce_13 false false false false false false false false, check_2d0f699c5cce_13 false false false false false false false true, check_2d0f699c5cce_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第十七条　设置大型户外广告设施，应当征得城市管理行政主管部门同意后，按照有关规定办理审批手续。大型户外广告设施应当按照许可的位置、形式、规格、效果图等要求设置，不得擅自变更。确需变更的，应当按原审批程序办理变更手续。
申请大型户外广告设施设置许可的，应当向城市管理行政主管部门提交以下材料：
（一）申请表；
（二）营业执照或者其他证明主体资格合法的文件；
（三）户外广告载体使用权证明文件和载体位置关系图；
（四）户外广告设施设计图及效果图；
（五）户外广告设施制作说明及安全维护措施；
（六）利用公共资源的，还应当提交中标通知书或者拍卖成交确认书；
（七）法律、法规规定的其他材料。
城市管理行政主管部门应当对申请人提供的材料进行审查。材料齐全、符合许可条件的，城市管理行政主管部门应当自申请办理的三个工作日内作出准予行政许可的决定。
许可期满不再设置的，设置人应当在期满后二十日内拆除，并将载体恢复原状。
日数余量 · 「二十日内」
-/
def check_2d0f699c5cce_17 := remaining .day 20
theorem rule_2d0f699c5cce_17 (used : Nat) :
    (∃ r : Int, check_2d0f699c5cce_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_2d0f699c5cce_17 .day 19, check_2d0f699c5cce_17 .day 20, check_2d0f699c5cce_17 .day 21, check_2d0f699c5cce_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第十九条　设置非大型户外广告设施和招牌的，应当在设置之日起十个工作日内，持备案表、设置后的整体效果图等材料向城市管理行政主管部门办理备案手续。
城市管理行政主管部门应当对备案材料进行核实，必要时可以组织现场勘验。
工作日数余量 · 「十个工作日内」
-/
def check_2d0f699c5cce_19 := remaining .workday 10
theorem rule_2d0f699c5cce_19 (used : Nat) :
    (∃ r : Int, check_2d0f699c5cce_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2d0f699c5cce_19 .workday 9, check_2d0f699c5cce_19 .workday 10, check_2d0f699c5cce_19 .workday 11, check_2d0f699c5cce_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第二十六条　大型户外广告设施设置满二年的，设置人应当每年委托专业机构对户外广告设施进行安全检测。经安全检测不合格的，设置人应当立即整修或者拆除。
大型户外广告设施设置人，在对户外广告设施进行安全检测后，应当于安全检测报告出具之日起十日内向城市管理行政主管部门备案。
日数余量 · 「十日内」
-/
def check_2d0f699c5cce_26 := remaining .day 10
theorem rule_2d0f699c5cce_26 (used : Nat) :
    (∃ r : Int, check_2d0f699c5cce_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2d0f699c5cce_26 .day 9, check_2d0f699c5cce_26 .day 10, check_2d0f699c5cce_26 .day 11, check_2d0f699c5cce_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第二十八条　设置人搬迁、注销的，应当在五日内自行拆除原设置的招牌，恢复附着物原状。
设置人未履行前款义务且下落不明的，由招牌附着的建筑物、构筑物或者其他设施的所有人或者管理人代为履行。
日数余量 · 「五日内」
-/
def check_2d0f699c5cce_28 := remaining .day 5
theorem rule_2d0f699c5cce_28 (used : Nat) :
    (∃ r : Int, check_2d0f699c5cce_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_2d0f699c5cce_28 .day 4, check_2d0f699c5cce_28 .day 5, check_2d0f699c5cce_28 .day 6, check_2d0f699c5cce_28 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第三十三条　违反本办法第十三条、第十四条、第十七条第四款、第十八条第三款、第二十五条、第二十六条规定的，由城市管理行政主管部门责令限期改正或者拆除；逾期不改正或者拆除的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_2d0f699c5cce_33 := inBand 200000 1000000
theorem rule_2d0f699c5cce_33 (fen : Nat) :
    check_2d0f699c5cce_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2d0f699c5cce_33 199999, check_2d0f699c5cce_33 200000, check_2d0f699c5cce_33 1000000, check_2d0f699c5cce_33 1000001) =
    (false, true, true, false) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第三十四条　违反本办法第十五条、第十九条、第二十七条、第二十八条、第三十一条第一款规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_2d0f699c5cce_34 := inBand 50000 200000
theorem rule_2d0f699c5cce_34 (fen : Nat) :
    check_2d0f699c5cce_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2d0f699c5cce_34 49999, check_2d0f699c5cce_34 50000, check_2d0f699c5cce_34 200000, check_2d0f699c5cce_34 200001) =
    (false, true, true, false) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第三十五条　违反本办法第十七条第一款、第十八条第一款规定的，由城市管理行政主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施；逾期不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_2d0f699c5cce_35 := inBand 500000 2000000
theorem rule_2d0f699c5cce_35 (fen : Nat) :
    check_2d0f699c5cce_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2d0f699c5cce_35 499999, check_2d0f699c5cce_35 500000, check_2d0f699c5cce_35 2000000, check_2d0f699c5cce_35 2000001) =
    (false, true, true, false) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第三十六条　违反本办法第二十四条规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_2d0f699c5cce_36 := inBand 200000 500000
theorem rule_2d0f699c5cce_36 (fen : Nat) :
    check_2d0f699c5cce_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_2d0f699c5cce_36 199999, check_2d0f699c5cce_36 200000, check_2d0f699c5cce_36 500000, check_2d0f699c5cce_36 500001) =
    (false, true, true, false) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第三十八条　本办法自2021年6月1日起施行。
施行日 · 「本办法自2021年6月1日起施行。」
-/
def check_2d0f699c5cce_38 := reached 20210601
theorem rule_2d0f699c5cce_38 (d : Nat) (h : check_2d0f699c5cce_38 d) (later : Nat) (le : d ≤ later) :
    check_2d0f699c5cce_38 later := reached_later h le
example : ¬ check_2d0f699c5cce_38 20210531 ∧ check_2d0f699c5cce_38 20210601 := by
  unfold check_2d0f699c5cce_38 reached
  decide

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文
第四十三条　违反本条例规定，公共场所经营管理单位、物业服务企业或者其他管理人有下列情形之一的，由城市管理行政主管部门责令改正，拒不改正的，处二百元以上一千元以下罚款：
（一）在不文明行为发生前未进行宣传和警示并采取必要的安全保障措施；
（二）对发生的不文明行为未及时予以劝阻、制止；
（三）对拒不改正的不文明行为未及时向有关行政执法部门报告，或者不配合协助取证。
任一情形 · 「违反本条例规定，公共场所经营管理单位、物业服务企业或者其他管理人有下列情形之一的，由城市管理行政主管部门责令改正，拒不改正的，处二百元以上一千元以下罚款：」
-/
def check_f5323bec3bc2_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f5323bec3bc2_43 (x1 x2 x3 : Bool) :
    check_f5323bec3bc2_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f5323bec3bc2_43, and_assoc]
example : (check_f5323bec3bc2_43 false false false, check_f5323bec3bc2_43 false false true, check_f5323bec3bc2_43 true false false) =
    (false, true, true) := by decide

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文
第四十七条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_f5323bec3bc2_47 := reached 20220601
theorem rule_f5323bec3bc2_47 (d : Nat) (h : check_f5323bec3bc2_47 d) (later : Nat) (le : d ≤ later) :
    check_f5323bec3bc2_47 later := reached_later h le
example : ¬ check_f5323bec3bc2_47 20220531 ∧ check_f5323bec3bc2_47 20220601 := by
  unfold check_f5323bec3bc2_47 reached
  decide

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文
第十五条　县级文化文物主管部门应当在朱子文化遗存保护名录公布之日起九十日内，完成对已公布的不可移动朱子文化遗存保护标志的设置。保护标志的样式由市级文化文物主管部门根据有关规定统一制定。
任何单位、组织和个人不得擅自设置、移动、涂改或者损毁保护标志。
日数余量 · 「九十日内」
-/
def check_e2baa7a7ae66_15 := remaining .day 90
theorem rule_e2baa7a7ae66_15 (used : Nat) :
    (∃ r : Int, check_e2baa7a7ae66_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_e2baa7a7ae66_15 .day 89, check_e2baa7a7ae66_15 .day 90, check_e2baa7a7ae66_15 .day 91, check_e2baa7a7ae66_15 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文
第三十四条　违反本条例规定，擅自设置、移动、损毁朱子文化遗存保护标志、保护设施，或者在保护标志、保护设施上张贴、刻划的，由所在地县级文化文物主管部门给予警告，责令限期改正、按价赔偿；拒不改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e2baa7a7ae66_34 := inBand 20000 100000
theorem rule_e2baa7a7ae66_34 (fen : Nat) :
    check_e2baa7a7ae66_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e2baa7a7ae66_34 19999, check_e2baa7a7ae66_34 20000, check_e2baa7a7ae66_34 100000, check_e2baa7a7ae66_34 100001) =
    (false, true, true, false) := by decide

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文
第三十七条　本条例自2017年9月1日起施行。
施行日 · 「本条例自2017年9月1日起施行。」
-/
def check_e2baa7a7ae66_37 := reached 20170901
theorem rule_e2baa7a7ae66_37 (d : Nat) (h : check_e2baa7a7ae66_37 d) (later : Nat) (le : d ≤ later) :
    check_e2baa7a7ae66_37 later := reached_later h le
example : ¬ check_e2baa7a7ae66_37 20170831 ∧ check_e2baa7a7ae66_37 20170901 := by
  unfold check_e2baa7a7ae66_37 reached
  decide

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文
第九条　在河岸生态地范围内，禁止下列行为：
（一）擅自建设与防洪、水文、交通、园林景观以及取水、排水、排污等公共管网、管廊、管沟无关的设施；
（二）擅自调整河道水系，或者填堵、缩减原有河道沟汊、湖塘；
（三）擅自开采矿产资源，进行打井、钻探、爆破、挖筑池塘、采石、取土等危害堤防安全的活动；
（四）损毁植物保护带；
（五）建设畜禽养殖场、养殖小区；
（六）擅自倾倒、堆放、丢弃或者遗撒固体废物；
（七）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（八）法律、法规规定的其他禁止行为。
禁止行为 · 「在河岸生态地范围内，禁止下列行为：」
-/
def check_bbaf48241c89_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_bbaf48241c89_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_bbaf48241c89_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_bbaf48241c89_9, and_assoc]
example : (check_bbaf48241c89_9 false false false false false false false false, check_bbaf48241c89_9 false false false false false false false true, check_bbaf48241c89_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文
第二十条　本规定自2019年1月1日起施行。
施行日 · 「本规定自2019年1月1日起施行。」
-/
def check_bbaf48241c89_20 := reached 20190101
theorem rule_bbaf48241c89_20 (d : Nat) (h : check_bbaf48241c89_20 d) (later : Nat) (le : d ≤ later) :
    check_bbaf48241c89_20 later := reached_later h le
example : ¬ check_bbaf48241c89_20 20181231 ∧ check_bbaf48241c89_20 20190101 := by
  unfold check_bbaf48241c89_20 reached
  decide

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文
第二十七条　禁止下列危害海绵城市设施的行为：
（一）向海绵城市设施倾倒垃圾、渣土、施工泥浆、油脂、粪便等易堵塞物；
（二）向海绵城市设施倾倒排放易燃易爆、腐蚀性气体液体、烹饪油烟、泔水及其他有害污染物质；
（三）偷盗、损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
（四）其他危害海绵城市设施的行为。
禁止行为 · 「禁止下列危害海绵城市设施的行为：」
-/
def check_fe51e9f285c0_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fe51e9f285c0_27 (x1 x2 x3 x4 : Bool) :
    check_fe51e9f285c0_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fe51e9f285c0_27, and_assoc]
example : (check_fe51e9f285c0_27 false false false false, check_fe51e9f285c0_27 false false false true, check_fe51e9f285c0_27 true false false false) =
    (false, true, true) := by decide

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文
第三十四条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_fe51e9f285c0_34 := reached 20230501
theorem rule_fe51e9f285c0_34 (d : Nat) (h : check_fe51e9f285c0_34 d) (later : Nat) (le : d ≤ later) :
    check_fe51e9f285c0_34 later := reached_later h le
example : ¬ check_fe51e9f285c0_34 20230430 ∧ check_fe51e9f285c0_34 20230501 := by
  unfold check_fe51e9f285c0_34 reached
  decide

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文
第三十三条　违反本条例第十八条第一款第（一）项规定的，由所在地的县级文物行政主管部门责令改正，情节严重的，处五万元以上二十万元以下的罚款。
违反本条例第十八条第一款第（二）项、第（三）项规定的，由有关行政机关依照各自职责，依法给予行政处罚。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_d39b0398f916_33 := inBand 5000000 20000000
theorem rule_d39b0398f916_33 (fen : Nat) :
    check_d39b0398f916_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d39b0398f916_33 4999999, check_d39b0398f916_33 5000000, check_d39b0398f916_33 20000000, check_d39b0398f916_33 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
