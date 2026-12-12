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

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文
第二十六条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_83e7f351f0e9_26 := reached 20210301
theorem rule_83e7f351f0e9_26 (d : Nat) (h : check_83e7f351f0e9_26 d) (later : Nat) (le : d ≤ later) :
    check_83e7f351f0e9_26 later := reached_later h le
example : ¬ check_83e7f351f0e9_26 20210228 ∧ check_83e7f351f0e9_26 20210301 := by
  unfold check_83e7f351f0e9_26 reached
  decide

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文
第三十五条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_22c08332ab1d_35 := reached 20241201
theorem rule_22c08332ab1d_35 (d : Nat) (h : check_22c08332ab1d_35 d) (later : Nat) (le : d ≤ later) :
    check_22c08332ab1d_35 later := reached_later h le
example : ¬ check_22c08332ab1d_35 20241130 ∧ check_22c08332ab1d_35 20241201 := by
  unfold check_22c08332ab1d_35 reached
  decide

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文
第十三条　国有独资、控股、参股单位有下列情形之一的，应当按照国家有关规定进行专利资产评估：
（一）转让专利申请权、专利权的；
（二）国有企事业单位作为法人在变更或终止前需要对专利资产作价的；
（三）以专利资产作价出资成立有限责任公司或股份有限公司的；
（四）拥有国有资产的中外合资企业开发的专利技术许可第三方实施的；
（五）以各种形式引进专利技术的；
（六）其他按国家规定应当进行专利资产评估的。
任一情形 · 「国有独资、控股、参股单位有下列情形之一的，应当按照国家有关规定进行专利资产评估：」
-/
def check_515045575a24_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_515045575a24_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_515045575a24_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_515045575a24_13, and_assoc]
example : (check_515045575a24_13 false false false false false false, check_515045575a24_13 false false false false false true, check_515045575a24_13 true false false false false false) =
    (false, true, true) := by decide

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文
第五十二条　违反本条例第十一条第二款规定，破坏村庄公共绿地或者损毁花木的，由区、县（市）城乡建设主管部门责令限期改正；逾期未改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b5495c42a799_52 := inBand 100000 500000
theorem rule_b5495c42a799_52 (fen : Nat) :
    check_b5495c42a799_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b5495c42a799_52 99999, check_b5495c42a799_52 100000, check_b5495c42a799_52 500000, check_b5495c42a799_52 500001) =
    (false, true, true, false) := by decide

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文
第五十三条　违反本条例第十三条第二款规定，擅自占用农村公路以外的农村道路、公共场所堆放物品的，由区、县（市）城乡建设主管部门责令限期改正；逾期未改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b5495c42a799_53 := inBand 100000 500000
theorem rule_b5495c42a799_53 (fen : Nat) :
    check_b5495c42a799_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b5495c42a799_53 99999, check_b5495c42a799_53 100000, check_b5495c42a799_53 500000, check_b5495c42a799_53 500001) =
    (false, true, true, false) := by decide

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文
第五十七条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_b5495c42a799_57 := reached 20230801
theorem rule_b5495c42a799_57 (d : Nat) (h : check_b5495c42a799_57 d) (later : Nat) (le : d ≤ later) :
    check_b5495c42a799_57 later := reached_later h le
example : ¬ check_b5495c42a799_57 20230731 ∧ check_b5495c42a799_57 20230801 := by
  unfold check_b5495c42a799_57 reached
  decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第十八条　交通建设工程完工后，建设单位应当及时组织交工验收。建设单位在组织交工验收前，应当委托具有相应资质的试验检测单位进行交工质量检测，并对工程质量进行评定，将检测和评定报告报送交通建设工程质量安全监督机构备案。
建设单位应当自交工验收合格之日起十五日内，将交工验收报告报送交通运输主管部门备案。交工验收合格的交通建设工程可以进行试运行（营）。
未按本条规定组织交工验收的，由交通运输主管部门责令限期改正，停止交通建设工程试运行（营）。
日数余量 · 「自交工验收合格之日起十五日内」
-/
def check_80fadcb6927e_18 := remaining .day 15
theorem rule_80fadcb6927e_18 (used : Nat) :
    (∃ r : Int, check_80fadcb6927e_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_80fadcb6927e_18 .day 14, check_80fadcb6927e_18 .day 15, check_80fadcb6927e_18 .day 16, check_80fadcb6927e_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第十九条　施工合同约定的缺陷责任期届满，建设单位应当及时委托具有相应资质的试验检测单位进行竣工质量检测，并对工程质量进行评定，将检测和评定报告报送交通建设工程质量安全监督机构备案。
交通建设工程正式投入使用前，建设单位应当完成竣工验收，并自竣工验收合格之日起十五日内，将竣工验收报告报送交通运输主管部门备案。
在竣工验收过程中发现违反有关工程质量管理规定行为的，由交通运输主管部门责令停止交通建设工程运行（营），并重新组织竣工验收。
规模较小、等级较低的交通建设工程可将交工验收和竣工验收合并进行。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_80fadcb6927e_19 := remaining .day 15
theorem rule_80fadcb6927e_19 (used : Nat) :
    (∃ r : Int, check_80fadcb6927e_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_80fadcb6927e_19 .day 14, check_80fadcb6927e_19 .day 15, check_80fadcb6927e_19 .day 16, check_80fadcb6927e_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第二十六条　交通建设工程实行招标的，建设单位应当在施工、监理合同签订后十五日内，将合同副本和有关中标价资料报送交通建设工程造价管理机构备案。
日数余量 · 「十五日内」
-/
def check_80fadcb6927e_26 := remaining .day 15
theorem rule_80fadcb6927e_26 (used : Nat) :
    (∃ r : Int, check_80fadcb6927e_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_80fadcb6927e_26 .day 14, check_80fadcb6927e_26 .day 15, check_80fadcb6927e_26 .day 16, check_80fadcb6927e_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第三十条　从事交通建设工程造价咨询业务的单位不得有下列行为：
（一）以其他从业单位的名义从事交通建设工程造价活动；
（二）允许他人以自己名义从事交通建设工程造价活动；
（三）使用本单位以外人员的执业印章或者专用章；
（四）转包工程造价咨询业务；
（五）伪造造价数据或者出具虚假造价咨询成果文件；
（六）同时接受招标人和投标人或者两个及以上投标人对同一工程项目的造价咨询业务。
禁止行为 · 「从事交通建设工程造价咨询业务的单位不得有下列行为：」
-/
def check_80fadcb6927e_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_80fadcb6927e_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_80fadcb6927e_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_80fadcb6927e_30, and_assoc]
example : (check_80fadcb6927e_30 false false false false false false, check_80fadcb6927e_30 false false false false false true, check_80fadcb6927e_30 true false false false false false) =
    (false, true, true) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第三十一条　交通建设工程造价执（从）业人员不得有下列行为：
（一）签署有虚假记载或者误导性陈述的造价咨询成果文件；
（二）在非实际执业单位注册；
（三）以个人名义承接造价咨询业务，允许他人以自己的名义从事造价咨询业务，或者冒用他人的名义签署造价咨询成果文件；
（四）同时在两个或者两个以上单位执业；
（五）涂改、倒卖、出租、出借或者以其他形式非法转让注册证书、执业印章、专用章。
禁止行为 · 「交通建设工程造价执（从）业人员不得有下列行为：」
-/
def check_80fadcb6927e_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_80fadcb6927e_31 (x1 x2 x3 x4 x5 : Bool) :
    check_80fadcb6927e_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_80fadcb6927e_31, and_assoc]
example : (check_80fadcb6927e_31 false false false false false, check_80fadcb6927e_31 false false false false true, check_80fadcb6927e_31 true false false false false) =
    (false, true, true) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第三十七条　施工监控单位违反本条例第十四条规定，有下列行为之一的，由交通建设工程质量安全监督机构责令限期改正；逾期不改正的，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款：
（一）未制定施工监控方案；
（二）未按照施工监控方案开展施工监控工作；
（三）未对涉及结构安全的施工环节提供安全预警的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_80fadcb6927e_37 := inBand 500000 2000000
theorem rule_80fadcb6927e_37 (fen : Nat) :
    check_80fadcb6927e_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_80fadcb6927e_37 499999, check_80fadcb6927e_37 500000, check_80fadcb6927e_37 2000000, check_80fadcb6927e_37 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第三十八条　相关从业单位违反本条例第十六条第一款规定，有下列行为之一的，由交通建设工程质量安全监督机构责令限期改正，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款：
（一）委托未取得相应资质等级的试验检测单位实施试验检测；
（二）送检试样弄虚作假。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_80fadcb6927e_38 := inBand 500000 2000000
theorem rule_80fadcb6927e_38 (fen : Nat) :
    check_80fadcb6927e_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_80fadcb6927e_38 499999, check_80fadcb6927e_38 500000, check_80fadcb6927e_38 2000000, check_80fadcb6927e_38 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第三十九条　试验检测单位或者其他单位和人员违反本条例规定，有下列行为之一的，由交通建设工程质量安全监督机构责令限期改正，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款：
（一）未取得资质或者超出资质等级许可的范围从事试验检测活动；
（二）涂改、倒卖、出租、出借、转让资质等级证书；
（三）伪造或者篡改试验检测数据，出具虚假试验检测报告或者鉴定结论。
试验检测单位违反计量认证管理的，按照有关法律、法规规定处理。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_80fadcb6927e_39 := inBand 500000 2000000
theorem rule_80fadcb6927e_39 (fen : Nat) :
    check_80fadcb6927e_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_80fadcb6927e_39 499999, check_80fadcb6927e_39 500000, check_80fadcb6927e_39 2000000, check_80fadcb6927e_39 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第四十条　施工单位违反本条例第十七条第二款规定，未经中间交工质量检测合格即进行下一道工序施工的，由交通建设工程质量安全监督机构责令限期改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_80fadcb6927e_40 := inBand 2000000 5000000
theorem rule_80fadcb6927e_40 (fen : Nat) :
    check_80fadcb6927e_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_80fadcb6927e_40 1999999, check_80fadcb6927e_40 2000000, check_80fadcb6927e_40 5000000, check_80fadcb6927e_40 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第四十一条　从业单位违反本条例第二十一条的规定，篡改、伪造交通建设工程资料的，由交通建设工程质量安全监督机构责令限期改正，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_80fadcb6927e_41 := inBand 500000 2000000
theorem rule_80fadcb6927e_41 (fen : Nat) :
    check_80fadcb6927e_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_80fadcb6927e_41 499999, check_80fadcb6927e_41 500000, check_80fadcb6927e_41 2000000, check_80fadcb6927e_41 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第四十二条　建设单位违反本条例第二十六条规定，未将合同副本和有关中标价资料报送备案的，由交通建设工程造价管理机构责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
建设单位违反本条例第二十八条规定，未将工程决算文件报送备案的，由交通建设工程造价管理机构责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_80fadcb6927e_42 := inBand 1000000 3000000
theorem rule_80fadcb6927e_42 (fen : Nat) :
    check_80fadcb6927e_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_80fadcb6927e_42 999999, check_80fadcb6927e_42 1000000, check_80fadcb6927e_42 3000000, check_80fadcb6927e_42 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第四十三条　从事造价咨询业务的单位违反本条例第三十条规定的，由交通建设工程造价管理机构责令限期改正，给予警告，没有违法所得的，并处一千元以上一万元以下罚款；有违法所得的，并处违法所得三倍以上但不超过五万元罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_80fadcb6927e_43 := inBand 100000 1000000
theorem rule_80fadcb6927e_43 (fen : Nat) :
    check_80fadcb6927e_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_80fadcb6927e_43 99999, check_80fadcb6927e_43 100000, check_80fadcb6927e_43 1000000, check_80fadcb6927e_43 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第四十四条　造价执（从）业人员违反本条例第三十一条规定的，由交通建设工程造价管理机构责令限期改正，给予警告，没有违法所得的，并处一千元以上一万元以下罚款；有违法所得的，并处违法所得三倍以上但不超过三万元罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_80fadcb6927e_44 := inBand 100000 1000000
theorem rule_80fadcb6927e_44 (fen : Nat) :
    check_80fadcb6927e_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_80fadcb6927e_44 99999, check_80fadcb6927e_44 100000, check_80fadcb6927e_44 1000000, check_80fadcb6927e_44 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第四十六条　交通运输主管部门、交通建设工程质量安全监督机构和交通建设工程造价管理机构的工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由有权机关按照管理权限给予处分：
（一）违反法律、法规规定的权限和程序实施行政许可与备案审查；
（二）未依法履行交通建设工程质量安全或者造价监督管理职责；
（三）违法要求缩短交通建设工程建设工期；
（四）发现违法行为或者接到对违法行为的举报后不依法进行查处；
（五）违法实施行政处罚和监督检查；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「交通运输主管部门、交通建设工程质量安全监督机构和交通建设工程造价管理机构的工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由有权机关按照管理权限给予处分：」
-/
def check_80fadcb6927e_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_80fadcb6927e_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_80fadcb6927e_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_80fadcb6927e_46, and_assoc]
example : (check_80fadcb6927e_46 false false false false false false, check_80fadcb6927e_46 false false false false false true, check_80fadcb6927e_46 true false false false false false) =
    (false, true, true) := by decide

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文
第二十八条　人民调解员有下列情形之一的，应当回避，纠纷当事人可以口头或者书面形式申请其回避：
（一）与本纠纷有利害关系；
（二）与本纠纷当事人有其他关系，可能影响对纠纷的公正调解的。
任一情形 · 「人民调解员有下列情形之一的，应当回避，纠纷当事人可以口头或者书面形式申请其回避：」
-/
def check_dffff1f9936f_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_dffff1f9936f_28 (x1 x2 : Bool) :
    check_dffff1f9936f_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_dffff1f9936f_28]
example : (check_dffff1f9936f_28 false false, check_dffff1f9936f_28 false true, check_dffff1f9936f_28 true false) =
    (false, true, true) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第二十八条　工资专项集体合同草案应当在十五个工作日内提交企业职工代表大会或者职工大会讨论。
