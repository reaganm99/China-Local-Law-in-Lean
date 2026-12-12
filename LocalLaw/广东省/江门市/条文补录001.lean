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

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文
第二十一条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_a0ddec8975c2_21 := reached 20230501
theorem rule_a0ddec8975c2_21 (d : Nat) (h : check_a0ddec8975c2_21 d) (later : Nat) (le : d ≤ later) :
    check_a0ddec8975c2_21 later := reached_later h le
example : ¬ check_a0ddec8975c2_21 20230430 ∧ check_a0ddec8975c2_21 20230501 := by
  unfold check_a0ddec8975c2_21 reached
  decide

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第二十七条　违反本条例第十二条第三款规定，占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为的，由消防救援部门责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_acdd724711be_27 := inBand 500000 5000000
theorem rule_acdd724711be_27 (fen : Nat) :
    check_acdd724711be_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_acdd724711be_27 499999, check_acdd724711be_27 500000, check_acdd724711be_27 5000000, check_acdd724711be_27 5000001) =
    (false, true, true, false) := by decide

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第二十八条　违反本条例第十二条第四款规定，在出租屋的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放电动自行车、电动摩托车或者为电动自行车、电动摩托车及其电池充电，或者携带电动自行车、电动摩托车及其电池进入电梯轿厢的，由消防救援部门责令立即改正；拒不改正的，对单位处一千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_acdd724711be_28 := inBand 100000 500000
theorem rule_acdd724711be_28 (fen : Nat) :
    check_acdd724711be_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_acdd724711be_28 99999, check_acdd724711be_28 100000, check_acdd724711be_28 500000, check_acdd724711be_28 500001) =
    (false, true, true, false) := by decide

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第二十九条　违反本条例第十二条第五款规定，出租屋与电动自行车、电动摩托车停放、充电区域设置在同一建筑的，未按照消防安全技术标准，做好防火分隔，配置消防设施、器材的，由消防救援部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_acdd724711be_29 := inBand 50000 200000
theorem rule_acdd724711be_29 (fen : Nat) :
    check_acdd724711be_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_acdd724711be_29 49999, check_acdd724711be_29 50000, check_acdd724711be_29 200000, check_acdd724711be_29 200001) =
    (false, true, true, false) := by decide

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第三十条　违反本条例第十五条第五项规定，未按照消防安全技术标准配置出租屋的消防设施、器材或者设置消防安全标志，或者出租屋的消防设施、器材、消防安全标志未保持完好有效的，由消防救援部门责令限期改正；逾期不改正的，对单位处五千元以上五万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_acdd724711be_30 := inBand 500000 5000000
theorem rule_acdd724711be_30 (fen : Nat) :
    check_acdd724711be_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_acdd724711be_30 499999, check_acdd724711be_30 500000, check_acdd724711be_30 5000000, check_acdd724711be_30 5000001) =
    (false, true, true, false) := by decide

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第三十一条　违反本条例第十六条规定的治安防范措施的，由公安机关责令限期改正，可以给予警告；逾期不改正的，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_acdd724711be_31 := inBand 100000 200000
theorem rule_acdd724711be_31 (fen : Nat) :
    check_acdd724711be_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_acdd724711be_31 99999, check_acdd724711be_31 100000, check_acdd724711be_31 200000, check_acdd724711be_31 200001) =
    (false, true, true, false) := by decide

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第三十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_acdd724711be_32 := reached 20260501
theorem rule_acdd724711be_32 (d : Nat) (h : check_acdd724711be_32 d) (later : Nat) (le : d ≤ later) :
    check_acdd724711be_32 later := reached_later h le
example : ¬ check_acdd724711be_32 20260430 ∧ check_acdd724711be_32 20260501 := by
  unfold check_acdd724711be_32 reached
  decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文
