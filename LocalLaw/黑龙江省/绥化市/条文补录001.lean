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

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第二十九条　城市管理部门应当依法查处和取缔中小学校校园周边区域私建和滥建建筑物、违法占道以及违法摆摊设点、堆放物料等违法行为。
城市管理部门在查处食品摊贩违法占道经营时，发现查处案件涉嫌食品安全问题的，应当在二个工作日内移送市场监管部门依法查处。移送案件涉及的非法物品等应当一并移送。市场监管部门无正当理由，不得拒绝接受移送的案件和相关物品；作出处理决定后，应当及时通报移送部门。
工作日数余量 · 「二个工作日内」
-/
def check_3b7ebb80b7b3_29 := remaining .workday 2
theorem rule_3b7ebb80b7b3_29 (used : Nat) :
    (∃ r : Int, check_3b7ebb80b7b3_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_3b7ebb80b7b3_29 .workday 1, check_3b7ebb80b7b3_29 .workday 2, check_3b7ebb80b7b3_29 .workday 3, check_3b7ebb80b7b3_29 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第三十九条　违反本条例第十九条规定的，由城市管理部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3b7ebb80b7b3_39 := inBand 20000 100000
theorem rule_3b7ebb80b7b3_39 (fen : Nat) :
    check_3b7ebb80b7b3_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3b7ebb80b7b3_39 19999, check_3b7ebb80b7b3_39 20000, check_3b7ebb80b7b3_39 100000, check_3b7ebb80b7b3_39 100001) =
    (false, true, true, false) := by decide

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第四十条　烟（含电子烟）、酒和彩票经营者违反本条例第二十二条第一款规定的，由市场监管、烟草专卖、民政、体育等部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销相关许可证，可以并处五万元以上五十万元以下罚款。
违反本条例第二十二条第二款规定，在学校和其他未成年人集中活动的公共场所吸烟（含电子烟）、饮酒的，由卫生健康、教育、市场监管等部门按照职责分工责令改正，给予警告，可以并处五百元以下罚款；场所管理者未及时制止的，由卫生健康、教育、市场监管等部门按照职责分工给予警告，并处一万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3b7ebb80b7b3_40 := inBand 5000000 50000000
theorem rule_3b7ebb80b7b3_40 (fen : Nat) :
    check_3b7ebb80b7b3_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3b7ebb80b7b3_40 4999999, check_3b7ebb80b7b3_40 5000000, check_3b7ebb80b7b3_40 50000000, check_3b7ebb80b7b3_40 50000001) =
    (false, true, true, false) := by decide

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第四十一条　校外托管机构违反本条例第三十四条第一款第一项规定，未履行查询义务，或者招用、继续聘用具有相关违法犯罪记录人员的，由市场监管、民政等部门按照职责分工责令限期改正，给予警告，并处五万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿或者吊销营业执照、吊销相关许可证，并处五万元以上五十万元以下罚款。
校外托管机构违反本条例第三十四条第一款第二项至第五项规定的，由所在地县级以上教育行政部门责令改正，并处二千元以上五千元以下罚款；情节严重的，处二万元罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3b7ebb80b7b3_41 := inBand 5000000 50000000
theorem rule_3b7ebb80b7b3_41 (fen : Nat) :
    check_3b7ebb80b7b3_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3b7ebb80b7b3_41 4999999, check_3b7ebb80b7b3_41 5000000, check_3b7ebb80b7b3_41 50000000, check_3b7ebb80b7b3_41 50000001) =
    (false, true, true, false) := by decide

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第四十四条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_3b7ebb80b7b3_44 := reached 20230301
theorem rule_3b7ebb80b7b3_44 (d : Nat) (h : check_3b7ebb80b7b3_44 d) (later : Nat) (le : d ≤ later) :
    check_3b7ebb80b7b3_44 later := reached_later h le
example : ¬ check_3b7ebb80b7b3_44 20230228 ∧ check_3b7ebb80b7b3_44 20230301 := by
  unfold check_3b7ebb80b7b3_44 reached
  decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文
第二十三条　立法建议项目有下列情形之一的，不予列入立法计划：
（一）超越立法权限或者主要内容与上位法相抵触的；
（二）拟解决的主要问题已经通过其他立法解决的；
（三）立法目的不明确或者拟设定的制度、规范难以实现立法目的的；
（四）主要内容难以操作执行的；
（五）与主要内容相关的上位法正在修改，即将出台的。
任一情形 · 「立法建议项目有下列情形之一的，不予列入立法计划：」
-/
def check_6afa2c987780_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6afa2c987780_23 (x1 x2 x3 x4 x5 : Bool) :
    check_6afa2c987780_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6afa2c987780_23, and_assoc]
