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

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文
第二十七条　违反本条例规定，向河流、湖泊、水库、溪流、河塘、沟渠、道路等直接排放粪便、污水以及丢弃畜禽尸体的，由县级以上人民政府生态环境主管部门责令改正；拒不改正的，对个人处一百元以上五百元以下的罚款，对单位处五百元以上五千元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_a2992bc77491_27 := inBand 10000 50000
theorem rule_a2992bc77491_27 (fen : Nat) :
    check_a2992bc77491_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_a2992bc77491_27 9999, check_a2992bc77491_27 10000, check_a2992bc77491_27 50000, check_a2992bc77491_27 50001) =
    (false, true, true, false) := by decide

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文
第二十八条　违反本条例规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物的，由县级以上人民政府生态环境主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由县级以上人民政府环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_a2992bc77491_28 := inBand 10000000 100000000
theorem rule_a2992bc77491_28 (fen : Nat) :
    check_a2992bc77491_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a2992bc77491_28 9999999, check_a2992bc77491_28 10000000, check_a2992bc77491_28 100000000, check_a2992bc77491_28 100000001) =
    (false, true, true, false) := by decide

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文
第三十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_ec73b1adfc24_32 := reached 20260101
theorem rule_ec73b1adfc24_32 (d : Nat) (h : check_ec73b1adfc24_32 d) (later : Nat) (le : d ≤ later) :
    check_ec73b1adfc24_32 later := reached_later h le
example : ¬ check_ec73b1adfc24_32 20251231 ∧ check_ec73b1adfc24_32 20260101 := by
  unfold check_ec73b1adfc24_32 reached
  decide

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文
第二十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_00e1b4ab477f_28 := reached 20250101
theorem rule_00e1b4ab477f_28 (d : Nat) (h : check_00e1b4ab477f_28 d) (later : Nat) (le : d ≤ later) :
    check_00e1b4ab477f_28 later := reached_later h le
example : ¬ check_00e1b4ab477f_28 20241231 ∧ check_00e1b4ab477f_28 20250101 := by
  unfold check_00e1b4ab477f_28 reached
  decide

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文
第二十二条　热源单位或者供热单位有本条例第二十条第一项、第二项行为的，由供热行政主管部门给予警告，责令限期改正；逾期不改正的，处以3万元以上5万元以下罚款。
热源单位或者供热单位有本条例第二十条第三项、第四项行为的，由供热行政主管部门给予警告，责令限期改正；逾期不改正的，处以5万元以上10万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_16409ff17925_22 := inBand 3000000 5000000
theorem rule_16409ff17925_22 (fen : Nat) :
    check_16409ff17925_22 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_16409ff17925_22 2999999, check_16409ff17925_22 3000000, check_16409ff17925_22 5000000, check_16409ff17925_22 5000001) =
    (false, true, true, false) := by decide

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文
第二十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_16409ff17925_25 := reached 20230101
theorem rule_16409ff17925_25 (d : Nat) (h : check_16409ff17925_25 d) (later : Nat) (le : d ≤ later) :
    check_16409ff17925_25 later := reached_later h le
example : ¬ check_16409ff17925_25 20221231 ∧ check_16409ff17925_25 20230101 := by
  unfold check_16409ff17925_25 reached
  decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文
第六十一条　市人民政府在权限范围内制定的政府规章，应当自公布之日起三十日内，报送常务委员会备案。报送备案的规章包括备案报告、规章文本和说明。
日数余量 · 「自公布之日起三十日内」
-/
def check_637dda4ef60e_61 := remaining .day 30
theorem rule_637dda4ef60e_61 (used : Nat) :
    (∃ r : Int, check_637dda4ef60e_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_637dda4ef60e_61 .day 29, check_637dda4ef60e_61 .day 30, check_637dda4ef60e_61 .day 31, check_637dda4ef60e_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文
第六十四条　市人民政府制定的规章有下列情形之一的，常务委员会有权予以撤销：
（一）超越权限的；
（二）同上位法相抵触的；
（三）没有上位法依据，设定减损公民、法人和其他组织权利或者增加其义务的规范的；
（四）规章的规定被认为不适当，应当予以撤销的；
（五）违背法定程序的。
任一情形 · 「市人民政府制定的规章有下列情形之一的，常务委员会有权予以撤销：」
-/
def check_637dda4ef60e_64 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_637dda4ef60e_64 (x1 x2 x3 x4 x5 : Bool) :
    check_637dda4ef60e_64 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_637dda4ef60e_64, and_assoc]
example : (check_637dda4ef60e_64 false false false false false, check_637dda4ef60e_64 false false false false true, check_637dda4ef60e_64 true false false false false) =
    (false, true, true) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文
第四十四条　任何单位和个人有权向县级以上人民政府管理城乡规划工作的部门或者其他有关部门举报、控告违法建设行为，受理部门接到举报或者控告后应当在10日内将处理情况反馈举报人或者控告人。
接受举报、控告的有关部门，应当为举报人、控告人保密。
日数余量 · 「10日内」
-/
def check_2022ca70e534_44 := remaining .day 10
theorem rule_2022ca70e534_44 (used : Nat) :
    (∃ r : Int, check_2022ca70e534_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2022ca70e534_44 .day 9, check_2022ca70e534_44 .day 10, check_2022ca70e534_44 .day 11, check_2022ca70e534_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文
第四十八条　建设工程未经验线，或者验线不合格擅自开工的，由县级以上人民政府管理城乡规划工作的部门责令停止建设，限期改正；逾期不改正的，由县级以上人民政府管理城乡规划工作的部门对建设单位处以1万元以上5万元以下罚款，对个人处以2000元以上1万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2022ca70e534_48 := inBand 1000000 5000000
theorem rule_2022ca70e534_48 (fen : Nat) :
    check_2022ca70e534_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2022ca70e534_48 999999, check_2022ca70e534_48 1000000, check_2022ca70e534_48 5000000, check_2022ca70e534_48 5000001) =
    (false, true, true, false) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文
