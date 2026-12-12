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

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文
第五十七条　市人民代表大会及其常务委员会通过的地方性法规，由常务委员会报请省人民代表大会常务委员会批准。
常务委员会应当在通过之日起十五日内将报请批准的议案，并附地方性法规的文本、说明和有关资料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_6a796ffe9ec2_57 := remaining .day 15
theorem rule_6a796ffe9ec2_57 (used : Nat) :
    (∃ r : Int, check_6a796ffe9ec2_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6a796ffe9ec2_57 .day 14, check_6a796ffe9ec2_57 .day 15, check_6a796ffe9ec2_57 .day 16, check_6a796ffe9ec2_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文
第六十六条　市人民政府制定的规章应当在公布后的三十日内，报市人民代表大会常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，并附有关法律、法规、规章等制定依据。
日数余量 · 「三十日内」
-/
def check_6a796ffe9ec2_66 := remaining .day 30
theorem rule_6a796ffe9ec2_66 (used : Nat) :
    (∃ r : Int, check_6a796ffe9ec2_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6a796ffe9ec2_66 .day 29, check_6a796ffe9ec2_66 .day 30, check_6a796ffe9ec2_66 .day 31, check_6a796ffe9ec2_66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文
第六十九条　市人民代表大会专门委员会、常务委员会工作机构在审查中认为市人民政府制定的规章同宪法、法律、行政法规和本省、市的地方性法规相抵触的，或者存在其他合法性问题的，可以向市人民政府提出书面审查意见；也可以由法制委员会与有关的专门委员会、常务委员会工作机构召开联合审查会议，要求市人民政府有关负责人到会说明情况，再向市人民政府提出书面审查意见。市人民政府应当在三十日内研究提出是否修改或者废止的意见，并向市人民代表大会法制委员会和有关的专门委员会或者常务委员会工作机构反馈。
日数余量 · 「三十日内」
-/
def check_6a796ffe9ec2_69 := remaining .day 30
theorem rule_6a796ffe9ec2_69 (used : Nat) :
    (∃ r : Int, check_6a796ffe9ec2_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6a796ffe9ec2_69 .day 29, check_6a796ffe9ec2_69 .day 30, check_6a796ffe9ec2_69 .day 31, check_6a796ffe9ec2_69 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文
第十二条　任何单位和个人不得擅自设置或者调整道路临时停车泊位。
道路临时停车泊位有下列情形之一的，应当及时调整：
（一）道路交通状况发生变化，道路临时停车泊位影响车辆、行人正常通行的；
（二）周边停车场能够满足停车需求的；
（三）城镇基础设施建设或者其他公共项目建设需要的；
（四）其他需要调整的情形。
任一情形 · 「道路临时停车泊位有下列情形之一的，应当及时调整：」
-/
def check_27469e382ad1_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_27469e382ad1_12 (x1 x2 x3 x4 : Bool) :
    check_27469e382ad1_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_27469e382ad1_12, and_assoc]
example : (check_27469e382ad1_12 false false false false, check_27469e382ad1_12 false false false true, check_27469e382ad1_12 true false false false) =
    (false, true, true) := by decide

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文
第二十条　单位或者个人不得有下列行为：
（一）擅自设置道路临时停车泊位的标志或者标线；
（二）擅自设置地桩、地锁等固定障碍物或者放置锥筒、桌椅等可移动障碍物，或者以其他方式占用道路临时停车泊位，影响道路临时停车泊位正常使用；
（三）擅自在城市道路规划红线与建筑物、构筑物外缘之间的非停车区域停放车辆。
禁止行为 · 「单位或者个人不得有下列行为：」
-/
def check_27469e382ad1_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_27469e382ad1_20 (x1 x2 x3 : Bool) :
    check_27469e382ad1_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_27469e382ad1_20, and_assoc]
example : (check_27469e382ad1_20 false false false, check_27469e382ad1_20 false false true, check_27469e382ad1_20 true false false) =
    (false, true, true) := by decide

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文
第二十三条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_27469e382ad1_23 := reached 20240101
theorem rule_27469e382ad1_23 (d : Nat) (h : check_27469e382ad1_23 d) (later : Nat) (le : d ≤ later) :
    check_27469e382ad1_23 later := reached_later h le
example : ¬ check_27469e382ad1_23 20231231 ∧ check_27469e382ad1_23 20240101 := by
  unfold check_27469e382ad1_23 reached
  decide

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文
第三十二条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_b9cd9e1204d7_32 := reached 20211201
theorem rule_b9cd9e1204d7_32 (d : Nat) (h : check_b9cd9e1204d7_32 d) (later : Nat) (le : d ≤ later) :
    check_b9cd9e1204d7_32 later := reached_later h le
example : ¬ check_b9cd9e1204d7_32 20211130 ∧ check_b9cd9e1204d7_32 20211201 := by
  unfold check_b9cd9e1204d7_32 reached
  decide

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文
第十三条　自主管理委员会成员有下列情形之一的可以更换：
（一）辞去职务的；
（二）不履行职责连续超过三个月或者累计超过六个月的；
（三）丧失履行职责能力的；
（四）经三分之一以上的居民联名提议的。
任一情形 · 「自主管理委员会成员有下列情形之一的可以更换：」
-/
def check_4242d7f52e37_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4242d7f52e37_13 (x1 x2 x3 x4 : Bool) :
    check_4242d7f52e37_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4242d7f52e37_13, and_assoc]
