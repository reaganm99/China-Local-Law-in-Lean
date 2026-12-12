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

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文
第三十五条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_e1917e0f8ae2_35 := reached 20200701
theorem rule_e1917e0f8ae2_35 (d : Nat) (h : check_e1917e0f8ae2_35 d) (later : Nat) (le : d ≤ later) :
    check_e1917e0f8ae2_35 later := reached_later h le
example : ¬ check_e1917e0f8ae2_35 20200630 ∧ check_e1917e0f8ae2_35 20200701 := by
  unfold check_e1917e0f8ae2_35 reached
  decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第十二条　经依法批准的传统村落保护发展规划，不得擅自修改。
有下列情形之一，确需修改的，按照原审批程序报送审批：
（一）保护发展规划所依据的法律、法规发生调整，影响原规划实施的；
（二）因自然灾害或者重大事故等原因，致使保护发展规划的内容需要作出修改的；
（三）因国家、省重大工程建设，确需修改的；
（四）经论证确需修改的。
任一情形 · 「有下列情形之一，确需修改的，按照原审批程序报送审批：」
-/
def check_eb7ff3bd2059_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb7ff3bd2059_12 (x1 x2 x3 x4 : Bool) :
    check_eb7ff3bd2059_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb7ff3bd2059_12, and_assoc]
example : (check_eb7ff3bd2059_12 false false false false, check_eb7ff3bd2059_12 false false false true, check_eb7ff3bd2059_12 true false false false) =
    (false, true, true) := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第十六条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等危害传统村落安全、破坏传统格局和风貌的行为；
（二）占用传统村落保护发展规划确定保留的园林绿地、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_eb7ff3bd2059_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb7ff3bd2059_16 (x1 x2 x3 x4 : Bool) :
    check_eb7ff3bd2059_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb7ff3bd2059_16, and_assoc]
example : (check_eb7ff3bd2059_16 false false false false, check_eb7ff3bd2059_16 false false false true, check_eb7ff3bd2059_16 true false false false) =
    (false, true, true) := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第三十五条　违反本条例规定，在传统村落核心保护区和建设控制地带内外装修、外装饰和修缮建（构）筑物，或者在核心保护区内设置标识、户外广告，不符合传统村落保护发展规划要求，并与传统村落整体风貌不相协调的，由住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上十万元以下的罚款，对个人并处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_eb7ff3bd2059_35 := inBand 1000000 10000000
theorem rule_eb7ff3bd2059_35 (fen : Nat) :
    check_eb7ff3bd2059_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_eb7ff3bd2059_35 999999, check_eb7ff3bd2059_35 1000000, check_eb7ff3bd2059_35 10000000, check_eb7ff3bd2059_35 10000001) =
    (false, true, true, false) := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第三十六条　违反本条例第二十四条规定，擅自拆除、迁建传统建筑的，由住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上二十万元以下的罚款，对个人并处二万元以上十万元以下的罚款。
违反本条例第二十四条规定，破坏传统建筑外观或者拆卸、转让传统建筑构件的，由住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上十万元以下的罚款，对个人并处五千元以上五万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_eb7ff3bd2059_36 := inBand 5000000 20000000
theorem rule_eb7ff3bd2059_36 (fen : Nat) :
    check_eb7ff3bd2059_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_eb7ff3bd2059_36 4999999, check_eb7ff3bd2059_36 5000000, check_eb7ff3bd2059_36 20000000, check_eb7ff3bd2059_36 20000001) =
    (false, true, true, false) := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第三十七条　市、县（市、区）人民政府、有关部门、乡（镇）人民政府、街道办事处及其工作人员在传统村落保护中，违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）不依法履行审批职责的；
（二）发现违法行为不依法查处的；
（三）不依法履行监督管理职责的；
（四）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「市、县（市、区）人民政府、有关部门、乡（镇）人民政府、街道办事处及其工作人员在传统村落保护中，违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_eb7ff3bd2059_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb7ff3bd2059_37 (x1 x2 x3 x4 : Bool) :
    check_eb7ff3bd2059_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb7ff3bd2059_37, and_assoc]
example : (check_eb7ff3bd2059_37 false false false false, check_eb7ff3bd2059_37 false false false true, check_eb7ff3bd2059_37 true false false false) =
    (false, true, true) := by decide

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文
第二十二条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_09e0775738ae_22 := reached 20250501
theorem rule_09e0775738ae_22 (d : Nat) (h : check_09e0775738ae_22 d) (later : Nat) (le : d ≤ later) :
    check_09e0775738ae_22 later := reached_later h le
example : ¬ check_09e0775738ae_22 20250430 ∧ check_09e0775738ae_22 20250501 := by
  unfold check_09e0775738ae_22 reached
  decide

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文
第二十三条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_b7a5371a28f7_23 := reached 20240301
theorem rule_b7a5371a28f7_23 (d : Nat) (h : check_b7a5371a28f7_23 d) (later : Nat) (le : d ≤ later) :
    check_b7a5371a28f7_23 later := reached_later h le
example : ¬ check_b7a5371a28f7_23 20240229 ∧ check_b7a5371a28f7_23 20240301 := by
  unfold check_b7a5371a28f7_23 reached
  decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第二十三条　有下列情形之一的，养犬人应当办理注销养犬登记：
