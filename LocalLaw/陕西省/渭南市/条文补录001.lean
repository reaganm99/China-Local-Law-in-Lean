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

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文
第二十五条　在传统村落保护范围内，禁止进行下列行为：
（一）擅自拆除、迁建、破坏传统建筑；
（二）在传统建筑内生产、储存、经营爆炸性、易燃性、放射性、毒害性、腐蚀性物品；
（三）拆卸传统建筑构件；
（四）设置与传统风貌不协调的标识、户外广告，建设分布式光伏；
（五）在传统建筑上刻划、涂污、张贴广告；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内，禁止进行下列行为：」
-/
def check_6bd8705c5241_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6bd8705c5241_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6bd8705c5241_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6bd8705c5241_25, and_assoc]
example : (check_6bd8705c5241_25 false false false false false false, check_6bd8705c5241_25 false false false false false true, check_6bd8705c5241_25 true false false false false false) =
    (false, true, true) := by decide

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文
第三十九条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_6bd8705c5241_39 := reached 20261001
theorem rule_6bd8705c5241_39 (d : Nat) (h : check_6bd8705c5241_39 d) (later : Nat) (le : d ≤ later) :
    check_6bd8705c5241_39 later := reached_later h le
example : ¬ check_6bd8705c5241_39 20260930 ∧ check_6bd8705c5241_39 20261001 := by
  unfold check_6bd8705c5241_39 reached
  decide

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文
第三十条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_c77e3f17aa62_30 := reached 20241101
theorem rule_c77e3f17aa62_30 (d : Nat) (h : check_c77e3f17aa62_30 d) (later : Nat) (le : d ≤ later) :
    check_c77e3f17aa62_30 later := reached_later h le
example : ¬ check_c77e3f17aa62_30 20241031 ∧ check_c77e3f17aa62_30 20241101 := by
  unfold check_c77e3f17aa62_30 reached
  decide

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文
第五十六条　违反本条例第十八条、第十九条，在核心保护区、重点保护区违法进行开发建设活动的，由市、县（市）有关行政主管部门责令停止违法行为、限期拆除、恢复原状，对单位处以五十万元以上二百万元以下罚款，对个人处以五万元以上二十万元以下罚款。
罚款区间 · 「五十万元以上二百万元以下罚款」
-/
def check_0373655375c3_56 := inBand 50000000 200000000
theorem rule_0373655375c3_56 (fen : Nat) :
    check_0373655375c3_56 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (check_0373655375c3_56 49999999, check_0373655375c3_56 50000000, check_0373655375c3_56 200000000, check_0373655375c3_56 200000001) =
    (false, true, true, false) := by decide

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文
第五十七条　违反本条例第三十五条规定，建设单位未按照规定留足生态基流，或者未设置生态基流口的，由水行政主管部门责令限期改正，逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0373655375c3_57 := inBand 1000000 5000000
theorem rule_0373655375c3_57 (fen : Nat) :
    check_0373655375c3_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0373655375c3_57 999999, check_0373655375c3_57 1000000, check_0373655375c3_57 5000000, check_0373655375c3_57 5000001) =
    (false, true, true, false) := by decide

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文
第五十八条　违反本条例第三十六条第一款规定，非法勘探矿产资源的，由市、县（市）自然资源规划行政主管部门责令停止违法行为，予以警告，可并处以一万元以上十万元以下罚款；非法开发矿产资源和开山采石的，责令停止开采，没收采出的矿产品和违法所得，根据违法情形依法可并处以违法所得百分之十以上百分之五十以下的罚款，没有违法所得的，可并处以五万元以上十万元以下罚款；拒不停止违法行为，造成矿产资源破坏的，依法吊销勘查许可证或者采矿许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0373655375c3_58 := inBand 1000000 10000000
theorem rule_0373655375c3_58 (fen : Nat) :
    check_0373655375c3_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0373655375c3_58 999999, check_0373655375c3_58 1000000, check_0373655375c3_58 10000000, check_0373655375c3_58 10000001) =
    (false, true, true, false) := by decide

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文
第六十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_0373655375c3_64 := reached 20240501
theorem rule_0373655375c3_64 (d : Nat) (h : check_0373655375c3_64 d) (later : Nat) (le : d ≤ later) :
    check_0373655375c3_64 later := reached_later h le