example : (check_4242d7f52e37_13 false false false false, check_4242d7f52e37_13 false false false true, check_4242d7f52e37_13 true false false false) =
    (false, true, true) := by decide

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文
第二十四条　在新村聚居点内不得有下列行为：
（一）未经许可占用公共设施、公共场地；
（二）未经许可利用公共设施、公共场地从事营利性活动；
（三）损坏、破坏公共设施、公共场地；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在新村聚居点内不得有下列行为：」
-/
def check_4242d7f52e37_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4242d7f52e37_24 (x1 x2 x3 x4 : Bool) :
    check_4242d7f52e37_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4242d7f52e37_24, and_assoc]
example : (check_4242d7f52e37_24 false false false false, check_4242d7f52e37_24 false false false true, check_4242d7f52e37_24 true false false false) =
    (false, true, true) := by decide

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文
第四十四条　本条例自2017年7月20日起施行。
施行日 · 「本条例自2017年7月20日起施行。」
-/
def check_4242d7f52e37_44 := reached 20170720
theorem rule_4242d7f52e37_44 (d : Nat) (h : check_4242d7f52e37_44 d) (later : Nat) (le : d ≤ later) :
    check_4242d7f52e37_44 later := reached_later h le
example : ¬ check_4242d7f52e37_44 20170719 ∧ check_4242d7f52e37_44 20170720 := by
  unfold check_4242d7f52e37_44 reached
  decide

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文
第二十九条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_8ed7f38ad01a_29 := reached 20200101
theorem rule_8ed7f38ad01a_29 (d : Nat) (h : check_8ed7f38ad01a_29 d) (later : Nat) (le : d ≤ later) :
    check_8ed7f38ad01a_29 later := reached_later h le
example : ¬ check_8ed7f38ad01a_29 20191231 ∧ check_8ed7f38ad01a_29 20200101 := by
  unfold check_8ed7f38ad01a_29 reached
  decide

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文
第十二条　违反本规定第六条第一款第一项或者第二项规定的，由消防救援部门责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者一百元以上五百元以下罚款。
违反本规定第六条第一款第三项规定的，由消防救援部门责令改正；拒不改正的，对单位可以处警告或者一千元以上五千元以下罚款，对个人可以处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8a7b007d5b76_12 := inBand 500000 5000000
theorem rule_8a7b007d5b76_12 (fen : Nat) :
    check_8a7b007d5b76_12 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8a7b007d5b76_12 499999, check_8a7b007d5b76_12 500000, check_8a7b007d5b76_12 5000000, check_8a7b007d5b76_12 5000001) =
    (false, true, true, false) := by decide

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文
第十条　基地范围内禁止实施下列行为：
（一）违反法律、法规的规定排放或者倾倒废气、废水、固体废物或者其他有毒有害物质，堆放、贮存、处置工业固体废物；
（二）毁坏基础设施和标识牌；
（三）擅自新建、改建、扩建影响绿色（有机）农产品种植和破坏基地生态环境的建设项目；
（四）法律法规禁止的其他行为。
禁止行为 · 「基地范围内禁止实施下列行为：」
-/
def check_93b4615cd526_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_93b4615cd526_10 (x1 x2 x3 x4 : Bool) :
    check_93b4615cd526_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_93b4615cd526_10, and_assoc]
example : (check_93b4615cd526_10 false false false false, check_93b4615cd526_10 false false false true, check_93b4615cd526_10 true false false false) =
    (false, true, true) := by decide

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文
第二十六条　本规定自2023年1月1日起施行。
施行日 · 「本规定自2023年1月1日起施行。」
-/
def check_93b4615cd526_26 := reached 20230101
theorem rule_93b4615cd526_26 (d : Nat) (h : check_93b4615cd526_26 d) (later : Nat) (le : d ≤ later) :
    check_93b4615cd526_26 later := reached_later h le