（一）饲养的犬只死亡或者丢失的，自犬只死亡或者丢失之日起十五日内办理；
（二）放弃饲养犬只的，自犬只被收容之日起十五日内办理。
犬只未按期进行狂犬病免疫接种超过十五日的，以及犬只被没收的，公安机关应当及时注销养犬登记。
日数余量 · 「自犬只死亡或者丢失之日起十五日内」
-/
def check_de02767fde9a_23 := remaining .day 15
theorem rule_de02767fde9a_23 (used : Nat) :
    (∃ r : Int, check_de02767fde9a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_de02767fde9a_23 .day 14, check_de02767fde9a_23 .day 15, check_de02767fde9a_23 .day 16, check_de02767fde9a_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第三十一条　犬只收容场所应当按照下列规定处置犬只：
（一）能够查明养犬人身份信息的，通知养犬人携带有效证件在三日内认领，养犬人逾期不认领的，视为遗弃；
（二）无法查询或者无法联系到养犬人的，向社会发布犬只招领公告，自发布之日起七日内无人认领的，视为遗弃；
（三）流浪、遗弃、没收的犬只经健康检查合格的，可以由符合本条例规定的个人和单位领养；健康检查不合格或者超过七日无人领养的，由犬只收容场所采取免疫、绝育或者其他方式予以处置。
养犬人应当承担犬只在收容场所发生的饲养、免疫、医疗等费用。
日数余量 · 「自发布之日起七日内」
-/
def check_de02767fde9a_31 := remaining .day 7
theorem rule_de02767fde9a_31 (used : Nat) :
    (∃ r : Int, check_de02767fde9a_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_de02767fde9a_31 .day 6, check_de02767fde9a_31 .day 7, check_de02767fde9a_31 .day 8, check_de02767fde9a_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第三十四条　违反本条例第十四条、第二十一条规定，养犬人未办理养犬登记或者延续登记的，由公安机关责令限期改正，对个人处五百元以上二千元以下罚款，对单位处二千元以上五千元以下罚款；逾期未改正的，没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_de02767fde9a_34 := inBand 50000 200000
theorem rule_de02767fde9a_34 (fen : Nat) :
    check_de02767fde9a_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_de02767fde9a_34 49999, check_de02767fde9a_34 50000, check_de02767fde9a_34 200000, check_de02767fde9a_34 200001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第三十五条　违反本条例第十五条规定，在重点管理区内饲养烈性犬或者大型犬的，由公安机关没收犬只，并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_de02767fde9a_35 := inBand 200000 500000
theorem rule_de02767fde9a_35 (fen : Nat) :
    check_de02767fde9a_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_de02767fde9a_35 199999, check_de02767fde9a_35 200000, check_de02767fde9a_35 500000, check_de02767fde9a_35 500001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第三十六条　违反本条例第十六条第二款规定，养犬人在重点管理区内饲养犬只超出限养数量的，由公安机关责令限期改正，处每只五百元以上二千元以下罚款；逾期未改正的，没收超过限养数量的犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_de02767fde9a_36 := inBand 50000 200000
theorem rule_de02767fde9a_36 (fen : Nat) :
    check_de02767fde9a_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_de02767fde9a_36 49999, check_de02767fde9a_36 50000, check_de02767fde9a_36 200000, check_de02767fde9a_36 200001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第三十七条　违反本条例第十七条规定，养犬单位未配置安全防护设施或者未安排专人饲养管理犬只的，由公安机关责令限期改正，处二千元以上五千元以下罚款；逾期未改正的，没收犬只。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_de02767fde9a_37 := inBand 200000 500000
theorem rule_de02767fde9a_37 (fen : Nat) :
    check_de02767fde9a_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_de02767fde9a_37 199999, check_de02767fde9a_37 200000, check_de02767fde9a_37 500000, check_de02767fde9a_37 500001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第三十八条　违反本条例第二十条规定，个人接收寄养犬只超过规定数量和时间的，由公安机关责令送养人和接收人限期改正，分别处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_de02767fde9a_38 := inBand 50000 200000
theorem rule_de02767fde9a_38 (fen : Nat) :
    check_de02767fde9a_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_de02767fde9a_38 49999, check_de02767fde9a_38 50000, check_de02767fde9a_38 200000, check_de02767fde9a_38 200001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第三十九条　违反本条例第二十二条第一款规定，养犬人未及时办理养犬变更登记的，由公安机关责令限期改正，对个人可以处二百元以上一千元以下罚款，对单位可以处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_de02767fde9a_39 := inBand 20000 100000
theorem rule_de02767fde9a_39 (fen : Nat) :
    check_de02767fde9a_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_de02767fde9a_39 19999, check_de02767fde9a_39 20000, check_de02767fde9a_39 100000, check_de02767fde9a_39 100001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第四十一条　违反本条例第二十七条第一款第一项、第二项、第五项规定，养犬人携带犬只出户有下列情形之一的，由城市管理部门责令改正，处二百元以上五百元以下罚款：
（一）未由完全民事行为能力人携带犬只的；
（二）未使用一点五米以下的牵引带牵领犬只或者每人牵领犬只超过一只的；
（三）进入公共楼道、电梯等狭小空间未采取为犬只佩戴嘴套、收紧牵引带、怀抱、装入犬笼或者犬袋等安全措施的。
违反本条例第二十七条第一款第四项规定，养犬人未即时清理犬只排泄物的，由城市管理部门责令改正，处五十元罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_de02767fde9a_41 := inBand 20000 50000
theorem rule_de02767fde9a_41 (fen : Nat) :
    check_de02767fde9a_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_de02767fde9a_41 19999, check_de02767fde9a_41 20000, check_de02767fde9a_41 50000, check_de02767fde9a_41 50001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第四十二条　违反本条例第二十八条第一款规定，养犬人携带犬只进入犬只禁入场所、区域的，由有关经营者、管理者予以劝阻；不听劝阻的，由城市管理部门处二百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款，可以并处没收犬只。构成扰乱公共秩序行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_de02767fde9a_42 := inBand 20000 50000
theorem rule_de02767fde9a_42 (fen : Nat) :
    check_de02767fde9a_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_de02767fde9a_42 19999, check_de02767fde9a_42 20000, check_de02767fde9a_42 50000, check_de02767fde9a_42 50001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第四十三条　违反本条例第二十九条规定，犬只伤人后养犬人未立即将伤者送治或者未及时将伤人犬只送检的，由公安机关处五百元以上二千元以下罚款。
非因他人过错，犬只两次以上伤害他人、一次伤害两人以上或者伤害他人造成轻伤以上后果的，由公安机关没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_de02767fde9a_43 := inBand 50000 200000
theorem rule_de02767fde9a_43 (fen : Nat) :
    check_de02767fde9a_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_de02767fde9a_43 49999, check_de02767fde9a_43 50000, check_de02767fde9a_43 200000, check_de02767fde9a_43 200001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第四十四条　违反本条例第三十二条第一款第一项规定，犬只经营单位未如实记录犬只的品种、数量和流向的，由农业农村部门责令改正，处五百元以上二千元以下罚款。
违反本条例第三十二条第一款第二项规定，犬只经营单位未采取有效措施防止犬只破坏环境卫生的，由城市管理部门责令改正，处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_de02767fde9a_44 := inBand 50000 200000
theorem rule_de02767fde9a_44 (fen : Nat) :
    check_de02767fde9a_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_de02767fde9a_44 49999, check_de02767fde9a_44 50000, check_de02767fde9a_44 200000, check_de02767fde9a_44 200001) =
    (false, true, true, false) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第四十七条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_de02767fde9a_47 := reached 20220501
theorem rule_de02767fde9a_47 (d : Nat) (h : check_de02767fde9a_47 d) (later : Nat) (le : d ≤ later) :
    check_de02767fde9a_47 later := reached_later h le
example : ¬ check_de02767fde9a_47 20220430 ∧ check_de02767fde9a_47 20220501 := by
  unfold check_de02767fde9a_47 reached
  decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第十八条　主要街道和重点区域建筑物、构筑物临街一侧需要设置隔离设施的，应当采用透景围墙或者栅栏、绿篱、花坛、草坪等形式。
违反前款规定的，责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4a0e015fb313_18 := inBand 50000 500000
theorem rule_4a0e015fb313_18 (fen : Nat) :
    check_4a0e015fb313_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4a0e015fb313_18 49999, check_4a0e015fb313_18 50000, check_4a0e015fb313_18 500000, check_4a0e015fb313_18 500001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第二十一条　道路管理维护单位应当保持道路路面平坦、完好，路缘石整齐、无缺损，无障碍设施畅通、完好。
任何单位和个人不得擅自挖掘城市道路。新建、扩建、改建的城市道路交付使用五年内、大修的城市道路竣工后三年内不得挖掘；因建设工程施工确需挖掘的，报县级以上人民政府批准。
违反本条第一款规定的，责令限期改正；逾期未改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_4a0e015fb313_21 := inBand 50000 300000
theorem rule_4a0e015fb313_21 (fen : Nat) :
    check_4a0e015fb313_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_4a0e015fb313_21 49999, check_4a0e015fb313_21 50000, check_4a0e015fb313_21 300000, check_4a0e015fb313_21 300001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第二十二条　护栏、指示牌、信号灯、照明、监控以及候车亭、公共自行车站点等道路公共设施应当保持整洁、完好、有效。出现污损、毁坏的，设置或者管理单位应当及时清洗、维修或者更换。
违反前款规定的，责令限期改正；逾期未改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_4a0e015fb313_22 := inBand 50000 300000
theorem rule_4a0e015fb313_22 (fen : Nat) :
    check_4a0e015fb313_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_4a0e015fb313_22 49999, check_4a0e015fb313_22 50000, check_4a0e015fb313_22 300000, check_4a0e015fb313_22 300001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第二十三条　在道路以及其他公共场所设置邮政、电力、电信、环境卫生等设施，应当按照有关规定和规范的要求设置，符合城市容貌标准，并保持整洁和完好。出现污损、毁坏的，设置或者管理单位应当及时清洗、维修或者更换。
违反前款规定未及时清洗、维修、更换的，责令限期改正；逾期未改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_4a0e015fb313_23 := inBand 50000 300000
theorem rule_4a0e015fb313_23 (fen : Nat) :
    check_4a0e015fb313_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_4a0e015fb313_23 49999, check_4a0e015fb313_23 50000, check_4a0e015fb313_23 300000, check_4a0e015fb313_23 300001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第二十四条　道路和其他公共场地上设置的井盖，由产权单位或者管理维护单位负责保持完好、正位。井盖出现破损、移位或者丢失的，产权单位或者管理维护单位发现后应当立即补缺、修复或者采取有效的安全防护措施；无法立即补缺、修复的，应当在二十四小时内进行补缺、修复。
违反前款规定的，责令改正，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4a0e015fb313_24 := inBand 200000 2000000
theorem rule_4a0e015fb313_24 (fen : Nat) :
    check_4a0e015fb313_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4a0e015fb313_24 199999, check_4a0e015fb313_24 200000, check_4a0e015fb313_24 2000000, check_4a0e015fb313_24 2000001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第二十六条　禁止在城市道路、公园绿地和其他公共场所的树木、护栏、路牌、电线杆等设施上晾晒物品。
任何单位和个人不得擅自在道路两侧和公共场地堆放物品。
违反本条第一款规定的，责令改正；拒不改正的，对单位处二十元以上二百元以下罚款，对个人处二十元罚款。违反本条第二款规定的，责令限期改正；逾期未改正的，处一百元以上一千元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_4a0e015fb313_26 := inBand 2000 20000
theorem rule_4a0e015fb313_26 (fen : Nat) :
    check_4a0e015fb313_26 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_4a0e015fb313_26 1999, check_4a0e015fb313_26 2000, check_4a0e015fb313_26 20000, check_4a0e015fb313_26 20001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第二十八条　机动车、非机动车应当在划定的地点停放，排列整齐，不得影响市容和通行。
机动车、非机动车公共停车泊位由公安机关交通管理部门会同建设行政管理部门、综合行政执法部门施划，其他任何单位和个人不得设置、占用、撤除公共停车泊位。
违反本条第二款规定的，由公安机关交通管理部门或者综合行政执法部门责令限期改正，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4a0e015fb313_28 := inBand 50000 500000
theorem rule_4a0e015fb313_28 (fen : Nat) :
    check_4a0e015fb313_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4a0e015fb313_28 49999, check_4a0e015fb313_28 50000, check_4a0e015fb313_28 500000, check_4a0e015fb313_28 500001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第三十条　城市道路上行驶的机动车辆，应当保持外形完好、整洁。
在道路上运输砂石、渣土、水泥等散装货物和废旧金属、垃圾、粪便等废弃物的车辆，应当采取密闭、覆盖或者其他措施，避免泄漏、散落。
违反本条第二款规定，未采取密闭、覆盖或者其他措施的，责令改正，处二千元以上二万元以下罚款；密闭、覆盖不严密，导致泄漏、散落的，责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4a0e015fb313_30 := inBand 200000 2000000
theorem rule_4a0e015fb313_30 (fen : Nat) :
    check_4a0e015fb313_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4a0e015fb313_30 199999, check_4a0e015fb313_30 200000, check_4a0e015fb313_30 2000000, check_4a0e015fb313_30 2000001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第三十一条　设置户外广告设施以及非广告户外设施，应当按照有关规定的要求设置，并符合城市容貌标准。
户外广告设施以及非广告户外设施使用期限到期的，应当及时清除或者按照有关规定办理延期手续。
违反本条第二款规定的，责令限期清除；逾期未清除的，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4a0e015fb313_31 := inBand 50000 500000
theorem rule_4a0e015fb313_31 (fen : Nat) :
    check_4a0e015fb313_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4a0e015fb313_31 49999, check_4a0e015fb313_31 50000, check_4a0e015fb313_31 500000, check_4a0e015fb313_31 500001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第三十二条　户外广告设施以及非广告户外设施的设置者，应当加强安全检查，对存在安全隐患的设施，及时整修或者拆除。
违反前款规定的，责令限期改正；逾期未改正的，对户外广告设施的设置者处一千元以上一万元以下罚款，对非广告户外设施的设置者处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_4a0e015fb313_32 := inBand 100000 1000000
theorem rule_4a0e015fb313_32 (fen : Nat) :
    check_4a0e015fb313_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4a0e015fb313_32 99999, check_4a0e015fb313_32 100000, check_4a0e015fb313_32 1000000, check_4a0e015fb313_32 1000001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第三十三条　禁止在道路、人行天桥、地下通道、立交桥等公共场所散发印刷品或者其他制品的广告。
任何单位和个人不得在树木、地面、电杆、车辆、建筑物、构筑物或者其他设施上任意刻画、涂写、张贴或者放置广告。
违反本条第一款规定的，责令改正；拒不改正的，可以处五十元以上五百元以下罚款。违反本条第二款规定的，责令限期清除；逾期未清除的，可以处一百元以上三百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_4a0e015fb313_33 := inBand 5000 50000
theorem rule_4a0e015fb313_33 (fen : Nat) :
    check_4a0e015fb313_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_4a0e015fb313_33 4999, check_4a0e015fb313_33 5000, check_4a0e015fb313_33 50000, check_4a0e015fb313_33 50001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第三十五条　任何单位和个人不得擅自迁移、拆除、遮挡以及实施其他影响城市景观照明设施正常运行的行为。
违反前款规定的，责令限期改正；逾期未改正的，对单位处一千元以上一万元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_4a0e015fb313_35 := inBand 100000 1000000
theorem rule_4a0e015fb313_35 (fen : Nat) :
    check_4a0e015fb313_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4a0e015fb313_35 99999, check_4a0e015fb313_35 100000, check_4a0e015fb313_35 1000000, check_4a0e015fb313_35 1000001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第三十九条　从事餐饮、车辆清洗维修以及废品收购和废弃物接纳作业的单位和个人，应当采取有效措施防止污水、油污外泄和废弃物向外洒落，保持经营场所周围环境整洁。
违反前款规定的，责令限期改正；逾期未改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_4a0e015fb313_39 := inBand 50000 300000
theorem rule_4a0e015fb313_39 (fen : Nat) :
    check_4a0e015fb313_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_4a0e015fb313_39 49999, check_4a0e015fb313_39 50000, check_4a0e015fb313_39 300000, check_4a0e015fb313_39 300001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第四十条　因水、电、通讯设施建设等开挖绿地或者栽培、修剪树木、花卉等作业产生的泥土、枝叶等废弃物，作业单位应当及时清除。
维修道路及其附属设施，清疏排水管道、打捞河道漂浮物以及清理窨井淤泥产生废弃物的，作业单位应当及时清运、处理，并清洗作业场地，不得随意堆放。
违反前两款规定的，责令即时清除，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4a0e015fb313_40 := inBand 50000 200000
theorem rule_4a0e015fb313_40 (fen : Nat) :
    check_4a0e015fb313_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4a0e015fb313_40 49999, check_4a0e015fb313_40 50000, check_4a0e015fb313_40 200000, check_4a0e015fb313_40 200001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第四十一条　建设工程施工现场的环境卫生应当符合下列要求：
（一）实行封闭施工，依照有关规定设置施工围墙或者硬质密闭围挡；
（二）出入口进行硬化处理，保持出入口道路的整洁、完好；
（三）配置车辆高压冲洗设备，并保持有效使用；
（四）不得私自安装排放泥浆、污水的管道等设施；
（五）如实记录渣土运输情况，运营台账齐全。
施工单位违反前款第一项至第四项规定的，责令限期改正，逾期未改正的，处一千元以上五千元以下罚款；违反第五项规定的，责令限期改正，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4a0e015fb313_41 := inBand 100000 500000
theorem rule_4a0e015fb313_41 (fen : Nat) :
    check_4a0e015fb313_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4a0e015fb313_41 99999, check_4a0e015fb313_41 100000, check_4a0e015fb313_41 500000, check_4a0e015fb313_41 500001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第四十二条　单位或者个人维修、装饰房屋产生的建筑垃圾，应当堆放在物业服务企业或者居（村）民委员会指定的地点。
违反前款规定的，责令限期改正；逾期未改正的，对单位处五千元以上五万元以下罚款，对个人处二十元以上二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4a0e015fb313_42 := inBand 500000 5000000
theorem rule_4a0e015fb313_42 (fen : Nat) :
    check_4a0e015fb313_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4a0e015fb313_42 499999, check_4a0e015fb313_42 500000, check_4a0e015fb313_42 5000000, check_4a0e015fb313_42 5000001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第四十三条　运输单位运输建筑垃圾，应当遵守下列规定：
（一）按规定的时间、路线行驶；
（二）驶离现场的车辆清洗干净，不得带泥上路；
（三）随车携带建筑垃圾处置核准文件；
（四）按指定地点消纳，不得沿途丢弃、遗撒、随意倾倒。
违反前款第一项至第三项规定的，责令改正，处五百元以上五千元以下罚款。违反第四项规定，沿途丢弃、遗撒、随意倾倒的，责令限期清理；逾期未清理的，可以代为清理，所需费用由违法行为人承担，处五千元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4a0e015fb313_43 := inBand 50000 500000
theorem rule_4a0e015fb313_43 (fen : Nat) :
    check_4a0e015fb313_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4a0e015fb313_43 49999, check_4a0e015fb313_43 50000, check_4a0e015fb313_43 500000, check_4a0e015fb313_43 500001) =
    (false, true, true, false) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第四十四条　建筑垃圾消纳单位应当遵守以下规定：
