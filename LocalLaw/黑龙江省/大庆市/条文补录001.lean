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

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文
第二十六条　立法建议项目有下列情形之一的，不予列入年度立法计划：
（一）超越立法权限或者主要内容与上位法相抵触的；
（二）拟解决的主要问题已经通过其他立法途径解决的；
（三）立法目的不明确或者拟设定的制度、规范难以实现立法目的的；
（四）主要内容难以操作执行的；
（五）与主要内容相关的上位法正在修改，即将出台的。
任一情形 · 「立法建议项目有下列情形之一的，不予列入年度立法计划：」
-/
def check_11d725c005da_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_11d725c005da_26 (x1 x2 x3 x4 x5 : Bool) :
    check_11d725c005da_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_11d725c005da_26, and_assoc]
example : (check_11d725c005da_26 false false false false false, check_11d725c005da_26 false false false false true, check_11d725c005da_26 true false false false false) =
    (false, true, true) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文
第八十九条　市人民代表大会及其常务委员会制定、修改、废止的地方性法规以及地方性法规解释，应当在批准后七个工作日内，由市人民代表大会常务委员会将备案所需材料报省人民代表大会常务委员会，并同时报送相关电子文本。
工作日数余量 · 「七个工作日内」
-/
def check_11d725c005da_89 := remaining .workday 7
theorem rule_11d725c005da_89 (used : Nat) :
    (∃ r : Int, check_11d725c005da_89 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_11d725c005da_89 .workday 6, check_11d725c005da_89 .workday 7, check_11d725c005da_89 .workday 8, check_11d725c005da_89 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文
第九十条　市人民政府制定的规章应当在公布后三十日内报国务院、省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
报备案时，市人民政府应当按照要求提交备案所需材料，并同时报送相关电子文本。
日数余量 · 「三十日内」
-/
def check_11d725c005da_90 := remaining .day 30
theorem rule_11d725c005da_90 (used : Nat) :
    (∃ r : Int, check_11d725c005da_90 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_11d725c005da_90 .day 29, check_11d725c005da_90 .day 30, check_11d725c005da_90 .day 31, check_11d725c005da_90 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文
第十三条　公共数据资源目录因制定依据调整或者机构职责变化需要相应更新的，公共管理和服务机构应当自调整、变化发生之日起10个工作日内对公共数据资源目录进行更新，并报送同级数据行政主管部门审核。因特殊原因需要延长更新期限的，经同级数据行政主管部门同意，可以延长5个工作日。市、县（区）数据行政主管部门应当自收到更新后的公共数据资源目录之日起2个工作日内完成审核并发布。
工作日数余量 · 「自调整、变化发生之日起10个工作日内」
-/
def check_b7eb3b047e78_13 := remaining .workday 10
theorem rule_b7eb3b047e78_13 (used : Nat) :
    (∃ r : Int, check_b7eb3b047e78_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b7eb3b047e78_13 .workday 9, check_b7eb3b047e78_13 .workday 10, check_b7eb3b047e78_13 .workday 11, check_b7eb3b047e78_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文
第五十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_b7eb3b047e78_52 := reached 20260501
theorem rule_b7eb3b047e78_52 (d : Nat) (h : check_b7eb3b047e78_52 d) (later : Nat) (le : d ≤ later) :
    check_b7eb3b047e78_52 later := reached_later h le
example : ¬ check_b7eb3b047e78_52 20260430 ∧ check_b7eb3b047e78_52 20260501 := by
  unfold check_b7eb3b047e78_52 reached
  decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第四十五条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_7db97db6278d_45 := reached 20230701
theorem rule_7db97db6278d_45 (d : Nat) (h : check_7db97db6278d_45 d) (later : Nat) (le : d ≤ later) :
    check_7db97db6278d_45 later := reached_later h le
example : ¬ check_7db97db6278d_45 20230630 ∧ check_7db97db6278d_45 20230701 := by
  unfold check_7db97db6278d_45 reached
  decide

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文
第四十四条　违反本条例第二十九条第二项至第八项有关规定，未规范经营的，由城市管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ca3aba27e2bb_44 := inBand 100000 500000
theorem rule_ca3aba27e2bb_44 (fen : Nat) :
    check_ca3aba27e2bb_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ca3aba27e2bb_44 99999, check_ca3aba27e2bb_44 100000, check_ca3aba27e2bb_44 500000, check_ca3aba27e2bb_44 500001) =
    (false, true, true, false) := by decide

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文
第四十六条　违反本条例第四十条第一项至第四项有关规定，实施相关禁止性行为的，按照下列规定予以处罚：
（一）擅自在城市道路范围内设置地桩、地锁、围栏、移动可拆卸停车设施等障碍物的，由公安机关交通管理部门责令改正；拒不改正的，处二百元罚款；
（二）擅自在其他公共区域以及未取得专属使用权的停车泊位上设置地桩、地锁、围栏、移动可拆卸停车设施等障碍物的，由城市管理部门责令改正；拒不改正的，处二百元罚款；
（三）擅自在公共停车场、路内停车泊位从事经营性展示车辆的，由城市管理部门责令限期改正；逾期未改正的，处二百元以上五百元以下罚款；
（四）擅自在公共停车场、路内停车泊位从事经营性清洗、维修车辆的，由城市管理部门责令改正，处五百元以上二千元以下罚款；
（五）擅自在公共停车场、路内停车泊位摆摊设点的，由城市管理部门责令限期改正；逾期未改正的，处五十元以上二百元以下罚款；
（六）擅自占用无障碍停车泊位的，由公安机关交通管理部门责令改正，处一百元罚款；
（七）占用医院、学校、幼儿园周边的非经营性公共停车场持续停车时间超过四十八小时的，由公安机关交通管理部门责令改正；拒不改正的，处一百元罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_ca3aba27e2bb_46 := inBand 20000 50000
theorem rule_ca3aba27e2bb_46 (fen : Nat) :
    check_ca3aba27e2bb_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ca3aba27e2bb_46 19999, check_ca3aba27e2bb_46 20000, check_ca3aba27e2bb_46 50000, check_ca3aba27e2bb_46 50001) =
    (false, true, true, false) := by decide

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文
第四十九条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_ca3aba27e2bb_49 := reached 20210301
theorem rule_ca3aba27e2bb_49 (d : Nat) (h : check_ca3aba27e2bb_49 d) (later : Nat) (le : d ≤ later) :
    check_ca3aba27e2bb_49 later := reached_later h le
example : ¬ check_ca3aba27e2bb_49 20210228 ∧ check_ca3aba27e2bb_49 20210301 := by
  unfold check_ca3aba27e2bb_49 reached
  decide

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文
第十一条　交通运输主管部门在查处道路非法客运时，有下列情形之一的，可以移交公安机关依法处理：
（一）围堵、伤害执法人员的；
（二）抢夺暂扣的道路非法客运车辆的；
（三）暴力破坏执法设施、执法车辆的；
（四）在执法机关办公场所周围、公共场所非法聚集，围堵、冲击执法机关的；
（五）在执法机关办公场所内滞留、滋事的；
（六）阻碍执法机关工作人员依法执行职务的其他情形。
任一情形 · 「交通运输主管部门在查处道路非法客运时，有下列情形之一的，可以移交公安机关依法处理：」
-/
def check_5c099da75f33_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5c099da75f33_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5c099da75f33_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5c099da75f33_11, and_assoc]
example : (check_5c099da75f33_11 false false false false false false, check_5c099da75f33_11 false false false false false true, check_5c099da75f33_11 true false false false false false) =
    (false, true, true) := by decide

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文
第十六条　违反本条例第七条规定的，由交通运输主管部门按照下列规定处罚：
（一）从事班车客运经营的，责令停止经营，违法所得超过二万元的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足二万元的，处一万元以上十万元以下的罚款；
（二）从事巡游出租汽车客运经营的，责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5c099da75f33_16 := inBand 1000000 10000000
theorem rule_5c099da75f33_16 (fen : Nat) :
    check_5c099da75f33_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5c099da75f33_16 999999, check_5c099da75f33_16 1000000, check_5c099da75f33_16 10000000, check_5c099da75f33_16 10000001) =
    (false, true, true, false) := by decide

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文
第二十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_5c099da75f33_21 := reached 20240101
theorem rule_5c099da75f33_21 (d : Nat) (h : check_5c099da75f33_21 d) (later : Nat) (le : d ≤ later) :
    check_5c099da75f33_21 later := reached_later h le