example : ¬ check_0373655375c3_64 20240430 ∧ check_0373655375c3_64 20240501 := by
  unfold check_0373655375c3_64 reached
  decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文
第七十条　市人民代表大会常务委员会应当在地方性法规公布后的五日内，将公布地方性法规的公告、地方性法规文本和有关资料报省人民代表大会常务委员会。
日数余量 · 「五日内」
-/
def check_c2820e8b8453_70 := remaining .day 5
theorem rule_c2820e8b8453_70 (used : Nat) :
    (∃ r : Int, check_c2820e8b8453_70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c2820e8b8453_70 .day 4, check_c2820e8b8453_70 .day 5, check_c2820e8b8453_70 .day 6, check_c2820e8b8453_70 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文
第七十一条　市人民政府应当在规章公布后三十日内报国务院、省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_c2820e8b8453_71 := remaining .day 30
theorem rule_c2820e8b8453_71 (used : Nat) :
    (∃ r : Int, check_c2820e8b8453_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c2820e8b8453_71 .day 29, check_c2820e8b8453_71 .day 30, check_c2820e8b8453_71 .day 31, check_c2820e8b8453_71 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文
第七十二条　市人民政府规章有下列情形之一的，由市人民代表大会及其常务委员会予以改变或者撤销：
（一）超越权限的；
（二）违反宪法、法律、行政法规、省地方性法规和市地方性法规规定的；
（三）违背法定程序的；
（四）市人民政府规章的规定被认为不适当，应当予以改变或者撤销的。
任一情形 · 「市人民政府规章有下列情形之一的，由市人民代表大会及其常务委员会予以改变或者撤销：」
-/
def check_c2820e8b8453_72 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c2820e8b8453_72 (x1 x2 x3 x4 : Bool) :
    check_c2820e8b8453_72 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c2820e8b8453_72, and_assoc]
example : (check_c2820e8b8453_72 false false false false, check_c2820e8b8453_72 false false false true, check_c2820e8b8453_72 true false false false) =
    (false, true, true) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第十三条　主要街道两侧和重点区域的临街建筑物、构筑物的屋顶、平台、外走廊、阳台外和窗外不得晾晒、吊挂或者堆放影响市容、危及安全的物品。违反规定的，责令限期改正；逾期未改正的，处五十元的罚款。
临街建筑物的外墙不得安装外置式烟道。临街建筑物的外墙安装的防护栏、空调外机、遮阳棚等设施，应当统一规范并保持安全、整洁。防护栏不得超出外墙立面，冷却水不得向街面排放。违反规定的，责令限期改正；逾期未改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_b8fd2ca845e3_13 := inBand 5000 20000
theorem rule_b8fd2ca845e3_13 (fen : Nat) :
    check_b8fd2ca845e3_13 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b8fd2ca845e3_13 4999, check_b8fd2ca845e3_13 5000, check_b8fd2ca845e3_13 20000, check_b8fd2ca845e3_13 20001) =
    (false, true, true, false) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第十六条　在道路上的交通、通讯、邮政、燃气、给排水、热力、电力、环境卫生等设施、标志，应当按照有关规定和规范要求设置，保持完好和整洁美观。出现污损、破旧、丢失的，维护管理单位应当及时清洗、维修、更换或者补设。施工作业完成后，应当及时清理现场。未清理现场的，责令限期改正，可以并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b8fd2ca845e3_16 := inBand 50000 200000
theorem rule_b8fd2ca845e3_16 (fen : Nat) :
    check_b8fd2ca845e3_16 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b8fd2ca845e3_16 49999, check_b8fd2ca845e3_16 50000, check_b8fd2ca845e3_16 200000, check_b8fd2ca845e3_16 200001) =
    (false, true, true, false) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第二十二条　任何单位和个人不得擅自在人行道和其他公共区域设置地桩、隔离墩等障碍物。违反规定的，责令限期改正；逾期未改正的，对个人处二百元以上二千元以下的罚款，对单位处二千元以上二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_b8fd2ca845e3_22 := inBand 20000 200000
