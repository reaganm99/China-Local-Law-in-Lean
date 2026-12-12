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

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文
第三十二条　襄阳古城保护范围内禁止下列行为：
（一）损坏、擅自拆除列入保护名录的不可移动文物、建（构）筑物；
（二）破坏、擅自占用传统民居、古碑刻、古井及其他具有历史文化价值的遗址遗迹、纪念性设施；
（三）在文物、历史建筑等保护对象上乱贴、乱刻、乱画或者擅自移动、拆除其保护标志；
（四）改变历史街巷宽度、走向，擅自挖掘地下空间；
（五）砍伐、损毁古树名木；
（六）擅自改造沿街建筑外立面；
（七）生产、储存易燃易爆危险物品；
（八）违反相关规划和技术规范铺设、改造、延伸水、电、气、网络通信等管道和设施；
（九）使用高音广播喇叭或者其他发出高噪声的方法招揽生意；
（十）法律、法规禁止的其他行为。
禁止行为 · 「襄阳古城保护范围内禁止下列行为：」
-/
def check_afa446c5bbe6_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_afa446c5bbe6_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_afa446c5bbe6_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_afa446c5bbe6_32, and_assoc]
example : (check_afa446c5bbe6_32 false false false false false false false false false false, check_afa446c5bbe6_32 false false false false false false false false false true, check_afa446c5bbe6_32 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文
第三十五条　违反本条例第三十二条第九项规定，在襄阳古城保护范围内，使用高音广播喇叭或者采用其他持续反复发出高噪声的方法招揽生意的，由襄阳古城管理委员会责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经襄城区人民政府批准，责令停业。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_afa446c5bbe6_35 := inBand 500000 5000000
theorem rule_afa446c5bbe6_35 (fen : Nat) :
    check_afa446c5bbe6_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_afa446c5bbe6_35 499999, check_afa446c5bbe6_35 500000, check_afa446c5bbe6_35 5000000, check_afa446c5bbe6_35 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文
第十条　城墙及保护范围内禁止下列行为：
（一）擅自建设与城墙保护无关的建（构）筑物，从事可能影响城墙安全的爆破、钻探、挖掘等作业；
（二）占用城墙及其附属建筑从事与城墙保护无关的经营性活动；
（三）架设、安装与城墙保护无关的设备、装置；
（四）擅自在墙体上打桩、挂线、凿孔、砌浆；
（五）在城墙上取砖、取土、种植作物；
（六）在城墙和城墙保护标志上刻划、涂污、张贴及其他影响城墙环境的行为；
（七）存储易燃易爆物品等危险品及其他可能造成城墙潮湿、高温、振动等危害城墙安全的活动；
（八）法律、法规禁止的其他行为。
禁止行为 · 「城墙及保护范围内禁止下列行为：」
-/
def check_7613adcc27f1_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7613adcc27f1_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7613adcc27f1_10 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7613adcc27f1_10, and_assoc]
example : (check_7613adcc27f1_10 false false false false false false false false, check_7613adcc27f1_10 false false false false false false false true, check_7613adcc27f1_10 true false false false false false false false) =
    (false, true, true) := by decide

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文
第十九条　违反本条例第十条、第十一条规定，有下列行为之一，尚不构成犯罪的，由城墙管理机构按照下列规定处罚：
（一）占用城墙及其附属建筑从事与城墙保护无关的经营性活动的，责令限期改正，没收违法所得，并处5000元以上2万元以下罚款。
（二）在城墙上架设、安装与城墙保护无关的设备、装置，或者擅自在墙体上打桩、挂线、凿孔、砌浆，或者在城墙上取砖、取土、种植作物的，责令限期改正；逾期不改正的，由城墙管理机构拆除或者指定有能力的单位拆除，所需费用由违法者承担，并处5000元以上2万元以下罚款。
（三）在城墙和城墙保护标志上刻划、涂污、张贴的，或者在护城河内从事洗涤、排放污水、倾倒垃圾的，责令停止违法行为，给予警告；情节严重的，对单位并处2000元以上1万元以下罚款,对个人并处200元以上500元以下罚款。
（四）在城墙及其保护范围内存储易燃易爆物品等危险品及其他可能造成城墙潮湿、高温、振动等危害城墙安全的活动的，责令限期改正，给予警告；情节严重的，处2万元以上5万元以下罚款。
（五）在护城河内填河造地的，责令停止违法行为、限期恢复原状；逾期不恢复原状的，可以依法确定有能力的单位代为恢复原状，所需费用由违法者承担；造成严重后果的，对单位并处50万元以上100万元以下罚款，对个人并处5万元以上10万元以下罚款。
（六）在护城河内使用汽油、柴油为燃料的船舶开展水上活动，或者擅自种植、养殖、捕鱼的，责令停止违法行为或者恢复原状，没收违法所得，并处1000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_7613adcc27f1_19 := inBand 200000 1000000
theorem rule_7613adcc27f1_19 (fen : Nat) :
    check_7613adcc27f1_19 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7613adcc27f1_19 199999, check_7613adcc27f1_19 200000, check_7613adcc27f1_19 1000000, check_7613adcc27f1_19 1000001) =
    (false, true, true, false) := by decide

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文
第二十四条　本条例自2017年5月1日起施行。
施行日 · 「本条例自2017年5月1日起施行。」
-/
def check_7613adcc27f1_24 := reached 20170501
theorem rule_7613adcc27f1_24 (d : Nat) (h : check_7613adcc27f1_24 d) (later : Nat) (le : d ≤ later) :
    check_7613adcc27f1_24 later := reached_later h le
