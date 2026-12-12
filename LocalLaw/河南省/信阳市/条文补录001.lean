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

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第二十条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的行为；
（二）占用保护发展规划确定保留的园林绿地、林地、湿地、古树名木、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）其他严重损害传统村落的行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_ef7065c37e97_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ef7065c37e97_20 (x1 x2 x3 x4 : Bool) :
    check_ef7065c37e97_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ef7065c37e97_20, and_assoc]
example : (check_ef7065c37e97_20 false false false false, check_ef7065c37e97_20 false false false true, check_ef7065c37e97_20 true false false false) =
    (false, true, true) := by decide

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第三十八条　违反本条例第二十条规定，由城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成无法恢复严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处二万元以上五万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_ef7065c37e97_38 := inBand 20000000 50000000
theorem rule_ef7065c37e97_38 (fen : Nat) :
    check_ef7065c37e97_38 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_ef7065c37e97_38 19999999, check_ef7065c37e97_38 20000000, check_ef7065c37e97_38 50000000, check_ef7065c37e97_38 50000001) =
    (false, true, true, false) := by decide

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第四十条　违反本条例规定，在传统村落保护范围内有下列行为之一的，由城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二万元以上五万元以下的罚款，对个人并处五千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）改变园林绿地、河湖水系等自然状态的；
（二）未经批准举办大型活动的；
（三）擅自对传统建筑进行外部修缮装饰、添加设施以及改变传统建筑的结构或者使用性质的；
（四）其他影响传统村落传统格局、历史风貌或者传统建筑的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_ef7065c37e97_40 := inBand 2000000 5000000
theorem rule_ef7065c37e97_40 (fen : Nat) :
    check_ef7065c37e97_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_ef7065c37e97_40 1999999, check_ef7065c37e97_40 2000000, check_ef7065c37e97_40 5000000, check_ef7065c37e97_40 5000001) =
    (false, true, true, false) := by decide

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第四十一条　在传统村落保护范围内有下列行为之一的，由传统村落所在地乡（镇）人民政府按照下列规定给予处罚：
（一）在建筑物、构筑物、树木及各种保护设施上涂污、刻划、张贴或者攀爬等造成损坏的，责令限期修复或者赔偿损失，可以并处五百元以下的罚款；
（二）擅自在传统村落内的公共场所修建临时建筑物、构筑物和其他设施的，责令限期拆除，可以并处二百元以上五百元以下的罚款。
任一情形 · 「在传统村落保护范围内有下列行为之一的，由传统村落所在地乡（镇）人民政府按照下列规定给予处罚：」
-/
def check_ef7065c37e97_41 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ef7065c37e97_41 (x1 x2 : Bool) :
    check_ef7065c37e97_41 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ef7065c37e97_41]
example : (check_ef7065c37e97_41 false false, check_ef7065c37e97_41 false true, check_ef7065c37e97_41 true false) =
    (false, true, true) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第十九条　承接查验完成后，建设单位应当与物业服务人签订物业承接查验协议，并自协议签订之日起十日内办理物业交接手续，签订书面物业交接记录，向物业服务人移交物业管理用房以及其他物业共用部位、共用设施设备。
物业服务人擅自承接未经查验或者承接不符合交付条件的物业，因物业共用部位、共用设施设备缺陷给业主造成损害的，应当依法承担相应的赔偿责任。
日数余量 · 「自协议签订之日起十日内」
-/
def check_f56bef3f9b7c_19 := remaining .day 10
theorem rule_f56bef3f9b7c_19 (used : Nat) :
    (∃ r : Int, check_f56bef3f9b7c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f56bef3f9b7c_19 .day 9, check_f56bef3f9b7c_19 .day 10, check_f56bef3f9b7c_19 .day 11, check_f56bef3f9b7c_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第二十条　物业服务人应当自物业交接后三十日内，向物业所在地的县、区人民政府物业管理主管部门办理备案手续。
备案后五日内，建设单位和物业服务人应当将物业承接查验备案情况在物业管理区域内显著位置公示。
日数余量 · 「三十日内」
-/
def check_f56bef3f9b7c_20 := remaining .day 30
theorem rule_f56bef3f9b7c_20 (used : Nat) :
    (∃ r : Int, check_f56bef3f9b7c_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f56bef3f9b7c_20 .day 29, check_f56bef3f9b7c_20 .day 30, check_f56bef3f9b7c_20 .day 31, check_f56bef3f9b7c_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第二十二条　业主可以自行管理物业，也可以委托物业服务人提供物业服务。业主委托服务的，一个物业管理区域由一个物业服务人提供物业服务。
委托物业服务人的，物业服务人应当确定该物业管理区域的项目负责人，自项目负责人到岗之日起七日内将其基本信息报送县、区人民政府物业管理主管部门，并在物业管理区域内显著位置公示。
日数余量 · 「自项目负责人到岗之日起七日内」
-/
def check_f56bef3f9b7c_22 := remaining .day 7
theorem rule_f56bef3f9b7c_22 (used : Nat) :
    (∃ r : Int, check_f56bef3f9b7c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f56bef3f9b7c_22 .day 6, check_f56bef3f9b7c_22 .day 7, check_f56bef3f9b7c_22 .day 8, check_f56bef3f9b7c_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第三十九条　违反本条例第二十八条第三款规定的，由物业管理主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f56bef3f9b7c_39 := inBand 1000000 5000000
theorem rule_f56bef3f9b7c_39 (fen : Nat) :
    check_f56bef3f9b7c_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f56bef3f9b7c_39 999999, check_f56bef3f9b7c_39 1000000, check_f56bef3f9b7c_39 5000000, check_f56bef3f9b7c_39 5000001) =
    (false, true, true, false) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第四十一条　违反本条例第三十条第一款规定，物业服务人未建立和妥善保存物业档案的，由物业管理主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f56bef3f9b7c_41 := inBand 500000 1000000
theorem rule_f56bef3f9b7c_41 (fen : Nat) :
    check_f56bef3f9b7c_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f56bef3f9b7c_41 499999, check_f56bef3f9b7c_41 500000, check_f56bef3f9b7c_41 1000000, check_f56bef3f9b7c_41 1000001) =
    (false, true, true, false) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第四十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_f56bef3f9b7c_44 := reached 20251001
theorem rule_f56bef3f9b7c_44 (d : Nat) (h : check_f56bef3f9b7c_44 d) (later : Nat) (le : d ≤ later) :
    check_f56bef3f9b7c_44 later := reached_later h le
example : ¬ check_f56bef3f9b7c_44 20250930 ∧ check_f56bef3f9b7c_44 20251001 := by
  unfold check_f56bef3f9b7c_44 reached
  decide

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文
第三十四条　违反本条例第十七条规定情形之一的，由市场监督管理部门责令停止违法行为，没收伪造、擅自制造的信阳毛尖防伪溯源专用标识及工具，没有违法所得的，可以处五千元以上五万元以下的罚款；违法所得不足五万元的，没收违法所得，可以并处五万元以上二十万元以下的罚款；违法所得五万元以上的，没收违法所得，可以并处违法所得五倍以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c7aa218003b2_34 := inBand 500000 5000000
theorem rule_c7aa218003b2_34 (fen : Nat) :
    check_c7aa218003b2_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c7aa218003b2_34 499999, check_c7aa218003b2_34 500000, check_c7aa218003b2_34 5000000, check_c7aa218003b2_34 5000001) =
    (false, true, true, false) := by decide

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文
第三十六条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_c7aa218003b2_36 := reached 20231201
theorem rule_c7aa218003b2_36 (d : Nat) (h : check_c7aa218003b2_36 d) (later : Nat) (le : d ≤ later) :
    check_c7aa218003b2_36 later := reached_later h le
