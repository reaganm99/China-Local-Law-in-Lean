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

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文
第二十二条　技术合同生效后，技术交易的卖方、中介方可以向技术合同登记机构申请认定登记。申请技术合同认定登记应当提供真实、完整的中文书面技术合同文本和相关附件。技术合同登记机构应当在受理认定登记申请之日起三十日内，依照有关规定予以认定登记。当事人对不予认定登记有异议的，可以向北京技术市场管理办公室申请复核。
以数据电文形式订立的技术合同，当事人申请认定登记的，应当出具纸介形式的合同文本。
同一项技术合同不得重复登记。
日数余量 · 「三十日内」
-/
def check_c045ca4c6261_22 := remaining .day 30
theorem rule_c045ca4c6261_22 (used : Nat) :
    (∃ r : Int, check_c045ca4c6261_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c045ca4c6261_22 .day 29, check_c045ca4c6261_22 .day 30, check_c045ca4c6261_22 .day 31, check_c045ca4c6261_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文
第八条　招标项目依照国家有关规定需要履行项目审批手续的，应当先履行审批手续，取得批准。
依法必须进行招标的项目，需要履行项目审批手续的，招标人应当同时将招标范围和方式等有关招标的内容报送项目审批部门核准。项目审批后，审批部门应当在五个工作日内向有关主管部门通报所确定的招标范围和方式等情况。
招标人对经核准的招标范围和方式等作出改变的，应当到原项目审批部门重新办理核准手续。
工作日数余量 · 「五个工作日内」
-/
def check_2acedd4bc502_8 := remaining .workday 5
theorem rule_2acedd4bc502_8 (used : Nat) :
    (∃ r : Int, check_2acedd4bc502_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2acedd4bc502_8 .workday 4, check_2acedd4bc502_8 .workday 5, check_2acedd4bc502_8 .workday 6, check_2acedd4bc502_8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文
第三十八条　招标人收取投标保证金的，在与中标人签订合同后五个工作日内，应当向中标人和未中标的投标人退还投标保证金。
工作日数余量 · 「五个工作日内」
-/
def check_2acedd4bc502_38 := remaining .workday 5
theorem rule_2acedd4bc502_38 (used : Nat) :
    (∃ r : Int, check_2acedd4bc502_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2acedd4bc502_38 .workday 4, check_2acedd4bc502_38 .workday 5, check_2acedd4bc502_38 .workday 6, check_2acedd4bc502_38 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文
第五十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_38d40b066a52_58 := reached 20230101
theorem rule_38d40b066a52_58 (d : Nat) (h : check_38d40b066a52_58 d) (later : Nat) (le : d ≤ later) :
    check_38d40b066a52_58 later := reached_later h le
example : ¬ check_38d40b066a52_58 20221231 ∧ check_38d40b066a52_58 20230101 := by
  unfold check_38d40b066a52_58 reached
  decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文
第六十三条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_f169fc7964b5_63 := reached 20200601
theorem rule_f169fc7964b5_63 (d : Nat) (h : check_f169fc7964b5_63 d) (later : Nat) (le : d ≤ later) :
    check_f169fc7964b5_63 later := reached_later h le
example : ¬ check_f169fc7964b5_63 20200531 ∧ check_f169fc7964b5_63 20200601 := by
  unfold check_f169fc7964b5_63 reached
  decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文
第四十七条　旅行社经与旅游者协商一致或者应旅游者要求，指定具体购物场所或者安排另行付费旅游项目的，应当签订书面合同。旅行社应当向旅游者明示具体购物场所、另行付费旅游项目的基本信息以及可能存在的消费风险。
旅游者在前款规定的具体购物场所内购买商品，销售者在商品中掺杂掺假，以假充真，以次充好，以不合格商品冒充合格商品，或者销售失效、变质的商品的，旅游者可以在旅游行程结束之日起三十日内要求旅行社办理退换货；所购商品对旅游者造成损害的，旅游者可以要求旅行社先行赔偿；旅行社赔偿后，有权向商品销售者追偿。
未经旅游者书面同意，导游在旅游行程中擅自增加另行付费旅游项目或者以就餐、接受检查等名义变相增加购物场所的，由旅行社按照前款规定承担违约责任。
日数余量 · 「三十日内」
-/
def check_4c578a87a59e_47 := remaining .day 30
theorem rule_4c578a87a59e_47 (used : Nat) :
    (∃ r : Int, check_4c578a87a59e_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4c578a87a59e_47 .day 29, check_4c578a87a59e_47 .day 30, check_4c578a87a59e_47 .day 31, check_4c578a87a59e_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文
第五十三条　任何单位和个人不得有下列行为：
（一）未取得旅行社经营许可、旅游客运经营许可、导游证，从事一日游经营服务活动；
（二）擅自在公共场所散发、悬挂、涂写、张贴一日游产品广告；
（三）冒用旅行社、旅游集散中心、公共交通客运企业等名义，利用公交站牌、互联网、旅游地图等媒介或者在旅馆、车站等公共场所，发布一日游虚假信息，非法揽客；
（四）以不合理低价揽客，并在旅游行程中向旅游者索要合同约定以外的费用，诱骗、强迫或者变相强迫旅游者参加购物活动、另行付费旅游项目；
（五）擅自变更行程或者中止服务活动，甩团、甩客；
（六）在景区内及其周边地区，追逐、拦截旅游者，索要物品，推销商品或者服务；
（七）其他法律、法规规定的一日游违法行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4c578a87a59e_53 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4c578a87a59e_53 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4c578a87a59e_53 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4c578a87a59e_53, and_assoc]
example : (check_4c578a87a59e_53 false false false false false false false, check_4c578a87a59e_53 false false false false false false true, check_4c578a87a59e_53 true false false false false false false) =
    (false, true, true) := by decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文
第六十一条　市人民政府应当明确旅游投诉统一受理机构，公布旅游投诉监督电话和网站等信息。
统一受理机构接到旅游者投诉、举报后，应当及时调查处理；按照旅游综合执法职责分工应当由其他部门调查处理的，统一受理机构应当在三个工作日内移送有关行政部门处理，并将移送情况告知旅游者。有关行政部门应当将处理情况向旅游者反馈。
工作日数余量 · 「三个工作日内」
-/
def check_4c578a87a59e_61 := remaining .workday 3
theorem rule_4c578a87a59e_61 (used : Nat) :
    (∃ r : Int, check_4c578a87a59e_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4c578a87a59e_61 .workday 2, check_4c578a87a59e_61 .workday 3, check_4c578a87a59e_61 .workday 4, check_4c578a87a59e_61 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文
第十二条　本规定自2026年11月15日起施行。
施行日 · 「本规定自2026年11月15日起施行。」
-/
def check_af87a787019d_12 := reached 20261115
theorem rule_af87a787019d_12 (d : Nat) (h : check_af87a787019d_12 d) (later : Nat) (le : d ≤ later) :
    check_af87a787019d_12 later := reached_later h le
example : ¬ check_af87a787019d_12 20261114 ∧ check_af87a787019d_12 20261115 := by
  unfold check_af87a787019d_12 reached
  decide

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文
第六十八条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_1885527c062b_68 := reached 20230601
theorem rule_1885527c062b_68 (d : Nat) (h : check_1885527c062b_68 d) (later : Nat) (le : d ≤ later) :
    check_1885527c062b_68 later := reached_later h le
example : ¬ check_1885527c062b_68 20230531 ∧ check_1885527c062b_68 20230601 := by
  unfold check_1885527c062b_68 reached
  decide

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文
第二十三条　市交通主管部门建立停车综合管理服务系统，对停车设施实行动态管理，向社会提供信息服务，并与公安机关交通管理、城市管理综合执法、规划自然资源、住房城乡建设等部门相互共享管理信息。
市交通主管部门应当与从事停车信息服务的经营者建立信息共享机制。信息服务的经营者应当将相关信息接入停车综合管理服务系统，市交通主管部门应当对信息服务质量进行监督，制定信息服务具体规范。
市交通主管部门应当制定停车泊位编码规则，对停车泊位进行统一编码管理。定期组织开展停车资源普查，并将普查结果纳入停车综合管理服务系统。
违反第二款规定，信息服务的经营者未将相关信息接入停车综合管理服务系统的，由交通主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_68a446d89fc1_23 := inBand 500000 1000000
theorem rule_68a446d89fc1_23 (fen : Nat) :
    check_68a446d89fc1_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_68a446d89fc1_23 499999, check_68a446d89fc1_23 500000, check_68a446d89fc1_23 1000000, check_68a446d89fc1_23 1000001) =
    (false, true, true, false) := by decide

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文
第二十六条　任何单位和个人不得擅自在道路上和其他公共区域内设置固定或者可移动障碍物阻碍机动车停放和通行；不得在未取得所有权和专属使用权的停车泊位上设置地桩、地锁。物业服务企业应当在物业管理协议和车位租赁协议中予以明示并统一管理。
违反前款规定，擅自设置固定或者可移动障碍物的，道路范围内由公安机关交通管理部门责令停止违法行为，迅速恢复交通；实行物业管理的居住小区公共区域内，由住房城乡建设部门依据物业管理的相关规定进行处罚；其他公共场所内，由城市管理综合执法部门责令停止违法行为，恢复原状，并处五百元以上一千元以下罚款。
非电动汽车不得占用电动汽车专用泊位。违反规定的，由公安机关交通管理部门责令改正，依法给予处罚。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_68a446d89fc1_26 := inBand 50000 100000
theorem rule_68a446d89fc1_26 (fen : Nat) :
    check_68a446d89fc1_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_68a446d89fc1_26 49999, check_68a446d89fc1_26 50000, check_68a446d89fc1_26 100000, check_68a446d89fc1_26 100001) =
    (false, true, true, false) := by decide

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文
第三十六条　公安机关交通管理部门负责设置、维护、调整道路停车泊位，确定停车泊位允许停放的时段。
设置道路停车泊位，遵循严格控制和中心城区减量化的原则，优先保障步行、非机动车、公共交通，保障机动车通行。服务半径内有停车设施可以提供停车泊位的，一般不得设置道路停车泊位；不具备停车条件的胡同，不得设置道路停车泊位。对已有的道路停车泊位，应当根据区域停车设施控制目标、交通运行状况、泊位周转使用效率和周边停车设施的增设情况及时进行调整或者取消。
除前款和本条例第十八条规定的情形外，其他单位和个人不得占用、设置、撤除道路停车泊位或者据为专用。
违反第三款规定，由公安机关交通管理部门责令停止违法行为，恢复原状，擅自占用或者据为专用的，并处每个泊位五百元以上一千元以下罚款；擅自设置、撤除道路停车泊位的，并处每个泊位一千元以上两千元以下罚款；情节严重的，并处每个泊位五千元罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_68a446d89fc1_36 := inBand 50000 100000
theorem rule_68a446d89fc1_36 (fen : Nat) :
    check_68a446d89fc1_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_68a446d89fc1_36 49999, check_68a446d89fc1_36 50000, check_68a446d89fc1_36 100000, check_68a446d89fc1_36 100001) =
    (false, true, true, false) := by decide

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文
第四十一条　停车人应当按照收费标准，在驶离停车位之日起三十日内缴纳道路停车费用。未缴纳的，区停车管理部门应当通知其缴纳费用；三十日期满后，区停车管理部门应当进行催缴。停车人应当在补缴期限内及时补缴欠费。
违反前款规定，经两次催缴，停车人逾期未补缴欠费的，由区停车管理部门处一百元罚款；情节严重的，处三百元以上八百元以下罚款。
具体办法由市交通主管部门制定。
罚款区间 · 「三百元以上八百元以下罚款」
-/
def check_68a446d89fc1_41 := inBand 30000 80000
theorem rule_68a446d89fc1_41 (fen : Nat) :
    check_68a446d89fc1_41 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 50000 :=
  offset_iff 30000 80000 fen (by decide)
example : (check_68a446d89fc1_41 29999, check_68a446d89fc1_41 30000, check_68a446d89fc1_41 80000, check_68a446d89fc1_41 80001) =
    (false, true, true, false) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文
第二十七条　违反本条例第十条第二款的规定，擅自放行未获外运批准的遗体的，由民政部门对擅自放行的遗体存放单位处以500元以上3000元以下的罚款。
罚款区间 · 「500元以上3000元以下的罚款」
-/
def check_fcc798a40ffb_27 := inBand 50000 300000
theorem rule_fcc798a40ffb_27 (fen : Nat) :
    check_fcc798a40ffb_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_fcc798a40ffb_27 49999, check_fcc798a40ffb_27 50000, check_fcc798a40ffb_27 300000, check_fcc798a40ffb_27 300001) =
    (false, true, true, false) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文
