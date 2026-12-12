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

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文
第六十一条　常务委员会在地方性法规公布后的十五日内按照法规备案要求将常务委员会的发布公告、法规文本及其说明的纸质文本和电子文本报送省人民代表大会常务委员会；地方性法规被修改的，应当同时报送新的法规文本。
日数余量 · 「十五日内」
-/
def check_ef6133525b40_61 := remaining .day 15
theorem rule_ef6133525b40_61 (used : Nat) :
    (∃ r : Int, check_ef6133525b40_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ef6133525b40_61 .day 14, check_ef6133525b40_61 .day 15, check_ef6133525b40_61 .day 16, check_ef6133525b40_61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文
第六十七条　市地方性法规解释，应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_ef6133525b40_67 := remaining .day 15
theorem rule_ef6133525b40_67 (used : Nat) :
    (∃ r : Int, check_ef6133525b40_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ef6133525b40_67 .day 14, check_ef6133525b40_67 .day 15, check_ef6133525b40_67 .day 16, check_ef6133525b40_67 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文
第五十条　违反本条例第三十五条规定，未建立种植、采收和初级产品生产加工台账，未如实记录、提供可供追溯相关信息的，由农业农村主管部门责令限期改正；逾期不改正的，对化州柚种植企业、合作社和化橘红生产加工单位处二千元以上二万元以下罚款。
违反本条例第三十五条规定，未建立仓储、物流、销售等台账，未如实记录、提供可供追溯相关信息的，由农业农村主管部门或者其他有关主管部门责令限期改正；逾期不改正的，对单位处五千元以上一万元以下罚款，对个人处三千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b07f33457eb2_50 := inBand 200000 2000000
theorem rule_b07f33457eb2_50 (fen : Nat) :
    check_b07f33457eb2_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b07f33457eb2_50 199999, check_b07f33457eb2_50 200000, check_b07f33457eb2_50 2000000, check_b07f33457eb2_50 2000001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第四十三条　违反本条例第十条第二款规定，托运人委托未依法取得相应类别危险货物道路运输许可的企业承运危险化学品的，由交通运输主管部门责令改正，处十万元以上二十万元以下罚款，有违法所得的，没收违法所得；拒不改正的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_b4388f7cdf3e_43 := inBand 10000000 20000000
theorem rule_b4388f7cdf3e_43 (fen : Nat) :
    check_b4388f7cdf3e_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_b4388f7cdf3e_43 9999999, check_b4388f7cdf3e_43 10000000, check_b4388f7cdf3e_43 20000000, check_b4388f7cdf3e_43 20000001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第四十四条　违反本条例第十二条规定，危险化学品道路运输企业或者单位聘用的驾驶人员、装卸管理人员、押运人员等从业人员未取得从业资格从事危险化学品道路运输作业的，由交通运输主管部门责令改正，处五万元以上十万元以下的罚款；拒不改正的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b4388f7cdf3e_44 := inBand 5000000 10000000
theorem rule_b4388f7cdf3e_44 (fen : Nat) :
    check_b4388f7cdf3e_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b4388f7cdf3e_44 4999999, check_b4388f7cdf3e_44 5000000, check_b4388f7cdf3e_44 10000000, check_b4388f7cdf3e_44 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第四十五条　违反本条例第十三条规定，未对从业人员以及本企业或者单位与危险化学品道路运输活动紧密相关的其他人员进行安全生产教育和培训的，由交通运输主管部门责令限期改正，可以处五万元以下的罚款；逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b4388f7cdf3e_45 := inBand 5000000 10000000
theorem rule_b4388f7cdf3e_45 (fen : Nat) :
    check_b4388f7cdf3e_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b4388f7cdf3e_45 4999999, check_b4388f7cdf3e_45 5000000, check_b4388f7cdf3e_45 10000000, check_b4388f7cdf3e_45 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第四十六条　危险化学品道路运输企业或者单位违反本条例第十四条规定，使用安全技术条件不符合国家标准要求的专用车辆运输危险化学品的，由公安机关责令改正，处五万元以上十万元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
非法更换、改装或者加装罐式专用车辆的罐体的，由交通运输主管部门责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b4388f7cdf3e_46 := inBand 5000000 10000000
theorem rule_b4388f7cdf3e_46 (fen : Nat) :
    check_b4388f7cdf3e_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b4388f7cdf3e_46 4999999, check_b4388f7cdf3e_46 5000000, check_b4388f7cdf3e_46 10000000, check_b4388f7cdf3e_46 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第四十七条　危险化学品道路运输企业或者单位违反本条例第十六条规定的，由交通运输主管部门依照下列规定处以罚款：
（一）未按规定配备专职监控人员的，处三千元以上八千元以下的罚款；
（二）动态监控人员在工作期间擅自离开工作岗位或者未及时提醒纠正违法驾驶行为的，处一千元以上三千元以下的罚款。
罚款区间 · 「三千元以上八千元以下的罚款」
-/
def check_b4388f7cdf3e_47 := inBand 300000 800000
theorem rule_b4388f7cdf3e_47 (fen : Nat) :
    check_b4388f7cdf3e_47 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 500000 :=
  offset_iff 300000 800000 fen (by decide)
example : (check_b4388f7cdf3e_47 299999, check_b4388f7cdf3e_47 300000, check_b4388f7cdf3e_47 800000, check_b4388f7cdf3e_47 800001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第四十九条　违反本条例第二十二条第二款规定，罐式专用车辆罐体、可移动罐柜、罐式集装箱的关闭装置在运输过程未处于关闭状态的，由交通运输主管部门责令驾驶人员改正，处一千元以上三千元以下的罚款。
违反本条例第二十二条第五款规定，驾驶人员、押运人员非法卸载、分装或者并车装载所运输危险化学品的，由交通运输主管部门处五千元以上一万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_b4388f7cdf3e_49 := inBand 100000 300000
theorem rule_b4388f7cdf3e_49 (fen : Nat) :
    check_b4388f7cdf3e_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_b4388f7cdf3e_49 99999, check_b4388f7cdf3e_49 100000, check_b4388f7cdf3e_49 300000, check_b4388f7cdf3e_49 300001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第五十一条　违反本条例第二十五条第一款规定，负责危险化学品装卸作业的企业或者单位未严格执行充装或者装载查验制度的，由交通运输、应急管理或者住房城乡建设主管部门责令改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_b4388f7cdf3e_51 := inBand 1000000 3000000
theorem rule_b4388f7cdf3e_51 (fen : Nat) :
    check_b4388f7cdf3e_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b4388f7cdf3e_51 999999, check_b4388f7cdf3e_51 1000000, check_b4388f7cdf3e_51 3000000, check_b4388f7cdf3e_51 3000001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第五十二条　违反本条例第二十八条规定，从事危险化学品道路运输、装卸的企业或者单位录入虚假的信息的，由相关主管部门责令限期改正，逾期不改正的，处一千元以上五千元以下的罚款；法律、法规另有规定的，从其规定。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_b4388f7cdf3e_52 := inBand 100000 500000
theorem rule_b4388f7cdf3e_52 (fen : Nat) :
    check_b4388f7cdf3e_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b4388f7cdf3e_52 99999, check_b4388f7cdf3e_52 100000, check_b4388f7cdf3e_52 500000, check_b4388f7cdf3e_52 500001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第五十三条　本条例自2021年2月1日起施行。
施行日 · 「本条例自2021年2月1日起施行。」
-/
def check_b4388f7cdf3e_53 := reached 20210201
theorem rule_b4388f7cdf3e_53 (d : Nat) (h : check_b4388f7cdf3e_53 d) (later : Nat) (le : d ≤ later) :
    check_b4388f7cdf3e_53 later := reached_later h le
example : ¬ check_b4388f7cdf3e_53 20210131 ∧ check_b4388f7cdf3e_53 20210201 := by
  unfold check_b4388f7cdf3e_53 reached
  decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文
第十三条　鼓励单位和个人向古荔枝树主管部门报告未经认定和公布的古荔枝树资源信息。古荔枝树主管部门应当在接到报告后五个工作日内组织调查核实，情况属实的，及时组织鉴定。
工作日数余量 · 「五个工作日内」
-/
def check_d84363101a41_13 := remaining .workday 5
theorem rule_d84363101a41_13 (used : Nat) :
    (∃ r : Int, check_d84363101a41_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d84363101a41_13 .workday 4, check_d84363101a41_13 .workday 5, check_d84363101a41_13 .workday 6, check_d84363101a41_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文
第二十一条　古荔枝树遭受损害或者出现生长衰弱、濒临死亡等生长异常情况的，日常养护责任主体应当及时报告古荔枝树主管部门。古荔枝树主管部门在接到报告后五个工作日内，组织专业技术人员开展现场调查、诊断，查明原因和责任，科学制订抢救复壮方案，并采取抢救、治理和复壮等措施。
古荔枝树的生长状况对公民生命财产安全及重大公共利益可能造成危害的，日常养护责任主体应当及时向区（县级市）古荔枝树主管部门报告，并在其指导下采取适当修剪、搭设支架等防护措施消除安全隐患。
工作日数余量 · 「五个工作日内」
-/
def check_d84363101a41_21 := remaining .workday 5
theorem rule_d84363101a41_21 (used : Nat) :
    (∃ r : Int, check_d84363101a41_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d84363101a41_21 .workday 4, check_d84363101a41_21 .workday 5, check_d84363101a41_21 .workday 6, check_d84363101a41_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文
第二十八条　古荔枝树保护范围内禁止下列行为：
（一）挖割古荔枝树树瘤；
（二）新种植树木或者其他植物；
（三）堆放物品；
（四）烧灰积肥、焚烧枯枝落叶或者燃放烟花爆竹；
（五）法律、法规规定的其他损害古荔枝树及其生长环境的行为。
禁止行为 · 「古荔枝树保护范围内禁止下列行为：」
-/
def check_d84363101a41_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d84363101a41_28 (x1 x2 x3 x4 x5 : Bool) :
    check_d84363101a41_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d84363101a41_28, and_assoc]
example : (check_d84363101a41_28 false false false false false, check_d84363101a41_28 false false false false true, check_d84363101a41_28 true false false false false) =
    (false, true, true) := by decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文
第四十一条　违反本条例第二十八条第一项、第四项规定，损害古荔枝树及其生长环境的，由古荔枝树主管部门责令停止违法行为、采取补救措施，没收违法所得，并处一万元以上十万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处五万元以上二十万元以下的罚款。
违反本条例第二十八条第二项、第三项规定，损害古荔枝树及其生长环境的，由古荔枝树主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处一万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处一万元以上十万元以下的罚款。
违反本条例规定，损害古荔枝树及其生长环境，造成古荔枝树死亡的，由古荔枝树主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照下列规定处以罚款：
（一）涉及实行一级保护的古荔枝树的，处每株五十万元以上一百万元以下的罚款；
（二）涉及实行二级保护的古荔枝树的，处每株二十万元以上五十万元以下的罚款；
（三）涉及实行三级保护的古荔枝树的，处每株十万元以上二十万元以下的罚款。
违反本条例规定，给他人造成损失的，依法承担赔偿责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_d84363101a41_41 := inBand 5000000 20000000
theorem rule_d84363101a41_41 (fen : Nat) :
    check_d84363101a41_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d84363101a41_41 4999999, check_d84363101a41_41 5000000, check_d84363101a41_41 20000000, check_d84363101a41_41 20000001) =
    (false, true, true, false) := by decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文
第四十二条　违反本条例第二十九条第一款规定，由古荔枝树主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处五千元以上一万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处一万元以上十万元以下的罚款。
违反本条例第二十九条第二款规定，由古荔枝树主管部门责令改正，拒不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_d84363101a41_42 := inBand 500000 1000000
theorem rule_d84363101a41_42 (fen : Nat) :
    check_d84363101a41_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d84363101a41_42 499999, check_d84363101a41_42 500000, check_d84363101a41_42 1000000, check_d84363101a41_42 1000001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第四十四条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢弃果皮、纸屑、烟头、饮料罐、口香糖、塑料袋等废弃物；
（三）从建筑物、机动车内向外抛掷垃圾；
（四）法律、法规、规章规定的其他影响城市环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_7b314c82ae9d_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7b314c82ae9d_44 (x1 x2 x3 x4 : Bool) :
    check_7b314c82ae9d_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7b314c82ae9d_44, and_assoc]
example : (check_7b314c82ae9d_44 false false false false, check_7b314c82ae9d_44 false false false true, check_7b314c82ae9d_44 true false false false) =
    (false, true, true) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第五十七条　市容和环境卫生主管部门、镇人民政府、街道办事处以及其他相关主管部门及其工作人员，违反本条例，有下列行为之一，造成不良影响的，对直接负责的主管人员和其他责任人员依法给予处分：
（一）未依法履行确定责任区范围、市容和环境卫生责任人等职责的；
（二）未依法履行市容和环境卫生管理职责的；
（三）未依法处理违反市容和环境卫生管理规定行为的投诉和举报的；
（四）未建立和落实市容和环境卫生责任区监督检查制度的；
（五）法律、法规规定的其他违法行为。
任一情形 · 「市容和环境卫生主管部门、镇人民政府、街道办事处以及其他相关主管部门及其工作人员，违反本条例，有下列行为之一，造成不良影响的，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_7b314c82ae9d_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7b314c82ae9d_57 (x1 x2 x3 x4 x5 : Bool) :
    check_7b314c82ae9d_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7b314c82ae9d_57, and_assoc]
example : (check_7b314c82ae9d_57 false false false false false, check_7b314c82ae9d_57 false false false false true, check_7b314c82ae9d_57 true false false false false) =
    (false, true, true) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第五十八条　违反本条例第二十条第一款规定，在公共广场、公园、临街公共用地和临街建（构）筑物的阳台、窗台、景观台、外墙、外走廊、顶部等吊挂、晾晒、堆放有碍市容物品的，责令限期改正；逾期不改正的，可以处五十元以上五百元以下罚款。
违反本条例第二十条第二款规定，临街阳台安装防盗网超出建筑物外墙的，责令限期改正；逾期不改正的，可以处一百元以上一千元以下罚款。
违反本条例第二十条第三款规定，空调外机冷却水向外排放的，责令限期改正、采取补救措施，并可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_7b314c82ae9d_58 := inBand 5000 50000
theorem rule_7b314c82ae9d_58 (fen : Nat) :
    check_7b314c82ae9d_58 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_7b314c82ae9d_58 4999, check_7b314c82ae9d_58 5000, check_7b314c82ae9d_58 50000, check_7b314c82ae9d_58 50001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第五十九条　违反本条例第二十一条规定，擅自在街道两侧和公共场地搭建建（构）筑物或者其他设施，或者经批准临时建设到期后未及时拆除的，责令限期拆除；逾期未拆除的，依法强制拆除，并可以处临时建设工程造价一倍以下的罚款。
擅自在街道两侧和公共场地堆放物料，以及经批准期满后未按规定及时清理现场和废弃物的，责令限期清理，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7b314c82ae9d_59 := inBand 50000 500000
theorem rule_7b314c82ae9d_59 (fen : Nat) :
    check_7b314c82ae9d_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7b314c82ae9d_59 49999, check_7b314c82ae9d_59 50000, check_7b314c82ae9d_59 500000, check_7b314c82ae9d_59 500001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十一条　违反本条例第二十三条第二款、第三款、第五款规定的，责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7b314c82ae9d_61 := inBand 1000000 10000000
theorem rule_7b314c82ae9d_61 (fen : Nat) :
    check_7b314c82ae9d_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7b314c82ae9d_61 999999, check_7b314c82ae9d_61 1000000, check_7b314c82ae9d_61 10000000, check_7b314c82ae9d_61 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十二条　违反本条例第二十四条第一款规定，运输散装、流体物料的车辆和船舶未采取密闭、包扎、覆盖或者其他有效措施，沿途泄漏、遗撒和飞扬的，或者未按照规定路线行驶的，责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
违反本条例第二十四条第二款规定，运输已屠宰牲畜未采取遮闭、包扎等措施，沿途裸露、遗洒、滴漏的，责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7b314c82ae9d_62 := inBand 200000 2000000
theorem rule_7b314c82ae9d_62 (fen : Nat) :
    check_7b314c82ae9d_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7b314c82ae9d_62 199999, check_7b314c82ae9d_62 200000, check_7b314c82ae9d_62 2000000, check_7b314c82ae9d_62 2000001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十五条　违反本条例第二十七条第三款规定，擅自施划城市道路临时泊位标线的，由公安机关交通管理部门责令改正，对个人处五千元罚款，对单位处二万元罚款，并没收违法所得；擅自铲除城市道路临时泊位标线的，由公安机关交通管理部门处五百元以上二千元以下罚款；在城市道路临时泊位内阻碍或者设置障碍妨碍他人停车的，由公安机关交通管理部门责令清除障碍，处警告或者二百元罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7b314c82ae9d_65 := inBand 50000 200000
theorem rule_7b314c82ae9d_65 (fen : Nat) :
    check_7b314c82ae9d_65 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7b314c82ae9d_65 49999, check_7b314c82ae9d_65 50000, check_7b314c82ae9d_65 200000, check_7b314c82ae9d_65 200001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十六条　违反本条例第二十九条规定，在城市建筑物、设施以及树木上涂写、刻画，擅自张挂、张贴和设置临时标语、彩旗、气球的，责令限期改正、采取补救措施，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_7b314c82ae9d_66 := inBand 5000 50000
theorem rule_7b314c82ae9d_66 (fen : Nat) :
    check_7b314c82ae9d_66 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_7b314c82ae9d_66 4999, check_7b314c82ae9d_66 5000, check_7b314c82ae9d_66 50000, check_7b314c82ae9d_66 50001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十七条　违反本条例第三十二条规定，擅自超出经营地址的门、窗、外墙进行店外经营、作业或者摆设物品的，责令立即改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7b314c82ae9d_67 := inBand 20000 200000
theorem rule_7b314c82ae9d_67 (fen : Nat) :
    check_7b314c82ae9d_67 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7b314c82ae9d_67 19999, check_7b314c82ae9d_67 20000, check_7b314c82ae9d_67 200000, check_7b314c82ae9d_67 200001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十八条　违反本条例第三十三条规定，占用城市道路和公共场地从事车辆清洗或者维修业务的，责令限期改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7b314c82ae9d_68 := inBand 100000 500000
theorem rule_7b314c82ae9d_68 (fen : Nat) :
    check_7b314c82ae9d_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7b314c82ae9d_68 99999, check_7b314c82ae9d_68 100000, check_7b314c82ae9d_68 500000, check_7b314c82ae9d_68 500001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第六十九条　违反本条例第三十四条第一款规定，在城市道路及道路两侧建筑物退让道路红线之间的区域、人行天桥、地下通道、公园、广场等公共场所进行临时经营活动的，责令改正，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_7b314c82ae9d_69 := inBand 5000 50000
theorem rule_7b314c82ae9d_69 (fen : Nat) :
    check_7b314c82ae9d_69 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_7b314c82ae9d_69 4999, check_7b314c82ae9d_69 5000, check_7b314c82ae9d_69 50000, check_7b314c82ae9d_69 50001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十条　违反本条例第三十八条规定，擅自在城市道路上空、公共场所以及楼宇之间新设架空管线的，责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7b314c82ae9d_70 := inBand 200000 2000000
theorem rule_7b314c82ae9d_70 (fen : Nat) :
    check_7b314c82ae9d_70 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7b314c82ae9d_70 199999, check_7b314c82ae9d_70 200000, check_7b314c82ae9d_70 2000000, check_7b314c82ae9d_70 2000001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十二条　违反本条例第四十四条规定的，责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7b314c82ae9d_72 := inBand 10000 100000
theorem rule_7b314c82ae9d_72 (fen : Nat) :
    check_7b314c82ae9d_72 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7b314c82ae9d_72 9999, check_7b314c82ae9d_72 10000, check_7b314c82ae9d_72 100000, check_7b314c82ae9d_72 100001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十三条　违反本条例第四十五条第三款规定，未在规定的时间、地点分类投放生活垃圾，责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上一千元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_7b314c82ae9d_73 := inBand 5000000 50000000
theorem rule_7b314c82ae9d_73 (fen : Nat) :
    check_7b314c82ae9d_73 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_7b314c82ae9d_73 4999999, check_7b314c82ae9d_73 5000000, check_7b314c82ae9d_73 50000000, check_7b314c82ae9d_73 50000001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十四条　违反本条例第四十六条规定，居民家庭装修废弃物和废弃的大件家具、电器等不按指定地点投放的，责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_7b314c82ae9d_74 := inBand 10000 50000
theorem rule_7b314c82ae9d_74 (fen : Nat) :
    check_7b314c82ae9d_74 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_7b314c82ae9d_74 9999, check_7b314c82ae9d_74 10000, check_7b314c82ae9d_74 50000, check_7b314c82ae9d_74 50001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十六条　违反本条例第四十八条第二款规定，未将餐厨垃圾交由符合条件的单位收运和处理的，依照《中华人民共和国生态环境法典》的有关规定予以处罚；餐厨垃圾直接排入公共水域、厕所、市政管道的，责令限期改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7b314c82ae9d_76 := inBand 500000 5000000
theorem rule_7b314c82ae9d_76 (fen : Nat) :
    check_7b314c82ae9d_76 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7b314c82ae9d_76 499999, check_7b314c82ae9d_76 500000, check_7b314c82ae9d_76 5000000, check_7b314c82ae9d_76 5000001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十七条　违反本条例第四十九条规定，集贸市场环境卫生未能达到保洁要求的，责令市场开办者、经营管理者限期改正；拒不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_7b314c82ae9d_77 := inBand 300000 1000000
theorem rule_7b314c82ae9d_77 (fen : Nat) :
    check_7b314c82ae9d_77 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_7b314c82ae9d_77 299999, check_7b314c82ae9d_77 300000, check_7b314c82ae9d_77 1000000, check_7b314c82ae9d_77 1000001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十八条　违反本条例第五十条规定，非因教学、科研等特殊需要，在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等畜禽的，责令限期处理；逾期未处理的，予以没收，并可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_7b314c82ae9d_78 := inBand 5000 50000
theorem rule_7b314c82ae9d_78 (fen : Nat) :
    check_7b314c82ae9d_78 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_7b314c82ae9d_78 4999, check_7b314c82ae9d_78 5000, check_7b314c82ae9d_78 50000, check_7b314c82ae9d_78 50001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第七十九条　违反本条例第五十一条第一款规定，携带猫、狗、仓鼠、蜥蜴等宠物乘坐公共交通工具，以及进入室内公共场所和未经同意的室外公共场所的，责令改正，可以处五十元以上二百元以下罚款；携带宠物在其它场所或者地段活动，未有效约束宠物的，责令改正，拒不改正的，对单位处一千元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
违反本条例第五十一条第二款规定，携带人未及时清除其宠物在公共场所排泄的粪便的，责令清理；拒不清理的，处二百元罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_7b314c82ae9d_79 := inBand 100000 200000
theorem rule_7b314c82ae9d_79 (fen : Nat) :
    check_7b314c82ae9d_79 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_7b314c82ae9d_79 99999, check_7b314c82ae9d_79 100000, check_7b314c82ae9d_79 200000, check_7b314c82ae9d_79 200001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第八十条　违反本条例第五十二条规定，废品收购单位没有采取围挡、遮盖等措施，收购的废弃物散落的，责令限期改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7b314c82ae9d_80 := inBand 50000 200000
theorem rule_7b314c82ae9d_80 (fen : Nat) :
    check_7b314c82ae9d_80 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7b314c82ae9d_80 49999, check_7b314c82ae9d_80 50000, check_7b314c82ae9d_80 200000, check_7b314c82ae9d_80 200001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第八十一条　违反本条例第五十五条第二款规定，乱丢乱倒乱排废弃物、污泥、污水的，责令限期改正，可以处五百元以上五千元以下罚款。
违反本条例第五十五条第三款规定，化粪池堵塞、粪便及污水外溢时，责任人未及时疏通、清除的，责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7b314c82ae9d_81 := inBand 50000 500000
theorem rule_7b314c82ae9d_81 (fen : Nat) :
    check_7b314c82ae9d_81 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7b314c82ae9d_81 49999, check_7b314c82ae9d_81 50000, check_7b314c82ae9d_81 500000, check_7b314c82ae9d_81 500001) =
    (false, true, true, false) := by decide

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文
第三十二条　违反本条例第十条第五项规定，违反用电安全规定私拉电线（缆）、插座进行充电的，由电力管理部门责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_210403cce665_32 := inBand 20000 50000
theorem rule_210403cce665_32 (fen : Nat) :
    check_210403cce665_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_210403cce665_32 19999, check_210403cce665_32 20000, check_210403cce665_32 50000, check_210403cce665_32 50001) =
    (false, true, true, false) := by decide

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文
第二十六条　本条例自2025年11月9日起施行。
施行日 · 「本条例自2025年11月9日起施行。」
-/
def check_070dc95d1ae0_26 := reached 20251109
theorem rule_070dc95d1ae0_26 (d : Nat) (h : check_070dc95d1ae0_26 d) (later : Nat) (le : d ≤ later) :
    check_070dc95d1ae0_26 later := reached_later h le
