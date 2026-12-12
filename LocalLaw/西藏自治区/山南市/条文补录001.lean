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

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文
第二十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_f82f8e034892_22 := reached 20240301
theorem rule_f82f8e034892_22 (d : Nat) (h : check_f82f8e034892_22 d) (later : Nat) (le : d ≤ later) :
    check_f82f8e034892_22 later := reached_later h le
example : ¬ check_f82f8e034892_22 20240229 ∧ check_f82f8e034892_22 20240301 := by
  unfold check_f82f8e034892_22 reached
  decide

/- 《山南市发挥村规民约和居民公约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf
原文
第十一条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_0841deab69d1_11 := reached 20250101
theorem rule_0841deab69d1_11 (d : Nat) (h : check_0841deab69d1_11 d) (later : Nat) (le : d ≤ later) :
    check_0841deab69d1_11 later := reached_later h le
example : ¬ check_0841deab69d1_11 20241231 ∧ check_0841deab69d1_11 20250101 := by
  unfold check_0841deab69d1_11 reached
  decide

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文
第三十三条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_22bdd2e2cd33_33 := reached 20230501
theorem rule_22bdd2e2cd33_33 (d : Nat) (h : check_22bdd2e2cd33_33 d) (later : Nat) (le : d ≤ later) :
    check_22bdd2e2cd33_33 later := reached_later h le
example : ¬ check_22bdd2e2cd33_33 20230430 ∧ check_22bdd2e2cd33_33 20230501 := by
  unfold check_22bdd2e2cd33_33 reached
  decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文
第二十八条　禁止下列损害绿化的行为：
（一）毁林开垦和毁林采石、采砂、采土；
（二）擅自改变林地用途；
（三）擅自在绿地内搭建建筑物、构筑物；
（四）在绿地内堆放杂物，焚烧物品，倾倒、排放垃圾、污水等废弃物，倾倒有毒有害物质；
（五）擅自采挖树木，践踏绿地，损伤树木花草；
（六）损毁绿化设施；
（七）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重；
（八）其他损害绿化的行为。
禁止行为 · 「禁止下列损害绿化的行为：」
-/
def check_97f37fe3d4c7_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_97f37fe3d4c7_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_97f37fe3d4c7_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_97f37fe3d4c7_28, and_assoc]
example : (check_97f37fe3d4c7_28 false false false false false false false false, check_97f37fe3d4c7_28 false false false false false false false true, check_97f37fe3d4c7_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文
第四十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_97f37fe3d4c7_48 := reached 20200901
theorem rule_97f37fe3d4c7_48 (d : Nat) (h : check_97f37fe3d4c7_48 d) (later : Nat) (le : d ≤ later) :
    check_97f37fe3d4c7_48 later := reached_later h le
example : ¬ check_97f37fe3d4c7_48 20200831 ∧ check_97f37fe3d4c7_48 20200901 := by
  unfold check_97f37fe3d4c7_48 reached
  decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第十六条　在城市建成区内禁止下列行为：
（一）未取得建设用地规划许可证、建设工程规划许可证进行建设；
（二）未按照建设工程规划许可证的规定内容进行建设；
（三）擅自改变建（构）筑物使用性质、功能；
（四）侵占、封堵建筑物公共区域；
（五）损坏或者擅自迁移、拆除经认定公布的历史建筑，随意拆除和损坏历史文化街区中具有保护价值的老建筑；
（六）法律法规禁止的其他行为。
禁止行为 · 「在城市建成区内禁止下列行为：」
-/
def check_45e070625b82_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_45e070625b82_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_45e070625b82_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_45e070625b82_16, and_assoc]
example : (check_45e070625b82_16 false false false false false false, check_45e070625b82_16 false false false false false true, check_45e070625b82_16 true false false false false false) =
    (false, true, true) := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第四十一条　禁止下列危害市政公用设施的行为：