第二十九条　违反本条例第十三条的规定，未经批准开展殡仪服务业务的，由民政部门责令限期改正，没收违法所得，并处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_fcc798a40ffb_29 := inBand 100000 500000
theorem rule_fcc798a40ffb_29 (fen : Nat) :
    check_fcc798a40ffb_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fcc798a40ffb_29 99999, check_fcc798a40ffb_29 100000, check_fcc798a40ffb_29 500000, check_fcc798a40ffb_29 500001) =
    (false, true, true, false) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文
第三十二条　违反本条例第二十一条的规定，利用公益性公墓从事经营活动的，由民政部门没收违法所得；情节严重的，处以5000元以上1万元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_fcc798a40ffb_32 := inBand 500000 1000000
theorem rule_fcc798a40ffb_32 (fen : Nat) :
    check_fcc798a40ffb_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_fcc798a40ffb_32 499999, check_fcc798a40ffb_32 500000, check_fcc798a40ffb_32 1000000, check_fcc798a40ffb_32 1000001) =
    (false, true, true, false) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文
第三十五条　违反本条例第二十三条第二款的规定，在火葬区内生产、经营棺木的，由民政部门责令停止生产、经营，没收棺木以及违法所得，并处以500元以上1000元以下的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_fcc798a40ffb_35 := inBand 50000 100000
theorem rule_fcc798a40ffb_35 (fen : Nat) :
    check_fcc798a40ffb_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_fcc798a40ffb_35 49999, check_fcc798a40ffb_35 50000, check_fcc798a40ffb_35 100000, check_fcc798a40ffb_35 100001) =
    (false, true, true, false) := by decide

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文
第四十九条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_3672cad15814_49 := reached 20190101
theorem rule_3672cad15814_49 (d : Nat) (h : check_3672cad15814_49 d) (later : Nat) (le : d ≤ later) :
    check_3672cad15814_49 later := reached_later h le
example : ¬ check_3672cad15814_49 20181231 ∧ check_3672cad15814_49 20190101 := by
  unfold check_3672cad15814_49 reached
  decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文
第二十七条　本市禁止下列行为：
（一）向水体排放油类、酸液、碱液、剧毒废液或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（二）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（三）向水体排放、倾倒工业废渣、垃圾和其他废弃物；
（四）在河流、湖泊、渠道、水库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物；
（五）利用渗坑、渗井、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物；
（六）在砂石坑、窑坑、滩地等低洼地排放污水，倾倒、存贮垃圾、粪便及其他污染物，或者以漫流方式排放、倾倒污水；
（七）利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废弃物；
（八）生产和销售含磷洗涤用品。
禁止行为 · 「本市禁止下列行为：」
-/
def check_c07088b7d566_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c07088b7d566_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c07088b7d566_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c07088b7d566_27, and_assoc]
example : (check_c07088b7d566_27 false false false false false false false false, check_c07088b7d566_27 false false false false false false false true, check_c07088b7d566_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文
第三十八条　向公共污水处理设施排放水污染物，有下列情形之一的，应当在排入公共污水处理设施之前进行预处理，并达到规定的标准：
（一）含有毒污染物名录内污染物的污水；
（二）医疗卫生机构产生的含病原体的污水；
（三）含难以生物降解的有机污染物的废水。
任一情形 · 「向公共污水处理设施排放水污染物，有下列情形之一的，应当在排入公共污水处理设施之前进行预处理，并达到规定的标准：」
-/
def check_c07088b7d566_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c07088b7d566_38 (x1 x2 x3 : Bool) :
    check_c07088b7d566_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c07088b7d566_38, and_assoc]
example : (check_c07088b7d566_38 false false false, check_c07088b7d566_38 false false true, check_c07088b7d566_38 true false false) =
    (false, true, true) := by decide

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文
第六十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_a1d28a3cc3d7_69 := reached 20260101
theorem rule_a1d28a3cc3d7_69 (d : Nat) (h : check_a1d28a3cc3d7_69 d) (later : Nat) (le : d ≤ later) :
    check_a1d28a3cc3d7_69 later := reached_later h le
example : ¬ check_a1d28a3cc3d7_69 20251231 ∧ check_a1d28a3cc3d7_69 20260101 := by
  unfold check_a1d28a3cc3d7_69 reached
  decide

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文
第十九条　在河湖管理范围内，禁止下列行为：
（一）在河道、渠道、湖泊、水库和其他水工程管理范围内采砂；
（二）建设妨碍行洪的建筑物、构筑物；
（三）倾倒垃圾和渣土、堆放非防汛物资；
（四）在行洪河道内种植有碍行洪的林木和高杆作物；
（五）损毁堤防、护岸、闸坝等水工程建筑物、构筑物及防汛、水工水文监测和测量、河岸地质监测、通讯、照明、滨河道路以及其他附属设备与设施，损毁护堤护岸林木；
（六）在堤防和护堤地，从事放牧、葬坟、晒粮、开渠、打井、挖窖、取土、存放物料、开办集市贸易、开采地下资源、进行考古发掘等活动；
（七）在堤防上垦植；
（八）围堤或者修建阻水渠道、阻水道路；
（九）非管理人员开启、关闭河湖工程设备与设施；
（十）行驶履带车辆、超过限载标准的车辆；
（十一）其他影响河势稳定、危害水工程河岸堤防安全和妨碍河道行洪的行为。
禁止行为 · 「在河湖管理范围内，禁止下列行为：」
-/
def check_67ba9cb96090_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_67ba9cb96090_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_67ba9cb96090_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_67ba9cb96090_19, and_assoc]
example : (check_67ba9cb96090_19 false false false false false false false false false false false, check_67ba9cb96090_19 false false false false false false false false false false true, check_67ba9cb96090_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文
第二十一条　在河湖上新建、扩建以及改建开发水利、防治水害、整治河湖的各类工程和在河湖管理范围、保护范围内修建桥梁、道路、管道、缆线、闸房、码头、渡口、取水、排水等工程设施及其附属设施需要临河、跨河、穿堤、破堤、筑坝、围堰的，建设单位应当向有管辖权的水行政主管部门提出申请，报送工程建设方案。水行政主管部门应当在收到申请之日起三十个工作日内作出同意或者不同意的决定，不同意的应当说明理由。
经批准的建设项目开工前，建设单位应当与河湖管理机构签订管理协议；工程竣工后，应当报水行政主管部门验收。验收不合格的，不得投入使用。
工作日数余量 · 「三十个工作日内」
-/
def check_67ba9cb96090_21 := remaining .workday 30
theorem rule_67ba9cb96090_21 (used : Nat) :
    (∃ r : Int, check_67ba9cb96090_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_67ba9cb96090_21 .workday 29, check_67ba9cb96090_21 .workday 30, check_67ba9cb96090_21 .workday 31, check_67ba9cb96090_21 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文
第十三条　刑事诉讼中有下列情形之一的，公民可以向法律援助机构申请法律援助：
（一）侦查阶段犯罪嫌疑人自被第一次讯问或者被采取强制措施之日起，因经济困难没有聘请律师的；
（二）公诉案件自案件移送审查起诉之日起，犯罪嫌疑人因经济困难没有委托辩护人的；
（三）公诉案件自提起公诉之日起，被告人因经济困难没有委托辩护人的；
（四）公诉案件中的被害人及其法定代理人或者近亲属，自案件移送审查起诉之日起，因经济困难没有委托诉讼代理人的；
（五）自诉案件的自诉人及其法定代理人，自人民法院受理案件之日起，因经济困难没有委托诉讼代理人的。
任一情形 · 「刑事诉讼中有下列情形之一的，公民可以向法律援助机构申请法律援助：」
-/
def check_6e07009da71d_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6e07009da71d_13 (x1 x2 x3 x4 x5 : Bool) :
    check_6e07009da71d_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6e07009da71d_13, and_assoc]
example : (check_6e07009da71d_13 false false false false false, check_6e07009da71d_13 false false false false true, check_6e07009da71d_13 true false false false false) =
    (false, true, true) := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文
第十九条　申请人能够证明有下列情形之一的，法律援助机构可以直接认定其经济困难，无需提供第十八条第二款规定的经济困难证明：
（一）属于农村五保供养对象的；
（二）领取最低生活保障金或者生活困难补助金的；
（三）在社会福利机构由政府供养的；
（四）重度残疾或者患有重大疾病且无固定生活来源的；
（五）人民法院给予司法救助的。
任一情形 · 「申请人能够证明有下列情形之一的，法律援助机构可以直接认定其经济困难，无需提供第十八条第二款规定的经济困难证明：」
-/
def check_6e07009da71d_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6e07009da71d_19 (x1 x2 x3 x4 x5 : Bool) :
    check_6e07009da71d_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6e07009da71d_19, and_assoc]
