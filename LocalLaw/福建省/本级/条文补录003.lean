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

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文
第四十四条　违反本条例第二十条第一款规定，在水土流失重点预防区和重点治理区的山坡地上从事集中连片的农业开发生产活动时，未按照要求编制水土保持方案报告表或者填报水土保持登记表的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期补办手续；逾期不补办手续的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2b2492101078_44 := inBand 1000000 10000000
theorem rule_2b2492101078_44 (fen : Nat) :
    check_2b2492101078_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2b2492101078_44 999999, check_2b2492101078_44 1000000, check_2b2492101078_44 10000000, check_2b2492101078_44 10000001) =
    (false, true, true, false) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文
第四十六条　违反本条例第二十三条第二款规定，从事生产建设活动的单位或者个人未在水土保持方案确定的地点或者经批准的变更地点进行取土、采石，或者未采取措施预防和治理水土流失的，由县级以上地方人民政府水行政主管部门责令停止违法行为，对个人并处一千元以上一万元以下罚款，对单位并处二万元以上二十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2b2492101078_46 := inBand 100000 1000000
theorem rule_2b2492101078_46 (fen : Nat) :
    check_2b2492101078_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2b2492101078_46 99999, check_2b2492101078_46 100000, check_2b2492101078_46 1000000, check_2b2492101078_46 1000001) =
    (false, true, true, false) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文
第四十八条　违反本条例第三十六条规定，水土保持监测机构、社会组织及其从业人员，从事水土保持监测活动违反国家有关技术标准、规范和规程，提供虚假监测结论的，由所在地县级以上地方人民政府水行政主管部门责令改正，没收违法所得，并处违法所得三倍以下且不超过三万元罚款；没有违法所得的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2b2492101078_48 := inBand 100000 1000000
theorem rule_2b2492101078_48 (fen : Nat) :
    check_2b2492101078_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2b2492101078_48 99999, check_2b2492101078_48 100000, check_2b2492101078_48 1000000, check_2b2492101078_48 1000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第四十四条　在饮用水水源准保护区内，禁止从事下列行为：
（一）新建、扩建对水体污染严重的建设项目或者改建增加排污量的建设项目；
（二）使用含磷洗涤剂、高残留农药，滥用化肥；
（三）破坏湿地、毁林开荒、损害植被等破坏水环境生态平衡的行为；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止从事下列行为：」
-/
def check_b68f96ee18c7_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b68f96ee18c7_44 (x1 x2 x3 x4 : Bool) :
    check_b68f96ee18c7_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b68f96ee18c7_44, and_assoc]
example : (check_b68f96ee18c7_44 false false false false, check_b68f96ee18c7_44 false false false true, check_b68f96ee18c7_44 true false false false) =
    (false, true, true) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第四十五条　在饮用水水源二级保护区内，除禁止第四十四条规定的行为以外，禁止从事下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（四）设立装卸垃圾、粪便、油类和有毒有害物品的码头；
（五）围垦河道、滩地或者在河道、水库等采石、采砂、取土、弃置砂石；
（六）建设畜禽养殖场、养殖小区；
（七）修建墓地；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源二级保护区内，除禁止第四十四条规定的行为以外，禁止从事下列行为：」
-/
def check_b68f96ee18c7_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b68f96ee18c7_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b68f96ee18c7_45 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b68f96ee18c7_45, and_assoc]
example : (check_b68f96ee18c7_45 false false false false false false false false, check_b68f96ee18c7_45 false false false false false false false true, check_b68f96ee18c7_45 true false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第四十六条　在饮用水水源一级保护区内，除禁止第四十四条、第四十五条规定的行为以外，禁止从事下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）堆置、存放和填埋工业废渣、城乡垃圾、粪便或者其他废弃物；
（三）从事网箱养殖、旅游、游泳、垂钓、餐饮或者其他可能污染饮用水水体的活动；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源一级保护区内，除禁止第四十四条、第四十五条规定的行为以外，禁止从事下列行为：」
-/
def check_b68f96ee18c7_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b68f96ee18c7_46 (x1 x2 x3 x4 : Bool) :
    check_b68f96ee18c7_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b68f96ee18c7_46, and_assoc]
example : (check_b68f96ee18c7_46 false false false false, check_b68f96ee18c7_46 false false false true, check_b68f96ee18c7_46 true false false false) =
    (false, true, true) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第五十七条　违反本条例第二十七条规定，未按照环境影响评价文件和审批意见的要求将初期雨水收集处理，直接向外环境排放的，由省、设区的市人民政府生态环境主管部门或者其派出机构责令停止违法行为，处五万元以上五十万元以下罚款；情节严重的，处五十万元以上二百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_b68f96ee18c7_57 := inBand 5000000 50000000
theorem rule_b68f96ee18c7_57 (fen : Nat) :
    check_b68f96ee18c7_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b68f96ee18c7_57 4999999, check_b68f96ee18c7_57 5000000, check_b68f96ee18c7_57 50000000, check_b68f96ee18c7_57 50000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第五十八条　违反本条例二十九条第一款规定，从事餐饮、洗浴、洗涤、洗车等经营活动的单位和个人向雨水收集管网或者水体直接排放经营活动产生的污水的，由县级以上地方人民政府确定的监管部门责令停止违法行为，对个人处二千元以上一万元以下罚款，对单位处二万元以上十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b68f96ee18c7_58 := inBand 200000 1000000
theorem rule_b68f96ee18c7_58 (fen : Nat) :
    check_b68f96ee18c7_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b68f96ee18c7_58 199999, check_b68f96ee18c7_58 200000, check_b68f96ee18c7_58 1000000, check_b68f96ee18c7_58 1000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第五十九条　违反本条例第三十三条第三款规定，使用高毒高残留农药进行清塘、清涂的，由省、设区的市人民政府生态环境主管部门或者其派出机构责令限期改正；逾期未改正的，处五千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b68f96ee18c7_59 := inBand 500000 2000000
theorem rule_b68f96ee18c7_59 (fen : Nat) :
    check_b68f96ee18c7_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b68f96ee18c7_59 499999, check_b68f96ee18c7_59 500000, check_b68f96ee18c7_59 2000000, check_b68f96ee18c7_59 2000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第六十条　违反本条例第三十四条第一款规定，在重点流域干流、一级支流沿岸一重山范围内以及饮用水水源保护区等重要生态区域开采矿产的，由县级以上地方人民政府自然资源主管部门责令停止违法行为，恢复原状，没收违法所得，并处违法所得百分之十以上百分之五十以下罚款。
违反本条例第三十四条第二款规定，在重点流域干流、一级支流沿岸一千米或者一重山范围内，修建尾矿库的，由县级以上地方人民政府自然资源主管部门责令停止违法行为，恢复原状，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_b68f96ee18c7_60 := inBand 10000000 50000000
theorem rule_b68f96ee18c7_60 (fen : Nat) :
    check_b68f96ee18c7_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b68f96ee18c7_60 9999999, check_b68f96ee18c7_60 10000000, check_b68f96ee18c7_60 50000000, check_b68f96ee18c7_60 50000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第六十二条　违反本条例第四十二条第二款规定，损毁、涂改、擅自移动地理界标、警示标志、保护区边界拐点界桩或者隔离设施的，由省、设区的市人民政府生态环境主管部门或者其派出机构责令限期改正，恢复原状，并处五千元以上二万元以下罚款；造成损失的，应当依法赔偿。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b68f96ee18c7_62 := inBand 500000 2000000
theorem rule_b68f96ee18c7_62 (fen : Nat) :
    check_b68f96ee18c7_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b68f96ee18c7_62 499999, check_b68f96ee18c7_62 500000, check_b68f96ee18c7_62 2000000, check_b68f96ee18c7_62 2000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第六十三条　违反本条例第四十四条、第四十五条、第四十六条规定，在饮用水水源保护区和准保护区滥用化肥的，由县级以上地方人民政府农业农村、林业主管部门按照管理权限责令改正，对个人处五千元以上二万元以下罚款，对单位处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b68f96ee18c7_63 := inBand 500000 2000000
theorem rule_b68f96ee18c7_63 (fen : Nat) :
    check_b68f96ee18c7_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b68f96ee18c7_63 499999, check_b68f96ee18c7_63 500000, check_b68f96ee18c7_63 2000000, check_b68f96ee18c7_63 2000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第六十四条　违反本条例第四十五条、第四十六条规定，在饮用水水源保护区建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场，或者设立装卸垃圾、粪便、油类和有毒有害物品的码头的，由省、设区的市人民政府生态环境主管部门或者其派出机构责令改正，没收违法所得，并处十万元以上五十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_b68f96ee18c7_64 := inBand 10000000 50000000
theorem rule_b68f96ee18c7_64 (fen : Nat) :
    check_b68f96ee18c7_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b68f96ee18c7_64 9999999, check_b68f96ee18c7_64 10000000, check_b68f96ee18c7_64 50000000, check_b68f96ee18c7_64 50000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第六十五条　违反本条例第四十五条、第四十六条规定，在饮用水水源保护区修建墓地的，由县级以上地方人民政府民政主管部门责令限期改正，恢复原状，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b68f96ee18c7_65 := inBand 5000000 10000000
theorem rule_b68f96ee18c7_65 (fen : Nat) :
    check_b68f96ee18c7_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b68f96ee18c7_65 4999999, check_b68f96ee18c7_65 5000000, check_b68f96ee18c7_65 10000000, check_b68f96ee18c7_65 10000001) =
    (false, true, true, false) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第六十六条　违反本条例第四十六条规定，在饮用水水源一级保护区内堆置、存放和填埋工业废渣、城乡垃圾、粪便或者其他废弃物的，由省、设区的市人民政府生态环境主管部门或者其派出机构责令停止违法行为，恢复原状，并处十万元以上三十万元以下罚款；造成饮用水源污染的，并处三十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_b68f96ee18c7_66 := inBand 10000000 30000000
theorem rule_b68f96ee18c7_66 (fen : Nat) :
    check_b68f96ee18c7_66 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_b68f96ee18c7_66 9999999, check_b68f96ee18c7_66 10000000, check_b68f96ee18c7_66 30000000, check_b68f96ee18c7_66 30000001) =
    (false, true, true, false) := by decide

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文
第四十二条　违反本条例第二十五条第二款规定，在地下水禁止开采区内新建、改建或者扩建地下水取水工程的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期拆除或者封闭其取水工程；逾期不拆除或者封闭的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_2cd644869775_42 := inBand 2000000 10000000
theorem rule_2cd644869775_42 (fen : Nat) :
    check_2cd644869775_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2cd644869775_42 1999999, check_2cd644869775_42 2000000, check_2cd644869775_42 10000000, check_2cd644869775_42 10000001) =
    (false, true, true, false) := by decide

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文
第四十三条　违反本条例第三十三条规定，侵占或者毁坏堤防、护岸、防汛、水文监测、水文地质监测、调水管网等工程设施的，由县级以上地方人民政府水行政主管部门责令停止违法行为，采取补救措施，处二万元以上五万元以下罚款；违反治安管理规定的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_2cd644869775_43 := inBand 2000000 5000000
theorem rule_2cd644869775_43 (fen : Nat) :
    check_2cd644869775_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2cd644869775_43 1999999, check_2cd644869775_43 2000000, check_2cd644869775_43 5000000, check_2cd644869775_43 5000001) =
    (false, true, true, false) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文
第四十条　违反本条例第二十一条第二款、第二十四条规定，有下列行为之一的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期改正，并处三万元以上十万元以下的罚款：
（一）任意截弯取直，擅自填堵、缩窄、硬化河道；
（二）疏浚的河砂未在指定的位置填埋、上岸或者外运；
（三）擅自调整河道水系。
任一情形 · 「违反本条例第二十一条第二款、第二十四条规定，有下列行为之一的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期改正，并处三万元以上十万元以下的罚款：」
-/
def check_798fa7fb70fa_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_798fa7fb70fa_40 (x1 x2 x3 : Bool) :
    check_798fa7fb70fa_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_798fa7fb70fa_40, and_assoc]
example : (check_798fa7fb70fa_40 false false false, check_798fa7fb70fa_40 false false true, check_798fa7fb70fa_40 true false false) =
    (false, true, true) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文
第四十一条　违反本条例第二十五条、第二十七条第一款、第三十四条第一款规定，有下列行为之一的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期改正，并处五万元以上二十万元以下的罚款：
（一）占用河道滩地进行城乡建设；
（二）开发河道管理范围内的沙洲，或者扩大已经批准的沙洲开发规模；
（三）擅自在堤顶、堤上水闸及其护堤地修建公路；
（四）在河道内顺河修建桥梁。
任一情形 · 「违反本条例第二十五条、第二十七条第一款、第三十四条第一款规定，有下列行为之一的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期改正，并处五万元以上二十万元以下的罚款：」
-/
def check_798fa7fb70fa_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_798fa7fb70fa_41 (x1 x2 x3 x4 : Bool) :
    check_798fa7fb70fa_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_798fa7fb70fa_41, and_assoc]
example : (check_798fa7fb70fa_41 false false false false, check_798fa7fb70fa_41 false false false true, check_798fa7fb70fa_41 true false false false) =
    (false, true, true) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文
第四十二条　违反本条例第二十八条第二款规定，在河道管理范围内从事禁止行为的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期改正，并处一万元以上五万元以下的罚款。
违反本条例第二十八条第三款规定，在堤防安全保护区内从事打井、钻探、爆破、挖筑池塘、采石、取土等危害堤防安全活动的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期改正，并处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_798fa7fb70fa_42 := inBand 1000000 5000000
theorem rule_798fa7fb70fa_42 (fen : Nat) :
    check_798fa7fb70fa_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_798fa7fb70fa_42 999999, check_798fa7fb70fa_42 1000000, check_798fa7fb70fa_42 5000000, check_798fa7fb70fa_42 5000001) =
    (false, true, true, false) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文
第四十四条　违反本条例第三十八条第一款规定，未办理河道采砂许可证，擅自在河道管理范围内采砂的，由县级以上地方人民政府水行政主管部门责令停止违法行为，没收违法所得，并处十万元以上三十万元以下的罚款；情节严重的，并处没收作业设施设备。
违反本条例第三十八条第一款规定，未按照河道采砂许可证的要求采砂或者未及时清除砂石弃碴的，由县级以上地方人民政府水行政主管部门责令停止违法行为，没收违法所得，并处一万元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款。
在禁采区、禁采期采砂的，依照本条第一款规定处罚，并依法吊销河道采砂许可证。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_798fa7fb70fa_44 := inBand 10000000 30000000
theorem rule_798fa7fb70fa_44 (fen : Nat) :
    check_798fa7fb70fa_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_798fa7fb70fa_44 9999999, check_798fa7fb70fa_44 10000000, check_798fa7fb70fa_44 30000000, check_798fa7fb70fa_44 30000001) =
    (false, true, true, false) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文
第四十五条　违反本条例第三十八条第二款规定，从事河道采砂的单位或者个人未按照规定设立公示牌或者警示标志的，由县级以上地方人民政府水行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
违反本条例第三十八条第三款规定，未按照要求从事河道采砂作业危害水工程安全的，由县级以上地方人民政府水行政主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下的罚款；情节严重的，依法吊销河道采砂许可证。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_798fa7fb70fa_45 := inBand 100000 500000
theorem rule_798fa7fb70fa_45 (fen : Nat) :
    check_798fa7fb70fa_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_798fa7fb70fa_45 99999, check_798fa7fb70fa_45 100000, check_798fa7fb70fa_45 500000, check_798fa7fb70fa_45 500001) =
    (false, true, true, false) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第十六条　交通运输综合执法机构和公安机关交通管理部门应当将货物运输违法超限超载行政处罚信息，在作出行政处罚决定之日起七个工作日内归集至公共信用信息平台，但是依据简易程序作出的行政处罚信息和对自然人作出的行政处罚信息除外。
