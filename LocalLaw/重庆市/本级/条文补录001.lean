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

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文
第五十六条　本条例自2019年11月1日起施行。
施行日 · 「本条例自2019年11月1日起施行。」
-/
def check_13bb0ee18277_56 := reached 20191101
theorem rule_13bb0ee18277_56 (d : Nat) (h : check_13bb0ee18277_56 d) (later : Nat) (le : d ≤ later) :
    check_13bb0ee18277_56 later := reached_later h le
example : ¬ check_13bb0ee18277_56 20191031 ∧ check_13bb0ee18277_56 20191101 := by
  unfold check_13bb0ee18277_56 reached
  decide

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文
第二十三条　市专利管理部门受理专利侵权纠纷案件实行立案登记制。
对当事人提交的申请材料，市专利管理部门应当予以接收，并出具书面凭证。提交材料不符合要求的，应当以书面形式一次性全面告知应当补正的材料和期限。
符合法定立案条件的，应当在五个工作日内予以立案；不符合法定立案条件的，应当说明理由。
工作日数余量 · 「五个工作日内」
-/
def check_c490ba76abd3_23 := remaining .workday 5
theorem rule_c490ba76abd3_23 (used : Nat) :
    (∃ r : Int, check_c490ba76abd3_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c490ba76abd3_23 .workday 4, check_c490ba76abd3_23 .workday 5, check_c490ba76abd3_23 .workday 6, check_c490ba76abd3_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文
第四十三条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_c490ba76abd3_43 := reached 20230901
theorem rule_c490ba76abd3_43 (d : Nat) (h : check_c490ba76abd3_43 d) (later : Nat) (le : d ≤ later) :
    check_c490ba76abd3_43 later := reached_later h le
example : ¬ check_c490ba76abd3_43 20230831 ∧ check_c490ba76abd3_43 20230901 := by
  unfold check_c490ba76abd3_43 reached
  decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文
第五十七条　违反本条例第二十条第二款、第三款规定的，由区县（自治县）中医药主管部门责令限期改正，拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_d630eb2dfddc_57 := inBand 100000 300000
theorem rule_d630eb2dfddc_57 (fen : Nat) :
    check_d630eb2dfddc_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_d630eb2dfddc_57 99999, check_d630eb2dfddc_57 100000, check_d630eb2dfddc_57 300000, check_d630eb2dfddc_57 300001) =
    (false, true, true, false) := by decide

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文
第五十四条　中小企业对侵犯其合法权益的行政行为，可通过政务服务热线电话、政务服务平台等渠道，向市、区县（自治县）人民政府有关部门投诉、举报。
市、区县（自治县）人民政府有关部门接到投诉、举报后，应当在三个工作日内作出是否受理的决定，并告知投诉、举报人；不属于职责范围的，应当及时移送有权处理的部门。有权处理的部门应当在收到投诉、举报后的十五个工作日内作出处理决定，并书面答复投诉、举报人。
工作日数余量 · 「三个工作日内」
-/
def check_01a011b1d5d0_54 := remaining .workday 3
theorem rule_01a011b1d5d0_54 (used : Nat) :
    (∃ r : Int, check_01a011b1d5d0_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_01a011b1d5d0_54 .workday 2, check_01a011b1d5d0_54 .workday 3, check_01a011b1d5d0_54 .workday 4, check_01a011b1d5d0_54 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文
第五十九条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_01a011b1d5d0_59 := reached 20240701
theorem rule_01a011b1d5d0_59 (d : Nat) (h : check_01a011b1d5d0_59 d) (later : Nat) (le : d ≤ later) :
    check_01a011b1d5d0_59 later := reached_later h le
example : ¬ check_01a011b1d5d0_59 20240630 ∧ check_01a011b1d5d0_59 20240701 := by
  unfold check_01a011b1d5d0_59 reached
  decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第十六条　生产者、销售者、服务业经营者不得有下列行为：
（一）对不实行生产许可证制度的产品，使用生产许可证标志和编号；
（二）对不实行强制性产品认证制度的产品，使用强制性产品认证标志；
（三）生产、销售无产品名称、厂名厂址、产品质量合格证明等标志的产品；
（四）标注虚假的产品生产日期和安全使用期或者标注虚假的失效日期；
（五）伪造或者篡改产品检验数据、检验结论及其他产品质量证明材料等相关信息；
（六）销售超过安全使用期或者失效日期的产品；
（七）法律、法规规定的其他禁止行为。
禁止行为 · 「生产者、销售者、服务业经营者不得有下列行为：」
-/
def check_0dd2d8b7571c_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0dd2d8b7571c_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0dd2d8b7571c_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0dd2d8b7571c_16, and_assoc]
example : (check_0dd2d8b7571c_16 false false false false false false false, check_0dd2d8b7571c_16 false false false false false false true, check_0dd2d8b7571c_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第四十五条　违反本条例第十三条规定，生产者未按照规定建立进货检查验收制度或者产品质量档案的，由质量技术监督部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_0dd2d8b7571c_45 := inBand 500000 3000000
theorem rule_0dd2d8b7571c_45 (fen : Nat) :
    check_0dd2d8b7571c_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0dd2d8b7571c_45 499999, check_0dd2d8b7571c_45 500000, check_0dd2d8b7571c_45 3000000, check_0dd2d8b7571c_45 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第四十六条　违反本条例第十四条规定，销售者、服务业经营者未按照规定建立进货检查验收制度的，由质量技术监督部门或者工商行政管理部门按照各自职责责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_0dd2d8b7571c_46 := inBand 100000 1000000
theorem rule_0dd2d8b7571c_46 (fen : Nat) :
    check_0dd2d8b7571c_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0dd2d8b7571c_46 99999, check_0dd2d8b7571c_46 100000, check_0dd2d8b7571c_46 1000000, check_0dd2d8b7571c_46 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第四十七条　违反本条例第十五条规定，集中交易市场的开办者、柜台出租者和展销会举办者未履行审查、检查、报告义务的，由工商行政管理部门责令改正；拒不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0dd2d8b7571c_47 := inBand 1000000 5000000
theorem rule_0dd2d8b7571c_47 (fen : Nat) :
    check_0dd2d8b7571c_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0dd2d8b7571c_47 999999, check_0dd2d8b7571c_47 1000000, check_0dd2d8b7571c_47 5000000, check_0dd2d8b7571c_47 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第四十九条　违反本条例第十八条规定，生产者未按照规定履行调查、警示、报告义务或者采取相应补救措施的，由质量技术监督部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0dd2d8b7571c_49 := inBand 1000000 5000000
theorem rule_0dd2d8b7571c_49 (fen : Nat) :
    check_0dd2d8b7571c_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0dd2d8b7571c_49 999999, check_0dd2d8b7571c_49 1000000, check_0dd2d8b7571c_49 5000000, check_0dd2d8b7571c_49 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第五十条　违反本条例第二十四条规定，生产者、销售者、服务业经营者未按照规定履行清理、处理、报告义务的，由质量技术监督部门或者工商行政管理部门按照各自职责责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0dd2d8b7571c_50 := inBand 1000000 5000000
theorem rule_0dd2d8b7571c_50 (fen : Nat) :
    check_0dd2d8b7571c_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0dd2d8b7571c_50 999999, check_0dd2d8b7571c_50 1000000, check_0dd2d8b7571c_50 5000000, check_0dd2d8b7571c_50 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第五十一条　产品质量检验机构开展产品质量检验违反本条例第三十二条第二款规定的，由质量技术监督部门责令改正，对单位处五万元以上十万元以下的罚款，对直接负责的主管人员和抽样人员、检验人员等其他直接责任人员各处一万元以上五万元以下的罚款；有违法所得的，并处没收违法所得；情节严重的，取消其检验资格。
有关部门根据检验机构抽样检验得出的检验结论判定合格的同一批次产品，因产品质量造成消费者人身伤亡或者重大财产损失，检验机构存在过错的，由市质量技术监督部门对该检验机构按照前款规定处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0dd2d8b7571c_51 := inBand 5000000 10000000
theorem rule_0dd2d8b7571c_51 (fen : Nat) :
    check_0dd2d8b7571c_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0dd2d8b7571c_51 4999999, check_0dd2d8b7571c_51 5000000, check_0dd2d8b7571c_51 10000000, check_0dd2d8b7571c_51 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第二十三条　经营性人力资源服务机构从事职业中介活动的，应当具备下列条件：
（一）有营业执照；
（二）有明确的章程和管理制度；
（三）有开展业务必要的固定场所、办公设施和开办资金；
（四）有一定数量的具备相应职业资格的专职工作人员；
（五）法律、法规规定的其他条件。
全部条件 · 「经营性人力资源服务机构从事职业中介活动的，应当具备下列条件：」
-/
def check_36aa6ed1d30c_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_36aa6ed1d30c_23 (x1 x2 x3 x4 x5 : Bool) :
    check_36aa6ed1d30c_23 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_36aa6ed1d30c_23, and_assoc]
example : (check_36aa6ed1d30c_23 true true true true true, check_36aa6ed1d30c_23 true true true true false, check_36aa6ed1d30c_23 false true true true true) =
    (true, false, false) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第二十四条　市、区县（自治县）人力资源社会保障行政部门应当自收到经营性人力资源服务机构从事职业中介活动的申请之日起二十日内依法作出行政许可决定。符合条件的，颁发人力资源服务许可证；不符合条件的，作出不予批准的书面决定并说明理由。