第十八条　年度立法计划及其调整情况应当在主任会议通过后的十五日内抄送省人民代表大会常务委员会法制工作机构。
日数余量 · 「十五日内」
-/
def check_3fd52927ae36_18 := remaining .day 15
theorem rule_3fd52927ae36_18 (used : Nat) :
    (∃ r : Int, check_3fd52927ae36_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3fd52927ae36_18 .day 14, check_3fd52927ae36_18 .day 15, check_3fd52927ae36_18 .day 16, check_3fd52927ae36_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文
第六十三条　市人民代表大会及其常务委员会制定的地方性法规，应当在通过后的十五日内报请省人民代表大会常务委员会批准。
报请批准地方性法规的报告应当同时提交法规文本及其说明。
修改地方性法规的，还应当提交修改前后的对照文本。
日数余量 · 「十五日内」
-/
def check_3fd52927ae36_63 := remaining .day 15
theorem rule_3fd52927ae36_63 (used : Nat) :
    (∃ r : Int, check_3fd52927ae36_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3fd52927ae36_63 .day 14, check_3fd52927ae36_63 .day 15, check_3fd52927ae36_63 .day 16, check_3fd52927ae36_63 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文
第六十五条　常务委员会应当在地方性法规公布后的十五日内将常务委员会发布的公告、法规文本及其说明送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_3fd52927ae36_65 := remaining .day 15
theorem rule_3fd52927ae36_65 (used : Nat) :
    (∃ r : Int, check_3fd52927ae36_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3fd52927ae36_65 .day 14, check_3fd52927ae36_65 .day 15, check_3fd52927ae36_65 .day 16, check_3fd52927ae36_65 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文
第七十一条　地方性法规解释应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_3fd52927ae36_71 := remaining .day 15
theorem rule_3fd52927ae36_71 (used : Nat) :
    (∃ r : Int, check_3fd52927ae36_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3fd52927ae36_71 .day 14, check_3fd52927ae36_71 .day 15, check_3fd52927ae36_71 .day 16, check_3fd52927ae36_71 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文
第二十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_145441482432_25 := reached 20240101
theorem rule_145441482432_25 (d : Nat) (h : check_145441482432_25 d) (later : Nat) (le : d ≤ later) :
    check_145441482432_25 later := reached_later h le
example : ¬ check_145441482432_25 20231231 ∧ check_145441482432_25 20240101 := by
  unfold check_145441482432_25 reached
  decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第二十八条　任何单位和个人发现具有保护价值且存在损毁危险建筑物、构筑物的，应当向城乡规划主管部门报告。建设单位在施工过程发现的，应当立即停止施工，采取临时保护措施并报告。
城乡规划主管部门接到报告后，应当在七个工作日内组织勘验，出具勘验报告；经勘验认定具有保护价值且存在损毁危险的，应当在七个工作日内完成评估论证。经评估论证核实的，将其确定为预保护对象，并在两个工作日内，向所有权人、管理人或者使用人发出预保护通知。
城乡规划主管部门应当会同同级住房城乡建设、文物主管部门结合实际确定预保护期限，自发出预保护通知之日起最长不超过十二个月；逾期则预保护自行失效。
工作日数余量 · 「两个工作日内」
-/
def check_0e2108622560_28 := remaining .workday 2
theorem rule_0e2108622560_28 (used : Nat) :
    (∃ r : Int, check_0e2108622560_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_0e2108622560_28 .workday 1, check_0e2108622560_28 .workday 2, check_0e2108622560_28 .workday 3, check_0e2108622560_28 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第四十一条　违反本条例第二十六条第二款规定，损坏或者擅自迁移、拆除历史建筑的，由城市管理综合执法主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处三十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三十万元以上五十万元以下的罚款」
-/
def check_0e2108622560_41 := inBand 30000000 50000000
theorem rule_0e2108622560_41 (fen : Nat) :
    check_0e2108622560_41 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_0e2108622560_41 29999999, check_0e2108622560_41 30000000, check_0e2108622560_41 50000000, check_0e2108622560_41 50000001) =
    (false, true, true, false) := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第四十二条　违反本条例第十四条第二款、第三十条第三款规定，未经城乡规划主管部门会同同级文物主管部门批准，在历史文化街区核心保护范围内拆除历史建筑以外的建筑物、构筑物或者其他设施，或者对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑结构或者使用性质的，由城市管理综合执法主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处二万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0e2108622560_42 := inBand 5000000 10000000
theorem rule_0e2108622560_42 (fen : Nat) :
    check_0e2108622560_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0e2108622560_42 4999999, check_0e2108622560_42 5000000, check_0e2108622560_42 10000000, check_0e2108622560_42 10000001) =
    (false, true, true, false) := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第四十三条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_0e2108622560_43 := reached 20201201
theorem rule_0e2108622560_43 (d : Nat) (h : check_0e2108622560_43 d) (later : Nat) (le : d ≤ later) :
    check_0e2108622560_43 later := reached_later h le
example : ¬ check_0e2108622560_43 20201130 ∧ check_0e2108622560_43 20201201 := by
  unfold check_0e2108622560_43 reached
  decide

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文
第十八条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_f2f44e37ceb2_18 := reached 20260101
theorem rule_f2f44e37ceb2_18 (d : Nat) (h : check_f2f44e37ceb2_18 d) (later : Nat) (le : d ≤ later) :
    check_f2f44e37ceb2_18 later := reached_later h le
example : ¬ check_f2f44e37ceb2_18 20251231 ∧ check_f2f44e37ceb2_18 20260101 := by
  unfold check_f2f44e37ceb2_18 reached
  decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文
第二十九条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、果核、纸屑、烟蒂、玻璃瓶、饮料罐、口香糖、包装袋等废弃物；
（三）乱倒生活污水、污油、粪便等废弃物；
（四）乱扔动物尸体；
（五）在城市道路或者公共场所从事车辆清洗活动；
（六）其他影响城市道路和公共场所环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_d5a316941c3b_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d5a316941c3b_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d5a316941c3b_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d5a316941c3b_29, and_assoc]
example : (check_d5a316941c3b_29 false false false false false false, check_d5a316941c3b_29 false false false false false true, check_d5a316941c3b_29 true false false false false false) =
    (false, true, true) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文
第四十四条　违反本条例有关城市容貌管理规定的，按照下列规定予以处罚：
（一）违反第十七条第一款规定，主次干道两侧和临街的建筑物、构筑物容貌不符合城市容貌标准的，责令有关单位和个人限期改正；逾期不改正的，处以五百元以上五千元以下的罚款。
（二）违反第二十条第三款规定，利用公共设施、景观设施或者管线晾晒衣服、摆放物品的，责令改正；拒不改正的，处以五十元以上二百元以下的罚款。
（三）违反第二十三条第一款、第二款规定，擅自占用城市道路、桥梁、地下通道、公共广场以及其他公共场所堆放物料，或者经批准临时堆放物料到期后未及时清理的，责令限期清理，可处以二千元以上二万元以下罚款；擅自在城市道路、桥梁、地下通道、公共广场以及其他公共场所搭建临时建筑物、构筑物或者其他设施，或者经批准临时建设到期后未及时拆除的，责令限期拆除；逾期未拆除的，依法强制拆除，可以并处临时建设工程造价一倍以下的罚款。
（四）违反第二十四条规定，经营者擅自超出门、窗、外墙进行店外经营、作业或者摆设商品、桌椅、广告牌等物品的，责令改正；拒不改正的，处以五百元以上二千元以下的罚款。
（五）违反第二十五条第一款规定，擅自占用城市道路、桥梁、地下通道、公共停车位、公共广场、公共绿地以及其他公共场所设摊经营、兜售物品或者进行文艺表演的，责令改正，处以五十元以上二百元以下的罚款。
（六）违反第二十八条第一款第一项、第二项和第二款规定，擅自在城市建筑物、设施上张挂、张贴宣传品等，在建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画，或者经批准设置临时宣传品到期后未及时清理的，责令限期清理；拒不清理的，处以五百元以上五千元以下的罚款。
（七）违反第二十八条第一款第三项规定，往他人交通工具上投放印刷品的，责令改正；拒不改正的，处以二百元以上二千元以下的罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d5a316941c3b_44 := inBand 200000 2000000
theorem rule_d5a316941c3b_44 (fen : Nat) :
    check_d5a316941c3b_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d5a316941c3b_44 199999, check_d5a316941c3b_44 200000, check_d5a316941c3b_44 2000000, check_d5a316941c3b_44 2000001) =
    (false, true, true, false) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文
第四十五条　违反本条例有关环境卫生管理规定的，按照下列规定予以处罚：
（一）违反第二十九条第一项、第二项规定，随地吐痰、便溺，乱扔果皮、果核、纸屑、烟蒂、玻璃瓶、饮料罐、口香糖、包装袋等废弃物的，责令采取补救措施，对个人处以一百元以上二百元以下的罚款。
（二）违反第二十九条第三项规定，乱倒生活污水、污油、粪便等废弃物的，责令清理，对个人处以一百元以上五百元以下的罚款。
（三）违反第二十九条第四项规定，乱扔动物尸体的，责令清理，处以每头（只）五十元以上五百元以下的罚款。
（四）违反第二十九条第五项规定，在城市道路或者公共场所从事车辆清洗活动的，责令改正，对非经营性的违法行为人处以二百元以上五百元以下的罚款，对经营性的违法行为人处以五百元以上五千元以下的罚款。
（五）违反第三十二条规定，非因教学、科研等特殊需要，在城区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜或者饲养信鸽影响周围市容和环境卫生的，责令其限期处理或者予以没收，并处以五十元以上五百元以下的罚款。
（六）违反第三十三条规定，对宠物的粪便未即时清理的，责令清理，拒不清理的，对饲养人或者管理人处以二百元的罚款。
（七）违反第三十四条第三款规定，随意倾倒、抛撒、焚烧或者堆放生活垃圾的，责令改正，没收违法所得，并对单位处以五万元以上五十万元以下的罚款，对个人处以一百元以上五百元以下的罚款。
（八）违反第三十五条第二款规定，未按规定投放大件垃圾的，责令改正；情节严重的，对单位处以五万元以上五十万元以下的罚款，对个人处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_d5a316941c3b_45 := inBand 10000 20000
theorem rule_d5a316941c3b_45 (fen : Nat) :
    check_d5a316941c3b_45 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_d5a316941c3b_45 9999, check_d5a316941c3b_45 10000, check_d5a316941c3b_45 20000, check_d5a316941c3b_45 20001) =
    (false, true, true, false) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文