example : (check_6e07009da71d_19 false false false false false, check_6e07009da71d_19 false false false false true, check_6e07009da71d_19 true false false false false) =
    (false, true, true) := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文
第二十一条　法律援助机构应当自受理法律援助申请之日起5个工作日内完成审查并作出是否提供法律援助的决定。
对符合法律援助条件的，法律援助机构应当作出提供法律援助的书面决定，指派法律援助服务机构安排法律援助人员办理法律援助，也可以安排本机构工作人员办理。法律援助机构应当与受援人签订法律援助协议，明确双方的权利和义务。
对不符合法律援助条件的，应当作出不提供法律援助的书面决定并说明理由。
工作日数余量 · 「自受理法律援助申请之日起5个工作日内」
-/
def check_6e07009da71d_21 := remaining .workday 5
theorem rule_6e07009da71d_21 (used : Nat) :
    (∃ r : Int, check_6e07009da71d_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6e07009da71d_21 .workday 4, check_6e07009da71d_21 .workday 5, check_6e07009da71d_21 .workday 6, check_6e07009da71d_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文
第二十四条　申请人对法律援助机构作出的不提供法律援助的决定有异议的，可以自收到决定之日起15日内向确定或者组建该法律援助机构的司法行政部门申请复查。
司法行政部门应当自收到复查申请之日起5个工作日内完成复查。经复查认为符合法律援助条件的，应当以书面形式责令法律援助机构及时提供法律援助，并通知申请人；认为不符合法律援助条件的，应当维持法律援助机构的决定，并将理由告知申请人。
日数余量 · 「自收到决定之日起15日内」
-/
def check_6e07009da71d_24 := remaining .day 15
theorem rule_6e07009da71d_24 (used : Nat) :
    (∃ r : Int, check_6e07009da71d_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6e07009da71d_24 .day 14, check_6e07009da71d_24 .day 15, check_6e07009da71d_24 .day 16, check_6e07009da71d_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文
第四十二条　出版、印刷或者展示未出版的本市各种地图的，应当按照规定送审试制样图一式二份。市测绘行政主管部门应当自收到试制样图之日起30日内完成审核。
地图印刷完成后30日内，编制单位应当将样本一式二份送市测绘行政主管部门存档。
电子地图应当提供光（软）盘及与光（软）盘内容所表现的主要地理要素相同的存储介质和纸质地图。
有专业内容的地图应当提供有关专业主管部门就专业内容出具的审核意见。
编制地图单位所使用的地理底图，涉及他人著作权的，应当在报送审核时，提供著作权人同意使用的书面证明。
日数余量 · 「自收到试制样图之日起30日内」
-/
def check_c48ba73bd3a9_42 := remaining .day 30
theorem rule_c48ba73bd3a9_42 (used : Nat) :
    (∃ r : Int, check_c48ba73bd3a9_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c48ba73bd3a9_42 .day 29, check_c48ba73bd3a9_42 .day 30, check_c48ba73bd3a9_42 .day 31, check_c48ba73bd3a9_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文
第五十条　违反本条例第四十一条、第四十四条第二款规定，编制、印刷、出版、发行、展示、登载的地图发生错绘、漏绘、泄密的，责令停止违法行为，没收全部地图产品及违法所得，并处1万元以上10万元以下罚款；对主要负责人和直接责任人给予行政处分；危害国家主权或者安全，损害国家利益，构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_c48ba73bd3a9_50 := inBand 1000000 10000000
theorem rule_c48ba73bd3a9_50 (fen : Nat) :
    check_c48ba73bd3a9_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c48ba73bd3a9_50 999999, check_c48ba73bd3a9_50 1000000, check_c48ba73bd3a9_50 10000000, check_c48ba73bd3a9_50 10000001) =
    (false, true, true, false) := by decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文
第五十一条　违反本条例第四十三条规定，公开展示、悬挂、刊登、播映标有国界线和行政区域界线的各类地图和示意图，未按规定的标准样图编制的，责令停止违法活动，没收全部地图产品及违法所得。对有关地图出版社处以1000元以上10000元以下的罚款；情节严重的，由出版行政主管部门注销其地图出版资格。
罚款区间 · 「1000元以上10000元以下的罚款」
-/
def check_c48ba73bd3a9_51 := inBand 100000 1000000
theorem rule_c48ba73bd3a9_51 (fen : Nat) :
    check_c48ba73bd3a9_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c48ba73bd3a9_51 99999, check_c48ba73bd3a9_51 100000, check_c48ba73bd3a9_51 1000000, check_c48ba73bd3a9_51 1000001) =
    (false, true, true, false) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文
第八十一条　消防监管部门进行消防安全监督检查可以行使下列职权：
（一）进入单位进行检查，调阅有关资料，向有关单位和人员了解情况。
（二）检查中发现能够即时排除的火灾隐患，责令立即排除；不及时消除隐患可能严重威胁公共安全的，依照规定对危险部位或者场所采取临时查封措施；重大火灾隐患排除前或者排除过程中无法保证安全的，责令从危险区域内撤出作业人员，责令暂时停产停业或者停止使用；重大火灾隐患排除后，经消防监管部门检查合格，方可恢复生产经营和使用。
（三）对有证据证明不符合保障消防安全的国家标准的设备、设施、器材予以查封或者扣押，并应当在十五日内依法作出处理决定。
（四）对检查中发现的消防安全违法行为，当场予以纠正或者责令限期改正；对应当给予行政处罚的行为，依法作出行政处罚决定。
日数余量 · 「十五日内」
-/
def check_e9ae54ac125c_81 := remaining .day 15
theorem rule_e9ae54ac125c_81 (used : Nat) :
    (∃ r : Int, check_e9ae54ac125c_81 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e9ae54ac125c_81 .day 14, check_e9ae54ac125c_81 .day 15, check_e9ae54ac125c_81 .day 16, check_e9ae54ac125c_81 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文
第一百零二条　个人违反有关规定，有下列行为之一的，责令改正，处警告或者五百元以下罚款：
（一）损坏、挪用或者擅自拆除、停用消防设施、器材；
（二）占用、堵塞、封闭疏散通道、安全出口或者其他妨碍安全疏散的行为；
（三）埋压、圈占、遮挡消火栓或者占用防火间距；
（四）占用、堵塞、封闭消防车通道，妨碍消防车通行。
任一情形 · 「个人违反有关规定，有下列行为之一的，责令改正，处警告或者五百元以下罚款：」
-/
def check_e9ae54ac125c_102 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e9ae54ac125c_102 (x1 x2 x3 x4 : Bool) :
    check_e9ae54ac125c_102 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e9ae54ac125c_102, and_assoc]
example : (check_e9ae54ac125c_102 false false false false, check_e9ae54ac125c_102 false false false true, check_e9ae54ac125c_102 true false false false) =
    (false, true, true) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文
第一百零四条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_e9ae54ac125c_104 := reached 20250501
theorem rule_e9ae54ac125c_104 (d : Nat) (h : check_e9ae54ac125c_104 d) (later : Nat) (le : d ≤ later) :
    check_e9ae54ac125c_104 later := reached_later h le
example : ¬ check_e9ae54ac125c_104 20250430 ∧ check_e9ae54ac125c_104 20250501 := by
  unfold check_e9ae54ac125c_104 reached
  decide

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文
第三十一条　禁止在列入名录的湿地保护范围内从事下列行为：
（一）采集泥炭、采挖野生植物、捡拾鸟蛋；
（二）抓捕野生动物，破坏野生动物繁殖区和栖息地；
（三）投放有毒有害物质、倾倒废弃物或者排放未经处理的污水；
（四）投放有害物种或者擅自引入外来物种；
（五）擅自排放湿地水资源或者堵截湿地水系与外围水系的联系；
（六）破坏湿地保护监测设施设备；
（七）擅自建造建筑物、构筑物；
（八）法律、法规禁止的其他破坏湿地的行为。
禁止行为 · 「禁止在列入名录的湿地保护范围内从事下列行为：」
-/
def check_89753a224609_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_89753a224609_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_89753a224609_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_89753a224609_31, and_assoc]
example : (check_89753a224609_31 false false false false false false false false, check_89753a224609_31 false false false false false false false true, check_89753a224609_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文
第二十条　燃气供应企业受理非居民的用气开户申请的，应当对其用气环境进行安全检查；有下列情形之一的，燃气供应企业不得与其签订供用气合同，不得供气：
（一）用气场所为违法建设；
（二）拒绝安全检查，或者经安全检查，用气场所、燃气设施或者用气设备不符合安全用气条件；
（三）用气场所未安装燃气泄漏报警装置。
任一情形 · 「有下列情形之一的，燃气供应企业不得与其签订供用气合同，不得供气：」
-/
def check_5f15951357a5_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5f15951357a5_20 (x1 x2 x3 : Bool) :
    check_5f15951357a5_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5f15951357a5_20, and_assoc]
