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

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文
第三十一条　依法应当开展水土流失监测的生产建设项目，生产建设单位应当依据水土保持方案制定监测设计与实施计划，自项目施工之日起按照确定的监测时段、点位、频次、方法等开展水土流失监测，并于每季度后的15日内，将水土流失监测情况报告项目所在地县级人民政府水行政主管部门。
日数余量 · 「15日内」
-/
def check_abd02babb14d_31 := remaining .day 15
theorem rule_abd02babb14d_31 (used : Nat) :
    (∃ r : Int, check_abd02babb14d_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_abd02babb14d_31 .day 14, check_abd02babb14d_31 .day 15, check_abd02babb14d_31 .day 16, check_abd02babb14d_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文
第三十五条　违反本条例规定，在禁止区域取土、挖砂、采石的，没收违法所得，责令停止违法行为和采取补救措施；拒不采取补救措施的，对个人处1000元以上3000元以下的罚款，对单位处2万元以上5万元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_abd02babb14d_35 := inBand 100000 300000
theorem rule_abd02babb14d_35 (fen : Nat) :
    check_abd02babb14d_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_abd02babb14d_35 99999, check_abd02babb14d_35 100000, check_abd02babb14d_35 300000, check_abd02babb14d_35 300001) =
    (false, true, true, false) := by decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文
第三十六条　违反本条例规定，生产建设单位有下列行为之一的，按照以下规定予以处罚：
（一）未控制地表扰动和植被损坏范围的，或者未对具备移植条件的原生植物进行移植的，责令限期改正，采取补救措施；
（二）对占用土地的地表土未分层剥离或者剥离后未收集、堆存和再利用的，责令限期改正，采取补救措施，按占用地表土面积处每平方米1元的罚款；
（三）未按照确定的监测时段、点位、频次、方法等开展水土流失监测的，责令改正；拒不改正的，处2万元以上5万元以下的罚款；
（四）未按照规定报告水土流失监测情况的，责令限期改正；逾期不改正的，处2000元以上5000元以下的罚款。
任一情形 · 「违反本条例规定，生产建设单位有下列行为之一的，按照以下规定予以处罚：」
-/
def check_abd02babb14d_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_abd02babb14d_36 (x1 x2 x3 x4 : Bool) :
    check_abd02babb14d_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_abd02babb14d_36, and_assoc]
example : (check_abd02babb14d_36 false false false false, check_abd02babb14d_36 false false false true, check_abd02babb14d_36 true false false false) =
    (false, true, true) := by decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文
第三十七条　违反本条例规定，生产建设单位及其委托的技术服务单位伪造数据或者提供虚假报告的，责令改正，处5000元以上1万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_abd02babb14d_37 := inBand 500000 1000000
theorem rule_abd02babb14d_37 (fen : Nat) :
    check_abd02babb14d_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_abd02babb14d_37 499999, check_abd02babb14d_37 500000, check_abd02babb14d_37 1000000, check_abd02babb14d_37 1000001) =
    (false, true, true, false) := by decide

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文
第八条　申请设立专用水文测站的，省水文机构应当根据下列不同情形分别作出处理：
（一）申请材料齐全、属于本机构受理范围的，应当予以受理；
（二）提交的材料不完备或者申请书内容填注不明的，应当在5个工作日内一次性告知申请人补正；
（三）不属于本机构受理范围的，应当及时告知申请人。
工作日数余量 · 「5个工作日内」
-/
def check_233b9ca539c8_8 := remaining .workday 5
theorem rule_233b9ca539c8_8 (used : Nat) :
    (∃ r : Int, check_233b9ca539c8_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_233b9ca539c8_8 .workday 4, check_233b9ca539c8_8 .workday 5, check_233b9ca539c8_8 .workday 6, check_233b9ca539c8_8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文
第二十五条　违反本条例第十一条第一款规定擅自增加或者减少水文监测项目的，由县级以上人民政府水行政主管部门责令限期改正；情节严重的，处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_233b9ca539c8_25 := inBand 500000 1000000
theorem rule_233b9ca539c8_25 (fen : Nat) :
    check_233b9ca539c8_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_233b9ca539c8_25 499999, check_233b9ca539c8_25 500000, check_233b9ca539c8_25 1000000, check_233b9ca539c8_25 1000001) =
    (false, true, true, false) := by decide

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文
第十四条　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（五）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：」
-/
def check_88ed7bdd31cf_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_88ed7bdd31cf_14 (x1 x2 x3 x4 x5 : Bool) :
    check_88ed7bdd31cf_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_88ed7bdd31cf_14, and_assoc]
example : (check_88ed7bdd31cf_14 false false false false false, check_88ed7bdd31cf_14 false false false false true, check_88ed7bdd31cf_14 true false false false false) =
    (false, true, true) := by decide

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文
第十八条　法律援助机构应当自收到法律援助申请之日起7日内进行审查，作出是否给予法律援助的决定。决定给予法律援助的，应当自作出决定之日起3日内指派法律援助人员为受援人提供法律援助；决定不给予法律援助的，应当书面告知申请人，并说明理由。
申请人提交的申请材料不齐全的，应当一次性告知申请人需要补充的全部材料，或者要求申请人作出必要的说明；申请人未按照要求补充材料、作出说明的，视为撤回申请。
日数余量 · 「自收到法律援助申请之日起7日内」
-/
def check_88ed7bdd31cf_18 := remaining .day 7
theorem rule_88ed7bdd31cf_18 (used : Nat) :
    (∃ r : Int, check_88ed7bdd31cf_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_88ed7bdd31cf_18 .day 6, check_88ed7bdd31cf_18 .day 7, check_88ed7bdd31cf_18 .day 8, check_88ed7bdd31cf_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文
第二十七条　法律援助人员应当依法提供法律援助，恪守职业道德和执业纪律，维护受援人合法权益。
法律援助人员在法律援助过程中不得有下列行为：
（一）无正当理由拒绝履行法律援助义务或者怠于履行法律援助义务；
（二）擅自终止提供法律援助；
（三）收取受援人财物或者谋取其他不正当利益；
（四）泄露法律援助过程中知悉的国家秘密、商业秘密和个人隐私；
（五）发现受援人不符合法律援助条件时，不按照规定向法律援助机构报告；
（六）法律、法规规定的其他情形。
禁止行为 · 「法律援助人员在法律援助过程中不得有下列行为：」
-/
def check_88ed7bdd31cf_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_88ed7bdd31cf_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_88ed7bdd31cf_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_88ed7bdd31cf_27, and_assoc]
example : (check_88ed7bdd31cf_27 false false false false false false, check_88ed7bdd31cf_27 false false false false false true, check_88ed7bdd31cf_27 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文
第三十条　法律援助人员应当自法律援助事项办结之日起30日内，向法律援助机构提交有关法律文书副本或者复印件、办理情况报告等结案材料。
法律援助机构应当自收到结案材料之日起30日内完成审查。审查合格的，应当及时向法律援助人员支付法律援助补贴；审查不合格的，应当要求其补正。
日数余量 · 「自法律援助事项办结之日起30日内」
-/
def check_88ed7bdd31cf_30 := remaining .day 30
theorem rule_88ed7bdd31cf_30 (used : Nat) :
    (∃ r : Int, check_88ed7bdd31cf_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_88ed7bdd31cf_30 .day 29, check_88ed7bdd31cf_30 .day 30, check_88ed7bdd31cf_30 .day 31, check_88ed7bdd31cf_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文
第三十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_88ed7bdd31cf_35 := reached 20260101
theorem rule_88ed7bdd31cf_35 (d : Nat) (h : check_88ed7bdd31cf_35 d) (later : Nat) (le : d ≤ later) :
    check_88ed7bdd31cf_35 later := reached_later h le
example : ¬ check_88ed7bdd31cf_35 20251231 ∧ check_88ed7bdd31cf_35 20260101 := by
  unfold check_88ed7bdd31cf_35 reached
  decide

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文
第二十四条　生态保护缓冲区禁止下列行为：
（一）新增工业项目、商品住宅等项目；
（二）设置排污口；
（三）绿色发展区禁止的行为。
禁止行为 · 「生态保护缓冲区禁止下列行为：」
-/
def check_73344a18beca_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_73344a18beca_24 (x1 x2 x3 : Bool) :
    check_73344a18beca_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_73344a18beca_24, and_assoc]
example : (check_73344a18beca_24 false false false, check_73344a18beca_24 false false true, check_73344a18beca_24 true false false) =
    (false, true, true) := by decide

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文
第九条　流动人口应当自到达居住地之日起5个工作日内持本人居民身份证或者其他有效身份证明向辖区流动人口服务机构或者公安派出所、边防派出所（以下统称公安派出所）申报居住登记；不能出示本人居民身份证或者其他有效身份证明的，应当配合公安机关采集与其身份信息相关的信息。
工作日数余量 · 「自到达居住地之日起5个工作日内」
-/
def check_9b5ad3b45515_9 := remaining .workday 5
theorem rule_9b5ad3b45515_9 (used : Nat) :
    (∃ r : Int, check_9b5ad3b45515_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9b5ad3b45515_9 .workday 4, check_9b5ad3b45515_9 .workday 5, check_9b5ad3b45515_9 .workday 6, check_9b5ad3b45515_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文
第十条　下列流动人口不需要按照本条例第九条的规定登记，由以下单位负责办理居住登记：
（一）在宾馆、酒店、旅店、招待所以及提供住宿的其他经营性服务场所居住的人员，由经营单位负责登记；
（二）在医院住院、从事护理服务的人员，由医院负责登记；
（三）在学校、培训机构寄宿就学或者培训的人员，由学校、培训机构负责登记；
（四）异地交流的公务员以及引进的高层次人才，由接收单位负责登记；
（五）在救助站接受救助的人员，由救助机构负责登记。
负责登记的单位应当在办理登记之日起5个工作日内将登记情况报送辖区流动人口服务机构或者公安派出所。
工作日数余量 · 「5个工作日内」
-/
def check_9b5ad3b45515_10 := remaining .workday 5
theorem rule_9b5ad3b45515_10 (used : Nat) :
    (∃ r : Int, check_9b5ad3b45515_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9b5ad3b45515_10 .workday 4, check_9b5ad3b45515_10 .workday 5, check_9b5ad3b45515_10 .workday 6, check_9b5ad3b45515_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文
第十七条　从事房屋租赁、职业介绍的中介机构应当在签订合同之日起5个工作日内，将房屋出租人、承租房屋的流动人口或者雇主、受雇流动人口的信息报送辖区流动人口服务机构或者公安派出所。
工作日数余量 · 「5个工作日内」
-/
def check_9b5ad3b45515_17 := remaining .workday 5
theorem rule_9b5ad3b45515_17 (used : Nat) :
    (∃ r : Int, check_9b5ad3b45515_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9b5ad3b45515_17 .workday 4, check_9b5ad3b45515_17 .workday 5, check_9b5ad3b45515_17 .workday 6, check_9b5ad3b45515_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文
第二十八条　有下列情形之一的，由公安机关责令限期改正；逾期未改正的，处以200元以上500元以下罚款：
（一）违反本条例第十条规定，相关单位不办理居住登记或者不将登记情况报送有关部门的；
（二）违反本条例第十五条规定，用人单位录用、聘用流动人口或者与流动人口终止、解除劳动关系的情况，不报送有关部门的；
（三）违反本条例第十六条规定，房屋出租人、物业服务单位不登记或者不报送流动人口基本信息的；
（四）违反本条例第十七条规定，房屋租赁和职业介绍中介机构不报送流动人口基本信息的。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_9b5ad3b45515_28 := inBand 20000 50000
theorem rule_9b5ad3b45515_28 (fen : Nat) :
    check_9b5ad3b45515_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9b5ad3b45515_28 19999, check_9b5ad3b45515_28 20000, check_9b5ad3b45515_28 50000, check_9b5ad3b45515_28 50001) =
    (false, true, true, false) := by decide

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文
第三十条　违反本条例第二十六条规定，非法扣押《云南省居住证》的，由公安机关责令改正，并可以处警告或者200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_9b5ad3b45515_30 := inBand 20000 100000
theorem rule_9b5ad3b45515_30 (fen : Nat) :
    check_9b5ad3b45515_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9b5ad3b45515_30 19999, check_9b5ad3b45515_30 20000, check_9b5ad3b45515_30 100000, check_9b5ad3b45515_30 100001) =
    (false, true, true, false) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文
第十九条　测绘成果实行统一管理、分级汇交制度。
测绘项目出资人或者承担各级财政投资测绘项目的单位，应当在该测绘成果检验合格后90日内依法向省人民政府测绘地理信息主管部门或者其委托的州（市）、县（市、区）人民政府测绘地理信息主管部门汇交测绘成果资料。财政投资的测绘项目，应当汇交测绘成果副本；其他测绘项目，应当汇交测绘成果目录。
省人民政府测绘地理信息主管部门定期编制全省测绘成果目录，并向社会公布。
日数余量 · 「90日内」
-/
def check_b472300564e1_19 := remaining .day 90
theorem rule_b472300564e1_19 (used : Nat) :
    (∃ r : Int, check_b472300564e1_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_b472300564e1_19 .day 89, check_b472300564e1_19 .day 90, check_b472300564e1_19 .day 91, check_b472300564e1_19 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文
第四十九条　违反本条例规定，从事测绘活动，不使用国家规定的测绘基准和测绘系统或者不执行国家和地方规定的测绘技术规范和标准的，由县级以上人民政府测绘地理信息主管部门责令限期改正，给予警告；拒不改正的，处5万元以上10万元以下罚款。对负有直接责任的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_b472300564e1_49 := inBand 5000000 10000000
theorem rule_b472300564e1_49 (fen : Nat) :
    check_b472300564e1_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b472300564e1_49 4999999, check_b472300564e1_49 5000000, check_b472300564e1_49 10000000, check_b472300564e1_49 10000001) =
    (false, true, true, false) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文
第五十条　违反本条例规定，编制普通地图进行有偿标载或者刊登广告的，由县级以上人民政府测绘地理信息主管部门责令改正，给予警告；情节严重的，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_b472300564e1_50 := inBand 500000 2000000
theorem rule_b472300564e1_50 (fen : Nat) :
    check_b472300564e1_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b472300564e1_50 499999, check_b472300564e1_50 500000, check_b472300564e1_50 2000000, check_b472300564e1_50 2000001) =
    (false, true, true, false) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文
第五十一条　违反本条例规定，损毁、破坏测绘基础设施，或者从事危害测绘基础设施安全和使用效能活动的，由县级以上人民政府测绘地理信息主管部门给予警告，责令改正，可以并处1万元以上5万元以下罚款；对负有直接责任的主管人员和其他直接责任人员，依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b472300564e1_51 := inBand 1000000 5000000
theorem rule_b472300564e1_51 (fen : Nat) :
    check_b472300564e1_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b472300564e1_51 999999, check_b472300564e1_51 1000000, check_b472300564e1_51 5000000, check_b472300564e1_51 5000001) =
    (false, true, true, false) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第十二条　经营者按照三包规定对商品承担退货责任的，应当按照购货凭证一次退清货款。
经营者按照三包规定对商品承担更换责任的，应当免费为消费者调换同型号、同规格的商品，无同型号、同规格商品的，应当根据消费者的要求予以退货，并不得收取任何费用。
经营者按照三包规定对商品承担修理责任的，应当自收到修理的商品之日起二十日内修复，并不得收取任何费用。到期未能修复商品的，经营者应当按照消费者的要求更换同型号、同规格的商品。
对实行三包的大件商品，经营者应当向消费者作出上门服务、负责运送的承诺。不能按照承诺上门服务或者负责运送的，应当向消费者支付实际发生的运输费、误工费、差旅费等合理费用。
日数余量 · 「自收到修理的商品之日起二十日内」
-/
def check_213c6e873c81_12 := remaining .day 20
theorem rule_213c6e873c81_12 (used : Nat) :
    (∃ r : Int, check_213c6e873c81_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_213c6e873c81_12 .day 19, check_213c6e873c81_12 .day 20, check_213c6e873c81_12 .day 21, check_213c6e873c81_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第十四条　经营者对消费者提出的修理、重作、更换、改进、退货、补足商品数量、退还货款或者服务费用以及赔偿损失的要求，应当按照国家和省的规定或者根据与消费者的约定履行义务，不得故意拖延或者无理拒绝。
有下列情形之一的，属前款所称的故意拖延或者无理拒绝：
（一）经营者自接到消费者提出履行义务的要求或者行政部门、消费者协会处理争议的通知之日起五日内不作答复的；
（二）经营者在承诺履行义务后三日内或者在消费者同意的期限内不实际履行承诺义务的；
（三）不按期履行行政部门作出的决定或者消费者协会作出的调解的。
任一情形 · 「有下列情形之一的，属前款所称的故意拖延或者无理拒绝：」
-/
def check_213c6e873c81_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_213c6e873c81_14 (x1 x2 x3 : Bool) :
    check_213c6e873c81_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_213c6e873c81_14, and_assoc]