theorem rule_b8fd2ca845e3_22 (fen : Nat) :
    check_b8fd2ca845e3_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b8fd2ca845e3_22 19999, check_b8fd2ca845e3_22 20000, check_b8fd2ca845e3_22 200000, check_b8fd2ca845e3_22 200001) =
    (false, true, true, false) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第二十五条　门头牌匾应当按照要求统一规范设置，出现污渍、破损、显示不全的，应当及时清洗、维修、更换。违反规定的，责令限期改正，逾期未改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_b8fd2ca845e3_25 := inBand 100000 500000
theorem rule_b8fd2ca845e3_25 (fen : Nat) :
    check_b8fd2ca845e3_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b8fd2ca845e3_25 99999, check_b8fd2ca845e3_25 100000, check_b8fd2ca845e3_25 500000, check_b8fd2ca845e3_25 500001) =
    (false, true, true, false) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第二十六条　街道办事处或者镇人民政府应当在街巷、居住区等适当地点，设置公共信息栏，方便公众发布信息，并负责日常管理和保洁。
招聘信息、房屋租赁、失物招领等信息广告应当张贴在指定位置，不得随意张贴。
禁止在建筑物、构筑物、路面、树木、电杆、配电箱等设施上乱张贴、乱刻画、乱涂写。违反规定的，责令行为人限期清除，并处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_b8fd2ca845e3_26 := inBand 10000 50000
theorem rule_b8fd2ca845e3_26 (fen : Nat) :
    check_b8fd2ca845e3_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b8fd2ca845e3_26 9999, check_b8fd2ca845e3_26 10000, check_b8fd2ca845e3_26 50000, check_b8fd2ca845e3_26 50001) =
    (false, true, true, false) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第二十八条　依照国家有关规定和城市市容环境卫生专业规划配套建设的公共卫生间、垃圾收集站等环境卫生设施，应当与建设项目主体工程同时设计、施工、验收、使用，所需费用纳入建设工程概算。
配套建设的环境卫生设施，其项目选址和设计方案的审查，应当有市容环境卫生行政主管部门参加并提出意见。经批准的环境卫生设施设计方案，不得随意改变。
环境卫生设施未经验收或者验收不合格的，不得投入使用。违反规定的，责令限期改正，并处工程合同价款百分之二以上百分之四以下的罚款。
未按规划配套建设环境卫生设施的，责令限期改正，可以并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b8fd2ca845e3_28 := inBand 100000 1000000
theorem rule_b8fd2ca845e3_28 (fen : Nat) :
    check_b8fd2ca845e3_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b8fd2ca845e3_28 99999, check_b8fd2ca845e3_28 100000, check_b8fd2ca845e3_28 1000000, check_b8fd2ca845e3_28 1000001) =
    (false, true, true, false) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第三十一条　禁止下列影响环境卫生的行为：