企业职工代表大会或者职工大会讨论工资专项集体合同草案，应当有三分之二以上职工代表或者全体职工三分之二以上出席，并经职工代表大会全体代表过半数或者全体职工过半数同意通过。通过后的工资专项集体合同，由双方首席代表签字。
未获通过的，职工方应当提出修改方案，重新协商。重新协商达成一致的，工资专项集体合同草案应当在五个工作日内再次提交讨论和表决。
工作日数余量 · 「十五个工作日内」
-/
def check_e54f0ca5cc62_28 := remaining .workday 15
theorem rule_e54f0ca5cc62_28 (used : Nat) :
    (∃ r : Int, check_e54f0ca5cc62_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_e54f0ca5cc62_28 .workday 14, check_e54f0ca5cc62_28 .workday 15, check_e54f0ca5cc62_28 .workday 16, check_e54f0ca5cc62_28 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第二十九条　工资集体协商双方应当在一方发出工资集体协商要约之日起六十日内完成协商。
日数余量 · 「六十日内」
-/
def check_e54f0ca5cc62_29 := remaining .day 60
theorem rule_e54f0ca5cc62_29 (used : Nat) :
    (∃ r : Int, check_e54f0ca5cc62_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_e54f0ca5cc62_29 .day 59, check_e54f0ca5cc62_29 .day 60, check_e54f0ca5cc62_29 .day 61, check_e54f0ca5cc62_29 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第四十条　工资专项集体合同签订或者变更后，应当自双方首席代表签字之日起十日内，由企业方将工资专项集体合同及说明等材料报送有管辖权的人力资源和社会保障主管部门。人力资源和社会保障主管部门自收到工资专项集体合同之日起十五日内未提出异议的，工资专项集体合同即行生效；人力资源和社会保障主管部门提出异议的，签订工资专项集体合同的双方对提出异议的条款进行修订，重新报送人力资源和社会保障主管部门。
日数余量 · 「自双方首席代表签字之日起十日内」
-/
def check_e54f0ca5cc62_40 := remaining .day 10
theorem rule_e54f0ca5cc62_40 (used : Nat) :
    (∃ r : Int, check_e54f0ca5cc62_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e54f0ca5cc62_40 .day 9, check_e54f0ca5cc62_40 .day 10, check_e54f0ca5cc62_40 .day 11, check_e54f0ca5cc62_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第四十一条　企业、行业、区域应当在工资专项集体合同生效之日起五个工作日内向本企业、行业、区域全体职工公布工资专项集体合同。企业、行业、区域工会应当将生效的工资专项集体合同报送上一级工会。
工作日数余量 · 「五个工作日内」
-/
def check_e54f0ca5cc62_41 := remaining .workday 5
theorem rule_e54f0ca5cc62_41 (used : Nat) :
    (∃ r : Int, check_e54f0ca5cc62_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e54f0ca5cc62_41 .workday 4, check_e54f0ca5cc62_41 .workday 5, check_e54f0ca5cc62_41 .workday 6, check_e54f0ca5cc62_41 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第四十六条　企业有下列情形之一的，由人力资源和社会保障主管部门给予警告，责令其限期改正：
（一）违反本条例第二十四条第一款规定，拒绝或者拖延职工方工资集体协商要求的；
（二）违反本条例第二十五条第二款规定，不提供或者不如实提供工资集体协商有关真实情况和信息资料的；
（三）违反本条例第三十六条规定，拒不履行工资专项集体合同的；
（四）违反本条例第四十条规定，未按规定报送人力资源和社会保障主管部门的。
任一情形 · 「企业有下列情形之一的，由人力资源和社会保障主管部门给予警告，责令其限期改正：」
-/
def check_e54f0ca5cc62_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e54f0ca5cc62_46 (x1 x2 x3 x4 : Bool) :
    check_e54f0ca5cc62_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e54f0ca5cc62_46, and_assoc]
example : (check_e54f0ca5cc62_46 false false false false, check_e54f0ca5cc62_46 false false false true, check_e54f0ca5cc62_46 true false false false) =
    (false, true, true) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第四十七条　企业有下列情形之一的，由人力资源和社会保障主管部门给予警告，责令其限期改正；逾期不改正的，对该企业处一万元以上三万元以下罚款，并可以对该企业法定代表人或者主要负责人处二千元以上五千元以下罚款：
（一）违反本条例第二十八条第二款规定，企业方首席代表拒绝在工资专项集体合同上签字的；
（二）违反本条例第二十九条规定，企业方无正当理由未在六十日内完成协商的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e54f0ca5cc62_47 := inBand 1000000 3000000
theorem rule_e54f0ca5cc62_47 (fen : Nat) :
    check_e54f0ca5cc62_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e54f0ca5cc62_47 999999, check_e54f0ca5cc62_47 1000000, check_e54f0ca5cc62_47 3000000, check_e54f0ca5cc62_47 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文
第二十七条　在会展活动期间，参展单位不得有下列行为：
（一）从事与会展名称、内容不符的活动；
（二）进行虚假宣传；
（三）展示、展销假冒伪劣商品；
（四）侵犯他人知识产权；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在会展活动期间，参展单位不得有下列行为：」
-/
def check_4334ea68a10f_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4334ea68a10f_27 (x1 x2 x3 x4 x5 : Bool) :
    check_4334ea68a10f_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4334ea68a10f_27, and_assoc]
example : (check_4334ea68a10f_27 false false false false false, check_4334ea68a10f_27 false false false false true, check_4334ea68a10f_27 true false false false false) =
    (false, true, true) := by decide

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文
第三十条　本条例自2017年12月1日起施行。
施行日 · 「本条例自2017年12月1日起施行。」
-/
def check_4334ea68a10f_30 := reached 20171201
theorem rule_4334ea68a10f_30 (d : Nat) (h : check_4334ea68a10f_30 d) (later : Nat) (le : d ≤ later) :
    check_4334ea68a10f_30 later := reached_later h le
example : ¬ check_4334ea68a10f_30 20171130 ∧ check_4334ea68a10f_30 20171201 := by
  unfold check_4334ea68a10f_30 reached
  decide

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文
第五十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_abe2750c26eb_50 := reached 20260501
theorem rule_abe2750c26eb_50 (d : Nat) (h : check_abe2750c26eb_50 d) (later : Nat) (le : d ≤ later) :
    check_abe2750c26eb_50 later := reached_later h le
example : ¬ check_abe2750c26eb_50 20260430 ∧ check_abe2750c26eb_50 20260501 := by
  unfold check_abe2750c26eb_50 reached
  decide

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文
第五十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_f7979d994ea1_54 := reached 20260101
theorem rule_f7979d994ea1_54 (d : Nat) (h : check_f7979d994ea1_54 d) (later : Nat) (le : d ≤ later) :
    check_f7979d994ea1_54 later := reached_later h le
example : ¬ check_f7979d994ea1_54 20251231 ∧ check_f7979d994ea1_54 20260101 := by
  unfold check_f7979d994ea1_54 reached
  decide

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文
第二十六条　违反本条例第十条第一款规定，经营者或者管理者未履行职责的，由有关控烟监管部门责令限期改正，可以处二千元以上五千元以下罚款；逾期不改正的，处五千元以上二万元以下罚款。互联网上网服务营业场所经营单位在其经营场所发现吸烟不予制止，或者未悬挂禁止吸烟标识的，由公安机关、文化行政管理部门依照《互联网上网服务营业场所管理条例》的相关规定处理。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_7fbaf7880c02_26 := inBand 200000 500000
theorem rule_7fbaf7880c02_26 (fen : Nat) :
    check_7fbaf7880c02_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_7fbaf7880c02_26 199999, check_7fbaf7880c02_26 200000, check_7fbaf7880c02_26 500000, check_7fbaf7880c02_26 500001) =
    (false, true, true, false) := by decide

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文
第二十八条　违反本条例第十九条第一款规定，通过自动售货机等可以直接选取烟草制品的方式销售烟草制品的，由市场监督管理部门责令改正，没收违法所得，处二万元以上五万元以下罚款。
违反本条例第十九条第二款规定，通过互联网、移动通讯等信息网络销售烟草制品的，由市场监督管理部门责令改正，没收违法所得，处五万元以上二十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_7fbaf7880c02_28 := inBand 2000000 5000000
theorem rule_7fbaf7880c02_28 (fen : Nat) :
    check_7fbaf7880c02_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_7fbaf7880c02_28 1999999, check_7fbaf7880c02_28 2000000, check_7fbaf7880c02_28 5000000, check_7fbaf7880c02_28 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文
第二十九条　违反本条例第二十条第二款规定，向未成年人销售烟草制品的，由市场监督管理部门责令改正，处一万元以上三万元以下罚款。
违反本条例第二十条第三款规定，经营者未在营业场所显著位置设置吸烟有害健康或者不向未成年人销售烟草制品的标识的，由市场监督管理部门责令改正，处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7fbaf7880c02_29 := inBand 1000000 3000000
theorem rule_7fbaf7880c02_29 (fen : Nat) :
    check_7fbaf7880c02_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7fbaf7880c02_29 999999, check_7fbaf7880c02_29 1000000, check_7fbaf7880c02_29 3000000, check_7fbaf7880c02_29 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文
第三十五条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_7fbaf7880c02_35 := reached 20190101
theorem rule_7fbaf7880c02_35 (d : Nat) (h : check_7fbaf7880c02_35 d) (later : Nat) (le : d ≤ later) :
    check_7fbaf7880c02_35 later := reached_later h le
example : ¬ check_7fbaf7880c02_35 20181231 ∧ check_7fbaf7880c02_35 20190101 := by
  unfold check_7fbaf7880c02_35 reached
  decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第三十二条　经营者取得公共汽车客运线路营运权，应当具备下列条件：
（一）取得从事公共汽车客运业务的企业法人营业执照；
（二）具有与经营规模相适应的营运车辆或者相应的车辆购置资金；
（三）符合线路营运要求的场站等设施；
（四）具有合理、可行的线路营运方案；
（五）具有健全的安全生产管理、服务质量保障等营运管理制度；
（六）具有相应的管理人员和依照国家和行业有关规定培训合格的驾驶员、乘务员、调度员、站务员等从业人员；
（七）法律、法规规定的其他条件。
全部条件 · 「经营者取得公共汽车客运线路营运权，应当具备下列条件：」
-/
def check_817154cf3755_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_817154cf3755_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_817154cf3755_32 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_817154cf3755_32, and_assoc]
example : (check_817154cf3755_32 true true true true true true true, check_817154cf3755_32 true true true true true true false, check_817154cf3755_32 false true true true true true true) =
    (true, false, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第三十四条　公共汽车客运经营者在营运期内不得擅自停业、歇业或者暂停、终止营运，不得擅自转让线路营运权。
公共汽车客运经营者要求停业、歇业或者暂停、终止营运的，应当提前九十日向道路运输管理机构提出书面申请；道路运输管理机构应当自收到申请之日起六十日内作出决定。
日数余量 · 「自收到申请之日起六十日内」
-/
def check_817154cf3755_34 := remaining .day 60
theorem rule_817154cf3755_34 (used : Nat) :
    (∃ r : Int, check_817154cf3755_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_817154cf3755_34 .day 59, check_817154cf3755_34 .day 60, check_817154cf3755_34 .day 61, check_817154cf3755_34 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第四十一条　公共汽车客运经营者投入营运的车辆应当取得道路运输管理机构核发的车辆营运证。取得车辆营运证的车辆应当符合下列条件：
（一）车辆整洁、标志标识清晰；
（二）车辆综合性能技术等级符合有关规定，污染物排放符合国家标准并达到本市的要求；
（三）配置车辆视频监控设施，在规定的位置配置应急逃生窗、安全锤等应急设施；
（四）设置老、弱、病、残、孕和怀抱婴幼儿的乘客专用座位；
（五）在规定位置张贴线路走向示意图、营运收费标准、禁烟标志、乘坐规则和投诉联系方式；
（六）车载电子刷卡机或者投币设施的使用功能正常，价格设置或者标识正确。
全部条件 · 「取得车辆营运证的车辆应当符合下列条件：」
-/
def check_817154cf3755_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_817154cf3755_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_817154cf3755_41 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_817154cf3755_41, and_assoc]
example : (check_817154cf3755_41 true true true true true true, check_817154cf3755_41 true true true true true false, check_817154cf3755_41 false true true true true true) =
    (true, false, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第四十七条　有下列情形之一的，公共汽车客运经营者应当按照交通运输主管部门的要求，及时组织车辆、人员进行运输：
（一）主要客运集散点运力严重不足的；
（二）举行重大社会活动的；
（三）发生突发事件需要应急疏散的；
（四）其他需要应急运输的情形。
任一情形 · 「有下列情形之一的，公共汽车客运经营者应当按照交通运输主管部门的要求，及时组织车辆、人员进行运输：」
-/
def check_817154cf3755_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_817154cf3755_47 (x1 x2 x3 x4 : Bool) :
    check_817154cf3755_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_817154cf3755_47, and_assoc]
example : (check_817154cf3755_47 false false false false, check_817154cf3755_47 false false false true, check_817154cf3755_47 true false false false) =
    (false, true, true) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第五十七条　违反本条例规定，公共汽车客运经营者有下列行为之一的，由道路运输管理机构责令限期改正；逾期未改正的，处三百元以上三千元以下罚款；情节严重的，可以吊销经营许可证：
（一）未按照第二十一条规定设置站牌的；
（二）未按照第二十二条第一款规定设置电车供电设施保护标志的。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_817154cf3755_57 := inBand 30000 300000
theorem rule_817154cf3755_57 (fen : Nat) :
    check_817154cf3755_57 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_817154cf3755_57 29999, check_817154cf3755_57 30000, check_817154cf3755_57 300000, check_817154cf3755_57 300001) =
    (false, true, true, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第五十八条　违反本条例规定，有下列行为之一的，由城市管理行政执法机关责令停止违法行为，处五千元以上五万元以下罚款：
（一）违反第二十二条第二款规定，从事危害电车供电设施安全行为的；
（二）违反第二十三条规定，从事建设工程施工影响电车供电设施安全的；
（三）违反第二十四条规定，运输物体高度超过电车触线网、馈线网的；
（四）违反第二十六条第一款第（一）、（三）、（四）项规定，损害公共汽车客运服务设施或者影响其正常运行的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_817154cf3755_58 := inBand 500000 5000000
theorem rule_817154cf3755_58 (fen : Nat) :
    check_817154cf3755_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_817154cf3755_58 499999, check_817154cf3755_58 500000, check_817154cf3755_58 5000000, check_817154cf3755_58 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第五十九条　违反本条例第三十四条规定，公共汽车客运经营者擅自转让线路营运权，未经批准擅自停业、歇业或者暂停、终止营运的，由道路运输管理机构责令停止违法行为，限期改正，可以处五千元以上五万元以下罚款；情节严重的，可以吊销经营许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_817154cf3755_59 := inBand 500000 5000000
theorem rule_817154cf3755_59 (fen : Nat) :
    check_817154cf3755_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_817154cf3755_59 499999, check_817154cf3755_59 500000, check_817154cf3755_59 5000000, check_817154cf3755_59 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第六十一条　驾驶员、乘务员有违反本条例第四十三条规定行为的，由道路运输管理机构处以警告，或者五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_817154cf3755_61 := inBand 5000 50000
theorem rule_817154cf3755_61 (fen : Nat) :
    check_817154cf3755_61 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_817154cf3755_61 4999, check_817154cf3755_61 5000, check_817154cf3755_61 50000, check_817154cf3755_61 50001) =
    (false, true, true, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第六十二条　交通运输主管部门、道路运输管理机构及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关给予行政处分：
（一）违法实施行政许可的；
（二）违法实施行政处罚的；
（三）违反本条例规定，未履行监督管理职责的；
（四）违反本条例规定，接到投诉、申诉后未依法处理、答复，造成不良社会影响或者严重后果的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「交通运输主管部门、道路运输管理机构及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关给予行政处分：」
-/
def check_817154cf3755_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_817154cf3755_62 (x1 x2 x3 x4 x5 : Bool) :
    check_817154cf3755_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_817154cf3755_62, and_assoc]