（一）不得受纳除建筑垃圾以外的废弃物；
（二）入场建筑垃圾及时推平碾压；
（三）保持场内环境和进场道路整洁；
（四）根据消纳容量受纳建筑垃圾，不得超负荷消纳；
（五）对所消纳的建筑垃圾，向运输单位出具建筑垃圾消纳凭证；
（六）记录进入消纳场所的运输车辆、受纳建筑垃圾数量等情况。
违反前款第一项、第四项规定的，责令限期改正，处五千元以上一万元以下罚款；违反前款第二项、第三项、第五项和第六项规定的，责令限期改正，处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_4a0e015fb313_44 := inBand 500000 1000000
theorem rule_4a0e015fb313_44 (fen : Nat) :
    check_4a0e015fb313_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4a0e015fb313_44 499999, check_4a0e015fb313_44 500000, check_4a0e015fb313_44 1000000, check_4a0e015fb313_44 1000001) =
    (false, true, true, false) := by decide

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文
第三十七条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_4464008d9449_37 := reached 20241201
theorem rule_4464008d9449_37 (d : Nat) (h : check_4464008d9449_37 d) (later : Nat) (le : d ≤ later) :
    check_4464008d9449_37 later := reached_later h le
example : ¬ check_4464008d9449_37 20241130 ∧ check_4464008d9449_37 20241201 := by
  unfold check_4464008d9449_37 reached
  decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文