（一）乱丢瓜皮、果核、烟头、纸屑、口香糖、饮料瓶、包装袋等废弃物；
（二）随地吐痰、便溺；
（三）抛撒、焚烧纸钱冥币；
（四）临时摊点不及时清理其经营产生的废弃物；
（五）在实施城市生活垃圾分类投放的区域，乱丢废电池、荧光灯管、电子显示屏等有毒有害废弃物；
（六）乱倒垃圾、污水、粪便，乱弃动物尸体；
（七）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_b8fd2ca845e3_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b8fd2ca845e3_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b8fd2ca845e3_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b8fd2ca845e3_31, and_assoc]
example : (check_b8fd2ca845e3_31 false false false false false false false, check_b8fd2ca845e3_31 false false false false false false true, check_b8fd2ca845e3_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第三十九条　市、县（市、区）市容环境卫生行政主管部门应当建立投诉举报受理、奖励与保密制度。
市容环境卫生行政主管部门接到投诉举报后，应当在五个工作日内，将处理情况回复投诉举报人，情况紧急的二十四小时内作出回复。
工作日数余量 · 「五个工作日内」
-/
def check_b8fd2ca845e3_39 := remaining .workday 5
theorem rule_b8fd2ca845e3_39 (used : Nat) :
    (∃ r : Int, check_b8fd2ca845e3_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b8fd2ca845e3_39 .workday 4, check_b8fd2ca845e3_39 .workday 5, check_b8fd2ca845e3_39 .workday 6, check_b8fd2ca845e3_39 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第四十四条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_b8fd2ca845e3_44 := reached 20260815
theorem rule_b8fd2ca845e3_44 (d : Nat) (h : check_b8fd2ca845e3_44 d) (later : Nat) (le : d ≤ later) :
    check_b8fd2ca845e3_44 later := reached_later h le
example : ¬ check_b8fd2ca845e3_44 20260814 ∧ check_b8fd2ca845e3_44 20260815 := by
  unfold check_b8fd2ca845e3_44 reached
  decide

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文
第二十五条　禁止下列损害海绵城市设施的行为：
（一）擅自拆除、改动、占用海绵城市设施；
（二）排放或者倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（三）倾倒厨余垃圾、渣土、施工泥浆、粪便等易堵塞物；
（四）其他损害海绵城市设施的行为。
禁止行为 · 「禁止下列损害海绵城市设施的行为：」
-/
def check_8e637a517c4f_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8e637a517c4f_25 (x1 x2 x3 x4 : Bool) :
    check_8e637a517c4f_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8e637a517c4f_25, and_assoc]
example : (check_8e637a517c4f_25 false false false false, check_8e637a517c4f_25 false false false true, check_8e637a517c4f_25 true false false false) =
    (false, true, true) := by decide

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文
第三十一条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_8e637a517c4f_31 := reached 20231201
theorem rule_8e637a517c4f_31 (d : Nat) (h : check_8e637a517c4f_31 d) (later : Nat) (le : d ≤ later) :
    check_8e637a517c4f_31 later := reached_later h le
example : ¬ check_8e637a517c4f_31 20231130 ∧ check_8e637a517c4f_31 20231201 := by
  unfold check_8e637a517c4f_31 reached
  decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文
第二十条　二次供水设施运行管理单位应当每半年对供水设施清洗消毒，并委托有资质的单位对水质进行检测，保障二次供水水质符合国家规定的生活饮用水卫生标准。
水质检测结果应当在水质检测机构签发之日起7个工作日内向二次供水设施所属的住宅区或者单位公布，同时上报供水、卫生健康行政主管部门。
工作日数余量 · 「7个工作日内」
-/
def check_ce0b0a05f96d_20 := remaining .workday 7
theorem rule_ce0b0a05f96d_20 (used : Nat) :
    (∃ r : Int, check_ce0b0a05f96d_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ce0b0a05f96d_20 .workday 6, check_ce0b0a05f96d_20 .workday 7, check_ce0b0a05f96d_20 .workday 8, check_ce0b0a05f96d_20 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文
第二十四条　违反本条例第十一条规定，未经验收或者验收不合格，擅自将二次供水设施与公共供水管网连接的，由供水行政主管部门责令改正，处以五千元以上三万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_ce0b0a05f96d_24 := inBand 500000 3000000
theorem rule_ce0b0a05f96d_24 (fen : Nat) :
    check_ce0b0a05f96d_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_ce0b0a05f96d_24 499999, check_ce0b0a05f96d_24 500000, check_ce0b0a05f96d_24 3000000, check_ce0b0a05f96d_24 3000001) =
    (false, true, true, false) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文
第二十五条　违反本条例第十九条规定，危害二次供水设施安全的，由供水行政主管部门责令改正，处以二千元以上一万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
擅自改装、迁移或者拆除二次供水设施的，由供水行政主管部门责令改正，处以二千元以上二万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_ce0b0a05f96d_25 := inBand 200000 1000000
theorem rule_ce0b0a05f96d_25 (fen : Nat) :
    check_ce0b0a05f96d_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ce0b0a05f96d_25 199999, check_ce0b0a05f96d_25 200000, check_ce0b0a05f96d_25 1000000, check_ce0b0a05f96d_25 1000001) =
    (false, true, true, false) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_ce0b0a05f96d_30 := reached 20230101
theorem rule_ce0b0a05f96d_30 (d : Nat) (h : check_ce0b0a05f96d_30 d) (later : Nat) (le : d ≤ later) :
    check_ce0b0a05f96d_30 later := reached_later h le