工作日数余量 · 「七个工作日内」
-/
def check_a068e8f87dec_16 := remaining .workday 7
theorem rule_a068e8f87dec_16 (used : Nat) :
    (∃ r : Int, check_a068e8f87dec_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_a068e8f87dec_16 .workday 6, check_a068e8f87dec_16 .workday 7, check_a068e8f87dec_16 .workday 8, check_a068e8f87dec_16 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第三十四条　货物装载源头单位违反本条例第十三条第一款规定的，由县级以上地方人民政府负有货物装载源头单位安全生产监督管理职责的部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
货物运输车辆驾驶人违反本条例第十三条第二款规定的，由交通运输综合执法机构给予警告，可以处二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a068e8f87dec_34 := inBand 100000 500000
theorem rule_a068e8f87dec_34 (fen : Nat) :
    check_a068e8f87dec_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a068e8f87dec_34 99999, check_a068e8f87dec_34 100000, check_a068e8f87dec_34 500000, check_a068e8f87dec_34 500001) =
    (false, true, true, false) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第三十五条　货物装载源头单位违反本条例第十四条第一款规定的，由县级以上地方人民政府负有货物装载源头单位安全生产监督管理职责的部门责令改正，处一万元以上三万元以下罚款。
违反本条例第十四条第二款规定，提供、出具虚假装载、配载证明或者指使、强令货物运输车辆驾驶人违法超限超载运输的，由交通运输综合执法机构责令改正，对单位处一万元以上三万元以下罚款，对个人处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_a068e8f87dec_35 := inBand 200000 500000
theorem rule_a068e8f87dec_35 (fen : Nat) :
    check_a068e8f87dec_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_a068e8f87dec_35 199999, check_a068e8f87dec_35 200000, check_a068e8f87dec_35 500000, check_a068e8f87dec_35 500001) =
    (false, true, true, false) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第三十八条　货物运输车辆驾驶人违反本条例第二十七条第一款第三项规定，故意采取急刹车、多车辆并排、首尾紧随或者偏离称重装置等方式逃避检测的，由交通运输综合执法机构处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a068e8f87dec_38 := inBand 100000 500000
theorem rule_a068e8f87dec_38 (fen : Nat) :
    check_a068e8f87dec_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a068e8f87dec_38 99999, check_a068e8f87dec_38 100000, check_a068e8f87dec_38 500000, check_a068e8f87dec_38 500001) =
    (false, true, true, false) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第三十九条　违反本条例第三十一条规定，干扰、破坏、擅自移动或者拆除技术监控设备的，由交通运输综合执法机构责令改正，处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
造成技术监控设备损坏的，应当依法赔偿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_a068e8f87dec_39 := inBand 300000 1000000
theorem rule_a068e8f87dec_39 (fen : Nat) :
    check_a068e8f87dec_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_a068e8f87dec_39 299999, check_a068e8f87dec_39 300000, check_a068e8f87dec_39 1000000, check_a068e8f87dec_39 1000001) =
    (false, true, true, false) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第四十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a068e8f87dec_46 := reached 20240101
theorem rule_a068e8f87dec_46 (d : Nat) (h : check_a068e8f87dec_46 d) (later : Nat) (le : d ≤ later) :
    check_a068e8f87dec_46 later := reached_later h le
example : ¬ check_a068e8f87dec_46 20231231 ∧ check_a068e8f87dec_46 20240101 := by
  unfold check_a068e8f87dec_46 reached
  decide

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文
第二十二条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_a256317e1ab8_22 := reached 20180101
theorem rule_a256317e1ab8_22 (d : Nat) (h : check_a256317e1ab8_22 d) (later : Nat) (le : d ≤ later) :
    check_a256317e1ab8_22 later := reached_later h le
example : ¬ check_a256317e1ab8_22 20171231 ∧ check_a256317e1ab8_22 20180101 := by
  unfold check_a256317e1ab8_22 reached
  decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文
第十三条　本条例公布施行前已经用于水产增养殖的浅海、滩涂有下列情形之一的，其使用者应当在本条例公布施行之日起六个月内向县级人民政府渔业行政主管部门申请办理水产养殖证，经县级渔业行政主管部门核实并报县级人民政府批准后，发给水产养殖证：
（一）长期归村集体使用、界限清楚的滩涂；
（二）已经确定给村集体或者其他单位和个人使用的滩涂；
（三）已经用于增养殖并符合布局规划的浅海。
任一情形 · 「本条例公布施行前已经用于水产增养殖的浅海、滩涂有下列情形之一的，其使用者应当在本条例公布施行之日起六个月内向县级人民政府渔业行政主管部门申请办理水产养殖证，经县级渔业行政主管部门核实并报县级人民政府批准后，发给水产养殖证：」
-/
def check_c9b5488f0aca_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c9b5488f0aca_13 (x1 x2 x3 : Bool) :
    check_c9b5488f0aca_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c9b5488f0aca_13, and_assoc]
example : (check_c9b5488f0aca_13 false false false, check_c9b5488f0aca_13 false false true, check_c9b5488f0aca_13 true false false) =
    (false, true, true) := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文
第二十四条　有下列情形之一的，由所在地县级以上人民政府渔业行政主管部门报经同级人民政府批准，收回浅海、滩涂水产养殖使用权，注销浅海、滩涂水产养殖证：
（一）无正当理由使浅海、滩涂荒芜满一年，经当地县级以上人民政府渔业行政主管部门责令限期开发，逾期仍未开发利用的；
（二）未经批准擅自改变水产养殖用途的。
任一情形 · 「有下列情形之一的，由所在地县级以上人民政府渔业行政主管部门报经同级人民政府批准，收回浅海、滩涂水产养殖使用权，注销浅海、滩涂水产养殖证：」
-/
def check_c9b5488f0aca_24 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c9b5488f0aca_24 (x1 x2 : Bool) :
    check_c9b5488f0aca_24 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c9b5488f0aca_24]
example : (check_c9b5488f0aca_24 false false, check_c9b5488f0aca_24 false true, check_c9b5488f0aca_24 true false) =
    (false, true, true) := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文
第三十条　无水产养殖证擅自使用浅海、滩涂从事水产增养殖的，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构责令限期改正，逾期不改正的，对其养殖设施予以拆除，并处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c9b5488f0aca_30 := inBand 200000 2000000
theorem rule_c9b5488f0aca_30 (fen : Nat) :
    check_c9b5488f0aca_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c9b5488f0aca_30 199999, check_c9b5488f0aca_30 200000, check_c9b5488f0aca_30 2000000, check_c9b5488f0aca_30 2000001) =
    (false, true, true, false) := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文
第三十二条　侵犯浅海、滩涂水产增养殖使用权或者承包经营权的，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构责令停止违法行为，可以并处五千元以上二万元以下罚款；造成水产养殖者损失的，应当赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c9b5488f0aca_32 := inBand 500000 2000000
theorem rule_c9b5488f0aca_32 (fen : Nat) :
    check_c9b5488f0aca_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c9b5488f0aca_32 499999, check_c9b5488f0aca_32 500000, check_c9b5488f0aca_32 2000000, check_c9b5488f0aca_32 2000001) =
    (false, true, true, false) := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文
第三十三条　违反本条例第二十条第一款第一项、第五项、第六项规定的，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构责令限期改正，情节严重的处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c9b5488f0aca_33 := inBand 100000 1000000
theorem rule_c9b5488f0aca_33 (fen : Nat) :
    check_c9b5488f0aca_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c9b5488f0aca_33 99999, check_c9b5488f0aca_33 100000, check_c9b5488f0aca_33 1000000, check_c9b5488f0aca_33 1000001) =
    (false, true, true, false) := by decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文
第六十条　违反本条例第八条、第九条、第十条规定，有下列行为之一的，由县级以上地方人民政府测绘地理信息主管部门责令限期改正，给予警告；逾期未改正的，处二千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款：
（一）未使用国家规定的测绘基准和测绘系统从事测绘地理信息活动；
（二）未执行国家和省有关测绘地理信息技术规范和标准；
（三）未按照规定进行统一分幅或者编号。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_5ca802163610_60 := inBand 200000 1000000
theorem rule_5ca802163610_60 (fen : Nat) :
    check_5ca802163610_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5ca802163610_60 199999, check_5ca802163610_60 200000, check_5ca802163610_60 1000000, check_5ca802163610_60 1000001) =
    (false, true, true, false) := by decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文
第六十三条　违反本条例第三十四条第二款规定，测绘从业人员有下列行为之一的，由县级以上地方人民政府测绘地理信息主管部门责令限期改正，没收违法所得，可以并处一万元以上五万元以下罚款；情节严重的，可以并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）伪造、篡改测绘成果；
（二）与其他单位、个人串通伪造、篡改测绘成果。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5ca802163610_63 := inBand 1000000 5000000
theorem rule_5ca802163610_63 (fen : Nat) :
    check_5ca802163610_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5ca802163610_63 999999, check_5ca802163610_63 1000000, check_5ca802163610_63 5000000, check_5ca802163610_63 5000001) =
    (false, true, true, false) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文
第四十五条　海上搜救中心成员单位、专业海上搜救队伍违反本条例规定，有下列情形之一的，由海上搜救中心予以通报，并由有关部门或者相关单位对相关责任人依法处理：
（一）未建立健全应急值班及通信联络制度的；
（二）被确定的搜寻救助值班船舶、航空器未经海上搜救中心同意从事与海上搜寻救助无关活动的；
（三）在海上搜寻救助行动中不服从现场指挥的；
（四）未按照规定做好海上搜寻救助相关善后工作的。
任一情形 · 「海上搜救中心成员单位、专业海上搜救队伍违反本条例规定，有下列情形之一的，由海上搜救中心予以通报，并由有关部门或者相关单位对相关责任人依法处理：」
-/
def check_f310a655a25c_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f310a655a25c_45 (x1 x2 x3 x4 : Bool) :
    check_f310a655a25c_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f310a655a25c_45, and_assoc]
example : (check_f310a655a25c_45 false false false false, check_f310a655a25c_45 false false false true, check_f310a655a25c_45 true false false false) =
    (false, true, true) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文
第四十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_f310a655a25c_49 := reached 20230101
theorem rule_f310a655a25c_49 (d : Nat) (h : check_f310a655a25c_49 d) (later : Nat) (le : d ≤ later) :
    check_f310a655a25c_49 later := reached_later h le
example : ¬ check_f310a655a25c_49 20221231 ∧ check_f310a655a25c_49 20230101 := by
  unfold check_f310a655a25c_49 reached
  decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文
第七条　沿海县级以上地方人民政府对其编制、修改的海洋功能区划和海域使用规划，应当自批准之日起二十日内向社会公布。但涉及国家秘密的除外。
单位和个人可以免费查阅海洋功能区划和海域使用规划，沿海县级以上地方人民政府海洋行政主管部门应当提供便利。
日数余量 · 「自批准之日起二十日内」
-/
def check_5d90097a694d_7 := remaining .day 20
theorem rule_5d90097a694d_7 (used : Nat) :
    (∃ r : Int, check_5d90097a694d_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5d90097a694d_7 .day 19, check_5d90097a694d_7 .day 20, check_5d90097a694d_7 .day 21, check_5d90097a694d_7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文
第十一条　受理海域使用申请的海洋行政主管部门应当自受理申请之日起二十日内，提出审核意见，报有审批权的人民政府批准。
沿海县级以上地方人民政府海洋行政主管部门审核海域使用申请，应当书面征求同级环保、国土资源、水利、交通、海事等有关部门的意见。省、设区的市人民政府海洋行政主管部门对其直接受理的海域使用申请进行审核时，应当征求相关的下一级人民政府的意见。
前款规定的有关部门和相关的下级人民政府应当在五日内以书面形式反馈意见。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_5d90097a694d_11 := remaining .day 20
theorem rule_5d90097a694d_11 (used : Nat) :
    (∃ r : Int, check_5d90097a694d_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5d90097a694d_11 .day 19, check_5d90097a694d_11 .day 20, check_5d90097a694d_11 .day 21, check_5d90097a694d_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文
第十三条　沿海县级以上地方人民政府在作出海域使用审批决定前，对直接涉及申请人与他人之间重大利益关系的，应当告知申请人、利害关系人享有要求听证的权利。申请人、利害关系人要求听证的，应当在被告知听证权利之日起五日内提出听证申请。
沿海县级以上地方人民政府对海域使用审批涉及公共利益的，以及申请人、利害关系人依前款规定提出听证申请的，应当依法组织听证。
日数余量 · 「五日内」
-/
def check_5d90097a694d_13 := remaining .day 5
theorem rule_5d90097a694d_13 (used : Nat) :
    (∃ r : Int, check_5d90097a694d_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5d90097a694d_13 .day 4, check_5d90097a694d_13 .day 5, check_5d90097a694d_13 .day 6, check_5d90097a694d_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文
第十四条　在海岸带范围内，具有下列情形之一的区域，列为严格保护区域：
（一）各类自然保护区、风景名胜区的核心景区以及饮用水水源一级保护区；
（二）沙（泥）岸基干林带、红树林、造礁珊瑚等生态敏感区；
（三）生物物种高度丰富的区域，或者珍稀、濒危生物物种的天然集中分布区域，水产种质资源保护区的核心区；
（四）具有特殊保护价值的海域、海岸、入海河口和海湾，重要滨海湿地、典型地质地貌景观、优质沙滩等；
（五）具有重大科学文化价值的自然遗迹和文物保护单位保护范围；
（六）其他应当严格保护的区域。
任一情形 · 「在海岸带范围内，具有下列情形之一的区域，列为严格保护区域：」
-/
def check_f2574a4b8563_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f2574a4b8563_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f2574a4b8563_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f2574a4b8563_14, and_assoc]
example : (check_f2574a4b8563_14 false false false false false false, check_f2574a4b8563_14 false false false false false true, check_f2574a4b8563_14 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文
第十六条　在海岸带范围内，具有下列情形之一的区域，列为限制开发区域：
（一）产卵场、索饵场、越冬场、洄游通道等重要渔业水域；
（二）除沙（泥）岸基干林带以外的重点生态公益林、文物遗址；
（三）滨海城市生态廊道；
（四）深水岸线；
（五）重要基岩岸线、一般砂质岸线和砂源保护岸带；
（六）海岸侵蚀岸段和生态脆弱自然岸段；
（七）其他应当限制开发的区域。
任一情形 · 「在海岸带范围内，具有下列情形之一的区域，列为限制开发区域：」
-/
def check_f2574a4b8563_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f2574a4b8563_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f2574a4b8563_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f2574a4b8563_16, and_assoc]
example : (check_f2574a4b8563_16 false false false false false false false, check_f2574a4b8563_16 false false false false false false true, check_f2574a4b8563_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文
第五十条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_f2574a4b8563_50 := reached 20180101
theorem rule_f2574a4b8563_50 (d : Nat) (h : check_f2574a4b8563_50 d) (later : Nat) (le : d ≤ later) :
    check_f2574a4b8563_50 later := reached_later h le
example : ¬ check_f2574a4b8563_50 20171231 ∧ check_f2574a4b8563_50 20180101 := by
  unfold check_f2574a4b8563_50 reached
  decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文
第二十九条　违反本条例第十一条第一款规定，船舶修造经营者未建立船舶修造档案，或者在接受检查时不提供或者不如实提供相关记录和信息的，由实施检查的部门责令改正；拒不改正的，处二千元以上五千元以下罚款。
违反本条例第二十五条第一款规定，船舶修造经营者擅自建造、改造、拆解乡镇船舶的，由实施检查的部门处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_2a297d8fe7c6_29 := inBand 200000 500000
theorem rule_2a297d8fe7c6_29 (fen : Nat) :
    check_2a297d8fe7c6_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_2a297d8fe7c6_29 199999, check_2a297d8fe7c6_29 200000, check_2a297d8fe7c6_29 500000, check_2a297d8fe7c6_29 500001) =
    (false, true, true, false) := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文
第三十条　违反本条例第十二条第一款规定，旅馆业以外的经营性留宿场所未登记并报备入住人员信息的，由公安机关对直接负责的主管人员和其他直接责任人员处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_2a297d8fe7c6_30 := inBand 50000 100000
theorem rule_2a297d8fe7c6_30 (fen : Nat) :
    check_2a297d8fe7c6_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2a297d8fe7c6_30 49999, check_2a297d8fe7c6_30 50000, check_2a297d8fe7c6_30 100000, check_2a297d8fe7c6_30 100001) =
    (false, true, true, false) := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文
第三十三条　违反本条例第二十二条第一款第（三）项规定，未经批准擅自将境外船舶引领到未向其开放的港口、锚地的，由公安机关责令限期改正，并对船舶负责人或者直接责任人员处二千元以上五千元以下罚款。
违反本条例第二十三条第一款第（四）项规定，非法进入或者组织他人非法进入其他国家或者地区海域的，由公安机关对船舶负责人或者直接责任人员处三千元以上一万元以下罚款。
出海船舶非法进入其他国家或者地区海域，被其他国家或者地区抓扣后，按照本条例第二十三条第二款规定主动报告的，可以从轻处罚。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_2a297d8fe7c6_33 := inBand 200000 500000
theorem rule_2a297d8fe7c6_33 (fen : Nat) :
    check_2a297d8fe7c6_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_2a297d8fe7c6_33 199999, check_2a297d8fe7c6_33 200000, check_2a297d8fe7c6_33 500000, check_2a297d8fe7c6_33 500001) =
    (false, true, true, false) := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文
