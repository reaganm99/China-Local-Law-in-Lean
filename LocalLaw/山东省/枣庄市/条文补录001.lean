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

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文
第四十条　违反本条例第三十七条规定，未履行查询义务，或者招用、继续聘用具有相关违法犯罪记录人员的，由教育、人力资源和社会保障、市场监督管理等部门按照职责分工责令限期改正，给予警告，并处五万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿或者吊销营业执照、吊销相关许可证，并处五万元以上五十万元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_97450335b7fc_40 := inBand 5000000 50000000
theorem rule_97450335b7fc_40 (fen : Nat) :
    check_97450335b7fc_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_97450335b7fc_40 4999999, check_97450335b7fc_40 5000000, check_97450335b7fc_40 50000000, check_97450335b7fc_40 50000001) =
    (false, true, true, false) := by decide

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文
第四十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_97450335b7fc_43 := reached 20260101
theorem rule_97450335b7fc_43 (d : Nat) (h : check_97450335b7fc_43 d) (later : Nat) (le : d ≤ later) :
    check_97450335b7fc_43 later := reached_later h le
example : ¬ check_97450335b7fc_43 20251231 ∧ check_97450335b7fc_43 20260101 := by
  unfold check_97450335b7fc_43 reached
  decide

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文
第三十八条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_0d83127593f6_38 := reached 20251201
theorem rule_0d83127593f6_38 (d : Nat) (h : check_0d83127593f6_38 d) (later : Nat) (le : d ≤ later) :
    check_0d83127593f6_38 later := reached_later h le
example : ¬ check_0d83127593f6_38 20251130 ∧ check_0d83127593f6_38 20251201 := by
  unfold check_0d83127593f6_38 reached
  decide

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文
第五十四条　政府和有关部门及其工作人员有下列情形之一的，约谈其主要负责人，并依法依规追究责任：
（一）在目录清单之外收取涉企行政事业性收费、政府性基金、涉企保证金；
（二）违反合同约定拖欠市场主体的货物、工程、服务等账款；
（三）不履行向市场主体依法作出的政策承诺以及依法订立的各类合同；
（四）其他不履行优化营商环境职责或者损害营商环境的情形。
任一情形 · 「政府和有关部门及其工作人员有下列情形之一的，约谈其主要负责人，并依法依规追究责任：」
-/
def check_41a42e14d482_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_41a42e14d482_54 (x1 x2 x3 x4 : Bool) :
    check_41a42e14d482_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_41a42e14d482_54, and_assoc]
example : (check_41a42e14d482_54 false false false false, check_41a42e14d482_54 false false false true, check_41a42e14d482_54 true false false false) =
    (false, true, true) := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第十一条　传统村落所在地镇人民政府、街道办事处应当自传统村落名录公布之日起一年内，组织编制传统村落保护利用规划或者方案。传统村落保护规划或者方案应当经村民会议或者村民代表会议讨论同意，属于枣庄传统村落的，由区（市）住房和城乡建设部门会同有关部门审核通过后，报区（市）人民政府批准；属于中国传统村落、山东传统村落的，按照国家和省有关规定报批。
镇人民政府、街道办事处应当自规划或者方案审核通过后十日内向社会公布。
传统村落同时是历史文化名村并已编制历史文化名村保护规划的，可以不再编制传统村落保护利用规划或者方案。
日数余量 · 「十日内」
-/
def check_0d3a89d2005b_11 := remaining .day 10
theorem rule_0d3a89d2005b_11 (used : Nat) :
    (∃ r : Int, check_0d3a89d2005b_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0d3a89d2005b_11 .day 9, check_0d3a89d2005b_11 .day 10, check_0d3a89d2005b_11 .day 11, check_0d3a89d2005b_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第十三条　传统村落保护利用规划或者方案，不得擅自修改。
具有下列情形之一，确需修改的，应当按照原程序报批：
（一）所依据的法律、法规或者上位规划发生调整，影响实施的；
（二）因自然灾害或者其他不可抗力等情形影响，无法继续实施的；
（三）因国家、省重大工程建设，确需修改的；
（四）其他经市、区（市）人民政府评估论证确需修改的。
任一情形 · 「具有下列情形之一，确需修改的，应当按照原程序报批：」
-/
def check_0d3a89d2005b_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0d3a89d2005b_13 (x1 x2 x3 x4 : Bool) :
    check_0d3a89d2005b_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0d3a89d2005b_13, and_assoc]
example : (check_0d3a89d2005b_13 false false false false, check_0d3a89d2005b_13 false false false true, check_0d3a89d2005b_13 true false false false) =
    (false, true, true) := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第二十条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和传统风貌的活动；