example : ¬ check_93b4615cd526_26 20221231 ∧ check_93b4615cd526_26 20230101 := by
  unfold check_93b4615cd526_26 reached
  decide

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文
第十九条　本规定自2022年12月20日起施行。
施行日 · 「本规定自2022年12月20日起施行。」
-/
def check_fadea460627b_19 := reached 20221220
theorem rule_fadea460627b_19 (d : Nat) (h : check_fadea460627b_19 d) (later : Nat) (le : d ≤ later) :
    check_fadea460627b_19 later := reached_later h le
example : ¬ check_fadea460627b_19 20221219 ∧ check_fadea460627b_19 20221220 := by
  unfold check_fadea460627b_19 reached
  decide

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文
第十七条　禁止下列行为：
（一）擅自砍伐、移植登记建档的茶树；
（二）擅自移动、破坏和伪造茶树的保护标志；
（三）其他危害登记建档的茶树正常生长的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_38cd5cd7c107_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_38cd5cd7c107_17 (x1 x2 x3 : Bool) :
    check_38cd5cd7c107_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_38cd5cd7c107_17, and_assoc]
example : (check_38cd5cd7c107_17 false false false, check_38cd5cd7c107_17 false false true, check_38cd5cd7c107_17 true false false) =
    (false, true, true) := by decide

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文
第二十七条　违反本条例第十七条规定的，由县（区）人民政府农业农村主管部门给予处罚：
（一）违反第一项规定的，责令停止违法行为；拒不改正或者造成茶树死亡的，处五百元以上五千元以下罚款；有违法所得的，同时没收违法所得；
（二）违反第二项规定的，责令限期改正；拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_38cd5cd7c107_27 := inBand 50000 500000
theorem rule_38cd5cd7c107_27 (fen : Nat) :
    check_38cd5cd7c107_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_38cd5cd7c107_27 49999, check_38cd5cd7c107_27 50000, check_38cd5cd7c107_27 500000, check_38cd5cd7c107_27 500001) =
    (false, true, true, false) := by decide

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文
第三十条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_38cd5cd7c107_30 := reached 20250301
theorem rule_38cd5cd7c107_30 (d : Nat) (h : check_38cd5cd7c107_30 d) (later : Nat) (le : d ≤ later) :
    check_38cd5cd7c107_30 later := reached_later h le
example : ¬ check_38cd5cd7c107_30 20250228 ∧ check_38cd5cd7c107_30 20250301 := by
  unfold check_38cd5cd7c107_30 reached
  decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文
第五十七条　违反本条例第十六条第一款规定，在河岸控制区新建畜禽养殖场、养殖小区和废弃物转运站、处理场的，按照相关法律法规处罚。
违反本条例第十六条第一款规定，在河岸控制区新增畜禽养殖专业户的，由市人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处二万元以上五万元以下的罚款，并交由县（区）人民政府责令依法拆除或者关闭。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_8eb83104e554_57 := inBand 2000000 5000000
theorem rule_8eb83104e554_57 (fen : Nat) :
    check_8eb83104e554_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_8eb83104e554_57 1999999, check_8eb83104e554_57 2000000, check_8eb83104e554_57 5000000, check_8eb83104e554_57 5000001) =
    (false, true, true, false) := by decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文
第五十九条　违反本条例第二十九条第一款规定的，由市、县（区）人民政府城镇排水主管部门依据职权责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_8eb83104e554_59 := inBand 10000000 20000000
theorem rule_8eb83104e554_59 (fen : Nat) :
    check_8eb83104e554_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_8eb83104e554_59 9999999, check_8eb83104e554_59 10000000, check_8eb83104e554_59 20000000, check_8eb83104e554_59 20000001) =
    (false, true, true, false) := by decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文
第六十一条　违反本条例第四十五条第一款规定的，由市、县（区）人民政府水行政主管部门依据职权责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；情节严重的，吊销其取水许可证。
水电站违反前款规定，拒不停止违法行为的，市、县（区）人民政府水行政主管部门依据职权可以自责令停止违法行为之日的次日起按照原处罚数额按日连续处罚。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_8eb83104e554_61 := inBand 2000000 10000000
theorem rule_8eb83104e554_61 (fen : Nat) :
    check_8eb83104e554_61 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8eb83104e554_61 1999999, check_8eb83104e554_61 2000000, check_8eb83104e554_61 10000000, check_8eb83104e554_61 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
