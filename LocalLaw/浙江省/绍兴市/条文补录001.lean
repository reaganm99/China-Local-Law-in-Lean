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

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文
第七条　古香榧群保护范围内禁止下列行为：
（一）擅自对古榧树砍伐、采挖、迁移或者毁根、剥皮；
（二）在单株古榧树法定保护范围内新建扩建建（构）筑物、挖坑取土、动用明火、采石、非通透性硬化地面、倾倒有害污水和堆放有毒有害物品；
（三）以刻划、钉钉子、剪枝、采穗等方式损害古榧树的行为。
违反本条第一款第二项规定损害古榧树的，由林业行政主管部门责令改正，可以处五千元以上一万元以下的罚款；情节严重的，处一万元以上十万元以下的罚款。
违反本条第一款第三项规定的，由林业行政主管部门责令改正，可以处二百元以上二千元以下的罚款；情节严重的，处二千元以上三万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_f2245953167f_7 := inBand 500000 1000000
theorem rule_f2245953167f_7 (fen : Nat) :
    check_f2245953167f_7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f2245953167f_7 499999, check_f2245953167f_7 500000, check_f2245953167f_7 1000000, check_f2245953167f_7 1000001) =
    (false, true, true, false) := by decide

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文
第八条　在古香榧群保护核心区内除本规定第七条的禁止行为外，还禁止下列行为：
（一）垦造耕地；
（二）全垦造林；
（三）新建、扩建规模化畜禽养殖场；
（四）新建、扩建排放生产性污染物的工业类建设项目。
违反本条第一款第二项规定的，由水行政主管部门责令停止违法行为，责令限期采取退耕、恢复植被等补救措施；逾期不采取补救措施的，按照面积对个人处每平方米二元的罚款，对单位处每平方米五元以上十元以下的罚款。
违反本条第一款第三项、第四项规定的，由环境保护行政主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报同级人民政府责令拆除或者关闭。在饮用水水源保护区新建、扩建规模化畜禽养殖场或者新建、扩建排放生产性污染物的工业类建设项目的，由环境保护行政主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「五元以上十元以下的罚款」
-/
def check_f2245953167f_8 := inBand 500 1000
theorem rule_f2245953167f_8 (fen : Nat) :
    check_f2245953167f_8 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_f2245953167f_8 499, check_f2245953167f_8 500, check_f2245953167f_8 1000, check_f2245953167f_8 1001) =
    (false, true, true, false) := by decide

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文
第九条　柯桥区、诸暨市、嵊州市人民政府应当在古香榧群保护范围的醒目位置设置全球重要农业文化遗产标志、古香榧群保护范围以及核心区分布示意图。标志和示意图的内容、样式由市林业行政主管部门审定。
单位或者个人擅自移动、遮挡、涂改或者损毁依法设置的标志和示意图的，由林业行政主管部门责令改正，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_f2245953167f_9 := inBand 100000 500000
theorem rule_f2245953167f_9 (fen : Nat) :
    check_f2245953167f_9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f2245953167f_9 99999, check_f2245953167f_9 100000, check_f2245953167f_9 500000, check_f2245953167f_9 500001) =
    (false, true, true, false) := by decide

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文
第十一条　柯桥区、诸暨市、嵊州市人民政府应当在古榧树列入保护目录后一年内设立保护标志，设置必要的保护设施。
单位或者个人损毁、擅自移动古榧树保护标志、保护设施的，由林业行政主管部门责令改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_f2245953167f_11 := inBand 50000 500000
theorem rule_f2245953167f_11 (fen : Nat) :
    check_f2245953167f_11 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f2245953167f_11 49999, check_f2245953167f_11 50000, check_f2245953167f_11 500000, check_f2245953167f_11 500001) =
    (false, true, true, false) := by decide

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文
第二十三条　市和柯桥区、诸暨市、嵊州市人民政府及其部门、古香榧群所在地的乡（镇）人民政府的工作人员有下列行为之一的，由有权机关依法处置：
（一）未按照法定程序组织编制保护规划或者擅自修改保护规划的；
（二）违反规定批准垦造耕地的；
（三）接到古榧树生长衰弱、濒危等症状报告，未进行调查核实，及时组织救治的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「市和柯桥区、诸暨市、嵊州市人民政府及其部门、古香榧群所在地的乡（镇）人民政府的工作人员有下列行为之一的，由有权机关依法处置：」
-/
def check_f2245953167f_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f2245953167f_23 (x1 x2 x3 x4 : Bool) :
    check_f2245953167f_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f2245953167f_23, and_assoc]
example : (check_f2245953167f_23 false false false false, check_f2245953167f_23 false false false true, check_f2245953167f_23 true false false false) =
    (false, true, true) := by decide

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文
第十九条　在古城范围内进行建设活动，应当符合古城保护相关规划的要求，不得有下列行为：
（一）损坏、擅自拆除列入保护名录的建（构）筑物；
（二）破坏自然环境、传统路网和街巷体系、视线走廊和特色风貌带；
（三）超出建筑高度、体量等控制指标，或者不符合城市色彩、建筑风格和街道界面等要求；
（四）损害历史文化遗产的真实性和完整性；
（五）其他违反古城保护相关规划的行为。
禁止行为 · 「在古城范围内进行建设活动，应当符合古城保护相关规划的要求，不得有下列行为：」
-/
def check_d94837381a7b_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d94837381a7b_19 (x1 x2 x3 x4 x5 : Bool) :
    check_d94837381a7b_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d94837381a7b_19, and_assoc]
example : (check_d94837381a7b_19 false false false false false, check_d94837381a7b_19 false false false false true, check_d94837381a7b_19 true false false false false) =
    (false, true, true) := by decide

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文
第四十六条　违反本条例第十六条第二款规定，所有权人、使用人或者代管人未履行预先保护义务造成有保护价值的对象毁损的，由越城区综合行政执法部门责令限期恢复原状或者采取其他补救措施，对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d94837381a7b_46 := inBand 1000000 5000000
theorem rule_d94837381a7b_46 (fen : Nat) :
    check_d94837381a7b_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d94837381a7b_46 999999, check_d94837381a7b_46 1000000, check_d94837381a7b_46 5000000, check_d94837381a7b_46 5000001) =
    (false, true, true, false) := by decide

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文
第四十七条　违反本条例第二十五条第一款、第二十六条第二款规定，有下列情形之一的，由越城区综合行政执法部门责令限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款：
（一）擅自拆卸、转让传统民居的构件的；
（二）未按照传统民居形制导则和图集进行修缮、翻建、改建或者扩建的；
（三）造成传统民居毁损的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d94837381a7b_47 := inBand 1000000 5000000
theorem rule_d94837381a7b_47 (fen : Nat) :
    check_d94837381a7b_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d94837381a7b_47 999999, check_d94837381a7b_47 1000000, check_d94837381a7b_47 5000000, check_d94837381a7b_47 5000001) =
    (false, true, true, false) := by decide

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文
第二十六条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_c7873ffdece3_26 := reached 20221101
theorem rule_c7873ffdece3_26 (d : Nat) (h : check_c7873ffdece3_26 d) (later : Nat) (le : d ≤ later) :
    check_c7873ffdece3_26 later := reached_later h le
example : ¬ check_c7873ffdece3_26 20221031 ∧ check_c7873ffdece3_26 20221101 := by
  unfold check_c7873ffdece3_26 reached
  decide

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文
第四十八条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_cfb2d66d102a_48 := reached 20240501
theorem rule_cfb2d66d102a_48 (d : Nat) (h : check_cfb2d66d102a_48 d) (later : Nat) (le : d ≤ later) :
    check_cfb2d66d102a_48 later := reached_later h le
example : ¬ check_cfb2d66d102a_48 20240430 ∧ check_cfb2d66d102a_48 20240501 := by
  unfold check_cfb2d66d102a_48 reached
  decide

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文
第三十三条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_2a953d9968cd_33 := reached 20251101
theorem rule_2a953d9968cd_33 (d : Nat) (h : check_2a953d9968cd_33 d) (later : Nat) (le : d ≤ later) :
    check_2a953d9968cd_33 later := reached_later h le
example : ¬ check_2a953d9968cd_33 20251031 ∧ check_2a953d9968cd_33 20251101 := by
  unfold check_2a953d9968cd_33 reached
  decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第三十五条　禁止下列危害城市轨道交通设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电所、管线、护栏、护网、隔离围墙等设施；