example : (check_817154cf3755_62 false false false false false, check_817154cf3755_62 false false false false true, check_817154cf3755_62 true false false false false) =
    (false, true, true) := by decide

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文
第三十一条　公园内禁止下列行为：
（一）兜售物品、乞讨、堆放杂物、晾晒衣物、擅自张贴或设置标语或户外广告等有碍园容的，在凳、椅、亭、廊等处躺卧妨碍他人游憩的；
（二）随地吐痰、便溺，乱扔瓜皮果壳、纸屑、烟蒂、包装袋（盒）等废弃物，焚烧树叶、垃圾，倾倒废土、废渣及其他有碍公园环境卫生的；
（三）算命、占卜等封建迷信活动的；
（四）擅自攀登、移动、刻划、涂污或损坏围栏、亭、廊、雕塑、标牌及其他公园设施的；
（五）擅自采石取土、攀折花草树木、采摘果实或毁坏草坪、植被等损毁绿化的；
（六）未经许可捕捉野生动物、捕捞水生动植物或伤害展出动物的；
（七）法律法规禁止的其他行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_f8c0ebd8656b_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f8c0ebd8656b_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f8c0ebd8656b_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f8c0ebd8656b_31, and_assoc]
example : (check_f8c0ebd8656b_31 false false false false false false false, check_f8c0ebd8656b_31 false false false false false false true, check_f8c0ebd8656b_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文
第三十三条　违反本条例规定，有下列行为之一的，由市、区公园行政主管部门责令其限期改正，并可按以下规定处以罚款：
（一）公园建设项目竣工后，未按规定进行验收或验收不合格交付使用的，处一万元以上五万元以下的罚款；
（二）未按规定批准，在公园内举办公众活动的，处二千元以上一万元以下的罚款；
（三）公园设施存在在安全隐患不排除的，处一千元以上一万元以下罚款；
（四）枯树枯枝、残败花卉、地被杂草不及时修整的，未按规定时间开放或擅自停止开放公园的，处二百元以上二千元以下罚款；
（五）车辆未经允许进入公园的，或经允许进入公园的车辆行驶、停放影响他人游览的，处二百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市、区公园行政主管部门责令其限期改正，并可按以下规定处以罚款：」
-/
def check_f8c0ebd8656b_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f8c0ebd8656b_33 (x1 x2 x3 x4 x5 : Bool) :
    check_f8c0ebd8656b_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f8c0ebd8656b_33, and_assoc]
example : (check_f8c0ebd8656b_33 false false false false false, check_f8c0ebd8656b_33 false false false false true, check_f8c0ebd8656b_33 true false false false false) =
    (false, true, true) := by decide

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文
第三十四条　违反本条例规定，有下列行为之一的，分别由市、区公园行政主管部门责令其限期改正，并按以下规定予以处罚：
（一）经营活动不向公众开放的，处二千元以上一万元以下的罚款；
（二）经营者擅自扩大经营面积、搭建经营设施的，处二百元以上二千元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，分别由市、区公园行政主管部门责令其限期改正，并按以下规定予以处罚：」
-/
def check_f8c0ebd8656b_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f8c0ebd8656b_34 (x1 x2 : Bool) :
    check_f8c0ebd8656b_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f8c0ebd8656b_34]
example : (check_f8c0ebd8656b_34 false false, check_f8c0ebd8656b_34 false true, check_f8c0ebd8656b_34 true false) =
    (false, true, true) := by decide

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文
第三十五条　违反本条例规定，有下列行为之一的，由市、区公园行政主管部门责令其改正，拒不改正的，可按以下规定予以处罚；造成损失的，应予以赔偿：
（一）兜售物品的，在凳、椅、亭、廊等处躺卧妨碍他人游憩的，可处以二十元以上二百元以下的罚款；
（二）逃票或使用假票的，擅自攀登、移动或损坏围栏、亭、廊、雕塑、标牌及其他公园设施的，擅自捕捞水生动植物或伤害展出动物的，可处以五十元以上五百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_f8c0ebd8656b_35 := inBand 2000 20000
theorem rule_f8c0ebd8656b_35 (fen : Nat) :
    check_f8c0ebd8656b_35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_f8c0ebd8656b_35 1999, check_f8c0ebd8656b_35 2000, check_f8c0ebd8656b_35 20000, check_f8c0ebd8656b_35 20001) =
    (false, true, true, false) := by decide

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文
第十二条　有下列情形之一的，不得录用为警务辅助人员：
（一）受过刑事处罚或者涉嫌犯罪尚未查清的；
（二）曾因吸毒、卖淫嫖娼、赌博等行为受过行政处罚的；
（三）曾被行政拘留、司法拘留、收容教养的；
（四）因违法违纪被开除、辞退或者解聘的；
（五）国家规定不适合从事警务辅助工作的其他情形。
任一情形 · 「有下列情形之一的，不得录用为警务辅助人员：」
-/
def check_b9024af08017_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b9024af08017_12 (x1 x2 x3 x4 x5 : Bool) :
    check_b9024af08017_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b9024af08017_12, and_assoc]
example : (check_b9024af08017_12 false false false false false, check_b9024af08017_12 false false false false true, check_b9024af08017_12 true false false false false) =
    (false, true, true) := by decide

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文
第二十条　警务辅助人员有下列情形之一的，公安机关可以依法解除劳动合同：
（一）在试用期内被证明不符合录用条件的；
（二）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（三）严重违反警务辅助人员管理规章制度的；
（四）严重失职给公安机关造成重大损害或者不良影响的；
（五）被依法追究刑事责任的；
（六）法律、行政法规规定可以解除劳动合同的其他情形。
任一情形 · 「警务辅助人员有下列情形之一的，公安机关可以依法解除劳动合同：」
-/
def check_b9024af08017_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b9024af08017_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b9024af08017_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b9024af08017_20, and_assoc]
example : (check_b9024af08017_20 false false false false false false, check_b9024af08017_20 false false false false false true, check_b9024af08017_20 true false false false false false) =
    (false, true, true) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文
第九条　新建、改建公路沿线的区、县（市）人民政府，应当自公路初步设计批准之日起三十日内，依照《公路安全保护条例》的有关规定划定该公路建筑控制区的范围，并向社会公告。自公告之日起，对在公路建筑控制区内申请新建与公路保护无关的建筑物和地面构筑物的，或者申请扩建公路建筑控制区划定前已经合法修建的建筑物和地面构筑物的，城乡规划、国土资源和建设等行政管理部门应当不予许可。
各等级公路交叉、重叠的，按照较高等级的公路划定建筑控制区的范围。
日数余量 · 「自公路初步设计批准之日起三十日内」
-/
def check_a731c7e7d414_9 := remaining .day 30
theorem rule_a731c7e7d414_9 (used : Nat) :
    (∃ r : Int, check_a731c7e7d414_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a731c7e7d414_9 .day 29, check_a731c7e7d414_9 .day 30, check_a731c7e7d414_9 .day 31, check_a731c7e7d414_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文
第四十一条　违反本条例第十七条规定，公路养护作业单位未按照国家和省、市交通运输主管部门制定的技术规范、养护规定进行养护作业的,由公路管理机构责令改正，处一万元以上五万元以下的罚款；逾期未改正的,公路管理机构、乡级人民政府应当依法解除公路养护合同，对于经营性公路，公路管理机构可以建议收费公路经营企业依法解除公路养护合同。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a731c7e7d414_41 := inBand 1000000 5000000
theorem rule_a731c7e7d414_41 (fen : Nat) :
    check_a731c7e7d414_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a731c7e7d414_41 999999, check_a731c7e7d414_41 1000000, check_a731c7e7d414_41 5000000, check_a731c7e7d414_41 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文
第四十二条　违反本条例第二十八条第一款的规定，擅自设置或者变更公路交通标志标线的，由公路管理机构责令限期改正，可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a731c7e7d414_42 := inBand 200000 2000000
theorem rule_a731c7e7d414_42 (fen : Nat) :
    check_a731c7e7d414_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a731c7e7d414_42 199999, check_a731c7e7d414_42 200000, check_a731c7e7d414_42 2000000, check_a731c7e7d414_42 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文
第四十三条　违反本条例第三十七条规定，收费公路经营企业未开足收费道口，造成已开放道口（不含电子不停车收费道口）平均滞留十台以上车辆待交费的，由公路管理机构责令立即改正；拒不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_a731c7e7d414_43 := inBand 200000 1000000
theorem rule_a731c7e7d414_43 (fen : Nat) :
    check_a731c7e7d414_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a731c7e7d414_43 199999, check_a731c7e7d414_43 200000, check_a731c7e7d414_43 1000000, check_a731c7e7d414_43 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文
第四十四条　交通运输主管部门、公路管理机构及其他有关部门工作人员有下列行为之一的，由所在单位、上级主管部门或者监察机关依法给予行政处分：
（一）违反法律、法规规定的权限和程序实施行政许可的；
（二）违法实施行政处罚或者监督检查的；
（三）未及时采取措施处理公路坍塌、坑槽、隆起等损毁的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「交通运输主管部门、公路管理机构及其他有关部门工作人员有下列行为之一的，由所在单位、上级主管部门或者监察机关依法给予行政处分：」
-/
def check_a731c7e7d414_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a731c7e7d414_44 (x1 x2 x3 x4 : Bool) :
    check_a731c7e7d414_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a731c7e7d414_44, and_assoc]
example : (check_a731c7e7d414_44 false false false false, check_a731c7e7d414_44 false false false true, check_a731c7e7d414_44 true false false false) =
    (false, true, true) := by decide

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文
第四十五条　违反本条例第三十条第一款规定，负责农村公路日常养护的单位或者个人未按照规定开展农村公路路况巡查，或者发现农村公路损坏、污染及其他影响正常通行的情况未按照规定处理、报告的，对单位，依照国家有关规定进行处理；对个人，由区、县（市）交通运输主管部门处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_70255d153d62_45 := inBand 50000 200000
theorem rule_70255d153d62_45 (fen : Nat) :
    check_70255d153d62_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_70255d153d62_45 49999, check_70255d153d62_45 50000, check_70255d153d62_45 200000, check_70255d153d62_45 200001) =
    (false, true, true, false) := by decide

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文
第四十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_70255d153d62_49 := reached 20240301
theorem rule_70255d153d62_49 (d : Nat) (h : check_70255d153d62_49 d) (later : Nat) (le : d ≤ later) :
    check_70255d153d62_49 later := reached_later h le
example : ¬ check_70255d153d62_49 20240229 ∧ check_70255d153d62_49 20240301 := by
  unfold check_70255d153d62_49 reached
  decide

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文
第六条　涉及本集体经济组织及其成员利益的重大财务事项，农村集体经济组织成员大会的执行机构应当听取本集体经济组织成员的意见建议，提交农村集体经济组织成员大会或者成员大会授权的成员代表大会（以下简称成员大会或者成员代表大会）表决。按照国家、省和市的有关规定，应当经乡镇、街道党的基层委员会、村党组织或者农村集体经济组织的党组织研究的，或者应当经村务联席会议讨论的，从其规定。
前款规定的重大财务事项包括：
（一）年度财务计划的编制和调整；
（二）对外投资和集体资产的开发、转让、发包、租赁等；
（三）收益分配方案；
（四）非经营性支出限额；
（五）财务支出审批制度；
（六）其他由区、县（市）人民政府依法确定的重大财务事项。
经成员大会或者成员代表大会依法表决通过的重大财务事项，应当形成书面决议。农村集体经济组织成员大会的执行机构组织实施。农村集体经济组织成员大会的监督机构进行监督。
重大财务事项的书面决议和实施结果应当在五日内报区、县（市）农业农村主管部门和乡镇人民政府、街道办事处备案。
日数余量 · 「五日内」
-/
def check_e52333f8db5c_6 := remaining .day 5
theorem rule_e52333f8db5c_6 (used : Nat) :
    (∃ r : Int, check_e52333f8db5c_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e52333f8db5c_6 .day 4, check_e52333f8db5c_6 .day 5, check_e52333f8db5c_6 .day 6, check_e52333f8db5c_6 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文
第二十一条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_e52333f8db5c_21 := reached 20240101
theorem rule_e52333f8db5c_21 (d : Nat) (h : check_e52333f8db5c_21 d) (later : Nat) (le : d ≤ later) :
    check_e52333f8db5c_21 later := reached_later h le
example : ¬ check_e52333f8db5c_21 20231231 ∧ check_e52333f8db5c_21 20240101 := by
  unfold check_e52333f8db5c_21 reached
  decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第三十六条　城乡建设中发现有保护价值的建筑物、构筑物的，施工单位应当立即停止拆除或者施工，采取临时保护措施，并报告建设单位，建设单位应当及时向所在地的区、县（市）名城保护主管部门报告。
名城保护主管部门接到报告后，应当在十个工作日内组织进行评估。建筑物、构筑物经评估不具有历史文化价值的，名城保护主管部门应当通知有关单位恢复建设活动。建设单位、施工单位及时采取有效保护措施并报告的，名城保护等相关部门应当向其提供必要的帮助。
工作日数余量 · 「十个工作日内」
-/
def check_f480ea87c881_36 := remaining .workday 10
theorem rule_f480ea87c881_36 (used : Nat) :
    (∃ r : Int, check_f480ea87c881_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f480ea87c881_36 .workday 9, check_f480ea87c881_36 .workday 10, check_f480ea87c881_36 .workday 11, check_f480ea87c881_36 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第四十七条　违反本条例第二十七条的规定，在历史风貌区保护范围内进行的建设活动不符合保护规划要求，造成传统格局、历史风貌被破坏的，由名城保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处五十万元以上一百万元以下的罚款，对个人处五万元以上十万元以下的罚款，有违法所得的，并处没收违法所得。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_f480ea87c881_47 := inBand 50000000 100000000
theorem rule_f480ea87c881_47 (fen : Nat) :
    check_f480ea87c881_47 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_f480ea87c881_47 49999999, check_f480ea87c881_47 50000000, check_f480ea87c881_47 100000000, check_f480ea87c881_47 100000001) =
    (false, true, true, false) := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第四十九条　违反本条例第三十条第三款的规定，擅自设置、移动、涂改或者损毁历史风貌区、历史建筑、传统风貌建筑保护标志的，由名城保护主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f480ea87c881_49 := inBand 1000000 5000000
theorem rule_f480ea87c881_49 (fen : Nat) :
    check_f480ea87c881_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f480ea87c881_49 999999, check_f480ea87c881_49 1000000, check_f480ea87c881_49 5000000, check_f480ea87c881_49 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第五十条　违反本条例第三十二条第一款第二项的规定，未将实施方案报名城保护主管部门备案的，由区、县（市）名城保护主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f480ea87c881_50 := inBand 1000000 5000000
theorem rule_f480ea87c881_50 (fen : Nat) :
    check_f480ea87c881_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f480ea87c881_50 999999, check_f480ea87c881_50 1000000, check_f480ea87c881_50 5000000, check_f480ea87c881_50 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第五十一条　违反本条例第三十四条第二款的规定，损坏传统风貌建筑主要外部风貌、特色构件的，由名城保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状、不采取其他补救措施的，对单位处五万元以上十万元的罚款，对个人处一万元以上五万元以下的罚款，有违法所得的，并处没收违法所得。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f480ea87c881_51 := inBand 1000000 5000000
theorem rule_f480ea87c881_51 (fen : Nat) :
    check_f480ea87c881_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f480ea87c881_51 999999, check_f480ea87c881_51 1000000, check_f480ea87c881_51 5000000, check_f480ea87c881_51 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第五十二条　违反本条例第三十五条第四款的规定，损坏预保护对象，造成破坏性影响的，由名城保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；造成预保护对象损毁、灭失等严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处二万元以上十万元以下的罚款，有违法所得的，并处没收违法所得。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_f480ea87c881_52 := inBand 10000000 20000000
theorem rule_f480ea87c881_52 (fen : Nat) :
    check_f480ea87c881_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_f480ea87c881_52 9999999, check_f480ea87c881_52 10000000, check_f480ea87c881_52 20000000, check_f480ea87c881_52 20000001) =
    (false, true, true, false) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第十四条　房屋征收部门应当对房屋征收范围内的下列事项组织调查登记，被征收人应当予以配合：