第四十九条　供水、供电等生产经营企业为正在实施的违法建设行为提供相关服务的，由县级以上人民政府管理城乡规划工作的部门责令限期改正，没收违法所得；逾期不改正的，处以2万元以上20万元以下罚款。
其他组织或者个人为正在实施的违法建设行为提供水、电等相关服务的，由县级以上人民政府管理城乡规划工作的部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处以2000元以上1万元以下罚款。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_2022ca70e534_49 := inBand 2000000 20000000
theorem rule_2022ca70e534_49 (fen : Nat) :
    check_2022ca70e534_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2022ca70e534_49 1999999, check_2022ca70e534_49 2000000, check_2022ca70e534_49 20000000, check_2022ca70e534_49 20000001) =
    (false, true, true, false) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文
第五十一条　建筑物、构筑物所有权人、使用权人未经批准改变规划许可使用性质的，由县级以上人民政府管理城乡规划工作的部门责令限期改正；逾期不改正的，自逾期之日起按照每日每平方米处以5元以上20元以下罚款。
罚款区间 · 「5元以上20元以下罚款」
-/
def check_2022ca70e534_51 := inBand 500 2000
theorem rule_2022ca70e534_51 (fen : Nat) :
    check_2022ca70e534_51 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 1500 :=
  offset_iff 500 2000 fen (by decide)
example : (check_2022ca70e534_51 499, check_2022ca70e534_51 500, check_2022ca70e534_51 2000, check_2022ca70e534_51 2001) =
    (false, true, true, false) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文
第五十四条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_2022ca70e534_54 := reached 20190701
theorem rule_2022ca70e534_54 (d : Nat) (h : check_2022ca70e534_54 d) (later : Nat) (le : d ≤ later) :
    check_2022ca70e534_54 later := reached_later h le
example : ¬ check_2022ca70e534_54 20190630 ∧ check_2022ca70e534_54 20190701 := by
  unfold check_2022ca70e534_54 reached
  decide

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文
第二十三条　城市公园和广场内禁止下列行为：
（一）种植农作物、放养家禽家畜；
（二）倾倒垃圾、粪便、污水等废弃物；
（三）堆放物料、搭建建筑物、构筑物或者其他设施；
（四）擅自设摊经营、兜售物品；
（五）攀折树枝、采摘花果、践踏损坏花草树木；
（六）其他违反法律、法规规定的行为。
禁止行为 · 「城市公园和广场内禁止下列行为：」
-/
def check_04dc8b47d38f_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_04dc8b47d38f_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_04dc8b47d38f_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_04dc8b47d38f_23, and_assoc]
example : (check_04dc8b47d38f_23 false false false false false false, check_04dc8b47d38f_23 false false false false false true, check_04dc8b47d38f_23 true false false false false false) =
    (false, true, true) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第三十条　禁止下列破坏城市园林绿化及其绿化设施的行为：
（一）在树木上刻画、钉钉、剥皮挖根、捆丝绑绳、架设线路；
（二）擅自拆除或者损坏树木支架、围栏、亭阁、雕塑、花坛、绿篱、园林小品等绿化设施；
（三）攀折树枝、采摘花果、践踏损坏花草树木；
（四）在绿地内采石取土、排放污水、堆放物料、摆摊设点、停放车辆、种植农作物、饲养家禽家畜、焚烧物品；
（五）在树木上设置广告牌；
（六）在绿地内搭建、修建建（构）筑物；
（七）在绿地内倾倒或者堆放生活垃圾；
（八）在绿地内倾倒、填埋有毒有害物质；
（九）其他破坏城市园林绿化及其绿化设施的行为。
禁止行为 · 「禁止下列破坏城市园林绿化及其绿化设施的行为：」
-/
def check_5ffff0f50957_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5ffff0f50957_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5ffff0f50957_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5ffff0f50957_30, and_assoc]
example : (check_5ffff0f50957_30 false false false false false false false false false, check_5ffff0f50957_30 false false false false false false false false true, check_5ffff0f50957_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第三十四条　违反本条例第二十六条第一款规定，擅自改变城市绿线内土地用途和占用城市园林绿地的，责令限期退还、恢复原状，处每日每平方米一百元以上二百元以下的罚款，但罚款数额最高不得超过所占土地出让价格的三倍；造成损失的，依法承担赔偿责任。
违反本条例第二十六条第四款规定，临时占用城市园林绿地逾期未办理延长审批手续或者临时占用城市园林绿地期满不退还的，责令限期退还、恢复原状，处每日每平方米三十元以上一百元以下的罚款，但罚款数额最高不得超过所占土地出让价格的三倍；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_5ffff0f50957_34 := inBand 10000 20000
theorem rule_5ffff0f50957_34 (fen : Nat) :
    check_5ffff0f50957_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_5ffff0f50957_34 9999, check_5ffff0f50957_34 10000, check_5ffff0f50957_34 20000, check_5ffff0f50957_34 20001) =
    (false, true, true, false) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第三十六条　违反本条例第三十条第一项至第四项规定的，责令停止违法行为、采取补救措施、恢复原状，处一百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十条第五项、第六项规定的，责令停止违法行为、限期拆除、恢复原状，处五百元以上五千元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十条第七项规定的，对单位责令改正，拒不改正的，处五万元以上五十万元以下的罚款；对个人责令改正，处一百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十条第八项规定的，责令停止违法行为、限期改正，处二十万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下的罚款；造成严重后果的，处二百万元以上五百万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_5ffff0f50957_36 := inBand 50000 500000