（二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信、信号、监控等系统的正常运行；
（三）擅自在高架桥梁及其附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（四）损坏、移动、遮盖安全标志、监测设施及安全防护设备；
（五）其他危害城市轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通设施设备安全的行为：」
-/
def check_1cd8e404c84f_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1cd8e404c84f_35 (x1 x2 x3 x4 x5 : Bool) :
    check_1cd8e404c84f_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1cd8e404c84f_35, and_assoc]
example : (check_1cd8e404c84f_35 false false false false false, check_1cd8e404c84f_35 false false false false true, check_1cd8e404c84f_35 true false false false false) =
    (false, true, true) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第四十六条　作业单位和个人有下列行为之一的，由综合行政执法部门责令改正，处二千元以上二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款：
（一）违反本条例第二十一条第一款规定，未按照规定编制安全防护方案或者依法不需要办理施工许可的作业活动未在作业前就安全防护方案征得建设单位或者运营单位同意的；
（二）违反本条例第二十二条第一款规定，未对作业影响区域进行动态监测的；
（三）违反第二十二条第二款规定，未按照安全防护方案作业的；
（四）违反第二十二条第二款规定，出现危及城市轨道交通建设或者运营安全的情形，未立即停止作业、采取应急安全保护措施或者未履行报告义务的；
（五）违反第二十二条第三款规定，未及时组织评估并报送评估报告，或者未按照评估报告要求及时采取必要措施的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1cd8e404c84f_46 := inBand 200000 2000000
theorem rule_1cd8e404c84f_46 (fen : Nat) :
    check_1cd8e404c84f_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1cd8e404c84f_46 199999, check_1cd8e404c84f_46 200000, check_1cd8e404c84f_46 2000000, check_1cd8e404c84f_46 2000001) =
    (false, true, true, false) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第四十八条　违反本条例第二十四条第一款规定，运营单位未对城市轨道交通地面线路、车辆段、停车场实行封闭管理，或者未在高架线路设施上设置警示标志的，由市交通运输部门责令改正，处一万元以上十万元以下罚款。
违反本条例第二十四条第二款规定，建设单位或者运营单位未在城市轨道交通高架线路桥下空间设置隔离设施，或者未按照隔离要求进行绿化的，由住房和城乡建设部门或者交通运输部门责令改正，处一万元以上十万元以下罚款。
违反本条例第二十四条第三款规定，使用高架线路桥下空间时危害城市轨道交通建设、运营安全，或者未为高架线路设施日常检查、检测和养护维修预留条件的，由住房和城乡建设部门或者交通运输部门责令相关责任人和单位限期改正、消除影响；逾期未改正的，对个人处五百元以上五千元以下罚款，对单位处五千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_1cd8e404c84f_48 := inBand 50000 500000
theorem rule_1cd8e404c84f_48 (fen : Nat) :
    check_1cd8e404c84f_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1cd8e404c84f_48 49999, check_1cd8e404c84f_48 50000, check_1cd8e404c84f_48 500000, check_1cd8e404c84f_48 500001) =
    (false, true, true, false) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第四十九条　运营单位有下列行为之一的，由市交通运输部门责令限期改正；逾期未改正的，处一千元以上一万元以下罚款：
（一）违反本条例第二十六条规定的行为之一，未履行为乘客提供良好乘车环境的义务的；
（二）违反本条例第二十七条规定的行为之一，未按照要求向乘客提供信息服务的；
（三）违反本条例第三十三条规定，未建立投诉处理制度，或者未及时处理并将处理结果告知乘客的；
（四）违反本条例第三十七条第二款规定，未在车站内醒目位置公示禁止携带的物品目录的；
（五）违反本条例第三十八条第一款规定，未按照要求设置广告设施、商业网点，或者设置的广告设施、商业网点影响城市轨道交通运营安全的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1cd8e404c84f_49 := inBand 100000 1000000
theorem rule_1cd8e404c84f_49 (fen : Nat) :
    check_1cd8e404c84f_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1cd8e404c84f_49 99999, check_1cd8e404c84f_49 100000, check_1cd8e404c84f_49 1000000, check_1cd8e404c84f_49 1000001) =
    (false, true, true, false) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第五十条　运营单位有下列行为之一的，由市交通运输部门责令改正，处一万元以上十万元以下罚款，并可对其主要负责人处二千元以上一万元以下罚款：
（一）违反本条例第三十一条第一款规定，未及时组织乘客换乘或者疏散，或者未履行报告义务的；
（二）违反本条例第四十四条第一款规定，未采取疏解客流措施的；
（三）违反本条例第四十四条第三款规定，未及时告知公众，或者未履行报告义务的。
任一情形 · 「运营单位有下列行为之一的，由市交通运输部门责令改正，处一万元以上十万元以下罚款，并可对其主要负责人处二千元以上一万元以下罚款：」
-/
def check_1cd8e404c84f_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1cd8e404c84f_50 (x1 x2 x3 : Bool) :
    check_1cd8e404c84f_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1cd8e404c84f_50, and_assoc]
example : (check_1cd8e404c84f_50 false false false, check_1cd8e404c84f_50 false false true, check_1cd8e404c84f_50 true false false) =
    (false, true, true) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第五十一条　违反本条例第三十四条、第三十五条规定行为之一，实施危害城市轨道交通运营或者设施设备安全的行为的，运营单位有权予以制止；构成违反治安管理行为的，由公安机关依法处理；尚未构成违反治安管理行为的，由交通运输部门责令改正，可以对个人处五百元以上五千元以下罚款，对单位处五千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_1cd8e404c84f_51 := inBand 50000 500000
theorem rule_1cd8e404c84f_51 (fen : Nat) :
    check_1cd8e404c84f_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1cd8e404c84f_51 49999, check_1cd8e404c84f_51 50000, check_1cd8e404c84f_51 500000, check_1cd8e404c84f_51 500001) =
    (false, true, true, false) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第五十二条　违反本条例第三十六条第一项、第二项规定的，由交通运输部门责令改正；拒不改正的，可以处五十元以下罚款。
违反本条例第三十六条第三项、第四项、第六项、第七项规定的，交通运输部门可以处二十元以上五十元以下罚款。其中，在车站或者列车内随地便溺的，交通运输部门可以处五十元罚款。
违反本条例第三十六条第五项规定的，由交通运输部门责令限期清除；逾期不清除的，可以处五十元以上三百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_1cd8e404c84f_52 := inBand 2000 5000
theorem rule_1cd8e404c84f_52 (fen : Nat) :
    check_1cd8e404c84f_52 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_1cd8e404c84f_52 1999, check_1cd8e404c84f_52 2000, check_1cd8e404c84f_52 5000, check_1cd8e404c84f_52 5001) =
    (false, true, true, false) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第五十三条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_1cd8e404c84f_53 := reached 20220101
theorem rule_1cd8e404c84f_53 (d : Nat) (h : check_1cd8e404c84f_53 d) (later : Nat) (le : d ≤ later) :
    check_1cd8e404c84f_53 later := reached_later h le
example : ¬ check_1cd8e404c84f_53 20211231 ∧ check_1cd8e404c84f_53 20220101 := by
  unfold check_1cd8e404c84f_53 reached
  decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文