第四十六条　违反本条例有关环境卫生设施管理规定的，按照下列规定予以处罚：
（一）违反第三十七条第一款规定，未在显著位置公示配套建设的生活垃圾中转站、公共厕所等公共环境卫生设施，未将配套建设的公共环境卫生设施在规划总平面图、销售广告、建设项目沙盘等载体予以明确标示的，责令限期改正，处以一万元以上三万元以下的罚款。
（二）违反第三十七条第二款规定，配套建设的环境卫生设施未与主体工程同时竣工验收、同时投入使用，或者分期建设的建设工程配套建设的环境卫生设施未与首期工程同时竣工验收、同时投入使用的，责令限期改正，处以三万元以上十万元以下的罚款。
（三）违反第四十条规定，损坏环境卫生设施的，责令限期改正，并可处以重建（置）价二倍以上十倍以下罚款，最高罚款总额不得超过三万元；擅自拆除、迁移环境卫生设施，或者未按规定拆除、迁移环境卫生设施的，责令限期改正，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_d5a316941c3b_46 := inBand 1000000 3000000
theorem rule_d5a316941c3b_46 (fen : Nat) :
    check_d5a316941c3b_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d5a316941c3b_46 999999, check_d5a316941c3b_46 1000000, check_d5a316941c3b_46 3000000, check_d5a316941c3b_46 3000001) =
    (false, true, true, false) := by decide

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文
第二十七条　违反本条例第十二条规定，在建筑外立面设置户外广告、招牌、标识或者景观照明等设施，出现破损、脏污、断电缺字、字体褪色等影响城市容貌现象的，对户外广告设施设置人责令限期改正，逾期不改正的，处五千元以上三万元以下罚款；对招牌、标识或者景观照明等设施设置人责令限期改正，逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_46c3ea00d35f_27 := inBand 500000 3000000
theorem rule_46c3ea00d35f_27 (fen : Nat) :
    check_46c3ea00d35f_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_46c3ea00d35f_27 499999, check_46c3ea00d35f_27 500000, check_46c3ea00d35f_27 3000000, check_46c3ea00d35f_27 3000001) =
    (false, true, true, false) := by decide

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文
第二十八条　违反本条例第十七条的，按照下列规定予以处罚：
（一）违反第一项至第四项规定的，责令停止建设；尚可采取改正措施消除对规划实施的影响的，责令限期改正，并处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，责令限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
（二）违反第五项规定的，责令改正，单位处五千元以上五万元以下罚款，个人处警告或者五百元以下罚款。
（三）违反第六项、第七项规定的，责令限期清理；拒不清理的，处五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_46c3ea00d35f_28 := inBand 500000 5000000
theorem rule_46c3ea00d35f_28 (fen : Nat) :
    check_46c3ea00d35f_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_46c3ea00d35f_28 499999, check_46c3ea00d35f_28 500000, check_46c3ea00d35f_28 5000000, check_46c3ea00d35f_28 5000001) =
    (false, true, true, false) := by decide

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文
第三十二条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_46c3ea00d35f_32 := reached 20240901
theorem rule_46c3ea00d35f_32 (d : Nat) (h : check_46c3ea00d35f_32 d) (later : Nat) (le : d ≤ later) :
    check_46c3ea00d35f_32 later := reached_later h le
example : ¬ check_46c3ea00d35f_32 20240831 ∧ check_46c3ea00d35f_32 20240901 := by
  unfold check_46c3ea00d35f_32 reached
  decide

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文
第四十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_84d14424f208_44 := reached 20251001
theorem rule_84d14424f208_44 (d : Nat) (h : check_84d14424f208_44 d) (later : Nat) (le : d ≤ later) :
    check_84d14424f208_44 later := reached_later h le
example : ¬ check_84d14424f208_44 20250930 ∧ check_84d14424f208_44 20251001 := by
  unfold check_84d14424f208_44 reached
  decide

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文
第十四条　经依法批准的市区山体保护规划是市区山体保护和管理的依据，任何单位和个人不得擅自改变。
有下列情形之一，确需修改市区山体保护规划的，由市自然资源主管部门提出修改方案，并按照本条例第十一条规定的程序进行修改：
（一）国土空间总体规划发生变更的；
（二）因国家、省及经市人民政府批准的重大项目建设确需变更山体保护界线的；
（三）经评估确需修改的；
（四）规划审批机关认为应当修改的其他情形。
任一情形 · 「有下列情形之一，确需修改市区山体保护规划的，由市自然资源主管部门提出修改方案，并按照本条例第十一条规定的程序进行修改：」
-/
def check_9579775e6cac_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9579775e6cac_14 (x1 x2 x3 x4 : Bool) :
    check_9579775e6cac_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9579775e6cac_14, and_assoc]
