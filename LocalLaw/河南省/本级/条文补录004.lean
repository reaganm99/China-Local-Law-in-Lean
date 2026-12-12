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

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文
第六十二条　县级以上人民政府地震工作主管部门以及其他依照本条例规定行使监督管理职权的部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）对不符合抗震设防要求的建设工程给予批准、核准或者备案的；
（二）发现违法行为或者接到对违法行为的举报不予查处的；
（三）其他违反本条例的行为。
任一情形 · 「县级以上人民政府地震工作主管部门以及其他依照本条例规定行使监督管理职权的部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_8ce0bf711ffe_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8ce0bf711ffe_62 (x1 x2 x3 : Bool) :
    check_8ce0bf711ffe_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8ce0bf711ffe_62, and_assoc]
example : (check_8ce0bf711ffe_62 false false false, check_8ce0bf711ffe_62 false false true, check_8ce0bf711ffe_62 true false false) =
    (false, true, true) := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文
第六十四条　违反本条例规定，地震安全性评价单位有下列行为之一的，由省人民政府地震工作主管部门责令限期改正，处一万元以上五万元以下罚款，并没收违法所得；情节严重的，依据有关规定吊销资质证书。给建设单位造成损失的，依法承担赔偿责任。
（一）超越资质许可的范围从事地震安全性评价活动的；
（二）以其他地震安全性评价单位的名义从事地震安全性评价活动的；
（三）允许其他地震安全性评价单位以本单位的名义从事地震安全性评价活动的；
（四）未按照规定将地震安全性评价报告提交审定的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8ce0bf711ffe_64 := inBand 1000000 5000000
theorem rule_8ce0bf711ffe_64 (fen : Nat) :
    check_8ce0bf711ffe_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8ce0bf711ffe_64 999999, check_8ce0bf711ffe_64 1000000, check_8ce0bf711ffe_64 5000000, check_8ce0bf711ffe_64 5000001) =
    (false, true, true, false) := by decide

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文
第三十二条　违反本条例规定，有责任主体的废弃露天矿山生态修复责任人未编制露天矿山生态修复实施方案的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处五万元以上三十万元以下的罚款。
露天矿山企业、其他生态修复责任主体未按照矿产资源开采与生态修复方案或者露天矿山生态修复总体方案、露天矿山生态修复实施方案进行生态修复的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处生态修复费用二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def check_b8bf1e4c36dc_32 := inBand 5000000 30000000
theorem rule_b8bf1e4c36dc_32 (fen : Nat) :
    check_b8bf1e4c36dc_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_b8bf1e4c36dc_32 4999999, check_b8bf1e4c36dc_32 5000000, check_b8bf1e4c36dc_32 30000000, check_b8bf1e4c36dc_32 30000001) =
    (false, true, true, false) := by decide

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文
第三十五条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_b8bf1e4c36dc_35 := reached 20230701
theorem rule_b8bf1e4c36dc_35 (d : Nat) (h : check_b8bf1e4c36dc_35 d) (later : Nat) (le : d ≤ later) :
    check_b8bf1e4c36dc_35 later := reached_later h le
example : ¬ check_b8bf1e4c36dc_35 20230630 ∧ check_b8bf1e4c36dc_35 20230701 := by
  unfold check_b8bf1e4c36dc_35 reached
  decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文