第四十九条　城市轨道交通建设单位或者运营单位违反本条例规定，有下列行为之一的，由住房和城乡建设或者交通运输主管部门责令限期改正，处一万元以上十万元以下罚款：
（一）违反本条例第二十三条规定，未设置保护区提示或者警示标志，或者未对保护区提示或者警示标志进行养护的；
（二）违反本条例第三十五条规定，未对城市轨道交通地面线路、车辆段、停车场实行封闭管理，或者未在高架线路设施上设置警示标志的；
（三）违反本条例第四十一条第一款规定，未建立或者未落实日常巡查制度的。
任一情形 · 「城市轨道交通建设单位或者运营单位违反本条例规定，有下列行为之一的，由住房和城乡建设或者交通运输主管部门责令限期改正，处一万元以上十万元以下罚款：」
-/
def check_b709531ec42e_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b709531ec42e_49 (x1 x2 x3 : Bool) :
    check_b709531ec42e_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b709531ec42e_49, and_assoc]
example : (check_b709531ec42e_49 false false false, check_b709531ec42e_49 false false true, check_b709531ec42e_49 true false false) =
    (false, true, true) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文
第五十条　违反本条例第三十二条、第三十三条规定，实施危及或者可能危及城市轨道交通运营安全、城市轨道交通设施设备安全行为的，除法律、法规另有规定外，由城市轨道交通建设单位或者运营单位进行劝阻和制止，未构成违反治安管理行为的，由交通运输主管部门责令改正，可以对个人处五百元以上五千元以下罚款，对单位处五千元以上三万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_b709531ec42e_50 := inBand 50000 500000
theorem rule_b709531ec42e_50 (fen : Nat) :
    check_b709531ec42e_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b709531ec42e_50 49999, check_b709531ec42e_50 50000, check_b709531ec42e_50 500000, check_b709531ec42e_50 500001) =
    (false, true, true, false) := by decide

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文
第四十二条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_bc11b548a2a2_42 := reached 20230701
theorem rule_bc11b548a2a2_42 (d : Nat) (h : check_bc11b548a2a2_42 d) (later : Nat) (le : d ≤ later) :
    check_bc11b548a2a2_42 later := reached_later h le
