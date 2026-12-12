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

/- 《阜新市互联网租赁自行车投放停放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5
原文
第七条　本规定自2025年10月1日起施行。
施行日 · 「本规定自2025年10月1日起施行。」
-/
def check_7913bbd32ba7_7 := reached 20251001
theorem rule_7913bbd32ba7_7 (d : Nat) (h : check_7913bbd32ba7_7 d) (later : Nat) (le : d ≤ later) :
    check_7913bbd32ba7_7 later := reached_later h le
example : ¬ check_7913bbd32ba7_7 20250930 ∧ check_7913bbd32ba7_7 20251001 := by
  unfold check_7913bbd32ba7_7 reached
  decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文
第十六条　有下列情形之一的项目，可以优先列入年度立法计划：
（一）涉及推动本市高质量发展或者重点领域、新兴领域等亟需法规规范的；
（二）涉及重大民生事项或者社会关注度较高，亟需法规规范的；
（三）相应的法律、行政法规、省地方性法规已作修改，或者本市现行地方性法规已经不适应高质量发展需要，亟待修改的；
（四）其他需要优先列入的情形。
任一情形 · 「有下列情形之一的项目，可以优先列入年度立法计划：」
-/
def check_d7aad9c26b2b_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d7aad9c26b2b_16 (x1 x2 x3 x4 : Bool) :
    check_d7aad9c26b2b_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d7aad9c26b2b_16, and_assoc]
example : (check_d7aad9c26b2b_16 false false false false, check_d7aad9c26b2b_16 false false false true, check_d7aad9c26b2b_16 true false false false) =
    (false, true, true) := by decide

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文
第十三条　物业服务企业或者乡镇人民政府、街道办事处应当在住宅区和相应公共场所设置信息发布栏，供有关单位或者个人发布便民信息，并负责维护管理。
任何单位和个人不得在建（构）筑物的外墙、楼道、市政公用设施、树木上，涂写、刻画及未经批准张挂、张贴宣传品等。
违反第二款规定的，由市容环卫主管部门责令纠正违法行为，采取补救措施，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_7e4537d1923e_13 := inBand 10000 50000
theorem rule_7e4537d1923e_13 (fen : Nat) :
    check_7e4537d1923e_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_7e4537d1923e_13 9999, check_7e4537d1923e_13 10000, check_7e4537d1923e_13 50000, check_7e4537d1923e_13 50001) =
    (false, true, true, false) := by decide

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文
第十七条　市人民政府应当根据大气污染防治的需要划定禁止露天烧烤区域。
任何单位和个人不得在禁止露天烧烤区域内从事露天烧烤食品活动。
违反第二款规定的，由市容环卫主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_7e4537d1923e_17 := inBand 50000 500000
theorem rule_7e4537d1923e_17 (fen : Nat) :
    check_7e4537d1923e_17 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7e4537d1923e_17 49999, check_7e4537d1923e_17 50000, check_7e4537d1923e_17 500000, check_7e4537d1923e_17 500001) =
    (false, true, true, false) := by decide

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文
第十八条　城市环境卫生设施的建设，应当符合城市总体规划和国家规定的城市环境卫生设施设置标准，与其主体工程同时设计、同时施工、同时竣工验收并投入使用。环境卫生设施所需费用纳入建设工程概算，由主体工程建设单位承担。
任何单位和个人不得改变环境卫生设施用途，不得擅自拆除、迁移、改建、封闭环境卫生设施。因建设需要，确需拆除、迁移、改建、封闭的，建设单位应当事先提出方案，报市容环卫主管部门批准。
违反第二款规定的，由市容环卫主管部门责令停止违法行为，采取补救措施，并处二十元以上一千元以下罚款；对擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由市容环卫主管部门责令改正，没收违法所得，对单位并处十万元以上一百万元以下的罚款。
罚款区间 · 「二十元以上一千元以下罚款」
-/
def check_7e4537d1923e_18 := inBand 2000 100000
theorem rule_7e4537d1923e_18 (fen : Nat) :
    check_7e4537d1923e_18 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 98000 :=
  offset_iff 2000 100000 fen (by decide)