第十四条　县级以上人民政府文化主管部门和其他有关部门对在调查中取得的非物质文化遗产实物和资料，应当妥善保存，防止损毁、流失。其他有关部门取得的实物图片、资料复制件及电子档案，应当在调查结束后三十日内汇交给本级人民政府文化主管部门。
日数余量 · 「三十日内」
-/
def check_29e69fa4323d_14 := remaining .day 30
theorem rule_29e69fa4323d_14 (used : Nat) :
    (∃ r : Int, check_29e69fa4323d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_29e69fa4323d_14 .day 29, check_29e69fa4323d_14 .day 30, check_29e69fa4323d_14 .day 31, check_29e69fa4323d_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文
第十五条　中华人民共和国境外的组织或者个人在本省进行非物质文化遗产调查，应当向省人民政府文化主管部门提出申请，省人民政府文化主管部门应当自受理申请后十五日内作出是否批准的书面决定，不予批准的，应当向申请人说明理由。获得批准的申请人应当将批准文件送交调查所在地县级人民政府文化主管部门后方可开展调查活动，调查结束后应当向省人民政府文化主管部门提交调查报告和调查中取得的实物图片、资料复制件。
境外组织在本省进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。
日数余量 · 「十五日内」
-/
def check_29e69fa4323d_15 := remaining .day 15
theorem rule_29e69fa4323d_15 (used : Nat) :
    (∃ r : Int, check_29e69fa4323d_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_29e69fa4323d_15 .day 14, check_29e69fa4323d_15 .day 15, check_29e69fa4323d_15 .day 16, check_29e69fa4323d_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文
第二十八条　县级以上人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定代表性传承人。
非物质文化遗产代表性项目的代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产；
（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
（三）积极开展传承活动，培养传承人。
全部条件 · 「非物质文化遗产代表性项目的代表性传承人应当符合下列条件：」
-/
def check_29e69fa4323d_28 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_29e69fa4323d_28 (x1 x2 x3 : Bool) :
    check_29e69fa4323d_28 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_29e69fa4323d_28, and_assoc]
example : (check_29e69fa4323d_28 true true true, check_29e69fa4323d_28 true true false, check_29e69fa4323d_28 false true true) =
    (true, false, false) := by decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文
第四十五条　县级以上人民政府文化主管部门和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）截留、挪用、挤占非物质文化遗产保护、保存经费的；
（二）进行非物质文化遗产调查时侵犯被调查对象风俗习惯，造成严重后果的；
（三）非法占有、损毁非物质文化遗产的资料、实物的；
（四）未按照本条例规定审批境外组织或者个人在本省进行非物质文化遗产调查的；
（五）未按照本条例的规定认定非物质文化遗产代表性项目或者代表性传承人的；
（六）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「县级以上人民政府文化主管部门和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_29e69fa4323d_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_29e69fa4323d_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_29e69fa4323d_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_29e69fa4323d_45, and_assoc]
example : (check_29e69fa4323d_45 false false false false false false, check_29e69fa4323d_45 false false false false false true, check_29e69fa4323d_45 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文
第十八条　在革命文物保护单位保护范围内禁止下列行为：
（一）刻划、涂污、损坏革命文物本体及其附属设施；
（二）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（三）在革命文物所依存的建筑物、构筑物上设置商业广告及设施；
（四）安装影响革命文物安全的设施设备；
（五）排放污染物，倾倒、焚烧垃圾或者其他废弃物；
（六）从事有损革命文物纪念环境和纪念氛围的活动；
（七）其他可能影响革命文物保护单位安全及其环境的行为。
禁止行为 · 「在革命文物保护单位保护范围内禁止下列行为：」
-/
def check_79fafb9e3bc0_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_79fafb9e3bc0_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_79fafb9e3bc0_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_79fafb9e3bc0_18, and_assoc]
example : (check_79fafb9e3bc0_18 false false false false false false false, check_79fafb9e3bc0_18 false false false false false false true, check_79fafb9e3bc0_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文
第四十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_79fafb9e3bc0_44 := reached 20240101
theorem rule_79fafb9e3bc0_44 (d : Nat) (h : check_79fafb9e3bc0_44 d) (later : Nat) (le : d ≤ later) :
    check_79fafb9e3bc0_44 later := reached_later h le
example : ¬ check_79fafb9e3bc0_44 20231231 ∧ check_79fafb9e3bc0_44 20240101 := by
  unfold check_79fafb9e3bc0_44 reached
  decide

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文
第五十六条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_55b46a71c163_56 := reached 20211001
theorem rule_55b46a71c163_56 (d : Nat) (h : check_55b46a71c163_56 d) (later : Nat) (le : d ≤ later) :
    check_55b46a71c163_56 later := reached_later h le
example : ¬ check_55b46a71c163_56 20210930 ∧ check_55b46a71c163_56 20211001 := by
  unfold check_55b46a71c163_56 reached
  decide

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文
第八条　县级以上人民代表大会及其常务委员会应当加强对支出预算和政策的全口径审查和全过程监督；着重对支出预算的总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、政府债务等开展审查监督。
县级以上人民政府出台事关本行政区域内经济社会发展全局、涉及群众切身利益的重大财政政策前，应当向本级人民代表大会常务委员会报告。
县级以上人民政府财政部门制定的财政政策文件应当在印发后十五日内报送本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构。
日数余量 · 「十五日内」
-/
def check_cf2a0aa1c7dd_8 := remaining .day 15
theorem rule_cf2a0aa1c7dd_8 (used : Nat) :
    (∃ r : Int, check_cf2a0aa1c7dd_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cf2a0aa1c7dd_8 .day 14, check_cf2a0aa1c7dd_8 .day 15, check_cf2a0aa1c7dd_8 .day 16, check_cf2a0aa1c7dd_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第十九条　小作坊实行登记管理。开办小作坊，应当具备下列条件：
（一）有与生产加工的食品品种、数量相适应的固定场所；
（二）有与生产加工的食品品种、数量相适应的生产设备和设施，以及处理废弃物的卫生防护设施；
（三）有保证食品安全的人员和制度。
全部条件 · 「开办小作坊，应当具备下列条件：」
-/
def check_a3d89c95c867_19 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_a3d89c95c867_19 (x1 x2 x3 : Bool) :
    check_a3d89c95c867_19 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_a3d89c95c867_19, and_assoc]
example : (check_a3d89c95c867_19 true true true, check_a3d89c95c867_19 true true false, check_a3d89c95c867_19 false true true) =
    (true, false, false) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第二十六条　小经营店实行登记管理。开办小经营店，应当具备下列条件：
（一）有与经营的食品品种、数量相适应的固定场所；
（二）有与经营的食品品种、数量相适应的设备和设施，以及处理废弃物的卫生防护设施；
（三）有保证食品安全的人员和制度。
全部条件 · 「开办小经营店，应当具备下列条件：」
-/
def check_a3d89c95c867_26 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_a3d89c95c867_26 (x1 x2 x3 : Bool) :
    check_a3d89c95c867_26 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_a3d89c95c867_26, and_assoc]
