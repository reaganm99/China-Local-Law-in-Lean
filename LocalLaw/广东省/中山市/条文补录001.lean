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

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文
第五十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_cc1e4a14e134_57 := reached 20240101
theorem rule_cc1e4a14e134_57 (d : Nat) (h : check_cc1e4a14e134_57 d) (later : Nat) (le : d ≤ later) :
    check_cc1e4a14e134_57 later := reached_later h le
example : ¬ check_cc1e4a14e134_57 20231231 ∧ check_cc1e4a14e134_57 20240101 := by
  unfold check_cc1e4a14e134_57 reached
  decide

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文
第五十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_29b4573f3cc0_57 := reached 20240101
theorem rule_29b4573f3cc0_57 (d : Nat) (h : check_29b4573f3cc0_57 d) (later : Nat) (le : d ≤ later) :
    check_29b4573f3cc0_57 later := reached_later h le
example : ¬ check_29b4573f3cc0_57 20231231 ∧ check_29b4573f3cc0_57 20240101 := by
  unfold check_29b4573f3cc0_57 reached
  decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第十九条　禁止下列危害公共供水设施的行为：
（一）将避雷装置和电器地线连接在公共供水设施上；
（二）将输送不同水质的管道或者蒸汽、热水、高位水池、水塔落水管等与公共供水设施连接；
（三）盗窃、损坏、覆盖公共供水设施及标志；
（四）在公共供水设施上或者结算水表后直接装泵抽水；
（五）其他危害公共供水设施的行为。
禁止行为 · 「禁止下列危害公共供水设施的行为：」
-/
def check_16538e860a12_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_16538e860a12_19 (x1 x2 x3 x4 x5 : Bool) :
    check_16538e860a12_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_16538e860a12_19, and_assoc]
example : (check_16538e860a12_19 false false false false false, check_16538e860a12_19 false false false false true, check_16538e860a12_19 true false false false false) =
    (false, true, true) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第三十条　供水企业应当将其供水区域、销售价格、服务事项的办理程序、服务承诺等内容向社会公开。
供水企业应当公开投诉处理制度和投诉服务电话。对用户的投诉，供水企业应当自受理投诉之日起三个工作日内作出答复。
工作日数余量 · 「自受理投诉之日起三个工作日内」
-/
def check_16538e860a12_30 := remaining .workday 3
theorem rule_16538e860a12_30 (used : Nat) :
    (∃ r : Int, check_16538e860a12_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_16538e860a12_30 .workday 2, check_16538e860a12_30 .workday 3, check_16538e860a12_30 .workday 4, check_16538e860a12_30 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第三十三条　用户办理用水、变更供水量和用水类别等业务，应当向所在地供水企业提出申请，供水企业应当在接到申请之日起十个工作日内答复。供水用水双方应当签订供水用水合同，明确双方的权利和义务。
用户需要变更名称或者需要供水企业暂停、终止、恢复供水的，应当到供水企业办理有关手续。供水企业能够当场办理的，应当当场办理；不能当场办理的，应当自受理之日起五个工作日内办理完毕。
工作日数余量 · 「十个工作日内」
-/
def check_16538e860a12_33 := remaining .workday 10
theorem rule_16538e860a12_33 (used : Nat) :
    (∃ r : Int, check_16538e860a12_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_16538e860a12_33 .workday 9, check_16538e860a12_33 .workday 10, check_16538e860a12_33 .workday 11, check_16538e860a12_33 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第三十九条　违反本条例第十一条规定,
供水工程建设的施工单位未按规定的技术标准和规范施工的，由市供水主管部门责令限期改正，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_16538e860a12_39 := inBand 5000000 10000000
theorem rule_16538e860a12_39 (fen : Nat) :
    check_16538e860a12_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_16538e860a12_39 4999999, check_16538e860a12_39 5000000, check_16538e860a12_39 10000000, check_16538e860a12_39 10000001) =
    (false, true, true, false) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第四十一条　有下列行为之一的，由市供水主管部门责令限期改正，处五千元以上一万元以下的罚款，造成损失的，依法承担赔偿责任：
（一）违反本条例第十九条第四项规定，在公共供水设施上或者结算水表后直接装泵抽水的；
（二）违反本条例第二十条第二款规定，在公共供水设施安全保护范围内从事禁止性活动的。
任一情形 · 「有下列行为之一的，由市供水主管部门责令限期改正，处五千元以上一万元以下的罚款，造成损失的，依法承担赔偿责任：」
-/
def check_16538e860a12_41 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_16538e860a12_41 (x1 x2 : Bool) :
    check_16538e860a12_41 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_16538e860a12_41]