theorem rule_5ffff0f50957_36 (fen : Nat) :
    check_5ffff0f50957_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_5ffff0f50957_36 49999, check_5ffff0f50957_36 50000, check_5ffff0f50957_36 500000, check_5ffff0f50957_36 500001) =
    (false, true, true, false) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第三十七条　县级以上人民政府城市园林绿化主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反规定调整城市绿线；
（二）未按照规定标准批复城市园林绿地指标；
（三）违反城市园林绿化专项规划和控制性详细规划批准建设项目；
（四）未按照规定对有关城市园林绿化事项进行审核、审批；
（五）未依法对破坏城市园林绿化及其设施的行为进行查处；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「县级以上人民政府城市园林绿化主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5ffff0f50957_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5ffff0f50957_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5ffff0f50957_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5ffff0f50957_37, and_assoc]
example : (check_5ffff0f50957_37 false false false false false false, check_5ffff0f50957_37 false false false false false true, check_5ffff0f50957_37 true false false false false false) =
    (false, true, true) := by decide

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文
第三十三条　纠纷化解工作人员在工作中有下列行为之一的，尚不构成犯罪的，由其所在单位或者组织依法处理：
（一）偏袒一方当事人的；
（二）压制、侮辱、欺骗、威胁当事人的；
（三）索取、收受财物或者牟取其他不正当利益的；
（四）泄露国家秘密、商业秘密或者当事人个人隐私的；
（五）隐匿、毁灭当事人证据材料的；
（六）属于调解范围，无正当理由拒不调解的；
（七）阻止当事人依法通过仲裁、行政、司法等途径主张权利的；
（八）违反法律、法规规定收费或者变相收费的；
（九）法律、法规规定的其他行为。
任一情形 · 「纠纷化解工作人员在工作中有下列行为之一的，尚不构成犯罪的，由其所在单位或者组织依法处理：」
-/
def check_8818c79ee13a_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8818c79ee13a_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8818c79ee13a_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8818c79ee13a_33, and_assoc]
example : (check_8818c79ee13a_33 false false false false false false false false false, check_8818c79ee13a_33 false false false false false false false false true, check_8818c79ee13a_33 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文
第三十六条　本条例自2024年1月28日起施行。
施行日 · 「本条例自2024年1月28日起施行。」
-/
def check_8818c79ee13a_36 := reached 20240128
theorem rule_8818c79ee13a_36 (d : Nat) (h : check_8818c79ee13a_36 d) (later : Nat) (le : d ≤ later) :
    check_8818c79ee13a_36 later := reached_later h le
example : ¬ check_8818c79ee13a_36 20240127 ∧ check_8818c79ee13a_36 20240128 := by
  unfold check_8818c79ee13a_36 reached
  decide

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文
第四十条　违反本条例第二十二条第三项规定的，由城市管理行政执法部门责令饲养人改正，给予警告；拒不改正的，对个人饲养人处一百元以上五百元以下的罚款，对单位饲养人处一千元以上五千元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_4000e221409e_40 := inBand 10000 50000
theorem rule_4000e221409e_40 (fen : Nat) :
    check_4000e221409e_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4000e221409e_40 9999, check_4000e221409e_40 10000, check_4000e221409e_40 50000, check_4000e221409e_40 50001) =
    (false, true, true, false) := by decide

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文
第四十一条　违反本条例第二十四条第一项规定的，由城市管理行政执法部门说服教育、责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_4000e221409e_41 := inBand 20000 100000
theorem rule_4000e221409e_41 (fen : Nat) :
    check_4000e221409e_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4000e221409e_41 19999, check_4000e221409e_41 20000, check_4000e221409e_41 100000, check_4000e221409e_41 100001) =
    (false, true, true, false) := by decide

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文
第二十九条　违反本条例第二十一条第二款规定，损坏或者擅自移动海绵城市设施的警示标识标牌的，由县级以上人民政府住房城乡建设主管部门或者其他有关部门按照职责权限责令限期改正；逾期不改正的，对单位处以200元以上2000元以下罚款，对个人处以200元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_fa3347508eea_29 := inBand 20000 200000
theorem rule_fa3347508eea_29 (fen : Nat) :
    check_fa3347508eea_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_fa3347508eea_29 19999, check_fa3347508eea_29 20000, check_fa3347508eea_29 200000, check_fa3347508eea_29 200001) =
    (false, true, true, false) := by decide

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文
第三十二条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_fa3347508eea_32 := reached 20231201
theorem rule_fa3347508eea_32 (d : Nat) (h : check_fa3347508eea_32 d) (later : Nat) (le : d ≤ later) :
    check_fa3347508eea_32 later := reached_later h le
example : ¬ check_fa3347508eea_32 20231130 ∧ check_fa3347508eea_32 20231201 := by
  unfold check_fa3347508eea_32 reached
  decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第二十一条　业主委员会是业主大会的执行机构，接受业主大会和业主的监督，并履行下列职责：