example : ¬ check_c7aa218003b2_36 20231130 ∧ check_c7aa218003b2_36 20231201 := by
  unfold check_c7aa218003b2_36 reached
  decide

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文
第三十九条　违反本条例第二十四条规定，停车场经营者未按照规定进行备案的，由城市管理部门责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_878f8b2750ab_39 := inBand 100000 300000
theorem rule_878f8b2750ab_39 (fen : Nat) :
    check_878f8b2750ab_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_878f8b2750ab_39 99999, check_878f8b2750ab_39 100000, check_878f8b2750ab_39 300000, check_878f8b2750ab_39 300001) =
    (false, true, true, false) := by decide

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文
第四十条　违反本条例第三十二条第二项、第四项规定的，由公安机关交通管理部门责令限期改正；逾期不改正的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_878f8b2750ab_40 := inBand 50000 200000
theorem rule_878f8b2750ab_40 (fen : Nat) :
    check_878f8b2750ab_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_878f8b2750ab_40 49999, check_878f8b2750ab_40 50000, check_878f8b2750ab_40 200000, check_878f8b2750ab_40 200001) =
    (false, true, true, false) := by decide

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文
第四十一条　违反本条例第三十六条第二款规定的，由城市管理部门责令限期改正；逾期不改正的，可以将违法停放的自行车搬离现场，并对互联网租赁自行车经营者处以三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_878f8b2750ab_41 := inBand 300000 500000
theorem rule_878f8b2750ab_41 (fen : Nat) :
    check_878f8b2750ab_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_878f8b2750ab_41 299999, check_878f8b2750ab_41 300000, check_878f8b2750ab_41 500000, check_878f8b2750ab_41 500001) =
    (false, true, true, false) := by decide

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文
第四十四条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_878f8b2750ab_44 := reached 20220601
theorem rule_878f8b2750ab_44 (d : Nat) (h : check_878f8b2750ab_44 d) (later : Nat) (le : d ≤ later) :
    check_878f8b2750ab_44 later := reached_later h le
example : ¬ check_878f8b2750ab_44 20220531 ∧ check_878f8b2750ab_44 20220601 := by
  unfold check_878f8b2750ab_44 reached
  decide

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文
第四十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_dc728825f41d_47 := reached 20250301
theorem rule_dc728825f41d_47 (d : Nat) (h : check_dc728825f41d_47 d) (later : Nat) (le : d ≤ later) :
    check_dc728825f41d_47 later := reached_later h le
example : ¬ check_dc728825f41d_47 20250228 ∧ check_dc728825f41d_47 20250301 := by
  unfold check_dc728825f41d_47 reached
  decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第二十一条　在主要街道和重点区域内，任何单位和个人不得有下列行为：
（一）擅自在道路路缘设置接坡；
（二）擅自在人行道和公共场地上设置地锁、限行桩、停车位；
（三）擅自在道路红线内设置门店踏步、化粪池；
（四）占用城市公共绿地种植瓜果蔬菜等；
（五）其他影响路面公共场地管理的行为。
禁止行为 · 「在主要街道和重点区域内，任何单位和个人不得有下列行为：」
-/
def check_e96b4b3ef705_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e96b4b3ef705_21 (x1 x2 x3 x4 x5 : Bool) :
    check_e96b4b3ef705_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e96b4b3ef705_21, and_assoc]
example : (check_e96b4b3ef705_21 false false false false false, check_e96b4b3ef705_21 false false false false true, check_e96b4b3ef705_21 true false false false false) =
    (false, true, true) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第二十八条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟头等废弃物；
（二）乱丢废电池、荧光灯管、显示屏等有毒有害物品；
（三）随意倾倒污水、污油等；
（四）向广场、花坛、绿化带、内河等扫入或者倾倒垃圾；
（五）在露天场所、垃圾收集容器内焚烧树枝、垃圾或者其他废弃物；
（六）其他影响公共场所环境卫生的行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_e96b4b3ef705_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e96b4b3ef705_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e96b4b3ef705_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e96b4b3ef705_28, and_assoc]
example : (check_e96b4b3ef705_28 false false false false false false, check_e96b4b3ef705_28 false false false false false true, check_e96b4b3ef705_28 true false false false false false) =
    (false, true, true) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第三十九条　违反本条例第十六条第二款规定的，责令有关单位和个人限期改正；逾期未改正的，处二百元以上一千元以下罚款。