example : (check_213c6e873c81_14 false false false, check_213c6e873c81_14 false false true, check_213c6e873c81_14 true false false) =
    (false, true, true) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第十九条　从事加工、修理的经营者应当在向消费者出具的取货凭证上载明加工或者修理的商品名称、数量、项目、识别码、条形码、费用以及消费者提出的规格、款式、质量要求、所需材料和取货日期等内容，保证加工、修理质量、按期交货。
经营者履行前款规定义务，不得有下列行为：
（一）故意损坏或者更换不需要更换的零配件和整件；
（二）偷换原材料、零配件或者加工、修理的商品；
（三）虚列加工、修理项目或者谎称更换零配件；
（四）使用以假充真、以次充好的零配件；
（五）擅自提高收费标准。
禁止行为 · 「经营者履行前款规定义务，不得有下列行为：」
-/
def check_213c6e873c81_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_213c6e873c81_19 (x1 x2 x3 x4 x5 : Bool) :
    check_213c6e873c81_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_213c6e873c81_19, and_assoc]
example : (check_213c6e873c81_19 false false false false false, check_213c6e873c81_19 false false false false true, check_213c6e873c81_19 true false false false false) =
    (false, true, true) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第二十九条　经营者销售商品房时，应当在合同中与消费者约定商品房的准确地址、建筑结构、建筑面积、装饰标准、计价方式、配套设施、产权办理等内容。
有下列情形之一的，经营者应当根据消费者的要求退房或者赔偿损失，并承担其他民事责任：
（一）未取得预售许可证预售商品房的；
（二）将未经竣工验收合格或者验收不合格的商品房交付使用的；
（三）商品房的计价方式、结构、朝向、楼层、交付时间等违反合同约定的；
（四）未在约定时间内提供办理纳税手续、房屋所有权证和土地使用权证所需的凭证和资料，或者未在消费者委托办理协议约定的时间内办妥以上证件的；
（五）小区绿化率、房屋间距、容积率等外部环境以及其他配套设施与承诺（包括售房商业广告）不相符的；
（六）房屋主体结构、地基基础等主体结构质量不合格的；
（七）在保修期内屋面、地面、墙体等部位发生质量问题，两次修理后经鉴定仍不能正常使用的；
（八）已设定抵押权的商品房在销售时未告知消费者的。
任一情形 · 「有下列情形之一的，经营者应当根据消费者的要求退房或者赔偿损失，并承担其他民事责任：」
-/
def check_213c6e873c81_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_213c6e873c81_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_213c6e873c81_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_213c6e873c81_29, and_assoc]
example : (check_213c6e873c81_29 false false false false false false false false, check_213c6e873c81_29 false false false false false false false true, check_213c6e873c81_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第三十五条　从事供电、供水、供气、有线电视、邮政、电信及网络等公用事业的经营者和其他依法具有独占地位的经营者，应当按照价格行政主管部门核定的收费标准收费，保证商品和服务的质量；不得限定消费者向其指定的经营者购买商品，不得强制收取预付款，不得擅自增加收费项目（包括押金、保证金等）或者提高收费标准。
经营者违反国家和省的规定收取的费用，应当退还消费者，退还金额为收取费用的一倍。
经营者应当定期对设备进行检查维护，所使用的计量器具应当经质量技术监督部门或者其授权的单位检验合格。供电、供水、供气的经营者应当按照家庭住户的计量装置计量收费。经营者对消费者有关计量的投诉，应当自接到投诉之日起五日内查明原因，并告知消费者；非因消费者责任造成计量增加的，不得要求消费者承担由此产生的费用。经营者在检验、检测期间，应当采取相应措施，保证正常供电、供水、供气；检修设备影响消费者正常生活的，应当提前告知消费者。
日数余量 · 「自接到投诉之日起五日内」
-/
def check_213c6e873c81_35 := remaining .day 5
theorem rule_213c6e873c81_35 (used : Nat) :
    (∃ r : Int, check_213c6e873c81_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_213c6e873c81_35 .day 4, check_213c6e873c81_35 .day 5, check_213c6e873c81_35 .day 6, check_213c6e873c81_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第三十七条　经营者对消费者的投诉，应当自接到投诉之日起五日内作出答复。
消费者协会对消费者的投诉应当在十日内作出是否受理的决定。决定受理的，应当自受理之日起三十日内调查调解完毕；不受理的应当说明理由。经营者应当配合消费者协会的调查调解。消费者协会可以根据消费者的要求将投诉移送有关行政部门处理。
有关行政部门对消费者的申诉或者消费者协会转交的投诉，应当在收到申诉或者投诉之日起十日内作出是否受理的决定。决定受理的，应当自受理之日起三十日内作出处理决定；决定不受理的，应当说明理由并告知消费者或者消费者协会。
日数余量 · 「自接到投诉之日起五日内」
-/
def check_213c6e873c81_37 := remaining .day 5
theorem rule_213c6e873c81_37 (used : Nat) :
    (∃ r : Int, check_213c6e873c81_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_213c6e873c81_37 .day 4, check_213c6e873c81_37 .day 5, check_213c6e873c81_37 .day 6, check_213c6e873c81_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第四十四条　经营者违反本条例第七条第（九）项、第（十）项规定的，由工商行政管理部门或者其他有关部门责令限期改正，并处三千元以上三万元以下罚款；有违法所得的，没收其违法所得，并处违法所得一倍以上五倍以下罚款。
经营者因有本条例第七条规定的情形造成消费者损失的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品价款或者接受服务费用的一倍。
依照前款规定赔偿消费者损失的，不得以消费者购买商品或者接受服务的数量多少、目的为由免责。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_213c6e873c81_44 := inBand 300000 3000000
theorem rule_213c6e873c81_44 (fen : Nat) :
    check_213c6e873c81_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_213c6e873c81_44 299999, check_213c6e873c81_44 300000, check_213c6e873c81_44 3000000, check_213c6e873c81_44 3000001) =
    (false, true, true, false) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第四十五条　经营者违反本条例第十一条至第十五条规定，对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款或者服务费用、赔偿损失的要求，故意拖延或者无理拒绝的处罚，法律、法规有规定的从其规定；没有规定的，由工商行政管理部门或者其他有关行政部门责令改正，并可根据情节单处或者并处警告、没收违法所得、处三千元以上三万元以下的罚款；拒不改正的，责令停业整顿。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_213c6e873c81_45 := inBand 300000 3000000
theorem rule_213c6e873c81_45 (fen : Nat) :
    check_213c6e873c81_45 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_213c6e873c81_45 299999, check_213c6e873c81_45 300000, check_213c6e873c81_45 3000000, check_213c6e873c81_45 3000001) =
    (false, true, true, false) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第四十六条　经营者违反本条例第九条、第十八条、第二十一条、第二十五条、第二十七条、第二十九条、第三十条第一款、第三十一条第三款、第三十四条规定的处罚，法律法规有规定的从其规定；没有规定的，由工商行政管理部门责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_213c6e873c81_46 := inBand 300000 3000000
theorem rule_213c6e873c81_46 (fen : Nat) :
    check_213c6e873c81_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_213c6e873c81_46 299999, check_213c6e873c81_46 300000, check_213c6e873c81_46 3000000, check_213c6e873c81_46 3000001) =
    (false, true, true, false) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第三十一条　消防救援机构在消防监督检查中发现火灾隐患，应当通知有关单位或者个人立即采取措施消除；对具有下列情形之一，不及时消除可能严重威胁公共安全的，应当对危险部位或者场所予以临时查封：
（一）人员密集场所疏散通道、安全出口数量不足或者严重堵塞，不具备安全疏散条件的；
（二）建筑消防设施严重损坏，不具备防火灭火功能的；
（三）人员密集场所违反消防安全规定，使用、储存、经营易燃易爆危险品的；
（四）公众聚集场所违反消防技术标准，采用易燃、可燃材料装修装饰，可能导致重大人员伤亡的；
（五）其他可能严重威胁公共安全的火灾隐患。
任一情形 · 「对具有下列情形之一，不及时消除可能严重威胁公共安全的，应当对危险部位或者场所予以临时查封：」
-/
def check_0495550ab552_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0495550ab552_31 (x1 x2 x3 x4 x5 : Bool) :
    check_0495550ab552_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0495550ab552_31, and_assoc]
example : (check_0495550ab552_31 false false false false false, check_0495550ab552_31 false false false false true, check_0495550ab552_31 true false false false false) =
    (false, true, true) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第四十四条　人员密集场所或者生产、储存、经营易燃易爆危险品场所，有下列情形之一的，责令改正，对单位处5000元以上5万元以下罚款，对个人处3000元以上3万元以下罚款；拒不改正的，可以责令停止使用或者停产停业：
（一）消防设施、器材或者消防安全标志的配置、设置不符合国家标准、行业标准，或者未保持完好有效的；
（二）防火分区、疏散通道、安全出口设置不符合国家标准的；
（三）在门窗上设置影响逃生和灭火救援障碍物的。
前款规定的场所擅自拆除、停用消防设施，不能保持消防设施完好有效，或者对火灾隐患经消防救援机构通知后不及时采取措施消除的，责令改正，并依法予以处罚；拒不改正的，可以责令停止使用或者停产停业。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0495550ab552_44 := inBand 500000 5000000
theorem rule_0495550ab552_44 (fen : Nat) :
    check_0495550ab552_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0495550ab552_44 499999, check_0495550ab552_44 500000, check_0495550ab552_44 5000000, check_0495550ab552_44 5000001) =
    (false, true, true, false) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第四十六条　有下列行为之一的，责令改正，对单位处1万元以上3万元以下罚款，对直接负责的主管人员和其他直接责任人员处1000元以上1万元以下罚款：
（一）建设工程施工图设计文件审查机构对不符合消防技术标准强制性要求的施工图出具审查合格书的；
（二）未取得相应资格证书、超出资质许可范围或者违反消防安全技术规定从事建筑消防设施施工安装活动的；
不具备消防技术服务从业条件，从事消防技术服务活动的，按照有关规定予以处罚。
任一情形 · 「有下列行为之一的，责令改正，对单位处1万元以上3万元以下罚款，对直接负责的主管人员和其他直接责任人员处1000元以上1万元以下罚款：」
-/
def check_0495550ab552_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0495550ab552_46 (x1 x2 : Bool) :
    check_0495550ab552_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0495550ab552_46]
example : (check_0495550ab552_46 false false, check_0495550ab552_46 false true, check_0495550ab552_46 true false) =
    (false, true, true) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第四十七条　有下列行为之一的，责令改正或者停止违法行为，对单位处5000元以上5万元以下罚款，对单位直接负责的主管人员和其他直接责任人员处500元以上5000元以下罚款；对个人处5000元以下罚款：
（一）建设工程擅自占用城乡规划或者城乡消防规划确定的公共消防设施用地的；
（二）建设工程的消防产品和具有防火性能要求的建筑构件、建筑材料、装修装饰材料未经检验合格擅自安装、使用的；
（三）建筑物所有权人明知建筑物不符合消防安全要求，对外承包、租赁或者委托经营、管理的。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0495550ab552_47 := inBand 500000 5000000
theorem rule_0495550ab552_47 (fen : Nat) :
    check_0495550ab552_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0495550ab552_47 499999, check_0495550ab552_47 500000, check_0495550ab552_47 5000000, check_0495550ab552_47 5000001) =
    (false, true, true, false) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第四十八条　有下列行为之一的，责令改正或者停止违法行为，对单位处3000元以上3万元以下罚款，对单位直接负责的主管人员和其他责任人员处500元以上5000元以下罚款；对个人处5000元以下罚款：
（一）向公共场所、下水道、地下工程、公共水域、普通废弃物处理场所倾倒、处置、废弃易燃易爆危险品的；
（二）使用流动油罐车、加气车进行加油、加气作业，可能威胁公共安全的；
（三）未按照规定采取消防安全措施，发生燃油、燃气或者其他易燃易爆危险品泄漏的；
（四）在室内燃放烟花爆竹，威胁公共安全的。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_0495550ab552_48 := inBand 300000 3000000
theorem rule_0495550ab552_48 (fen : Nat) :
    check_0495550ab552_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_0495550ab552_48 299999, check_0495550ab552_48 300000, check_0495550ab552_48 3000000, check_0495550ab552_48 3000001) =
    (false, true, true, false) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第四十九条　个人要求建筑设计单位或者建筑施工企业降低消防技术标准设计、施工的，责令改正或者停止施工，并处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_0495550ab552_49 := inBand 200000 2000000
theorem rule_0495550ab552_49 (fen : Nat) :
    check_0495550ab552_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0495550ab552_49 199999, check_0495550ab552_49 200000, check_0495550ab552_49 2000000, check_0495550ab552_49 2000001) =
    (false, true, true, false) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第五十一条　有下列情形之一的，责令改正，处5000元以下罚款：
（一）妨碍消防设施正常使用的；
（二）物业服务单位不履行本条例规定的消防安全管理职责的；
（三）搭建的临时建（构）筑物不符合消防安全要求的；
（四）建筑物的外墙装修装饰、建筑屋面使用及广告牌的设置影响防火逃生的。
任一情形 · 「有下列情形之一的，责令改正，处5000元以下罚款：」
-/
def check_0495550ab552_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0495550ab552_51 (x1 x2 x3 x4 : Bool) :
    check_0495550ab552_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0495550ab552_51, and_assoc]
example : (check_0495550ab552_51 false false false false, check_0495550ab552_51 false false false true, check_0495550ab552_51 true false false false) =
    (false, true, true) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第五十三条　有下列情形之一的，责令改正，处500元以上5000元以下罚款：
（一）建筑消防设施施工安装单位未按照规定配备建造师和工程技术人员的；
（二）用人单位使用未按照规定通过消防行业职业技能鉴定或者未经消防安全考试合格的从业人员的；
（三）消防技术服务机构使用不具备相应技术职称、职业资格人员从事消防技术服务活动的。
任一情形 · 「有下列情形之一的，责令改正，处500元以上5000元以下罚款：」
-/
def check_0495550ab552_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0495550ab552_53 (x1 x2 x3 : Bool) :
    check_0495550ab552_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0495550ab552_53, and_assoc]
example : (check_0495550ab552_53 false false false, check_0495550ab552_53 false false true, check_0495550ab552_53 true false false) =
    (false, true, true) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第五十四条　违反消防法律、法规，造成火灾或者致使火灾损失扩大的，对单位处2000元以上5万元以下罚款；对单位直接负责的主管人员和其他责任人员处1000元以上1万元以下罚款；对个人处5000元以下罚款。
有前款违法行为，经消防救援机构责令改正拒不改正，造成火灾或者致使火灾损失扩大的，从重处罚。
罚款区间 · 「2000元以上5万元以下罚款」
-/
def check_0495550ab552_54 := inBand 200000 5000000
theorem rule_0495550ab552_54 (fen : Nat) :
    check_0495550ab552_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_0495550ab552_54 199999, check_0495550ab552_54 200000, check_0495550ab552_54 5000000, check_0495550ab552_54 5000001) =
    (false, true, true, false) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第五十五条　机关、团体、企业、事业等单位有下列情形之一的，依法予以处罚，对其直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未签订消防安全责任书或者不履行消防安全职责的；
（二）对存在火灾隐患整改不及时或者整改不力的；
（三）未赶赴火灾现场组织协调扑救或者因处置不当导致火灾事故后果扩大的；
（四）阻碍、干涉火灾事故调查处理或者出具虚假证明的；
（五）未按照规定建立专职消防队、志愿消防队的；
（六）其他不按照规定履行消防工作职责或者失职、渎职的。
任一情形 · 「机关、团体、企业、事业等单位有下列情形之一的，依法予以处罚，对其直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0495550ab552_55 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0495550ab552_55 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0495550ab552_55 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0495550ab552_55, and_assoc]
example : (check_0495550ab552_55 false false false false false false, check_0495550ab552_55 false false false false false true, check_0495550ab552_55 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文
第四十五条　未取得水产苗种生产许可证进行生产的，责令停止生产，没收水产苗种和违法所得，并处5000元以上5万元以下罚款。
未按照水产苗种许可的范围、种类生产水产苗种的，或者出售未经检验以及检验不合格的水产苗种的，责令改正，没收水产苗种和违法所得，可以并处2000元以上2万元以下罚款；情节严重的，吊销水产苗种生产许可证。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_2d2efe5c1d31_45 := inBand 500000 5000000
theorem rule_2d2efe5c1d31_45 (fen : Nat) :
    check_2d2efe5c1d31_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2d2efe5c1d31_45 499999, check_2d2efe5c1d31_45 500000, check_2d2efe5c1d31_45 5000000, check_2d2efe5c1d31_45 5000001) =
    (false, true, true, false) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文
第四十六条　擅自从境外引进水产苗种、亲体及其他水生生物物种的，没收非法引进的水产苗种、亲体及其他水生生物物种和违法所得，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2d2efe5c1d31_46 := inBand 1000000 5000000
theorem rule_2d2efe5c1d31_46 (fen : Nat) :
    check_2d2efe5c1d31_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2d2efe5c1d31_46 999999, check_2d2efe5c1d31_46 1000000, check_2d2efe5c1d31_46 5000000, check_2d2efe5c1d31_46 5000001) =
    (false, true, true, false) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文