第十二条　负有大气环境监督管理职责的部门应当建立协调查处联动机制和第一责任人制度，依法处理对大气污染行为的举报。
投诉举报电话由政务咨询投诉举报平台统一受理、交办。办理单位应当在办理完毕后二个工作日内将处理结果答复投诉举报人，并反馈给受理平台。
受理平台负责大气环境投诉举报情况的汇总和通报。
工作日数余量 · 「二个工作日内」
-/
def check_94a8a79196ed_12 := remaining .workday 2
theorem rule_94a8a79196ed_12 (used : Nat) :
    (∃ r : Int, check_94a8a79196ed_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_94a8a79196ed_12 .workday 1, check_94a8a79196ed_12 .workday 2, check_94a8a79196ed_12 .workday 3, check_94a8a79196ed_12 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文
第三十三条　违反本条例第十八条第三款规定，在禁止区域贮存、加工、制造或者使用产生异味、恶臭、有害气体的物质，由生态环境主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_94a8a79196ed_33 := inBand 1000000 10000000
theorem rule_94a8a79196ed_33 (fen : Nat) :
    check_94a8a79196ed_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_94a8a79196ed_33 999999, check_94a8a79196ed_33 1000000, check_94a8a79196ed_33 10000000, check_94a8a79196ed_33 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文
第三十五条　违反本条例第二十三条第二款规定，建设工程施工工地车辆出入口未设置车辆冲洗和沉淀、排水设施，建筑工程施工工地车辆出入口处和主要道路未进行硬化处理，建筑面积一万平方米以上的施工工地未安装扬尘视频监控系统或者未与监管部门联网的，由住房和城乡建设、交通运输、水利等主管部门按照各自职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_94a8a79196ed_35 := inBand 1000000 10000000
theorem rule_94a8a79196ed_35 (fen : Nat) :
    check_94a8a79196ed_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_94a8a79196ed_35 999999, check_94a8a79196ed_35 1000000, check_94a8a79196ed_35 10000000, check_94a8a79196ed_35 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文
第三十六条　违反本条例第二十六条第二款规定，露天开采、石料加工作业未采取密闭、围挡、喷淋、吸尘、矿区道路硬化等有效防尘措施的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_94a8a79196ed_36 := inBand 1000000 10000000
theorem rule_94a8a79196ed_36 (fen : Nat) :
    check_94a8a79196ed_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_94a8a79196ed_36 999999, check_94a8a79196ed_36 1000000, check_94a8a79196ed_36 10000000, check_94a8a79196ed_36 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文
第三十七条　违反本条例第二十七条第二款规定，未使用清洁能源作为燃料，未安装油烟净化装置或者不清洗维护并正常使用的，直接将油烟排入下水道的，由综合行政执法部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第二十七条第三款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内，新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由综合行政执法部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_94a8a79196ed_37 := inBand 500000 5000000
theorem rule_94a8a79196ed_37 (fen : Nat) :
    check_94a8a79196ed_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_94a8a79196ed_37 499999, check_94a8a79196ed_37 500000, check_94a8a79196ed_37 5000000, check_94a8a79196ed_37 5000001) =
    (false, true, true, false) := by decide

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文
第二十一条　任何单位和个人对列入保护名录的保护对象不得有下列行为：
（一）刻划、涂污的；
（二）擅自修建、改建、添建的；
（三）擅自迁移、拆除的；
（四）其他危害运河遗产要素的行为。
禁止行为 · 「任何单位和个人对列入保护名录的保护对象不得有下列行为：」
-/
def check_635aa00eeb3c_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_635aa00eeb3c_21 (x1 x2 x3 x4 : Bool) :
    check_635aa00eeb3c_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_635aa00eeb3c_21, and_assoc]
example : (check_635aa00eeb3c_21 false false false false, check_635aa00eeb3c_21 false false false true, check_635aa00eeb3c_21 true false false false) =
    (false, true, true) := by decide

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文
第二十七条　市、区人民政府，有关部门及其工作人员有下列行为之一的，由有权机关依法处置：
（一）违反本条例规定未组织编制或者未按照要求编制、变更市大运河世界文化遗产保护规划的；
（二）违反本条例规定未组织保护名录的普查、编制、修订工作的；
（三）因保护和管理不善，致使列入保护名录的运河遗产要素损毁的；
（四）其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「市、区人民政府，有关部门及其工作人员有下列行为之一的，由有权机关依法处置：」
-/
def check_635aa00eeb3c_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_635aa00eeb3c_27 (x1 x2 x3 x4 : Bool) :
    check_635aa00eeb3c_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_635aa00eeb3c_27, and_assoc]
example : (check_635aa00eeb3c_27 false false false false, check_635aa00eeb3c_27 false false false true, check_635aa00eeb3c_27 true false false false) =
    (false, true, true) := by decide

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文
第二十九条　违反本条例第二十一条第一项规定，对除文物、历史建筑以外的保护对象刻划、涂污的，由文物主管部门责令恢复原状，可以处五十元罚款。
违反本条例第二十一条第二项规定，对除文物、历史建筑以外的保护对象擅自修建、改建、添建的，由文物主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；造成原状改变或者历史风貌破坏的，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款。
违反本条例第二十一条第三项规定，对除文物、历史建筑以外的保护对象擅自迁移、拆除的，由文物主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，对单位处二十万元以上五十万元以下罚款，对个人处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_635aa00eeb3c_29 := inBand 5000000 10000000
theorem rule_635aa00eeb3c_29 (fen : Nat) :
    check_635aa00eeb3c_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_635aa00eeb3c_29 4999999, check_635aa00eeb3c_29 5000000, check_635aa00eeb3c_29 10000000, check_635aa00eeb3c_29 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文
第三十八条　违反本条例第十七条第三款规定，居家养老服务中心、养老机构和其他养老服务组织安排未取得有效健康证明的护理人员从事老年人照护服务的，由民政部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_289913d1a614_38 := inBand 1000000 3000000
theorem rule_289913d1a614_38 (fen : Nat) :
    check_289913d1a614_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_289913d1a614_38 999999, check_289913d1a614_38 1000000, check_289913d1a614_38 3000000, check_289913d1a614_38 3000001) =
    (false, true, true, false) := by decide

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文
第三十九条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_289913d1a614_39 := reached 20211201
theorem rule_289913d1a614_39 (d : Nat) (h : check_289913d1a614_39 d) (later : Nat) (le : d ≤ later) :
    check_289913d1a614_39 later := reached_later h le
example : ¬ check_289913d1a614_39 20211130 ∧ check_289913d1a614_39 20211201 := by
  unfold check_289913d1a614_39 reached
  decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第七条　市容环境卫生责任区的责任人应当履行下列责任：
（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱刻画、乱停车、乱堆放、乱晾晒等行为；
（二）保持环境清洁，地面无垃圾、粪便、污水、痰迹、废弃物，清除积水、积雪、积冰；
（三）按照规定设置环境卫生设施并保持整洁、完好；
（四）法律、法规和规章规定的其他责任。
责任人对在责任区内发生的损害市容环境卫生的行为，应当予以劝阻、制止，并可以要求综合行政执法部门查处。
违反本条第一款规定的，责令限期改正；逾期不改正的，对个人处五十元以上二百元以下的罚款，对单位处五百元以上二千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_a1d6f6b3aecc_7 := inBand 5000 20000
theorem rule_a1d6f6b3aecc_7 (fen : Nat) :
    check_a1d6f6b3aecc_7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a1d6f6b3aecc_7 4999, check_a1d6f6b3aecc_7 5000, check_a1d6f6b3aecc_7 20000, check_a1d6f6b3aecc_7 20001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第九条　建筑物、构筑物和其他设施应当保持整洁、完好、美观，其造型、装饰等应当与所在区域环境相协调。
主要街道和重点区域的建筑物、构筑物的所有者、管理者或者使用者应当按照要求定期对建筑物、构筑物外立面进行清洗、修饰，对破损、污损的外立面进行整修。未及时整修的，责令限期改正；逾期不改正的，对个人处一百元以上一千元以下的罚款，对单位处五百元以上五千元以下的罚款。
主要街道和重点区域的建筑物、构筑物外立面存在脱落危险、影响市容和公共安全的，所有者、管理者或者使用者应当排除危险并及时整修。未排除危险、及时整修的，责令限期改正；逾期不改正的，对个人处二百元以上二千元以下的罚款，对单位处一千元以上一万元以下的罚款，并可以依法代为整修，所需费用由违法行为人承担。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_a1d6f6b3aecc_9 := inBand 10000 100000
theorem rule_a1d6f6b3aecc_9 (fen : Nat) :
    check_a1d6f6b3aecc_9 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a1d6f6b3aecc_9 9999, check_a1d6f6b3aecc_9 10000, check_a1d6f6b3aecc_9 100000, check_a1d6f6b3aecc_9 100001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十条　主要街道和重点区域的建筑物、构筑物临街一侧需要设置隔离设施的，应当按照规划要求选用透景或者半透景的围墙、栅栏、绿篱、花坛、草坪等作为分界。
违反前款规定的，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a1d6f6b3aecc_10 := inBand 50000 500000
theorem rule_a1d6f6b3aecc_10 (fen : Nat) :
    check_a1d6f6b3aecc_10 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a1d6f6b3aecc_10 49999, check_a1d6f6b3aecc_10 50000, check_a1d6f6b3aecc_10 500000, check_a1d6f6b3aecc_10 500001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十一条　设置架空管线和铁塔、铁架、铁杆等基础设施以及交接箱等设备，应当符合城市容貌标准。
