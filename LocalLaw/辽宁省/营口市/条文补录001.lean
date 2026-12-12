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

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文
第四十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_cb17a89e187d_46 := reached 20260101
theorem rule_cb17a89e187d_46 (d : Nat) (h : check_cb17a89e187d_46 d) (later : Nat) (le : d ≤ later) :
    check_cb17a89e187d_46 later := reached_later h le
example : ¬ check_cb17a89e187d_46 20251231 ∧ check_cb17a89e187d_46 20260101 := by
  unfold check_cb17a89e187d_46 reached
  decide

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文
第六十九条　地方性法规有下列情形之一的，应当予以修改或者废止：
（一）与宪法、法律、行政法规、本省的地方性法规相抵触的；
（二）因经济社会发展、重大政策调整，地方性法规存在明显不适应实际需要的；
（三）地方性法规之间对同一事项规定不一致或者不协调的；
（四）对地方性法规进行清理后，认为需要修改或者废止的；
（五）经立法后评估，认为需要对地方性法规进行修改或者废止的；
（六）因其他情形需要修改或者废止的。
任一情形 · 「地方性法规有下列情形之一的，应当予以修改或者废止：」
-/
def check_0bcc604ae9f4_69 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0bcc604ae9f4_69 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0bcc604ae9f4_69 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0bcc604ae9f4_69, and_assoc]
example : (check_0bcc604ae9f4_69 false false false false false false, check_0bcc604ae9f4_69 false false false false false true, check_0bcc604ae9f4_69 true false false false false false) =
    (false, true, true) := by decide

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文
第三十二条　民营经济组织及其经营者、管理者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人不得侵犯。各级行政机关、司法机关应当依法保护其合法权益，禁止违法干预经济纠纷。
任何单位或者个人不得侵犯民营经济组织及其经营者、管理者的合法权益，不得有下列行为：
（一）违法干预民营经济组织经营自主权；
（二）非法侵占民营经济组织和经营管理者的合法财产；
（三）超权限、超范围、超数额、超时限查封扣押冻结民营经济组织财产；
（四）强制或者变相强制民营经济组织参加考核、评比、评优、达标等活动，或者参加各类社会团体、提供赞助、捐赠；
（五）强制或者变相强制民营经济组织购买指定产品或者接受指定服务；
（六）违法收费、罚款、摊派；
（七）实施没有法律、法规、规章依据的监督检查；
（八）在招标采购活动中，强制民营经济组织参与投标或者限制民营经济组织参与公平竞标；
（九）其他侵犯民营经济组织及其经营者、管理者合法权益的行为。
禁止行为 · 「任何单位或者个人不得侵犯民营经济组织及其经营者、管理者的合法权益，不得有下列行为：」
-/
def check_f29c50d73e8b_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f29c50d73e8b_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f29c50d73e8b_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f29c50d73e8b_32, and_assoc]
example : (check_f29c50d73e8b_32 false false false false false false false false false, check_f29c50d73e8b_32 false false false false false false false false true, check_f29c50d73e8b_32 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文
第二十二条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_0b88e91d8f22_22 := reached 20221001
theorem rule_0b88e91d8f22_22 (d : Nat) (h : check_0b88e91d8f22_22 d) (later : Nat) (le : d ≤ later) :
    check_0b88e91d8f22_22 later := reached_later h le
example : ¬ check_0b88e91d8f22_22 20220930 ∧ check_0b88e91d8f22_22 20221001 := by
  unfold check_0b88e91d8f22_22 reached
  decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文
第二十四条　禁止下列危害城市公共供水设施的行为：
（一）盗窃、损毁和擅自拆除、改装、迁移、启闭、动用公共供水设施；
（二）堆压、掩埋公共供水设施；
（三）在城市公共供水设施保护区内，挖坑、取土、采砂、爆破，倾倒、堆放垃圾杂物，堆放危险化学品，建设建筑物或者构筑物，从事水产养殖，种植深根树木；
（四）损坏、涂改、覆盖公共供水设施标志；
（五）在城市公共供水管道上擅自安装用水设备或者安装各类机泵抽水；
（六）法律、法规规定的其他危害公共供水设施的行为。
禁止行为 · 「禁止下列危害城市公共供水设施的行为：」
-/
def check_32a51c9df1f8_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_32a51c9df1f8_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_32a51c9df1f8_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_32a51c9df1f8_24, and_assoc]
example : (check_32a51c9df1f8_24 false false false false false false, check_32a51c9df1f8_24 false false false false false true, check_32a51c9df1f8_24 true false false false false false) =
    (false, true, true) := by decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文
第四十七条　禁止下列违法用水行为：
（一）擅自在城市公共供水管道上取水；
（二）擅自改变用水性质；
（三）转供水；
（四）非消防需要擅自启用消火栓取水；
（五）采取改装、更换、绕过、干扰、破坏水表，拆卸水表表封、表锁、对磁卡水表非法充值等方式违法取水；
（六）法律、法规规定的其他违法用水行为。
禁止行为 · 「禁止下列违法用水行为：」
-/
def check_32a51c9df1f8_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_32a51c9df1f8_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_32a51c9df1f8_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_32a51c9df1f8_47, and_assoc]
example : (check_32a51c9df1f8_47 false false false false false false, check_32a51c9df1f8_47 false false false false false true, check_32a51c9df1f8_47 true false false false false false) =
    (false, true, true) := by decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文
第五十七条　违反本条例规定，有下列行为之一的，除赔偿损失外，由城市管理综合行政执法主管部门责令改正，对个人可以处二千元以上五千元以下罚款，对单位可以处一万元以上三万元以下罚款；涉嫌犯罪的，依法移送司法机关处理：
（一）损毁和擅自拆除、改装、迁移、启闭、动用公共供水设施的；
（二）堆压、掩埋公共供水设施的；
（三）在城市公共供水设施保护区内，挖坑、取土、采砂、爆破，倾倒、堆放垃圾杂物，堆放危险化学品，建设建筑物或者构筑物，从事水产养殖，种植深根树木的；
（四）损坏、涂改、覆盖公共供水设施标志的；
（五）在城市公共供水管道上擅自安装用水设备或者安装各类机泵抽水的。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_32a51c9df1f8_57 := inBand 200000 500000
theorem rule_32a51c9df1f8_57 (fen : Nat) :
    check_32a51c9df1f8_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_32a51c9df1f8_57 199999, check_32a51c9df1f8_57 200000, check_32a51c9df1f8_57 500000, check_32a51c9df1f8_57 500001) =
    (false, true, true, false) := by decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文