第四十八条　向天然水域投放杂交种、转基因种以及其他不符合生态要求的水生生物物种，或者在水产种质资源保护区和水生生物自然保护区水域投放保护区以外的水生生物物种的，给予警告；情节严重的，处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_2d2efe5c1d31_48 := inBand 100000 1000000
theorem rule_2d2efe5c1d31_48 (fen : Nat) :
    check_2d2efe5c1d31_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2d2efe5c1d31_48 99999, check_2d2efe5c1d31_48 100000, check_2d2efe5c1d31_48 1000000, check_2d2efe5c1d31_48 1000001) =
    (false, true, true, false) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文
第四十九条　在重要渔业水域设置网箱、围栏和排污口的，责令限期拆除；拒不拆除的，强制拆除，拆除费用由违法者承担，并处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_2d2efe5c1d31_49 := inBand 100000 1000000
theorem rule_2d2efe5c1d31_49 (fen : Nat) :
    check_2d2efe5c1d31_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2d2efe5c1d31_49 99999, check_2d2efe5c1d31_49 100000, check_2d2efe5c1d31_49 1000000, check_2d2efe5c1d31_49 1000001) =
    (false, true, true, false) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文
第五十条　在渔业水域建闸、筑坝或者建设其他工程，对水生生物资源有影响并未按要求建造过鱼设施、水生生物资源增殖放流站，或者未采取其他补救措施的，责令采取补救措施，可以处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_2d2efe5c1d31_50 := inBand 5000000 50000000
theorem rule_2d2efe5c1d31_50 (fen : Nat) :
    check_2d2efe5c1d31_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_2d2efe5c1d31_50 4999999, check_2d2efe5c1d31_50 5000000, check_2d2efe5c1d31_50 50000000, check_2d2efe5c1d31_50 50000001) =
    (false, true, true, false) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文
第五十一条　将国家禁用或者不符合质量标准的保鲜剂、防腐剂、添加剂等材料用于水产品生产、加工、储存和运输的，责令改正，销毁产品，处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_2d2efe5c1d31_51 := inBand 200000 2000000
theorem rule_2d2efe5c1d31_51 (fen : Nat) :
    check_2d2efe5c1d31_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2d2efe5c1d31_51 199999, check_2d2efe5c1d31_51 200000, check_2d2efe5c1d31_51 2000000, check_2d2efe5c1d31_51 2000001) =
    (false, true, true, false) := by decide

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文
第二十六条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）擅自新建、改建、扩建建筑物、构筑物；
（六）破坏湿地保护设施、设备；
（七）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_bef07a7c59a9_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_bef07a7c59a9_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_bef07a7c59a9_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_bef07a7c59a9_26, and_assoc]
example : (check_bef07a7c59a9_26 false false false false false false false, check_bef07a7c59a9_26 false false false false false false true, check_bef07a7c59a9_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文
第四十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_bef07a7c59a9_43 := reached 20260101
theorem rule_bef07a7c59a9_43 (d : Nat) (h : check_bef07a7c59a9_43 d) (later : Nat) (le : d ≤ later) :
    check_bef07a7c59a9_43 later := reached_later h le
example : ¬ check_bef07a7c59a9_43 20251231 ∧ check_bef07a7c59a9_43 20260101 := by
  unfold check_bef07a7c59a9_43 reached
  decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文
第七十八条　违反本条例规定，在生态保护核心区内有下列行为之一的，由滇池管理综合执法机构予以处罚：
（一）擅自新建、改建、扩建建（构）筑物、设施的，责令停止建设、限期拆除；逾期不拆除的，依法拆除，处20万元以上100万元以下罚款；
（二）非法侵占水域，或者违法利用、占用河湖岸线的，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处5万元以上50万元以下罚款；
（三）在划定区域外搭棚、摆摊、设点经营的，责令拆除，可以处100元以上1000元以下罚款；
（四）露营、野炊、烧烤、篝火的，责令改正，限期清理、恢复原状，可以处100元以上1000元以下罚款；
（五）围堰、网箱、围网养殖，暂养水生生物的，责令限期改正，可以处5000元以上5万元以下罚款；
（六）擅自采捞对净化水质有益的水草、底栖生物和其他水生生物的，处50元以上500元以下罚款；
（七）大棚种植或者施用农药、化肥的，责令改正，限期清理、恢复原状，对个人处1000元以下罚款，对单位处5000元以上2万元以下罚款；
（八）船舶未经批准进入滇池水域的，责令改正，予以警告；拒不改正的，并处1万元以上5万元以下罚款；情节严重的，并处10万元以上50万元以下罚款；
（九）未经批准从事科研、考古、影视拍摄工作和水上水下活动的，责令改正，处1万元以上10万元以下罚款；
（十）在滇池水体清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品的，予以警告，可以并处200元以上1000元以下罚款。
在生态保护核心区内有生态保护缓冲区、绿色发展区禁止的行为，由滇池管理综合执法机构按照本条例的规定从重处罚。
罚款区间 · 「20万元以上100万元以下罚款」
-/
def check_d6c95ee6fdca_78 := inBand 20000000 100000000
theorem rule_d6c95ee6fdca_78 (fen : Nat) :
    check_d6c95ee6fdca_78 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_d6c95ee6fdca_78 19999999, check_d6c95ee6fdca_78 20000000, check_d6c95ee6fdca_78 100000000, check_d6c95ee6fdca_78 100000001) =
    (false, true, true, false) := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文
第八十条　违反本条例规定，在绿色发展区内有下列行为之一的，由有关主管部门按照职责分工予以处罚：
（一）新建、改建、扩建绿色发展区内禁止建设的项目，由生态环境、自然资源、住房城乡建设等主管部门依法查处；
（二）生产、销售、使用含磷洗涤用品、国家明令禁止或者明令淘汰的一次性发泡塑料餐具、塑料袋等塑料制品的，由市场监管、商务、邮政等部门依法查处；
（三）擅自取水或者违反取水许可规定取水的，由水行政主管部门依法查处；
（四）违法砍伐林木，违法开垦、占用林地的，由林草主管部门依法查处；
（五）违法猎捕、杀害、买卖野生动物的，由农业农村、林草主管部门依法查处；
（六）损毁或者擅自移动界桩、标识的，由滇池管理综合执法机构责令限期改正，处1万元以上5万元以下罚款；
（七）擅自填堵、覆盖河道，侵占河床、河堤，改变河道走向的，责令停止违法行为，限期拆除并恢复原状；逾期不拆除或者不恢复原状的，依法强制拆除并恢复原状，所需费用由违法者承担，处5万元以上50万元以下罚款。
违反本条例第二十七条第一项至第六项规定的，由生态环境主管部门依法查处。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_d6c95ee6fdca_80 := inBand 1000000 5000000
theorem rule_d6c95ee6fdca_80 (fen : Nat) :
    check_d6c95ee6fdca_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d6c95ee6fdca_80 999999, check_d6c95ee6fdca_80 1000000, check_d6c95ee6fdca_80 5000000, check_d6c95ee6fdca_80 5000001) =
    (false, true, true, false) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第十八条　一级保护区内禁止下列行为：
（一）建设与保护、展示澄江化石无关的建筑物、构筑物及其他设施；
（二）损毁地层、地质剖面和构造；
（三）二级保护区禁止的行为。
禁止行为 · 「一级保护区内禁止下列行为：」
-/
def check_f3783eef4937_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f3783eef4937_18 (x1 x2 x3 : Bool) :
    check_f3783eef4937_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f3783eef4937_18, and_assoc]
example : (check_f3783eef4937_18 false false false, check_f3783eef4937_18 false false true, check_f3783eef4937_18 true false false) =
    (false, true, true) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第十九条　二级保护区内禁止下列行为：
（一）新建宾馆、培训中心、疗养院等建筑物；
（二）勘查、开发矿产资源；
（三）擅自发掘澄江化石；
（四）挖沙、采石、取土、深掘土地等损害化石保护的活动；
（五）新开垦土地、填埋自然沟谷。
禁止行为 · 「二级保护区内禁止下列行为：」
-/
def check_f3783eef4937_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f3783eef4937_19 (x1 x2 x3 x4 x5 : Bool) :
    check_f3783eef4937_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f3783eef4937_19, and_assoc]
example : (check_f3783eef4937_19 false false false false false, check_f3783eef4937_19 false false false false true, check_f3783eef4937_19 true false false false false) =
    (false, true, true) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第二十一条　单位和个人在保护范围内生产、建设等活动中发现澄江化石的，应当保护现场，并及时向澄江化石地管理机构或者当地县级以上国土资源行政部门报告。接到报告的机构或者部门应当在24小时内赶赴现场，并在7日内提出处理意见。
任何单位和个人不得哄抢、私分、藏匿依照前款规定发现的澄江化石。
日数余量 · 「7日内」
-/
def check_f3783eef4937_21 := remaining .day 7
theorem rule_f3783eef4937_21 (used : Nat) :
    (∃ r : Int, check_f3783eef4937_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f3783eef4937_21 .day 6, check_f3783eef4937_21 .day 7, check_f3783eef4937_21 .day 8, check_f3783eef4937_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第二十三条　在澄江化石地保护范围内发掘化石的，发掘单位应当在发掘活动结束之日起30日内对发掘的化石登记造册，作出相应描述和标注，移交澄江化石地管理机构保存。
澄江化石地管理机构应当建立澄江化石的登记、保管、借出、移交等制度。
日数余量 · 「30日内」
-/
def check_f3783eef4937_23 := remaining .day 30
theorem rule_f3783eef4937_23 (used : Nat) :
    (∃ r : Int, check_f3783eef4937_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3783eef4937_23 .day 29, check_f3783eef4937_23 .day 30, check_f3783eef4937_23 .day 31, check_f3783eef4937_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第二十七条　禁止擅自买卖重点保护的澄江化石。
公安、海关、工商等部门依法没收的澄江化石应当逐一造册登记、妥善保管，并在结案之日起30日内移交澄江化石地管理机构或者同级国土资源行政部门依法处理。
日数余量 · 「30日内」
-/
def check_f3783eef4937_27 := remaining .day 30
theorem rule_f3783eef4937_27 (used : Nat) :
    (∃ r : Int, check_f3783eef4937_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3783eef4937_27 .day 29, check_f3783eef4937_27 .day 30, check_f3783eef4937_27 .day 31, check_f3783eef4937_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第二十九条　违反本条例第十一条第二款规定的，由澄江化石地管理机构责令改正，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_f3783eef4937_29 := inBand 50000 100000
theorem rule_f3783eef4937_29 (fen : Nat) :
    check_f3783eef4937_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f3783eef4937_29 49999, check_f3783eef4937_29 50000, check_f3783eef4937_29 100000, check_f3783eef4937_29 100001) =
    (false, true, true, false) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第三十一条　违反本条例第十八条规定的，由澄江化石地管理机构责令停止违法行为，按照下列规定予以处罚：
（一）违反第二项规定的，处2万元以上10万元以下罚款；
（二）违反第三项规定的，按照本条例第三十二条的规定从重处罚。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_f3783eef4937_31 := inBand 2000000 10000000
theorem rule_f3783eef4937_31 (fen : Nat) :
    check_f3783eef4937_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f3783eef4937_31 1999999, check_f3783eef4937_31 2000000, check_f3783eef4937_31 10000000, check_f3783eef4937_31 10000001) =
    (false, true, true, false) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第三十二条　违反本条例第十九条规定的，由澄江化石地管理机构责令停止违法行为，按照下列规定予以处罚：
（一）违反第二项、第三项规定的，处20万元以上50万元以下罚款；
（二）违反第四项规定的，处5000元以上1万元以下罚款；
（三）违反第五项规定的，处2000元以上1万元以下罚款。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_f3783eef4937_32 := inBand 20000000 50000000
theorem rule_f3783eef4937_32 (fen : Nat) :
    check_f3783eef4937_32 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_f3783eef4937_32 19999999, check_f3783eef4937_32 20000000, check_f3783eef4937_32 50000000, check_f3783eef4937_32 50000001) =
    (false, true, true, false) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第三十三条　违反本条例第二十一条第二款规定的，由澄江化石地管理机构责令停止违法行为，没收违法所得，并处2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_f3783eef4937_33 := inBand 200000 500000
theorem rule_f3783eef4937_33 (fen : Nat) :
    check_f3783eef4937_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_f3783eef4937_33 199999, check_f3783eef4937_33 200000, check_f3783eef4937_33 500000, check_f3783eef4937_33 500001) =
    (false, true, true, false) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第三十五条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_f3783eef4937_35 := reached 20170701
theorem rule_f3783eef4937_35 (d : Nat) (h : check_f3783eef4937_35 d) (later : Nat) (le : d ≤ later) :
    check_f3783eef4937_35 later := reached_later h le
example : ¬ check_f3783eef4937_35 20170630 ∧ check_f3783eef4937_35 20170701 := by
  unfold check_f3783eef4937_35 reached
  decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第十一条　县级以上人民政府自然资源部门应当按照国土空间规划和燃气发展规划，保障燃气设施建设用地和预留用地需求。
新建、扩建和改建市政燃气管网，以及储配站、门站、加气站、供应站等厂站，应当符合国土空间规划和燃气发展规划。
对燃气发展规划范围内的燃气设施建设工程，自然资源部门在核发建设项目用地预审与选址意见书时，应当就燃气设施建设工程是否符合燃气发展规划书面征求同级燃气管理部门意见，燃气管理部门应当在收件之日起5个工作日内出具意见。
工作日数余量 · 「5个工作日内」
-/
def check_945afbc0a546_11 := remaining .workday 5
theorem rule_945afbc0a546_11 (used : Nat) :
    (∃ r : Int, check_945afbc0a546_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_945afbc0a546_11 .workday 4, check_945afbc0a546_11 .workday 5, check_945afbc0a546_11 .workday 6, check_945afbc0a546_11 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第二十五条　瓶装燃气经营者不得有下列行为：
（一）使用非法制造、报废、改装的气瓶或者未经检验、检验不合格、无气瓶信息标识的气瓶充装燃气；
（二）擅自为非自有产权气瓶充装燃气；
（三）充装不符合充装介质要求的燃气；
（四）销售未经许可的充装单位的瓶装燃气或者销售充装单位擅自为非自有产权气瓶充装的瓶装燃气；
（五）购销不符合国家质量标准的燃气。
禁止行为 · 「瓶装燃气经营者不得有下列行为：」
-/
def check_945afbc0a546_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_945afbc0a546_25 (x1 x2 x3 x4 x5 : Bool) :
    check_945afbc0a546_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_945afbc0a546_25, and_assoc]
example : (check_945afbc0a546_25 false false false false false, check_945afbc0a546_25 false false false false true, check_945afbc0a546_25 true false false false false) =
    (false, true, true) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第三十七条　燃气用户以及有关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门，擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）在不具备安全条件的场所使用、储存燃气；
（五）改变燃气用途或者转供燃气；
（六）盗用燃气；
（七）阻碍、阻止对燃气设施的巡查、检测、维修维护、抢修作业；
（八）损坏或者改变气瓶标识、电子标签或者漆色；
（九）加热、摔砸或者倒置气瓶；
（十）用气瓶倒灌燃气或者倾倒气瓶内残液。
禁止行为 · 「燃气用户以及有关单位和个人不得有下列行为：」
-/
def check_945afbc0a546_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_945afbc0a546_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_945afbc0a546_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_945afbc0a546_37, and_assoc]
example : (check_945afbc0a546_37 false false false false false false false false false false, check_945afbc0a546_37 false false false false false false false false false true, check_945afbc0a546_37 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第五十七条　违反本条例第十六条第二款规定，未取得燃气经营许可证从事燃气经营活动的，由燃气管理部门责令停止违法行为，处5万元以上50万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
违反本条例第十六条第二款规定，燃气经营者不按照燃气经营许可证的规定从事燃气经营活动的，由燃气管理部门责令限期改正，处3万元以上20万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_945afbc0a546_57 := inBand 5000000 50000000
theorem rule_945afbc0a546_57 (fen : Nat) :
    check_945afbc0a546_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_945afbc0a546_57 4999999, check_945afbc0a546_57 5000000, check_945afbc0a546_57 50000000, check_945afbc0a546_57 50000001) =
    (false, true, true, false) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第五十八条　违反本条例第二十五条第一项至第三项、第二十八条第一款规定的，由市场监督管理部门责令改正，处2万元以上20万元以下罚款；情节严重的，吊销充装许可证。
违反本条例第二十五条第五项规定的，由燃气管理部门责令限期改正，处1万元以上3万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_945afbc0a546_58 := inBand 2000000 20000000
theorem rule_945afbc0a546_58 (fen : Nat) :
    check_945afbc0a546_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_945afbc0a546_58 1999999, check_945afbc0a546_58 2000000, check_945afbc0a546_58 20000000, check_945afbc0a546_58 20000001) =
    (false, true, true, false) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第五十九条　违反本条例第三十七条第七项规定，阻碍、阻止对燃气设施抢修致使燃气设施抢修不能正常进行，违反治安管理处罚法的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