（一）召集业主大会会议，向业主大会报告物业管理实施情况和业主委员会履职情况；
（二）代表业主与业主大会依法选聘的物业服务人签订物业服务合同，监督和协助物业服务合同的履行，与变更的物业服务人进行交接；
（三）及时收集和了解业主的意见和建议；
（四）监督管理规约的实施；
（五）执行业主大会的决定，履行业主大会赋予的其他职责。
业主委员会成员由五人以上单数组成，每届任期不超过五年，具体人数和任期由业主大会议事规则约定。
业主委员会根据业主大会决定授权使用维修资金、公共收益支出等事项前，应当告知居（村）民委员会，并听取意见和建议。
业主委员会不按照业主大会议事规则的约定组织召开业主大会会议的，街道办事处或者乡镇人民政府应当责令其限期组织召开；逾期仍不组织召开的，街道办事处或者乡镇人民政府应当自限期届满之日起三十日内组织召开。
日数余量 · 「自限期届满之日起三十日内」
-/
def check_b1a783e046e3_21 := remaining .day 30
theorem rule_b1a783e046e3_21 (used : Nat) :
    (∃ r : Int, check_b1a783e046e3_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b1a783e046e3_21 .day 29, check_b1a783e046e3_21 .day 30, check_b1a783e046e3_21 .day 31, check_b1a783e046e3_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第二十二条　有下列情形之一的，街道办事处或者乡镇人民政府负责组建物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件，但确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会；
（四）原业主委员会任期届满，未能按照法律、法规和省的有关规定选举产生新一届业主委员会。
任一情形 · 「有下列情形之一的，街道办事处或者乡镇人民政府负责组建物业管理委员会：」
-/
def check_b1a783e046e3_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b1a783e046e3_22 (x1 x2 x3 x4 : Bool) :
    check_b1a783e046e3_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b1a783e046e3_22, and_assoc]
example : (check_b1a783e046e3_22 false false false false, check_b1a783e046e3_22 false false false true, check_b1a783e046e3_22 true false false false) =
    (false, true, true) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第二十四条　建设单位依法与物业服务人订立的前期物业服务合同，业主委员会与业主大会依法选聘的物业服务人订立的物业服务合同，对业主具有法律约束力。
物业服务合同应当约定物业管理事项、服务标准和费用、双方的权利和义务、合同期限、违约责任等内容。
物业服务人应当自前期物业服务合同或者物业服务合同订立之日起三十日内，将合同报物业所在地县级人民政府住房城乡建设主管部门备案。
日数余量 · 「自前期物业服务合同或者物业服务合同订立之日起三十日内」
-/
def check_b1a783e046e3_24 := remaining .day 30
theorem rule_b1a783e046e3_24 (used : Nat) :
    (∃ r : Int, check_b1a783e046e3_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b1a783e046e3_24 .day 29, check_b1a783e046e3_24 .day 30, check_b1a783e046e3_24 .day 31, check_b1a783e046e3_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第二十七条　物业服务人应当在物业管理区域内显著位置以及通过网络如实公示、及时更新下列信息：
（一）物业服务人的营业执照、项目负责人和联系方式等信息；
（二）物业服务事项和服务标准；
（三）物业费收取标准和收取方式；
（四）建设单位已交付业主的房屋套数、专有部分面积、业主实际入住户数等涉及业主大会成立条件的基本信息；
（五）利用业主共有部分进行经营的授权依据、经营收入、合理成本和收益等情况；
（六）物业服务合同履行情况；
（七）法律、法规规定和合同约定应当公示的其他信息。
前款第一项至第三项事项应当持续公示；其他事项应当每半年公示一次，公示期不得少于三十日。
业主对公示内容提出异议的，物业服务人应当在十日内予以答复。
日数余量 · 「十日内」
-/
def check_b1a783e046e3_27 := remaining .day 10
theorem rule_b1a783e046e3_27 (used : Nat) :
    (∃ r : Int, check_b1a783e046e3_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b1a783e046e3_27 .day 9, check_b1a783e046e3_27 .day 10, check_b1a783e046e3_27 .day 11, check_b1a783e046e3_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第二十九条　物业服务人不得有下列行为：
（一）违反物业服务合同减少服务内容，降低服务标准，擅自设置收费项目和提高收费标准；
（二）擅自利用业主共有部分开展经营活动，挪用、侵占业主共有部分收益；
（三）泄露业主信息；
（四）强制或者变相强制业主通过指纹、人脸识别等生物识别信息方式使用共用设施设备；
（五）采取停止供水、供电、供气，限制业主进出或者使用电梯等方式催交物业费；
（六）强行推销装饰装修材料；
（七）无正当理由以断水、断电等方式阻止装饰装修施工，阻止装饰装修人员和材料进出物业管理区域；
（八）法律、法规规定或者其他损害业主合法权益的情形。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_b1a783e046e3_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b1a783e046e3_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b1a783e046e3_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b1a783e046e3_29, and_assoc]
example : (check_b1a783e046e3_29 false false false false false false false false, check_b1a783e046e3_29 false false false false false false false true, check_b1a783e046e3_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第三十六条　违反本条例第十一条第四项至第六项规定的，由县级以上人民政府住房城乡建设主管部门或者其他有关行政主管部门责令改正，恢复原状，处以五百元以上一千元以下罚款；造成他人损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b1a783e046e3_36 := inBand 50000 100000
theorem rule_b1a783e046e3_36 (fen : Nat) :
    check_b1a783e046e3_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b1a783e046e3_36 49999, check_b1a783e046e3_36 50000, check_b1a783e046e3_36 100000, check_b1a783e046e3_36 100001) =
    (false, true, true, false) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第三十七条　违反本条例第十四条第五项规定的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，可处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_b1a783e046e3_37 := inBand 500000 3000000
theorem rule_b1a783e046e3_37 (fen : Nat) :
    check_b1a783e046e3_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_b1a783e046e3_37 499999, check_b1a783e046e3_37 500000, check_b1a783e046e3_37 3000000, check_b1a783e046e3_37 3000001) =
    (false, true, true, false) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第三十八条　物业服务人有下列情形之一的，由县级以上人民政府住房城乡建设主管部门给予处罚：