第五十八条　违反本条例规定，有下列行为之一的，除补交水费外，由城市管理综合行政执法主管部门责令改正，对个人可以处五百元以上五千元以下罚款，对单位可以处五千元以上五万元以下罚款；情节严重的，城市供水单位可以依照《城市供水条例》的有关规定停止供水；涉嫌犯罪的，依法移送司法机关处理：
（一）擅自在城市公共供水管道上取水的；
（二）擅自改变用水性质的；
（三）转供水的；
（四）非消防需要擅自启用消火栓取水的；
（五）采取改装、更换、绕过、干扰、破坏水表，拆卸水表表封、表锁、对磁卡水表非法充值等方式违法用水的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_32a51c9df1f8_58 := inBand 50000 500000
theorem rule_32a51c9df1f8_58 (fen : Nat) :
    check_32a51c9df1f8_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_32a51c9df1f8_58 49999, check_32a51c9df1f8_58 50000, check_32a51c9df1f8_58 500000, check_32a51c9df1f8_58 500001) =
    (false, true, true, false) := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文
第三十二条　供热单位不得有下列行为：
（一）不执行人民政府提前或者延长供热决定；
（二）间歇供热、低温运行，造成热用户室内温度不达标；
（三）未按规定测温、给热用户退费；
（四）发生供热设施故障不及时抢修；
（五）其他损害热用户合法权益的行为。
禁止行为 · 「供热单位不得有下列行为：」
-/
def check_1c75d3640d9e_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1c75d3640d9e_32 (x1 x2 x3 x4 x5 : Bool) :
    check_1c75d3640d9e_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1c75d3640d9e_32, and_assoc]
example : (check_1c75d3640d9e_32 false false false false false, check_1c75d3640d9e_32 false false false false true, check_1c75d3640d9e_32 true false false false false) =
    (false, true, true) := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文