（一）擅自改装、拆除或者迁移供水、供电、供气、供暖、排水等公用设施；
（二）在城市公共供水管道上安装抽水泵；
（三）擅自将自建的供水、排水等设施与城市相应的设施连接；
（四）向城市排水与污水处理设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（五）在已实施雨污分流的区域将雨水、污水系统混接；
（六）损坏垃圾收容器、道路清扫设备等各类环境卫生设施及其附属设施；
（七）法律法规禁止的其他行为。
禁止行为 · 「禁止下列危害市政公用设施的行为：」
-/
def check_45e070625b82_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_45e070625b82_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_45e070625b82_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_45e070625b82_41, and_assoc]
example : (check_45e070625b82_41 false false false false false false false, check_45e070625b82_41 false false false false false false true, check_45e070625b82_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第四十五条　违反本条例规定，擅自占用城市道路及其他公共场所摆摊设点、流动经营的，由市、县（区、市）人民政府城市管理主管部门责令改正；拒不改正的，可以处五十元以上五百元以下罚款。
临街从事经营的商户占道经营的，由市、县（区、市）人民政府城市管理主管部门责令改正；拒不改正的，可以处二百元以上二千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_45e070625b82_45 := inBand 5000 50000
theorem rule_45e070625b82_45 (fen : Nat) :
    check_45e070625b82_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_45e070625b82_45 4999, check_45e070625b82_45 5000, check_45e070625b82_45 50000, check_45e070625b82_45 50001) =
    (false, true, true, false) := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第四十六条　从事城市生活垃圾经营性清扫、收集、运输的企业，擅自停业、歇业的，由市、县（区、市）人民政府城市管理主管部门责令限期改正，并可处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_45e070625b82_46 := inBand 1000000 3000000
theorem rule_45e070625b82_46 (fen : Nat) :
    check_45e070625b82_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_45e070625b82_46 999999, check_45e070625b82_46 1000000, check_45e070625b82_46 3000000, check_45e070625b82_46 3000001) =
    (false, true, true, false) := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第四十八条　违反本条例规定，损坏垃圾收容器、道路清扫设备等各类环境卫生设施及其附属设施的，由市、县（区、市）人民政府城市管理主管部门责令改正，可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_45e070625b82_48 := inBand 20000 100000
theorem rule_45e070625b82_48 (fen : Nat) :
    check_45e070625b82_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_45e070625b82_48 19999, check_45e070625b82_48 20000, check_45e070625b82_48 100000, check_45e070625b82_48 100001) =
    (false, true, true, false) := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第五十二条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_45e070625b82_52 := reached 20250901
theorem rule_45e070625b82_52 (d : Nat) (h : check_45e070625b82_52 d) (later : Nat) (le : d ≤ later) :
    check_45e070625b82_52 later := reached_later h le
example : ¬ check_45e070625b82_52 20250831 ∧ check_45e070625b82_52 20250901 := by
  unfold check_45e070625b82_52 reached
  decide

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文
第二十六条　各级河（湖）长未按照规定履行职责，有下列行为之一的，由上级河（湖）长进行约谈：
(一)未按照规定要求进行巡查督导的；
(二)对发现的问题未按照规定及时处理的；
(三)未按时完成上级布置专项任务的；
(四)其他怠于履行河（湖）长职责行为的。
任一情形 · 「各级河（湖）长未按照规定履行职责，有下列行为之一的，由上级河（湖）长进行约谈：」
-/
def check_cff69a0b8181_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cff69a0b8181_26 (x1 x2 x3 x4 : Bool) :
    check_cff69a0b8181_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cff69a0b8181_26, and_assoc]
example : (check_cff69a0b8181_26 false false false false, check_cff69a0b8181_26 false false false true, check_cff69a0b8181_26 true false false false) =
    (false, true, true) := by decide

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文
第二十八条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_cff69a0b8181_28 := reached 20190901
theorem rule_cff69a0b8181_28 (d : Nat) (h : check_cff69a0b8181_28 d) (later : Nat) (le : d ≤ later) :
    check_cff69a0b8181_28 later := reached_later h le