example : (check_16538e860a12_41 false false, check_16538e860a12_41 false true, check_16538e860a12_41 true false) =
    (false, true, true) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第四十二条　供水企业有下列行为之一的，由市供水主管部门责令限期整改，并处一万元以上三万元以下的罚款：
（一）违反本条例第十八条第一款规定，公共供水设施发生故障，供水企业未立即采取有效措施组织抢修，影响正常供水的；
（二）违反本条例第二十三条第二款规定，发现供水水质达不到相关标准未立即通知受影响用户，并采取措施使水质符合标准的，或者发现供水水质可能对人体健康造成损害未报告供水和卫生主管部门，并采取应急措施的；
（三）违反本条例第三十三条第一款规定，无正当理由拒绝、拖延办理用户用水申请的。
任一情形 · 「供水企业有下列行为之一的，由市供水主管部门责令限期整改，并处一万元以上三万元以下的罚款：」
-/
def check_16538e860a12_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_16538e860a12_42 (x1 x2 x3 : Bool) :
    check_16538e860a12_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_16538e860a12_42, and_assoc]
example : (check_16538e860a12_42 false false false, check_16538e860a12_42 false false true, check_16538e860a12_42 true false false) =
    (false, true, true) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第四十三条　违反本条例第二十六条第一项规定，未制定二次供水设施管理维护制度，指定专人负责二次供水设施运行、维护和管理的，由市供水主管部门责令整改，处五千元以上一万元以下罚款。
违反本条例第二十六条第二项至第五项规定情形的，由市供水、卫生主管部门依照各自职权责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_16538e860a12_43 := inBand 500000 1000000
theorem rule_16538e860a12_43 (fen : Nat) :
    check_16538e860a12_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_16538e860a12_43 499999, check_16538e860a12_43 500000, check_16538e860a12_43 1000000, check_16538e860a12_43 1000001) =
    (false, true, true, false) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第四十四条　供水企业违反本条例第二十八条第二款规定，未制定本单位供水突发事件应急预案的，由市供水主管部门责令限期改正，逾期不改正的，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_16538e860a12_44 := inBand 2000000 5000000
theorem rule_16538e860a12_44 (fen : Nat) :
    check_16538e860a12_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_16538e860a12_44 1999999, check_16538e860a12_44 2000000, check_16538e860a12_44 5000000, check_16538e860a12_44 5000001) =
    (false, true, true, false) := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第二十条　有下列情形之一的，市公安机关交通管理部门应当及时调整或者撤销道路临时停车泊位：
（一）道路交通状况发生变化，道路停车已影响车辆、行人正常通行的；
（二）道路临时停车泊位已不符合划设技术标准或者条件的；
（三）周边的停车场已能满足停车需求的；
（四）道路临时停车泊位使用率过低的；
（五）划设停车泊位的路段情况发生变化，法律、法规禁止机动车临时停放的。
任一情形 · 「有下列情形之一的，市公安机关交通管理部门应当及时调整或者撤销道路临时停车泊位：」
-/
def check_f0c272dc9683_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f0c272dc9683_20 (x1 x2 x3 x4 x5 : Bool) :
    check_f0c272dc9683_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f0c272dc9683_20, and_assoc]
example : (check_f0c272dc9683_20 false false false false false, check_f0c272dc9683_20 false false false false true, check_f0c272dc9683_20 true false false false false) =
    (false, true, true) := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第三十六条　违反本条例第二十三条第一款规定，公共停车场未实时上传停车泊位使用信息的，由市公安机关交通管理部门责令限期改正，逾期不改正的，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f0c272dc9683_36 := inBand 100000 500000
theorem rule_f0c272dc9683_36 (fen : Nat) :
    check_f0c272dc9683_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f0c272dc9683_36 99999, check_f0c272dc9683_36 100000, check_f0c272dc9683_36 500000, check_f0c272dc9683_36 500001) =
    (false, true, true, false) := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第三十七条　违反本条例第二十五条第一项规定，停车场经营者或者管理者不履行规定义务的，由所在地公安机关交通管理部门责令改正，可以处五千元罚款。