第四十条　在共用供热设施保护范围内，禁止下列行为：
（一）修建建筑物、构筑物；
（二）挖掘、钻探、打桩、爆破；
（三）栽植树木；
（四）堆放垃圾、物料；
（五）利用供热管道和支架敷设管线、悬挂物体；
（六）排放腐蚀性液体；
（七）其他危害共用供热管网及其附属设施安全的行为。
禁止行为 · 「在共用供热设施保护范围内，禁止下列行为：」
-/
def check_1c75d3640d9e_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1c75d3640d9e_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1c75d3640d9e_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1c75d3640d9e_40, and_assoc]
example : (check_1c75d3640d9e_40 false false false false false false false, check_1c75d3640d9e_40 false false false false false false true, check_1c75d3640d9e_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第十二条　任何单位和个人不得在街道及其两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施。因文化、公益、商贸会展等活动以及建设需要临时占用城市道路和公园、广场等公共场所，或者搭建临时建筑物、构筑物以及其他设施的，应当按照有关规定办理审批手续，并在指定的时间和范围从事相关活动；活动结束或者占用期满后，及时清理现场、恢复原状。
违反前款规定擅自堆放物料的，责令停止违法行为，限期清理，可处一百元以上一千元以下的罚款；擅自搭建建筑物、构筑物或者其他设施的，责令停止违法行为，限期拆除或者采取其他补救措施，可处三千元以上三万元以下的罚款。
对擅自搭建的建筑物、构筑物或者其他设施，供水、供电、供燃气、供热等单位不得为其提供服务；市场监督部门、不动产登记机构不得为其办理相关证照。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_12 := inBand 10000 100000
theorem rule_b26aa68bdaf5_12 (fen : Nat) :
    check_b26aa68bdaf5_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_12 9999, check_b26aa68bdaf5_12 10000, check_b26aa68bdaf5_12 100000, check_b26aa68bdaf5_12 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第十四条　建筑物外走廊、阳（平）台、露台进行封闭的，不得超出建筑物外墙面，其外型、规格、色彩应当符合城市市容和环境卫生标准。
违反前款规定的，责令限期改造或者拆除；逾期未改造或者未拆除的，依法强制拆除，对非经营性行为，可处一百元以上一千元以下的罚款；对经营性行为，可处一千元以上一万元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_14 := inBand 10000 100000
theorem rule_b26aa68bdaf5_14 (fen : Nat) :
    check_b26aa68bdaf5_14 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_14 9999, check_b26aa68bdaf5_14 10000, check_b26aa68bdaf5_14 100000, check_b26aa68bdaf5_14 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第十五条　任何单位和个人不得在城市人民政府规定的街道临街建筑物的阳（平）台、窗外、外廊等处吊挂、晾晒、放置有碍市容的物品。
违反前款规定的，责令纠正违法行为、采取补救措施，可处警告或者一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_15 := inBand 10000 100000
theorem rule_b26aa68bdaf5_15 (fen : Nat) :
    check_b26aa68bdaf5_15 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_15 9999, check_b26aa68bdaf5_15 10000, check_b26aa68bdaf5_15 100000, check_b26aa68bdaf5_15 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第十七条　任何单位和个人不得擅自占用城市道路、桥梁、广场等公共场所从事经营活动。临街的商场、门店经营者不得擅自超出经营场地的门、窗、外墙进行店外经营或者摆放杂物。
市、县（市）区人民政府可以按照方便群众、布局合理、监管有序的原则，根据实际需要设置集贸市场、早市、夜市、特色经营街等摊贩经营场所。早、夜市和其他集贸市场的管理单位或者主办单位应当保持场内和周围环境整洁，并按照垃圾日产生量设置垃圾收集容器，做到垃圾日产日清。
违反本条第一款规定的，责令改正；拒不改正的，可处警告或者一百元以上一千元以下的罚款；对占用城市道路销售商品的机动车违停行为，由公安机关道路交通管理部门依法处理。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_17 := inBand 10000 100000
theorem rule_b26aa68bdaf5_17 (fen : Nat) :
    check_b26aa68bdaf5_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_17 9999, check_b26aa68bdaf5_17 10000, check_b26aa68bdaf5_17 100000, check_b26aa68bdaf5_17 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第十八条　建筑物、构筑物的体量、造型、色彩和风格应当与周边环境相协调。建筑物、构筑物外立面应当保持整洁、完好，外立面污损影响市容的，其所有人、管理人应当及时整修、清洁。
任何单位和个人不得擅自对建筑物、构筑物的外立面进行改建。
违反本条第二款规定的，责令停止违法行为，限期拆除或者采取其他补救措施，对非经营性行为，可处一百元以上一千元以下的罚款；对经营性行为，可处一千元以上一万元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_18 := inBand 10000 100000
theorem rule_b26aa68bdaf5_18 (fen : Nat) :
    check_b26aa68bdaf5_18 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_18 9999, check_b26aa68bdaf5_18 10000, check_b26aa68bdaf5_18 100000, check_b26aa68bdaf5_18 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第十九条　在城市道路及其他公共场所范围内设置建筑小品、雕塑等建筑景观的，应当经城市市容和环境卫生行政主管部门同意，并依法办理审批手续。
雕塑品应当内容健康，符合造型艺术要求。建筑小品、雕塑等建筑景观出现破旧、污损的，设置者或所有权人应当及时维护、修缮。
违反本条第一款规定的，责令停止违法行为，限期拆除或者采取其他补救措施，对非经营性行为，可处一百元以上一千元以下的罚款；对经营性行为，可处一千元以上一万元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_19 := inBand 10000 100000
theorem rule_b26aa68bdaf5_19 (fen : Nat) :
    check_b26aa68bdaf5_19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_19 9999, check_b26aa68bdaf5_19 10000, check_b26aa68bdaf5_19 100000, check_b26aa68bdaf5_19 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二十条　设置户外广告和牌匾应当遵守相关安全技术规范，符合城市市容和环境卫生标准，使用国家通用语言文字，不得影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用，不得损害市容市貌。设置大型户外广告设施应当按照有关规定办理审批手续。
户外广告和牌匾的所有权人，应当加强安全管理，对户外设施进行维护保养；图案、文字、灯光显示不全或者破损、缺失、污浊、腐蚀、陈旧的，应当及时修复或者更换。
户外广告和牌匾所在建筑物、构筑物等载体的所有权人与户外广告和牌匾的所有权人不一致的，建筑物、构筑物等载体的所有权人应当督促其依法设置、维护管理户外广告和牌匾。
台风、暴雨、暴雪、雷电等气象灾害预警信号发布后，户外广告和牌匾等户外设施的所有权人应当加强对户外设施的安全检查，采取相应的安全防范措施，消除安全隐患。
违反本条第一款规定，设置大型户外广告设施未办理审批手续、未按照审批要求设置或超出审批期限未续批的，责令停止违法行为，限期拆除或者采取其他补救措施，可处一千元以上一万元以下的罚款。
违反本条第二款规定，户外广告和牌匾的所有权人不及时修复或者更换户外广告和牌匾的，责令改正；拒不改正的，可处一百元以上一千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b26aa68bdaf5_20 := inBand 100000 1000000
theorem rule_b26aa68bdaf5_20 (fen : Nat) :
    check_b26aa68bdaf5_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b26aa68bdaf5_20 99999, check_b26aa68bdaf5_20 100000, check_b26aa68bdaf5_20 1000000, check_b26aa68bdaf5_20 1000001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二十一条　城市景观照明设施的设置应当符合城市市容和环境卫生标准及节能环保要求，亮化灯饰的光源、颜色、造型不得与交通信号灯等特殊用途的灯光相似，亮化效果应当体现城市建筑物、构筑物造型特点和特色文化内涵，并与整体景观相协调。照明灯具和附属设备应当妥善隐蔽安装，不得影响白昼的景观效果。
设置照明设施的单位和个人应当加强维护和管理，并按照规定时间开启和关闭，照明设施的图案、文字、灯光显示不全或者污浊、陈旧以及损坏的，应当及时维护、修复或者更换。
违反本条第二款规定，设置照明设施的单位和个人不及时维护、修复或者更换照明设施的，责令改正；拒不改正的，可处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_21 := inBand 10000 100000
theorem rule_b26aa68bdaf5_21 (fen : Nat) :
    check_b26aa68bdaf5_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_21 9999, check_b26aa68bdaf5_21 10000, check_b26aa68bdaf5_21 100000, check_b26aa68bdaf5_21 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二十二条　设置架空管线应当整齐规范，与城市景观相协调，符合城乡规划和城市市容和环境卫生标准，不得影响交通、居住以及其他建筑物、构筑物或者设施的安全，不得擅自依附城市道路建设架空管线设施。对现有不符合城市市容和环境卫生标准的架空管线，应当逐步改造入地或者采取隐蔽措施。
架空管线废弃的杆、管、箱、线缆等设施，所有权人或者维护管理人应当及时清除。
违反本条第一款规定，擅自依附城市道路建设架空管线设施的，责令限期改正，可处二千元以上二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
违反本条第二款规定的，责令限期清除；逾期未清除的，可处一千元以上一万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b26aa68bdaf5_22 := inBand 200000 2000000
theorem rule_b26aa68bdaf5_22 (fen : Nat) :
    check_b26aa68bdaf5_22 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b26aa68bdaf5_22 199999, check_b26aa68bdaf5_22 200000, check_b26aa68bdaf5_22 2000000, check_b26aa68bdaf5_22 2000001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二十三条　在市区运行的机动车辆，应当保持车身完好、车容整洁。
运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当密封、包扎、覆盖，避免泄漏、遗撒。
违反本条第二款规定的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b26aa68bdaf5_23 := inBand 200000 2000000
theorem rule_b26aa68bdaf5_23 (fen : Nat) :
    check_b26aa68bdaf5_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b26aa68bdaf5_23 199999, check_b26aa68bdaf5_23 200000, check_b26aa68bdaf5_23 2000000, check_b26aa68bdaf5_23 2000001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二十四条　从事房屋建筑、市政基础设施建设、建筑物拆除、河道整治等活动的施工单位应当按照相关规定和标准在施工现场设置封闭硬质围挡，并在施工结束后及时拆除围挡，清理和平整场地，清除废弃物料，做到工完场净；闲置用地或者待建用地，土地使用权人应当设置符合标准的封闭硬质围挡。围挡使用期间，管理单位应当保证围挡完整、整洁，符合城市市容和环境卫生标准，公益广告展示面积不低于围挡墙体面积的50%。
施工单位应当对施工现场出入口道路进行硬化，在施工现场出入口设置冲洗设施，对地面和驶离车辆实施冲洗，避免车身、车轮带泥上路行驶。对车辆带泥上路造成城市道路路面污染的，施工单位应当及时清理干净。
违反本条第一款、第二款规定，施工单位未在施工现场设置硬质围挡、未冲洗地面和车辆的，责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b26aa68bdaf5_24 := inBand 1000000 10000000
theorem rule_b26aa68bdaf5_24 (fen : Nat) :
    check_b26aa68bdaf5_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b26aa68bdaf5_24 999999, check_b26aa68bdaf5_24 1000000, check_b26aa68bdaf5_24 10000000, check_b26aa68bdaf5_24 10000001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二十七条　公共厕所、化粪池、垃圾转运站、垃圾容器等城市环境卫生设施的产权单位，应当履行对城市环境卫生设施的日常管理责任，定期进行检查、维修和更新。
任何单位或者个人不得擅自关闭、闲置、占用、损坏、拆除城市环境卫生设施或者改变其使用性质。确有必要拆除的，建设单位应当事先提出拆迁方案，予以等量还建或者补偿，报城市市容和环境卫生行政主管部门批准。
违反本条第二款规定，未经批准擅自拆除城市环境卫生设施或者未按批准的拆迁方案进行拆迁的，责令停止违法行为，限期采取补救措施，可处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b26aa68bdaf5_27 := inBand 100000 1000000
theorem rule_b26aa68bdaf5_27 (fen : Nat) :
    check_b26aa68bdaf5_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b26aa68bdaf5_27 99999, check_b26aa68bdaf5_27 100000, check_b26aa68bdaf5_27 1000000, check_b26aa68bdaf5_27 1000001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二十八条　禁止占用城市道路、公共场所从事机动车辆清洗、维修等经营活动。
从事车辆清洗、维修经营活动的，应当具备符合规范要求的经营场所和污水处理设施，防止污水外流，保持周围环境卫生整洁。
违反本条第一款规定的，责令改正；拒不改正的，可处警告或者一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_28 := inBand 10000 100000
theorem rule_b26aa68bdaf5_28 (fen : Nat) :
    check_b26aa68bdaf5_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_28 9999, check_b26aa68bdaf5_28 10000, check_b26aa68bdaf5_28 100000, check_b26aa68bdaf5_28 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二十九条　禁止下列损害城市环境卫生的行为：
（一）在公共场所随地吐痰、便溺，乱扔果皮、纸屑、烟头、口香糖、玻璃（塑料）瓶或者其他废弃物，从临街门店向街道遗弃垃圾；
（二）向道路、河道、雨水管道、绿化带等非指定地点倾倒垃圾、残土、污水；
（三）翻扒、倾倒垃圾收集容器或者收集点内垃圾；
（四）利用喷泉、水池等景观水系进行影响城市环境卫生的冲洗行为；
（五）在城市道路等公共露天场所屠宰家畜家禽；
（六）在临街店铺外生火、煮食；
（七）养犬人不立即清除犬只在户外排泄的粪便；
（八）在街道、绿地、公园、广场等露天场所焚烧树枝、落叶、荒草、冥纸、冥币及纸扎实物等产生烟尘污染的物质。
违反前款第一项至第六项规定的，责令纠正违法行为、采取补救措施，可处警告或者一百元以上一千元以下的罚款；违反第七项规定的，责令改正，处一百元罚款；违反第八项规定的，责令改正，可处五百元以上二千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_29 := inBand 10000 100000
theorem rule_b26aa68bdaf5_29 (fen : Nat) :
    check_b26aa68bdaf5_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_29 9999, check_b26aa68bdaf5_29 10000, check_b26aa68bdaf5_29 100000, check_b26aa68bdaf5_29 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第三十一条　市、县（市）区人民政府应当及时组织冬季除雪，保障道路畅通。
任何单位和个人应当按照城市市容和环境卫生执法部门划定的责任区域和规定的时限完成除雪任务。
违反本条第二款规定的，责令改正；拒不改正的，可处警告或者一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b26aa68bdaf5_31 := inBand 10000 100000
theorem rule_b26aa68bdaf5_31 (fen : Nat) :
    check_b26aa68bdaf5_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b26aa68bdaf5_31 9999, check_b26aa68bdaf5_31 10000, check_b26aa68bdaf5_31 100000, check_b26aa68bdaf5_31 100001) =
    (false, true, true, false) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第三十六条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_b26aa68bdaf5_36 := reached 20240501