（一）违反本条例第十三条第一款规定的，责令限期改正，给予警告；逾期未改正的，处以五万元以上十万元以下罚款；
（二）违反本条例第二十七条规定的，责令限期改正，给予警告；
（三）违反本条例第二十九条第六项规定的，责令限期改正，没收违法所得，并处以一倍以上三倍以下罚款；
（四）违反本条例第二十九条第七项规定的，责令限期改正；逾期未改正的，处以二万元以上五万元以下罚款；
（五）违反本条例第三十条第一款规定的，责令限期退出，给予警告；逾期未退出的，处以一万元以上十万元以下罚款。
任一情形 · 「物业服务人有下列情形之一的，由县级以上人民政府住房城乡建设主管部门给予处罚：」
-/
def check_b1a783e046e3_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b1a783e046e3_38 (x1 x2 x3 x4 x5 : Bool) :
    check_b1a783e046e3_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b1a783e046e3_38, and_assoc]
example : (check_b1a783e046e3_38 false false false false false, check_b1a783e046e3_38 false false false false true, check_b1a783e046e3_38 true false false false false) =
    (false, true, true) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第四十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_b1a783e046e3_41 := reached 20250101
theorem rule_b1a783e046e3_41 (d : Nat) (h : check_b1a783e046e3_41 d) (later : Nat) (le : d ≤ later) :
    check_b1a783e046e3_41 later := reached_later h le
example : ¬ check_b1a783e046e3_41 20241231 ∧ check_b1a783e046e3_41 20250101 := by
  unfold check_b1a783e046e3_41 reached
  decide

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文
第二十六条　本条例自2022年1月10日起施行。
施行日 · 「本条例自2022年1月10日起施行。」
-/
def check_05b12bb88ba2_26 := reached 20220110
theorem rule_05b12bb88ba2_26 (d : Nat) (h : check_05b12bb88ba2_26 d) (later : Nat) (le : d ≤ later) :
    check_05b12bb88ba2_26 later := reached_later h le
example : ¬ check_05b12bb88ba2_26 20220109 ∧ check_05b12bb88ba2_26 20220110 := by
  unfold check_05b12bb88ba2_26 reached
  decide

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文
第二十条　三级保护区内禁止下列行为：
（一）开山、采石、开矿、开荒、毁林、砍柴、修坟立碑、损毁岩溶等破坏景观、植被和地形地貌的行为；
（二）设立各类开发区；
（三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（四）捕猎野生动物，在水域内炸鱼、毒鱼、电鱼等；
（五）在禁火区内吸烟、生火、燃放烟花爆竹，在禁止区域和时段以外烧香点烛、焚烧垃圾、秸秆和枯枝落叶等；
（六）擅自砍伐、挖掘树根、移植杜鹃树木；
（七）擅自引入未经检验检疫的动植物；
（八）擅自摆摊设点、在景物周围圈占拍摄位置；
（九）在杜鹃树木或者设施上刻划、涂污；
（十）采摘杜鹃花；
（十一）乱扔垃圾；
（十二）其他破坏生态环境和风景名胜资源的行为。
禁止行为 · 「三级保护区内禁止下列行为：」
-/
def check_8682d7e20e7c_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_8682d7e20e7c_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_8682d7e20e7c_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_8682d7e20e7c_20, and_assoc]
example : (check_8682d7e20e7c_20 false false false false false false false false false false false false, check_8682d7e20e7c_20 false false false false false false false false false false false true, check_8682d7e20e7c_20 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文
第三十七条　违反本条例第二十条规定的，按照下列规定处罚：
（一）在风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌的活动的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款；
（二）擅自捕猎野生动物，在水域内炸鱼、毒鱼、电鱼等的，按照有关法律、法规的规定予以处罚；
（三）在禁火区内吸烟、生火、燃放烟花爆竹的，由管委会给予警告，责令停止违法行为；情节严重或者造成严重后果的，并处一千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任；在禁止区域和时段烧香点烛、露天焚烧秸秆和枯枝落叶的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，可以处五百元以上二千元以下的罚款；
（四）擅自摆摊设点、在景物周围圈占拍摄位置的，由管委会责令改正，没收违法所得，并可以处一百元以上五百元以下的罚款；
（五）在风景名胜区内杜鹃树木或者设施上刻划、涂污或者在风景名胜区内乱扔垃圾的，由管委会责令恢复原状或者采取其他补救措施，处五十元的罚款；
（六）在风景名胜区内采摘杜鹃花的，由管委会给予警告，责令停止违法行为；情节严重的，并处每朵五十元的罚款；擅自砍伐、挖掘树根、移植杜鹃树木的，由管委会责令停止违法行为，有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_8682d7e20e7c_37 := inBand 50000 200000
theorem rule_8682d7e20e7c_37 (fen : Nat) :
    check_8682d7e20e7c_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8682d7e20e7c_37 49999, check_8682d7e20e7c_37 50000, check_8682d7e20e7c_37 200000, check_8682d7e20e7c_37 200001) =
    (false, true, true, false) := by decide

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文
第三十九条　违反本条例规定，建设项目施工未采取有效措施保护杜鹃及其他林木、植被、水体、地貌、景观等风景名胜资源和生态环境的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下的罚款。逾期未恢复原状或者采取有效措施的，由管委会责令停止施工。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_8682d7e20e7c_39 := inBand 2000000 10000000
theorem rule_8682d7e20e7c_39 (fen : Nat) :
    check_8682d7e20e7c_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8682d7e20e7c_39 1999999, check_8682d7e20e7c_39 2000000, check_8682d7e20e7c_39 10000000, check_8682d7e20e7c_39 10000001) =
    (false, true, true, false) := by decide

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文
第四十条　未经审核在风景名胜区内设置、张贴商业广告的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8682d7e20e7c_40 := inBand 5000000 10000000
theorem rule_8682d7e20e7c_40 (fen : Nat) :
    check_8682d7e20e7c_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8682d7e20e7c_40 4999999, check_8682d7e20e7c_40 5000000, check_8682d7e20e7c_40 10000000, check_8682d7e20e7c_40 10000001) =
    (false, true, true, false) := by decide

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文
第十八条　织金古城内禁止下列行为：
（一）擅自拆除、迁移、占有或者损坏文物保护单位和历史建筑；
（二）在历史建筑、传统民居上实施刻划、涂污；
（三）损坏或者擅自迁移、拆除传统民居；
（四）占用或者损毁公共设施、设备；
（五）在商业经营活动中使用高音喇叭、大功率音响器材或者采用其他产生噪声、严重影响周围环境的方式招揽顾客；
（六）露天焚烧垃圾；
（七）占用道路或者占用公共场地摆摊设点从事经营活动；
（八）放养畜禽和散放犬类；
（九）法律、法规禁止的其他行为。
禁止行为 · 「织金古城内禁止下列行为：」
-/
def check_3ce9f09745cc_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_3ce9f09745cc_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_3ce9f09745cc_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_3ce9f09745cc_18, and_assoc]
example : (check_3ce9f09745cc_18 false false false false false false false false false, check_3ce9f09745cc_18 false false false false false false false false true, check_3ce9f09745cc_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文
第三十七条　违反本条例第十八条规定的，由综合行政执法部门按照下列规定处罚：
（一）在历史建筑、传统民居上刻划、涂污的，责令恢复原状或者采取其他补救措施，处五十元的罚款；
（二）损坏或者擅自迁移、拆除传统民居的，责令停止违法行为，恢复建筑物、构筑物原状；有违法所得的，没收违法所得；对个人处五千元以上一万元以下的罚款，对单位处一万元以上五万元以下的罚款；造成严重后果的，对个人处一万元以上五万元以下的罚款，对单位处五万元以上十万元以下的罚款；
（三）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传的，责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。
（四）露天焚烧垃圾的，责令改正，对个人处五百元以上二千元以下的罚款，对单位处一万元以上十万元以下的罚款；
（五）占用道路或者占用公共场地摆摊设点从事经营活动的，责令限期改正；逾期不改正的，处二十元以上二百元以下的罚款；
（六）放养畜禽和散放犬类的，责令限期改正；逾期不改正的，处五十元以上五百元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_3ce9f09745cc_37 := inBand 500000 1000000
theorem rule_3ce9f09745cc_37 (fen : Nat) :
    check_3ce9f09745cc_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3ce9f09745cc_37 499999, check_3ce9f09745cc_37 500000, check_3ce9f09745cc_37 1000000, check_3ce9f09745cc_37 1000001) =
    (false, true, true, false) := by decide

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文
第三十八条　违反本条例第十九条第一款规定，在织金古城内挖掘、侵占和破坏山体的，由自然资源主管部门责令停止违法行为，限期恢复原状，无法恢复的，应当委托有治理能力的单位进行治理，所需费用由违法者承担。有违法所得的，没收违法所得；造成山体破损的，对个人处五千元以上五万元以下的罚款，对单位处十万元以上五十万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第十九条第二款规定，山体修复治理责任人对破损山体不予修复治理的，由自然资源主管部门责令限期修复治理。逾期不修复治理或者修复治理不符合要求的，自然资源主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担，对个人处一千元以上一万元以下的罚款，对单位处一万元以上十万元以下的罚款；对引发地质灾害不予治理的，对个人处五千元以上五万元以下的罚款，对单位处十万元以上五十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_3ce9f09745cc_38 := inBand 100000 1000000
theorem rule_3ce9f09745cc_38 (fen : Nat) :
    check_3ce9f09745cc_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3ce9f09745cc_38 99999, check_3ce9f09745cc_38 100000, check_3ce9f09745cc_38 1000000, check_3ce9f09745cc_38 1000001) =
    (false, true, true, false) := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文
