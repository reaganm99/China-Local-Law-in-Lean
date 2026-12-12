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

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文
第十三条　固原古城遗址保护范围内禁止下列行为：
（一）在固原古城遗址和保护标志上刻划、涂污、书写；
（二）倾倒垃圾、排放污水、废气和其他污染物；
（三）存放危害文物安全的易燃、易爆、放射性、腐蚀性危险物品；
（四）采石、取土、取砖、打桩、凿孔和抽取地下水；
（五）其他影响固原古城遗址安全及环境的行为。
禁止行为 · 「固原古城遗址保护范围内禁止下列行为：」
-/
def check_0f3af937d1a9_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0f3af937d1a9_13 (x1 x2 x3 x4 x5 : Bool) :
    check_0f3af937d1a9_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0f3af937d1a9_13, and_assoc]
example : (check_0f3af937d1a9_13 false false false false false, check_0f3af937d1a9_13 false false false false true, check_0f3af937d1a9_13 true false false false false) =
    (false, true, true) := by decide

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文
第二十八条　违反本条例规定，在固原北朝隋唐墓地保护范围内取土、打井、修坟等，由原州区文物行政主管部门责令改正，恢复原状，处二百元以上一千元以下罚款；在固原北朝隋唐墓地保护范围内堆放易燃、易爆、有毒和放射性、腐蚀性危险物品，由公安机关依法进行处罚。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_0562b9d3673a_28 := inBand 20000 100000
theorem rule_0562b9d3673a_28 (fen : Nat) :
    check_0562b9d3673a_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0562b9d3673a_28 19999, check_0562b9d3673a_28 20000, check_0562b9d3673a_28 100000, check_0562b9d3673a_28 100001) =
    (false, true, true, false) := by decide

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文
第三十一条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_0562b9d3673a_31 := reached 20190101
theorem rule_0562b9d3673a_31 (d : Nat) (h : check_0562b9d3673a_31 d) (later : Nat) (le : d ≤ later) :
    check_0562b9d3673a_31 later := reached_later h le
example : ¬ check_0562b9d3673a_31 20181231 ∧ check_0562b9d3673a_31 20190101 := by
  unfold check_0562b9d3673a_31 reached
  decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文
第十二条　单位和个人不得有下列行为：
（一）私搭乱建、擅自改建、扩建或者以破墙开店等方式改变、破坏建（构）筑物；
（二）在临街建（构）筑物的阳台外、门窗外堆放、吊挂有碍城市容貌的物品；
（三）在建（构）筑物及其他设施以及树木上张贴、涂写、刻画。
禁止行为 · 「单位和个人不得有下列行为：」
-/
def check_dca5e18cc380_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dca5e18cc380_12 (x1 x2 x3 : Bool) :
    check_dca5e18cc380_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dca5e18cc380_12, and_assoc]
example : (check_dca5e18cc380_12 false false false, check_dca5e18cc380_12 false false true, check_dca5e18cc380_12 true false false) =
    (false, true, true) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文
第十九条　单位和个人不得有下列行为：
（一）擅自开挖城市道路或者占用城市道路施工作业；
（二）占用城市道路、广场等公共场所进行维修和清洗车辆；
（三）在城市道路两侧的护栏、电杆、树木、绿篱、花坛、景观小品、健身器械等处晾晒衣物或者吊挂搭放物品。
禁止行为 · 「单位和个人不得有下列行为：」
-/
def check_dca5e18cc380_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dca5e18cc380_19 (x1 x2 x3 : Bool) :
    check_dca5e18cc380_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dca5e18cc380_19, and_assoc]
example : (check_dca5e18cc380_19 false false false, check_dca5e18cc380_19 false false true, check_dca5e18cc380_19 true false false) =
    (false, true, true) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_dca5e18cc380_30 := reached 20230101
theorem rule_dca5e18cc380_30 (d : Nat) (h : check_dca5e18cc380_30 d) (later : Nat) (le : d ≤ later) :
    check_dca5e18cc380_30 later := reached_later h le
example : ¬ check_dca5e18cc380_30 20221231 ∧ check_dca5e18cc380_30 20230101 := by
  unfold check_dca5e18cc380_30 reached
  decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文