第三十四条　违反本条例第二十条第三款、第二十三条第一款、第二十五条第一款规定，乡镇船舶有下列情形之一的，由乡镇人民政府、街道办事处责令改正，对船舶所有人处以五百元以上两千元以下罚款；拒不改正的，可以责令其禁止离港；情节严重的，撤销船舶识别牌号：
（一）出海作业人员未备案出海的；
（二）涂改、伪造、冒用、故意遮盖船舶识别牌号的；
（三）擅自关闭、拆除或者故意损坏、屏蔽船舶定位装置的；
（四）擅自超出备案用途和区域航行、停泊和作业，造成严重后果的；
（五）船舶所有人擅自建造、改造、拆解、交易乡镇船舶的。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_2a297d8fe7c6_34 := inBand 50000 200000
theorem rule_2a297d8fe7c6_34 (fen : Nat) :
    check_2a297d8fe7c6_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2a297d8fe7c6_34 49999, check_2a297d8fe7c6_34 50000, check_2a297d8fe7c6_34 200000, check_2a297d8fe7c6_34 200001) =
    (false, true, true, false) := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文
第三十一条　违反本条例第十五条规定，没有采取先围后填方式进行填海，造成海洋生态环境破坏的，由县级以上地方人民政府海洋行政主管部门或者其他有关部门依法责令限期改正，没收违法所得；情节严重的，并处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_827a225daf50_31 := inBand 1000000 10000000
theorem rule_827a225daf50_31 (fen : Nat) :
    check_827a225daf50_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_827a225daf50_31 999999, check_827a225daf50_31 1000000, check_827a225daf50_31 10000000, check_827a225daf50_31 10000001) =
    (false, true, true, false) := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文
第三十二条　违反本条例第十七条第三款规定的，由县级以上地方人民政府渔业行政主管部门责令限期改正；拒不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_827a225daf50_32 := inBand 100000 1000000
theorem rule_827a225daf50_32 (fen : Nat) :
    check_827a225daf50_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_827a225daf50_32 99999, check_827a225daf50_32 100000, check_827a225daf50_32 1000000, check_827a225daf50_32 1000001) =
    (false, true, true, false) := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文
第三十三条　违反本条例第二十三条规定，海洋工程建设单位或者使用者不拆除或者不按照有关规定拆除可能污染海洋环境的废弃构筑物和附属设施的，由县级以上地方人民政府海洋行政主管部门责令限期改正；拒不改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_827a225daf50_33 := inBand 1000000 5000000
theorem rule_827a225daf50_33 (fen : Nat) :
    check_827a225daf50_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_827a225daf50_33 999999, check_827a225daf50_33 1000000, check_827a225daf50_33 5000000, check_827a225daf50_33 5000001) =
    (false, true, true, false) := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文
第三十四条　违反本条例第二十七条规定，来自疫情发生港口的船舶垃圾、生活污水、压舱水、洗舱水未经卫生处理委托接收单位接收的，由海事管理机构依法对委托单位和接收单位予以警告，并处以二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_827a225daf50_34 := inBand 2000000 10000000
theorem rule_827a225daf50_34 (fen : Nat) :
    check_827a225daf50_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_827a225daf50_34 1999999, check_827a225daf50_34 2000000, check_827a225daf50_34 10000000, check_827a225daf50_34 10000001) =
    (false, true, true, false) := by decide

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文
第六十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_94ce44fbded7_61 := reached 20240101
theorem rule_94ce44fbded7_61 (d : Nat) (h : check_94ce44fbded7_61 d) (later : Nat) (le : d ≤ later) :
    check_94ce44fbded7_61 later := reached_later h le
example : ¬ check_94ce44fbded7_61 20231231 ∧ check_94ce44fbded7_61 20240101 := by
  unfold check_94ce44fbded7_61 reached
  decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第六十一条　违反本条例第二十条规定，物业服务人未履行消防安全责任，有下列情形之一的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上二万元以下罚款：
（一）共用消防设施、器材或者消防安全标志的配置、设置不符合国家标准、行业标准，或者未保持完好有效的；
（二）发现火灾隐患后未及时采取相应措施的；
（三）疏散通道、安全出口、消防车通道被占用、堵塞、封闭，妨碍逃生和灭火救援的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ef8e53219b83_61 := inBand 500000 2000000
theorem rule_ef8e53219b83_61 (fen : Nat) :
    check_ef8e53219b83_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ef8e53219b83_61 499999, check_ef8e53219b83_61 500000, check_ef8e53219b83_61 2000000, check_ef8e53219b83_61 2000001) =
    (false, true, true, false) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第六十二条　违反本条例第二十一条第二款、第三款规定，相关单位未履行施工现场消防安全责任的，由县级以上地方人民政府确定的监督管理部门责令限期改正；逾期不改正的，责令停止施工，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ef8e53219b83_62 := inBand 500000 2000000
theorem rule_ef8e53219b83_62 (fen : Nat) :
    check_ef8e53219b83_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ef8e53219b83_62 499999, check_ef8e53219b83_62 500000, check_ef8e53219b83_62 2000000, check_ef8e53219b83_62 2000001) =
    (false, true, true, false) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第六十三条　违反本条例第二十三条第三款规定，公共消防设施的建设、维护管理单位没有为消防水源、消防车通道、消防车登高操作场地等设置醒目的消防安全标志、标线及投诉举报电话并保持完好的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ef8e53219b83_63 := inBand 500000 2000000
theorem rule_ef8e53219b83_63 (fen : Nat) :
    check_ef8e53219b83_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ef8e53219b83_63 499999, check_ef8e53219b83_63 500000, check_ef8e53219b83_63 2000000, check_ef8e53219b83_63 2000001) =
    (false, true, true, false) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第六十四条　违反本条例第二十五条第二款、第三十六条第一款规定，单位有下列行为之一的，由消防救援机构或者乡（镇）人民政府、街道办事处责令改正，处五千元以上二万元以下罚款：
（一）建筑物外墙装修装饰、建筑屋面使用和设置广告牌、防盗等设施，影响防火、逃生和灭火救援的；
（二）占用消防车登高操作场地，妨碍消防车登高操作的。
个人有前款行为之一的，处警告或者一百元以上五百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ef8e53219b83_64 := inBand 500000 2000000
theorem rule_ef8e53219b83_64 (fen : Nat) :
    check_ef8e53219b83_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ef8e53219b83_64 499999, check_ef8e53219b83_64 500000, check_ef8e53219b83_64 2000000, check_ef8e53219b83_64 2000001) =
    (false, true, true, false) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第六十五条　违反本条例第二十八条第二款规定，人员密集场所的使用、营业区域在使用或者营业期间进行电焊、气焊、气割等影响消防安全的施工、维修作业，由消防救援机构责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ef8e53219b83_65 := inBand 500000 2000000
theorem rule_ef8e53219b83_65 (fen : Nat) :
    check_ef8e53219b83_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ef8e53219b83_65 499999, check_ef8e53219b83_65 500000, check_ef8e53219b83_65 2000000, check_ef8e53219b83_65 2000001) =
    (false, true, true, false) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第六十六条　违反本条例第二十八条第三款、第三十九条规定，有下列行为之一的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款：
（一）特定歌舞娱乐场所在营业期间未按照国家标准设置警报装置的；
（二）单位未落实消防控制室值班制度的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ef8e53219b83_66 := inBand 100000 500000
theorem rule_ef8e53219b83_66 (fen : Nat) :
    check_ef8e53219b83_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ef8e53219b83_66 99999, check_ef8e53219b83_66 100000, check_ef8e53219b83_66 500000, check_ef8e53219b83_66 500001) =
    (false, true, true, false) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第六十七条　违反本条例第三十条第三款规定，在公共门厅、疏散通道、安全出口、楼梯间、地下汽车停车位停放电动自行车和电动摩托车，携带电动自行车和电动摩托车及其电池进入电梯轿厢，或者私拉电线和插座给电动自行车、电动摩托车和电动汽车充电的，由消防救援机构或者乡（镇）人民政府、街道办事处责令改正，拒不改正的，对经营性单位和个人处一千元以上五千元以下罚款，对非经营性单位和个人处一百元以上五百元以下罚款。
违反本条例第三十一条第一款规定，管理单位未制止电动自行车、电动摩托车和电动汽车在不符合消防安全规定要求的室内场所充电的，由消防救援机构责令管理单位改正，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ef8e53219b83_67 := inBand 100000 500000
theorem rule_ef8e53219b83_67 (fen : Nat) :
    check_ef8e53219b83_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ef8e53219b83_67 99999, check_ef8e53219b83_67 100000, check_ef8e53219b83_67 500000, check_ef8e53219b83_67 500001) =
    (false, true, true, false) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第七十三条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_ef8e53219b83_73 := reached 20230901
theorem rule_ef8e53219b83_73 (d : Nat) (h : check_ef8e53219b83_73 d) (later : Nat) (le : d ≤ later) :
    check_ef8e53219b83_73 later := reached_later h le
example : ¬ check_ef8e53219b83_73 20230831 ∧ check_ef8e53219b83_73 20230901 := by
  unfold check_ef8e53219b83_73 reached
  decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文
第十三条　从事渔港经营活动的，应当在渔港工程竣工验收合格后，向渔港所在地县级以上地方人民政府渔业行政主管部门申请，取得下列渔港经营许可:
（一）码头和其他渔港设施经营；
（二）渔获物和渔需物资装卸、驳运、仓储等经营。
取得渔港经营许可，应当有固定的经营场所，有与经营业务相适应的设施、作业设备、专业从业人员，并具备法律、法规规定的其他条件。
渔业行政主管部门应当在接到申请之日起三十日内予以办理，符合条件的，颁发渔港经营许可证书；不符合条件的，应当书面通知申请人并告知理由。渔港经营主体发生变更的，受让方应当重新申请取得渔港经营许可。
在本条例施行前已经验收的渔港内从事渔港经营活动的，应当在本条例实施后一年内依照本条第一款、第二款的规定取得渔港经营许可证书。
日数余量 · 「三十日内」
-/
def check_e15f6fdb746a_13 := remaining .day 30
theorem rule_e15f6fdb746a_13 (used : Nat) :
    (∃ r : Int, check_e15f6fdb746a_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e15f6fdb746a_13 .day 29, check_e15f6fdb746a_13 .day 30, check_e15f6fdb746a_13 .day 31, check_e15f6fdb746a_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文
第二十五条　有下列情形之一的，船舶所有人应当在三十日内向渔政渔港监督机构申请办理渔业船舶所有权注销登记:
（一）所有权转移的；
（二）灭失或者失踪满六个月的；
（三）报废或者拆解的。
逾期未申请办理渔业船舶所有权注销登记的，渔政渔港监督机构应当予以公告。公告三十日届满后，对其所有权登记予以注销。
渔业船舶国籍证书有效期届满、逾期一年未申请办理渔业船舶国籍登记的，渔政渔港监督机构应当予以公告。公告三十日届满，仍未申请办理国籍登记的，注销其国籍。
日数余量 · 「三十日内」
-/
def check_e15f6fdb746a_25 := remaining .day 30
theorem rule_e15f6fdb746a_25 (used : Nat) :
    (∃ r : Int, check_e15f6fdb746a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e15f6fdb746a_25 .day 29, check_e15f6fdb746a_25 .day 30, check_e15f6fdb746a_25 .day 31, check_e15f6fdb746a_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文
第三十八条　违反本条例第十七条第一款规定，在渔港内弃置废旧船舶，倾倒淤泥、垃圾或者其他废弃物的，责令限期清除，并予以警告；逾期不清除的，组织人员代为清除，所需费用由责任者承担，并处以五百元以上五千元以下的罚款。
违反本条例第十七条第二款规定，在渔港水域从事有碍交通安全的捕捞作业和养殖生产的，责令停止作业，并予以警告；拒不改正的，处以五百元以上一千元以下的罚款；造成损失的，应当承担赔偿责任。
违反本条例第十七条第三款规定，未经批准或者不按照批准文件的规定在渔港内明火作业的，责令改正，并予以警告；拒不改正的，处以一百元以上一千元以下的罚款；造成损失的，应当承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_e15f6fdb746a_38 := inBand 50000 500000
theorem rule_e15f6fdb746a_38 (fen : Nat) :
    check_e15f6fdb746a_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e15f6fdb746a_38 49999, check_e15f6fdb746a_38 50000, check_e15f6fdb746a_38 500000, check_e15f6fdb746a_38 500001) =
    (false, true, true, false) := by decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文
第四十二条　违反本条例第三十二条规定，渔业船舶超越核定的航区、抗风等级航行或者生产作业的，责令改正，并可对船长或者直接责任人处以二百元以上二千元以下的罚款；情节严重的，暂扣有关人员的职务船员证书，但暂扣时间最长不得超过六个月。
违反本条例第三十二条规定，作业人员进行临水作业不穿着救生衣的，责令改正，并可按照每人一百元对船舶经营者处以罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_e15f6fdb746a_42 := inBand 20000 200000
theorem rule_e15f6fdb746a_42 (fen : Nat) :
    check_e15f6fdb746a_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e15f6fdb746a_42 19999, check_e15f6fdb746a_42 20000, check_e15f6fdb746a_42 200000, check_e15f6fdb746a_42 200001) =
    (false, true, true, false) := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文
第四十三条　违反本条例第十六条第一款规定，未按批准的用途使用港口岸线的，由港口行政管理部门责令限期改正；逾期不改正的，由批准部门依法注销港口岸线使用许可，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5ab1fd097ab2_43 := inBand 1000000 5000000
theorem rule_5ab1fd097ab2_43 (fen : Nat) :
    check_5ab1fd097ab2_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5ab1fd097ab2_43 999999, check_5ab1fd097ab2_43 1000000, check_5ab1fd097ab2_43 5000000, check_5ab1fd097ab2_43 5000001) =
    (false, true, true, false) := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文
第四十四条　违反本条例第三十四条规定，未经批准超过核定的码头靠泊等级靠泊的，由港口行政管理部门责令港口经营人停止违法行为，并可处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_5ab1fd097ab2_44 := inBand 5000000 10000000
theorem rule_5ab1fd097ab2_44 (fen : Nat) :
    check_5ab1fd097ab2_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5ab1fd097ab2_44 4999999, check_5ab1fd097ab2_44 5000000, check_5ab1fd097ab2_44 10000000, check_5ab1fd097ab2_44 10000001) =
    (false, true, true, false) := by decide

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文
第三十六条　违反本条例规定，建设项目擅自占用省级重要湿地的，由县级以上地方人民政府林业等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上二千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
建设项目擅自占用一般湿地的，由县级人民政府林业等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米二百元以上一千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_34bc449f8e32_36 := inBand 50000 200000
theorem rule_34bc449f8e32_36 (fen : Nat) :
    check_34bc449f8e32_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_34bc449f8e32_36 49999, check_34bc449f8e32_36 50000, check_34bc449f8e32_36 200000, check_34bc449f8e32_36 200001) =
    (false, true, true, false) := by decide

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文
第三十七条　违反本条例第十八条第二款、第二十一条第一款规定，有下列行为之一的，由县级以上地方人民政府有关部门根据职责分工责令停止违法行为，限期修复，并按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）毁坏湿地监测设施的，按设施实际受损价值处一倍以上三倍以下罚款；
（二）擅自移动或者破坏湿地保护标志的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_34bc449f8e32_37 := inBand 50000 200000
theorem rule_34bc449f8e32_37 (fen : Nat) :
    check_34bc449f8e32_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_34bc449f8e32_37 49999, check_34bc449f8e32_37 50000, check_34bc449f8e32_37 200000, check_34bc449f8e32_37 200001) =
    (false, true, true, false) := by decide

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文
第三十八条　违反本条例第二十四条第四款规定，擅自采伐、采挖、移植红树林的，由县级以上地方人民政府林业主管部门没收违法所得，责令补种被采伐、采挖、移植株数一倍以上三倍以下的红树林树木；无法确定采伐、采挖、移植株数的，按照相同区域同类树种生长密度计算株数；造成损失的，依法承担赔偿责任。
违反本条例第二十四条第四款规定，过度采摘红树林种子的，由县级以上地方人民政府林业主管部门处五百元以上二千元以下罚款；造成严重后果的，处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_34bc449f8e32_38 := inBand 50000 200000
theorem rule_34bc449f8e32_38 (fen : Nat) :
    check_34bc449f8e32_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_34bc449f8e32_38 49999, check_34bc449f8e32_38 50000, check_34bc449f8e32_38 200000, check_34bc449f8e32_38 200001) =
    (false, true, true, false) := by decide

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文
第四十一条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_34bc449f8e32_41 := reached 20230101
theorem rule_34bc449f8e32_41 (d : Nat) (h : check_34bc449f8e32_41 d) (later : Nat) (le : d ≤ later) :
    check_34bc449f8e32_41 later := reached_later h le