example : ¬ check_070dc95d1ae0_26 20251108 ∧ check_070dc95d1ae0_26 20251109 := by
  unfold check_070dc95d1ae0_26 reached
  decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第十六条　镇人民政府应当于村庄规划被批准之日起十个工作日内将其在村庄公共场所公告，并在政府网站长期公布。
村庄规划的成果文件应当在村庄公共场所公布，由村民委员会保存并供村民查阅咨询。
工作日数余量 · 「十个工作日内」
-/
def check_666a5303770d_16 := remaining .workday 10
theorem rule_666a5303770d_16 (used : Nat) :
    (∃ r : Int, check_666a5303770d_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_666a5303770d_16 .workday 9, check_666a5303770d_16 .workday 10, check_666a5303770d_16 .workday 11, check_666a5303770d_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第三十三条　村庄建设禁止下列行为：
（一）未取得乡村建设规划许可，擅自建设房屋或者其他建（构）筑物；
（二）擅自改变乡村建设规划许可证许可的用地面积、位置、规模等进行建设；
（三）违法占用土地进行建设；
（四）应当取得施工许可证的建设工程，在未取得施工许可前擅自开工建设；
（五）其他法律法规禁止的行为。
禁止行为 · 「村庄建设禁止下列行为：」
-/
def check_666a5303770d_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_666a5303770d_33 (x1 x2 x3 x4 x5 : Bool) :
    check_666a5303770d_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_666a5303770d_33, and_assoc]