example : ¬ check_7613adcc27f1_24 20170430 ∧ check_7613adcc27f1_24 20170501 := by
  unfold check_7613adcc27f1_24 reached
  decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第二十二条　市人民代表大会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_4fa823215d34_22 := remaining .day 15
theorem rule_4fa823215d34_22 (used : Nat) :
    (∃ r : Int, check_4fa823215d34_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4fa823215d34_22 .day 14, check_4fa823215d34_22 .day 15, check_4fa823215d34_22 .day 16, check_4fa823215d34_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第四十六条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。常务委员会的法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。法规解释的公布适用本条例第五章有关规定。
日数余量 · 「自公布之日起三十日内」
-/
def check_4fa823215d34_46 := remaining .day 30
theorem rule_4fa823215d34_46 (used : Nat) :
    (∃ r : Int, check_4fa823215d34_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4fa823215d34_46 .day 29, check_4fa823215d34_46 .day 30, check_4fa823215d34_46 .day 31, check_4fa823215d34_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第五十五条　市人民代表大会及其常务委员会制定的地方性法规应当自公布之日起十五日内由常务委员会报省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「自公布之日起十五日内」
-/
def check_4fa823215d34_55 := remaining .day 15
theorem rule_4fa823215d34_55 (used : Nat) :
    (∃ r : Int, check_4fa823215d34_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4fa823215d34_55 .day 14, check_4fa823215d34_55 .day 15, check_4fa823215d34_55 .day 16, check_4fa823215d34_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文
第二十五条　违反本条例第十八条第二款规定，在农村随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾的，由环境卫生、农业农村主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_3b262f58a21a_25 := inBand 10000000 100000000
theorem rule_3b262f58a21a_25 (fen : Nat) :
    check_3b262f58a21a_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_3b262f58a21a_25 9999999, check_3b262f58a21a_25 10000000, check_3b262f58a21a_25 100000000, check_3b262f58a21a_25 100000001) =
    (false, true, true, false) := by decide

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文
第十七条　禁止下列破坏古山寨的行为：
（一）刻划、涂污；
（二）损毁保护标志；
（三）擅自占用；
（四）擅自架设、安装与古山寨保护无关的设施、设备；
（五）擅自拆毁、迁移；
（六）其他破坏古山寨的行为。
禁止行为 · 「禁止下列破坏古山寨的行为：」
-/
def check_16098b8f2cf0_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_16098b8f2cf0_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_16098b8f2cf0_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_16098b8f2cf0_17, and_assoc]
example : (check_16098b8f2cf0_17 false false false false false false, check_16098b8f2cf0_17 false false false false false true, check_16098b8f2cf0_17 true false false false false false) =
    (false, true, true) := by decide

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文
第二十三条　有下列情形之一的，由古山寨所在地县（市、区）人民政府文化和旅游主管部门按照以下规定处罚：
（一）违反本条例第十七条第一项规定，刻划、涂污未核定公布为不可移动文物的古山寨的，给予警告，可以并处二百元以下罚款；情节较重的，处二百元以上五百元以下罚款。
（二）违反本条例第十七条第二项规定，损毁未核定公布为不可移动文物的古山寨保护标志的，责令改正，限期恢复原状，可以并处二百元以下罚款。
（三）违反本条例第十七条第三项规定，擅自占用古山寨的，责令停止违法行为，限期恢复原状，可以并处二百元以上二千元以下罚款。
（四）违反本条例第十七条第四项规定，擅自架设、安装与未核定公布为不可移动文物的古山寨保护无关的设施、设备的，责令改正，限期恢复原状；造成严重后果的，处二千元以上二万元以下罚款。
（五）违反本条例第十七条第五项规定，擅自拆毁、迁移未核定公布为不可移动文物的古山寨的，责令改正，限期恢复原状，可以并处一千元以上一万元以下罚款；造成严重后果的，处一万元以上十万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_16098b8f2cf0_23 := inBand 20000 50000
theorem rule_16098b8f2cf0_23 (fen : Nat) :
    check_16098b8f2cf0_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_16098b8f2cf0_23 19999, check_16098b8f2cf0_23 20000, check_16098b8f2cf0_23 50000, check_16098b8f2cf0_23 50001) =
    (false, true, true, false) := by decide

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文
第二十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_16098b8f2cf0_25 := reached 20240301
theorem rule_16098b8f2cf0_25 (d : Nat) (h : check_16098b8f2cf0_25 d) (later : Nat) (le : d ≤ later) :
    check_16098b8f2cf0_25 later := reached_later h le