违反本条例第十六条第三款规定的，责令有关单位和个人限期改正；逾期未改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e96b4b3ef705_39 := inBand 20000 100000
theorem rule_e96b4b3ef705_39 (fen : Nat) :
    check_e96b4b3ef705_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e96b4b3ef705_39 19999, check_e96b4b3ef705_39 20000, check_e96b4b3ef705_39 100000, check_e96b4b3ef705_39 100001) =
    (false, true, true, false) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第四十条　违反本条例第十九条规定，有下列行为之一的，按照以下规定处罚：
（一）违反本条第一款规定的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处五百元以上一千元以下罚款；
（二）违反本条第二款规定的，责令其停止违法行为，清除污物、污渍或者采取其他补救措施，可以并处五百元以上二千元以下罚款；
（三）违反本条第三款规定，在城市道路两侧和公共场地摆放物料的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处二百元以上一千元以下罚款；搭建建筑物、构筑物或者其他设施的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处一千元以上一万元以下罚款；
（四）违反本条第四款规定的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
任一情形 · 「违反本条例第十九条规定，有下列行为之一的，按照以下规定处罚：」
-/
def check_e96b4b3ef705_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e96b4b3ef705_40 (x1 x2 x3 x4 : Bool) :
    check_e96b4b3ef705_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e96b4b3ef705_40, and_assoc]
example : (check_e96b4b3ef705_40 false false false false, check_e96b4b3ef705_40 false false false true, check_e96b4b3ef705_40 true false false false) =
    (false, true, true) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第四十二条　违反本条例第二十一条第一项、第二项、第三项规定的，责令限期改正，并处一千元以上一万元以下罚款；违反本条第四项占用城市公共绿地种植瓜果蔬菜的，按照占用面积每平方米处二百元罚款，但罚款最高不超过二千元。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e96b4b3ef705_42 := inBand 100000 1000000
theorem rule_e96b4b3ef705_42 (fen : Nat) :
    check_e96b4b3ef705_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e96b4b3ef705_42 99999, check_e96b4b3ef705_42 100000, check_e96b4b3ef705_42 1000000, check_e96b4b3ef705_42 1000001) =
    (false, true, true, false) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第四十三条　违反本条例第二十三条第二款、第四款规定的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并处二百元以上一千元以下罚款；违反本条第二十三条第三款擅自设置大型户外广告的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并处一万元以上十万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e96b4b3ef705_43 := inBand 20000 100000
theorem rule_e96b4b3ef705_43 (fen : Nat) :
    check_e96b4b3ef705_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e96b4b3ef705_43 19999, check_e96b4b3ef705_43 20000, check_e96b4b3ef705_43 100000, check_e96b4b3ef705_43 100001) =
    (false, true, true, false) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第四十四条　违反本条例第二十六条规定的，责令其停止违法行为，清除污物、污渍或者采取其他补救措施，并处每处五十元以上二百元以下罚款，但罚款最高不超过五千元。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e96b4b3ef705_44 := inBand 5000 20000
theorem rule_e96b4b3ef705_44 (fen : Nat) :
    check_e96b4b3ef705_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e96b4b3ef705_44 4999, check_e96b4b3ef705_44 5000, check_e96b4b3ef705_44 20000, check_e96b4b3ef705_44 20001) =
    (false, true, true, false) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第四十五条　违反本条例第二十九条、第三十条规定的，责令其纠正违法行为，清除污物、污渍或者采取其他补救措施，并可以给予临时摊点的经营者警告，二十元以上五十元以下罚款；对早间、夜间小商品和餐饮服务的经营者可以处五百元以上五千元以下罚款；对举行文化商贸会展等活动的经营者或者举办者处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_e96b4b3ef705_45 := inBand 50000 500000
theorem rule_e96b4b3ef705_45 (fen : Nat) :
    check_e96b4b3ef705_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e96b4b3ef705_45 49999, check_e96b4b3ef705_45 50000, check_e96b4b3ef705_45 500000, check_e96b4b3ef705_45 500001) =
    (false, true, true, false) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第四十七条　违反本条例第三十六条第一款规定在城市建成区内饲养家禽家畜的，给予警告，责令限期处理；逾期不处理的，予以没收，可以并处禽类每只十元以上五十元以下罚款；处畜类每头五十元以上一百元以下罚款。
对宠物在道路和其他公共场所产生的粪便，饲养人未立即清除的，责令清除；拒不清除的，处一百元以上二百元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_e96b4b3ef705_47 := inBand 1000 5000
theorem rule_e96b4b3ef705_47 (fen : Nat) :
    check_e96b4b3ef705_47 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_e96b4b3ef705_47 999, check_e96b4b3ef705_47 1000, check_e96b4b3ef705_47 5000, check_e96b4b3ef705_47 5001) =
    (false, true, true, false) := by decide

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文
第二十八条　禁止下列危及排水设施安全的行为：
（一）损坏排水设施；
（二）穿凿、堵塞排水设施；
（三）向排水设施排放、倾倒有毒、易燃易爆、腐蚀性废液、废渣和泔水等物质；
（四）向排水设施倾倒垃圾、渣土、施工泥浆、污泥等废弃物；
（五）建设占压排水设施的建筑物、构筑物或者其他设施；
（六）其他危及排水设施安全的行为。
禁止行为 · 「禁止下列危及排水设施安全的行为：」
-/
def check_667813961dc9_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_667813961dc9_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_667813961dc9_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_667813961dc9_28, and_assoc]
example : (check_667813961dc9_28 false false false false false false, check_667813961dc9_28 false false false false false true, check_667813961dc9_28 true false false false false false) =
    (false, true, true) := by decide

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文
第三十一条　违反本条例第二十条规定，未经批准向排水设施排放地下水或者施工废水的，由排水主管部门责令改正，并处以二万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_667813961dc9_31 := inBand 2000000 20000000
theorem rule_667813961dc9_31 (fen : Nat) :
    check_667813961dc9_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_667813961dc9_31 1999999, check_667813961dc9_31 2000000, check_667813961dc9_31 20000000, check_667813961dc9_31 20000001) =
    (false, true, true, false) := by decide

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文
第三十四条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_667813961dc9_34 := reached 20221101
theorem rule_667813961dc9_34 (d : Nat) (h : check_667813961dc9_34 d) (later : Nat) (le : d ≤ later) :
    check_667813961dc9_34 later := reached_later h le