example : ¬ check_bc11b548a2a2_42 20230630 ∧ check_bc11b548a2a2_42 20230701 := by
  unfold check_bc11b548a2a2_42 reached
  decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第二十一条　发现居住出租房屋具有下列情形之一，不及时消除火灾隐患可能严重威胁公共安全的，消防管理部门应当依法对危险部位采取临时查封措施，出租人和承租人应当及时消除安全隐患：
（一）疏散通道、安全出口数量不足或者严重堵塞，已不具备安全疏散条件的；
（二）群租房违反消防安全规定，使用、储存易燃易爆危险品的；
（三）群租房违反消防技术标准，采用易燃材料装修，可能导致重大人员伤亡的。
任一情形 · 「发现居住出租房屋具有下列情形之一，不及时消除火灾隐患可能严重威胁公共安全的，消防管理部门应当依法对危险部位采取临时查封措施，出租人和承租人应当及时消除安全隐患：」
-/
def check_b2492acd9a8e_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b2492acd9a8e_21 (x1 x2 x3 : Bool) :
    check_b2492acd9a8e_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b2492acd9a8e_21, and_assoc]
example : (check_b2492acd9a8e_21 false false false, check_b2492acd9a8e_21 false false true, check_b2492acd9a8e_21 true false false) =
    (false, true, true) := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第二十三条　承租人违反本规定第十二条第一款第七项规定，留宿无有效身份证明人员的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b2492acd9a8e_23 := inBand 20000 50000
theorem rule_b2492acd9a8e_23 (fen : Nat) :
    check_b2492acd9a8e_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b2492acd9a8e_23 19999, check_b2492acd9a8e_23 20000, check_b2492acd9a8e_23 50000, check_b2492acd9a8e_23 50001) =
    (false, true, true, false) := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第二十四条　出租人有下列行为之一的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款：
（一）违反本规定第十三条第二款第三项规定，未在疏散通道设置应急照明设施的；
（二）违反本规定第十六条第一款规定，未按时报送居住房屋出租登记信息的。
出租人违反本规定第十三条第二款第五项规定，未按要求安装、运行视频监控，或者保存信息少于三十日的，由公安机关责令限期改正，逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b2492acd9a8e_24 := inBand 20000 50000
theorem rule_b2492acd9a8e_24 (fen : Nat) :
    check_b2492acd9a8e_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b2492acd9a8e_24 19999, check_b2492acd9a8e_24 20000, check_b2492acd9a8e_24 50000, check_b2492acd9a8e_24 50001) =
    (false, true, true, false) := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第二十五条　出租人有下列行为之一的，由消防管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款：
（一）违反本规定第十四条第二项规定，出租原规划为非居住用途的地下室或者半地下室用于居住的；
（二）违反本规定第十四条第三项规定，出租通天式自建房六层以上房间用于居住的；
（三）违反本规定第十四条第四项规定，出租同一建筑物内设置生产、储存、经营易燃易爆危险品场所的房屋用于居住的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b2492acd9a8e_25 := inBand 1000000 5000000
theorem rule_b2492acd9a8e_25 (fen : Nat) :
    check_b2492acd9a8e_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b2492acd9a8e_25 999999, check_b2492acd9a8e_25 1000000, check_b2492acd9a8e_25 5000000, check_b2492acd9a8e_25 5000001) =
    (false, true, true, false) := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文
第十三条　住宅小区配套建设的居家养老服务用房经验收合格后两个月内，建设单位应当按照土地使用权出让合同等约定，将居家养老服务用房以及有关建设资料移交给所在地乡（镇）人民政府、街道办事处，并协助办理不动产登记。乡（镇）人民政府、街道办事处应当及时接收，并在接收后十五个工作日内，将移交信息报送当地民政部门。
工作日数余量 · 「十五个工作日内」
-/
def check_173307afd12c_13 := remaining .workday 15
theorem rule_173307afd12c_13 (used : Nat) :
    (∃ r : Int, check_173307afd12c_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_173307afd12c_13 .workday 14, check_173307afd12c_13 .workday 15, check_173307afd12c_13 .workday 16, check_173307afd12c_13 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文
第四十四条　违反本条例第十八条规定，未经批准擅自拆除居家养老服务用房的，由民政部门责令限期改正；逾期未改正的，处五万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_173307afd12c_44 := inBand 5000000 50000000
theorem rule_173307afd12c_44 (fen : Nat) :
    check_173307afd12c_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_173307afd12c_44 4999999, check_173307afd12c_44 5000000, check_173307afd12c_44 50000000, check_173307afd12c_44 50000001) =
    (false, true, true, false) := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文
第四十八条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_173307afd12c_48 := reached 20220501
theorem rule_173307afd12c_48 (d : Nat) (h : check_173307afd12c_48 d) (later : Nat) (le : d ≤ later) :
    check_173307afd12c_48 later := reached_later h le
example : ¬ check_173307afd12c_48 20220430 ∧ check_173307afd12c_48 20220501 := by
  unfold check_173307afd12c_48 reached
  decide

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文
第十七条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_027ae7662446_17 := reached 20240701
theorem rule_027ae7662446_17 (d : Nat) (h : check_027ae7662446_17 d) (later : Nat) (le : d ≤ later) :
    check_027ae7662446_17 later := reached_later h le
example : ¬ check_027ae7662446_17 20240630 ∧ check_027ae7662446_17 20240701 := by
  unfold check_027ae7662446_17 reached
  decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文