example : (check_666a5303770d_33 false false false false false, check_666a5303770d_33 false false false false true, check_666a5303770d_33 true false false false false) =
    (false, true, true) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第三十七条　属于农村集体经济组织成员的村民具有下列情形之一的，可以申请使用宅基地：
（一）已依法登记结婚或者本户中有两名以上已达法定婚龄的未婚子女需要分户，原有宅基地不能安置的；
（二）因自然灾害、村庄公益事业建设等原因导致宅基地不能使用，需要另行安置的；
（三）因实施村庄规划或者旧村改造，需要调整搬迁的；
（四）现有宅基地面积低于省规定标准，居住确有困难，需要新建住房或者扩大宅基地面积的；
（五）法律、法规规定的其他情形。
任一情形 · 「属于农村集体经济组织成员的村民具有下列情形之一的，可以申请使用宅基地：」
-/
def check_666a5303770d_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_666a5303770d_37 (x1 x2 x3 x4 x5 : Bool) :
    check_666a5303770d_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_666a5303770d_37, and_assoc]
example : (check_666a5303770d_37 false false false false false, check_666a5303770d_37 false false false false true, check_666a5303770d_37 true false false false false) =
    (false, true, true) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第三十八条　村民申请新宅基地，有下列情形之一的，不予批准：