对现有不符合城市容貌标准的架空管线、基础设施设备，应当逐步改造。
违反本条第一款规定的，责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a1d6f6b3aecc_11 := inBand 200000 2000000
theorem rule_a1d6f6b3aecc_11 (fen : Nat) :
    check_a1d6f6b3aecc_11 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a1d6f6b3aecc_11 199999, check_a1d6f6b3aecc_11 200000, check_a1d6f6b3aecc_11 2000000, check_a1d6f6b3aecc_11 2000001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十二条　机动车、非机动车应当在划定的停车区域有序停放，不得占用盲道、消防通道和消防登高场地，不得影响市容和通行。
擅自设置车挡、地桩、地锁等障碍物占用道路、公共停车泊位的，由公安机关交通管理部门或者综合行政执法部门按照各自职责责令拆除，可以处五百元以上五千元以下的罚款。当事人拒不拆除，已经或者可能危害交通安全的，可以代为拆除，所需费用由违法行为人承担。
在道路、公共停车泊位停放超过三十日的车辆，影响市容环境卫生的，由公安机关交通管理部门或者综合行政执法部门按照各自职责责令车辆所有人在十日内驶离；逾期不驶离或者无法联系车辆所有人的，可以将车辆拖移至指定场所停放，并告知车辆所有人申领。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a1d6f6b3aecc_12 := inBand 50000 500000
theorem rule_a1d6f6b3aecc_12 (fen : Nat) :
    check_a1d6f6b3aecc_12 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a1d6f6b3aecc_12 49999, check_a1d6f6b3aecc_12 50000, check_a1d6f6b3aecc_12 500000, check_a1d6f6b3aecc_12 500001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十三条　城市道路养护维修责任单位和管线产权单位，应当建立健全巡查制度，加强对道路、管线以及附属设施的管理。
路面出现坑凹、隆起、碎裂等损毁情况，影响车辆、行人安全和正常通行，按照有关技术规范需要修复的，养护、维修责任单位应当在发现或者接报后七日内修复。因天气、损毁严重无法按期修复的，由市政工程行政主管部门确定修复期限。
管线以及窨井盖等附属设施缺损的，产权单位或者养护维修责任单位应当在发现或者接报后立即补缺、修复；无法立即补缺、修复的，应当采取有效的安全防护措施，并在二十四小时内进行补缺、修复。
违反本条第三款规定的，由综合行政执法部门责令限期改正，可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a1d6f6b3aecc_13 := inBand 200000 2000000
theorem rule_a1d6f6b3aecc_13 (fen : Nat) :
    check_a1d6f6b3aecc_13 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a1d6f6b3aecc_13 199999, check_a1d6f6b3aecc_13 200000, check_a1d6f6b3aecc_13 2000000, check_a1d6f6b3aecc_13 2000001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十四条　城市道路的修建应当符合国家标准。
新建、扩建、改建的城市道路交付使用以及大修的城市道路竣工后，五年内不得挖掘；因公共建设工程施工等特殊情况确需挖掘的，建设单位应当征询各管线产权单位意见，制订施工方案，明确范围、时限等要求，经市或者区、县（市）人民政府批准后向社会公告。
违反本条第二款规定，擅自挖掘城市道路的，由综合行政执法部门责令限期改正，可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a1d6f6b3aecc_14 := inBand 200000 2000000
theorem rule_a1d6f6b3aecc_14 (fen : Nat) :
    check_a1d6f6b3aecc_14 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a1d6f6b3aecc_14 199999, check_a1d6f6b3aecc_14 200000, check_a1d6f6b3aecc_14 2000000, check_a1d6f6b3aecc_14 2000001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十五条　护栏、指示牌、信号灯、路灯以及候车亭、公共自行车站点等道路公共设施应当保持整洁、完好、有效。出现污损、毁坏的，设置或者养护单位应当及时清洗、维修或者更换。
违反前款规定，未及时清洗、维修或者更换的，责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_a1d6f6b3aecc_15 := inBand 50000 300000
theorem rule_a1d6f6b3aecc_15 (fen : Nat) :
    check_a1d6f6b3aecc_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_a1d6f6b3aecc_15 49999, check_a1d6f6b3aecc_15 50000, check_a1d6f6b3aecc_15 300000, check_a1d6f6b3aecc_15 300001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十七条　禁止在城市道路、公园绿地和其他公共场所的护栏、电杆、桥梁、树木、路牌等公共设施上晾晒、吊挂有碍市容的物品。
主要街道和重点区域临街建筑物的阳台外、窗外、屋顶，不得吊挂有碍市容的物品。
违反前两款规定的，责令改正；拒不改正的，处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_a1d6f6b3aecc_17 := inBand 5000 50000
theorem rule_a1d6f6b3aecc_17 (fen : Nat) :
    check_a1d6f6b3aecc_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_a1d6f6b3aecc_17 4999, check_a1d6f6b3aecc_17 5000, check_a1d6f6b3aecc_17 50000, check_a1d6f6b3aecc_17 50001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十八条　经依法批准临时占用城市道路、广场等公共场所举办公益、商业等活动的，应当按照要求设置环境卫生设施，保持卫生整洁，并及时拆除活动设施、清除废弃物。
违反前款规定，未及时拆除活动设施、清除废弃物的，责令限期改正；逾期不改正的，对活动举办者处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a1d6f6b3aecc_18 := inBand 50000 500000
theorem rule_a1d6f6b3aecc_18 (fen : Nat) :
    check_a1d6f6b3aecc_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a1d6f6b3aecc_18 49999, check_a1d6f6b3aecc_18 50000, check_a1d6f6b3aecc_18 500000, check_a1d6f6b3aecc_18 500001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第二十条　设置户外广告设施应当符合户外广告设施设置规划和技术规范。市容环境卫生行政主管部门应当会同有关部门编制设置规划，经同级人民政府批准后向社会公布。
户外广告设施以及非广告的招牌、电子显示牌、灯箱、画廊、条幅、旗帜、充气装置、实物造型等其他户外设施，应当按照批准的要求设置。
违反本条第二款规定的，责令限期改造或者拆除；逾期不改造或者拆除的，对户外广告设施设置者处一千元以上一万元以下的罚款，对其他户外设施设置者处二百元以上二千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_a1d6f6b3aecc_20 := inBand 100000 1000000
theorem rule_a1d6f6b3aecc_20 (fen : Nat) :
    check_a1d6f6b3aecc_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a1d6f6b3aecc_20 99999, check_a1d6f6b3aecc_20 100000, check_a1d6f6b3aecc_20 1000000, check_a1d6f6b3aecc_20 1000001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第二十二条　禁止在城市道路、广场和其他户外公共场所擅自散发商业性广告、宣传品。
违反前款规定的，责令停止违法行为，对散发行为人处五十元以下的罚款，对广告经营者处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_a1d6f6b3aecc_22 := inBand 100000 1000000
theorem rule_a1d6f6b3aecc_22 (fen : Nat) :
    check_a1d6f6b3aecc_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a1d6f6b3aecc_22 99999, check_a1d6f6b3aecc_22 100000, check_a1d6f6b3aecc_22 1000000, check_a1d6f6b3aecc_22 1000001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第二十三条　城市道路上运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭、覆盖、清洗等措施，不得泄漏、散落、带泥运行。
未采取密闭、覆盖或者其他措施防止物料遗撒的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a1d6f6b3aecc_23 := inBand 200000 2000000
theorem rule_a1d6f6b3aecc_23 (fen : Nat) :
    check_a1d6f6b3aecc_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a1d6f6b3aecc_23 199999, check_a1d6f6b3aecc_23 200000, check_a1d6f6b3aecc_23 2000000, check_a1d6f6b3aecc_23 2000001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第二十四条　水域管理单位应当及时清理垃圾等水面漂浮物，保持水面清洁。
违反前款规定的，由水行政主管部门责令限期清理；逾期不清理的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_a1d6f6b3aecc_24 := inBand 50000 200000
theorem rule_a1d6f6b3aecc_24 (fen : Nat) :
    check_a1d6f6b3aecc_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a1d6f6b3aecc_24 49999, check_a1d6f6b3aecc_24 50000, check_a1d6f6b3aecc_24 200000, check_a1d6f6b3aecc_24 200001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第二十七条　居民应当将废旧家具等大件垃圾和装修、装饰产生的建筑垃圾，堆放到物业服务企业、居民委员会指定的地点或者通过预约清运等方式，由有资质的单位清运。