example : (check_9579775e6cac_14 false false false false, check_9579775e6cac_14 false false false true, check_9579775e6cac_14 true false false false) =
    (false, true, true) := by decide

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文
第十五条　市区山体保护范围内禁止下列行为：
（一）擅自采石、挖砂、取土；
（二）未经规划许可或者违反规划许可修建建筑物、构筑物；
（三）在非指定区域内建造坟墓；
（四）随意倾倒、抛撒、堆放、填埋垃圾；
（五）擅自采伐林木；
（六）损毁、擅自移动界桩或者其他保护标识；
（七）其他损害山体的行为。
禁止行为 · 「市区山体保护范围内禁止下列行为：」
-/
def check_9579775e6cac_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9579775e6cac_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9579775e6cac_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9579775e6cac_15, and_assoc]
example : (check_9579775e6cac_15 false false false false false false false, check_9579775e6cac_15 false false false false false false true, check_9579775e6cac_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第十七条　大型户外广告设施设置期限：
（一）立柱式户外广告设施为五年；
（二）电子显示装置户外广告设施为五年；
（三）建筑物楼顶及外立面户外广告设施为三年；
（四）其他类型户外广告设施为一年。
大型户外广告设施设置期限不得超过设置人使用户外广告设施载体的期限。
大型户外广告设施设置期满需要续期的，应当在设置期限届满三十日前，向城市管理主管部门申请办理续期手续，每次续期不得超过一年，累计续期不得超过两次。
设置期限届满未续期的，大型户外广告设施设置人应当自设置期限届满后十日内拆除户外广告设施。
日数余量 · 「十日内」
-/
def check_4b2525276af1_17 := remaining .day 10
theorem rule_4b2525276af1_17 (used : Nat) :
    (∃ r : Int, check_4b2525276af1_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4b2525276af1_17 .day 9, check_4b2525276af1_17 .day 10, check_4b2525276af1_17 .day 11, check_4b2525276af1_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第十八条　设置非大型户外广告设施应当符合户外广告设施设置专项规划的要求，并在非大型户外广告设施竣工之日起十日内，将设施具体位置、设置效果图以及设施设置人及其联系方式等事项报告城市管理主管部门。城市管理主管部门应当对符合户外广告设施设置专项规划且权属清晰的非大型户外广告设施及时予以登记。
日数余量 · 「十日内」
-/
def check_4b2525276af1_18 := remaining .day 10
theorem rule_4b2525276af1_18 (used : Nat) :
    (∃ r : Int, check_4b2525276af1_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4b2525276af1_18 .day 9, check_4b2525276af1_18 .day 10, check_4b2525276af1_18 .day 11, check_4b2525276af1_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第二十七条　临时性户外广告设施设置期限不得超过十日；大型活动可以申请延期，延期不得超过两次，每次不得超过五日。设置人应当在设置期满后三日内拆除临时性户外广告设施并恢复原状。
日数余量 · 「三日内」
-/
def check_4b2525276af1_27 := remaining .day 3
theorem rule_4b2525276af1_27 (used : Nat) :
    (∃ r : Int, check_4b2525276af1_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4b2525276af1_27 .day 2, check_4b2525276af1_27 .day 3, check_4b2525276af1_27 .day 4, check_4b2525276af1_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第三十八条　违反本条例第十五条第一款规定，设置人未经城市管理主管部门同意，擅自设置大型户外广告设施，影响市容的，由城市管理主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_4b2525276af1_38 := inBand 500000 5000000
theorem rule_4b2525276af1_38 (fen : Nat) :
    check_4b2525276af1_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4b2525276af1_38 499999, check_4b2525276af1_38 500000, check_4b2525276af1_38 5000000, check_4b2525276af1_38 5000001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第三十九条　违反本条例第十六条第三款规定，设置人未按照城市管理主管部门准予同意的书面决定的要求设置大型户外广告设施的，由城市管理主管部门责令改正，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_4b2525276af1_39 := inBand 500000 5000000
theorem rule_4b2525276af1_39 (fen : Nat) :
    check_4b2525276af1_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4b2525276af1_39 499999, check_4b2525276af1_39 500000, check_4b2525276af1_39 5000000, check_4b2525276af1_39 5000001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第四十条　违反本条例第十七条第四款规定，设置人未在设置期限届满后十日内拆除大型户外广告设施的，由城市管理主管部门责令限期拆除；逾期不拆除的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_4b2525276af1_40 := inBand 500000 5000000
theorem rule_4b2525276af1_40 (fen : Nat) :
    check_4b2525276af1_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4b2525276af1_40 499999, check_4b2525276af1_40 500000, check_4b2525276af1_40 5000000, check_4b2525276af1_40 5000001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第四十一条　违反本条例第十八条规定，设置非大型户外广告设施未按照规定向城市管理主管部门报告的，由城市管理主管部门责令限期改正。
设置非大型户外广告设施不符合户外广告设施设置专项规划要求的，由城市管理主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_4b2525276af1_41 := inBand 200000 2000000
theorem rule_4b2525276af1_41 (fen : Nat) :
    check_4b2525276af1_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4b2525276af1_41 199999, check_4b2525276af1_41 200000, check_4b2525276af1_41 2000000, check_4b2525276af1_41 2000001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第四十二条　违反本条例第二十七条规定，设置人未在设置期限届满后三日内拆除临时性户外广告设施的，由城市管理主管部门责令限期拆除；逾期不拆除的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_4b2525276af1_42 := inBand 500000 3000000
theorem rule_4b2525276af1_42 (fen : Nat) :
    check_4b2525276af1_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_4b2525276af1_42 499999, check_4b2525276af1_42 500000, check_4b2525276af1_42 3000000, check_4b2525276af1_42 3000001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第四十三条　违反本条例第三十条规定，设置人未按照招牌设置规范设置招牌的，由城市管理主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_4b2525276af1_43 := inBand 50000 500000
theorem rule_4b2525276af1_43 (fen : Nat) :
    check_4b2525276af1_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4b2525276af1_43 49999, check_4b2525276af1_43 50000, check_4b2525276af1_43 500000, check_4b2525276af1_43 500001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第四十四条　违反本条例第三十三条规定，户外广告设施设置人未履行相关维护管理责任的，由城市管理主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款；造成他人损害的，依法承担民事责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_4b2525276af1_44 := inBand 500000 3000000
theorem rule_4b2525276af1_44 (fen : Nat) :
    check_4b2525276af1_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_4b2525276af1_44 499999, check_4b2525276af1_44 500000, check_4b2525276af1_44 3000000, check_4b2525276af1_44 3000001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第四十五条　违反本条例第三十四条规定，招牌设置人未履行相关维护管理责任的，由城市管理主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款；造成他人损害的，依法承担民事责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_4b2525276af1_45 := inBand 20000 200000
theorem rule_4b2525276af1_45 (fen : Nat) :
    check_4b2525276af1_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_4b2525276af1_45 19999, check_4b2525276af1_45 20000, check_4b2525276af1_45 200000, check_4b2525276af1_45 200001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第四十七条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_4b2525276af1_47 := reached 20181201
theorem rule_4b2525276af1_47 (d : Nat) (h : check_4b2525276af1_47 d) (later : Nat) (le : d ≤ later) :
    check_4b2525276af1_47 later := reached_later h le
example : ¬ check_4b2525276af1_47 20181130 ∧ check_4b2525276af1_47 20181201 := by
  unfold check_4b2525276af1_47 reached
  decide

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文
第三十四条　违反本条例第十三条第二、三、四、五、七、八项，第十四条第二项，第十五条第一款，第十六条第一、三、四、五项规定，施工单位有下列行为之一的，由住房城乡建设、交通运输、水行政、城市管理综合执法等主管部门按照职责责令限期改正，处五万元以上十万元以下罚款；拒不改正的，责令其停工整顿：
（一）施工工地未设置硬质密闭围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等扬尘污染防治措施的。
（二）未采用符合标准的密目防尘网或者防尘布遮盖在施工工地内堆存的建筑土方、建筑垃圾、渣土和散装物料的。
（三）未及时清运建筑土方、建筑垃圾、渣土和散装物料的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_03891d383d89_34 := inBand 5000000 10000000
theorem rule_03891d383d89_34 (fen : Nat) :
    check_03891d383d89_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_03891d383d89_34 4999999, check_03891d383d89_34 5000000, check_03891d383d89_34 10000000, check_03891d383d89_34 10000001) =
    (false, true, true, false) := by decide

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文
第三十五条　违反本条例第十九条规定，有下列行为之一的，由生态环境、住房城乡建设、交通运输、水行政、自然资源等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）未密闭煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料的。
（二）对不能密闭的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的。
（三）码头、矿山、填埋场和消纳场未采取有效措施防治扬尘污染的。
（四）装卸物料未采取有效的扬尘污染防治措施的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_03891d383d89_35 := inBand 1000000 10000000
theorem rule_03891d383d89_35 (fen : Nat) :
    check_03891d383d89_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_03891d383d89_35 999999, check_03891d383d89_35 1000000, check_03891d383d89_35 10000000, check_03891d383d89_35 10000001) =
    (false, true, true, false) := by decide

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文
第三十六条　违反本条例第二十四条第一款规定，建设单位对暂时不能开工的建设用地的裸露地面未进行覆盖、绿化、铺装或者遮盖的，由住房城乡建设等主管部门按照职责责令限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_03891d383d89_36 := inBand 5000000 10000000
theorem rule_03891d383d89_36 (fen : Nat) :
    check_03891d383d89_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_03891d383d89_36 4999999, check_03891d383d89_36 5000000, check_03891d383d89_36 10000000, check_03891d383d89_36 10000001) =
    (false, true, true, false) := by decide

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文
第三十七条　违反本条例第二十九条第二款规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由生态环境、住房城乡建设、交通运输、水行政、城市管理综合执法等主管部门按照职责处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_03891d383d89_37 := inBand 2000000 10000000
theorem rule_03891d383d89_37 (fen : Nat) :
    check_03891d383d89_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_03891d383d89_37 1999999, check_03891d383d89_37 2000000, check_03891d383d89_37 10000000, check_03891d383d89_37 10000001) =
    (false, true, true, false) := by decide

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文
第三十八条　违反本条例第三十条第三款规定，以拒绝进入现场等方式拒不接受生态环境主管部门及其环境执法机构或者其他负有扬尘污染防治监督管理职责的部门的监督检查，或者在检查中弄虚作假的，由生态环境主管部门或者其他负有大气环境保护监督管理职责的部门按照职责责令改正，处三万元以上二十万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_03891d383d89_38 := inBand 3000000 20000000
theorem rule_03891d383d89_38 (fen : Nat) :
    check_03891d383d89_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_03891d383d89_38 2999999, check_03891d383d89_38 3000000, check_03891d383d89_38 20000000, check_03891d383d89_38 20000001) =
    (false, true, true, false) := by decide

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文
第四十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_03891d383d89_41 := reached 20220101
theorem rule_03891d383d89_41 (d : Nat) (h : check_03891d383d89_41 d) (later : Nat) (le : d ≤ later) :
    check_03891d383d89_41 later := reached_later h le