example : ¬ check_cff69a0b8181_28 20190831 ∧ check_cff69a0b8181_28 20190901 := by
  unfold check_cff69a0b8181_28 reached
  decide

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文
第三十五条　文化旅游经营者及其从业人员不得有下列行为：
（一）破坏民族团结，违反社会公德；
（二）侵害当地风俗习惯、文化传统和宗教信仰；
（三）诱导、欺骗、强迫或者变相强迫旅游者购买商品或者接受服务；
（四）向旅游者索取合同约定以外的费用；
（五）制作、发布虚假旅游信息，对服务范围、内容、标准等作虚假宣传，误导旅游者；
（六）擅自改变旅游合同，增加、减少旅游项目，变更旅游行程或者中止服务；
（七）提供质价不符的文化旅游产品和服务；
（八）法律、法规规定的其他行为。
禁止行为 · 「文化旅游经营者及其从业人员不得有下列行为：」
-/
def check_1e7beb315855_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1e7beb315855_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1e7beb315855_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1e7beb315855_35, and_assoc]
example : (check_1e7beb315855_35 false false false false false false false false, check_1e7beb315855_35 false false false false false false false true, check_1e7beb315855_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文
第三十五条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_7e072be06668_35 := reached 20201101
theorem rule_7e072be06668_35 (d : Nat) (h : check_7e072be06668_35 d) (later : Nat) (le : d ≤ later) :
    check_7e072be06668_35 later := reached_later h le
example : ¬ check_7e072be06668_35 20201031 ∧ check_7e072be06668_35 20201101 := by
  unfold check_7e072be06668_35 reached
  decide

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文
第十四条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_3a5d26d120e7_14 := reached 20230501
theorem rule_3a5d26d120e7_14 (d : Nat) (h : check_3a5d26d120e7_14 d) (later : Nat) (le : d ≤ later) :
    check_3a5d26d120e7_14 later := reached_later h le
example : ¬ check_3a5d26d120e7_14 20230430 ∧ check_3a5d26d120e7_14 20230501 := by
  unfold check_3a5d26d120e7_14 reached
  decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第九条　开采砂石料矿产资源储量规模为小型的，应当具备下列条件：
（一）经矿产储量管理部门审批的普查以上的地质勘查报告；
（二）合理的采矿设计；
（三）经过批准无争议的矿区范围；
（四）与所建矿山规模相适应的资金、设备和技术人员。
全部条件 · 「开采砂石料矿产资源储量规模为小型的，应当具备下列条件：」
-/
def check_ad216f7c397d_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_ad216f7c397d_9 (x1 x2 x3 x4 : Bool) :
    check_ad216f7c397d_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_ad216f7c397d_9, and_assoc]
example : (check_ad216f7c397d_9 true true true true, check_ad216f7c397d_9 true true true false, check_ad216f7c397d_9 false true true true) =
    (true, false, false) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第十条　开采零星分散砂石料矿产资源的，应当具备下列条件：
（一）具有地质勘查资格的单位提交的工作程度不低于矿点检查报告的地质资料；
（二）合理的开采方案；
（三）经过批准无争议的矿区范围。
全部条件 · 「开采零星分散砂石料矿产资源的，应当具备下列条件：」
-/
def check_ad216f7c397d_10 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_ad216f7c397d_10 (x1 x2 x3 : Bool) :
    check_ad216f7c397d_10 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_ad216f7c397d_10, and_assoc]
example : (check_ad216f7c397d_10 true true true, check_ad216f7c397d_10 true true false, check_ad216f7c397d_10 false true true) =
    (true, false, false) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第十三条　砂石料采矿权人在砂石料采矿许可证有效期内，有下列情形之一的，向市、县（区）自然资源主管部门申请变更登记：
（一）变更矿区范围的；
（二）变更开采方式的；
（三）变更矿山企业名称或地址的；
（四）经依法批准转让采矿权的。
任一情形 · 「砂石料采矿权人在砂石料采矿许可证有效期内，有下列情形之一的，向市、县（区）自然资源主管部门申请变更登记：」
-/
def check_ad216f7c397d_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ad216f7c397d_13 (x1 x2 x3 x4 : Bool) :
    check_ad216f7c397d_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ad216f7c397d_13, and_assoc]
example : (check_ad216f7c397d_13 false false false false, check_ad216f7c397d_13 false false false true, check_ad216f7c397d_13 true false false false) =
    (false, true, true) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第二十四条　砂石料采矿权出租应当签订出租合同。双方当事人应当在签订合同之日起三十日内持出租合同，报原登记管理机关审查，出租合同自批准之日起生效。