违反前款规定，未在指定地点堆放的，责令改正，处一百元以上一千元以下的罚款；影响环境或者通行的，可以依法代为清理，所需费用由违法行为人承担。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_a1d6f6b3aecc_27 := inBand 10000 100000
theorem rule_a1d6f6b3aecc_27 (fen : Nat) :
    check_a1d6f6b3aecc_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a1d6f6b3aecc_27 9999, check_a1d6f6b3aecc_27 10000, check_a1d6f6b3aecc_27 100000, check_a1d6f6b3aecc_27 100001) =
    (false, true, true, false) := by decide

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文
第三十六条　违反本条例第七条第五项规定，开展广场舞、露天演唱等户外活动制造噪声干扰他人正常生产生活的，由公安机关对组织者给予警告；警告后不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_77715e9478cf_36 := inBand 20000 50000
theorem rule_77715e9478cf_36 (fen : Nat) :
    check_77715e9478cf_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_77715e9478cf_36 19999, check_77715e9478cf_36 20000, check_77715e9478cf_36 50000, check_77715e9478cf_36 50001) =
    (false, true, true, false) := by decide

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文
第三十七条　违反本条例第七条第六项规定，在室内公共场所和其他有禁烟标识的公共场所吸烟的，由卫生计生行政部门责令其立即改正；拒不改正的，处五十元罚款。
前款规定的公共场所的经营管理单位对违反规定的吸烟行为不予劝阻、制止，由卫生计生行政部门予以警告，并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_77715e9478cf_37 := inBand 50000 500000
theorem rule_77715e9478cf_37 (fen : Nat) :
    check_77715e9478cf_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_77715e9478cf_37 49999, check_77715e9478cf_37 50000, check_77715e9478cf_37 500000, check_77715e9478cf_37 500001) =
    (false, true, true, false) := by decide

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文
第三十九条　违反本条例第十一条第三项规定，在限养区内饲养烈性犬、大型犬的，由综合行政执法部门责令限期改正；逾期未改正的，处二千元以上五千元以下罚款，并处没收犬只。在限养区外违反规定携带烈性犬、大型犬出户的，由综合行政执法部门责令改正；拒不改正的，处二百元以上五百元以下罚款；情节严重的，没收犬只。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_77715e9478cf_39 := inBand 200000 500000
theorem rule_77715e9478cf_39 (fen : Nat) :
    check_77715e9478cf_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_77715e9478cf_39 199999, check_77715e9478cf_39 200000, check_77715e9478cf_39 500000, check_77715e9478cf_39 500001) =
    (false, true, true, false) := by decide

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文
第四十三条　本条例自2017年12月1日起施行。
施行日 · 「本条例自2017年12月1日起施行。」
-/
def check_77715e9478cf_43 := reached 20171201
theorem rule_77715e9478cf_43 (d : Nat) (h : check_77715e9478cf_43 d) (later : Nat) (le : d ≤ later) :
    check_77715e9478cf_43 later := reached_later h le
example : ¬ check_77715e9478cf_43 20171130 ∧ check_77715e9478cf_43 20171201 := by
  unfold check_77715e9478cf_43 reached
  decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文
第十一条　乡镇人民政府、街道办事处应当在村庄规划批准后二十日内将规划成果公布于政府门户网站和村公告栏。乡镇人民政府、街道办事处和村民委员会应当为村民和有关利害关系人查询村庄规划内容提供便利。公布的规划成果应当简明易懂，图文结合。
日数余量 · 「二十日内」
-/
def check_bdb1d17e94fa_11 := remaining .day 20
theorem rule_bdb1d17e94fa_11 (used : Nat) :
    (∃ r : Int, check_bdb1d17e94fa_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bdb1d17e94fa_11 .day 19, check_bdb1d17e94fa_11 .day 20, check_bdb1d17e94fa_11 .day 21, check_bdb1d17e94fa_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文
第三十一条　在村庄规划区内使用集体所有土地进行村民住房建设的，村民应当持村民委员会签署的书面同意意见、使用土地的有关证明文件、住宅设计图件等有关材料向乡镇人民政府、街道办事处提出申请。
乡镇人民政府、街道办事处自受理申请之日起五个工作日内完成现场踏勘和审核，认为符合乡村建设规划许可和宅基地用地审批条件的，应当将拟建房对象、用地位置、用地面积、基底面积、建筑面积、建筑层数和建筑高度以及原地上建筑物处理等情况在村公告栏等场所进行公告，公告期限不少于十日。
公告无异议的，乡镇人民政府、街道办事处应当自公告期限届满之日起五个工作日内依法办理乡村建设规划许可；宅基地用地由乡镇人民政府批准或者街道所在地县级人民政府批准。
乡镇人民政府、街道办事处应当在核发乡村建设规划许可证之日起十个工作日内将相关许可内容在建房所在现场公布。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_bdb1d17e94fa_31 := remaining .workday 5
theorem rule_bdb1d17e94fa_31 (used : Nat) :
    (∃ r : Int, check_bdb1d17e94fa_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bdb1d17e94fa_31 .workday 4, check_bdb1d17e94fa_31 .workday 5, check_bdb1d17e94fa_31 .workday 6, check_bdb1d17e94fa_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文
第三十八条　各级人民政府、街道办事处、有关主管部门及其工作人员，有下列情形之一的，对直接负责的主管人员和其他责任人员依法给予处分：
（一）未按照规定组织编制、修编村庄规划的；
（二）违反村庄规划核发乡村建设规划许可的；
（三）未按照规定履行村庄建设巡查职责导致违法建设发生的；
（四）有其他玩忽职守、滥用职权或徇私舞弊行为的。
任一情形 · 「各级人民政府、街道办事处、有关主管部门及其工作人员，有下列情形之一的，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_bdb1d17e94fa_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bdb1d17e94fa_38 (x1 x2 x3 x4 : Bool) :
    check_bdb1d17e94fa_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bdb1d17e94fa_38, and_assoc]
example : (check_bdb1d17e94fa_38 false false false false, check_bdb1d17e94fa_38 false false false true, check_bdb1d17e94fa_38 true false false false) =
    (false, true, true) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文
第三十九条　违反本条例第二十六条第三款规定，管线运营单位未定期对管线进行整理影响村容村貌的，由综合行政执法部门责令限期改正；逾期不改正的，对管线运营单位处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_bdb1d17e94fa_39 := inBand 100000 1000000
theorem rule_bdb1d17e94fa_39 (fen : Nat) :
    check_bdb1d17e94fa_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bdb1d17e94fa_39 99999, check_bdb1d17e94fa_39 100000, check_bdb1d17e94fa_39 1000000, check_bdb1d17e94fa_39 1000001) =
    (false, true, true, false) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文
第四十一条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_bdb1d17e94fa_41 := reached 20200901
theorem rule_bdb1d17e94fa_41 (d : Nat) (h : check_bdb1d17e94fa_41 d) (later : Nat) (le : d ≤ later) :
    check_bdb1d17e94fa_41 later := reached_later h le
example : ¬ check_bdb1d17e94fa_41 20200831 ∧ check_bdb1d17e94fa_41 20200901 := by
  unfold check_bdb1d17e94fa_41 reached
  decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第三十四条　违反本条例第十一条第一款规定，新建、扩建、改建建设项目未按照规定配套建设节水设施，或者节水设施未达到国家规定要求，擅自投入使用的，由水利、综合行政执法等行政主管部门按照规定的职责，责令停止使用，限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_28af1bb4ab61_34 := inBand 5000000 10000000
theorem rule_28af1bb4ab61_34 (fen : Nat) :
    check_28af1bb4ab61_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_28af1bb4ab61_34 4999999, check_28af1bb4ab61_34 5000000, check_28af1bb4ab61_34 10000000, check_28af1bb4ab61_34 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第三十六条　违反本条例第十六条第二款第三项规定，在水域内洗砂的，由水行政主管部门责令停止违法行为，没收违法所得和非法洗砂机具，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_28af1bb4ab61_36 := inBand 10000000 30000000