（一）不符合村庄规划的；
（二）原有宅基地上住房已出卖、出租或者赠与他人的；
（三）原有宅基地被依法征收，已选择安置房或者货币补偿等安置方式的；
（四）原有宅基地使用面积低于省规定标准，居住确有困难，另行申请宅基地，但拒绝退出原有宅基地的；
（五）已拥有一处宅基地且面积不低于省规定标准的；
（六）所申请的地块存在权属争议的；
（七）法律、法规规定的其他情形。
任一情形 · 「村民申请新宅基地，有下列情形之一的，不予批准：」
-/
def check_666a5303770d_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_666a5303770d_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_666a5303770d_38 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_666a5303770d_38, and_assoc]
example : (check_666a5303770d_38 false false false false false false false, check_666a5303770d_38 false false false false false false true, check_666a5303770d_38 true false false false false false false) =
    (false, true, true) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第三十九条　村民申请建设住宅的，按照以下程序办理：
（一）村民以户为单位向所在组级农村集体经济组织提出宅基地和建房书面申请。所在组级农村集体经济组织收到申请后，提交农村集体经济组织成员大会或者成员代表会议讨论，经讨论同意后将具体情况在本农村集体经济组织范围内公示，公示时间不得少于五个工作日。
（二）公示期满无异议或者异议不成立的，将申请材料提交村级集体经济组织或村民委员会审查。
（三）村级集体经济组织或村民委员会审查同意后，向镇人民政府提交申请。
（四）镇人民政府接受申请后，应当及时组织审查和现场选址勘查，符合批准条件的，在接受申请后二十个工作日内依法核发农村宅基地批准书和乡村建设规划许可证，并予以公布；对不符合规定的，作出不予批准决定，并书面说明理由。申请人对不予批准决定不服的，可以依法申请行政复议或者提起行政诉讼。
没有组级农村集体经济组织的，可以向所在的村民小组提出申请；没有分设村民小组或宅基地和建房申请等事项已由村级集体经济组织或村民委员会办理的，村民直接向村级集体经济组织或村民委员会提出申请，经村民代表会议通过并在本集体经济组织范围内公示后，由村级集体经济组织或村民委员会签署意见，报镇人民政府审批。
涉及占用农用地的依照《中华人民共和国土地管理法》第四十四条的规定办理审批手续。
建房申请人符合本条例第三十七条规定的情形，且宅基地权属清晰，所在农村集体经济组织或者村民委员会不按规定出具审核意见和报送申请材料的，由镇人民政府责令改正。
工作日数余量 · 「二十个工作日内」
-/
def check_666a5303770d_39 := remaining .workday 20
theorem rule_666a5303770d_39 (used : Nat) :
    (∃ r : Int, check_666a5303770d_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_666a5303770d_39 .workday 19, check_666a5303770d_39 .workday 20, check_666a5303770d_39 .workday 21, check_666a5303770d_39 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第五十四条　违反本条例第四十六条第二款规定，建筑施工方不按规定架设脚手架和挂设安全网的，由住房和城乡建设主管部门责令停止建设，限期改正，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_666a5303770d_54 := inBand 200000 2000000
theorem rule_666a5303770d_54 (fen : Nat) :
    check_666a5303770d_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_666a5303770d_54 199999, check_666a5303770d_54 200000, check_666a5303770d_54 2000000, check_666a5303770d_54 2000001) =
    (false, true, true, false) := by decide

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文
第二十一条　违反本条例第十六条第一款规定，在公布的火灾防控区域和防控时间段内进行野外用火的，由县级以上人民政府林业主管部门责令停止违法行为，对单位处二万元以上十万元以下罚款，对个人处三百元以上五千元以下罚款。
违反本条例第十六条第二款规定，非工作人员在公布的防控时间段内擅自进入火灾防控区域的，由县级以上人民政府林业主管部门责令改正，对单位处五千元以上二万元以下罚款，对个人处三百元以上三千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5b644322a57e_21 := inBand 2000000 10000000
theorem rule_5b644322a57e_21 (fen : Nat) :
    check_5b644322a57e_21 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5b644322a57e_21 1999999, check_5b644322a57e_21 2000000, check_5b644322a57e_21 10000000, check_5b644322a57e_21 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文