example : (check_a3d89c95c867_26 true true true, check_a3d89c95c867_26 true true false, check_a3d89c95c867_26 false true true) =
    (true, false, false) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第三十一条　小摊点实行备案管理。从事小摊点经营活动，应当持本人身份证明、从业人员健康证明和拟从事的项目说明，向所在地县级人民政府食品药品监督管理部门备案。
县级人民政府食品药品监督管理部门应当在五个工作日内根据备案信息制作并发放小摊点备案卡，并将小摊点备案信息通报所在地乡镇人民政府、街道办事处。
备案卡应当载明小摊点经营者姓名、经营品种、经营区域、经营时段等信息。
办理备案不得收取任何费用。
工作日数余量 · 「五个工作日内」
-/
def check_a3d89c95c867_31 := remaining .workday 5
theorem rule_a3d89c95c867_31 (used : Nat) :
    (∃ r : Int, check_a3d89c95c867_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a3d89c95c867_31 .workday 4, check_a3d89c95c867_31 .workday 5, check_a3d89c95c867_31 .workday 6, check_a3d89c95c867_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第四十二条　县级以上人民政府食品药品监督管理、质量监督等部门应当公布本部门的单位地址、举报电话和电子邮箱地址等通讯方式，接受咨询、投诉、举报。对属于本部门职责范围的咨询、投诉、举报，应当受理，并及时进行核实、处理、答复。对不属于本部门职责范围的，应当在三个工作日内告知当事人，并移送有权处理的部门处理。有权处理的部门应当及时受理和处理，不得推诿。
公民、法人或者其他组织发现小作坊、小经营店和小摊点有违法生产经营行为时，有权向有关部门投诉、举报，有关部门应当及时处理，并对举报人的信息予以保密。
工作日数余量 · 「三个工作日内」
-/
def check_a3d89c95c867_42 := remaining .workday 3
theorem rule_a3d89c95c867_42 (used : Nat) :
    (∃ r : Int, check_a3d89c95c867_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a3d89c95c867_42 .workday 2, check_a3d89c95c867_42 .workday 3, check_a3d89c95c867_42 .workday 4, check_a3d89c95c867_42 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第四十四条　违反本条例规定，小作坊和小经营店有下列行为之一，由县级人民政府食品药品监督管理部门没收违法所得，没收不符合食品安全标准和要求的食品和食品原料，处一万元以上十万元以下罚款；情节严重的，责令停产停业：
（一）生产经营禁止生产经营的食品的；
（二）使用禁止使用的原料生产加工食品的；
（三）违反国家标准使用食品添加剂、使用超过保质期的食品添加剂，或者添加食品添加剂以外的化学物质和其他可能危害人体健康的物质的；
（四）生产经营腐败变质、油脂酸败、霉变生虫、掺假掺杂、超过保质期或者被包装材料、容器、运输工具等污染的食品的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a3d89c95c867_44 := inBand 1000000 10000000
theorem rule_a3d89c95c867_44 (fen : Nat) :
    check_a3d89c95c867_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a3d89c95c867_44 999999, check_a3d89c95c867_44 1000000, check_a3d89c95c867_44 10000000, check_a3d89c95c867_44 10000001) =
    (false, true, true, false) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第四十五条　违反本条例规定，小作坊和小经营店有下列行为之一，由县级人民政府食品药品监督管理部门责令限期改正，给予警告；逾期不改正的，处一千元以上五千元以下罚款：
（一）不符合食品生产经营要求的；
（二）采购食品原料、食品添加剂、食品相关产品时，未查验供货者的许可证、登记证、备案卡或者产品合格证明文件的；
（三）未保存食品原料、食品添加剂、食品相关产品等进货信息或者食品批发信息的；
（四）小作坊生产的预包装食品的标签上和散装食品的容器、外包装上未标注规定信息的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a3d89c95c867_45 := inBand 100000 500000
theorem rule_a3d89c95c867_45 (fen : Nat) :
    check_a3d89c95c867_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a3d89c95c867_45 99999, check_a3d89c95c867_45 100000, check_a3d89c95c867_45 500000, check_a3d89c95c867_45 500001) =
    (false, true, true, false) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第四十六条　违反本条例规定，小摊点有下列行为之一，由县级人民政府食品药品监督管理部门没收违法所得，没收不符合食品安全标准和要求的食品和食品原料，处五百元以上五千元以下罚款：