theorem rule_28af1bb4ab61_36 (fen : Nat) :
    check_28af1bb4ab61_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_28af1bb4ab61_36 9999999, check_28af1bb4ab61_36 10000000, check_28af1bb4ab61_36 30000000, check_28af1bb4ab61_36 30000001) =
    (false, true, true, false) := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第三十七条　违反本条例第十七条第一款规定，在禁止水域内从事网箱养殖、围栏养殖、河蚌育珠的，由渔业行政主管部门责令限期改正；逾期不改正的，代为拆除、清除，所需费用由违法者承担，处五千元以上一万元以下罚款。
违反本条例第十七条第二款规定，在禁止水域内游泳、洗澡、洗涤和垂钓的，由综合行政执法部门责令停止违法行为；拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_28af1bb4ab61_37 := inBand 500000 1000000
theorem rule_28af1bb4ab61_37 (fen : Nat) :
    check_28af1bb4ab61_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_28af1bb4ab61_37 499999, check_28af1bb4ab61_37 500000, check_28af1bb4ab61_37 1000000, check_28af1bb4ab61_37 1000001) =
    (false, true, true, false) := by decide

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文
第三十一条　违反本条例第十七条第二款第二项规定，刻划、涂污、损坏资源本体及其附属设施尚不严重的，由文化旅游主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款；造成严重后果的，处五千元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4f57cfc90048_31 := inBand 50000 500000
theorem rule_4f57cfc90048_31 (fen : Nat) :
    check_4f57cfc90048_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4f57cfc90048_31 49999, check_4f57cfc90048_31 50000, check_4f57cfc90048_31 500000, check_4f57cfc90048_31 500001) =
    (false, true, true, false) := by decide

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文
第三十二条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_4f57cfc90048_32 := reached 20230501
theorem rule_4f57cfc90048_32 (d : Nat) (h : check_4f57cfc90048_32 d) (later : Nat) (le : d ≤ later) :
    check_4f57cfc90048_32 later := reached_later h le
example : ¬ check_4f57cfc90048_32 20230430 ∧ check_4f57cfc90048_32 20230501 := by
  unfold check_4f57cfc90048_32 reached
  decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第十一条　物业管理区域达到成立业主大会法定条件的，建设单位应当在十日内向物业所在地街道办事处、乡镇人民政府提出报告，并报送筹备首次业主大会会议所需的资料。