example : ¬ check_16098b8f2cf0_25 20240229 ∧ check_16098b8f2cf0_25 20240301 := by
  unfold check_16098b8f2cf0_25 reached
  decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第二十四条　城市管理部门应当自收到备案申请后五个工作日内，对申请备案的建筑垃圾处置方案依法作出如下处理：
（一）符合法律、法规规定的，予以备案登记，并加强跟踪监督；
（二）不符合法律、法规规定的，提出整改意见，督促报备单位依法修改后，再行报备。
工作日数余量 · 「五个工作日内」
-/
def check_98cb4917326c_24 := remaining .workday 5
theorem rule_98cb4917326c_24 (used : Nat) :
    (∃ r : Int, check_98cb4917326c_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_98cb4917326c_24 .workday 4, check_98cb4917326c_24 .workday 5, check_98cb4917326c_24 .workday 6, check_98cb4917326c_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第二十五条　产生建筑垃圾的施工单位应当遵守下列规定：
（一）设置符合相关技术规范的围挡设施；
（二）出口道路硬化处理，设置车辆冲洗、洒水降尘设备，并有效使用；
（三）拆除建筑物应当采取喷淋除尘措施，并设置立体式遮挡尘土防护设施；
（四）施工现场出入口安装视频监控设施，并接入城市管理监管平台；
（五）对工程泥浆实施浆水分离，规范收集，有条件的应当进行干化处理；
（六）建筑垃圾分类堆放，及时清运，暂时不能清运的应当采取覆盖、压实等防尘措施；
（七）法律、法规规定的其他要求。
工程竣工或者房屋拆除后，应当在二十日内将建筑垃圾清运处置完毕。
日数余量 · 「二十日内」
-/
def check_98cb4917326c_25 := remaining .day 20
theorem rule_98cb4917326c_25 (used : Nat) :
    (∃ r : Int, check_98cb4917326c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_98cb4917326c_25 .day 19, check_98cb4917326c_25 .day 20, check_98cb4917326c_25 .day 21, check_98cb4917326c_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第三十四条　违反本条例第十四条规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾或者将建筑垃圾混入生活垃圾、工业垃圾等其他固体废物投放的，由城市管理部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾或者将建筑垃圾混入生活垃圾、工业垃圾等其他固体废物投放的，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_98cb4917326c_34 := inBand 10000000 100000000
theorem rule_98cb4917326c_34 (fen : Nat) :
    check_98cb4917326c_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_98cb4917326c_34 9999999, check_98cb4917326c_34 10000000, check_98cb4917326c_34 100000000, check_98cb4917326c_34 100000001) =
    (false, true, true, false) := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第三十五条　违反本条例第二十五条第一款第二项、第四项、第五项、第六项规定，施工单位有下列情形之一的，由城市管理部门责令限期改正，处一万元以上五万元以下的罚款；拒不改正的，责令停工整治：
（一）未按照要求进行道路硬化的；
（二）未安装视频监控设施，并接入城市管理监管平台的；
（三）未对工程泥浆实施浆水分离、规范收集的；
（四）未分类堆放建筑垃圾的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_98cb4917326c_35 := inBand 1000000 5000000
theorem rule_98cb4917326c_35 (fen : Nat) :
    check_98cb4917326c_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_98cb4917326c_35 999999, check_98cb4917326c_35 1000000, check_98cb4917326c_35 5000000, check_98cb4917326c_35 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第三十七条　违反本条例第三十条规定，运输企业在运输建筑垃圾过程中有下列情形之一的，由城市管理部门按照下列规定予以处罚：
（一）未密闭运输，冒载或者沿途泄漏、遗撒建筑垃圾的，责令改正，处二千元以上二万元以下的罚款，拒不改正的，车辆不得上道路行驶；
（二）车辆带泥上路，或者未安装放大反光号牌并在车体显著位置喷涂企业名称标识的，责令改正，按照每车次处二百元的罚款；
（三）未按照规定的时间、路线行驶的，责令改正，处二千元以上二万元以下的罚款，拒不改正的，不得上道路行驶；
（四）未将建筑垃圾运送至符合规定的消纳、综合利用场所的，责令停止违法行为，限期改正，对单位处五千元以上五万元以下的罚款，对个人处五十元以上二百元以下的罚款。
任一情形 · 「违反本条例第三十条规定，运输企业在运输建筑垃圾过程中有下列情形之一的，由城市管理部门按照下列规定予以处罚：」
-/
def check_98cb4917326c_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_98cb4917326c_37 (x1 x2 x3 x4 : Bool) :
    check_98cb4917326c_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_98cb4917326c_37, and_assoc]