example : (check_6afa2c987780_23 false false false false false, check_6afa2c987780_23 false false false false true, check_6afa2c987780_23 true false false false false) =
    (false, true, true) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文
第七十八条　地方性法规有下列情形之一的，由常务委员会解释：
（一）地方性法规的规定需要进一步明确具体含义的；
（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
任一情形 · 「地方性法规有下列情形之一的，由常务委员会解释：」
-/
def check_6afa2c987780_78 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6afa2c987780_78 (x1 x2 : Bool) :
    check_6afa2c987780_78 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6afa2c987780_78]
example : (check_6afa2c987780_78 false false, check_6afa2c987780_78 false true, check_6afa2c987780_78 true false) =
    (false, true, true) := by decide

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文
第十条　在松花江新发饮用水水源保护区内，除有关法律法规规定的禁止行为外，还禁止实施下列行为：
（一）堆放化工、危险化学品、矿物油类原料；
（二）破坏或者非抚育和更新性质的采伐水源涵养林、水土保持林以及破坏与水源保护相关的其他植被。
禁止行为 · 「在松花江新发饮用水水源保护区内，除有关法律法规规定的禁止行为外，还禁止实施下列行为：」
-/
def check_bd0653492104_10 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_bd0653492104_10 (x1 x2 : Bool) :
    check_bd0653492104_10 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_bd0653492104_10]
example : (check_bd0653492104_10 false false, check_bd0653492104_10 false true, check_bd0653492104_10 true false) =
    (false, true, true) := by decide

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文
第十一条　在松花江新发饮用水水源一级保护区内，除有关法律法规规定的禁止行为外，还禁止实施下列行为：
（一）农业种植、经济林种植；
（二）使用化肥；
（三）从事围网养殖、坑塘养殖、肥水养殖；
（四）从事餐饮、露营、野炊、放牧、捕鱼、洗刷物品或者其他可能污染饮用水水体的活动。
禁止行为 · 「在松花江新发饮用水水源一级保护区内，除有关法律法规规定的禁止行为外，还禁止实施下列行为：」
-/
def check_bd0653492104_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bd0653492104_11 (x1 x2 x3 x4 : Bool) :
    check_bd0653492104_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bd0653492104_11, and_assoc]
example : (check_bd0653492104_11 false false false false, check_bd0653492104_11 false false false true, check_bd0653492104_11 true false false false) =
    (false, true, true) := by decide

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文
第十八条　违反本规定有下列行为之一的，由生态环境主管部门按照下列规定处罚：
（一）擅自拆除、覆盖、移动、改动，或者损坏饮用水水源保护区地理界标、警示标志、隔离防护设施或者监控监测设备的，责令改正，对单位处五千元以上二万元以下的罚款；对个人处一千元以上五千元以下的罚款。
（二）在松花江新发饮用水水源保护区内堆放化工、危险化学品、矿物油类原料的，责令停止违法行为，处二万元以上二十万元以下的罚款。
（三）在松花江新发饮用水水源一级保护区内从事农业种植的，限期改正，对单位处二万元以上十万元以下的罚款；对个人处二千元以上二万元以下的罚款。
（四）在松花江新发饮用水水源一级保护区内从事围网养殖、坑塘养殖、肥水养殖的，责令停止违法行为，处二万元以上十万元以下的罚款。
（五）在松花江新发饮用水水源一级保护区内从事餐饮或者组织进行露营、野炊、放牧、捕鱼、洗刷物品或者其他可能污染饮用水水体的活动的，责令停止违法行为，处二万元以上十万元以下的罚款；个人在水源一级保护区内露营、野炊、放牧、捕鱼、洗刷物品或者从事其他可能污染饮用水水体的活动的，责令停止违法行为，处一百元以上五百元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_bd0653492104_18 := inBand 500000 2000000
theorem rule_bd0653492104_18 (fen : Nat) :
    check_bd0653492104_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_bd0653492104_18 499999, check_bd0653492104_18 500000, check_bd0653492104_18 2000000, check_bd0653492104_18 2000001) =
    (false, true, true, false) := by decide

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文
第十九条　违反本规定有下列行为之一的，由林业和草原主管部门责令停止违法行为，并按照下列规定处罚：
（一）在松花江新发饮用水水源保护区内破坏或者非抚育和更新性质的采伐水源涵养林、水土保持林以及破坏与水源保护相关的其他植被的，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木或者植被，处毁坏树木或者植被价值三倍以上五倍以下的罚款。
（二）在松花江新发饮用水水源一级保护区内从事经济林种植的，限期改正，对单位处二万元以上十万元以下的罚款；对个人处二千元以上二万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_bd0653492104_19 := inBand 2000000 10000000
theorem rule_bd0653492104_19 (fen : Nat) :
    check_bd0653492104_19 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_bd0653492104_19 1999999, check_bd0653492104_19 2000000, check_bd0653492104_19 10000000, check_bd0653492104_19 10000001) =
    (false, true, true, false) := by decide

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文
第二十二条　本规定自2025年8月1日起施行。
施行日 · 「本规定自2025年8月1日起施行。」
-/
def check_bd0653492104_22 := reached 20250801
theorem rule_bd0653492104_22 (d : Nat) (h : check_bd0653492104_22 d) (later : Nat) (le : d ≤ later) :
    check_bd0653492104_22 later := reached_later h le