业主认为物业管理区域已具备成立业主大会法定条件的，可以向物业所在地街道办事处、乡镇人民政府申请成立业主大会。
街道办事处、乡镇人民政府应当自收到报告或者申请之日起六十日内指导业主成立业主大会筹备组（以下简称筹备组），筹备召开首次业主大会会议。
物业管理区域达到成立业主大会法定条件但建设单位、业主均未提出申请的，街道办事处、乡镇人民政府应当及时指导业主成立筹备组，筹备成立业主大会。
日数余量 · 「自收到报告或者申请之日起六十日内」
-/
def check_c234ef54cf3c_11 := remaining .day 60
theorem rule_c234ef54cf3c_11 (used : Nat) :
    (∃ r : Int, check_c234ef54cf3c_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c234ef54cf3c_11 .day 59, check_c234ef54cf3c_11 .day 60, check_c234ef54cf3c_11 .day 61, check_c234ef54cf3c_11 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第十二条　筹备组成员由业主代表，建设单位代表，街道办事处、乡镇人民政府代表，居（村）民委员会代表组成。建设单位未派员参加的，不影响筹备组成立。业主代表人数不少于筹备组人数的二分之一，由街道办事处、乡镇人民政府组织业主推荐产生。筹备组组长由街道办事处、乡镇人民政府代表担任。
筹备组应当自成立之日起三日内将成员的基本情况及联系方式等信息予以公告。业主对筹备组成员有异议的，由街道办事处、乡镇人民政府协调解决。
日数余量 · 「自成立之日起三日内」
-/
def check_c234ef54cf3c_12 := remaining .day 3
theorem rule_c234ef54cf3c_12 (used : Nat) :
    (∃ r : Int, check_c234ef54cf3c_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c234ef54cf3c_12 .day 2, check_c234ef54cf3c_12 .day 3, check_c234ef54cf3c_12 .day 4, check_c234ef54cf3c_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第十八条　业主委员会委员、候补委员应当是物业管理区域内的业主，并具有完全民事行为能力，遵守法律法规和业主大会议事规则、管理规约，热心公益，责任心强，有一定组织协调能力。
业主委员会委员、候补委员的职务因任期届满终止。业主委员会委员、候补委员具有下列情形之一的，其职务终止，由业主委员会予以公告：
（一）失去本物业管理区域内业主资格的；
（二）丧失或者部分丧失民事行为能力，或者因重大疾病、被依法限制人身自由等原因而无法履行职责的；
（三）以书面方式向业主大会或者业主委员会提出辞职的；
（四）无正当理由连续两次缺席业主委员会会议，或者不履行业主委员会成员职责的；
（五）拒不执行有关行政主管部门和街道办事处、乡镇人民政府关于本物业管理区域的整改要求或者人民法院判决裁定的；
（六）有本条例第二十三条规定的行为之一的；
（七）管理规约规定的其他情形。
业主委员会委员职务终止的，应当在三日内将其保管的档案资料、印章及其他属于全体业主所有的财物移交业主委员会。
日数余量 · 「三日内」
-/
def check_c234ef54cf3c_18 := remaining .day 3
theorem rule_c234ef54cf3c_18 (used : Nat) :
    (∃ r : Int, check_c234ef54cf3c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c234ef54cf3c_18 .day 2, check_c234ef54cf3c_18 .day 3, check_c234ef54cf3c_18 .day 4, check_c234ef54cf3c_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第二十条　业主委员会应当自选举产生之日起三十日内，依法向物业所在地县（市、区）住房和城乡建设行政主管部门办理业主大会和业主委员会备案手续。备案资料齐全的，住房和城乡建设行政主管部门应当在五个工作日内出具业主大会和业主委员会的备案证明，并告知街道办事处、乡镇人民政府。
业主委员会应当依法刻制业主大会和业主委员会印章，向金融机构申请设立账户。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_c234ef54cf3c_20 := remaining .day 30
theorem rule_c234ef54cf3c_20 (used : Nat) :
    (∃ r : Int, check_c234ef54cf3c_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c234ef54cf3c_20 .day 29, check_c234ef54cf3c_20 .day 30, check_c234ef54cf3c_20 .day 31, check_c234ef54cf3c_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第二十二条　业主委员会应当按照业主大会议事规则制定业主委员会会议制度。
业主委员会会议由主任或受主任委托的副主任召集，召开会议必须有半数以上委员出席，所作决定须经业主委员会全体委员半数以上同意。出席业主委员会会议的候补委员，不具有表决权。业主委员会会议可以邀请物业所在地居（村）民委员会派员列席，也可以邀请业主旁听。业主委员会委员不得委托他人出席业主委员会会议。
业主委员会会议因召集人无正当理由不召集而无法召开的，由街道办事处、乡镇人民政府指定一名委员召集和主持。
业主委员会应当在作出决定之日起三日内将会议情况以及决定事项公示，并告知物业所在地居（村）民委员会。业主委员会在职权范围内作出的决定，对所有业主具有法律约束力。
日数余量 · 「三日内」
-/
def check_c234ef54cf3c_22 := remaining .day 3
theorem rule_c234ef54cf3c_22 (used : Nat) :
    (∃ r : Int, check_c234ef54cf3c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c234ef54cf3c_22 .day 2, check_c234ef54cf3c_22 .day 3, check_c234ef54cf3c_22 .day 4, check_c234ef54cf3c_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第二十三条　业主委员会委员、候补委员不得有下列行为：
（一）不执行业主大会、业主委员会决定，阻挠、妨碍业主大会、业主委员会行使职权和物业服务人履行合同；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）未经业主大会授权与物业服务人签订、变更物业服务合同；
（六）挪用、侵占业主共有物业及其收益或者擅自以业主共有物业及其收益设定担保；
（七）索取、收受物业服务人或者与其履职有利害关系的其他单位和个人的财物或者利益；
（八）参与物业服务人的经营活动；
（九）违法泄露业主信息；
（十）侵害业主合法权益的其他行为。
禁止行为 · 「业主委员会委员、候补委员不得有下列行为：」
-/
def check_c234ef54cf3c_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c234ef54cf3c_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c234ef54cf3c_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c234ef54cf3c_23, and_assoc]
example : (check_c234ef54cf3c_23 false false false false false false false false false false, check_c234ef54cf3c_23 false false false false false false false false false true, check_c234ef54cf3c_23 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第三十一条　业主委员会应当代表业主与业主大会选聘的物业服务人签订书面的物业服务合同。
业主大会可以决定采用依法招标或者协议的方式选聘物业服务人。采用协议方式选聘物业服务人的，业主委员会应当将二至三家备选的物业服务人的基本情况、拟签订的物业服务合同主要内容以及其他物业服务人未入选的理由予以公示，并提请业主大会依法决定。
物业服务人应当自物业服务合同签订或者变更之日起十五日内将物业服务合同副本报送物业所在地县（市、区）住房和城乡建设行政主管部门备案。备案机关应当及时将备案结果和物业服务合同副本转送相关的街道办事处、乡镇人民政府和居（村）民委员会。
日数余量 · 「自物业服务合同签订或者变更之日起十五日内」
-/
def check_c234ef54cf3c_31 := remaining .day 15
theorem rule_c234ef54cf3c_31 (used : Nat) :
    (∃ r : Int, check_c234ef54cf3c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c234ef54cf3c_31 .day 14, check_c234ef54cf3c_31 .day 15, check_c234ef54cf3c_31 .day 16, check_c234ef54cf3c_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第三十四条　物业服务人不得有下列行为：
（一）擅自扩大收费范围、提高收费标准、重复收费；
（二）挪用、侵占或者擅自处分业主共有物业及其收益；
（三）对共有物业或者物业专有部分实施停止供水、供电、供热、供燃气等措施；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）法律、法规禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_c234ef54cf3c_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c234ef54cf3c_34 (x1 x2 x3 x4 x5 : Bool) :
    check_c234ef54cf3c_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c234ef54cf3c_34, and_assoc]
example : (check_c234ef54cf3c_34 false false false false false, check_c234ef54cf3c_34 false false false false true, check_c234ef54cf3c_34 true false false false false) =
    (false, true, true) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第五十三条　建设单位有下列情形之一的，由住房和城乡建设行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款：
（一）违反本条例第十一条第一款规定，未按时报告物业管理区域达到成立业主大会法定条件的；
（二）违反本条例第二十九条第二款规定，提供的物业服务用房未达到规定的使用功能和办公条件的；
（三）违反本条例第四十六条第二款规定，未将其有权出售、附赠、出租的车位、车库的数量、价格予以公示。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c234ef54cf3c_53 := inBand 1000000 10000000
theorem rule_c234ef54cf3c_53 (fen : Nat) :
    check_c234ef54cf3c_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c234ef54cf3c_53 999999, check_c234ef54cf3c_53 1000000, check_c234ef54cf3c_53 10000000, check_c234ef54cf3c_53 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第五十四条　违反本条例第二十七条第三款规定，建设单位和物业服务人在承接查验过程中共同侵害业主利益的，由住房和城乡建设行政主管部门责令限期改正，分别处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c234ef54cf3c_54 := inBand 5000000 10000000
theorem rule_c234ef54cf3c_54 (fen : Nat) :
    check_c234ef54cf3c_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c234ef54cf3c_54 4999999, check_c234ef54cf3c_54 5000000, check_c234ef54cf3c_54 10000000, check_c234ef54cf3c_54 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第五十五条　物业服务人有下列行为之一的，由住房和城乡建设行政主管部门责令限期改正，给予警告；逾期不改正的，处五千元以上五万元以下罚款；有违法所得的，予以没收：
（一）违反本条例第三十一条第三款规定，未按时报备物业服务合同的；
（二）违反本条例第三十三条第一款规定，未按要求公开有关信息的；
（三）违反本条例第三十四条第三项规定，擅自对共有物业或者物业专有部分实施停止供水、供电、供热、供燃气等措施的。
物业服务人违反本条例第二十六条第二款、第三十六条第二款规定，拒不退出物业管理区域，或者退出时拒不移交结余的前期物业服务启动经费、物业服务办公用房、办公设施设备，或者隐匿、转移、毁损有关财物和资料，或者阻挠新物业服务人进场服务的，由住房和城乡建设行政主管部门责令限期改正，退还逾期期间所收取的物业费；逾期不改正的，处五万元以上十万元以下罚款。
物业服务人违反本条例第三十四条第一项规定，擅自扩大收费范围、提高收费标准、重复收费的，由市场监督管理部门责令改正，返还违法收取的费用，没收违法所得，并处五千元以下罚款。
物业服务人违反本条例第三十四条第二项规定，挪用、侵占或者擅自处分业主共有物业及其收益的，由住房和城乡建设行政主管部门对个人处一千元以上一万元以下罚款；对单位处五万元以上二十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c234ef54cf3c_55 := inBand 500000 5000000
theorem rule_c234ef54cf3c_55 (fen : Nat) :
    check_c234ef54cf3c_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c234ef54cf3c_55 499999, check_c234ef54cf3c_55 500000, check_c234ef54cf3c_55 5000000, check_c234ef54cf3c_55 5000001) =
    (false, true, true, false) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第五十六条　业主委员会委员、候补委员违反本条例第二十三条第一项至第五项规定，有阻挠、妨碍业主大会、业主委员会行使职权或者不执行业主大会、业主委员会决定等行为的，由住房和城乡建设行政主管部门责令限期改正，没收违法所得；逾期未改正的，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c234ef54cf3c_56 := inBand 100000 1000000
theorem rule_c234ef54cf3c_56 (fen : Nat) :
    check_c234ef54cf3c_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c234ef54cf3c_56 99999, check_c234ef54cf3c_56 100000, check_c234ef54cf3c_56 1000000, check_c234ef54cf3c_56 1000001) =
    (false, true, true, false) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第五十七条　违反本条例第四十三条第二款第三项规定，将无防水要求的房间、阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房、厨房上方的，由综合行政执法部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
违反本条例第四十三条第二款第十项规定，从建筑物中向外抛掷物品的，由公安机关处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c234ef54cf3c_57 := inBand 100000 1000000
theorem rule_c234ef54cf3c_57 (fen : Nat) :
    check_c234ef54cf3c_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c234ef54cf3c_57 99999, check_c234ef54cf3c_57 100000, check_c234ef54cf3c_57 1000000, check_c234ef54cf3c_57 1000001) =
    (false, true, true, false) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第十五条　乘用电梯应当文明有序，自觉遵守警示标志和安全注意事项要求，不得有下列行为：
（一）乘用明示停止使用或者正在施工的电梯；
（二）在电梯轿厢内嬉戏、打闹、蹦跳，倚靠电梯门，或者在运行的自动扶梯、自动人行道上攀爬、逆行以及在其出入口滞留；
（三）用乘客电梯运载电动摩托车、电动自行车或者其蓄电池；
（四）拆除、损坏电梯的零部件、通话报警装置、附属设施、安全注意事项或者电梯安全相关标志、标识等；
（五）采用扒撬等非安全手段强行开启电梯层门、轿门；
（六）超过额定载荷使用电梯；
（七）违反法律、法规规定，携带易燃、易爆、腐蚀性强等危险物品乘坐电梯；
（八）非紧急状态下使用紧急停止装置；
（九）其他危及电梯安全运行的行为。
禁止行为 · 「乘用电梯应当文明有序，自觉遵守警示标志和安全注意事项要求，不得有下列行为：」
-/
def check_34aa106691ef_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_34aa106691ef_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_34aa106691ef_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_34aa106691ef_15, and_assoc]
example : (check_34aa106691ef_15 false false false false false false false false false, check_34aa106691ef_15 false false false false false false false false true, check_34aa106691ef_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第十七条　电梯检验、检测机构应当按照法律、法规、安全技术规范和相关标准等要求开展检验、检测工作，并对检验、检测结果负责。
电梯检验、检测机构自收到电梯检验申报、检测要求后十个工作日内安排检验、检测，并在完成检验、检测后五个工作日内出具报告。
工作日数余量 · 「十个工作日内」
-/
def check_34aa106691ef_17 := remaining .workday 10
theorem rule_34aa106691ef_17 (used : Nat) :
    (∃ r : Int, check_34aa106691ef_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_34aa106691ef_17 .workday 9, check_34aa106691ef_17 .workday 10, check_34aa106691ef_17 .workday 11, check_34aa106691ef_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第十八条　电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的，应当及时书面告知使用单位采取相应措施。
电梯检验、检测机构发现电梯有下列情形之一的，应当立即告知使用单位停止使用，并报告市场监督管理部门：
（一）存在严重事故隐患的；
（二）检验不合格，或者检测存在较严重不符合安全要求的；
（三）超过检验、检测有效期仍继续使用的；
（四）法律、法规、安全技术规范禁止使用的其他情形。
任一情形 · 「电梯检验、检测机构发现电梯有下列情形之一的，应当立即告知使用单位停止使用，并报告市场监督管理部门：」
-/
def check_34aa106691ef_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_34aa106691ef_18 (x1 x2 x3 x4 : Bool) :
    check_34aa106691ef_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_34aa106691ef_18, and_assoc]
example : (check_34aa106691ef_18 false false false false, check_34aa106691ef_18 false false false true, check_34aa106691ef_18 true false false false) =
    (false, true, true) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第二十条　违反本规定第六条第二款规定，实施电梯安装、使用管理、维护保养、修理改造、安全评估、检验检测等行为的单位未按照要求将电梯安全相关数据上传至电梯安全管理信息化系统的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_34aa106691ef_20 := inBand 1000000 5000000
theorem rule_34aa106691ef_20 (fen : Nat) :
    check_34aa106691ef_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_34aa106691ef_20 999999, check_34aa106691ef_20 1000000, check_34aa106691ef_20 5000000, check_34aa106691ef_20 5000001) =
    (false, true, true, false) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第二十二条　违反本规定第十二条第四项规定，电梯制造单位设置控制密码等技术障碍影响电梯正常运行的，由市场监督管理部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_34aa106691ef_22 := inBand 1000000 5000000
theorem rule_34aa106691ef_22 (fen : Nat) :
    check_34aa106691ef_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_34aa106691ef_22 999999, check_34aa106691ef_22 1000000, check_34aa106691ef_22 5000000, check_34aa106691ef_22 5000001) =
    (false, true, true, false) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第二十三条　违反本规定第十三条第七项规定，电梯使用单位未开展检测或者未及时整改检测中发现的问题和隐患的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