example : (check_5f15951357a5_20 false false false, check_5f15951357a5_20 false false true, check_5f15951357a5_20 true false false) =
    (false, true, true) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文
第三十一条　有下列情形之一的，燃气供应企业应当在书面告知燃气用户后对其暂停供气或者限制购气，并向城市管理综合执法部门报告：
（一）无正当理由拒绝定期入户安全检查；
（二）用气场所、燃气设施或者用气设备存在安全隐患且拒不整改。
任一情形 · 「有下列情形之一的，燃气供应企业应当在书面告知燃气用户后对其暂停供气或者限制购气，并向城市管理综合执法部门报告：」
-/
def check_5f15951357a5_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5f15951357a5_31 (x1 x2 : Bool) :
    check_5f15951357a5_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5f15951357a5_31]
example : (check_5f15951357a5_31 false false, check_5f15951357a5_31 false true, check_5f15951357a5_31 true false) =
    (false, true, true) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文
第七十二条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_5f15951357a5_72 := reached 20210101
theorem rule_5f15951357a5_72 (d : Nat) (h : check_5f15951357a5_72 d) (later : Nat) (le : d ≤ later) :
    check_5f15951357a5_72 later := reached_later h le
example : ¬ check_5f15951357a5_72 20201231 ∧ check_5f15951357a5_72 20210101 := by
  unfold check_5f15951357a5_72 reached
  decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第二十条　建设单位与前期物业服务人应当在区住房和城乡建设或者房屋主管部门的指导、监督下，共同确认物业管理区域，对物业管理区域内的共用部位、共用设施设备进行查验，确认现场查验结果，形成查验记录，签订物业承接查验协议，并向业主公开查验的结果。
承接查验协议应当对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出约定。对于承接查验发现的问题，建设单位应当在三十日内予以整改，或者委托前期物业服务人整改。
未经业主同意，建设单位不得占用物业管理区域内的共用部位、共用设施设备。
日数余量 · 「三十日内」
-/
def check_f6387d871123_20 := remaining .day 30
theorem rule_f6387d871123_20 (used : Nat) :
    (∃ r : Int, check_f6387d871123_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f6387d871123_20 .day 29, check_f6387d871123_20 .day 30, check_f6387d871123_20 .day 31, check_f6387d871123_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第三十九条　业主委员会由五人以上单数组成，具体人数根据本物业管理区域的实际情况确定。户数一百户以下的住宅小区，业主委员会可以由三人组成。候补委员人数按照不超过业主委员会委员人数确定。
业主委员会委员、候补委员应当为本物业管理区域的自然人业主或者单位业主授权的自然人代表。
业主是自然人的，应当符合下列条件：
（一）遵纪守法、热心公益事业、责任心强、具有一定组织能力；
（二）具有完全民事行为能力；
（三）符合业主委员会委员候选人产生办法中关于居住期限的要求；
（四）本人、配偶及其直系亲属与物业服务人无直接的利益关系；
（五）未被列为失信被执行人；
（六）未有本条例规定的房屋使用禁止规定的行为；
（七）未有法律法规规定的其他不宜担任业主委员会委员的情形。
全部条件 · 「业主是自然人的，应当符合下列条件：」
-/
def check_f6387d871123_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_f6387d871123_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f6387d871123_39 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_f6387d871123_39, and_assoc]
example : (check_f6387d871123_39 true true true true true true true, check_f6387d871123_39 true true true true true true false, check_f6387d871123_39 false true true true true true true) =
    (true, false, false) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第四十五条　业主委员会会议分为定期会议和临时会议。业主委员会定期会议应当按照业主大会议事规则的规定召开，至少每两个月召开一次；经三分之一以上业主委员会委员提议，业主委员会应当召开临时会议。