example : ¬ check_5c099da75f33_21 20231231 ∧ check_5c099da75f33_21 20240101 := by
  unfold check_5c099da75f33_21 reached
  decide

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文
第三十五条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_4df25df5a7c3_35 := reached 20260701
theorem rule_4df25df5a7c3_35 (d : Nat) (h : check_4df25df5a7c3_35 d) (later : Nat) (le : d ≤ later) :
    check_4df25df5a7c3_35 later := reached_later h le
example : ¬ check_4df25df5a7c3_35 20260630 ∧ check_4df25df5a7c3_35 20260701 := by
  unfold check_4df25df5a7c3_35 reached
  decide

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文
第二十五条　禁止下列损害海绵城市设施的行为：
（一）擅自挖掘、拆除、改动、占用、损毁海绵城市设施；
（二）擅自移动、拆除、损毁海绵城市设施的警示标识、监测预警装置；
（三）其他损害海绵城市设施的行为。
禁止行为 · 「禁止下列损害海绵城市设施的行为：」
-/
def check_bf5663d9e07e_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf5663d9e07e_25 (x1 x2 x3 : Bool) :
    check_bf5663d9e07e_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf5663d9e07e_25, and_assoc]
example : (check_bf5663d9e07e_25 false false false, check_bf5663d9e07e_25 false false true, check_bf5663d9e07e_25 true false false) =
    (false, true, true) := by decide

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文
第三十六条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_bf5663d9e07e_36 := reached 20241001
theorem rule_bf5663d9e07e_36 (d : Nat) (h : check_bf5663d9e07e_36 d) (later : Nat) (le : d ≤ later) :
    check_bf5663d9e07e_36 later := reached_later h le