（二）占用传统村落保护利用规划或者方案确定保留的林地、河湖水系、湿地等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设；
（五）擅自拆除、迁建传统建筑或者拆卸、转让、售卖传统建筑构件；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_0d3a89d2005b_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0d3a89d2005b_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0d3a89d2005b_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0d3a89d2005b_20, and_assoc]
example : (check_0d3a89d2005b_20 false false false false false false, check_0d3a89d2005b_20 false false false false false true, check_0d3a89d2005b_20 true false false false false false) =
    (false, true, true) := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第三十六条　违反本条例第十九条第二款规定，在传统村落核心保护区内，改建、重建、修缮、外部装饰装修建（构）筑物，设置标识、广告等，不符合传统村落保护利用规划或者方案的要求，材料、体量、风格、色彩与传统村落整体风貌不相协调的，由区（市）住房和城乡建设部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，对单位处二万元以上十万元以下的罚款，对个人处二千元以上二万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_0d3a89d2005b_36 := inBand 2000000 10000000
theorem rule_0d3a89d2005b_36 (fen : Nat) :
    check_0d3a89d2005b_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0d3a89d2005b_36 1999999, check_0d3a89d2005b_36 2000000, check_0d3a89d2005b_36 10000000, check_0d3a89d2005b_36 10000001) =
    (false, true, true, false) := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第三十七条　违反本条例第二十条第五项规定，擅自拆除、迁建传统建筑或者拆卸、转让、售卖传统建筑构件的，由区（市）住房和城乡建设部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，对单位并处二万元以上十万元以下的罚款，对个人并处二千元以上二万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_0d3a89d2005b_37 := inBand 2000000 10000000
theorem rule_0d3a89d2005b_37 (fen : Nat) :
    check_0d3a89d2005b_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0d3a89d2005b_37 1999999, check_0d3a89d2005b_37 2000000, check_0d3a89d2005b_37 10000000, check_0d3a89d2005b_37 10000001) =
    (false, true, true, false) := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第四十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_0d3a89d2005b_40 := reached 20250101
theorem rule_0d3a89d2005b_40 (d : Nat) (h : check_0d3a89d2005b_40 d) (later : Nat) (le : d ≤ later) :
    check_0d3a89d2005b_40 later := reached_later h le
example : ¬ check_0d3a89d2005b_40 20241231 ∧ check_0d3a89d2005b_40 20250101 := by
  unfold check_0d3a89d2005b_40 reached
  decide

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文
第三十条　任何单位和个人不得有下列行为：
（一）擅自设置地桩、地锁或者其他障碍物影响公共停车场、道路停车泊位使用；
（二）擅自占用道路或者其他公共区域从事停车经营活动；
（三）擅自挪移、破坏或者拆除停车设备、设施；
（四）其他影响停车设施正常使用的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_69a74300a38c_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_69a74300a38c_30 (x1 x2 x3 x4 : Bool) :
    check_69a74300a38c_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_69a74300a38c_30, and_assoc]
example : (check_69a74300a38c_30 false false false false, check_69a74300a38c_30 false false false true, check_69a74300a38c_30 true false false false) =
    (false, true, true) := by decide

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文
第三十六条　违反本条例第二十七条第一、二项规定，停车场的经营者或者管理者未履行职责的，由城市管理部门责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_69a74300a38c_36 := inBand 20000 100000
theorem rule_69a74300a38c_36 (fen : Nat) :
    check_69a74300a38c_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_69a74300a38c_36 19999, check_69a74300a38c_36 20000, check_69a74300a38c_36 100000, check_69a74300a38c_36 100001) =
    (false, true, true, false) := by decide

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文
第四十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_69a74300a38c_40 := reached 20240501
theorem rule_69a74300a38c_40 (d : Nat) (h : check_69a74300a38c_40 d) (later : Nat) (le : d ≤ later) :
    check_69a74300a38c_40 later := reached_later h le
example : ¬ check_69a74300a38c_40 20240430 ∧ check_69a74300a38c_40 20240501 := by
  unfold check_69a74300a38c_40 reached
  decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文
第二十二条　在县道、乡道上的禁止行为按照有关法律法规执行。
在村道以及村道用地范围内禁止下列行为：
（一）种植农作物、堆放物料以及设置其他障碍物；
（二）打场晒粮、摆摊设点；
（三）挖沟引水、漫路灌溉；
（四）堆粪沤肥、倾倒垃圾以及撒漏污物；
（五）其他破坏、损坏、污染村道和影响村道使用的行为。
禁止行为 · 「在村道以及村道用地范围内禁止下列行为：」
-/
def check_896bd4a8338d_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_896bd4a8338d_22 (x1 x2 x3 x4 x5 : Bool) :
    check_896bd4a8338d_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_896bd4a8338d_22, and_assoc]
example : (check_896bd4a8338d_22 false false false false false, check_896bd4a8338d_22 false false false false true, check_896bd4a8338d_22 true false false false false) =
    (false, true, true) := by decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文
第五十一条　违反本条例第二十二条第二款规定的，由区（市）交通运输主管部门责令限期改正；逾期不改正的，处二百元以上一千元以下的罚款；情节严重的，处一千元以上三千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_896bd4a8338d_51 := inBand 20000 100000
theorem rule_896bd4a8338d_51 (fen : Nat) :
    check_896bd4a8338d_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_896bd4a8338d_51 19999, check_896bd4a8338d_51 20000, check_896bd4a8338d_51 100000, check_896bd4a8338d_51 100001) =
    (false, true, true, false) := by decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文