example : ¬ check_ce0b0a05f96d_30 20221231 ∧ check_ce0b0a05f96d_30 20230101 := by
  unfold check_ce0b0a05f96d_30 reached
  decide

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文
第三十八条　违反本条例第十九条规定，生产和使用产生含挥发性有机物原辅材料和产品，未在密闭空间或者设备中进行并安装、使用污染防治设施或者未采取减少废气排放措施，由生态环境行政主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_baec4ad0fda2_38 := inBand 2000000 20000000
theorem rule_baec4ad0fda2_38 (fen : Nat) :
    check_baec4ad0fda2_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_baec4ad0fda2_38 1999999, check_baec4ad0fda2_38 2000000, check_baec4ad0fda2_38 20000000, check_baec4ad0fda2_38 20000001) =
    (false, true, true, false) := by decide

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文
第三十九条　违反本条例第二十八条第一款规定，运输煤炭、水泥、石灰、石膏、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由交通运输、城市管理执法等行政主管部门按照各自职责责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
违反本条例第二十八条第二款规定，装卸物料未采取密闭或者喷淋等方式防治扬尘污染，由生态环境行政主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_baec4ad0fda2_39 := inBand 200000 2000000
theorem rule_baec4ad0fda2_39 (fen : Nat) :
    check_baec4ad0fda2_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_baec4ad0fda2_39 199999, check_baec4ad0fda2_39 200000, check_baec4ad0fda2_39 2000000, check_baec4ad0fda2_39 2000001) =
    (false, true, true, false) := by decide

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文
第四十条　违反本条例第三十四条规定，从事服装干洗和机动车维修等服务活动，未设置异味和废气处理装置等污染防治设施并保持正常使用的，由生态环境行政主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_baec4ad0fda2_40 := inBand 200000 2000000
theorem rule_baec4ad0fda2_40 (fen : Nat) :
    check_baec4ad0fda2_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_baec4ad0fda2_40 199999, check_baec4ad0fda2_40 200000, check_baec4ad0fda2_40 2000000, check_baec4ad0fda2_40 2000001) =
    (false, true, true, false) := by decide

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文
第四十四条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_baec4ad0fda2_44 := reached 20260815
theorem rule_baec4ad0fda2_44 (d : Nat) (h : check_baec4ad0fda2_44 d) (later : Nat) (le : d ≤ later) :
    check_baec4ad0fda2_44 later := reached_later h le