example : ¬ check_bd0653492104_22 20250731 ∧ check_bd0653492104_22 20250801 := by
  unfold check_bd0653492104_22 reached
  decide

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文
第十六条　禁止下列损害城市公共供水设施、危害城市供水安全的行为：
（一）占压、覆盖供水管道、结算水表、表井（箱）、闸井等供水设施；
（二）向城市公共供水设施倾倒垃圾杂物、排放污水；
（三）损坏、覆盖、改变城市公共供水设施标识；
（四）将避雷装置和电器地线连接在城市公共供水设施上；
（五）擅自启闭结算水表、阀门等城市公共供水设施的封锁装置；
（六）将输送不同介质的管道或者供热、制冷、蒸汽、热水、高位水池、水塔落水管等不同水质管道与城市公共供水设施连接；
（七）法律法规等规定的其他损害城市公共供水设施、危害城市供水安全的行为。
禁止行为 · 「禁止下列损害城市公共供水设施、危害城市供水安全的行为：」
-/
def check_d8e0969f6ada_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d8e0969f6ada_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d8e0969f6ada_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d8e0969f6ada_16, and_assoc]
example : (check_d8e0969f6ada_16 false false false false false false false, check_d8e0969f6ada_16 false false false false false false true, check_d8e0969f6ada_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文
第四十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_d8e0969f6ada_42 := reached 20240301
theorem rule_d8e0969f6ada_42 (d : Nat) (h : check_d8e0969f6ada_42 d) (later : Nat) (le : d ≤ later) :
    check_d8e0969f6ada_42 later := reached_later h le
example : ¬ check_d8e0969f6ada_42 20240229 ∧ check_d8e0969f6ada_42 20240301 := by
  unfold check_d8e0969f6ada_42 reached
  decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文
第三十五条　违反本条例第二十四条规定，产生社会生活噪声超过《声环境质量标准》相关规定的，由公安机关依法处罚。在城市公园规定的区域和时段外开展广场舞、乐器演奏、播放歌曲、唱歌等体育健身、文化娱乐活动的，由城市公园行政主管部门给予警告，并责令改正，拒不改正的，处以50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_e1337683b5ad_35 := inBand 5000 20000
theorem rule_e1337683b5ad_35 (fen : Nat) :
    check_e1337683b5ad_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e1337683b5ad_35 4999, check_e1337683b5ad_35 5000, check_e1337683b5ad_35 20000, check_e1337683b5ad_35 20001) =
    (false, true, true, false) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文
第三十八条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_e1337683b5ad_38 := reached 20190301
theorem rule_e1337683b5ad_38 (d : Nat) (h : check_e1337683b5ad_38 d) (later : Nat) (le : d ≤ later) :
    check_e1337683b5ad_38 later := reached_later h le
example : ¬ check_e1337683b5ad_38 20190228 ∧ check_e1337683b5ad_38 20190301 := by
  unfold check_e1337683b5ad_38 reached
  decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第二十条　户外广告或者标识设施的设置应当根据当地城市风貌特点、区域功能划分等合理布局、分区设置并体现特色。有下列情形之一的，不得设置户外广告和标识设施：
（一）利用市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志或者影响其使用的；
（二）利用建（构）筑物屋顶或者墙体，危及使用安全的；
（三）妨碍居民正常生活，损害城市容貌或者建筑物形象的；
（四）利用行道树或损毁绿地的；
（五）在国家机关、文物保护单位、风景名胜区等建筑控制地带或者县级以上人民政府禁止设置户外广告的区域；
（六）法律、法规规定禁止设置户外广告的。
任一情形 · 「有下列情形之一的，不得设置户外广告和标识设施：」
-/
def check_210b5451dcb0_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_210b5451dcb0_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_210b5451dcb0_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_210b5451dcb0_20, and_assoc]
example : (check_210b5451dcb0_20 false false false false false false, check_210b5451dcb0_20 false false false false false true, check_210b5451dcb0_20 true false false false false false) =
    (false, true, true) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第二十二条　城市户外广告、牌匾在审批使用期限内，因城市规划建设、市容管理需要等原因确需更新、拆除的，市容环境主管部门应当书面通知设置单位或者个人，设置人应当按要求进行更新、拆除。因拆除造成损失的，市容环境主管部门应当给予补偿。