第五十二条　违反本条例第二十三条规定，在村道建筑控制区内新建、扩建建筑物和构筑物，或者在村道建筑控制区外修建的建筑物、构筑物以及其他设施遮挡公路安全标志、妨碍安全视距的，由区（市）交通运输主管部门责令限期拆除，处五百元以上二千元以下的罚款；情节严重的，处二千元以上五千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_896bd4a8338d_52 := inBand 50000 200000
theorem rule_896bd4a8338d_52 (fen : Nat) :
    check_896bd4a8338d_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_896bd4a8338d_52 49999, check_896bd4a8338d_52 50000, check_896bd4a8338d_52 200000, check_896bd4a8338d_52 200001) =
    (false, true, true, false) := by decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文
第五十八条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_896bd4a8338d_58 := reached 20210501
theorem rule_896bd4a8338d_58 (d : Nat) (h : check_896bd4a8338d_58 d) (later : Nat) (le : d ≤ later) :
    check_896bd4a8338d_58 later := reached_later h le
example : ¬ check_896bd4a8338d_58 20210430 ∧ check_896bd4a8338d_58 20210501 := by
  unfold check_896bd4a8338d_58 reached
  decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文
第十七条　禁止下列损害古树名木的行为：
（一）砍伐或者擅自移植；
（二）刻划、钉钉、剥皮挖根、攀树折枝、悬挂重物；
（三）在古树名木保护范围内新建扩建建筑物或者构筑物、非通透性硬化地面、挖坑取土、动用明火、堆放和倾倒有毒有害物品；
（四）其他损害古树名木正常生长的行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_2063620f0223_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2063620f0223_17 (x1 x2 x3 x4 : Bool) :
    check_2063620f0223_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2063620f0223_17, and_assoc]
example : (check_2063620f0223_17 false false false false, check_2063620f0223_17 false false false true, check_2063620f0223_17 true false false false) =
    (false, true, true) := by decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文
第二十条　古树名木死亡的，养护人应当及时报告区（市）古树名木主管部门。古树名木主管部门应当在接到报告后十个工作日内组织人员进行核实，并查明原因；确认已死亡的，应当按照原审核程序报上级古树名木主管部门备案。
已死亡的古树名木具有重要景观、文化、科研价值的，可以采取相应处理措施后予以保留。确需砍伐的，应当依法办理审批手续。
工作日数余量 · 「十个工作日内」
-/
def check_2063620f0223_20 := remaining .workday 10
theorem rule_2063620f0223_20 (used : Nat) :
    (∃ r : Int, check_2063620f0223_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2063620f0223_20 .workday 9, check_2063620f0223_20 .workday 10, check_2063620f0223_20 .workday 11, check_2063620f0223_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文
第二十二条　违反本条例规定，擅自移动或者损毁古树名木保护标志、保护设施的，由古树名木主管部门责令停止违法行为、限期恢复原状，可以处二百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2063620f0223_22 := inBand 20000 50000
theorem rule_2063620f0223_22 (fen : Nat) :
    check_2063620f0223_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2063620f0223_22 19999, check_2063620f0223_22 20000, check_2063620f0223_22 50000, check_2063620f0223_22 50001) =
    (false, true, true, false) := by decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文
第二十四条　违反本条例规定，砍伐或者擅自移植古树名木的，由古树名木主管部门责令停止违法行为，没收违法所得，赔偿损失，并按下列规定处罚：
（一）砍伐或者擅自移植名木和一级保护的古树，每株处十万元以上三十万元以下罚款；
（二）砍伐或者擅自移植二级保护的古树，每株处五万元以上十万元以下罚款；
（三）砍伐或者擅自移植三级保护的古树，每株处三万元以上五万元以下罚款。
违反本条例规定，砍伐或者擅自移植古树后续资源的，由古树名木主管部门责令停止违法行为，没收违法所得，赔偿损失，并处每株一万元以上三万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_2063620f0223_24 := inBand 10000000 30000000
theorem rule_2063620f0223_24 (fen : Nat) :
    check_2063620f0223_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_2063620f0223_24 9999999, check_2063620f0223_24 10000000, check_2063620f0223_24 30000000, check_2063620f0223_24 30000001) =
    (false, true, true, false) := by decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文
第二十七条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_2063620f0223_27 := reached 20190501
theorem rule_2063620f0223_27 (d : Nat) (h : check_2063620f0223_27 d) (later : Nat) (le : d ≤ later) :
    check_2063620f0223_27 later := reached_later h le
example : ¬ check_2063620f0223_27 20190430 ∧ check_2063620f0223_27 20190501 := by
  unfold check_2063620f0223_27 reached
  decide

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文
第十条　本办法自2024年1月1日起施行。
施行日 · 「本办法自2024年1月1日起施行。」
-/
def check_5d1fd4a28513_10 := reached 20240101
theorem rule_5d1fd4a28513_10 (d : Nat) (h : check_5d1fd4a28513_10 d) (later : Nat) (le : d ≤ later) :
    check_5d1fd4a28513_10 later := reached_later h le