（一）房屋的区位、用途、建筑面积；
（二）房屋的权属及抵押情况；
（三）其他与房屋征收与补偿工作有关的事项。
调查结果由房屋征收部门在房屋征收范围内公布，但是房屋抵押情况除外。
被征收人对调查结果有异议的，应当自调查结果公布之日起十五日内向房屋征收部门提出。房屋征收部门应当自收到被征收人异议之日起十五日内予以核实，并书面答复被征收人。
日数余量 · 「自调查结果公布之日起十五日内」
-/
def check_054605e2efb7_14 := remaining .day 15
theorem rule_054605e2efb7_14 (used : Nat) :
    (∃ r : Int, check_054605e2efb7_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_054605e2efb7_14 .day 14, check_054605e2efb7_14 .day 15, check_054605e2efb7_14 .day 16, check_054605e2efb7_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第二十七条　房地产价格评估机构应当向房屋征收部门提供委托评估范围内被征收房屋的分户评估报告和整体评估报告。房屋征收部门应当向被征收人转交分户评估报告。
被征收人或者房屋征收部门对估价结果有异议的，应当自收到评估报告之日起十日内，向出具评估报告的房地产价格评估机构书面申请复核评估。复核评估不收取费用。
被征收人或者房屋征收部门对房地产价格评估机构的复核结果有异议的，应当自收到复核结果之日起十日内，向房地产价格评估专家委员会申请鉴定。
日数余量 · 「自收到评估报告之日起十日内」
-/
def check_054605e2efb7_27 := remaining .day 10
theorem rule_054605e2efb7_27 (used : Nat) :
    (∃ r : Int, check_054605e2efb7_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_054605e2efb7_27 .day 9, check_054605e2efb7_27 .day 10, check_054605e2efb7_27 .day 11, check_054605e2efb7_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第三十一条　征收设有抵押权的房屋，房屋征收部门应当在房屋征收决定公告之日起十日内，将房屋征收决定告知抵押权人。
日数余量 · 「十日内」
-/
def check_054605e2efb7_31 := remaining .day 10
theorem rule_054605e2efb7_31 (used : Nat) :
    (∃ r : Int, check_054605e2efb7_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_054605e2efb7_31 .day 9, check_054605e2efb7_31 .day 10, check_054605e2efb7_31 .day 11, check_054605e2efb7_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第四十条　房屋征收部门与被征收人、公房管理部门直管公房或者单位自管公房的承租人在征收补偿方案确定的签约期限内达不成补偿协议，或者被征收房屋所有权人不明确的，由房屋征收部门向作出房屋征收决定的市或者区、县（市）人民政府提出补偿决定方案。补偿决定方案应当包括货币补偿和房屋产权调换两种补偿方式及相应的补偿标准。
作出房屋征收决定的市或者区、县（市）人民政府应当对补偿决定方案进行审查，并将补偿决定方案送达被征收人，同时书面告知被征收人应当自补偿决定方案送达之日起十五日内，提出意见并选择补偿方式；被征收人逾期不选择补偿方式的，补偿方式由补偿决定确定，但是征收住宅房屋的，补偿方式应当确定为房屋产权调换方式。
因被征收房屋所有权人不明确而作出补偿决定的，房屋征收部门应当对被征收房屋作出勘察记录，并向公证机构办理保全证据公证。
日数余量 · 「自补偿决定方案送达之日起十五日内」
-/
def check_054605e2efb7_40 := remaining .day 15
theorem rule_054605e2efb7_40 (used : Nat) :
    (∃ r : Int, check_054605e2efb7_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_054605e2efb7_40 .day 14, check_054605e2efb7_40 .day 15, check_054605e2efb7_40 .day 16, check_054605e2efb7_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文
第二十三条　地名经依法批准的为标准地名，由各级地名主管部门核发《地名使用批准书》。
地名命名、更名后，各级地名主管部门应当在三十个工作日内编制新旧地名对照表抄送各有关主管部门。
工作日数余量 · 「三十个工作日内」
-/
def check_de0b118bafec_23 := remaining .workday 30
theorem rule_de0b118bafec_23 (used : Nat) :
    (∃ r : Int, check_de0b118bafec_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_de0b118bafec_23 .workday 29, check_de0b118bafec_23 .workday 30, check_de0b118bafec_23 .workday 31, check_de0b118bafec_23 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第五十条　建设单位或者个人未经市、县（市）人民政府城乡规划主管部门验线合格，擅自开工建设的，由市、县（市）人民政府城乡规划主管部门责令停止建设，限期改正，并处一万元以上三万元以下罚款。
建设单位或者个人未按照规定在施工现场设置建设工程规划告示牌或者在工程建设期间未保持告示牌设置完好的，由市、县（市）人民政府城乡规划主管部门责令限期改正，并可处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6e1d1f706004_50 := inBand 1000000 3000000
theorem rule_6e1d1f706004_50 (fen : Nat) :
    check_6e1d1f706004_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6e1d1f706004_50 999999, check_6e1d1f706004_50 1000000, check_6e1d1f706004_50 3000000, check_6e1d1f706004_50 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第五十一条　建设单位或者个人未取得建设工程规划核实确认书组织建设工程竣工验收的，由市、县（市）人民政府城乡规划主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_6e1d1f706004_51 := inBand 5000000 20000000
theorem rule_6e1d1f706004_51 (fen : Nat) :
    check_6e1d1f706004_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6e1d1f706004_51 4999999, check_6e1d1f706004_51 5000000, check_6e1d1f706004_51 20000000, check_6e1d1f706004_51 20000001) =
    (false, true, true, false) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第五十二条　房屋所有权人擅自改变房屋用途的，由市、县（市）人民政府城乡规划主管部门责令房屋所有权人限期改正，没收违法所得，对个人并处二千元以上二万元以下罚款，对单位并处一万元以上十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6e1d1f706004_52 := inBand 200000 2000000
theorem rule_6e1d1f706004_52 (fen : Nat) :
    check_6e1d1f706004_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6e1d1f706004_52 199999, check_6e1d1f706004_52 200000, check_6e1d1f706004_52 2000000, check_6e1d1f706004_52 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第五十三条　城乡规划主管部门作出责令停止建设的决定后，当事人不停止建设的，城乡规划主管部门应当立即向本级人民政府报告。市、县（市）人民政府应当自收到报告之日起十日内书面责成有关部门采取查封施工现场、扣押施工工具及物品等措施。
城乡规划主管部门作出责令限期拆除、限期改正的决定后，当事人逾期不拆除或者逾期不改正的，城乡规划主管部门应当自逾期之日起十五日内向本级人民政府报告。市、县（市）人民政府应当自收到报告之日起六十日内书面责成有关部门强制拆除或者代为改正，强制拆除或者代为改正的费用由违法行为人承担。
日数余量 · 「自收到报告之日起十日内」
-/
def check_6e1d1f706004_53 := remaining .day 10
theorem rule_6e1d1f706004_53 (used : Nat) :
    (∃ r : Int, check_6e1d1f706004_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6e1d1f706004_53 .day 9, check_6e1d1f706004_53 .day 10, check_6e1d1f706004_53 .day 11, check_6e1d1f706004_53 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文
第四十三条　任何单位和个人禁止下列行为：
（一）在城市公共供水输配管网上直接装泵抽水或者采用其他方式盗用供水；
（二）擅自向其他单位或者个人转供公共供水；
（三）擅自改变用水性质。
禁止行为 · 「任何单位和个人禁止下列行为：」
-/
def check_0d59ff57251f_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0d59ff57251f_43 (x1 x2 x3 : Bool) :
    check_0d59ff57251f_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0d59ff57251f_43, and_assoc]
example : (check_0d59ff57251f_43 false false false, check_0d59ff57251f_43 false false true, check_0d59ff57251f_43 true false false) =
    (false, true, true) := by decide

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文
第五十条　供水企业有下列行为之一的，由城市供水行政主管部门责令其改正，同时予以警告，并按下列规定给予处罚；给用户造成损失的，责令赔偿损失；对直接责任人员，由其所在单位给予行政处分：
（一）对未经验收合格或未经有关部门检测合格的用户用水设施正式通水的，处以一千元以上一万元以下的罚款；
（二）未按规定及时抢修供水设施或在抢修时未采取有效的安全、卫生措施的，处以二千元以上二万元以下的罚款；
（三）在规定检测点，管网水水质综合合格率不符合国家标准的，处以五千元以上三万元以下的罚款；管网水水压合格率不符合国家标准的，处以五千元以上二万元以下的罚款；
（四）擅自停止供水或未履行停水、降低水压通知义务的，处以一千元以上一万元以下的罚款；
（五）向违法建设项目供水的，处以二千元以上二万元以下的罚款。
供水企业有前款第（二）、（三）、（四）项行为之一,情节严重的,城市供水行政主管部门报经市人民政府批准后,可以责令其停业整顿。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_0d59ff57251f_50 := inBand 500000 3000000
theorem rule_0d59ff57251f_50 (fen : Nat) :
    check_0d59ff57251f_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0d59ff57251f_50 499999, check_0d59ff57251f_50 500000, check_0d59ff57251f_50 3000000, check_0d59ff57251f_50 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文
第五十一条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令其停止违法行为、限期改正，并按下列规定处以罚款：
（一）危害供水设施安全，情节轻微的，处以五百元以上五千元以下的罚款；
（二）阻挠、干扰供水设施抢修工作的,处以二百元以上五千元以下的罚款；
（三）擅自在公共供水管道和用户用水设施的供水管道上直接接泵抽水的，处以二百元以上五千元以下的罚款；
（四）启用未经验收合格的用户用水设施的，处以五百元以上三万元以下的罚款；
（五）盗用城市公共供水的，除应补交水费外，可并处一千元以上一万元以下的罚款；
（六）用户擅自向其他单位和个人转供公共供水的，处以二百元以上五千元以下罚款；
（七）经水量平衡测试不符合节水要求，未及时采取措施整治改进的，处以一千元以上一万元以下的罚款；
（八）擅自改变用水性质的，处以二千元以上二万元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令其停止违法行为、限期改正，并按下列规定处以罚款：」
-/
def check_0d59ff57251f_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0d59ff57251f_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0d59ff57251f_51 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0d59ff57251f_51, and_assoc]
example : (check_0d59ff57251f_51 false false false false false false false false, check_0d59ff57251f_51 false false false false false false false true, check_0d59ff57251f_51 true false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文
第四十三条　违反本条例第二十八条规定，管线产权单位未按照规定报送废弃、迁移、改建的城市地下管线资料的，由建设主管部门责令改正，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1173fc86e5ae_43 := inBand 1000000 5000000
theorem rule_1173fc86e5ae_43 (fen : Nat) :
    check_1173fc86e5ae_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1173fc86e5ae_43 999999, check_1173fc86e5ae_43 1000000, check_1173fc86e5ae_43 5000000, check_1173fc86e5ae_43 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文
第四十四条　违反本条例第三十二条规定，建设单位未按照规定组织制定城市地下管线保护方案的，由管线运营维护监督管理部门责令改正，可以处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_1173fc86e5ae_44 := inBand 2000000 10000000
theorem rule_1173fc86e5ae_44 (fen : Nat) :
    check_1173fc86e5ae_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1173fc86e5ae_44 1999999, check_1173fc86e5ae_44 2000000, check_1173fc86e5ae_44 10000000, check_1173fc86e5ae_44 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文
第四十六条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_1173fc86e5ae_46 := reached 20260701
theorem rule_1173fc86e5ae_46 (d : Nat) (h : check_1173fc86e5ae_46 d) (later : Nat) (le : d ≤ later) :
    check_1173fc86e5ae_46 later := reached_later h le
example : ¬ check_1173fc86e5ae_46 20260630 ∧ check_1173fc86e5ae_46 20260701 := by
  unfold check_1173fc86e5ae_46 reached
  decide

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文
第十三条　预售商品房应当符合下列条件：
（一）已支付全部国有建设用地使用权出让金；
（二）国有建设用地使用权已依法登记并取得权属证书；
（三）取得商品房的建设工程规划许可证和施工许可证；
（四）商品房地上建筑为十层以下的，已完成建筑主体结构的施工；十一层以上的，已完成建筑主体结构施工的二分之一以上（且不低于十层）；一百米以上的（超高层），已完成建筑主体结构施工的三分之一以上（且不低于五十米）；
（五）已确定商品房的竣工交付日期，并确定配套基础设施和公共设施建设计划；
（六）法律、法规规定的其他条件。
全部条件 · 「预售商品房应当符合下列条件：」
-/
def check_77ddcffda703_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_77ddcffda703_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_77ddcffda703_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_77ddcffda703_13, and_assoc]
example : (check_77ddcffda703_13 true true true true true true, check_77ddcffda703_13 true true true true true false, check_77ddcffda703_13 false true true true true true) =
    (true, false, false) := by decide

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文
第十五条　房地产开发企业应当按照规定办理商品房预售合同备案。
商品房预售合同当事人协议变更、解除商品房预售合同的，应当自变更、解除之日起三十日内持原备案的合同共同向房产行政主管部门办理备案手续。
人民法院、仲裁机构的生效法律文书确定商品房预售合同不成立、合同无效或者解除合同的，房地产开发企业或者买受人可以单方向房产行政主管部门办理备案手续。
日数余量 · 「自变更、解除之日起三十日内」
-/
def check_77ddcffda703_15 := remaining .day 30
theorem rule_77ddcffda703_15 (used : Nat) :
    (∃ r : Int, check_77ddcffda703_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_77ddcffda703_15 .day 29, check_77ddcffda703_15 .day 30, check_77ddcffda703_15 .day 31, check_77ddcffda703_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文
第二十一条　房地产开发企业未按照本规定第十七条第一款规定将预售商品房所得款项全部存入预售资金专用存款账户的，由房产行政主管部门责令限期改正，可以处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_77ddcffda703_21 := inBand 5000000 10000000
theorem rule_77ddcffda703_21 (fen : Nat) :
    check_77ddcffda703_21 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_77ddcffda703_21 4999999, check_77ddcffda703_21 5000000, check_77ddcffda703_21 10000000, check_77ddcffda703_21 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第十四条　公园绿地和使用财政性资金建设的其他绿化工程，其建设单位应当在施工前向市城市绿化行政主管部门办理绿化工程质量及安全监督手续。
前款规定的公园绿地和绿化工程竣工后，建设单位应当在工程竣工验收合格之日起十五日内向市城市绿化、建设行政主管部门备案。
日数余量 · 「十五日内」
-/
def check_1b4dd39acc1e_14 := remaining .day 15
theorem rule_1b4dd39acc1e_14 (used : Nat) :
    (∃ r : Int, check_1b4dd39acc1e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1b4dd39acc1e_14 .day 14, check_1b4dd39acc1e_14 .day 15, check_1b4dd39acc1e_14 .day 16, check_1b4dd39acc1e_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第二十一条　禁止下列破坏城市绿化的行为：
（一）损坏草坪、花坛或绿篱；
（二）攀折花木，拴、钉、刻、划、围圈树木，剥刮树皮；
（三）在城市绿地内倾倒废弃物、开垦种植、停放车辆、取土取石、堆物、设置摊点；
（四）擅自挖掘城市绿地；
（五）其他破坏城市绿化的行为。
禁止行为 · 「禁止下列破坏城市绿化的行为：」
-/
def check_1b4dd39acc1e_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1b4dd39acc1e_21 (x1 x2 x3 x4 x5 : Bool) :
    check_1b4dd39acc1e_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1b4dd39acc1e_21, and_assoc]
example : (check_1b4dd39acc1e_21 false false false false false, check_1b4dd39acc1e_21 false false false false true, check_1b4dd39acc1e_21 true false false false false) =
    (false, true, true) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第三十五条　违反本条例第二十一条第二项规定的，责令停止违法行为，并可处以二十元以上二百元以下的罚款；违反本条例第二十一条第一项、第三项、第四项、第五项规定的，责令停止违法行为、恢复原状，并可处以二百元以上二千元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_1b4dd39acc1e_35 := inBand 2000 20000
theorem rule_1b4dd39acc1e_35 (fen : Nat) :
    check_1b4dd39acc1e_35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_1b4dd39acc1e_35 1999, check_1b4dd39acc1e_35 2000, check_1b4dd39acc1e_35 20000, check_1b4dd39acc1e_35 20001) =
    (false, true, true, false) := by decide

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文
第二十二条　承办者违反本规定第十四条第一款规定，未取得大型群众性活动安全许可即组织报名、发放或者出售门票的，由公安机关责令停止违法行为，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0c25d030c634_22 := inBand 1000000 5000000
theorem rule_0c25d030c634_22 (fen : Nat) :
    check_0c25d030c634_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0c25d030c634_22 999999, check_0c25d030c634_22 1000000, check_0c25d030c634_22 5000000, check_0c25d030c634_22 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文
第二十三条　承办者违反本规定第十八条第三款规定，未按照要求对安全隐患进行整改的，由公安机关责令停止相关活动，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_0c25d030c634_23 := inBand 3000000 5000000
theorem rule_0c25d030c634_23 (fen : Nat) :
    check_0c25d030c634_23 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0c25d030c634_23 2999999, check_0c25d030c634_23 3000000, check_0c25d030c634_23 5000000, check_0c25d030c634_23 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文
第五十二条　违反本条例规定，有下列情形之一的，由教育行政部门责令改正，对直接责任人员予以警告，并可以对个人处五百元以上二千元以下的罚款，对单位处二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）使用有毒、有害物质制作的教具、玩具和其他教学设备的；
（二）组织儿童参加商业性活动和无安全保障活动的；
（三）擅自改变学前教育设施用途的；
（四）侵占、破坏学前教育设施的。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_6414920be96c_52 := inBand 50000 200000
theorem rule_6414920be96c_52 (fen : Nat) :
    check_6414920be96c_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6414920be96c_52 49999, check_6414920be96c_52 50000, check_6414920be96c_52 200000, check_6414920be96c_52 200001) =
    (false, true, true, false) := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文
第五十三条　违反本条例规定，有下列情形之一的，由价格主管部门、教育行政部门责令限期改正，并退还违法收取的费用：
（一）向学前教育机构收取国家和省、市规定以外费用的；
（二）学前教育机构收取与学龄前儿童入园挂钩的赞助费的；
（三）学前教育机构用收费兴趣班、实验班等活动代替正常教育教学活动的；
（四）学前教育机构所收费用未实行独立核算、专款专用的。
任一情形 · 「违反本条例规定，有下列情形之一的，由价格主管部门、教育行政部门责令限期改正，并退还违法收取的费用：」
-/
def check_6414920be96c_53 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6414920be96c_53 (x1 x2 x3 x4 : Bool) :
    check_6414920be96c_53 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6414920be96c_53, and_assoc]
example : (check_6414920be96c_53 false false false false, check_6414920be96c_53 false false false true, check_6414920be96c_53 true false false false) =
    (false, true, true) := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文
第五十五条　民办学前教育机构违反本条例规定，未将收费报价格主管部门备案的，由价格主管部门责令限期改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_6414920be96c_55 := inBand 50000 200000
theorem rule_6414920be96c_55 (fen : Nat) :
    check_6414920be96c_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6414920be96c_55 49999, check_6414920be96c_55 50000, check_6414920be96c_55 200000, check_6414920be96c_55 200001) =
    (false, true, true, false) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第四十三条　生产经营单位违反本条例第十八条第二款规定，未按规定配备安全生产管理人员的，责令限期改正；逾期未改正的，责令停产停业整顿，可以并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_818fff0eb814_43 := inBand 200000 2000000