theorem rule_b26aa68bdaf5_36 (d : Nat) (h : check_b26aa68bdaf5_36 d) (later : Nat) (le : d ≤ later) :
    check_b26aa68bdaf5_36 later := reached_later h le
example : ¬ check_b26aa68bdaf5_36 20240430 ∧ check_b26aa68bdaf5_36 20240501 := by
  unfold check_b26aa68bdaf5_36 reached
  decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文
第五十八条　违反本条例第四十一条第一款规定，未采取密闭措施防止物料扬撒、泄露的，城市建成区内由市、县（市）区住房和城乡建设（城市管理综合执法）主管部门，其他区域由县级以上人民政府确定的监督管理部门责令改正，处二千元以上两万元以下的罚款；拒不改正的，车辆不得上路行驶；公安机关交通管理部门应当予以配合。
罚款区间 · 「二千元以上两万元以下的罚款」
-/
def check_326ad5b7b7fa_58 := inBand 200000 2000000
theorem rule_326ad5b7b7fa_58 (fen : Nat) :
    check_326ad5b7b7fa_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_326ad5b7b7fa_58 199999, check_326ad5b7b7fa_58 200000, check_326ad5b7b7fa_58 2000000, check_326ad5b7b7fa_58 2000001) =
    (false, true, true, false) := by decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文