（一）销售霉变、腐败变质以及其他不符合食品安全标准和要求的食品的；
（二）用水不符合国家规定的生活饮用水卫生标准的；
（三）使用禁止使用的原料生产加工食品的；
（四）违反国家标准使用食品添加剂、使用超过保质期的食品添加剂，或者添加食品添加剂以外的化学物质和其他可能危害人体健康的物质的。
任一情形 · 「违反本条例规定，小摊点有下列行为之一，由县级人民政府食品药品监督管理部门没收违法所得，没收不符合食品安全标准和要求的食品和食品原料，处五百元以上五千元以下罚款：」
-/
def check_a3d89c95c867_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a3d89c95c867_46 (x1 x2 x3 x4 : Bool) :
    check_a3d89c95c867_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a3d89c95c867_46, and_assoc]
example : (check_a3d89c95c867_46 false false false false, check_a3d89c95c867_46 false false false true, check_a3d89c95c867_46 true false false false) =
    (false, true, true) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第四十七条　违反本条例规定，小摊点有下列行为之一,由县级人民政府食品药品监督管理部门责令限期改正，给予警告；逾期不改正的，处五十元以上五百元以下罚款：
（一）不符合食品经营要求的；
（二）未配备符合食品安全要求的餐饮加工和废弃物收集设施的；
（三）向消费者提供不符合食品安全要求的餐饮具的。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_a3d89c95c867_47 := inBand 5000 50000
theorem rule_a3d89c95c867_47 (fen : Nat) :
    check_a3d89c95c867_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_a3d89c95c867_47 4999, check_a3d89c95c867_47 5000, check_a3d89c95c867_47 50000, check_a3d89c95c867_47 50001) =
    (false, true, true, false) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第五十一条　违反本条例规定，食品集中交易市场、早市夜市开办者、商场（店）和超市柜台出租者未履行检查、报告义务的，由县级人民政府食品药品监督管理部门处三千元以上三万元以下罚款；造成严重后果的，责令停产停业。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_a3d89c95c867_51 := inBand 300000 3000000