第二十八条　违反本条例第八条第三项规定，在城市、镇建成区内携带犬只出户未采取束牵引带等安全措施的，由综合行政执法部门责令改正，可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_25db63ff0069_28 := inBand 10000 50000
theorem rule_25db63ff0069_28 (fen : Nat) :
    check_25db63ff0069_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_25db63ff0069_28 9999, check_25db63ff0069_28 10000, check_25db63ff0069_28 50000, check_25db63ff0069_28 50001) =
    (false, true, true, false) := by decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文
第三十条　违反本条例第九条第一项规定，驾驶机动车行经积水路段未减速慢行，影响其他车辆或者行人安全的，由公安机关交通管理部门处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_25db63ff0069_30 := inBand 2000 20000
theorem rule_25db63ff0069_30 (fen : Nat) :
    check_25db63ff0069_30 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_25db63ff0069_30 1999, check_25db63ff0069_30 2000, check_25db63ff0069_30 20000, check_25db63ff0069_30 20001) =
    (false, true, true, false) := by decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文
第三十一条　违反本条例第九条第七项规定，行人通过路口或者横过道路时浏览手机等电子设备、嬉闹、停留，影响其他车辆或者行人通行的，由公安机关交通管理部门给予警告，或者处五元以上五十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_25db63ff0069_31 := inBand 500 5000
theorem rule_25db63ff0069_31 (fen : Nat) :
    check_25db63ff0069_31 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_25db63ff0069_31 499, check_25db63ff0069_31 500, check_25db63ff0069_31 5000, check_25db63ff0069_31 5001) =
    (false, true, true, false) := by decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文
第三十二条　违反本条例第十条第一项规定，在机关事业单位、学校、医院、商场、星级宾馆、文化体育场馆的室内公共场所以及电梯、公共交通工具吸烟的，由卫生健康部门责令改正，处五十元以上二百元以下罚款。
前款规定的相关经营管理单位对违反规定的吸烟行为不予劝阻、制止或劝阻不力的，由卫生健康部门给予警告，处五百元以上五千元以下罚款；其中互联网上网服务营业场所经营单位对其营业场所内的吸烟行为不予制止的，由公安机关、文化行政部门依照《互联网上网服务营业场所管理条例》的规定予以处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_25db63ff0069_32 := inBand 5000 20000
theorem rule_25db63ff0069_32 (fen : Nat) :
    check_25db63ff0069_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_25db63ff0069_32 4999, check_25db63ff0069_32 5000, check_25db63ff0069_32 20000, check_25db63ff0069_32 20001) =
    (false, true, true, false) := by decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文
第三十六条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_25db63ff0069_36 := reached 20201001
theorem rule_25db63ff0069_36 (d : Nat) (h : check_25db63ff0069_36 d) (later : Nat) (le : d ≤ later) :
    check_25db63ff0069_36 later := reached_later h le
example : ¬ check_25db63ff0069_36 20200930 ∧ check_25db63ff0069_36 20201001 := by
  unfold check_25db63ff0069_36 reached
  decide

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文
第十六条　违反本规定第六条第一款、第二款、第三款规定，公共场所管理单位未按照规定建设母婴室的，由卫生健康部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f51160a49b48_16 := inBand 1000000 3000000
theorem rule_f51160a49b48_16 (fen : Nat) :
    check_f51160a49b48_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f51160a49b48_16 999999, check_f51160a49b48_16 1000000, check_f51160a49b48_16 3000000, check_f51160a49b48_16 3000001) =
    (false, true, true, false) := by decide

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文
第十七条　违反本规定第十条第一款第一项、第三项、第四项、第六项规定，公共场所母婴设施管理责任人未按照规定建立使用管理制度、明确日常管理人员、开放母婴设施、定期清洁消毒和安全检查、公布相关信息的，由卫生健康部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
违反本规定第十条第一款第二项规定，公共场所母婴设施管理责任人将母婴室挪作他用的，由卫生健康部门责令改正；拒不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_f51160a49b48_17 := inBand 50000 500000
theorem rule_f51160a49b48_17 (fen : Nat) :
    check_f51160a49b48_17 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f51160a49b48_17 49999, check_f51160a49b48_17 50000, check_f51160a49b48_17 500000, check_f51160a49b48_17 500001) =
    (false, true, true, false) := by decide

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文
第三十二条　违反本条例第十八条第二款第一项规定，刻划、涂污、损坏物质文化资源本体及其附属设施尚不严重的，由文化旅游主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款；造成严重后果的，处五千元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_ac19a48ff19b_32 := inBand 50000 500000
theorem rule_ac19a48ff19b_32 (fen : Nat) :
    check_ac19a48ff19b_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ac19a48ff19b_32 49999, check_ac19a48ff19b_32 50000, check_ac19a48ff19b_32 500000, check_ac19a48ff19b_32 500001) =
    (false, true, true, false) := by decide

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文
第二十七条　本规定自2025年10月1日起施行。
施行日 · 「本规定自2025年10月1日起施行。」
-/
def check_938631de3541_27 := reached 20251001
theorem rule_938631de3541_27 (d : Nat) (h : check_938631de3541_27 d) (later : Nat) (le : d ≤ later) :
    check_938631de3541_27 later := reached_later h le
example : ¬ check_938631de3541_27 20250930 ∧ check_938631de3541_27 20251001 := by
  unfold check_938631de3541_27 reached
  decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第十一条　新建物业的物业管理区域一般根据建设用地宗地范围划定；分期开发建设的物业，配套设施设备和相关场地能够分割并独立使用的，可以划定为不同的物业管理区域；两宗以上相邻的物业，配套设施设备和物业服务用房共用的，应当划定为一个物业管理区域。