example : (check_98cb4917326c_37 false false false false, check_98cb4917326c_37 false false false true, check_98cb4917326c_37 true false false false) =
    (false, true, true) := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第三十八条　违反本条例第三十一条规定，有下列情形之一的，由城市管理部门责令限期改正，处以罚款：
（一）擅自关闭建筑垃圾消纳场所，或者拒绝消纳建筑垃圾的；
（二）未正常装置、使用相关设备、设施的；
（三）未保持作业场地、离场车辆清洁卫生，造成周边环境污染的；
（四）违规受纳生活垃圾、工业垃圾和其他有毒有害垃圾的。
建筑垃圾消纳场所运营单位有前款第一项、第二项、第三项情形之一的，处五千元以上五万元以下的罚款；建筑垃圾消纳场所运营单位有前款第四项情形的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_98cb4917326c_38 := inBand 500000 5000000
theorem rule_98cb4917326c_38 (fen : Nat) :
    check_98cb4917326c_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_98cb4917326c_38 499999, check_98cb4917326c_38 500000, check_98cb4917326c_38 5000000, check_98cb4917326c_38 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第三十六条　违反本条例第十五条第二款规定的，按照以下规定处罚：
（一）单位未按照规定分类投放生活垃圾的，由城市管理部门责令改正；拒不改正的，处五万元以上五十万元以下的罚款；
（二）个人未按照规定分类投放生活垃圾的，由管理责任人予以批评教育，责令改正；拒不改正的，报由城市管理部门处二十元以上二百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_c79171b821f6_36 := inBand 5000000 50000000
theorem rule_c79171b821f6_36 (fen : Nat) :
    check_c79171b821f6_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c79171b821f6_36 4999999, check_c79171b821f6_36 5000000, check_c79171b821f6_36 50000000, check_c79171b821f6_36 50000001) =
    (false, true, true, false) := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第三十七条　违反本条例第十五条第三款规定，未按照规定投放大件垃圾的，由城市管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上一千元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_c79171b821f6_37 := inBand 5000000 50000000
theorem rule_c79171b821f6_37 (fen : Nat) :
    check_c79171b821f6_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c79171b821f6_37 4999999, check_c79171b821f6_37 5000000, check_c79171b821f6_37 50000000, check_c79171b821f6_37 50000001) =
    (false, true, true, false) := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第三十九条　生活垃圾收集、运输单位违反本条例第二十二条规定的，由城市管理部门按照以下规定处罚：
（一）违反本条例第二十二条第二项规定，未按照规定的要求及时清运服务区域生活垃圾的，或者未运输至规定场所的，责令改正，可以并处五千元以上三万元以下的罚款；
（二）违反本条例第二十二条第三项规定，在运输过程中沿途丢弃、遗撒垃圾或者滴漏污水的，责令改正，并处五千元以上五万元以下的罚款；
（三）违反本条例第二十二条第四项规定，将已经分类投放的生活垃圾混装混运的，责令改正，并处一千元以上五千元以下的罚款；
（四）违反本条例第二十二条第六项规定，未及时清理作业场地，污染周边环境的，责令改正，可以并处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c79171b821f6_39 := inBand 500000 5000000
theorem rule_c79171b821f6_39 (fen : Nat) :
    check_c79171b821f6_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c79171b821f6_39 499999, check_c79171b821f6_39 500000, check_c79171b821f6_39 5000000, check_c79171b821f6_39 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第四十条　从事生活垃圾处理的单位，违反本条例第二十三条规定的，由城市管理部门按照以下规定处罚：