违反本规定第十三条第八项规定，电梯使用单位未立即停止使用检验、检测发现需要停止使用的电梯的，由市场监督管理部门责令改正，处三万元以上三十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_34aa106691ef_23 := inBand 1000000 10000000
theorem rule_34aa106691ef_23 (fen : Nat) :
    check_34aa106691ef_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_34aa106691ef_23 999999, check_34aa106691ef_23 1000000, check_34aa106691ef_23 10000000, check_34aa106691ef_23 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第二十四条　物业服务人违反本规定第十四条第一项、第三项规定，由建设部门责令限期改正，给予警告；逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_34aa106691ef_24 := inBand 500000 5000000
theorem rule_34aa106691ef_24 (fen : Nat) :
    check_34aa106691ef_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_34aa106691ef_24 499999, check_34aa106691ef_24 500000, check_34aa106691ef_24 5000000, check_34aa106691ef_24 5000001) =
    (false, true, true, false) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第二十五条　电梯维护保养单位有下列情形之一的，由市场监督管理部门责令改正，处一万元以上十万元以下罚款：
（一）违反本规定第十六条第十项规定，采用技术手段限制、干扰电梯正常使用或者取消电梯安全保护功能，影响电梯安全运行的；
（二）违反本规定第十六条第十一项规定，未经电梯使用单位书面同意，转包、分包或者变相转包、分包维护保养业务的。
任一情形 · 「电梯维护保养单位有下列情形之一的，由市场监督管理部门责令改正，处一万元以上十万元以下罚款：」
-/
def check_34aa106691ef_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_34aa106691ef_25 (x1 x2 : Bool) :
    check_34aa106691ef_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_34aa106691ef_25]
example : (check_34aa106691ef_25 false false, check_34aa106691ef_25 false true, check_34aa106691ef_25 true false) =
    (false, true, true) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第二十六条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_34aa106691ef_26 := reached 20240101
theorem rule_34aa106691ef_26 (d : Nat) (h : check_34aa106691ef_26 d) (later : Nat) (le : d ≤ later) :
    check_34aa106691ef_26 later := reached_later h le
example : ¬ check_34aa106691ef_26 20231231 ∧ check_34aa106691ef_26 20240101 := by
  unfold check_34aa106691ef_26 reached
  decide

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文
第三十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_da67583dbcee_32 := reached 20250101
theorem rule_da67583dbcee_32 (d : Nat) (h : check_da67583dbcee_32 d) (later : Nat) (le : d ≤ later) :
    check_da67583dbcee_32 later := reached_later h le
example : ¬ check_da67583dbcee_32 20241231 ∧ check_da67583dbcee_32 20250101 := by
  unfold check_da67583dbcee_32 reached
  decide

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文
第九条　绍兴老字号应当具备下列条件：
（一）创立时间满三十年；
（二）具有鲜明的绍兴地域文化特征；
（三）面向居民生活提供经济价值、文化价值较高的产品、技艺或者服务；
（四）在所属行业或者领域内具有代表性和示范性，得到广泛的社会认同和赞誉。
全部条件 · 「绍兴老字号应当具备下列条件：」
-/
def check_bb72ebc40a63_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_bb72ebc40a63_9 (x1 x2 x3 x4 : Bool) :
    check_bb72ebc40a63_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_bb72ebc40a63_9, and_assoc]
example : (check_bb72ebc40a63_9 true true true true, check_bb72ebc40a63_9 true true true false, check_bb72ebc40a63_9 false true true true) =
    (true, false, false) := by decide

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文
第十条　绍兴老字号市场主体应当具备下列条件：
（一）在本市依法设立；
（二）依法拥有与申报的绍兴老字号相一致的字号，或者与申报的绍兴老字号相一致的注册商标的专用权或者使用权；
（三）与申报的绍兴老字号相一致的主营业务连续经营十年以上；
（四）经营状况良好；
（五）未被列入严重失信名单且在申报日前三年至公示期满前无严重违法记录。
全部条件 · 「绍兴老字号市场主体应当具备下列条件：」
-/
def check_bb72ebc40a63_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_bb72ebc40a63_10 (x1 x2 x3 x4 x5 : Bool) :
    check_bb72ebc40a63_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_bb72ebc40a63_10, and_assoc]
example : (check_bb72ebc40a63_10 true true true true true, check_bb72ebc40a63_10 true true true true false, check_bb72ebc40a63_10 false true true true true) =
    (true, false, false) := by decide

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文
第十一条　申报绍兴老字号的市场主体应当按照规定向所在地县（市、区）商务主管部门提交申报材料。县（市、区）商务主管部门按照规定进行初步审核通过后向社会公示。公示期不少于五个工作日。
市商务主管部门收到县（市、区）商务主管部门提交的推荐名单、申报资料和公示情况后，应当会同相关部门组织专家进行评审，提出拟认定的绍兴老字号，并向社会公示。公示期不少于十个工作日。任何单位和个人有异议的，可以在公示期间书面向市商务主管部门提出。
市商务主管部门在收到异议后应当及时调查，调查工作应当在六十日内完成，并将调查结果书面告知异议人。无异议或者异议不成立的，应当认定为绍兴老字号并向社会公布。
日数余量 · 「六十日内」
-/
def check_bb72ebc40a63_11 := remaining .day 60
theorem rule_bb72ebc40a63_11 (used : Nat) :
    (∃ r : Int, check_bb72ebc40a63_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_bb72ebc40a63_11 .day 59, check_bb72ebc40a63_11 .day 60, check_bb72ebc40a63_11 .day 61, check_bb72ebc40a63_11 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文
第三十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_bb72ebc40a63_35 := reached 20250501
theorem rule_bb72ebc40a63_35 (d : Nat) (h : check_bb72ebc40a63_35 d) (later : Nat) (le : d ≤ later) :
    check_bb72ebc40a63_35 later := reached_later h le
example : ¬ check_bb72ebc40a63_35 20250430 ∧ check_bb72ebc40a63_35 20250501 := by
  unfold check_bb72ebc40a63_35 reached
  decide

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文
第三十二条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_6d4f9e0783da_32 := reached 20211001
theorem rule_6d4f9e0783da_32 (d : Nat) (h : check_6d4f9e0783da_32 d) (later : Nat) (le : d ≤ later) :
    check_6d4f9e0783da_32 later := reached_later h le
example : ¬ check_6d4f9e0783da_32 20210930 ∧ check_6d4f9e0783da_32 20211001 := by
  unfold check_6d4f9e0783da_32 reached
  decide

end LocalLaw.Supplement