example : ¬ check_03891d383d89_41 20211231 ∧ check_03891d383d89_41 20220101 := by
  unfold check_03891d383d89_41 reached
  decide

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文
第五十二条　违反本条例第十六条第十一项规定，阻碍或者以设置地锁、地桩等障碍物的方式妨碍他人在城市道路停车泊位上停车的，由城市管理综合执法主管部门责令改正，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_a3288ac936e8_52 := inBand 20000 200000
theorem rule_a3288ac936e8_52 (fen : Nat) :
    check_a3288ac936e8_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_a3288ac936e8_52 19999, check_a3288ac936e8_52 20000, check_a3288ac936e8_52 200000, check_a3288ac936e8_52 200001) =
    (false, true, true, false) := by decide

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文
第五十三条　违反本条例第十八条第十项规定，在公共场所上空、楼宇之间新建架空管线设施，不符合城市容貌标准的，由城市管理综合执法主管部门依法查处；依法给予罚款的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_a3288ac936e8_53 := inBand 50000 500000
theorem rule_a3288ac936e8_53 (fen : Nat) :
    check_a3288ac936e8_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a3288ac936e8_53 49999, check_a3288ac936e8_53 50000, check_a3288ac936e8_53 500000, check_a3288ac936e8_53 500001) =
    (false, true, true, false) := by decide

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文
第五十四条　违反本条例第二十五条第一款第一项规定，在城市市区范围内饲养危险犬的，处警告。警告后不改正的，依照《中华人民共和国治安管理处罚法》的有关规定处理。
违反本条例第二十五条第一款第三项规定，饲养犬只干扰他人正常生活的，处警告；警告后不改正的，或者放任犬只恐吓他人的，处一千元以下罚款。
违反本条例第二十五条第一款第四项规定，在城市市区范围内携带犬只外出，未用牵引带牵领或者装入笼内的，由公安机关或者政府指定的主管部门责令改正，对单位处一千元以上二千元以下罚款，对个人处一百元以上二百元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_a3288ac936e8_54 := inBand 100000 200000
theorem rule_a3288ac936e8_54 (fen : Nat) :
    check_a3288ac936e8_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_a3288ac936e8_54 99999, check_a3288ac936e8_54 100000, check_a3288ac936e8_54 200000, check_a3288ac936e8_54 200001) =
    (false, true, true, false) := by decide

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文
第五十六条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_a3288ac936e8_56 := reached 20260201
theorem rule_a3288ac936e8_56 (d : Nat) (h : check_a3288ac936e8_56 d) (later : Nat) (le : d ≤ later) :
    check_a3288ac936e8_56 later := reached_later h le