（一）违反本条例第二十三条第三项规定，未配备相关设备或者未按照规定处理生活垃圾处理过程中产生的废水、废气、废渣、噪声等，污染周边环境的，责令限期改正，处三万元以上十万元以下的罚款；
（二）违反本条例第二十三条第五项规定，未制定应急预案，或者未按照规定合理处理突发事件，责令限期改正，造成严重后果的，处五万元以上十万元以下的罚款；
（三）违反本条例第二十三条第六项规定，未经批准擅自停业、歇业的，责令限期改正，可以并处五万元以上十万元以下的罚款；
（四）违反本条例第二十三条第七项规定，生活垃圾填埋场停止使用未按照规定实施封场的，责令限期改正，处五万元以上十万元以下的罚款。
违反本条例第二十三条第四项规定，未按照规定安装使用监测设备，实时监测污染物排放情况，并与生态环境部门监控设备联网的，由生态环境主管部门责令改正，处五万元以上五十万元以下的罚款；拒不改正的，处五十万元以上一百万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_c79171b821f6_40 := inBand 3000000 10000000
theorem rule_c79171b821f6_40 (fen : Nat) :
    check_c79171b821f6_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_c79171b821f6_40 2999999, check_c79171b821f6_40 3000000, check_c79171b821f6_40 10000000, check_c79171b821f6_40 10000001) =
    (false, true, true, false) := by decide

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文
第三十八条　违反本条例第十二条第四项规定，午间、夜间在噪声敏感建筑物集中区域进行有噪声污染施工作业的，对施工单位按照下列规定处罚：
（一）建设工程由住房和城市更新部门责令改正，处一万元以上十万元以下罚款；拒不改正的，可以责令暂停施工；
（二）对已竣工交付使用的建筑物进行室内装修的，由城市管理部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_67eb48eeb82e_38 := inBand 1000000 10000000
theorem rule_67eb48eeb82e_38 (fen : Nat) :
    check_67eb48eeb82e_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_67eb48eeb82e_38 999999, check_67eb48eeb82e_38 1000000, check_67eb48eeb82e_38 10000000, check_67eb48eeb82e_38 10000001) =
    (false, true, true, false) := by decide

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文
第三十九条　违反本条例第十三条规定的，按照下列规定处罚：
（一）未按照规定为犬只注射预防狂犬病疫苗的，公安机关不予登记，并由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担；
（二）无证养犬的，由公安机关责令限期改正，予以警告；逾期不改正的，对单位处一千元以下罚款，对个人处二百元以上五百元以下罚款，并督促违法行为人在规定期限内补办登记手续；逾期仍不改正的，收容犬只；
（三）携犬只外出未即时清除犬粪且不听劝阻的，由城市管理部门责令改正，予以警告；拒不改正的，处五十元以上二百元以下罚款；
（四）违反本条例第十三条规定的其他不文明养犬行为，由公安机关责令改正，予以警告；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_67eb48eeb82e_39 := inBand 100000 500000
theorem rule_67eb48eeb82e_39 (fen : Nat) :
    check_67eb48eeb82e_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_67eb48eeb82e_39 99999, check_67eb48eeb82e_39 100000, check_67eb48eeb82e_39 500000, check_67eb48eeb82e_39 500001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第二十五条　饮用水水源二级保护区内除禁止第二十四条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）围垦河道和滩地；
（三）新建码头；
（四）新建集中居住区；
（五）法律、法规禁止的其他行为。
禁止行为 · 「饮用水水源二级保护区内除禁止第二十四条规定的行为外，还禁止下列行为：」
-/
def check_2abe3c5e78cf_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2abe3c5e78cf_25 (x1 x2 x3 x4 x5 : Bool) :
    check_2abe3c5e78cf_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2abe3c5e78cf_25, and_assoc]
example : (check_2abe3c5e78cf_25 false false false false false, check_2abe3c5e78cf_25 false false false false true, check_2abe3c5e78cf_25 true false false false false) =
    (false, true, true) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第三十五条　国家机关、国有企业事业单位及其工作人员在水环境保护工作中，有下列情形之一的，由有权机关依法对相关责任人员给予行政处分：
（一）环境保护和有关行政主管部门违法批准禁止性建设项目、违法作出行政许可、不履行或怠于履行法定职责的，对其主要责任人给予相应行政处分；
（二）环境保护和有关行政主管部门执法人员不履行职责，或者滥用职权、徇私舞弊、玩忽职守的，给予相应行政处分；
（三）国有企业事业单位因违反相关法律、法规受到责令停止生产建设、吊销有关证照等行政处罚的，对其主要负责人和直接责任人给予相应行政处分。
任一情形 · 「国家机关、国有企业事业单位及其工作人员在水环境保护工作中，有下列情形之一的，由有权机关依法对相关责任人员给予行政处分：」
-/
def check_2abe3c5e78cf_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2abe3c5e78cf_35 (x1 x2 x3 : Bool) :
    check_2abe3c5e78cf_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2abe3c5e78cf_35, and_assoc]
example : (check_2abe3c5e78cf_35 false false false, check_2abe3c5e78cf_35 false false true, check_2abe3c5e78cf_35 true false false) =
    (false, true, true) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第三十七条　违反本条例第十一条规定，未取得排污许可证或者未按照排污许可证规定排放水污染物的，由所在地环境保护主管部门或者综合执法部门责令停止违法行为，限期改正，处10万元以上20万元以下罚款；拒不改正的，可以按照原处罚数额按日连续处罚，或者提请市、县（市、区）人民政府责令关闭，并对排污单位主要负责人处5万元以上10万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_2abe3c5e78cf_37 := inBand 10000000 20000000
theorem rule_2abe3c5e78cf_37 (fen : Nat) :
    check_2abe3c5e78cf_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_2abe3c5e78cf_37 9999999, check_2abe3c5e78cf_37 10000000, check_2abe3c5e78cf_37 20000000, check_2abe3c5e78cf_37 20000001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第三十八条　违反本条例第十二条第二款规定，在汉江流域重点保护区内新建、扩建工业企业或者畜禽养殖场（区），设置垃圾填埋场等有毒有害物质贮存场所的，由所在地环境保护主管部门或者综合执法部门责令停止违法行为，限期拆除并恢复原状，处5万元以上10万元以下罚款；逾期不拆除并恢复原状的，可以按照原处罚数额按日连续处罚。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_2abe3c5e78cf_38 := inBand 5000000 10000000