违反本条例第二十五条第四项规定，停车场经营者或者管理者未在入口处及收费地点等明显位置设置标价牌的，由市场监管主管部门责令限期改正，没收违法所得，可以并处一千元以上五千元以下罚款。
违反本条例第二十五条第五项规定，停车场经营者或者管理者使用的计时、计费装置不符合国家技术标准，造成消费者损失的，由市市场监管主管部门责令其赔偿损失，没收计量器具和违法所得，可以并处二千元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f0c272dc9683_37 := inBand 100000 500000
theorem rule_f0c272dc9683_37 (fen : Nat) :
    check_f0c272dc9683_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f0c272dc9683_37 99999, check_f0c272dc9683_37 100000, check_f0c272dc9683_37 500000, check_f0c272dc9683_37 500001) =
    (false, true, true, false) := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第三十八条　违反本条例第二十七条第二款、第三款规定，擅自制定、提高机动车停放服务收费标准的，由市市场监管主管部门责令限期改正；逾期不改正的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_f0c272dc9683_38 := inBand 10000000 50000000
theorem rule_f0c272dc9683_38 (fen : Nat) :
    check_f0c272dc9683_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_f0c272dc9683_38 9999999, check_f0c272dc9683_38 10000000, check_f0c272dc9683_38 50000000, check_f0c272dc9683_38 50000001) =
    (false, true, true, false) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文
第五十七条　市人民代表大会及其常务委员会制定的地方性法规，应当于通过之日起十五日内报请省人民代表大会常务委员会批准。
报请批准地方性法规的报告应当附法规文本及其说明。修改地方性法规的，应当提交修改前后的对照文本。
日数余量 · 「十五日内」
-/
def check_b88b5d80b6ad_57 := remaining .day 15
theorem rule_b88b5d80b6ad_57 (used : Nat) :
    (∃ r : Int, check_b88b5d80b6ad_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b88b5d80b6ad_57 .day 14, check_b88b5d80b6ad_57 .day 15, check_b88b5d80b6ad_57 .day 16, check_b88b5d80b6ad_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文
第五十九条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内将常务委员会发布的公告、法规文本及其说明的纸质版本和电子版本送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_b88b5d80b6ad_59 := remaining .day 15
theorem rule_b88b5d80b6ad_59 (used : Nat) :
    (∃ r : Int, check_b88b5d80b6ad_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b88b5d80b6ad_59 .day 14, check_b88b5d80b6ad_59 .day 15, check_b88b5d80b6ad_59 .day 16, check_b88b5d80b6ad_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文
第六十六条　地方性法规解释应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_b88b5d80b6ad_66 := remaining .day 15
theorem rule_b88b5d80b6ad_66 (used : Nat) :
    (∃ r : Int, check_b88b5d80b6ad_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b88b5d80b6ad_66 .day 14, check_b88b5d80b6ad_66 .day 15, check_b88b5d80b6ad_66 .day 16, check_b88b5d80b6ad_66 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文
第二十条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_07cf58786979_20 := reached 20250101
theorem rule_07cf58786979_20 (d : Nat) (h : check_07cf58786979_20 d) (later : Nat) (le : d ≤ later) :
    check_07cf58786979_20 later := reached_later h le
example : ¬ check_07cf58786979_20 20241231 ∧ check_07cf58786979_20 20250101 := by
  unfold check_07cf58786979_20 reached
  decide

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文
第十八条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_aaae104b5097_18 := reached 20260101
theorem rule_aaae104b5097_18 (d : Nat) (h : check_aaae104b5097_18 d) (later : Nat) (le : d ≤ later) :
    check_aaae104b5097_18 later := reached_later h le
example : ¬ check_aaae104b5097_18 20251231 ∧ check_aaae104b5097_18 20260101 := by
  unfold check_aaae104b5097_18 reached
  decide

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文
第十二条　转移一般工业固体废物的，应当通过市固体废物信息管理平台运行电子转移联单。确因特殊原因无法运行电子转移联单的，可以先使用纸质转移联单，并于转移活动完成后十个工作日内补录电子转移联单。
承运人应当在运输前核实转移联单。采用联运方式转移一般工业固体废物的，前一承运人和后一承运人应当明确运输交接的时间和地点；后一承运人应当核实转移联单确定的移出人信息、前一承运人信息以及一般工业固体废物相关信息。
一般工业固体废物电子转移联单运行办法，由市生态环境主管部门会同有关主管部门制定。
工作日数余量 · 「十个工作日内」
-/
def check_1d254aee1dd1_12 := remaining .workday 10
theorem rule_1d254aee1dd1_12 (used : Nat) :
    (∃ r : Int, check_1d254aee1dd1_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1d254aee1dd1_12 .workday 9, check_1d254aee1dd1_12 .workday 10, check_1d254aee1dd1_12 .workday 11, check_1d254aee1dd1_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文
第二十五条　违反本条例第十条第一款规定，未按照一般工业固体废物分类标准的要求对所产生的一般工业固体废物进行分类收集的，由生态环境主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1d254aee1dd1_25 := inBand 500000 2000000
theorem rule_1d254aee1dd1_25 (fen : Nat) :
    check_1d254aee1dd1_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1d254aee1dd1_25 499999, check_1d254aee1dd1_25 500000, check_1d254aee1dd1_25 2000000, check_1d254aee1dd1_25 2000001) =
    (false, true, true, false) := by decide

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文
第二十七条　违反本条例第十二条规定，未按要求在市固体废物信息管理平台运行一般工业固体废物电子联单的，由生态环境主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_1d254aee1dd1_27 := inBand 2000000 5000000
theorem rule_1d254aee1dd1_27 (fen : Nat) :
    check_1d254aee1dd1_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_1d254aee1dd1_27 1999999, check_1d254aee1dd1_27 2000000, check_1d254aee1dd1_27 5000000, check_1d254aee1dd1_27 5000001) =
    (false, true, true, false) := by decide

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文
第二十八条　违反本条例第十三条第二款规定，在本市运输工业危险废物的单位，未将运输轨迹实时数据传输至市固体废物信息管理平台的，由生态环境主管部门处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1d254aee1dd1_28 := inBand 200000 2000000
theorem rule_1d254aee1dd1_28 (fen : Nat) :
    check_1d254aee1dd1_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1d254aee1dd1_28 199999, check_1d254aee1dd1_28 200000, check_1d254aee1dd1_28 2000000, check_1d254aee1dd1_28 2000001) =
    (false, true, true, false) := by decide

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文
第二十九条　违反本条例第十三条第三款规定，在本市运输一般工业污泥的单位或者其他经营者，未将运输轨迹实时数据传输至市固体废物信息管理平台的，由生态环境主管部门处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1d254aee1dd1_29 := inBand 200000 2000000
theorem rule_1d254aee1dd1_29 (fen : Nat) :
    check_1d254aee1dd1_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1d254aee1dd1_29 199999, check_1d254aee1dd1_29 200000, check_1d254aee1dd1_29 2000000, check_1d254aee1dd1_29 2000001) =
    (false, true, true, false) := by decide

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文
第三十条　违反本条例第二十条第二款规定，产生工业危险废物或者一般工业污泥的重点单位，以及收集、贮存、利用、处置工业固体废物的单位和其他生产经营者，未按要求正常运行监控设备或者将出入厂数据、出入库数据和视频数据等实时传输至市固体废物信息管理平台的，由生态环境主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_1d254aee1dd1_30 := inBand 2000000 5000000
theorem rule_1d254aee1dd1_30 (fen : Nat) :
    check_1d254aee1dd1_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_1d254aee1dd1_30 1999999, check_1d254aee1dd1_30 2000000, check_1d254aee1dd1_30 5000000, check_1d254aee1dd1_30 5000001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第二十三条　城市管理和综合执法部门可以根据实际情况，划定特定区域，在规定时间段供流动摊贩设摊经营。