违反本条例第三十七条第八项至第十项规定的，由燃气管理部门责令限期改正，对个人处500元以上1000元以下罚款，对单位处5000元以上3万元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_945afbc0a546_59 := inBand 50000 100000
theorem rule_945afbc0a546_59 (fen : Nat) :
    check_945afbc0a546_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_945afbc0a546_59 49999, check_945afbc0a546_59 50000, check_945afbc0a546_59 100000, check_945afbc0a546_59 100001) =
    (false, true, true, false) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第六十条　违反本条例第三十八条规定，餐饮等行业的生产经营单位使用燃气未安装可燃气体报警装置的，由燃气管理部门责令限期改正，处5万元以下罚款；逾期未改正的，处5万元以上20万元以下罚款，对其直接负责的主管人员和其他直接责任人员处1万元以上2万元以下罚款；情节严重的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_945afbc0a546_60 := inBand 5000000 20000000
theorem rule_945afbc0a546_60 (fen : Nat) :
    check_945afbc0a546_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_945afbc0a546_60 4999999, check_945afbc0a546_60 5000000, check_945afbc0a546_60 20000000, check_945afbc0a546_60 20000001) =
    (false, true, true, false) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第六十二条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_945afbc0a546_62 := reached 20230801
theorem rule_945afbc0a546_62 (d : Nat) (h : check_945afbc0a546_62 d) (later : Nat) (le : d ≤ later) :
    check_945afbc0a546_62 later := reached_later h le
example : ¬ check_945afbc0a546_62 20230731 ∧ check_945afbc0a546_62 20230801 := by
  unfold check_945afbc0a546_62 reached
  decide

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文
第三十二条　重点水源涵养区内禁止下列行为：
（一）盗伐、滥伐林木和破坏草地；
（二）使用高毒、高残留农药；
（三）利用溶洞、渗井、渗坑、裂隙排放、倾倒含有毒有害物质的废水、废渣；
（四）向水体排放废水、倾倒工业废渣、城镇垃圾或者其他废弃物；
（五）在江河、渠道、水库最高水位线以下的滩地、岸坡堆放、存贮固体废弃物或者其他污染物；
（六）利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水或者其他废弃物。
禁止行为 · 「重点水源涵养区内禁止下列行为：」
-/
def check_2acda9c27ecf_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2acda9c27ecf_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2acda9c27ecf_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2acda9c27ecf_32, and_assoc]
example : (check_2acda9c27ecf_32 false false false false false false, check_2acda9c27ecf_32 false false false false false true, check_2acda9c27ecf_32 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文
第三十三条　重点污染控制区内除重点水源涵养区禁止的行为外，还禁止下列行为：
（一）新建、扩建工业园区；
（二）新建、扩建重点水污染物排放的工业项目；
（三）新建、改建、扩建经营性陵园、公墓。
禁止行为 · 「重点污染控制区内除重点水源涵养区禁止的行为外，还禁止下列行为：」
-/
def check_2acda9c27ecf_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2acda9c27ecf_33 (x1 x2 x3 : Bool) :
    check_2acda9c27ecf_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2acda9c27ecf_33, and_assoc]
example : (check_2acda9c27ecf_33 false false false, check_2acda9c27ecf_33 false false true, check_2acda9c27ecf_33 true false false) =
    (false, true, true) := by decide

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文
第三十四条　水源保护核心区内除重点污染控制区、重点水源涵养区禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建排污口；
（二）围河造地、围垦河道；
（三）围堰、围网、网箱养殖；
（四）规模化畜禽养殖；
（五）损毁水利、水文、科研、气象、测量、环境监测等设施设备；
（六）挖砂、采石、取土、采矿。
禁止行为 · 「水源保护核心区内除重点污染控制区、重点水源涵养区禁止的行为外，还禁止下列行为：」
-/
def check_2acda9c27ecf_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2acda9c27ecf_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2acda9c27ecf_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2acda9c27ecf_34, and_assoc]
example : (check_2acda9c27ecf_34 false false false false false false, check_2acda9c27ecf_34 false false false false false true, check_2acda9c27ecf_34 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文
第四十条　补水工程设施管理范围内禁止下列行为：
（一）建设影响补水工程设施运行的建筑物、构筑物及其他设施；
（二）凿井、打桩、钻探、爆破等；
（三）破坏进出水泵站、井池、盗窃补水工程设施及防护设施；
（四）设置占压或者堵塞补水管道、设施、隧洞及检修洞进出口的障碍物；
（五）倾倒有毒或者有污染的物质；
（六）在隧洞、箱涵、明渠、渡槽和补水管道上开口、凿洞或者用其他方式擅自取水。
禁止行为 · 「补水工程设施管理范围内禁止下列行为：」
-/
def check_2acda9c27ecf_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2acda9c27ecf_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2acda9c27ecf_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2acda9c27ecf_40, and_assoc]
example : (check_2acda9c27ecf_40 false false false false false false, check_2acda9c27ecf_40 false false false false false true, check_2acda9c27ecf_40 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第十八条　城市建成区内禁止下列行为：
（一）擅自摆摊设点、占道生产、经营或者堆放物品；
（二）在公共场所随地吐痰、便溺，乱扔烟蒂、纸屑、塑料袋、果皮、食物残渣等废弃物；
（三）损坏草坪、树木，采摘公共场所的花卉、果实等；
（四）在城市道路和公共场所清洗车辆，违反规定倾倒废水、废弃物；
（五）在露天场所或者垃圾容器内焚烧垃圾和其他物品；
（六）在城市道路、公共场所堆放废弃物、渣土；
（七）在人行道、车行道搭设移动或者永久性设施；
（八）在建筑物、构筑物上乱刻乱画或者任意摆放物品，粘贴、悬挂有碍市容市貌的广告、标语、标识和其他宣传品；
（九）在公共场所停放遗体、搭设灵棚（堂）、沿街游丧等。
禁止行为 · 「城市建成区内禁止下列行为：」
-/
def check_b9e686adc1df_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_b9e686adc1df_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_b9e686adc1df_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_b9e686adc1df_18, and_assoc]
example : (check_b9e686adc1df_18 false false false false false false false false false, check_b9e686adc1df_18 false false false false false false false false true, check_b9e686adc1df_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第二十四条　在城市建成区的玉溪大河等河道管理范围内禁止下列行为：
（一）擅自搭建建筑物、构筑物；
（二）弃置矿渣、石渣、煤灰、泥土、垃圾等；
（三）从事污染水体的生产、经营活动。
禁止行为 · 「在城市建成区的玉溪大河等河道管理范围内禁止下列行为：」
-/
def check_b9e686adc1df_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b9e686adc1df_24 (x1 x2 x3 : Bool) :
    check_b9e686adc1df_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b9e686adc1df_24, and_assoc]
example : (check_b9e686adc1df_24 false false false, check_b9e686adc1df_24 false false true, check_b9e686adc1df_24 true false false) =
    (false, true, true) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第四十七条　违反下列规定的行为，由住房和城乡建设行政主管部门责令改正，并按照下列规定处罚：
（一）违反本条例第十二条规定的，可处1000元以上5000元以下罚款。
（二）违反本条例第十三条第一款规定的，可处2万元以上10万元以下罚款。
（三）违反本条例第三十条第一款规定，绿化费用达不到规定费用比例的，处应投入绿化费用1倍以上3倍以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_b9e686adc1df_47 := inBand 100000 500000
theorem rule_b9e686adc1df_47 (fen : Nat) :
    check_b9e686adc1df_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b9e686adc1df_47 99999, check_b9e686adc1df_47 100000, check_b9e686adc1df_47 500000, check_b9e686adc1df_47 500001) =
    (false, true, true, false) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第四十八条　违反下列规定的行为，由城市管理综合行政执法部门责令改正，并按照下列规定处罚：
（一）违反本条例第十四条第一款、第十五条、第十七条规定的，可处300元以上3000元以下罚款；情节严重的，处3000元以上3万元以下罚款。
（二）违反本条例第十八条第一项规定的，可处100元以上1000元以下罚款；违反本条例第十八条第二项规定的，可处10元以上50元以下罚款；违反本条例第十八条第三项规定的，可处50元以上500元以下罚款；违反本条例第十八条第四至九项、第三十七条第二款规定的，可处200元以上1000元以下罚款。
（三）违反本条例第二十一条规定的，对养犬个人处200元以上1000元以下罚款；对养犬单位处2000元以上1万元以下罚款。
（四）违反本条例第二十五条第二款规定的，责令拆除或者没收燃用高污染燃料的设施，违反第三款规定的，可处2000元以上1万元以下罚款。
（五）违反本条例第二十六条第一、三、四项规定的，可处200元以上500元以下罚款，违反第二、五项规定的，可处5000元以上2万元以下罚款。
（六）违反本条例第三十九条第二款规定的，没收违法所得，对摩托车驾驶人处500元以上3000元以下罚款；对非法营运车辆的驾驶人处5000元以上3万元以下罚款；情节严重的，依法没收从事非法营运的车辆。
罚款区间 · 「300元以上3000元以下罚款」
-/
def check_b9e686adc1df_48 := inBand 30000 300000
theorem rule_b9e686adc1df_48 (fen : Nat) :
    check_b9e686adc1df_48 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_b9e686adc1df_48 29999, check_b9e686adc1df_48 30000, check_b9e686adc1df_48 300000, check_b9e686adc1df_48 300001) =
    (false, true, true, false) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第四十九条　有下列情形之一的，按照下列规定处罚：
（一）违反本条例第二十条规定的，由工商行政管理部门责令改正，可处2000元以上1万元以下罚款。
（二）违反本条例第二十二条第二款规定的，由卫生行政管理部门责令改正，处500元以上2000元以下罚款。
（三）违反本条例第二十四条规定的，由水行政主管部门责令改正，没收违法所得，可处500元以上3000元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_b9e686adc1df_49 := inBand 200000 1000000
theorem rule_b9e686adc1df_49 (fen : Nat) :
    check_b9e686adc1df_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b9e686adc1df_49 199999, check_b9e686adc1df_49 200000, check_b9e686adc1df_49 1000000, check_b9e686adc1df_49 1000001) =
    (false, true, true, false) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第五十条　违反城市道路交通安全管理规定的行为，由公安交通管理部门按照下列规定处罚：
（一）违反本条例第三十二条规定的，处警告或者200元以下罚款。
（二）违反本条例第三十三条规定的，对机动车驾驶人处警告或者200元以下罚款，对非机动车驾驶人处警告或者50元以下罚款。
（三）违反本条例第三十四条规定的，处1000元以上2000元以下罚款，可并处吊销机动车驾驶证，一年内不得重新取得机动车驾驶证；构成犯罪的，依法追究刑事责任。
（四）违反本条例第三十七条第二款规定的，责令恢复原状，可处200元以上1000元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_b9e686adc1df_50 := inBand 100000 200000
theorem rule_b9e686adc1df_50 (fen : Nat) :
    check_b9e686adc1df_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_b9e686adc1df_50 99999, check_b9e686adc1df_50 100000, check_b9e686adc1df_50 200000, check_b9e686adc1df_50 200001) =
    (false, true, true, false) := by decide

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文
第三十七条　扩散、放生或者丢弃外来入侵物种的，由县级以上人民政府林业、农业行政主管部门按照各自职权责令改正，处2000元以上1万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
擅自释放或者丢弃外来物种的，按照相关法律、行政法规的规定处罚。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_79a220f59bf1_37 := inBand 200000 1000000
theorem rule_79a220f59bf1_37 (fen : Nat) :
    check_79a220f59bf1_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_79a220f59bf1_37 199999, check_79a220f59bf1_37 200000, check_79a220f59bf1_37 1000000, check_79a220f59bf1_37 1000001) =
    (false, true, true, false) := by decide

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文
第二十五条　禁止下列危害电信设施的行为：
（一）侵占、哄抢、盗窃电信设施；
（二）采用截断通信线路、损毁通信设备等手段故意破坏电信设施；
（三）擅自改动或者迁移他人的电信线路及其他电信设施；
（四）在电信设施安全保护范围内挖沙、采石、取土、堆土、钻探、挖沟，设置粪池、牲畜圈、沼气池等；
（五）在有地下管道、通信光（电）缆标志的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣；
（六）点火烧荒、爆破、堆放或者停放易燃易爆物品危及电信设施安全；
（七）向电信设施射击、抛掷物体；
（八）在电信设施上附挂物体、攀附农作物、拴系牲畜、攀爬杆塔；
（九）涂改、移动、拆除或者损毁电信设施警示标识、保护设施；
（十）其他危害电信设施安全的行为。
禁止行为 · 「禁止下列危害电信设施的行为：」
-/
def check_8c89f888c171_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8c89f888c171_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8c89f888c171_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8c89f888c171_25, and_assoc]
example : (check_8c89f888c171_25 false false false false false false false false false false, check_8c89f888c171_25 false false false false false false false false false true, check_8c89f888c171_25 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文
第三十二条　违反本条例第二十五条规定的，由省电信管理机构按照下列规定予以处罚：
（一）违反第一项、第二项规定的，对个人处5000元以上2万元以下罚款，对单位处2万元以上10万元以下罚款；
（二）违反第四项至第六项规定的，责令限期改正，逾期不改正的，对个人可以处1000元以上5000元以下罚款，对单位可以处2万元以上10万元以下罚款；
（三）违反第七项至第九项规定的，予以警告，责令改正；情节严重的，处1000元以上5000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_8c89f888c171_32 := inBand 500000 2000000
theorem rule_8c89f888c171_32 (fen : Nat) :
    check_8c89f888c171_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8c89f888c171_32 499999, check_8c89f888c171_32 500000, check_8c89f888c171_32 2000000, check_8c89f888c171_32 2000001) =
    (false, true, true, false) := by decide

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文
第三十四条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_8c89f888c171_34 := reached 20260815
theorem rule_8c89f888c171_34 (d : Nat) (h : check_8c89f888c171_34 d) (later : Nat) (le : d ≤ later) :
    check_8c89f888c171_34 later := reached_later h le
example : ¬ check_8c89f888c171_34 20260814 ∧ check_8c89f888c171_34 20260815 := by
  unfold check_8c89f888c171_34 reached
  decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第十八条　任何单位和个人在距电力设施外围水平距离500米范围内进行爆破作业的，应当征得电力设施产权人的同意，提出安全防护方案报经县级以上电力行政主管部门批准后方可作业；未经批准，任何单位和个人不得爆破作业。