example : ¬ check_5d1fd4a28513_10 20231231 ∧ check_5d1fd4a28513_10 20240101 := by
  unfold check_5d1fd4a28513_10 reached
  decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第十八条　城市园林绿化行政主管部门应当建立园林绿化工程数字档案管理系统，及时对竣工后的园林绿化工程资料进行归档管理。
建设单位应当在园林绿化工程项目竣工验收合格后十五个工作日内，将园林绿化工程档案资料移交城建档案管理部门。
工作日数余量 · 「十五个工作日内」
-/
def check_51c709f4ad2e_18 := remaining .workday 15
theorem rule_51c709f4ad2e_18 (used : Nat) :
    (∃ r : Int, check_51c709f4ad2e_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_51c709f4ad2e_18 .workday 14, check_51c709f4ad2e_18 .workday 15, check_51c709f4ad2e_18 .workday 16, check_51c709f4ad2e_18 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第二十九条　禁止下列损坏城市绿化以及绿化设施的行为：
（一）在树木上刻划、钉钉，缠绕绳索，擅自架设电线电缆或者照明设施；
（二）损毁草坪绿篱，以剪枝、折枝、剥皮、挖根等方式损坏花卉、树木，擅自采摘花果；
（三）在花坛、绿地内停放车辆、堆放杂物；
（四）擅自在绿地内取土，开垦种植，饲养家禽、家畜、宠物，围圈树木；
（五）擅自在距离树干一米范围内埋设影响树木生长的排水、供水、供气、供热、供电等管线或者挖掘坑道；
（六）在绿地内私设坟墓；
（七）在绿地、树穴内倾倒热水或者其他影响树木生长的有毒有害物质，使用水泥、沥青等硬化树穴；
（八）损坏树木支架、栏杆、景观灯、建筑小品、供排水设备等绿化设施；
（九）其他损坏城市绿化和绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化以及绿化设施的行为：」
-/
def check_51c709f4ad2e_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_51c709f4ad2e_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_51c709f4ad2e_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_51c709f4ad2e_29, and_assoc]
example : (check_51c709f4ad2e_29 false false false false false false false false false, check_51c709f4ad2e_29 false false false false false false false false true, check_51c709f4ad2e_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第三十六条　违反本条例规定，未在主体工程建成后六个月内完成建设项目附属绿化工程的，由城市园林绿化行政主管部门责令其限期完成；逾期未完成的，对建设单位按未完成的绿地面积处每平方米三百元以上五百元以下的罚款。
罚款区间 · 「三百元以上五百元以下的罚款」
-/
def check_51c709f4ad2e_36 := inBand 30000 50000
theorem rule_51c709f4ad2e_36 (fen : Nat) :
    check_51c709f4ad2e_36 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_51c709f4ad2e_36 29999, check_51c709f4ad2e_36 30000, check_51c709f4ad2e_36 50000, check_51c709f4ad2e_36 50001) =
    (false, true, true, false) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第三十九条　违反本条例规定，经批准临时占用城市绿地，占用期满后未在规定期限内恢复原状的，由城市园林绿化行政主管部门责令恢复原状，可以按所占绿地面积并处每平方米二百元以上二千元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_51c709f4ad2e_39 := inBand 20000 200000
theorem rule_51c709f4ad2e_39 (fen : Nat) :
    check_51c709f4ad2e_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_51c709f4ad2e_39 19999, check_51c709f4ad2e_39 20000, check_51c709f4ad2e_39 200000, check_51c709f4ad2e_39 200001) =
    (false, true, true, false) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第四十条　违反本条例规定，有下列行为之一的，由城市园林绿化行政主管部门责令停止侵害、限期改正，可以并处罚款；造成损失的，应当承担赔偿责任：
1.  损坏树木花草的，处赔偿费一至三倍的罚款；造成死亡的，处赔偿费三至五倍的罚款;
2.  在绿地、树穴内倾倒热水或者其他影响树木生长的有毒有害物质，使用水泥、沥青等硬化树穴的，处每棵三百元以上三千元以下的罚款；造成树木死亡的，处每棵三千元以上三万元以下的罚款；
3.  损坏绿化设施的，处赔偿费一至三倍的罚款。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def check_51c709f4ad2e_40 := inBand 30000 300000
theorem rule_51c709f4ad2e_40 (fen : Nat) :
    check_51c709f4ad2e_40 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_51c709f4ad2e_40 29999, check_51c709f4ad2e_40 30000, check_51c709f4ad2e_40 300000, check_51c709f4ad2e_40 300001) =
    (false, true, true, false) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第四十一条　违反本条例规定，擅自砍伐树木的，由城市园林绿化行政主管部门责令停止侵害、赔偿损失，可以并处树木赔偿费三至五倍的罚款；经批准砍伐树木但未按照规定补植或者未采取其他补救措施的，由城市园林绿化行政主管部门责令限期改正，可以并处每棵二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_51c709f4ad2e_41 := inBand 20000 200000
theorem rule_51c709f4ad2e_41 (fen : Nat) :
    check_51c709f4ad2e_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_51c709f4ad2e_41 19999, check_51c709f4ad2e_41 20000, check_51c709f4ad2e_41 200000, check_51c709f4ad2e_41 200001) =
    (false, true, true, false) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第四十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_51c709f4ad2e_48 := reached 20200901