第六十条　违反本条例第五十条第一款规定，焚烧电子废弃物、沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，城市建成区内由市、县（市）区住房和城乡建设（城市管理综合执法）主管部门，其他区域由县级以上人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
违反本条例第五十条第二款规定，露天焚烧树枝、落叶、荒草、冥纸、冥币及纸扎实物等产生烟尘污染的物质的，城市建成区内由市、县（市）区住房和城乡建设（城市管理综合执法）主管部门，其他区域由县级以上人民政府确定的监督管理部门责令改正，处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_326ad5b7b7fa_60 := inBand 1000000 10000000
theorem rule_326ad5b7b7fa_60 (fen : Nat) :
    check_326ad5b7b7fa_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_326ad5b7b7fa_60 999999, check_326ad5b7b7fa_60 1000000, check_326ad5b7b7fa_60 10000000, check_326ad5b7b7fa_60 10000001) =
    (false, true, true, false) := by decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文
第六十二条　各级人民政府、生态环境主管部门和其他负有监督管理职责的部门及其工作人员，有下列情形之一的，由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）未依法查处大气污染违法行为的；
（二）未依法履行大气污染防治监督管理职责的；
（三）未按照规定组织实施大气污染防治措施的；
（四）违法批准禁止新建、改建、扩建的生产经营项目、场所的；
（五）其他滥用职权、玩忽职守、徇私舞弊、弄虚作假的。
任一情形 · 「各级人民政府、生态环境主管部门和其他负有监督管理职责的部门及其工作人员，有下列情形之一的，由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_326ad5b7b7fa_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_326ad5b7b7fa_62 (x1 x2 x3 x4 x5 : Bool) :
    check_326ad5b7b7fa_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_326ad5b7b7fa_62, and_assoc]
example : (check_326ad5b7b7fa_62 false false false false false, check_326ad5b7b7fa_62 false false false false true, check_326ad5b7b7fa_62 true false false false false) =
    (false, true, true) := by decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文
第六十三条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_326ad5b7b7fa_63 := reached 20200501
theorem rule_326ad5b7b7fa_63 (d : Nat) (h : check_326ad5b7b7fa_63 d) (later : Nat) (le : d ≤ later) :
    check_326ad5b7b7fa_63 later := reached_later h le
example : ¬ check_326ad5b7b7fa_63 20200430 ∧ check_326ad5b7b7fa_63 20200501 := by
  unfold check_326ad5b7b7fa_63 reached
  decide

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文
第十一条　家政服务机构不得有下列行为：
（一）指派或者介绍未提供有效身份证明的人员从事家政服务；
（二）为未提供有效身份证明的用户指派或者介绍家政服务人员；
（三）指派或者介绍未按照规定参加体检或者体检不合格的家政服务人员从事家政服务；
（四）法律、法规禁止的其他行为。
禁止行为 · 「家政服务机构不得有下列行为：」
-/
def check_fe5edb0236a4_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fe5edb0236a4_11 (x1 x2 x3 x4 : Bool) :
    check_fe5edb0236a4_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fe5edb0236a4_11, and_assoc]
example : (check_fe5edb0236a4_11 false false false false, check_fe5edb0236a4_11 false false false true, check_fe5edb0236a4_11 true false false false) =
    (false, true, true) := by decide

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文
第十五条　家政服务人员不得有下列行为：
（一）泄露用户的隐私；
（二）索取或者变相索取额外财物；
（三）隐瞒本人患有传染性疾病或者可能危及他人人身安全的其他疾病；
（四）违反法律法规和违背公序良俗、职业道德以及损害用户合法权益的其他行为。
禁止行为 · 「家政服务人员不得有下列行为：」
-/
def check_fe5edb0236a4_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fe5edb0236a4_15 (x1 x2 x3 x4 : Bool) :
    check_fe5edb0236a4_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fe5edb0236a4_15, and_assoc]
example : (check_fe5edb0236a4_15 false false false false, check_fe5edb0236a4_15 false false false true, check_fe5edb0236a4_15 true false false false) =
    (false, true, true) := by decide

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文
第十八条　用户不得有下列行为：
（一）强迫家政服务人员提供合同约定以外的家政服务；
（二）扣押家政服务人员的身份证、技能证、健康证明等证件；
（三）违反法律法规和违背公序良俗以及损害家政服务人员合法权益的其他行为。
禁止行为 · 「用户不得有下列行为：」
-/
def check_fe5edb0236a4_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fe5edb0236a4_18 (x1 x2 x3 : Bool) :
    check_fe5edb0236a4_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fe5edb0236a4_18, and_assoc]
example : (check_fe5edb0236a4_18 false false false, check_fe5edb0236a4_18 false false true, check_fe5edb0236a4_18 true false false) =
    (false, true, true) := by decide

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文
第三十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_fe5edb0236a4_34 := reached 20220101
theorem rule_fe5edb0236a4_34 (d : Nat) (h : check_fe5edb0236a4_34 d) (later : Nat) (le : d ≤ later) :
    check_fe5edb0236a4_34 later := reached_later h le
example : ¬ check_fe5edb0236a4_34 20211231 ∧ check_fe5edb0236a4_34 20220101 := by
  unfold check_fe5edb0236a4_34 reached
  decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十条　国家机关工作人员应当遵纪守法，遵守公民基本道德规范和社会公德、职业道德，践行市民文明公约，不得有下列行为：