theorem rule_a3d89c95c867_51 (fen : Nat) :
    check_a3d89c95c867_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_a3d89c95c867_51 299999, check_a3d89c95c867_51 300000, check_a3d89c95c867_51 3000000, check_a3d89c95c867_51 3000001) =
    (false, true, true, false) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第五十二条　县级以上人民政府在食品安全监督管理中未履行职责，本行政区域出现重大食品安全事故、造成严重社会影响的，依法对直接负责的主管人员和其他直接责任人员给予处分。
县级以上人民政府食品药品监督管理以及其他有关行政部门有下列情形之一的,
依法对直接负责的主管人员和其他直接责任人员给予处分：
（一）不履行本条例规定的监管职责或者日常监管职责不到位，出现重大食品安全事故的；
（二）不及时依法查处食品安全违法案件的；
（三）索取、收受财物或者谋取其他非法利益的；
（四）滥用职权，侵害小作坊、小经营店和小摊点合法权益的；
（五）有其他玩忽职守、徇私舞弊行为的。
任一情形 · 「县级以上人民政府食品药品监督管理以及其他有关行政部门有下列情形之一的,依法对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_a3d89c95c867_52 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a3d89c95c867_52 (x1 x2 x3 x4 x5 : Bool) :
    check_a3d89c95c867_52 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a3d89c95c867_52, and_assoc]
example : (check_a3d89c95c867_52 false false false false false, check_a3d89c95c867_52 false false false false true, check_a3d89c95c867_52 true false false false false) =
    (false, true, true) := by decide

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文
第七条　餐饮服务从业人员未按照规定佩戴口罩的，由县级人民政府市场监管部门责令改正；拒不改正的，对个人处五十元以上一百元以下罚款。
对未尽到管理责任，累计处罚其从业人员三人次以上的餐饮服务提供者，予以通报批评并处一千元以上二千元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_ff0cf9089b30_7 := inBand 5000 10000
theorem rule_ff0cf9089b30_7 (fen : Nat) :
    check_ff0cf9089b30_7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_ff0cf9089b30_7 4999, check_ff0cf9089b30_7 5000, check_ff0cf9089b30_7 10000, check_ff0cf9089b30_7 10001) =
    (false, true, true, false) := by decide

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文
第九条　本规定自2022年7月1日起施行。
施行日 · 「本规定自2022年7月1日起施行。」
-/
def check_ff0cf9089b30_9 := reached 20220701
theorem rule_ff0cf9089b30_9 (d : Nat) (h : check_ff0cf9089b30_9 d) (later : Nat) (le : d ≤ later) :
    check_ff0cf9089b30_9 later := reached_later h le
example : ¬ check_ff0cf9089b30_9 20220630 ∧ check_ff0cf9089b30_9 20220701 := by
  unfold check_ff0cf9089b30_9 reached
  decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文