日数余量 · 「自治县）人力资源社会保障行政部门应当自收到经营性人力资源服务机构从事职业中介活动的申请之日起二十日内」
-/
def check_36aa6ed1d30c_24 := remaining .day 20
theorem rule_36aa6ed1d30c_24 (used : Nat) :
    (∃ r : Int, check_36aa6ed1d30c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_36aa6ed1d30c_24 .day 19, check_36aa6ed1d30c_24 .day 20, check_36aa6ed1d30c_24 .day 21, check_36aa6ed1d30c_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第二十五条　经营性人力资源服务机构从事下列业务，应当自开展业务之日起十五日内向市、区县（自治县）人力资源社会保障行政部门备案：
（一）人力资源供求信息的收集和发布；
（二）就业和创业指导；
（三）人力资源管理咨询；
（四）人力资源测评；
（五）人力资源培训；
（六）承接人力资源服务外包；
（七）法律、法规规定的其他人力资源服务。
市、区县（自治县）人力资源社会保障行政部门应当自收齐备案材料之日起五个工作日内予以备案并出具备案证书。
日数余量 · 「自开展业务之日起十五日内」
-/
def check_36aa6ed1d30c_25 := remaining .day 15
theorem rule_36aa6ed1d30c_25 (used : Nat) :
    (∃ r : Int, check_36aa6ed1d30c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_36aa6ed1d30c_25 .day 14, check_36aa6ed1d30c_25 .day 15, check_36aa6ed1d30c_25 .day 16, check_36aa6ed1d30c_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第二十九条　用人单位招用人员，不得有下列行为：
（一）提供、发布虚假招聘信息，发布虚假招聘广告；
（二）扣押求职者的居民身份证或者其他证件；
（三）以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物；
（四）招用未满十六周岁的未成年人或者无合法身份证件等法律、行政法规规定不得招用的人员；
（五）泄露或者违法使用求职者个人信息；
（六）以招聘人员为名牟取不正当利益或者进行其他违法活动；
（七）法律、法规禁止的其他行为。
禁止行为 · 「用人单位招用人员，不得有下列行为：」
-/
def check_36aa6ed1d30c_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_36aa6ed1d30c_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_36aa6ed1d30c_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_36aa6ed1d30c_29, and_assoc]
example : (check_36aa6ed1d30c_29 false false false false false false false, check_36aa6ed1d30c_29 false false false false false false true, check_36aa6ed1d30c_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第四十条　市、区县（自治县）人力资源社会保障行政部门在主动检查、核查年度报告、核实举报投诉时，发现用人单位和人力资源服务机构存在事实清楚、证据确凿、可以当场处理的违反劳动保障法律、法规或者规章行为的，有权当场予以纠正；对应当依法立案查处的其他违法行为，应当自立案之日起六十个工作日内作出处理并告知救济途径，依法可以延长处理期限、中止调查的除外。市、区县（自治县）人力资源社会保障行政部门发现违法行为不属于人力资源市场管理事项的，应当及时移送有关部门处理；涉嫌犯罪的，应当依法移送有权机关处理。
工作日数余量 · 「自立案之日起六十个工作日内」
-/
def check_36aa6ed1d30c_40 := remaining .workday 60
theorem rule_36aa6ed1d30c_40 (used : Nat) :
    (∃ r : Int, check_36aa6ed1d30c_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_36aa6ed1d30c_40 .workday 59, check_36aa6ed1d30c_40 .workday 60, check_36aa6ed1d30c_40 .workday 61, check_36aa6ed1d30c_40 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第四十二条　违反本条例规定，未经许可擅自从事职业中介活动的，由市、区县（自治县）人力资源社会保障行政部门予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_36aa6ed1d30c_42 := inBand 1000000 5000000
theorem rule_36aa6ed1d30c_42 (fen : Nat) :
    check_36aa6ed1d30c_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_36aa6ed1d30c_42 999999, check_36aa6ed1d30c_42 1000000, check_36aa6ed1d30c_42 5000000, check_36aa6ed1d30c_42 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第四十三条　违反本条例规定，经营性人力资源服务机构开展人力资源供求信息收集和发布、就业和创业指导、人力资源管理咨询、人力资源测评和培训、承接人力资源服务外包等人力资源服务业务未备案的，由市、区县（自治县）人力资源社会保障行政部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_36aa6ed1d30c_43 := inBand 500000 1000000
theorem rule_36aa6ed1d30c_43 (fen : Nat) :
    check_36aa6ed1d30c_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_36aa6ed1d30c_43 499999, check_36aa6ed1d30c_43 500000, check_36aa6ed1d30c_43 1000000, check_36aa6ed1d30c_43 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第四十五条　违反本条例规定，用人单位、人力资源服务机构发布的招聘信息不真实、不合法，或者人力资源服务机构未依法开展人力资源服务业务的，由市、区县（自治县）人力资源社会保障行政部门责令改正；有违法所得的，没收违法所得；拒不改正的，处一万元以上五万元以下的罚款；情节严重的，吊销人力资源服务许可证；给他人造成损害的，依法承担民事责任。违反其他法律、法规的，由有关主管部门依法予以处罚。
违反本条例规定，用人单位或者人力资源服务机构发布虚假招聘广告的，由市场监督管理主管部门按照《中华人民共和国广告法》等法律、行政法规的规定予以处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_36aa6ed1d30c_45 := inBand 1000000 5000000
theorem rule_36aa6ed1d30c_45 (fen : Nat) :
    check_36aa6ed1d30c_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_36aa6ed1d30c_45 999999, check_36aa6ed1d30c_45 1000000, check_36aa6ed1d30c_45 5000000, check_36aa6ed1d30c_45 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第四十六条　违反本条例规定，经营性人力资源服务机构未在规定期限内提交经营情况年度报告的，由市、区县（自治县）人力资源社会保障行政部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。违反其他法律、法规的，由有关主管部门依法予以处罚。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_36aa6ed1d30c_46 := inBand 500000 1000000
theorem rule_36aa6ed1d30c_46 (fen : Nat) :
    check_36aa6ed1d30c_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_36aa6ed1d30c_46 499999, check_36aa6ed1d30c_46 500000, check_36aa6ed1d30c_46 1000000, check_36aa6ed1d30c_46 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第四十八条　人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法予以处分：
（一）不依法作出行政许可决定；
（二）在办理行政许可或者备案、实施监督检查中，索取或者收受他人财物，或者谋取其他利益；
（三）不依法履行监督职责或者监督不力，造成严重后果；
（四）不依法处理举报、投诉，造成严重后果；
（五）泄露被检查单位或者个人的商业秘密、信息；
（六）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法予以处分：」
-/
def check_36aa6ed1d30c_48 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_36aa6ed1d30c_48 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_36aa6ed1d30c_48 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_36aa6ed1d30c_48, and_assoc]
example : (check_36aa6ed1d30c_48 false false false false false false, check_36aa6ed1d30c_48 false false false false false true, check_36aa6ed1d30c_48 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文
第二十五条　市、区县（自治县）人民政府应当采取措施建立健全普惠托育服务体系，并给予普惠托育服务机构相关政策支持。
鼓励和引导社会力量兴办普惠托育机构，支持幼儿园和机关、企业事业单位、社区提供托育服务。
托育机构的设置和服务应当符合托育服务相关标准和规范。托育机构应当在依法登记后三十日内向区县（自治县）卫生健康主管部门备案。
市、区县（自治县）卫生健康、市场监管、民政等部门应当加强对托育机构的指导与监督。
日数余量 · 「三十日内」
-/
def check_300e74380f35_25 := remaining .day 30
theorem rule_300e74380f35_25 (used : Nat) :
    (∃ r : Int, check_300e74380f35_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_300e74380f35_25 .day 29, check_300e74380f35_25 .day 30, check_300e74380f35_25 .day 31, check_300e74380f35_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文
第三十八条　对违反本条例规定组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别人工终止妊娠的单位和个人，由区县（自治县）卫生健康主管部门没收违法所得，并处五千元以上三万元以下罚款。
对违反本条例规定施行终止中期以上妊娠的机构，由区县（自治县）卫生健康主管部门处一万元以上五万元以下罚款；对直接责任人员处五千元以上二万元以下罚款。
违反本条例规定，将终止妊娠药品销售给未获准施行终止妊娠的机构、个人或者药品零售企业的，以及药品零售企业销售终止妊娠药品的，由县级以上药品监管部门没收违法所得，并处违法经销药品货值二倍以上五倍以下的罚款。
上述规定中属于国家工作人员的，还应当视情节依法给予直接责任人员和单位直接负责的主管人员处分。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_300e74380f35_38 := inBand 500000 3000000
theorem rule_300e74380f35_38 (fen : Nat) :
    check_300e74380f35_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_300e74380f35_38 499999, check_300e74380f35_38 500000, check_300e74380f35_38 3000000, check_300e74380f35_38 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文
第十三条　代表在市人民代表大会会议期间提出的建议、批评和意见，由大会秘书处负责受理，通过重庆市人大代表履职服务平台交办。
代表在市人民代表大会闭会期间提出的建议、批评和意见，由市人大常委会人代工委负责受理，并在收到之日起十个工作日内通过重庆市人大代表履职服务平台交办。
大会秘书处或者市人大常委会人代工委应当对代表提出的建议、批评和意见进行复核。对内容相同或者相近的代表建议、批评和意见，可以合并处理，并告知提出建议、批评和意见的代表。对属于本条例第九条第二款所列情形的，不作为代表建议、批评和意见处理，向代表说明情况后，退回代表或者转有关部门作工作参考。
工作日数余量 · 「十个工作日内」
-/
def check_4dde4c1cf394_13 := remaining .workday 10
theorem rule_4dde4c1cf394_13 (used : Nat) :
    (∃ r : Int, check_4dde4c1cf394_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4dde4c1cf394_13 .workday 9, check_4dde4c1cf394_13 .workday 10, check_4dde4c1cf394_13 .workday 11, check_4dde4c1cf394_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文
第十六条　承办单位对于不属于本单位职责范围的代表建议、批评和意见，应当自代表建议、批评和意见交办之日起十个工作日内向大会秘书处或者市人大常委会人代工委书面说明情况和理由，不得自行转办、滞留和延误。经同意后退回的代表建议、批评和意见，由大会秘书处或者市人大常委会人代工委自收到之日起十个工作日内重新确定承办单位并交办。
工作日数余量 · 「自代表建议、批评和意见交办之日起十个工作日内」
-/
def check_4dde4c1cf394_16 := remaining .workday 10
theorem rule_4dde4c1cf394_16 (used : Nat) :
    (∃ r : Int, check_4dde4c1cf394_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4dde4c1cf394_16 .workday 9, check_4dde4c1cf394_16 .workday 10, check_4dde4c1cf394_16 .workday 11, check_4dde4c1cf394_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文
第二十条　由两个以上单位共同承办的代表建议、批评和意见，由主办单位统一答复代表。主办单位应当主动与协办单位协商，协办单位应当积极配合。协办单位应当自代表建议、批评和意见交办之日起三十个工作日内将协办意见书面报送主办单位。主办单位认为协办意见无实质内容或者未说明相关情况的，可以要求协办单位重新提出协办意见；协办单位应当自主办单位提出要求之日起五个工作日内重新提出协办意见并送达主办单位。
由两个以上单位分别办理的代表建议、批评和意见，承办单位应当依照各自的职责办理，分别答复代表。对处理难度大、意见不一致、需要进行综合协调的代表建议、批评和意见，属于行政机关办理的，由市人民政府办公厅协调，属于其他机关、组织办理的，由市人大常委会人代工委协调。
工作日数余量 · 「自代表建议、批评和意见交办之日起三十个工作日内」
-/
def check_4dde4c1cf394_20 := remaining .workday 30
theorem rule_4dde4c1cf394_20 (used : Nat) :
    (∃ r : Int, check_4dde4c1cf394_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_4dde4c1cf394_20 .workday 29, check_4dde4c1cf394_20 .workday 30, check_4dde4c1cf394_20 .workday 31, check_4dde4c1cf394_20 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文
第二十七条　代表应当自收到答复函之日起二十个工作日内，通过重庆市人大代表履职服务平台或者书面填写重庆市人大代表建议、批评和意见答复函回执，对承办单位的答复函进行评价，并将评价结果反馈市人大常委会人代工委。
代表对答复函不满意的，应当填写具体意见，由市人大常委会人代工委视情况要求承办单位重新办理该代表建议、批评和意见。承办单位应当在收到重新办理要求后两个月内书面答复代表。重新办理答复后代表仍然不满意的，由市人大常委会人代工委召集有关代表和承办单位进行研究，提出处理意见。
工作日数余量 · 「自收到答复函之日起二十个工作日内」
-/
def check_4dde4c1cf394_27 := remaining .workday 20
theorem rule_4dde4c1cf394_27 (used : Nat) :
    (∃ r : Int, check_4dde4c1cf394_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4dde4c1cf394_27 .workday 19, check_4dde4c1cf394_27 .workday 20, check_4dde4c1cf394_27 .workday 21, check_4dde4c1cf394_27 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文
第二十八条　代表应当自收到承办单位反馈的承诺事项的落实情况之日起二十个工作日内，通过重庆市人大代表履职服务平台或者以书面方式填写重庆市人大代表建议、批评和意见答复函承诺事项落实情况回执，对承办单位办理落实承诺事项的情况进行评价，并将评价结果反馈市人大常委会人代工委。
代表对承诺事项的办理落实不满意的，应当填写具体意见，由市人大常委会人代工委召集有关代表和承办单位进行研究，提出处理意见。
工作日数余量 · 「自收到承办单位反馈的承诺事项的落实情况之日起二十个工作日内」
-/
def check_4dde4c1cf394_28 := remaining .workday 20
theorem rule_4dde4c1cf394_28 (used : Nat) :
    (∃ r : Int, check_4dde4c1cf394_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4dde4c1cf394_28 .workday 19, check_4dde4c1cf394_28 .workday 20, check_4dde4c1cf394_28 .workday 21, check_4dde4c1cf394_28 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文
第三十八条　承办单位违反本条例规定的，市人民代表大会常务委员会予以通报批评，责令承办单位限期整改并报告处理结果。
有下列情形之一，情节严重的，由有关机关、组织依法追究承办单位相关负责人和直接责任人员的责任：
（一）未按规定期限办理代表建议、批评和意见的；
（二）办理代表建议、批评和意见敷衍塞责、相互推诿，或者贻误工作造成损失或者不良影响的；
（三）以威胁、利诱等方式影响代表对建议、批评和意见办理工作评价的；
（四）对提出建议、批评和意见的代表进行打击报复的；
（五）将涉及国家秘密、商业秘密、个人隐私等不宜公开的内容公开的。
任一情形 · 「有下列情形之一，情节严重的，由有关机关、组织依法追究承办单位相关负责人和直接责任人员的责任：」
-/
def check_4dde4c1cf394_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4dde4c1cf394_38 (x1 x2 x3 x4 x5 : Bool) :
    check_4dde4c1cf394_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4dde4c1cf394_38, and_assoc]
example : (check_4dde4c1cf394_38 false false false false false, check_4dde4c1cf394_38 false false false false true, check_4dde4c1cf394_38 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文
第二十一条　有关专门委员会、市人大常委会办事机构和工作机构认为需要先征求本市有关机关、组织的意见再进行审议的，应当自大会主席团决定交付审议之日起二十个工作日内，将代表议案交由本市有关机关、组织研究。法规案拟列入年度立法计划项目的，应当征求市人大法制委员会意见。
本市有关机关、组织应当自收到代表议案之日起二十个工作日内提出意见；在研究代表议案时，可以先听取领衔代表对议案的说明和对议案的处理建议。
工作日数余量 · 「自大会主席团决定交付审议之日起二十个工作日内」
-/
def check_60e5784da9e6_21 := remaining .workday 20
theorem rule_60e5784da9e6_21 (used : Nat) :
    (∃ r : Int, check_60e5784da9e6_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_60e5784da9e6_21 .workday 19, check_60e5784da9e6_21 .workday 20, check_60e5784da9e6_21 .workday 21, check_60e5784da9e6_21 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb4fd3ec0
原文
第七条　本规定自1997年8月1日起施行。
施行日 · 「本规定自1997年8月1日起施行。」
-/
def check_376c74884b1c_7 := reached 19970801
theorem rule_376c74884b1c_7 (d : Nat) (h : check_376c74884b1c_7 d) (later : Nat) (le : d ≤ later) :
    check_376c74884b1c_7 later := reached_later h le
example : ¬ check_376c74884b1c_7 19970731 ∧ check_376c74884b1c_7 19970801 := by
  unfold check_376c74884b1c_7 reached
  decide

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文
第三十四条　本条例自2008年1月1日起施行。
施行日 · 「本条例自2008年1月1日起施行。」
-/
def check_d7c2c61d3d90_34 := reached 20080101
theorem rule_d7c2c61d3d90_34 (d : Nat) (h : check_d7c2c61d3d90_34 d) (later : Nat) (le : d ≤ later) :
    check_d7c2c61d3d90_34 later := reached_later h le
example : ¬ check_d7c2c61d3d90_34 20071231 ∧ check_d7c2c61d3d90_34 20080101 := by
  unfold check_d7c2c61d3d90_34 reached
  decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文
第二十七条　禁止下列危害人民防空工程安全的行为：
（一）在人民防空工程内生产、储存、销售易燃、易爆、剧毒、放射性、腐蚀性等危险品；
（二）在人民防空工程安全范围内进行采石、取土、钻探、爆破、挖洞、开沟、埋设各类管道等降低人民防空工程防护能力的作业；
（三）向人民防空工程内和孔口附近排放废水、废气及倾倒废弃物；
（四）在人民防空工程的出入口和安全范围内设置障碍、堆放物品；
（五）在人民防空工程出入口正面二十米和左右两侧各十五米范围内新建无防护能力的地面建筑物或构筑物；
（六）其他危害人民防空工程及设施安全或降低人民防空工程使用防护能力的行为。
禁止行为 · 「禁止下列危害人民防空工程安全的行为：」
-/
def check_5bd3ef40f0e4_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5bd3ef40f0e4_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5bd3ef40f0e4_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5bd3ef40f0e4_27, and_assoc]
example : (check_5bd3ef40f0e4_27 false false false false false false, check_5bd3ef40f0e4_27 false false false false false true, check_5bd3ef40f0e4_27 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文
第四十二条　违反本条例有下列行为之一的，责令限期改正，对个人可处一千元以上五千元以下的罚款，对单位可处一万元以上五万元以下的罚款，造成损失的依法赔偿损失：
（一）侵占人民防空设施的；
（二）不按国家规定的防护标准和质量标准修建人民防空工程的；
（三）人民防空工程未经竣工验收或竣工验收不合格投入使用的；
（四）擅自改变人民防空工程主体结构，拆除、损毁人民防空工程或其他危害人民防空工程的安全和使用效能的；
（五）在人民防空工程安全范围内进行采石、取土、钻探、爆破、挖洞、开沟、埋设各类管道等降低人民防空工程防护能力作业的;
（六）占用人民防空通信专用频率或者擅自拆除、损毁人民防空通信、警报设施的；
（七）擅自改变人民防空建设规划或者不按规划要求配套建设人民防空设施的；
（八）擅自更改设计文件和改变使用功能的；
（九）不按批准的设计文件施工的；
（十）擅自转移、报废人民防空资产的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_5bd3ef40f0e4_42 := inBand 100000 500000
theorem rule_5bd3ef40f0e4_42 (fen : Nat) :
    check_5bd3ef40f0e4_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5bd3ef40f0e4_42 99999, check_5bd3ef40f0e4_42 100000, check_5bd3ef40f0e4_42 500000, check_5bd3ef40f0e4_42 500001) =
    (false, true, true, false) := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文
第七十五条　鼓励律师创新法律服务模式，通过专业化的法律服务，帮助市场主体有效防范法律风险，及时高效地解决各类纠纷。
持续优化公证服务，实现简易公证事项和公证信息查询的"自助办、网上办、一次办"。
鼓励司法鉴定机构优化鉴定流程，提高鉴定效率。与委托人有约定时限的，在约定的时限内完成鉴定；没有约定的，一般应当在三十日内完成鉴定，但是重大复杂或者法律、法规、规章有规定的除外。
日数余量 · 「三十日内」
-/
def check_f5a18c8da102_75 := remaining .day 30
theorem rule_f5a18c8da102_75 (used : Nat) :
    (∃ r : Int, check_f5a18c8da102_75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f5a18c8da102_75 .day 29, check_f5a18c8da102_75 .day 30, check_f5a18c8da102_75 .day 31, check_f5a18c8da102_75 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文
第八十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_f5a18c8da102_80 := reached 20210701
theorem rule_f5a18c8da102_80 (d : Nat) (h : check_f5a18c8da102_80 d) (later : Nat) (le : d ≤ later) :
    check_f5a18c8da102_80 later := reached_later h le
example : ¬ check_f5a18c8da102_80 20210630 ∧ check_f5a18c8da102_80 20210701 := by
  unfold check_f5a18c8da102_80 reached
  decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第三十二条　用电人对供电企业中止供电有异议的，可向供电企业查询，也可向其所在地电力行政主管部门投诉，电力行政主管部门应当在两个工作日内予以答复。
电力行政主管部门对依照第三十条第二款第三项、第四项中止供电的投诉应当组织具有相应资质的机构检定。经检定，异议成立的，供电企业应当立即恢复供电，并承担检验费用；异议不成立的，供电企业可以中止供电，并由用电人承担检验费用。
工作日数余量 · 「两个工作日内」
-/
def check_9b38fdc929af_32 := remaining .workday 2
theorem rule_9b38fdc929af_32 (used : Nat) :
    (∃ r : Int, check_9b38fdc929af_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_9b38fdc929af_32 .workday 1, check_9b38fdc929af_32 .workday 2, check_9b38fdc929af_32 .workday 3, check_9b38fdc929af_32 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第三十九条　用电安全检查人员在用电安全检查中发现窃电行为，应当立即予以制止，保护现场，固定窃电行为的证据，并制作用电安全检查现场记录。
用电人对供电企业认定的窃电行为有异议的，可在七日内向其所在地电力行政主管部门投诉，电力行政主管部门应当在七个工作日内予以答复。
工作日数余量 · 「七个工作日内」
-/
def check_9b38fdc929af_39 := remaining .workday 7
theorem rule_9b38fdc929af_39 (used : Nat) :
    (∃ r : Int, check_9b38fdc929af_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9b38fdc929af_39 .workday 6, check_9b38fdc929af_39 .workday 7, check_9b38fdc929af_39 .workday 8, check_9b38fdc929af_39 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第四十七条　电力行政主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）受理举报、投诉案件未及时处理的；
（二）徇私舞弊，对电力违法行为不予查处的；
（三）利用职权侵犯他人合法权益的；
（四）泄露用电人商业秘密的；
（五）将罚没财物据为己有的；
（六）不依法履行电力保护职责的其他行为。
任一情形 · 「电力行政主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9b38fdc929af_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9b38fdc929af_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9b38fdc929af_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9b38fdc929af_47, and_assoc]
example : (check_9b38fdc929af_47 false false false false false false, check_9b38fdc929af_47 false false false false false true, check_9b38fdc929af_47 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第五十一条　违反本条例第十九条第一款规定，电力企业、其他电力设施所有人或管理人未按照规定对电力设施设立安全警示标识的，由电力行政主管部门责令限期改正。逾期不改正的，处一千元以上一万元以下罚款。
违反本条例第十九条第二款规定，涂改、移动、拆除、毁损电力设施安全警示标识的，由电力行政主管部门根据其情节轻重，处二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9b38fdc929af_51 := inBand 100000 1000000
theorem rule_9b38fdc929af_51 (fen : Nat) :
    check_9b38fdc929af_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9b38fdc929af_51 99999, check_9b38fdc929af_51 100000, check_9b38fdc929af_51 1000000, check_9b38fdc929af_51 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第五十三条　违反本条例第二十三条规定，经营者未向公安机关备案擅自收购废旧电力设施及器材或者未建立收购台帐的，由公安行机关给予警告，并对收购者处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_9b38fdc929af_53 := inBand 500000 2000000
theorem rule_9b38fdc929af_53 (fen : Nat) :
    check_9b38fdc929af_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9b38fdc929af_53 499999, check_9b38fdc929af_53 500000, check_9b38fdc929af_53 2000000, check_9b38fdc929af_53 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第五十七条　违反本条例规定，供电企业中止供电不符合规定条件、中止供电情形消除后未依法恢复供电或中止供电未按要求履行事先告知义务的，由电力行政主管部门给予警告，并责令限期改正；情节严重的，处一千元以上一万元以下罚款，并对有关主管人员和直接责任人员给予行政处分；给用电人造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9b38fdc929af_57 := inBand 100000 1000000
theorem rule_9b38fdc929af_57 (fen : Nat) :
    check_9b38fdc929af_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9b38fdc929af_57 99999, check_9b38fdc929af_57 100000, check_9b38fdc929af_57 1000000, check_9b38fdc929af_57 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第六十一条　本条例自2010年3月1日起施行。
施行日 · 「本条例自2010年3月1日起施行。」
-/
def check_9b38fdc929af_61 := reached 20100301
theorem rule_9b38fdc929af_61 (d : Nat) (h : check_9b38fdc929af_61 d) (later : Nat) (le : d ≤ later) :
    check_9b38fdc929af_61 later := reached_later h le
example : ¬ check_9b38fdc929af_61 20100228 ∧ check_9b38fdc929af_61 20100301 := by
  unfold check_9b38fdc929af_61 reached
  decide

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文
第十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_b6d4c568f101_18 := reached 20250101
theorem rule_b6d4c568f101_18 (d : Nat) (h : check_b6d4c568f101_18 d) (later : Nat) (le : d ≤ later) :
    check_b6d4c568f101_18 later := reached_later h le
example : ¬ check_b6d4c568f101_18 20241231 ∧ check_b6d4c568f101_18 20250101 := by
  unfold check_b6d4c568f101_18 reached
  decide

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文
第四十九条　本条例自2009年1月1日起施行。
施行日 · 「本条例自2009年1月1日起施行。」
-/
def check_6021afe05ab6_49 := reached 20090101
theorem rule_6021afe05ab6_49 (d : Nat) (h : check_6021afe05ab6_49 d) (later : Nat) (le : d ≤ later) :
    check_6021afe05ab6_49 later := reached_later h le
example : ¬ check_6021afe05ab6_49 20081231 ∧ check_6021afe05ab6_49 20090101 := by
  unfold check_6021afe05ab6_49 reached
  decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第三十一条　人民政府信访工作机构以外的政府工作部门收到的信访事项，应当予以登记，分别作如下处理：
（一）属于本级行政机关法定职责范围的，应当受理；
（二）属于所属下级行政机关职责范围的，应当自收到该信访事项起五日内转送、交办至有权处理机关；
（三）其他国家机关转送、交办的，不属于本级机关及所属下级机关法定职责范围的信访事项，应当及时退回转送、交办的国家机关并说明理由。
有关行政机关收到信访事项后，能够当场答复是否受理的，应当当场答复；不能当场答复的，应当自收到信访事项之日起十五日内以书面方式或者信访人提供的其他方式告知信访人，信访人无法联系的除外。
依法应当通过行政裁决、行政确认、行政给付、行政许可、技术鉴定、劳动监察等行政程序解决的，行政机关应当依照有关法律、行政法规的规定处理。
日数余量 · 「自收到信访事项之日起十五日内」
-/
def check_1c2cf33144fc_31 := remaining .day 15
theorem rule_1c2cf33144fc_31 (used : Nat) :
    (∃ r : Int, check_1c2cf33144fc_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1c2cf33144fc_31 .day 14, check_1c2cf33144fc_31 .day 15, check_1c2cf33144fc_31 .day 16, check_1c2cf33144fc_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第三十四条　信访人对行政机关作出投诉请求信访事项的处理意见不服，可以自收到处理意见书之日起三十日内通过原处理行政机关或者直接向有管辖权的上一级行政机关申请复查；对复查意见不服的，可以自收到复查意见书之日起三十日内通过复查行政机关或者直接向有管辖权的上一级行政机关申请复核。
信访人的复查、复核申请应当针对处理、复查意见，以书面形式提出，并附处理或者复查意见书。
信访人在复查、复核过程中提出新的信访事项，应当向有权处理机关另行提出。
日数余量 · 「自收到处理意见书之日起三十日内」
-/
def check_1c2cf33144fc_34 := remaining .day 30
theorem rule_1c2cf33144fc_34 (used : Nat) :
    (∃ r : Int, check_1c2cf33144fc_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1c2cf33144fc_34 .day 29, check_1c2cf33144fc_34 .day 30, check_1c2cf33144fc_34 .day 31, check_1c2cf33144fc_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第三十五条　行政机关应当自收到复查、复核申请之日起十五日内决定是否受理并书面告知申请人；自决定受理申请之日起三十日内，区分情况，按照下列方式作出复查、复核意见，并书面送达信访人：
（一）处理意见、复查意见认定事实清楚，适用依据正确、程序合法的，予以维持；
（二）处理意见、复查意见认定事实不清，适用依据错误，或者违反法定程序的，区分情况，予以撤销、变更，或者责令原处理、复查行政机关按照相应规定和程序重新作出处理。
复查、复核行政机关经审查决定不予受理的复查、复核申请，应当书面告知信访人并说明理由。
重大、复杂、疑难的信访事项受理后需进一步调查核实情况，在法定期限内无法作出复查、复核意见的，经本级行政机关负责人批准，可以延长期限，延长期限不得超过三十日，延期决定应当书面告知信访人。
复核机关作出的复核意见为信访事项终结意见。
日数余量 · 「自收到复查、复核申请之日起十五日内」
-/
def check_1c2cf33144fc_35 := remaining .day 15
theorem rule_1c2cf33144fc_35 (used : Nat) :
    (∃ r : Int, check_1c2cf33144fc_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1c2cf33144fc_35 .day 14, check_1c2cf33144fc_35 .day 15, check_1c2cf33144fc_35 .day 16, check_1c2cf33144fc_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第四十条　信访人提出信访事项，有下列情形之一的，国家机关不予受理：
（一）违反法律、法规规定或者违背社会公德的；
（二）已经受理或者正在办理的；
（三）不属于本国家机关以及所属下级机关职责范围的；
（四）其他依法不予受理的。
任一情形 · 「信访人提出信访事项，有下列情形之一的，国家机关不予受理：」
-/
def check_1c2cf33144fc_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c2cf33144fc_40 (x1 x2 x3 x4 : Bool) :
    check_1c2cf33144fc_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c2cf33144fc_40, and_assoc]
example : (check_1c2cf33144fc_40 false false false false, check_1c2cf33144fc_40 false false false true, check_1c2cf33144fc_40 true false false false) =
    (false, true, true) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第四十一条　信访人提出信访事项，有下列情形之一的，国家机关不再受理：
（一）信访事项已经终结的；
（二）信访事项经调解形成调解协议书并已履行完毕的；
（三）信访事项的处理、复查意见书已送达信访人，信访人无正当理由未在规定期限内提出复查、复核申请的；
（四）其他依法不再受理的。
任一情形 · 「信访人提出信访事项，有下列情形之一的，国家机关不再受理：」
-/
def check_1c2cf33144fc_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c2cf33144fc_41 (x1 x2 x3 x4 : Bool) :
    check_1c2cf33144fc_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c2cf33144fc_41, and_assoc]
example : (check_1c2cf33144fc_41 false false false false, check_1c2cf33144fc_41 false false false true, check_1c2cf33144fc_41 true false false false) =
    (false, true, true) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第五十条　信访工作机构发现本级国家机关工作部门和下级国家机关有下列情形之一的，应当督查督办，并提出改进工作的建议：
（一）未执行有关法律、法规、规章和政策的；
（二）无正当理由未按规定的期限登记、受理、办理信访事项的；
（三）未按规定反馈转送、交办信访事项办理结果的；
（四）依照法定职责属于本机关受理、办理的信访事项，推诿、敷衍、拖延的；
（五）不执行信访事项处理、复查、复核意见的；
（六）虚报信访工作情况和统计数据的；
（七）其他需要督查督办的事项。
收到改进工作建议的机关应当在规定时限内书面反馈情况，未采纳建议的，应当在收到建议之日起三十日内说明理由。
督查督办可以按照有关规定采取阅卷审查、听取汇报、实地调查、约见信访人等方式进行。
日数余量 · 「三十日内」
-/
def check_1c2cf33144fc_50 := remaining .day 30
theorem rule_1c2cf33144fc_50 (used : Nat) :
    (∃ r : Int, check_1c2cf33144fc_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1c2cf33144fc_50 .day 29, check_1c2cf33144fc_50 .day 30, check_1c2cf33144fc_50 .day 31, check_1c2cf33144fc_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第五十四条　信访人应当遵守法律、法规和有关规定，不得有下列行为：
（一）在国家机关办公场所周围、公共场所非法聚集，围堵、冲击国家机关，拦截公务车辆，堵塞、阻断交通，或者以自杀、自残相威胁；
（二）携带危险物品、管制器具；
（三）纠缠、侮辱、威胁、殴打国家机关工作人员，或者非法限制他人人身自由；
（四）在信访接待场所滋事、滞留，或者将生活不能自理的人弃留在信访接待场所；
（五）采用走访形式在非接待场所提出信访事项；
（六）煽动、串联、胁迫、以财物诱使、幕后操纵他人信访，或者以信访为名借机敛财；
（七）通过网络或者其他媒体制作、复制、传播有关信访事项的虚假信息；
（八）扰乱公共秩序、妨害国家和公共安全的其他行为。
禁止行为 · 「信访人应当遵守法律、法规和有关规定，不得有下列行为：」
-/
def check_1c2cf33144fc_54 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1c2cf33144fc_54 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1c2cf33144fc_54 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1c2cf33144fc_54, and_assoc]
example : (check_1c2cf33144fc_54 false false false false false false false false, check_1c2cf33144fc_54 false false false false false false false true, check_1c2cf33144fc_54 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第二十一条　路内停车泊位按照以下程序设置：
（一）区县（自治县）城市管理部门会同本级公安机关，根据停车场专项规划拟定初步设置方案。初步设置方案应当包括施划地点、停车时段、停车种类、泊位数量、设置标准、收费标准和智能管理措施等事项。
（二）区县（自治县）城市管理部门应当通过政府网站和在设置点周边设公示牌等方式向社会公示初步设置方案，征求有关单位和个人意见，公示期不少于七日。
（三）区县（自治县）城市管理部门应当采纳合理意见和建议，按照修改程序对设置方案进行完善，并在征集意见结束后二十日内，联合公安机关将设置方案向社会公告后，施划路内停车泊位。
（四）中心城区路内停车泊位的设置方案由市城市管理部门会同市公安机关进行审核。
日数余量 · 「二十日内」
-/
def check_6771ebc2688f_21 := remaining .day 20
theorem rule_6771ebc2688f_21 (used : Nat) :
    (∃ r : Int, check_6771ebc2688f_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6771ebc2688f_21 .day 19, check_6771ebc2688f_21 .day 20, check_6771ebc2688f_21 .day 21, check_6771ebc2688f_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第三十一条　公共停车场管理者应当在停车场投入使用后三十日内，持下列材料报所在区县（自治县）城市管理部门备案：
（一）自然人、法人和非法人组织身份证明；
（二）场地合法使用材料；
（三）停车场设施清单和交通组织图，包括出入口、标志标线、停车泊位设置等内容；
（四）运营服务管理制度和应急处置预案。
使用机械设备的，还应当提供特种设备使用登记证书。
停车场管理者对其提供材料的真实性、完整性负责。
日数余量 · 「三十日内」
-/
def check_6771ebc2688f_31 := remaining .day 30
theorem rule_6771ebc2688f_31 (used : Nat) :
    (∃ r : Int, check_6771ebc2688f_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6771ebc2688f_31 .day 29, check_6771ebc2688f_31 .day 30, check_6771ebc2688f_31 .day 31, check_6771ebc2688f_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第三十二条　公共停车场备案事项发生变更的，其管理者应当于备案事项变更之日起二十个工作日内重新办理备案手续。停止运营服务的，应当提前二十个工作日向社会公告，并告知原备案机关，同时撤除停车场标志标线。
工作日数余量 · 「二十个工作日内」
-/
def check_6771ebc2688f_32 := remaining .workday 20
theorem rule_6771ebc2688f_32 (used : Nat) :
    (∃ r : Int, check_6771ebc2688f_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_6771ebc2688f_32 .workday 19, check_6771ebc2688f_32 .workday 20, check_6771ebc2688f_32 .workday 21, check_6771ebc2688f_32 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第四十六条　违反本条例规定，新建、改建、扩建公共停车场、专用停车场有下列情形之一，由城市管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款：
（一）未按照规范设置停车场标志牌、交通标志、弯道安全照视镜、车轮定位器等交通安全管理设施，未划定交通标线、泊位标线，并对泊位实施编号管理的；
（二）停车场出入口直接与市政道路连接，未经批准在道路红线内设置道闸的；
（三）未进行地面硬化和防滑处理，地面未保持坚实、平整的；
（四）未设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其正常运行的；
（五）未按照相关标准配置必要的通风、照明、排水、通讯、防尘降噪等设施，并保障其正常运行的。
本条例施行前建设完成的停车场有前款情形，存在安全隐患，经责令整改，逾期未改正的，按照前款规定处罚。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6771ebc2688f_46 := inBand 500000 3000000
theorem rule_6771ebc2688f_46 (fen : Nat) :
    check_6771ebc2688f_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6771ebc2688f_46 499999, check_6771ebc2688f_46 500000, check_6771ebc2688f_46 3000000, check_6771ebc2688f_46 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第四十七条　违反本条例规定，向社会提供经营服务的临时停车场有下列情形之一，由城市管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款：
（一）未设置停车场标志牌、交通标志，未划定交通标线、泊位标线的；
（二）停车场出入口直接与市政道路连接，未经批准在道路红线内设置道闸的；
（三）未进行地面防滑处理，地面未保持坚实、平整的；
（四）未设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其正常运行的；
（五）需经人行道驶入停车，未按照规定标准对人行道实施硬化的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6771ebc2688f_47 := inBand 500000 3000000
theorem rule_6771ebc2688f_47 (fen : Nat) :
    check_6771ebc2688f_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6771ebc2688f_47 499999, check_6771ebc2688f_47 500000, check_6771ebc2688f_47 3000000, check_6771ebc2688f_47 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第四十八条　违反本条例规定，向社会提供经营服务的停车场管理者或者信息服务企业未按照有关规定和技术标准，将停车数据信息实时接入智慧停车应用的，由城市管理部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_6771ebc2688f_48 := inBand 500000 1000000
theorem rule_6771ebc2688f_48 (fen : Nat) :
    check_6771ebc2688f_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6771ebc2688f_48 499999, check_6771ebc2688f_48 500000, check_6771ebc2688f_48 1000000, check_6771ebc2688f_48 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第五十条　违反本条例规定，向社会提供经营服务的停车场管理者有下列情形之一，由城市管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款：
（一）未在停车场入口显著位置明示停车场名称、收费标准、泊位数量、运营时间、监督投诉电话和实时余位数量等信息的；
（二）在按照标准设置的车位数量范围内拒绝接受车辆停放的；
（三）未按照规定妥善保管视频监控记录的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6771ebc2688f_50 := inBand 100000 500000
theorem rule_6771ebc2688f_50 (fen : Nat) :
    check_6771ebc2688f_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6771ebc2688f_50 99999, check_6771ebc2688f_50 100000, check_6771ebc2688f_50 500000, check_6771ebc2688f_50 500001) =
    (false, true, true, false) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第五十二条　违反本条例规定，路内停车泊位管理者将路内停车泊位固定给单位或者个人使用的，由城市管理部门责令限期改正，并处每个泊位五百元以上一千元以下罚款；逾期未改正的，处每个泊位五千元罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6771ebc2688f_52 := inBand 50000 100000
theorem rule_6771ebc2688f_52 (fen : Nat) :
    check_6771ebc2688f_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6771ebc2688f_52 49999, check_6771ebc2688f_52 50000, check_6771ebc2688f_52 100000, check_6771ebc2688f_52 100001) =
    (false, true, true, false) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第五十六条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_6771ebc2688f_56 := reached 20250701
theorem rule_6771ebc2688f_56 (d : Nat) (h : check_6771ebc2688f_56 d) (later : Nat) (le : d ≤ later) :
    check_6771ebc2688f_56 later := reached_later h le
example : ¬ check_6771ebc2688f_56 20250630 ∧ check_6771ebc2688f_56 20250701 := by
  unfold check_6771ebc2688f_56 reached
  decide

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文
第十三条　烟草制品、电子烟销售者应当在销售场所的醒目位置设置吸烟有害健康和禁止向未成年人出售烟草制品的标识。
烟草制品、电子烟销售者不得有下列行为：
（一）向未成年人销售烟草制品或者电子烟；
（二）让未成年人销售烟草制品或者电子烟；
（三）在中小学校、托幼机构、儿童福利院、少年宫、青少年活动中心等以未成年人为主要活动人群的公共场所门口五十米范围内销售烟草制品或者电子烟。
禁止行为 · 「烟草制品、电子烟销售者不得有下列行为：」
-/
def check_7f803890da3c_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7f803890da3c_13 (x1 x2 x3 : Bool) :
    check_7f803890da3c_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7f803890da3c_13, and_assoc]
example : (check_7f803890da3c_13 false false false, check_7f803890da3c_13 false false true, check_7f803890da3c_13 true false false) =
    (false, true, true) := by decide

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文
第二十条　公共场所经营者或者管理者违反本条例规定，不设置吸烟区又不禁止吸烟的，由相关监督管理部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
违反本条例规定，吸烟区的设置不符合要求的，由相关监督管理部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7f803890da3c_20 := inBand 500000 2000000
theorem rule_7f803890da3c_20 (fen : Nat) :
    check_7f803890da3c_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7f803890da3c_20 499999, check_7f803890da3c_20 500000, check_7f803890da3c_20 2000000, check_7f803890da3c_20 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文
第二十三条　违反本条例规定，在大众传播媒介或者公共场所、公共交通工具、户外发布烟草广告，或者向未成年人发送任何形式的烟草广告，或者利用其他商品或者服务的广告、公益广告，宣传烟草制品名称、商标、包装、装潢以及类似内容，或者以烟草企业名称、烟草制品名称开展冠名活动的，由市场监督管理部门依照《中华人民共和国广告法》的规定予以处罚。
违反本条例规定，以慈善、公益、环保事业的名义，或者以"品牌延伸""品牌共享"等其他方式进行烟草促销的，由市场监督管理部门给予警告，责令改正，并处二千元以上一万元以下罚款；逾期不改正的，处一万元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7f803890da3c_23 := inBand 200000 1000000
theorem rule_7f803890da3c_23 (fen : Nat) :
    check_7f803890da3c_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7f803890da3c_23 199999, check_7f803890da3c_23 200000, check_7f803890da3c_23 1000000, check_7f803890da3c_23 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文
第二十五条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_7f803890da3c_25 := reached 20210101
theorem rule_7f803890da3c_25 (d : Nat) (h : check_7f803890da3c_25 d) (later : Nat) (le : d ≤ later) :
    check_7f803890da3c_25 later := reached_later h le
example : ¬ check_7f803890da3c_25 20201231 ∧ check_7f803890da3c_25 20210101 := by
  unfold check_7f803890da3c_25 reached
  decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第二十一条　公共汽车客运经营实行许可制度，经营企业应当依法取得道路运输经营许可证。
从事公共汽车客运经营应当符合下列条件：
（一）具有企业法人资格；
（二）具有符合线路经营要求的客运车辆和固定资产；
（三）有良好的信用信息记录、财务状况；
（四）有可行的经营方案和安全管理措施；
（五）法律、法规规定的其他条件。
全部条件 · 「从事公共汽车客运经营应当符合下列条件：」
-/
def check_e8bbcef12b25_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_e8bbcef12b25_21 (x1 x2 x3 x4 x5 : Bool) :
    check_e8bbcef12b25_21 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_e8bbcef12b25_21, and_assoc]
example : (check_e8bbcef12b25_21 true true true true true, check_e8bbcef12b25_21 true true true true false, check_e8bbcef12b25_21 false true true true true) =
    (true, false, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第四十六条　禁止下列危害公共汽车客运服务设施功能和安全的行为：
（一）破坏、盗窃公共汽车客运服务设施；
（二）损坏、覆盖公共汽车客运服务设施及其保护标识，在电车架线杆、馈线安全保护范围内修建建筑物、构筑物或者堆放、悬挂物品，搭设管线、电（光）缆等；
（三）擅自覆盖、涂改、污损、毁坏站牌；
（四）向公共汽车客运服务设施投掷物品，倾倒污物；
（五）其他危害公共汽车客运服务设施功能和安全的行为。
禁止行为 · 「禁止下列危害公共汽车客运服务设施功能和安全的行为：」
-/
def check_e8bbcef12b25_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e8bbcef12b25_46 (x1 x2 x3 x4 x5 : Bool) :
    check_e8bbcef12b25_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e8bbcef12b25_46, and_assoc]
example : (check_e8bbcef12b25_46 false false false false false, check_e8bbcef12b25_46 false false false false true, check_e8bbcef12b25_46 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十条　交通主管部门和道路运输管理机构应当建立投诉、举报制度，公开举报电话、通信地址和电子邮箱，受理投诉、举报。
交通主管部门或者道路运输管理机构对受理的举报或者投诉应当在十五日内作出处理，并回复投诉、举报人。情况复杂的，应当在三十日内作出处理并回复。
日数余量 · 「十五日内」
-/
def check_e8bbcef12b25_50 := remaining .day 15
theorem rule_e8bbcef12b25_50 (used : Nat) :
    (∃ r : Int, check_e8bbcef12b25_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e8bbcef12b25_50 .day 14, check_e8bbcef12b25_50 .day 15, check_e8bbcef12b25_50 .day 16, check_e8bbcef12b25_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十一条　违反本条例第十三条规定，擅自占用、迁移、拆除公共汽车客运服务设施的，责令限期改正；逾期未改正的，对个人处二百元以上一千元以下罚款，对单位处三千元以上五千元以下罚款；情节严重的，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e8bbcef12b25_51 := inBand 20000 100000
theorem rule_e8bbcef12b25_51 (fen : Nat) :
    check_e8bbcef12b25_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e8bbcef12b25_51 19999, check_e8bbcef12b25_51 20000, check_e8bbcef12b25_51 100000, check_e8bbcef12b25_51 100001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十二条　违反本条例第二十二条、第二十三条规定，有下列行为之一的，责令停止经营，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得或者违法所得不足一万元的，处一万元以上五万元以下罚款：
（一）未经许可擅自从事公共汽车客运经营的；
（二）未取得线路经营权从事公共汽车客运线路运营的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e8bbcef12b25_52 := inBand 1000000 5000000
theorem rule_e8bbcef12b25_52 (fen : Nat) :
    check_e8bbcef12b25_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e8bbcef12b25_52 999999, check_e8bbcef12b25_52 1000000, check_e8bbcef12b25_52 5000000, check_e8bbcef12b25_52 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十三条　违反本条例第二十七条规定，经营企业将未经审验或者审验不合格的公共汽车客运车辆投入运营的，责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e8bbcef12b25_53 := inBand 1000000 5000000
theorem rule_e8bbcef12b25_53 (fen : Nat) :
    check_e8bbcef12b25_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e8bbcef12b25_53 999999, check_e8bbcef12b25_53 1000000, check_e8bbcef12b25_53 5000000, check_e8bbcef12b25_53 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十四条　违反本条例第二十八条规定，经营企业转让、出租、质押线路经营权或者将线路经营权交与其他单位或者个人经营的，责令改正，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得或者违法所得不足一万元的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e8bbcef12b25_54 := inBand 1000000 5000000
theorem rule_e8bbcef12b25_54 (fen : Nat) :
    check_e8bbcef12b25_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e8bbcef12b25_54 999999, check_e8bbcef12b25_54 1000000, check_e8bbcef12b25_54 5000000, check_e8bbcef12b25_54 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十五条　违反本条例第二十九条规定，经营企业未按照线路特许经营协议要求提供连续服务，擅自暂停、终止经营的，责令改正；拒不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_e8bbcef12b25_55 := inBand 5000000 20000000
theorem rule_e8bbcef12b25_55 (fen : Nat) :
    check_e8bbcef12b25_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e8bbcef12b25_55 4999999, check_e8bbcef12b25_55 5000000, check_e8bbcef12b25_55 20000000, check_e8bbcef12b25_55 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十六条　违反本条例第三十条规定，经营企业合并、分立未向道路运输管理机构申请终止其原有线路经营权的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e8bbcef12b25_56 := inBand 100000 500000
theorem rule_e8bbcef12b25_56 (fen : Nat) :
    check_e8bbcef12b25_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e8bbcef12b25_56 99999, check_e8bbcef12b25_56 100000, check_e8bbcef12b25_56 500000, check_e8bbcef12b25_56 500001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十七条　违反本条例第三十四条规定，经营企业未遵守运营服务规定的，责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e8bbcef12b25_57 := inBand 1000000 5000000
theorem rule_e8bbcef12b25_57 (fen : Nat) :
    check_e8bbcef12b25_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e8bbcef12b25_57 999999, check_e8bbcef12b25_57 1000000, check_e8bbcef12b25_57 5000000, check_e8bbcef12b25_57 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十八条　违反本条例第三十六条规定，客运驾驶员等从业人员在运营服务时未遵守运营服务规定的，处五十元以上二百元以下罚款。
客运驾驶员有前款规定的违法行为，情节严重的，可以吊销驾驶员从业资格证。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e8bbcef12b25_58 := inBand 5000 20000
theorem rule_e8bbcef12b25_58 (fen : Nat) :
    check_e8bbcef12b25_58 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e8bbcef12b25_58 4999, check_e8bbcef12b25_58 5000, check_e8bbcef12b25_58 20000, check_e8bbcef12b25_58 20001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第五十九条　违反本条例第三十九条规定，经营企业未按照要求采取应急运输措施的，责令改正，处一万元以上三万元以下罚款；情节严重的，可以吊销道路运输经营许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e8bbcef12b25_59 := inBand 1000000 3000000
theorem rule_e8bbcef12b25_59 (fen : Nat) :
    check_e8bbcef12b25_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e8bbcef12b25_59 999999, check_e8bbcef12b25_59 1000000, check_e8bbcef12b25_59 3000000, check_e8bbcef12b25_59 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第六十条　违反本条例第四十二条第一款规定，经营企业未遵守安全生产规定的，责令改正，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款，并可以吊销道路运输经营许可证。
有关安全生产的法律、法规对前款规定的违法行为另有行政处罚规定的，适用其规定。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e8bbcef12b25_60 := inBand 1000000 3000000
theorem rule_e8bbcef12b25_60 (fen : Nat) :
    check_e8bbcef12b25_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e8bbcef12b25_60 999999, check_e8bbcef12b25_60 1000000, check_e8bbcef12b25_60 3000000, check_e8bbcef12b25_60 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第六十一条　违反本条例第四十四条规定，经营企业有下列行为之一的，责令限期改正；逾期未改正的，处三千元以上一万元以下罚款：
（一）未制定应急预案的；
（二）未定期演练的；
（三）未配备应急救援设备的。
有关突发事件的法律、法规对前款规定的违法行为另有行政处罚规定的，适用其规定。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_e8bbcef12b25_61 := inBand 300000 1000000
theorem rule_e8bbcef12b25_61 (fen : Nat) :
    check_e8bbcef12b25_61 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_e8bbcef12b25_61 299999, check_e8bbcef12b25_61 300000, check_e8bbcef12b25_61 1000000, check_e8bbcef12b25_61 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文
第三十条　在公园内禁止下列行为：
（一）设置户外商业性广告；
（二）破坏公园植被及景观，损毁公园花草树木、擅自进入草坪绿地；
（三）污损、毁坏公园设施、设备；
（四）擅自在公园内营火、烧烤、宿营；
（五）向公园倾倒杂物、垃圾及乱丢果皮、纸屑、烟头、塑料包装等废弃物；
（六）恐吓、捕捉和伤害受保护动物；
（七）喧闹滋事，妨碍公共安宁；
（八）非法携带枪支弹药、管制刀具、易燃易爆物品及其他危险品；
（九）法律法规禁止的其他行为。
禁止行为 · 「在公园内禁止下列行为：」
-/
def check_52d3e02b61e6_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_52d3e02b61e6_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_52d3e02b61e6_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_52d3e02b61e6_30, and_assoc]
example : (check_52d3e02b61e6_30 false false false false false false false false false, check_52d3e02b61e6_30 false false false false false false false false true, check_52d3e02b61e6_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文
第三十一条　对违反本条例规定，委托不具有相应资质等级的单位承担公园建设项目设计的，由城市园林绿化主管部门责令改正，造成损失的，依法承担赔偿责任，处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_52d3e02b61e6_31 := inBand 50000000 100000000
theorem rule_52d3e02b61e6_31 (fen : Nat) :
    check_52d3e02b61e6_31 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_52d3e02b61e6_31 49999999, check_52d3e02b61e6_31 50000000, check_52d3e02b61e6_31 100000000, check_52d3e02b61e6_31 100000001) =
    (false, true, true, false) := by decide

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文
第十条　有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚或者涉嫌犯罪尚未结案的；
（二）受过司法拘留、行政拘留的；
（三）因卖淫嫖娼、赌博受过治安管理处罚或者有吸毒史的；
（四）被开除公职、开除军籍，因严重违纪违规被辞退或者解除劳动关系的；
（五）被依法列入严重失信主体名单的；
（六）其他不适合从事警务辅助工作的情形。
任一情形 · 「有下列情形之一的，不得招聘为辅警：」
-/
def check_bbf1aaed97cc_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bbf1aaed97cc_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bbf1aaed97cc_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bbf1aaed97cc_10, and_assoc]
example : (check_bbf1aaed97cc_10 false false false false false false, check_bbf1aaed97cc_10 false false false false false true, check_bbf1aaed97cc_10 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文
第二十一条　辅警应当遵纪守法，服从指挥，忠于职守，不得有下列行为：
（一）散布有损国家声誉的言论，参加非法组织，参加旨在反对国家的集会、游行、示威等活动，参加罢工；
（二）泄露国家秘密、警务工作秘密，以及因履行职责知悉的个人隐私和商业秘密；
（三）弄虚作假，包庇、纵容违法犯罪活动；
（四）参与或者支持色情、吸毒、赌博等活动；
（五）体罚、虐待违法犯罪嫌疑人、违法人员、罪犯；
（六）违反有关规定参与禁止的网络传播行为或者网络活动；
（七）利用工作之便为自己或者他人谋取不正当利益；
（八）从事或者参与同履行职责相关的营利性活动；
（九）对群众态度蛮横、行为粗暴、故意刁难或者吃拿卡要；
（十）玩忽职守，不履行法定职责；
（十一）其他违法违纪的行为。
禁止行为 · 「辅警应当遵纪守法，服从指挥，忠于职守，不得有下列行为：」
-/
def check_bbf1aaed97cc_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_bbf1aaed97cc_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_bbf1aaed97cc_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_bbf1aaed97cc_21, and_assoc]
example : (check_bbf1aaed97cc_21 false false false false false false false false false false false, check_bbf1aaed97cc_21 false false false false false false false false false false true, check_bbf1aaed97cc_21 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第三十一条　在高速公路、高速公路用地范围内，禁止下列行为：
（一）非机动车、摩托车、拖拉机、轮式专用机械车、铁轮车、履带车和可能损害路面的机具行驶；
（二）利用非专用清障、救援车辆拖曳故障车、肇事车辆；
（三）随意上下乘客、装卸货物、停放车辆；
（四）在隔离栅内行走、滞留；
（五）设置棚房、摊点和经营修车、洗车、停车、加水、加油等业务。
禁止行为 · 「在高速公路、高速公路用地范围内，禁止下列行为：」
-/
def check_bd6e978d743a_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bd6e978d743a_31 (x1 x2 x3 x4 x5 : Bool) :
    check_bd6e978d743a_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bd6e978d743a_31, and_assoc]
example : (check_bd6e978d743a_31 false false false false false, check_bd6e978d743a_31 false false false false true, check_bd6e978d743a_31 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第五十九条　在村道建筑控制区内修建、扩建建筑物、地面构筑物的，由乡（镇）人民政府、街道办事处责令限期拆除；逾期不拆除的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_bd6e978d743a_59 := inBand 300000 3000000
theorem rule_bd6e978d743a_59 (fen : Nat) :
    check_bd6e978d743a_59 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_bd6e978d743a_59 299999, check_bd6e978d743a_59 300000, check_bd6e978d743a_59 3000000, check_bd6e978d743a_59 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第六十一条　进行涉路施工活动的建设单位有下列行为之一的，由公路管理机构责令停止违法行为，处一千元以上一万元以下罚款：
（一）未按照公路管理机构批准的路段和时间施工作业的；
（二）未制定施工路段现场管理方案或者交通组织方案的；
（三）未按照现场管理方案或者交通组织方案施工的；
（四）未规范设置施工标志或者安全设施的；
（五）未配备安全管理人员的；
（六）未公示施工时间和责任人的；
（七）未组织人员维护施工现场秩序，导致交通混乱的；
（八）施工作业完毕未清除公路上的障碍物或者消除安全隐患的。
任一情形 · 「进行涉路施工活动的建设单位有下列行为之一的，由公路管理机构责令停止违法行为，处一千元以上一万元以下罚款：」
-/
def check_bd6e978d743a_61 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_bd6e978d743a_61 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_bd6e978d743a_61 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_bd6e978d743a_61, and_assoc]
example : (check_bd6e978d743a_61 false false false false false false false false, check_bd6e978d743a_61 false false false false false false false true, check_bd6e978d743a_61 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第六十四条　在高速公路行驶摩托车或者随意上下乘客、装卸货物、停放车辆的，由公安机关交通管理部门责令停止违法行为，处警告或者二十元以上两百元以下罚款。
在高速公路、高速公路用地范围内设置棚房、摊点和经营修车、洗车、停车、加水、加油等业务的，由公路管理机构责令停止违法行为，处两百元以上两千元以下的罚款。
罚款区间 · 「二十元以上两百元以下罚款」
-/
def check_bd6e978d743a_64 := inBand 2000 20000
theorem rule_bd6e978d743a_64 (fen : Nat) :
    check_bd6e978d743a_64 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_bd6e978d743a_64 1999, check_bd6e978d743a_64 2000, check_bd6e978d743a_64 20000, check_bd6e978d743a_64 20001) =
    (false, true, true, false) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第六十六条　通行高速公路的车辆有下列情形之一的，由公路管理机构责令将车辆停放在指定地点接受处理，补交车辆通行费，处一千元以上五千元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：
（一）拒交车辆通行费的；
（二）强行冲卡的；
（三）故意堵塞收费道口的；
（四）故意损坏、屏蔽、调换通行卡或者使用伪造通行卡的；
（五）使用伪造、变造的通行费优惠证明文件的；
（六）冒充享受通行费减免政策车辆的；
（七）以非法方式妨碍或者干扰联网收费系统正常运行的；
（八）采取其他故意不交纳或者少交纳车辆通行费方式的。
拒不按照前款规定将车辆停放在指定地点的，由公路管理机构将车辆拖移至指定地点。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_bd6e978d743a_66 := inBand 100000 500000
theorem rule_bd6e978d743a_66 (fen : Nat) :
    check_bd6e978d743a_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bd6e978d743a_66 99999, check_bd6e978d743a_66 100000, check_bd6e978d743a_66 500000, check_bd6e978d743a_66 500001) =
    (false, true, true, false) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第六十七条　违反规定在应急车道内行驶或者停车的，由公安机关交通管理部门处警告或者二十元以上两百元以下罚款。
罚款区间 · 「二十元以上两百元以下罚款」
-/
def check_bd6e978d743a_67 := inBand 2000 20000
theorem rule_bd6e978d743a_67 (fen : Nat) :
    check_bd6e978d743a_67 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_bd6e978d743a_67 1999, check_bd6e978d743a_67 2000, check_bd6e978d743a_67 20000, check_bd6e978d743a_67 20001) =
    (false, true, true, false) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第六十八条　造成公路、公路附属设施损坏，拒不接受公路管理机构现场调查处理的，公路管理机构可以扣留车辆、工具。公路管理机构对被扣留的车辆、工具应当妥善保管，不得使用。
公路管理机构扣留车辆、工具的，应当当场出具凭证，并告知当事人在规定期限内到公路管理机构接受处理，处理完毕后，应当立即退还扣留的车辆、工具；逾期不接受处理，并且经公告三个月仍不来接受处理的，对扣留的车辆、工具，公路管理机构可以依法拍卖，所得价款扣除拍卖费用，抵扣应缴赔偿费及罚款后，不足部分继续追缴，超过部分余款退还当事人。
前两款规定涉及村道的，由乡（镇）人民政府、街道办事处负责实施。
对载有乘客、鲜活物品、危险物品等不宜暂扣的车辆，可以对驾驶人的驾驶证、车辆行驶证予以先行登记保存，且当场出具凭证，并在七日内作出处理决定。处理完毕后，应当立即退还驾驶人的驾驶证、车辆行驶证。
日数余量 · 「七日内」
-/
def check_bd6e978d743a_68 := remaining .day 7
theorem rule_bd6e978d743a_68 (used : Nat) :
    (∃ r : Int, check_bd6e978d743a_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bd6e978d743a_68 .day 6, check_bd6e978d743a_68 .day 7, check_bd6e978d743a_68 .day 8, check_bd6e978d743a_68 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第十一条　重点管理区内个人养犬的，每户可以饲养一只；自登记之日起一年内无违法养犬行为记录的，可以申请再饲养一只，但饲养总数不得超过两只。
重点管理区犬只繁育幼犬的，养犬人应当在幼犬出生后九十日内，将超过限养数量的犬只送交符合条件的其他个人、单位或者犬只收容留检场所。
本条第一款规定的每户，按照固定住所进行认定。
日数余量 · 「九十日内」
-/
def check_94ba3c592b64_11 := remaining .day 90
theorem rule_94ba3c592b64_11 (used : Nat) :
    (∃ r : Int, check_94ba3c592b64_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_94ba3c592b64_11 .day 89, check_94ba3c592b64_11 .day 90, check_94ba3c592b64_11 .day 91, check_94ba3c592b64_11 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第十五条　重点管理区内养犬人、一般管理区内单位养犬人应当自幼犬出生满九十日起十五日内或者饲养之日起五日内，携带犬只到动物诊疗机构注射狂犬病疫苗，动物诊疗机构依法出具免疫证明，并通过养犬管理信息系统录入免疫信息。
一般管理区内，乡镇人民政府、街道办事处应当按照便民原则，组织实施犬只狂犬病强制免疫工作，发放免疫证明；养犬人也可以到动物诊疗机构进行犬只免疫。
养犬人应当在免疫有效期满前，再次为犬只进行狂犬病疫苗免疫接种。
日数余量 · 「自幼犬出生满九十日起十五日内或者饲养之日起五日内」
-/
def check_94ba3c592b64_15 := remaining .day 5
theorem rule_94ba3c592b64_15 (used : Nat) :
    (∃ r : Int, check_94ba3c592b64_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_94ba3c592b64_15 .day 4, check_94ba3c592b64_15 .day 5, check_94ba3c592b64_15 .day 6, check_94ba3c592b64_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第十七条　本市实行养犬登记制度。
养犬人应当自免疫完成之日起五日内通过养犬管理信息系统或者现场办理等方式向所在地公安机关申请养犬登记。
一般管理区内，乡镇人民政府、街道办事处应当在组织实施犬只狂犬病强制免疫工作时，协助办理养犬登记。
日数余量 · 「自免疫完成之日起五日内」
-/
def check_94ba3c592b64_17 := remaining .day 5
theorem rule_94ba3c592b64_17 (used : Nat) :
    (∃ r : Int, check_94ba3c592b64_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_94ba3c592b64_17 .day 4, check_94ba3c592b64_17 .day 5, check_94ba3c592b64_17 .day 6, check_94ba3c592b64_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第十九条　公安机关自收到申请材料之日起七个工作日内进行审核。符合养犬条件的，发放养犬登记证明；不符合养犬条件的，不予登记并说明理由。需要对犬只是否属于禁养犬只种类目录进行核实的，审核时间可以延长三个工作日。
对于重点管理区内养犬人以及一般管理区内单位养犬人经登记饲养的犬只，应当发放犬牌。
公安机关可以通过发放电子养犬登记证明、邮寄犬牌等方式为养犬人提供便利。
工作日数余量 · 「自收到申请材料之日起七个工作日内」
-/
def check_94ba3c592b64_19 := remaining .workday 7
theorem rule_94ba3c592b64_19 (used : Nat) :
    (∃ r : Int, check_94ba3c592b64_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_94ba3c592b64_19 .workday 6, check_94ba3c592b64_19 .workday 7, check_94ba3c592b64_19 .workday 8, check_94ba3c592b64_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第二十一条　养犬人的姓名、地址、联系方式变更的，养犬人应当自变更之日起十五日内到公安机关或者通过养犬管理信息系统进行变更登记。
日数余量 · 「自变更之日起十五日内」
-/
def check_94ba3c592b64_21 := remaining .day 15
theorem rule_94ba3c592b64_21 (used : Nat) :
    (∃ r : Int, check_94ba3c592b64_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_94ba3c592b64_21 .day 14, check_94ba3c592b64_21 .day 15, check_94ba3c592b64_21 .day 16, check_94ba3c592b64_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第二十二条　养犬人有下列情形之一的，应当在七日内向公安机关办理注销登记：
（一）转让犬只或者将犬只送交犬只收容留检场所不再饲养的；
（二）犬只死亡或者失踪的。
犬只被依法没收的，公安机关应当注销其养犬登记证明。
犬只被注销登记的，养犬管理信息系统应当保存原始养犬管理档案信息。
日数余量 · 「七日内」
-/
def check_94ba3c592b64_22 := remaining .day 7
theorem rule_94ba3c592b64_22 (used : Nat) :
    (∃ r : Int, check_94ba3c592b64_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_94ba3c592b64_22 .day 6, check_94ba3c592b64_22 .day 7, check_94ba3c592b64_22 .day 8, check_94ba3c592b64_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第二十三条　犬只电子标识损毁或者遗失的，养犬人应当按照本条例第十六条规定重新进行犬只个体识别。
养犬登记证明、犬牌损坏或者遗失的，养犬人应当自损坏或者遗失之日起十五日内向公安机关申请补发。
日数余量 · 「自损坏或者遗失之日起十五日内」
-/
def check_94ba3c592b64_23 := remaining .day 15
theorem rule_94ba3c592b64_23 (used : Nat) :
    (∃ r : Int, check_94ba3c592b64_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_94ba3c592b64_23 .day 14, check_94ba3c592b64_23 .day 15, check_94ba3c592b64_23 .day 16, check_94ba3c592b64_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第三十四条　对收容的流浪犬只，收容留检场所应当及时核查养犬人的信息，能够查明养犬人的，应当及时通知养犬人认领。
养犬人应当自收到通知之日起十日内认领犬只，并承担犬只饲养、医疗等费用；养犬人逾期不认领的，犬只按照无主犬只处理。
无法查明养犬人的流浪犬只，经公告七日后无人认领的，依法按照无主犬只处理。
日数余量 · 「自收到通知之日起十日内」
-/
def check_94ba3c592b64_34 := remaining .day 10
theorem rule_94ba3c592b64_34 (used : Nat) :
    (∃ r : Int, check_94ba3c592b64_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_94ba3c592b64_34 .day 9, check_94ba3c592b64_34 .day 10, check_94ba3c592b64_34 .day 11, check_94ba3c592b64_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第三十八条　违反本条例规定，重点管理区内个人饲养犬只超过限养数量的，由公安机关责令限期改正；逾期未改正的，处二百元以上一千元以下罚款，并可以没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_94ba3c592b64_38 := inBand 20000 100000
theorem rule_94ba3c592b64_38 (fen : Nat) :
    check_94ba3c592b64_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_94ba3c592b64_38 19999, check_94ba3c592b64_38 20000, check_94ba3c592b64_38 100000, check_94ba3c592b64_38 100001) =
    (false, true, true, false) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第四十条　饲养犬只未按照本条例规定进行登记、变更登记的，由公安机关责令限期改正；逾期未改正的，处一百元以上五百元以下的罚款，并可以没收犬只。
以虚假理由或者材料骗取养犬登记证明的，由公安机关予以撤销，并处警告或者两百元以上一千元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_94ba3c592b64_40 := inBand 10000 50000
theorem rule_94ba3c592b64_40 (fen : Nat) :
    check_94ba3c592b64_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_94ba3c592b64_40 9999, check_94ba3c592b64_40 10000, check_94ba3c592b64_40 50000, check_94ba3c592b64_40 50001) =
    (false, true, true, false) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第四十一条　故意损坏或者故意拆除已植入的犬只电子标识，由公安机关责令限期改正；逾期未改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_94ba3c592b64_41 := inBand 50000 200000
theorem rule_94ba3c592b64_41 (fen : Nat) :
    check_94ba3c592b64_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_94ba3c592b64_41 49999, check_94ba3c592b64_41 50000, check_94ba3c592b64_41 200000, check_94ba3c592b64_41 200001) =
    (false, true, true, false) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第四十二条　违反规定饲养、管理犬只，按照下列规定处罚：
（一）违反本条例第二十六条第一项、第二项、第十一项规定的，由公安机关处警告或者二百元以下罚款；情节严重的，处二百元以上五百元以下罚款；构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
（二）违反本条例第二十六条第三项、第十二项规定的，由公安机关依法给予治安管理处罚。
（三）违反本条例第二十六条第四项至第十项规定的，由公安机关处警告或者一百元以上五百元以下的罚款；情节严重的，处五百元以上一千元以下的罚款。
（四）违反本条例第二十六条第十三项规定的，由城市管理部门处警告、通报批评或者一百元以下的罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_94ba3c592b64_42 := inBand 20000 50000
theorem rule_94ba3c592b64_42 (fen : Nat) :
    check_94ba3c592b64_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_94ba3c592b64_42 19999, check_94ba3c592b64_42 20000, check_94ba3c592b64_42 50000, check_94ba3c592b64_42 50001) =
    (false, true, true, false) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第四十三条　犬只给他人人身、财产造成损害的，养犬人或者管理人应当依法承担民事责任。遗弃、逃逸犬只在遗弃、逃逸期间造成他人损害的，由原养犬人或者管理人依法承担侵权责任。
犬只给他人人身造成伤害，养犬人或者管理人应当立即将伤者送医疗机构诊治。不及时将伤者送医疗机构诊治的，现场处理的人民警察可以责令立即改正；拒不改正的，由公安机关处五百元以上一千元以下的罚款。
养犬人或者管理人违反本条例规定，未对犬只采取安全措施，致使犬只给他人造成伤害的，由公安机关处一千元以下罚款；情节较重的，处五日以上十日以下拘留。
有严重伤人记录的犬只，由公安机关责令养犬人送至犬只收容留检场所，所需费用由养犬人承担。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_94ba3c592b64_43 := inBand 50000 100000
theorem rule_94ba3c592b64_43 (fen : Nat) :
    check_94ba3c592b64_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_94ba3c592b64_43 49999, check_94ba3c592b64_43 50000, check_94ba3c592b64_43 100000, check_94ba3c592b64_43 100001) =
    (false, true, true, false) := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第四十六条　有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他责任人员依法给予处分：
（一）不依法履行犬只防疫、登记、流浪犬只控制和处置、捕灭狂犬、违法养犬行为处理等职责或者相互推诿的；
（二）不按规定登记或者故意拖延的；
（三）对群众投诉、举报不及时处理的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_94ba3c592b64_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_94ba3c592b64_46 (x1 x2 x3 x4 : Bool) :
    check_94ba3c592b64_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_94ba3c592b64_46, and_assoc]
example : (check_94ba3c592b64_46 false false false false, check_94ba3c592b64_46 false false false true, check_94ba3c592b64_46 true false false false) =
    (false, true, true) := by decide

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文
第六十七条　违反本条例第二十条规定，擅自改变政府投资、资助、配套建设的养老服务设施使用性质的，由民政部门责令限期改正；逾期不改正的，责令退回补贴、补助资金，并处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
违反本条例第二十条规定，侵占、破坏、擅自拆除养老服务设施的，由民政部门责令限期改正、恢复原状；逾期不改正的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d1e863f783fb_67 := inBand 1000000 3000000
theorem rule_d1e863f783fb_67 (fen : Nat) :
    check_d1e863f783fb_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d1e863f783fb_67 999999, check_d1e863f783fb_67 1000000, check_d1e863f783fb_67 3000000, check_d1e863f783fb_67 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文
第七十一条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_d1e863f783fb_71 := reached 20260701
theorem rule_d1e863f783fb_71 (d : Nat) (h : check_d1e863f783fb_71 d) (later : Nat) (le : d ≤ later) :
    check_d1e863f783fb_71 later := reached_later h le
example : ¬ check_d1e863f783fb_71 20260630 ∧ check_d1e863f783fb_71 20260701 := by
  unfold check_d1e863f783fb_71 reached
  decide

/- 《重庆市军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
原文
第二十八条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_4f5cb70ea65d_28 := reached 20260801
theorem rule_4f5cb70ea65d_28 (d : Nat) (h : check_4f5cb70ea65d_28 d) (later : Nat) (le : d ≤ later) :
    check_4f5cb70ea65d_28 later := reached_later h le
example : ¬ check_4f5cb70ea65d_28 20260731 ∧ check_4f5cb70ea65d_28 20260801 := by
  unfold check_4f5cb70ea65d_28 reached
  decide

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文
第三十二条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_ad3359e67892_32 := reached 20260701
theorem rule_ad3359e67892_32 (d : Nat) (h : check_ad3359e67892_32 d) (later : Nat) (le : d ≤ later) :
    check_ad3359e67892_32 later := reached_later h le
example : ¬ check_ad3359e67892_32 20260630 ∧ check_ad3359e67892_32 20260701 := by
  unfold check_ad3359e67892_32 reached
  decide

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文
第十四条　农村集体经济组织对外投资或者转让、发包、租赁农村集体资产等，应当签订书面合同，并于合同签订之日起十五日内存档。
对金额较大、履行期限较长的合同，农村集体经济组织应当在合同签订前提交乡镇人民政府、街道办事处组织开展风险评估。金额较大、履行期限较长的具体标准由区县（自治县）农业农村主管部门会同有关部门制定。
农村集体经济组织应当定期检查合同履行及价款结算情况。
鼓励农村集体经济组织委托法律顾问进行合同审查。
日数余量 · 「十五日内」
-/
def check_10fd189dace9_14 := remaining .day 15
theorem rule_10fd189dace9_14 (used : Nat) :
    (∃ r : Int, check_10fd189dace9_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_10fd189dace9_14 .day 14, check_10fd189dace9_14 .day 15, check_10fd189dace9_14 .day 16, check_10fd189dace9_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文
第三十一条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_10fd189dace9_31 := reached 20260601
theorem rule_10fd189dace9_31 (d : Nat) (h : check_10fd189dace9_31 d) (later : Nat) (le : d ≤ later) :
    check_10fd189dace9_31 later := reached_later h le
example : ¬ check_10fd189dace9_31 20260531 ∧ check_10fd189dace9_31 20260601 := by
  unfold check_10fd189dace9_31 reached
  decide

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文
第四十四条　违反本条例第十三条规定，动物饲养场、动物屠宰加工场所未按照法律、行政法规和国家有关规定开展动物疫病自主检测或者委托符合法律、行政法规和国家有关规定的机构进行检测的，由市、区县（自治县）人民政府农业农村主管部门责令限期改正，处二百元以上一千元以下罚款；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_366746c519ba_44 := inBand 20000 100000
theorem rule_366746c519ba_44 (fen : Nat) :
    check_366746c519ba_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_366746c519ba_44 19999, check_366746c519ba_44 20000, check_366746c519ba_44 100000, check_366746c519ba_44 100001) =
    (false, true, true, false) := by decide

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文
第四十五条　违反本条例第三十三条规定，输入本市无规定动物疫病区的种用、乳用以外用于继续饲养的动物，以及市内跨区县（自治县）调运输入无规定动物疫病区的用于继续饲养的动物到达目的地后，未按照国家有关规定进行隔离观察的，由市、区县（自治县）人民政府农业农村主管部门责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_366746c519ba_45 := inBand 200000 1000000
theorem rule_366746c519ba_45 (fen : Nat) :
    check_366746c519ba_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_366746c519ba_45 199999, check_366746c519ba_45 200000, check_366746c519ba_45 1000000, check_366746c519ba_45 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文
第四十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_366746c519ba_46 := reached 20240101
theorem rule_366746c519ba_46 (d : Nat) (h : check_366746c519ba_46 d) (later : Nat) (le : d ≤ later) :
    check_366746c519ba_46 later := reached_later h le
example : ¬ check_366746c519ba_46 20231231 ∧ check_366746c519ba_46 20240101 := by
  unfold check_366746c519ba_46 reached
  decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第二十二条　  劳动者认为用人单位侵犯其劳动保障合法权益的，有权向人力资源社会保障主管部门投诉。投诉时应当提交投诉人的身份证明资料和投诉文书。以口头、信函、电子邮件等方式投诉的，投诉人应当自投诉之日起十个工作日内进行身份和投诉内容确认。
人力资源社会保障主管部门认为需要补正相关证据材料的，应当一次性书面告知投诉人补正。投诉人应当自收到补正通知书之日起十五个工作日内提交。
因同一事由引起的集体投诉，投诉人可以推选投诉代表，推选的代表最多不超过五人。
工作日数余量 · 「自投诉之日起十个工作日内」
-/
def check_4a656ddb1a62_22 := remaining .workday 10
theorem rule_4a656ddb1a62_22 (used : Nat) :
    (∃ r : Int, check_4a656ddb1a62_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4a656ddb1a62_22 .workday 9, check_4a656ddb1a62_22 .workday 10, check_4a656ddb1a62_22 .workday 11, check_4a656ddb1a62_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第三十条　  对违反劳动保障法律、法规的行为，应当自立案之日起六十个工作日内完成调查并作出处理决定；情况复杂的，经人力资源社会保障主管部门负责人批准，可以延长三十个工作日。
工作日数余量 · 「自立案之日起六十个工作日内」
-/
def check_4a656ddb1a62_30 := remaining .workday 60
theorem rule_4a656ddb1a62_30 (used : Nat) :
    (∃ r : Int, check_4a656ddb1a62_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_4a656ddb1a62_30 .workday 59, check_4a656ddb1a62_30 .workday 60, check_4a656ddb1a62_30 .workday 61, check_4a656ddb1a62_30 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第三十一条　  有下列情形之一的，经人力资源社会保障主管部门负责人批准，可以中止调查：
（一）案件涉及法律、法规适用问题，需要有权机关作出解释或者确认的；
（二）被调查人或者主要关系人员被限制人身自由、宣告失踪或者下落不明的；
（三）被调查的用人单位或者组织因撤销、解散、宣告破产等，暂未确定权利义务承受人的；
（四）以仲裁、行政复议或者诉讼等案件审理结果为依据，有关行政部门、组织或者人民法院正在审理的；
（五）投诉人无法联系或者其他法定事由，致使调查取证无法进行的；
（六）因自然灾害、不可抗力等原因，无法继续调查处理的；
（七）案件所涉及材料需要进行鉴定的；
（八）法律、法规规定可以中止调查的其他情形。
决定中止调查的，应当自决定之日起五个工作日内书面告知有关单位和人员。
中止情形消除后，应当恢复调查。调查处理期限自中止情形消除之日起继续计算。
工作日数余量 · 「自决定之日起五个工作日内」
-/
def check_4a656ddb1a62_31 := remaining .workday 5
theorem rule_4a656ddb1a62_31 (used : Nat) :
    (∃ r : Int, check_4a656ddb1a62_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4a656ddb1a62_31 .workday 4, check_4a656ddb1a62_31 .workday 5, check_4a656ddb1a62_31 .workday 6, check_4a656ddb1a62_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第三十二条　  立案后，发现用人单位违法情节轻微，且已改正的，经人力资源社会保障主管部门负责人批准，可以撤销案件。
立案后，发现有下列情形之一的，经人力资源社会保障主管部门负责人批准，应当撤销案件：
（一）违法事实不成立的；
（二）被调查人死亡或者被调查的用人单位或者组织依法宣告破产、解散，无权利义务承受人，且无财产可以分配的；
（三）投诉事项正在仲裁、诉讼过程中或者已经通过仲裁、诉讼等法定途径解决的；
（四）基于同一事实或者理由向两个或者两个以上有权处理的行政部门投诉，有关行政部门已受理或者正在处理的；
（五）原投诉事项已按规定处理完毕，投诉人基于同一事实和理由重复投诉的；
（六）违反劳动保障法律、法规行为在发生之日或者连续、继续状态终了之日起两年内未被发现，也未被举报投诉的。
决定撤销案件的，应当自决定之日起五个工作日内书面告知有关单位和人员。
工作日数余量 · 「自决定之日起五个工作日内」
-/
def check_4a656ddb1a62_32 := remaining .workday 5
theorem rule_4a656ddb1a62_32 (used : Nat) :
    (∃ r : Int, check_4a656ddb1a62_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4a656ddb1a62_32 .workday 4, check_4a656ddb1a62_32 .workday 5, check_4a656ddb1a62_32 .workday 6, check_4a656ddb1a62_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第三十三条　  作出行政处罚或者行政处理决定前，应当书面告知当事人依法享有陈述、申辩和听证权利。
当事人自收到权利告知书之日起五个工作日内未提交陈述申辩材料或者未申请听证的，视为放弃。
以口头形式陈述申辩意见或者要求听证的，人力资源社会保障主管部门应当如实记录，由当事人签字确认。不得因当事人申辩或者要求听证加重处罚。
作出行政处罚或者行政处理决定，应当告知用人单位依法享有申请行政复议或者提起行政诉讼的权利。
工作日数余量 · 「自收到权利告知书之日起五个工作日内」
-/
def check_4a656ddb1a62_33 := remaining .workday 5
theorem rule_4a656ddb1a62_33 (used : Nat) :
    (∃ r : Int, check_4a656ddb1a62_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4a656ddb1a62_33 .workday 4, check_4a656ddb1a62_33 .workday 5, check_4a656ddb1a62_33 .workday 6, check_4a656ddb1a62_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第三十六条　  有下列情形之一的，行政调解应当终止：
（一）一方当事人拒绝继续调解的；
（二）一方当事人无正当理由连续两次未按规定参加调解活动的；
（三）经调解，在十个工作日内无法达成一致意见的；
（四）人力资源社会保障主管部门认为应当终止调解的其他情形。
任一情形 · 「有下列情形之一的，行政调解应当终止：」
-/
def check_4a656ddb1a62_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4a656ddb1a62_36 (x1 x2 x3 x4 : Bool) :
    check_4a656ddb1a62_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4a656ddb1a62_36, and_assoc]
example : (check_4a656ddb1a62_36 false false false false, check_4a656ddb1a62_36 false false false true, check_4a656ddb1a62_36 true false false false) =
    (false, true, true) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第三十八条　  有下列情形之一的，人力资源社会保障主管部门可以结案：
（一）符合本条例第三十二条规定，决定撤销案件的；
（二）已履行行政处罚或者行政处理决定的；
（三）申请强制执行，人民法院已受理或者终结执行的；
（四）自愿撤回投诉申请、调解协议已履行完毕、投诉人死亡并无继承人且不需要继续调查处理的；
（五）责令改正违反劳动保障法律、法规的行为，因投诉人无法联系、无正当理由拒不配合或者拒不履行相关义务等致使被投诉单位无法改正违法行为，对被投诉单位依法可以不予行政处罚或者行政处理的；
（六）法律、法规规定可以结案的其他情形。
任一情形 · 「有下列情形之一的，人力资源社会保障主管部门可以结案：」
-/
def check_4a656ddb1a62_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4a656ddb1a62_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4a656ddb1a62_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4a656ddb1a62_38, and_assoc]
example : (check_4a656ddb1a62_38 false false false false false false, check_4a656ddb1a62_38 false false false false false true, check_4a656ddb1a62_38 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第三十九条　  人力资源社会保障主管部门制作限期整改指令书、行政处理决定书、行政处罚决定书等法律文书，应当在宣告后当场交付当事人；当事人不在场的，应当在七日内参照《中华人民共和国民事诉讼法》的有关规定送达。
因拖欠劳动报酬、未缴纳社会保险费等违反劳动保障法律、法规的行为引发群体性事件或者严重危害公共秩序的，可以在用人单位或者其法定代表人、主要负责人住所地、生产经营场所等张贴执法公告，并以拍照、录像等方式进行记录。公告期为十日，公告期满，视为送达。
日数余量 · 「七日内」
-/
def check_4a656ddb1a62_39 := remaining .day 7
theorem rule_4a656ddb1a62_39 (used : Nat) :
    (∃ r : Int, check_4a656ddb1a62_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4a656ddb1a62_39 .day 6, check_4a656ddb1a62_39 .day 7, check_4a656ddb1a62_39 .day 8, check_4a656ddb1a62_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第四十一条　  用人单位未按照本条例规定建立、保存用工档案的，由人力资源社会保障主管部门责令限期改正，逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4a656ddb1a62_41 := inBand 200000 2000000
theorem rule_4a656ddb1a62_41 (fen : Nat) :
    check_4a656ddb1a62_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4a656ddb1a62_41 199999, check_4a656ddb1a62_41 200000, check_4a656ddb1a62_41 2000000, check_4a656ddb1a62_41 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第四十四条　  未经批准，擅自处理被登记保存或者查封的资料或者物品的，由人力资源社会保障主管部门责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_4a656ddb1a62_44 := inBand 200000 1000000
theorem rule_4a656ddb1a62_44 (fen : Nat) :
    check_4a656ddb1a62_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4a656ddb1a62_44 199999, check_4a656ddb1a62_44 200000, check_4a656ddb1a62_44 1000000, check_4a656ddb1a62_44 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第十三条　  经审核，市、区县（自治县）卫生健康主管部门对不准予设置医疗机构的，应当书面告知申请人并说明理由。
对拟准予设置医疗机构的，应当向社会公示，公示期为五个工作日。公示无异议的，卫生健康主管部门应当在五个工作日内核发《设置医疗机构批准书》；公示有异议的，应当核实后核发《设置医疗机构批准书》或者作出不予核发的书面决定。
工作日数余量 · 「五个工作日内」
-/
def check_7f757487f8e1_13 := remaining .workday 5
theorem rule_7f757487f8e1_13 (used : Nat) :
    (∃ r : Int, check_7f757487f8e1_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7f757487f8e1_13 .workday 4, check_7f757487f8e1_13 .workday 5, check_7f757487f8e1_13 .workday 6, check_7f757487f8e1_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第十九条　变更《设置医疗机构批准书》中核准的医疗机构类别、规模、选址和诊疗科目的，应当重新申请办理设置审批手续。
变更《设置医疗机构批准书》中核准的前款规定以外的其他内容的，应当向原设置审批机关申请办理变更手续。市、区县（自治县）卫生健康主管部门应当自受理变更申请之日起十个工作日内进行审查并作出决定，决定不予变更的应当书面说明理由。
工作日数余量 · 「自治县）卫生健康主管部门应当自受理变更申请之日起十个工作日内」
-/
def check_7f757487f8e1_19 := remaining .workday 10
theorem rule_7f757487f8e1_19 (used : Nat) :
    (∃ r : Int, check_7f757487f8e1_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_7f757487f8e1_19 .workday 9, check_7f757487f8e1_19 .workday 10, check_7f757487f8e1_19 .workday 11, check_7f757487f8e1_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第二十四条　市、区县（自治县）卫生健康主管部门应当自受理执业许可申请之日起二十个工作日内，根据本条例和医疗机构基本标准进行审核。审核合格的，发给《医疗机构执业许可证》；审核不合格的，将审核结果书面通知申请人并说明理由。
工作日数余量 · 「自治县）卫生健康主管部门应当自受理执业许可申请之日起二十个工作日内」
-/
def check_7f757487f8e1_24 := remaining .workday 20
theorem rule_7f757487f8e1_24 (used : Nat) :
    (∃ r : Int, check_7f757487f8e1_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_7f757487f8e1_24 .workday 19, check_7f757487f8e1_24 .workday 20, check_7f757487f8e1_24 .workday 21, check_7f757487f8e1_24 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第二十六条　 变更《医疗机构执业许可证》上的名称、地址、法定代表人或者主要负责人、诊疗科目、床位的，应当向原许可机关办理变更手续。
市、区县（自治县）卫生健康主管部门应当自受理变更申请之日起十个工作日内进行审查并作出决定，决定不予变更的应当书面说明理由。
工作日数余量 · 「自治县）卫生健康主管部门应当自受理变更申请之日起十个工作日内」
-/
def check_7f757487f8e1_26 := remaining .workday 10
theorem rule_7f757487f8e1_26 (used : Nat) :
    (∃ r : Int, check_7f757487f8e1_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_7f757487f8e1_26 .workday 9, check_7f757487f8e1_26 .workday 10, check_7f757487f8e1_26 .workday 11, check_7f757487f8e1_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第四十五条　  医疗机构及其医务人员在执业活动中禁止下列行为：
（一）收受患者及其家属钱物或者通过其他方式获取不正当利益；
（二）采取不正当手段，欺骗、误导、招揽患者就医；
（三）假借行医进行封建迷信活动，或者以其他非法手段骗取钱财；
（四）使用失效药品；
（五）使用不符合要求的消毒卫生用品；
（六）泄露在医疗执业活动中知悉的病人隐私；
（七）出具虚假医学证明；
（八）法律法规禁止的其他行为。
禁止行为 · 「医疗机构及其医务人员在执业活动中禁止下列行为：」
-/
def check_7f757487f8e1_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7f757487f8e1_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7f757487f8e1_45 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7f757487f8e1_45, and_assoc]
example : (check_7f757487f8e1_45 false false false false false false false false, check_7f757487f8e1_45 false false false false false false false true, check_7f757487f8e1_45 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第五十三条　卫生健康主管部门发现医疗机构有下列情形之一的，应当约谈法定代表人或者主要负责人：
（一）存在医疗质量安全隐患的；
（二）在一个年度内不良执业行为记分低于暂缓校验标准的；
（三）多次违法，但情节较轻的；
（四）其他确有必要约谈的情形。
任一情形 · 「卫生健康主管部门发现医疗机构有下列情形之一的，应当约谈法定代表人或者主要负责人：」
-/
def check_7f757487f8e1_53 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7f757487f8e1_53 (x1 x2 x3 x4 : Bool) :
    check_7f757487f8e1_53 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7f757487f8e1_53, and_assoc]
example : (check_7f757487f8e1_53 false false false false, check_7f757487f8e1_53 false false false true, check_7f757487f8e1_53 true false false false) =
    (false, true, true) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第五十六条　  医疗机构应当设立投诉电话、信箱、电子邮箱等，并在明显处所公布投诉管理部门、地点、接待时间及其联系方式。
医疗机构向投诉人反馈处理情况应当按照下列规定办理：
（一）对涉及收费、价格等能够当场核查处理的投诉事项，应当立即处理；
（二）对情况较复杂，需调查、核实或者需组织、协调相关部门共同研究的投诉事项，应当在十个工作日内完成。
工作日数余量 · 「十个工作日内」
-/
def check_7f757487f8e1_56 := remaining .workday 10
theorem rule_7f757487f8e1_56 (used : Nat) :
    (∃ r : Int, check_7f757487f8e1_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_7f757487f8e1_56 .workday 9, check_7f757487f8e1_56 .workday 10, check_7f757487f8e1_56 .workday 11, check_7f757487f8e1_56 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第六十一条　  违反本条例第二十八条第二款规定的，由卫生健康主管部门责令改正，没收违法所得，处三千元以上一万元以下罚款；造成严重后果的，吊销《医疗机构执业许可证》。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_7f757487f8e1_61 := inBand 300000 1000000
theorem rule_7f757487f8e1_61 (fen : Nat) :
    check_7f757487f8e1_61 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_7f757487f8e1_61 299999, check_7f757487f8e1_61 300000, check_7f757487f8e1_61 1000000, check_7f757487f8e1_61 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第六十三条　违反本条例第三十三条第二款规定的，由卫生健康主管部门责令改正，没收违法所得和药品、器械，处三千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款，并可吊销《医疗机构执业许可证》。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_7f757487f8e1_63 := inBand 300000 500000
theorem rule_7f757487f8e1_63 (fen : Nat) :
    check_7f757487f8e1_63 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_7f757487f8e1_63 299999, check_7f757487f8e1_63 300000, check_7f757487f8e1_63 500000, check_7f757487f8e1_63 500001) =
    (false, true, true, false) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第六十五条　违反本条例第三十八条规定的，由卫生健康主管部门责令其限期改正，并可以处以一万元以上十万元以下的罚款；情节严重的，吊销其《医疗机构执业许可证》或者责令其停止执业活动。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7f757487f8e1_65 := inBand 1000000 10000000
theorem rule_7f757487f8e1_65 (fen : Nat) :
    check_7f757487f8e1_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7f757487f8e1_65 999999, check_7f757487f8e1_65 1000000, check_7f757487f8e1_65 10000000, check_7f757487f8e1_65 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第六十七条　医务人员违反本条例第四十五条规定的，由卫生健康主管部门给予警告或者责令暂停六个月以上一年以下执业活动；情节严重的，吊销其执业证书；构成犯罪的，依法追究刑事责任。《中华人民共和国医师法》、《中华人民共和国药品管理法》另有规定的，适用其规定。
医疗机构违反本条例第四十五条第二项至第六项规定的，由卫生健康主管部门责令改正，没收违法所得，处一万元以上三万元以下罚款；情节严重的，吊销《医疗机构执业许可证》。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7f757487f8e1_67 := inBand 1000000 3000000
theorem rule_7f757487f8e1_67 (fen : Nat) :
    check_7f757487f8e1_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7f757487f8e1_67 999999, check_7f757487f8e1_67 1000000, check_7f757487f8e1_67 3000000, check_7f757487f8e1_67 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
原文
第七条　单位治安保卫人员应当具备下列条件：
（一）年龄十八周岁以上的中华人民共和国公民；
（二）具有安全保卫常识；
（三）身体健康，具有中学以上文化程度；
（四）遵纪守法，无违法犯罪记录。
全部条件 · 「单位治安保卫人员应当具备下列条件：」
-/
def check_3a84a58ef79c_7 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_3a84a58ef79c_7 (x1 x2 x3 x4 : Bool) :
    check_3a84a58ef79c_7 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_3a84a58ef79c_7, and_assoc]
example : (check_3a84a58ef79c_7 true true true true, check_3a84a58ef79c_7 true true true false, check_3a84a58ef79c_7 false true true true) =
    (true, false, false) := by decide

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文
第十一条　企业事业单位和民办非企业单位的工会应当采取多种形式组织职工对本单位执行厂务公开制度的情况进行经常性监督，并将职工的意见和建议及时反馈给单位厂务公开责任人。
企业事业单位和民办非企业单位的厂务公开责任人对工会反馈的意见和建议应当在三十日内给予答复或者说明，对其中需要整改的事项应当采取措施及时整改。
日数余量 · 「三十日内」
-/
def check_1a19c28aa345_11 := remaining .day 30
theorem rule_1a19c28aa345_11 (used : Nat) :
    (∃ r : Int, check_1a19c28aa345_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1a19c28aa345_11 .day 29, check_1a19c28aa345_11 .day 30, check_1a19c28aa345_11 .day 31, check_1a19c28aa345_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第二十九条　本市实行保护责任人制度。保护责任人按照下列规定确定：
（一）国家级历史文化名城的保护责任人为市人民政府。
（二）市级历史文化名城的保护责任人为所在地区县（自治县）人民政府。
（三）历史文化名镇、名村、街区，传统风貌区的保护责任人为所在地区县（自治县）人民政府；市、区县（自治县）人民政府设立了保护管理机构的，该机构按照批准的职责履行保护责任。
（四）历史建筑的所有权人为保护责任人；所有权人不明但有使用人的，使用人为保护责任人；所有权人不明且使用人不明的，区县（自治县）人民政府应当及时指定保护责任人。
乡（镇）人民政府或者街道办事处应当在历史建筑保护名录公布后十个工作日内将保护责任告知保护责任人。
工作日数余量 · 「十个工作日内」
-/
def check_ddf2fb5a196c_29 := remaining .workday 10
theorem rule_ddf2fb5a196c_29 (used : Nat) :
    (∃ r : Int, check_ddf2fb5a196c_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ddf2fb5a196c_29 .workday 9, check_ddf2fb5a196c_29 .workday 10, check_ddf2fb5a196c_29 .workday 11, check_ddf2fb5a196c_29 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第六十条　历史建筑保护责任人未按照本条例规定履行保护责任，造成历史建筑有损毁危险的，城乡规划主管部门应当责令限期履行保护责任；逾期不履行的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，费用由保护责任人承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ddf2fb5a196c_60 := inBand 5000000 10000000
theorem rule_ddf2fb5a196c_60 (fen : Nat) :
    check_ddf2fb5a196c_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ddf2fb5a196c_60 4999999, check_ddf2fb5a196c_60 5000000, check_ddf2fb5a196c_60 10000000, check_ddf2fb5a196c_60 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第六十一条　违反本条例规定，破坏预先保护对象的，由区县（自治县）人民政府责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，区县（自治县）人民政府可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ddf2fb5a196c_61 := inBand 5000000 10000000
theorem rule_ddf2fb5a196c_61 (fen : Nat) :
    check_ddf2fb5a196c_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ddf2fb5a196c_61 4999999, check_ddf2fb5a196c_61 5000000, check_ddf2fb5a196c_61 10000000, check_ddf2fb5a196c_61 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第六十三条　违反本条例规定，擅自设置、移动、遮挡、涂改或者损毁保护标志牌的，由城乡规划主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ddf2fb5a196c_63 := inBand 1000000 5000000
theorem rule_ddf2fb5a196c_63 (fen : Nat) :
    check_ddf2fb5a196c_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ddf2fb5a196c_63 999999, check_ddf2fb5a196c_63 1000000, check_ddf2fb5a196c_63 5000000, check_ddf2fb5a196c_63 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第六十五条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_ddf2fb5a196c_65 := reached 20180901
theorem rule_ddf2fb5a196c_65 (d : Nat) (h : check_ddf2fb5a196c_65 d) (later : Nat) (le : d ≤ later) :
    check_ddf2fb5a196c_65 later := reached_later h le
example : ¬ check_ddf2fb5a196c_65 20180831 ∧ check_ddf2fb5a196c_65 20180901 := by
  unfold check_ddf2fb5a196c_65 reached
  decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文
第三十八条　违反本条例第八条第三款规定，收受、承诺收受或者通过他人收受贿赂，为经营者谋取交易机会或者竞争优势的，由监督检查部门没收违法所得；单位违反的，可以并处十万元以上三百万元以下罚款；个人违反的，可以并处五万元以上五十万元以下罚款。法律、行政法规另有规定的，适用其规定。
罚款区间 · 「十万元以上三百万元以下罚款」
-/
def check_1e0c451093a7_38 := inBand 10000000 300000000
theorem rule_1e0c451093a7_38 (fen : Nat) :
    check_1e0c451093a7_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 290000000 :=
  offset_iff 10000000 300000000 fen (by decide)
example : (check_1e0c451093a7_38 9999999, check_1e0c451093a7_38 10000000, check_1e0c451093a7_38 300000000, check_1e0c451093a7_38 300000001) =
    (false, true, true, false) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文
第三十九条　经营者违反本条例第十四条规定，编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品声誉的，由监督检查部门责令停止违法行为、消除影响，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上三百万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_1e0c451093a7_39 := inBand 10000000 50000000
theorem rule_1e0c451093a7_39 (fen : Nat) :
    check_1e0c451093a7_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_1e0c451093a7_39 9999999, check_1e0c451093a7_39 10000000, check_1e0c451093a7_39 50000000, check_1e0c451093a7_39 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文
第四十二条　行业协会、商会违反本条例第三十条第二款的规定，组织从事不正当竞争行为的，由监督检查部门责令停止违法行为，有违法所得的，没收违法所得，可以并处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_1e0c451093a7_42 := inBand 5000000 20000000
theorem rule_1e0c451093a7_42 (fen : Nat) :
    check_1e0c451093a7_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_1e0c451093a7_42 4999999, check_1e0c451093a7_42 5000000, check_1e0c451093a7_42 20000000, check_1e0c451093a7_42 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文
第四十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_1e0c451093a7_43 := reached 20230101
theorem rule_1e0c451093a7_43 (d : Nat) (h : check_1e0c451093a7_43 d) (later : Nat) (le : d ≤ later) :
    check_1e0c451093a7_43 later := reached_later h le
example : ¬ check_1e0c451093a7_43 20221231 ∧ check_1e0c451093a7_43 20230101 := by
  unfold check_1e0c451093a7_43 reached
  decide

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文
第十二条　驻外人员有下列情形之一的，派出单位应当立即向国家安全机关报告，及时采取补救措施，并配合国家安全机关依法查处：
（一）可能被境外机构、组织、个人策动、引诱、胁迫、收买；
（二）在境外擅离职守、滞留不归；
（三）为境外窃取、刺探、收买、非法提供国家秘密或者情报以及其他关系国家安全和利益的文件、数据、资料、物品；
（四）参加间谍组织、敌对组织；
（五）其他可能涉嫌间谍行为的情形。
任一情形 · 「驻外人员有下列情形之一的，派出单位应当立即向国家安全机关报告，及时采取补救措施，并配合国家安全机关依法查处：」
-/
def check_60242b3cbdaf_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_60242b3cbdaf_12 (x1 x2 x3 x4 x5 : Bool) :
    check_60242b3cbdaf_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_60242b3cbdaf_12, and_assoc]
example : (check_60242b3cbdaf_12 false false false false false, check_60242b3cbdaf_12 false false false false true, check_60242b3cbdaf_12 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文
第二十六条　国家机关、人民团体、企业事业组织和其他社会组织违反本条例规定，在反间谍安全防范工作中有下列情形之一的，国家安全机关可以对负有责任的领导人员和直接责任人员向有关部门依法提出处分建议：
（一）因不履行或者不正确履行反间谍安全防范义务，致使本单位发生间谍、叛逃、窃密、泄密等危害国家安全案件、事件；
（二）因拒不改正或者未按照要求改正，导致重大隐患仍然存在；
（三）阻挠、干扰、拒不配合开展反间谍安全防范工作；
（四）拒不接受约谈；
（五）其他严重妨碍反间谍安全防范工作的情形。
任一情形 · 「国家机关、人民团体、企业事业组织和其他社会组织违反本条例规定，在反间谍安全防范工作中有下列情形之一的，国家安全机关可以对负有责任的领导人员和直接责任人员向有关部门依法提出处分建议：」
-/
def check_60242b3cbdaf_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_60242b3cbdaf_26 (x1 x2 x3 x4 x5 : Bool) :
    check_60242b3cbdaf_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_60242b3cbdaf_26, and_assoc]
example : (check_60242b3cbdaf_26 false false false false false, check_60242b3cbdaf_26 false false false false true, check_60242b3cbdaf_26 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文
第二十九条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_60242b3cbdaf_29 := reached 20230901
theorem rule_60242b3cbdaf_29 (d : Nat) (h : check_60242b3cbdaf_29 d) (later : Nat) (le : d ≤ later) :
    check_60242b3cbdaf_29 later := reached_later h le
example : ¬ check_60242b3cbdaf_29 20230831 ∧ check_60242b3cbdaf_29 20230901 := by
  unfold check_60242b3cbdaf_29 reached
  decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第十条　个人申请登记为司法鉴定人，有下列情形之一的，司法行政部门不予登记：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚；
（二）受过开除公职处分；
（三）被司法行政部门撤销司法鉴定人登记；
（四）无民事行为能力或者限制民事行为能力；
（五）法律法规规定的其他情形。
任一情形 · 「个人申请登记为司法鉴定人，有下列情形之一的，司法行政部门不予登记：」
-/
def check_7ec003e486ca_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7ec003e486ca_10 (x1 x2 x3 x4 x5 : Bool) :
    check_7ec003e486ca_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7ec003e486ca_10, and_assoc]
example : (check_7ec003e486ca_10 false false false false false, check_7ec003e486ca_10 false false false false true, check_7ec003e486ca_10 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第十一条　法人或者非法人组织、个人申请登记为司法鉴定机构或者司法鉴定人的，应当按照国家规定的司法鉴定登记事项和要求，向拟设立或者拟执业的司法鉴定机构所在地区县（自治县）司法行政部门提出申请，并提交相关材料。
申请材料齐全、符合法定形式的，区县（自治县）司法行政部门应当自接收材料之日起五个工作日内，将相关材料报送市司法行政部门审核。市司法行政部门应当自接收报送材料之日起十个工作日内完成审核，对符合条件的，准予登记，并自作出准予登记决定之日起五个工作日内向申请人颁发《司法鉴定许可证》《司法鉴定人执业证》；对不符合条件的，不予登记并书面说明理由。
工作日数余量 · 「自治县）司法行政部门应当自接收材料之日起五个工作日内」
-/
def check_7ec003e486ca_11 := remaining .workday 5
theorem rule_7ec003e486ca_11 (used : Nat) :
    (∃ r : Int, check_7ec003e486ca_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7ec003e486ca_11 .workday 4, check_7ec003e486ca_11 .workday 5, check_7ec003e486ca_11 .workday 6, check_7ec003e486ca_11 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第十四条　《司法鉴定许可证》《司法鉴定人执业证》自颁发之日起五年内有效；有效期限届满需要延续的，司法鉴定机构、司法鉴定人应当在有效期限届满三十日前提出延续申请。
司法鉴定登记事项发生变化的，司法鉴定机构、司法鉴定人应当自发生变化之日起三十日内提出变更申请。
延续登记和变更登记的申请条件和程序按照本条例第八条、第九条、第十条、第十一条、第十二条相关规定执行。
日数余量 · 「自发生变化之日起三十日内」
-/
def check_7ec003e486ca_14 := remaining .day 30
theorem rule_7ec003e486ca_14 (used : Nat) :
    (∃ r : Int, check_7ec003e486ca_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7ec003e486ca_14 .day 29, check_7ec003e486ca_14 .day 30, check_7ec003e486ca_14 .day 31, check_7ec003e486ca_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第十五条　司法鉴定机构有下列情形之一的，由市司法行政部门依法办理注销登记手续：
（一）依法申请终止从事司法鉴定业务；
（二）自愿解散或者停业；
（三）登记事项发生变化，不符合设立条件；
（四）《司法鉴定许可证》有效期限届满未延续；
（五）《司法鉴定许可证》被吊销；
（六）法律法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，由市司法行政部门依法办理注销登记手续：」
-/
def check_7ec003e486ca_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7ec003e486ca_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7ec003e486ca_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7ec003e486ca_15, and_assoc]
example : (check_7ec003e486ca_15 false false false false false false, check_7ec003e486ca_15 false false false false false true, check_7ec003e486ca_15 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第十六条　司法鉴定人有下列情形之一的，由市司法行政部门依法办理注销登记手续：
（一）依法申请终止从事司法鉴定业务；
（二）《司法鉴定人执业证》有效期限届满未延续；
（三）死亡或者丧失行为能力；
（四）因故意犯罪或者职务过失犯罪受到刑事处罚；
（五）受到开除公职处分；
（六）所在司法鉴定机构注销或者被撤销；
（七）《司法鉴定人执业证》被吊销；
（八）法律法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，由市司法行政部门依法办理注销登记手续：」
-/
def check_7ec003e486ca_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7ec003e486ca_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7ec003e486ca_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7ec003e486ca_16, and_assoc]
example : (check_7ec003e486ca_16 false false false false false false false false, check_7ec003e486ca_16 false false false false false false false true, check_7ec003e486ca_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第三十四条　司法鉴定机构应当自司法鉴定委托协议生效之日起三十个工作日内完成鉴定。司法鉴定机构与委托人对鉴定时限另有约定的，从其约定。
鉴定事项涉及复杂、疑难、特殊技术问题或者鉴定过程需要较长时间的，经本机构负责人批准，完成鉴定的时限可以延长，延长时限一般不得超过三十个工作日。鉴定时限延长的，应当及时告知委托人。
司法鉴定完成后，司法鉴定机构应当按照司法鉴定文书格式规范出具司法鉴定意见书，加盖司法鉴定机构的司法鉴定专用章并由司法鉴定人签名。
工作日数余量 · 「自司法鉴定委托协议生效之日起三十个工作日内」
-/
def check_7ec003e486ca_34 := remaining .workday 30
theorem rule_7ec003e486ca_34 (used : Nat) :
    (∃ r : Int, check_7ec003e486ca_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_7ec003e486ca_34 .workday 29, check_7ec003e486ca_34 .workday 30, check_7ec003e486ca_34 .workday 31, check_7ec003e486ca_34 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第四十九条　司法鉴定机构有下列情形之一的，由司法行政部门责令改正，给予警告；有违法所得的，没收违法所得；情节严重的，并处一万元以上三万元以下的罚款：
（一）擅自在登记的执业场所以外开展受理、代办等活动；
（二）无正当理由拒绝接受司法鉴定委托；
（三）受理设立司法鉴定机构的组织或者司法鉴定机构是所涉案件当事人的司法鉴定委托；
（四）受理司法鉴定机构法定代表人或者负责人与所涉案件、当事人有利害关系的司法鉴定委托；
（五）指派曾经参加同一鉴定事项鉴定或者曾经作为专家对同一鉴定事项提供过咨询意见或者曾经参加同一鉴定事项法庭质证的司法鉴定人进行鉴定；
（六）组织未取得《司法鉴定人执业证》的人员从事司法鉴定业务；
（七）将司法鉴定业务转由其他司法鉴定机构实施；
（八）未按规定或者约定时限完成鉴定；
（九）未依法办理变更登记；
（十）变造、转让、出租、出借《司法鉴定许可证》；
（十一）拒绝接受司法行政部门监督、检查或者向其提供虚假材料；
（十二）未按规定办理司法鉴定法律援助。
司法鉴定机构以支付回扣或者介绍费、虚假宣传、虚假承诺以及诋毁其他同业机构和人员等方式招揽司法鉴定业务构成不正当竞争行为，以及违反司法鉴定收费管理规定的，由市场监管部门依法处罚。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_7ec003e486ca_49 := inBand 1000000 3000000
theorem rule_7ec003e486ca_49 (fen : Nat) :
    check_7ec003e486ca_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7ec003e486ca_49 999999, check_7ec003e486ca_49 1000000, check_7ec003e486ca_49 3000000, check_7ec003e486ca_49 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第五十条　司法鉴定人有下列情形之一的，由司法行政部门责令改正，给予警告；有违法所得的，没收违法所得；情节严重的，并处五千元以上一万元以下的罚款：
（一）在执业机构以外的司法鉴定机构担任法定代表人或者机构负责人；
（二）在执业机构以外的司法鉴定机构领取固定薪酬提供技术咨询；
（三）私自收取鉴定有关费用；
（四）私下接触诉讼当事人、利害关系人；
（五）未妥善保管导致鉴定材料、样本和资料损毁、灭失；
（六）违反保密规定；
（七）拒绝接受司法行政部门监督、检查或者向其提供虚假材料；
（八）接受委托人、当事人、利害关系人的财物、宴请、娱乐活动等；
（九）伪造、变造、转让、出租、出借《司法鉴定人执业证》。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_7ec003e486ca_50 := inBand 500000 1000000
theorem rule_7ec003e486ca_50 (fen : Nat) :
    check_7ec003e486ca_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7ec003e486ca_50 499999, check_7ec003e486ca_50 500000, check_7ec003e486ca_50 1000000, check_7ec003e486ca_50 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第五十二条　司法鉴定机构有下列情形之一的，司法行政部门可以对司法鉴定机构负责人给予警告，并处五千元以上三万元以下的罚款：
（一）司法鉴定机构被责令停业；
（二）司法鉴定许可证被吊销；
（三）司法鉴定机构一年内受到两次以上警告处罚；
（四）司法鉴定机构所属的同一司法鉴定人受到两次以上警告处罚。
任一情形 · 「司法鉴定机构有下列情形之一的，司法行政部门可以对司法鉴定机构负责人给予警告，并处五千元以上三万元以下的罚款：」
-/
def check_7ec003e486ca_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7ec003e486ca_52 (x1 x2 x3 x4 : Bool) :
    check_7ec003e486ca_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7ec003e486ca_52, and_assoc]
example : (check_7ec003e486ca_52 false false false false, check_7ec003e486ca_52 false false false true, check_7ec003e486ca_52 true false false false) =
    (false, true, true) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第五十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_7ec003e486ca_56 := reached 20240101
theorem rule_7ec003e486ca_56 (d : Nat) (h : check_7ec003e486ca_56 d) (later : Nat) (le : d ≤ later) :
    check_7ec003e486ca_56 later := reached_later h le
example : ¬ check_7ec003e486ca_56 20231231 ∧ check_7ec003e486ca_56 20240101 := by
  unfold check_7ec003e486ca_56 reached
  decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第十四条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料包括：备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
报送规范性文件备案，制定机关应当按照规定的格式标准和要求报送一式两份的纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_db50c4654fe3_14 := remaining .day 30
theorem rule_db50c4654fe3_14 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db50c4654fe3_14 .day 29, check_db50c4654fe3_14 .day 30, check_db50c4654fe3_14 .day 31, check_db50c4654fe3_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第十五条　备案审查工作机构应当自收到备案材料之日起十日内进行形式审查，对符合备案要求的，予以登记、存档，并通过备案审查信息平台发送电子回执。
对不属于本条例规定的备案范围的，以电子指令形式予以退回并说明理由。对不符合备案材料格式标准和其他备案要求的，备案审查工作机构暂缓办理备案登记，并通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到电子指令之日起十日内补充报送备案材料或者重新报送备案。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_db50c4654fe3_15 := remaining .day 10
theorem rule_db50c4654fe3_15 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db50c4654fe3_15 .day 9, check_db50c4654fe3_15 .day 10, check_db50c4654fe3_15 .day 11, check_db50c4654fe3_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第二十条　有关国家机关发现规范性文件可能存在合法性、明显不适当等问题，移送人大常委会进行处理的，或者其他备案审查机关移送应当由人大常委会审查处理的审查要求、审查建议的，由备案审查工作机构审查处理。
人大常委会收到对本级人民政府的工作部门、派出机构制定的规范性文件提出的审查要求、审查建议的，可以开展审查，或者移送本级人民政府审查。
对不属于本级人大常委会审查范围的审查要求、审查建议，备案审查工作机构、相关专工委应当自收到之日起十日内移送有关备案审查机关处理，或者告知审查要求、审查建议提起人向有关备案审查机关提出。备案审查工作机构、相关专工委在移送审查要求、审查建议时，可以向有关机关提出研究处理的意见和建议。
日数余量 · 「自收到之日起十日内」
-/
def check_db50c4654fe3_20 := remaining .day 10
theorem rule_db50c4654fe3_20 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db50c4654fe3_20 .day 9, check_db50c4654fe3_20 .day 10, check_db50c4654fe3_20 .day 11, check_db50c4654fe3_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第二十一条　有下列情形之一的，人大常委会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整的；
（二）涉及重要法律、法规实施的；
（三）涉及人民群众切身利益和社会普遍关注的重大问题的；
（四）上级人大及其常委会要求开展专项审查的；
（五）特定领域或者类别的规范性文件存在共性问题的；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，人大常委会可以对相关规范性文件进行专项审查：」
-/
def check_db50c4654fe3_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_db50c4654fe3_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_db50c4654fe3_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_db50c4654fe3_21, and_assoc]
example : (check_db50c4654fe3_21 false false false false false false, check_db50c4654fe3_21 false false false false false true, check_db50c4654fe3_21 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第二十七条　对备案登记的规范性文件，备案审查工作机构应当进行主动审查，并自备案登记之日起五个工作日内，按照职责分工，分送相关专工委开展同步审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送相关专工委审查。
工作日数余量 · 「自备案登记之日起五个工作日内」
-/
def check_db50c4654fe3_27 := remaining .workday 5
theorem rule_db50c4654fe3_27 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_db50c4654fe3_27 .workday 4, check_db50c4654fe3_27 .workday 5, check_db50c4654fe3_27 .workday 6, check_db50c4654fe3_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第二十八条　对规范性文件开展主动审查，一般应当自备案登记之日起三个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月。
相关专工委对分送的规范性文件一般应当在三十日内提出书面审查意见；有特殊情况需要延长的，应当经相关专工委负责人批准并及时告知备案审查工作机构，延长期限不得超过三十日。相关专工委审查结束后，将书面审查意见反馈备案审查工作机构。
日数余量 · 「三十日内」
-/
def check_db50c4654fe3_28 := remaining .day 30
theorem rule_db50c4654fe3_28 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db50c4654fe3_28 .day 29, check_db50c4654fe3_28 .day 30, check_db50c4654fe3_28 .day 31, check_db50c4654fe3_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第二十九条　国家机关、社会组织、企业事业单位和公民提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容。
备案审查工作机构负责对审查要求、审查建议进行接收、登记。对属于本级人大常委会审查范围的审查要求、审查建议，备案审查工作机构应当及时组织研究处理，提出意见。
审查要求、审查建议的内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五个工作日内告知审查要求、审查建议提起人予以补充完整。对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_db50c4654fe3_29 := remaining .workday 5
theorem rule_db50c4654fe3_29 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_db50c4654fe3_29 .workday 4, check_db50c4654fe3_29 .workday 5, check_db50c4654fe3_29 .workday 6, check_db50c4654fe3_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第三十条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件的相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划的；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_db50c4654fe3_30 := remaining .day 10
theorem rule_db50c4654fe3_30 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db50c4654fe3_30 .day 9, check_db50c4654fe3_30 .day 10, check_db50c4654fe3_30 .day 11, check_db50c4654fe3_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第三十八条　制定机关根据备案审查工作机构的书面审查意见修改、废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人大常委会书面报告有关情况。
制定机关应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例有关规定，报送人大常委会备案。
日数余量 · 「自规范性文件修改或者废止之日起三十日内」
-/
def check_db50c4654fe3_38 := remaining .day 30
theorem rule_db50c4654fe3_38 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db50c4654fe3_38 .day 29, check_db50c4654fe3_38 .day 30, check_db50c4654fe3_38 .day 31, check_db50c4654fe3_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第四十条　经人大常委会会议审议，认为规范性文件存在本条例第二十四条所列情形之一，予以撤销的，人大常委会作出的撤销决定，应当向社会公布；人大常委会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人大常委会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，有关制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_db50c4654fe3_40 := remaining .day 30
theorem rule_db50c4654fe3_40 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db50c4654fe3_40 .day 29, check_db50c4654fe3_40 .day 30, check_db50c4654fe3_40 .day 31, check_db50c4654fe3_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