电力行政主管部门对报批的安全防护方案，应当在7日内作出是否批准的答复。
日数余量 · 「7日内」
-/
def check_b5cedd6ce132_18 := remaining .day 7
theorem rule_b5cedd6ce132_18 (used : Nat) :
    (∃ r : Int, check_b5cedd6ce132_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b5cedd6ce132_18 .day 6, check_b5cedd6ce132_18 .day 7, check_b5cedd6ce132_18 .day 8, check_b5cedd6ce132_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第二十二条　任何单位和个人在架空电力线路保护区内进行下列作业或者活动的，应当与电力设施产权人共同制定防护方案，并经县级以上电力行政主管部门会同有关部门批准：
（一）在架空电力线路保护区内进行农田水利基本建设工程及打桩、钻探、开挖等作业；
（二）起重机械的任何部位进入架空电力线路保护区进行施工；
（三）超过4米高度的车辆或者机械通过架空电力线路；
（四）小于导线距穿越物体之间的安全距离，通过架空电力线路保护区；
（五）其他可能危害架空电力线路保护区的作业或者活动。
电力行政主管部门对报批的防护方案应当在15日内作出是否批准的答复。
日数余量 · 「15日内」
-/
def check_b5cedd6ce132_22 := remaining .day 15
theorem rule_b5cedd6ce132_22 (used : Nat) :
    (∃ r : Int, check_b5cedd6ce132_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b5cedd6ce132_22 .day 14, check_b5cedd6ce132_22 .day 15, check_b5cedd6ce132_22 .day 16, check_b5cedd6ce132_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第二十九条　收购废旧电力设施应当经所在地县级公安机关许可。公安机关应当自收到申请之日起3日内作出受理或者不受理的决定，不受理的应当说明理由。受理的应当自收到申请之日起20日内，作出予以许可或者不予许可的决定。经审查予以许可的，颁发废旧电力设施收购许可证；不予许可的，应当书面通知申请人并说明理由。
单位或者个人申请收购废旧电力设施应当具备下列条件并提供相关证明材料：
（一）符合废旧电力设施器材收购业的设置技术标准；
（二）符合治安、消防、环境保护、城市管理等相关规定；
（三）法定代表人或者经营者持有本地居民身份证或者居住证，并有固定场所；
（四）收购场所与已建电力设施或者在建电力设施施工工地周边距离大于500米。
因违法收购废旧生产性金属受过刑事处罚的，在刑罚执行完毕之日起3年内，不得申请收购废旧电力设施。
日数余量 · 「自收到申请之日起3日内」
-/
def check_b5cedd6ce132_29 := remaining .day 3
theorem rule_b5cedd6ce132_29 (used : Nat) :
    (∃ r : Int, check_b5cedd6ce132_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b5cedd6ce132_29 .day 2, check_b5cedd6ce132_29 .day 3, check_b5cedd6ce132_29 .day 4, check_b5cedd6ce132_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第三十五条　电力设施与其他设施相互妨碍的，按照下列规定处理：
（一）电力设施建设在前，其他设施建设在后，其他设施的产权人应当自行拆除，拒不拆除的，由有关部门依法拆除。拆除其他设施可能给社会公共利益造成严重损害的，应当由电力设施产权人拆除电力设施，其他设施的产权人应当补偿电力设施产权人因此受到的直接损失；
（二）电力设施建设在后，其他设施建设在前，其他设施因电力设施建设需要拆除的，电力设施产权人应当按照国家有关规定给予补偿。
执行前款规定需要协商的，双方应当在确定拆除之日起30日内达成协议；不能达成协议的，任何一方可以申请有关部门协调处理，也可以向人民法院起诉。
日数余量 · 「30日内」
-/
def check_b5cedd6ce132_35 := remaining .day 30
theorem rule_b5cedd6ce132_35 (used : Nat) :
    (∃ r : Int, check_b5cedd6ce132_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b5cedd6ce132_35 .day 29, check_b5cedd6ce132_35 .day 30, check_b5cedd6ce132_35 .day 31, check_b5cedd6ce132_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第三十九条　电力设施保护区内的城镇绿化树、公路行道树的管理单位应当对树木进行定期修剪，保证树木的自然生长高度与架空电力线路之间的安全距离符合本条例和其他法律、法规的规定；未及时修剪，造成电力线路损坏或者他人人身、财产损失的，应当承担相应的责任。
电力设施产权人发现城镇绿化树、公路行道树的自然生长高度不符合本条例和其他法律、法规规定的安全距离的，应当向有关部门提出修剪申请。自申请之日起7日内不修剪的，电力设施产权人可以自行修剪；修剪前电力设施产权人应当告知有关部门，修剪费用由城镇绿化树、公路行道树的管理单位承担。
因不可抗力或者生产、交通事故致使树木倾斜、倒伏可能危及电力线路及人身安全时，电力设施产权人可以先行修剪、砍伐树木或者采取其他必要的处理措施，并自采取措施之日起3日内到有关部门补办手续。
日数余量 · 「自申请之日起7日内」
-/
def check_b5cedd6ce132_39 := remaining .day 7
theorem rule_b5cedd6ce132_39 (used : Nat) :
    (∃ r : Int, check_b5cedd6ce132_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b5cedd6ce132_39 .day 6, check_b5cedd6ce132_39 .day 7, check_b5cedd6ce132_39 .day 8, check_b5cedd6ce132_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第四十五条　国家机关及其工作人员有下列情形之一的，由有关主管部门对直接负责的主管人员和其他直接责任人员予以行政处分：
（一）未依法公告电力设施保护区的；
（二）在依法划定的电力设施保护区范围内批建建筑物、构筑物的；
（三）未采取措施保持树木自然生长高度与电力设施之间的安全距离，造成人身伤亡或者重大财产损失的；
（四）未及时依法查处盗窃和破坏电力设施等涉电违法犯罪案件的；
（五）未依照本条例的规定建立突发事件应急预案，造成电力设施遭受严重破坏或者重大社会影响的；
（六）不移交刑事案件的；
（七）其他未履行法定职责导致电力设施遭受损害的。
任一情形 · 「国家机关及其工作人员有下列情形之一的，由有关主管部门对直接负责的主管人员和其他直接责任人员予以行政处分：」
-/
def check_b5cedd6ce132_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b5cedd6ce132_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b5cedd6ce132_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b5cedd6ce132_45, and_assoc]
example : (check_b5cedd6ce132_45 false false false false false false false, check_b5cedd6ce132_45 false false false false false false true, check_b5cedd6ce132_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第四十七条　违反本条例第十九条、第二十条、第二十一条、第二十三条、第二十四条第一款规定的，电力设施产权人有权制止，并由县级以上电力行政主管部门责令改正，可以对单位处2000元以上1万元以下罚款，对个人处100元以上1000元以下罚款；造成损失的，由责任人依法承担赔偿责任。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_b5cedd6ce132_47 := inBand 200000 1000000
theorem rule_b5cedd6ce132_47 (fen : Nat) :
    check_b5cedd6ce132_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b5cedd6ce132_47 199999, check_b5cedd6ce132_47 200000, check_b5cedd6ce132_47 1000000, check_b5cedd6ce132_47 1000001) =
    (false, true, true, false) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第四十九条　违反本条例第二十九条第一款规定，未经许可收购废旧电力设施的，由县级以上公安机关责令限期改正，没收违法所得，并处违法所得1倍以上5倍以下罚款；没有违法所得的，可以处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_b5cedd6ce132_49 := inBand 100000 500000
theorem rule_b5cedd6ce132_49 (fen : Nat) :
    check_b5cedd6ce132_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b5cedd6ce132_49 99999, check_b5cedd6ce132_49 100000, check_b5cedd6ce132_49 500000, check_b5cedd6ce132_49 500001) =
    (false, true, true, false) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第五十条　违反本条例第三十条第一款、第二款规定的，由县级以上市场监管部门予以警告，可以并处100元以上1000元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_b5cedd6ce132_50 := inBand 10000 100000
theorem rule_b5cedd6ce132_50 (fen : Nat) :
    check_b5cedd6ce132_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b5cedd6ce132_50 9999, check_b5cedd6ce132_50 10000, check_b5cedd6ce132_50 100000, check_b5cedd6ce132_50 100001) =
    (false, true, true, false) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第五十一条　电力设施产权人有下列行为之一的，由县级以上电力行政主管部门责令限期改正，可以并处1万元以上5万元以下罚款；造成人身伤亡、重大财产损失的，依法承担赔偿责任：
（一）未依法设立电力设施保护标志的；
（二）违反国家、行业标准建设电力设施的；
（三）未按规定制定电力设施突发事件应急预案的；
（四）未对电力设施进行有效的维护和管理，造成人身伤亡、重大财产损失的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b5cedd6ce132_51 := inBand 1000000 5000000
theorem rule_b5cedd6ce132_51 (fen : Nat) :
    check_b5cedd6ce132_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b5cedd6ce132_51 999999, check_b5cedd6ce132_51 1000000, check_b5cedd6ce132_51 5000000, check_b5cedd6ce132_51 5000001) =
    (false, true, true, false) := by decide

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文
第五十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_107e7062defb_54 := reached 20220101
theorem rule_107e7062defb_54 (d : Nat) (h : check_107e7062defb_54 d) (later : Nat) (le : d ≤ later) :
    check_107e7062defb_54 later := reached_later h le
example : ¬ check_107e7062defb_54 20211231 ∧ check_107e7062defb_54 20220101 := by
  unfold check_107e7062defb_54 reached
  decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第九条　勘查登记管理机关应当自收到勘查登记申请之日起7日内作出是否受理的决定，自受理勘查登记申请之日起30日内，按申请在先的原则和国家有关规定作出准予登记或者不予登记的决定，并书面通知探矿权申请人，不予登记的，应说明理由。
准予登记的，探矿权申请人应当自收到通知之日起30日内，到勘查登记管理机关办理登记手续，领取勘查许可证；逾期不登记的，视为放弃申请。
日数余量 · 「自收到勘查登记申请之日起7日内」
-/
def check_6f9021159113_9 := remaining .day 7
theorem rule_6f9021159113_9 (used : Nat) :
    (∃ r : Int, check_6f9021159113_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6f9021159113_9 .day 6, check_6f9021159113_9 .day 7, check_6f9021159113_9 .day 8, check_6f9021159113_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第十六条　采矿权申请人在申请办理采矿登记前，应当持经批准的矿产储量报告或者地质勘查资料到采矿登管理机关申请划定矿区范围。
采矿登记管理机关应当自收到划定矿区范围申请之日起30日内完成审查。符合条件的，给予划定矿区范围；不合条件的，退回申请，并书面说明理由。
采矿权申请人应当在划定矿区范围两年内，作出矿资源开发利用方案；需要设立企业或者申请矿山建设立项的，应当按国家规定办理有关手续；申请开采城市规划区和风景名胜区区域内矿产资源的，应当先经建设行政主管门同意，再申请采矿登记，领取采矿许可证。逾期不申请采矿登记的，视为放弃已划定的矿区范围。
采矿权申请人申请办理采矿登记，应当按采矿登记管理机关的规定提交各项材料。
日数余量 · 「自收到划定矿区范围申请之日起30日内」
-/
def check_6f9021159113_16 := remaining .day 30
theorem rule_6f9021159113_16 (used : Nat) :
    (∃ r : Int, check_6f9021159113_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6f9021159113_16 .day 29, check_6f9021159113_16 .day 30, check_6f9021159113_16 .day 31, check_6f9021159113_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第二十二条　在采矿许可证有效期内，有下列情形之一的，采矿权人应当向采矿登记管理机关申请办理变更登记：
（一）变更矿区范围的；
（二）变更主要开采矿种的；
（三）变更开采方式的；
（四）变更矿山企业名称、地址、法定代表人的；
（五）转让采矿权的。
任一情形 · 「在采矿许可证有效期内，有下列情形之一的，采矿权人应当向采矿登记管理机关申请办理变更登记：」
-/
def check_6f9021159113_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6f9021159113_22 (x1 x2 x3 x4 x5 : Bool) :
    check_6f9021159113_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6f9021159113_22, and_assoc]
example : (check_6f9021159113_22 false false false false false, check_6f9021159113_22 false false false false true, check_6f9021159113_22 true false false false false) =
    (false, true, true) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第二十八条　采矿权人应在出租合同签订之日起30日内，报原颁发采矿许可证的登记管理机关批准，出租合同自批准之日起生效。采矿权出租期间，出租人和承租人依法律、法规的规定和出租合同的约定享有权利、承担义务。
日数余量 · 「30日内」
-/
def check_6f9021159113_28 := remaining .day 30
theorem rule_6f9021159113_28 (used : Nat) :
    (∃ r : Int, check_6f9021159113_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6f9021159113_28 .day 29, check_6f9021159113_28 .day 30, check_6f9021159113_28 .day 31, check_6f9021159113_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第二十九条　采矿权抵押应签订抵押合同。抵押双方当事人应当在签订抵押合同之日起30日内，凭采矿许可证和抵押合同向原颁发采矿许可证的登记管理机关办理备案手续。不办理备案手续的，抵押合同无效。
采矿权抵押时，其矿区范围内的采矿设施随之抵押。
日数余量 · 「30日内」
-/
def check_6f9021159113_29 := remaining .day 30
theorem rule_6f9021159113_29 (used : Nat) :
    (∃ r : Int, check_6f9021159113_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6f9021159113_29 .day 29, check_6f9021159113_29 .day 30, check_6f9021159113_29 .day 31, check_6f9021159113_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第三十一条　抵押合同变更、终止或者解除的，抵押双方当事人应当在事实发生之日起10日内，书面报告抵押备案机关。
日数余量 · 「10日内」
-/
def check_6f9021159113_31 := remaining .day 10
theorem rule_6f9021159113_31 (used : Nat) :
    (∃ r : Int, check_6f9021159113_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6f9021159113_31 .day 9, check_6f9021159113_31 .day 10, check_6f9021159113_31 .day 11, check_6f9021159113_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第三十六条　违反本条例规定，未取得勘查许可证、采矿许可证擅自进行勘查、采矿活动的；或者超越批准的勘查范围、矿区范围进行勘查、采矿活动的，责令停止违法行为，赔偿损失，没收采出的矿产品和违法所得，并处5000元以上10万元以下罚款；越界勘查、开采矿产资源，情节严重的，吊销勘查许可证、采矿许可证。
罚款区间 · 「5000元以上10万元以下罚款」
-/
def check_6f9021159113_36 := inBand 500000 10000000
theorem rule_6f9021159113_36 (fen : Nat) :
    check_6f9021159113_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (check_6f9021159113_36 499999, check_6f9021159113_36 500000, check_6f9021159113_36 10000000, check_6f9021159113_36 10000001) =
    (false, true, true, false) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第三十九条　勘查、开采矿产资源造成矿山地质环境破坏或地质灾害的，责令限期治理，并处1万元以上10万元以下罚款；情节严重的，吊销勘查许可证、采矿许可证。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_6f9021159113_39 := inBand 1000000 10000000
theorem rule_6f9021159113_39 (fen : Nat) :
    check_6f9021159113_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f9021159113_39 999999, check_6f9021159113_39 1000000, check_6f9021159113_39 10000000, check_6f9021159113_39 10000001) =
    (false, true, true, false) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第四十一条　违反本条例规定，不完成国家规定的最低勘查投入的，责令限期改正，逾期不改的，处5000元以上5万元以下罚款，情节严重的，吊销勘查许可证。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_6f9021159113_41 := inBand 500000 5000000
theorem rule_6f9021159113_41 (fen : Nat) :
    check_6f9021159113_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6f9021159113_41 499999, check_6f9021159113_41 500000, check_6f9021159113_41 5000000, check_6f9021159113_41 5000001) =
    (false, true, true, false) := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文
第二十二条　社会保险经办机构应当按规定建立单位缴费档案和个人账户，为缴费单位和缴费个人查询缴费记录或者个人账户提供免费服务。当事人提出查询记录清单与实际情况不符的，社会保险经办机构应当及时复核，并在10个工作日内将复核结果告知当事人。
工作日数余量 · 「10个工作日内」
-/
def check_86cf78450574_22 := remaining .workday 10
theorem rule_86cf78450574_22 (used : Nat) :
    (∃ r : Int, check_86cf78450574_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_86cf78450574_22 .workday 9, check_86cf78450574_22 .workday 10, check_86cf78450574_22 .workday 11, check_86cf78450574_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文
第二十九条　违反本条例第十三条规定的，由劳动保障行政部门或者地方税务机关依照法定职权责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员处1000元以上5000元以下的罚款；情节特别严重的，对直接负责的主管人员和其他直接责任人员处5000元以上1万元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_86cf78450574_29 := inBand 100000 500000
theorem rule_86cf78450574_29 (fen : Nat) :
    check_86cf78450574_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_86cf78450574_29 99999, check_86cf78450574_29 100000, check_86cf78450574_29 500000, check_86cf78450574_29 500001) =
    (false, true, true, false) := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文
第三十一条　在责令限期缴纳期满后仍不缴纳社会保险费的，由地方税务机关从欠缴之日起按日加收欠缴费额万分之五的滞纳金，并对直接负责的主管人员和其他直接责任人员处5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_86cf78450574_31 := inBand 500000 2000000
theorem rule_86cf78450574_31 (fen : Nat) :
    check_86cf78450574_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_86cf78450574_31 499999, check_86cf78450574_31 500000, check_86cf78450574_31 2000000, check_86cf78450574_31 2000001) =
    (false, true, true, false) := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文
第三十二条　违反本条例第二十六条第二款规定的，由有关部门依法责令限期改正，对缴费单位处以2000元以上2万元以下的罚款，并可以对直接负责的主管人员和其他直接责任人员处以1000元以上5000元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_86cf78450574_32 := inBand 200000 2000000
theorem rule_86cf78450574_32 (fen : Nat) :
    check_86cf78450574_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_86cf78450574_32 199999, check_86cf78450574_32 200000, check_86cf78450574_32 2000000, check_86cf78450574_32 2000001) =
    (false, true, true, false) := by decide

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文
第六十条　市场信用服务机构、行业协会、商会、其他企业事业单位和社会组织及其工作人员违反本条例规定，有下列行为之一的，由县级以上社会信用工作主管部门或者行业主管部门责令限期改正，没收违法所得，对单位并处5万元以上10万元以下罚款；情节严重的，处10万元以上20万元以下罚款；对直接负责的主管人员和其他直接责任人员并处1万元以上3万元以下罚款；情节严重的，处3万元以上5万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）违法采集、归集、获取或者出售信用信息的；
（二）泄露、篡改、虚构信用信息的；
（三）未经同意或者授权查询商业秘密、个人隐私等信息的；
（四）通过承诺评价得分和评价等级等方式承揽业务，或者在开展业务活动中弄虚作假的；
（五）侵害信用主体合法权益的其他行为。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_646339c1cae0_60 := inBand 5000000 10000000
theorem rule_646339c1cae0_60 (fen : Nat) :
    check_646339c1cae0_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_646339c1cae0_60 4999999, check_646339c1cae0_60 5000000, check_646339c1cae0_60 10000000, check_646339c1cae0_60 10000001) =
    (false, true, true, false) := by decide

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文
第三十九条　本条例自2019年12月1日起施行。
施行日 · 「本条例自2019年12月1日起施行。」
-/
def check_60ebaf5d7016_39 := reached 20191201
theorem rule_60ebaf5d7016_39 (d : Nat) (h : check_60ebaf5d7016_39 d) (later : Nat) (le : d ≤ later) :
    check_60ebaf5d7016_39 later := reached_later h le
example : ¬ check_60ebaf5d7016_39 20191130 ∧ check_60ebaf5d7016_39 20191201 := by
  unfold check_60ebaf5d7016_39 reached
  decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十条　在生产经营的食品中添加罂粟壳、罂粟籽、罂粟苗等毒品原植物、种子、幼苗及其制品的，由食品监管行政主管部门给予警告，没收违法所得、违法生产经营的食品和原料，可以处500元以上2000元以下罚款；情节严重的，处2000元以上1万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_0b7bf317dc4a_60 := inBand 50000 200000