设置期限届满后需要继续设置的，设置人应当在期限届满之日前三十日内重新办理审批手续；期限届满后不再继续设置的，或者逾期未申请及未取得延期设置许可的，设置人应当在期限届满之日起七日内自行拆除，恢复其附着体原貌。
户外广告版面出现空置时，应当以公益广告补充版面,空置时间不得超过十五日。
日数余量 · 「七日内」
-/
def check_210b5451dcb0_22 := remaining .day 7
theorem rule_210b5451dcb0_22 (used : Nat) :
    (∃ r : Int, check_210b5451dcb0_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_210b5451dcb0_22 .day 6, check_210b5451dcb0_22 .day 7, check_210b5451dcb0_22 .day 8, check_210b5451dcb0_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第三十八条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖、塑料袋、废旧电池等废弃物；
（二）从建筑物、机动车内向外抛掷垃圾等废弃物；
（三）在露天场所、垃圾收集容器内焚烧枝叶、垃圾或者其他废弃物；
（四）占用道路、广场进行经营性维修、清洗机动车辆，或者将室内清洗机动车辆产生的污水向室外排放；
（五）在城市主要街道临街两侧（不含集贸市场内）从事家禽家畜屠宰和肉类、水产品加工等影响市容和环境卫生的经营活动；
（六）翻扒垃圾箱致使垃圾外溢；
（七）其他有损环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_210b5451dcb0_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_210b5451dcb0_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_210b5451dcb0_38 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_210b5451dcb0_38, and_assoc]
example : (check_210b5451dcb0_38 false false false false false false false, check_210b5451dcb0_38 false false false false false false true, check_210b5451dcb0_38 true false false false false false false) =
    (false, true, true) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第四十五条　违反第九条第一款规定的，责令限期履行，逾期不履行的，处以五百元以上一千元以下罚款。有上级主管部门的市容环境卫生责任人未履行市容环境卫生责任区责任的，由有权机关对相关责任人给予处分。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_210b5451dcb0_45 := inBand 50000 100000
theorem rule_210b5451dcb0_45 (fen : Nat) :
    check_210b5451dcb0_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_210b5451dcb0_45 49999, check_210b5451dcb0_45 50000, check_210b5451dcb0_45 100000, check_210b5451dcb0_45 100001) =
    (false, true, true, false) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第四十六条　违反市容管理方面规定，由市容环境主管部门按照以下规定予以处罚：
（一）违反第十二条规定的，责令停止违法行为，恢复原状，并处以一千元以上五千元以下罚款；
（二）违反第十三条规定，晾晒衣物、拉搭线缆、堆放和吊挂有碍市容的物品，处以一百元以上二百元以下罚款；
（三）违反第十五条第三款规定，擅自占用停车设施的，
责令行为人排除妨碍；拒不执行的，处以二百元罚款；擅自设置、撤除停车设施的，处以二万元以下罚款；
（四）违反第十六条规定，处以一百元罚款，造成损坏的，应当依法予以赔偿；
（五）违反第十九条规定，未经批准擅自在道路、广场、绿地、建（构）筑物墙体等处设置牌匾、条幅等户外广告、标识设施的，处以五百元以上二千元以下罚款，并责令限期拆除；逾期不拆除的，依法强制拆除。未经批准擅自在机动车（船）外箱体、非机动车设置广告标牌、条幅等户外广告、标识设施的，对每台机动车（船）、非机动车处以五百元以上二千元以下罚款，并责令限期拆除；逾期不拆除的，依法强制拆除；
（六）违反第二十条、第二十一条、第二十二条规定的，责令设置人限期改正，逾期不改正的，处以五百元以上二千元以下罚款，并责令限期拆除；逾期不拆除的，依法强制拆除；
（七）违反第二十三条第二款规定，责令清除，并处以每处二百元以上五百元以下罚款。广告中公布通信工具号码的，通知通信部门按照有关规定处理；
（八）违反第二十四条、第二十五条规定的，责令限期改正，对个人处以二百元以上一千元以下罚款；对单位处以一千元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_210b5451dcb0_46 := inBand 100000 500000
theorem rule_210b5451dcb0_46 (fen : Nat) :
    check_210b5451dcb0_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_210b5451dcb0_46 99999, check_210b5451dcb0_46 100000, check_210b5451dcb0_46 500000, check_210b5451dcb0_46 500001) =
    (false, true, true, false) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第四十七条　违反第十八条第一款、第二款规定，责令限期改正；逾期未改正的，处以二千元以上五千元以下罚款；
