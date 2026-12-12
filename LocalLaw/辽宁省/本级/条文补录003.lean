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

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文
第二十一条　使用计量器具不得有下列行为：
（一）破坏计量器具准确度；
（二）改变计量器具的结构和性能；
（三）弄虚作假、伪造数据；
（四）破坏计量检定印、证标记；
（五）使用超过检定周期或者经检定不合格的计量；
（六）使用国家明令淘汰或者失去应有准确度的计量器具；
（七）使用以欺骗消费者为目的计量器具。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_f7b27afeea21_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f7b27afeea21_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f7b27afeea21_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f7b27afeea21_21, and_assoc]
example : (check_f7b27afeea21_21 false false false false false false false, check_f7b27afeea21_21 false false false false false false true, check_f7b27afeea21_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文
第十一条　财政部门组成检查组实施监督检查时，应当按照下列程序进行：
（一）由财政部门符合规定条件的工作人员组成检查组，并在实施检查3日前向被监督单位或者个人送达检查通知书。财政部门认为提前通知对检查工作不利的，经财政部门负责人批准，可以在实施检查前适时送达；
（二）实施检查时，检查人员不得少于2人，并应当出示行政执法证件；对检查的内容和事项应当整理形成工作底稿，查证事项应当取得证据；
（三）制作财政检查报告，并征求被监督单位或者个人意见；
（四）被监督单位或者个人应当在收到财政检查报告之日起5日内，提出书面意见；在规定期限内没有提出书面意见的，视为无异议。
日数余量 · 「5日内」
-/
def check_3a5c9980dd4d_11 := remaining .day 5
theorem rule_3a5c9980dd4d_11 (used : Nat) :
    (∃ r : Int, check_3a5c9980dd4d_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3a5c9980dd4d_11 .day 4, check_3a5c9980dd4d_11 .day 5, check_3a5c9980dd4d_11 .day 6, check_3a5c9980dd4d_11 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文
第十四条　财政部门实施监督检查具有下列职权：
（一）要求被监督单位或者个人报送与财政监督事项有关的资料；
（二）查阅被监督单位或者个人的会计凭证、账簿、报表以及与财政、财务收支有关的其他资料；
（三）检查被监督单位与财政、财务收支有关的资产；
（四）向有关单位和个人调查、询问、取证。
对可能灭失或者以后难以取得的涉嫌违法的资料、资产等证据，经财政部门负责人批准，可以先行登记保存，并在7日内作出处理决定。
日数余量 · 「7日内」
-/
def check_3a5c9980dd4d_14 := remaining .day 7
theorem rule_3a5c9980dd4d_14 (used : Nat) :
    (∃ r : Int, check_3a5c9980dd4d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_3a5c9980dd4d_14 .day 6, check_3a5c9980dd4d_14 .day 7, check_3a5c9980dd4d_14 .day 8, check_3a5c9980dd4d_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文
第十一条　货运源头单位不得有下列行为：
（一）为未取得从业资格证的人员驾驶的货运车辆装载货物；
（二）为超限超载的货运车辆提供虚假装载证明；
（三）放行超限超载货运车辆；
（四）为无号牌或者无车辆行驶证、营运证的货运车辆装载货物。
禁止行为 · 「货运源头单位不得有下列行为：」
-/
def check_1d06e046d1dc_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1d06e046d1dc_11 (x1 x2 x3 x4 : Bool) :
    check_1d06e046d1dc_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1d06e046d1dc_11, and_assoc]
example : (check_1d06e046d1dc_11 false false false false, check_1d06e046d1dc_11 false false false true, check_1d06e046d1dc_11 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文
第三十一条　违反本条例规定，货运源头单位有下列行为之一的，由道路运输管理机构责令限期改正，并按照下列规定予以处罚：
（一）为未取得从业资格证的人员驾驶的货运车辆装载货物的，每辆次处一千元罚款；
（二）为超限超载的货运车辆提供虚假装载证明的，每辆次处一千元罚款；
（三）放行超限超载货运车辆的，处一万元罚款；
（四）为无号牌或者无车辆行驶证、营运证的货运车辆装载货物的，处一万元罚款。
任一情形 · 「违反本条例规定，货运源头单位有下列行为之一的，由道路运输管理机构责令限期改正，并按照下列规定予以处罚：」
-/
def check_1d06e046d1dc_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1d06e046d1dc_31 (x1 x2 x3 x4 : Bool) :
    check_1d06e046d1dc_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1d06e046d1dc_31, and_assoc]
example : (check_1d06e046d1dc_31 false false false false, check_1d06e046d1dc_31 false false false true, check_1d06e046d1dc_31 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文
第三十二条　违反本条例规定，货运车辆有下列行为之一的，由公路管理机构强制拖离或者扣留车辆，并按照下列规定予以处罚：
（一）采取短途驳载等方式逃避检测的，处一万元罚款；
（二）故意堵塞公路或者检测站点通道、强行通过治理超限超载检测站点扰乱检测秩序的，处二万元罚款。
任一情形 · 「违反本条例规定，货运车辆有下列行为之一的，由公路管理机构强制拖离或者扣留车辆，并按照下列规定予以处罚：」
-/
def check_1d06e046d1dc_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1d06e046d1dc_32 (x1 x2 : Bool) :
    check_1d06e046d1dc_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1d06e046d1dc_32]
example : (check_1d06e046d1dc_32 false false, check_1d06e046d1dc_32 false true, check_1d06e046d1dc_32 true false) =
    (false, true, true) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文
第十三条　在界江从事水文测量活动的人员，应当到移民管理机构申领水文作业证。
在界江从事随船作业的人员，应当到移民管理机构申领界江航行船舶船员证。证件有效期内变更信息的人员，应当在三日内到发证机关办理变更手续。任何单位或者个人不得骗取、伪造、变造、买卖、出租或者出借界江航行船舶船员证。
在界江从事水文作业人员、随船作业人员应当持有相应的水文作业证、界江航行船舶船员证。
日数余量 · 「三日内」
-/
def check_3f707828146f_13 := remaining .day 3
theorem rule_3f707828146f_13 (used : Nat) :
    (∃ r : Int, check_3f707828146f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3f707828146f_13 .day 2, check_3f707828146f_13 .day 3, check_3f707828146f_13 .day 4, check_3f707828146f_13 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文
第二十三条　违反本条例规定，从事下列活动的，责令改正，对个人处警告或者一千元以上五千元以下罚款，对单位处五千元以上二万元以下罚款，有违法所得的，没收违法所得。
（一）攀爬、翻（穿）越铁丝网、铁栅栏、拦阻桩、水上拦阻等边境拦阻设施；
（二）在国境桥梁和电站大坝上下游各一百米水域内捕鱼、游泳、滑冰；
（三）破坏界江上排筏。
组织前款规定活动的，责令改正，处一万元以上三万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3f707828146f_23 := inBand 100000 500000
theorem rule_3f707828146f_23 (fen : Nat) :
    check_3f707828146f_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3f707828146f_23 99999, check_3f707828146f_23 100000, check_3f707828146f_23 500000, check_3f707828146f_23 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文
第二十四条　违反本条例规定，变卖、藏匿、使役、宰杀或者以其他非法方式处置越界进入我国境内的邻国牲畜家禽的，责令改正，对个人处警告或者一千元以上五千元以下罚款，对单位处五千元以上二万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3f707828146f_24 := inBand 100000 500000
theorem rule_3f707828146f_24 (fen : Nat) :
    check_3f707828146f_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3f707828146f_24 99999, check_3f707828146f_24 100000, check_3f707828146f_24 500000, check_3f707828146f_24 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文
第二十五条　经批准从事本条例第十条第一款规定活动的，在实施活动十日前，未将活动期限、从业人员信息等情况报告所在地移民管理机构的，责令改正；情节严重的，对个人处二千元以上一万元以下罚款，对单位处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3f707828146f_25 := inBand 200000 1000000
theorem rule_3f707828146f_25 (fen : Nat) :
    check_3f707828146f_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3f707828146f_25 199999, check_3f707828146f_25 200000, check_3f707828146f_25 1000000, check_3f707828146f_25 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文
第二十六条　违反本条例规定，有下列行为之一的，责令改正，对个人处警告或者一千元以上五千元以下罚款，对单位处五千元以上二万元以下罚款，有违法所得的，没收违法所得：
（一）在界江中从事水文作业人员，未持有水文作业证；
（二）骗取、伪造、变造、买卖、出租或者出借界江航行船舶船员证；
（三）随船作业人员未按照规定办理、持有、变更界江航行船舶船员证。
有前款第二项行为的，没收或者吊销界江航行船舶船员证；有前款第三项行为，情节严重的，暂扣界江航行船舶船员证一年以下。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3f707828146f_26 := inBand 100000 500000
theorem rule_3f707828146f_26 (fen : Nat) :
    check_3f707828146f_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3f707828146f_26 99999, check_3f707828146f_26 100000, check_3f707828146f_26 500000, check_3f707828146f_26 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文
第三十三条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_3f707828146f_33 := reached 20260601
theorem rule_3f707828146f_33 (d : Nat) (h : check_3f707828146f_33 d) (later : Nat) (le : d ≤ later) :
    check_3f707828146f_33 later := reached_later h le
example : ¬ check_3f707828146f_33 20260531 ∧ check_3f707828146f_33 20260601 := by
  unfold check_3f707828146f_33 reached
  decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第八条　行人有下列情形之一，经教育不改的，处5元罚款：
（一）不在人行道内行走，或者在无人行道路段不靠路边行走的；
（二）倚坐道路隔离设施的；
（三）在设有行人过街设施或者施划人行横道的路段横过机动车道时，不在行人过街设施或者人行横道内通过的。
任一情形 · 「行人有下列情形之一，经教育不改的，处5元罚款：」
-/
def check_f9cae2df8ec3_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9cae2df8ec3_8 (x1 x2 x3 : Bool) :
    check_f9cae2df8ec3_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9cae2df8ec3_8, and_assoc]
example : (check_f9cae2df8ec3_8 false false false, check_f9cae2df8ec3_8 false false true, check_f9cae2df8ec3_8 true false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第九条　行人有下列情形之一的，处10元罚款：
（一）通过有交通信号灯的人行横道，不按交通信号灯指示通行的；
（二）在道路上使用滑板、旱冰鞋等滑行工具的。
任一情形 · 「行人有下列情形之一的，处10元罚款：」
-/
def check_f9cae2df8ec3_9 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f9cae2df8ec3_9 (x1 x2 : Bool) :
    check_f9cae2df8ec3_9 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f9cae2df8ec3_9]
example : (check_f9cae2df8ec3_9 false false, check_f9cae2df8ec3_9 false true, check_f9cae2df8ec3_9 true false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十条　行人有下列情形之一的，处30元罚款：
（一）跨越道路隔离设施的；
（二）进入高速公路的；
（三）有扒车、追车、强行拦车、抛物击车等妨碍道路交通安全行为的；
（四）在车行道内坐卧、停留、嬉闹以及有擅自销售或者发放物品等影响交通安全行为的；
（五）不服从交通警察指挥的。
任一情形 · 「行人有下列情形之一的，处30元罚款：」
-/
def check_f9cae2df8ec3_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f9cae2df8ec3_10 (x1 x2 x3 x4 x5 : Bool) :
    check_f9cae2df8ec3_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f9cae2df8ec3_10, and_assoc]
example : (check_f9cae2df8ec3_10 false false false false false, check_f9cae2df8ec3_10 false false false false true, check_f9cae2df8ec3_10 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十二条　机动车乘车人有下列情形之一的，处10元罚款：
（一）在机动车道上从机动车左侧上下车的；
（二）在机动车行驶中，将身体任何部分伸出车外或者跳车的；
（三）机动车在高速公路上发生故障后，乘车人未迅速转移到右侧路肩上或者应急车道内的。
任一情形 · 「机动车乘车人有下列情形之一的，处10元罚款：」
-/
def check_f9cae2df8ec3_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9cae2df8ec3_12 (x1 x2 x3 : Bool) :
    check_f9cae2df8ec3_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9cae2df8ec3_12, and_assoc]
example : (check_f9cae2df8ec3_12 false false false, check_f9cae2df8ec3_12 false false true, check_f9cae2df8ec3_12 true false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十三条　机动车乘车人有下列情形之一的，处20元罚款：
（一）在机动车道上拦乘机动车的；
（二）开关车门妨碍其他车辆和行人通行的；
（三）在机动车行驶中，不按国务院公安部门规定使用安全带的。
任一情形 · 「机动车乘车人有下列情形之一的，处20元罚款：」
-/
def check_f9cae2df8ec3_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9cae2df8ec3_13 (x1 x2 x3 : Bool) :
    check_f9cae2df8ec3_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9cae2df8ec3_13, and_assoc]
example : (check_f9cae2df8ec3_13 false false false, check_f9cae2df8ec3_13 false false true, check_f9cae2df8ec3_13 true false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十四条　机动车乘车人有下列情形之一的，处50元罚款：
（一）携带易燃易爆等危险物品的；
（二）机动车行驶中，有影响驾驶人安全驾驶行为的；
（三）向车外抛洒物品的。
任一情形 · 「机动车乘车人有下列情形之一的，处50元罚款：」
-/
def check_f9cae2df8ec3_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9cae2df8ec3_14 (x1 x2 x3 : Bool) :
    check_f9cae2df8ec3_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9cae2df8ec3_14, and_assoc]
example : (check_f9cae2df8ec3_14 false false false, check_f9cae2df8ec3_14 false false true, check_f9cae2df8ec3_14 true false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十五条　驾驶非机动车通过交叉路口时，有下列情形之一的，处10元罚款：
（一）转弯时未让直行的车辆、行人优先通行的；
（二）向左转弯时，未靠路口中心点右侧转弯的；
（三）在交通标志、交通标线指示一方优先通行的道路上，未让优先一方先行的；
（四）在没有交通标志、交通标线控制的路口，未让右方道路的来车先行的；
（五）相对方向行驶的右转弯的非机动车未让左转弯的车辆先行的。
任一情形 · 「驾驶非机动车通过交叉路口时，有下列情形之一的，处10元罚款：」
-/
def check_f9cae2df8ec3_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f9cae2df8ec3_15 (x1 x2 x3 x4 x5 : Bool) :
    check_f9cae2df8ec3_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f9cae2df8ec3_15, and_assoc]
example : (check_f9cae2df8ec3_15 false false false false false, check_f9cae2df8ec3_15 false false false false true, check_f9cae2df8ec3_15 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十六条　驾驶非机动车有下列情形之一的，处10元罚款：
（一）驾驶自行车、电动自行车、三轮车在路段上横过机动车道时，不下车推行的；
（二）驾驶自行车、电动自行车、三轮车在有人行横道或者过街设施的路段横过道路时，不按规定从人行横道或者过街设施通过的；
（三）在道路上学习驾驶非机动车的；
（四）违反省人民政府制定的自行车载人规定的；
（五）停放时妨碍其他车辆和行人通行的。
任一情形 · 「驾驶非机动车有下列情形之一的，处10元罚款：」
-/
def check_f9cae2df8ec3_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f9cae2df8ec3_16 (x1 x2 x3 x4 x5 : Bool) :
    check_f9cae2df8ec3_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f9cae2df8ec3_16, and_assoc]
example : (check_f9cae2df8ec3_16 false false false false false, check_f9cae2df8ec3_16 false false false false true, check_f9cae2df8ec3_16 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十七条　驾驶非机动车有下列情形之一的，处20元罚款：
（一）逆向行驶的；
（二）在没有非机动车道的道路上，不靠车行道右侧行驶的；
（三）驾驶非机动车时双手离把的；
（四）在道路上骑独轮自行车或者两人以上骑行的自行车的；
（五）非下肢残疾驾驶残疾人机动轮椅车的。
任一情形 · 「驾驶非机动车有下列情形之一的，处20元罚款：」
-/
def check_f9cae2df8ec3_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f9cae2df8ec3_17 (x1 x2 x3 x4 x5 : Bool) :
    check_f9cae2df8ec3_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f9cae2df8ec3_17, and_assoc]
example : (check_f9cae2df8ec3_17 false false false false false, check_f9cae2df8ec3_17 false false false false true, check_f9cae2df8ec3_17 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十八条　驾驶非机动车有下列情形之一的，处30元罚款：
（一）不在规定车道内行驶的；
（二）牵引、攀扶车辆或者被其他车辆牵引的；
（三）扶身并行、互相追逐或者曲折竞驶的；
（四）自行车、三轮车加装动力装置的；
（五）载物的高度、宽度、长度超过规定的。
任一情形 · 「驾驶非机动车有下列情形之一的，处30元罚款：」
-/
def check_f9cae2df8ec3_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f9cae2df8ec3_18 (x1 x2 x3 x4 x5 : Bool) :
    check_f9cae2df8ec3_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f9cae2df8ec3_18, and_assoc]
example : (check_f9cae2df8ec3_18 false false false false false, check_f9cae2df8ec3_18 false false false false true, check_f9cae2df8ec3_18 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第十九条　驾驶非机动车有下列情形之一的，处50元罚款：
（一）醉酒驾驶的；
（二）驾驶残疾人机动轮椅车、电动自行车，时速超过15公里的；
（三）不避让盲人的；
（四）驶入高速公路的；
（五）通过有交通信号灯控制的交叉路口，遇有停止信号时，没有停止的；
（六）不服从交通警察指挥的。
任一情形 · 「驾驶非机动车有下列情形之一的，处50元罚款：」
-/
def check_f9cae2df8ec3_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f9cae2df8ec3_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f9cae2df8ec3_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f9cae2df8ec3_19, and_assoc]
example : (check_f9cae2df8ec3_19 false false false false false false, check_f9cae2df8ec3_19 false false false false false true, check_f9cae2df8ec3_19 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二十条　驾驭畜力车有下列情形之一的，处50元罚款：
（一）畜力车并行或者驾驭人离开车辆的；
（二）在繁华路段、交叉路口、铁路道口、人行横道、急弯路、宽度不足4米的窄路或者窄桥、陡坡、隧道或者容易发生危险的路段超车，或者驾驭两轮畜力车不下车牵引牲畜的；
（三）使用未经驯服的牲畜驾车或者随车幼畜未有效拴系的；
（四）停放时未拉紧车闸并拴牢牲畜的。
任一情形 · 「驾驭畜力车有下列情形之一的，处50元罚款：」
-/
def check_f9cae2df8ec3_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f9cae2df8ec3_20 (x1 x2 x3 x4 : Bool) :
    check_f9cae2df8ec3_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f9cae2df8ec3_20, and_assoc]
example : (check_f9cae2df8ec3_20 false false false false, check_f9cae2df8ec3_20 false false false true, check_f9cae2df8ec3_20 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二十三条　驾驶机动车有下列情形之一的，处20元罚款：
（一）在车门、车厢未关好时行车的；
（二）在单位院内、居民居住区内，未低速行驶或者不避让行人的；
（三）机动车行驶时未按国务院公安部门的规定使用安全带的；
（四）驾驶摩托车未按规定戴安全头盔的；
（五）载乘不按规定戴安全头盔或者不正向骑坐摩托车的乘车人的。
任一情形 · 「驾驶机动车有下列情形之一的，处20元罚款：」
-/
def check_f9cae2df8ec3_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f9cae2df8ec3_23 (x1 x2 x3 x4 x5 : Bool) :
    check_f9cae2df8ec3_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f9cae2df8ec3_23, and_assoc]
example : (check_f9cae2df8ec3_23 false false false false false, check_f9cae2df8ec3_23 false false false false true, check_f9cae2df8ec3_23 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二十四条　驾驶机动车有下列情形之一的，处50元罚款：
（一）转弯时妨碍直行车辆、行人按交通信号通行的；
（二）驾驶轻便摩托车载人，或者驾驶摩托车时后座乘坐未满12周岁的未成年人的；
（三）违反规定牵引挂车、故障机动车的；
（四）在驾驶室的前后窗范围内悬挂、放置严重妨碍驾驶人视线的物品的；
（五）行车中有拨打接听手持电话、观看电视等妨碍安全驾驶行为的；
（六）向道路上抛撒物品的；
（七）驾驶摩托车手离车把或者在车把上悬挂物品的；
（八）在禁止鸣喇叭的区域或者路段鸣喇叭的；
（九）未随车携带驾驶证、行驶证或者驾驶证、行驶证丢失、损毁的。
任一情形 · 「驾驶机动车有下列情形之一的，处50元罚款：」
-/
def check_f9cae2df8ec3_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f9cae2df8ec3_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f9cae2df8ec3_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f9cae2df8ec3_24, and_assoc]
example : (check_f9cae2df8ec3_24 false false false false false false false false false, check_f9cae2df8ec3_24 false false false false false false false false true, check_f9cae2df8ec3_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二十六条　驾驶机动车有下列情形之一的，处150元罚款：
（一）不按规定超车、会车、掉头、倒车的；
（二）行经渡口、铁路道口不按规定通行的；
（三）在交叉路口、环形路口不按规定通行的；
（四）载物行驶时遗洒、飘散载运物的；
（五）载物的高度、宽度、长度超过规定的；
（六）机动车在道路上发生故障，能够移动而未移到不妨碍交通的地方停放的，或者不按规定采取持续开启危险报警闪光灯和在规定距离设置警告标志等措施的；
（七）被牵引挂车的灯光信号、制动、连接、安全防护等装置不符合国家标准的；
（八）下陡坡时将发动机熄火或者空档滑行的；
（九）公路营运的载客汽车、重型载货汽车、半挂牵引车，未按国家安装期限的规定安装、使用符合国家标准的行驶记录仪的。
任一情形 · 「驾驶机动车有下列情形之一的，处150元罚款：」
-/
def check_f9cae2df8ec3_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f9cae2df8ec3_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f9cae2df8ec3_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f9cae2df8ec3_26, and_assoc]
example : (check_f9cae2df8ec3_26 false false false false false false false false false, check_f9cae2df8ec3_26 false false false false false false false false true, check_f9cae2df8ec3_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二十七条　驾驶机动车有下列情形之一的，处200元罚款：
（一）逆向行驶的；
（二）不按交通信号指示通行的；
（三）不按交通警察指挥通行的；
（四）超越同车道前方执行紧急任务的警车、消防车、救护车、工程救险车的；
（五）行经人行横道时，未减速或者停车避让行人通过横道的；
（六）运载超限的不可解体的物品，不按公安机关交通管理部门指定的时间、路线、速度行驶，或者未悬挂明显标志，影响交通安全的；
（七）未经批准运载危险物品，或者运载危险物品时未悬挂警示标志并采取必要的安全措施，或者不按指定的时间、路线、速度行驶的；
（八）不避让正在执行紧急任务的警车、消防车、救护车、工程救险车或者正在作业的道路养护车、工程作业车的；
（九）警车、消防车、救护车、工程救险车不按规定使用警报器、标志灯具的；
（十）不避让盲人的；
（十一）未悬挂或者未按规定安装机动车号牌，以及重型、中型载货汽车及其挂车和拖拉机及其挂车未喷涂放大的牌号的；
（十二）未保持机动车牌号完整或者故意遮挡、污损机动车号牌的。
任一情形 · 「驾驶机动车有下列情形之一的，处200元罚款：」
-/
def check_f9cae2df8ec3_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_f9cae2df8ec3_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_f9cae2df8ec3_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_f9cae2df8ec3_27, and_assoc]
example : (check_f9cae2df8ec3_27 false false false false false false false false false false false false, check_f9cae2df8ec3_27 false false false false false false false false false false false true, check_f9cae2df8ec3_27 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二十八条　驾驶机动车在高速公路上行驶，有下列情形之一的，处100元罚款：
（一）违反规定拖曳、牵引故障车、肇事车的；
（二）正常情况下驾车，以低于规定最低时速行驶的；
（三）未按规定与前车保持安全距离的；
（四）骑、轧车行道分界线或者在路肩上行驶的；
（五）非紧急情况下在应急车道行驶或者停车的；
（六）通过施工作业路段时，未按规定减速行驶的。
任一情形 · 「驾驶机动车在高速公路上行驶，有下列情形之一的，处100元罚款：」
-/
def check_f9cae2df8ec3_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f9cae2df8ec3_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f9cae2df8ec3_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f9cae2df8ec3_28, and_assoc]
example : (check_f9cae2df8ec3_28 false false false false false false, check_f9cae2df8ec3_28 false false false false false true, check_f9cae2df8ec3_28 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二十九条　驾驶机动车在高速公路上行驶，有下列情形之一的，处200元罚款：
（一）禁入高速公路的机动车驶入高速公路的；
（二）从匝道驶入或者驶离高速公路时，不按规定使用转向灯，或者从匝道驶入高速公路时，妨碍已在高速公路内的机动车正常行驶的；
（三）遇有雾、雨、雪、沙尘、冰雹等低能见度气象条件时，不按规定行驶的；
（四）倒车、逆行、穿越中央分隔带掉头或者在车道内停车的；
（五）在匝道、加速车道或者减速车道上超车的；
（六）进行试车或者学习驾驶机动车的。
任一情形 · 「驾驶机动车在高速公路上行驶，有下列情形之一的，处200元罚款：」
-/
def check_f9cae2df8ec3_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f9cae2df8ec3_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f9cae2df8ec3_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f9cae2df8ec3_29, and_assoc]
example : (check_f9cae2df8ec3_29 false false false false false false, check_f9cae2df8ec3_29 false false false false false true, check_f9cae2df8ec3_29 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文
第四十六条　违反本条例规定，有下列情形之一的，由交通运输主管部门责令停止经营，并处罚款；构成犯罪的，依法追究刑事责任：
（一）未取得道路运输经营许可，擅自从事道路普通货物运输经营，违法所得超过1万元的，没收违法所得，处违法所得1倍以上5倍以下的罚款；没有违法所得或者违法所得不足1万元的，处3000元以上1万元以下的罚款，情节严重的，处1万元以上5万元以下的罚款；
（二）未取得道路运输经营许可，擅自从事道路客运经营，违法所得超过2万元的，没收违法所得，处违法所得2倍以上10倍以下的罚款；没有违法所得或者违法所得不足2万元的，处1万元以上10万元以下的罚款；
（三）未取得道路运输经营许可，擅自从事道路危险货物运输经营，违法所得超过2万元的，没收违法所得，处违法所得2倍以上10倍以下的罚款；没有违法所得或者违法所得不足2万元的，处3万元以上10万元以下的罚款。
违反本条例规定，使用货车从事客运的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》的有关规定进行处罚。
罚款区间 · 「3000元以上1万元以下的罚款」
-/
def check_6d5bdf5144eb_46 := inBand 300000 1000000
theorem rule_6d5bdf5144eb_46 (fen : Nat) :
    check_6d5bdf5144eb_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_6d5bdf5144eb_46 299999, check_6d5bdf5144eb_46 300000, check_6d5bdf5144eb_46 1000000, check_6d5bdf5144eb_46 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文
第四十八条　违反本条例规定，有下列行为之一的，由交通运输主管部门按照下列规定予以处罚：
（一）客运班车不按照核定的线路、班次、站点、时间和营运方式营运，擅自终止客运线路以及欺行霸市、干扰他人合法经营的，责令改正，处1000元以上2000元以下的罚款；情节严重的，由原许可机关吊销道路运输经营许可证；
（二）中途无故更换车辆、甩客、绕行揽客或者将旅客移交他人运送的，责令改正，处1000元以上2000元以下的罚款；情节严重的，由原许可机关吊销道路运输经营许可证；
（三）客运站接纳无证经营的车辆进站场经营的，责令改正，处1万元以上3万元以下的罚款；货运站接纳无证经营的车辆进站场经营的，责令改正，处3000元以上3万元以下的罚款；
（四）使用不符合国家标准的车辆、未经检验检测或者检验检测不合格的车辆从事道路运输的，责令改正，处1000元以上5000元以下的罚款；
（五）不按照规定签发维修合格证的，责令改正；有违法所得的，没收违法所得，处违法所得2倍以上10倍以下的罚款；没有违法所得或者违法所得不足3000元的，处5000元以上2万元以下的罚款；情节严重的，责令停业整顿；构成犯罪的，依法追究刑事责任；
（六）承修报废车辆，利用假劣配件维修车辆或者擅自改装机动车的，责令改正；有违法所得的，没收违法所得，处违法所得2倍以上10倍以下的罚款；没有违法所得或者违法所得不足1万元的，处2万元以上5万元以下的罚款，没收假冒伪劣配件及报废车辆；情节严重的，责令停业整顿；构成犯罪的，依法追究刑事责任。
任一情形 · 「违反本条例规定，有下列行为之一的，由交通运输主管部门按照下列规定予以处罚：」
-/
def check_6d5bdf5144eb_48 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6d5bdf5144eb_48 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6d5bdf5144eb_48 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6d5bdf5144eb_48, and_assoc]
example : (check_6d5bdf5144eb_48 false false false false false false, check_6d5bdf5144eb_48 false false false false false true, check_6d5bdf5144eb_48 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文
第四十九条　对违反本条例规定不能当场处理的行为，交通运输主管部门可暂扣有关营运证件，签发待理证作为其继续营运的凭证。
对拒不接受检查以及有本条例第四十六条行为的，交通运输主管部门可暂扣其车辆、设备、工具，并出具由省交通运输主管部门统一制发的暂扣凭证。被暂扣的车辆属报废车辆的，由交通运输主管部门移交有关部门处理。
违法当事人应当在车辆、设备、工具被暂扣之日起7日内到指定地点接受处理。逾期不接受处理的，交通运输主管部门可依法作出处罚决定，并将处罚决定书送达违法当事人。违法当事人无正当理由逾期不履行处罚决定的，交通运输主管部门可申请人民法院强制执行。
交通运输主管部门及其管理人员违反规定暂扣车辆、设备、工具造成当事人经济损失的，应当依法予以赔偿。
日数余量 · 「7日内」
-/
def check_6d5bdf5144eb_49 := remaining .day 7
theorem rule_6d5bdf5144eb_49 (used : Nat) :
    (∃ r : Int, check_6d5bdf5144eb_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6d5bdf5144eb_49 .day 6, check_6d5bdf5144eb_49 .day 7, check_6d5bdf5144eb_49 .day 8, check_6d5bdf5144eb_49 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第十五条　新建的企业、事业单位办公楼或者居民住宅，应当由单位或者住宅小区管理单位到当地邮政企业或者分支机构办理邮件投递登记手续；单位更改名称、收件人变更地址，应当事先通知当地邮政企业或者分支机构，也可以办理邮件改寄新址手续。邮政企业应当公布登记地点和电话号码。
具备下列条件的，邮政企业应当自用户办理通邮手续之日起七日内实现通邮：
（一）有地名管理部门统一编制的门牌号码；
（二）有确定的用户名称和固定地址；
（三）已设置接收邮件的信报箱或者接收邮件的场所；
（四）具备邮政车辆和邮政从业人员的通行条件；
（五）按规定需要办理中外文名称登记的，已办妥手续。
日数余量 · 「自用户办理通邮手续之日起七日内」
-/
def check_d654b16c1caf_15 := remaining .day 7
theorem rule_d654b16c1caf_15 (used : Nat) :
    (∃ r : Int, check_d654b16c1caf_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d654b16c1caf_15 .day 6, check_d654b16c1caf_15 .day 7, check_d654b16c1caf_15 .day 8, check_d654b16c1caf_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第十七条　邮政企业及其从业人员在提供邮政服务时，不得有下列行为：
（一）故意延误投递邮件；
（二）冒领、私自开拆、隐匿、毁弃邮件或者非法检查他人邮件；
（三）限定用户支付信件、印刷品和包裹等邮件资费的方式；
（四）限定或者指定用户使用高资费业务或者搭售其他商品；
（五）从事邮政法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员在提供邮政服务时，不得有下列行为：」
-/
def check_d654b16c1caf_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d654b16c1caf_17 (x1 x2 x3 x4 x5 : Bool) :
    check_d654b16c1caf_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d654b16c1caf_17, and_assoc]
example : (check_d654b16c1caf_17 false false false false false, check_d654b16c1caf_17 false false false false true, check_d654b16c1caf_17 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第二十四条　开办集邮交易市场，应当在办理工商登记后二十日内到市邮政管理部门办理备案手续。
日数余量 · 「二十日内」
-/
def check_d654b16c1caf_24 := remaining .day 20
theorem rule_d654b16c1caf_24 (used : Nat) :
    (∃ r : Int, check_d654b16c1caf_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d654b16c1caf_24 .day 19, check_d654b16c1caf_24 .day 20, check_d654b16c1caf_24 .day 21, check_d654b16c1caf_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第二十五条　任何单位和个人不得有下列行为：
（一）非法印制、倒卖伪造变造的邮资凭证；
（二）经营国家禁止流通的集邮票品；
（三）先于发行日期出售邮资凭证；
（四）擅自从事集邮票品的进出口业务。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_d654b16c1caf_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d654b16c1caf_25 (x1 x2 x3 x4 : Bool) :
    check_d654b16c1caf_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d654b16c1caf_25, and_assoc]
example : (check_d654b16c1caf_25 false false false false, check_d654b16c1caf_25 false false false true, check_d654b16c1caf_25 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第三十五条　邮政企业未按照邮政普遍服务标准的规定提供邮政普遍服务的，由邮政管理部门责令改正，可以处1万元以下的罚款；情节严重的，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_d654b16c1caf_35 := inBand 1000000 5000000
theorem rule_d654b16c1caf_35 (fen : Nat) :
    check_d654b16c1caf_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d654b16c1caf_35 999999, check_d654b16c1caf_35 1000000, check_d654b16c1caf_35 5000000, check_d654b16c1caf_35 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第三十六条　邮政企业从业人员故意延误投递邮件的，由邮政企业给予处分。
冒领、私自开拆、隐匿、毁弃邮件或者非法检查他人邮件，尚不构成犯罪的，依法给予治安管理处罚。
限定用户支付信件、印刷品和包裹等邮件资费的方式的，限定或者指定用户使用高资费业务或者搭售其他商品的，由邮政管理部门责令改正，可以处1万元以下的罚款；情节严重的，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_d654b16c1caf_36 := inBand 1000000 5000000
theorem rule_d654b16c1caf_36 (fen : Nat) :
    check_d654b16c1caf_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d654b16c1caf_36 999999, check_d654b16c1caf_36 1000000, check_d654b16c1caf_36 5000000, check_d654b16c1caf_36 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第三十七条　未取得《快递业务经营许可证》经营快递业务的，由邮政管理部门责令改正，没收违法所得，并处5万元以上10万元以下的罚款；情节严重的，并处10万元以上20万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_d654b16c1caf_37 := inBand 5000000 10000000
theorem rule_d654b16c1caf_37 (fen : Nat) :
    check_d654b16c1caf_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d654b16c1caf_37 4999999, check_d654b16c1caf_37 5000000, check_d654b16c1caf_37 10000000, check_d654b16c1caf_37 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第三十八条　快递企业经营快递业务不符合快递服务标准，严重损害用户利益的，由邮政管理部门责令改正，并处5000元以上3万元以下的罚款。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def check_d654b16c1caf_38 := inBand 500000 3000000
theorem rule_d654b16c1caf_38 (fen : Nat) :
    check_d654b16c1caf_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_d654b16c1caf_38 499999, check_d654b16c1caf_38 500000, check_d654b16c1caf_38 3000000, check_d654b16c1caf_38 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第四十条　开办集邮交易市场未按规定办理备案手续的，由邮政管理部门给予警告，责令限期改正；逾期不改正的，处3000元以上1万元以下的罚款。
罚款区间 · 「3000元以上1万元以下的罚款」
-/
def check_d654b16c1caf_40 := inBand 300000 1000000
theorem rule_d654b16c1caf_40 (fen : Nat) :
    check_d654b16c1caf_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_d654b16c1caf_40 299999, check_d654b16c1caf_40 300000, check_d654b16c1caf_40 1000000, check_d654b16c1caf_40 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文
第三十七条　在电气化铁路接触网及其支柱上违反规定附挂通信、有线电视电缆等设施设备的，由公安机关责令改正，对单位处一万元以上五万元以下的罚款，对个人处五百元以上两千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6c13638bc8ac_37 := inBand 1000000 5000000
theorem rule_6c13638bc8ac_37 (fen : Nat) :
    check_6c13638bc8ac_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6c13638bc8ac_37 999999, check_6c13638bc8ac_37 1000000, check_6c13638bc8ac_37 5000000, check_6c13638bc8ac_37 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文
第三十九条　本条例自2021年2月1日起施行。
施行日 · 「本条例自2021年2月1日起施行。」
-/
def check_6c13638bc8ac_39 := reached 20210201
theorem rule_6c13638bc8ac_39 (d : Nat) (h : check_6c13638bc8ac_39 d) (later : Nat) (le : d ≤ later) :
    check_6c13638bc8ac_39 later := reached_later h le
example : ¬ check_6c13638bc8ac_39 20210131 ∧ check_6c13638bc8ac_39 20210201 := by
  unfold check_6c13638bc8ac_39 reached
  decide

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文
第三十条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_319c27a2b260_30 := reached 20200601
theorem rule_319c27a2b260_30 (d : Nat) (h : check_319c27a2b260_30 d) (later : Nat) (le : d ≤ later) :
    check_319c27a2b260_30 later := reached_later h le
example : ¬ check_319c27a2b260_30 20200531 ∧ check_319c27a2b260_30 20200601 := by
  unfold check_319c27a2b260_30 reached
  decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文
第十五条　对本级人民政府批准、公布的代表性项目，文化主管部门应当认定项目保护单位并予以公布。
代表性项目保护单位应当具备下列条件：
（一）掌握该项目较为完整的原始资料；
（二）具备法人资格，有完善的组织机构，有专人负责保护工作；
（三）有该项目代表性传承人或者能为其传承活动提供保障；
（四）有实施保护的具体措施；
（五）有开展传承、展示活动的场所和其他条件。
全部条件 · 「代表性项目保护单位应当具备下列条件：」
-/
def check_2465e5b3a339_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_2465e5b3a339_15 (x1 x2 x3 x4 x5 : Bool) :
    check_2465e5b3a339_15 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_2465e5b3a339_15, and_assoc]
example : (check_2465e5b3a339_15 true true true true true, check_2465e5b3a339_15 true true true true false, check_2465e5b3a339_15 false true true true true) =
    (true, false, false) := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文
第三十五条　本条例自2015年2月1日起施行。
施行日 · 「本条例自2015年2月1日起施行。」
-/
def check_2465e5b3a339_35 := reached 20150201
theorem rule_2465e5b3a339_35 (d : Nat) (h : check_2465e5b3a339_35 d) (later : Nat) (le : d ≤ later) :
    check_2465e5b3a339_35 later := reached_later h le
example : ¬ check_2465e5b3a339_35 20150131 ∧ check_2465e5b3a339_35 20150201 := by
  unfold check_2465e5b3a339_35 reached
  decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第十五条　省、市、县人民代表大会有关专门委员会或者县人民代表大会常务委员会应当在收到预算草案初步方案之日起十五日内，提出初步审查意见。
本级人民政府财政部门应当在人民代表大会会议举行的七日前书面反馈初步审查意见的处理情况。
初步审查意见及其处理情况报告，应当在本级人民代表大会会议期间印发代表。
日数余量 · 「十五日内」
-/
def check_1310e570443d_15 := remaining .day 15
theorem rule_1310e570443d_15 (used : Nat) :
    (∃ r : Int, check_1310e570443d_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1310e570443d_15 .day 14, check_1310e570443d_15 .day 15, check_1310e570443d_15 .day 16, check_1310e570443d_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第二十一条　省、市、县人民政府应当及时汇总下一级人民政府报送备案的预算，报本级人民代表大会常务委员会备案。
各级预算经本级人民代表大会批准后，本级人民政府财政部门应当在二十日内，将批复的本级各部门预算和批复的对下级政府转移支付预算抄送本级人民代表大会有关专门委员会、常务委员会有关工作机构。
日数余量 · 「二十日内」
-/
def check_1310e570443d_21 := remaining .day 20
theorem rule_1310e570443d_21 (used : Nat) :
    (∃ r : Int, check_1310e570443d_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1310e570443d_21 .day 19, check_1310e570443d_21 .day 20, check_1310e570443d_21 .day 21, check_1310e570443d_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第二十七条　省、市、县人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人民代表大会有关专门委员会进行初步审查或者常务委员会有关工作机构征求意见。
省、市、县人民代表大会有关专门委员会、常务委员会有关工作机构应当自收到预算调整初步方案十五日内，将意见反馈本级人民政府财政部门。财政部门应当在七日内书面反馈处理情况。
日数余量 · 「七日内」
-/
def check_1310e570443d_27 := remaining .day 7
theorem rule_1310e570443d_27 (used : Nat) :
    (∃ r : Int, check_1310e570443d_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1310e570443d_27 .day 6, check_1310e570443d_27 .day 7, check_1310e570443d_27 .day 8, check_1310e570443d_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第三十二条　省、市、县人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准本级决算草案的三十日前，将上一年度本级决算草案送交本级人民代表大会有关专门委员会进行初步审查或者常务委员会有关工作机构征求意见。
省、市、县人民代表大会有关专门委员会、常务委员会有关工作机构应当自收到上一年度本级决算草案十五日内，提出初步审查意见或者意见，送交本级人民政府财政部门研究处理。财政部门应当在收到初步审查意见或者意见后七日内书面反馈处理情况。
日数余量 · 「七日内」
-/
def check_1310e570443d_32 := remaining .day 7
theorem rule_1310e570443d_32 (used : Nat) :
    (∃ r : Int, check_1310e570443d_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1310e570443d_32 .day 6, check_1310e570443d_32 .day 7, check_1310e570443d_32 .day 8, check_1310e570443d_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第五十二条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_1310e570443d_52 := reached 20241201
theorem rule_1310e570443d_52 (d : Nat) (h : check_1310e570443d_52 d) (later : Nat) (le : d ≤ later) :
    check_1310e570443d_52 later := reached_later h le
example : ¬ check_1310e570443d_52 20241130 ∧ check_1310e570443d_52 20241201 := by
  unfold check_1310e570443d_52 reached
  decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第二十一条　食品生产企业在食品生产许可有效期内连续停产歇业超过三个月的，在恢复生产前应当开展食品安全自查，发现生产条件不符合食品安全要求的，应当立即采取整改措施。
因季节性或者其他原因停产半年以上的，除遵守前款规定外，还应当于恢复生产后七个工作日内，向县市场监督管理部门报告，由县市场监督管理部门开展一次日常监督检查。
工作日数余量 · 「七个工作日内」
-/
def check_7eb974fe22eb_21 := remaining .workday 7
theorem rule_7eb974fe22eb_21 (used : Nat) :
    (∃ r : Int, check_7eb974fe22eb_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_7eb974fe22eb_21 .workday 6, check_7eb974fe22eb_21 .workday 7, check_7eb974fe22eb_21 .workday 8, check_7eb974fe22eb_21 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第七十一条　小餐饮、小食杂店、食品摊贩未按照本条例第二十二条规定销售散装食品的，由市场监督管理部门责令改正，给予警告；拒不改正的，处二百元以上一千元以下罚款；情节严重的，责令停产停业，直至由原发证部门吊销许可证或者注销登记备案卡。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_7eb974fe22eb_71 := inBand 20000 100000
theorem rule_7eb974fe22eb_71 (fen : Nat) :
    check_7eb974fe22eb_71 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7eb974fe22eb_71 19999, check_7eb974fe22eb_71 20000, check_7eb974fe22eb_71 100000, check_7eb974fe22eb_71 100001) =
    (false, true, true, false) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第七十二条　入网餐饮服务提供者违反本条例第三十四条第二款规定，未使用封签等方式对配送的食品予以封口的，由市场监督管理部门责令改正，给予警告；拒不改正的，可以处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_7eb974fe22eb_72 := inBand 20000 50000
theorem rule_7eb974fe22eb_72 (fen : Nat) :
    check_7eb974fe22eb_72 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_7eb974fe22eb_72 19999, check_7eb974fe22eb_72 20000, check_7eb974fe22eb_72 50000, check_7eb974fe22eb_72 50001) =
    (false, true, true, false) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第七十四条　食品小作坊、小餐饮、小食杂店违反本条例规定，有下列情形之一的，由市场监督管理部门没收违法所得和违法生产经营的食品，并没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处二千元以上一万元以下罚款；货值金额一万元以上的，并处货值金额一倍以上四倍以下罚款：
（一）未取得生产经营许可证从事食品生产经营活动的；
（二）超出载明的生产加工地址或者经营场所、生产加工范围或者经营项目事项范围从事食品生产经营活动的。
违反本条例规定，在县人民政府划定区域内未取得食品摊贩登记备案卡从事食品摊贩经营活动的，由市场监督管理部门责令改正，给予警告；拒不改正的，没收违法所得和违法经营的食品，并处五百元罚款；情节严重的，没收用于违法经营的工具、设备、原料等物品。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7eb974fe22eb_74 := inBand 200000 1000000
theorem rule_7eb974fe22eb_74 (fen : Nat) :
    check_7eb974fe22eb_74 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7eb974fe22eb_74 199999, check_7eb974fe22eb_74 200000, check_7eb974fe22eb_74 1000000, check_7eb974fe22eb_74 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第七十五条　食品小作坊、小餐饮、小食杂店违反本条例第三十九条第一项至第六项规定，尚不构成犯罪的，由市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处五千元以上二万元以下罚款；货值金额一万元以上的，并处货值金额二倍以上四倍以下罚款；情节严重的，由原发证部门吊销许可证。
食品摊贩违反本条例第三十九条第一项至第六项规定，尚不构成犯罪的，由市场监督管理部门没收违法所得和违法经营的食品，可以没收用于违法经营的工具、设备、原料等物品，并处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7eb974fe22eb_75 := inBand 500000 2000000
theorem rule_7eb974fe22eb_75 (fen : Nat) :
    check_7eb974fe22eb_75 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7eb974fe22eb_75 499999, check_7eb974fe22eb_75 500000, check_7eb974fe22eb_75 2000000, check_7eb974fe22eb_75 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第七十六条　食品小作坊、小餐饮、小食杂店违反本条例第三十九条第七项至第十三项规定，尚不构成犯罪的，由市场监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足一万元的，并处二千元以上一万元以下罚款；货值金额一万元以上的，并处货值金额一倍以上二倍以下罚款；情节严重的，由原发证部门吊销许可证。
食品摊贩违反本条例第三十九条第七项至第十三项规定，尚不构成犯罪的，由市场监督管理部门没收违法所得和违法经营的食品，可以没收用于违法经营的工具、设备、原料等物品，并处五百元以上二千元以下罚款。
食品摊贩未在登记备案卡载明的事项范围内从事经营活动的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五百元罚款；情节严重的，责令停产停业，直至由原发证部门注销登记备案卡。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7eb974fe22eb_76 := inBand 200000 1000000
theorem rule_7eb974fe22eb_76 (fen : Nat) :
    check_7eb974fe22eb_76 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7eb974fe22eb_76 199999, check_7eb974fe22eb_76 200000, check_7eb974fe22eb_76 1000000, check_7eb974fe22eb_76 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第七十八条　食品小作坊、小餐饮违反本条例规定，有下列情形之一，尚不构成犯罪的，由市场监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足五千元的，并处五千元罚款；货值金额五千元以上的，并处货值金额五倍罚款；情节严重的，责令停产停业，直至由原发证部门吊销许可证：
（一）食品小作坊从事委托生产活动或者分装生产的；
（二）食品小作坊生产加工禁止生产加工的食品目录中食品的；
（三）小餐饮经营冷加工糕点、生食水产品等法律、法规禁止经营的食品的。
食品小作坊生产加工的食品标签不符合规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五百元罚款；情节严重的，责令停产停业，直至由原发证部门吊销许可证。
食品摊贩违反禁止经营的食品目录从事经营活动的，由市场监督管理部门没收违法所得和违法经营的食品，处五百元以上二千元以下罚款，并可以没收用于违法经营的工具、设备、原料等物品；情节严重的，责令停产停业，直至由原发证部门注销登记备案卡。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7eb974fe22eb_78 := inBand 50000 200000
theorem rule_7eb974fe22eb_78 (fen : Nat) :
    check_7eb974fe22eb_78 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7eb974fe22eb_78 49999, check_7eb974fe22eb_78 50000, check_7eb974fe22eb_78 200000, check_7eb974fe22eb_78 200001) =
    (false, true, true, false) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第八十二条　食品小作坊、小餐饮、小食杂店、食品摊贩拒绝、阻挠、干涉有关部门、机构及其工作人员依法开展食品安全监督检查、风险监测、抽样检验的，由有关主管部门依法责令停产停业，并处二千元以上五万元以下罚款；情节严重的，由原发证部门吊销许可证或者注销登记备案卡。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_7eb974fe22eb_82 := inBand 200000 5000000
theorem rule_7eb974fe22eb_82 (fen : Nat) :
    check_7eb974fe22eb_82 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_7eb974fe22eb_82 199999, check_7eb974fe22eb_82 200000, check_7eb974fe22eb_82 5000000, check_7eb974fe22eb_82 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第八十六条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_7eb974fe22eb_86 := reached 20260601
theorem rule_7eb974fe22eb_86 (d : Nat) (h : check_7eb974fe22eb_86 d) (later : Nat) (le : d ≤ later) :
    check_7eb974fe22eb_86 later := reached_later h le
example : ¬ check_7eb974fe22eb_86 20260531 ∧ check_7eb974fe22eb_86 20260601 := by
  unfold check_7eb974fe22eb_86 reached
  decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文
第十条　禁止下列危及高速公路行车安全的行为：
（一）设置破坏物、障碍物阻碍车辆行驶；
（二）车辆装载物易掉落、遗洒或者飘散，未采取厢式密闭等有效防护措施在高速公路上行驶；
（三）除发生交通事故、车辆故障外，载客车辆在高速公路服务区、加油站、停车场以外上下乘客；
（四）除发生交通事故、车辆故障外，载货车辆在高速公路路面上装卸货物；
（五）在高速公路用地两侧500米范围内焚烧物品；
（六）擅自在高速公路防护栏开口和开启中央分隔带活动护栏；
（七）除发生交通事故、车辆故障外，在隧道内以及桥梁等构造物上停车；
（八）其他危及高速公路行车安全的行为。
禁止行为 · 「禁止下列危及高速公路行车安全的行为：」
-/
def check_8f1a263e830b_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8f1a263e830b_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8f1a263e830b_10 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8f1a263e830b_10, and_assoc]
example : (check_8f1a263e830b_10 false false false false false false false false, check_8f1a263e830b_10 false false false false false false false true, check_8f1a263e830b_10 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文
第三十一条　对贯彻执行本条例有下列情形之一的单位和个人，由省人民政府或者省交通行政管理部门给予表彰或者奖励：
（一）发现高速公路及其设施隐患及时排除或者报告，避免重大损失的；
（二）在高速公路抢险救援工作中成绩突出的；
（三）检举、揭发或者查处盗窃、破坏高速公路及其设施、伪造高速公路车辆通行费票据、严重偷漏缴高速公路车辆通行费行为有功的。
任一情形 · 「对贯彻执行本条例有下列情形之一的单位和个人，由省人民政府或者省交通行政管理部门给予表彰或者奖励：」
-/
def check_8f1a263e830b_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8f1a263e830b_31 (x1 x2 x3 : Bool) :
    check_8f1a263e830b_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8f1a263e830b_31, and_assoc]
example : (check_8f1a263e830b_31 false false false, check_8f1a263e830b_31 false false true, check_8f1a263e830b_31 true false false) =
    (false, true, true) := by decide

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文
第三十一条　违反本条例规定，盗挖、滥挖黑土的，由自然资源、农业农村部门按照职责责令限期改正或者治理，可以并处耕地开垦费的七倍以上十倍以下罚款。
非法出售黑土的，由市场监管、农业农村、自然资源等部门按照职责没收非法出售的黑土和违法所得，并处每立方米五百元以上五千元以下罚款；明知是非法出售的黑土而购买的，没收非法购买的黑土，并处货值金额一倍以上三倍以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_84b33b841b09_31 := inBand 50000 500000
theorem rule_84b33b841b09_31 (fen : Nat) :
    check_84b33b841b09_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_84b33b841b09_31 49999, check_84b33b841b09_31 50000, check_84b33b841b09_31 500000, check_84b33b841b09_31 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文
第三十四条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_84b33b841b09_34 := reached 20240901
theorem rule_84b33b841b09_34 (d : Nat) (h : check_84b33b841b09_34 d) (later : Nat) (le : d ≤ later) :
    check_84b33b841b09_34 later := reached_later h le
example : ¬ check_84b33b841b09_34 20240831 ∧ check_84b33b841b09_34 20240901 := by
  unfold check_84b33b841b09_34 reached
  decide

end LocalLaw.Supplement