example : ¬ check_667813961dc9_34 20221031 ∧ check_667813961dc9_34 20221101 := by
  unfold check_667813961dc9_34 reached
  decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第二十六条　禁止擅自砍伐、移植城市树木。确需砍伐、移植的，由城市绿化行政主管部门审批。
同一建设工程项目计划砍伐、移植城市树木超过三十株或者砍伐大树（胸径二十厘米以上落叶乔木和胸径十五厘米以上常绿乔木）超过二株的，审批前建设单位应当会同城市绿化行政主管部门征求社会公众意见，并组织专家对其必要性和可行性进行论证。
砍伐、移植城市树木，施工单位应当在施工现场设立公示牌，公示行政审批内容，接受公众监督。
供水、供电、燃气、通信单位因抢险需要砍伐、移植树木或者挖掘、占用绿地的，抢险单位可以先行处理，但应当在险情排除后三日内向城市绿化行政主管部门补办有关手续。险情排除后，砍伐树木的，抢险单位应当按照本条例第二十七条第一款规定及时补植；移植树木或者挖掘、占用绿地的，抢险单位应当及时恢复原状。抢险单位不恢复的，由城市绿化行政主管部门代为恢复，费用由抢险单位承担。
日数余量 · 「三日内」
-/
def check_413eaeab29a8_26 := remaining .day 3
theorem rule_413eaeab29a8_26 (used : Nat) :
    (∃ r : Int, check_413eaeab29a8_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_413eaeab29a8_26 .day 2, check_413eaeab29a8_26 .day 3, check_413eaeab29a8_26 .day 4, check_413eaeab29a8_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第三十条　禁止下列损害城市绿化及绿化设施的行为：
（一）攀折树枝，采花摘果，偷取花木，损毁绿篱、花卉、草坪；
（二）在绿地、树池内倾倒热水、酸液、油污、含有融雪剂的积雪等妨害植物生长的物质；
（三）硬化树穴、树池，剥损树皮或者掘取树根；
（四）将非作业车辆驶入绿地或者在绿地内停放；
（五）在绿地内取土堆土、堆物堆料、养殖、放牧；
（六）在绿地内擅自设置营业摊点、搭建建（构）筑物；
（七）损毁树木支架、栏杆、标识标牌、座椅等绿化设施；
（八）未按照相关标准和技术规范截除树木主干、去除树冠；
（九）其他损坏城市绿化及绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿化及绿化设施的行为：」
-/
def check_413eaeab29a8_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_413eaeab29a8_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_413eaeab29a8_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_413eaeab29a8_30, and_assoc]
example : (check_413eaeab29a8_30 false false false false false false false false false, check_413eaeab29a8_30 false false false false false false false false true, check_413eaeab29a8_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第三十六条　违反本条例第三十条规定，有下列行为之一的，由城市绿化行政主管部门责令停止侵害，依照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第二项、第三项规定的，处五百元以上一千元以下罚款；
（二）违反第六项规定，在绿地内擅自搭建建（构）筑物的，责令限期拆除、恢复原状，处每处五千元以上一万元以下罚款；
（三）违反第七项规定的，处一百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_413eaeab29a8_36 := inBand 50000 100000
theorem rule_413eaeab29a8_36 (fen : Nat) :
    check_413eaeab29a8_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_413eaeab29a8_36 49999, check_413eaeab29a8_36 50000, check_413eaeab29a8_36 100000, check_413eaeab29a8_36 100001) =
    (false, true, true, false) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第三十九条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_413eaeab29a8_39 := reached 20241101
theorem rule_413eaeab29a8_39 (d : Nat) (h : check_413eaeab29a8_39 d) (later : Nat) (le : d ≤ later) :
    check_413eaeab29a8_39 later := reached_later h le