自然人、法人和非法人组织不得擅自占用街道两侧和道路、桥梁、人行天桥、地下通道、广场、各类建筑退让区域等公共场地设摊经营、兜售物品、演出或者堆放、晾晒物品。
道路两侧和广场周围建筑物、构筑物内的经营者不得超出门窗和外墙经营。
因建设、完善公共服务功能或者举办旅游、文化、体育等活动的特殊需要，在街道两侧和公共场地临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施的，应当征得市城市管理和综合执法部门同意后，按照有关规定办理审批手续。建设或者活动结束后三日内，应当拆除临时设置的建筑物、构筑物或者其他设施，以及清理产生的废弃物。
日数余量 · 「三日内」
-/
def check_1efbe0267573_23 := remaining .day 3
theorem rule_1efbe0267573_23 (used : Nat) :
    (∃ r : Int, check_1efbe0267573_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1efbe0267573_23 .day 2, check_1efbe0267573_23 .day 3, check_1efbe0267573_23 .day 4, check_1efbe0267573_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第二十四条　镇人民政府、街道办事处应当选择街巷和住宅小区等适当地点组织设置张贴宣传品的公共信息栏，为发布信息者提供方便，并负责维护管理。
自然人、法人和非法人组织不得从事下列行为：
（一）擅自在建筑物、设施上张挂、张贴宣传品等；
（二）在建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画；
（三）擅自往他人交通工具上投放广告印刷品。
自然人、法人和非法人组织因重大庆典、节日或者其他特殊情况确需张挂、张贴横幅、标语等宣传品的，应当经城市管理和综合执法部门或者其他有关部门批准，期限届满后三日内自行清理。
对无法核实行为人的违法刻画涂写现场、张挂张贴的宣传品，由城市管理和综合执法部门组织清除。
日数余量 · 「三日内」
-/
def check_1efbe0267573_24 := remaining .day 3
theorem rule_1efbe0267573_24 (used : Nat) :
    (∃ r : Int, check_1efbe0267573_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1efbe0267573_24 .day 2, check_1efbe0267573_24 .day 3, check_1efbe0267573_24 .day 4, check_1efbe0267573_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺、乱吐口香糖；
（二）乱倒生活污水、污油、粪便，乱扔果皮、纸屑、烟蒂、饮料瓶罐等生活垃圾；
（三）乱扔动物尸体；
（四）翻拣垃圾造成垃圾散落；
（五）派发宣传品造成宣传品散落地面；
（六）占用道路、街巷等公共场地清洗车辆；
（七）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_1efbe0267573_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1efbe0267573_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1efbe0267573_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1efbe0267573_30, and_assoc]
example : (check_1efbe0267573_30 false false false false false false false, check_1efbe0267573_30 false false false false false false true, check_1efbe0267573_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十二条　违反本条例第十一条的规定，责任人不履行市容和环境卫生责任区相应义务的，由城市管理和综合执法部门责令其纠正违法行为、采取补救措施；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_1efbe0267573_32 := inBand 100000 1000000
theorem rule_1efbe0267573_32 (fen : Nat) :
    check_1efbe0267573_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1efbe0267573_32 99999, check_1efbe0267573_32 100000, check_1efbe0267573_32 1000000, check_1efbe0267573_32 1000001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十三条　违反本条例第十五条的规定，建筑物、构筑物和其他设施不符合国家和本市的市容标准和规范的，由城市管理和综合执法部门责令产权人、使用人或者管理人限期改造或者自行拆除；逾期未改造或者未拆除的，经市人民政府批准，由城市管理和综合执法部门组织强制拆除，并可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_1efbe0267573_33 := inBand 1000000 3000000
theorem rule_1efbe0267573_33 (fen : Nat) :
    check_1efbe0267573_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1efbe0267573_33 999999, check_1efbe0267573_33 1000000, check_1efbe0267573_33 3000000, check_1efbe0267573_33 3000001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十四条　违反本条例第十六条第一款的规定，主次干道两侧和临街建筑物、构筑物的沿街立面出现污损影响市容，产权人、使用人或者管理人未及时清洗，或者出现破损、外墙剥落影响安全，产权人、使用人或者管理人未及时修复的，由城市管理和综合执法部门责令限期清洗或者修复，逾期未清洗或者修复的，处二千元以上五千元以下的罚款。
违反本条例第十六条第二款的规定，在主次干道两侧和临街建筑物、构筑物的顶部、阳台、窗台、外走廊上吊挂和摆放影响市容物品的，由城市管理和综合执法部门责令改正，可以处一百元以上一千元以下的罚款。
违反本条例第十六条第三款的规定，建筑物设置的护栏、防盗网、公用电视接收系统等设施不符合市容标准的，由城市管理和综合执法部门责令产权人、使用人或者管理人限期改装或者拆除；逾期未改装或者未拆除的，经市人民政府批准，由城市管理和综合执法部门组织强制拆除，可以对单位处一千元以上一万元以下的罚款，对个人处一百元以上五百元以下的罚款。
违反本条例第十六条第四款规定，空调器的冷却水凌空排放的，由城市管理和综合执法部门责令限期改正，可以处一百元以上五百元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_1efbe0267573_34 := inBand 200000 500000
theorem rule_1efbe0267573_34 (fen : Nat) :
    check_1efbe0267573_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_1efbe0267573_34 199999, check_1efbe0267573_34 200000, check_1efbe0267573_34 500000, check_1efbe0267573_34 500001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十六条　违反本条例第二十条第一项、第二项的规定，施工工地未设置硬质围挡，并进行扬尘防治的，或者施工工地出口至道路之间未采取地面硬化或者覆盖措施的，或者未在出口设置车辆冲洗槽、冲洗池等设施的，由城市管理和综合执法部门责令改正，对施工单位处五万元以上十万元以下的罚款；拒不改正的，责令停工整治。
违反本条例第二十条第三项、第四项的规定，建设工程施工单位不遵守施工现场管理规定，影响市容和环境卫生的，由城市管理和综合执法部门责令改正，限期清理、拆除或者采取补救措施，可以处二千元以上二万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_1efbe0267573_36 := inBand 5000000 10000000
theorem rule_1efbe0267573_36 (fen : Nat) :
    check_1efbe0267573_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1efbe0267573_36 4999999, check_1efbe0267573_36 5000000, check_1efbe0267573_36 10000000, check_1efbe0267573_36 10000001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十七条　违反本条例第二十三条第二款的规定，擅自占用公共场地设摊经营、兜售物品、演出或者堆放、晾晒物品的，由城市管理和综合执法部门责令改正，可以处五百元以上一万元以下的罚款。
违反本条例第二十三条第三款的规定，道路两侧和广场周围建筑物、构筑物内的经营者超出门窗和外墙经营的，由城市管理和综合执法部门责令改正，可以处五百元以上五千元以下的罚款。
违反本条例第二十三条第四款规定，在街道两侧和公共场地搭建非永久性建筑物、构筑物或者其他设施前，未征得城市管理和综合执法部门同意的，或者经批准搭建但在建设、活动结束后未按时拆除临时建筑物、构筑物或者其他设施的，由城市管理和综合执法部门责令改正，可以处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上一万元以下的罚款」
-/
def check_1efbe0267573_37 := inBand 50000 1000000
theorem rule_1efbe0267573_37 (fen : Nat) :
    check_1efbe0267573_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_1efbe0267573_37 49999, check_1efbe0267573_37 50000, check_1efbe0267573_37 1000000, check_1efbe0267573_37 1000001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十八条　违反本条例第二十四条第二款第一项、第二项和第三款的规定，擅自在城市建筑物、设施上张挂、张贴宣传品等，在建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画，或者经批准设置临时宣传品到期后未及时清理的，由城市管理和综合执法部门责令改正，可以处五百元以上五千元以下的罚款。
违反第二十四条第二款第三项的规定，擅自往他人交通工具上投放广告印刷品的，由城市管理和综合执法部门责令改正，对广告主处五千元以上三万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_1efbe0267573_38 := inBand 50000 500000
theorem rule_1efbe0267573_38 (fen : Nat) :
    check_1efbe0267573_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1efbe0267573_38 49999, check_1efbe0267573_38 50000, check_1efbe0267573_38 500000, check_1efbe0267573_38 500001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十九条　违反本条例第二十五条第二款规定，未经城市管理和综合执法部门同意，擅自设置大型户外广告，或者未按批准要求设置大型户外广告，或者批准设置期限届满后未及时拆除的，由城市管理和综合执法部门责令其停止违法行为，限期清理、拆除，可以处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_1efbe0267573_39 := inBand 500000 2000000
theorem rule_1efbe0267573_39 (fen : Nat) :
    check_1efbe0267573_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1efbe0267573_39 499999, check_1efbe0267573_39 500000, check_1efbe0267573_39 2000000, check_1efbe0267573_39 2000001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第四十条　违反本条例第二十九条第一款的规定，损坏环境卫生设施的，由城市管理和综合执法部门责令其恢复原状，可以处三万元以下的罚款。
违反本条例第二十九条第二款的规定，未经批准擅自拆除环境卫生设施或者未按核准的拆迁方案进行拆迁的，由城市管理和综合执法部门责令其停止违法行为，限期采取补救措施，可以处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1efbe0267573_40 := inBand 1000000 10000000
theorem rule_1efbe0267573_40 (fen : Nat) :
    check_1efbe0267573_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1efbe0267573_40 999999, check_1efbe0267573_40 1000000, check_1efbe0267573_40 10000000, check_1efbe0267573_40 10000001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第四十一条　违反本条例第三十条第一项的规定，随地吐痰、便溺、乱吐口香糖的，由城市管理和综合执法部门责令其纠正违法行为、采取补救措施，可以处五十元以上五百元以下的罚款。
违反本条例第三十条第二项的规定，乱倒生活污水、污油、粪便，乱扔果皮、纸屑、烟蒂、饮料瓶罐等生活垃圾的，由城市管理和综合执法部门责令改正，处一百元以上五百元以下的罚款。
违反第三十条第三项的规定，乱扔动物尸体的，由城市管理和综合执法部门责令无害化处理，所需处理费用由违法行为人承担，可以处三千元以下的罚款。
违反第三十条第四项、第五项的规定，翻拣垃圾造成垃圾散落或者派发宣传品造成宣传品散落地面的，由城市管理和综合执法部门责令停止行为，并处五百元以下的罚款。
违反第三十条第六项的规定，占用道路、街巷等公共场地清洗车辆的，由城市管理和综合执法部门责令改正，对非经营性的违法行为人处五百元以上二千元以下的罚款，对经营性的违法行为人处五千元以上一万元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_1efbe0267573_41 := inBand 5000 50000
theorem rule_1efbe0267573_41 (fen : Nat) :
    check_1efbe0267573_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1efbe0267573_41 4999, check_1efbe0267573_41 5000, check_1efbe0267573_41 50000, check_1efbe0267573_41 50001) =
    (false, true, true, false) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文
第三十九条　违反本条例第十一条第一款规定，排放水污染物超过排放重点水污染物总量控制指标的，由市生态环境主管部门责令改正或者责令限制生产、停产整治，并处三十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「三十万元以上一百万元以下的罚款」
-/
def check_a0789d8a85d8_39 := inBand 30000000 100000000
theorem rule_a0789d8a85d8_39 (fen : Nat) :
    check_a0789d8a85d8_39 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 70000000 :=
  offset_iff 30000000 100000000 fen (by decide)
example : (check_a0789d8a85d8_39 29999999, check_a0789d8a85d8_39 30000000, check_a0789d8a85d8_39 100000000, check_a0789d8a85d8_39 100000001) =
    (false, true, true, false) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文
第四十条　违反本条例第十二条第二款规定，项目建设过程中，建设单位未按照环境影响评价批复采取水污染防治措施的，由市生态环境主管部门责令改正，处五万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款。法律法规另有规定的，适用其规定。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a0789d8a85d8_40 := inBand 5000000 50000000
theorem rule_a0789d8a85d8_40 (fen : Nat) :
    check_a0789d8a85d8_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a0789d8a85d8_40 4999999, check_a0789d8a85d8_40 5000000, check_a0789d8a85d8_40 50000000, check_a0789d8a85d8_40 50000001) =
    (false, true, true, false) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文