example : (check_7e4537d1923e_18 1999, check_7e4537d1923e_18 2000, check_7e4537d1923e_18 100000, check_7e4537d1923e_18 100001) =
    (false, true, true, false) := by decide

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文
第二十二条　任何单位和个人不得实施下列损害公共环境卫生的行为：
（一）随地吐痰、便溺，乱倒污水、污物的；
（二）乱扔废弃物的；
（三）在禁止焚烧的区域和时段露天焚烧落叶等产生烟尘污染物质的；
（四）宠物饲养人或者管理人未即时清除宠物在城市道路和公共场所产生粪便的；
（五）在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽的，因教学、科研以及其他特殊需要饲养的除外；
（六）其他损害公共环境卫生的行为。
违反前款第一项、第二项规定的，由市容环卫主管部门责令停止违法行为，采取补救措施，处二十元以上一千元以下罚款；违反前款第三项规定的，由市容环卫主管部门责令改正，并可以处五百元以上二千元以下的罚款；违反前款第四项规定的，由城市管理综合执法机构处一百元罚款；违反前款第五项规定的，由市容环卫主管部门责令其限期处理或者予以没收，并可以处罚款。
罚款区间 · 「二十元以上一千元以下罚款」
-/
def check_7e4537d1923e_22 := inBand 2000 100000
theorem rule_7e4537d1923e_22 (fen : Nat) :
    check_7e4537d1923e_22 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 98000 :=
  offset_iff 2000 100000 fen (by decide)
example : (check_7e4537d1923e_22 1999, check_7e4537d1923e_22 2000, check_7e4537d1923e_22 100000, check_7e4537d1923e_22 100001) =
    (false, true, true, false) := by decide

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文
第二十四条　机动车驾驶人停放车辆，禁止下列行为：
（一）在停车设施内，未按照停车位标线、方向指示、停车时段等规范停车；
（二）在道路上临时停车，妨碍其他车辆和行人通行；
（三）因交通管制、现场管制、突发事件处置、应急抢险等特殊情况需要即时驶离的，未立即驶离；
（四）占用、堵塞、封闭消防车通道，妨碍消防车通行；
（五）法律法规禁止的其他行为。
禁止行为 · 「机动车驾驶人停放车辆，禁止下列行为：」
-/
def check_51a6279df315_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_51a6279df315_24 (x1 x2 x3 x4 x5 : Bool) :
    check_51a6279df315_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_51a6279df315_24, and_assoc]
example : (check_51a6279df315_24 false false false false false, check_51a6279df315_24 false false false false true, check_51a6279df315_24 true false false false false) =
    (false, true, true) := by decide

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文
第二十九条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_51a6279df315_29 := reached 20241001
theorem rule_51a6279df315_29 (d : Nat) (h : check_51a6279df315_29 d) (later : Nat) (le : d ≤ later) :
    check_51a6279df315_29 later := reached_later h le
example : ¬ check_51a6279df315_29 20240930 ∧ check_51a6279df315_29 20241001 := by
  unfold check_51a6279df315_29 reached
  decide

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文
第二十条　工业遗产所有权人或者使用权人在改造、迁移列入阜新市工业遗产保护名录的工业遗产核心物项前，应当向市工信部门报告。改造、迁移具有较高价值的工业遗产核心物项，市工信部门应当及时向市人民政府报告。
工业遗产所有权人或者使用权人在市级工业遗产格局、结构、样式和风貌特征出现较大改变时应当及时恢复，出现损毁时应当及时修复，有关情况应当在30个工作日内通过县工信部门向市工信部门报告。
工作日数余量 · 「30个工作日内」
-/
def check_4ce0517cf3b1_20 := remaining .workday 30
theorem rule_4ce0517cf3b1_20 (used : Nat) :
    (∃ r : Int, check_4ce0517cf3b1_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_4ce0517cf3b1_20 .workday 29, check_4ce0517cf3b1_20 .workday 30, check_4ce0517cf3b1_20 .workday 31, check_4ce0517cf3b1_20 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文
第二十七条　禁止对列入阜新市工业遗产保护名录的工业遗产实施下列行为：
（一）改造、迁移工业遗产核心物项造成工业遗产价值降低或者丧失；
（二）拆除、损毁工业遗产核心物项；
（三）擅自在工业遗产核心物项上涂写、刻划、张贴、攀爬；
（四）擅自移动、拆除或者损坏工业遗产管护设施或者保护标志；
（五）其他违反法律法规规定的行为。
禁止行为 · 「禁止对列入阜新市工业遗产保护名录的工业遗产实施下列行为：」
-/
def check_4ce0517cf3b1_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4ce0517cf3b1_27 (x1 x2 x3 x4 x5 : Bool) :
    check_4ce0517cf3b1_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4ce0517cf3b1_27, and_assoc]
example : (check_4ce0517cf3b1_27 false false false false false, check_4ce0517cf3b1_27 false false false false true, check_4ce0517cf3b1_27 true false false false false) =
    (false, true, true) := by decide

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_4ce0517cf3b1_30 := reached 20230101
theorem rule_4ce0517cf3b1_30 (d : Nat) (h : check_4ce0517cf3b1_30 d) (later : Nat) (le : d ≤ later) :
    check_4ce0517cf3b1_30 later := reached_later h le