example : ¬ check_413eaeab29a8_39 20241031 ∧ check_413eaeab29a8_39 20241101 := by
  unfold check_413eaeab29a8_39 reached
  decide

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文
第十七条　禁止下列影响或者损害城市道路交通安全设施功能的行为：
（一）在交通安全设施上擅自附加宣传板、条幅、旗帜或者其他宣传标识的；
（二）故意损毁、移动、涂改或者擅自遮挡交通安全设施的；
（三）在道路上设置与交通标志、标线相混淆的招牌、符号、图案的；
（四）在道路上设置与交通信号灯类似的红、黄、绿三色光源，或者影响驾驶员视觉的光源的；
（五）在交通安全设施上晾晒、放置杂物的；
（六）擅自设置、拆除交通安全设施的。
禁止行为 · 「禁止下列影响或者损害城市道路交通安全设施功能的行为：」
-/
def check_946462194ae8_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_946462194ae8_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_946462194ae8_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_946462194ae8_17, and_assoc]
example : (check_946462194ae8_17 false false false false false false, check_946462194ae8_17 false false false false false true, check_946462194ae8_17 true false false false false false) =
    (false, true, true) := by decide

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文
第二十三条　违反本条例第十七条第一项至第五项规定的，由公安机关交通管理部门责令排除妨碍，并处五百元以上二千元以下罚款；违反第六项规定的，公安机关交通管理部门或者相关主管部门责令其恢复原状，并处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_946462194ae8_23 := inBand 50000 200000
theorem rule_946462194ae8_23 (fen : Nat) :
    check_946462194ae8_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_946462194ae8_23 49999, check_946462194ae8_23 50000, check_946462194ae8_23 200000, check_946462194ae8_23 200001) =
    (false, true, true, false) := by decide

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文
第二十四条　违反本条例第十八条第一款规定的，由公安机关交通管理部门责令行为人排除妨碍；拒不执行的，处五百元以上二千元以下罚款，并强制排除妨碍，所需费用由行为人负担。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_946462194ae8_24 := inBand 50000 200000
theorem rule_946462194ae8_24 (fen : Nat) :
    check_946462194ae8_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_946462194ae8_24 49999, check_946462194ae8_24 50000, check_946462194ae8_24 200000, check_946462194ae8_24 200001) =
    (false, true, true, false) := by decide

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文
第二十六条　因交通肇事或者其他原因过失损毁城市道路交通安全设施，能主动报案的，按原物重置价赔偿损失。
造成城市道路交通安全设施损毁后逃逸的，由公安机关交通管理部门或者相关主管部门处五百元以上二千元以下罚款，并按原物重置价赔偿损失。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_946462194ae8_26 := inBand 50000 200000
theorem rule_946462194ae8_26 (fen : Nat) :
    check_946462194ae8_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_946462194ae8_26 49999, check_946462194ae8_26 50000, check_946462194ae8_26 200000, check_946462194ae8_26 200001) =
    (false, true, true, false) := by decide

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文
第二十九条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_946462194ae8_29 := reached 20190101
theorem rule_946462194ae8_29 (d : Nat) (h : check_946462194ae8_29 d) (later : Nat) (le : d ≤ later) :
    check_946462194ae8_29 later := reached_later h le
example : ¬ check_946462194ae8_29 20181231 ∧ check_946462194ae8_29 20190101 := by
  unfold check_946462194ae8_29 reached
  decide

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文
第三十五条　违反本条例第二十二条第三款规定的，由市、县（区）人民政府住房城乡建设部门或者其他负有大气环境保护监督管理职责的部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。作出处罚决定的部门可以依法按日连续处罚。
违反本条例第二十二条第四款规定的，由市、县（区）人民政府住房城乡建设部门或者其他负有大气环境保护监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ea33ca1693db_35 := inBand 2000000 10000000
theorem rule_ea33ca1693db_35 (fen : Nat) :
    check_ea33ca1693db_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ea33ca1693db_35 1999999, check_ea33ca1693db_35 2000000, check_ea33ca1693db_35 10000000, check_ea33ca1693db_35 10000001) =
    (false, true, true, false) := by decide

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文
第三十六条　违反本条例第三十二条第一款规定，纳入重污染天气应对预案的企业未按照规定制定重污染天气应对响应操作方案的，由生态环境主管部门或者其他负有大气环境保护监督管理职责的部门处一千元以上五千元以下罚款。
违反本条例第三十二条第二款规定的，由生态环境主管部门或者其他负有大气环境保护监督管理职责的部门处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ea33ca1693db_36 := inBand 100000 500000
theorem rule_ea33ca1693db_36 (fen : Nat) :
    check_ea33ca1693db_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ea33ca1693db_36 99999, check_ea33ca1693db_36 100000, check_ea33ca1693db_36 500000, check_ea33ca1693db_36 500001) =
    (false, true, true, false) := by decide

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文
第四十二条　本条例自2022年12月10日起施行。
施行日 · 「本条例自2022年12月10日起施行。」
-/
def check_1b4553b9c3f5_42 := reached 20221210
theorem rule_1b4553b9c3f5_42 (d : Nat) (h : check_1b4553b9c3f5_42 d) (later : Nat) (le : d ≤ later) :
    check_1b4553b9c3f5_42 later := reached_later h le
example : ¬ check_1b4553b9c3f5_42 20221209 ∧ check_1b4553b9c3f5_42 20221210 := by
  unfold check_1b4553b9c3f5_42 reached
  decide

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文
第十六条　经营者应当文明经营，不得有下列行为：
（一）擅自占用城市公共场所摆摊经营、兜售物品；
（二）违反规定设置门店招牌、户外广告牌、标语牌、橱窗、显示屏幕等；
（三）销售假冒伪劣商品，欺诈、诱骗、误导或者强迫消费者消费；
（四）使用高音喇叭或者通过其他高噪声方式招揽顾客；
（五）其他不文明经营行为。
禁止行为 · 「经营者应当文明经营，不得有下列行为：」
-/
def check_75bcef496782_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_75bcef496782_16 (x1 x2 x3 x4 x5 : Bool) :
    check_75bcef496782_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_75bcef496782_16, and_assoc]
example : (check_75bcef496782_16 false false false false false, check_75bcef496782_16 false false false false true, check_75bcef496782_16 true false false false false) =
    (false, true, true) := by decide

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文
第三十六条　违反本条例第十二条第三项规定，机动车斑马线上未礼让行人、从车辆内向外抛洒物品的，由公安机关交通管理部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_75bcef496782_36 := inBand 5000 20000
theorem rule_75bcef496782_36 (fen : Nat) :
    check_75bcef496782_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_75bcef496782_36 4999, check_75bcef496782_36 5000, check_75bcef496782_36 20000, check_75bcef496782_36 20001) =
    (false, true, true, false) := by decide

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文
第三十七条　违反本条例第十五条第一项规定，携犬出户未采取束犬链（绳）等安全措施的，由城市管理部门责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只。犬只伤害他人的，养犬人应当依法承担相应的法律责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_75bcef496782_37 := inBand 50000 100000
theorem rule_75bcef496782_37 (fen : Nat) :
    check_75bcef496782_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_75bcef496782_37 49999, check_75bcef496782_37 50000, check_75bcef496782_37 100000, check_75bcef496782_37 100001) =
    (false, true, true, false) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第十四条　市、县（区）人民政府水行政主管部门应当将禁采区和禁采期予以公告，并设立明显的禁采区标志。