第四十一条　违反本条例第十三条第一款规定，实行排污许可管理的企业事业单位和其他生产经营者未按照国家有关规定和监测规范，对所排放的水污染物自行监测或者保存原始监测记录的，实行排污许可重点管理的企业事业单位和其他生产经营者未在排放口安装水污染物排放自动监测设备，未与市生态环境主管部门的监控设备联网，或者未保证监测设备正常运行的，由市生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
违反本条例第十三条第二款规定，实行排污许可管理的企业事业单位和其他生产经营者篡改、伪造监测数据的，由市生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，并对其直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款；情节严重的，责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_a0789d8a85d8_41 := inBand 2000000 20000000
theorem rule_a0789d8a85d8_41 (fen : Nat) :
    check_a0789d8a85d8_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a0789d8a85d8_41 1999999, check_a0789d8a85d8_41 2000000, check_a0789d8a85d8_41 20000000, check_a0789d8a85d8_41 20000001) =
    (false, true, true, false) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文
第四十二条　违反本条例第十五条第二款规定，从事建筑、餐饮、医疗等活动的企业事业单位和其他经营者未按照污水排入排水管网许可证的要求，将污水排入城镇排水设施的，由市排水主管部门责令改正，处二万元以上五万元以下的罚款；造成严重后果的，吊销污水排入排水管网许可证，并处五万元以上五十万元以下的罚款，可以向社会予以通报；造成损失的，依法承担赔偿责任。
违反本条例第十五条第二款规定，从事工业活动的企业事业单位未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水的，由市生态环境主管部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_a0789d8a85d8_42 := inBand 2000000 5000000
theorem rule_a0789d8a85d8_42 (fen : Nat) :
    check_a0789d8a85d8_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a0789d8a85d8_42 1999999, check_a0789d8a85d8_42 2000000, check_a0789d8a85d8_42 5000000, check_a0789d8a85d8_42 5000001) =
    (false, true, true, false) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文