第二十五条　大型建设工程、县级以上重点工程、爆炸和火灾危险环境、人员密集场所等项目建设单位应当在可行性研究阶段进行雷电灾害风险评估，以确保公共安全。
雷电灾害风险评估机构应当使用合法渠道获得的气象资料和气象预报产品，评估方法和报告内容应当符合国家及气象行业相关标准，并在出具评估报告后五个工作日内报送当地气象主管机构。
工作日数余量 · 「五个工作日内」
-/
def check_ed55f0012df8_25 := remaining .workday 5
theorem rule_ed55f0012df8_25 (used : Nat) :
    (∃ r : Int, check_ed55f0012df8_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ed55f0012df8_25 .workday 4, check_ed55f0012df8_25 .workday 5, check_ed55f0012df8_25 .workday 6, check_ed55f0012df8_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文
第四十条　违反本条例第三十三条第四项规定，未按照预警级别要求，及时停止施工作业，并将相关人员转移出施工现场的，由住房和城乡建设、城市管理和综合执法、交通运输、水务等有关部门按照各自职责责令限期改正；逾期未改正的，责令停业，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_ed55f0012df8_40 := inBand 5000000 10000000
theorem rule_ed55f0012df8_40 (fen : Nat) :
    check_ed55f0012df8_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ed55f0012df8_40 4999999, check_ed55f0012df8_40 5000000, check_ed55f0012df8_40 10000000, check_ed55f0012df8_40 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第七条　任何单位和个人有权对违法燃放、违法储存和非法生产、非法经营烟花爆竹的行为进行举报。公安部门和应急管理部门应当向社会公布举报电话、电子邮箱等，方便公众举报。
应急管理部门应当建立烟花爆竹违法储存、非法生产和非法经营举报反馈制度，对相关举报及时登记、查处，并在接到举报后十五个工作日内向举报人反馈查处结果。对查证属实的，依法给予举报人奖励。
工作日数余量 · 「十五个工作日内」
-/
def check_e8afcb552413_7 := remaining .workday 15
theorem rule_e8afcb552413_7 (used : Nat) :
    (∃ r : Int, check_e8afcb552413_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_e8afcb552413_7 .workday 14, check_e8afcb552413_7 .workday 15, check_e8afcb552413_7 .workday 16, check_e8afcb552413_7 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十一条　违反本条例第十一条规定，未经许可经营烟花爆竹的，由应急管理部门责令停止违法行为，处二万元以上十万元以下罚款，并没收非法经营的物品及违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e8afcb552413_31 := inBand 2000000 10000000
theorem rule_e8afcb552413_31 (fen : Nat) :
    check_e8afcb552413_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e8afcb552413_31 1999999, check_e8afcb552413_31 2000000, check_e8afcb552413_31 10000000, check_e8afcb552413_31 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十二条　烟花爆竹批发企业违反本条例第十三条第一款规定，未建立烟花爆竹买卖合同管理制度和流向登记制度的，由应急管理部门责令限期改正，可以处两万元以上十万元以下的罚款；逾期未改正的，责令停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def check_e8afcb552413_32 := inBand 2000000 10000000
theorem rule_e8afcb552413_32 (fen : Nat) :
    check_e8afcb552413_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e8afcb552413_32 1999999, check_e8afcb552413_32 2000000, check_e8afcb552413_32 10000000, check_e8afcb552413_32 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十四条　烟花爆竹批发企业违反本条例第十四条规定，未向零售经营者及零售经营场所配送烟花爆竹的，由应急管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e8afcb552413_34 := inBand 1000000 3000000
theorem rule_e8afcb552413_34 (fen : Nat) :
    check_e8afcb552413_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e8afcb552413_34 999999, check_e8afcb552413_34 1000000, check_e8afcb552413_34 3000000, check_e8afcb552413_34 3000001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十五条　违反本条例第十六条规定，按下列规定进行处罚：
（一）违反本条例第十六条第一款规定，烟花爆竹批发企业仓库储存的烟花爆竹超过国家标准或者行业标准的核定限量的，由应急管理部门责令立即消除或限期消除；拒不执行的，责令停产停业整顿，并处十万元以上五十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处两万元以上五万元以下的罚款；
（二）违反本条例第十六条第二款规定，烟花爆竹零售经营者在《烟花爆竹经营（零售）许可证》载明的经营场所以外储存烟花爆竹的，由应急管理部门责令改正，处一千元以上一万元以下罚款；
（三）违反本条例第十六条第三款规定，烟花爆竹零售经营者在零售点存放的烟花爆竹品种超过《烟花爆竹经营（零售）许可证》载明的范围的，由应急管理部门责令限期改正，可以处一千元以上五千元以下的罚款，并没收非法经营的物品和违法所得；
（四）违反本条例第十六条第三款规定，烟花爆竹零售经营者在零售点存放的烟花爆竹数量超过《烟花爆竹经营（零售）许可证》载明的限量的，由应急管理部门责令其限期改正，可以处一千元以上五千元以下的罚款；逾期未改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_e8afcb552413_35 := inBand 10000000 50000000
theorem rule_e8afcb552413_35 (fen : Nat) :
    check_e8afcb552413_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e8afcb552413_35 9999999, check_e8afcb552413_35 10000000, check_e8afcb552413_35 50000000, check_e8afcb552413_35 50000001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十六条　违反本条例第十七条第二款规定，未经许可经由道路运输烟花爆竹的，由公安部门责令停止非法运输活动，处一万元以上五万元以下罚款，并没收非法运输的物品及违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e8afcb552413_36 := inBand 1000000 5000000
theorem rule_e8afcb552413_36 (fen : Nat) :
    check_e8afcb552413_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e8afcb552413_36 999999, check_e8afcb552413_36 1000000, check_e8afcb552413_36 5000000, check_e8afcb552413_36 5000001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十七条　单位和个人有下列情形之一的，由公安部门责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处罚：
（一）违反本条例规定，在禁止燃放的区域或者场所燃放烟花爆竹的；
（二）违反本条例第二十四条规定燃放烟花爆竹的。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e8afcb552413_37 := inBand 10000 50000
theorem rule_e8afcb552413_37 (fen : Nat) :
    check_e8afcb552413_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e8afcb552413_37 9999, check_e8afcb552413_37 10000, check_e8afcb552413_37 50000, check_e8afcb552413_37 50001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十八条　违反本条例第二十一条规定，私自燃放按照国家标准规定应当由专业人员燃放的烟花爆竹的，由公安部门责令停止燃放，处一百元以上三百元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_e8afcb552413_38 := inBand 10000 30000
theorem rule_e8afcb552413_38 (fen : Nat) :
    check_e8afcb552413_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_e8afcb552413_38 9999, check_e8afcb552413_38 10000, check_e8afcb552413_38 30000, check_e8afcb552413_38 30001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第四十条　违反本条例第二十七条规定，从事餐饮、住宿、婚庆典礼、殡葬等服务的单位和个人在禁止燃放烟花爆竹的区域和场所为服务对象提供燃放烟花爆竹相关服务的，由公安部门责令改正，处一百元以上五百元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e8afcb552413_40 := inBand 10000 50000
theorem rule_e8afcb552413_40 (fen : Nat) :
    check_e8afcb552413_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e8afcb552413_40 9999, check_e8afcb552413_40 10000, check_e8afcb552413_40 50000, check_e8afcb552413_40 50001) =
    (false, true, true, false) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文
第三十四条　各级人民政府、有关主管部门及其工作人员有下列行为之一，对直接负责的主管人员和其他责任人员依法给予处分：
（一）未按照规定履行生活垃圾分类投放、收集、运输、处理的监督管理职责的；
（二）未按照要求落实建设、设置生活垃圾处理设施的；
（三）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「各级人民政府、有关主管部门及其工作人员有下列行为之一，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_c7d9b1925f80_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c7d9b1925f80_34 (x1 x2 x3 : Bool) :
    check_c7d9b1925f80_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c7d9b1925f80_34, and_assoc]