因水生态环境、防洪、河势改变，水工程建设以及有重大水上活动等情形不宜采砂的，市、县（区）人民政府水行政主管部门可以按照管理权限，划定临时禁采区或者规定临时禁采期。情形消除后，应当在三日内解除临时禁采区或者临时禁采期的处置措施，并书面通知采砂人。
任何单位和个人不得在禁采区、禁采期进行河道采砂活动。
日数余量 · 「三日内」
-/
def check_2438e3e147ed_14 := remaining .day 3
theorem rule_2438e3e147ed_14 (used : Nat) :
    (∃ r : Int, check_2438e3e147ed_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2438e3e147ed_14 .day 2, check_2438e3e147ed_14 .day 3, check_2438e3e147ed_14 .day 4, check_2438e3e147ed_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第二十条　河道采砂许可证颁发后十个工作日内，发证部门应当在采砂点岸上醒目位置设立公告牌，载明采砂许可证编号、有效期、采砂人名称、开采范围、开采量、采（运）砂船舶编号、联系方式等，接受社会监督。
工作日数余量 · 「十个工作日内」
-/
def check_2438e3e147ed_20 := remaining .workday 10
theorem rule_2438e3e147ed_20 (used : Nat) :
    (∃ r : Int, check_2438e3e147ed_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2438e3e147ed_20 .workday 9, check_2438e3e147ed_20 .workday 10, check_2438e3e147ed_20 .workday 11, check_2438e3e147ed_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第二十四条　从事河道采砂活动禁止下列行为：
（一）在通航河道内违反通航安全采砂；
（二）每日十九时至次日七时采砂；
（三）在河道管理范围内擅自设置砂场、堆积砂石或者弃料；
（四）将河道采砂业务转包给其他单位或者个人；
（五）损坏水利工程、堤顶路面、水文观测等工程设施。
禁止行为 · 「从事河道采砂活动禁止下列行为：」
-/
def check_2438e3e147ed_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2438e3e147ed_24 (x1 x2 x3 x4 x5 : Bool) :
    check_2438e3e147ed_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2438e3e147ed_24, and_assoc]
example : (check_2438e3e147ed_24 false false false false false, check_2438e3e147ed_24 false false false false true, check_2438e3e147ed_24 true false false false false) =
    (false, true, true) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第二十八条　采砂人应当及时对采砂作业过程中产生的砂石堆料、弃料清理平复，修复河床岸滩、河道堤防及道路等。采砂结束后，采砂人应当于十日内撤出河道管理范围内的船舶、机具、动力设施等，并接受发证部门检查。
日数余量 · 「十日内」
-/
def check_2438e3e147ed_28 := remaining .day 10
theorem rule_2438e3e147ed_28 (used : Nat) :
    (∃ r : Int, check_2438e3e147ed_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2438e3e147ed_28 .day 9, check_2438e3e147ed_28 .day 10, check_2438e3e147ed_28 .day 11, check_2438e3e147ed_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第三十二条　违反本条例第十六条第一款规定，未经许可擅自从事河道采砂活动的，由市、县（区）人民政府水行政主管部门责令停止违法行为，没收违法所得和所采砂石。违法采砂一百吨以下的，并处五万元以上十万元以下罚款；违法采砂超过一百吨的，并处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2438e3e147ed_32 := inBand 5000000 10000000
theorem rule_2438e3e147ed_32 (fen : Nat) :
    check_2438e3e147ed_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2438e3e147ed_32 4999999, check_2438e3e147ed_32 5000000, check_2438e3e147ed_32 10000000, check_2438e3e147ed_32 10000001) =
    (false, true, true, false) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第三十三条　违反本条例第二十一条第一款规定的，由市、县（区）人民政府水行政主管部门吊销河道采砂许可证或者收缴伪造的河道采砂许可证，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2438e3e147ed_33 := inBand 5000000 10000000
theorem rule_2438e3e147ed_33 (fen : Nat) :
    check_2438e3e147ed_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2438e3e147ed_33 4999999, check_2438e3e147ed_33 5000000, check_2438e3e147ed_33 10000000, check_2438e3e147ed_33 10000001) =
    (false, true, true, false) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第三十四条　违反本条例第二十三条规定，未按照河道采砂许可证规定进行采砂的，由市、县（区）人民政府水行政主管部门责令停止违法行为，没收违法所得和所采砂石，并处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款，并吊销河道采砂许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2438e3e147ed_34 := inBand 5000000 10000000
theorem rule_2438e3e147ed_34 (fen : Nat) :
    check_2438e3e147ed_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2438e3e147ed_34 4999999, check_2438e3e147ed_34 5000000, check_2438e3e147ed_34 10000000, check_2438e3e147ed_34 10000001) =
    (false, true, true, false) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第三十六条　违反本条例第二十五条规定，采（运）砂船舶、采砂机具在禁采区滞留，未取得河道采砂许可证的采（运）砂船舶、采砂机具在可采区滞留，采（运）砂船舶、采砂机具在禁采期未按指定位置停放或者擅自驶离的，由市、县（区）人民政府水行政主管部门责令限期改正；拒不改正的，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_2438e3e147ed_36 := inBand 3000000 10000000
theorem rule_2438e3e147ed_36 (fen : Nat) :
    check_2438e3e147ed_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2438e3e147ed_36 2999999, check_2438e3e147ed_36 3000000, check_2438e3e147ed_36 10000000, check_2438e3e147ed_36 10000001) =
    (false, true, true, false) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第三十七条　违反本条例第二十七条第三款规定，故意损坏或者擅自拆除电子信息化监控设备的，由市、县（区）人民政府水行政主管部门责令停止违法行为、限期恢复原状；逾期未恢复的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_2438e3e147ed_37 := inBand 3000000 10000000