theorem rule_51c709f4ad2e_48 (d : Nat) (h : check_51c709f4ad2e_48 d) (later : Nat) (le : d ≤ later) :
    check_51c709f4ad2e_48 later := reached_later h le
example : ¬ check_51c709f4ad2e_48 20200831 ∧ check_51c709f4ad2e_48 20200901 := by
  unfold check_51c709f4ad2e_48 reached
  decide

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文
第十五条　山体保护专项规划是山体保护和管理的依据，任何单位和个人不得擅自改变。
有下列情形之一的，按照本条例第九条规定进行修改：
（一）城市总体规划和土地利用总体规划发生变更的；
（二）国家、省、市重大项目建设确需修改的；
（三）重大公益性项目建设确需修改的；
（四）其他确需修改的情形。
任一情形 · 「有下列情形之一的，按照本条例第九条规定进行修改：」
-/
def check_0970d1bafc92_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0970d1bafc92_15 (x1 x2 x3 x4 : Bool) :
    check_0970d1bafc92_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0970d1bafc92_15, and_assoc]
example : (check_0970d1bafc92_15 false false false false, check_0970d1bafc92_15 false false false true, check_0970d1bafc92_15 true false false false) =
    (false, true, true) := by decide

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文
第四十七条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_0970d1bafc92_47 := reached 20180501
theorem rule_0970d1bafc92_47 (d : Nat) (h : check_0970d1bafc92_47 d) (later : Nat) (le : d ≤ later) :
    check_0970d1bafc92_47 later := reached_later h le
example : ¬ check_0970d1bafc92_47 20180430 ∧ check_0970d1bafc92_47 20180501 := by
  unfold check_0970d1bafc92_47 reached
  decide

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文
第三十六条　违反本条例第八条第四项规定的，由城市管理部门责令其停止违法行为，限期清除；逾期不清除的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_47f0f1481999_36 := inBand 10000 100000
theorem rule_47f0f1481999_36 (fen : Nat) :
    check_47f0f1481999_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_47f0f1481999_36 9999, check_47f0f1481999_36 10000, check_47f0f1481999_36 100000, check_47f0f1481999_36 100001) =
    (false, true, true, false) := by decide

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文
第三十七条　违反本条例第八条第五项规定，携犬出户未束犬链（绳），未由完全民事行为能力人牵领，或者未及时清除排泄物的，由城市管理部门责令改正；拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_47f0f1481999_37 := inBand 5000 50000
theorem rule_47f0f1481999_37 (fen : Nat) :
    check_47f0f1481999_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_47f0f1481999_37 4999, check_47f0f1481999_37 5000, check_47f0f1481999_37 50000, check_47f0f1481999_37 50001) =
    (false, true, true, false) := by decide

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文
第四十条　违反本条例第九条第六项规定，巡游出租车驾驶员拒载、随意涨价的，由交通运输部门责令改正，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_47f0f1481999_40 := inBand 20000 50000
theorem rule_47f0f1481999_40 (fen : Nat) :
    check_47f0f1481999_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_47f0f1481999_40 19999, check_47f0f1481999_40 20000, check_47f0f1481999_40 50000, check_47f0f1481999_40 50001) =
    (false, true, true, false) := by decide

/- 《枣庄市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863537f2dc26b4
原文
第十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_760de2ef270d_10 := reached 20230101
theorem rule_760de2ef270d_10 (d : Nat) (h : check_760de2ef270d_10 d) (later : Nat) (le : d ≤ later) :
    check_760de2ef270d_10 later := reached_later h le
example : ¬ check_760de2ef270d_10 20221231 ∧ check_760de2ef270d_10 20230101 := by
  unfold check_760de2ef270d_10 reached
  decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第十三条　燃气工程项目竣工后，建设单位应当依法组织竣工验收。未经验收或者验收不合格的，不得交付使用。
建设单位应当在燃气工程项目竣工验收合格之日起十五日内，按照有关规定向住房城乡建设部门备案。
燃气工程项目竣工验收后，建设单位应当及时向城建档案管理机构移交竣工图、竣工测量成果等档案。
日数余量 · 「十五日内」
-/
def check_82a418a2be96_13 := remaining .day 15
theorem rule_82a418a2be96_13 (used : Nat) :
    (∃ r : Int, check_82a418a2be96_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_82a418a2be96_13 .day 14, check_82a418a2be96_13 .day 15, check_82a418a2be96_13 .day 16, check_82a418a2be96_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第二十五条　首次向用户供气前，燃气经营企业应当对其进行安全检查。有下列情形之一的，燃气经营企业不得供气：
（一）燃气储存或者用气场所不符合安全用气条件的；
（二）燃气设施、燃气燃烧器具、连接软管、气瓶调压器等不符合安全用气条件的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，燃气经营企业不得供气：」
-/
def check_82a418a2be96_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_82a418a2be96_25 (x1 x2 x3 : Bool) :
    check_82a418a2be96_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_82a418a2be96_25, and_assoc]
example : (check_82a418a2be96_25 false false false, check_82a418a2be96_25 false false true, check_82a418a2be96_25 true false false) =
    (false, true, true) := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第五十条　违反本条例规定，燃气经营企业有下列行为之一的，由住房城乡建设部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任：