example : (check_c7d9b1925f80_34 false false false, check_c7d9b1925f80_34 false false true, check_c7d9b1925f80_34 true false false) =
    (false, true, true) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文
第三十五条　违反本条例第十六条、第十七条规定，不按照规定时间、地点或者分类标准投放生活垃圾的，由城市管理和综合执法、住房城乡建设主管部门根据职责分工责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_c7d9b1925f80_35 := inBand 5000000 50000000
theorem rule_c7d9b1925f80_35 (fen : Nat) :
    check_c7d9b1925f80_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c7d9b1925f80_35 4999999, check_c7d9b1925f80_35 5000000, check_c7d9b1925f80_35 50000000, check_c7d9b1925f80_35 50000001) =
    (false, true, true, false) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文
第三十六条　违反第十八条第三项规定，餐厨垃圾产生单位未在餐厨垃圾从产生起十二个小时内交给餐厨垃圾收集、运输单位进行收集、运输的，由城市管理和综合执法、住房城乡建设主管部门根据职责分工责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_c7d9b1925f80_36 := inBand 100000 1000000
theorem rule_c7d9b1925f80_36 (fen : Nat) :
    check_c7d9b1925f80_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c7d9b1925f80_36 99999, check_c7d9b1925f80_36 100000, check_c7d9b1925f80_36 1000000, check_c7d9b1925f80_36 1000001) =
    (false, true, true, false) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文
第三十八条　违反本条例第十七条第一款规定，在禁养区内从事畜禽养殖业的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十七条第二款规定，在限养区内新建、扩建畜禽养殖场或者改建畜禽养殖场导致污染物排放量增加的，由生态环境主管部门责令限期改正；拒不改正的，处三万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4f70fd66c3ac_38 := inBand 5000000 10000000
theorem rule_4f70fd66c3ac_38 (fen : Nat) :
    check_4f70fd66c3ac_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4f70fd66c3ac_38 4999999, check_4f70fd66c3ac_38 5000000, check_4f70fd66c3ac_38 10000000, check_4f70fd66c3ac_38 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文