theorem rule_818fff0eb814_43 (fen : Nat) :
    check_818fff0eb814_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_818fff0eb814_43 199999, check_818fff0eb814_43 200000, check_818fff0eb814_43 2000000, check_818fff0eb814_43 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第四十四条　生产经营单位违反本条例第十九条规定，未采取有效措施处置危险物品及相关设备、设施，留有事故隐患，或者未签订专门的安全生产管理协议，明确双方的安全生产责任的，责令限期改正；逾期未改正的，处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_818fff0eb814_44 := inBand 2000000 5000000
theorem rule_818fff0eb814_44 (fen : Nat) :
    check_818fff0eb814_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_818fff0eb814_44 1999999, check_818fff0eb814_44 2000000, check_818fff0eb814_44 5000000, check_818fff0eb814_44 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第四十五条　生产经营单位违反本条例第二十条第二款规定，其兼职安全生产管理人员以及其他生产经营单位主要负责人未参加安全培训的，责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_818fff0eb814_45 := inBand 100000 500000
theorem rule_818fff0eb814_45 (fen : Nat) :
    check_818fff0eb814_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_818fff0eb814_45 99999, check_818fff0eb814_45 100000, check_818fff0eb814_45 500000, check_818fff0eb814_45 500001) =
    (false, true, true, false) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第四十六条　生产经营单位违反本条例第二十三条的规定，其从业人员在作业过程中未佩戴或者未使用劳动防护用品的，责令改正，对生产经营单位可处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_818fff0eb814_46 := inBand 20000 100000
theorem rule_818fff0eb814_46 (fen : Nat) :
    check_818fff0eb814_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_818fff0eb814_46 19999, check_818fff0eb814_46 20000, check_818fff0eb814_46 100000, check_818fff0eb814_46 100001) =
    (false, true, true, false) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第四十七条　生产经营单位违反本条例第二十七条第一款规定，进行危险作业不符合要求的，责令限期改正；逾期未改正的，责令停产停业整顿，可以并处二万元以上十万元以下罚款。
生产经营单位违反本条例第二十七条第二款规定，责令改正，可以并处一千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_818fff0eb814_47 := inBand 2000000 10000000
theorem rule_818fff0eb814_47 (fen : Nat) :
    check_818fff0eb814_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_818fff0eb814_47 1999999, check_818fff0eb814_47 2000000, check_818fff0eb814_47 10000000, check_818fff0eb814_47 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第四十九条　违反本条例第三十条规定，矿山、建筑施工、危险物品的生产、储存、运输单位和存在重大危险源的单位未按规定组织应急救援演练的，责令限期改正；逾期不改正的，可处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_818fff0eb814_49 := inBand 100000 1000000
theorem rule_818fff0eb814_49 (fen : Nat) :
    check_818fff0eb814_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_818fff0eb814_49 99999, check_818fff0eb814_49 100000, check_818fff0eb814_49 1000000, check_818fff0eb814_49 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第五十条　宾馆、饭店、影剧院、娱乐场所、旅游景区、商场、医院、车站、码头、集贸市场、公共交通工具等公众聚集场所的经营管理单位违反本条例第三十二条第二款规定，未进行安全告知的，责令限期改正；逾期不改正的，可处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_818fff0eb814_50 := inBand 100000 500000
theorem rule_818fff0eb814_50 (fen : Nat) :
    check_818fff0eb814_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_818fff0eb814_50 99999, check_818fff0eb814_50 100000, check_818fff0eb814_50 500000, check_818fff0eb814_50 500001) =
    (false, true, true, false) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第五十二条　利用机动车从事非法营运的，由道路运输管理机构按照《中华人民共和国道路运输条例》、《浙江省道路运输管理条例》、《杭州市客运出租汽车管理条例》等有关规定予以处罚；利用非机动车从事非法营运的，由道路运输管理机构处以三百元以上三千元以下罚款，对于存在重大安全隐患或者有其他严重情节的，并可没收从事非法营运的车辆。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_818fff0eb814_52 := inBand 30000 300000
theorem rule_818fff0eb814_52 (fen : Nat) :
    check_818fff0eb814_52 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_818fff0eb814_52 29999, check_818fff0eb814_52 30000, check_818fff0eb814_52 300000, check_818fff0eb814_52 300001) =
    (false, true, true, false) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第九条　道路运输管理机构应当对车辆经营权持有状况进行登记。
新增经营权不得转让。存量经营权可以按照有关规定转让。转让后三十日内，出让方和受让方应当按照有关规定向道路运输管理机构办理登记。
车辆经营权期限届满后，其持有人继续安排车辆从事经营的，应当在期限届满三十日前向道路运输管理机构提出书面延续申请。道路运输管理机构根据与该经营权相对应车辆的服务质量信誉考核结果等条件，决定是否准予延续。
车辆经营权登记、延续和存量经营权转让的管理办法由市和县（市）交通运输主管部门制定。
日数余量 · 「三十日内」
-/
def check_4aceeae286f2_9 := remaining .day 30
theorem rule_4aceeae286f2_9 (used : Nat) :
    (∃ r : Int, check_4aceeae286f2_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4aceeae286f2_9 .day 29, check_4aceeae286f2_9 .day 30, check_4aceeae286f2_9 .day 31, check_4aceeae286f2_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第十条　有下列情形之一的，道路运输管理机构应当收回相应的车辆经营权并注销车辆经营权持有登记：
（一）违反本条例规定擅自转让车辆经营权的；
（二）取得车辆经营权后一百八十日内无正当理由未投入车辆开展经营的；
（三）车辆经营权期限届满未申请延续或者未被准予延续的；
（四）与车辆经营权相对应的车辆被吊销巡游出租车运输证的。
任一情形 · 「有下列情形之一的，道路运输管理机构应当收回相应的车辆经营权并注销车辆经营权持有登记：」
-/
def check_4aceeae286f2_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4aceeae286f2_10 (x1 x2 x3 x4 : Bool) :
    check_4aceeae286f2_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4aceeae286f2_10, and_assoc]
example : (check_4aceeae286f2_10 false false false false, check_4aceeae286f2_10 false false false true, check_4aceeae286f2_10 true false false false) =
    (false, true, true) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第十一条　申请从事巡游出租车经营的，应当具备下列条件：