第十二条　自觉遵守公共秩序，不得有下列行为：
（一）公共场所赤膊光膀、大声喧哗，使用粗俗、侮辱性和歧视性言语，强占老、弱、病、残、孕等特殊群体专座等专用设施；
（二）开展商业庆典、装修房屋、娱乐健身等活动产生噪声污染干扰他人工作学习生活；
（三）私拉乱接水、电、气、通讯等线路，废弃通讯线缆、电线不及时清理，楼道内停放自行车、电动车，飞线充电；
（四）邻里之间侵占公共区域、挑拨邻里关系、扰乱正常生活等，家庭成员之间谩骂侮辱、威胁恐吓等；
（五）其他损害公共秩序的行为。
禁止行为 · 「自觉遵守公共秩序，不得有下列行为：」
-/
def check_17f1a77338db_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_17f1a77338db_12 (x1 x2 x3 x4 x5 : Bool) :
    check_17f1a77338db_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_17f1a77338db_12, and_assoc]
example : (check_17f1a77338db_12 false false false false false, check_17f1a77338db_12 false false false false true, check_17f1a77338db_12 true false false false false) =
    (false, true, true) := by decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文
第十三条　自觉遵守交通秩序，不得有下列行为：
（一）行人不按交通设施、标线和信号指示通行，随意横穿马路，跨越、倚坐道路隔离设施；
（二）驾驶非机动车占用机动车道，驾驶摩托车和电动自行车不戴头盔，电动车无牌上路、违法载人；
（三）驾驶机动车、非机动车不按规定礼让行人，机动车、非机动车乱停乱放，占用、阻挡专用设施；
（四）其他损害交通秩序的行为。
禁止行为 · 「自觉遵守交通秩序，不得有下列行为：」
-/
def check_17f1a77338db_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_17f1a77338db_13 (x1 x2 x3 x4 : Bool) :
    check_17f1a77338db_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_17f1a77338db_13, and_assoc]
example : (check_17f1a77338db_13 false false false false, check_17f1a77338db_13 false false false true, check_17f1a77338db_13 true false false false) =
    (false, true, true) := by decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文
第十四条　自觉遵守环境卫生秩序，不得有下列行为：
（一）随地吐痰、便溺，乱扔烟头、杂物，在禁止吸烟的区域吸烟（含电子烟），在非禁烟场所吸烟时不避开他人；
（二）随意抛撒、倾倒或者堆放生活垃圾；
（三）随意张贴、涂写广告或者乱刻乱画；
（四）其他损害环境卫生的行为。
禁止行为 · 「自觉遵守环境卫生秩序，不得有下列行为：」
-/
def check_17f1a77338db_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_17f1a77338db_14 (x1 x2 x3 x4 : Bool) :
    check_17f1a77338db_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_17f1a77338db_14, and_assoc]
example : (check_17f1a77338db_14 false false false false, check_17f1a77338db_14 false false false true, check_17f1a77338db_14 true false false false) =
    (false, true, true) := by decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文
第十五条　自觉践行社会文明风尚，不得有下列行为：
（一）网上造谣、传谣，传播恐怖、暴力、迷信、色情、低俗、虚假等不良信息，实施谩骂、恐吓等网络暴力行为；
（二）高价彩礼，人情攀比，厚葬薄养，铺张浪费，大操大办等陈规陋习，参与封建迷信和低俗活动；
（三）其他损害社会文明风尚的行为。
禁止行为 · 「自觉践行社会文明风尚，不得有下列行为：」
-/
def check_17f1a77338db_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_17f1a77338db_15 (x1 x2 x3 : Bool) :
    check_17f1a77338db_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_17f1a77338db_15, and_assoc]
example : (check_17f1a77338db_15 false false false, check_17f1a77338db_15 false false true, check_17f1a77338db_15 true false false) =
    (false, true, true) := by decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文
第二十条　违反本条例第十条第十项规定，产生生活垃圾的单位或者个人，未在指定的地点分类投放生活垃圾的，由城市管理部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款；生活垃圾收集、运输单位将已经分类投放的生活垃圾混合收集、运输的，由城市管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_17f1a77338db_20 := inBand 5000000 50000000
theorem rule_17f1a77338db_20 (fen : Nat) :
    check_17f1a77338db_20 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_17f1a77338db_20 4999999, check_17f1a77338db_20 5000000, check_17f1a77338db_20 50000000, check_17f1a77338db_20 50000001) =
    (false, true, true, false) := by decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文
第二十五条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_17f1a77338db_25 := reached 20231001
theorem rule_17f1a77338db_25 (d : Nat) (h : check_17f1a77338db_25 d) (later : Nat) (le : d ≤ later) :
    check_17f1a77338db_25 later := reached_later h le
example : ¬ check_17f1a77338db_25 20230930 ∧ check_17f1a77338db_25 20231001 := by
  unfold check_17f1a77338db_25 reached
  decide

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文
第二十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_ffc351d45fd7_25 := reached 20250101
theorem rule_ffc351d45fd7_25 (d : Nat) (h : check_ffc351d45fd7_25 d) (later : Nat) (le : d ≤ later) :
    check_ffc351d45fd7_25 later := reached_later h le