theorem rule_2abe3c5e78cf_38 (fen : Nat) :
    check_2abe3c5e78cf_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2abe3c5e78cf_38 4999999, check_2abe3c5e78cf_38 5000000, check_2abe3c5e78cf_38 10000000, check_2abe3c5e78cf_38 10000001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第三十九条　违反本条例第十三条第一款规定，从事畜禽养殖、放牧、餐饮经营等可能污染水环境活动的，由所在地环境保护主管部门或者综合执法部门责令停止违法行为，恢复原状，没收违法所得，可以并处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_2abe3c5e78cf_39 := inBand 100000 1000000
theorem rule_2abe3c5e78cf_39 (fen : Nat) :
    check_2abe3c5e78cf_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2abe3c5e78cf_39 99999, check_2abe3c5e78cf_39 100000, check_2abe3c5e78cf_39 1000000, check_2abe3c5e78cf_39 1000001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第四十一条　违反本条例第二十条第一款规定，在禁养区内建设畜禽养殖场（区）的，由所在地环境保护主管部门或者综合执法部门责令停止违法行为，拒不停止违法行为的，处3万元以上10万元以下罚款，并提请市、县（市、区）人民政府责令拆除或者关闭；在限养区内擅自新建、扩建养殖项目的，责令停止违法行为，处1万元以上5万元以下罚款。
违反本条例第二十条第二款规定，未建设污染防治配套设施或者配套设施建设不合格的，由所在地环境保护主管部门或者综合执法部门责令限期改正，逾期不改正的，处5万元以上10万元以下罚款；排放畜禽养殖废弃物不符合国家或者地方规定的污染物排放标准或者总量控制指标的，责令限期改正，处2万元以上5万元以下罚款，逾期不改正的，按照原处罚数额按日连续处罚。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_2abe3c5e78cf_41 := inBand 3000000 10000000
theorem rule_2abe3c5e78cf_41 (fen : Nat) :
    check_2abe3c5e78cf_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2abe3c5e78cf_41 2999999, check_2abe3c5e78cf_41 3000000, check_2abe3c5e78cf_41 10000000, check_2abe3c5e78cf_41 10000001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第四十二条　违反本条例第二十二条规定，按照以下规定处罚：
（一）未按照规定设置防污设备和器材的船舶或者单壳化学品船舶、六百载重吨以上的单壳油船，进入汉江流域水域的，由所在地交通主管部门、水行政主管部门或者综合执法部门，按照职责分工责令船舶停航直至整改到位，处5000元以上2万元以下罚款。
（二）港口、码头、装卸站和船舶修造厂未按照规定配备船舶污染物、废弃物的接收与处理设施的，由所在地交通主管部门或者综合执法部门责令限期改正，处1万元以上3万元以下罚款。
（三）船舶、港口、码头、装卸站和船舶修造厂直接向汉江流域水体排放污染物、废弃物的，由所在地交通主管部门、水行政主管部门、环境保护主管部门或者综合执法部门按照职责分工责令停止违法行为，消除影响，处1万元以上5万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_2abe3c5e78cf_42 := inBand 500000 2000000
theorem rule_2abe3c5e78cf_42 (fen : Nat) :
    check_2abe3c5e78cf_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2abe3c5e78cf_42 499999, check_2abe3c5e78cf_42 500000, check_2abe3c5e78cf_42 2000000, check_2abe3c5e78cf_42 2000001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第四十三条　违反本条例第二十三条规定，按照以下规定处罚：
（一）在汉江干流、支流水上从事餐饮等污染水体经营活动的，由所在地交通主管部门、水行政主管部门或者综合执法部门按照职责分工，责令停止违法经营活动，没收违法所得，并处2万元以上5万元以下罚款。
（二）在汉江干流、支流岸边从事洗衣、洗车、丢弃废弃物等污染水体行为的，由所在地城市管理主管部门或者综合执法部门按照职责分工，责令停止违法行为，处50元以上200元以下罚款。
（三）在汉江干流、支流岸边堆放垃圾、修建厕所的，由所在地城市管理主管部门或者综合执法部门按照职责分工，责令停止违法行为，限期改正，逾期不改正的，处200元以上2000元以下罚款。在饮用水水源保护区和准保护区范围内有上述行为的，按照第四十四条第（二）项进行处罚。
（四）开展水上大型活动未采取污染防治措施的，由所在地环境保护主管部门或者综合执法部门责令改正；造成严重后果的，处5万元以上20万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_2abe3c5e78cf_43 := inBand 2000000 5000000
theorem rule_2abe3c5e78cf_43 (fen : Nat) :
    check_2abe3c5e78cf_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2abe3c5e78cf_43 1999999, check_2abe3c5e78cf_43 2000000, check_2abe3c5e78cf_43 5000000, check_2abe3c5e78cf_43 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第四十四条　违反本条例第二十四条、第二十五条、第二十六条规定，由所在地水行政主管部门、环境保护主管部门或者综合执法部门，根据职责分工责令停止违法行为，按照以下规定处罚：