example : ¬ check_34bc449f8e32_41 20221231 ∧ check_34bc449f8e32_41 20230101 := by
  unfold check_34bc449f8e32_41 reached
  decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第十五条　燃气设施建设工程竣工后，建设单位应当按照国家和本省有关规定组织竣工验收，并自竣工验收合格之日起十五日内将竣工验收情况报送项目所在地人民政府燃气管理部门备案；未经验收或者验收不合格的，不得交付使用。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_1289ae3a3fe4_15 := remaining .day 15
theorem rule_1289ae3a3fe4_15 (used : Nat) :
    (∃ r : Int, check_1289ae3a3fe4_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1289ae3a3fe4_15 .day 14, check_1289ae3a3fe4_15 .day 15, check_1289ae3a3fe4_15 .day 16, check_1289ae3a3fe4_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第三十五条　燃气用户有权向燃气经营者查询燃气使用、缴费以及服务情况。对涉及服务标准或者缴费问题的，可以向县级以上地方人民政府燃气管理部门投诉；对涉及价格收费问题的，可以依法向县级以上地方人民政府市场监督管理部门或者消费者权益保护委员会投诉。有关部门或者组织应当公布投诉电话，并在接到投诉之日起七个工作日内予以处理和答复。
工作日数余量 · 「七个工作日内」
-/
def check_1289ae3a3fe4_35 := remaining .workday 7
theorem rule_1289ae3a3fe4_35 (used : Nat) :
    (∃ r : Int, check_1289ae3a3fe4_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1289ae3a3fe4_35 .workday 6, check_1289ae3a3fe4_35 .workday 7, check_1289ae3a3fe4_35 .workday 8, check_1289ae3a3fe4_35 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第三十六条　燃气用户及其他单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量表；
（五）在不具备安全条件的场所使用、储存燃气；
（六）改变燃气用途或者转供燃气；
（七）加热、摔砸、倒卧、曝晒燃气气瓶，倾倒燃气残液；
（八）无正当理由拒绝燃气经营者对燃气设施进行巡查、检测、维修、维护和入户安全检查；
（九）改换燃气气瓶检验标志、漆色或者用燃气气瓶相互转充；
（十）盗用燃气；
（十一）在同一房间内使用两种及以上类别的气源；
（十二）法律、法规规定的其他情形。
禁止行为 · 「燃气用户及其他单位和个人不得有下列行为：」
-/
def check_1289ae3a3fe4_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_1289ae3a3fe4_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_1289ae3a3fe4_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_1289ae3a3fe4_36, and_assoc]
example : (check_1289ae3a3fe4_36 false false false false false false false false false false false false, check_1289ae3a3fe4_36 false false false false false false false false false false false true, check_1289ae3a3fe4_36 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第四十条　管道燃气经营者应当定期组织对燃气计量表进行检定和更换。
管道燃气用户对燃气计量表准确度有异议的，可以向管道燃气经营者提出检定要求，管道燃气经营者应当在接到检定要求之日起十日内，配合用户并共同委托法定的计量检定机构检定。用户也可以向县级以上地方人民政府市场监督管理部门申请调解。
经检定的燃气计量表，误差在国家规定允差范围内的，由用户承担检定费用；误差超过国家规定允差范围的，由管道燃气经营者支付检定费用，无偿更换合格燃气计量表，退还因误差向用户多收取的费用，并赔偿相应损失。
燃气计量表检定期间，应当保障用户正常用气。
日数余量 · 「十日内」
-/
def check_1289ae3a3fe4_40 := remaining .day 10
theorem rule_1289ae3a3fe4_40 (used : Nat) :
    (∃ r : Int, check_1289ae3a3fe4_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1289ae3a3fe4_40 .day 9, check_1289ae3a3fe4_40 .day 10, check_1289ae3a3fe4_40 .day 11, check_1289ae3a3fe4_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第四十五条　燃气经营者应当定期对用户的用气场所、燃气设施、燃气燃烧器具及配件进行安全检查，建立检查记录。非居民用户每半年至少一次，居民用户每年至少一次。
因用户原因连续两年未能实施安全检查的，燃气经营者应当通知用户，用户应当在收到通知后的十五日内与燃气经营者约定安全检查时间。因用户原因逾期仍未实施安全检查的，燃气经营者按照供用气合同的约定处理。
日数余量 · 「十五日内」
-/
def check_1289ae3a3fe4_45 := remaining .day 15
theorem rule_1289ae3a3fe4_45 (used : Nat) :
    (∃ r : Int, check_1289ae3a3fe4_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1289ae3a3fe4_45 .day 14, check_1289ae3a3fe4_45 .day 15, check_1289ae3a3fe4_45 .day 16, check_1289ae3a3fe4_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第五十七条　违反本条例第十六条第一款规定，未配套建设建筑区划红线范围内的管道燃气设施的，由县级以上地方人民政府燃气管理部门责令建设单位限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_1289ae3a3fe4_57 := inBand 5000000 20000000
theorem rule_1289ae3a3fe4_57 (fen : Nat) :
    check_1289ae3a3fe4_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_1289ae3a3fe4_57 4999999, check_1289ae3a3fe4_57 5000000, check_1289ae3a3fe4_57 20000000, check_1289ae3a3fe4_57 20000001) =
    (false, true, true, false) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第五十八条　违反本条例第三十三条规定，燃气经营者有下列行为之一的，由县级以上地方人民政府燃气管理部门责令限期改正，并处二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）向不具备安全条件的场所供应燃气的；
（二）向餐饮用气场所提供气液两相气瓶的；
（三）直接用燃气槽车充装燃气气瓶的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_1289ae3a3fe4_58 := inBand 2000000 10000000
theorem rule_1289ae3a3fe4_58 (fen : Nat) :
    check_1289ae3a3fe4_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1289ae3a3fe4_58 1999999, check_1289ae3a3fe4_58 2000000, check_1289ae3a3fe4_58 10000000, check_1289ae3a3fe4_58 10000001) =
    (false, true, true, false) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第五十九条　违反本条例第三十六条规定，燃气用户及其他单位和个人有下列行为之一的，由县级以上地方人民政府燃气管理部门责令限期改正；逾期不改正的，对单位处三万元以上十万元以下罚款，对个人处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）加热、摔砸、倒卧、曝晒燃气气瓶，倾倒燃气残液的；
（二）改换燃气气瓶检验标志、漆色或者用燃气气瓶相互转充的；
（三）在同一房间内使用两种及以上类别的气源的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_1289ae3a3fe4_59 := inBand 3000000 10000000
theorem rule_1289ae3a3fe4_59 (fen : Nat) :
    check_1289ae3a3fe4_59 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1289ae3a3fe4_59 2999999, check_1289ae3a3fe4_59 3000000, check_1289ae3a3fe4_59 10000000, check_1289ae3a3fe4_59 10000001) =
    (false, true, true, false) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第六十条　违反本条例第四十七条规定，燃气经营者未定期对建筑区划内业主专有部分以外的燃气设施进行检查的，由县级以上地方人民政府燃气管理部门或者其他有关部门依法责令限期改正，并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1289ae3a3fe4_60 := inBand 1000000 5000000
theorem rule_1289ae3a3fe4_60 (fen : Nat) :
    check_1289ae3a3fe4_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1289ae3a3fe4_60 999999, check_1289ae3a3fe4_60 1000000, check_1289ae3a3fe4_60 5000000, check_1289ae3a3fe4_60 5000001) =
    (false, true, true, false) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第六十三条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_1289ae3a3fe4_63 := reached 20251101
theorem rule_1289ae3a3fe4_63 (d : Nat) (h : check_1289ae3a3fe4_63 d) (later : Nat) (le : d ≤ later) :
    check_1289ae3a3fe4_63 later := reached_later h le
example : ¬ check_1289ae3a3fe4_63 20251031 ∧ check_1289ae3a3fe4_63 20251101 := by
  unfold check_1289ae3a3fe4_63 reached
  decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第九条　业主大会由物业服务区域内全体业主组成，一个物业服务区域成立一个业主大会。