定期会议和临时会议应当有过半数委员参加，委员不得委托他人参会。
业主委员会应当在会议召开五日前将会议议题告知物业所在地的居民委员会、村民委员会，并听取意见和建议。居民委员会、村民委员会可以根据情况派代表参加。
业主委员会确定的事项应当经过半数委员签字同意。会议结束后三日内，业主委员会应当将会议情况以及确定事项在物业管理区域内显著位置公示。
业主委员会主任、副主任无正当理由不召集业主委员会会议的，业主委员会其他委员或者业主可以请求物业所在地的居民委员会、村民委员会或者街道办事处、乡镇人民政府责令限期召集；逾期仍未召集的，由物业所在地的居民委员会、村民委员会或者街道办事处、乡镇人民政府组织召集，并重新推选业主委员会主任、副主任。
日数余量 · 「三日内」
-/
def check_f6387d871123_45 := remaining .day 3
theorem rule_f6387d871123_45 (used : Nat) :
    (∃ r : Int, check_f6387d871123_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f6387d871123_45 .day 2, check_f6387d871123_45 .day 3, check_f6387d871123_45 .day 4, check_f6387d871123_45 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第四十九条　业主委员会任期届满前六个月，应当书面报告街道办事处、乡镇人民政府。街道办事处、乡镇人民政府应当在收到书面报告之日起六十日内组建换届小组，并在业主委员会任期届满前，由换届小组组织召开业主大会会议选举产生新一届业主委员会。业主委员会未按规定提出申请的，街道办事处、乡镇人民政府应当督促其履行职责。
街道办事处、乡镇人民政府也可以应业主书面要求组建换届小组。
换届小组依照筹备组的人员构成组建。
日数余量 · 「六十日内」
-/
def check_f6387d871123_49 := remaining .day 60
theorem rule_f6387d871123_49 (used : Nat) :
    (∃ r : Int, check_f6387d871123_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f6387d871123_49 .day 59, check_f6387d871123_49 .day 60, check_f6387d871123_49 .day 61, check_f6387d871123_49 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第五十条　业主委员会的名称、委员、业主大会议事规则和管理规约发生变更的，业主委员会或者物业管理委员会应当在三十日内向街道办事处、乡镇人民政府办理变更备案手续。
因物业管理区域调整、房屋灭失等客观原因致使业主大会、业主委员会无法存续的，街道办事处、乡镇人民政府应当办理业主大会、业主委员会注销手续，并公告其印章作废。
日数余量 · 「三十日内」
-/
def check_f6387d871123_50 := remaining .day 30
theorem rule_f6387d871123_50 (used : Nat) :
    (∃ r : Int, check_f6387d871123_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f6387d871123_50 .day 29, check_f6387d871123_50 .day 30, check_f6387d871123_50 .day 31, check_f6387d871123_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第五十七条　物业管理委员会会议由主任或者由主任委托副主任召集和主持，三分之一以上委员提出召开物业管理委员会会议的，主任应当组织召开会议。
会议应当有过半数委员且过半数业主代表委员参加，业主代表委员不能委托代理人参加会议。
物业管理委员会按照本条例第五十六条确定的事项应当经过半数委员签字同意。会议结束后三日内，物业管理委员会应当将会议情况以及确定事项在物业管理区域内显著位置公示十个工作日。
日数余量 · 「三日内」
-/
def check_f6387d871123_57 := remaining .day 3
theorem rule_f6387d871123_57 (used : Nat) :
    (∃ r : Int, check_f6387d871123_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f6387d871123_57 .day 2, check_f6387d871123_57 .day 3, check_f6387d871123_57 .day 4, check_f6387d871123_57 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第五十九条　已成立业主大会、选举产生业主委员会，并按照本条例第四十三条规定备案的，或者因物业管理区域调整、房屋灭失等其他客观原因致使物业管理委员会无法存续的，街道办事处、乡镇人民政府应当在三十日内解散物业管理委员会，并在物业管理区域内显著位置公示。
日数余量 · 「三十日内」
-/
def check_f6387d871123_59 := remaining .day 30
theorem rule_f6387d871123_59 (used : Nat) :
    (∃ r : Int, check_f6387d871123_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f6387d871123_59 .day 29, check_f6387d871123_59 .day 30, check_f6387d871123_59 .day 31, check_f6387d871123_59 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第六十三条　业主委员会或者物业管理委员会应当代表业主与业主共同选聘的物业服务人签订书面合同，就物业服务内容和标准、费用、物业服务用房、合同期限、违约责任等内容进行约定。
业主与物业服务人对收费标准未能达成一致意见的，双方可以委托专业评估机构评估；双方对委托专业评估机构未能达成一致意见的，可以从区住房和城乡建设或者房屋主管部门确定的专业评估机构目录中随机选定。
物业服务合同签订或者变更之日起十五日内，物业服务人应当将物业服务合同报街道办事处、乡镇人民政府、区住房和城乡建设或者房屋主管部门备案。
市住房和城乡建设主管部门应当会同有关部门、协会制定物业服务合同示范文本，并向社会公布。
日数余量 · 「十五日内」
-/
def check_f6387d871123_63 := remaining .day 15
theorem rule_f6387d871123_63 (used : Nat) :
    (∃ r : Int, check_f6387d871123_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f6387d871123_63 .day 14, check_f6387d871123_63 .day 15, check_f6387d871123_63 .day 16, check_f6387d871123_63 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第六十六条　物业服务企业应当指派项目负责人。项目负责人应当在到岗之日起三日内到项目所在地的居民委员会、村民委员会报到，在居民委员会、村民委员会的监督、指导下参与社区治理工作。
日数余量 · 「三日内」
-/
def check_f6387d871123_66 := remaining .day 3
theorem rule_f6387d871123_66 (used : Nat) :
    (∃ r : Int, check_f6387d871123_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f6387d871123_66 .day 2, check_f6387d871123_66 .day 3, check_f6387d871123_66 .day 4, check_f6387d871123_66 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文
第四十九条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_04091771d681_49 := reached 20220201
theorem rule_04091771d681_49 (d : Nat) (h : check_04091771d681_49 d) (later : Nat) (le : d ≤ later) :
    check_04091771d681_49 later := reached_later h le
example : ¬ check_04091771d681_49 20220131 ∧ check_04091771d681_49 20220201 := by
  unfold check_04091771d681_49 reached
  decide

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文
第五十五条　本条例自2021年6月5日起施行。
施行日 · 「本条例自2021年6月5日起施行。」
-/
def check_3c0366df0d92_55 := reached 20210605
theorem rule_3c0366df0d92_55 (d : Nat) (h : check_3c0366df0d92_55 d) (later : Nat) (le : d ≤ later) :
    check_3c0366df0d92_55 later := reached_later h le
example : ¬ check_3c0366df0d92_55 20210604 ∧ check_3c0366df0d92_55 20210605 := by
  unfold check_3c0366df0d92_55 reached
  decide

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文
第二十条　违反本条例规定，有下列行为之一的，由卫生计生行政部门责令限期改正，给予警告，并可处以500元以上5000元以下的罚款：
（一）安排未经健康检查、未经饮用水卫生知识培训的人员直接从事供水、管水或者供水设施卫生维护工作的；
（二）发生饮用水污染的供水设施的管理责任单位和污染责任单位未按规定报告的；
（三）城镇公共供水设施的管理责任单位未配备水质检验人员和设备或者未按规定进行水质检验和报告的；
（四）未按规定建立饮用水卫生管理制度或者未按规定配备饮用水卫生管理人员的。
任一情形 · 「违反本条例规定，有下列行为之一的，由卫生计生行政部门责令限期改正，给予警告，并可处以500元以上5000元以下的罚款：」
-/
def check_9760137ced04_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9760137ced04_20 (x1 x2 x3 x4 : Bool) :
    check_9760137ced04_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9760137ced04_20, and_assoc]
example : (check_9760137ced04_20 false false false false, check_9760137ced04_20 false false false true, check_9760137ced04_20 true false false false) =
    (false, true, true) := by decide

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文
第二十一条　违反本条例规定，有下列行为之一的，由卫生计生行政部门责令限期改正，给予警告，并可处以5000元以上3万元以下的罚款：
（一）新建、扩建、改建供水设施的工程设计未经卫生计生行政部门审查，或者竣工未经卫生计生行政部门验收，擅自供水的；
（二）未按规定取得卫生许可证或者卫生许可证未按规定复验，从事供水或者清洗、消毒等卫生维护工作的；
（三）供水过程不符合卫生要求的或者供给禁止供给饮用的水的；
（四）造成饮用水污染的供水设施的管理责任单位、污染责任单位对卫生计生行政部门所采取的临时控制措施拒不执行的。
任一情形 · 「违反本条例规定，有下列行为之一的，由卫生计生行政部门责令限期改正，给予警告，并可处以5000元以上3万元以下的罚款：」
-/
def check_9760137ced04_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9760137ced04_21 (x1 x2 x3 x4 : Bool) :
    check_9760137ced04_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9760137ced04_21, and_assoc]
example : (check_9760137ced04_21 false false false false, check_9760137ced04_21 false false false true, check_9760137ced04_21 true false false false) =
    (false, true, true) := by decide

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文
第二十二条　违反本条例规定，造成饮用水污染的，由卫生计生行政部门处以1万元以上5万元以下的罚款，并可以暂扣或者吊销卫生许可证；情节严重的，由卫生计生行政部门处以5万元以上10万元以下的罚款，并吊销卫生许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_9760137ced04_22 := inBand 1000000 5000000
theorem rule_9760137ced04_22 (fen : Nat) :
    check_9760137ced04_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9760137ced04_22 999999, check_9760137ced04_22 1000000, check_9760137ced04_22 5000000, check_9760137ced04_22 5000001) =
    (false, true, true, false) := by decide

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文
第十条　勘查矿产资源，除依法由国务院有关行政主管部门审批登记、颁发勘查许可证的以外，由市地质矿产行政主管部门审批登记、颁发勘查许可证。
市地质矿产行政主管部门应当自颁发勘查许可证之日起10日内，通知勘查项目所在区的地质矿产行政主管部门。
日数余量 · 「自颁发勘查许可证之日起10日内」
-/
def check_d3a0e77d33e0_10 := remaining .day 10
theorem rule_d3a0e77d33e0_10 (used : Nat) :
    (∃ r : Int, check_d3a0e77d33e0_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d3a0e77d33e0_10 .day 9, check_d3a0e77d33e0_10 .day 10, check_d3a0e77d33e0_10 .day 11, check_d3a0e77d33e0_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文
第十七条　地质矿产行政主管部门应当自收到采矿许可证申请之日起40日内作出准予或者不准予登记的决定，并通知采矿权申请人。
准予登记的，采矿权申请人应当自收到通知之日起30日内到地质矿产行政主管部门，依法缴纳采矿权使用费和国家出资勘查所形成的采矿权价款，办理登记手续，领取采矿许可证。
日数余量 · 「自收到采矿许可证申请之日起40日内」
-/
def check_d3a0e77d33e0_17 := remaining .day 40
theorem rule_d3a0e77d33e0_17 (used : Nat) :
    (∃ r : Int, check_d3a0e77d33e0_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_d3a0e77d33e0_17 .day 39, check_d3a0e77d33e0_17 .day 40, check_d3a0e77d33e0_17 .day 41, check_d3a0e77d33e0_17 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文
第二十六条　依法由市地质矿产行政主管部门审批登记、颁发采矿许可证的矿山企业需要停办或者闭坑的，应当提出申请，并提交下列资料：
（一）矿产储量注销报告及储量管理部门的批准文件；
（二）停办或者闭坑前采掘工程进行情况及不安全隐患的说明；
（三）土地复垦及环境保护的情况；
（四）法律、法规、规章规定的其他资料。
市地质矿产行政主管部门自收到申请之日起30日内作出批准或者不予批准的决定。
日数余量 · 「自收到申请之日起30日内」
-/
def check_d3a0e77d33e0_26 := remaining .day 30
theorem rule_d3a0e77d33e0_26 (used : Nat) :
    (∃ r : Int, check_d3a0e77d33e0_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d3a0e77d33e0_26 .day 29, check_d3a0e77d33e0_26 .day 30, check_d3a0e77d33e0_26 .day 31, check_d3a0e77d33e0_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文
第三十二条　违反本条例规定，有下列行为之一的，由市或者区地质矿产行政主管部门予以处罚：
（一）未取得勘查许可证或者超越批准的勘查区块范围进行勘查活动的，责令停止违法行为，予以警告，可以并处10万元以下的罚款。
（二）未取得采矿许可证擅自采矿的，责令停止开采，没收违法开采的矿产品和违法所得，可以并处10万元以下的罚款。
（三）超越批准的矿区范围采矿的，责令退回本矿区范围内开采，没收越界开采的矿产品和违法所得，可以并处10万元以下的罚款；拒不退回本矿区范围内开采，造成矿产资源破坏的，由原发证机关吊销采矿许可证。
（四）伪造、冒用勘查许可证、采矿许可证的，没收违法所得，可以并处10万元以下的罚款。
（五）不按期缴纳应当依法缴纳的费用的，责令限期缴纳，并从滞纳之日起每日加收2‰的滞纳金；逾期仍不缴纳的，由原发证机关吊销勘查许可证、采矿许可证，并可以申请人民法院强制执行。
（六）破坏或者擅自移动矿区范围界桩或者地面标志的，责令限期恢复；情节严重的，处以3000元以上3万元以下的罚款。
（七）不按规定进行地质测量的，责令限期改正，逾期不改正的，责令停产整顿；情节严重的，由原发证机关吊销采矿许可证。
（八）拒绝接受监督检查，不如实报告并提供有关情况和资料的，责令限期改正；逾期不改正的，处以5000元以上5万元以下的罚款；情节严重的，由原发证机关吊销勘查许可证、采矿许可证。
违反本条例规定开采矿产资源，给他人生产、生活造成损失的，应当负责赔偿。
违反本条例规定，未取得采矿许可证擅自采矿或者超越批准的矿区范围采矿，拒不停止开采或者拒不退回本矿区范围内开采，造成矿产资源破坏的，依法对直接责任人员追究刑事责任。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_d3a0e77d33e0_32 := inBand 300000 3000000
theorem rule_d3a0e77d33e0_32 (fen : Nat) :
    check_d3a0e77d33e0_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d3a0e77d33e0_32 299999, check_d3a0e77d33e0_32 300000, check_d3a0e77d33e0_32 3000000, check_d3a0e77d33e0_32 3000001) =
    (false, true, true, false) := by decide

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文
第三十三条　违反本条例第八条规定，未经市地质矿产行政主管部门批准，擅自转让探矿权、采矿权的，由市地质矿产行政主管部门责令改正，没收违法所得，处以1万元以上10万元以下的罚款；情节严重的，由原发证机关吊销勘查许可证、采矿许可证。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_d3a0e77d33e0_33 := inBand 1000000 10000000
theorem rule_d3a0e77d33e0_33 (fen : Nat) :
    check_d3a0e77d33e0_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d3a0e77d33e0_33 999999, check_d3a0e77d33e0_33 1000000, check_d3a0e77d33e0_33 10000000, check_d3a0e77d33e0_33 10000001) =
    (false, true, true, false) := by decide

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文
第三十四条　违反本条例第二十条规定，采取破坏性开采方法开采矿产资源的，由市地质矿产行政主管部门处以1万元以上10万元以下的罚款，可以由原发证机关吊销采矿许可证；造成矿产资源严重破坏的，依法对直接责任人员追究刑事责任。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_d3a0e77d33e0_34 := inBand 1000000 10000000
theorem rule_d3a0e77d33e0_34 (fen : Nat) :
    check_d3a0e77d33e0_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d3a0e77d33e0_34 999999, check_d3a0e77d33e0_34 1000000, check_d3a0e77d33e0_34 10000000, check_d3a0e77d33e0_34 10000001) =
    (false, true, true, false) := by decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文
第三十一条　符合参加戒毒药物维持治疗条件的吸毒人员，由本人向戒毒药物维持治疗机构提出申请，戒毒药物维持治疗机构应当在接到申请人按照要求提交的申请材料之日起五个工作日内，书面告知申请人是否可以参加治疗，并将审核结果报送戒毒药物维持治疗机构所在地公安机关备案。
戒毒药物维持治疗机构应当与参加治疗的戒毒人员签订自愿治疗协议。戒毒药物维持治疗期间，戒毒人员应当遵守自愿治疗协议和治疗制度，自觉接受毒品检测和其他相关医学检测，不得干扰医疗机构正常的诊疗秩序。
工作日数余量 · 「五个工作日内」
-/
def check_ea0d759128f0_31 := remaining .workday 5
theorem rule_ea0d759128f0_31 (used : Nat) :
    (∃ r : Int, check_ea0d759128f0_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ea0d759128f0_31 .workday 4, check_ea0d759128f0_31 .workday 5, check_ea0d759128f0_31 .workday 6, check_ea0d759128f0_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文
第三十条　通过本市审定、认定的品种，有下列情形之一的，应当撤销审定、认定，并由原公告部门向社会公告：
（一）申请人提供的品种标准样品不真实；
（二）申请人利用伪造试验数据等欺骗手段通过审定、认定；
（三）种性严重退化或者失去生产利用价值；
（四）出现不可克服的严重缺陷。
任一情形 · 「通过本市审定、认定的品种，有下列情形之一的，应当撤销审定、认定，并由原公告部门向社会公告：」
-/
def check_ea7d5f1b9db0_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ea7d5f1b9db0_30 (x1 x2 x3 x4 : Bool) :
    check_ea7d5f1b9db0_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ea7d5f1b9db0_30, and_assoc]
example : (check_ea7d5f1b9db0_30 false false false false, check_ea7d5f1b9db0_30 false false false true, check_ea7d5f1b9db0_30 true false false false) =
    (false, true, true) := by decide

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文
第五十条　违反本条例的规定，医疗机构有下列行为之一的，由卫生行政部门责令改正，可以并处3000元以上3万元以下罚款；造成精神疾病患者人身损害、财产损失的，依法承担民事责任；构成犯罪的，依法追究相关责任人的刑事责任：
（一）安排不具备相应资格的医师进行精神疾病诊断、诊断复核、会诊及治疗，或者未及时进行诊断复核的；
（二）对经诊断复核未能确诊或者对诊断复核结论有异议，医疗机构未组织会诊的；
（三）擅自安排精神疾病患者参与医学教学、科研或者接受新药、新治疗方法临床试验的；
（四）泄露精神疾病患者隐私的；
（五）未经精神疾病患者本人或者其监护人、近亲属书面同意，对精神疾病患者进行录音、录像、摄影或者播放与该精神疾病患者有关的视听资料的。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_20a816d10e6c_50 := inBand 300000 3000000
theorem rule_20a816d10e6c_50 (fen : Nat) :
    check_20a816d10e6c_50 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_20a816d10e6c_50 299999, check_20a816d10e6c_50 300000, check_20a816d10e6c_50 3000000, check_20a816d10e6c_50 3000001) =
    (false, true, true, false) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文
第九条　本市建立统计调查对象基本情况调查制度。国家机关、企业事业单位和其他组织以及个体工商户等统计调查对象应当自设立之日起30个工作日内向市或者区、县人民政府统计机构报送基本情况统计资料。
市和区、县人民政府统计机构应当在政务服务场所为统计调查对象报送基本情况统计资料提供指导服务。
市和区、县人民政府应当加强政务服务场所建设，通过整合系统、优化流程等手段推进统一报送工作。
工作日数余量 · 「自设立之日起30个工作日内」
-/
def check_a87a2afb3323_9 := remaining .workday 30
theorem rule_a87a2afb3323_9 (used : Nat) :
    (∃ r : Int, check_a87a2afb3323_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_a87a2afb3323_9 .workday 29, check_a87a2afb3323_9 .workday 30, check_a87a2afb3323_9 .workday 31, check_a87a2afb3323_9 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文
第十三条　市或者区、县人民政府统计机构应当自受理申请之日起20个工作日内，对符合法定条件的，作出批准决定；对不符合法定条件的，不予批准并说明理由。
地方统计调查项目未经批准的，不得开展统计调查活动。
为应对突发事件等开展的应急地方统计调查项目，市和区、县人民政府统计机构应当按照国家有关法律法规的要求，予以受理和审批。
工作日数余量 · 「自受理申请之日起20个工作日内」
-/
def check_a87a2afb3323_13 := remaining .workday 20
theorem rule_a87a2afb3323_13 (used : Nat) :
    (∃ r : Int, check_a87a2afb3323_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_a87a2afb3323_13 .workday 19, check_a87a2afb3323_13 .workday 20, check_a87a2afb3323_13 .workday 21, check_a87a2afb3323_13 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文
第十四条　市和区、县人民政府统计机构应当自批准之日起10个工作日内，向社会公布地方统计调查项目的名称、组织实施机关和统计调查制度等相关信息。
地方统计调查项目组织实施机关应当通过公告等方式向统计调查对象告知统计调查制度。
地方统计调查项目可以采取购买服务的方式实施。
工作日数余量 · 「自批准之日起10个工作日内」
-/
def check_a87a2afb3323_14 := remaining .workday 10
theorem rule_a87a2afb3323_14 (used : Nat) :
    (∃ r : Int, check_a87a2afb3323_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a87a2afb3323_14 .workday 9, check_a87a2afb3323_14 .workday 10, check_a87a2afb3323_14 .workday 11, check_a87a2afb3323_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文
第三十五条　国家机关、企业事业单位和其他组织以及个体工商户等统计调查对象有下列行为之一的，由市或者区、县人民政府统计机构按照有关法律法规规定给予处罚：
（一）拒绝、阻碍统计调查或者统计检查的；
（二）拒绝、阻碍统计调查人员或者统计检查人员进入办公场所执行统计调查或者统计检查任务的；
（三）拒绝、阻碍统计调查人员或者统计检查人员调取相关资料、记录、复制、录音、录像的。
任一情形 · 「国家机关、企业事业单位和其他组织以及个体工商户等统计调查对象有下列行为之一的，由市或者区、县人民政府统计机构按照有关法律法规规定给予处罚：」
-/
def check_a87a2afb3323_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a87a2afb3323_35 (x1 x2 x3 : Bool) :
    check_a87a2afb3323_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a87a2afb3323_35, and_assoc]
example : (check_a87a2afb3323_35 false false false, check_a87a2afb3323_35 false false true, check_a87a2afb3323_35 true false false) =
    (false, true, true) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文
第三十六条　统计调查对象有下列行为之一的，由市或者区、县人民政府统计机构向社会公示：
（一）拒绝、阻碍统计调查或者统计检查的；
（二）拒绝提供统计资料或者经催报后仍未提供统计资料的；
（三）提供不真实、不准确、不完整统计资料的；
（四）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的；
（五）利用虚假统计资料骗取荣誉称号、物质利益的；
（六）国家规定的其他应当公示的统计违法行为。
任一情形 · 「统计调查对象有下列行为之一的，由市或者区、县人民政府统计机构向社会公示：」
-/
def check_a87a2afb3323_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a87a2afb3323_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a87a2afb3323_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a87a2afb3323_36, and_assoc]
example : (check_a87a2afb3323_36 false false false false false false, check_a87a2afb3323_36 false false false false false true, check_a87a2afb3323_36 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文
第四十四条　因抢险救灾和处理突发事件等紧急情况需要，可以对树木进行修剪或者砍伐。组织紧急情况处理的单位应当在处理结束之日起10日内，将有关处理情况报告所在区园林绿化部门。
因抢险救灾和处理突发事件等紧急情况修剪或者砍伐树木，造成公民、法人和其他组织财产损失的，按照国家有关规定给予补偿。
日数余量 · 「10日内」
-/
def check_0073d439641f_44 := remaining .day 10
theorem rule_0073d439641f_44 (used : Nat) :
    (∃ r : Int, check_0073d439641f_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0073d439641f_44 .day 9, check_0073d439641f_44 .day 10, check_0073d439641f_44 .day 11, check_0073d439641f_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文
第五十条　禁止下列损害绿化的行为：
（一）在树木旁或者绿地内倾倒、排放污水、垃圾、渣土及其他废弃物；
（二）损毁树木、花草及绿化设施；
（三）在树木或者绿化设施上悬挂广告牌或者其他物品；
（四）在绿地内取土、搭建构筑物；
（五）在绿地内用火、烧烤；
（六）违反国家和本市有关规定截除树木主干、去除树冠；
（七）其他损害绿化成果及绿化设施的行为。
禁止行为 · 「禁止下列损害绿化的行为：」
-/
def check_0073d439641f_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0073d439641f_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0073d439641f_50 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0073d439641f_50, and_assoc]
example : (check_0073d439641f_50 false false false false false false false, check_0073d439641f_50 false false false false false false true, check_0073d439641f_50 true false false false false false false) =
    (false, true, true) := by decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文
第五十六条　规划自然资源部门对建设项目作出规划许可前，应当就建设工程设计方案中有关绿化用地的内容征求园林绿化部门的意见。园林绿化部门应当在7个工作日内反馈意见。
工作日数余量 · 「7个工作日内」
-/
def check_0073d439641f_56 := remaining .workday 7
theorem rule_0073d439641f_56 (used : Nat) :
    (∃ r : Int, check_0073d439641f_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_0073d439641f_56 .workday 6, check_0073d439641f_56 .workday 7, check_0073d439641f_56 .workday 8, check_0073d439641f_56 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文
第四十八条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_ef82b6b0f7fb_48 := reached 20250401
theorem rule_ef82b6b0f7fb_48 (d : Nat) (h : check_ef82b6b0f7fb_48 d) (later : Nat) (le : d ≤ later) :
    check_ef82b6b0f7fb_48 later := reached_later h le
example : ¬ check_ef82b6b0f7fb_48 20250331 ∧ check_ef82b6b0f7fb_48 20250401 := by
  unfold check_ef82b6b0f7fb_48 reached
  decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文
第十九条　地下工程建设、矿产资源开采疏干排水的，应当依照取水管理、地下水管理有关法律法规办理取水许可。疏干排水应当优先利用，无法利用的应当达标排放。
为保障地下工程施工安全和生产安全必须进行临时应急取（排）水的，不需要申请取水许可。取（排）水单位和个人应当于临时应急取（排）水结束后五个工作日内，向水务部门备案。
工作日数余量 · 「五个工作日内」
-/
def check_a06122e15e49_19 := remaining .workday 5
theorem rule_a06122e15e49_19 (used : Nat) :
    (∃ r : Int, check_a06122e15e49_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a06122e15e49_19 .workday 4, check_a06122e15e49_19 .workday 5, check_a06122e15e49_19 .workday 6, check_a06122e15e49_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文
第七十一条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_a06122e15e49_71 := reached 20230301
theorem rule_a06122e15e49_71 (d : Nat) (h : check_a06122e15e49_71 d) (later : Nat) (le : d ≤ later) :
    check_a06122e15e49_71 later := reached_later h le
example : ¬ check_a06122e15e49_71 20230228 ∧ check_a06122e15e49_71 20230301 := by
  unfold check_a06122e15e49_71 reached
  decide

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文
第五十条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_bb64a57ec8c1_50 := reached 20200101
theorem rule_bb64a57ec8c1_50 (d : Nat) (h : check_bb64a57ec8c1_50 d) (later : Nat) (le : d ≤ later) :
    check_bb64a57ec8c1_50 later := reached_later h le
example : ¬ check_bb64a57ec8c1_50 20191231 ∧ check_bb64a57ec8c1_50 20200101 := by
  unfold check_bb64a57ec8c1_50 reached
  decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文
第十四条　试运营期满1年，运营单位应当在60日内向市交通行政主管部门申请正式运营综合评审。未申请综合评审或者综合评审不符合正式运营条件的，不得投入正式运营，由市交通行政主管部门责令责任单位限期整改并报市人民政府备案；经综合评审符合正式运营条件的，转入正式运营。
本条例实施前已经投入试运营的轨道交通线路，应当按照本条例的规定依法办理正式运营手续。
日数余量 · 「60日内」
-/
def check_74c873796ae2_14 := remaining .day 60
theorem rule_74c873796ae2_14 (used : Nat) :
    (∃ r : Int, check_74c873796ae2_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_74c873796ae2_14 .day 59, check_74c873796ae2_14 .day 60, check_74c873796ae2_14 .day 61, check_74c873796ae2_14 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文
第二十七条　禁止下列危害轨道交通设备设施安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、护栏护网等设施；
（二）损坏车辆或者干扰车辆正常运行；
（三）损坏或者干扰机电设备、电缆、通信信号系统、自动售检票系统、视频监控设备等；
（四）擅自在高架桥梁上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（五）损坏、移动、遮盖安全标志；
（六）其他危害轨道交通设备设施安全的行为。
禁止行为 · 「禁止下列危害轨道交通设备设施安全的行为：」
-/
def check_74c873796ae2_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_74c873796ae2_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_74c873796ae2_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_74c873796ae2_27, and_assoc]
example : (check_74c873796ae2_27 false false false false false false, check_74c873796ae2_27 false false false false false true, check_74c873796ae2_27 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文
第五十七条　违反本条例的规定，道路运输经营者有下列情形之一的，由道路运输管理机构责令改正，并可处二百元的罚款：
（一）客运车辆在运营中未保持车内通道的畅通，或者未采取必要措施保证随车运输行李的平稳和固定的；
（二）客运、货运车辆未按照规定携带车辆营运证件的；
（三）专业人员在运营中未携带专业资格证件的；
（四）未按照规定报送相关信息的。
任一情形 · 「违反本条例的规定，道路运输经营者有下列情形之一的，由道路运输管理机构责令改正，并可处二百元的罚款：」
-/
def check_80728dd05c7f_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_80728dd05c7f_57 (x1 x2 x3 x4 : Bool) :
    check_80728dd05c7f_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_80728dd05c7f_57, and_assoc]
example : (check_80728dd05c7f_57 false false false false, check_80728dd05c7f_57 false false false true, check_80728dd05c7f_57 true false false false) =
    (false, true, true) := by decide

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文
第三十八条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_d89de885c8e2_38 := reached 20260301
theorem rule_d89de885c8e2_38 (d : Nat) (h : check_d89de885c8e2_38 d) (later : Nat) (le : d ≤ later) :
    check_d89de885c8e2_38 later := reached_later h le
example : ¬ check_d89de885c8e2_38 20260228 ∧ check_d89de885c8e2_38 20260301 := by
  unfold check_d89de885c8e2_38 reached
  decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第三十二条　集体协商双方的任何一方均可就签订集体合同相关事宜，以书面形式向对方提出集体协商要求。
一方提出集体协商要求，另一方应当在收到集体协商要求之日起二十日内给以书面答复，无正当理由不得拒绝或者拖延集体协商；一方就劳动报酬、劳动条件、裁减人员等事项要求集体协商的，另一方不得拒绝或者拖延。
日数余量 · 「二十日内」
-/
def check_6c4a53bd9021_32 := remaining .day 20
theorem rule_6c4a53bd9021_32 (used : Nat) :
    (∃ r : Int, check_6c4a53bd9021_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6c4a53bd9021_32 .day 19, check_6c4a53bd9021_32 .day 20, check_6c4a53bd9021_32 .day 21, check_6c4a53bd9021_32 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第三十九条　集体合同草案经职工代表大会、职工大会或者职工代表会议审议通过后，由集体协商双方的首席代表签字，并自双方签字之日起十日内，由用人单位向所在地的区、县劳动保障行政部门备案。自备案之日起十五日内劳动保障行政部门未提出异议的，集体合同即行生效。
日数余量 · 「自双方签字之日起十日内」
-/
def check_6c4a53bd9021_39 := remaining .day 10
theorem rule_6c4a53bd9021_39 (used : Nat) :
    (∃ r : Int, check_6c4a53bd9021_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6c4a53bd9021_39 .day 9, check_6c4a53bd9021_39 .day 10, check_6c4a53bd9021_39 .day 11, check_6c4a53bd9021_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第四十四条　有下列情形之一的，集体合同终止：
（一）用人单位依法破产、解散的；
（二）集体合同期满或者双方约定的终止条件出现的；
（三）集体合同期满后，一方不同意续订集体合同的。
任一情形 · 「有下列情形之一的，集体合同终止：」
-/
def check_6c4a53bd9021_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6c4a53bd9021_44 (x1 x2 x3 : Bool) :
    check_6c4a53bd9021_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6c4a53bd9021_44, and_assoc]
example : (check_6c4a53bd9021_44 false false false, check_6c4a53bd9021_44 false false true, check_6c4a53bd9021_44 true false false) =
    (false, true, true) := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第四十八条　集体合同双方依法解除、终止集体合同，应当自解除、终止集体合同之日起十日内报送用人单位所在地的区、县劳动保障行政部门备案。
日数余量 · 「自解除、终止集体合同之日起十日内」
-/
def check_6c4a53bd9021_48 := remaining .day 10
theorem rule_6c4a53bd9021_48 (used : Nat) :
    (∃ r : Int, check_6c4a53bd9021_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6c4a53bd9021_48 .day 9, check_6c4a53bd9021_48 .day 10, check_6c4a53bd9021_48 .day 11, check_6c4a53bd9021_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第五十条　劳动保障行政部门自受理协调处理集体协商争议申请之日起三十日内应当结束协调处理工作。遇有特殊情况，可以适当延长协调期限，但延长期限不得超过十五日。
日数余量 · 「自受理协调处理集体协商争议申请之日起三十日内」
-/
def check_6c4a53bd9021_50 := remaining .day 30
theorem rule_6c4a53bd9021_50 (used : Nat) :
    (∃ r : Int, check_6c4a53bd9021_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6c4a53bd9021_50 .day 29, check_6c4a53bd9021_50 .day 30, check_6c4a53bd9021_50 .day 31, check_6c4a53bd9021_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十三条　单位或者个人有下列行为的，公安机关交通管理部门可以先予扣留非机动车，并通知驾驶人及时接受处理：
（一）违反本条例第十四条、第二十一条规定，驾驶未登记的非机动车、禁止上路的非机动车上道路行驶的，对驾驶人处警告或者二十元以上五十元以下罚款，并责令补办相关登记手续；
（二）违反本条例第二十三条第一款第一项规定，已经登记的非机动车未按照规定悬挂号牌或者遮挡、污损、破坏号牌的，责令改正，对驾驶人处警告或者二十元以上五十元以下罚款；
（三）违反本条例第二十三条第一款第二项、第二款规定，伪造、变造、买卖或者使用伪造、变造以及其他车辆行驶证、号牌的，责令改正，对行驶证、号牌予以收缴，处一千元罚款；
（四）违反本条例第二十六条第三款规定，驾驶拼装或者违法改装、加装的电动自行车上道路行驶的，责令改正，对驾驶人处二百元以上一千元以下罚款；情节严重的，对车辆予以收缴。
驾驶人接受处理后，公安机关交通管理部门应当立即发还车辆，但依据前款第四项规定予以收缴的除外。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3b6d4c5db074_43 := inBand 20000 100000
theorem rule_3b6d4c5db074_43 (fen : Nat) :
    check_3b6d4c5db074_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3b6d4c5db074_43 19999, check_3b6d4c5db074_43 20000, check_3b6d4c5db074_43 100000, check_3b6d4c5db074_43 100001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十四条　以欺骗、贿赂等不正当手段取得非机动车登记的，由公安机关交通管理部门依法撤销登记，收回行驶证、号牌，并处二百元罚款。
已注册登记的非机动车登记信息发生改变或者所有权转让，未按照规定在三十日内办理变更、转让登记的，由公安机关交通管理部门责令限期改正；逾期未改正的，处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_3b6d4c5db074_44 := inBand 2000 5000
theorem rule_3b6d4c5db074_44 (fen : Nat) :
    check_3b6d4c5db074_44 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_3b6d4c5db074_44 1999, check_3b6d4c5db074_44 2000, check_3b6d4c5db074_44 5000, check_3b6d4c5db074_44 5001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十五条　违反本条例第二十二条第一款、第二十四条有关道路通行规定的，由公安机关交通管理部门责令改正，处警告或者十元以上五十元以下罚款。
违反第二十二条第二款规定，未经批准，组织参与占用道路开展竞技性、规模性骑行活动的，公安机关交通管理部门可以责令组织者、参与者停止违法行为，对组织者处警告或者一千元罚款，对参与者处警告或者五十元罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_3b6d4c5db074_45 := inBand 1000 5000
theorem rule_3b6d4c5db074_45 (fen : Nat) :
    check_3b6d4c5db074_45 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_3b6d4c5db074_45 999, check_3b6d4c5db074_45 1000, check_3b6d4c5db074_45 5000, check_3b6d4c5db074_45 5001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十六条　违反本条例第二十六条第一款第二项、第三项和第二款规定，从事经营性改装、加装电动自行车，销售违法改装、加装电动自行车的，由市场监督管理部门责令改正，有违法所得的，没收违法所得，并处五千元以上五万元以下罚款；情节严重的，可以处五万元以上十万元以下罚款，并责令停业整顿。
违反本条例第二十六条第一款第四项、第五项规定，从事经营性改装、加装电动自行车的，由市场监督管理部门责令改正，有违法所得的，没收违法所得，并处五百元以上五千元以下罚款；情节严重的，可以处五千元以上五万元以下罚款，并责令停业整顿。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3b6d4c5db074_46 := inBand 5000000 10000000
theorem rule_3b6d4c5db074_46 (fen : Nat) :
    check_3b6d4c5db074_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3b6d4c5db074_46 4999999, check_3b6d4c5db074_46 5000000, check_3b6d4c5db074_46 10000000, check_3b6d4c5db074_46 10000001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十七条　违反本条例第二十七条第一款有关步行绿道、滨水步道通行规定的，由园林绿化、城市管理综合行政执法部门或者街道办事处、乡镇人民政府按照职责分工责令改正，处警告或者五元以上五十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_3b6d4c5db074_47 := inBand 500 5000
theorem rule_3b6d4c5db074_47 (fen : Nat) :
    check_3b6d4c5db074_47 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_3b6d4c5db074_47 499, check_3b6d4c5db074_47 500, check_3b6d4c5db074_47 5000, check_3b6d4c5db074_47 5001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十八条　违反本条例第三十条第六款规定，侵占、擅自停止使用非机动车停车设施或者将其挪作他用的，由城市管理综合行政执法部门责令改正，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3b6d4c5db074_48 := inBand 50000 100000
theorem rule_3b6d4c5db074_48 (fen : Nat) :
    check_3b6d4c5db074_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3b6d4c5db074_48 49999, check_3b6d4c5db074_48 50000, check_3b6d4c5db074_48 100000, check_3b6d4c5db074_48 100001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第四十九条　非机动车停车场产权单位或者管理、使用单位违反本条例第三十二条第一款、第二款规定的，由城市管理综合行政执法部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3b6d4c5db074_49 := inBand 100000 500000
theorem rule_3b6d4c5db074_49 (fen : Nat) :
    check_3b6d4c5db074_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3b6d4c5db074_49 99999, check_3b6d4c5db074_49 100000, check_3b6d4c5db074_49 500000, check_3b6d4c5db074_49 500001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第五十条　非机动车驾驶人违反本条例第三十三条第二款规定，在禁停区域停放非机动车的，由公安机关交通管理部门责令改正，处警告或者二十元以上五十元以下罚款；违法行为人拒绝接受罚款处罚的，公安机关交通管理部门可以扣留车辆。
互联网租赁自行车停放影响行人和车辆正常通行的，公安机关交通管理部门应当告知互联网租赁自行车经营者及时采取措施规范停放；情节严重，且不及时采取措施的，公安机关交通管理部门可以立即实施代履行，将违法停放的自行车搬离现场，并对经营者处一万元以上三万元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_3b6d4c5db074_50 := inBand 2000 5000
theorem rule_3b6d4c5db074_50 (fen : Nat) :
    check_3b6d4c5db074_50 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_3b6d4c5db074_50 1999, check_3b6d4c5db074_50 2000, check_3b6d4c5db074_50 5000, check_3b6d4c5db074_50 5001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第五十一条　互联网租赁自行车经营者违反本条例第三十九条第一项、第二项规定，未按照市交通部门的要求备案、投放车辆或者将相关信息接入互联网租赁自行车行业监管和服务平台的，市交通部门可以约谈企业相关负责人，责令限期改正；逾期未改正的，予以通报批评，处一万元以上五万元以下罚款；情节严重的，限制车辆投放，处五万元以上十万元以下罚款。
违反本条例第三十九条第三项至第七项规定的，交通部门可以约谈企业相关负责人，责令限期改正；逾期未改正的，予以通报批评，处两千元以上一万元以下罚款；情节严重的，限制车辆投放，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3b6d4c5db074_51 := inBand 5000000 10000000
theorem rule_3b6d4c5db074_51 (fen : Nat) :
    check_3b6d4c5db074_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3b6d4c5db074_51 4999999, check_3b6d4c5db074_51 5000000, check_3b6d4c5db074_51 10000000, check_3b6d4c5db074_51 10000001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第五十二条　违反本条例第四十一条第一款规定，利用非机动车开展快递、外卖等服务活动的快递经营者、电子商务平台经营者和其他相关经营者未履行相应职责的，邮政管理、市场监督管理等部门，以及公安机关交通管理部门可以约谈企业相关负责人，责令限期改正，处十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_3b6d4c5db074_52 := inBand 10000000 20000000
theorem rule_3b6d4c5db074_52 (fen : Nat) :
    check_3b6d4c5db074_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_3b6d4c5db074_52 9999999, check_3b6d4c5db074_52 10000000, check_3b6d4c5db074_52 20000000, check_3b6d4c5db074_52 20000001) =
    (false, true, true, false) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文
第五十五条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_3b6d4c5db074_55 := reached 20260501
theorem rule_3b6d4c5db074_55 (d : Nat) (h : check_3b6d4c5db074_55 d) (later : Nat) (le : d ≤ later) :
    check_3b6d4c5db074_55 later := reached_later h le
example : ¬ check_3b6d4c5db074_55 20260430 ∧ check_3b6d4c5db074_55 20260501 := by
  unfold check_3b6d4c5db074_55 reached
  decide

end LocalLaw.Supplement