example : ¬ check_bf5663d9e07e_36 20240930 ∧ check_bf5663d9e07e_36 20241001 := by
  unfold check_bf5663d9e07e_36 reached
  decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第九条　建设单位应当在办理商品房预售许可或者现售备案前，向物业所在地县（区）物业行政主管部门备案物业管理区域，并将经备案的物业管理区域在房屋买卖合同中明示，在商品房销售现场公示。本条例施行前已经划分物业管理区域，但尚未向物业行政主管部门备案的，由物业服务人、业主委员会或者物业管理委员会向物业所在地县（区）物业行政主管部门备案。
调整物业管理区域的，由调整后的物业管理区域的物业服务人、业主委员会或者物业管理委员会向物业所在地县（区）物业行政主管部门备案。
备案物业管理区域时，应当向物业所在地县（区）物业行政主管部门提交建设用地规划许可证或者规划总平面图复印件、备案表等相关材料。对提交备案材料齐全的，县（区）物业行政主管部门应当自收到备案材料之日起五个工作日内予以备案。
经备案的物业管理区域，由县（区）物业行政主管部门自备案之日起三个工作日内告知物业所在地街道办事处或者乡镇人民政府。
工作日数余量 · 「自收到备案材料之日起五个工作日内」
-/
def check_cbae8a51b995_9 := remaining .workday 5
theorem rule_cbae8a51b995_9 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_cbae8a51b995_9 .workday 4, check_cbae8a51b995_9 .workday 5, check_cbae8a51b995_9 .workday 6, check_cbae8a51b995_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第十三条　符合首次业主大会会议召开条件的，街道办事处或者乡镇人民政府应当自收到建设单位或者十名以上业主联名提出的筹备成立业主大会书面申请之日起四十五日内，组织、指导成立首次业主大会会议筹备组（以下简称筹备组）。
符合首次业主大会会议召开条件，但建设单位未提出申请的，街道办事处、乡镇人民政府应当责令限期改正；逾期仍未申请的，街道办事处、乡镇人民政府应当启动业主大会筹备工作，在四十五日内组织、指导成立筹备组。
县（区）人民政府物业行政主管部门、街道办事处、乡镇人民政府应当通过报刊、广播、电视、互联网、在物业管理区域内的显著位置公开等方式，组织开展物业管理法律、法规的宣传工作，引导业主积极参加首次业主大会会议、选举产生业主委员会。
日数余量 · 「自收到建设单位或者十名以上业主联名提出的筹备成立业主大会书面申请之日起四十五日内」
-/
def check_cbae8a51b995_13 := remaining .day 45
theorem rule_cbae8a51b995_13 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_cbae8a51b995_13 .day 44, check_cbae8a51b995_13 .day 45, check_cbae8a51b995_13 .day 46, check_cbae8a51b995_13 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第十五条　筹备组成员由业主代表、街道办事处或者乡镇人民政府代表、居（村）民委员会代表组成，可以吸收建设单位、辖区公安机关等单位代表参加，组长由街道办事处或者乡镇人民政府代表担任。筹备组成员人数应当为九人以上单数，其中业主代表所占比例不得低于百分之五十。
筹备组中的业主代表由街道办事处或者乡镇人民政府在业主自荐或者推荐的基础上确定，业主代表应当符合国家和省有关业主委员会成员条件的规定。鼓励和支持中国共产党党员、各级人大代表和政协委员参加筹备组。
筹备组应当自成立之日起三日内，将成员名单以及与筹备工作相关的个人信息、工作职责在物业管理区域内的显著位置公示，公示期不少于七日。业主对筹备组成员有异议的，由街道办事处或者乡镇人民政府协调处理。
筹备组正式开展筹备工作前，街道办事处或者乡镇人民政府应当会同县（区）物业行政主管部门对筹备组成员进行业务培训。
日数余量 · 「自成立之日起三日内」
-/
def check_cbae8a51b995_15 := remaining .day 3
theorem rule_cbae8a51b995_15 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_cbae8a51b995_15 .day 2, check_cbae8a51b995_15 .day 3, check_cbae8a51b995_15 .day 4, check_cbae8a51b995_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第二十四条　业主委员会应当自依法选举产生之日起五日内，在物业管理区域内的显著位置长期公布业主委员会成员名单、职责分工、联系方式等信息。依法选举产生候补成员的，应当同时公布候补成员名单以及联系方式。成员信息发生变更的，应当自变更之日起五日内更新信息。
日数余量 · 「自依法选举产生之日起五日内」
-/
def check_cbae8a51b995_24 := remaining .day 5
theorem rule_cbae8a51b995_24 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_cbae8a51b995_24 .day 4, check_cbae8a51b995_24 .day 5, check_cbae8a51b995_24 .day 6, check_cbae8a51b995_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第二十五条　业主委员会应当自依法选举产生之日起三十日内，持下列资料向物业所在地街道办事处或者乡镇人民政府备案：
（一）业主大会会议记录和会议决定；
（二）管理规约；
（三）业主大会议事规则；
（四）业主委员会首次会议记录和会议决定；
（五）业主委员会成员和候补成员名单等基本信息。
成立业主大会但是尚未选举产生业主委员会的，由物业管理委员会持业主大会会议记录和会议决定、管理规约、业主大会议事规则申请备案。
街道办事处、乡镇人民政府对符合前两款规定条件的，应当自收到备案资料之日起五日内予以备案，并出具业主大会、业主委员会备案证明和印章刻制证明。业主委员会或者物业管理委员会可以持备案证明和印章刻制证明按照有关规定刻制业主大会印章和业主委员会印章。业主委员会印章印文中应当包含名称和届别。
备案事项发生变更的，业主委员会或者物业管理委员会应当自变更之日起三十日内，向物业所在地街道办事处或者乡镇人民政府备案。
街道办事处或者乡镇人民政府应当自备案之日起三日内，将备案情况告知物业所在地县（区）物业行政主管部门。
日数余量 · 「自依法选举产生之日起三十日内」
-/
def check_cbae8a51b995_25 := remaining .day 30
theorem rule_cbae8a51b995_25 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cbae8a51b995_25 .day 29, check_cbae8a51b995_25 .day 30, check_cbae8a51b995_25 .day 31, check_cbae8a51b995_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第三十五条　业主委员会任期届满的，应当自届满之日起五日内向新一届业主委员会移交其保管的印章、档案以及其他属于全体业主共有的财物，并办理交接手续；未选举产生新一届业主委员会的，向物业所在地居（村）民委员会移交，由其暂时代管，物业所在地的街道办事处或者乡镇人民政府应当进行监督、指导；居（村）民委员会应当在新一届业主委员会选举产生并办理换届备案手续后十个工作日内，将其代为保管的印章、档案以及其他属于全体业主共有的财物移交给新一届业主委员会。
业主委员会成员资格终止或者被罢免的，应当自资格终止之日起五日内向业主委员会移交其保管的印章、档案以及其他属于全体业主共有的财物。
未在规定时间内移交的，由物业所在地街道办事处或者乡镇人民政府责令其七日内移交，物业所在地公安机关应当协助解决。
日数余量 · 「自届满之日起五日内」
-/
def check_cbae8a51b995_35 := remaining .day 5
theorem rule_cbae8a51b995_35 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_cbae8a51b995_35 .day 4, check_cbae8a51b995_35 .day 5, check_cbae8a51b995_35 .day 6, check_cbae8a51b995_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第四十三条　经业主依法共同决定，业主可以对物业实施自行管理或者部分自行管理。物业所在地街道办事处或者乡镇人民政府应当予以指导、协助。
自行管理或者部分自行管理的方式、内容、标准、费用收取等事项，不得违反法律、法规规定，不得损害社会公共利益、侵害业主和他人的合法权益。
物业管理区域内电梯等具有专业技术要求的共用设施设备的定期检验、维修和养护，应当由具备资质的专业机构或者人员实施；共用设施设备的维修和养护无资质要求的，可以由业主自行管理。
业主依法共同决定对物业实施自行管理或者部分自行管理的，应当在作出决定之日起十日内书面告知物业所在地街道办事处或者乡镇人民政府。
日数余量 · 「十日内」
-/
def check_cbae8a51b995_43 := remaining .day 10
theorem rule_cbae8a51b995_43 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cbae8a51b995_43 .day 9, check_cbae8a51b995_43 .day 10, check_cbae8a51b995_43 .day 11, check_cbae8a51b995_43 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第四十五条　物业服务人应当在物业管理区域内的显著位置公示下列信息，并可以通过电子信息方式告知全体业主：
（一）物业服务人营业执照、项目负责人的基本情况以及联系方式、物业服务投诉电话；
（二）物业服务合同约定的服务事项、服务质量要求、收费标准和收取办法等；
（三）电梯、消防、监控安防等设施设备日常维修保养单位的名称、资质、联系方式和应急处置方案等；
（四）由物业服务人负责的物业共用部位和共用设施设备经营、收益以及管理情况等；
（五）物业服务合同履行以及物业服务项目收支情况；
（六）由物业服务人申请使用的维修资金使用情况；
（七）年度工作情况报告；
（八）法律、法规规定或者物业服务合同约定应当公示的其他信息。
信息发生变更的，物业服务人应当自变更之日起七日内更新信息。
业主、业主大会、业主委员会或者物业管理委员会对公示的信息提出异议的，物业服务人应当做好记录并作出答复。业主要求查询物业服务合同履行情况的，物业服务人应当提供相关资料。
日数余量 · 「自变更之日起七日内」
-/
def check_cbae8a51b995_45 := remaining .day 7
theorem rule_cbae8a51b995_45 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cbae8a51b995_45 .day 6, check_cbae8a51b995_45 .day 7, check_cbae8a51b995_45 .day 8, check_cbae8a51b995_45 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第五十条　物业服务人承接前期物业服务项目时，应当按照国家有关规定和前期物业服务合同约定，与建设单位共同对物业共用部位和共用设施设备进行承接查验。业主的物业专有部分由业主查验。业主在查验过程中对房屋规划、面积、质量以及建设单位承诺等内容有异议的，应当向建设单位提出。建设单位对业主提出的查验异议，应当及时处理。业主向物业服务人提出的，物业服务人应当及时转告建设单位。
物业服务人应当自物业交接之日起三十日内，依法持相关文件资料向物业所在地县（区）物业行政主管部门备案。县（区）物业行政主管部门应当自备案之日起三个工作日内，将备案情况告知物业所在地街道办事处或者乡镇人民政府。
既有物业新选聘的物业服务人按照物业服务合同约定承接物业时，应当对物业共用部位和共用设施设备进行查验，并保存查验记录。
日数余量 · 「自物业交接之日起三十日内」
-/
def check_cbae8a51b995_50 := remaining .day 30
theorem rule_cbae8a51b995_50 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cbae8a51b995_50 .day 29, check_cbae8a51b995_50 .day 30, check_cbae8a51b995_50 .day 31, check_cbae8a51b995_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第五十一条　实施承接查验的新建物业，应当具备下列条件：
（一）建设工程竣工验收合格，并经住房和城乡建设行政主管部门备案；
（二）供水、排水、供气、供热、供电、通信、有线电视等专业经营设施设备按照规划设计要求建成，并依法移交给相关专业经营单位管理；
（三）教育、邮政、医疗卫生、文化体育、环境卫生、社区服务等公共服务设施按照规划设计要求建成；
（四）道路、绿地、公共照明、物业服务用房等公共配套设施按照规划设计要求建成，并满足使用功能要求；
（五）电梯、二次供水、高压供电、消防设施、压力容器、监控安防等共用设施设备依法取得使用合格证书；
（六）完成停车库（位）、车辆充电设施设备的配置；
（七）建设工程分期建设的，已建成区域周边场地清洁、道路平整，与施工区域有明显有效的隔离措施；
（八）物业使用、维护和管理的相关技术资料完整齐全；
（九）法律、法规规定的其他条件。
全部条件 · 「实施承接查验的新建物业，应当具备下列条件：」
-/
def check_cbae8a51b995_51 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8 && x9
theorem rule_cbae8a51b995_51 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cbae8a51b995_51 x1 x2 x3 x4 x5 x6 x7 x8 x9 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true ∧ x9 = true := by
  simp [check_cbae8a51b995_51, and_assoc]