（一）在饮用水水源二级保护区内，新建、改建、扩建排放污染物的建设项目，或者在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护饮用水水源无关的建设项目的，处20万元以上50万元以下罚款，并提请市、县（市、区）人民政府责令拆除或者关闭。
（二）在饮用水水源准保护区和一级、二级保护区内，堆放、倾倒、处置工业废渣、城市垃圾、医疗废弃物等固体废物的，责令清除，处5万元以上10万元以下罚款。
（三）在饮用水水源一级、二级保护区内围垦河道和滩地的，责令恢复原状，处2万元以上5万元以下罚款。
（四）在饮用水水源二级保护区内新建码头、集中居住区的，处2万元以上10万元以下罚款，并限期拆除，逾期不拆除的，指定有关单位代为拆除，拆除费用由违法建设者承担。
（五）在饮用水水源一级保护区内进行捕捞、垂钓、游泳、洗衣、洗车的，处200元以上500元以下罚款。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_2abe3c5e78cf_44 := inBand 20000000 50000000
theorem rule_2abe3c5e78cf_44 (fen : Nat) :
    check_2abe3c5e78cf_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_2abe3c5e78cf_44 19999999, check_2abe3c5e78cf_44 20000000, check_2abe3c5e78cf_44 50000000, check_2abe3c5e78cf_44 50000001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第四十五条　违反本条例第二十九条第一款规定，无证采砂、淘金，或者未按照河道采砂许可证规定的期限、范围、规模、作业方式采砂的，或者在禁采区、禁采期内采砂、淘金的，由所在地水行政主管部门或者综合执法部门责令停止违法行为，没收违法所得，并处3万元以上5万元以下罚款；造成严重后果的，处5万元以上20万元以下罚款。
违反本条例第二十九条第二款规定，采砂、轧砂、洗砂作业的废水排放不符合国家和地方规定标准的，由所在地水行政主管部门、环境保护主管部门或者综合执法部门，按照职责分工，责令停产整治，直至达标。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_2abe3c5e78cf_45 := inBand 3000000 5000000
theorem rule_2abe3c5e78cf_45 (fen : Nat) :
    check_2abe3c5e78cf_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_2abe3c5e78cf_45 2999999, check_2abe3c5e78cf_45 3000000, check_2abe3c5e78cf_45 5000000, check_2abe3c5e78cf_45 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第四十七条　本条例自2017年5月1日起施行。
施行日 · 「本条例自2017年5月1日起施行。」
-/
def check_2abe3c5e78cf_47 := reached 20170501
theorem rule_2abe3c5e78cf_47 (d : Nat) (h : check_2abe3c5e78cf_47 d) (later : Nat) (le : d ≤ later) :
    check_2abe3c5e78cf_47 later := reached_later h le
example : ¬ check_2abe3c5e78cf_47 20170430 ∧ check_2abe3c5e78cf_47 20170501 := by
  unfold check_2abe3c5e78cf_47 reached
  decide

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文
第五十条　违反本条例第十五条第二款规定，水利工程管理者未将生态用水调度纳入日常运行调度规程的，由水行政主管部门责令停止违法行为，给予警告，并处一万元以上十万元以下罚款；情节严重的，并处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_44290cc1c61a_50 := inBand 1000000 10000000
theorem rule_44290cc1c61a_50 (fen : Nat) :
    check_44290cc1c61a_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_44290cc1c61a_50 999999, check_44290cc1c61a_50 1000000, check_44290cc1c61a_50 10000000, check_44290cc1c61a_50 10000001) =
    (false, true, true, false) := by decide

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文
第五十二条　违反本条例第三十条第三款规定，在沮漳河流域生产、销售含磷洗涤用品的，由市场监督管理主管部门责令停止生产、销售，没收违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额等值以上三倍以下罚款。服务业经营者以及工业企业使用含磷洗涤用品的，由生态环境主管部门责令停止使用，给予警告，并处二千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_44290cc1c61a_52 := inBand 200000 1000000
theorem rule_44290cc1c61a_52 (fen : Nat) :
    check_44290cc1c61a_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_44290cc1c61a_52 199999, check_44290cc1c61a_52 200000, check_44290cc1c61a_52 1000000, check_44290cc1c61a_52 1000001) =
    (false, true, true, false) := by decide

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文
第三十一条　违反本条例第二十二条第一款第一项规定，损坏或者擅自占用、改动、挖掘、拆除海绵城市设施的，由住房和城市更新、城市管理或者其他有关部门按照职责分工，责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期未采取补救措施的，对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款；造成损失的，依法承担责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bc82e1c760da_31 := inBand 1000000 5000000
theorem rule_bc82e1c760da_31 (fen : Nat) :
    check_bc82e1c760da_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bc82e1c760da_31 999999, check_bc82e1c760da_31 1000000, check_bc82e1c760da_31 5000000, check_bc82e1c760da_31 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文