第四十九条　违反本条例第二十一条第二款规定，载运不可解体超限物品的超限超载货运车辆未按照规定采取有效防护措施的，由设区的市交通运输主管部门责令改正，处五千元以上三万元以下罚款；拒不改正的，由设区的市交通运输主管部门委托没有利害关系的第三人采取防护措施，所需费用由运输人承担。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_36a9e4726305_49 := inBand 500000 3000000
theorem rule_36a9e4726305_49 (fen : Nat) :
    check_36a9e4726305_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_36a9e4726305_49 499999, check_36a9e4726305_49 500000, check_36a9e4726305_49 3000000, check_36a9e4726305_49 3000001) =
    (false, true, true, false) := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文
第五十一条　高速公路经营者未履行管理养护义务，致使车辆无法正常行驶的，由省交通运输主管部门责令改正；逾期不改正的，责令停止收费，处五十万元以上二百万元以下罚款，由省交通运输主管部门指定其他单位进行管理养护，管理养护费用由原高速公路经营者承担。
罚款区间 · 「五十万元以上二百万元以下罚款」
-/
def check_36a9e4726305_51 := inBand 50000000 200000000
theorem rule_36a9e4726305_51 (fen : Nat) :
    check_36a9e4726305_51 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (check_36a9e4726305_51 49999999, check_36a9e4726305_51 50000000, check_36a9e4726305_51 200000000, check_36a9e4726305_51 200000001) =
    (false, true, true, false) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文
第五十八条　违反本条例第二十条规定，有下列行为之一的，由黄河河道主管机关责令停止违法行为，采取补救措施，可以处一万元以上十万元以下罚款：
（一）未经黄河河道主管机关同意，擅自架设浮桥；
（二）浮桥不按照审查同意的方案建设；
（三）因浮桥施工、管理不善，造成黄河河道及工程设施受到破坏。
任一情形 · 「违反本条例第二十条规定，有下列行为之一的，由黄河河道主管机关责令停止违法行为，采取补救措施，可以处一万元以上十万元以下罚款：」
-/
def check_af5bc69ebd3e_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_af5bc69ebd3e_58 (x1 x2 x3 : Bool) :
    check_af5bc69ebd3e_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_af5bc69ebd3e_58, and_assoc]
example : (check_af5bc69ebd3e_58 false false false, check_af5bc69ebd3e_58 false false true, check_af5bc69ebd3e_58 true false false) =
    (false, true, true) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文
第五十九条　违反本条例第三十三条第三款规定，有下列行为之一的，由黄河河道主管机关责令停止违法行为，限期采取补救措施，按照以下规定处以罚款：
（一）在堤防、护堤地建房、开渠、打井、挖窖、建窑、葬坟、堆放物料、开采地下资源、进行考古发掘的，处一万元以上五万元以下罚款；
（二）在堤防、护堤地放牧、取土、违章垦植的，处二百元以上五千元以下罚款。
任一情形 · 「违反本条例第三十三条第三款规定，有下列行为之一的，由黄河河道主管机关责令停止违法行为，限期采取补救措施，按照以下规定处以罚款：」
-/
def check_af5bc69ebd3e_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_af5bc69ebd3e_59 (x1 x2 : Bool) :
    check_af5bc69ebd3e_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_af5bc69ebd3e_59]
example : (check_af5bc69ebd3e_59 false false, check_af5bc69ebd3e_59 false true, check_af5bc69ebd3e_59 true false) =
    (false, true, true) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文
第六十条　违反本条例第三十四条第三款、第四十四条和第四十五条规定，黄河河道主管机关除责令纠正违法行为、赔偿损失、采取补救措施外，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_af5bc69ebd3e_60 := inBand 1000000 5000000
theorem rule_af5bc69ebd3e_60 (fen : Nat) :
    check_af5bc69ebd3e_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_af5bc69ebd3e_60 999999, check_af5bc69ebd3e_60 1000000, check_af5bc69ebd3e_60 5000000, check_af5bc69ebd3e_60 5000001) =
    (false, true, true, false) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文