（一）接待办事人员态度冷淡、言语粗鲁；
（二）穿着与机关形象不符的服装；
（三）工作作风松弛散漫，影响机关形象；
（四）在有条件和能力的情况下，不践行救死扶伤社会公德；
（五）鼓动他人或者参与非法上访；
（六）不讲诚信，不执行已出台的政策、不兑现作出的行政承诺。
禁止行为 · 「国家机关工作人员应当遵纪守法，遵守公民基本道德规范和社会公德、职业道德，践行市民文明公约，不得有下列行为：」
-/
def check_1af973c245bb_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1af973c245bb_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1af973c245bb_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1af973c245bb_10, and_assoc]
example : (check_1af973c245bb_10 false false false false false false, check_1af973c245bb_10 false false false false false true, check_1af973c245bb_10 true false false false false false) =
    (false, true, true) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十二条　窗口单位工作人员应当遵规守纪，营造高效便捷的服务环境，不得有下列行为：
（一）着装、仪表不整，不佩戴相关证件；
（二）敷衍办事人员，不履行一次性告知义务；
（三）冷落、讽刺、辱骂办事人员；
（四）工作期间从事与工作无关的活动；
（五）工作期间迟到、早退、空岗；
（六）利用职务之便索要、接受财物，为本人或者他人谋取不正当利益，违反规定从事、参加营利性活动。
禁止行为 · 「窗口单位工作人员应当遵规守纪，营造高效便捷的服务环境，不得有下列行为：」
-/
def check_1af973c245bb_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1af973c245bb_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1af973c245bb_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1af973c245bb_12, and_assoc]
example : (check_1af973c245bb_12 false false false false false false, check_1af973c245bb_12 false false false false false true, check_1af973c245bb_12 true false false false false false) =
    (false, true, true) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十三条　公民应当遵守家庭美德，家庭成员之间应当互相关爱、和谐相处、尊老爱幼，培育弘扬良好家风，不得有下列行为：
（一）不赡养父母，不抚养子女；
（二）侵占父母和其他直系亲属财产；
（三）干涉家庭成员的婚姻自由；
（四）辱骂、殴打、虐待、遗弃家庭成员。
禁止行为 · 「公民应当遵守家庭美德，家庭成员之间应当互相关爱、和谐相处、尊老爱幼，培育弘扬良好家风，不得有下列行为：」
-/
def check_1af973c245bb_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1af973c245bb_13 (x1 x2 x3 x4 : Bool) :
    check_1af973c245bb_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1af973c245bb_13, and_assoc]
example : (check_1af973c245bb_13 false false false false, check_1af973c245bb_13 false false false true, check_1af973c245bb_13 true false false false) =
    (false, true, true) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十四条　企业经营者和员工应当遵守企业行为规范，诚信守法经营，不得有下列行为：
（一）不讲诚信，以假代真、以次充好，欺骗消费者；
（二）对外宣传和业务推广中从事违反社会公德的行为；
（三）歧视、辱骂、体罚员工；
（四）员工损害企业合法权益。
禁止行为 · 「企业经营者和员工应当遵守企业行为规范，诚信守法经营，不得有下列行为：」
-/
def check_1af973c245bb_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1af973c245bb_14 (x1 x2 x3 x4 : Bool) :
    check_1af973c245bb_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1af973c245bb_14, and_assoc]
example : (check_1af973c245bb_14 false false false false, check_1af973c245bb_14 false false false true, check_1af973c245bb_14 true false false false) =
    (false, true, true) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十五条　公民应当自觉遵守互联网管理规定，树立网络文明新风，不得有下列行为：
（一）发布侮辱、谩骂、诽谤他人的信息及言论；
（二）编造、传播虚假信息和谣言；
（三）捏造事实，发布、传播破坏国家、地区形象，危害社会发展稳定的信息及言论；
（四）擅自发布、传播自然灾害、重大疫情事故、突发性群体事件、社会敏感信息及言论，影响社会和谐稳定；
（五）发布和传播违背公序良俗的信息。
禁止行为 · 「公民应当自觉遵守互联网管理规定，树立网络文明新风，不得有下列行为：」
-/
def check_1af973c245bb_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1af973c245bb_15 (x1 x2 x3 x4 x5 : Bool) :
    check_1af973c245bb_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1af973c245bb_15, and_assoc]
example : (check_1af973c245bb_15 false false false false false, check_1af973c245bb_15 false false false false true, check_1af973c245bb_15 true false false false false) =
    (false, true, true) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十六条　公民应当自觉遵守旅游文明行为公约，营造文明和谐的旅游环境，不得有下列行为：
（一）刻划、涂污、损坏景区内文物、景观及旅游设施；
（二）不尊重当地文化传统、风俗习惯、宗教信仰；
（三）不遵守景区公共秩序，对他人造成影响；
（四）破坏景区环境卫生。
禁止行为 · 「公民应当自觉遵守旅游文明行为公约，营造文明和谐的旅游环境，不得有下列行为：」
-/
def check_1af973c245bb_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1af973c245bb_16 (x1 x2 x3 x4 : Bool) :
    check_1af973c245bb_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1af973c245bb_16, and_assoc]
example : (check_1af973c245bb_16 false false false false, check_1af973c245bb_16 false false false true, check_1af973c245bb_16 true false false false) =
    (false, true, true) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十七条　公民应当自觉遵守交通规则，维护交通秩序，不得有下列行为：
（一）乘坐公共交通工具强占座位，辱骂或者殴打司机、乘客，携带违禁物品上车；
（二）机动车不礼让斑马线，违反规定使用远光灯、鸣笛、停车和占用非机动车道、人行道、消防通道、应急车道；
（三）驾驶人和乘车人向车窗外抛洒物品；
（四）驾驶非机动车闯红灯、逆向行驶、超速行驶，违反规定占用机动车道、人行道、停车、载人载物；
（五）行人闯红灯、跨越道路隔离设施。
禁止行为 · 「公民应当自觉遵守交通规则，维护交通秩序，不得有下列行为：」
-/
def check_1af973c245bb_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1af973c245bb_17 (x1 x2 x3 x4 x5 : Bool) :
    check_1af973c245bb_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1af973c245bb_17, and_assoc]