第七条　单位或者个人可以就院前医疗急救活动中的违法行为向卫生健康主管部门投诉、举报。
卫生健康主管部门应当公布投诉、举报电话，及时受理投诉、举报，并在受理之日起5个工作日内，将处理情况反馈投诉、举报人。
工作日数余量 · 「5个工作日内」
-/
def check_e99eeb57e1a8_7 := remaining .workday 5
theorem rule_e99eeb57e1a8_7 (used : Nat) :
    (∃ r : Int, check_e99eeb57e1a8_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e99eeb57e1a8_7 .workday 4, check_e99eeb57e1a8_7 .workday 5, check_e99eeb57e1a8_7 .workday 6, check_e99eeb57e1a8_7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文
第二十三条　禁止下列扰乱院前医疗急救秩序的行为：
（一）设置其他院前医疗急救呼叫电话，妨碍“120”急救电话的唯一性；
（二）冒用急救中心、急救网络医疗机构和“120”标志从事院前医疗急救活动；
（三）恶意拨打、占用“120”呼叫号码和线路资源；
（四）威胁、侮辱、殴打院前医疗急救人员或者以其他方式阻挠院前医疗急救活动的开展；
（五）扣留、抢夺或者损毁急救车辆、设备、器械和病历资料等；
（六）法律、法规规定的其他行为。
禁止行为 · 「禁止下列扰乱院前医疗急救秩序的行为：」
-/
def check_e99eeb57e1a8_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e99eeb57e1a8_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e99eeb57e1a8_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e99eeb57e1a8_23, and_assoc]
example : (check_e99eeb57e1a8_23 false false false false false false, check_e99eeb57e1a8_23 false false false false false true, check_e99eeb57e1a8_23 true false false false false false) =
    (false, true, true) := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文