（一）依法设立的企业法人；
（二）合法持有规定数量的车辆经营权；
（三）有与车辆经营权数量相匹配的车辆和驾驶员；
（四）有与经营规模相适应的管理人员、经营场所和停车场地；
（五）有健全的经营管理、车辆维护、安全生产、服务质量保障等制度；
（六）法律、法规、规章规定的其他条件。
申请人应当向所在地县级以上道路运输管理机构提出申请，并按照国家和省、市有关规定提交申请材料。道路运输管理机构予以受理的，应当自受理之日起二十个工作日内作出许可决定。符合条件的，应当予以许可，并颁发巡游出租车经营许可证；不予许可的，应当书面通知申请人并说明理由。
巡游出租车经营许可证应当载明经营服务类型、经营区域和有效期等内容。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_4aceeae286f2_11 := remaining .workday 20
theorem rule_4aceeae286f2_11 (used : Nat) :
    (∃ r : Int, check_4aceeae286f2_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4aceeae286f2_11 .workday 19, check_4aceeae286f2_11 .workday 20, check_4aceeae286f2_11 .workday 21, check_4aceeae286f2_11 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第十三条　申请用于巡游出租车经营的车辆，应当具备下列条件：
（一）具有本市机动车号牌的七座及以下乘用车（微型面包车除外），车辆登记使用性质为"巡游出租客运"；
（二）车辆符合安全和环保标准，有关参数、性能、要求符合交通运输主管部门的规定；
（三）已由汽车生产厂家集成安装具有行驶记录、应急报警、录音录像、数据实时传输和服务评价等功能的智能终端；
（四）配备计程计价设备、顶灯和能显示空车、暂停等运营状态的标志，车身已喷涂规定的颜色和标识；
（五）车辆所有人持有相应的车辆经营权。
车辆所有人应当向所在地县级以上道路运输管理机构提出申请。道路运输管理机构予以受理的，应当自受理之日起二十个工作日内作出许可决定。符合条件的，应当予以许可，并颁发巡游出租车运输证；不予许可的，应当书面通知申请人并说明理由。
巡游出租车运输证应当载明车辆经营服务类型、经营区域等内容，有效期六年。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_4aceeae286f2_13 := remaining .workday 20
theorem rule_4aceeae286f2_13 (used : Nat) :
    (∃ r : Int, check_4aceeae286f2_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4aceeae286f2_13 .workday 19, check_4aceeae286f2_13 .workday 20, check_4aceeae286f2_13 .workday 21, check_4aceeae286f2_13 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第十五条　申请从事网约出租车经营的，应当具备下列条件：
（一）在本市或者外地登记的企业法人、持有本市营业执照的外地企业法人分支机构；
（二）具备符合规定的线上服务能力；
（三）在本市行政区域内具有相应服务机构及服务能力；
（四）有健全的经营管理制度、安全生产管理制度和服务质量保障制度；
（五）法律、法规、规章规定的其他条件。
申请人应当向市道路运输管理机构提出申请，并按照国家和省、市有关规定提交申请材料。道路运输管理机构予以受理的，应当自受理之日起二十个工作日内作出许可决定。符合条件的，应当予以许可，并颁发网约出租车经营许可证；不予许可的，应当书面通知申请人并说明理由。
网约出租车经营许可证应当载明经营服务类型、经营区域和有效期等内容。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_4aceeae286f2_15 := remaining .workday 20
theorem rule_4aceeae286f2_15 (used : Nat) :
    (∃ r : Int, check_4aceeae286f2_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4aceeae286f2_15 .workday 19, check_4aceeae286f2_15 .workday 20, check_4aceeae286f2_15 .workday 21, check_4aceeae286f2_15 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第十七条　有下列情形之一的，道路运输管理机构应当及时办理网约出租车运输证的注销手续：
（一）网约出租车运输证有效期届满或者被依法吊销的；
（二）车辆已达到机动车报废标准的；
（三）车辆退出网约出租车经营的；
（四）车辆所有权发生转移的。
任一情形 · 「有下列情形之一的，道路运输管理机构应当及时办理网约出租车运输证的注销手续：」
-/
def check_4aceeae286f2_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4aceeae286f2_17 (x1 x2 x3 x4 : Bool) :
    check_4aceeae286f2_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4aceeae286f2_17, and_assoc]
example : (check_4aceeae286f2_17 false false false false, check_4aceeae286f2_17 false false false true, check_4aceeae286f2_17 true false false false) =
    (false, true, true) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第十九条　申请客运出租汽车驾驶员从业资格证的人员应当符合下列条件：
（一）无暴力犯罪、交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录；
（二）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历，最近连续三个记分周期内无记满十二分记录；
（三）自申请之日起前三年内无被吊销客运出租汽车驾驶员从业资格证的记录；
（四）具有本市户籍、持有本市核发的《浙江省居住证》、在本市办理居住登记或者在本市办理身份信息登记；
（五）年龄未满六十五周岁；
（六）按照国家规定经客运出租汽车驾驶员从业资格考试合格。
全部条件 · 「申请客运出租汽车驾驶员从业资格证的人员应当符合下列条件：」
-/
def check_4aceeae286f2_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_4aceeae286f2_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4aceeae286f2_19 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_4aceeae286f2_19, and_assoc]
example : (check_4aceeae286f2_19 true true true true true true, check_4aceeae286f2_19 true true true true true false, check_4aceeae286f2_19 false true true true true true) =
    (true, false, false) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第二十条　申请人应当向市道路运输管理机构提出申请。市道路运输管理机构予以受理的，应当会同公安机关依法进行审查。经审查符合第十九条第一项至第五项条件的，应当允许其参加客运出租汽车驾驶员从业资格考试。考试合格的，市道路运输管理机构应当在十个工作日内颁发客运出租汽车驾驶员从业资格证。
工作日数余量 · 「十个工作日内」
-/
def check_4aceeae286f2_20 := remaining .workday 10
theorem rule_4aceeae286f2_20 (used : Nat) :
    (∃ r : Int, check_4aceeae286f2_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4aceeae286f2_20 .workday 9, check_4aceeae286f2_20 .workday 10, check_4aceeae286f2_20 .workday 11, check_4aceeae286f2_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第二十四条　经营者应当遵守下列规定：
（一）建立车辆维护制度，对车辆进行维护并保存维护记录，保证车辆技术状况良好；
（二）按照规定维护车载设施设备；
（三）实时准确传输车辆运营信息至交通运输主管部门监管系统；
（四）依法投保法律、行政法规规定的强制性保险；
（五）建立投诉制度，公布监督电话和投诉方式，二十四小时受理乘客咨询、投诉、遗失物查找等事宜，并在受理后七日内处理完毕；
（六）依法与驾驶员签订劳动合同或者经营合同，明确双方权利义务，开展有关法律法规、职业道德、服务规范、安全运营、设备使用等方面的培训，维护和保障驾驶员的合法权益；
（七）配合执法部门监督检查，按照有关规定如实提供与经营活动有关的信息；
（八）承担交通运输主管部门有关抢险救灾、战略物资运送、应急疏散等指令性运输任务；
（九）发生运输安全事故按照规定及时向道路运输管理机构报告，不得迟报、瞒报、谎报。
日数余量 · 「七日内」
-/
def check_4aceeae286f2_24 := remaining .day 7
theorem rule_4aceeae286f2_24 (used : Nat) :
    (∃ r : Int, check_4aceeae286f2_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4aceeae286f2_24 .day 6, check_4aceeae286f2_24 .day 7, check_4aceeae286f2_24 .day 8, check_4aceeae286f2_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第三十三条　驾驶员在从事巡游出租车服务过程中有下列行为之一的，乘客有权拒绝支付运费：
（一）不按照规定使用计程计价设备，或者计程计价设备发生故障时继续运营的；
（二）不按照规定出具相应车费发票的；
（三）在起步里程内因车辆故障、交通事故等原因，无法完成约定服务的。
任一情形 · 「驾驶员在从事巡游出租车服务过程中有下列行为之一的，乘客有权拒绝支付运费：」
-/
def check_4aceeae286f2_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4aceeae286f2_33 (x1 x2 x3 : Bool) :
    check_4aceeae286f2_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4aceeae286f2_33, and_assoc]
example : (check_4aceeae286f2_33 false false false, check_4aceeae286f2_33 false false true, check_4aceeae286f2_33 true false false) =
    (false, true, true) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第三十九条　道路运输管理机构对客运出租汽车经营活动实施监督检查，履行下列职责：
（一）依法查处违法经营行为，维护市场秩序；
（二）受理相关投诉举报，并在二十个工作日内办结；情况复杂的可以延长一次，延长时间不超过二十个工作日；
（三）开展行业诚信体系建设，纳入全市公共信用信息平台；
（四）指导行业协会开展行业自律工作。
道路运输管理机构应当重点在客运出租汽车经营场所、机场、车站、码头等交通枢纽和景区、宾馆、道路等游客集散点实施监督检查，必要时可以依法设立管理站点，安装非现场执法设施。
道路运输管理机构应当严格按照法定权限和程序实施监督检查。对已经依法取得许可的经营者、车辆、驾驶员，道路运输管理机构发现其不再具备许可条件的，应当依法撤销其许可。
工作日数余量 · 「二十个工作日内」
-/
def check_4aceeae286f2_39 := remaining .workday 20
theorem rule_4aceeae286f2_39 (used : Nat) :
    (∃ r : Int, check_4aceeae286f2_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4aceeae286f2_39 .workday 19, check_4aceeae286f2_39 .workday 20, check_4aceeae286f2_39 .workday 21, check_4aceeae286f2_39 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第四十六条　违反本条例规定，有下列行为之一的，由道路运输管理机构责令停止经营，没收违法所得，并处一万元以上五万元以下罚款：
（一）未取得巡游出租车经营许可证、巡游出租车运输证或者使用伪造、变造、失效的巡游出租车经营许可证、巡游出租车运输证从事巡游出租车经营服务的；
（二）未取得网约出租车经营许可证、网约出租车运输证或者使用伪造、变造、失效的网约出租车经营许可证、网约出租车运输证从事网约出租车经营服务的。
违反本条例规定，未取得客运出租汽车驾驶员从业资格证或者使用伪造、变造、失效的客运出租汽车驾驶员从业资格证从事客运出租汽车服务的，由道路运输管理机构责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4aceeae286f2_46 := inBand 1000000 5000000
theorem rule_4aceeae286f2_46 (fen : Nat) :
    check_4aceeae286f2_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4aceeae286f2_46 999999, check_4aceeae286f2_46 1000000, check_4aceeae286f2_46 5000000, check_4aceeae286f2_46 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第四十七条　违反本条例规定，客运出租汽车经营者有下列情形之一的，由道路运输管理机构责令改正，处一千元以上五千元以下罚款：
（一）未按照规定建立车辆维护制度、对车辆进行维护或者保存维护记录的；
（二）未按照规定维护车载设施设备的；
（三）未将车辆运营信息实时准确传输至交通运输主管部门监管系统的；
（四）未建立、落实投诉制度的；
（五）未按照规定向执法部门如实提供客运出租汽车经营有关信息的；
（六）未按照规定为驾驶员办理注册的。
任一情形 · 「违反本条例规定，客运出租汽车经营者有下列情形之一的，由道路运输管理机构责令改正，处一千元以上五千元以下罚款：」
-/
def check_4aceeae286f2_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4aceeae286f2_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4aceeae286f2_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4aceeae286f2_47, and_assoc]
example : (check_4aceeae286f2_47 false false false false false false, check_4aceeae286f2_47 false false false false false true, check_4aceeae286f2_47 true false false false false false) =
    (false, true, true) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第四十八条　违反本条例规定，网约出租车经营者有下列行为之一的，由道路运输管理机构责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；情节特别严重的，吊销其经营许可证：
（一）实际提供服务的车辆未取得网约出租车运输证或者实际提供服务的驾驶员未取得客运出租汽车驾驶员从业资格证的；
（二）实际提供服务的车辆和驾驶员与线上预约的车辆和驾驶员不一致的；
（三）超出经营区域从事经营的；
（四）未按照规定公布运价规则或者未报告有关部门的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_4aceeae286f2_48 := inBand 500000 1000000
theorem rule_4aceeae286f2_48 (fen : Nat) :
    check_4aceeae286f2_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4aceeae286f2_48 499999, check_4aceeae286f2_48 500000, check_4aceeae286f2_48 1000000, check_4aceeae286f2_48 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第四十九条　违反本条例规定，用于巡游出租车经营的车辆退出经营后，车辆所有人未清除与巡游出租车相关的车身颜色、标志、标识的，由道路运输管理机构责令改正，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_4aceeae286f2_49 := inBand 300000 1000000
theorem rule_4aceeae286f2_49 (fen : Nat) :
    check_4aceeae286f2_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_4aceeae286f2_49 299999, check_4aceeae286f2_49 300000, check_4aceeae286f2_49 1000000, check_4aceeae286f2_49 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第五十条　违反本条例规定，客运出租汽车驾驶员有下列情形之一的，由道路运输管理机构责令改正，处一百元以上三百元以下罚款：
（一）未随车携带客运出租汽车驾驶员从业资格证的；
（二）未按照规定使用车载设施设备的；
（三）从事巡游出租车经营时离开驾驶座位兜揽乘客的。
任一情形 · 「违反本条例规定，客运出租汽车驾驶员有下列情形之一的，由道路运输管理机构责令改正，处一百元以上三百元以下罚款：」
-/
def check_4aceeae286f2_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4aceeae286f2_50 (x1 x2 x3 : Bool) :
    check_4aceeae286f2_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4aceeae286f2_50, and_assoc]
example : (check_4aceeae286f2_50 false false false, check_4aceeae286f2_50 false false true, check_4aceeae286f2_50 true false false) =
    (false, true, true) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第五十一条　违反本条例规定，客运出租汽车驾驶员有下列情形之一的，由道路运输管理机构责令改正，处三百元以上三千元以下罚款；情节严重的，吊销其客运出租汽车驾驶员从业资格证：
（一）超出经营区域或者未按照规定的经营类型从事服务的；
（二）无正当理由拒绝载客的；
（三）无正当理由不按照承诺提供预约服务的；
（四）无正当理由中断载客服务的；
（五）无正当理由绕道行驶的；
（六）未经乘客同意强行搭载其他人员的；
（七）从事巡游出租车服务时未按照规定出示服务监督卡的；
（八）对投诉、举报人或者作出不满意评价的乘客实施报复行为的；
（九）发现乘客遗失物品拒不归还的；
（十）在机场、车站、码头、景区等公共场所的专用通道或者泊位候客时，不服从管理的。
客运出租汽车驾驶员有下列情形之一的，由道路运输管理机构吊销其客运出租汽车驾驶员从业资格证：
（一）侮辱或者殴打乘客、管理人员受到拘留处罚的；
（二）在一个考核年度内被道路运输管理机构处三百元以上罚款累记达三次以上的。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_4aceeae286f2_51 := inBand 30000 300000
theorem rule_4aceeae286f2_51 (fen : Nat) :
    check_4aceeae286f2_51 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_4aceeae286f2_51 29999, check_4aceeae286f2_51 30000, check_4aceeae286f2_51 300000, check_4aceeae286f2_51 300001) =
    (false, true, true, false) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第五十二条　违反本条例规定，有下列情形之一的，由道路运输管理机构责令限期改正;逾期不改正的，由原许可机关吊销其许可证件：
（一）服务质量信誉考核不合格的；
（二）无正当理由停运、罢运的。
任一情形 · 「违反本条例规定，有下列情形之一的，由道路运输管理机构责令限期改正;逾期不改正的，由原许可机关吊销其许可证件：」
-/
def check_4aceeae286f2_52 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4aceeae286f2_52 (x1 x2 : Bool) :
    check_4aceeae286f2_52 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4aceeae286f2_52]
example : (check_4aceeae286f2_52 false false, check_4aceeae286f2_52 false true, check_4aceeae286f2_52 true false) =
    (false, true, true) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第五十三条　违反本条例规定，有下列情形之一的，由城乡规划、城乡建设、城市管理、价格等部门按照职责责令限期改正，可以处三千元以上一万元以下罚款：
（一）未按照规划建设客运出租汽车专用通道或者停车候客泊位的；
（二）将客运出租汽车专用通道或者停车候客泊位挪作他用的；
（三）违反规定利用客运出租汽车专用通道或者停车候客泊位收取费用的。
任一情形 · 「违反本条例规定，有下列情形之一的，由城乡规划、城乡建设、城市管理、价格等部门按照职责责令限期改正，可以处三千元以上一万元以下罚款：」
-/
def check_4aceeae286f2_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4aceeae286f2_53 (x1 x2 x3 : Bool) :
    check_4aceeae286f2_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4aceeae286f2_53, and_assoc]
example : (check_4aceeae286f2_53 false false false, check_4aceeae286f2_53 false false true, check_4aceeae286f2_53 true false false) =
    (false, true, true) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第五十四条　交通运输主管部门和道路运输管理机构的工作人员有下列行为之一的，由有权机关依法给予处分：
（一）未按照相关法律、法规规定的条件、程序和期限实施行政许可的；
（二）发现违法行为不及时依法查处的；
（三）违反法定权限和程序实施监督检查、行政处罚、行政强制的；
（四）索取、收受他人财物，或者谋取其他非法利益的；
（五）其他违法行为。
任一情形 · 「交通运输主管部门和道路运输管理机构的工作人员有下列行为之一的，由有权机关依法给予处分：」
-/
def check_4aceeae286f2_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4aceeae286f2_54 (x1 x2 x3 x4 x5 : Bool) :
    check_4aceeae286f2_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4aceeae286f2_54, and_assoc]
example : (check_4aceeae286f2_54 false false false false false, check_4aceeae286f2_54 false false false false true, check_4aceeae286f2_54 true false false false false) =
    (false, true, true) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第五十七条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_4aceeae286f2_57 := reached 20180501
theorem rule_4aceeae286f2_57 (d : Nat) (h : check_4aceeae286f2_57 d) (later : Nat) (le : d ≤ later) :
    check_4aceeae286f2_57 later := reached_later h le
example : ¬ check_4aceeae286f2_57 20180430 ∧ check_4aceeae286f2_57 20180501 := by
  unfold check_4aceeae286f2_57 reached
  decide

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文
第二十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_310a62bb0129_29 := reached 20260101
theorem rule_310a62bb0129_29 (d : Nat) (h : check_310a62bb0129_29 d) (later : Nat) (le : d ≤ later) :
    check_310a62bb0129_29 later := reached_later h le