example : (check_1af973c245bb_17 false false false false false, check_1af973c245bb_17 false false false false true, check_1af973c245bb_17 true false false false false) =
    (false, true, true) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十八条　公民应当遵守乡村社区公共文明行为规范，弘扬时代新风，不得有下列行为：
（一）参与色情、赌博、涉毒、封建迷信及其他低俗活动；
（二）违反法律规定，制造噪音干扰他人正常生活；
（三）擅自占用公共场所、公共设施及附属物；
（四）侵占公共绿地种植农作物，在城市建成区内饲养畜禽，影响市容和环境卫生。
禁止行为 · 「公民应当遵守乡村社区公共文明行为规范，弘扬时代新风，不得有下列行为：」
-/
def check_1af973c245bb_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1af973c245bb_18 (x1 x2 x3 x4 : Bool) :
    check_1af973c245bb_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1af973c245bb_18, and_assoc]
example : (check_1af973c245bb_18 false false false false, check_1af973c245bb_18 false false false true, check_1af973c245bb_18 true false false false) =
    (false, true, true) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十九条　公民应当遵守公共秩序文明行为规范，不得有下列行为：
（一）随意倾倒垃圾或者污水，随地吐痰、便溺，违规排放油烟；
（二）在禁止吸烟区域吸烟；
（三）随处张贴广告、涂写刻划，占道经营，破坏绿地、树木等公共设施及附属物；
（四）在建筑物的阳台外、窗外、屋顶、平台等空间堆放、吊挂危害公共安全的物品；
（五）在公共场所组织开展健身娱乐等活动时，干扰他人正常生活；
（六）在公共场所不遵守秩序、衣冠不整、大声喧哗、污言秽语、辱骂他人，不礼让老弱病残等弱势群体；
（七）携犬出户不束犬链、不即时清除犬只粪便。
禁止行为 · 「公民应当遵守公共秩序文明行为规范，不得有下列行为：」
-/
def check_1af973c245bb_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1af973c245bb_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1af973c245bb_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1af973c245bb_19, and_assoc]
example : (check_1af973c245bb_19 false false false false false false false, check_1af973c245bb_19 false false false false false false true, check_1af973c245bb_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文
第二十五条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_ecbdbed0905e_25 := reached 20241101
theorem rule_ecbdbed0905e_25 (d : Nat) (h : check_ecbdbed0905e_25 d) (later : Nat) (le : d ≤ later) :
    check_ecbdbed0905e_25 later := reached_later h le
example : ¬ check_ecbdbed0905e_25 20241031 ∧ check_ecbdbed0905e_25 20241101 := by
  unfold check_ecbdbed0905e_25 reached
  decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第十三条　业主委员会委员除不得有法律、法规规定禁止的行为外，还不得有下列行为：
（一）阻挠其他业主委员会委员履行职责；
（二）转移、隐匿、篡改、毁弃或者拒绝向业主委员会提供由其保管的物业管理有关文件、资料；
（三）违反业主大会议事规则或者未经业主大会授权，擅自使用业主大会或者业主委员会印章。
禁止行为 · 「业主委员会委员除不得有法律、法规规定禁止的行为外，还不得有下列行为：」
-/
def check_c3e7ee6c0924_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c3e7ee6c0924_13 (x1 x2 x3 : Bool) :
    check_c3e7ee6c0924_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c3e7ee6c0924_13, and_assoc]
example : (check_c3e7ee6c0924_13 false false false, check_c3e7ee6c0924_13 false false true, check_c3e7ee6c0924_13 true false false) =
    (false, true, true) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第十六条　住宅小区有下列情形之一的，由辖区街道办事处或者乡（镇）人民政府组织成立物业管理委员会作为临时机构，代行业主委员会职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经辖区街道办事处或者乡（镇）人民政府指导后仍不能成立的；
（三）原业主委员会任期届满，新一届业主委员会尚未选举产生的；
（四）业主委员会委员不足半数，业主委员会不履行职责达一年以上、无法正常开展工作，需要调整或者重新选举业主委员会，经辖区街道办事处或者乡（镇）人民政府指导后仍不能选举产生新一届业主委员会的。
任一情形 · 「住宅小区有下列情形之一的，由辖区街道办事处或者乡（镇）人民政府组织成立物业管理委员会作为临时机构，代行业主委员会职责：」
-/
def check_c3e7ee6c0924_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c3e7ee6c0924_16 (x1 x2 x3 x4 : Bool) :
    check_c3e7ee6c0924_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c3e7ee6c0924_16, and_assoc]
example : (check_c3e7ee6c0924_16 false false false false, check_c3e7ee6c0924_16 false false false true, check_c3e7ee6c0924_16 true false false false) =
    (false, true, true) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第二十一条　建设单位与其选聘的物业服务人应当依法签订前期物业服务合同，前期物业服务合同应当包括以下主要内容：
（一）物业基本情况；
（二）物业服务事项、服务标准、收费标准、收费方式、收费起始时间、委托代收费事项；
（三）各分类分项服务的标准；
（四）调整物业服务收费的约定；
（五）物业服务质量的评估方式；
（六）物业服务用房的面积和位置；
（七）共用部位、共用设施设备清册；
（八）利用共用部位、共用设施设备开展经营活动的主体、所得收益的核算、分配和查询方式；
（九）违约责任及合同解除的条件；
（十）合同期限（不得超过三年）；
（十一）与前期物业服务有关的其他事项。
建设单位应当自签订前期物业服务合同之日起三十日内，向物业所在地县（市）区物业行政主管部门备案，并通知辖区街道办事处、乡（镇）人民政府。
前期物业服务合同应当作为商品房买卖合同的附件。
日数余量 · 「自签订前期物业服务合同之日起三十日内」
-/
def check_c3e7ee6c0924_21 := remaining .day 30
theorem rule_c3e7ee6c0924_21 (used : Nat) :
    (∃ r : Int, check_c3e7ee6c0924_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3e7ee6c0924_21 .day 29, check_c3e7ee6c0924_21 .day 30, check_c3e7ee6c0924_21 .day 31, check_c3e7ee6c0924_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第二十九条　物业服务人及其工作人员不得有下列行为：
（一）骗取、挪用或者侵占住宅专项维修资金和其他业主共有资金；
（二）擅自改变物业管理用房、共有物业用途；
（三）擅自利用物业共用部位、共用设施设备进行经营；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）擅自处分业主共有财产；
（六）损害业主利益以及法律、法规禁止的其他行为。
禁止行为 · 「物业服务人及其工作人员不得有下列行为：」
-/
def check_c3e7ee6c0924_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c3e7ee6c0924_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c3e7ee6c0924_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c3e7ee6c0924_29, and_assoc]
example : (check_c3e7ee6c0924_29 false false false false false false, check_c3e7ee6c0924_29 false false false false false true, check_c3e7ee6c0924_29 true false false false false false) =
    (false, true, true) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第三十四条　业主转让或者出租物业时，应当将管理规约内容、物业服务费标准等事项告知受让人或者承租人，自物业转让合同或者租赁合同签订之日起十五日内，将物业转让或者出租情况告知业主委员会和物业服务人，并结清转让前的物业服务费；未结清的，应当与受让人或者承租人对物业服务费的结算作出约定，并告知物业服务人。