违反第十八条第三款规定的，对每台车处以五百元以上一千元以下罚款；拒不接受处理，情节严重的，可以滞留车辆；
违反第十八条第四款规定的，责令限期改正；逾期未改正的，处以二万元以上五万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_210b5451dcb0_47 := inBand 200000 500000
theorem rule_210b5451dcb0_47 (fen : Nat) :
    check_210b5451dcb0_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_210b5451dcb0_47 199999, check_210b5451dcb0_47 200000, check_210b5451dcb0_47 500000, check_210b5451dcb0_47 500001) =
    (false, true, true, false) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第四十八条　违反第二十七条规定，有下列行为之一的，由市容环境主管部门按照以下规定处理：
1.  擅自占用、封闭、损毁、迁移、拆除环境卫生设施的，责令恢复原状或者按价赔偿，并处以一千元以上五千元以下罚款；
（二）未经批准，擅自改变环境卫生设施用途或者将环境卫生设施用地移作他用的，责令限期改正，并处以环境卫生设施造价二倍的罚款；
（三）未按规定配套建设环境卫生设施的，处以应建设工程造价五倍的罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_210b5451dcb0_48 := inBand 100000 500000
theorem rule_210b5451dcb0_48 (fen : Nat) :
    check_210b5451dcb0_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_210b5451dcb0_48 99999, check_210b5451dcb0_48 100000, check_210b5451dcb0_48 500000, check_210b5451dcb0_48 500001) =
    (false, true, true, false) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第四十九条　违反环境卫生管理方面规定，由市容环境主管部门按照以下规定处理：
（一）违反第二十九条第二款规定的，责令限期改正；逾期未改正的，处以三千元以上五千元以下罚款；
（二）违反第三十条规定，回收的物品占道堆放，影响市容的，责令限期清理；逾期未清理或者继续实施违法行为的，可以暂扣其经营器具或者物品，并处以五百元罚款；
（三）违反第三十三条规定的**，**从事运输建筑垃圾的车辆所有权人未办理建筑垃圾准运证，或者没有按照市容环境主管部门指定的时间、路线运送到指定的场地倾倒的，对每台车处以五百元以上二千元以下罚款；
（四）违反第三十四条规定的，责令施工单位限期改正；
逾期未改正的，处以一千元以上一万元以下罚款；
（五）违反第三十五条第一款规定，在禁止的区域内从事露天烧烤或者为露天烧烤食品提供场地的，责令改正，没收烧烤工具，并处以五百元以上二万元以下罚款；在非禁止区域内未按批准的时间、地点从事露天烧烤经营的，处以二百元以上一千元以下罚款，造成地面等处环境卫生污染的，责令恢复原状，并可以扣押其烧烤设备。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_210b5451dcb0_49 := inBand 300000 500000
theorem rule_210b5451dcb0_49 (fen : Nat) :
    check_210b5451dcb0_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_210b5451dcb0_49 299999, check_210b5451dcb0_49 300000, check_210b5451dcb0_49 500000, check_210b5451dcb0_49 500001) =
    (false, true, true, false) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第五十条　违反第三十一条规定，有下列行为之一的，由市容环境主管部门按照以下规定处理：
（一）未按规定缴纳城市生活垃圾处理费的，责令限期缴纳；逾期仍不缴纳的，对单位可处以应缴纳的城市生活垃圾处理费三倍以下且不超过三万元的罚款；对个人可处以应缴纳的城市生活垃圾处理费三倍以下且不超过一千元的罚款；
（二）将工业固体废物或者危险废物混入生活垃圾的，处以五千元以上一万元以下罚款；
（三）从事城市生活垃圾经营性清扫、收集、运输的单位或者个人未按照规定清运、处理生活垃圾的，责令限期改正，并可以处以五千元以上三万元以下罚款；
（四）随意倾倒、抛撒或者堆放生活垃圾的，责令限期改正，并对单位处以五千元以上五万元以下罚款，对个人处以二百元罚款。
任一情形 · 「违反第三十一条规定，有下列行为之一的，由市容环境主管部门按照以下规定处理：」
-/
def check_210b5451dcb0_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_210b5451dcb0_50 (x1 x2 x3 x4 : Bool) :
    check_210b5451dcb0_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_210b5451dcb0_50, and_assoc]