example : ¬ check_310a62bb0129_29 20251231 ∧ check_310a62bb0129_29 20260101 := by
  unfold check_310a62bb0129_29 reached
  decide

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文
第十四条　居住区建设项目转让时，其居住区配套设施建设合同明确的权利和义务应当一并转让，受让人应当在受让后十五日内持转让有效文件到建设行政主管部门办理合同变更手续。
日数余量 · 「十五日内」
-/
def check_19a52761a995_14 := remaining .day 15
theorem rule_19a52761a995_14 (used : Nat) :
    (∃ r : Int, check_19a52761a995_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_19a52761a995_14 .day 14, check_19a52761a995_14 .day 15, check_19a52761a995_14 .day 16, check_19a52761a995_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文
第四十七条　违反本条例第十三条第二款规定，未经批准擅自改变居家养老服务用房用途的，由综合行政执法部门责令限期改正，没收违法所得，对个人并处二千元以上二万元以下罚款，对单位并处一万元以上十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c8036594617d_47 := inBand 200000 2000000
theorem rule_c8036594617d_47 (fen : Nat) :
    check_c8036594617d_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c8036594617d_47 199999, check_c8036594617d_47 200000, check_c8036594617d_47 2000000, check_c8036594617d_47 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文
第五十条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_c8036594617d_50 := reached 20201001
theorem rule_c8036594617d_50 (d : Nat) (h : check_c8036594617d_50 d) (later : Nat) (le : d ≤ later) :
    check_c8036594617d_50 later := reached_later h le
example : ¬ check_c8036594617d_50 20200930 ∧ check_c8036594617d_50 20201001 := by
  unfold check_c8036594617d_50 reached
  decide

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文
第十五条　工会劳动法律监督员受工会劳动法律监督委员会或者监督小组的委派，可以进入现场调查用人单位执行劳动法律、法规、规章的情况，查阅有关资料。
工会劳动法律监督员开展调查活动，应当遵守下列规定：
（一）有两名以上工会劳动法律监督员参加，并出示工会劳动法律监督员证件；
（二）告知用人单位调查的目的、内容、要求、方法；
（三）依法保守用人单位的商业秘密；
（四）调查结果应当如实记录，由调查人员和用人单位的有关人员共同签名或者盖章，拒不签名或者盖章的，应当注明原因；
（五）调查人员应当收集有关资料，听取用人单位的意见，并在二十日内形成书面调查意见。
工会劳动法律监督员依法履行职责，用人单位应当予以配合，不得拒绝、阻挠、刁难。
日数余量 · 「二十日内」
-/
def check_b19ab68d1b0c_15 := remaining .day 20
theorem rule_b19ab68d1b0c_15 (used : Nat) :
    (∃ r : Int, check_b19ab68d1b0c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b19ab68d1b0c_15 .day 19, check_b19ab68d1b0c_15 .day 20, check_b19ab68d1b0c_15 .day 21, check_b19ab68d1b0c_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文
第十三条　申请特许经营权，应当具备下列条件：
（一）依法成立的企业法人；
（二）良好的银行资信、财务状况及相应的偿债能力；
（三）相应的从业经历、良好的业绩和企业商誉；
（四）相应的注册资本金和设备、设施；
（五）切实可行的经营方案；
（六）符合法律、法规、规章和招标（招募）文件规定的其他条件。
全部条件 · 「申请特许经营权，应当具备下列条件：」
-/
def check_e7856c8760e3_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_e7856c8760e3_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e7856c8760e3_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_e7856c8760e3_13, and_assoc]
example : (check_e7856c8760e3_13 true true true true true true, check_e7856c8760e3_13 true true true true true false, check_e7856c8760e3_13 false true true true true true) =
    (true, false, false) := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文
第二十二条　特许经营者不得有下列行为：
（一）转让、出租、抵押或者以其他方式处分特许经营权；
（二）超越特许经营协议中约定的范围从事经营活动；
（三）擅自停业、歇业；
（四）擅自转让、出租、质押、抵押或者以其他方式处分特许经营项目资产，擅自转让股权；
（五）改变其投资建设、运营的市政公用设施项目的土地使用性质，将特许经营项目的设施及相关土地用于特许经营项目之外，擅自改变市政公用设施的功能和用途；
（六）降低、减少所提供产品或者服务的质量、数量，擅自调整所提供产品或者服务的价格、收费；
（七）利用特许经营的强势地位，强制、限定、阻碍用户购买某种产品、服务，或者有其他侵害消费者合法权益的行为；
（八）法律、法规、规章和特许经营协议禁止的其他行为。
禁止行为 · 「特许经营者不得有下列行为：」
-/
def check_e7856c8760e3_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e7856c8760e3_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e7856c8760e3_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e7856c8760e3_22, and_assoc]
example : (check_e7856c8760e3_22 false false false false false false false false, check_e7856c8760e3_22 false false false false false false false true, check_e7856c8760e3_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文
第四十条　对有下列行为之一的，由市市政公用事业行政主管部门责令改正，并可以按特许经营协议约定提取履约保函：
（一）不按特许经营协议约定提供产品或者服务，影响公众利益或者损害消费者合法权益的；
（二）不配合政府有关部门依据相关法律、法规、规章的规定或者特许经营协议约定进行指导、监督、检查的；
（三）不对市政公用设施的状况及性能进行定期检修保养，或者在项目中止时未按约定履行看守职责的；
（四）擅自改变市政公用设施及土地用途，或者擅自将项目土地及设施用于项目之外的；
（五）不允许其他经营者按照规划要求连接其投资建设或者经营管理的市政公用设施的；
（六）不按照城市规划和特许经营协议的约定建设和更新市政公用设施的；
（七）不按照特许经营协议约定将相关信息报送相关部门或者向社会公示的；
（八）不对各项市政公用设施的相关资料进行收集、归类、整理和归档，没有完善信息化管理系统的；
（九）发生重大质量、安全及环保等责任事故，对社会造成恶劣影响的；
（十）超出特许经营协议所约定的经营范围经营的；
（十一）特许经营权被收回或者终止后，未在规定的时间内将维持特许经营业务正常运作所必需的资产及档案在正常运行情况下移交市市政公用事业行政主管部门指定的单位的；
（十二）特许经营协议中约定的其他情形。
任一情形 · 「对有下列行为之一的，由市市政公用事业行政主管部门责令改正，并可以按特许经营协议约定提取履约保函：」
-/
def check_e7856c8760e3_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_e7856c8760e3_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_e7856c8760e3_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_e7856c8760e3_40, and_assoc]
example : (check_e7856c8760e3_40 false false false false false false false false false false false false, check_e7856c8760e3_40 false false false false false false false false false false false true, check_e7856c8760e3_40 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第二十八条　在城市桥涵设施管理范围内，禁止下列行为：
（一）挖坑取土、倾倒废土垃圾等废弃物；
（二）擅自依附桥涵设置管线；
（三）擅自进行施工作业、堆放物品、停放车辆和停泊船只；
（四）擅自设置广告、灯箱等设施；
（五）设摊经营、搭建建筑物和构筑物；
（六）擅自通行履带车、铁轮车和其他对桥涵有直接损害的车辆；
（七）撞击损坏桥涵设施；
（八）损坏保护隧道的植被；
（九）在桥面上、涵洞或者隧道内设置停车泊位；
（十）在桥梁上架设压力在4公斤/平方厘米（0.4兆帕）以上的燃气管道、10千伏以上的高压电力线或者其他易燃易爆管线；
（十一）其他侵占、损害桥梁设施的行为。
禁止行为 · 「在城市桥涵设施管理范围内，禁止下列行为：」
-/
def check_8afb9d0ad596_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_8afb9d0ad596_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_8afb9d0ad596_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_8afb9d0ad596_28, and_assoc]
example : (check_8afb9d0ad596_28 false false false false false false false false false false false, check_8afb9d0ad596_28 false false false false false false false false false false true, check_8afb9d0ad596_28 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第三十九条　在城市排水设施管理范围内，禁止下列行为：
（一）擅自在排水管（沟）、检查井上凿洞、接管或者穿设其他管线；
（二）将生活垃圾、粪便等倒入、扫入雨水口、检查井内；
（三）损坏、移动井盖、井座；
（四）擅自搭建建筑物、堆放物品、打桩、埋设杆线、挖坑取土；
（五）将泥沙、水泥浆和含有易燃易爆及强腐蚀等物质的液体排入雨水、污水管（沟）内；
（六）阻塞排水管（沟）及出水口；
（七）其他侵占、损害排水设施的行为。
禁止行为 · 「在城市排水设施管理范围内，禁止下列行为：」
-/
def check_8afb9d0ad596_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8afb9d0ad596_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8afb9d0ad596_39 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8afb9d0ad596_39, and_assoc]
example : (check_8afb9d0ad596_39 false false false false false false false, check_8afb9d0ad596_39 false false false false false false true, check_8afb9d0ad596_39 true false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第四十四条　在城市照明设施管理范围内，禁止下列行为：
（一）擅自占用、迁移、拆除、改动城市照明设施；
（二）擅自在城市照明管线上方实施爆破、钻探、挖掘、焚烧等活动，或者倾倒具有腐蚀性的物质；
（三）擅自接用城市功能照明设施的电源；
（四）擅自操作城市照明开关设施或者改变其运行方式；
（五）擅自在城市照明设施上张贴、悬挂、设置宣传品、标语、灯饰灯景等其他物品；
（六）擅自在城市照明设施上架设线缆、安置其他设施；
（七）在城市照明设施上刻划、涂污、堆放物料；
（八）向城市照明设施射击或者投掷物体；
（九）其他影响城市照明设施正常使用或者损坏城市照明设施的行为。
禁止行为 · 「在城市照明设施管理范围内，禁止下列行为：」
-/
def check_8afb9d0ad596_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8afb9d0ad596_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8afb9d0ad596_44 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8afb9d0ad596_44, and_assoc]
example : (check_8afb9d0ad596_44 false false false false false false false false false, check_8afb9d0ad596_44 false false false false false false false false true, check_8afb9d0ad596_44 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第四十八条　违反本条例规定，有下列行为之一的，由市政设施主管部门责令改正，可以处二百元以上二千元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）移动或者毁损道路附属设施；
（二）直接在车行道、人行道上搅拌水泥沙浆、混凝土及其他拌合物；
（三）擅自在城市排水设施管理范围内堆放物品、埋设管线、挖坑取土，尚未危及城镇排水与污水处理设施安全的；
（四）擅自迁移、拆除、改动城市照明设施；
（五）擅自接用城市照明设施电源。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8afb9d0ad596_48 := inBand 20000 200000
theorem rule_8afb9d0ad596_48 (fen : Nat) :
    check_8afb9d0ad596_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8afb9d0ad596_48 19999, check_8afb9d0ad596_48 20000, check_8afb9d0ad596_48 200000, check_8afb9d0ad596_48 200001) =
    (false, true, true, false) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第十五条　施工单位应当在开工前，根据国家和省的有关规定编制建筑垃圾处理方案，并向环境卫生主管部门备案。备案内容发生变化的，施工单位应当在十个工作日内将变化情况报送原备案部门。工程项目实行总承包的，由总承包单位作为备案主体。
工作日数余量 · 「十个工作日内」
-/
def check_e93747391600_15 := remaining .workday 10
theorem rule_e93747391600_15 (used : Nat) :
    (∃ r : Int, check_e93747391600_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e93747391600_15 .workday 9, check_e93747391600_15 .workday 10, check_e93747391600_15 .workday 11, check_e93747391600_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第四十四条　违反本条例第二十条规定，装修垃圾管理责任人未履行管理责任人义务的，由环境卫生主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e93747391600_44 := inBand 100000 1000000
theorem rule_e93747391600_44 (fen : Nat) :
    check_e93747391600_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e93747391600_44 99999, check_e93747391600_44 100000, check_e93747391600_44 1000000, check_e93747391600_44 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第四十五条　违反本条例第二十六条、第二十七条规定，建筑垃圾运输单位未按照建筑垃圾处置核准文件确定的种类装载建筑垃圾，或者将建筑垃圾运输至建筑垃圾处置核准文件确定以外其他合法的中转场地、利用处置场所的，由环境卫生主管部门责令改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_e93747391600_45 := inBand 2000000 20000000
theorem rule_e93747391600_45 (fen : Nat) :
    check_e93747391600_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_e93747391600_45 1999999, check_e93747391600_45 2000000, check_e93747391600_45 20000000, check_e93747391600_45 20000001) =
    (false, true, true, false) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第四十六条　违反本条例第二十九条、第三十条规定，经营单位未按要求报告擅自关闭建筑垃圾中转场地、利用处置场所，或者未按照建筑垃圾处置核准文件要求接收、处置建筑垃圾的，由环境卫生主管部门责令改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_e93747391600_46 := inBand 2000000 20000000
theorem rule_e93747391600_46 (fen : Nat) :
    check_e93747391600_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_e93747391600_46 1999999, check_e93747391600_46 2000000, check_e93747391600_46 20000000, check_e93747391600_46 20000001) =
    (false, true, true, false) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第四十八条　违反本条例第三十八条第一款、第二款规定，施工单位、经营单位未按照规定使用技术检测监控设备，或者应当保存相关视频和记录但是未保存的，由环境卫生主管部门责令改正，处一万元以上十万元以下罚款。
违反本条例第三十八条第二款规定，施工单位、经营单位未实时传输运行数据的，由环境卫生主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
违反本条例第三十八条第三款规定，建筑垃圾运输单位未保持设备正常运行，或者未将设备运行数据实时传输至建筑垃圾综合监管服务系统的，由环境卫生主管部门责令改正，处每车（船）一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e93747391600_48 := inBand 100000 500000
theorem rule_e93747391600_48 (fen : Nat) :
    check_e93747391600_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e93747391600_48 99999, check_e93747391600_48 100000, check_e93747391600_48 500000, check_e93747391600_48 500001) =
    (false, true, true, false) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第四十九条　取得建筑垃圾处置核准的运输单位和中转场地、利用处置场所的经营单位，改变已经核准的许可条件，导致其经营条件与规定许可条件不相符的，由环境卫生主管部门责令限期整改，可以处二万元以上二十万元以下罚款；拒不整改或者整改后仍不符合许可条件的，由原核准部门吊销建筑垃圾处置核准文件。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_e93747391600_49 := inBand 2000000 20000000
theorem rule_e93747391600_49 (fen : Nat) :
    check_e93747391600_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_e93747391600_49 1999999, check_e93747391600_49 2000000, check_e93747391600_49 20000000, check_e93747391600_49 20000001) =
    (false, true, true, false) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第五十条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_e93747391600_50 := reached 20250501
theorem rule_e93747391600_50 (d : Nat) (h : check_e93747391600_50 d) (later : Nat) (le : d ≤ later) :
    check_e93747391600_50 later := reached_later h le
example : ¬ check_e93747391600_50 20250430 ∧ check_e93747391600_50 20250501 := by
  unfold check_e93747391600_50 reached
  decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第三十八条　建设单位违反本条例第八条、第九条、第十一条、第十二条规定的，由建设行政主管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9068ab1e158f_38 := inBand 1000000 5000000
theorem rule_9068ab1e158f_38 (fen : Nat) :
    check_9068ab1e158f_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9068ab1e158f_38 999999, check_9068ab1e158f_38 1000000, check_9068ab1e158f_38 5000000, check_9068ab1e158f_38 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第三十九条　建设单位违反本条例第十三条规定的，由建设行政主管部门责令改正，处以一万元以上三万元以下罚款；造成安全事故的，处以十万元以上三十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9068ab1e158f_39 := inBand 1000000 3000000
theorem rule_9068ab1e158f_39 (fen : Nat) :
    check_9068ab1e158f_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9068ab1e158f_39 999999, check_9068ab1e158f_39 1000000, check_9068ab1e158f_39 3000000, check_9068ab1e158f_39 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十条　勘察单位、设计单位违反本条例第十四条第一款规定的，由建设行政主管部门给予警告，可以并处二千元以上一万元以下罚款；勘察单位违反本条例第十四条第二款、设计单位违反本条例第十四条第三款规定的，由建设行政主管部门处以一万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9068ab1e158f_40 := inBand 200000 1000000
theorem rule_9068ab1e158f_40 (fen : Nat) :
    check_9068ab1e158f_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9068ab1e158f_40 199999, check_9068ab1e158f_40 200000, check_9068ab1e158f_40 1000000, check_9068ab1e158f_40 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十一条　施工单位违反本条例第十六条第一款规定的，由建设行政主管部门责令限期改正，处以五千元以上二万元以下罚款；对同时承担二个以上（含）工程现场安全管理工作的专职安全管理人员，可以处以一千元罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_9068ab1e158f_41 := inBand 500000 2000000
theorem rule_9068ab1e158f_41 (fen : Nat) :
    check_9068ab1e158f_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9068ab1e158f_41 499999, check_9068ab1e158f_41 500000, check_9068ab1e158f_41 2000000, check_9068ab1e158f_41 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十二条　施工单位违反本条例第二十条第二款规定的，由建设行政主管部门责令限期改正；逾期未改正的，处以五百元以上五千元以下罚款；违反本条例第二十条第三款规定，在夜间施工时未设置警示灯的，由建设行政主管部门责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_9068ab1e158f_42 := inBand 50000 500000
theorem rule_9068ab1e158f_42 (fen : Nat) :
    check_9068ab1e158f_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9068ab1e158f_42 49999, check_9068ab1e158f_42 50000, check_9068ab1e158f_42 500000, check_9068ab1e158f_42 500001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十三条　施工单位违反本条例第二十一条第二款、第二十二条、第二十八条、第三十条规定的，由建设行政主管部门责令限期改正，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9068ab1e158f_43 := inBand 100000 500000
theorem rule_9068ab1e158f_43 (fen : Nat) :
    check_9068ab1e158f_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9068ab1e158f_43 99999, check_9068ab1e158f_43 100000, check_9068ab1e158f_43 500000, check_9068ab1e158f_43 500001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十五条　施工起重机械产权单位和出租、安装、使用的单位违反本条例第二十五条第一款规定的，由建设行政主管部门责令改正，处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_9068ab1e158f_45 := inBand 3000000 5000000