砂石料采矿权出租合同，应当明确规定双方当事人的权利、义务，其内容应当符合国家和自治区有关法律、法规的规定。
砂石料采矿权人不得将砂石料采矿权同时出租给两个以上的承租人。承租人不得转租。
日数余量 · 「三十日内」
-/
def check_ad216f7c397d_24 := remaining .day 30
theorem rule_ad216f7c397d_24 (used : Nat) :
    (∃ r : Int, check_ad216f7c397d_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ad216f7c397d_24 .day 29, check_ad216f7c397d_24 .day 30, check_ad216f7c397d_24 .day 31, check_ad216f7c397d_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第二十六条　砂石料采矿权抵押应当符合法律、法规和本条例第二十三条规定的条件。
砂石料采矿权抵押应当签订抵押合同，双方当事人应当在签订抵押合同之日起三十日内，凭砂石料采矿许可证和抵押合同到原登记管理机关办理抵押登记，并报上一级自然资源主管部门备案，抵押合同自登记之日起生效。
砂石料采矿权抵押时，其矿区范围内的采矿基础设施随之抵押。
日数余量 · 「三十日内」
-/
def check_ad216f7c397d_26 := remaining .day 30
theorem rule_ad216f7c397d_26 (used : Nat) :
    (∃ r : Int, check_ad216f7c397d_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ad216f7c397d_26 .day 29, check_ad216f7c397d_26 .day 30, check_ad216f7c397d_26 .day 31, check_ad216f7c397d_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第四十四条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_ad216f7c397d_44 := reached 20201101
theorem rule_ad216f7c397d_44 (d : Nat) (h : check_ad216f7c397d_44 d) (later : Nat) (le : d ≤ later) :
    check_ad216f7c397d_44 later := reached_later h le
example : ¬ check_ad216f7c397d_44 20201031 ∧ check_ad216f7c397d_44 20201101 := by
  unfold check_ad216f7c397d_44 reached
  decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文
第五十六条　常务委员会的地方性法规有下列情形之一的，常务委员会应当按照本节规定的程序进行解释：
（一） 地方性法规的规定需要进一步明确具体含义的；
（二） 法规之间针对同一事项新的一般规定与旧的特别规定不相一致，且新的法规对如何适用未作专门规定的；
（三） 法规生效后出现新的情况，部分条文规定内容需要进一步明确界限的。
任一情形 · 「常务委员会的地方性法规有下列情形之一的，常务委员会应当按照本节规定的程序进行解释：」
-/
def check_c9885e79679d_56 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c9885e79679d_56 (x1 x2 x3 : Bool) :
    check_c9885e79679d_56 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c9885e79679d_56, and_assoc]
example : (check_c9885e79679d_56 false false false, check_c9885e79679d_56 false false true, check_c9885e79679d_56 true false false) =
    (false, true, true) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文
第七十七条　制定机关接到书面审查意见后，应当在六十日内修改或者废止该规范性文件，并将结果反馈给常务委员会办事机构。
制定机关未在规定期限内修改或者废止该规范性文件的，有关的专门委员会可以提出撤销该规范性文件的议案，由常务委员会主任会议决定提请常务委员会会议审议；常务委员会工作机构、备案审查工作机构可以提出撤销该规范性文件的建议，由常务委员会主任会议决定是否向常务委员会提出撤销该规范性文件的议案。
日数余量 · 「六十日内」
-/
def check_c9885e79679d_77 := remaining .day 60
theorem rule_c9885e79679d_77 (used : Nat) :
    (∃ r : Int, check_c9885e79679d_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c9885e79679d_77 .day 59, check_c9885e79679d_77 .day 60, check_c9885e79679d_77 .day 61, check_c9885e79679d_77 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文
第八十条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_c9885e79679d_80 := reached 20190501
theorem rule_c9885e79679d_80 (d : Nat) (h : check_c9885e79679d_80 d) (later : Nat) (le : d ≤ later) :
    check_c9885e79679d_80 later := reached_later h le
example : ¬ check_c9885e79679d_80 20190430 ∧ check_c9885e79679d_80 20190501 := by
  unfold check_c9885e79679d_80 reached
  decide

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文
第三十四条　违反本条例规定刻划、涂污、损坏红色文化资源尚不严重的，由公安机关或者文物所在单位给予警告，可以并处罚款；造成红色文化资源灭失、损毁的，依法承担民事责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条第一项、第七项规定，损毁或者擅自移动、拆除红色文化资源保护标志的，由公安机关责令限期改正，可以并处一百元以上二百元以下的罚款。
违反本条例第二十三条第二项、第六项规定的，由县级以上人民政府文化（文物）主管部门责令限期改正；情节严重的，处以五百元以上一千元以下的罚款；造成损失的，依法予以赔偿；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条第三项、第五项规定的，尚不构成犯罪的，由县级以上人民政府文化（文物）主管部门责令改正；造成严重后果的，处以五万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条第四项的，由县级以上人民政府生态环境主管部门依照有关法律、法规的规定给予处罚。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_5b6f965d9a34_34 := inBand 10000 20000
theorem rule_5b6f965d9a34_34 (fen : Nat) :
    check_5b6f965d9a34_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_5b6f965d9a34_34 9999, check_5b6f965d9a34_34 10000, check_5b6f965d9a34_34 20000, check_5b6f965d9a34_34 20001) =
    (false, true, true, false) := by decide

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文
第三十九条　本条例自2021年8月18日起施行。
施行日 · 「本条例自2021年8月18日起施行。」
-/
def check_5b6f965d9a34_39 := reached 20210818
theorem rule_5b6f965d9a34_39 (d : Nat) (h : check_5b6f965d9a34_39 d) (later : Nat) (le : d ≤ later) :
    check_5b6f965d9a34_39 later := reached_later h le
example : ¬ check_5b6f965d9a34_39 20210817 ∧ check_5b6f965d9a34_39 20210818 := by
  unfold check_5b6f965d9a34_39 reached
  decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第十条　在羊卓雍错保护范围内，禁止下列行为：
（一）围湖造地或者未经批准围垦河道；
（二）毁坏防汛、水文监测、水文地质监测设施；
（三）损毁气象、测量、环境监测等公共设施；
（四）采砂、采石、取土；
（五）设置、张贴商业广告；
（六）其他破坏水域及岸线的行为。
禁止行为 · 「在羊卓雍错保护范围内，禁止下列行为：」
-/
def check_0a781e34c219_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0a781e34c219_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0a781e34c219_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0a781e34c219_10, and_assoc]
example : (check_0a781e34c219_10 false false false false false false, check_0a781e34c219_10 false false false false false true, check_0a781e34c219_10 true false false false false false) =
    (false, true, true) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第十九条　在羊卓雍错保护范围内，禁止下列行为：