example : (check_210b5451dcb0_50 false false false false, check_210b5451dcb0_50 false false false true, check_210b5451dcb0_50 true false false false) =
    (false, true, true) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第五十一条　违反第三十二条规定，有下列行为之一的，由市容环境主管部门按照以下规定处理：
（一）未经核准擅自处置建筑垃圾的，责令限期改正，给予警告，对施工单位处以一万元以上十万元以下罚款，对建设单位、运输建筑垃圾的单位处以五千元以上三万元以下罚款；
（二）涂改、倒卖、出租、出借或者以其他形式非法转让城市建筑垃圾处置核准文件的，责令限期改正，处以五千元以上二万元以下罚款；
（三）擅自堆放、随意倾倒或者抛撒建筑垃圾的，责令限期改正，给予警告，并对单位处以五千元以上五万元以下罚款，对个人处以二百元以下罚款；
（四）擅自将建筑垃圾混入生活垃圾或者将危险废物混入建筑垃圾的，责令限期改正，给予警告，对单位处以三千元以下罚款，对个人处以二百元以下罚款。
任一情形 · 「违反第三十二条规定，有下列行为之一的，由市容环境主管部门按照以下规定处理：」
-/
def check_210b5451dcb0_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_210b5451dcb0_51 (x1 x2 x3 x4 : Bool) :
    check_210b5451dcb0_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_210b5451dcb0_51, and_assoc]
example : (check_210b5451dcb0_51 false false false false, check_210b5451dcb0_51 false false false true, check_210b5451dcb0_51 true false false false) =
    (false, true, true) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第五十三条　违反第三十八条第一项规定，或者从建筑物内向外抛掷垃圾等废弃物的，责令自行清除，拒不清除的，处以二十元以上一百元以下罚款；从机动车内向外抛掷垃圾等废弃物的，由公安交警部门依法予以行政处罚；
违反第三十八条第三项规定的，处以五十元以上二百元以下罚款；对垃圾容器造成损毁的，责令按价赔偿；
违反第三十八条第四项规定的，责令改正，并处以五百元以上二千元以下罚款；
违反第三十八条第五项规定的，责令停止违法行为，没收屠宰工具及已屠宰的畜禽；有违法所得的，处以违法经营额一倍以下罚款；情节严重的，处以违法经营额一倍以上三倍以下罚款；
违反第三十八条第六项规定的，责令自行清除，并处以五十元以上二百元以下罚款；情节严重的，处以二百元以上一千元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_210b5451dcb0_53 := inBand 2000 10000
theorem rule_210b5451dcb0_53 (fen : Nat) :
    check_210b5451dcb0_53 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_210b5451dcb0_53 1999, check_210b5451dcb0_53 2000, check_210b5451dcb0_53 10000, check_210b5451dcb0_53 10001) =
    (false, true, true, false) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第五十五条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_210b5451dcb0_55 := reached 20200301
theorem rule_210b5451dcb0_55 (d : Nat) (h : check_210b5451dcb0_55 d) (later : Nat) (le : d ≤ later) :
    check_210b5451dcb0_55 later := reached_later h le
example : ¬ check_210b5451dcb0_55 20200229 ∧ check_210b5451dcb0_55 20200301 := by
  unfold check_210b5451dcb0_55 reached
  decide

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文
第十九条　县（市、区）农业农村主管部门应当逐步建立健全小型农田水利设施管护信息公开制度，对管护主体、管护内容、管护标准、管护期限、管护经费来源、投诉举报处理流程等信息进行公开，且应一并公开监督电话，接受社会监督。
已推行小型农田水利设施管护信息公开制度的地方，负有信息公开职责的主体可以通过政府网站、乡（镇）政务公开栏、村务公告栏或者其他互联网政务媒体等途径公开前款所列信息，公开期限不少于十五日；信息变更的，应当在变更后七日内予以更新。
日数余量 · 「七日内」
-/
def check_eb61a839c594_19 := remaining .day 7
theorem rule_eb61a839c594_19 (used : Nat) :
    (∃ r : Int, check_eb61a839c594_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eb61a839c594_19 .day 6, check_eb61a839c594_19 .day 7, check_eb61a839c594_19 .day 8, check_eb61a839c594_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文
第二十一条　禁止下列危害农田水利工程设施的行为：
（一）侵占、损毁农田水利工程设施；
（二）危害农田水利工程设施安全的爆破、打井、采石、取土等活动；
（三）堆放阻碍蓄水、输水、排水的物体；
（四）建设妨碍蓄水、输水、排水的建筑物和构筑物；
（五）向蓄水池、塘坝、沟渠排放污水、倾倒垃圾以及其他废弃物。
禁止行为 · 「禁止下列危害农田水利工程设施的行为：」
-/
def check_eb61a839c594_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eb61a839c594_21 (x1 x2 x3 x4 x5 : Bool) :
    check_eb61a839c594_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eb61a839c594_21, and_assoc]