第四十三条　违反本条例第十六条第一款规定，在城镇排水设施覆盖地区，建设单位未按照排水设计方案建设连接管网等设施的，由市排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款。
违反本条例第十六条第二款规定，在城镇排水设施未覆盖地区，建设单位未按照环评批复单独配套建设污水处理设施、未达到规定要求即投入生产、使用的，由市生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，拒不改正的，处一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款；造成重大环境污染、生态破坏的，责令其停止生产、使用，或者报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_a0789d8a85d8_43 := inBand 10000000 20000000
theorem rule_a0789d8a85d8_43 (fen : Nat) :
    check_a0789d8a85d8_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a0789d8a85d8_43 9999999, check_a0789d8a85d8_43 10000000, check_a0789d8a85d8_43 20000000, check_a0789d8a85d8_43 20000001) =
    (false, true, true, false) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文
第四十七条　违反本条例第三十五条规定，向内河涌排放、倾倒工业废渣、城镇垃圾或者其他废弃物的，由市生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_a0789d8a85d8_47 := inBand 10000000 100000000
theorem rule_a0789d8a85d8_47 (fen : Nat) :
    check_a0789d8a85d8_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a0789d8a85d8_47 9999999, check_a0789d8a85d8_47 10000000, check_a0789d8a85d8_47 100000000, check_a0789d8a85d8_47 100000001) =
    (false, true, true, false) := by decide

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文
第二十六条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_946b43d36635_26 := reached 20250501
theorem rule_946b43d36635_26 (d : Nat) (h : check_946b43d36635_26 d) (later : Nat) (le : d ≤ later) :
    check_946b43d36635_26 later := reached_later h le