第六十一条　违反本条例第三十六条第二款规定，在黄河主河槽内、控导、护滩工程护坝地或者堤防工程安全保护区内建设开发项目的，由黄河河道主管机关责令停止违法行为，限期清除并恢复原貌，可以没收违法所得，处一万元以上二十万元以下罚款。
违反本条例第三十六条第三款规定，在堤顶行驶非防汛抢险的履带机动车、硬轮车辆及其他可能损害路面机具的，由黄河河道主管机关责令停止违法行为，限期采取补救措施并赔偿损失，处二百元以上三千元以下罚款；造成堤面破坏的，每平方米罚款二百元。
罚款区间 · 「一万元以上二十万元以下罚款」
-/
def check_af5bc69ebd3e_61 := inBand 1000000 20000000
theorem rule_af5bc69ebd3e_61 (fen : Nat) :
    check_af5bc69ebd3e_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_af5bc69ebd3e_61 999999, check_af5bc69ebd3e_61 1000000, check_af5bc69ebd3e_61 20000000, check_af5bc69ebd3e_61 20000001) =
    (false, true, true, false) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文
第六十二条　违反本条例第四十二条规定，未经批准或者未按照批准要求在黄河河道管理范围内采砂的，由黄河河道主管机关责令停止违法行为，没收开采的砂石和违法所得，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_af5bc69ebd3e_62 := inBand 5000000 20000000
theorem rule_af5bc69ebd3e_62 (fen : Nat) :
    check_af5bc69ebd3e_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_af5bc69ebd3e_62 4999999, check_af5bc69ebd3e_62 5000000, check_af5bc69ebd3e_62 20000000, check_af5bc69ebd3e_62 20000001) =
    (false, true, true, false) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文
第六十四条　违反本条例第四十六条规定的，由黄河河道主管机关给予下列处罚：
（一）修建围堤、阻水渠道、阻水道路的，责令停止违法行为、采取补救措施，处一万元以上五万元以下罚款；
（二）建设光伏发电项目，建设蹦极塔、滑索、玻璃栈道等设施的，责令停止违法行为，限期恢复原状或者采取其他补救措施，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_af5bc69ebd3e_64 := inBand 1000000 5000000
theorem rule_af5bc69ebd3e_64 (fen : Nat) :
    check_af5bc69ebd3e_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_af5bc69ebd3e_64 999999, check_af5bc69ebd3e_64 1000000, check_af5bc69ebd3e_64 5000000, check_af5bc69ebd3e_64 5000001) =
    (false, true, true, false) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文
第六十六条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_af5bc69ebd3e_66 := reached 20230701
theorem rule_af5bc69ebd3e_66 (d : Nat) (h : check_af5bc69ebd3e_66 d) (later : Nat) (le : d ≤ later) :
    check_af5bc69ebd3e_66 later := reached_later h le
example : ¬ check_af5bc69ebd3e_66 20230630 ∧ check_af5bc69ebd3e_66 20230701 := by
  unfold check_af5bc69ebd3e_66 reached
  decide

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文
第二十四条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_0c1eaaead68c_24 := reached 20260901
theorem rule_0c1eaaead68c_24 (d : Nat) (h : check_0c1eaaead68c_24 d) (later : Nat) (le : d ≤ later) :
    check_0c1eaaead68c_24 later := reached_later h le
example : ¬ check_0c1eaaead68c_24 20260831 ∧ check_0c1eaaead68c_24 20260901 := by
  unfold check_0c1eaaead68c_24 reached
  decide

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文
第六十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_031ee4911312_68 := reached 20200901
theorem rule_031ee4911312_68 (d : Nat) (h : check_031ee4911312_68 d) (later : Nat) (le : d ≤ later) :
    check_031ee4911312_68 later := reached_later h le
example : ¬ check_031ee4911312_68 20200831 ∧ check_031ee4911312_68 20200901 := by
  unfold check_031ee4911312_68 reached
  decide

end LocalLaw.Supplement