example : (check_eb61a839c594_21 false false false false false, check_eb61a839c594_21 false false false false true, check_eb61a839c594_21 true false false false false) =
    (false, true, true) := by decide

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文
第二十五条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_eb61a839c594_25 := reached 20260301
theorem rule_eb61a839c594_25 (d : Nat) (h : check_eb61a839c594_25 d) (later : Nat) (le : d ≤ later) :
    check_eb61a839c594_25 later := reached_later h le
example : ¬ check_eb61a839c594_25 20260228 ∧ check_eb61a839c594_25 20260301 := by
  unfold check_eb61a839c594_25 reached
  decide

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文
第四十一条　违反本条例第二十五条规定，停车设施经营者、管理者未依照规定备案或者备案内容发生变更未及时重新备案的，由所在地公安机关交通管理部门责令限期改正；逾期未改正的，处一千元以上三千元以下的罚款。
违反本条例第二十五条规定，停车设施经营者、管理者向备案机关提供虚假备案信息的，由所在地公安机关交通管理部门责令限期改正；逾期未改正的，处二万元以上五万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_ccd3b0747a7a_41 := inBand 100000 300000
theorem rule_ccd3b0747a7a_41 (fen : Nat) :
    check_ccd3b0747a7a_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_ccd3b0747a7a_41 99999, check_ccd3b0747a7a_41 100000, check_ccd3b0747a7a_41 300000, check_ccd3b0747a7a_41 300001) =
    (false, true, true, false) := by decide

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文
第四十二条　负有停车设施规划、建设和管理职责的部门及其工作人员有下列情形之一，由有权机关对直接负责的主管人员和其他直接责任人员给予处分：
（一）未按照规定制定停车设施专项规划的；
（二）不执行或者擅自变更停车设施专项规划的；
（三）未按照规定制定、调整或者公布停车收费政府定价标准的；
（四）未按照规定设置、调整道路路内停车位的；
（五）泄露举报事项、举报受理情况以及与举报人相关信息的；
（六）不履行监督检查职责或者发现违法行为不予查处的；
（七）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「负有停车设施规划、建设和管理职责的部门及其工作人员有下列情形之一，由有权机关对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_ccd3b0747a7a_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ccd3b0747a7a_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ccd3b0747a7a_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ccd3b0747a7a_42, and_assoc]
example : (check_ccd3b0747a7a_42 false false false false false false false, check_ccd3b0747a7a_42 false false false false false false true, check_ccd3b0747a7a_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文
第四十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_ccd3b0747a7a_44 := reached 20240101
theorem rule_ccd3b0747a7a_44 (d : Nat) (h : check_ccd3b0747a7a_44 d) (later : Nat) (le : d ≤ later) :
    check_ccd3b0747a7a_44 later := reached_later h le
example : ¬ check_ccd3b0747a7a_44 20231231 ∧ check_ccd3b0747a7a_44 20240101 := by
  unfold check_ccd3b0747a7a_44 reached
  decide

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文
第十六条　畜禽养殖专业户、畜禽养殖散户不得有下列行为：
（一）通过暗管、渗井、渗坑、裂隙、灌注等方式向环境排放未经无害化处理的畜禽养殖废弃物；
（二）随意倾倒、堆放、丢弃、遗撒畜禽养殖废弃物；
（三）在公共场所堆放和露天发酵畜禽粪便；
（四）法律、法规规定的其他畜禽养殖污染环境的行为。
禁止行为 · 「畜禽养殖专业户、畜禽养殖散户不得有下列行为：」
-/
def check_7b4c070c6a9b_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7b4c070c6a9b_16 (x1 x2 x3 x4 : Bool) :
    check_7b4c070c6a9b_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7b4c070c6a9b_16, and_assoc]
example : (check_7b4c070c6a9b_16 false false false false, check_7b4c070c6a9b_16 false false false true, check_7b4c070c6a9b_16 true false false false) =
    (false, true, true) := by decide

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文
第二十四条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_7b4c070c6a9b_24 := reached 20250301
theorem rule_7b4c070c6a9b_24 (d : Nat) (h : check_7b4c070c6a9b_24 d) (later : Nat) (le : d ≤ later) :
    check_7b4c070c6a9b_24 later := reached_later h le