（一）向水体排放未达到国家和本自治区标准的污水；
（二）向水体、湖岸排放、倾倒建筑废渣、生活垃圾和其他废弃物，或者在最高水位线以下的滩地、岸坡堆放、贮存固体废弃物或者其他污染物；
（三）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器；
（四）围网、网箱、围栏、投肥（粪、饵）养殖；
（五）其他污染水体的行为。
禁止行为 · 「在羊卓雍错保护范围内，禁止下列行为：」
-/
def check_0a781e34c219_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0a781e34c219_19 (x1 x2 x3 x4 x5 : Bool) :
    check_0a781e34c219_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0a781e34c219_19, and_assoc]
example : (check_0a781e34c219_19 false false false false false, check_0a781e34c219_19 false false false false true, check_0a781e34c219_19 true false false false false) =
    (false, true, true) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第二十三条　在羊卓雍错流域内禁止下列行为：
（一）猎捕野生鸟类及其他野生动物，破坏野生动物栖息地；
（二）擅自放生外来生物物种；
（三）其他破坏生态环境的行为。
禁止行为 · 「在羊卓雍错流域内禁止下列行为：」
-/
def check_0a781e34c219_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0a781e34c219_23 (x1 x2 x3 : Bool) :
    check_0a781e34c219_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0a781e34c219_23, and_assoc]
example : (check_0a781e34c219_23 false false false, check_0a781e34c219_23 false false true, check_0a781e34c219_23 true false false) =
    (false, true, true) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第三十条　违反本条例第九条规定的，由县级以上水行政主管部门责令停止违法行为，限期清理、恢复原状；逾期不恢复原状的，强行拆除，所需费用由违法单位或者个人承担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0a781e34c219_30 := inBand 1000000 10000000
theorem rule_0a781e34c219_30 (fen : Nat) :
    check_0a781e34c219_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0a781e34c219_30 999999, check_0a781e34c219_30 1000000, check_0a781e34c219_30 10000000, check_0a781e34c219_30 10000001) =
    (false, true, true, false) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第三十一条　违反本条例第十条第一项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清理，恢复原状，并处一万元以上五万元以下的罚款;违反本条例第十条第二项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，并处一万元以上五万元以下的罚款；违反本条例第十条第三项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，并处二万元以上二十万元以下的罚款；违反本条例第十条第四项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，限期恢复原状或者采取其他补救措施，造成破坏的，可以处以三百元以上一万元以下的罚款；违反本条例第十条第五项规定的，由县级以上人民政府相关行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下的罚款，情节严重的，并处十万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0a781e34c219_31 := inBand 2000000 20000000
theorem rule_0a781e34c219_31 (fen : Nat) :
    check_0a781e34c219_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0a781e34c219_31 1999999, check_0a781e34c219_31 2000000, check_0a781e34c219_31 20000000, check_0a781e34c219_31 20000001) =
    (false, true, true, false) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第三十二条　违反本条例第十八条规定的，由县级以上人民政府责令限期拆除，并处二万元以上十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，并处十万元以上五十万元以下的罚款；情节严重的，可以责令停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_0a781e34c219_32 := inBand 2000000 10000000