一个物业服务区域内，出售并交付使用的物业建筑面积达到百分之五十以上，或者首套物业出售并交付满两年的，建设单位应当向所在地的乡（镇）人民政府或者街道办事处申请筹备召开业主大会首次会议。十个以上业主或者实施前期物业服务的物业服务企业，也可以向所在地的乡（镇）人民政府或者街道办事处提出书面申请筹备召开业主大会首次会议。乡（镇）人民政府或者街道办事处应当自收到筹备业主大会首次会议申请之日起三十日内，会同当地村（居）民委员会组织成立业主大会首次会议筹备组。
日数余量 · 「自收到筹备业主大会首次会议申请之日起三十日内」
-/
def check_52156570acf2_9 := remaining .day 30
theorem rule_52156570acf2_9 (used : Nat) :
    (∃ r : Int, check_52156570acf2_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52156570acf2_9 .day 29, check_52156570acf2_9 .day 30, check_52156570acf2_9 .day 31, check_52156570acf2_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第十条　业主大会首次会议筹备组由业主和建设单位、乡（镇）人民政府或者街道办事处、村（居）民委员会等单位代表五人以上的单数组成。筹备组召集人由乡（镇）人民政府或者街道办事处代表担任。筹备组中的业主代表由筹备组召集人确定，业主代表人数不低于筹备组总人数的百分之五十。
建设单位已不存在或者经乡（镇）人民政府、街道办事处书面通知后未在通知期限内委托代表参加筹备组的，建设单位可以不作为筹备组成员。
筹备组应当自成立之日起七日内，将成员名单以书面形式在物业服务区域内醒目位置公示，公示日期应当不少于七日，并可以通过移动通信等电子信息方式告知全体业主。业主对筹备组成员有异议的，由乡（镇）人民政府或者街道办事处协调解决。
日数余量 · 「自成立之日起七日内」
-/
def check_52156570acf2_10 := remaining .day 7
theorem rule_52156570acf2_10 (used : Nat) :
    (∃ r : Int, check_52156570acf2_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_52156570acf2_10 .day 6, check_52156570acf2_10 .day 7, check_52156570acf2_10 .day 8, check_52156570acf2_10 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第十一条　筹备组可以向建设单位或者物业服务企业要求提供物业服务区域核定证明、房屋及建筑物面积清册、业主名册等筹备工作所需资料。建设单位或者物业服务企业应当自接到通知之日起十五日内向筹备组提供资料。建设单位或者物业服务企业未能提供的，由筹备组书面申请，经乡（镇）人民政府或者街道办事处确认，可以向不动产登记机构或者城建档案管理机构等单位查阅、复制。
筹备组应当在所在地的乡（镇）人民政府或者街道办事处及村（居）民委员会指导下做好以下筹备工作：
（一）确定业主大会首次会议召开的时间、地点和议程；
（二）草拟业主大会议事规则、管理规约和业主委员会章程；
（三）确认业主身份和核计业主在业主大会首次会议上的票数及表决规则；
（四）确定业主委员会委员候选人产生办法；
（五）组织产生首届业主委员会委员候选人名单；
（六）做好召开业主大会首次会议的其他准备工作。
前款规定内容应当在业主大会首次会议召开十五日前在物业服务区域内醒目位置公告，并可以通过移动通信等电子信息方式告知全体业主。业主对公告内容有异议的，筹备组应当记录并作出书面答复。
日数余量 · 「自接到通知之日起十五日内」
-/
def check_52156570acf2_11 := remaining .day 15
theorem rule_52156570acf2_11 (used : Nat) :
    (∃ r : Int, check_52156570acf2_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_52156570acf2_11 .day 14, check_52156570acf2_11 .day 15, check_52156570acf2_11 .day 16, check_52156570acf2_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第十三条　筹备组应当自组成之日起六十日内，召开业主大会首次会议。业主大会首次会议应当制定业主大会议事规则、管理规约和业主委员会章程，并选举产生业主委员会。
业主大会可以从业主中选举产生三至五人的业主监事会，根据业主大会的授权和管理规约的规定，行使对业主委员会的监督权。业主监事会有权对业主委员会工作情况进行核查，发现存在问题的，有权要求业主委员会纠正。监事会每届任期与业主委员会任期相同。
日数余量 · 「自组成之日起六十日内」
-/
def check_52156570acf2_13 := remaining .day 60
theorem rule_52156570acf2_13 (used : Nat) :
    (∃ r : Int, check_52156570acf2_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_52156570acf2_13 .day 59, check_52156570acf2_13 .day 60, check_52156570acf2_13 .day 61, check_52156570acf2_13 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第二十条　业主委员会由委员五人以上的单数组成，具体人数由筹备组按该物业服务区域内总户数的一定比例确定。
业主大会可以根据物业服务区域规模、业主户数等因素，选举业主委员会候补委员。候补委员人数按照委员人数的百分之四十设置。候补委员可以列席业主委员会会议，不具有表决权。在个别业主委员会委员资格终止时，经业主委员会决定，从候补委员中按照得票多少依次递补，并在本物业服务区域内醒目位置予以公告。
业主委员会应当自选举产生之日起三日内召开首次会议，在业主委员会委员中推选主任一人，副主任若干人。推选结果应当在物业服务区域内醒目位置公告，并可以通过移动通信等电子信息方式告知全体业主。业主委员会以其选举产生之日为成立日期，每届任期三至五年。
日数余量 · 「自选举产生之日起三日内」
-/
def check_52156570acf2_20 := remaining .day 3
theorem rule_52156570acf2_20 (used : Nat) :
    (∃ r : Int, check_52156570acf2_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_52156570acf2_20 .day 2, check_52156570acf2_20 .day 3, check_52156570acf2_20 .day 4, check_52156570acf2_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第二十三条　业主委员会可以要求建设单位或者物业服务企业提供下列资料：
（一）物业服务区域核定证明；
（二）房屋及建筑物面积清册；
（三）业主名册；
（四）竣工总平面图、单体建筑、结构、设备竣工图和配套设施、地下管网工程竣工图等竣工验收资料；
（五）交付使用的共用设施设备的相关资料；
（六）物业服务企业办公用房、门卫房等配置证明；
（七）业主委员会办公用房配置证明；
（八）属全体业主共有的不动产清单；
（九）消防、电梯、监控、管网等共用设施设备维修和更新、改造后的相关资料；
（十）物业管理所需的其他资料。
建设单位或者物业服务企业应当自接到通知之日起三十日内向业主委员会提供资料。建设单位或者物业服务企业已经根据本条例十一条规定提交业主大会首次会议筹备组的资料，由业主大会首次会议筹备组负责提供。
业主委员会应当建立健全物业管理档案资料，物业管理档案资料可以委托档案保管机构保管。
日数余量 · 「自接到通知之日起三十日内」
-/
def check_52156570acf2_23 := remaining .day 30
theorem rule_52156570acf2_23 (used : Nat) :
    (∃ r : Int, check_52156570acf2_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52156570acf2_23 .day 29, check_52156570acf2_23 .day 30, check_52156570acf2_23 .day 31, check_52156570acf2_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第二十四条　业主委员会应当自选举产生之日起三十日内，向所在地县（市、区）人民政府物业管理主管部门和乡（镇）人民政府或者街道办事处备案，并提交下列资料：
（一）业主大会会议记录和会议决定；
（二）业主大会议事规则；
（三）管理规约；
（四）业主委员会章程；
（五）业主委员会委员基本情况。
业主委员会应当依法刻制、使用和管理印章。
业主大会议事规则、管理规约、业主委员会章程、业主委员会委员发生变更的，业主委员会应当自变更之日起十五日内将变更内容进行备案。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_52156570acf2_24 := remaining .day 30
theorem rule_52156570acf2_24 (used : Nat) :
    (∃ r : Int, check_52156570acf2_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52156570acf2_24 .day 29, check_52156570acf2_24 .day 30, check_52156570acf2_24 .day 31, check_52156570acf2_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第二十六条　业主委员会会议每季度至少召开一次，由业主委员会主任召集。经三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，应当召开业主委员会会议。
业主委员会会议应当有过半数委员出席，作出决定应当经全体委员人数过半数以上同意。
业主委员会的决定应当在作出之日起三日内在物业服务区域内醒目位置公告，公告日期应当不少于十五日，并可以通过移动通信等电子信息方式告知全体业主。
日数余量 · 「三日内」
-/
def check_52156570acf2_26 := remaining .day 3
theorem rule_52156570acf2_26 (used : Nat) :
    (∃ r : Int, check_52156570acf2_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_52156570acf2_26 .day 2, check_52156570acf2_26 .day 3, check_52156570acf2_26 .day 4, check_52156570acf2_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第二十七条　业主委员会任期届满三个月前，应当召开业主大会进行换届选举。
业主委员会在规定时间内不组织换届选举的，物业所在地的乡（镇）人民政府或者街道办事处应当责令其限期组织换届选举；逾期仍不组织的，由物业所在地的乡（镇）人民政府或者街道办事处在村（居）民委员会的协助下，组织换届选举工作。
业主委员会不能正常开展工作的，在所在地物业管理主管部门指导下，由乡（镇）人民政府或者街道办事处组织，村（居）民委员会协助，召开业主大会临时会议，对业主委员会进行改选、换届，选举产生新的业主委员会。
原业主委员会应当在新一届业主委员会成立后十日内将其保管的有关财务账簿凭证、档案等文件资料、印章及其他属于全体业主所有的财物移交新一届业主委员会，并做好交接工作。逾期不移交的，新一届业主委员会可以请求乡（镇）人民政府或者街道办事处督促移交。
日数余量 · 「十日内」
-/
def check_52156570acf2_27 := remaining .day 10
theorem rule_52156570acf2_27 (used : Nat) :
    (∃ r : Int, check_52156570acf2_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_52156570acf2_27 .day 9, check_52156570acf2_27 .day 10, check_52156570acf2_27 .day 11, check_52156570acf2_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第三十条　业主委员会委员不得在本区域内物业服务企业中任职或者兼职。有下列情形之一的，其委员资格自行终止：
（一）任期届满的；
（二）因物业转让、灭失等原因不再是业主的；
（三）因疾病等原因丧失民事行为能力的；
（四）被判处剥夺人身自由刑罚的；
（五）以书面形式向业主大会或者业主委员会提出辞职并获批准的；
（六）无正当理由连续三次不参加业主委员会会议的。
任一情形 · 「有下列情形之一的，其委员资格自行终止：」
-/
def check_52156570acf2_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_52156570acf2_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_52156570acf2_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_52156570acf2_30, and_assoc]
example : (check_52156570acf2_30 false false false false false false, check_52156570acf2_30 false false false false false true, check_52156570acf2_30 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第三十三条　新建物业出售前，建设单位应当按照国家和本省的有关规定选聘物业服务企业，签订前期物业服务合同，新建物业交付使用后，实施前期物业服务。
前期物业服务合同、临时管理规约、物业使用说明书以及共用配套设施设备平面图作为商品房预售合同的附件，由建设单位、购房人在签订商品房预售合同时一并签订。物业服务企业应当在签订前期物业服务合同之日起三十日内，将前期物业服务合同报所在地县（市、区）人民政府物业管理主管部门备案。
日数余量 · 「三十日内」
-/
def check_52156570acf2_33 := remaining .day 30
theorem rule_52156570acf2_33 (used : Nat) :
    (∃ r : Int, check_52156570acf2_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52156570acf2_33 .day 29, check_52156570acf2_33 .day 30, check_52156570acf2_33 .day 31, check_52156570acf2_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第三十四条　前期物业服务合同期限未满，但业主委员会或者业主与新物业服务企业签订的物业服务合同生效的，前期物业服务合同终止。
前期物业服务合同期满后，业主没有依法作出续聘或者另聘物业服务企业决定的，物业服务企业继续提供物业服务的，前期物业服务合同继续有效，但是服务期限为不定期。
前期物业服务合同终止后，业主决定重新选聘物业服务企业、确定物业服务收费标准的，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，由业主委员会代表全体业主与选定的物业服务企业，参照当年物业服务市场价格行情签订物业服务合同。
物业服务企业应当自签订物业服务合同之日起三十日内，将物业服务合同报所在地县（市、区）人民政府物业管理主管部门备案。
日数余量 · 「自签订物业服务合同之日起三十日内」
-/
def check_52156570acf2_34 := remaining .day 30
theorem rule_52156570acf2_34 (used : Nat) :
    (∃ r : Int, check_52156570acf2_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52156570acf2_34 .day 29, check_52156570acf2_34 .day 30, check_52156570acf2_34 .day 31, check_52156570acf2_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第三十九条　业主依照法定程序共同决定解聘物业服务企业的，可以解除物业服务合同；决定解聘的，应当提前六十日书面通知物业服务企业，但是合同对通知期限另有约定的除外。依照本款规定解除合同造成物业服务企业损失的，除不可归责于业主的事由外，业主应当赔偿损失。
存在合同约定解除事由，物业服务企业要求提前解除物业服务合同的，应当提前六十日书面告知，但是合同对通知期限另有约定的除外。
业主委员会接到物业服务企业提前解除物业服务合同的通知后，应当在三十日内召开业主大会，决定选聘新的物业服务企业。
日数余量 · 「三十日内」
-/
def check_52156570acf2_39 := remaining .day 30
theorem rule_52156570acf2_39 (used : Nat) :
    (∃ r : Int, check_52156570acf2_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52156570acf2_39 .day 29, check_52156570acf2_39 .day 30, check_52156570acf2_39 .day 31, check_52156570acf2_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第四十条　物业服务合同终止的，原物业服务企业应当在约定期限或者自合同终止之日起三十日内退出该物业服务区域，并向业主委员会、决定自行管理的业主或者其指定的人移交物业服务用房、相关设施、预收或者拖欠的物业服务费及其账目以及其他物业管理所需相关资料，配合做好交接工作，并如实告知物业的使用和管理状况。
原物业服务企业违反前款规定的，不得请求业主支付物业服务合同终止后的物业服务费，造成业主损失的，应当赔偿损失。
日数余量 · 「自合同终止之日起三十日内」
-/
def check_52156570acf2_40 := remaining .day 30
theorem rule_52156570acf2_40 (used : Nat) :
    (∃ r : Int, check_52156570acf2_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52156570acf2_40 .day 29, check_52156570acf2_40 .day 30, check_52156570acf2_40 .day 31, check_52156570acf2_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第四十三条　新建物业交付使用前，物业服务企业和建设单位应当按照国家有关规定和前期物业服务合同约定，共同对物业共用部位、共用设施设备进行承接查验。
建设单位应当组织村（居）民委员会、业主代表、物业管理行业协会或者专业机构参与承接查验，进行见证和监督，承接查验记录须经参与承接查验各方代表签字确认，并允许业主查阅。承接查验相关费用由建设单位承担。
承接查验结果经各方代表签字确认后，建设单位与物业服务企业应当签订物业承接查验协议。物业承接查验协议应当对承接查验的基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出约定。所在地县（市、区）人民政府物业管理主管部门应当督促建设单位及时整改遗留问题，建设单位应当及时解决并组织复验。
物业承接查验发现的问题，建设单位未整改落实的，新建物业不得移交给物业服务企业。物业服务企业应当自物业交接后三十日内，向物业所在地县（市、区）人民政府物业管理主管部门办理备案手续。
日数余量 · 「三十日内」
-/
def check_52156570acf2_43 := remaining .day 30
theorem rule_52156570acf2_43 (used : Nat) :
    (∃ r : Int, check_52156570acf2_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52156570acf2_43 .day 29, check_52156570acf2_43 .day 30, check_52156570acf2_43 .day 31, check_52156570acf2_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第四十七条　物业服务企业应当在物业服务区域内醒目位置公示服务内容、服务事项、服务标准、收费项目、计费方式、收费标准、公共部位经营收益情况、公共水电分摊情况、电梯维修保养检验费用等有关事项，并可以通过移动通信等电子信息方式告知全体业主，接受业主监督。
物业服务收费实行酬金制的，物业服务企业应当每年向业主大会或者全体业主公布物业服务资金年度预决算，每季度公布物业服务资金的收支情况。业主或者业主委员会提出异议的，物业服务企业应当自收到书面异议之日起七日内作出书面答复。
日数余量 · 「自收到书面异议之日起七日内」
-/
def check_52156570acf2_47 := remaining .day 7
theorem rule_52156570acf2_47 (used : Nat) :
    (∃ r : Int, check_52156570acf2_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_52156570acf2_47 .day 6, check_52156570acf2_47 .day 7, check_52156570acf2_47 .day 8, check_52156570acf2_47 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第五十四条　物业承租人或者买受人应当在合同签订后十日内，将本人相关资料（包括联系方式、身份证复印件、租赁合同复印件等）、出租期限、居住权及物业服务费的交纳等约定事项告知业主委员会和物业服务企业。
物业服务企业应当督促房屋出租人及时采集并依法报送承租房屋的流动人口信息。
日数余量 · 「十日内」
-/
def check_52156570acf2_54 := remaining .day 10
theorem rule_52156570acf2_54 (used : Nat) :
    (∃ r : Int, check_52156570acf2_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_52156570acf2_54 .day 9, check_52156570acf2_54 .day 10, check_52156570acf2_54 .day 11, check_52156570acf2_54 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第五十八条　使用专项维修资金应当具备下列条件：
（一）物业共用部位、共用设施设备保修期已满或者保修期未满但保修责任主体不存在；
（二）维修项目符合专项维修资金使用范围；
（三）法律、法规或者业主大会规定的其他条件。
全部条件 · 「使用专项维修资金应当具备下列条件：」
-/
def check_52156570acf2_58 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_52156570acf2_58 (x1 x2 x3 : Bool) :
    check_52156570acf2_58 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_52156570acf2_58, and_assoc]
example : (check_52156570acf2_58 true true true, check_52156570acf2_58 true true false, check_52156570acf2_58 false true true) =
    (true, false, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第六十一条　在紧急情况下使用专项维修资金，物业服务企业已垫付的物业共用部位、共用设施设备维修、更新、改造费用，从专项维修资金列支。
物业服务企业、业主委员会、临时物业管理委员会、业主自行管理机构可以向本条例第五十六条第二款规定的专项维修资金代管单位申请拨付审核。代管单位自收到申请之日起五个工作日内完成审核；经审核符合拨付要求的，代管单位应当及时向专项维修资金专户管理银行发出划转专项维修资金的通知；代管单位逾期不审核的，视为同意。
业主大会可以在管理规约中规定，在专项维修资金中抽取一定比例设立紧急情况小额专项维修资金专户。具体抽取比例以及紧急情况小额专项维修资金的使用条件和程序，由省人民政府物业管理主管部门规定。
物业服务企业应当将紧急情况下专项维修资金申请、使用情况，在物业服务区域内醒目位置公告，并可以通过移动通信等电子信息方式告知全体业主。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_52156570acf2_61 := remaining .workday 5
theorem rule_52156570acf2_61 (used : Nat) :
    (∃ r : Int, check_52156570acf2_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_52156570acf2_61 .workday 4, check_52156570acf2_61 .workday 5, check_52156570acf2_61 .workday 6, check_52156570acf2_61 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第七十四条　建立以乡（镇）人民政府或者街道办事处、村（居）民委员会为主的物业服务纠纷便捷处理机制。
乡（镇）人民政府或者街道办事处、村（居）民委员会应当建立物业管理投诉受理制度，对物业管理活动中的投诉，及时进行调查处理。乡（镇）人民政府或者街道办事处应当配备负责纠纷调查处理的专（兼）职工作人员；基层人民调解委员会应当成立物业纠纷调解工作室，聘请相关领域专业人员，专门调解物业服务纠纷。
物业服务企业与业主发生物业服务争议的，当事人双方可以协商解决，也可以向基层人民调解委员会或者乡（镇）人民政府、街道办事处申请调解。有关机构接到申请后，应当在五个工作日内征求另一方当事人意见，对方无异议的，应当当即进行调解。达成调解协议的，双方应当签订调解协议书，申请人民法院确认调解协议效力的，人民法院应当予以确认；未达成调解协议的，也可以依法向人民法院提起诉讼。
物业管理主管部门应当建立健全物业纠纷行政调解与人民调解、司法调解的衔接机制，加强物业纠纷行政调解队伍建设，保障所需工作经费。
工作日数余量 · 「五个工作日内」
-/
def check_52156570acf2_74 := remaining .workday 5
theorem rule_52156570acf2_74 (used : Nat) :
    (∃ r : Int, check_52156570acf2_74 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_52156570acf2_74 .workday 4, check_52156570acf2_74 .workday 5, check_52156570acf2_74 .workday 6, check_52156570acf2_74 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第七十六条　违反本条例第十一条第一款、第二十三条规定，建设单位或者物业服务企业未按要求提供或者移交物业服务区域核定证明、房屋及建筑物面积清册、业主名册等筹建工作所需资料的，由县级以上地方人民政府物业管理主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_52156570acf2_76 := inBand 1000000 3000000
theorem rule_52156570acf2_76 (fen : Nat) :
    check_52156570acf2_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_52156570acf2_76 999999, check_52156570acf2_76 1000000, check_52156570acf2_76 3000000, check_52156570acf2_76 3000001) =
    (false, true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第七十七条　违反本条例第二十二条规定，业主委员会未按照业主大会议事规则、管理规约、业主委员会章程履行工作职责，由县级以上地方人民政府物业管理主管部门责令限期改正，有违法所得的，没收违法所得，并对直接负责的主管人员和其他直接责任人员处三千元以上一万元以下罚款，侵犯业主合法权益的，处一万元以上三万元以下罚款，情节严重构成犯罪的依法追究刑事责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_52156570acf2_77 := inBand 300000 1000000
theorem rule_52156570acf2_77 (fen : Nat) :
    check_52156570acf2_77 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_52156570acf2_77 299999, check_52156570acf2_77 300000, check_52156570acf2_77 1000000, check_52156570acf2_77 1000001) =
    (false, true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第七十八条　违反本条例第二十七条第四款、第二十九条第二款、第三十二条规定，未按期移交有关文件资料、印章及其他财物，或者未按规定公示资产清查结果的，由县级以上地方人民政府物业管理主管部门责令限期改正；逾期不改正的，对原业主委员会相关责任人或者终止资格的原业主委员会委员处三千元以上一万元以下罚款，造成财物损坏或者灭失的由相关责任人依法承担相应的赔偿责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_52156570acf2_78 := inBand 300000 1000000
theorem rule_52156570acf2_78 (fen : Nat) :
    check_52156570acf2_78 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_52156570acf2_78 299999, check_52156570acf2_78 300000, check_52156570acf2_78 1000000, check_52156570acf2_78 1000001) =
    (false, true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第七十九条　违反本条例第三十三条、第三十四条规定，物业服务企业未按规定备案的，由县级以上地方人民政府物业管理主管部门责令限期备案，逾期不备案的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_52156570acf2_79 := inBand 1000000 5000000
theorem rule_52156570acf2_79 (fen : Nat) :
    check_52156570acf2_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_52156570acf2_79 999999, check_52156570acf2_79 1000000, check_52156570acf2_79 5000000, check_52156570acf2_79 5000001) =
    (false, true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第八十条　违反本条例第四十条规定，物业服务合同终止，原物业服务企业拒不移交有关资料的，由县级以上地方人民政府物业管理主管部门责令限期改正；逾期不改正的，对物业服务企业予以通报，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_52156570acf2_80 := inBand 1000000 3000000
theorem rule_52156570acf2_80 (fen : Nat) :
    check_52156570acf2_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_52156570acf2_80 999999, check_52156570acf2_80 1000000, check_52156570acf2_80 3000000, check_52156570acf2_80 3000001) =
    (false, true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第八十一条　违反本条例第四十三条、第四十四条规定，建设单位、物业服务企业未按照规定履行承接查验义务的，由县级以上地方人民政府物业管理主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_52156570acf2_81 := inBand 3000000 10000000
theorem rule_52156570acf2_81 (fen : Nat) :
    check_52156570acf2_81 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_52156570acf2_81 2999999, check_52156570acf2_81 3000000, check_52156570acf2_81 10000000, check_52156570acf2_81 10000001) =
    (false, true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第八十二条　违反本条例第四十七条、第四十九条第四款、第六十三条第四款规定，物业服务企业未按照规定进行公布、公示的，由县级以上地方人民政府物业管理主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_52156570acf2_82 := inBand 1000000 3000000
theorem rule_52156570acf2_82 (fen : Nat) :
    check_52156570acf2_82 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_52156570acf2_82 999999, check_52156570acf2_82 1000000, check_52156570acf2_82 3000000, check_52156570acf2_82 3000001) =
    (false, true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第八十三条　违反本条例第四十二条第二款、第五十二条规定，物业服务企业未按照法律、法规规定和物业服务合同的约定做好安全防范工作，对业主或者物业使用人的违法行为未予以劝阻、制止或者未在规定时间内报告有关行政管理部门，导致业主人身、财产安全受到损害的，应当依法承担相应的法律责任。
原物业服务企业拒不退出该物业服务区域的，由县级以上地方人民政府物业管理主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款，并予以通报，两年内不得承接新的物业服务项目。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_52156570acf2_83 := inBand 5000000 20000000
theorem rule_52156570acf2_83 (fen : Nat) :
    check_52156570acf2_83 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_52156570acf2_83 4999999, check_52156570acf2_83 5000000, check_52156570acf2_83 20000000, check_52156570acf2_83 20000001) =
    (false, true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第八十四条　违反本条例第五十条第一款规定，有下列行为之一的，由县级以上地方人民政府物业管理主管部门责令限期改正；逾期不改正的，按下列规定处以罚款；造成损失的，责任人应当依法予以赔偿：
侵占物业服务区域内的公共场地、共用部位、共用设施设备的，对个人处一千元以上五千元以下罚款，对单位处五万元以上十万元以下罚款；
损坏物业服务区域内的公共场地、共用部位、共用设施设备的，对个人处二千元以上一万元以下罚款，对单位处五万元以上二十万元以下罚款。
违反本条例第五十条第二款规定，业主、物业使用人饲养犬只干扰他人正常生活，破坏环境卫生和公共设施，或者携犬出户时未束犬链牵引、未为大型犬配戴嘴套的，依照《中华人民共和国治安管理处罚法》等法律、法规的规定予以处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_52156570acf2_84 := inBand 100000 500000
theorem rule_52156570acf2_84 (fen : Nat) :
    check_52156570acf2_84 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_52156570acf2_84 99999, check_52156570acf2_84 100000, check_52156570acf2_84 500000, check_52156570acf2_84 500001) =
    (false, true, true, false) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第十条　申请设立牲畜定点屠宰厂（场）的申请人向所在地县级人民政府农业农村主管部门提交选址需求，所在地县级人民政府农业农村主管部门应当根据国家有关规定确认项目选址是否符合省牲畜屠宰行业发展规划要求，并于三十个工作日内回复申请人。
工作日数余量 · 「三十个工作日内」
-/
def check_f61940fa982d_10 := remaining .workday 30
theorem rule_f61940fa982d_10 (used : Nat) :
    (∃ r : Int, check_f61940fa982d_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_f61940fa982d_10 .workday 29, check_f61940fa982d_10 .workday 30, check_f61940fa982d_10 .workday 31, check_f61940fa982d_10 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第十一条　牲畜定点屠宰厂（场）建设竣工后，申请人向所在地设区的市人民政府农业农村主管部门提交设立申请材料。
设区的市人民政府农业农村主管部门收到申请材料后，材料不全的，应当一次性告知申请人所需材料；申请材料齐全的，应当会同生态环境主管部门以及其他有关部门进行审查，并于二十个工作日内将申请材料和审查情况报送本级人民政府。
设区的市人民政府根据审查情况和省人民政府农业农村主管部门的意见，作出是否准予设立牲畜定点屠宰厂（场）的决定。准予设立的，颁发牲畜定点屠宰证书和牲畜定点屠宰标志牌；不准予设立的，书面告知申请人并说明理由。
设区的市人民政府应当将其确定的牲畜定点屠宰厂（场）名单及时向社会公布，并报省人民政府备案。
工作日数余量 · 「二十个工作日内」
-/
def check_f61940fa982d_11 := remaining .workday 20
theorem rule_f61940fa982d_11 (used : Nat) :
    (∃ r : Int, check_f61940fa982d_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_f61940fa982d_11 .workday 19, check_f61940fa982d_11 .workday 20, check_f61940fa982d_11 .workday 21, check_f61940fa982d_11 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第十七条　申请人申办小型牲畜屠宰点应当提交选址需求。收到选址需求申请后，所在地县级人民政府农业农村主管部门应当于三十个工作日内回复申请人。
小型牲畜屠宰点建设竣工后，由县级人民政府组织农业农村、生态环境、自然资源等有关部门验收。验收合格的，颁发小型牲畜屠宰点证书和标志牌。
工作日数余量 · 「三十个工作日内」
-/
def check_f61940fa982d_17 := remaining .workday 30
theorem rule_f61940fa982d_17 (used : Nat) :
    (∃ r : Int, check_f61940fa982d_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_f61940fa982d_17 .workday 29, check_f61940fa982d_17 .workday 30, check_f61940fa982d_17 .workday 31, check_f61940fa982d_17 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第四十七条　违反本条例第二十四条规定，牲畜定点屠宰场点出场点未经肉品品质检验或者经肉品品质检验不合格牲畜产品的，由县级以上地方人民政府农业农村主管部门责令停业整顿，没收牲畜产品和违法所得；货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由发证机关依法吊销牲畜屠宰证书，收回相应标志牌，并可以由公安机关依照《中华人民共和国食品安全法》的规定，对其直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_f61940fa982d_47 := inBand 10000000 15000000
theorem rule_f61940fa982d_47 (fen : Nat) :
    check_f61940fa982d_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_f61940fa982d_47 9999999, check_f61940fa982d_47 10000000, check_f61940fa982d_47 15000000, check_f61940fa982d_47 15000001) =
    (false, true, true, false) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第四十八条　违反本条例第二十四条规定，牲畜定点屠宰场点屠宰的种猪、晚阉猪、种公羊等牲畜产品在出场点时未加施专用检验标志或者未在肉品品质检验合格证上标明相关信息的，由县级以上地方人民政府农业农村主管部门责令改正，给予警告；拒不改正的，处五千元以上一万元以下的罚款。
违反本条例第三十三条规定，销售种猪、晚阉猪、种公羊等牲畜产品，未在销售场所或者网络销售平台显著位置以显著形式告知消费者的，由县级以上地方人民政府市场监督管理部门责令改正；拒不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_f61940fa982d_48 := inBand 500000 1000000
theorem rule_f61940fa982d_48 (fen : Nat) :
    check_f61940fa982d_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f61940fa982d_48 499999, check_f61940fa982d_48 500000, check_f61940fa982d_48 1000000, check_f61940fa982d_48 1000001) =
    (false, true, true, false) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第五十二条　违反本条例第三十二条规定，为未经定点违法从事牲畜屠宰活动的单位和个人提供牲畜屠宰场所或者牲畜产品储存设施，或者为对牲畜、牲畜产品注水或者注入其他物质的单位和个人提供场所的，由县级以上地方人民政府农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_f61940fa982d_52 := inBand 5000000 10000000
theorem rule_f61940fa982d_52 (fen : Nat) :
    check_f61940fa982d_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f61940fa982d_52 4999999, check_f61940fa982d_52 5000000, check_f61940fa982d_52 10000000, check_f61940fa982d_52 10000001) =
    (false, true, true, false) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第五十八条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_f61940fa982d_58 := reached 20261001
theorem rule_f61940fa982d_58 (d : Nat) (h : check_f61940fa982d_58 d) (later : Nat) (le : d ≤ later) :
    check_f61940fa982d_58 later := reached_later h le
example : ¬ check_f61940fa982d_58 20260930 ∧ check_f61940fa982d_58 20261001 := by
  unfold check_f61940fa982d_58 reached
  decide

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文
第三十八条　本办法自2004年10月1日起施行。
施行日 · 「本办法自2004年10月1日起施行。」
-/
def check_c4cdc9040c4a_38 := reached 20041001
theorem rule_c4cdc9040c4a_38 (d : Nat) (h : check_c4cdc9040c4a_38 d) (later : Nat) (le : d ≤ later) :
    check_c4cdc9040c4a_38 later := reached_later h le
example : ¬ check_c4cdc9040c4a_38 20040930 ∧ check_c4cdc9040c4a_38 20041001 := by
  unfold check_c4cdc9040c4a_38 reached
  decide

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文
第二十九条　禁止在生态公益林内从事下列行为：
（一）打枝、砍柴、采脂、割漆、剥树皮、掘根、采挖林木（树兜）、放牧；
（二）修建坟墓；
（三）排放污染物和堆放固体废物；
（四）毁林开垦、采石、采砂、取土、爆破、擅自修筑建筑物；
（五）从事木材加工生产经营活动；
（六）其他破坏生态公益林的行为。
禁止行为 · 「禁止在生态公益林内从事下列行为：」
-/
def check_f4396bc09c9d_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f4396bc09c9d_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f4396bc09c9d_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f4396bc09c9d_29, and_assoc]
example : (check_f4396bc09c9d_29 false false false false false false, check_f4396bc09c9d_29 false false false false false true, check_f4396bc09c9d_29 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文
第四十一条　违反本条例第十七条规定，将生态公益林中的乔木林、灌木林改造或者变相改造成竹林、经济林的，由县级以上地方人民政府林业主管部门责令改正，并处五千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f4396bc09c9d_41 := inBand 500000 2000000
theorem rule_f4396bc09c9d_41 (fen : Nat) :
    check_f4396bc09c9d_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f4396bc09c9d_41 499999, check_f4396bc09c9d_41 500000, check_f4396bc09c9d_41 2000000, check_f4396bc09c9d_41 2000001) =
    (false, true, true, false) := by decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文
第六十四条　违反本条例规定，经营餐饮服务的单位或者个人对餐饮业专用烟道的排放口高度和位置设置不符合规范要求的，或者未配备、不正常使用油烟净化装置和油水分离等设施，造成污染物超标排放的，由县级以上地方人民政府确定的监督管理部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
违反本条例规定，经营餐饮服务的单位或者个人在餐饮经营服务活动中产生的噪声超过排放标准的，由县级以上地方人民政府确定的监督管理部门责令改正，处一万元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_476cf185ee3b_64 := inBand 500000 5000000
theorem rule_476cf185ee3b_64 (fen : Nat) :
    check_476cf185ee3b_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_476cf185ee3b_64 499999, check_476cf185ee3b_64 500000, check_476cf185ee3b_64 5000000, check_476cf185ee3b_64 5000001) =
    (false, true, true, false) := by decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文
第六十五条　违反本条例规定，建设单位、施工单位于午间、夜间在噪声敏感建筑物集中区域内未按照规定取得证明，进行产生环境噪声的建筑施工作业的，由县级以上地方人民政府确定的监督管理部门责令立即改正，处二万元以上十万元以下罚款；拒不改正的，可以责令暂停施工。
高考、中考期间在考点周围区域内进行产生环境噪声的活动的，由县级以上地方人民政府确定的监督管理部门责令立即改正，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_476cf185ee3b_65 := inBand 2000000 10000000
theorem rule_476cf185ee3b_65 (fen : Nat) :
    check_476cf185ee3b_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_476cf185ee3b_65 1999999, check_476cf185ee3b_65 2000000, check_476cf185ee3b_65 10000000, check_476cf185ee3b_65 10000001) =
    (false, true, true, false) := by decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文
第六十七条　违反本条例规定，实行排污许可重点管理的企业事业单位和其他生产经营者未定期检定、校准或者未保证监测设备正常运行的，由负有生态环境保护监督管理职责的部门、机构按照职责分工依法责令改正，处二万元以上二十万元以下罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_476cf185ee3b_67 := inBand 2000000 20000000
theorem rule_476cf185ee3b_67 (fen : Nat) :
    check_476cf185ee3b_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_476cf185ee3b_67 1999999, check_476cf185ee3b_67 2000000, check_476cf185ee3b_67 20000000, check_476cf185ee3b_67 20000001) =
    (false, true, true, false) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文
第十八条　建设单位应当组织对项目配套建设的电信设施进行验收，并在验收通过后三十日内将验收文件报所在地电信主管部门备案。未经验收、验收不合格或者验收文件未经备案的，电信业务经营者不得将其接入公用电信网。
日数余量 · 「三十日内」
-/
def check_fdf5f53d1ffe_18 := remaining .day 30
theorem rule_fdf5f53d1ffe_18 (used : Nat) :
    (∃ r : Int, check_fdf5f53d1ffe_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fdf5f53d1ffe_18 .day 29, check_fdf5f53d1ffe_18 .day 30, check_fdf5f53d1ffe_18 .day 31, check_fdf5f53d1ffe_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文
第三十二条　违反本条例第十三条第一款、第十四条规定，不按国家有关标准配套建设电信设施的，由电信主管部门责令改正；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_fdf5f53d1ffe_32 := inBand 2000000 10000000
theorem rule_fdf5f53d1ffe_32 (fen : Nat) :
    check_fdf5f53d1ffe_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fdf5f53d1ffe_32 1999999, check_fdf5f53d1ffe_32 2000000, check_fdf5f53d1ffe_32 10000000, check_fdf5f53d1ffe_32 10000001) =
    (false, true, true, false) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文
第三十三条　违反本条例第十五条规定，妨碍用户自主选择电信业务经营者的，由电信主管部门责令改正；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_fdf5f53d1ffe_33 := inBand 2000000 10000000
theorem rule_fdf5f53d1ffe_33 (fen : Nat) :
    check_fdf5f53d1ffe_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fdf5f53d1ffe_33 1999999, check_fdf5f53d1ffe_33 2000000, check_fdf5f53d1ffe_33 10000000, check_fdf5f53d1ffe_33 10000001) =
    (false, true, true, false) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文
第三十四条　违反本条例第十八条规定，电信业务经营者擅自将未经验收的电信设施接入公用电信网的，由电信主管部门责令改正，拒不改正的，处二万元以上十万元以下罚款；将验收不合格的电信设施接入公用电信网的，由电信主管部门给予警告，责令改正，并处十万元以上三十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_fdf5f53d1ffe_34 := inBand 2000000 10000000
theorem rule_fdf5f53d1ffe_34 (fen : Nat) :
    check_fdf5f53d1ffe_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fdf5f53d1ffe_34 1999999, check_fdf5f53d1ffe_34 2000000, check_fdf5f53d1ffe_34 10000000, check_fdf5f53d1ffe_34 10000001) =
    (false, true, true, false) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文
第三十六条　违反本条例第二十五条、第二十六条规定，造成电信设施损害的，由电信主管部门或者海洋行政主管部门依职权责令改正、赔偿损失；拒不改正的，对个人处一千元以上五千元以下罚款，对单位处二万元以上十万元以下罚款；违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fdf5f53d1ffe_36 := inBand 100000 500000
theorem rule_fdf5f53d1ffe_36 (fen : Nat) :
    check_fdf5f53d1ffe_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fdf5f53d1ffe_36 99999, check_fdf5f53d1ffe_36 100000, check_fdf5f53d1ffe_36 500000, check_fdf5f53d1ffe_36 500001) =
    (false, true, true, false) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文
第三十七条　违反本条例第二十九条规定，非法阻挠、妨碍电信业务经营者进入放置电信设施的场所进行维护或者维修的，由电信主管部门责令改正；拒不改正的，对个人处一千元以上五千元以下罚款，对单位处二万元以上十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fdf5f53d1ffe_37 := inBand 100000 500000
theorem rule_fdf5f53d1ffe_37 (fen : Nat) :
    check_fdf5f53d1ffe_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fdf5f53d1ffe_37 99999, check_fdf5f53d1ffe_37 100000, check_fdf5f53d1ffe_37 500000, check_fdf5f53d1ffe_37 500001) =
    (false, true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第十条　有下列情形之一，确需变更电力设施布局专项规划的，应当由原编制机关提出修改方案，报原批准机关审批：
(一)地形、地质、气象等条件受限或者发生变化的；
(二)与周边易燃易爆、通讯设施、广播电视设施、机场、领(导)航台、污染源等敏感点相冲突的；
(三)区域实际电力负荷与规划预测负荷偏差较大的；
(四)区域规划调整的；
(五)与公共利益、国防安全相冲突的。
任一情形 · 「有下列情形之一，确需变更电力设施布局专项规划的，应当由原编制机关提出修改方案，报原批准机关审批：」
-/
def check_e3195043a382_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e3195043a382_10 (x1 x2 x3 x4 x5 : Bool) :
    check_e3195043a382_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e3195043a382_10, and_assoc]
example : (check_e3195043a382_10 false false false false false, check_e3195043a382_10 false false false false true, check_e3195043a382_10 true false false false false) =
    (false, true, true) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第二十四条　在电力设施周围从事爆破等可能危及电力设施安全作业的，作业单位应当在施工作业的三日前，书面通知电力企业，并可以要求电力企业派员到现场实施安全监护。电力企业接到通知后，应当在三日内向作业单位书面提出安全施工建议。
发生突发事件时，作业单位需要进行抢修、抢险作业，可能危及电力设施安全的，应当在抢修、抢险作业的同时通知电力企业;电力企业接到通知后，应当派员到现场实施安全监护。
作业单位应当根据电力设施安全保护的施工建议，采取相应的安全作业措施。
日数余量 · 「三日内」
-/
def check_e3195043a382_24 := remaining .day 3
theorem rule_e3195043a382_24 (used : Nat) :
    (∃ r : Int, check_e3195043a382_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e3195043a382_24 .day 2, check_e3195043a382_24 .day 3, check_e3195043a382_24 .day 4, check_e3195043a382_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第三十一条　供电企业应当设立二十四小时服务和投诉电话，为用户提供用电业务咨询、查询和报修服务，受理用户投诉。
供电企业受理报修业务后，应当迅速处理供电故障，尽快恢复正常供电。供电企业工作人员到达现场抢修的时限，自接到报修之时起，城区范围不超过一小时，农村地区不超过二小时，边远、交通不便地区不超过四小时。因天气、交通等特殊原因无法在规定时限内到达现场的，应当向用户作出解释，并尽快到达现场。
对用户的投诉，供电企业应当自接到投诉之日起五个工作日内提出处理意见并答复用户。
工作日数余量 · 「自接到投诉之日起五个工作日内」
-/
def check_e3195043a382_31 := remaining .workday 5
theorem rule_e3195043a382_31 (used : Nat) :
    (∃ r : Int, check_e3195043a382_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e3195043a382_31 .workday 4, check_e3195043a382_31 .workday 5, check_e3195043a382_31 .workday 6, check_e3195043a382_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第四十二条　在发供电系统正常情况下，供电企业应当连续向用户供电。有下列情形之一的，方可中止供电：
(一)因不可抗力和紧急避险；
(二)因供电设施计划检修、临时检修；
(三)未按约定支付电费，经通知仍未付清；
(四)用户私自向外转供电力、引入电源或者将备用电源和其他电源并网；
(五)用户在限期内拒不拆除私增用电容量；
(六)发现用户确有窃电行为；
(七)法律法规规定可以中止供电的其他情形。
任一情形 · 「有下列情形之一的，方可中止供电：」
-/
def check_e3195043a382_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e3195043a382_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e3195043a382_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e3195043a382_42, and_assoc]
example : (check_e3195043a382_42 false false false false false false false, check_e3195043a382_42 false false false false false false true, check_e3195043a382_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第五十五条　违反本条例第十二条规定，未按照城乡规划要求预留电力设施用地、线路走廊和电缆通道，或者擅自变更用途和位置的，由县级以上地方人民政府有关行政管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e3195043a382_55 := inBand 100000 1000000
theorem rule_e3195043a382_55 (fen : Nat) :
    check_e3195043a382_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e3195043a382_55 99999, check_e3195043a382_55 100000, check_e3195043a382_55 1000000, check_e3195043a382_55 1000001) =
    (false, true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第五十六条　违反本条例第二十一条、第二十二条、第二十三条规定，有下列行为之一的，由县级以上地方人民政府电力行政主管部门责令限期改正；逾期不改正的，按照以下规定处以罚款：
(一)从事危害电力设施行为的，处一千元以上一万元以下罚款；
(二)在电力线路保护区内从事危害电力线路安全行为的，处五千元以上一万元以下罚款；
(三)从事危及架空电力线路杆塔、拉线基础安全作业的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e3195043a382_56 := inBand 100000 1000000
theorem rule_e3195043a382_56 (fen : Nat) :
    check_e3195043a382_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e3195043a382_56 99999, check_e3195043a382_56 100000, check_e3195043a382_56 1000000, check_e3195043a382_56 1000001) =
    (false, true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第五十七条　违反本条例第二十四条规定，有下列行为之一的，由县级以上地方人民政府电力行政主管部门处一万元以上十万元以下罚款：
(一)作业单位未采取相应的安全作业措施，造成电力设施损坏的；
(二)电力企业未按时提供安全施工建议造成后果的。
任一情形 · 「违反本条例第二十四条规定，有下列行为之一的，由县级以上地方人民政府电力行政主管部门处一万元以上十万元以下罚款：」
-/
def check_e3195043a382_57 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e3195043a382_57 (x1 x2 : Bool) :
    check_e3195043a382_57 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e3195043a382_57]
example : (check_e3195043a382_57 false false, check_e3195043a382_57 false true, check_e3195043a382_57 true false) =
    (false, true, true) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第五十八条　违反本条例第二十七条第二项、第四项规定，供电企业无正当理由拒绝受理用电申请或者供电，或者违反国家规定擅自增设供电条件的，由县级以上地方人民政府电力行政主管部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
违反本条例第二十七条第三项规定，供电企业不按照规定中止供电或者限电的，由县级以上地方人民政府电力行政主管部门责令改正，给予警告。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e3195043a382_58 := inBand 500000 3000000
theorem rule_e3195043a382_58 (fen : Nat) :
    check_e3195043a382_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e3195043a382_58 499999, check_e3195043a382_58 500000, check_e3195043a382_58 3000000, check_e3195043a382_58 3000001) =
    (false, true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第六十一条　违反本条例第三十四条、第三十五条规定，供电企业中止供电不符合规定条件和程序的，由县级以上地方人民政府电力行政主管部门给予警告，责令改正；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e3195043a382_61 := inBand 1000000 5000000
theorem rule_e3195043a382_61 (fen : Nat) :
    check_e3195043a382_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e3195043a382_61 999999, check_e3195043a382_61 1000000, check_e3195043a382_61 5000000, check_e3195043a382_61 5000001) =
    (false, true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第六十二条　县级以上地方人民政府有关行政管理部门及其工作人员有下列行为之一的，由相关部门对直接负责的主管人员和其他直接责任人员，依法给予处分：
(一)违反规定的条件、程序实施批准行为的；
(二)对危害电力设施的行为不依法查处的；
(三)从电力设施保护监督管理工作中谋取非法利益的；
(四)对供电企业违反本条例行为不依法查处的；
(五)违反监督管理职责的其他行为。
任一情形 · 「县级以上地方人民政府有关行政管理部门及其工作人员有下列行为之一的，由相关部门对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_e3195043a382_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e3195043a382_62 (x1 x2 x3 x4 x5 : Bool) :
    check_e3195043a382_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e3195043a382_62, and_assoc]
example : (check_e3195043a382_62 false false false false false, check_e3195043a382_62 false false false false true, check_e3195043a382_62 true false false false false) =
    (false, true, true) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第六十三条　供电企业职工有下列行为之一的，由其所在单位依照有关规定给予处分：
(一)假公济私，利用职权勒索用户的；
(二)随意拉闸限电，借以索要好处的；
(三)在查处违章用电、窃电中，损害国家、企业和用户利益，获取好处的；
(四)采取其他手段，获取不当利益的。
任一情形 · 「供电企业职工有下列行为之一的，由其所在单位依照有关规定给予处分：」
-/
def check_e3195043a382_63 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e3195043a382_63 (x1 x2 x3 x4 : Bool) :
    check_e3195043a382_63 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e3195043a382_63, and_assoc]
example : (check_e3195043a382_63 false false false false, check_e3195043a382_63 false false false true, check_e3195043a382_63 true false false false) =
    (false, true, true) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第二十三条　住宅小区电梯出现紧急情况时，需要使用住宅专项维修资金立即进行应急维修（含更新、改造、修理）的，应当按照规定启动住宅专项维修资金紧急使用程序，专项维修资金代管单位自收到申请之日起五个工作日内完成审核；经审核符合拨付要求的，代管单位应当立即向专项维修资金专户管理银行发出划转专项维修资金的通知；代管单位逾期不审核的，视为同意。
住宅小区电梯出现危及人身安全的紧急情况时，可以按照规定使用紧急情况小额专项维修资金。
应急维修工程竣工验收后，组织维修的单位应当及时将使用维修资金总额及业主分摊情况在住宅小区内的显著位置公示。
组织维修的单位有先行支付修理费用的，该费用可以按照本条例第二十二条和本条第一款的规定筹集。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_28cf3d04b0e9_23 := remaining .workday 5
theorem rule_28cf3d04b0e9_23 (used : Nat) :
    (∃ r : Int, check_28cf3d04b0e9_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_28cf3d04b0e9_23 .workday 4, check_28cf3d04b0e9_23 .workday 5, check_28cf3d04b0e9_23 .workday 6, check_28cf3d04b0e9_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第二十七条　电梯有下列情形之一的，电梯使用管理单位应当停止使用，及时予以报废，并在报废后三十日内向负责该电梯使用登记的特种设备安全监督管理部门办理使用登记注销手续：
（一）电梯无法修复或者无改造、修理价值的；
（二）电梯安全性能技术评估结论为报废的。
电梯使用管理单位应当对报废电梯采取有效措施，防止电梯投入使用。
日数余量 · 「三十日内」
-/
def check_28cf3d04b0e9_27 := remaining .day 30
theorem rule_28cf3d04b0e9_27 (used : Nat) :
    (∃ r : Int, check_28cf3d04b0e9_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_28cf3d04b0e9_27 .day 29, check_28cf3d04b0e9_27 .day 30, check_28cf3d04b0e9_27 .day 31, check_28cf3d04b0e9_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第二十九条　乘客应当按照电梯使用安全注意事项和警示标志的要求乘用电梯，并不得有下列行为：
（一）乘用明示处于非正常状态的电梯；
（二）采用非正常手段开启电梯门；
（三）拆除、破坏电梯的部件及其附属设施、各种安全标志；
（四）运载超重货物或者乘用超过额定载重量的电梯；
（五）无故拨打应急救援单位电话或者启动紧急报警装置；
（六）玩耍、打闹、蹦跳、攀爬、逆行；
（七）携带购物车、婴儿车乘用自动扶梯；
（八）运送建筑材料、建筑垃圾及家具电器等易造成电梯损坏的物品时，未采取安全防护、防洒漏措施；
（九）有其他危及人身安全或者电梯安全运行的行为。
禁止行为 · 「乘客应当按照电梯使用安全注意事项和警示标志的要求乘用电梯，并不得有下列行为：」
-/
def check_28cf3d04b0e9_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_28cf3d04b0e9_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_28cf3d04b0e9_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_28cf3d04b0e9_29, and_assoc]
example : (check_28cf3d04b0e9_29 false false false false false false false false false, check_28cf3d04b0e9_29 false false false false false false false false true, check_28cf3d04b0e9_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第三十条　电梯维护保养单位对其维护保养的电梯安全性能负责，按照一梯一档的要求建立维护保养档案，配备与维护保养业务相适应的作业人员，定期对作业人员进行安全技术培训，并履行下列义务：
（一）签订电梯维护保养合同后，应当在十五日内向负责使用登记的特种设备安全监督管理部门进行维保单位信息登记；
（二）在电梯显著位置公示电梯维护保养信息，信息至少应当包括维护保养人员、维护保养时间和维保后电梯的安全状况等；
（三）对电梯的维保质量进行不定期检查，对电梯维护保养等作业人员的职责履行情况进行监督，并作出记录；
（四）与电梯使用管理单位签订规范化维护保养合同，不得将电梯维护保养业务转包、分包给其他维护保养单位或者个人；
（五）不得采用更改软件程序、变动硬件设施等技术手段设置技术障碍，影响电梯正常运行；
（六）不得短接安全回路和安全保护装置，影响电梯安全运行；
（七）无法有效消除电梯故障、事故隐患的，应当书面通知电梯使用管理单位暂停使用电梯，并及时联系制造单位进行技术指导，消除故障或者隐患；
（八）对新承担维护保养的电梯进行全面检查，做好记录，及时将发现的不符合安全技术规范和标准要求的情况，以及可能存在的安全隐患告知电梯使用管理单位，并落实整改；
（九）电梯维护保养的频次、项目和质量应当符合国家和本省的有关规定；
（十）制定应急救援预案，公布应急救援电话，实行二十四小时值班制度，接到电梯困人故障通知后，三十分钟内赶到现场，并迅速采取应急救援措施；
（十一）按照法律法规、安全技术规范以及相关标准应当履行的其他义务。
电梯维护保养人员应当取得特种设备作业人员证，按照法律法规、安全技术规范以及相关标准、电梯安装使用与维护保养说明书的要求进行电梯维护保养。
鼓励电梯维护保养单位向规模化、专业化发展，提升维护保养服务能力。
日数余量 · 「十五日内」
-/
def check_28cf3d04b0e9_30 := remaining .day 15
theorem rule_28cf3d04b0e9_30 (used : Nat) :
    (∃ r : Int, check_28cf3d04b0e9_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_28cf3d04b0e9_30 .day 14, check_28cf3d04b0e9_30 .day 15, check_28cf3d04b0e9_30 .day 16, check_28cf3d04b0e9_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第三十五条　电梯安装、改造、修理单位或者使用管理单位对检验、检测结果有异议的，可以自收到电梯检验、检测报告之日起十五日内以书面形式向检验、检测机构提出，检验、检测机构应当在十五日内作出书面答复；对书面答复仍有异议或者检验、检测机构逾期未答复的，可以自答复期届满或者收到答复之日起十五日内向设区的市特种设备安全监督管理部门申请复验。受理复验申请的特种设备安全监督管理部门，应当组织其他检验、检测机构进行复验，并在三十日内出具复验结论。
日数余量 · 「自收到电梯检验、检测报告之日起十五日内」
-/
def check_28cf3d04b0e9_35 := remaining .day 15
theorem rule_28cf3d04b0e9_35 (used : Nat) :
    (∃ r : Int, check_28cf3d04b0e9_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_28cf3d04b0e9_35 .day 14, check_28cf3d04b0e9_35 .day 15, check_28cf3d04b0e9_35 .day 16, check_28cf3d04b0e9_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第三十六条　电梯有下列情形之一的，电梯使用管理单位应当委托具有资质的特种设备检验机构进行安全性能技术评估，并根据评估意见增加维护保养频次和项目，或者对电梯进行修理、改造、更新和报废：
（一）电梯使用年限达到十五年的；
（二）受水灾、火灾、地震等灾害影响的；
（三）故障频率高，影响电梯正常使用的。
任一情形 · 「电梯有下列情形之一的，电梯使用管理单位应当委托具有资质的特种设备检验机构进行安全性能技术评估，并根据评估意见增加维护保养频次和项目，或者对电梯进行修理、改造、更新和报废：」
-/
def check_28cf3d04b0e9_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_28cf3d04b0e9_36 (x1 x2 x3 : Bool) :
    check_28cf3d04b0e9_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_28cf3d04b0e9_36, and_assoc]
example : (check_28cf3d04b0e9_36 false false false, check_28cf3d04b0e9_36 false false true, check_28cf3d04b0e9_36 true false false) =
    (false, true, true) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第四十五条　违反本条例第十条第一项至第六项规定，电梯制造单位未按照规定履行义务的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_28cf3d04b0e9_45 := inBand 1000000 5000000
theorem rule_28cf3d04b0e9_45 (fen : Nat) :
    check_28cf3d04b0e9_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_28cf3d04b0e9_45 999999, check_28cf3d04b0e9_45 1000000, check_28cf3d04b0e9_45 5000000, check_28cf3d04b0e9_45 5000001) =
    (false, true, true, false) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第四十六条　违反本条例第十四条第一款、第二款规定，有下列情形之一的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款：
（一）电梯改造、修理单位和电梯维护保养单位未依法明确施工和更换零部件的质量保修期限，未对在质量保修期限内出现质量问题的零部件免费修理或者更换的；
（二）电梯使用管理单位自行购买的电梯零部件质量和安全性能不符合法律法规以及安全技术规范和标准要求的。
违反本条例第十四条第三款规定，将报废电梯的零部件用于电梯制造、安装、改造、修理和维护保养的，由县级以上地方人民政府特种设备安全监督管理部门责令改正，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_28cf3d04b0e9_46 := inBand 1000000 5000000
theorem rule_28cf3d04b0e9_46 (fen : Nat) :
    check_28cf3d04b0e9_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_28cf3d04b0e9_46 999999, check_28cf3d04b0e9_46 1000000, check_28cf3d04b0e9_46 5000000, check_28cf3d04b0e9_46 5000001) =
    (false, true, true, false) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第四十七条　违反本条例第十九条第一项至第三项规定，电梯使用管理单位未按照规定履行电梯日常使用管理义务的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
违反本条例第十九条第四项至第十一项规定，电梯使用管理单位未按照规定履行电梯日常使用管理义务的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_28cf3d04b0e9_47 := inBand 1000000 5000000
theorem rule_28cf3d04b0e9_47 (fen : Nat) :
    check_28cf3d04b0e9_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_28cf3d04b0e9_47 999999, check_28cf3d04b0e9_47 1000000, check_28cf3d04b0e9_47 5000000, check_28cf3d04b0e9_47 5000001) =
    (false, true, true, false) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第四十八条　违反本条例第二十七条第二款规定，电梯使用管理单位未采取有效措施防止报废电梯投入使用的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_28cf3d04b0e9_48 := inBand 2000000 10000000
theorem rule_28cf3d04b0e9_48 (fen : Nat) :
    check_28cf3d04b0e9_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_28cf3d04b0e9_48 1999999, check_28cf3d04b0e9_48 2000000, check_28cf3d04b0e9_48 10000000, check_28cf3d04b0e9_48 10000001) =
    (false, true, true, false) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第四十九条　违反本条例第三十条第一款第一项至第三项规定，电梯维护保养单位未履行相关义务的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正，处一万元以上五万元以下罚款；有违法所得的，没收违法所得。
违反本条例第三十条第一款第四项、第五项、第七项至第十项、第三十一条规定，电梯维护保养单位未履行相关义务的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_28cf3d04b0e9_49 := inBand 1000000 5000000
theorem rule_28cf3d04b0e9_49 (fen : Nat) :
    check_28cf3d04b0e9_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_28cf3d04b0e9_49 999999, check_28cf3d04b0e9_49 1000000, check_28cf3d04b0e9_49 5000000, check_28cf3d04b0e9_49 5000001) =
    (false, true, true, false) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第五十条　电梯使用管理单位和电梯维护保养单位短接安全回路和安全保护装置的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_28cf3d04b0e9_50 := inBand 2000000 10000000
theorem rule_28cf3d04b0e9_50 (fen : Nat) :
    check_28cf3d04b0e9_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_28cf3d04b0e9_50 1999999, check_28cf3d04b0e9_50 2000000, check_28cf3d04b0e9_50 10000000, check_28cf3d04b0e9_50 10000001) =
    (false, true, true, false) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第五十一条　违反本条例第三十四条规定，特种设备检验、检测机构未按照规定提交电梯检验、检测信息的，由县级以上地方人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_28cf3d04b0e9_51 := inBand 1000000 5000000
theorem rule_28cf3d04b0e9_51 (fen : Nat) :
    check_28cf3d04b0e9_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_28cf3d04b0e9_51 999999, check_28cf3d04b0e9_51 1000000, check_28cf3d04b0e9_51 5000000, check_28cf3d04b0e9_51 5000001) =
    (false, true, true, false) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第五十五条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_28cf3d04b0e9_55 := reached 20191001
theorem rule_28cf3d04b0e9_55 (d : Nat) (h : check_28cf3d04b0e9_55 d) (later : Nat) (le : d ≤ later) :
    check_28cf3d04b0e9_55 later := reached_later h le
example : ¬ check_28cf3d04b0e9_55 20190930 ∧ check_28cf3d04b0e9_55 20191001 := by
  unfold check_28cf3d04b0e9_55 reached
  decide

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文
第五十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_1a181ee11d8c_55 := reached 20251001
theorem rule_1a181ee11d8c_55 (d : Nat) (h : check_1a181ee11d8c_55 d) (later : Nat) (le : d ≤ later) :
    check_1a181ee11d8c_55 later := reached_later h le
example : ¬ check_1a181ee11d8c_55 20250930 ∧ check_1a181ee11d8c_55 20251001 := by
  unfold check_1a181ee11d8c_55 reached
  decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文
第九条　地质矿产主管部门对符合本条例第八条规定的申请人申请取得探矿权的，应自受理之日起四十日内作出批准或不予批准的决定，并书面通知申请人。
申请人应当自收到地质矿产主管部门决定批准通知书之日起三十日内，到地质矿产主管部门办理手续，领取勘查许可证。
市（地）级以上地质矿产主管部门应在颁发勘查许可证之日起十日内，将批准勘查项目的名称、探矿权人、区域范围和许可期限等事项，通知勘查项目所在地的县级地质矿产主管部门。
日数余量 · 「自受理之日起四十日内」
-/
def check_db10386e0afb_9 := remaining .day 40
theorem rule_db10386e0afb_9 (used : Nat) :
    (∃ r : Int, check_db10386e0afb_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_db10386e0afb_9 .day 39, check_db10386e0afb_9 .day 40, check_db10386e0afb_9 .day 41, check_db10386e0afb_9 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文
第二十三条　采矿权人应在变更企业名称后三十日内、变更开采方式四十日前向原颁发采矿许可证的地质矿产主管部门申请办理变更登记手续。
采矿许可证有效期满可申请延期，但必须在期满四十日前向原颁发采矿许可证的地质矿产主管部门提出申请。
日数余量 · 「三十日内」
-/
def check_db10386e0afb_23 := remaining .day 30
theorem rule_db10386e0afb_23 (used : Nat) :
    (∃ r : Int, check_db10386e0afb_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db10386e0afb_23 .day 29, check_db10386e0afb_23 .day 30, check_db10386e0afb_23 .day 31, check_db10386e0afb_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文
第三十一条　采矿权抵押应签订抵押合同。抵押双方当事人应当在签订抵押合同之日起三十日内，凭采矿许可证和抵押合同向矿区所在地的县级地质矿产主管部门办理采矿权抵押登记手续。
采矿权抵押时，其矿区范围内的采矿设施随之抵押。
日数余量 · 「三十日内」
-/
def check_db10386e0afb_31 := remaining .day 30
theorem rule_db10386e0afb_31 (used : Nat) :
    (∃ r : Int, check_db10386e0afb_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db10386e0afb_31 .day 29, check_db10386e0afb_31 .day 30, check_db10386e0afb_31 .day 31, check_db10386e0afb_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文
第三十三条　抵押合同变更、终止或解除的，抵押双方当事人应当在事实发生之日起十日内，书面报告原抵押登记机关。
日数余量 · 「十日内」
-/
def check_db10386e0afb_33 := remaining .day 10
theorem rule_db10386e0afb_33 (used : Nat) :
    (∃ r : Int, check_db10386e0afb_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db10386e0afb_33 .day 9, check_db10386e0afb_33 .day 10, check_db10386e0afb_33 .day 11, check_db10386e0afb_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文
第四十一条　违反本条例规定，有下列行为之一的，由矿区所在地县级地质矿产主管部门没收违法所得，并处一千元至一万元罚款：
（一）无矿产品准运凭单将重要矿产品运出矿区的；
（二）擅自印制、伪造、倒卖矿产品准运凭单的。
任一情形 · 「违反本条例规定，有下列行为之一的，由矿区所在地县级地质矿产主管部门没收违法所得，并处一千元至一万元罚款：」
-/
def check_db10386e0afb_41 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_db10386e0afb_41 (x1 x2 : Bool) :
    check_db10386e0afb_41 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_db10386e0afb_41]
example : (check_db10386e0afb_41 false false, check_db10386e0afb_41 false true, check_db10386e0afb_41 true false) =
    (false, true, true) := by decide

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文
第五十三条　本条例自2026年9月16日起施行。
施行日 · 「本条例自2026年9月16日起施行。」
-/
def check_57dff31da651_53 := reached 20260916
theorem rule_57dff31da651_53 (d : Nat) (h : check_57dff31da651_53 d) (later : Nat) (le : d ≤ later) :
    check_57dff31da651_53 later := reached_later h le
example : ¬ check_57dff31da651_53 20260915 ∧ check_57dff31da651_53 20260916 := by
  unfold check_57dff31da651_53 reached
  decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第三十三条　鼓励吸毒成瘾人员自行戒除毒瘾。吸毒人员可以自行到戒毒医疗机构接受戒毒治疗。
戒毒医疗机构应当与自愿戒毒人员或者其监护人签订自愿戒毒协议，并自签订协议之日起三日内，将自愿戒毒人员身份信息、戒毒期限向所在地县级公安机关报备；发现自愿戒毒人员在自愿戒毒期间吸食、注射毒品的，应当及时报告公安机关。
日数余量 · 「自签订协议之日起三日内」
-/
def check_573f0acfc483_33 := remaining .day 3
theorem rule_573f0acfc483_33 (used : Nat) :
    (∃ r : Int, check_573f0acfc483_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_573f0acfc483_33 .day 2, check_573f0acfc483_33 .day 3, check_573f0acfc483_33 .day 4, check_573f0acfc483_33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第三十八条　解除强制隔离戒毒的人员有下列情形之一的，公安机关应当责令其接受社区康复：
(一)吸食、注射阿片类或者苯丙胺类毒品的；
(二)提前解除强制隔离戒毒的；
(三)强制隔离戒毒两次以上的。
任一情形 · 「解除强制隔离戒毒的人员有下列情形之一的，公安机关应当责令其接受社区康复：」
-/
def check_573f0acfc483_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_573f0acfc483_38 (x1 x2 x3 : Bool) :
    check_573f0acfc483_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_573f0acfc483_38, and_assoc]
example : (check_573f0acfc483_38 false false false, check_573f0acfc483_38 false false true, check_573f0acfc483_38 true false false) =
    (false, true, true) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第四十六条　违反本条例第二十二条规定的，由有关主管部门或者公安机关按照各自职责责令改正，并处一万元以上三万元以下罚款；造成毒品或者易制毒化学品进入寄递渠道的，处三万元以上五万元以下罚款；情节严重的，依照法律、行政法规规定责令停业整顿直至吊销许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_573f0acfc483_46 := inBand 1000000 3000000
theorem rule_573f0acfc483_46 (fen : Nat) :
    check_573f0acfc483_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_573f0acfc483_46 999999, check_573f0acfc483_46 1000000, check_573f0acfc483_46 3000000, check_573f0acfc483_46 3000001) =
    (false, true, true, false) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第四十七条　违反本条例第二十三条第一款规定，发生毒品违法犯罪活动的，由公安机关对直接负责的主管人员和其他直接责任人员处五千元以上一万元以下的罚款，对经营服务场所按照下列规定予以处罚：
(一)单次被查获贩卖、吸食、注射毒品五人以下的，处一万元以上二万元以下罚款；
(二)单次被查获贩卖、吸食、注射毒品六人以上十人以下或者被查获未成年人贩卖、吸食、注射毒品的，处二万元以上五万元以下罚款，并责令停业整顿一个月至三个月；
(三)单次被查获贩卖、吸食、注射毒品超过十人的，或者贩卖、吸食、注射毒品被查获二次以上的，处五万元以上十万元以下罚款，并责令停业整顿三个月至六个月。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_573f0acfc483_47 := inBand 500000 1000000
theorem rule_573f0acfc483_47 (fen : Nat) :
    check_573f0acfc483_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_573f0acfc483_47 499999, check_573f0acfc483_47 500000, check_573f0acfc483_47 1000000, check_573f0acfc483_47 1000001) =
    (false, true, true, false) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第四十八条　违反本条例第二十四条规定的，由公安机关对房屋出租人处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_573f0acfc483_48 := inBand 20000 50000
theorem rule_573f0acfc483_48 (fen : Nat) :
    check_573f0acfc483_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_573f0acfc483_48 19999, check_573f0acfc483_48 20000, check_573f0acfc483_48 50000, check_573f0acfc483_48 50001) =
    (false, true, true, false) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第四十九条　违反本条例第二十五条规定的，由公安机关对汽车租赁企业处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_573f0acfc483_49 := inBand 500000 1000000
theorem rule_573f0acfc483_49 (fen : Nat) :
    check_573f0acfc483_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_573f0acfc483_49 499999, check_573f0acfc483_49 500000, check_573f0acfc483_49 1000000, check_573f0acfc483_49 1000001) =
    (false, true, true, false) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第五十条　违反本条例第二十六条第一款规定，非法传授麻醉药品、精神药品和易制毒化学品制造方法，尚未构成犯罪的，由公安机关没收违法所得和非法财物，并处二万元以上十万元以下罚款。
违反本条例第二十六条第三款规定的，由公安机关处五千元以上二万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_573f0acfc483_50 := inBand 2000000 10000000
theorem rule_573f0acfc483_50 (fen : Nat) :
    check_573f0acfc483_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_573f0acfc483_50 1999999, check_573f0acfc483_50 2000000, check_573f0acfc483_50 10000000, check_573f0acfc483_50 10000001) =
    (false, true, true, false) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第五十一条　违反本条例第四十二条第一款规定的，由主管部门依法注销相关驾驶证照，并由公安机关按照下列规定予以处罚：
(一)吸食、注射毒品后驾驶机动车的，处二千元以上五千元以下罚款；
(二)吸食、注射毒品后驾驶营运机动车或者船舶的，处五千元以上一万元以下罚款；
(三)吸食、注射毒品后驾驶轨道交通工具或者航空器的，处一万元以上二万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_573f0acfc483_51 := inBand 200000 500000
theorem rule_573f0acfc483_51 (fen : Nat) :
    check_573f0acfc483_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_573f0acfc483_51 199999, check_573f0acfc483_51 200000, check_573f0acfc483_51 500000, check_573f0acfc483_51 500001) =
    (false, true, true, false) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第五十二条　公安机关、司法行政部门或者其他有关部门的工作人员有下列行为之一的，依法给予处分：
(一)包庇、纵容毒品违法犯罪人员的；
(二)挪用、截留、克扣禁毒经费的；
(三)擅自处分查获的毒品和扣押、查封、冻结的涉及毒品违法犯罪活动财务的；
(四)弄虚作假、隐瞒毒情的；
(五)违反规定办理解除强制隔离戒毒手续的；
(六)泄露举报人信息的；
(七)泄露戒毒人员个人隐私的；
(八)对戒毒人员有体罚、虐待、侮辱等行为的；
(九)利用职务之便，索取、收受他人财物或者谋取不正当利益的；
(十)其他滥用职权、玩忽职守或者徇私舞弊行为的。
任一情形 · 「公安机关、司法行政部门或者其他有关部门的工作人员有下列行为之一的，依法给予处分：」
-/
def check_573f0acfc483_52 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_573f0acfc483_52 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_573f0acfc483_52 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_573f0acfc483_52, and_assoc]
example : (check_573f0acfc483_52 false false false false false false false false false false, check_573f0acfc483_52 false false false false false false false false false true, check_573f0acfc483_52 true false false false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