example : ¬ check_a3288ac936e8_56 20260131 ∧ check_a3288ac936e8_56 20260201 := by
  unfold check_a3288ac936e8_56 reached
  decide

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文
第三十五条　违反本条例第十八条第三款规定，新会陈皮证明商标注册人没有对该商标的使用进行有效管理或者控制，致使该商标使用的商品达不到其使用管理规则的要求，对消费者造成损害的，由市场监督管理主管部门责令限期改正；拒不改正的，处以违法所得三倍以下的罚款，但最高不超过三万元；没有违法所得的，处两千元以上一万元以下的罚款。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def check_ff05701a1763_35 := inBand 200000 1000000
theorem rule_ff05701a1763_35 (fen : Nat) :
    check_ff05701a1763_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ff05701a1763_35 199999, check_ff05701a1763_35 200000, check_ff05701a1763_35 1000000, check_ff05701a1763_35 1000001) =
    (false, true, true, false) := by decide

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文
第三十八条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_ff05701a1763_38 := reached 20200701
theorem rule_ff05701a1763_38 (d : Nat) (h : check_ff05701a1763_38 d) (later : Nat) (le : d ≤ later) :
    check_ff05701a1763_38 later := reached_later h le
example : ¬ check_ff05701a1763_38 20200630 ∧ check_ff05701a1763_38 20200701 := by
  unfold check_ff05701a1763_38 reached
  decide

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文
第四十三条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_253c90111840_43 := reached 20260901
theorem rule_253c90111840_43 (d : Nat) (h : check_253c90111840_43 d) (later : Nat) (le : d ≤ later) :
    check_253c90111840_43 later := reached_later h le
example : ¬ check_253c90111840_43 20260831 ∧ check_253c90111840_43 20260901 := by
  unfold check_253c90111840_43 reached
  decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第十八条　任何单位或者个人发现相关海丝史迹的，应当保护现场，立即报告当地文物主管部门；在进行建设工程或者在农业生产中发现的，施工单位或者个人应当立即停止施工。