自然资源和规划主管部门在审查建设工程设计方案时，应当征求物业主管部门对物业共用设施设备和物业服务用房配置的意见。
建设单位应当在取得建设工程规划许可证之日起三十日内，向物业所在地物业主管部门书面申请核定物业管理区域。物业主管部门应当在收到申请之日起十个工作日内，通过政务信息共享方式获取建设工程设计方案、总平面图和建设工程规划许可证以及附件、附图等相关资料，核定物业管理区域并书面告知建设单位。
新建物业出售时，建设单位应当将物业管理区域的四至范围及附图在买卖合同中明示。
日数余量 · 「三十日内」
-/
def check_2a6797460486_11 := remaining .day 30
theorem rule_2a6797460486_11 (used : Nat) :
    (∃ r : Int, check_2a6797460486_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2a6797460486_11 .day 29, check_2a6797460486_11 .day 30, check_2a6797460486_11 .day 31, check_2a6797460486_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第十五条　首次业主大会筹备组成立后，应当及时通知建设单位，建设单位应当在收到通知之日起五个工作日内向业主大会筹备组报送下列文件资料：
（一）房屋及建筑物面积清册；
（二）业主名册；
（三）建筑竣工总平面图；
（四）共用设施设备清单；
（五）物业服务用房配置资料；
（六）其他有关的文件资料。
工作日数余量 · 「五个工作日内」
-/
def check_2a6797460486_15 := remaining .workday 5
theorem rule_2a6797460486_15 (used : Nat) :
    (∃ r : Int, check_2a6797460486_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2a6797460486_15 .workday 4, check_2a6797460486_15 .workday 5, check_2a6797460486_15 .workday 6, check_2a6797460486_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第二十条　业主委员会及其成员不得有下列行为：
（一）阻挠、抗拒业主大会行使职权或者拒不执行业主大会决定；
（二）侵占、挪用业主共有财物；
（三）利用职务之便，索取或者收受物业服务人、有利害关系的单位和个人提供的财物，或者谋取可能妨碍公正履行职务的其他利益；
（四）向为本物业管理区域提供服务的物业服务人推销业务、销售商品；
（五）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（六）违反规定擅自使用业主大会或者业主委员会印章；
（七）业主大会改选后或者业主委员会成员职务终止后拒不移交其所保管的属于全体业主所有的财物、印章以及有关财务凭证、档案等文件资料；
（八）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（九）其他损害业主共同利益或者可能妨碍公正履职的行为。
禁止行为 · 「业主委员会及其成员不得有下列行为：」
-/
def check_2a6797460486_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2a6797460486_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2a6797460486_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2a6797460486_20, and_assoc]
example : (check_2a6797460486_20 false false false false false false false false false, check_2a6797460486_20 false false false false false false false false true, check_2a6797460486_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第二十八条　有下列情形之一的，街道办事处、乡（镇）人民政府可以组织成立物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，经有关单位指导后未能成立的；
（三）业主大会成立后，未能选举产生业主委员会的；
（四）业主委员会任期届满或者成员人数不足二分之一等需要重新选举业主委员会，经有关单位指导后未能选举产生的。
任一情形 · 「有下列情形之一的，街道办事处、乡（镇）人民政府可以组织成立物业管理委员会：」
-/
def check_2a6797460486_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2a6797460486_28 (x1 x2 x3 x4 : Bool) :
    check_2a6797460486_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2a6797460486_28, and_assoc]
example : (check_2a6797460486_28 false false false false, check_2a6797460486_28 false false false true, check_2a6797460486_28 true false false false) =
    (false, true, true) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第三十一条　建设单位、物业服务人或者业主委员会应当在物业管理委员会成立之日起十日内将其保管的有关财务凭证、档案等文件资料、印章以及其他属于全体业主所有的财物移交物业管理委员会。
日数余量 · 「十日内」
-/
def check_2a6797460486_31 := remaining .day 10
theorem rule_2a6797460486_31 (used : Nat) :
    (∃ r : Int, check_2a6797460486_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2a6797460486_31 .day 9, check_2a6797460486_31 .day 10, check_2a6797460486_31 .day 11, check_2a6797460486_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第三十二条　新建物业应当实行前期物业管理。住宅物业的建设单位对前期物业管理应当通过招标投标方式选聘物业服务人，投标人少于三个或者物业管理区域建筑面积不足五万平方米的，可以采用协议方式选聘物业服务人。
建设单位根据前款规定采用协议方式选聘物业服务人的，应当报物业所在地物业主管部门批准。物业所在地物业主管部门应当自收到申请之日起五个工作日内作出决定并书面通知建设单位。物业主管部门应当对协议选聘过程加强监管。
提倡业主大会通过公开、公平、公正的市场竞争机制选择物业服务人。
市物业主管部门应当建立物业管理招标平台，为建设单位、业主大会通过市场竞争机制选聘物业服务人提供便利。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_2a6797460486_32 := remaining .workday 5
theorem rule_2a6797460486_32 (used : Nat) :
    (∃ r : Int, check_2a6797460486_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2a6797460486_32 .workday 4, check_2a6797460486_32 .workday 5, check_2a6797460486_32 .workday 6, check_2a6797460486_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第三十七条　物业服务合同期限届满前九十日，业主委员会应当组织召开业主大会决定续聘或者重新选聘物业服务人，并将决定书面告知物业服务人。
业主大会决定续聘的，业主委员会应当在物业服务合同期限届满前与物业服务人续签物业服务合同；决定解聘的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。物业服务人应当在约定期限或者合同终止之日起十五日内退出物业服务区域并办理交接手续，不得以业主欠交物业服务费、物业管理工作未完成、债务纠纷未解决、部分物业权属存在争议或者对业主组织决定有异议等理由拒绝退出或者拒绝办理交接手续。
物业服务人不同意续聘的，应当在物业服务合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。物业服务合同期限届满，业主大会尚未选聘新的物业服务人，也未作出自行管理决定的，原物业服务人应当向物业所在地物业主管部门报告。物业主管部门接到报告后，应当会同街道办事处、乡（镇）人民政府、社区居民委员会到物业所在地听取业主、业主委员会和物业服务人的意见，指导业主大会选聘新的物业服务人。
日数余量 · 「十五日内」
-/
def check_2a6797460486_37 := remaining .day 15
theorem rule_2a6797460486_37 (used : Nat) :
    (∃ r : Int, check_2a6797460486_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2a6797460486_37 .day 14, check_2a6797460486_37 .day 15, check_2a6797460486_37 .day 16, check_2a6797460486_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第五十四条　建设单位违反本条例第十五条规定，未在规定期限内向业主大会筹备组报送有关资料的，由物业主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2a6797460486_54 := inBand 1000000 10000000
theorem rule_2a6797460486_54 (fen : Nat) :
    check_2a6797460486_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2a6797460486_54 999999, check_2a6797460486_54 1000000, check_2a6797460486_54 10000000, check_2a6797460486_54 10000001) =
    (false, true, true, false) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第五十五条　业主委员会成员违反本条例第二十条第一项至第七项规定，实施相关禁止行为的，由物业主管部门责令改正，没收违法所得；逾期未改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2a6797460486_55 := inBand 100000 1000000
theorem rule_2a6797460486_55 (fen : Nat) :
    check_2a6797460486_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2a6797460486_55 99999, check_2a6797460486_55 100000, check_2a6797460486_55 1000000, check_2a6797460486_55 1000001) =
    (false, true, true, false) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第五十六条　业主或者非业主使用人违反本条例第四十条第一款第三项规定，将阳台或者无防水要求的房间改为卫生间、厨房，或者将卫生间改在下层住户的卧室、客厅、餐厅、书房和厨房上方的，由物业主管部门责令限期改正，恢复原状，可以处一万元以上五万元以下罚款；情节严重的，可以处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2a6797460486_56 := inBand 1000000 5000000
theorem rule_2a6797460486_56 (fen : Nat) :
    check_2a6797460486_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2a6797460486_56 999999, check_2a6797460486_56 1000000, check_2a6797460486_56 5000000, check_2a6797460486_56 5000001) =
    (false, true, true, false) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第五十七条　物业服务人有下列行为之一的，由物业主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款：
（一）违反本条例第三十四条规定，未在物业管理区域内的显著位置公示或者未通过电子信息技术方式告知全体业主有关物业服务信息的；
（二）违反本条例第三十六条第四款规定，采取停止供水、供电、供气或者暴力胁迫等方式催缴物业服务费的；
（三）违反本条例第四十四条第二款规定，向业主、非业主使用人指定装修企业或者要求业主、非业主使用人购买指定装修材料的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_2a6797460486_57 := inBand 500000 5000000
theorem rule_2a6797460486_57 (fen : Nat) :
    check_2a6797460486_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2a6797460486_57 499999, check_2a6797460486_57 500000, check_2a6797460486_57 5000000, check_2a6797460486_57 5000001) =
    (false, true, true, false) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第五十八条　物业服务人有下列行为之一的，由物业主管部门责令限期改正；逾期不改正的，对物业服务人予以通报，处一万元以上十万元以下罚款：