第二十五条　违反本条例第二十三条规定的，按照下列规定处罚：
（一）有第一项规定行为的，由卫生健康主管部门责令改正，处以1万元以上3万元以下罚款；
（二）有第二项规定行为的，由卫生健康主管部门依法予以取缔，没收违法所得，并处以3万元以上5万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_e99eeb57e1a8_25 := inBand 1000000 3000000
theorem rule_e99eeb57e1a8_25 (fen : Nat) :
    check_e99eeb57e1a8_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e99eeb57e1a8_25 999999, check_e99eeb57e1a8_25 1000000, check_e99eeb57e1a8_25 3000000, check_e99eeb57e1a8_25 3000001) =
    (false, true, true, false) := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文
第二十八条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_e99eeb57e1a8_28 := reached 20231001
theorem rule_e99eeb57e1a8_28 (d : Nat) (h : check_e99eeb57e1a8_28 d) (later : Nat) (le : d ≤ later) :
    check_e99eeb57e1a8_28 later := reached_later h le
example : ¬ check_e99eeb57e1a8_28 20230930 ∧ check_e99eeb57e1a8_28 20231001 := by
  unfold check_e99eeb57e1a8_28 reached
  decide

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文
第二十四条　景区内禁止下列行为：
（一）擅自采挖、移植、运输及损毁多星韭；
（二）攀折、刻划树木和采摘花卉；
（三）擅自在景区内砍伐、移植树木，捕猎野生动物，采集标本、野生药材；
（四）采挖、销售、购买景区内的石峰、石芽、石笋、石钟乳、石柱等石景；
（五）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（六）毁坏或者擅自移动边界标志、导览图、路标、安全警示标牌等设施；
（七）擅自引进、释放、丢弃外来物种；
（八）在禁火区内吸烟、燃放烟花爆竹、违规用火；
（九）在景物或者设施上刻划、涂污；
（十）在核心景区内放养牲畜；
（十一）法律、法规规定的其他行为。
禁止行为 · 「景区内禁止下列行为：」
-/
def check_cf28c853c3ef_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_cf28c853c3ef_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_cf28c853c3ef_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_cf28c853c3ef_24, and_assoc]
example : (check_cf28c853c3ef_24 false false false false false false false false false false false, check_cf28c853c3ef_24 false false false false false false false false false false true, check_cf28c853c3ef_24 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文
第十四条　在餐厨垃圾产生、收运、处置过程中禁止下列行为：
（一）随意倾倒、抛洒或者堆放餐厨垃圾；
（二）以餐厨垃圾或者其资源化产品作为原料，提炼加工食用油脂或者制作食品等可能危害人体健康的产品；
（三）畜禽养殖场、养殖小区利用未经高温等无害化处理的餐厨垃圾饲喂畜禽；
（四）法律、法规规定的其他行为。
禁止行为 · 「在餐厨垃圾产生、收运、处置过程中禁止下列行为：」
-/
def check_b7b60aeb3e06_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b7b60aeb3e06_14 (x1 x2 x3 x4 : Bool) :
    check_b7b60aeb3e06_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b7b60aeb3e06_14, and_assoc]
example : (check_b7b60aeb3e06_14 false false false false, check_b7b60aeb3e06_14 false false false true, check_b7b60aeb3e06_14 true false false false) =
    (false, true, true) := by decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文
第二十条　违反本条例第十四条第一项规定，单位随意倾倒、抛洒或者堆放餐厨垃圾的，由县级以上人民政府环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；个人随意倾倒、抛洒或者堆放餐厨垃圾的，由县级以上人民政府环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
违反本条例第十四条第二项规定的，由县级以上人民政府市场监督管理部门没收违法所得和违法经营的产品，并可以没收利用于违法生产经营的工具、设备、原料等物品；违法生产经营的产品货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；情节严重的，吊销许可证。
违反本条例第十四条第三项规定的，由县级以上人民政府环境卫生主管部门责令改正，可以处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_b7b60aeb3e06_20 := inBand 10000000 100000000
theorem rule_b7b60aeb3e06_20 (fen : Nat) :
    check_b7b60aeb3e06_20 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_b7b60aeb3e06_20 9999999, check_b7b60aeb3e06_20 10000000, check_b7b60aeb3e06_20 100000000, check_b7b60aeb3e06_20 100000001) =
    (false, true, true, false) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第三十一条　饮用水水源准保护区内禁止下列行为：
（一）新建、扩建化工、制药、造纸、酿造、陶瓷、冶炼、农药、矿井水氢离子浓度指数低于3（pH＜3）的煤炭采选及其他对水体有污染的建设项目，或者改建建设项目增加排污量的；
（二）非法采伐和破坏饮用水水源涵养林、水土保持林、护岸林等破坏生态的行为；
（三）倾倒或者堆放工业原料、矿物油类、医疗废弃物、放射性物品及有毒有害矿产品等；
（四）倾倒或者填埋粉煤灰、工业废弃物、生活垃圾等固体废弃物；
（五）在水体中清洗装贮过油类、有毒有害污染物的车辆或者容器；
（六）向水体排放含重金属、病原体、油类、酸碱类污水或者放射性废水、医疗废水等有毒有害物质；
（七）违反农药管理规定使用农药，或者未按照规定回收农用薄膜、农药包装废弃物；
（八）炸鱼、毒鱼、电鱼及使用违规渔具捕鱼；
（九）法律、法规禁止的其他行为。
禁止行为 · 「饮用水水源准保护区内禁止下列行为：」
-/
def check_c65d18a93cf7_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c65d18a93cf7_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c65d18a93cf7_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c65d18a93cf7_31, and_assoc]
example : (check_c65d18a93cf7_31 false false false false false false false false false, check_c65d18a93cf7_31 false false false false false false false false true, check_c65d18a93cf7_31 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第三十三条　饮用水水源一级保护区内，除遵守本条例第三十一条、第三十二条规定外，禁止下列行为：
（一）建设与供水设施和保护水源无关的项目；
（二）停靠船舶；
（三）从事旅游、游泳、垂钓、水上运动、露营、野炊等可能污染水体的行为；
（四）法律、法规禁止的其他行为。
禁止行为 · 「饮用水水源一级保护区内，除遵守本条例第三十一条、第三十二条规定外，禁止下列行为：」
-/
def check_c65d18a93cf7_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c65d18a93cf7_33 (x1 x2 x3 x4 : Bool) :
    check_c65d18a93cf7_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c65d18a93cf7_33, and_assoc]