example : ¬ check_7b4c070c6a9b_24 20250228 ∧ check_7b4c070c6a9b_24 20250301 := by
  unfold check_7b4c070c6a9b_24 reached
  decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第十四条　各级人民政府有关部门应当建立投诉举报制度，接受公众对餐厨废弃物投放、收集、运输和处置违法活动的投诉和举报。
接到投诉举报的部门应当进行调查处理，并在 15 日内向投诉举报人反馈调查处理情况。
日数余量 · 「15日内」
-/
def check_da97ba154304_14 := remaining .day 15
theorem rule_da97ba154304_14 (used : Nat) :
    (∃ r : Int, check_da97ba154304_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_da97ba154304_14 .day 14, check_da97ba154304_14 .day 15, check_da97ba154304_14 .day 16, check_da97ba154304_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第二十六条　违反本条例第二十条第一项规定的，由县级以上人民政府市容环境卫生主管部门责令改正；情节严重的，处五万元以上五十万元以下的罚款。
违反本条例第二十条第二项规定的，由县级以上人民政府市容环境卫生主管部门责令改正，处十万元以上一百万元以下的罚款。
违反本条例第二十条第三项规定的，由县级以上人民政府市容环境卫生主管部门责令改正，处五万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_da97ba154304_26 := inBand 10000000 100000000
theorem rule_da97ba154304_26 (fen : Nat) :
    check_da97ba154304_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_da97ba154304_26 9999999, check_da97ba154304_26 10000000, check_da97ba154304_26 100000000, check_da97ba154304_26 100000001) =
    (false, true, true, false) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第二十七条　违反本条例第二十一条第一项、第五项规定的，由县级以上人民政府市容环境卫生主管部门责令改正，逾期不改正的，处五万元以上二十万元以下的罚款。
违反本条例第二十一条第二项、第三项规定的，由县级以上人民政府市容环境卫生主管部门责令改正，处五万元以上五十万元以下的罚款。
违反本条例第二十一条第四项规定的，由县级以上人民政府市容环境卫生主管部门责令改正，没收违法所得，处十万元以上一百万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_da97ba154304_27 := inBand 5000000 20000000
theorem rule_da97ba154304_27 (fen : Nat) :
    check_da97ba154304_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_da97ba154304_27 4999999, check_da97ba154304_27 5000000, check_da97ba154304_27 20000000, check_da97ba154304_27 20000001) =
    (false, true, true, false) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第二十九条　违反本条例规定，有下列情形之一的，由市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；情节严重的，吊销许可证。
（一）用餐厨废弃物及其加工物作为原料加工制作食品的；
（二）以餐厨废弃物为原料加工制作食用油脂，以及以此类油脂作为原料加工制作食品的。
食品生产加工小作坊、食品小经营、食品摊贩有前款规定情形的，由市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上十五倍以下的罚款；情节严重的，吊销核准证或者登记卡。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_da97ba154304_29 := inBand 10000000 15000000
theorem rule_da97ba154304_29 (fen : Nat) :
    check_da97ba154304_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_da97ba154304_29 9999999, check_da97ba154304_29 10000000, check_da97ba154304_29 15000000, check_da97ba154304_29 15000001) =
    (false, true, true, false) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第三十一条　违反本条例规定，餐厨废弃物经营性收集、运输单位未经批准擅自停业、歇业的，由县级以上人民政府市容环境卫生主管部门责令改正，处五万元以上五十万元以下的罚款。造成损失的，依法承担赔偿责任。
违反本条例规定，餐厨废弃物经营性处置单位未经批准擅自关闭、闲置或者拆除餐厨废弃物处置设施、场所的，由县级以上人民政府市容环境卫生主管部门责令改正，处十万元以上一百万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_da97ba154304_31 := inBand 5000000 50000000
theorem rule_da97ba154304_31 (fen : Nat) :
    check_da97ba154304_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_da97ba154304_31 4999999, check_da97ba154304_31 5000000, check_da97ba154304_31 50000000, check_da97ba154304_31 50000001) =
    (false, true, true, false) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第三十三条　本条例自2021年5 月 1 日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_da97ba154304_33 := reached 20210501
theorem rule_da97ba154304_33 (d : Nat) (h : check_da97ba154304_33 d) (later : Nat) (le : d ≤ later) :
    check_da97ba154304_33 later := reached_later h le
example : ¬ check_da97ba154304_33 20210430 ∧ check_da97ba154304_33 20210501 := by
  unfold check_da97ba154304_33 reached
  decide

end LocalLaw.Supplement