（一）未将气瓶配送到户，或者未进行随瓶安全检查并如实记录的；
（二）首次向用户供气前，未对其进行安全检查，或者对不具备安全使用条件而为其供气的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_82a418a2be96_50 := inBand 1000000 10000000
theorem rule_82a418a2be96_50 (fen : Nat) :
    check_82a418a2be96_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_82a418a2be96_50 999999, check_82a418a2be96_50 1000000, check_82a418a2be96_50 10000000, check_82a418a2be96_50 10000001) =
    (false, true, true, false) := by decide

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文
第二十六条　 本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_dfeeb3f234f6_26 := reached 20211001
theorem rule_dfeeb3f234f6_26 (d : Nat) (h : check_dfeeb3f234f6_26 d) (later : Nat) (le : d ≤ later) :
    check_dfeeb3f234f6_26 later := reached_later h le
example : ¬ check_dfeeb3f234f6_26 20210930 ∧ check_dfeeb3f234f6_26 20211001 := by
  unfold check_dfeeb3f234f6_26 reached
  decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第十六条　电梯的安装、改造、修理，应当由电梯制造单位或者其委托的取得相应资质的单位进行。受委托单位不得转包、分包或者变相转包、分包。
原电梯制造单位已经注销或者不再具备相应资质的，电梯的改造、修理应当由电梯使用单位委托取得相应资质的单位进行。承担电梯改造、修理的单位，对电梯质量安全负责，并向电梯使用单位提供电梯改造、修理的技术资料。改造单位应当更换电梯产品铭牌，并承担电梯制造单位的义务。
电梯安装、改造和重大修理竣工并经监督检验合格后三十日内，施工单位应当向使用单位移交有关技术资料、监督检验报告，并办理书面交接手续。
日数余量 · 「三十日内」
-/
def check_89b9dfa76827_16 := remaining .day 30
theorem rule_89b9dfa76827_16 (used : Nat) :
    (∃ r : Int, check_89b9dfa76827_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_89b9dfa76827_16 .day 29, check_89b9dfa76827_16 .day 30, check_89b9dfa76827_16 .day 31, check_89b9dfa76827_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第二十二条　电梯使用单位是电梯使用安全的责任主体，对电梯使用安全负责，履行下列义务：
（一）建立电梯安全管理制度和安全技术档案。使用单位发生变更的，应当及时移交电梯安全技术档案；
（二）在电梯投入使用前或者投入使用后三十日内向特种设备安全监督管理部门办理使用登记。电梯使用单位变更的，自变更之日起十日内办理变更登记；
（三）在检验合格有效期届满前一个月向特种设备检验机构申请定期检验，未经检验或者检验不合格的电梯，不得使用；
（四）在电梯显著位置张贴电梯使用标志、安全注意事项、警示标志和应急救援电话。电梯使用标志丢失、破损，或者记载信息发生变更的，应当及时申领；
（五）每个住宅小区应当至少配备一名电梯安全管理人员，电梯数量超过二十台的，应当配备有资格的专职电梯安全管理人员；
（六）对使用的电梯进行定期自行检查，委托具有相应资质的单位进行日常维护保养，对维护保养工作进行现场监督、确认；
（七）确保电梯紧急报警装置有效使用，并与值班人员通讯畅通；
（八）对公众聚集场所的电梯，应当配备视频监控设施，并保证视频监控设施正常运行，监控数据保存不少于三十日；
（九）对公众聚集场所使用的电梯和使用年限超过十五年的电梯，根据日常运行的实际需要，与维护保养单位约定增加维护保养频次和维护保养项目；
（十）对运载装修材料、建筑垃圾以及容易造成电梯损坏的家具、家电等物品的，采取有效的安全防护措施或者安排人员进行现场管理；
（十一）电梯发生故障或者存在事故隐患的，立即停止使用，在电梯口的显著位置设置停用标志，并及时通知电梯维护保养单位检修；
（十二）电梯需要修理、改造、更新的，应当以书面形式及时告知业主；
（十三）法律法规以及安全技术规范规定的其他义务。
日数余量 · 「三十日内」
-/
def check_89b9dfa76827_22 := remaining .day 30
theorem rule_89b9dfa76827_22 (used : Nat) :
    (∃ r : Int, check_89b9dfa76827_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_89b9dfa76827_22 .day 29, check_89b9dfa76827_22 .day 30, check_89b9dfa76827_22 .day 31, check_89b9dfa76827_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第二十八条　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。维护保养单位应当聘用依法取得资格的人员从事电梯维护保养作业，不得聘用已在其他维护保养单位任职的维护保养人员。
电梯维护保养单位在本市首次开展维护保养前，应当将单位名称、办公地点、资质范围、作业人员、应急救援电话等信息书面告知特种设备安全监督管理部门；信息发生变更的，应当于七日内报告特种设备安全监督管理部门。
日数余量 · 「七日内」
-/
def check_89b9dfa76827_28 := remaining .day 7
theorem rule_89b9dfa76827_28 (used : Nat) :
    (∃ r : Int, check_89b9dfa76827_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_89b9dfa76827_28 .day 6, check_89b9dfa76827_28 .day 7, check_89b9dfa76827_28 .day 8, check_89b9dfa76827_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第三十二条　电梯检验机构依法从事电梯监督检验、定期检验，履行下列职责:
（一）受理检验申请后，应当在十个工作日内实施现场检验，并在检验完成后十个工作日内客观、公正地出具检验报告。检验合格的，发放电梯使用标志；
（二）建立电梯检验数据库，在出具检验报告后三个工作日内，向特种设备安全监督管理系统上传电梯检验信息；
（三）在检验时，对智能化监测装置的安装、使用和维护保养情况进行检查；
（四）监督检验不合格的，告知生产单位不得交付使用。定期检验不合格的，告知使用单位立即停止使用。同时，将检验不合格情况报告特种设备安全监督管理部门；
（五）在检验活动中发现电梯存在严重事故隐患的，立即报告特种设备安全监督管理部门；
（六）法律法规以及安全技术规范规定的其他职责。
工作日数余量 · 「三个工作日内」
-/
def check_89b9dfa76827_32 := remaining .workday 3
theorem rule_89b9dfa76827_32 (used : Nat) :
    (∃ r : Int, check_89b9dfa76827_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_89b9dfa76827_32 .workday 2, check_89b9dfa76827_32 .workday 3, check_89b9dfa76827_32 .workday 4, check_89b9dfa76827_32 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第三十八条　电梯生产、经营、使用、维护保养等单位以及检验、检测机构，有下列情形之一的，特种设备安全监督管理部门可以约谈其主要负责人：
（一）发生电梯事故的；
（二）存在违法违规行为的；
（三）存在严重安全隐患的；
（四）多次被群众投诉举报或者新闻媒体曝光的；
（五）其他需要约谈的情形。
任一情形 · 「电梯生产、经营、使用、维护保养等单位以及检验、检测机构，有下列情形之一的，特种设备安全监督管理部门可以约谈其主要负责人：」
-/
def check_89b9dfa76827_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_89b9dfa76827_38 (x1 x2 x3 x4 x5 : Bool) :
    check_89b9dfa76827_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_89b9dfa76827_38, and_assoc]
example : (check_89b9dfa76827_38 false false false false false, check_89b9dfa76827_38 false false false false true, check_89b9dfa76827_38 true false false false false) =
    (false, true, true) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第四十八条　违反本条例规定，电梯生产单位、维护保养单位设置技术障碍致使电梯发生周期性、重复性停梯的，由特种设备安全监督管理部门责令限期改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_89b9dfa76827_48 := inBand 2000000 5000000
theorem rule_89b9dfa76827_48 (fen : Nat) :
    check_89b9dfa76827_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_89b9dfa76827_48 1999999, check_89b9dfa76827_48 2000000, check_89b9dfa76827_48 5000000, check_89b9dfa76827_48 5000001) =
    (false, true, true, false) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第四十九条　违反本条例规定，改造单位未按规定更换电梯产品铭牌的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_89b9dfa76827_49 := inBand 1000000 3000000
theorem rule_89b9dfa76827_49 (fen : Nat) :
    check_89b9dfa76827_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_89b9dfa76827_49 999999, check_89b9dfa76827_49 1000000, check_89b9dfa76827_49 3000000, check_89b9dfa76827_49 3000001) =
    (false, true, true, false) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第五十条　违反本条例规定，电梯安装单位未按规定移装电梯的，由特种设备安全监督管理部门责令限期改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_89b9dfa76827_50 := inBand 2000000 5000000
theorem rule_89b9dfa76827_50 (fen : Nat) :
    check_89b9dfa76827_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_89b9dfa76827_50 1999999, check_89b9dfa76827_50 2000000, check_89b9dfa76827_50 5000000, check_89b9dfa76827_50 5000001) =
    (false, true, true, false) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第五十一条　违反本条例规定，电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款:
（一）未建立电梯安全管理制度的；
（二）未在电梯显著位置张贴电梯使用标志、应急救援电话的；
（三）委托未依法取得相应许可的单位进行电梯日常维护保养的；
（四）公众聚集场所的电梯未设置视频监控装置的；
（五）未保持电梯应急救援通道畅通的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_89b9dfa76827_51 := inBand 200000 1000000
theorem rule_89b9dfa76827_51 (fen : Nat) :
    check_89b9dfa76827_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_89b9dfa76827_51 199999, check_89b9dfa76827_51 200000, check_89b9dfa76827_51 1000000, check_89b9dfa76827_51 1000001) =
    (false, true, true, false) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第五十三条　违反本条例规定，电梯维护保养单位有下列情形之一的，由特种设备安全监督管理部门责令改正，处一万元以上五万元以下罚款:
（一）聘用已在其他电梯维护保养单位任职的维护保养人员的；
（二）更换的零部件无产品质量合格证明或者安全保护装置无型式试验证书的；
（三）接到电梯困人故障报告后，三十分钟内未赶到现场实施救援的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_89b9dfa76827_53 := inBand 1000000 5000000
theorem rule_89b9dfa76827_53 (fen : Nat) :
    check_89b9dfa76827_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_89b9dfa76827_53 999999, check_89b9dfa76827_53 1000000, check_89b9dfa76827_53 5000000, check_89b9dfa76827_53 5000001) =
    (false, true, true, false) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第五十四条　违反本条例规定，电梯检验机构受理检验申请后未按规定时间实施现场检验或者未及时上传电梯检验信息的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_89b9dfa76827_54 := inBand 1000000 5000000