theorem rule_0a781e34c219_32 (fen : Nat) :
    check_0a781e34c219_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0a781e34c219_32 1999999, check_0a781e34c219_32 2000000, check_0a781e34c219_32 10000000, check_0a781e34c219_32 10000001) =
    (false, true, true, false) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第三十三条　违反本条例第十九条第一项规定的，由县级以上人民政府生态环境行政主管部门责令停止违法行为，并处十万元以上一百万元以下的罚款，情节严重的，报经有批准权的人民政府批准，责令停业、关闭；违反本条例第十九条第二项、第三项规定的，由县级以上人民政府生态环境行政主管部门责令停止违法行为，并处二万元以上二十万元以下的罚款；违反本条例第十九条第四项规定的，由县级以上人民政府生态环境行政主管部门责令停止违法行为，并处二万元以上十万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_0a781e34c219_33 := inBand 10000000 100000000
theorem rule_0a781e34c219_33 (fen : Nat) :
    check_0a781e34c219_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_0a781e34c219_33 9999999, check_0a781e34c219_33 10000000, check_0a781e34c219_33 100000000, check_0a781e34c219_33 100000001) =
    (false, true, true, false) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第三十五条　违反本条例第二十三条第一项规定的，在羊卓雍错流域猎捕非国家重点保护野生鸟类及非国家重点保护野生动物的，由野生动物行政主管部门没收猎获物、猎捕工具和违法所得，并处猎获物价值一倍以上五倍以下的罚款；没有猎获物的，并处二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任；在羊卓雍错流域猎捕国家重点保护野生鸟类及国家重点保护野生动物的，由野生动物行政主管部门没收猎获物、猎捕工具和违法所得，并处猎获物价值二倍以上十倍以下的罚款；没有猎获物的，并处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
破坏野生动物栖息地的，由野生动物行政主管部门责令停
止破坏行为，限期恢复原状，依照有关法律法规的规定处罚。
违反本条例第二十三条第二项规定的，由渔业行政主管部门责令停止违法行为，采取补救措施，并处一万元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_0a781e34c219_35 := inBand 200000 1000000
theorem rule_0a781e34c219_35 (fen : Nat) :
    check_0a781e34c219_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0a781e34c219_35 199999, check_0a781e34c219_35 200000, check_0a781e34c219_35 1000000, check_0a781e34c219_35 1000001) =
    (false, true, true, false) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第三十九条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_0a781e34c219_39 := reached 20190901
theorem rule_0a781e34c219_39 (d : Nat) (h : check_0a781e34c219_39 d) (later : Nat) (le : d ≤ later) :
    check_0a781e34c219_39 later := reached_later h le
example : ¬ check_0a781e34c219_39 20190831 ∧ check_0a781e34c219_39 20190901 := by
  unfold check_0a781e34c219_39 reached
  decide

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文
第五十条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_c45053ce1cc2_50 := reached 20230501
theorem rule_c45053ce1cc2_50 (d : Nat) (h : check_c45053ce1cc2_50 d) (later : Nat) (le : d ≤ later) :
    check_c45053ce1cc2_50 later := reached_later h le
example : ¬ check_c45053ce1cc2_50 20230430 ∧ check_c45053ce1cc2_50 20230501 := by
  unfold check_c45053ce1cc2_50 reached
  decide

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文
第十四条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）倾倒、堆放、贮存固体废物；
（三）法律法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_aa2f5b14d9e3_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_aa2f5b14d9e3_14 (x1 x2 x3 : Bool) :
    check_aa2f5b14d9e3_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_aa2f5b14d9e3_14, and_assoc]
example : (check_aa2f5b14d9e3_14 false false false, check_aa2f5b14d9e3_14 false false true, check_aa2f5b14d9e3_14 true false false) =
    (false, true, true) := by decide

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文
第三十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_aa2f5b14d9e3_30 := reached 20250101
theorem rule_aa2f5b14d9e3_30 (d : Nat) (h : check_aa2f5b14d9e3_30 d) (later : Nat) (le : d ≤ later) :
    check_aa2f5b14d9e3_30 later := reached_later h le
example : ¬ check_aa2f5b14d9e3_30 20241231 ∧ check_aa2f5b14d9e3_30 20250101 := by
  unfold check_aa2f5b14d9e3_30 reached
  decide

end LocalLaw.Supplement