example : (check_cbae8a51b995_51 true true true true true true true true true, check_cbae8a51b995_51 true true true true true true true true false, check_cbae8a51b995_51 false true true true true true true true true) =
    (true, false, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第五十二条　物业服务合同终止的，原物业服务人应当在约定期限或者物业服务合同依法解除后十五日内，或者在接到解聘通知之日起三十日内退出物业管理区域，结清预收、代收和预付、代付的有关费用，将物业共用部位和共用设施设备、物业服务用房等资产和相关设施，物业档案，以及物业服务所必需的相关资料，交还给业主委员会、物业管理委员会、决定自行管理的业主或者其指定的人，并配合新选聘的物业服务人做好交接工作。
原物业服务人不得以业主欠交物业费、对业主共同决定有异议等为由拒绝退出物业管理区域或者拒绝办理交接，不得以任何理由阻挠、干扰、妨碍新选聘的物业服务人进入物业管理区域提供服务。
日数余量 · 「十五日内」
-/
def check_cbae8a51b995_52 := remaining .day 15
theorem rule_cbae8a51b995_52 (used : Nat) :
    (∃ r : Int, check_cbae8a51b995_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cbae8a51b995_52 .day 14, check_cbae8a51b995_52 .day 15, check_cbae8a51b995_52 .day 16, check_cbae8a51b995_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第六十五条　建设单位违反本条例第十四条第一款规定，未按照要求及时报送筹备召开首次业主大会会议所需相关文件资料的，由市、县（区）物业行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_cbae8a51b995_65 := inBand 1000000 3000000
theorem rule_cbae8a51b995_65 (fen : Nat) :
    check_cbae8a51b995_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cbae8a51b995_65 999999, check_cbae8a51b995_65 1000000, check_cbae8a51b995_65 3000000, check_cbae8a51b995_65 3000001) =
    (false, true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第六十六条　物业服务人违反本条例第十四条第二款规定，未按照要求及时提供由其保管的相关文件资料的，由市、县（区）物业行政主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cbae8a51b995_66 := inBand 500000 2000000
theorem rule_cbae8a51b995_66 (fen : Nat) :
    check_cbae8a51b995_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cbae8a51b995_66 499999, check_cbae8a51b995_66 500000, check_cbae8a51b995_66 2000000, check_cbae8a51b995_66 2000001) =
    (false, true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第六十七条　业主委员会成员违反本条例第三十一条规定，实施相关禁止性行为的，由县（区）物业行政主管部门责令限期改正；逾期不改正的，处三千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_cbae8a51b995_67 := inBand 300000 1000000
theorem rule_cbae8a51b995_67 (fen : Nat) :
    check_cbae8a51b995_67 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_cbae8a51b995_67 299999, check_cbae8a51b995_67 300000, check_cbae8a51b995_67 1000000, check_cbae8a51b995_67 1000001) =
    (false, true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第六十八条　物业服务人违反本条例第四十五条规定，未公示相关信息的，由市、县（区）物业行政主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cbae8a51b995_68 := inBand 500000 2000000
theorem rule_cbae8a51b995_68 (fen : Nat) :
    check_cbae8a51b995_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cbae8a51b995_68 499999, check_cbae8a51b995_68 500000, check_cbae8a51b995_68 2000000, check_cbae8a51b995_68 2000001) =
    (false, true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第六十九条　物业服务人违反本条例第四十六条第一款规定，物业管理区域内发生相关重大事项时未履行相关义务的，由市、县（区）物业行政主管部门按照下列规定予以处罚：
（一）未采取应急措施的，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；
（二）未履行报告或者通知义务的，处五千元以上二万元以下罚款。
物业服务人的行为违反突发事件应对法律、法规规定的，依照相关规定予以处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_cbae8a51b995_69 := inBand 1000000 3000000
theorem rule_cbae8a51b995_69 (fen : Nat) :
    check_cbae8a51b995_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cbae8a51b995_69 999999, check_cbae8a51b995_69 1000000, check_cbae8a51b995_69 3000000, check_cbae8a51b995_69 3000001) =
    (false, true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第七十条　物业服务人违反本条例第四十七条第五项规定，擅自减少服务项目或者降低服务标准的，由市、县市场监督管理行政主管部门依照价格违法行为有关规定予以处罚。
物业服务人违反本条例第四十七条第七项规定，擅自阻碍或者变相阻碍业主出入物业管理区域、出入户、使用电梯或者车辆进出车库（位）的，由市、县（区）物业行政主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cbae8a51b995_70 := inBand 500000 2000000
theorem rule_cbae8a51b995_70 (fen : Nat) :
    check_cbae8a51b995_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cbae8a51b995_70 499999, check_cbae8a51b995_70 500000, check_cbae8a51b995_70 2000000, check_cbae8a51b995_70 2000001) =
    (false, true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第七十一条　业主、物业使用人、物业服务人违反本条例第五十三条第一款规定，实施相关禁止性行为的，由县（区）物业行政主管部门或者其他相关行政主管部门依照相关法律、法规予以处罚。
物业服务人违反本条例第五十三条第二款规定，对业主或者物业使用人实施的相关禁止性行为，负有报告义务而未及时报告的，由县（区）物业行政主管部门处二千元以上五千元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_cbae8a51b995_71 := inBand 200000 500000
theorem rule_cbae8a51b995_71 (fen : Nat) :
    check_cbae8a51b995_71 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_cbae8a51b995_71 199999, check_cbae8a51b995_71 200000, check_cbae8a51b995_71 500000, check_cbae8a51b995_71 500001) =
    (false, true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第七十二条　相关专业经营单位违反本条例第五十七条规定，依照下列规定予以处罚：
（一）临时占用、挖掘物业管理区域内的共用道路或者其他场地，未在规定期限内恢复原状的，由市、县（区）物业行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；
（二）临时占用、挖掘物业管理区域内的共用绿地，未办理相关手续的，由城市管理行政主管部门依照绿化管理有关规定处罚。
前款违法行为造成损失的，相关专业经营单位应当承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_cbae8a51b995_72 := inBand 1000000 3000000
theorem rule_cbae8a51b995_72 (fen : Nat) :
    check_cbae8a51b995_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cbae8a51b995_72 999999, check_cbae8a51b995_72 1000000, check_cbae8a51b995_72 3000000, check_cbae8a51b995_72 3000001) =
    (false, true, true, false) := by decide

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文
第十六条　违反本条例第八条第四款规定，自然人、法人或者非法人组织设置露天市场的，由县级以上人民政府城市管理部门责令停止违法行为，没收违法所得，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c74c73cc40bd_16 := inBand 1000000 3000000
theorem rule_c74c73cc40bd_16 (fen : Nat) :
    check_c74c73cc40bd_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c74c73cc40bd_16 999999, check_c74c73cc40bd_16 1000000, check_c74c73cc40bd_16 3000000, check_c74c73cc40bd_16 3000001) =
    (false, true, true, false) := by decide

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文
第十八条　违反本条例第十二条第三款规定，抢占摊位或者将所占摊位转让他人的，由县级以上人民政府城市管理部门收回所占摊位，没收违法所得，并处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_c74c73cc40bd_18 := inBand 50000 200000
theorem rule_c74c73cc40bd_18 (fen : Nat) :
    check_c74c73cc40bd_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c74c73cc40bd_18 49999, check_c74c73cc40bd_18 50000, check_c74c73cc40bd_18 200000, check_c74c73cc40bd_18 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