（一）违反本条例第三十七条第二款规定，未在期限内退出物业服务区域的；
（二）违反本条例第三十八条第一款规定，不移交相关财物和资料或者拒绝配合查验的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2a6797460486_58 := inBand 1000000 10000000
theorem rule_2a6797460486_58 (fen : Nat) :
    check_2a6797460486_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2a6797460486_58 999999, check_2a6797460486_58 1000000, check_2a6797460486_58 10000000, check_2a6797460486_58 10000001) =
    (false, true, true, false) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文
第二十条　电梯维护保养单位应当在本市设置固定办公场所，配备相应的作业人员、设备和设施。
在本市首次开展维护保养业务时，应当将维护保养单位名称、人员情况和联系方式等信息报告市特种设备安全监督管理部门，相关信息发生变更的，应当在变更之日起三十日内报市特种设备安全监督管理部门。
市特种设备安全监督管理部门应当建立完善电梯维护保养单位信用评价体系，加强对电梯维护保养单位的监管。
电梯维护保养单位的登记信息和信用评价结果应当向社会公布。
日数余量 · 「三十日内」
-/
def check_8fe19cdc3d45_20 := remaining .day 30
theorem rule_8fe19cdc3d45_20 (used : Nat) :
    (∃ r : Int, check_8fe19cdc3d45_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fe19cdc3d45_20 .day 29, check_8fe19cdc3d45_20 .day 30, check_8fe19cdc3d45_20 .day 31, check_8fe19cdc3d45_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文
第三十三条　电梯生产单位有下列行为之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款：
（一）违反本规定第八条第二款规定，电梯制造单位设置技术障碍影响电梯正常使用和维护保养的；
（二）违反本规定第二十八条第一款规定，电梯制造单位未配备监测装置或者预留数据接口的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8fe19cdc3d45_33 := inBand 1000000 10000000
theorem rule_8fe19cdc3d45_33 (fen : Nat) :
    check_8fe19cdc3d45_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8fe19cdc3d45_33 999999, check_8fe19cdc3d45_33 1000000, check_8fe19cdc3d45_33 10000000, check_8fe19cdc3d45_33 10000001) =
    (false, true, true, false) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文
第三十四条　电梯管理责任人有下列行为之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款：
（一）违反本规定第十四条第三项规定，未保持应急通道畅通的；
（二）违反本规定第十四条第四项、第六项规定，未履行相关义务的；
（三）违反本规定第十四条第五项规定，在电梯停止运行时，未及时检查电梯轿厢，导致乘客滞留，尚不构成事故的；
（四）违反本规定第三十条第二款规定，接到电梯乘客被困报警后未立即赶赴现场实施救援，尚不构成事故的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8fe19cdc3d45_34 := inBand 1000000 10000000
theorem rule_8fe19cdc3d45_34 (fen : Nat) :
    check_8fe19cdc3d45_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8fe19cdc3d45_34 999999, check_8fe19cdc3d45_34 1000000, check_8fe19cdc3d45_34 10000000, check_8fe19cdc3d45_34 10000001) =
    (false, true, true, false) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文
第三十五条　电梯维护保养单位有下列行为之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款；有违法所得的，没收违法所得：
（一）违反本规定第二十一条第一项规定，分包、转包电梯维护保养业务的；
（二）违反本规定第二十一条第三项规定，设置技术障碍，影响电梯正常使用的；
（三）违反本规定第二十一条第五项规定，未对电梯维护保养质量和行为实施监控，或者未在电梯显著位置公布最近一次维护保养信息以及下次维护保养时间的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8fe19cdc3d45_35 := inBand 1000000 10000000
theorem rule_8fe19cdc3d45_35 (fen : Nat) :
    check_8fe19cdc3d45_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8fe19cdc3d45_35 999999, check_8fe19cdc3d45_35 1000000, check_8fe19cdc3d45_35 10000000, check_8fe19cdc3d45_35 10000001) =
    (false, true, true, false) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文
第三十六条　本规定自2018年3月1日起施行。
施行日 · 「本规定自2018年3月1日起施行。」
-/
def check_8fe19cdc3d45_36 := reached 20180301
theorem rule_8fe19cdc3d45_36 (d : Nat) (h : check_8fe19cdc3d45_36 d) (later : Nat) (le : d ≤ later) :
    check_8fe19cdc3d45_36 later := reached_later h le
example : ¬ check_8fe19cdc3d45_36 20180228 ∧ check_8fe19cdc3d45_36 20180301 := by
  unfold check_8fe19cdc3d45_36 reached
  decide

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文
第二十五条　违反本条例第十二条第一款第一项规定，在饮用水水源一级保护区内组织进行野炊、放生的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人在饮用水水源一级保护区内野炊、放生的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
违反本条例第十二条第一款第一项规定，在饮用水水源一级保护区内停泊与保护水源无关的浮动设施的，由海事管理机构责令改正，处五千元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_b34c6488b7fd_25 := inBand 2000000 10000000
theorem rule_b34c6488b7fd_25 (fen : Nat) :
    check_b34c6488b7fd_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b34c6488b7fd_25 1999999, check_b34c6488b7fd_25 2000000, check_b34c6488b7fd_25 10000000, check_b34c6488b7fd_25 10000001) =
    (false, true, true, false) := by decide

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文
第二十五条　任何单位和个人违反本条例第二十二条第一款规定，不予配合登记的，由临海市文物行政部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
建设、施工单位和个人违反本条例第二十二条第二款规定的，由临海市文物行政部门处五百元以上五千元以下罚款；情节严重的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_898bf84f1a66_25 := inBand 500000 5000000
theorem rule_898bf84f1a66_25 (fen : Nat) :
    check_898bf84f1a66_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_898bf84f1a66_25 499999, check_898bf84f1a66_25 500000, check_898bf84f1a66_25 5000000, check_898bf84f1a66_25 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