文物主管部门接到报告后，如无特殊情况，应当在十二小时内赶赴现场，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_a943fb54a33d_18 := remaining .day 7
theorem rule_a943fb54a33d_18 (used : Nat) :
    (∃ r : Int, check_a943fb54a33d_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a943fb54a33d_18 .day 6, check_a943fb54a33d_18 .day 7, check_a943fb54a33d_18 .day 8, check_a943fb54a33d_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第二十八条　文物主管部门以及其他有关单位和部门有下列行为之一的，由其上级行政机关责令改正；情节严重的，对直接负责的主管人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）未依法编制、未依法报批以及违反法定程序变更海丝史迹保护规划的；
（二）接到报告后无特殊情况，未在十二小时内赶赴现场，并在七日内提出处理意见，造成严重后果的；
（三）未制定海丝史迹保护应急预案的；
（四）未建立并落实日常监测、巡查制度的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
日数余量 · 「七日内」
-/
def check_a943fb54a33d_28 := remaining .day 7
theorem rule_a943fb54a33d_28 (used : Nat) :
    (∃ r : Int, check_a943fb54a33d_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a943fb54a33d_28 .day 6, check_a943fb54a33d_28 .day 7, check_a943fb54a33d_28 .day 8, check_a943fb54a33d_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第二十九条　违反本条例第十四条规定，在已核定公布为文物保护单位的海丝史迹遗产区或者保护范围内，进行与海丝史迹保护无关的建设工程或者爆破、钻探、挖掘等作业未依法报请批准，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，依法由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a943fb54a33d_29 := inBand 5000000 50000000
theorem rule_a943fb54a33d_29 (fen : Nat) :
    check_a943fb54a33d_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a943fb54a33d_29 4999999, check_a943fb54a33d_29 5000000, check_a943fb54a33d_29 50000000, check_a943fb54a33d_29 50000001) =
    (false, true, true, false) := by decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第三十二条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_a943fb54a33d_32 := reached 20190301
theorem rule_a943fb54a33d_32 (d : Nat) (h : check_a943fb54a33d_32 d) (later : Nat) (le : d ≤ later) :
    check_a943fb54a33d_32 later := reached_later h le
example : ¬ check_a943fb54a33d_32 20190228 ∧ check_a943fb54a33d_32 20190301 := by
  unfold check_a943fb54a33d_32 reached
  decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第九条　电动自行车应当经公安机关交通管理部门登记，取得行驶证、号牌后，方可上道路行驶。电动自行车所有人应当自购车之日起三十日内申请登记。公安机关交通管理部门应当登记车主信息、车辆整车编码、电动机编码等信息。完成登记前，凭购车发票等车辆合法来源证明临时上道路行驶。
公安机关交通管理部门可以通过推行线上办理、销售点代办等方式，方便电动自行车所有人登记。
公安机关交通管理部门应当加强与保险行业协会以及保险公司的协商对接，推动开发电动自行车责任保险、意外伤害保险等产品，引导电动自行车所有人自愿投保。
任何单位和个人申领的号牌不得用于互联网租赁电动自行车经营活动。
日数余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def check_0ad1a04685be_9 := remaining .day 30
theorem rule_0ad1a04685be_9 (used : Nat) :
    (∃ r : Int, check_0ad1a04685be_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ad1a04685be_9 .day 29, check_0ad1a04685be_9 .day 30, check_0ad1a04685be_9 .day 31, check_0ad1a04685be_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第十条　申请登记时，电动自行车所有人应当向公安机关交通管理部门提交下列材料：
（一）所有人身份证明；
（二）购车发票等车辆合法来源证明；
（三）车辆合格证明；
（四）法律法规规定的其他材料。
公安机关交通管理部门应当在受理申请当日审核申请材料并查验车辆；对符合条件的，自受理之日起三个工作日内核发行驶证、号牌。
工作日数余量 · 「自受理之日起三个工作日内」
-/
def check_0ad1a04685be_10 := remaining .workday 3
theorem rule_0ad1a04685be_10 (used : Nat) :
    (∃ r : Int, check_0ad1a04685be_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_0ad1a04685be_10 .workday 2, check_0ad1a04685be_10 .workday 3, check_0ad1a04685be_10 .workday 4, check_0ad1a04685be_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第十一条　已经登记的电动自行车有下列情形之一的，电动自行车所有人应当在十日内向公安机关交通管理部门申请变更登记：
（一）改变车身颜色的；
（二）更换电动机的；
（三）车辆所有权发生变更的；
（四）所有人姓名、联系方式等发生变更的；
（五）法律法规规定的其他情形。
已经登记的电动自行车遗失、灭失的，电动自行车所有人应当及时办理注销登记。
电动自行车行驶证或者号牌遗失、灭失、损毁的，所有人应当自遗失、灭失、损毁之日起五日内，向公安机关交通管理部门申请补领或者换领。在补领或者换领期间，可以凭公安机关交通管理部门出具的凭证临时上道路行驶。
日数余量 · 「十日内」
-/
def check_0ad1a04685be_11 := remaining .day 10
theorem rule_0ad1a04685be_11 (used : Nat) :
    (∃ r : Int, check_0ad1a04685be_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0ad1a04685be_11 .day 9, check_0ad1a04685be_11 .day 10, check_0ad1a04685be_11 .day 11, check_0ad1a04685be_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第十二条　本条例施行前购买的电动自行车，已经取得行驶证、号牌的，在本条例施行后继续有效。
本条例施行前购买的符合强制性国家标准的电动自行车，未及时取得行驶证、号牌的，电动自行车所有人应当自本条例施行之日起三十日内申请登记上牌。
日数余量 · 「自行车所有人应当自本条例施行之日起三十日内」
-/
def check_0ad1a04685be_12 := remaining .day 30
theorem rule_0ad1a04685be_12 (used : Nat) :
    (∃ r : Int, check_0ad1a04685be_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ad1a04685be_12 .day 29, check_0ad1a04685be_12 .day 30, check_0ad1a04685be_12 .day 31, check_0ad1a04685be_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第二十二条　违反本条例第八条第一款，第二款第一项、第二项规定，生产、销售和维修等经营单位拼装或者非法加装、改装电动自行车的，由市场监督管理部门责令改正；有违法所得的，没收违法所得，并处三千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。个人拼装或者非法加装、改装电动自行车的，由公安机关交通管理部门责令改正，处三百元以上三千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_0ad1a04685be_22 := inBand 300000 3000000
theorem rule_0ad1a04685be_22 (fen : Nat) :
    check_0ad1a04685be_22 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_0ad1a04685be_22 299999, check_0ad1a04685be_22 300000, check_0ad1a04685be_22 3000000, check_0ad1a04685be_22 3000001) =
    (false, true, true, false) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第二十五条　违反本条例第十五条第一项规定，未年满十六周岁驾驶电动自行车上道路行驶的，由公安机关交通管理部门予以制止并责令监护人加以管教。
违反本条例第十五条第二项、第三项、第四项规定，未携带行驶证，未规范佩戴安全头盔，未按照规定悬挂号牌并保持号牌清晰、完整、无遮挡的，由公安机关交通管理部门责令改正，对驾驶人处警告或者五十元罚款。
违反本条例第十五条第七项规定，行经人行横道时未减速慢行，遇行人正在通过人行横道未停车让行，横过人行横道时未下车推行的，由公安机关交通管理部门责令改正，对驾驶人处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_0ad1a04685be_25 := inBand 2000 5000
theorem rule_0ad1a04685be_25 (fen : Nat) :
    check_0ad1a04685be_25 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_0ad1a04685be_25 1999, check_0ad1a04685be_25 2000, check_0ad1a04685be_25 5000, check_0ad1a04685be_25 5001) =
    (false, true, true, false) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第二十六条　违反本条例第十六条第一项规定，驾驶非法加装、改装的电动自行车上道路行驶的，由公安机关交通管理部门责令恢复原状，对驾驶人处二百元以上五百元以下罚款；拒不恢复或者现场无法恢复原状的，公安机关交通管理部门可以扣留车辆；逾期不接受处理的，对扣留的车辆依法处理，注销登记。驾驶拼装的电动自行车上道路行驶的，由公安机关交通管理部门扣留车辆，对驾驶人处一千元罚款，依法收缴、销毁车辆。
违反本条例第十六条第二项、第三项、第五项、第八项规定，醉酒驾驶，驶入高速公路、城市快速路主干道以及其他禁止通行的区域、路段，超速行驶或者逆向行驶，未按照规定载人的，由公安机关交通管理部门责令改正，对驾驶人处警告或者五十元罚款。
违反本条例第十六条第四项规定，红灯亮时通行的，由公安机关交通管理部门责令改正，对驾驶人处警告或者二十元罚款。
违反本条例第十六条第六项、第七项、第九项规定，以手持方式拨打接听电话、浏览电子设备，扶身并行、互相追逐或者曲折竞驶，搭载动物不使用容器或者牵引动物的，由公安机关交通管理部门责令改正，对驾驶人处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_0ad1a04685be_26 := inBand 20000 50000
theorem rule_0ad1a04685be_26 (fen : Nat) :
    check_0ad1a04685be_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_0ad1a04685be_26 19999, check_0ad1a04685be_26 20000, check_0ad1a04685be_26 50000, check_0ad1a04685be_26 50001) =
    (false, true, true, false) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第二十八条　违反本条例第二十条第二款第一项、第三款规定，在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所充电或者携带电动自行车、蓄电池进入电梯轿厢的，按照《广东省实施〈中华人民共和国消防法〉办法》的规定进行处罚。
违反本条例第二十条第二款第二项、第三项、第四项、第五项规定，私拉乱接电线、插座违规充电，使用老化、破损的蓄电池、充电器、插座充电，在没有防火分隔措施的出租屋和人员密集场所内充电，或者在未落实防火分隔等防范措施的地下车库、地下室和半地下室充电的，由消防救援机构责令限期改正；逾期不改正的，对单位处两千元以上五千元以下罚款，对个人处二百元以下罚款。
罚款区间 · 「两千元以上五千元以下罚款」
-/
def check_0ad1a04685be_28 := inBand 200000 500000
theorem rule_0ad1a04685be_28 (fen : Nat) :
    check_0ad1a04685be_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_0ad1a04685be_28 199999, check_0ad1a04685be_28 200000, check_0ad1a04685be_28 500000, check_0ad1a04685be_28 500001) =
    (false, true, true, false) := by decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文
第九条　任何单位和个人都有保护流域水质的义务；有权对污染流域水质的行为向生态环境等主管部门举报，有权对各级人民政府、生态环境等主管部门及其工作人员不依法履行职责的行为向其上级机关或者监察机关举报。
有权处理的主管部门应当依法核查举报事项；对实名举报的，应当在办理期限内处理完毕后十五个工作日内回复举报人，并对举报人信息予以保密。举报事项经查证属实的，可以对举报人给予表彰或者奖励。
生态环境等主管部门应当向社会公布举报电话、电子邮箱、通信地址等，明确受理范围和职责。
工作日数余量 · 「十五个工作日内」
-/
def check_ed93aaefa81e_9 := remaining .workday 15
theorem rule_ed93aaefa81e_9 (used : Nat) :
    (∃ r : Int, check_ed93aaefa81e_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ed93aaefa81e_9 .workday 14, check_ed93aaefa81e_9 .workday 15, check_ed93aaefa81e_9 .workday 16, check_ed93aaefa81e_9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文
第三十四条　违反本条例第十九条第一款规定，在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，处二十万元以上五十万元以下的罚款；逾期不拆除的，依法强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
违反本条例第十九条第三款规定，在饮用水水源准保护区新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的，由县级以上人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_ed93aaefa81e_34 := inBand 20000000 50000000
theorem rule_ed93aaefa81e_34 (fen : Nat) :
    check_ed93aaefa81e_34 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_ed93aaefa81e_34 19999999, check_ed93aaefa81e_34 20000000, check_ed93aaefa81e_34 50000000, check_ed93aaefa81e_34 50000001) =
    (false, true, true, false) := by decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文
第三十五条　违反本条例第二十二条第一款规定，未经水行政主管部门同意，在流域内新建、改建、扩建入河排污口的，由县级以上人民政府水行政主管部门责令限期拆除，处五万元以上十万元以下的罚款；逾期不拆除的，依法强制拆除，所需费用由违法者承担，处十万元以上五十万元以下的罚款；情节严重的，可以责令停产整治。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ed93aaefa81e_35 := inBand 5000000 10000000
theorem rule_ed93aaefa81e_35 (fen : Nat) :
    check_ed93aaefa81e_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ed93aaefa81e_35 4999999, check_ed93aaefa81e_35 5000000, check_ed93aaefa81e_35 10000000, check_ed93aaefa81e_35 10000001) =
    (false, true, true, false) := by decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文