theorem rule_89b9dfa76827_54 (fen : Nat) :
    check_89b9dfa76827_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_89b9dfa76827_54 999999, check_89b9dfa76827_54 1000000, check_89b9dfa76827_54 5000000, check_89b9dfa76827_54 5000001) =
    (false, true, true, false) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第五十五条　违反本条例规定，使用单位在发生电梯困人故障时，未立即启动应急专项预案，通知电梯维护保养单位实施救援的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_89b9dfa76827_55 := inBand 2000000 10000000
theorem rule_89b9dfa76827_55 (fen : Nat) :
    check_89b9dfa76827_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_89b9dfa76827_55 1999999, check_89b9dfa76827_55 2000000, check_89b9dfa76827_55 10000000, check_89b9dfa76827_55 10000001) =
    (false, true, true, false) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第五十七条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_89b9dfa76827_57 := reached 20200301
theorem rule_89b9dfa76827_57 (d : Nat) (h : check_89b9dfa76827_57 d) (later : Nat) (le : d ≤ later) :
    check_89b9dfa76827_57 later := reached_later h le
example : ¬ check_89b9dfa76827_57 20200229 ∧ check_89b9dfa76827_57 20200301 := by
  unfold check_89b9dfa76827_57 reached
  decide

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文
第六十条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_48e95e2d42da_60 := reached 20241201
theorem rule_48e95e2d42da_60 (d : Nat) (h : check_48e95e2d42da_60 d) (later : Nat) (le : d ≤ later) :
    check_48e95e2d42da_60 later := reached_later h le
example : ¬ check_48e95e2d42da_60 20241130 ∧ check_48e95e2d42da_60 20241201 := by
  unfold check_48e95e2d42da_60 reached
  decide

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文
第十三条　网格长、网格指导员、网格员不得有下列行为：
（一）泄露国家秘密、商业秘密或者个人隐私；
（二）利用工作之便谋取私利；
（三）在工作中弄虚作假、推诿塞责；
（四）态度蛮横、行为粗暴或者故意刁难服务对象；
（五）其他违法行为。
禁止行为 · 「网格长、网格指导员、网格员不得有下列行为：」
-/
def check_6cfade724379_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6cfade724379_13 (x1 x2 x3 x4 x5 : Bool) :
    check_6cfade724379_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6cfade724379_13, and_assoc]
example : (check_6cfade724379_13 false false false false false, check_6cfade724379_13 false false false false true, check_6cfade724379_13 true false false false false) =
    (false, true, true) := by decide

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文
第二十六条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_6cfade724379_26 := reached 20230301
theorem rule_6cfade724379_26 (d : Nat) (h : check_6cfade724379_26 d) (later : Nat) (le : d ≤ later) :
    check_6cfade724379_26 later := reached_later h le
example : ¬ check_6cfade724379_26 20230228 ∧ check_6cfade724379_26 20230301 := by
  unfold check_6cfade724379_26 reached
  decide

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文
第四十二条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_b0b9e1d36b95_42 := reached 20231001
theorem rule_b0b9e1d36b95_42 (d : Nat) (h : check_b0b9e1d36b95_42 d) (later : Nat) (le : d ≤ later) :
    check_b0b9e1d36b95_42 later := reached_later h le
example : ¬ check_b0b9e1d36b95_42 20230930 ∧ check_b0b9e1d36b95_42 20231001 := by
  unfold check_b0b9e1d36b95_42 reached
  decide

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文
第四十二条　违反本条例第十七条有关规定，有下列行为之一的，按照下列规定处理：
（一）违反第六项规定的，由国土资源部门责令停止违法行为，没收违法所得，处一万元以上五万元以下的罚款；
（二）违反第九项规定的，由环境保护部门责令停止违法行为；情节严重的，处一万元以上五万元以下的罚款。
任一情形 · 「违反本条例第十七条有关规定，有下列行为之一的，按照下列规定处理：」
-/
def check_c4070f56d359_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c4070f56d359_42 (x1 x2 : Bool) :
    check_c4070f56d359_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c4070f56d359_42]
example : (check_c4070f56d359_42 false false, check_c4070f56d359_42 false true, check_c4070f56d359_42 true false) =
    (false, true, true) := by decide

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文
第四十六条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_c4070f56d359_46 := reached 20190301
theorem rule_c4070f56d359_46 (d : Nat) (h : check_c4070f56d359_46 d) (later : Nat) (le : d ≤ later) :
    check_c4070f56d359_46 later := reached_later h le
example : ¬ check_c4070f56d359_46 20190228 ∧ check_c4070f56d359_46 20190301 := by
  unfold check_c4070f56d359_46 reached
  decide

end LocalLaw.Supplement