example : ¬ check_946b43d36635_26 20250430 ∧ check_946b43d36635_26 20250501 := by
  unfold check_946b43d36635_26 reached
  decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第十七条　有下列危害电力设施安全紧急情况的，电力企业应当依法对林木、竹子等高杆植物先行修剪、砍伐或者采取其他处理措施，排除妨碍，消除危险：
（一）生产作业、交通事故致使林木倾斜或者倒伏，危及电力设施安全；
（二）自然生长林木即将或者已经造成放电、碰线等安全事故；
（三）火灾、自然灾害或者突发事件造成林木危及电力设施安全；
（四）林木生长导致安全距离不足，有可能造成电力供应中断的其它紧急情况。
电力企业应当自采取措施之日起十日内通知林木所有人、管理人，并按照有关规定到市容园林、林业等有关部门办理相关手续。
日数余量 · 「自采取措施之日起十日内」
-/
def check_67ee9cf28507_17 := remaining .day 10
theorem rule_67ee9cf28507_17 (used : Nat) :
    (∃ r : Int, check_67ee9cf28507_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_67ee9cf28507_17 .day 9, check_67ee9cf28507_17 .day 10, check_67ee9cf28507_17 .day 11, check_67ee9cf28507_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第十九条　违反本条例第七条第三款规定，涂改、毁损或者擅自移动、拆除电力设施安全标志的，由市电力主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_67ee9cf28507_19 := inBand 100000 1000000
theorem rule_67ee9cf28507_19 (fen : Nat) :
    check_67ee9cf28507_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_67ee9cf28507_19 99999, check_67ee9cf28507_19 100000, check_67ee9cf28507_19 1000000, check_67ee9cf28507_19 1000001) =
    (false, true, true, false) := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第二十二条　违反本条例第十二条规定，实施危害电力设施行为的，由市电力主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_67ee9cf28507_22 := inBand 100000 1000000