第三十六条　违反本条例第二十九条第一款规定，在限养区内新建、扩建畜禽养殖场或者养殖小区的，由县级以上人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处一万元以上五万元以下的罚款。
违反本条例第二十九条第二款规定，畜禽养殖场或者养殖小区废弃物排放不符合国家和省规定的排放标准的，或者未经无害化处理直接向环境排放畜禽养殖废弃物的，由县级以上人民政府生态环境主管部门责令限期治理，并处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ed93aaefa81e_36 := inBand 1000000 5000000
theorem rule_ed93aaefa81e_36 (fen : Nat) :
    check_ed93aaefa81e_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ed93aaefa81e_36 999999, check_ed93aaefa81e_36 1000000, check_ed93aaefa81e_36 5000000, check_ed93aaefa81e_36 5000001) =
    (false, true, true, false) := by decide

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文
第十一条　有下列情形之一的，公安机关应当更改门楼号：
（一）地名发生变更的；
（二）门楼号有重号、错号、跳号的；
（三）其他依法需要更改门楼号的。
任一情形 · 「有下列情形之一的，公安机关应当更改门楼号：」
-/
def check_27c11633c76a_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_27c11633c76a_11 (x1 x2 x3 : Bool) :
    check_27c11633c76a_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_27c11633c76a_11, and_assoc]
example : (check_27c11633c76a_11 false false false, check_27c11633c76a_11 false false true, check_27c11633c76a_11 true false false) =
    (false, true, true) := by decide

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文
第十六条　各县(市、区)公安机关应当按照国家有关地名标志产品质量监督管理和政府采购的规定，委托第三方完成门楼牌的制作、安装。
门楼牌应当在公安机关出具《门楼号确认书》后三十个工作日内完成安装。
工作日数余量 · 「三十个工作日内」
-/
def check_27c11633c76a_16 := remaining .workday 30
theorem rule_27c11633c76a_16 (used : Nat) :
    (∃ r : Int, check_27c11633c76a_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_27c11633c76a_16 .workday 29, check_27c11633c76a_16 .workday 30, check_27c11633c76a_16 .workday 31, check_27c11633c76a_16 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文
第二十四条　因建筑物装修需要暂时拆除门楼牌的，建筑物所有人、使用人或者管理人应当事先告知建筑物所在地公安机关，并在装修完毕后三日内将门楼牌恢复原状。
日数余量 · 「三日内」
-/
def check_27c11633c76a_24 := remaining .day 3
theorem rule_27c11633c76a_24 (used : Nat) :
    (∃ r : Int, check_27c11633c76a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_27c11633c76a_24 .day 2, check_27c11633c76a_24 .day 3, check_27c11633c76a_24 .day 4, check_27c11633c76a_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文
第二十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_27c11633c76a_28 := reached 20230101
theorem rule_27c11633c76a_28 (d : Nat) (h : check_27c11633c76a_28 d) (later : Nat) (le : d ≤ later) :
    check_27c11633c76a_28 later := reached_later h le
example : ¬ check_27c11633c76a_28 20221231 ∧ check_27c11633c76a_28 20230101 := by
  unfold check_27c11633c76a_28 reached
  decide

end LocalLaw.Supplement