theorem rule_2438e3e147ed_37 (fen : Nat) :
    check_2438e3e147ed_37 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2438e3e147ed_37 2999999, check_2438e3e147ed_37 3000000, check_2438e3e147ed_37 10000000, check_2438e3e147ed_37 10000001) =
    (false, true, true, false) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第四十条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_2438e3e147ed_40 := reached 20200101
theorem rule_2438e3e147ed_40 (d : Nat) (h : check_2438e3e147ed_40 d) (later : Nat) (le : d ≤ later) :
    check_2438e3e147ed_40 later := reached_later h le
example : ¬ check_2438e3e147ed_40 20191231 ∧ check_2438e3e147ed_40 20200101 := by
  unfold check_2438e3e147ed_40 reached
  decide

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文
第二十六条　市、县（区）人民政府文化文物旅游主管部门以及国有博物馆、档案馆、纪念馆、陈列馆、图书馆和其他收藏单位的人员不得借用或者非法侵占馆藏可移动红色资源。
制作出版物、音像制品等需要拍摄馆藏可移动红色资源的，应当征得收藏单位同意，并签署拍摄协议，明确保护措施和责任。收藏单位应当在拍摄工作完成后十个工作日内，将拍摄情况向市、县（区）人民政府文化文物旅游主管部门报告。
国有收藏单位之间因举办展览、科学研究等需要借用馆藏可移动红色资源的，应当根据相应级别按照规定备案；非国有收藏单位和其他单位因举办展览、科学研究等需要借用国有馆藏可移动红色资源的，应当根据相应级别按照规定批准。
工作日数余量 · 「十个工作日内」
-/
def check_9d14e8868137_26 := remaining .workday 10
theorem rule_9d14e8868137_26 (used : Nat) :
    (∃ r : Int, check_9d14e8868137_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9d14e8868137_26 .workday 9, check_9d14e8868137_26 .workday 10, check_9d14e8868137_26 .workday 11, check_9d14e8868137_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文
第三十八条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_9d14e8868137_38 := reached 20211001
theorem rule_9d14e8868137_38 (d : Nat) (h : check_9d14e8868137_38 d) (later : Nat) (le : d ≤ later) :
    check_9d14e8868137_38 later := reached_later h le
example : ¬ check_9d14e8868137_38 20210930 ∧ check_9d14e8868137_38 20211001 := by
  unfold check_9d14e8868137_38 reached
  decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第十三条　在准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建项目增加排污量；
（三）毁林开荒、破坏植被；
（四）开矿、取土、采石、采砂；
（五）围水造田、筑土拦坝；
（六）使用未配置防污染设备和器材的机动船舶；
（七）使用炸药、毒药、电击等方法捕杀水生动物；
（八）向水体排放、倾倒工业废渣、城镇垃圾、粪便及其他废弃物；
（九）对水源造成污染的其他行为。
禁止行为 · 「在准保护区内禁止下列行为：」
-/
def check_d080b10cadfd_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d080b10cadfd_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d080b10cadfd_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d080b10cadfd_13, and_assoc]
example : (check_d080b10cadfd_13 false false false false false false false false false, check_d080b10cadfd_13 false false false false false false false false true, check_d080b10cadfd_13 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第十四条　在二级保护区内除准保护区禁止的行为以外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）禁渔期内垂钓；
（四）在水体清洗装贮过油类、有毒污染物的车辆或者容器；
（五）进行投饵、施肥养殖；
（六）修建墓地或者丢弃、掩埋动物尸体；
（七）使用农药，丢弃农药、农药包装物或者清洗施药器械的；
（八）建设规模畜禽养殖场；
（九）开发房地产、从事水上餐饮以及其他水上娱乐活动。
禁止行为 · 「在二级保护区内除准保护区禁止的行为以外，还禁止下列行为：」
-/
def check_d080b10cadfd_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d080b10cadfd_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d080b10cadfd_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d080b10cadfd_14, and_assoc]
example : (check_d080b10cadfd_14 false false false false false false false false false, check_d080b10cadfd_14 false false false false false false false false true, check_d080b10cadfd_14 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第十五条　在一级保护区内，除二级保护区和准保护区禁止的行为以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）在水体中清洗衣物或者其他器具；
（三）放养畜禽；
（四）与水库管理和保护水源无关的船舶停靠、通行；
（五）在坝体擅自停放车辆、堆放杂物、晾晒粮草；
（六）网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动的。
禁止行为 · 「在一级保护区内，除二级保护区和准保护区禁止的行为以外，还禁止下列行为：」
-/
def check_d080b10cadfd_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d080b10cadfd_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d080b10cadfd_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d080b10cadfd_15, and_assoc]
example : (check_d080b10cadfd_15 false false false false false false, check_d080b10cadfd_15 false false false false false true, check_d080b10cadfd_15 true false false false false false) =
    (false, true, true) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第二十三条　违反本条例第九条规定，损毁或者擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施的，由生态环境主管部门责令停止违法行为，限期恢复原状；情节严重的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_d080b10cadfd_23 := inBand 20000 200000
theorem rule_d080b10cadfd_23 (fen : Nat) :
    check_d080b10cadfd_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_d080b10cadfd_23 19999, check_d080b10cadfd_23 20000, check_d080b10cadfd_23 200000, check_d080b10cadfd_23 200001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第二十五条　违反本条例第十三条第四项规定，开矿、取土、采石、采砂的，由市或者县人民政府水行政主管部门，县人民政府自然资源部门依据各自职权责令停止违法行为，依法没收违法所得，并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d080b10cadfd_25 := inBand 1000000 5000000