example : ¬ check_ffc351d45fd7_25 20241231 ∧ check_ffc351d45fd7_25 20250101 := by
  unfold check_ffc351d45fd7_25 reached
  decide

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文
第二十五条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_d2570a9d85b9_25 := reached 20251101
theorem rule_d2570a9d85b9_25 (d : Nat) (h : check_d2570a9d85b9_25 d) (later : Nat) (le : d ≤ later) :
    check_d2570a9d85b9_25 later := reached_later h le
example : ¬ check_d2570a9d85b9_25 20251031 ∧ check_d2570a9d85b9_25 20251101 := by
  unfold check_d2570a9d85b9_25 reached
  decide

/- 《固原市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
原文
第十三条　违反本条例规定，在限制、禁止燃放烟花爆竹时间、地点燃放烟花爆竹，或者不按燃放要求燃放的，由公安部门责令停止燃放，并处一百元以上五百元以下罚款；违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_a9c585dd134f_13 := inBand 10000 50000
theorem rule_a9c585dd134f_13 (fen : Nat) :
    check_a9c585dd134f_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_a9c585dd134f_13 9999, check_a9c585dd134f_13 10000, check_a9c585dd134f_13 50000, check_a9c585dd134f_13 50001) =
    (false, true, true, false) := by decide

/- 《固原市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
原文
第十七条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_a9c585dd134f_17 := reached 20181101
theorem rule_a9c585dd134f_17 (d : Nat) (h : check_a9c585dd134f_17 d) (later : Nat) (le : d ≤ later) :
    check_a9c585dd134f_17 later := reached_later h le
example : ¬ check_a9c585dd134f_17 20181031 ∧ check_a9c585dd134f_17 20181101 := by
  unfold check_a9c585dd134f_17 reached
  decide

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文
第二十二条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_52b903b3ab1c_22 := reached 20251001
theorem rule_52b903b3ab1c_22 (d : Nat) (h : check_52b903b3ab1c_22 d) (later : Nat) (le : d ≤ later) :
    check_52b903b3ab1c_22 later := reached_later h le
example : ¬ check_52b903b3ab1c_22 20250930 ∧ check_52b903b3ab1c_22 20251001 := by
  unfold check_52b903b3ab1c_22 reached
  decide

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文
第三十九条　违反本条例，有下列行为之一的，由县（区）人民政府文化行政主管部门责令改正，给予警告，并处二百元以上二千元以下罚款；造成红色文化遗址严重损坏的，处二千元以上二万元以下罚款：
（一）擅自改变红色文化遗址用途的；
（二）国有红色文化遗址使用人拒不履行修缮义务的；
（三）在红色文化遗址保护范围内堆放易燃、易爆、易腐蚀物品或者排放污染物的；
（四）在红色文化遗址保护范围内采石、毁林、开荒、取土、射击、狩猎、圈养的。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_131dc940e8c6_39 := inBand 20000 200000
theorem rule_131dc940e8c6_39 (fen : Nat) :
    check_131dc940e8c6_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_131dc940e8c6_39 19999, check_131dc940e8c6_39 20000, check_131dc940e8c6_39 200000, check_131dc940e8c6_39 200001) =
    (false, true, true, false) := by decide

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文
第四十条　违反本条例，有下列情形之一的，由县（区）人民政府文化行政主管部门责令改正，给予警告，并处二千元以上二万元以下罚款；造成严重后果的，处二万元以上二十万元以下罚款：
（一）损毁或者擅自迁移、拆除红色文化遗址的；
（二）擅自修缮红色文化遗址明显改变原状的；
（三）建设工程施工作业对红色文化遗址造成破坏的；
（四）擅自在红色文化遗址保护范围内采矿、爆破、钻探、挖掘、建墓的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_131dc940e8c6_40 := inBand 200000 2000000
theorem rule_131dc940e8c6_40 (fen : Nat) :
    check_131dc940e8c6_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_131dc940e8c6_40 199999, check_131dc940e8c6_40 200000, check_131dc940e8c6_40 2000000, check_131dc940e8c6_40 2000001) =
    (false, true, true, false) := by decide

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文
第四十二条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_131dc940e8c6_42 := reached 20200101
theorem rule_131dc940e8c6_42 (d : Nat) (h : check_131dc940e8c6_42 d) (later : Nat) (le : d ≤ later) :
    check_131dc940e8c6_42 later := reached_later h le
example : ¬ check_131dc940e8c6_42 20191231 ∧ check_131dc940e8c6_42 20200101 := by
  unfold check_131dc940e8c6_42 reached
  decide

end LocalLaw.Supplement