example : ¬ check_4ce0517cf3b1_30 20221231 ∧ check_4ce0517cf3b1_30 20230101 := by
  unfold check_4ce0517cf3b1_30 reached
  decide

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文
第二十四条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_f1358fea9ff0_24 := reached 20210101
theorem rule_f1358fea9ff0_24 (d : Nat) (h : check_f1358fea9ff0_24 d) (later : Nat) (le : d ≤ later) :
    check_f1358fea9ff0_24 later := reached_later h le
example : ¬ check_f1358fea9ff0_24 20201231 ∧ check_f1358fea9ff0_24 20210101 := by
  unfold check_f1358fea9ff0_24 reached
  decide

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文
第二十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_8191661c3847_25 := reached 20250101
theorem rule_8191661c3847_25 (d : Nat) (h : check_8191661c3847_25 d) (later : Nat) (le : d ≤ later) :
    check_8191661c3847_25 later := reached_later h le
example : ¬ check_8191661c3847_25 20241231 ∧ check_8191661c3847_25 20250101 := by
  unfold check_8191661c3847_25 reached
  decide

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文
第八条　温泉水资源保护区内禁止下列行为：
（一）建设化工、电镀、皮革、制浆、冶炼、印染、染料、炼焦及其他有严重污染的企业；
（二）排放不符合环境保护标准的污水；
（三）设置有毒有害物品仓库或者排放、倾倒有毒有害废弃物；
（四）法律法规禁止的其他行为。
禁止行为 · 「温泉水资源保护区内禁止下列行为：」
-/
def check_690f2cf3bbcb_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_690f2cf3bbcb_8 (x1 x2 x3 x4 : Bool) :
    check_690f2cf3bbcb_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_690f2cf3bbcb_8, and_assoc]
example : (check_690f2cf3bbcb_8 false false false false, check_690f2cf3bbcb_8 false false false true, check_690f2cf3bbcb_8 true false false false) =
    (false, true, true) := by decide

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文
第十七条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_690f2cf3bbcb_17 := reached 20190601
theorem rule_690f2cf3bbcb_17 (d : Nat) (h : check_690f2cf3bbcb_17 d) (later : Nat) (le : d ≤ later) :
    check_690f2cf3bbcb_17 later := reached_later h le
example : ¬ check_690f2cf3bbcb_17 20190531 ∧ check_690f2cf3bbcb_17 20190601 := by
  unfold check_690f2cf3bbcb_17 reached
  decide

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文
第三十二条　在细河流域河道管理范围内，禁止下列行为：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二）清洗装贮过油类或者有毒污染物的车辆和容器；
（三）排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水，以及不符合国家有关放射性污染防治的规定和标准的含低放射性物质的废水；
（四）排放不符合环境质量标准的含热废水；
（五）排放不符合国家标准且未经过消毒处理的含病原体污水；
（六）弃置矿渣、石渣、煤灰、泥土、垃圾等；
（七）擅自围垦河道；
（八）修建围堤、阻水渠道、阻水道路；
（九）在堤防和护堤地，建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（十）在行洪河道内种植阻碍行洪的林木、高秆作物等；
（十一）侵占、毁坏堤防、护岸、防汛、水文监测、水文地质监测等工程设施；
（十二）法律法规规定禁止的其他行为。
禁止行为 · 「在细河流域河道管理范围内，禁止下列行为：」
-/
def check_99b2301e1739_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_99b2301e1739_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_99b2301e1739_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_99b2301e1739_32, and_assoc]
example : (check_99b2301e1739_32 false false false false false false false false false false false false, check_99b2301e1739_32 false false false false false false false false false false false true, check_99b2301e1739_32 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文
第四十七条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_99b2301e1739_47 := reached 20241001
theorem rule_99b2301e1739_47 (d : Nat) (h : check_99b2301e1739_47 d) (later : Nat) (le : d ≤ later) :
    check_99b2301e1739_47 later := reached_later h le
example : ¬ check_99b2301e1739_47 20240930 ∧ check_99b2301e1739_47 20241001 := by
  unfold check_99b2301e1739_47 reached
  decide

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文
第二十二条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_4552e5af0e39_22 := reached 20230501
theorem rule_4552e5af0e39_22 (d : Nat) (h : check_4552e5af0e39_22 d) (later : Nat) (le : d ≤ later) :
    check_4552e5af0e39_22 later := reached_later h le
example : ¬ check_4552e5af0e39_22 20230430 ∧ check_4552e5af0e39_22 20230501 := by
  unfold check_4552e5af0e39_22 reached
  decide

end LocalLaw.Supplement