日数余量 · 「自物业转让合同或者租赁合同签订之日起十五日内」
-/
def check_c3e7ee6c0924_34 := remaining .day 15
theorem rule_c3e7ee6c0924_34 (used : Nat) :
    (∃ r : Int, check_c3e7ee6c0924_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c3e7ee6c0924_34 .day 14, check_c3e7ee6c0924_34 .day 15, check_c3e7ee6c0924_34 .day 16, check_c3e7ee6c0924_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文
第三十七条　在辽河老街历史文化街区保护范围内从事禁止活动的，按照下列规定处理：
1.  违反本条例第十五条第一项、第二项规定的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处50万元以上100万元以下的罚款，对个人并处5万元以上10万元以下的罚款；造成损失的，依法承担赔偿责任；
2.  违反本条例第十五条第三项规定的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处20万元以上50万元以下的罚款，对个人并处10万元以上20万元以下的罚款；造成损失的，依法承担赔偿责任；
（三）违反本条例第十五条第四项规定对不可移动文物进行维修或者装饰的，由文物主管部门责令改正，造成严重后果的，处20万元罚款；对其他建筑物、构筑物进行维修或者装饰的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处5万元以上10万元以下的罚款，对个人并处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任；
（四）违反本条例第十五条第五项规定的，由住房和城乡建设主管部门责令限期改正，处1000元罚款；
（五）违反本条例第十五条第六项规定，在不可移动文物上刻划、涂污的，由公安机关依据《中华人民共和国治安管理处罚法》处罚；在其他建筑上刻划、涂污的，由住房和城乡建设主管部门责令恢复原状或者采取其他补救措施，处50元罚款。
罚款区间 · 「50万元以上100万元以下的罚款」
-/
def check_02d0249ae2b0_37 := inBand 50000000 100000000
theorem rule_02d0249ae2b0_37 (fen : Nat) :
    check_02d0249ae2b0_37 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_02d0249ae2b0_37 49999999, check_02d0249ae2b0_37 50000000, check_02d0249ae2b0_37 100000000, check_02d0249ae2b0_37 100000001) =
    (false, true, true, false) := by decide

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文
第四十条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_02d0249ae2b0_40 := reached 20210101
theorem rule_02d0249ae2b0_40 (d : Nat) (h : check_02d0249ae2b0_40 d) (later : Nat) (le : d ≤ later) :
    check_02d0249ae2b0_40 later := reached_later h le
example : ¬ check_02d0249ae2b0_40 20201231 ∧ check_02d0249ae2b0_40 20210101 := by
  unfold check_02d0249ae2b0_40 reached
  decide

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文
第二十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_343f08b9059a_20 := reached 20250101
theorem rule_343f08b9059a_20 (d : Nat) (h : check_343f08b9059a_20 d) (later : Nat) (le : d ≤ later) :
    check_343f08b9059a_20 later := reached_later h le
example : ¬ check_343f08b9059a_20 20241231 ∧ check_343f08b9059a_20 20250101 := by
  unfold check_343f08b9059a_20 reached
  decide

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文
第二十六条　饮用水水源管理机构及其工作人员，违反本条例规定，有下列行为之一的，由其所在单位或者上级机关对负有直接责任的主管人员和其他直接责任人，依法给予行政处分：
（一）利用饮用水水源从事与保护水源无关活动的；
（二）发现水质异常不采取污染防治措施，未向生态环境和水行政主管部门报告的。
任一情形 · 「饮用水水源管理机构及其工作人员，违反本条例规定，有下列行为之一的，由其所在单位或者上级机关对负有直接责任的主管人员和其他直接责任人，依法给予行政处分：」
-/
def check_eb769f1df913_26 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_eb769f1df913_26 (x1 x2 : Bool) :
    check_eb769f1df913_26 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_eb769f1df913_26]
example : (check_eb769f1df913_26 false false, check_eb769f1df913_26 false true, check_eb769f1df913_26 true false) =
    (false, true, true) := by decide

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文
第二十七条　市和县（市）区生态环境等主管部门及其工作人员，违反本条例规定，有下列行为之一的，由其所在单位或者上级机关对负有直接责任的主管人员和其他直接责任人，依法给予行政处分：
（一）未依法划定或者调整饮用水水源保护区的；
（二）对饮用水水源保护区内不能确定责任人的污染源，不采取措施及时处理的；
（三）对饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即启动应急预案，造成不能正常供水的；
（四）饮用水水源水质超过国家标准，未采取有效措施进行整治的；
（五）其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「市和县（市）区生态环境等主管部门及其工作人员，违反本条例规定，有下列行为之一的，由其所在单位或者上级机关对负有直接责任的主管人员和其他直接责任人，依法给予行政处分：」
-/
def check_eb769f1df913_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eb769f1df913_27 (x1 x2 x3 x4 x5 : Bool) :
    check_eb769f1df913_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eb769f1df913_27, and_assoc]
example : (check_eb769f1df913_27 false false false false false, check_eb769f1df913_27 false false false false true, check_eb769f1df913_27 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