theorem rule_0b7bf317dc4a_60 (fen : Nat) :
    check_0b7bf317dc4a_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0b7bf317dc4a_60 49999, check_0b7bf317dc4a_60 50000, check_0b7bf317dc4a_60 200000, check_0b7bf317dc4a_60 200001) =
    (false, true, true, false) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十一条　药品生产、批发、零售企业发现出售的含麻黄碱类复方制剂被用于非法目的，或者超过正常医疗需求，大量、多次购买含麻黄碱类复方制剂，未立即停止销售并向有关部门报告的，由药品监管行政主管部门予以警告，并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_0b7bf317dc4a_61 := inBand 1000000 3000000
theorem rule_0b7bf317dc4a_61 (fen : Nat) :
    check_0b7bf317dc4a_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b7bf317dc4a_61 999999, check_0b7bf317dc4a_61 1000000, check_0b7bf317dc4a_61 3000000, check_0b7bf317dc4a_61 3000001) =
    (false, true, true, false) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十二条　旅馆、洗浴、会所、茶馆、酒吧、歌舞厅、网吧等娱乐服务场所的经营者、管理者，在其场所内发现涉毒违法犯罪活动未报告的，由公安机关对单位处1万元以上3万元以下罚款，对直接负责的主管人员和其他直接责任人员，处5000元以上2万元以下罚款；情节严重的，责令限期停业整顿；处罚后再次发生上述行为的，由有关部门依法吊销许可证。
前款规定的场所限期停业整顿期间，不得变更法定代表人、负责人和企业名称等事项，不得使用该场所地址作为新设立同类场所的住所、经营场所。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_0b7bf317dc4a_62 := inBand 1000000 3000000
theorem rule_0b7bf317dc4a_62 (fen : Nat) :
    check_0b7bf317dc4a_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b7bf317dc4a_62 999999, check_0b7bf317dc4a_62 1000000, check_0b7bf317dc4a_62 3000000, check_0b7bf317dc4a_62 3000001) =
    (false, true, true, false) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十四条　邮政、寄递、物流等经营单位未实行寄递实名登记、收寄验视、信息保存、收寄人员培训等制度，由有关行政主管部门责令改正，予以警告；导致收寄、承运毒品，发生涉毒案件的，处1万元以上3万元以下罚款；情节严重的，可以责令限期停业整顿。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_0b7bf317dc4a_64 := inBand 1000000 3000000
theorem rule_0b7bf317dc4a_64 (fen : Nat) :
    check_0b7bf317dc4a_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b7bf317dc4a_64 999999, check_0b7bf317dc4a_64 1000000, check_0b7bf317dc4a_64 3000000, check_0b7bf317dc4a_64 3000001) =
    (false, true, true, false) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十五条　为无法提供合法来源证明及相关许可文件的易制毒化学品提供运输、仓储等服务的，有违法所得的，由公安机关没收违法所得，并处以违法所得2倍以上5倍以下罚款；无违法所得的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_0b7bf317dc4a_65 := inBand 1000000 3000000
theorem rule_0b7bf317dc4a_65 (fen : Nat) :
    check_0b7bf317dc4a_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b7bf317dc4a_65 999999, check_0b7bf317dc4a_65 1000000, check_0b7bf317dc4a_65 3000000, check_0b7bf317dc4a_65 3000001) =
    (false, true, true, false) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十六条　单位或者个人制作、发布、传播、转载、链接涉毒违法信息的，或者互联网服务提供者及网络空间的创建者、管理者发现他人利用互联网、网络空间进行涉毒违法犯罪活动，未向公安机关报告并采取停止传播、保存记录等措施的，由公安机关予以警告，没收违法所得，对单位处1万元以上3万元以下罚款，对个人处2000元以上5000元以下罚款；情节严重的，对单位处5万元以上15万元以下罚款，对个人处5000元以上1万元以下罚款，对互联网服务提供者可以责令限期停业整顿。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_0b7bf317dc4a_66 := inBand 1000000 3000000
theorem rule_0b7bf317dc4a_66 (fen : Nat) :
    check_0b7bf317dc4a_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b7bf317dc4a_66 999999, check_0b7bf317dc4a_66 1000000, check_0b7bf317dc4a_66 3000000, check_0b7bf317dc4a_66 3000001) =
    (false, true, true, false) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十七条　交通运输企业未建立驾驶人员涉毒筛查制度的，由交通管理部门责令改正，逾期不改正的，予以警告，并处5000元以上2万元以下罚款；交通运输企业发现驾驶人员有吸毒行为，未责令其立即停止驾驶并向相关部门报告的，由交通管理部门责令改正，处1万元以上5万元以下罚款；情节严重的，处5万元以上10万元以下罚款，并依法吊销相关许可证。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_0b7bf317dc4a_67 := inBand 500000 2000000
theorem rule_0b7bf317dc4a_67 (fen : Nat) :
    check_0b7bf317dc4a_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0b7bf317dc4a_67 499999, check_0b7bf317dc4a_67 500000, check_0b7bf317dc4a_67 2000000, check_0b7bf317dc4a_67 2000001) =
    (false, true, true, false) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十八条　制作、播出广播影视节目或者举办文艺演出，邀请因涉毒行为被公安机关查处未满3年或者尚未戒除毒瘾的人员作为主创人员的，由文化、广播电视行政主管部门按照职责对邀请方、播出方责令改正，处5万元以上15万元以下罚款。
播出上述人员代言的商业广告节目的，由市场监管行政主管部门责令停止发布广告，处广告费用1倍以上3倍以下罚款。
罚款区间 · 「5万元以上15万元以下罚款」
-/
def check_0b7bf317dc4a_68 := inBand 5000000 15000000
theorem rule_0b7bf317dc4a_68 (fen : Nat) :
    check_0b7bf317dc4a_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_0b7bf317dc4a_68 4999999, check_0b7bf317dc4a_68 5000000, check_0b7bf317dc4a_68 15000000, check_0b7bf317dc4a_68 15000001) =
    (false, true, true, false) := by decide

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文
第四十三条　科学技术人员有下列行为之一的，除依法承担法律责任外，由有关行政主管部门记入诚信档案，并自该行为被记入诚信档案之日起5年内取消作为直接责任人员申报科学技术计划项目或者科学技术奖励奖项的资格：
（一）在新技术及新产品开发、科学技术成果申报、科学技术奖励评审中采取欺骗等不正当手段，获取或者协助他人获取优惠待遇或者科学技术奖励的；
（二）在科学技术成果鉴定、专业技术职称评定、重大项目咨询论证或者科学技术项目实施中弄虚作假、徇私舞弊以及骗取科学技术项目立项和经费的；
（三）剽窃、篡改、假冒或者以其他方式侵害他人著作权、专利权、发现权、发明权和其他科学技术成果权的；
（四）侵犯本单位技术权益，私自转让本单位科学技术成果的；
（五）在科学技术研究、开发和推广应用中，因故意或者重大过失给国家和集体造成经济损失或者泄露科技秘密的。
任一情形 · 「科学技术人员有下列行为之一的，除依法承担法律责任外，由有关行政主管部门记入诚信档案，并自该行为被记入诚信档案之日起5年内取消作为直接责任人员申报科学技术计划项目或者科学技术奖励奖项的资格：」
-/
def check_44be6c3b5df0_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_44be6c3b5df0_43 (x1 x2 x3 x4 x5 : Bool) :
    check_44be6c3b5df0_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_44be6c3b5df0_43, and_assoc]
example : (check_44be6c3b5df0_43 false false false false false, check_44be6c3b5df0_43 false false false false true, check_44be6c3b5df0_43 true false false false false) =
    (false, true, true) := by decide

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文
第二十六条　境外组织违反本条例第二十一条第一款和第二款规定的，依法由县级以上人民政府文化和旅游行政部门责令改正，给予警告，没收违法所得及调查中取得的实物、资料；情节严重的，并处10万元以上50万元以下罚款。
境外个人违反本条例第二十一条第一款规定的，依法由县级以上人民政府文化和旅游行政部门责令改正，给予警告，没收违法所得及调查中取得的实物、资料；情节严重的，并处1万元以上5万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_74fbb3b67dc7_26 := inBand 10000000 50000000
theorem rule_74fbb3b67dc7_26 (fen : Nat) :
    check_74fbb3b67dc7_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_74fbb3b67dc7_26 9999999, check_74fbb3b67dc7_26 10000000, check_74fbb3b67dc7_26 50000000, check_74fbb3b67dc7_26 50000001) =
    (false, true, true, false) := by decide

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文
第十九条　统计调查对象有屡次迟报统计资料行为的，由县级以上人民政府统计机构责令改正，给予警告，对企业事业单位或者其他组织可以并处2000元以上1万元以下的罚款；对个体工商户可以并处200元以上1000元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_db7f0d5d78cf_19 := inBand 200000 1000000
theorem rule_db7f0d5d78cf_19 (fen : Nat) :
    check_db7f0d5d78cf_19 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_db7f0d5d78cf_19 199999, check_db7f0d5d78cf_19 200000, check_db7f0d5d78cf_19 1000000, check_db7f0d5d78cf_19 1000001) =
    (false, true, true, false) := by decide

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文
第二十条　统计调查对象违反本条例规定，有下列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，对企业事业单位或者其他组织可以予以通报，可以并处1万元以上5万元以下的罚款，情节严重的，并处5万元以上20万元以下的罚款；对个体工商户可以并处2000元以上1万元以下的罚款；对行政单位直接负责的主管人员和其他直接责任人员由有关部门依法给予处分：
（一）未按规定期限接受统计调查任务的；
（二）违反规定隐匿、毁弃统计报表、原始记录和原始凭证的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_db7f0d5d78cf_20 := inBand 1000000 5000000
theorem rule_db7f0d5d78cf_20 (fen : Nat) :
    check_db7f0d5d78cf_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_db7f0d5d78cf_20 999999, check_db7f0d5d78cf_20 1000000, check_db7f0d5d78cf_20 5000000, check_db7f0d5d78cf_20 5000001) =
    (false, true, true, false) := by decide

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文
第九条　赡养人应当履行对老年人精神上慰藉的义务，营造和睦关爱的家庭氛围。家庭成员应当尊重老年人的生活方式，关心老年人的精神需求。
与老年人分开居住的家庭成员，应当经常看望或者以电话、网络、书信等方式问候老年人。
赡养人应当经常看望入住养老机构的老年人，连续3个月未看望的，养老机构可以向赡养人所在单位、居住地的村（居）民委员会提出建议，收到建议的单位、村（居）民委员会应当在5个工作日内书面督促赡养人前往看望。
工作日数余量 · 「5个工作日内」
-/
def check_7f478852bd49_9 := remaining .workday 5
theorem rule_7f478852bd49_9 (used : Nat) :
    (∃ r : Int, check_7f478852bd49_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7f478852bd49_9 .workday 4, check_7f478852bd49_9 .workday 5, check_7f478852bd49_9 .workday 6, check_7f478852bd49_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文
第十三条　劳动保障行政部门应当在劳动者通过职业技能鉴定合格之日起三十日内，核发《中华人民共和国职业资格证书》。
核发职业资格证书按照下列规定执行：
（一）省劳动保障行政部门核发初级、中级、高级、技师、高级技师职业资格证书；
（二）州（地、市）劳动保障行政部门核发初级、中级职业资格证书；经省劳动保障行政部门授权的，可以核发高级职业资格证书；
（三）县（市、区）劳动保障行政部门核发初级职业资格证书。
用人单位对取得相应职业资格证书的劳动者，应当实行岗位与待遇相结合的制度。
日数余量 · 「三十日内」
-/
def check_e4a7f96d9fec_13 := remaining .day 30
theorem rule_e4a7f96d9fec_13 (used : Nat) :
    (∃ r : Int, check_e4a7f96d9fec_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e4a7f96d9fec_13 .day 29, check_e4a7f96d9fec_13 .day 30, check_e4a7f96d9fec_13 .day 31, check_e4a7f96d9fec_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文
第二十条　未取得职业技能鉴定许可证或者超出职业技能鉴定许可证范围进行职业技能鉴定的，由县以上劳动保障行政部门责令停止违法行为，宣布鉴定结果无效，退还申请鉴定人员交纳的费用，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e4a7f96d9fec_20 := inBand 100000 500000
theorem rule_e4a7f96d9fec_20 (fen : Nat) :
    check_e4a7f96d9fec_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e4a7f96d9fec_20 99999, check_e4a7f96d9fec_20 100000, check_e4a7f96d9fec_20 500000, check_e4a7f96d9fec_20 500001) =
    (false, true, true, false) := by decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文
第二十一条　职业技能鉴定机构在鉴定工作中弄虚作假的，其鉴定结果无效，由县以上劳动保障行政部门责令改正，并对职业技能鉴定机构处一万元以上五万元以下罚款，对直接
负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款;拒不改正的，由发证机关吊销职业技能鉴定许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e4a7f96d9fec_21 := inBand 1000000 5000000
theorem rule_e4a7f96d9fec_21 (fen : Nat) :
    check_e4a7f96d9fec_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e4a7f96d9fec_21 999999, check_e4a7f96d9fec_21 1000000, check_e4a7f96d9fec_21 5000000, check_e4a7f96d9fec_21 5000001) =
    (false, true, true, false) := by decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文
第二十三条　用人单位使用未取得职业资格证书的人员从事国家和省规定应当持证上岗工种的，由县以上劳动保障行政部门责令限期改正，拒不改正的，可以对用人单位按每使用一人处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e4a7f96d9fec_23 := inBand 20000 100000
theorem rule_e4a7f96d9fec_23 (fen : Nat) :
    check_e4a7f96d9fec_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e4a7f96d9fec_23 19999, check_e4a7f96d9fec_23 20000, check_e4a7f96d9fec_23 100000, check_e4a7f96d9fec_23 100001) =
    (false, true, true, false) := by decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文