第三十九条　违反本条例第二十一条规定，畜禽养殖场、畜禽养殖产业园区新建、改建和扩建养殖场所未依法进行生态环境影响评价，擅自开工建设的，由生态环境主管部门责令其停止建设，并可以责令恢复原状，报批、审核类型为生态环境影响报告书的，处二十万元以上一百万元以下的罚款，情节严重的，处一百万元以上一千万元以下的罚款；报批、审核类型为生态环境影响报告表的，处十万元以上五十万元以下的罚款，情节严重的，处五十万元以上五百万元以下的罚款。
畜禽养殖场、畜禽养殖产业园区有前款规定情形，被责令停止建设或者恢复原状，拒不执行的，由公安机关依法处理。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_4f70fd66c3ac_39 := inBand 20000000 100000000
theorem rule_4f70fd66c3ac_39 (fen : Nat) :
    check_4f70fd66c3ac_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_4f70fd66c3ac_39 19999999, check_4f70fd66c3ac_39 20000000, check_4f70fd66c3ac_39 100000000, check_4f70fd66c3ac_39 100000001) =
    (false, true, true, false) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文
第四十条　违反本条例规定，未建设相应的污染防治配套设施或者自行建设的配套设施不合格，也未委托第三方处理企业对畜禽养殖废弃物进行综合利用和无害化处理，畜禽养殖场所即投入生产、使用，或者建设的污染防治配套设施未正常运行的，由生态环境主管部门责令停止生产或者使用，可以对畜禽养殖场、畜禽养殖产业园区处三万元以上十万元以下的罚款，对养殖专业户处五千元以上三万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_4f70fd66c3ac_40 := inBand 3000000 10000000
theorem rule_4f70fd66c3ac_40 (fen : Nat) :
    check_4f70fd66c3ac_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_4f70fd66c3ac_40 2999999, check_4f70fd66c3ac_40 3000000, check_4f70fd66c3ac_40 10000000, check_4f70fd66c3ac_40 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文
第四十二条　违反本条例第二十六条、第二十八条规定，有下列行为之一的，依法予以处罚：
（一）将畜禽养殖废弃物用作肥料，超出土地消纳能力，造成环境污染的；
（二）畜禽养殖废弃物未经处理直接向环境排放的；
（三）排放畜禽养殖废弃物不符合省规定的污染物排放标准或者本市的重点污染物排放总量控制指标的；
（四）未采取有效措施防止排放恶臭气体的。
任一情形 · 「违反本条例第二十六条、第二十八条规定，有下列行为之一的，依法予以处罚：」
-/
def check_4f70fd66c3ac_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4f70fd66c3ac_42 (x1 x2 x3 x4 : Bool) :
    check_4f70fd66c3ac_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4f70fd66c3ac_42, and_assoc]
example : (check_4f70fd66c3ac_42 false false false false, check_4f70fd66c3ac_42 false false false true, check_4f70fd66c3ac_42 true false false false) =
    (false, true, true) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文
第四十三条　违反本条例第三十二条规定，畜禽养殖者未按照有关法律法规以及国家的有关规定，对染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物进行无害化处理的，由农业农村主管部门责令改正，处三千元以上三万元以下的罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_4f70fd66c3ac_43 := inBand 300000 3000000
theorem rule_4f70fd66c3ac_43 (fen : Nat) :
    check_4f70fd66c3ac_43 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_4f70fd66c3ac_43 299999, check_4f70fd66c3ac_43 300000, check_4f70fd66c3ac_43 3000000, check_4f70fd66c3ac_43 3000001) =
    (false, true, true, false) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文
第三十二条　生态公园内禁止下列行为：
（一）实施放生活动；
（二）在允许区域外游泳、划船、野炊、烧烤、露营等；
（三）燃放烟花爆竹、孔明灯；
（四）携带无有效约束的犬类或者其他具有攻击性的宠物进入生态公园；
（五）法律、法规禁止的其他对生态公园环境造成破坏的行为。
禁止行为 · 「生态公园内禁止下列行为：」
-/
def check_1bec510dfbeb_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1bec510dfbeb_32 (x1 x2 x3 x4 x5 : Bool) :
    check_1bec510dfbeb_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1bec510dfbeb_32, and_assoc]
example : (check_1bec510dfbeb_32 false false false false false, check_1bec510dfbeb_32 false false false false true, check_1bec510dfbeb_32 true false false false false) =
    (false, true, true) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文
第四十七条　违反本条例第二十二条规定，开采或者以建设工程、清淤等名义非法侵占或者变相盗采生态公园的高岭土、油页岩等矿产资源的，由自然资源主管部门责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下罚款；没有采出矿产品或者违法采出的矿产品市场价值不足十万元的，并处十万元以上一百万元以下罚款；拒不停止违法行为的，可以责令停业整顿。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_1bec510dfbeb_47 := inBand 10000000 100000000
theorem rule_1bec510dfbeb_47 (fen : Nat) :
    check_1bec510dfbeb_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_1bec510dfbeb_47 9999999, check_1bec510dfbeb_47 10000000, check_1bec510dfbeb_47 100000000, check_1bec510dfbeb_47 100000001) =
    (false, true, true, false) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文
第四十九条　违反本条例第二十八条规定，砍伐、擅自迁移生态公园古树名木的，由林业主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照下列规定处以罚款：
（一）涉及实行一级保护的古树和名木的，处每株五十万元以上一百万元以下的罚款；
（二）涉及实行二级保护的古树的，处每株二十万元以上五十万元以下的罚款；
（三）涉及实行三级保护的古树的，处每株十万元以上二十万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_1bec510dfbeb_49 := inBand 50000000 100000000
theorem rule_1bec510dfbeb_49 (fen : Nat) :
    check_1bec510dfbeb_49 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_1bec510dfbeb_49 49999999, check_1bec510dfbeb_49 50000000, check_1bec510dfbeb_49 100000000, check_1bec510dfbeb_49 100000001) =
    (false, true, true, false) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文
第五十条　违反本条例第二十九条规定，拆除、损毁生态公园矿业遗迹的，由住房城乡建设、自然资源主管部门责令停止违法行为，采取措施予以补救，并可以处二万元以上五万元以下的罚款；造成损失的，由责任单位和责任人承担赔偿责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_1bec510dfbeb_50 := inBand 2000000 5000000
theorem rule_1bec510dfbeb_50 (fen : Nat) :
    check_1bec510dfbeb_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_1bec510dfbeb_50 1999999, check_1bec510dfbeb_50 2000000, check_1bec510dfbeb_50 5000000, check_1bec510dfbeb_50 5000001) =
    (false, true, true, false) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文