theorem rule_9068ab1e158f_45 (fen : Nat) :
    check_9068ab1e158f_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_9068ab1e158f_45 2999999, check_9068ab1e158f_45 3000000, check_9068ab1e158f_45 5000000, check_9068ab1e158f_45 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十六条　建筑施工机械出租单位违反本条例第二十六条第二款规定的，由建设行政主管部门责令改正，处以三万元以上五万元以下罚款；造成安全事故的，处以十万元以上三十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_9068ab1e158f_46 := inBand 3000000 5000000
theorem rule_9068ab1e158f_46 (fen : Nat) :
    check_9068ab1e158f_46 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_9068ab1e158f_46 2999999, check_9068ab1e158f_46 3000000, check_9068ab1e158f_46 5000000, check_9068ab1e158f_46 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十七条　违反本条例第二十七条第一款规定的，由建设行政主管部门责令改正，处以一千元以上一万元以下罚款；造成安全事故的，由建设行政主管部门对建设单位、施工单位处以五万元以上十万元以下罚款，由道路运输管理机构按照《浙江省道路运输管理条例》等有关规定对运输单位进行处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9068ab1e158f_47 := inBand 100000 1000000
theorem rule_9068ab1e158f_47 (fen : Nat) :
    check_9068ab1e158f_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9068ab1e158f_47 99999, check_9068ab1e158f_47 100000, check_9068ab1e158f_47 1000000, check_9068ab1e158f_47 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十八条　施工单位违反本条例第二十九条规定的，由建设行政主管部门责令限期改正，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9068ab1e158f_48 := inBand 5000000 10000000
theorem rule_9068ab1e158f_48 (fen : Nat) :
    check_9068ab1e158f_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9068ab1e158f_48 4999999, check_9068ab1e158f_48 5000000, check_9068ab1e158f_48 10000000, check_9068ab1e158f_48 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十九条　监理单位违反本条例第三十三条第（一）、（二）、（四）、（五）项规定的，由建设行政主管部门责令限期改正，处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_9068ab1e158f_49 := inBand 500000 5000000
theorem rule_9068ab1e158f_49 (fen : Nat) :
    check_9068ab1e158f_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_9068ab1e158f_49 499999, check_9068ab1e158f_49 500000, check_9068ab1e158f_49 5000000, check_9068ab1e158f_49 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文
第十八条　违反本规定，施工单位有下列行为之一的，由公安机关消防机构责令限期改正；逾期不改正的，责令停止施工，并处二千元以上二万元以下罚款：
（一）未明确施工现场消防安全负责人，未按要求组织施工现场消防安全检查的；
（二）未按要求制定或者实施施工现场防火技术方案、建筑保温工程防火安全专项施工方案的；
（三）施工期间拆除临时消防设施、临时疏散设施的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6c3ca6275f7b_18 := inBand 200000 2000000
theorem rule_6c3ca6275f7b_18 (fen : Nat) :
    check_6c3ca6275f7b_18 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6c3ca6275f7b_18 199999, check_6c3ca6275f7b_18 200000, check_6c3ca6275f7b_18 2000000, check_6c3ca6275f7b_18 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文
第十九条　公安机关消防机构及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行法定监督检查职责的；
（二）对不符合国家工程建设消防技术标准的消防设计、建设工程通过审核、验收的；
（三）对应当依法审核、验收的消防设计、建设工程，故意拖延，不予审核、验收的；
（四）发现火灾隐患不及时通知有关单位或者个人改正的；
（五）指定或者变相指定消防产品的品牌、销售单位或者社会消防技术服务机构、消防设施施工单位的；
（六）违法实施行政处罚的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「公安机关消防机构及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_6c3ca6275f7b_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6c3ca6275f7b_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6c3ca6275f7b_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6c3ca6275f7b_19, and_assoc]
example : (check_6c3ca6275f7b_19 false false false false false false false, check_6c3ca6275f7b_19 false false false false false false true, check_6c3ca6275f7b_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文
第十七条　私有住宅用房实行迁建安置的，其安置面积按照征地房屋补偿所在地农村宅基地审批标准执行。
在农居点内安置被补偿人的，当地村民委员会应当在征地房屋补偿实施方案公告发布后十五日内，确定具体安置方案。
日数余量 · 「十五日内」
-/
def check_ba0a3112b7a6_17 := remaining .day 15
theorem rule_ba0a3112b7a6_17 (used : Nat) :
    (∃ r : Int, check_ba0a3112b7a6_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ba0a3112b7a6_17 .day 14, check_ba0a3112b7a6_17 .day 15, check_ba0a3112b7a6_17 .day 16, check_ba0a3112b7a6_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文
第十二条　慈善组织和慈善信托的受托人应当依法履行信息公开义务。信息公开应当真实、完整、及时。慈善组织应当依法向社会公开慈善项目实施、年度支出、管理费用等信息。慈善信托的受托人应当依法向社会公开信托事务处理情况及财务状况等信息。
捐赠人有权查询、复制其捐赠财产管理使用的有关资料，慈善组织应当在十个工作日内予以答复；捐赠人对答复有异议的，可以要求慈善组织进行核实，也可以向民政部门反映。
鼓励公众、媒体对慈善活动进行监督，发挥社会监督作用。
工作日数余量 · 「十个工作日内」
-/
def check_c8125479719f_12 := remaining .workday 10
theorem rule_c8125479719f_12 (used : Nat) :
    (∃ r : Int, check_c8125479719f_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c8125479719f_12 .workday 9, check_c8125479719f_12 .workday 10, check_c8125479719f_12 .workday 11, check_c8125479719f_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文
第二十五条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_c8125479719f_25 := reached 20250701
theorem rule_c8125479719f_25 (d : Nat) (h : check_c8125479719f_25 d) (later : Nat) (le : d ≤ later) :
    check_c8125479719f_25 later := reached_later h le
example : ¬ check_c8125479719f_25 20250630 ∧ check_c8125479719f_25 20250701 := by
  unfold check_c8125479719f_25 reached
  decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第十六条　大型户外广告设施设置许可申请由市容环卫主管部门统一受理，并转告其他相关部门分别提出意见后统一办理。
其他相关部门应当在收到市容环卫主管部门转来的设置许可申请后五个工作日内提出书面意见。
市容环卫主管部门应当自受理之日起二十个工作日内作出准予许可或者不予许可的决定。
工作日数余量 · 「五个工作日内」
-/
def check_614877fca674_16 := remaining .workday 5
theorem rule_614877fca674_16 (used : Nat) :
    (∃ r : Int, check_614877fca674_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_614877fca674_16 .workday 4, check_614877fca674_16 .workday 5, check_614877fca674_16 .workday 6, check_614877fca674_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第二十条　区市容环卫主管部门应当在受理临时性大型户外广告设施设置申请后五个工作日内征求相关部门的意见，并作出准予许可或者不予许可的决定。
临时性大型户外广告设施设置许可有效期最长不超过三十日。
工作日数余量 · 「五个工作日内」
-/
def check_614877fca674_20 := remaining .workday 5
theorem rule_614877fca674_20 (used : Nat) :
    (∃ r : Int, check_614877fca674_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_614877fca674_20 .workday 4, check_614877fca674_20 .workday 5, check_614877fca674_20 .workday 6, check_614877fca674_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第二十六条　设置人应当对户外广告设施和招牌、指示牌进行日常检查，保持其安全、牢固、完好、整洁和美观。
户外广告设施和招牌、指示牌出现破损、倾斜、残缺等的，设置人应当及时修复或者更新；霓虹灯、电子显示装置、灯箱形式的户外广告和招牌、指示牌，应当保持显示完整，出现断亮、残损的，设置人应当在三日内修复、更换，并在修复、更换前停止使用。
日数余量 · 「三日内」
-/
def check_614877fca674_26 := remaining .day 3
theorem rule_614877fca674_26 (used : Nat) :
    (∃ r : Int, check_614877fca674_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_614877fca674_26 .day 2, check_614877fca674_26 .day 3, check_614877fca674_26 .day 4, check_614877fca674_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第二十八条　大型户外广告设施设置许可有效期届满后，设置人应当在七日内予以拆除。大型临时性户外广告设施应当在许可有效期届满后二日内予以拆除。
大型户外广告设施设置许可有效期未满，因公共利益需要拆除大型户外广告设施的，市容环卫主管部门应当书面通知设置人，撤回大型户外广告设施设置许可；给设置人造成财产损失的，市容环卫主管部门应当依法给予补偿。
日数余量 · 「七日内」
-/
def check_614877fca674_28 := remaining .day 7
theorem rule_614877fca674_28 (used : Nat) :
    (∃ r : Int, check_614877fca674_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_614877fca674_28 .day 6, check_614877fca674_28 .day 7, check_614877fca674_28 .day 8, check_614877fca674_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第二十九条　户外商业广告设施设置通过验收后，连续十五日未发布商业广告的，应当按照市容环卫主管部门的要求发布公益宣传，直至发布商业广告为止。
公益宣传设施设置通过验收后，应当在五日内发布公益宣传。
日数余量 · 「五日内」
-/
def check_614877fca674_29 := remaining .day 5
theorem rule_614877fca674_29 (used : Nat) :
    (∃ r : Int, check_614877fca674_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_614877fca674_29 .day 4, check_614877fca674_29 .day 5, check_614877fca674_29 .day 6, check_614877fca674_29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第三十二条　违反本条例第十三条第一款规定，未经许可擅自设置大型户外广告设施的，责令限期拆除；逾期不拆除的，处一万元以上十万元以下罚款。
违反本条例第十三条第二款规定，设置其他户外广告设施和招牌、指示牌未按照规定备案的，责令其在规定时间内备案，可以处五百元以上三千元以下罚款；对其中不符合设置规定的，责令限期改造或者拆除。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_614877fca674_32 := inBand 1000000 10000000
theorem rule_614877fca674_32 (fen : Nat) :
    check_614877fca674_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_614877fca674_32 999999, check_614877fca674_32 1000000, check_614877fca674_32 10000000, check_614877fca674_32 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第三十三条　违反本条例第十八条规定，未按照许可要求设置大型户外广告设施或者未办理变更手续擅自变更设置的，责令限期改造或者拆除；逾期不改造或者拆除的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_614877fca674_33 := inBand 100000 1000000
theorem rule_614877fca674_33 (fen : Nat) :
    check_614877fca674_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_614877fca674_33 99999, check_614877fca674_33 100000, check_614877fca674_33 1000000, check_614877fca674_33 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第三十四条　违反本条例第十九条第一款规定，未经许可擅自设置大型临时性户外广告设施的，责令立即改正，没收违法所得，可以并处五百元以上五千元以下罚款；拒不改正的，责令限期拆除。
违反本条例第十九条第二款规定，设置其他临时性户外广告设施未按照规定备案的，责令其在规定时间内备案，可以处五百元以上三千元以下罚款；对其中不符合设置规定的，责令限期改造或者拆除。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_614877fca674_34 := inBand 50000 500000
theorem rule_614877fca674_34 (fen : Nat) :
    check_614877fca674_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_614877fca674_34 49999, check_614877fca674_34 50000, check_614877fca674_34 500000, check_614877fca674_34 500001) =
    (false, true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第三十五条　违反本条例第二十三条第二款规定，设置大型户外广告设施未标明许可文件号的，责令限期改正，可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_614877fca674_35 := inBand 20000 100000
theorem rule_614877fca674_35 (fen : Nat) :
    check_614877fca674_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_614877fca674_35 19999, check_614877fca674_35 20000, check_614877fca674_35 100000, check_614877fca674_35 100001) =
    (false, true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第三十六条　违反本条例第二十五条规定，未提交施工监理报告或者安全检测报告的，责令限期改正，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_614877fca674_36 := inBand 100000 500000
theorem rule_614877fca674_36 (fen : Nat) :
    check_614877fca674_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_614877fca674_36 99999, check_614877fca674_36 100000, check_614877fca674_36 500000, check_614877fca674_36 500001) =
    (false, true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第三十七条　违反本条例第二十六条第二款规定，户外广告设施和招牌、指示牌出现破损、倾斜、残缺、灯光显亮功能不完整，未及时修复、更新的，责令限期修复、更新；逾期不修复、更新的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_614877fca674_37 := inBand 5000 50000
theorem rule_614877fca674_37 (fen : Nat) :
    check_614877fca674_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_614877fca674_37 4999, check_614877fca674_37 5000, check_614877fca674_37 50000, check_614877fca674_37 50001) =
    (false, true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第三十九条　违反本条例第二十八条规定，大型户外广告设施设置许可有效期届满后未按时拆除的，责令限期拆除，可以处二千元以上二万元以下罚款；临时性大型户外广告设施设置许可有效期届满后未按时拆除的，责令立即改正，可以处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_614877fca674_39 := inBand 200000 2000000
theorem rule_614877fca674_39 (fen : Nat) :
    check_614877fca674_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_614877fca674_39 199999, check_614877fca674_39 200000, check_614877fca674_39 2000000, check_614877fca674_39 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第四十条　违反本条例第二十九条规定，未在规定期限内发布商业广告又拒不按照市容环卫主管部门的要求发布公益宣传的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_614877fca674_40 := inBand 50000 500000
theorem rule_614877fca674_40 (fen : Nat) :
    check_614877fca674_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_614877fca674_40 49999, check_614877fca674_40 50000, check_614877fca674_40 500000, check_614877fca674_40 500001) =
    (false, true, true, false) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文
第二十四条　房屋使用安全责任人除依照《浙江省房屋使用安全管理条例》规定对建筑幕墙进行安全性检测外，还应当做好外墙面安全的日常检查，有下列情形之一并且可能危及公共安全的，应当及时委托相关检测机构进行安全性检测：
（一）墙面出现异常变形、大面积空鼓、脱落等现象的；
（二）面板、连接构件出现异常变形、脱落、爆裂等现象的；
（三）遭受自然灾害或者其他突发事件造成外墙面损坏的；
（四）法律、法规规定应当进行检测的其他情形。
任一情形 · 「房屋使用安全责任人除依照《浙江省房屋使用安全管理条例》规定对建筑幕墙进行安全性检测外，还应当做好外墙面安全的日常检查，有下列情形之一并且可能危及公共安全的，应当及时委托相关检测机构进行安全性检测：」
-/
def check_f55caa1537d5_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f55caa1537d5_24 (x1 x2 x3 x4 : Bool) :
    check_f55caa1537d5_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f55caa1537d5_24, and_assoc]
example : (check_f55caa1537d5_24 false false false false, check_f55caa1537d5_24 false false false true, check_f55caa1537d5_24 true false false false) =
    (false, true, true) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文
第三十一条　危险房屋的维修加固或者拆除活动，应当遵守《中华人民共和国建筑法》、《建设工程安全生产管理条例》、《浙江省房屋使用安全管理条例》等法律、法规的规定。
维修加固施工完成后，经复核鉴定不再属于危险房屋的，房屋安全鉴定机构应当自出具复核鉴定报告之日起三日内，将复核鉴定报告送达委托人，并报区、县（市）住房城乡建设主管部门备案；经复核鉴定仍属于危险房屋的，应当按照要求继续实施解危。
日数余量 · 「自出具复核鉴定报告之日起三日内」
-/
def check_f55caa1537d5_31 := remaining .day 3
theorem rule_f55caa1537d5_31 (used : Nat) :
    (∃ r : Int, check_f55caa1537d5_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f55caa1537d5_31 .day 2, check_f55caa1537d5_31 .day 3, check_f55caa1537d5_31 .day 4, check_f55caa1537d5_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