example : ¬ check_baec4ad0fda2_44 20260814 ∧ check_baec4ad0fda2_44 20260815 := by
  unfold check_baec4ad0fda2_44 reached
  decide

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文
第九条　在沙苑范围内禁止下列行为：
（一）放牧；
（二）砍挖灌木、药材及其他固沙植物；
（三）擅自采沙取土；
（四）擅自围封、圈占；
（五）在地下水禁采区内取用地下水，或者限采区内新增取用地下水；
（六）倾倒固体废物、排放污水；
（七）盗伐滥伐林木；
（八）将草地、林地开垦为耕地等改变土地用途；
（九）擅自建设建筑物、构筑物等其他设施；
（十）其他破坏沙苑生态环境的行为。
禁止行为 · 「在沙苑范围内禁止下列行为：」
-/
def check_00025105e10a_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_00025105e10a_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_00025105e10a_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_00025105e10a_9, and_assoc]
example : (check_00025105e10a_9 false false false false false false false false false false, check_00025105e10a_9 false false false false false false false false false true, check_00025105e10a_9 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文
第二十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_00025105e10a_26 := reached 20250301
theorem rule_00025105e10a_26 (d : Nat) (h : check_00025105e10a_26 d) (later : Nat) (le : d ≤ later) :
    check_00025105e10a_26 later := reached_later h le
example : ¬ check_00025105e10a_26 20250228 ∧ check_00025105e10a_26 20250301 := by
  unfold check_00025105e10a_26 reached
  decide

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文
第二十一条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_f964e7431002_21 := reached 20260815
theorem rule_f964e7431002_21 (d : Nat) (h : check_f964e7431002_21 d) (later : Nat) (le : d ≤ later) :
    check_f964e7431002_21 later := reached_later h le
example : ¬ check_f964e7431002_21 20260814 ∧ check_f964e7431002_21 20260815 := by
  unfold check_f964e7431002_21 reached
  decide

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文
第三十二条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_fa2fa2b150d9_32 := reached 20260815
theorem rule_fa2fa2b150d9_32 (d : Nat) (h : check_fa2fa2b150d9_32 d) (later : Nat) (le : d ≤ later) :
    check_fa2fa2b150d9_32 later := reached_later h le
example : ¬ check_fa2fa2b150d9_32 20260814 ∧ check_fa2fa2b150d9_32 20260815 := by
  unfold check_fa2fa2b150d9_32 reached
  decide

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文
第三十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_8836b28851b8_36 := reached 20260101
theorem rule_8836b28851b8_36 (d : Nat) (h : check_8836b28851b8_36 d) (later : Nat) (le : d ≤ later) :
    check_8836b28851b8_36 later := reached_later h le
example : ¬ check_8836b28851b8_36 20251231 ∧ check_8836b28851b8_36 20260101 := by
  unfold check_8836b28851b8_36 reached
  decide

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文
第四十六条　违反本条例规定，擅自设置、移动、涂改或者损毁历史文化街区标志牌的，由韩城市住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8710586137b1_46 := inBand 1000000 5000000
theorem rule_8710586137b1_46 (fen : Nat) :
    check_8710586137b1_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8710586137b1_46 999999, check_8710586137b1_46 1000000, check_8710586137b1_46 5000000, check_8710586137b1_46 5000001) =
    (false, true, true, false) := by decide

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文
第四十八条　违反本条例规定，拆卸、转让、损毁历史建筑的构件的，由韩城市住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8710586137b1_48 := inBand 5000000 10000000
theorem rule_8710586137b1_48 (fen : Nat) :
    check_8710586137b1_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8710586137b1_48 4999999, check_8710586137b1_48 5000000, check_8710586137b1_48 10000000, check_8710586137b1_48 10000001) =
    (false, true, true, false) := by decide

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文
第五十三条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_8710586137b1_53 := reached 20251201
theorem rule_8710586137b1_53 (d : Nat) (h : check_8710586137b1_53 d) (later : Nat) (le : d ≤ later) :
    check_8710586137b1_53 later := reached_later h le
example : ¬ check_8710586137b1_53 20251130 ∧ check_8710586137b1_53 20251201 := by
  unfold check_8710586137b1_53 reached
  decide

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文
第九条　分散式饮用水水源地保护范围内，除遵守法律法规有关规定外，禁止下列行为：
（一）修建厕所、化粪池和渗水坑，利用废弃井排放污水；
（二）施用高残留、高毒农药，随意丢弃和处置农药包装物和清洗物；
（三）建造畜禽养殖设施；
（四）设立粪便、生活垃圾的收集、转运站；
（五）设立有毒有害化学物品仓库、堆栈；
（六）新建、改建、扩建排放污染物的建设项目；
（七）堆放医疗垃圾；
（八）焚烧垃圾；
（九）从事洗涤、旅游、水产养殖或者游泳、垂钓等其他可能污染饮用水水体的活动。
禁止行为 · 「分散式饮用水水源地保护范围内，除遵守法律法规有关规定外，禁止下列行为：」
-/
def check_a51a1a7c7a97_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a51a1a7c7a97_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a51a1a7c7a97_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a51a1a7c7a97_9, and_assoc]
example : (check_a51a1a7c7a97_9 false false false false false false false false false, check_a51a1a7c7a97_9 false false false false false false false false true, check_a51a1a7c7a97_9 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文
第二十一条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_a51a1a7c7a97_21 := reached 20260815
theorem rule_a51a1a7c7a97_21 (d : Nat) (h : check_a51a1a7c7a97_21 d) (later : Nat) (le : d ≤ later) :
    check_a51a1a7c7a97_21 later := reached_later h le
example : ¬ check_a51a1a7c7a97_21 20260814 ∧ check_a51a1a7c7a97_21 20260815 := by
  unfold check_a51a1a7c7a97_21 reached
  decide

end LocalLaw.Supplement