第五十二条　违反本条例第三十二条规定，有下列行为之一的，由相关主管部门给予处罚：
（一）实施放生活动的，由农业农村主管部门给予警告，并责令改正；拒不改正的，处五百元以下的罚款；法律法规对放生野生动物、外来物种另有规定的，从其规定；
（二）在允许区域外游泳、划船、野炊、烧烤、露营等的，由城市管理和综合执法部门给予警告，并责令改正；拒不改正的，处五百元以上一千元以下的罚款；
（三）燃放烟花爆竹、孔明灯的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；
（四）携带无有效约束的犬类或者其他具有攻击性的宠物进入生态公园的，由城市管理和综合执法部门责令改正，对单位处一千元以上二千元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_1bec510dfbeb_52 := inBand 50000 100000
theorem rule_1bec510dfbeb_52 (fen : Nat) :
    check_1bec510dfbeb_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1bec510dfbeb_52 49999, check_1bec510dfbeb_52 50000, check_1bec510dfbeb_52 100000, check_1bec510dfbeb_52 100001) =
    (false, true, true, false) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文
第五十三条　违反本条例第四十四条规定，在指定的经营场所外摆卖的，由城市管理和综合执法部门责令改正，处五十元以上五百元以下的罚款。
违反本条例第四十四条规定，擅自设置大型户外广告、张贴宣传品的，由城市管理和综合执法部门依法予以处理。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_1bec510dfbeb_53 := inBand 5000 50000
theorem rule_1bec510dfbeb_53 (fen : Nat) :
    check_1bec510dfbeb_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1bec510dfbeb_53 4999, check_1bec510dfbeb_53 5000, check_1bec510dfbeb_53 50000, check_1bec510dfbeb_53 50001) =
    (false, true, true, false) := by decide

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文
第三十五条　各级人民政府及其负有水库水质保护监督管理职责的部门，违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：
（一）未将水库水质保护工作纳入国民经济和社会发展规划，未落实保护目标责任制；
（二）发现污染和破坏水库水质违法行为或者接到举报未及时依法查处；
（三）应当依法公开水库水质相关信息而未公开；
（四）篡改、伪造或者指使篡改、伪造监测数据；
（五）截留、挤占或者挪用生态补偿资金和水库水质保护经费；
（六）法律、法规规定的其他违法情形。
任一情形 · 「各级人民政府及其负有水库水质保护监督管理职责的部门，违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_a7ad57ee3bcb_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a7ad57ee3bcb_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a7ad57ee3bcb_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a7ad57ee3bcb_35, and_assoc]
example : (check_a7ad57ee3bcb_35 false false false false false false, check_a7ad57ee3bcb_35 false false false false false true, check_a7ad57ee3bcb_35 true false false false false false) =
    (false, true, true) := by decide

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文
第三十六条　违反本条例第十四条第一款、第三款规定的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十四条第二款规定，在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处二百元以上五百元以下罚款。
违反本条例第十四条第四款规定，在饮用水水源二级保护区内的岛屿进行露营、野炊等娱乐活动或者污染水体的其他活动的，由生态环境主管部门责令停止违法行为，可以处二百元以上五百元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a7ad57ee3bcb_36 := inBand 10000000 50000000
theorem rule_a7ad57ee3bcb_36 (fen : Nat) :
    check_a7ad57ee3bcb_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a7ad57ee3bcb_36 9999999, check_a7ad57ee3bcb_36 10000000, check_a7ad57ee3bcb_36 50000000, check_a7ad57ee3bcb_36 50000001) =
    (false, true, true, false) := by decide

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文
第三十七条　违反本条例第十五条规定，有下列行为之一的，按照以下规定处罚：
（一）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建增加排污量的建设项目的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）采矿、采石、采砂的，由自然资源或者水行政主管部门责令停止违法行为，并依法予以处罚；
（三）葬坟、掩埋动物尸体的，由有关部门依法予以处罚；
（四）在饮用水水源准保护区内设置畜禽养殖场的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下罚款，并报高州市人民政府责令拆除或者关闭。
任一情形 · 「违反本条例第十五条规定，有下列行为之一的，按照以下规定处罚：」
-/
def check_a7ad57ee3bcb_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a7ad57ee3bcb_37 (x1 x2 x3 x4 : Bool) :
    check_a7ad57ee3bcb_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a7ad57ee3bcb_37, and_assoc]
example : (check_a7ad57ee3bcb_37 false false false false, check_a7ad57ee3bcb_37 false false false true, check_a7ad57ee3bcb_37 true false false false) =
    (false, true, true) := by decide

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文
第三十八条　违反本条例第十六条规定，有下列行为之一的，由有关部门给予处罚：
（一）在集雨区域保护区内新建、扩建化工、印染、酿造、化学制浆、农药、化肥、电镀以及其他严重污染水环境的生产项目，或者改建增加排污量的建设项目的，由生态环境主管部门责令停止违法行为，并报高州市人民政府责令拆除或者关闭，处三万元以上十万元以下罚款；
（二）向水体排放油类、酸液、碱液的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（三）向水体排放剧毒废液的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二十万元以上二百万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（四）向水体倾倒、排放，或者在水库及其最高水位线以下的滩地和岸坡堆放、倾倒、贮存工业废渣、城镇垃圾等固体废物或者其他污染物的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（五）毒鱼、炸鱼、电鱼的，由农业农村主管部门依法予以处罚；
（六）采用炼山或者全垦方式更新造林，致使林木受到毁坏的，由林业主管部门责令停止违法行为，依法予以处罚；
（七）使用剧毒、高毒农药的，由农业农村主管部门责令改正，依法予以处罚。
任一情形 · 「违反本条例第十六条规定，有下列行为之一的，由有关部门给予处罚：」
-/
def check_a7ad57ee3bcb_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a7ad57ee3bcb_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a7ad57ee3bcb_38 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a7ad57ee3bcb_38, and_assoc]
example : (check_a7ad57ee3bcb_38 false false false false false false false, check_a7ad57ee3bcb_38 false false false false false false true, check_a7ad57ee3bcb_38 true false false false false false false) =
    (false, true, true) := by decide

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文
第四十条　违反本条例第二十条规定，有下列行为之一的，由生态环境主管部门按照以下规定处罚：
（一）在禁养区设置畜禽养殖场的，责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下罚款，并报高州市人民政府责令拆除或者关闭；在禁养区内的饮用水水源一级、二级保护区设置畜禽养殖场的，责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）在限养区养殖畜禽，养殖数量超过高州市人民政府规定的，责令限期改正；拒不改正的，处三万元以上五万元以下罚款，并报高州市人民政府责令拆除或者关闭；
（三）畜禽养殖场未建设畜禽养殖废弃物综合利用和无害化处理设施的，责令停止生产或者使用，处五万元以上十万元以下罚款。
任一情形 · 「违反本条例第二十条规定，有下列行为之一的，由生态环境主管部门按照以下规定处罚：」
-/
def check_a7ad57ee3bcb_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a7ad57ee3bcb_40 (x1 x2 x3 : Bool) :
    check_a7ad57ee3bcb_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a7ad57ee3bcb_40, and_assoc]
example : (check_a7ad57ee3bcb_40 false false false, check_a7ad57ee3bcb_40 false false true, check_a7ad57ee3bcb_40 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