example : (check_c65d18a93cf7_33 false false false false, check_c65d18a93cf7_33 false false false true, check_c65d18a93cf7_33 true false false false) =
    (false, true, true) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第四十九条　因采矿或者其他工程建设行为造成饮用水水源污染的，由生态环境主管部门责令采取限制生产或者停产整顿措施，可以处二万元以上二十万元以下的罚款。
擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离防护设施的，由生态环境主管部门责令停止违法行为，处一千元以上一万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_c65d18a93cf7_49 := inBand 2000000 20000000
theorem rule_c65d18a93cf7_49 (fen : Nat) :
    check_c65d18a93cf7_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_c65d18a93cf7_49 1999999, check_c65d18a93cf7_49 2000000, check_c65d18a93cf7_49 20000000, check_c65d18a93cf7_49 20000001) =
    (false, true, true, false) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第五十一条　违反本条例第三十一条规定的，按照下列规定处罚：
（一）违反第一项规定的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）违反第二项规定的，由林业主管部门按照相关法律、法规的规定处理；
（三）违反第三项规定的，由生态环境主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，处二十万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下的罚款；造成严重后果的，处二百万元以上五百万元以下的罚款；
（四）违反第六项规定的，由生态环境主管部门按照相关法律、法规的规定处理；
（五）违反第七项规定的，在饮用水水源保护区内未按照规定回收农用薄膜或者农药包装废弃物的，由农业农村主管部门责令改正，处一万元以上十万元以下的罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_c65d18a93cf7_51 := inBand 10000000 50000000
theorem rule_c65d18a93cf7_51 (fen : Nat) :
    check_c65d18a93cf7_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c65d18a93cf7_51 9999999, check_c65d18a93cf7_51 10000000, check_c65d18a93cf7_51 50000000, check_c65d18a93cf7_51 50000001) =
    (false, true, true, false) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第五十二条　违反本条例第三十二条规定的，按照下列规定处罚：
（一）违反第二项规定的，由生态环境主管部门责令停止违法行为，并处十万元以上五十万元以下的罚款；
（二）违反第三项规定的，由生态环境主管部门责令停止违法行为，并处一万元以上十万元以下的罚款；
（三）违反第五项规定的，由生态环境主管部门责令停止违法行为，并处二万元以上十万元以下的罚款；
（四）违反第六项规定，敞养、放养畜禽的，由生态环境主管部门责令停止违法行为，对单位处一万元以上五万元以下的罚款；对个人可以处三百元以下的罚款；
（五）违反第七项规定的，由生态环境主管部门责令改正，对个人处五百元以下的罚款，对单位处二万元以上十万元以下的罚款；
（六）违反第九项规定，车辆擅自进入保护区内的，由公安机关交通管理部门处一万元以上五万元以下的罚款；船舶擅自进入保护区内的，由保护区管理机构处一万元以上五万元以下的罚款；
（七）违反第十二项规定的，由民政部门按照相关法律、法规的规定处理；
（八）违反第十三项规定的，由生态环境主管部门责令停止违法行为，处一万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_c65d18a93cf7_52 := inBand 10000000 50000000
theorem rule_c65d18a93cf7_52 (fen : Nat) :
    check_c65d18a93cf7_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c65d18a93cf7_52 9999999, check_c65d18a93cf7_52 10000000, check_c65d18a93cf7_52 50000000, check_c65d18a93cf7_52 50000001) =
    (false, true, true, false) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第五十三条　违反第三十三条第二项规定的，由保护区管理机构责令其立即驶离，可以处一千元以上一万元以下的罚款。
违反第三十三条第三项规定，组织旅游、垂钓或者其他可能污染饮用水水体活动的，由生态环境主管部门责令停止违法行为，并处二万元以上十万元以下的罚款；个人违反以上规定的，责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_c65d18a93cf7_53 := inBand 100000 1000000
theorem rule_c65d18a93cf7_53 (fen : Nat) :
    check_c65d18a93cf7_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c65d18a93cf7_53 99999, check_c65d18a93cf7_53 100000, check_c65d18a93cf7_53 1000000, check_c65d18a93cf7_53 1000001) =
    (false, true, true, false) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第五十四条　企业事业单位违反本条例第四十七条规定，未制定环境污染、生态破坏事故、突发生态环境事件应急预案，未报备应急预案，未及时启动应急预案的，责令改正；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c65d18a93cf7_54 := inBand 1000000 5000000
theorem rule_c65d18a93cf7_54 (fen : Nat) :
    check_c65d18a93cf7_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c65d18a93cf7_54 999999, check_c65d18a93cf7_54 1000000, check_c65d18a93cf7_54 5000000, check_c65d18a93cf7_54 5000001) =
    (false, true, true, false) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第五十五条　环境保护等行政主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分：
（一）不按照本条例规定采取饮用水水源保护措施；
（二）接到举报或者发现违法行为后不依法查处；
（三）对饮用水水源保护区内不能确定责任人的污染源，不及时处理；
（四）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「环境保护等行政主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_c65d18a93cf7_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c65d18a93cf7_55 (x1 x2 x3 x4 : Bool) :
    check_c65d18a93cf7_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c65d18a93cf7_55, and_assoc]
example : (check_c65d18a93cf7_55 false false false false, check_c65d18a93cf7_55 false false false true, check_c65d18a93cf7_55 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