theorem rule_d080b10cadfd_25 (fen : Nat) :
    check_d080b10cadfd_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d080b10cadfd_25 999999, check_d080b10cadfd_25 1000000, check_d080b10cadfd_25 5000000, check_d080b10cadfd_25 5000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第二十六条　违反本条例第十三条第七项规定，使用炸药、毒药、电击等方法捕杀水生动物的，由县人民政府农业农村主管部门没收渔获物和违法所得；情节严重的，没收渔具，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d080b10cadfd_26 := inBand 200000 2000000
theorem rule_d080b10cadfd_26 (fen : Nat) :
    check_d080b10cadfd_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d080b10cadfd_26 199999, check_d080b10cadfd_26 200000, check_d080b10cadfd_26 2000000, check_d080b10cadfd_26 2000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第二十七条　违反本条例第十四条第五项规定，进行投饵、施肥养殖的，由生态环境主管部门责令停止违法行为，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d080b10cadfd_27 := inBand 200000 2000000
theorem rule_d080b10cadfd_27 (fen : Nat) :
    check_d080b10cadfd_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d080b10cadfd_27 199999, check_d080b10cadfd_27 200000, check_d080b10cadfd_27 2000000, check_d080b10cadfd_27 2000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第二十八条　违反本条例第十四条第六项规定，修建墓地的，由生态环境主管部门责令停止违法行为，恢复原状，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_d080b10cadfd_28 := inBand 500000 1000000
theorem rule_d080b10cadfd_28 (fen : Nat) :
    check_d080b10cadfd_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d080b10cadfd_28 499999, check_d080b10cadfd_28 500000, check_d080b10cadfd_28 1000000, check_d080b10cadfd_28 1000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第二十九条　违反本条例第十四条第七项规定，使用农药，丢弃农药、农药包装物或者清洗施药器械的，由县人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款；农药使用者为个人的，处一千元以上一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d080b10cadfd_29 := inBand 5000000 10000000
theorem rule_d080b10cadfd_29 (fen : Nat) :
    check_d080b10cadfd_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d080b10cadfd_29 4999999, check_d080b10cadfd_29 5000000, check_d080b10cadfd_29 10000000, check_d080b10cadfd_29 10000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第三十条　违反本条例第十四条第八项规定，建设规模畜禽养殖场的，由生态环境主管部门责令停止违法行为，处二十万元以上五十万元以下罚款，并报有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_d080b10cadfd_30 := inBand 20000000 50000000
theorem rule_d080b10cadfd_30 (fen : Nat) :
    check_d080b10cadfd_30 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_d080b10cadfd_30 19999999, check_d080b10cadfd_30 20000000, check_d080b10cadfd_30 50000000, check_d080b10cadfd_30 50000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第三十一条　违反本条例第十四条第九项规定，进行房地产开发的，由市或者县人民政府责令停止违法建设，限期恢复原状，处十万元以上五十万元以下罚款；从事水上餐饮以及其他水上娱乐活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_d080b10cadfd_31 := inBand 10000000 50000000
theorem rule_d080b10cadfd_31 (fen : Nat) :
    check_d080b10cadfd_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d080b10cadfd_31 9999999, check_d080b10cadfd_31 10000000, check_d080b10cadfd_31 50000000, check_d080b10cadfd_31 50000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第三十二条　违反本条例第十五条第二项规定，在水体中清洗衣物或者其他器具的，由生态环境主管部门责令停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_d080b10cadfd_32 := inBand 10000 50000
theorem rule_d080b10cadfd_32 (fen : Nat) :
    check_d080b10cadfd_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d080b10cadfd_32 9999, check_d080b10cadfd_32 10000, check_d080b10cadfd_32 50000, check_d080b10cadfd_32 50001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第三十四条　违反本条例第十五条第四项规定，停靠、通行与水库管理和保护水源无关的船舶的，由县人民政府交通运输主管部门责令驶离，并给予警告；仍不驶离或者多次停靠、通行的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_d080b10cadfd_34 := inBand 200000 1000000
theorem rule_d080b10cadfd_34 (fen : Nat) :
    check_d080b10cadfd_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d080b10cadfd_34 199999, check_d080b10cadfd_34 200000, check_d080b10cadfd_34 1000000, check_d080b10cadfd_34 1000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第三十五条　违反本条例第十五条第五项规定，在坝体上擅自停放车辆、堆放杂物、晾晒粮草的，由市人民政府水行政主管部门责令停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_d080b10cadfd_35 := inBand 10000 50000
theorem rule_d080b10cadfd_35 (fen : Nat) :
    check_d080b10cadfd_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d080b10cadfd_35 9999, check_d080b10cadfd_35 10000, check_d080b10cadfd_35 50000, check_d080b10cadfd_35 50001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第三十六条　违反本条例第十五条第六项规定，从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d080b10cadfd_36 := inBand 2000000 10000000
theorem rule_d080b10cadfd_36 (fen : Nat) :
    check_d080b10cadfd_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d080b10cadfd_36 1999999, check_d080b10cadfd_36 2000000, check_d080b10cadfd_36 10000000, check_d080b10cadfd_36 10000001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第三十七条　市、县人民政府及其有关部门有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分：
（一）未按照规定审批、核准建设项目的；
（二）未按照规定开展饮用水水源巡查、水质监测和评估的；
（三）对饮用水水源保护区内无法确定责任人的污染源不及时处理的；
（四）因监督管理失职，导致本辖区饮用水水源水质不达标的；
（五）未按照规定处置饮用水水源污染事故，造成严重后果的；
（六）未按照规定实施行政处罚或者违法实施行政强制措施的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、县人民政府及其有关部门有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_d080b10cadfd_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d080b10cadfd_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d080b10cadfd_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d080b10cadfd_37, and_assoc]
example : (check_d080b10cadfd_37 false false false false false false false, check_d080b10cadfd_37 false false false false false false true, check_d080b10cadfd_37 true false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