theorem rule_67ee9cf28507_22 (fen : Nat) :
    check_67ee9cf28507_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_67ee9cf28507_22 99999, check_67ee9cf28507_22 100000, check_67ee9cf28507_22 1000000, check_67ee9cf28507_22 1000001) =
    (false, true, true, false) := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第二十三条　违反本条例第十三条规定，敷设其他管道与电力电缆沟交叉通过未采取安全措施，危害电力设施安全的，由市电力主管部门责令限期改正，拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_67ee9cf28507_23 := inBand 500000 1000000
theorem rule_67ee9cf28507_23 (fen : Nat) :
    check_67ee9cf28507_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_67ee9cf28507_23 499999, check_67ee9cf28507_23 500000, check_67ee9cf28507_23 1000000, check_67ee9cf28507_23 1000001) =
    (false, true, true, false) := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第二十四条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_67ee9cf28507_24 := reached 20180101
theorem rule_67ee9cf28507_24 (d : Nat) (h : check_67ee9cf28507_24 d) (later : Nat) (le : d ≤ later) :
    check_67ee9cf28507_24 later := reached_later h le
example : ¬ check_67ee9cf28507_24 20171231 ∧ check_67ee9cf28507_24 20180101 := by
  unfold check_67ee9cf28507_24 reached
  decide

end LocalLaw.Supplement