第二十四条　伪造、变造、买卖职业资格证书的，由县以上劳动保障行政部门没收违法所得，并处违法所得一倍以上五倍以下罚款;无违法所得的，处一千元以上五千元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e4a7f96d9fec_24 := inBand 100000 500000
theorem rule_e4a7f96d9fec_24 (fen : Nat) :
    check_e4a7f96d9fec_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e4a7f96d9fec_24 99999, check_e4a7f96d9fec_24 100000, check_e4a7f96d9fec_24 500000, check_e4a7f96d9fec_24 500001) =
    (false, true, true, false) := by decide

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文
第二十二条　职工代表大会应当有三分之二以上的职工代表出席，方可召开。职工代表大会的选举、表决事项，获得本单位全体职工代表过半数赞成票方可通过。
选举、通过、决定重要事项时，应当采用无记名投票方式分项表决，分别决议。职工代表大会的决议应当在通过之日起5日内，向本单位全体职工公布。
日数余量 · 「5日内」
-/
def check_70e25de10976_22 := remaining .day 5
theorem rule_70e25de10976_22 (used : Nat) :
    (∃ r : Int, check_70e25de10976_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_70e25de10976_22 .day 4, check_70e25de10976_22 .day 5, check_70e25de10976_22 .day 6, check_70e25de10976_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文
第十六条　解除、终止劳动人事关系的，用人单位应当于劳动人事关系解除、终止之日起3个工作日内为职工出具解除、终止劳动人事关系的书面证明，10个工作日内支付相应的经济补偿金，并书面告知职工享有按照有关规定办理失业登记和享受失业保险待遇的权利。
用人单位未为职工办理失业保险或者解除、终止劳动人事关系相关手续时，由于用人单位原因造成失业职工延期登记无法领取失业救济金的，由用人单位按照国家和本省失业保险的标准一次性赔偿职工经济损失。
工作日数余量 · 「3个工作日内」
-/
def check_64f566872831_16 := remaining .workday 3
theorem rule_64f566872831_16 (used : Nat) :
    (∃ r : Int, check_64f566872831_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_64f566872831_16 .workday 2, check_64f566872831_16 .workday 3, check_64f566872831_16 .workday 4, check_64f566872831_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文
第三十五条　基层工会对本单位违反劳动法律、法规的行为有权提出改正意见，用人单位拒不改正的，基层工会应当及时向上级工会和当地劳动保障行政部门、人事行政部门报告。
县级以上地方工会或者产业工会对用人单位违反劳动法律、法规的行为，应当及时责成用人单位工会进行调查或者自行调查。查证属实的，应当向用人单位发出工会劳动法律监督意见书，用人单位应当在15日内作出书面答复；用人单位拒不答复又不改正的，县级以上地方工会或者产业工会应当向有管辖权的劳动保障行政部门、人事行政部门提交工会劳动法律监督建议书，提请劳动保障行政部门、人事行政部门依法查处，劳动保障行政部门、人事行政部门应当及时将处理结果告知工会。
日数余量 · 「15日内」
-/
def check_64f566872831_35 := remaining .day 15
theorem rule_64f566872831_35 (used : Nat) :
    (∃ r : Int, check_64f566872831_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_64f566872831_35 .day 14, check_64f566872831_35 .day 15, check_64f566872831_35 .day 16, check_64f566872831_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文
第三十九条　用人单位违反本条例第九条第一款、第二款规定不与职工订立、无故拖延订立书面劳动人事合同，或者订立的劳动人事合同法定条款不完备的，由劳动保障行政部门或者人事行政部门责令用人单位在30日内改正；逾期不改的，处以2000元以上2万元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_64f566872831_39 := inBand 200000 2000000
theorem rule_64f566872831_39 (fen : Nat) :
    check_64f566872831_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_64f566872831_39 199999, check_64f566872831_39 200000, check_64f566872831_39 2000000, check_64f566872831_39 2000001) =
    (false, true, true, false) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文
第四十二条　用人单位违反本条例第二十一条、第二十二条规定侵害职工劳动安全卫生权利的，由安全生产监督管理等部门责令限期改正，并可处以1000元以上1万元以下的罚款；逾期不改正的，提请县级以上人民政府决定停产停业整顿，并可处以2000元以上2万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_64f566872831_42 := inBand 100000 1000000
theorem rule_64f566872831_42 (fen : Nat) :
    check_64f566872831_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_64f566872831_42 99999, check_64f566872831_42 100000, check_64f566872831_42 1000000, check_64f566872831_42 1000001) =
    (false, true, true, false) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文
第四十四条　用人单位违反本条例第二十八条规定侵害女职工和未成年工劳动权益的，由劳动保障行政部门或者人事行政部门责令限期改正，按照被侵害女职工或者未成年工的人数，对用人单位处以每人1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_64f566872831_44 := inBand 100000 500000
theorem rule_64f566872831_44 (fen : Nat) :
    check_64f566872831_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_64f566872831_44 99999, check_64f566872831_44 100000, check_64f566872831_44 500000, check_64f566872831_44 500001) =
    (false, true, true, false) := by decide

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文
第二十条　违反本条例第十八条规定的，除可以依照有关法律、行政法规规定给予处罚的以外，由县级以上林业草原行政主管部门或者其授权的自然保护区管理机构没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，可以处以300元以上10000元以下的罚款。
罚款区间 · 「300元以上10000元以下的罚款」
-/
def check_8c9a3280ebba_20 := inBand 30000 1000000
theorem rule_8c9a3280ebba_20 (fen : Nat) :
    check_8c9a3280ebba_20 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_8c9a3280ebba_20 29999, check_8c9a3280ebba_20 30000, check_8c9a3280ebba_20 1000000, check_8c9a3280ebba_20 1000001) =
    (false, true, true, false) := by decide

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文
第二十一条　违反本条例规定，在自然保护区核心区、缓冲区内建设任何生产设施，实验区内建设污染环境、破坏资源或者景观的生产设施的，由县级以上林业草原行政主管部门责令限期拆除，并根据情节轻重处以5000元以上50000元以下罚款。
罚款区间 · 「5000元以上50000元以下罚款」
-/
def check_8c9a3280ebba_21 := inBand 500000 5000000
theorem rule_8c9a3280ebba_21 (fen : Nat) :
    check_8c9a3280ebba_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8c9a3280ebba_21 499999, check_8c9a3280ebba_21 500000, check_8c9a3280ebba_21 5000000, check_8c9a3280ebba_21 5000001) =
    (false, true, true, false) := by decide

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文
第二十三条　自然保护区管理机构违反本条例规定，有下列行为之一的，由林业草原行政主管部门责令改正，对直接责任人由其所在单位或者上级机关给予行政处分：
（一）拒绝林业草原行政主管部门或者生态环境行政主管部门监督检查，或者在被检查时弄虚作假的；
（二）开展参观、旅游活动未编制方案或者编制的方案不符合自然保护区管理目标的；
（三）开设与自然保护区保护方向不一致的参观、旅游项目的；
（四）不按照编制的方案开展参观、旅游活动的；
（五）违法批准人员进入自然保护区的核心区的；
（六）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「自然保护区管理机构违反本条例规定，有下列行为之一的，由林业草原行政主管部门责令改正，对直接责任人由其所在单位或者上级机关给予行政处分：」
-/
def check_8c9a3280ebba_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8c9a3280ebba_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8c9a3280ebba_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8c9a3280ebba_23, and_assoc]
example : (check_8c9a3280ebba_23 false false false false false false, check_8c9a3280ebba_23 false false false false false true, check_8c9a3280ebba_23 true false false false false false) =
    (false, true, true) := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文
第二十二条　新建、改建、扩建的建设项目，应当配套建设节水设施，节水设施的建设资金应当纳入主体工程投资总概算，并与主体工程同时设计、同时施工、同时投入使用。节水设施建设资金未纳入主体工程投资总概算的，由县级以上人民政府有关项目审批部门责令限期改正；逾期不改正的，处1万元以上5万元以下罚款。
建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由水行政主管部门依据职权，责令停止使用，限期改正，处5万元以上10万元以下罚款。逾期不改正，自备取水设施取水的，水行政主管部门不予办理取水许可；使用城镇公共供水的，水行政主管部门或者其他供水行政主管部门不予办理正式立户挂表供水。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_61bb90e5f8bb_22 := inBand 1000000 5000000
theorem rule_61bb90e5f8bb_22 (fen : Nat) :
    check_61bb90e5f8bb_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_61bb90e5f8bb_22 999999, check_61bb90e5f8bb_22 1000000, check_61bb90e5f8bb_22 5000000, check_61bb90e5f8bb_22 5000001) =
    (false, true, true, false) := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文
第二十六条　在城市规划区范围内日均用水量达到150立方米以上的新建、改建、扩建建设项目和具备建设再生水设施条件的现有建筑，应当配套建设再生水利用设施或者就近利用市政集中式再生水管网建设单位内部的再生水管网及加压设施。违反前述规定的，由水行政主管部门或者其他供水行政主管部门责令限期改正；逾期不改正的，处5万元以上10万元以下罚款，并削减其用水指标。
再生水利用设施应当保持正常运转。擅自停止运转的，由水行政主管部门或者其他供水行政主管部门责令限期改正；逾期不改正的，处5000元以上1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_61bb90e5f8bb_26 := inBand 5000000 10000000
theorem rule_61bb90e5f8bb_26 (fen : Nat) :
    check_61bb90e5f8bb_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_61bb90e5f8bb_26 4999999, check_61bb90e5f8bb_26 5000000, check_61bb90e5f8bb_26 10000000, check_61bb90e5f8bb_26 10000001) =
    (false, true, true, false) := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文
第二十七条　用水应当计量收费。
未安装计量设施或者实行包费用水的（农业灌溉用水除外），由水行政主管部门或者其他供水行政主管部门责令限期安装计量设施，并按照日最大取水量或者用水量计征水资源费或者水费，处5000元以上2万元以下罚款；情节严重，自备取水设施取水的，吊销取水许可证；使用公共供水的，由水行政主管部门或者其他供水行政主管部门削减其用水指标。
纳入基本建设程序管理的新建城镇居民住宅应当按照一户一表、供水抄表结算到户的要求设计和建设。已建住宅未实行一户一表、供水抄表结算到户的，当地县级以上人民政府及其水行政主管部门或者其他供水行政主管部门应当督促供水企业按照政府、供水企业、用水户公平负担的原则有计划地组织改造。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_61bb90e5f8bb_27 := inBand 500000 2000000
theorem rule_61bb90e5f8bb_27 (fen : Nat) :
    check_61bb90e5f8bb_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_61bb90e5f8bb_27 499999, check_61bb90e5f8bb_27 500000, check_61bb90e5f8bb_27 2000000, check_61bb90e5f8bb_27 2000001) =
    (false, true, true, false) := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文
第二十八条　供水、用水单位应当加强对供水、用水设施的维护管理，减少漏损量，发现供水、用水设施损坏造成跑、冒、滴、漏的，应当及时维修。公共供水单位和自备水源单位的供水管网漏失率应当控制在国家或者行业标准内。超过标准的，由水行政主管部门或者其他供水行政主管部门责令限期改造；逾期不改造的，处1万元以上5万元以下罚款。
过失造成供水管网损坏的，由损害行为人依法承担赔偿责任，并由水行政主管部门或者其他供水行政主管部门处流失的水量价值10倍以上20倍以下罚款。
再生水和雨水蓄集管道禁止与公共自来水和地下水管网连接，在其出水口和水龙头处应当设置明显的水源性质标志。违反前述规定的，由水行政主管部门或者其他供水行政主管部门责令限期改正；造成危害的，由产权人承担危害责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_61bb90e5f8bb_28 := inBand 1000000 5000000
theorem rule_61bb90e5f8bb_28 (fen : Nat) :
    check_61bb90e5f8bb_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_61bb90e5f8bb_28 999999, check_61bb90e5f8bb_28 1000000, check_61bb90e5f8bb_28 5000000, check_61bb90e5f8bb_28 5000001) =
    (false, true, true, false) := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文
第二十九条　依法取得取水权的单位和个人，通过调整产品和产业结构，改革工艺等措施节约水资源的，在取水许可的有效期和取水限额内，经原审批机关批准，可以依法有偿转让其节约的水资源，并办理取水权变更手续。未经批准擅自转让取水权的，由水行政主管部门责令停止违法行为，限期改正，处2万元以上10万元以下罚款；逾期不改正或者情节严重的，吊销取水许可证。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_61bb90e5f8bb_29 := inBand 2000000 10000000
theorem rule_61bb90e5f8bb_29 (fen : Nat) :
    check_61bb90e5f8bb_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_61bb90e5f8bb_29 1999999, check_61bb90e5f8bb_29 2000000, check_61bb90e5f8bb_29 10000000, check_61bb90e5f8bb_29 10000001) =
    (false, true, true, false) := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文
第四十条　违反本条例第三十六条第一款规定的，由省花卉产业管理机构或者有关州市县花卉产业管理机构责令改正，没收种子和违法所得，并处违法所得1倍以上3倍以下罚款；没有违法所得的，处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_a9c82b6ba4c4_40 := inBand 200000 2000000
theorem rule_a9c82b6ba4c4_40 (fen : Nat) :
    check_a9c82b6ba4c4_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a9c82b6ba4c4_40 199999, check_a9c82b6ba4c4_40 200000, check_a9c82b6ba4c4_40 2000000, check_a9c82b6ba4c4_40 2000001) =
    (false, true, true, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第四十二条　经批准的药品广告，有下列情形之一的，不得继续发布：
（一）药品生产企业被吊销许可证、营业执照或者被药品监督管理部门责令停产、停业整顿的；
（二）广告内容超出批准范围的；
（三）广告批准文号已被撤销或者已过有效期的；
（四）临床发现药品有新的不良反应的；
（五）药品质量抽验结果不符合国家药品质量标准的。
任一情形 · 「经批准的药品广告，有下列情形之一的，不得继续发布：」
-/
def check_517a249f2352_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_517a249f2352_42 (x1 x2 x3 x4 x5 : Bool) :
    check_517a249f2352_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_517a249f2352_42, and_assoc]
example : (check_517a249f2352_42 false false false false false, check_517a249f2352_42 false false false false true, check_517a249f2352_42 true false false false false) =
    (false, true, true) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第四十八条　药品生产、经营企业违反本条例第八条第二款、第三款和第十一条、第十三条第二款、第十六条规定的，由药品监督管理部门给予警告，责令限期改正；逾期不改正的，责令停产、停业整顿，并处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_517a249f2352_48 := inBand 500000 2000000
theorem rule_517a249f2352_48 (fen : Nat) :
    check_517a249f2352_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_517a249f2352_48 499999, check_517a249f2352_48 500000, check_517a249f2352_48 2000000, check_517a249f2352_48 2000001) =
    (false, true, true, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第四十九条　违反本条例第十九条第一款规定的，由药品监督管理部门责令限期改正，并处1000元以上5000元以下罚款；逾期不改正的，处5000元以上1万元以下罚款；情节严重的，由发证机关吊销《医疗机构执业许可证》，或者由卫生健康行政部门追究医疗机构负责人的责任。
违反本条例第十九条第二款规定的，由药品监督管理部门责令改正，没收违法购进、使用的药品和违法所得，并处药品货值金额2倍以上5倍以下罚款；情节严重的，由卫生健康行政部门追究医疗机构负责人的责任，并由发证机关吊销《医疗机构执业许可证》。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_517a249f2352_49 := inBand 100000 500000
theorem rule_517a249f2352_49 (fen : Nat) :
    check_517a249f2352_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_517a249f2352_49 99999, check_517a249f2352_49 100000, check_517a249f2352_49 500000, check_517a249f2352_49 500001) =
    (false, true, true, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第五十条　违反本条例第二十一条规定的，由药品监督管理部门责令限期改正，并处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_517a249f2352_50 := inBand 50000 100000
theorem rule_517a249f2352_50 (fen : Nat) :
    check_517a249f2352_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_517a249f2352_50 49999, check_517a249f2352_50 50000, check_517a249f2352_50 100000, check_517a249f2352_50 100001) =
    (false, true, true, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第五十四条　药品生产、经营企业违反本条例第三十八条第三款规定，有下列情形之一的，由药品监督管理部门予以警告，责令改正，并处2000元以上1万元以下罚款：
（一）未配备专职或者兼职人员负责本单位药品不良反应监测工作的；
（二）未按规定报告药品不良反应的；
（三）发现药品不良反应隐瞒不报的；
（四）隐瞒药品不良反应真实情况的。
医疗机构有前款行为之一的，由卫生健康行政部门按前款规定予以处罚。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_517a249f2352_54 := inBand 200000 1000000
theorem rule_517a249f2352_54 (fen : Nat) :
    check_517a249f2352_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_517a249f2352_54 199999, check_517a249f2352_54 200000, check_517a249f2352_54 1000000, check_517a249f2352_54 1000001) =
    (false, true, true, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第五十五条　违反本条例第三十九条规定的，由药品监督管理部门责令限期改正；逾期不改的，责令停产、停业整顿，对单位并处应检查人数每人500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_517a249f2352_55 := inBand 50000 100000
theorem rule_517a249f2352_55 (fen : Nat) :
    check_517a249f2352_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_517a249f2352_55 49999, check_517a249f2352_55 50000, check_517a249f2352_55 100000, check_517a249f2352_55 100001) =
    (false, true, true, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第五十六条　药品生产企业、经营企业、医疗机构在药品购销中暗中给予、收受回扣或者其他利益的，药品生产企业、经营企业或者其代理人给予使用其药品的医疗机构的负责人、药品采购人员、医师等有关人员财物或者其他利益的，由市场监督管理部门处1万元以上20万元以下罚款，有违法所得的，予以没收；情节严重的，由市场监督管理部门吊销药品生产企业、药品经营企业的营业执照，并通知药品监督管理部门，由药品监督管理部门吊销其《药品生产许可证》、《药品经营许可证》；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上20万元以下罚款」
-/
def check_517a249f2352_56 := inBand 1000000 20000000
theorem rule_517a249f2352_56 (fen : Nat) :
    check_517a249f2352_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_517a249f2352_56 999999, check_517a249f2352_56 1000000, check_517a249f2352_56 20000000, check_517a249f2352_56 20000001) =
    (false, true, true, false) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第九条　申请成立行业协会，应当有10个以上的发起人向登记管理机关提出成立申请，并提交下列材料:
（一）成立登记申请书；
（二）章程草案；
（三）发起人的基本情况、经营状况证明和营业执照；
（四）拟任负责人的简历、身份证明；
（五）会员名册；
（六）验资报告和住所证明；
（七）法律、法规规定提供的其他材料。
登记管理机关应当自收到成立登记申请材料之日起20日内，作出决定。准予登记的，发给批准文件；不准予登记的，书面说明理由。
日数余量 · 「自收到成立登记申请材料之日起20日内」
-/
def check_a92ef30ec1ab_9 := remaining .day 20
theorem rule_a92ef30ec1ab_9 (used : Nat) :
    (∃ r : Int, check_a92ef30ec1ab_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a92ef30ec1ab_9 .day 19, check_a92ef30ec1ab_9 .day 20, check_a92ef30ec1ab_9 .day 21, check_a92ef30ec1ab_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第十二条　行业协会登记事项发生变更的，应当自变更之日起30日内，向登记管理机关申请变更登记。
申请变更登记的，应当提交法定代表人签署的变更登记申请书和会员（会员代表）大会作出的变更决议或者决定，并按照下列规定办理:
（一）变更名称和业务范围的，应当提交拟变更的章程草案；
（二）变更住所的，应当在迁入新住所前申请变更登记，并提供新的住所使用权证明；
（三）变更法定代表人的，应当提交会计师事务所出具的任期审计报告；
（四）变更注册资金的，应当提交会计师事务所出具的验资证明。
登记管理机关应当自收到申请变更材料之日起20日内，作出决定。准予变更的，换发《社会团体法人登记证书》；不予变更的，书面说明理由。
日数余量 · 「自变更之日起30日内」
-/
def check_a92ef30ec1ab_12 := remaining .day 30
theorem rule_a92ef30ec1ab_12 (used : Nat) :
    (∃ r : Int, check_a92ef30ec1ab_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a92ef30ec1ab_12 .day 29, check_a92ef30ec1ab_12 .day 30, check_a92ef30ec1ab_12 .day 31, check_a92ef30ec1ab_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第十六条　行业协会有下列情形之一的，应当依法进行清算，并在清算工作结束之日起15日内，向登记管理机关申请注销登记:
（一）完成章程规定宗旨的；
（二）自行解散的；
（三）因分立、合并需要解散的；
（四）其他原因需要终止的。
清算期间，行业协会不得开展清算范围以外的活动。
日数余量 · 「15日内」
-/
def check_a92ef30ec1ab_16 := remaining .day 15
theorem rule_a92ef30ec1ab_16 (used : Nat) :
    (∃ r : Int, check_a92ef30ec1ab_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a92ef30ec1ab_16 .day 14, check_a92ef30ec1ab_16 .day 15, check_a92ef30ec1ab_16 .day 16, check_a92ef30ec1ab_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第十八条　行业协会申请注销登记，应当向登记管理机关提交下列材料:
（一）注销登记申请书；
（二）会计师事务所出具的清算报告书；
（三）社会团体法人注销登记表；
（四）《社会团体法人登记证书》正、副本，印章；
（五）法律、法规规定提交的其他材料。
登记管理机关应当自收到材料之日起20日内，作出决定。准予注销的，发给同意注销批准文件；不准予注销的，书面说明理由。
行业协会注销分支机构或者代表机构，应当向登记管理机关申请注销登记。
行业协会经登记管理机关注销登记后，其分支机构、代表机构同时注销。
日数余量 · 「自收到材料之日起20日内」
-/
def check_a92ef30ec1ab_18 := remaining .day 20
theorem rule_a92ef30ec1ab_18 (used : Nat) :
    (∃ r : Int, check_a92ef30ec1ab_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a92ef30ec1ab_18 .day 19, check_a92ef30ec1ab_18 .day 20, check_a92ef30ec1ab_18 .day 21, check_a92ef30ec1ab_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第四十一条　行业协会有下列情形之一的，登记管理机关应当撤销登记:
（一）以欺骗、贿赂等不正当手段取得登记的；
（二）行业管理部门和其他有关部门依法认为应当撤销登记的；
（三）符合本条例第十六条第一款规定的注销条件，不办理注销登记的；
（四）违反相关法律、法规规定应当撤销登记的。
对依照前款规定应当撤销登记，但因撤销登记可能对公共利益造成重大损害的，不予撤销登记，对行业协会的责任人，由登记管理机关处以5万元以下的罚款；情节严重的，处以5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_a92ef30ec1ab_41 := inBand 5000000 10000000
theorem rule_a92ef30ec1ab_41 (fen : Nat) :
    check_a92ef30ec1ab_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a92ef30ec1ab_41 4999999, check_a92ef30ec1ab_41 5000000, check_a92ef30ec1ab_41 10000000, check_a92ef30ec1ab_41 10000001) =
    (false, true, true, false) := by decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文
第十九条　收费单位拒绝、阻碍监督检查人员依法进行检查或者在接受检查时弄虚作假的，处以警告或者300元以上3000元以下的罚款；对直接负责的主管人员和其它直接责任人员，由其所在单位或者上级行政主管部门给予行政处分；对违反治安管理法规的，由公安机关给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「300元以上3000元以下的罚款」
-/
def check_fc47210bdaa4_19 := inBand 30000 300000
theorem rule_fc47210bdaa4_19 (fen : Nat) :
    check_fc47210bdaa4_19 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_fc47210bdaa4_19 29999, check_fc47210bdaa4_19 30000, check_fc47210bdaa4_19 300000, check_fc47210bdaa4_19 300001) =
    (false, true, true, false) := by decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文
第三十九条　赤水河流域禁止下列行为：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二）在水体清洗装贮过油类或者有毒有害污染物的车辆、容器、包装物；
（三）向水体排放、倾倒工业废渣、垃圾或者其他废弃物；
（四）在河道管理范围内倾倒、填埋、堆放、贮存、弃置、处理固体废物、畜禽污染物或者其他污染物；
（五）使用国家明令禁止使用的农药，向河道内丢弃农药、农药包装物；
（六）生产、销售含磷洗涤剂；
（七）在河道管理范围内建设妨碍行洪的建筑物、构筑物；
（八）法律、法规禁止的其他行为。
禁止行为 · 「赤水河流域禁止下列行为：」
-/
def check_b8ffb56a6d1d_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b8ffb56a6d1d_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b8ffb56a6d1d_39 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b8ffb56a6d1d_39, and_assoc]
example : (check_b8ffb56a6d1d_39 false false false false false false false false, check_b8ffb56a6d1d_39 false false false false false false false true, check_b8ffb56a6d1d_39 true false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文
第六十一条　违反本条例第十七条第二款规定，在赤水河流域水生生物保护区内从事生产性捕捞的，或者禁捕期间在赤水河流域其他水域从事天然渔业资源生产性捕捞的，由县级以上人民政府农业农村部门没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处1万元以上5万元以下罚款；采取电鱼、毒鱼、炸鱼等方式捕捞，或者有其他严重情节的，处5万元以上50万元以下罚款。
收购、加工、销售前款规定的渔获物的，由县级以上人民政府农业农村、市场监督管理等部门按照职责分工，没收渔获物及其制品和违法所得，并处货值金额10倍以上20倍以下罚款；情节严重的，吊销相关生产经营许可证或者责令关闭。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b8ffb56a6d1d_61 := inBand 1000000 5000000
theorem rule_b8ffb56a6d1d_61 (fen : Nat) :
    check_b8ffb56a6d1d_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b8ffb56a6d1d_61 999999, check_b8ffb56a6d1d_61 1000000, check_b8ffb56a6d1d_61 5000000, check_b8ffb56a6d1d_61 5000001) =
    (false, true, true, false) := by decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文
第六十二条　违反本条例第二十六条规定，在赤水河流域未依法取得许可从事采砂活动，或者在禁止采砂区和禁止采砂期从事采砂活动的，由县级以上人民政府水行政部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额2倍以上20倍以下罚款；货值金额不足10万元的，并处20万元以上200万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「20万元以上200万元以下罚款」
-/
def check_b8ffb56a6d1d_62 := inBand 20000000 200000000
theorem rule_b8ffb56a6d1d_62 (fen : Nat) :
    check_b8ffb56a6d1d_62 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_b8ffb56a6d1d_62 19999999, check_b8ffb56a6d1d_62 20000000, check_b8ffb56a6d1d_62 200000000, check_b8ffb56a6d1d_62 200000001) =
    (false, true, true, false) := by decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文
第六十三条　违反本条例第三十九条第五项规定，使用国家明令禁止使用的农药，被责令改正，拒不改正的，由县级人民政府农业农村部门依照有关法律、法规的规定予以处罚，并将案件移送公安机关，由公安机关依法处理。
违反本条例第三十九条第五项规定，向河道内丢弃农药、农药包装物的，由县级人民政府农业农村部门责令改正，农药使用者为单位的，处5万元以上10万元以下罚款，农药使用者为个人的，处1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_b8ffb56a6d1d_63 := inBand 5000000 10000000
theorem rule_b8ffb56a6d1d_63 (fen : Nat) :
    check_b8ffb56a6d1d_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b8ffb56a6d1d_63 4999999, check_b8ffb56a6d1d_63 5000000, check_b8ffb56a6d1d_63 10000000, check_b8ffb56a6d1d_63 10000001) =
    (false, true, true, false) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文
第二十九条　违反本条例第八条第一项至第三项规定的，由外事部门责令停止违法行为、恢复原状，并由公安机关按照《中华人民共和国治安管理处罚法》进行处罚。
违反本条例第八条第四项至第九项、第十一条规定，情节轻微的，由有关部门或者公安边防部门责令停止违法行为、拆除违法建筑及设施、恢复原状；情节严重的，对个人处500元以上1500元以下罚款，对单位处1万元以上3万元以下罚款。
罚款区间 · 「500元以上1500元以下罚款」
-/
def check_7c834a18e29e_29 := inBand 50000 150000
theorem rule_7c834a18e29e_29 (fen : Nat) :
    check_7c834a18e29e_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 100000 :=
  offset_iff 50000 150000 fen (by decide)
example : (check_7c834a18e29e_29 49999, check_7c834a18e29e_29 50000, check_7c834a18e29e_29 150000, check_7c834a18e29e_29 150001) =
    (false, true, true, false) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文
第三十条　违反本条例第十三条规定，持有效证件未从规定口岸、边境通道出境入境，处警告，可以并处50元罚款；逃避边防检查以及持伪造、变造、骗取或者冒用他人证件的，收缴证件，处警告，可以并处100元以上300元以下罚款；协助、运送他人非法出境入境或者为非法出境入境人员提供便利的，处2000元以上5000元以下罚款，情节严重的，处5000元以上1万元以下罚款。
罚款区间 · 「100元以上300元以下罚款」
-/
def check_7c834a18e29e_30 := inBand 10000 30000
theorem rule_7c834a18e29e_30 (fen : Nat) :
    check_7c834a18e29e_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_7c834a18e29e_30 9999, check_7c834a18e29e_30 10000, check_7c834a18e29e_30 30000, check_7c834a18e29e_30 30001) =
    (false, true, true, false) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文
第三十一条　违反本条例第十四条规定的，对出境入境交通运输工具有关责任人员处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_7c834a18e29e_31 := inBand 500000 2000000
theorem rule_7c834a18e29e_31 (fen : Nat) :
    check_7c834a18e29e_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7c834a18e29e_31 499999, check_7c834a18e29e_31 500000, check_7c834a18e29e_31 2000000, check_7c834a18e29e_31 2000001) =
    (false, true, true, false) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文
第三十二条　违反本条例第二十条规定，且不听劝阻的，处警告，可以并处100元以上300元以下罚款。
罚款区间 · 「100元以上300元以下罚款」
-/
def check_7c834a18e29e_32 := inBand 10000 30000
theorem rule_7c834a18e29e_32 (fen : Nat) :
    check_7c834a18e29e_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_7c834a18e29e_32 9999, check_7c834a18e29e_32 10000, check_7c834a18e29e_32 30000, check_7c834a18e29e_32 30001) =
    (false, true, true, false) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文
第三十三条　违反本条例第二十一条规定，处警告，可以并处200元以上500元以下罚款，情节严重的，处1000元以上2000元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_7c834a18e29e_33 := inBand 20000 50000
theorem rule_7c834a18e29e_33 (fen : Nat) :
    check_7c834a18e29e_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_7c834a18e29e_33 19999, check_7c834a18e29e_33 20000, check_7c834a18e29e_33 50000, check_7c834a18e29e_33 50001) =
    (false, true, true, false) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文
第三十四条　违反本条例规定，拒不配合边防检查或者严重扰乱边防检查现场秩序的，处警告，可以并处500元以上1500元以下罚款。
罚款区间 · 「500元以上1500元以下罚款」
-/
def check_7c834a18e29e_34 := inBand 50000 150000
theorem rule_7c834a18e29e_34 (fen : Nat) :
    check_7c834a18e29e_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 100000 :=
  offset_iff 50000 150000 fen (by decide)
example : (check_7c834a18e29e_34 49999, check_7c834a18e29e_34 50000, check_7c834a18e29e_34 150000, check_7c834a18e29e_34 150001) =
    (false, true, true, false) := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文
第九条　城镇违法建筑由违法建筑处置部门责令停止建设；尚可采取改正措施消除对规划实施的影响（以下简称消除影响）的，限期改正，并处建设工程造价5%以上10%以下的罚款；无法采取改正措施消除影响的，限期拆除。
乡村违法建筑由乡（镇）人民政府责令停止建设，尚可采取改正措施消除影响的，限期改正；形成建筑面积的，按照已形成全部建筑面积处每平方米100元以上300元以下的罚款，未形成建筑面积的，处1000元以上3000元以下的罚款；逾期不改正或者无法采取改正措施消除影响的，可以拆除。
罚款区间 · 「100元以上300元以下的罚款」
-/
def check_4ed51133e6c5_9 := inBand 10000 30000
theorem rule_4ed51133e6c5_9 (fen : Nat) :
    check_4ed51133e6c5_9 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_4ed51133e6c5_9 9999, check_4ed51133e6c5_9 10000, check_4ed51133e6c5_9 30000, check_4ed51133e6c5_9 30001) =
    (false, true, true, false) := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文
第十条　具有下列情形之一的城镇违法建筑，应当拆除：
（一）未取得建设工程规划许可证，且不符合城镇控制性详细规划强制性内容，或者超过规划条件确定的容积率、建筑面积、建筑密度、建筑高度的；
（二）在建设工程用地范围内擅自新建、搭建，或者利用建设工程（含居住建筑）擅自新建、搭建的；
（三）侵占道路、消防通道、广场、公共绿地等公共设施、公共场所用地的；
（四）在主要街道、重点区域临街两侧擅自新建、搭建的；
（五）存在建筑安全隐患，影响相邻建筑安全的；
（六）导致相邻建筑的通风、采光、日照无法满足有关强制性标准的；
（七）临时建设工程超过批准期限不拆除的；
（八）法律、法规规定无法采取改正措施消除影响的。
任一情形 · 「具有下列情形之一的城镇违法建筑，应当拆除：」
-/
def check_4ed51133e6c5_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4ed51133e6c5_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4ed51133e6c5_10 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4ed51133e6c5_10, and_assoc]
example : (check_4ed51133e6c5_10 false false false false false false false false, check_4ed51133e6c5_10 false false false false false false false true, check_4ed51133e6c5_10 true false false false false false false false) =
    (false, true, true) := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文
第十二条　具有下列情形之一的，由违法建筑处置部门和乡（镇）人民政府向社会公示后，作出暂缓拆除决定：
（一）违法建筑当事人具有社会保障性住房申请资格，在未获得社会保障性住房或者未落实过渡措施之前的；
（二）违法建筑拆除后当事人无房居住的；
（三）违法建筑拆除后当事人住房面积低于本地住房困难标准的；
（四）法律、法规规定的其他情形。
任一情形 · 「具有下列情形之一的，由违法建筑处置部门和乡（镇）人民政府向社会公示后，作出暂缓拆除决定：」
-/
def check_4ed51133e6c5_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4ed51133e6c5_12 (x1 x2 x3 x4 : Bool) :
    check_4ed51133e6c5_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4ed51133e6c5_12, and_assoc]
example : (check_4ed51133e6c5_12 false false false false, check_4ed51133e6c5_12 false false false true, check_4ed51133e6c5_12 true false false false) =
    (false, true, true) := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文
第十六条　违法建筑投入经营使用的，违法建筑处置部门、乡（镇）人民政府应当书面通知市场监管和供水、供电、供气等有关部门、单位不予提供经营用水、用电、用气。
不动产登记机构根据违法建筑处置部门、乡（镇）人民政府的书面通知，对违法建筑不得办理房屋登记、变更等手续，不得出具相关证明。违法状态消除后，经当事人申请，违法建筑处置部门、乡（镇）人民政府应当在15日内核实，并书面通知不动产登记机构取消限制措施。
建设工程设计、施工单位、监理单位不得承揽违法建筑的项目设计、施工作业或者监理业务。
日数余量 · 「15日内」
-/
def check_4ed51133e6c5_16 := remaining .day 15
theorem rule_4ed51133e6c5_16 (used : Nat) :
    (∃ r : Int, check_4ed51133e6c5_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4ed51133e6c5_16 .day 14, check_4ed51133e6c5_16 .day 15, check_4ed51133e6c5_16 .day 16, check_4ed51133e6c5_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文
第二十八条　乡（镇）以上人民政府、违法建筑处置部门、有关部门或者单位有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法履行监督检查职责或者发现违法建筑未依法处置或者接到举报后不依法处理的；
（二）违反法定程序处置违法建筑造成严重后果的；
（三）对违法建筑办理房屋登记、变更等手续，出具相关证明或者为投入经营使用的违法建筑核发相关证照的；
（四）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「乡（镇）以上人民政府、违法建筑处置部门、有关部门或者单位有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4ed51133e6c5_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4ed51133e6c5_28 (x1 x2 x3 x4 : Bool) :
    check_4ed51133e6c5_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4ed51133e6c5_28, and_assoc]
example : (check_4ed51133e6c5_28 false false false false, check_4ed51133e6c5_28 false false false true, check_4ed51133e6c5_28 true false false false) =
    (false, true, true) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第十一条　机动车所有人的姓名（单位名称）、住址、联系方式等信息变更的，机动车所有人应当自变更之日起30日内，向注册登记的公安机关交通管理部门备案。
未按前款规定备案，导致公安机关交通管理部门无法告知有关信息造成不良后果的，由机动车所有人承担相应责任。
公安机关交通管理部门车辆管理所的通信地址、电话号码、电子邮箱等联系方式应当向社会公布。
日数余量 · 「自变更之日起30日内」
-/
def check_3448b42a8954_11 := remaining .day 30
theorem rule_3448b42a8954_11 (used : Nat) :
    (∃ r : Int, check_3448b42a8954_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3448b42a8954_11 .day 29, check_3448b42a8954_11 .day 30, check_3448b42a8954_11 .day 31, check_3448b42a8954_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