第三十三条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_bc82e1c760da_33 := reached 20250301
theorem rule_bc82e1c760da_33 (d : Nat) (h : check_bc82e1c760da_33 d) (later : Nat) (le : d ≤ later) :
    check_bc82e1c760da_33 later := reached_later h le
example : ¬ check_bc82e1c760da_33 20250228 ∧ check_bc82e1c760da_33 20250301 := by
  unfold check_bc82e1c760da_33 reached
  decide

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文
第二十七条　违反本条例第十四条规定，不按照规定安装、故意遮挡、污损、转借、挪用或者伪造、变造电动自行车号牌的，由公安机关处警告或者二十元以上五十元以下罚款，收缴伪造、变造的号牌。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_21b60e3b6c96_27 := inBand 2000 5000
theorem rule_21b60e3b6c96_27 (fen : Nat) :
    check_21b60e3b6c96_27 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_21b60e3b6c96_27 1999, check_21b60e3b6c96_27 2000, check_21b60e3b6c96_27 5000, check_21b60e3b6c96_27 5001) =
    (false, true, true, false) := by decide

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文
第二十九条　违反本条例第十八条第一款第一项规定，驾驶拼装的电动自行车上道路行驶的，由公安机关处警告或者五十元以上一百元以下罚款。
违反本条例第十八条第一款第二项、第三项、第四项规定，驾驶加装、改装的电动自行车上道路行驶的，由公安机关责令恢复原状，并处警告或者五十元罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_21b60e3b6c96_29 := inBand 5000 10000
theorem rule_21b60e3b6c96_29 (fen : Nat) :
    check_21b60e3b6c96_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_21b60e3b6c96_29 4999, check_21b60e3b6c96_29 5000, check_21b60e3b6c96_29 10000, check_21b60e3b6c96_29 10001) =
    (false, true, true, false) := by decide

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文
第三十七条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_21b60e3b6c96_37 := reached 20210601
theorem rule_21b60e3b6c96_37 (d : Nat) (h : check_21b60e3b6c96_37 d) (later : Nat) (le : d ≤ later) :
    check_21b60e3b6c96_37 later := reached_later h le
example : ¬ check_21b60e3b6c96_37 20210531 ∧ check_21b60e3b6c96_37 20210601 := by
  unfold check_21b60e3b6c96_37 reached
  decide

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文
第二十九条　违反本条例第十条第二款规定，擅自移动、涂改、覆盖、损坏长渠遗产标识标牌和长渠遗产徽志的，由水行政主管部门按照职责分工，责令改正，限期恢复原状；逾期不改正的，处一百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_43be02072cd9_29 := inBand 10000 50000
theorem rule_43be02072cd9_29 (fen : Nat) :
    check_43be02072cd9_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_43be02072cd9_29 9999, check_43be02072cd9_29 10000, check_43be02072cd9_29 50000, check_43be02072cd9_29 50001) =
    (false, true, true, false) := by decide

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文
第三十条　违反本条例第十一条第一款第二项、第四项规定，由水行政主管部门、生态环境主管部门或者综合执法机构，按照职责分工进行处理：
（一）擅自占用、填堵、覆盖、开挖渠道的，责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款；
（二）建设妨碍灌溉工程蓄水、输水、排水的建（构）筑物和其他设施的，责令停止违法行为，限期恢复原状或者采取补救措施；逾期不恢复原状或者采取补救措施的，依法强制执行；
（三）向长渠渠道排放城镇污水以及未综合利用的水产养殖尾水、农产品加工废水，致使其下游最近的灌溉取水点的水质不符合农田灌溉用水水质标准的，责令改正，处二万元以上二十万元以下罚款，可以责令采取限制生产、停产整治等措施；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_43be02072cd9_30 := inBand 1000000 5000000
theorem rule_43be02072cd9_30 (fen : Nat) :
    check_43be02072cd9_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_43be02072cd9_30 999999, check_43be02072cd9_30 1000000, check_43be02072cd9_30 5000000, check_43be02072cd9_30 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文
第十七条　违反本条例第十一条第四款规定，冒用非物质文化遗产代表性项目的代表性传承人或者保护单位的名义开展活动的，由文化主管部门责令改正；拒不改正的，对单位处二千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0211900403ca_17 := inBand 200000 2000000
theorem rule_0211900403ca_17 (fen : Nat) :
    check_0211900403ca_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0211900403ca_17 199999, check_0211900403ca_17 200000, check_0211900403ca_17 2000000, check_0211900403ca_17 2000001) =
    (false, true, true, false) := by decide

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文
第十九条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_0211900403ca_19 := reached 20220501
theorem rule_0211900403ca_19 (d : Nat) (h : check_0211900403ca_19 d) (later : Nat) (le : d ≤ later) :
    check_0211900403ca_19 later := reached_later h le
example : ¬ check_0211900403ca_19 20220430 ∧ check_0211900403ca_19 20220501 := by
  unfold check_0211900403ca_19 reached
  decide

end LocalLaw.Supplement
