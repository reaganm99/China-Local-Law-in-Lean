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

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文
第十七条　在三清山风景名胜区三级保护区内，禁止下列行为：
（一）建设各类开发区；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）开山、采石、开矿、开荒、修坟立碑、在河道采砂等破坏景观、植被和地形地貌的活动；
（四）皆伐林木、烧荒垦殖、猎捕野生动物；
（五）刻划、涂污、攀爬、打钉或者以其他方式损坏景观、景物和设施；
（六）随意丢弃、倾倒废弃物；
（七）向水体排放未经处理达标的污水；
（八）在非指定地点野炊或者其他违规用火活动。
禁止行为 · 「在三清山风景名胜区三级保护区内，禁止下列行为：」
-/
def check_ecad950d4b36_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ecad950d4b36_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ecad950d4b36_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ecad950d4b36_17, and_assoc]
example : (check_ecad950d4b36_17 false false false false false false false false, check_ecad950d4b36_17 false false false false false false false true, check_ecad950d4b36_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文
第十八条　在三清山风景名胜区二级保护区内，禁止下列行为：
（一）本条例第十七条所列行为；
（二）建设宾馆、招待所、培训中心、疗养院、娱乐场所等建筑物；
（三）建造与游览活动无关的工程设施；
（四）在非指定地点吸烟、烧香点烛、燃放烟花爆竹。
禁止行为 · 「在三清山风景名胜区二级保护区内，禁止下列行为：」
-/
def check_ecad950d4b36_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ecad950d4b36_18 (x1 x2 x3 x4 : Bool) :
    check_ecad950d4b36_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ecad950d4b36_18, and_assoc]
example : (check_ecad950d4b36_18 false false false false, check_ecad950d4b36_18 false false false true, check_ecad950d4b36_18 true false false false) =
    (false, true, true) := by decide

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文
第二十条　在三清山风景名胜区特级保护区内，禁止下列行为：
（一）本条例第十九条所列行为；
（二）建设任何建筑设施；
（三）游客进入。
禁止行为 · 「在三清山风景名胜区特级保护区内，禁止下列行为：」
-/
def check_ecad950d4b36_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ecad950d4b36_20 (x1 x2 x3 : Bool) :
    check_ecad950d4b36_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ecad950d4b36_20, and_assoc]
example : (check_ecad950d4b36_20 false false false, check_ecad950d4b36_20 false false true, check_ecad950d4b36_20 true false false) =
    (false, true, true) := by decide

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文
第三十五条　违反本条例规定，省人民政府林业主管部门、上饶市人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员按照管理权限依法给予处分：
（一）批准在三清山风景名胜区内设立各类开发区的；
（二）未按照三清山风景名胜区规划批准进行建设活动的；
（三）擅自修改三清山风景名胜区规划的；
（四）不依法履行监督管理职责的其他行为。
任一情形 · 「违反本条例规定，省人民政府林业主管部门、上饶市人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员按照管理权限依法给予处分：」
-/
def check_ecad950d4b36_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ecad950d4b36_35 (x1 x2 x3 x4 : Bool) :
    check_ecad950d4b36_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ecad950d4b36_35, and_assoc]
example : (check_ecad950d4b36_35 false false false false, check_ecad950d4b36_35 false false false true, check_ecad950d4b36_35 true false false false) =
    (false, true, true) := by decide

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文
第三十八条　在三清山风景名胜区内有下列行为之一的，由三清山管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：
（一）在风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（三）在二级保护区内建设宾馆、招待所、培训中心、疗养院、娱乐场所等建筑物，或者建造与游览活动无关的工程设施的；
（四）在一级保护区内建造与风景名胜资源保护无关的设施的；
（五）在特级保护区内建设建筑设施的。
县级以上人民政府及其有关主管部门批准实施本条第一款规定的行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_ecad950d4b36_38 := inBand 50000000 100000000
theorem rule_ecad950d4b36_38 (fen : Nat) :
    check_ecad950d4b36_38 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_ecad950d4b36_38 49999999, check_ecad950d4b36_38 50000000, check_ecad950d4b36_38 100000000, check_ecad950d4b36_38 100000001) =
    (false, true, true, false) := by decide

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文
第四十一条　在三清山风景名胜区一级保护区内设置旅宿床位或者进行耕作的，由三清山管委会责令其停止违法行为，没收违法所得；拒不改正的，处一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ecad950d4b36_41 := inBand 100000 1000000
theorem rule_ecad950d4b36_41 (fen : Nat) :
    check_ecad950d4b36_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ecad950d4b36_41 99999, check_ecad950d4b36_41 100000, check_ecad950d4b36_41 1000000, check_ecad950d4b36_41 1000001) =
    (false, true, true, false) := by decide

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文
第三十六条　具有下列情形之一且涉及专利技术的，申请人或者申报人应当向有关行政部门提交专利检索报告：
（一）申请政府资助技术开发、技术引进或者技术改造项目；
（二）申报政府资助科学技术成果转化项目；
（三）申报政府科学技术奖。
任一情形 · 「具有下列情形之一且涉及专利技术的，申请人或者申报人应当向有关行政部门提交专利检索报告：」
-/
def check_a0df11f840b3_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a0df11f840b3_36 (x1 x2 x3 : Bool) :
    check_a0df11f840b3_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a0df11f840b3_36, and_assoc]
example : (check_a0df11f840b3_36 false false false, check_a0df11f840b3_36 false false true, check_a0df11f840b3_36 true false false) =
    (false, true, true) := by decide

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文
第四十三条　违反本条例第三十八条第一款规定，会展的举办者允许未提供专利有效证明文件的产品或者技术以专利产品、专利技术名义参展的，由管理专利工作的部门责令改正，没收违法所得；拒不改正的，处两千元以上一万元以下罚款。
违反本条例第三十八条第二款规定，利用未授予专利权的专利申请或者已经终止、撤销、无效的专利进行广告宣传的，由市场监督管理部门依法予以处罚。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def check_a0df11f840b3_43 := inBand 200000 1000000
theorem rule_a0df11f840b3_43 (fen : Nat) :
    check_a0df11f840b3_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a0df11f840b3_43 199999, check_a0df11f840b3_43 200000, check_a0df11f840b3_43 1000000, check_a0df11f840b3_43 1000001) =
    (false, true, true, false) := by decide

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文
第四十四条　违反本条例第四十条第二款规定，从事专利代理服务的中介机构及其工作人员出具虚假报告的，按照《专利代理条例》的规定进行处罚。从事其他专利服务的中介机构及其工作人员出具虚假报告、牟取不正当利益的，由管理专利工作的部门给予警告，责令改正；拒不改正的，处五千元以上两万元以下罚款；有违法所得的，没收违法所得；情节严重的，由发证机关依法吊销相关证照。给当事人造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_a0df11f840b3_44 := inBand 500000 2000000
theorem rule_a0df11f840b3_44 (fen : Nat) :
    check_a0df11f840b3_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a0df11f840b3_44 499999, check_a0df11f840b3_44 500000, check_a0df11f840b3_44 2000000, check_a0df11f840b3_44 2000001) =
    (false, true, true, false) := by decide

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文
第五十五条　国家机关、事业单位和大型企业不得违约拖欠中小企业的货物、工程、服务款项。
国家机关、事业单位从中小企业采购货物、工程、服务，应当自货物、工程、服务交付之日起三十日内支付款项；合同另有约定的，付款期限最长不得超过六十日。
县级以上人民政府应当建立拖欠中小企业账款处理机制，发挥行政、司法联动作用，做好中小企业账款清欠工作。
日数余量 · 「自货物、工程、服务交付之日起三十日内」
-/
def check_b953d58365b5_55 := remaining .day 30
theorem rule_b953d58365b5_55 (used : Nat) :
    (∃ r : Int, check_b953d58365b5_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b953d58365b5_55 .day 29, check_b953d58365b5_55 .day 30, check_b953d58365b5_55 .day 31, check_b953d58365b5_55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文
第六十三条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_b953d58365b5_63 := reached 20201201
theorem rule_b953d58365b5_63 (d : Nat) (h : check_b953d58365b5_63 d) (later : Nat) (le : d ≤ later) :
    check_b953d58365b5_63 later := reached_later h le
example : ¬ check_b953d58365b5_63 20201130 ∧ check_b953d58365b5_63 20201201 := by
  unfold check_b953d58365b5_63 reached
  decide

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文
第六十三条　违反本条例的规定，教师有下列行为之一，尚未构成犯罪的，由所在学校或者县级人民政府教育主管部门给予批评教育、处分或者解聘：
（一）在工作岗位上遇到涉及学生人身安全的紧急情况，未及时采取措施保护学生人身安全的；
（二）对学生实施体罚、变相体罚或者其他侮辱人格尊严行为的。
任一情形 · 「违反本条例的规定，教师有下列行为之一，尚未构成犯罪的，由所在学校或者县级人民政府教育主管部门给予批评教育、处分或者解聘：」
-/
def check_2df52d3c7884_63 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2df52d3c7884_63 (x1 x2 : Bool) :
    check_2df52d3c7884_63 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2df52d3c7884_63]
example : (check_2df52d3c7884_63 false false, check_2df52d3c7884_63 false true, check_2df52d3c7884_63 true false) =
    (false, true, true) := by decide

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文
第十六条　在井冈山风景名胜区内禁止下列行为：
（一）开山、采石、开矿、开荒、修坟立碑、河道采砂等破坏景观、植被和地形地貌的；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）擅自砍伐林木、猎捕野生动物；
（四）将未经检疫的种子、苗木和其他繁殖材料以及松材及其制品带入景区；
（五）露天焚烧垃圾、沥青、油毡、橡胶、塑料、皮革以及其他产生有毒有害烟尘和恶臭气体的物质；
（六）在景物或者设施上刻划、涂污；
（七）随意丢弃、倾倒、堆放固体废弃物或者向水体排放未经处理达标的污水；
（八）在非指定地点野炊或者进行其他违规用火活动。
禁止行为 · 「在井冈山风景名胜区内禁止下列行为：」
-/
def check_764ab554921e_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_764ab554921e_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_764ab554921e_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_764ab554921e_16, and_assoc]
example : (check_764ab554921e_16 false false false false false false false false, check_764ab554921e_16 false false false false false false false true, check_764ab554921e_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文
第三十四条　违反本条例规定，在井冈山风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的，或者修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的，由井冈山管理局责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并按照下列规定处以罚款：
（一）违法行为发生在三级保护区内的，处以五十万元以上七十万元以下罚款；
（二）违法行为发生在二级保护区内的，处以六十万元以上八十万元以下罚款；
（三）违法行为发生在一级保护区内的，处以七十万元以上九十万元以下罚款；
（四）违法行为发生在特级保护区内的，处以八十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上七十万元以下罚款」
-/
def check_764ab554921e_34 := inBand 50000000 70000000
theorem rule_764ab554921e_34 (fen : Nat) :
    check_764ab554921e_34 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 20000000 :=
  offset_iff 50000000 70000000 fen (by decide)
example : (check_764ab554921e_34 49999999, check_764ab554921e_34 50000000, check_764ab554921e_34 70000000, check_764ab554921e_34 70000001) =
    (false, true, true, false) := by decide

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文
第三十五条　违反本条例规定，在井冈山风景名胜区核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物的，由井冈山管理局责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并按照下列规定处以罚款：
（一）占地面积在二百平方米以下的，处以五十万元以上六十万元以下罚款；
（二）占地面积在二百平方米以上五百平方米以下的，处以六十万元以上七十万元以下罚款；
（三）占地面积在五百平方米以上一千平方米以下的，处以七十万元以上八十万元以下罚款；
（四）占地面积在一千平方米以上的，处以八十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上六十万元以下罚款」
-/
def check_764ab554921e_35 := inBand 50000000 60000000
theorem rule_764ab554921e_35 (fen : Nat) :
    check_764ab554921e_35 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 10000000 :=
  offset_iff 50000000 60000000 fen (by decide)
example : (check_764ab554921e_35 49999999, check_764ab554921e_35 50000000, check_764ab554921e_35 60000000, check_764ab554921e_35 60000001) =
    (false, true, true, false) := by decide

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文
第三十六条　违反本条例规定，在茨坪景区内新建房地产项目和旅宿设施的，由井冈山管理局责令停止违法行为、恢复原状，没收违法所得，并按照下列规定处以罚款：
（一）新建房地产项目和旅宿设施占地面积在一百平方米以下的，处以二十万元以上三十万元以下罚款；
（二）新建房地产项目和旅宿设施占地面积在一百平方米以上五百平方米以下的，处以三十万元以上四十万元以下罚款；
（三）新建房地产项目和旅宿设施占地面积在五百平方米以上的，处以四十万元以上五十万元以下罚款。
违反本条例规定，在茨坪景区内改建旅宿设施项目违反该景区详细规划要求的，由井冈山管理局责令停止违法行为、恢复原状，没收违法所得，并处以二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上三十万元以下罚款」
-/
def check_764ab554921e_36 := inBand 20000000 30000000
theorem rule_764ab554921e_36 (fen : Nat) :
    check_764ab554921e_36 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (check_764ab554921e_36 19999999, check_764ab554921e_36 20000000, check_764ab554921e_36 30000000, check_764ab554921e_36 30000001) =
    (false, true, true, false) := by decide

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文
第三十七条　违反本条例规定，在井冈山风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌的活动的，由井冈山管理局责令其停止违法行为、恢复原状或者采取其他补救措施，并按照下列规定处以罚款：
（一）违法行为发生在三级保护区内的，处以一千元以上三千元以下罚款；
（二）违法行为发生在二级保护区内的，处以三千元以上五千元以下罚款；
（三）违法行为发生在一级保护区内的，处以五千元以上八千元以下罚款；
（四）违法行为发生在特级保护区内的，处以八千元以上一万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_764ab554921e_37 := inBand 100000 300000
theorem rule_764ab554921e_37 (fen : Nat) :
    check_764ab554921e_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_764ab554921e_37 99999, check_764ab554921e_37 100000, check_764ab554921e_37 300000, check_764ab554921e_37 300001) =
    (false, true, true, false) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第三十五条　承担工程质量试验检测活动的试验检测单位，应当在签订试验检测合同之日起十五日内，将试验检测合同报送省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门。
试验检测单位在同一工程项目合同段中不得同时接受建设、施工或者监理单位等多方的检测委托。
日数余量 · 「十五日内」
-/
def check_27bf1934bd0d_35 := remaining .day 15
theorem rule_27bf1934bd0d_35 (used : Nat) :
    (∃ r : Int, check_27bf1934bd0d_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_27bf1934bd0d_35 .day 14, check_27bf1934bd0d_35 .day 15, check_27bf1934bd0d_35 .day 16, check_27bf1934bd0d_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第四十六条　违反本条例第十一条第一款规定，建设单位未按照国家和省有关规定在工程初步设计阶段以及开工前组织有关单位、专家对设计单位出具的安全风险评估报告进行评审的，责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_27bf1934bd0d_46 := inBand 10000000 30000000
theorem rule_27bf1934bd0d_46 (fen : Nat) :
    check_27bf1934bd0d_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_27bf1934bd0d_46 9999999, check_27bf1934bd0d_46 10000000, check_27bf1934bd0d_46 30000000, check_27bf1934bd0d_46 30000001) =
    (false, true, true, false) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第四十八条　违反本条例第十八条规定，初步设计单位未按照国家和省有关规定对桥梁、隧道、高边坡、深基坑、通航建筑物、大型临时围堰等工程进行安全风险评估，对存在重大工程质量与安全风险的部位未进行专项设计、未提出应对措施的，责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_27bf1934bd0d_48 := inBand 10000000 30000000
theorem rule_27bf1934bd0d_48 (fen : Nat) :
    check_27bf1934bd0d_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_27bf1934bd0d_48 9999999, check_27bf1934bd0d_48 10000000, check_27bf1934bd0d_48 30000000, check_27bf1934bd0d_48 30000001) =
    (false, true, true, false) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第四十九条　违反本条例第二十四条第一款规定，施工单位未按照国家和省有关规定对桥梁、隧道、高边坡、深基坑、通航建筑物、大型临时围堰等工程开展施工安全风险评估的，责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_27bf1934bd0d_49 := inBand 10000000 30000000
theorem rule_27bf1934bd0d_49 (fen : Nat) :
    check_27bf1934bd0d_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_27bf1934bd0d_49 9999999, check_27bf1934bd0d_49 10000000, check_27bf1934bd0d_49 30000000, check_27bf1934bd0d_49 30000001) =
    (false, true, true, false) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第五十条　违反本条例第二十七条规定，施工单位未对隧道开挖、梁板架设、沉箱安装、水下爆破等风险较大的施工工序实行项目负责人带班生产制度的，责令限期改正；逾期不改正的，责令停工整顿，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_27bf1934bd0d_50 := inBand 2000000 5000000
theorem rule_27bf1934bd0d_50 (fen : Nat) :
    check_27bf1934bd0d_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_27bf1934bd0d_50 1999999, check_27bf1934bd0d_50 2000000, check_27bf1934bd0d_50 5000000, check_27bf1934bd0d_50 5000001) =
    (false, true, true, false) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第五十一条　监理单位有下列情形之一的，按照下列规定进行处罚：
（一）违反本条例第三十二条第三款规定，监理人员同时担任两个以上监理合同段的监理工作的，责令限期改正；逾期不改正的，对监理单位每人每次处二万元以上五万元以下的罚款；情节严重的，对监理单位每人每次处五万元以上二十万元以下的罚款；
（二）违反本条例第三十三条第一项、第二项规定，对应当审查的内容未进行审查，或者对危险性较大的工程未编制专项监理细则的，责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款；
（三）违反本条例第三十三条第三项规定，未监督施工组织设计和专项施工方案实施的，责令限期改正；逾期不改正的，处二万元以上五万元以下的罚款。
任一情形 · 「监理单位有下列情形之一的，按照下列规定进行处罚：」
-/
def check_27bf1934bd0d_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_27bf1934bd0d_51 (x1 x2 x3 : Bool) :
    check_27bf1934bd0d_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_27bf1934bd0d_51, and_assoc]
example : (check_27bf1934bd0d_51 false false false, check_27bf1934bd0d_51 false false true, check_27bf1934bd0d_51 true false false) =
    (false, true, true) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第五十二条　违反本条例第三十四条规定，试验检测单位出具虚假试验检测数据的，没收违法所得；违法所得在十万元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得不足十万元的，单处或者并处十万元以上二十万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_27bf1934bd0d_52 := inBand 10000000 20000000
theorem rule_27bf1934bd0d_52 (fen : Nat) :
    check_27bf1934bd0d_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_27bf1934bd0d_52 9999999, check_27bf1934bd0d_52 10000000, check_27bf1934bd0d_52 20000000, check_27bf1934bd0d_52 20000001) =
    (false, true, true, false) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文
第二十七条　经营性人力资源服务机构开展人力资源供求信息的收集和发布、就业和创业指导、人力资源管理咨询、人力资源测评、人力资源培训、承接人力资源服务外包等人力资源服务业务的，应当自开展业务之日起十五日内向其所在地的县级人民政府人力资源和社会保障主管部门备案。
备案事项格式文本、备案材料、备案方式、办理时限等应当在行政许可受理窗口和政务服务平台进行公示告知。
经营性人力资源服务机构应当对所提交材料的真实性、合法性负责。县级人民政府人力资源和社会保障主管部门应当自收到经营性人力资源服务机构备案申请之日起三个工作日内予以备案并向社会公示。经营性人力资源服务机构要求出具书面回执的，应当出具书面回执。
日数余量 · 「自开展业务之日起十五日内」
-/
def check_c2c209d22cd7_27 := remaining .day 15
theorem rule_c2c209d22cd7_27 (used : Nat) :
    (∃ r : Int, check_c2c209d22cd7_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c2c209d22cd7_27 .day 14, check_c2c209d22cd7_27 .day 15, check_c2c209d22cd7_27 .day 16, check_c2c209d22cd7_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文
第二十九条　经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当自企业变更登记或者注销登记办理完毕之日起十五日内，书面报告其所在地的县级人民政府人力资源和社会保障主管部门。
县级人民政府人力资源和社会保障主管部门应当自收到经营性人力资源服务机构办理变更或者注销的书面报告之日起三个工作日内办理变更或者注销手续，并向社会公示。
日数余量 · 「自企业变更登记或者注销登记办理完毕之日起十五日内」
-/
def check_c2c209d22cd7_29 := remaining .day 15
theorem rule_c2c209d22cd7_29 (used : Nat) :
    (∃ r : Int, check_c2c209d22cd7_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c2c209d22cd7_29 .day 14, check_c2c209d22cd7_29 .day 15, check_c2c209d22cd7_29 .day 16, check_c2c209d22cd7_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文
第三十二条　用人单位招聘人员，不得有下列行为：
（一）提供、发布虚假或者违法的招聘信息；
（二）扣押求职者的居民身份证等证件；
（三）以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物；
（四）招用未满法定年龄或者无合法身份证件等法律、法规规定不得招用的人员；
（五）泄露或者违法使用求职者个人信息；
（六）以招聘人员为名牟取不正当利益或者进行其他违法活动；
（七）法律、法规禁止的其他行为。
禁止行为 · 「用人单位招聘人员，不得有下列行为：」
-/
def check_c2c209d22cd7_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c2c209d22cd7_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c2c209d22cd7_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c2c209d22cd7_32, and_assoc]
example : (check_c2c209d22cd7_32 false false false false false false false, check_c2c209d22cd7_32 false false false false false false true, check_c2c209d22cd7_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文
第三十六条　人力资源服务机构开展人力资源服务，不得有下列行为：
（一）发布虚假或者违法的求职、招聘信息；
（二）伪造、涂改、出租、出借或者转让人力资源服务许可证；
（三）为无合法身份证件的求职者或者无合法证照的用人单位提供人力资源服务；
（四）介绍法律、法规禁止招用的人员就业；
（五）介绍求职者从事法律、法规禁止从事的职业；
（六）扣押求职者的居民身份证等证件，或者向求职者收取押金；
（七）非法收集、存储、使用、加工、传输、买卖、提供、公开求职者个人信息；
（八）泄露、违法使用在业务活动中知悉的用人单位商业秘密；
（九）采取欺诈、暴力、胁迫、诱导或者其他不正当手段进行人力资源服务活动；
（十）以开展人力资源服务为名牟取不正当利益或者进行其他违法活动；
（十一）其他违反法律、法规规定的行为。
禁止行为 · 「人力资源服务机构开展人力资源服务，不得有下列行为：」
-/
def check_c2c209d22cd7_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_c2c209d22cd7_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_c2c209d22cd7_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_c2c209d22cd7_36, and_assoc]
example : (check_c2c209d22cd7_36 false false false false false false false false false false false, check_c2c209d22cd7_36 false false false false false false false false false false true, check_c2c209d22cd7_36 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文
第五十一条　违反本条例第二十五条第一款规定，未经许可擅自从事职业中介活动的，由人力资源和社会保障主管部门予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
违反本条例第二十七条第一款规定，开展人力资源服务业务未备案，违反本条例第二十八条第一款、第二十九条第一款规定，设立分支机构、办理变更或者注销登记未书面报告的，依据国家有关规定予以处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c2c209d22cd7_51 := inBand 1000000 5000000
theorem rule_c2c209d22cd7_51 (fen : Nat) :
    check_c2c209d22cd7_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c2c209d22cd7_51 999999, check_c2c209d22cd7_51 1000000, check_c2c209d22cd7_51 5000000, check_c2c209d22cd7_51 5000001) =
    (false, true, true, false) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文
第五十三条　违反本条例第三十七条规定，未明示有关事项，违反本条例第三十八条规定，未建立健全内部制度或者保存服务台账，违反本条例第四十七条规定，未提交经营情况年度报告的，由人力资源和社会保障主管部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_c2c209d22cd7_53 := inBand 500000 1000000
theorem rule_c2c209d22cd7_53 (fen : Nat) :
    check_c2c209d22cd7_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c2c209d22cd7_53 499999, check_c2c209d22cd7_53 500000, check_c2c209d22cd7_53 1000000, check_c2c209d22cd7_53 1000001) =
    (false, true, true, false) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文
第五十五条　人力资源和社会保障主管部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可决定的；
（二）在办理行政许可或者备案、实施监督检查中，索取或者收受他人财物，或者谋取其他利益的；
（三）不依法履行职责或者监督不力，造成严重后果的；
（四）收到投诉举报不及时调查处理的；
（五）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「人力资源和社会保障主管部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法给予处分：」
-/
def check_c2c209d22cd7_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c2c209d22cd7_55 (x1 x2 x3 x4 x5 : Bool) :
    check_c2c209d22cd7_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c2c209d22cd7_55, and_assoc]
example : (check_c2c209d22cd7_55 false false false false false, check_c2c209d22cd7_55 false false false false true, check_c2c209d22cd7_55 true false false false false) =
    (false, true, true) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第二十一条　企业工会主席、副主席任期未满的，不得随意调动其工作或者解除其劳动合同。确因工作需要调动或者解除劳动合同的，应当事先征得本级工会委员会和上一级工会的同意。上一级工会应当在接到征求意见书后三十日内作出书面答复；逾期不答复的，视为同意。
企业工会专职主席、副主席或者委员自任职之日起，其劳动合同期限自动延长，延长期限相当于其任职期间；非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任期期满。但是，任职期间个人严重过失或者达到法定退休年龄的除外。
日数余量 · 「三十日内」
-/
def check_12f2dd1ceadb_21 := remaining .day 30
theorem rule_12f2dd1ceadb_21 (used : Nat) :
    (∃ r : Int, check_12f2dd1ceadb_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_12f2dd1ceadb_21 .day 29, check_12f2dd1ceadb_21 .day 30, check_12f2dd1ceadb_21 .day 31, check_12f2dd1ceadb_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第二十九条　企业在制定、修改或者决定有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项时，应当经职工代表大会或者全体职工讨论，提出方案和意见，与企业工会或者职工代表平等协商确定。
企业工会认为企业的规章制度和重大事项决定在实施过程中不适当的，有权向企业提出。企业应当进行研究并于七日内与企业工会协商，修改完善规章制度和重大事项。
企业依照法定情形需要裁减人员二十人以上或者裁减不足二十人但占企业职工总数百分之十以上的，应当提前三十日向企业工会或者全体职工说明情况，听取企业工会或者职工的意见后，裁减人员方案经向人力资源和社会保障主管部门报告，可以裁减人员。
企业因不可抗力生产经营遇到重大困难的，企业工会应当引导职工与企业就工资支付、工作时间、休息休假等问题进行平等协商，帮助企业解决劳动关系问题，维护企业正常生产经营秩序。
日数余量 · 「七日内」
-/
def check_12f2dd1ceadb_29 := remaining .day 7
theorem rule_12f2dd1ceadb_29 (used : Nat) :
    (∃ r : Int, check_12f2dd1ceadb_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_12f2dd1ceadb_29 .day 6, check_12f2dd1ceadb_29 .day 7, check_12f2dd1ceadb_29 .day 8, check_12f2dd1ceadb_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第三十一条　企业工会应当设立工会劳动法律监督委员会或者工会劳动法律监督员，依法对企业遵守劳动法律、法规、规章的情况进行监督。
企业确有违反劳动法律、法规、规章行为的，工会劳动法律监督委员会或者企业工会应当与企业沟通协商，督促其改正。拒不改正的，工会劳动法律监督委员会或者企业工会可以发出《工会劳动法律监督意见书》，要求企业及时改正。企业接到《工会劳动法律监督意见书》后，应当在三十日内作出处理，并将处理情况书面告知工会劳动法律监督委员会或者企业工会。
企业逾期不告知处理情况或者拒不改正违法行为的，所在地的地方总工会或者产业工会可以向有管辖权的县级以上人民政府有关部门提出《工会劳动法律监督建议书》，提请县级以上人民政府有关部门处理。
日数余量 · 「三十日内」
-/
def check_12f2dd1ceadb_31 := remaining .day 30
theorem rule_12f2dd1ceadb_31 (used : Nat) :
    (∃ r : Int, check_12f2dd1ceadb_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_12f2dd1ceadb_31 .day 29, check_12f2dd1ceadb_31 .day 30, check_12f2dd1ceadb_31 .day 31, check_12f2dd1ceadb_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第四十三条　企业违反本条例规定，有下列情形之一的，企业工会可以向县级以上地方总工会反映，由县级以上地方总工会提请人民政府责令改正，依法处理：
（一）擅自将依法建立的工会组织撤销、合并，或者将工会组织及其机构归属于其他部门的；
（二）妨碍企业工会组织职工通过职工（代表）大会和其他形式依法行使民主权利的；
（三）无正当理由拒绝进行平等协商、签订集体合同，阻挠上级工会帮助、指导企业工会推行平等协商、签订集体合同的；
（四）其他妨碍企业工会依法履行职责的行为。
任一情形 · 「企业违反本条例规定，有下列情形之一的，企业工会可以向县级以上地方总工会反映，由县级以上地方总工会提请人民政府责令改正，依法处理：」
-/
def check_12f2dd1ceadb_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_12f2dd1ceadb_43 (x1 x2 x3 x4 : Bool) :
    check_12f2dd1ceadb_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_12f2dd1ceadb_43, and_assoc]
example : (check_12f2dd1ceadb_43 false false false false, check_12f2dd1ceadb_43 false false false true, check_12f2dd1ceadb_43 true false false false) =
    (false, true, true) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第十九条　职工方和企业方均可以提出工资集体协商的要求。
职工方开展工资集体协商，工会应当给予帮助和指导。企业工会可以在听取职工意见的基础上向企业方发出协商意向书；企业尚未建立工会的，上级工会可以在听取职工意见的基础上代为向企业方发出协商意向书。
一方提出工资集体协商要求的，应当向另一方提交包含本方协商代表、协商时间、地点、内容等事项的协商意向书；另一方应当自收到协商意向书之日起二十日内予以书面回复，无正当理由不得拒绝进行工资集体协商。
职工方和企业方依法开展工资集体协商的，双方应当自一方收到协商意向书之日起六十日内订立工资集体合同。
日数余量 · 「自收到协商意向书之日起二十日内」
-/
def check_835ef11d152a_19 := remaining .day 20
theorem rule_835ef11d152a_19 (used : Nat) :
    (∃ r : Int, check_835ef11d152a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_835ef11d152a_19 .day 19, check_835ef11d152a_19 .day 20, check_835ef11d152a_19 .day 21, check_835ef11d152a_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第二十三条　县级以上人民政府人力资源和社会保障主管部门应当自收到工资集体合同文本以及相关材料之日起十五日内,就工资集体协商双方代表资格、工资集体合同的内容和工资集体协商的程序向双方送达工资集体合同书面意见。
工资集体合同书面意见对工资集体合同无异议的,工资集体合同即行生效；协商双方在十五日内未收到县级以上人民政府人力资源和社会保障主管部门书面意见的，视为县级以上人民政府人力资源和社会保障主管部门无异议，该工资集体合同即行生效。
工资集体合同书面意见对工资集体合同提出异议的,工资集体协商双方应当对提出异议的内容重新依法协商，并将修改后的工资集体合同文本报送县级以上人民政府人力资源和社会保障主管部门。
日数余量 · 「自收到工资集体合同文本以及相关材料之日起十五日内」
-/
def check_835ef11d152a_23 := remaining .day 15
theorem rule_835ef11d152a_23 (used : Nat) :
    (∃ r : Int, check_835ef11d152a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_835ef11d152a_23 .day 14, check_835ef11d152a_23 .day 15, check_835ef11d152a_23 .day 16, check_835ef11d152a_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第二十四条　工资集体合同生效后，企业应当在五日内向本企业全体职工公布，职工方应当同时报送上级工会。
日数余量 · 「五日内」
-/
def check_835ef11d152a_24 := remaining .day 5
theorem rule_835ef11d152a_24 (used : Nat) :
    (∃ r : Int, check_835ef11d152a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_835ef11d152a_24 .day 4, check_835ef11d152a_24 .day 5, check_835ef11d152a_24 .day 6, check_835ef11d152a_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第二十六条　变更工资集体合同的,应当依照本条例规定的工资集体协商程序办理,并报送县级以上人民政府人力资源和社会保障主管部门。
解除工资集体合同的,企业应当自工资集体合同解除之日起七日内报送县级以上人民政府人力资源和社会保障主管部门备案。
职工方可以将变更或者解除工资集体合同的情况，书面报告上级工会。
日数余量 · 「自工资集体合同解除之日起七日内」
-/
def check_835ef11d152a_26 := remaining .day 7
theorem rule_835ef11d152a_26 (used : Nat) :
    (∃ r : Int, check_835ef11d152a_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_835ef11d152a_26 .day 6, check_835ef11d152a_26 .day 7, check_835ef11d152a_26 .day 8, check_835ef11d152a_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第三十四条　县级以上人民政府人力资源和社会保障主管部门协调处理工资集体协商争议应当自受理之日起三十日内处理完毕。争议复杂需要延期的,经县级以上人民政府人力资源和社会保障主管部门负责人批准，可以延长十五日，并向争议双方书面说明延期理由。
日数余量 · 「自受理之日起三十日内」
-/
def check_835ef11d152a_34 := remaining .day 30
theorem rule_835ef11d152a_34 (used : Nat) :
    (∃ r : Int, check_835ef11d152a_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_835ef11d152a_34 .day 29, check_835ef11d152a_34 .day 30, check_835ef11d152a_34 .day 31, check_835ef11d152a_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第三十五条　因履行工资集体合同发生争议,
双方经协商解决不成的，可以依法向劳动争议仲裁机构申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
日数余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def check_835ef11d152a_35 := remaining .day 15
theorem rule_835ef11d152a_35 (used : Nat) :
    (∃ r : Int, check_835ef11d152a_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_835ef11d152a_35 .day 14, check_835ef11d152a_35 .day 15, check_835ef11d152a_35 .day 16, check_835ef11d152a_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第三十六条　企业违反本条例规定,有下列情形之一的,由县级以上人民政府人力资源和社会保障主管部门给予警告,并责令限期改正：
（一）无正当理由拒绝或者故意拖延工资集体协商的；
（二）无正当理由拒绝提供或者不如实提供与工资集体协商有关的情况和资料，或者无正当理由拒绝向工资集体协商代表提供履行代表职责所必要的工作时间和工作条件，造成无法签订、履行、变更和解除工资集体合同的；
（三）未按照规定将工资集体合同报送县级以上人民政府人力资源和社会保障主管部门的。
有前款第一项、第二项情形之一，拒不改正的，由县级以上人民政府人力资源和社会保障主管部门予以通报批评；情节严重的，将其记入企业劳动保障守法诚信档案，档案纳入政务公开的范围，可以对企业处以二千元以上二万元以下罚款，并可以对其直接负责的主管人员和其他直接责任人员处以一千元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_835ef11d152a_36 := inBand 200000 2000000
theorem rule_835ef11d152a_36 (fen : Nat) :
    check_835ef11d152a_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_835ef11d152a_36 199999, check_835ef11d152a_36 200000, check_835ef11d152a_36 2000000, check_835ef11d152a_36 2000001) =
    (false, true, true, false) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第三十八条　工会对企业违反本条例规定的行为，可以要求企业予以改正，企业应当在十五日内改正并作出书面答复；逾期不改正的，工会可以向县级以上人民政府人力资源和社会保障主管部门提出处理意见和建议。
日数余量 · 「十五日内」
-/
def check_835ef11d152a_38 := remaining .day 15
theorem rule_835ef11d152a_38 (used : Nat) :
    (∃ r : Int, check_835ef11d152a_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_835ef11d152a_38 .day 14, check_835ef11d152a_38 .day 15, check_835ef11d152a_38 .day 16, check_835ef11d152a_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第十七条　行政机关对企业进行检查结束后，应当自检查结束之日起十五个工作日内向被检查企业出具书面意见，并将书面意见抄送企业所在地的人民政府企业负担监督主管部门和上级部门。
行政机关对企业进行检查，应当将检查的情况和处理结果予以记录，由检查人员签字后归档。企业和公众有权查阅行政机关的检查记录，但涉及国家秘密、商业秘密的除外。
县级以上人民政府企业负担监督主管部门应当根据情况，将检查资料提供给有关行政机关。有关行政机关对能够利用的检查资料应当加以利用，避免重复检查。
工作日数余量 · 「自检查结束之日起十五个工作日内」
-/
def check_9c6fca3bdf23_17 := remaining .workday 15
theorem rule_9c6fca3bdf23_17 (used : Nat) :
    (∃ r : Int, check_9c6fca3bdf23_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_9c6fca3bdf23_17 .workday 14, check_9c6fca3bdf23_17 .workday 15, check_9c6fca3bdf23_17 .workday 16, check_9c6fca3bdf23_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第十九条　禁止下列增加企业负担的行为：
（一）向企业摊派、强迫赞助；
（二）要求企业无偿或者廉价提供劳务、无偿或者廉价占用企业财物；
（三）强迫企业刊登广告、发布有偿新闻，或者订购报刊、图书、音像制品；
（四）强迫企业出资编写名录、年鉴、画册等图书资料；
（五）强迫企业参加学会、协会、研究会等社会团体；
（六）强迫企业派员参加法律、法规或者规章规定之外的各类培训班、学习班等；
（七）将应当由企业自主选择的咨询、评估、检测等中介服务变为强制性指定服务，向企业收取费用；
（八）强迫企业参加法律、法规、规章规定之外的考核、达标、升级、评优等活动；
（九）违法增加企业负担的其他行为。
禁止行为 · 「禁止下列增加企业负担的行为：」
-/
def check_9c6fca3bdf23_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9c6fca3bdf23_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9c6fca3bdf23_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9c6fca3bdf23_19, and_assoc]
example : (check_9c6fca3bdf23_19 false false false false false false false false false, check_9c6fca3bdf23_19 false false false false false false false false true, check_9c6fca3bdf23_19 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第二十二条　县级以上人民政府企业负担监督主管部门，或者有关行政机关应当自收到投诉、举报之日起五个工作日内作出受理或者不予受理的决定，对不予受理的，应当说明理由。对不属于本机关管辖的投诉、举报，应当告知投诉、举报人向有监督管理权限的行政机关投诉、举报。
对可以通过行政复议或者行政诉讼解决的投诉，有关行政机关应当告知投诉人依法申请行政复议，或者提起行政诉讼。
工作日数余量 · 「自收到投诉、举报之日起五个工作日内」
-/
def check_9c6fca3bdf23_22 := remaining .workday 5
theorem rule_9c6fca3bdf23_22 (used : Nat) :
    (∃ r : Int, check_9c6fca3bdf23_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9c6fca3bdf23_22 .workday 4, check_9c6fca3bdf23_22 .workday 5, check_9c6fca3bdf23_22 .workday 6, check_9c6fca3bdf23_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第二十四条　投诉、举报人对行政机关作出的处理决定不服的，可以自收到答复之日起三十个工作日内向本级人民政府，或者其上一级行政机关申请复查。复查机关应当自收到复查申请之日起三十个工作日内作出复查决定，并书面告知投诉、举报人。
上级行政机关发现下级行政机关对举报、投诉事项的处理确有错误的，可以直接处理或者责令下级行政机关重新处理。
工作日数余量 · 「自收到答复之日起三十个工作日内」
-/
def check_9c6fca3bdf23_24 := remaining .workday 30
theorem rule_9c6fca3bdf23_24 (used : Nat) :
    (∃ r : Int, check_9c6fca3bdf23_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_9c6fca3bdf23_24 .workday 29, check_9c6fca3bdf23_24 .workday 30, check_9c6fca3bdf23_24 .workday 31, check_9c6fca3bdf23_24 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第二十六条　行政机关有下列行为之一的，由县级以上人民政府企业负担监督主管部门督促其纠正违法行为，并由监察机关或者上级机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反规定，擅自对企业进行检查的；
（二）违法向被检查企业收取检查费用或者将检查费用转嫁给企业的。
任一情形 · 「行政机关有下列行为之一的，由县级以上人民政府企业负担监督主管部门督促其纠正违法行为，并由监察机关或者上级机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9c6fca3bdf23_26 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9c6fca3bdf23_26 (x1 x2 : Bool) :
    check_9c6fca3bdf23_26 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9c6fca3bdf23_26]
example : (check_9c6fca3bdf23_26 false false, check_9c6fca3bdf23_26 false true, check_9c6fca3bdf23_26 true false) =
    (false, true, true) := by decide

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文
第七十条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_abfeea60a4d5_70 := reached 20210101
theorem rule_abfeea60a4d5_70 (d : Nat) (h : check_abfeea60a4d5_70 d) (later : Nat) (le : d ≤ later) :
    check_abfeea60a4d5_70 later := reached_later h le
example : ¬ check_abfeea60a4d5_70 20201231 ∧ check_abfeea60a4d5_70 20210101 := by
  unfold check_abfeea60a4d5_70 reached
  decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第十四条　申报江西传统村落，由所在地县级人民政府提出申请，由省人民政府住房和城乡建设主管部门会同文化和旅游（文物）等有关部门组织专家进行评估论证，提出审查意见，并报省人民政府批准。江西传统村落经批准后，省人民政府住房和城乡建设主管部门应当自批准之日起二十日内向社会公布。
江西传统村落的评审认定程序和评价指标体系，由省人民政府住房和城乡建设主管部门会同文化和旅游（文物）主管部门制定。
申报中国传统村落，按照国家规定的程序与条件，从已批准公布的江西传统村落名录中推荐。
日数余量 · 「自批准之日起二十日内」
-/
def check_ec49ceb88006_14 := remaining .day 20
theorem rule_ec49ceb88006_14 (used : Nat) :
    (∃ r : Int, check_ec49ceb88006_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ec49ceb88006_14 .day 19, check_ec49ceb88006_14 .day 20, check_ec49ceb88006_14 .day 21, check_ec49ceb88006_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第十九条　传统村落保护发展规划经批准后，所在地县级人民政府应当自批准之日起二十日内向社会公布，并报省人民政府住房和城乡建设主管部门备案。所在地县级人民政府应当在传统村落的公共场所设置展示牌，公示本传统村落保护发展规划。
经依法批准的传统村落保护发展规划，不得擅自修改。有下列情形之一确需修改的，所在地县级人民政府应当按照原制定程序编制、报批、公布和备案：
（一）保护范围内的历史文化遗产、环境发生重大变化的；
（二）传统村落发展定位、发展途径发生变更的；
（三）经县级以上人民政府评估论证需调整的；
（四）传统村落保护发展规划批准机关认为应当修改的其他情形。
任一情形 · 「有下列情形之一确需修改的，所在地县级人民政府应当按照原制定程序编制、报批、公布和备案：」
-/
def check_ec49ceb88006_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ec49ceb88006_19 (x1 x2 x3 x4 : Bool) :
    check_ec49ceb88006_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ec49ceb88006_19, and_assoc]
example : (check_ec49ceb88006_19 false false false false, check_ec49ceb88006_19 false false false true, check_ec49ceb88006_19 true false false false) =
    (false, true, true) := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第四十八条　县级以上人民政府及其有关部门有下列行为之一的，由上级人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照法定程序组织编制传统村落保护发展规划的；
（二）未按照法定程序报批传统村落保护发展规划的；
（三）擅自修改依法批准的传统村落保护发展规划的；
（四）未依法将批准的传统村落保护发展规划予以公布的。
任一情形 · 「县级以上人民政府及其有关部门有下列行为之一的，由上级人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_ec49ceb88006_48 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ec49ceb88006_48 (x1 x2 x3 x4 : Bool) :
    check_ec49ceb88006_48 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ec49ceb88006_48, and_assoc]
example : (check_ec49ceb88006_48 false false false false, check_ec49ceb88006_48 false false false true, check_ec49ceb88006_48 true false false false) =
    (false, true, true) := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第五十条　违反本条例第二十五条规定的，由县级人民政府自然资源、住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处十万元以上二十万元以下罚款，对个人并处一万元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_ec49ceb88006_50 := inBand 10000000 20000000
theorem rule_ec49ceb88006_50 (fen : Nat) :
    check_ec49ceb88006_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_ec49ceb88006_50 9999999, check_ec49ceb88006_50 10000000, check_ec49ceb88006_50 20000000, check_ec49ceb88006_50 20000001) =
    (false, true, true, false) := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第五十一条　违反本条例第二十八条第二款规定的，由县级人民政府住房和城乡建设主管部门责令改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ec49ceb88006_51 := inBand 1000000 5000000
theorem rule_ec49ceb88006_51 (fen : Nat) :
    check_ec49ceb88006_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ec49ceb88006_51 999999, check_ec49ceb88006_51 1000000, check_ec49ceb88006_51 5000000, check_ec49ceb88006_51 5000001) =
    (false, true, true, false) := by decide

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文
第二十二条　违反本条例第二十条规定，在禁止使用粘土砖的城市规划区内使用粘土砖的，由新型墙体材料主管部门按照下列规定分别进行处罚：
（一）建设单位强令设计单位设计使用粘土砖的，或者设计单位违反国家和本省的建筑设计标准设计使用粘土砖的，责令改正，并对责任单位按合同约定设计费一倍以上二倍以下处以罚款。
（二）建设单位强令施工单位使用粘土砖的，责令限期改正；逾期不改正的，按粘土砖用量，对责任单位处以每立方米二百元以上四百元以下罚款。
罚款区间 · 「二百元以上四百元以下罚款」
-/
def check_5d2f0703a737_22 := inBand 20000 40000
theorem rule_5d2f0703a737_22 (fen : Nat) :
    check_5d2f0703a737_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 20000 :=
  offset_iff 20000 40000 fen (by decide)
example : (check_5d2f0703a737_22 19999, check_5d2f0703a737_22 20000, check_5d2f0703a737_22 40000, check_5d2f0703a737_22 40001) =
    (false, true, true, false) := by decide

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文
第九条　本条例规定应当使用散装水泥、预拌混凝土的水泥制品生产企业和工程建设项目，有下列情形之一的，可以使用袋装水泥或者现场搅拌混凝土：
（一）需要使用特种类型水泥的；
（二）施工现场五十公里以内没有散装水泥供应的或者三十公里以内没有预拌混凝土供应的；
（三）散装水泥、预拌混凝土运输工具无法到达作业现场的；
（四）水泥使用总量不超过三十吨的；
（五）工程建设项目混凝土累计使用总量在五百立方米以下或者一次性使用混凝土量在五十立方米以下的。
任一情形 · 「本条例规定应当使用散装水泥、预拌混凝土的水泥制品生产企业和工程建设项目，有下列情形之一的，可以使用袋装水泥或者现场搅拌混凝土：」
-/
def check_e9342f51833b_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e9342f51833b_9 (x1 x2 x3 x4 x5 : Bool) :
    check_e9342f51833b_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e9342f51833b_9, and_assoc]
example : (check_e9342f51833b_9 false false false false false, check_e9342f51833b_9 false false false false true, check_e9342f51833b_9 true false false false false) =
    (false, true, true) := by decide

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文
第十八条　县级以上人民政府工业和信息化主管部门以及其他有关部门违反本条例规定有下列行为之一的，由其上级行政机关或者监察机关责令改正，给予通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法履行监督管理职责的；
（二）收到有关违法行为的投诉举报，未依法处理的；
（三）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「县级以上人民政府工业和信息化主管部门以及其他有关部门违反本条例规定有下列行为之一的，由其上级行政机关或者监察机关责令改正，给予通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_e9342f51833b_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e9342f51833b_18 (x1 x2 x3 : Bool) :
    check_e9342f51833b_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e9342f51833b_18, and_assoc]
example : (check_e9342f51833b_18 false false false, check_e9342f51833b_18 false false true, check_e9342f51833b_18 true false false) =
    (false, true, true) := by decide

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文
第三十条　违反本条例规定，在科技成果转化过程中弄虚作假，采取欺骗手段获取奖励和荣誉称号、诈骗钱财、非法牟利的，责令改正，没收违法所得，并处违法所得一倍以上三倍以下罚款；没有违法所得的，处以一千元以上一万元以下罚款；并由政府有关部门取消该奖励和荣誉称号。给他人造成经济损失的，依法承担民事赔偿责任。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_496b06ea21d0_30 := inBand 100000 1000000
theorem rule_496b06ea21d0_30 (fen : Nat) :
    check_496b06ea21d0_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_496b06ea21d0_30 99999, check_496b06ea21d0_30 100000, check_496b06ea21d0_30 1000000, check_496b06ea21d0_30 1000001) =
    (false, true, true, false) := by decide

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文
第三十一条　违反本条例规定，对科技成果进行检测或者价值评估，故意提供虚假检测结果或者评估证明的，责令改正，予以警告，没收违法所得，并对检测组织者或者评估机构处以违法所得一倍以上五倍以下罚款；没有违法所得的，处以二千元以上二万元以下罚款；情节严重的，依法吊销营业执照和资格证书。给他人造成经济损失的，依法承担民事赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_496b06ea21d0_31 := inBand 200000 2000000
theorem rule_496b06ea21d0_31 (fen : Nat) :
    check_496b06ea21d0_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_496b06ea21d0_31 199999, check_496b06ea21d0_31 200000, check_496b06ea21d0_31 2000000, check_496b06ea21d0_31 2000001) =
    (false, true, true, false) := by decide

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文
第二十一条　违反本条例第十条规定，超开采总量控制指标进行保护性矿种生产或者将保护性矿种开采总量控制指标转让给他人的，由县级以上人民政府自然资源主管部门责令改正，没收矿产品和违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8c0f1066c9fe_21 := inBand 1000000 5000000
theorem rule_8c0f1066c9fe_21 (fen : Nat) :
    check_8c0f1066c9fe_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8c0f1066c9fe_21 999999, check_8c0f1066c9fe_21 1000000, check_8c0f1066c9fe_21 5000000, check_8c0f1066c9fe_21 5000001) =
    (false, true, true, false) := by decide

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文
第二十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府自然资源主管部门责令改正，没收矿产品和违法所得，可以并处违法所得百分之二十以上百分之五十以下罚款：
（一）选冶矿生产企业选冶无采矿许可证的单位、个人开采的保护性矿种矿产品的；
（二）指定的收购单位收购无采矿许可证和无计划开采凭证的单位、个人开采的保护性矿种矿产品的；
（三）销售无采矿许可证和无开采计划凭证开采的保护性矿种矿产品的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府自然资源主管部门责令改正，没收矿产品和违法所得，可以并处违法所得百分之二十以上百分之五十以下罚款：」
-/
def check_8c0f1066c9fe_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8c0f1066c9fe_23 (x1 x2 x3 : Bool) :
    check_8c0f1066c9fe_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8c0f1066c9fe_23, and_assoc]
example : (check_8c0f1066c9fe_23 false false false, check_8c0f1066c9fe_23 false false true, check_8c0f1066c9fe_23 true false false) =
    (false, true, true) := by decide

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文
第二十四条　违反本条例规定，运输无采矿许可证和无开采计划凭证开采的保护性矿种矿产品的，由县级以上人民政府自然资源主管部门责令停止运输，对运输人处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8c0f1066c9fe_24 := inBand 50000 200000
theorem rule_8c0f1066c9fe_24 (fen : Nat) :
    check_8c0f1066c9fe_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8c0f1066c9fe_24 49999, check_8c0f1066c9fe_24 50000, check_8c0f1066c9fe_24 200000, check_8c0f1066c9fe_24 200001) =
    (false, true, true, false) := by decide

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文
第二十二条　禁止任何单位和个人实施下列行为：
(一)生产、经营使用候鸟及其制品制作的食品，食用或者为食用购买候鸟及其制品；
(二)为违法出售、购买、利用候鸟及其制品或者禁止使用的猎捕工具提供交易平台和交易服务；
(三)为出售、购买、利用候鸟或者禁止使用的猎捕工具发布广告；
(四)为违法出售、购买、利用候鸟制品发布广告；
(五)法律法规规定的其他破坏候鸟资源的行为。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_8654a3aeaf9c_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8654a3aeaf9c_22 (x1 x2 x3 x4 x5 : Bool) :
    check_8654a3aeaf9c_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8654a3aeaf9c_22, and_assoc]
example : (check_8654a3aeaf9c_22 false false false false false, check_8654a3aeaf9c_22 false false false false true, check_8654a3aeaf9c_22 true false false false false) =
    (false, true, true) := by decide

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文
第四十八条　违反本条例规定，破坏、偷盗候鸟保护设施、设备的，依法承担相应的赔偿责任，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究刑事责任。
违反本条例规定，擅自占用或者移动候鸟保护设施、设备的，由县级以上人民政府林业主管部门责令恢复原状，并对个人处二百元以上一千元以下的罚款，对单位处五千元以上一万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_8654a3aeaf9c_48 := inBand 20000 100000
theorem rule_8654a3aeaf9c_48 (fen : Nat) :
    check_8654a3aeaf9c_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8654a3aeaf9c_48 19999, check_8654a3aeaf9c_48 20000, check_8654a3aeaf9c_48 100000, check_8654a3aeaf9c_48 100001) =
    (false, true, true, false) := by decide

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文
第四十九条　违反本条例规定，在候鸟重要栖息地、候鸟集中分布区和自然保护区使用无人飞行器等拍摄候鸟，干扰候鸟正常栖息活动的，或者惊吓、驱赶候鸟以及实施其他严重干扰候鸟正常栖息活动的行为的，由县级以上人民政府林业主管部门责令改正，并可以根据情节轻重处五百元以上二千元以下的罚款。造成候鸟伤亡的，依照有关法律、法规的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_8654a3aeaf9c_49 := inBand 50000 200000
theorem rule_8654a3aeaf9c_49 (fen : Nat) :
    check_8654a3aeaf9c_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8654a3aeaf9c_49 49999, check_8654a3aeaf9c_49 50000, check_8654a3aeaf9c_49 200000, check_8654a3aeaf9c_49 200001) =
    (false, true, true, false) := by decide

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文
第二十六条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_826a7469f3cf_26 := reached 20240601
theorem rule_826a7469f3cf_26 (d : Nat) (h : check_826a7469f3cf_26 d) (later : Nat) (le : d ≤ later) :
    check_826a7469f3cf_26 later := reached_later h le
example : ¬ check_826a7469f3cf_26 20240531 ∧ check_826a7469f3cf_26 20240601 := by
  unfold check_826a7469f3cf_26 reached
  decide

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文
第五十七条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_4043d8a9983f_57 := reached 20211001
theorem rule_4043d8a9983f_57 (d : Nat) (h : check_4043d8a9983f_57 d) (later : Nat) (le : d ≤ later) :
    check_4043d8a9983f_57 later := reached_later h le
example : ¬ check_4043d8a9983f_57 20210930 ∧ check_4043d8a9983f_57 20211001 := by
  unfold check_4043d8a9983f_57 reached
  decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文
第六十五条　县级以上人民政府交通运输主管部门、交通运输综合执法机构应当建立投诉举报制度，公开投诉举报电话、通信地址或者电子邮件信箱，在收到投诉举报后，应当在三十日内依法处理，并答复投诉举报者。
日数余量 · 「三十日内」
-/
def check_831da815302e_65 := remaining .day 30
theorem rule_831da815302e_65 (used : Nat) :
    (∃ r : Int, check_831da815302e_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_831da815302e_65 .day 29, check_831da815302e_65 .day 30, check_831da815302e_65 .day 31, check_831da815302e_65 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文
第六十七条　违反本条例第三十三条第一项、第二项规定的，由县级以上人民政府负有安全生产监督管理职责的部门责令限期改正，逾期未改正的，处一千元以上五千元以下罚款。
违反本条例第三十三条第三项规定的，责令改正，拒不改正的，可以处一万元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_831da815302e_67 := inBand 100000 500000
theorem rule_831da815302e_67 (fen : Nat) :
    check_831da815302e_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_831da815302e_67 99999, check_831da815302e_67 100000, check_831da815302e_67 500000, check_831da815302e_67 500001) =
    (false, true, true, false) := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文
第六十八条　违反本条例第三十六条第三款规定，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_831da815302e_68 := inBand 100000 500000
theorem rule_831da815302e_68 (fen : Nat) :
    check_831da815302e_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_831da815302e_68 99999, check_831da815302e_68 100000, check_831da815302e_68 500000, check_831da815302e_68 500001) =
    (false, true, true, false) := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文
第七十四条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_831da815302e_74 := reached 20250301
theorem rule_831da815302e_74 (d : Nat) (h : check_831da815302e_74 d) (later : Nat) (le : d ≤ later) :
    check_831da815302e_74 later := reached_later h le
example : ¬ check_831da815302e_74 20250228 ∧ check_831da815302e_74 20250301 := by
  unfold check_831da815302e_74 reached
  decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第十三条　交通运输综合执法人员执行公务，应当恪尽职守、公正廉洁、文明执法、热情服务，不得有下列行为：
（一）擅自设置收费、罚款项目，改变收费、罚款范围和标准；
（二）收费、罚款不出具有效票据；
（三）强制提供有偿服务；
（四）刁难、勒索管理相对人；
（五）其他违法行为。
禁止行为 · 「交通运输综合执法人员执行公务，应当恪尽职守、公正廉洁、文明执法、热情服务，不得有下列行为：」
-/
def check_ce5dd1c93fb7_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce5dd1c93fb7_13 (x1 x2 x3 x4 x5 : Bool) :
    check_ce5dd1c93fb7_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce5dd1c93fb7_13, and_assoc]
example : (check_ce5dd1c93fb7_13 false false false false false, check_ce5dd1c93fb7_13 false false false false true, check_ce5dd1c93fb7_13 true false false false false) =
    (false, true, true) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第十六条　在公路、公路用地范围内禁止下列行为：
（一）挖砂、采石、取土；
（二）堵塞、填埋公路排水设施；
（三）损坏公路标志、标桩等设施；
（四）挖沟引水、利用公路边沟排放污物；
（五）摆摊设点、堆放或者摊晒物品、倾倒垃圾、设置障碍；
（六）搭棚建屋，设置集贸市场、停车场、洗车点；
（七）拌料、拉钢筋等占道作业；
（八）其他损坏、污染公路、公路附属设施和影响公路畅通的行为。
禁止行为 · 「在公路、公路用地范围内禁止下列行为：」
-/
def check_ce5dd1c93fb7_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ce5dd1c93fb7_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ce5dd1c93fb7_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ce5dd1c93fb7_16, and_assoc]
example : (check_ce5dd1c93fb7_16 false false false false false false false false, check_ce5dd1c93fb7_16 false false false false false false false true, check_ce5dd1c93fb7_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第十七条　在大中型公路桥梁和渡口周围二百米、公路隧道上方和洞口外一百米范围内，以及在公路两侧一定距离内禁止下列行为：
（一）挖砂、采石、取土；
（二）倾倒废弃物；
（三）爆破作业；
（四）其他危及公路、公路桥梁、公路隧道、公路渡口安全的行为。
禁止行为 · 「在大中型公路桥梁和渡口周围二百米、公路隧道上方和洞口外一百米范围内，以及在公路两侧一定距离内禁止下列行为：」
-/
def check_ce5dd1c93fb7_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ce5dd1c93fb7_17 (x1 x2 x3 x4 : Bool) :
    check_ce5dd1c93fb7_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ce5dd1c93fb7_17, and_assoc]
example : (check_ce5dd1c93fb7_17 false false false false, check_ce5dd1c93fb7_17 false false false true, check_ce5dd1c93fb7_17 true false false false) =
    (false, true, true) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第三十一条　前条规定的批准权限，按照下列规定执行：
（一）跨省（自治区、直辖市）行政区域进行超限运输的，由省人民政府交通运输主管部门行使，必要时可转报国务院交通运输主管部门统一进行协调；
（二）跨设区的市行政区域进行超限运输的，由省人民政府交通运输主管部门行使；
（三）跨县（市、区）行政区域进行超限运输的，由设区的市人民政府交通运输主管部门或者有关行政审批职能部门行使；
（四）在县（市、区）行政区域内进行超限运输的，由县（市、区）人民政府交通运输主管部门或者有关行政审批职能部门行使。
前款规定的批准机关应当自受理申请之日起十五个工作日内作出是否批准的决定。予以批准的，向申请人颁发《超限运输车辆通行证》；不予以批准的，书面告知申请人并说明理由。
公路超限运输影响交通安全的，批准机关在审批时，应当征求公安机关交通管理部门意见。
工作日数余量 · 「自受理申请之日起十五个工作日内」
-/
def check_ce5dd1c93fb7_31 := remaining .workday 15
theorem rule_ce5dd1c93fb7_31 (used : Nat) :
    (∃ r : Int, check_ce5dd1c93fb7_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ce5dd1c93fb7_31 .workday 14, check_ce5dd1c93fb7_31 .workday 15, check_ce5dd1c93fb7_31 .workday 16, check_ce5dd1c93fb7_31 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第四十五条　违反本条例第十八条规定的，责令停止违法行为，限期清除障碍或者恢复路面；对公路造成污染或者损坏的，可以处五百元以上二千元以下罚款；情节严重的，可以处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_ce5dd1c93fb7_45 := inBand 50000 200000
theorem rule_ce5dd1c93fb7_45 (fen : Nat) :
    check_ce5dd1c93fb7_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ce5dd1c93fb7_45 49999, check_ce5dd1c93fb7_45 50000, check_ce5dd1c93fb7_45 200000, check_ce5dd1c93fb7_45 200001) =
    (false, true, true, false) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第四十六条　违反本条例第三十条规定的，车辆超限使用汽车渡船或者未经批准在公路上擅自超限行驶的，责令承运人停止违法行为，接受调查、处理，并可以处一千元以上五千元以下罚款；情节严重的，可以处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ce5dd1c93fb7_46 := inBand 100000 500000
theorem rule_ce5dd1c93fb7_46 (fen : Nat) :
    check_ce5dd1c93fb7_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ce5dd1c93fb7_46 99999, check_ce5dd1c93fb7_46 100000, check_ce5dd1c93fb7_46 500000, check_ce5dd1c93fb7_46 500001) =
    (false, true, true, false) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第四十七条　违反本条例第三十三条第一款规定的，扣留车辆，责令车辆驾驶人提供超限运输车辆通行证或者相应的证明。
违反第三十三条第二款规定的，按照擅自超限运输处罚。
违反第三十三条第三款规定，租借、转让超限运输车辆通行证的，没收超限运输车辆通行证，处一千元以上五千元以下罚款；使用伪造、变造的超限运输车辆通行证的，没收伪造、变造的超限运输车辆通行证，处三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ce5dd1c93fb7_47 := inBand 100000 500000
theorem rule_ce5dd1c93fb7_47 (fen : Nat) :
    check_ce5dd1c93fb7_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ce5dd1c93fb7_47 99999, check_ce5dd1c93fb7_47 100000, check_ce5dd1c93fb7_47 500000, check_ce5dd1c93fb7_47 500001) =
    (false, true, true, false) := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文
第二十二条　禁止下列危害军用管线的行为：
（一）破坏、损毁管线，擅自拆卸、开启、关闭附属器材，或者移动、损毁、涂改管线标志；
（二）在地下管线安全保护范围内钻探、爆破、挖砂、取土、采矿、采石，倾倒垃圾、腐蚀性物质或者堆放易燃易爆物品；
（三）在水下管线安全保护范围内抛锚、拖锚、拖网捕鱼、炸鱼或者挖砂、挖泥、采石；
（四）在架空线路安全保护范围内修建建筑物、构筑物或者其他设施，烧荒，堆放垃圾、易燃易爆以及其他影响安全的物品；
（五）法律、法规规定的其他危害军用管线安全和使用效能的行为。
禁止行为 · 「禁止下列危害军用管线的行为：」
-/
def check_1e6ac418b375_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e6ac418b375_22 (x1 x2 x3 x4 x5 : Bool) :
    check_1e6ac418b375_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e6ac418b375_22, and_assoc]
example : (check_1e6ac418b375_22 false false false false false, check_1e6ac418b375_22 false false false false true, check_1e6ac418b375_22 true false false false false) =
    (false, true, true) := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文
第二十三条　禁止下列危害军用公路、铁路专用线的行为：
（一）破坏、损毁军用公路、铁路专用线或者擅自移动、拆卸配套设备、器材；
（二）在安全保护范围内擅自修建建筑物、构筑物或者其他设施，从事爆破、挖砂、取土、挖沟等作业；
（三）在安全保护范围内擅自修建生产、储存易燃易爆物品的场所、仓库；
（四）擅自修建横跨军用公路、铁路专用线的道路、管线或者超高超重运输车辆横跨军用公路、铁路专用线；
（五）法律、法规规定的其他危害军用公路、铁路专用线安全和使用效能的行为。
禁止行为 · 「禁止下列危害军用公路、铁路专用线的行为：」
-/
def check_1e6ac418b375_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e6ac418b375_23 (x1 x2 x3 x4 x5 : Bool) :
    check_1e6ac418b375_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e6ac418b375_23, and_assoc]
example : (check_1e6ac418b375_23 false false false false false, check_1e6ac418b375_23 false false false false true, check_1e6ac418b375_23 true false false false false) =
    (false, true, true) := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文
第三十七条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_1e6ac418b375_37 := reached 20250801
theorem rule_1e6ac418b375_37 (d : Nat) (h : check_1e6ac418b375_37 d) (later : Nat) (le : d ≤ later) :
    check_1e6ac418b375_37 later := reached_later h le
example : ¬ check_1e6ac418b375_37 20250731 ∧ check_1e6ac418b375_37 20250801 := by
  unfold check_1e6ac418b375_37 reached
  decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文
第十一条　符合《条例》规定条件的烈士遗属、因公牺牲军人遗属、病故军人遗属享受国家规定标准的定期抚恤金。定期抚恤金由遗属户籍所在地的县级人民政府退役军人事务主管部门发放。
申请享受定期抚恤金的遗属应当到本人户籍所在地的县级人民政府退役军人事务主管部门办理登记。退役军人事务主管部门应当自受理登记申请之日起三十日内予以核实，对符合法定条件的，发给定期抚恤金领取证件；对不符合法定条件的，不发给定期抚恤金领取证件并书面告知理由。定期抚恤金领取证件由省人民政府退役军人事务主管部门统一印制。
日数余量 · 「自受理登记申请之日起三十日内」
-/
def check_4fc0fa2ae057_11 := remaining .day 30
theorem rule_4fc0fa2ae057_11 (used : Nat) :
    (∃ r : Int, check_4fc0fa2ae057_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4fc0fa2ae057_11 .day 29, check_4fc0fa2ae057_11 .day 30, check_4fc0fa2ae057_11 .day 31, check_4fc0fa2ae057_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文
第五十条　违反本条例第三十八条第一款规定，使用未经登记的拖拉机、联合收割机的，由县级以上人民政府农业农村主管部门责令限期补办相关手续；逾期不补办的，责令停止使用；拒不停止使用的，处二百元以上二千元以下罚款，并扣押拖拉机、联合收割机。当事人补办相关手续的，应当及时退还扣押的拖拉机、联合收割机。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_da1a1e9ed21e_50 := inBand 20000 200000
theorem rule_da1a1e9ed21e_50 (fen : Nat) :
    check_da1a1e9ed21e_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_da1a1e9ed21e_50 19999, check_da1a1e9ed21e_50 20000, check_da1a1e9ed21e_50 200000, check_da1a1e9ed21e_50 200001) =
    (false, true, true, false) := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文
第五十一条　违反本条例第三十九条规定，使用未进行安全技术检验或者未实行定期检验的拖拉机、联合收割机的，由县级以上人民政府农业农村主管部门责令停止使用，通知当事人限期改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_da1a1e9ed21e_51 := inBand 5000 20000
theorem rule_da1a1e9ed21e_51 (fen : Nat) :
    check_da1a1e9ed21e_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_da1a1e9ed21e_51 4999, check_da1a1e9ed21e_51 5000, check_da1a1e9ed21e_51 20000, check_da1a1e9ed21e_51 20001) =
    (false, true, true, false) := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文
第五十二条　违反本条例第四十条第一款规定，未取得驾驶证或者驾驶证被依法吊销、暂扣期间，驾驶拖拉机、联合收割机的，由县级以上人民政府农业农村主管部门责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_da1a1e9ed21e_52 := inBand 10000 50000
theorem rule_da1a1e9ed21e_52 (fen : Nat) :
    check_da1a1e9ed21e_52 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_da1a1e9ed21e_52 9999, check_da1a1e9ed21e_52 10000, check_da1a1e9ed21e_52 50000, check_da1a1e9ed21e_52 50001) =
    (false, true, true, false) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文
第五十二条　违反本条例规定，县级以上人民政府农业等有关部门、环境保护主管部门及其工作人员有下列行为之一的，由本级人民政府或者上级主管部门根据情节轻重对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定开展农业生态环境有关监测的；
（二）未依法审批项目，造成农业生态环境污染的；
（三）违法批准占用农用地的；
（四）未按照规定启动应急预案，采取相应措施的；
（五）未按照规定组织调查农业生态环境污染事故的；
（六）未依法查处污染和破坏农业生态环境违法行为的；
（七）未按照规定处理农业生态环境污染举报投诉的；
（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，县级以上人民政府农业等有关部门、环境保护主管部门及其工作人员有下列行为之一的，由本级人民政府或者上级主管部门根据情节轻重对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9daca2d18a89_52 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9daca2d18a89_52 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9daca2d18a89_52 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9daca2d18a89_52, and_assoc]
example : (check_9daca2d18a89_52 false false false false false false false false, check_9daca2d18a89_52 false false false false false false false true, check_9daca2d18a89_52 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文
第五十三条　违反本条例规定，未经依法登记或者批准，擅自从境外引进农业外来物种的，由县级以上人民政府农业主管部门责令改正，没收实物和违法所得，并处违法所得三倍以上五倍以下罚款；没有违法所得或者违法所得不足一万元的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_9daca2d18a89_53 := inBand 300000 3000000
theorem rule_9daca2d18a89_53 (fen : Nat) :
    check_9daca2d18a89_53 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_9daca2d18a89_53 299999, check_9daca2d18a89_53 300000, check_9daca2d18a89_53 3000000, check_9daca2d18a89_53 3000001) =
    (false, true, true, false) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文
第五十四条　违反本条例规定，畜禽养殖场（小区）未建设畜禽养殖废弃物综合利用和无害化处理设施，也未委托处理畜禽养殖废弃物的，或者废弃物综合利用和无害化处理设施未正常运行的，由环境保护主管部门责令停止生产或者使用，可以处一万元以上五万元以下罚款；造成严重后果的，可以处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9daca2d18a89_54 := inBand 1000000 5000000
theorem rule_9daca2d18a89_54 (fen : Nat) :
    check_9daca2d18a89_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9daca2d18a89_54 999999, check_9daca2d18a89_54 1000000, check_9daca2d18a89_54 5000000, check_9daca2d18a89_54 5000001) =
    (false, true, true, false) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文
第五十六条　违反本条例规定，不按照国家有关农药安全使用的规定使用农药的，由县级人民政府农业主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9daca2d18a89_56 := inBand 5000000 10000000
theorem rule_9daca2d18a89_56 (fen : Nat) :
    check_9daca2d18a89_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9daca2d18a89_56 4999999, check_9daca2d18a89_56 5000000, check_9daca2d18a89_56 10000000, check_9daca2d18a89_56 10000001) =
    (false, true, true, false) := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第十九条　在本省引种备案的主要农作物品种有下列情形之一，经省农作物品种审定委员会审核确认不宜推广、种植的，由省人民政府农业农村主管部门发布公告予以提示：
（一）在使用过程中出现不可克服严重缺陷的；
（二）种性严重退化的；
（三）失去生产利用价值的；
（四）标准样品不真实的；
（五）以贿赂、欺骗、伪造试验数据等不正当方式备案的；
（六）被原审定单位撤销审定的；
（七）其他依法不宜推广、种植的情形。
任一情形 · 「在本省引种备案的主要农作物品种有下列情形之一，经省农作物品种审定委员会审核确认不宜推广、种植的，由省人民政府农业农村主管部门发布公告予以提示：」
-/
def check_71ae564d8fc3_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_71ae564d8fc3_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_71ae564d8fc3_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_71ae564d8fc3_19, and_assoc]
example : (check_71ae564d8fc3_19 false false false false false false false, check_71ae564d8fc3_19 false false false false false false true, check_71ae564d8fc3_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第二十六条　任何单位和个人进入农作物种子生产基地不得有下列行为：
（一）侵占、破坏基地或者擅自改变基地用途；
（二）种植影响基地制种的其他同类农作物；
（三）从事检疫性有害生物接种试验；
（四）开展其他对基地生产有害的活动。
禁止行为 · 「任何单位和个人进入农作物种子生产基地不得有下列行为：」
-/
def check_71ae564d8fc3_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_71ae564d8fc3_26 (x1 x2 x3 x4 : Bool) :
    check_71ae564d8fc3_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_71ae564d8fc3_26, and_assoc]
example : (check_71ae564d8fc3_26 false false false false, check_71ae564d8fc3_26 false false false true, check_71ae564d8fc3_26 true false false false) =
    (false, true, true) := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第二十八条　有下列情形之一的主要农作物品种，不得推广、销售：
（一）应当审定的农作物品种未经审定的；
（二）通过审定的主要农作物品种不在适宜种植区域内的；
（三）经省级以上人民政府农业农村主管部门公告撤销审定的；
（四）其他依法不得推广、销售的。
任一情形 · 「有下列情形之一的主要农作物品种，不得推广、销售：」
-/
def check_71ae564d8fc3_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_71ae564d8fc3_28 (x1 x2 x3 x4 : Bool) :
    check_71ae564d8fc3_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_71ae564d8fc3_28, and_assoc]
example : (check_71ae564d8fc3_28 false false false false, check_71ae564d8fc3_28 false false false true, check_71ae564d8fc3_28 true false false false) =
    (false, true, true) := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第四十六条　违反本条例第二十三条第二款规定，未在经营场所显著位置公示备案信息或者未向购种者出具有效凭证的，由县级以上人民政府农业农村主管部门责令改正，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_71ae564d8fc3_46 := inBand 20000 200000
theorem rule_71ae564d8fc3_46 (fen : Nat) :
    check_71ae564d8fc3_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_71ae564d8fc3_46 19999, check_71ae564d8fc3_46 20000, check_71ae564d8fc3_46 200000, check_71ae564d8fc3_46 200001) =
    (false, true, true, false) := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第四十八条　违反本条例第二十八条第二项规定，对通过审定但不在适宜种植区域内的主要农作物品种进行推广、销售的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得和农作物种子，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_71ae564d8fc3_48 := inBand 2000000 20000000
theorem rule_71ae564d8fc3_48 (fen : Nat) :
    check_71ae564d8fc3_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_71ae564d8fc3_48 1999999, check_71ae564d8fc3_48 2000000, check_71ae564d8fc3_48 20000000, check_71ae564d8fc3_48 20000001) =
    (false, true, true, false) := by decide

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文
第九条　设立农民专业合作社，应当符合《中华人民共和国农民专业合作社法》规定的条件，向所在地县（市、区）市场监督管理部门申请设立登记，依法取得农民专业合作社法人营业执照。未经依法登记，不得以农民专业合作社名义从事经营活动。
申请人提交的申请材料齐全、符合法定形式，市场监督管理部门能够当场作出决定的，应当场受理并核发农民专业合作社法人营业执照。不能当场作出决定的，市场监督管理部门应当自受理申请之日起二十日内作出决定，对不予核发的，应当书面说明理由。
农民专业合作社应当自领取农民专业合作社法人营业执照之日起三十日内，依法办理税务登记。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_b3e0c991adfe_9 := remaining .day 20
theorem rule_b3e0c991adfe_9 (used : Nat) :
    (∃ r : Int, check_b3e0c991adfe_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b3e0c991adfe_9 .day 19, check_b3e0c991adfe_9 .day 20, check_b3e0c991adfe_9 .day 21, check_b3e0c991adfe_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第二十三条　印刷或者复制企业不得有下列行为：
（一）印刷或者复制含有本条例第十二条、第十三条禁止内容的出版物；
（二）接受非出版单位或者个人的委托印刷或者复制出版物；
（三）将接受委托印刷或者复制的出版物的型版及底片或者母带、母盘、模版等出售、出租、出借或者以其他形式转让给其他单位或者个人；
（四）盗印出版物，擅自印刷或者复制、加印或者加制、发行出版物；
（五）法律、法规禁止的其他行为。
禁止行为 · 「印刷或者复制企业不得有下列行为：」
-/
def check_246ea1019564_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_246ea1019564_23 (x1 x2 x3 x4 x5 : Bool) :
    check_246ea1019564_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_246ea1019564_23, and_assoc]
example : (check_246ea1019564_23 false false false false false, check_246ea1019564_23 false false false false true, check_246ea1019564_23 true false false false false) =
    (false, true, true) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第二十七条　出版物发行单位和个人不得有下列行为：
（一）发行含有本条例第十二条、第十三条禁止内容的出版物；
（二）发行非法进口的出版物；
（三）从未取得出版物经营许可证的单位或者个人购进出版物；
（四）参与买卖书号、刊号、版号；
（五）未按照出版行政部门许可的经营方式、经营范围、经营地点发行出版物；
（六）擅自更改出版物版权页；
（七）法律、法规禁止的其他行为。
禁止行为 · 「出版物发行单位和个人不得有下列行为：」
-/
def check_246ea1019564_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_246ea1019564_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_246ea1019564_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_246ea1019564_27, and_assoc]
example : (check_246ea1019564_27 false false false false false false false, check_246ea1019564_27 false false false false false false true, check_246ea1019564_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第二十八条　出版物发行单位和个人应当自领取营业执照之日起三十日内，将出版物仓储地址、面积、管理人员等情况报许可发行的出版行政部门备案；备案事项发生变更的，应当自变更之日起十五日内重新备案。
日数余量 · 「自领取营业执照之日起三十日内」
-/
def check_246ea1019564_28 := remaining .day 30
theorem rule_246ea1019564_28 (used : Nat) :
    (∃ r : Int, check_246ea1019564_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_246ea1019564_28 .day 29, check_246ea1019564_28 .day 30, check_246ea1019564_28 .day 31, check_246ea1019564_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第四十条　出版行政部门查处违法案件，应当自立案之日起六十日内作出处理决定；情况复杂的，经该部门主要负责人批准，可以延长，但延长的时间不得超过三十日。
出版行政部门在查处违法行为过程中采取查封或者扣押措施的，应当在前条第二款规定的时限内结案。
出版行政部门在依法作出行政处理决定后，应当区分不同情形，将查封或者扣押的物品退还当事人，或者依法予以没收。
日数余量 · 「自立案之日起六十日内」
-/
def check_246ea1019564_40 := remaining .day 60
theorem rule_246ea1019564_40 (used : Nat) :
    (∃ r : Int, check_246ea1019564_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_246ea1019564_40 .day 59, check_246ea1019564_40 .day 60, check_246ea1019564_40 .day 61, check_246ea1019564_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第四十七条　非依照本条例第十八条规定确定的单位，从事中小学地方教材的出版、制作、印刷或者复制、发行业务的，由出版行政部门责令停止违法行为，没收出版物、违法所得，违法经营额一万元以上的，并处违法经营额一倍以上三倍以下的罚款；违法经营额不足一万元的，并处五千元以上二万元以下的罚款；情节严重的，责令限期停业整顿或者由原发证机关吊销许可证。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_246ea1019564_47 := inBand 500000 2000000
theorem rule_246ea1019564_47 (fen : Nat) :
    check_246ea1019564_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_246ea1019564_47 499999, check_246ea1019564_47 500000, check_246ea1019564_47 2000000, check_246ea1019564_47 2000001) =
    (false, true, true, false) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第四十八条　违反本条例第二十一条、第二十二条规定的，由出版行政部门责令停止违法行为，没收出版物、违法所得，违法经营额一万元以上的，并处违法经营额五倍以上十倍以下的罚款；违法经营额不足一万元的，并处一万元以上五万元以下的罚款；情节严重的，责令限期停业整顿或者由原发证机关吊销许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_246ea1019564_48 := inBand 1000000 5000000
theorem rule_246ea1019564_48 (fen : Nat) :
    check_246ea1019564_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_246ea1019564_48 999999, check_246ea1019564_48 1000000, check_246ea1019564_48 5000000, check_246ea1019564_48 5000001) =
    (false, true, true, false) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第四十九条　违反本条例第二十七条第三项至第六项规定的，由出版行政部门责令停止违法行为，没收出版物、违法所得，违法经营额一万元以上的，并处违法经营额一倍以上三倍以下的罚款；违法经营额不足一万元的，并处五千元以上二万元以下的罚款；情节严重的，责令限期停业整顿或者由原发证机关吊销许可证。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_246ea1019564_49 := inBand 500000 2000000
theorem rule_246ea1019564_49 (fen : Nat) :
    check_246ea1019564_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_246ea1019564_49 499999, check_246ea1019564_49 500000, check_246ea1019564_49 2000000, check_246ea1019564_49 2000001) =
    (false, true, true, false) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第五十条　违反本条例第三十二条规定的，由出版行政部门责令停止违法行为，没收违法所得，并处五千元以上二万元以下的罚款；情节严重的，责令限期整顿或者吊销准印证。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_246ea1019564_50 := inBand 500000 2000000
theorem rule_246ea1019564_50 (fen : Nat) :
    check_246ea1019564_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_246ea1019564_50 499999, check_246ea1019564_50 500000, check_246ea1019564_50 2000000, check_246ea1019564_50 2000001) =
    (false, true, true, false) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第五十一条　违反本条例第三十三条规定的，由出版行政部门责令停止违法行为，并处五千元以上一万元以下的罚款；情节严重的，处一万元以上二万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_246ea1019564_51 := inBand 500000 1000000
theorem rule_246ea1019564_51 (fen : Nat) :
    check_246ea1019564_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_246ea1019564_51 499999, check_246ea1019564_51 500000, check_246ea1019564_51 1000000, check_246ea1019564_51 1000001) =
    (false, true, true, false) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第五十二条　违反本条例第四十一条规定的，由出版行政部门责令停止违法行为，并处一千元以上五千元以下的罚款；情节严重的，处五千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_246ea1019564_52 := inBand 100000 500000
theorem rule_246ea1019564_52 (fen : Nat) :
    check_246ea1019564_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_246ea1019564_52 99999, check_246ea1019564_52 100000, check_246ea1019564_52 500000, check_246ea1019564_52 500001) =
    (false, true, true, false) := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文
第四十八条　违反本条例第十七条第一款规定，未办理养犬登记的，由养犬登记机关责令限期改正；逾期不改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上五千元以下罚款。
违反本条例第十七条第二款规定，在城市携带犬只出户未佩戴犬牌并采取系犬绳牵引等措施的，由养犬登记机关责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e318118f0e45_48 := inBand 200000 500000
theorem rule_e318118f0e45_48 (fen : Nat) :
    check_e318118f0e45_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e318118f0e45_48 199999, check_e318118f0e45_48 200000, check_e318118f0e45_48 500000, check_e318118f0e45_48 500001) =
    (false, true, true, false) := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文
第五十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_e318118f0e45_51 := reached 20250101
theorem rule_e318118f0e45_51 (d : Nat) (h : check_e318118f0e45_51 d) (later : Nat) (le : d ≤ later) :
    check_e318118f0e45_51 later := reached_later h le
example : ¬ check_e318118f0e45_51 20241231 ∧ check_e318118f0e45_51 20250101 := by
  unfold check_e318118f0e45_51 reached
  decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第十一条　劳动保障监察人员依法履行职责时，不得有下列行为：
（一）接受被检查单位的任何馈赠、报酬、福利待遇，在被检查单位报销费用；
（二）参加被检查单位安排、组织或者支付费用的宴请、娱乐、旅游、出访等活动；
（三）利用职务之便在被检查单位为自己、亲友或者他人谋取利益；
（四）妨碍被检查单位正常的生产、经营活动；
（五）泄露被检查单位的商业秘密。
禁止行为 · 「劳动保障监察人员依法履行职责时，不得有下列行为：」
-/
def check_03cd4416a7de_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_03cd4416a7de_11 (x1 x2 x3 x4 x5 : Bool) :
    check_03cd4416a7de_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_03cd4416a7de_11, and_assoc]
example : (check_03cd4416a7de_11 false false false false false, check_03cd4416a7de_11 false false false false true, check_03cd4416a7de_11 true false false false false) =
    (false, true, true) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第二十六条　除本条例第二十五条规定可以当场作出的行政处罚外，人力资源和社会保障主管部门对受理的检举、控告或者在监督检查过程中发现的违反劳动保障法律、法规、规章的行为，经初步审查，认为符合下列条件的，应当在七日内立案：
（一）有明确的违反劳动保障法律、法规、规章的行为人；
（二）有违反劳动保障法律、法规、规章的事实；
（三）属于本部门管辖。
属于劳动争议的，应当告知当事人依法申请调解或者仲裁。
日数余量 · 「七日内」
-/
def check_03cd4416a7de_26 := remaining .day 7
theorem rule_03cd4416a7de_26 (used : Nat) :
    (∃ r : Int, check_03cd4416a7de_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_03cd4416a7de_26 .day 6, check_03cd4416a7de_26 .day 7, check_03cd4416a7de_26 .day 8, check_03cd4416a7de_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第三十一条　对重大案件和上级委托查处的案件，人力资源和社会保障主管部门应当在结案后十五日内将处理决定报送本级人民政府和上一级人力资源和社会保障主管部门备案。
本级人民政府和上一级人力资源和社会保障主管部门经审查发现人力资源和社会保障主管部门作出的行政处理决定违法或者不当的，应当责令其限期纠正；逾期不纠正的，有权予以变更或者撤销。
日数余量 · 「十五日内」
-/
def check_03cd4416a7de_31 := remaining .day 15
theorem rule_03cd4416a7de_31 (used : Nat) :
    (∃ r : Int, check_03cd4416a7de_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_03cd4416a7de_31 .day 14, check_03cd4416a7de_31 .day 15, check_03cd4416a7de_31 .day 16, check_03cd4416a7de_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第三十二条　用人单位具有本条例第十六条所列情形之一，法律、法规对其有处罚规定的从其规定，没有处罚规定的，由人力资源和社会保障主管部门按照下列规定予以处理：
（一）向劳动者收取押金、保证金等费用的，责令退还给当事人，并以每人五百元以上二千元以下的标准处以罚款，对当事人造成损失的，依法承担赔偿责任。
（二）扣押劳动者证件、实物的，责令改正，并可以处以五百元以上一千元以下罚款；对当事人造成损失的，依法承担赔偿责任。
（三）用人单位违反劳动保障法律、法规或者规章延长劳动者工作时间的，给予警告，责令限期改正，并可以按照每人一百元以上五百元以下的标准处以罚款。
（四）有第六项至第九项行为之一的，责令限期支付劳动者工资报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按照应付金额百分之五十以上百分之一百以下的标准向劳动者加付赔偿金。
（五）未依法履行对女职工和未成年工的保护规定，侵害其合法权益的，责令改正，并按照侵害人数每名处以用人单位一千元以上五千元以下罚款；对女职工或者未成年工造成损害的，依法承担赔偿责任。
（六）使用未取得国家职业资格证书的劳动者从事相应技术工种的，给予警告，责令限期对有关人员进行培训，取得国家职业资格证书后再上岗；用人单位逾期不改正的，按照每违规使用一名劳动者处以用人单位五百元以上一千元以下罚款。
（七）使用未取得国家职业资格证书的劳动者从事特殊工种的，除按照前项规定处罚外，对情节严重的，还可责令其停产停业整顿；造成严重后果，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_03cd4416a7de_32 := inBand 100000 500000
theorem rule_03cd4416a7de_32 (fen : Nat) :
    check_03cd4416a7de_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_03cd4416a7de_32 99999, check_03cd4416a7de_32 100000, check_03cd4416a7de_32 500000, check_03cd4416a7de_32 500001) =
    (false, true, true, false) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第三十三条　职业介绍机构具有本条例第十七条第三项、第五项和第七项所列情形之一的，由人力资源和社会保障主管部门或者其他主管部门责令改正；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，吊销职业中介许可证；对当事人造成损害的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_03cd4416a7de_33 := inBand 1000000 5000000
theorem rule_03cd4416a7de_33 (fen : Nat) :
    check_03cd4416a7de_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_03cd4416a7de_33 999999, check_03cd4416a7de_33 1000000, check_03cd4416a7de_33 5000000, check_03cd4416a7de_33 5000001) =
    (false, true, true, false) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第三十四条　用人单位、职业介绍机构有下列情形的，由人力资源和社会保障主管部门责令改正，对有第一项、第二项或者第三项规定的行为的，处二千元以上二万元以下的罚款：
（一）未如实、按期提供有关情况、资料；
（二）隐瞒事实真相，出具伪证或者隐匿、毁灭、篡改证据；
（三）抗拒、阻挠人力资源和社会保障主管部门依法实施劳动保障监察；
（四）打击报复举报人员。
违反前款规定，构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_03cd4416a7de_34 := inBand 200000 2000000
theorem rule_03cd4416a7de_34 (fen : Nat) :
    check_03cd4416a7de_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_03cd4416a7de_34 199999, check_03cd4416a7de_34 200000, check_03cd4416a7de_34 2000000, check_03cd4416a7de_34 2000001) =
    (false, true, true, false) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第十八条　医务人员在医疗活动中不得有下列行为：
（一）违反诊疗规范、常规，实施不必要的检查；
（二）使用与病情不相宜的诊疗技术、药物和医疗器械；
（三）隐匿、篡改、伪造、损毁、丢失病历资料；
（四）接受患者及其近亲属财物或者牟取其他不正当利益。
禁止行为 · 「医务人员在医疗活动中不得有下列行为：」
-/
def check_6bc161365c4e_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6bc161365c4e_18 (x1 x2 x3 x4 : Bool) :
    check_6bc161365c4e_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6bc161365c4e_18, and_assoc]
example : (check_6bc161365c4e_18 false false false false, check_6bc161365c4e_18 false false false true, check_6bc161365c4e_18 true false false false) =
    (false, true, true) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第三十四条　医疗纠纷人民调解委员会收到医疗纠纷调解申请后，应当在三个工作日内予以审查。决定受理的，及时答复当事人；不予受理的，应当书面通知当事人并说明理由。
医疗纠纷人民调解委员会受理调解申请后，应当告知医患双方当事人在调解过程中的权利和义务。
代理人从事医疗纠纷代理活动应当出示授权委托书，代理人属于律师或者基层法律服务工作者还应当出示执业证。参加医疗纠纷调解活动的患者及其近亲属或者其代理人不得超过5人。
法律援助机构应当依法为经济困难的患者或者其近亲属提供法律援助。
工作日数余量 · 「三个工作日内」
-/
def check_6bc161365c4e_34 := remaining .workday 3
theorem rule_6bc161365c4e_34 (used : Nat) :
    (∃ r : Int, check_6bc161365c4e_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_6bc161365c4e_34 .workday 2, check_6bc161365c4e_34 .workday 3, check_6bc161365c4e_34 .workday 4, check_6bc161365c4e_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第四十条　经调解解决的医疗纠纷，医疗纠纷人民调解委员会应当制作医疗纠纷人民调解协议书。医疗纠纷人民调解协议书经医患双方当事人签字、盖章或者按指印，医疗纠纷人民调解员签名并加盖医疗纠纷人民调解委员会印章后生效，具有法律约束力，当事人应当履行。
医患双方当事人同意对医疗纠纷人民调解协议书进行司法确认的，应当在三十日内向人民法院提出申请。医疗纠纷人民调解委员会应当协助当事人进行司法确认。经人民法院依法确认有效的医疗纠纷人民调解协议书，一方当事人拒绝履行或者未全部履行的，对方当事人可以向人民法院申请强制执行。
日数余量 · 「三十日内」
-/
def check_6bc161365c4e_40 := remaining .day 30
theorem rule_6bc161365c4e_40 (used : Nat) :
    (∃ r : Int, check_6bc161365c4e_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6bc161365c4e_40 .day 29, check_6bc161365c4e_40 .day 30, check_6bc161365c4e_40 .day 31, check_6bc161365c4e_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第四十八条　患者及其近亲属或者其代理人以及其他相关人员有下列行为之一，经劝阻无效的，医疗机构应当立即向所在地公安机关报警，并保护好现场，配合公安机关做好调查取证等工作：
（一）聚众占据医疗机构的诊疗、办公场所；
（二）在医疗机构内拉条幅、设灵堂、焚香烧纸、摆花圈、散发传单、喧闹、张贴大字报、围堵就医通道；
（三）拒不将遗体移放太平间或者殡仪馆；
（四）侮辱、威胁、恐吓、故意伤害医务人员，或者非法限制医务人员人身自由；
（五）损毁医务资料、医疗器械和其他医疗设施；
（六）非法携带易燃、易爆危险物品和管制器具进入医疗机构；
（七）其他扰乱医疗机构正常医疗秩序的行为。
任一情形 · 「患者及其近亲属或者其代理人以及其他相关人员有下列行为之一，经劝阻无效的，医疗机构应当立即向所在地公安机关报警，并保护好现场，配合公安机关做好调查取证等工作：」
-/
def check_6bc161365c4e_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6bc161365c4e_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6bc161365c4e_48 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6bc161365c4e_48, and_assoc]
example : (check_6bc161365c4e_48 false false false false false false false, check_6bc161365c4e_48 false false false false false false true, check_6bc161365c4e_48 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第五十六条　医疗机构有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正，给予警告，并处一万元以上五万元以下罚款；拒不改正或者情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）违反本条例第十四条规定，未对医务人员进行职业道德教育和业务培训，或者未建立医疗质量监控和评价制度、医疗安全责任制度和过错责任追究制度的；
（二）违反本条例第十六条规定，未设置统一投诉窗口和接待场所，或者配备专（兼）职人员，未在显著位置公布医疗纠纷解决途径、程序以及医疗纠纷人民调解委员会等相关机构的职责、地址和联系方式的；
（三）违反本条例第二十一条、第二十四条规定，未及时提供病历资料复印或者复制服务、未在复印或者复制的病历资料上加盖证明印记、未按照规定封存病历资料的；
（四）违反本条例第四十六条规定，未制定医疗纠纷应急处置预案，并报其执业登记的卫生健康主管部门和所在地公安机关备案的；
（五）违反本条例第四十七条规定，未建立医疗纠纷报告制度，或者迟报、谎报、瞒报影响社会稳定的医疗纠纷的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6bc161365c4e_56 := inBand 1000000 5000000
theorem rule_6bc161365c4e_56 (fen : Nat) :
    check_6bc161365c4e_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6bc161365c4e_56 999999, check_6bc161365c4e_56 1000000, check_6bc161365c4e_56 5000000, check_6bc161365c4e_56 5000001) =
    (false, true, true, false) := by decide

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文
第十六条　代表在人民代表大会会议期间提出的建议、批评和意见，由大会秘书处收集和提出拟办意见，本级人民代表大会常务委员会代表工作机构按照第十五条的规定在闭会之日起十五个工作日内交由有关机关、组织研究办理。
代表在闭会期间提出的建议、批评和意见，由本级人民代表大会常务委员会代表工作机构负责收集和提出拟办意见，并按照第十五条的规定在收到之日起十个工作日内交由有关机关、组织研究办理。
工作日数余量 · 「十五个工作日内」
-/
def check_69e05ddb7c53_16 := remaining .workday 15
theorem rule_69e05ddb7c53_16 (used : Nat) :
    (∃ r : Int, check_69e05ddb7c53_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_69e05ddb7c53_16 .workday 14, check_69e05ddb7c53_16 .workday 15, check_69e05ddb7c53_16 .workday 16, check_69e05ddb7c53_16 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文
第四十二条　本规定自2021年1月1日起施行。
施行日 · 「本规定自2021年1月1日起施行。」
-/
def check_69e05ddb7c53_42 := reached 20210101
theorem rule_69e05ddb7c53_42 (d : Nat) (h : check_69e05ddb7c53_42 d) (later : Nat) (le : d ≤ later) :
    check_69e05ddb7c53_42 later := reached_later h le
example : ¬ check_69e05ddb7c53_42 20201231 ∧ check_69e05ddb7c53_42 20210101 := by
  unfold check_69e05ddb7c53_42 reached
  decide

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文
第二十八条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_d7b7cc1a341d_28 := reached 20261001
theorem rule_d7b7cc1a341d_28 (d : Nat) (h : check_d7b7cc1a341d_28 d) (later : Nat) (le : d ≤ later) :
    check_d7b7cc1a341d_28 later := reached_later h le
example : ¬ check_d7b7cc1a341d_28 20260930 ∧ check_d7b7cc1a341d_28 20261001 := by
  unfold check_d7b7cc1a341d_28 reached
  decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文
第十五条　电力用户拒绝承担窃电责任或者不停止窃电行为的，供电企业可以依法对其中断供电。
供电企业中断供电，应当符合下列条件：
（一）提前二十四小时书面通知当事人；
（二）不影响社会公共利益或者危害社会公共安全；
（三）不影响当事人以外的其他电力用户正常用电。
电力用户对供电企业中断供电有异议的，可以向电力主管部门投诉。电力主管部门应当在受理投诉之日起三日内依法作出处理决定。
日数余量 · 「三日内」
-/
def check_d0bce740ef96_15 := remaining .day 3
theorem rule_d0bce740ef96_15 (used : Nat) :
    (∃ r : Int, check_d0bce740ef96_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d0bce740ef96_15 .day 2, check_d0bce740ef96_15 .day 3, check_d0bce740ef96_15 .day 4, check_d0bce740ef96_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文
第二十九条　电力主管部门、市场监督管理等部门及其工作人员在反窃电工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对举报、投诉未及时处理或者应当受理而未依法受理的；
（二）对窃电行为未制止或者故意拖延查处等应当作为而未作为的；
（三）利用职务便利索取财物、收受贿赂，为他人窃电提供条件的；
（四）利用职务便利窃电的。
任一情形 · 「电力主管部门、市场监督管理等部门及其工作人员在反窃电工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d0bce740ef96_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d0bce740ef96_29 (x1 x2 x3 x4 : Bool) :
    check_d0bce740ef96_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d0bce740ef96_29, and_assoc]
example : (check_d0bce740ef96_29 false false false false, check_d0bce740ef96_29 false false false true, check_d0bce740ef96_29 true false false false) =
    (false, true, true) := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文
第三十条　供电企业及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）利用职务便利索取、非法收受他人财物，为他人窃电提供条件的；
（二）利用职务便利窃电的；
（三）包庇、纵容窃电行为的；
（四）发现窃电行为不报请电力主管部门处理的。
任一情形 · 「供电企业及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d0bce740ef96_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d0bce740ef96_30 (x1 x2 x3 x4 : Bool) :
    check_d0bce740ef96_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d0bce740ef96_30, and_assoc]
example : (check_d0bce740ef96_30 false false false false, check_d0bce740ef96_30 false false false true, check_d0bce740ef96_30 true false false false) =
    (false, true, true) := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文
第二十四条　国家机关、人民团体、企业事业单位和其他社会组织，应当对本单位出国（境）团组、人员和长期驻外人员加强反间谍安全防范行前教育和回国（境）访谈，签订反间谍安全防范承诺书。
有下列情形之一的，所在单位应当立即向国家安全机关报告，及时采取补救措施，并配合国家安全机关依法查处：
（一）在涉密岗位工作或者离开涉密岗位未满国家规定脱密期限的人员未经批准私自出国（境）；
（二）可能被境外机构、组织、个人策反、引诱、胁迫、收买；
（三）在境外擅离职守、滞留不归；
（四）为境外窃取、刺探、收买、非法提供国家秘密或者情报以及其他关系国家安全和利益的文件、数据、资料、物品；
（五）参加间谍组织、敌对组织；
（六）其他可能涉嫌间谍行为的情形。
任一情形 · 「有下列情形之一的，所在单位应当立即向国家安全机关报告，及时采取补救措施，并配合国家安全机关依法查处：」
-/
def check_a2d805f53855_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a2d805f53855_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a2d805f53855_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a2d805f53855_24, and_assoc]
example : (check_a2d805f53855_24 false false false false false false, check_a2d805f53855_24 false false false false false true, check_a2d805f53855_24 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文
第五十六条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_a2d805f53855_56 := reached 20240801
theorem rule_a2d805f53855_56 (d : Nat) (h : check_a2d805f53855_56 d) (later : Nat) (le : d ≤ later) :
    check_a2d805f53855_56 later := reached_later h le
example : ¬ check_a2d805f53855_56 20240731 ∧ check_a2d805f53855_56 20240801 := by
  unfold check_a2d805f53855_56 reached
  decide

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文
第六条　各级人民政府及有关部门制定的规范性文件，不得有不利于个体工商户、私营企业公平竞争的内容。个体工商户、私营企业认为该规范性文件侵犯其合法权益的，可以向本级人民政府或者上级人民政府及有关部门提出审查建议；有关人民政府及部门应当依法处理，并在十个工作日内予以答复。
工作日数余量 · 「十个工作日内」
-/
def check_68b5880eb965_6 := remaining .workday 10
theorem rule_68b5880eb965_6 (used : Nat) :
    (∃ r : Int, check_68b5880eb965_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_68b5880eb965_6 .workday 9, check_68b5880eb965_6 .workday 10, check_68b5880eb965_6 .workday 11, check_68b5880eb965_6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文
第三十一条　个体工商户、私营企业有下列情形之一的，由人民政府或者有关部门予以表彰、奖励：
（一）守法经营、照章纳税且经营业绩突出的；
（二）产品或者服务被认定为中国名牌、驰名商标或者本省名牌、著名商标的；
（三）开发新项目、新产品成绩突出的；
（四）发展高新技术或者出口创汇成绩突出的；
（五）对发展当地经济，帮助他人脱贫致富有突出贡献的；
（六）为社会公益事业贡献突出的；
（七）安置城镇下岗职工、农村富余劳动力以及残疾人就业成绩突出的；
（八）在发展个体私营经济的其他方面成绩突出的。
任一情形 · 「个体工商户、私营企业有下列情形之一的，由人民政府或者有关部门予以表彰、奖励：」
-/
def check_68b5880eb965_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_68b5880eb965_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_68b5880eb965_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_68b5880eb965_31, and_assoc]
example : (check_68b5880eb965_31 false false false false false false false false, check_68b5880eb965_31 false false false false false false false true, check_68b5880eb965_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文
第十六条　禁止下列损害古树名木的行为：
（一）砍伐；
（二）擅自迁移；
（三）刻画钉钉、剥损树皮、掘根挖蔸、攀树折枝、采集叶片花果、缠绕悬挂物品或者以古树名木为支撑物等影响古树名木正常生长的；
（四）在古树名木树冠垂直投影外五米范围内进行建筑施工、挖坑取土、采石取砂，动用明火、排放烟气，堆放倾倒有毒有害物品等影响古树名木正常生长的；
（五）因硬化固化地面影响古树名木正常生长的。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_eebe8a9883e1_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eebe8a9883e1_16 (x1 x2 x3 x4 x5 : Bool) :
    check_eebe8a9883e1_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eebe8a9883e1_16, and_assoc]
example : (check_eebe8a9883e1_16 false false false false false, check_eebe8a9883e1_16 false false false false true, check_eebe8a9883e1_16 true false false false false) =
    (false, true, true) := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文
第二十一条　林业、城市绿化行政主管部门自受理迁移申请之日起，应当在二十个工作日内对有关申请文件和迁移方案进行审核，审核时必须就迁移方案的可行性组织召开专家论证会和听证会，经审核同意的，报本级人民政府审批；审核不同意或者不予批准的，应当书面告知申请人并说明理由。
工作日数余量 · 「二十个工作日内」
-/
def check_eebe8a9883e1_21 := remaining .workday 20
theorem rule_eebe8a9883e1_21 (used : Nat) :
    (∃ r : Int, check_eebe8a9883e1_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_eebe8a9883e1_21 .workday 19, check_eebe8a9883e1_21 .workday 20, check_eebe8a9883e1_21 .workday 21, check_eebe8a9883e1_21 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文
第二十四条　古树名木发生病虫害，或者遭受人为和自然损伤，出现了明显的生长衰弱、濒危症状的，养护责任单位和个人应当及时报告当地林业、城市绿化行政主管部门。
林业、城市绿化行政主管部门接到报告后五个工作日内，应当组织专家和技术人员进行现场调查，并采取相关措施对古树名木进行复壮和抢救。
工作日数余量 · 「五个工作日内」
-/
def check_eebe8a9883e1_24 := remaining .workday 5
theorem rule_eebe8a9883e1_24 (used : Nat) :
    (∃ r : Int, check_eebe8a9883e1_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_eebe8a9883e1_24 .workday 4, check_eebe8a9883e1_24 .workday 5, check_eebe8a9883e1_24 .workday 6, check_eebe8a9883e1_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文
第二十五条　古树名木死亡的，养护责任单位和个人应当及时报告当地林业、城市绿化行政主管部门。
林业、城市绿化行政主管部门应当在接到报告后十个工作日内进行调查、核实，查明原因，明确责任；经确认死亡的，予以注销。
任何单位和个人不得擅自处理未经林业、城市绿化行政主管部门确认死亡的古树名木。
工作日数余量 · 「十个工作日内」
-/
def check_eebe8a9883e1_25 := remaining .workday 10
theorem rule_eebe8a9883e1_25 (used : Nat) :
    (∃ r : Int, check_eebe8a9883e1_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_eebe8a9883e1_25 .workday 9, check_eebe8a9883e1_25 .workday 10, check_eebe8a9883e1_25 .workday 11, check_eebe8a9883e1_25 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文
第二十七条　违反本条例规定，非法采伐、毁坏古树名木构成犯罪的，依法追究刑事责任；尚未构成犯罪的，由林业、城市绿化行政主管部门责令其停止违法行为，没收违法所得，并按下列规定予以处罚：
（一）砍伐一级保护古树和名木的，按每株处以十五万元以上二十万元以下罚款；砍伐二级保护古树的，按每株处以十万元以上十五万元以下罚款；砍伐三级保护古树的，按每株处以五万元以上十万元以下罚款；
（二）擅自迁移古树名木的，按前项规定处罚；
（三）有本条例第十六条第三项、第四项、第五项行为的，责令其停止违法行为，恢复原状，并处以五百元以上五千元以下罚款；情节严重，导致古树名木死亡的，属一级保护古树和名木的，按每株处以十万元以上十五万元以下罚款；属二级保护古树的，按每株处以五万元以上十万元以下罚款；属三级保护古树的，按每株处以一万元以上五万元以下罚款。
罚款区间 · 「十五万元以上二十万元以下罚款」
-/
def check_eebe8a9883e1_27 := inBand 15000000 20000000
theorem rule_eebe8a9883e1_27 (fen : Nat) :
    check_eebe8a9883e1_27 fen = true ↔ 15000000 ≤ fen ∧ fen - 15000000 ≤ 5000000 :=
  offset_iff 15000000 20000000 fen (by decide)
example : (check_eebe8a9883e1_27 14999999, check_eebe8a9883e1_27 15000000, check_eebe8a9883e1_27 20000000, check_eebe8a9883e1_27 20000001) =
    (false, true, true, false) := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文
第二十八条　违反本条例第二十五条规定，擅自处理未经确认死亡的古树名木的，由林业、城市绿化行政主管部门按每株处以五百元以上五千元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_eebe8a9883e1_28 := inBand 50000 500000
theorem rule_eebe8a9883e1_28 (fen : Nat) :
    check_eebe8a9883e1_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_eebe8a9883e1_28 49999, check_eebe8a9883e1_28 50000, check_eebe8a9883e1_28 500000, check_eebe8a9883e1_28 500001) =
    (false, true, true, false) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第十三条　法人或者非法人组织申请从事司法鉴定业务，向设区的市司法行政部门提交申请材料；个人申请从事司法鉴定业务的材料，由拟申请执业的鉴定机构提交。设区的市司法行政部门应当在五日内对申请材料进行核实，并将有关申请材料报送省司法行政部门审核。
省司法行政部门应当自设区的市司法行政部门收到申请材料之日起二十日内予以审核，并作出决定。符合条件的予以登记，并颁发司法鉴定人执业证或者司法鉴定许可证；不符合条件的，作出不予登记的书面决定并说明理由。
司法行政部门需要组织专家对申请人必备专业技术条件、能力等进行考核评审的，考核评审的时间不计入审核时限，但应当书面告知申请人进行考核评审的时限。
日数余量 · 「五日内」
-/
def check_f31bf9506cb9_13 := remaining .day 5
theorem rule_f31bf9506cb9_13 (used : Nat) :
    (∃ r : Int, check_f31bf9506cb9_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f31bf9506cb9_13 .day 4, check_f31bf9506cb9_13 .day 5, check_f31bf9506cb9_13 .day 6, check_f31bf9506cb9_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第十六条　鉴定机构有下列情形之一的，由省司法行政部门注销登记并予以公告：
（一）依法申请终止司法鉴定业务的；
（二）自愿解散或者停业的；
（三）登记事项发生变化，不符合设立条件的；
（四）司法鉴定许可证有效期届满且未申请延续的；
（五）法律、法规规定的其他情形。
任一情形 · 「鉴定机构有下列情形之一的，由省司法行政部门注销登记并予以公告：」
-/
def check_f31bf9506cb9_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f31bf9506cb9_16 (x1 x2 x3 x4 x5 : Bool) :
    check_f31bf9506cb9_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f31bf9506cb9_16, and_assoc]
example : (check_f31bf9506cb9_16 false false false false false, check_f31bf9506cb9_16 false false false false true, check_f31bf9506cb9_16 true false false false false) =
    (false, true, true) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第十七条　鉴定人有下列情形之一的，由省司法行政部门注销登记并予以公告：
（一）依法申请终止司法鉴定业务的；
（二）所在鉴定机构注销或者被撤销的；
（三）司法鉴定人执业证有效期届满且未申请延续的；
（四）申请执业必备的行业资质终止或者被撤销的；
（五）受到开除公职处分的；
（六）因故意犯罪或者职务过失犯罪受到刑事处罚的；
（七）法律、法规规定的其他情形。
任一情形 · 「鉴定人有下列情形之一的，由省司法行政部门注销登记并予以公告：」
-/
def check_f31bf9506cb9_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f31bf9506cb9_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f31bf9506cb9_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f31bf9506cb9_17, and_assoc]
example : (check_f31bf9506cb9_17 false false false false false false false, check_f31bf9506cb9_17 false false false false false false true, check_f31bf9506cb9_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第二十七条　鉴定机构应当自收到委托之日起七个工作日内作出是否受理的决定。对于复杂、疑难或者特殊鉴定事项的委托，鉴定机构可以与委托人协商决定受理的时间。
鉴定机构应当对委托鉴定事项、鉴定材料等进行审查。对属于本机构司法鉴定业务范围，鉴定用途合法，提供的鉴定材料能够满足鉴定需要的，应当受理。
对于鉴定材料不完整、不充分，不能满足鉴定需要的，鉴定机构可以要求委托人补充；经补充后能够满足鉴定需要的，应当受理。
司法鉴定机构决定受理鉴定委托的，应当与委托人签订司法鉴定委托书。
工作日数余量 · 「自收到委托之日起七个工作日内」
-/
def check_f31bf9506cb9_27 := remaining .workday 7
theorem rule_f31bf9506cb9_27 (used : Nat) :
    (∃ r : Int, check_f31bf9506cb9_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f31bf9506cb9_27 .workday 6, check_f31bf9506cb9_27 .workday 7, check_f31bf9506cb9_27 .workday 8, check_f31bf9506cb9_27 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第三十二条　有下列情形之一的，鉴定机构可以接受办案机关委托进行重新鉴定：
（一）原鉴定人不具有从事委托鉴定事项执业资格的；
（二）原鉴定机构超出登记的业务范围组织鉴定的；
（三）原鉴定人应当回避没有回避的；
（四）办案机关准许诉讼当事人申请或者认为需要重新鉴定的；
（五）法律规定的其他情形。
任一情形 · 「有下列情形之一的，鉴定机构可以接受办案机关委托进行重新鉴定：」
-/
def check_f31bf9506cb9_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f31bf9506cb9_32 (x1 x2 x3 x4 x5 : Bool) :
    check_f31bf9506cb9_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f31bf9506cb9_32, and_assoc]
example : (check_f31bf9506cb9_32 false false false false false, check_f31bf9506cb9_32 false false false false true, check_f31bf9506cb9_32 true false false false false) =
    (false, true, true) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第四十五条　公民、法人和非法人组织对鉴定机构、鉴定人违法违规执业行为进行举报、投诉的，司法行政部门应当按照规定及时进行调查处理或者委托司法鉴定行业协会协助调查。司法鉴定行业协会协助调查后认为应当给予行政处罚的，向委托的司法行政部门提出书面处理建议。
司法行政部门应当自作出处理决定之日起七个工作日内，将举报、投诉处理结果以及不服处理结果的救济途径和期限等书面告知举报、投诉人和被举报、投诉人。
举报、投诉事项有下列情形之一的，不予受理：
（一）已经司法行政部门、相关行业主管部门处理，或者经行政复议、行政诉讼结案，且没有新的事实和证据的；
（二）对办案机关是否采信鉴定意见有异议的；
（三）仅对鉴定意见有异议的；
（四）对司法鉴定程序规则或者司法鉴定标准、技术规范的规定有异议的；
（五）举报、投诉事项不属于违反司法鉴定管理规定的。
任一情形 · 「举报、投诉事项有下列情形之一的，不予受理：」
-/
def check_f31bf9506cb9_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f31bf9506cb9_45 (x1 x2 x3 x4 x5 : Bool) :
    check_f31bf9506cb9_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f31bf9506cb9_45, and_assoc]
example : (check_f31bf9506cb9_45 false false false false false, check_f31bf9506cb9_45 false false false false true, check_f31bf9506cb9_45 true false false false false) =
    (false, true, true) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第四十七条　鉴定机构有下列情形之一的，由省或者设区的市司法行政部门给予警告，责令改正；有违法所得的，没收违法所得，可以处一万元以上三万元以下罚款；情节严重的，给予停止从事司法鉴定业务三个月以下的处罚：
（一）登记事项发生变化，未依法申请办理变更登记的;
（二）未经依法登记设立分支机构或者在登记执业场所外变相设立受案、代办、采样点的；
（三）涂改、出借、出租、转让司法鉴定许可证的；
（四）不依法受理司法鉴定委托的；
（五）未按规定或者约定出具司法鉴定意见的；
（六）拒绝接受司法行政部门监督检查的；
（七）法律、行政法规规定的其他情形。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f31bf9506cb9_47 := inBand 1000000 3000000
theorem rule_f31bf9506cb9_47 (fen : Nat) :
    check_f31bf9506cb9_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f31bf9506cb9_47 999999, check_f31bf9506cb9_47 1000000, check_f31bf9506cb9_47 3000000, check_f31bf9506cb9_47 3000001) =
    (false, true, true, false) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第四十八条　鉴定人有下列情形之一的，由省或者设区的市司法行政部门给予警告，责令改正；有违法所得的，没收违法所得，可以并处五千元以上一万元以下罚款；情节严重的，给予停止从事司法鉴定业务三个月以下的处罚：
（一）涂改、出借、出租、转让司法鉴定人执业证的；
（二）违反鉴定程序规定或者标准、技术规范进行鉴定的；
（三）私自接受司法鉴定委托的；
（四）违反保密规定的;
（五）无正当理由，不按时或者拒绝出具司法鉴定意见的；
（六）法律、行政法规规定的其他情形。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f31bf9506cb9_48 := inBand 500000 1000000
theorem rule_f31bf9506cb9_48 (fen : Nat) :
    check_f31bf9506cb9_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f31bf9506cb9_48 499999, check_f31bf9506cb9_48 500000, check_f31bf9506cb9_48 1000000, check_f31bf9506cb9_48 1000001) =
    (false, true, true, false) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第五十条　鉴定机构或者鉴定人有下列情形之一的，由省或者设区的市司法行政部门责令改正，有违法所得的，没收违法所得，可以处一万元以上三万元以下罚款；情节严重的，给予停止从事司法鉴定业务三个月以下的处罚：
（一）采取不正当竞争手段招揽业务的；
（二）组织本机构以外的鉴定人或者不具备合法资格的人员承办司法鉴定事项的；
（三）法律、行政法规规定的其他情形。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f31bf9506cb9_50 := inBand 1000000 3000000
theorem rule_f31bf9506cb9_50 (fen : Nat) :
    check_f31bf9506cb9_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f31bf9506cb9_50 999999, check_f31bf9506cb9_50 1000000, check_f31bf9506cb9_50 3000000, check_f31bf9506cb9_50 3000001) =
    (false, true, true, false) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第五十二条　司法行政部门和有关国家机关工作人员有下列行为之一的，由其所在单位或者上级主管部门、监察机关依法给予处分：
（一）违反法定条件和程序办理司法鉴定业务许可的；
（二）故意拖延履行法定职责的；
（三）索取或者收受鉴定机构、鉴定人、相关当事人财物或者谋取其他不正当利益的；
（四）非法干预鉴定机构、鉴定人的司法鉴定活动的；
（五）违反规定进行司法鉴定委托的；
（六）泄露在司法鉴定监督管理活动中获悉的国家秘密、商业秘密和个人隐私的；
（七）有其他滥用职权、徇私舞弊、玩忽职守行为的。
任一情形 · 「司法行政部门和有关国家机关工作人员有下列行为之一的，由其所在单位或者上级主管部门、监察机关依法给予处分：」
-/
def check_f31bf9506cb9_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f31bf9506cb9_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f31bf9506cb9_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f31bf9506cb9_52, and_assoc]
example : (check_f31bf9506cb9_52 false false false false false false false, check_f31bf9506cb9_52 false false false false false false true, check_f31bf9506cb9_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第五十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_f31bf9506cb9_56 := reached 20200101
theorem rule_f31bf9506cb9_56 (d : Nat) (h : check_f31bf9506cb9_56 d) (later : Nat) (le : d ≤ later) :
    check_f31bf9506cb9_56 later := reached_later h le
example : ¬ check_f31bf9506cb9_56 20191231 ∧ check_f31bf9506cb9_56 20200101 := by
  unfold check_f31bf9506cb9_56 reached
  decide

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文
第八条　备案审查工作机构收到报送备案的规范性文件后，应当及时备案登记，并在七日内按照职责分工分送人民代表大会有关专门委员会或者常务委员会有关工作机构。
人民代表大会有关专门委员会、常务委员会有关工作机构和备案审查工作机构可以对报送备案的规范性文件进行主动审查，提出意见。
日数余量 · 「七日内」
-/
def check_19dd859fe38f_8 := remaining .day 7
theorem rule_19dd859fe38f_8 (used : Nat) :
    (∃ r : Int, check_19dd859fe38f_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_19dd859fe38f_8 .day 6, check_19dd859fe38f_8 .day 7, check_19dd859fe38f_8 .day 8, check_19dd859fe38f_8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文
第十一条　备案审查工作机构收到审查要求后，应当及时登记、审查，并在七日内分送人民代表大会有关专门委员会、常务委员会有关工作机构审查。
备案审查工作机构收到审查建议后，应当及时登记，并在十五日内研究是否需要审查。需要审查的，同时分送人民代表大会有关专门委员会、常务委员会有关工作机构审查；不需要审查的，应当告知审查建议人，并书面说明理由。
对于不属于本级人民代表大会常务委员会备案范围的审查要求、审查建议，备案审查工作机构应当自登记之日起七日内告知审查要求人、审查建议人。
日数余量 · 「十五日内」
-/
def check_19dd859fe38f_11 := remaining .day 15
theorem rule_19dd859fe38f_11 (used : Nat) :
    (∃ r : Int, check_19dd859fe38f_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_19dd859fe38f_11 .day 14, check_19dd859fe38f_11 .day 15, check_19dd859fe38f_11 .day 16, check_19dd859fe38f_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文
第七条　开办市场应当具备下列条件：
(一)符合城市总体规划和市场布局规划；
(二)有相应的场地、设施和资金；
(三)有合法主体资格的开办者；
(四)有相应的经营服务机构和人员；
(五)经营范围符合国家规定。
全部条件 · 「开办市场应当具备下列条件：」
-/
def check_7380a93e5b7d_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7380a93e5b7d_7 (x1 x2 x3 x4 x5 : Bool) :
    check_7380a93e5b7d_7 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7380a93e5b7d_7, and_assoc]
example : (check_7380a93e5b7d_7 true true true true true, check_7380a93e5b7d_7 true true true true false, check_7380a93e5b7d_7 false true true true true) =
    (true, false, false) := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文
第二十二条　在地质灾害危险区内禁止下列行为：
（一）在崩塌危险区内取土、挖沙和露天采矿；
（二）在滑坡危险区内取土、挖沙、堆放渣石和弃土；
（三）在泥石流危险区内采伐林木、堆放渣石和弃土；
（四）在地面塌陷危险区内采矿、抽排地下水；
（五）在各类危险区内从事爆破、削坡、工程建设以及其他可能引发地质灾害的活动。
禁止行为 · 「在地质灾害危险区内禁止下列行为：」
-/
def check_7ae6630cecfb_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7ae6630cecfb_22 (x1 x2 x3 x4 x5 : Bool) :
    check_7ae6630cecfb_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7ae6630cecfb_22, and_assoc]
example : (check_7ae6630cecfb_22 false false false false false, check_7ae6630cecfb_22 false false false false true, check_7ae6630cecfb_22 true false false false false) =
    (false, true, true) := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文
第四十五条　违反本条例规定，有关人民政府、地质灾害防治主管部门、应急管理部门和其他有关部门有下列行为之一的，对直接负责的主管人员及其他直接责任人员依法给予处分：
（一）未按照突发性地质灾害应急预案的要求采取必要的预防措施，导致发生地质灾害的；
（二）未及时划定、公告地质灾害危险区，并设置警示标志的；
（三）接到地质灾害险情或者灾情报告后，未采取有效措施处置，造成人员伤亡或者重大财产损失的；
（四）公布虚假地质灾害信息，造成严重后果的；
（五）截留、挪用、私分或者变相私分地质灾害防治资金、物资的；
（六）其他滥用职权、徇私舞弊、玩忽职守的行为。
任一情形 · 「违反本条例规定，有关人民政府、地质灾害防治主管部门、应急管理部门和其他有关部门有下列行为之一的，对直接负责的主管人员及其他直接责任人员依法给予处分：」
-/
def check_7ae6630cecfb_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7ae6630cecfb_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7ae6630cecfb_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7ae6630cecfb_45, and_assoc]
example : (check_7ae6630cecfb_45 false false false false false false, check_7ae6630cecfb_45 false false false false false true, check_7ae6630cecfb_45 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文
第四十六条　违反本条例第二十二条规定，在地质灾害危险区内实施可能引发地质灾害行为的，由县级以上人民政府地质灾害防治主管部门责令停止违法行为，对单位处五万元以上十万元以下罚款，对个人处一万元以上三万元以下罚款；造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处三万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_7ae6630cecfb_46 := inBand 5000000 10000000
theorem rule_7ae6630cecfb_46 (fen : Nat) :
    check_7ae6630cecfb_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7ae6630cecfb_46 4999999, check_7ae6630cecfb_46 5000000, check_7ae6630cecfb_46 10000000, check_7ae6630cecfb_46 10000001) =
    (false, true, true, false) := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文
第四十七条　违反本条例第二十三条第一款、第二十四条第二款规定，建设单位有下列行为之一的，由县级以上人民政府地质灾害防治主管部门责令限期改正；逾期不改正的，责令停止生产、施工或者使用，处十万元以上三十万元以下罚款；造成严重后果的，处三十万元以上五十万元以下罚款：
（一）未按照规定对地质灾害易发区内建设工程进行地质灾害危险性评估的；
（二）配套的地质灾害治理工程未经验收或者经验收不合格，主体工程投入生产或者使用的。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_7ae6630cecfb_47 := inBand 10000000 30000000
theorem rule_7ae6630cecfb_47 (fen : Nat) :
    check_7ae6630cecfb_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_7ae6630cecfb_47 9999999, check_7ae6630cecfb_47 10000000, check_7ae6630cecfb_47 30000000, check_7ae6630cecfb_47 30000001) =
    (false, true, true, false) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第二十二条　城乡规划组织编制机关应当在城乡规划批准后三十日内将其向社会公布。但是，法律、行政法规规定不得公开的内容除外。
城市、县人民政府应当设立规划公开展示场所，免费向公众开放。乡、镇人民政府应当在镇、乡和村庄的公共场所设置展示牌，公示镇规划、乡规划和村庄规划。
日数余量 · 「三十日内」
-/
def check_e1b3cf9d3cad_22 := remaining .day 30
theorem rule_e1b3cf9d3cad_22 (used : Nat) :
    (∃ r : Int, check_e1b3cf9d3cad_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e1b3cf9d3cad_22 .day 29, check_e1b3cf9d3cad_22 .day 30, check_e1b3cf9d3cad_22 .day 31, check_e1b3cf9d3cad_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第三十二条　各项建设用地和建设工程应当符合城乡规划，依法取得规划许可。规划许可证件包括选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证。
城乡规划主管部门或者省人民政府确定的镇人民政府审查规划许可申请时，对申请事项直接关系他人重大利益的，应当在建设工程所涉及的区域进行公告。申请人、利害关系人享有陈述权和申辩权，城乡规划主管部门或者省人民政府确定的镇人民政府应当听取申请人、利害关系人的意见。申请人、利害关系人要求听证的，应当依法组织听证。
城乡规划主管部门或者省人民政府确定的镇人民政府对建设单位或者个人提出的规划许可申请，应当自受理之日起二十日内作出许可决定；有公开承诺办理期限的，应当在承诺的期限内作出许可决定。符合条件的，核发规划许可证；不符合条件的，不予核发规划许可证，并书面告知理由。
日数余量 · 「自受理之日起二十日内」
-/
def check_e1b3cf9d3cad_32 := remaining .day 20
theorem rule_e1b3cf9d3cad_32 (used : Nat) :
    (∃ r : Int, check_e1b3cf9d3cad_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e1b3cf9d3cad_32 .day 19, check_e1b3cf9d3cad_32 .day 20, check_e1b3cf9d3cad_32 .day 21, check_e1b3cf9d3cad_32 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第四十八条　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设和村民住宅集中建设的，应当按照以下程序办理乡村建设规划许可证：
(一)建设单位或者个人持建设项目批准、核准或者备案文件，建设工程设计方案，村民委员会书面意见以及法律、法规、规章规定的其他材料向乡、镇人民政府提出申请；
(二)乡、镇人民政府应当自受理之日起十日内，将初审意见及申报材料报城市、县人民政府城乡规划主管部门审查；
(三)城市、县人民政府城乡规划主管部门应当自收到初审意见之日起十日内作出审查决定。核发乡村建设规划许可证的，应当明确建设位置、建设规模，并附规划设计图纸。
日数余量 · 「自受理之日起十日内」
-/
def check_e1b3cf9d3cad_48 := remaining .day 10
theorem rule_e1b3cf9d3cad_48 (used : Nat) :
    (∃ r : Int, check_e1b3cf9d3cad_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e1b3cf9d3cad_48 .day 9, check_e1b3cf9d3cad_48 .day 10, check_e1b3cf9d3cad_48 .day 11, check_e1b3cf9d3cad_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第四十九条　在乡、村庄规划区内，农村村民易地新建或者超出原有宅基地范围建设住宅的，应当按照以下程序办理乡村建设规划许可证：
(一)农村村民应当持土地使用证明、村民委员会书面意见等材料向乡、镇人民政府提出申请；
(二)乡、镇人民政府应当自受理之日起十日内，将初审意见及申报材料报城市、县人民政府城乡规划主管部门审查；
(三)城市、县人民政府城乡规划主管部门应当自收到初审意见之日起十日内作出审查决定。核发乡村建设规划许可证的，应当明确建筑面积，房屋位置。
在乡、村庄规划区内，农村村民不超出原有宅基地范围建设住宅的，城市、县人民政府城乡规划主管部门可以委托乡、镇人民政府核发乡村建设规划许可证。乡、镇人民政府应当自核发乡村建设规划许可证之日起七日内，报城市、县人民政府城乡规划主管部门备案。
办理乡、村庄规划区内农村村民住宅建设许可，乡、镇人民政府和有关部门应当采取统一办理、联合办理或者集中办理等方式，简化程序，提高效率。
日数余量 · 「自受理之日起十日内」
-/
def check_e1b3cf9d3cad_49 := remaining .day 10
theorem rule_e1b3cf9d3cad_49 (used : Nat) :
    (∃ r : Int, check_e1b3cf9d3cad_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e1b3cf9d3cad_49 .day 9, check_e1b3cf9d3cad_49 .day 10, check_e1b3cf9d3cad_49 .day 11, check_e1b3cf9d3cad_49 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第五十八条　在城市、镇规划区内的建设工程竣工后，建设单位或者个人应当申请规划条件核实。城市、县人民政府城乡规划主管部门应当自受理申请之日起十个工作日内完成建设工程规划条件核实。经核实符合规划条件的，应当出具建设工程规划条件核实合格意见单；不符合规划条件的，应当书面要求建设单位或者个人进行整改。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_e1b3cf9d3cad_58 := remaining .workday 10
theorem rule_e1b3cf9d3cad_58 (used : Nat) :
    (∃ r : Int, check_e1b3cf9d3cad_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e1b3cf9d3cad_58 .workday 9, check_e1b3cf9d3cad_58 .workday 10, check_e1b3cf9d3cad_58 .workday 11, check_e1b3cf9d3cad_58 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第六十一条　有下列情形之一的，不得批准临时建设：
(一)压占道路红线、河道蓝线或者机场、铁路、公路建设控制范围内土地的；
(二)占用城市、县人民政府所在地镇绿地、广场、公共停车场(库)、文物保护范围或者其他公共活动场地的；
(三)占用输配电线路走廊、压占地下管线或者影响近期管线铺设的；
(四)城市、县人民政府规定的其他情形。
任一情形 · 「有下列情形之一的，不得批准临时建设：」
-/
def check_e1b3cf9d3cad_61 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e1b3cf9d3cad_61 (x1 x2 x3 x4 : Bool) :
    check_e1b3cf9d3cad_61 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e1b3cf9d3cad_61, and_assoc]
example : (check_e1b3cf9d3cad_61 false false false false, check_e1b3cf9d3cad_61 false false false true, check_e1b3cf9d3cad_61 true false false false) =
    (false, true, true) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第七十三条　违反本条例第五十五条规定，未经城市、县人民政府城乡规划主管部门或者乡、镇人民政府验线或者验线不合格继续建设的，由城市、县人民政府城乡规划主管部门或者乡、镇人民政府责令限期改正。逾期不改正的，由城市、县人民政府城乡规划主管部门对建设单位处五千元以上两万元以下罚款；对个人处一千元以上三千元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_e1b3cf9d3cad_73 := inBand 500000 2000000
theorem rule_e1b3cf9d3cad_73 (fen : Nat) :
    check_e1b3cf9d3cad_73 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e1b3cf9d3cad_73 499999, check_e1b3cf9d3cad_73 500000, check_e1b3cf9d3cad_73 2000000, check_e1b3cf9d3cad_73 2000001) =
    (false, true, true, false) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第七十四条　违反本条例第五十六条规定，未按要求在建设项目施工现场设置建设工程规划公示牌的，由县级以上人民政府城乡规划主管部门责令限期改正；逾期不改正的，责令停止建设，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e1b3cf9d3cad_74 := inBand 100000 500000
theorem rule_e1b3cf9d3cad_74 (fen : Nat) :
    check_e1b3cf9d3cad_74 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e1b3cf9d3cad_74 99999, check_e1b3cf9d3cad_74 100000, check_e1b3cf9d3cad_74 500000, check_e1b3cf9d3cad_74 500001) =
    (false, true, true, false) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文
第二十三条　城乡规划行政主管部门审查建设用地规划许可或者建设工程规划许可申请时，对许可事项直接关系他人重大利益的，应当告知该利害关系人。申请人、利害关系人有权进行陈述和申辩。城乡规划行政主管部门应当听取申请人、利害关系人的意见。申请人、利害关系人依法提出听证申请的，城乡规划行政主管部门应当依法组织听证。
城乡规划行政主管部门依法核发建设用地规划许可证或者建设工程规划许可证后，应当在核发之日起十五日内通过政府网站、设置公示栏公示等方式向社会公布核发结果。
省人民政府确定的镇人民政府在审查、核发建设工程规划许可证时，依照前两款规定执行。
公民、法人或者其他组织可以向城乡规划行政主管部门查询建设用地规划许可证或者建设工程规划许可证及其依据的控制性详细规划的具体内容。
日数余量 · 「十五日内」
-/
def check_466bca7dd46a_23 := remaining .day 15
theorem rule_466bca7dd46a_23 (used : Nat) :
    (∃ r : Int, check_466bca7dd46a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_466bca7dd46a_23 .day 14, check_466bca7dd46a_23 .day 15, check_466bca7dd46a_23 .day 16, check_466bca7dd46a_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文
第二十四条　控制性详细规划非经法定程序不得擅自修改。但有下列情形之一，确需修改的，应当按照本条例第二章、第三章规定的编制、审批程序进行：
（一）城市、镇总体规划发生变更，对控制性详细规划控制区域的功能与布局产生重大影响的；
（二）重大建设项目对控制性详细规划控制地块的功能与布局产生重大影响的；
（三）控制性详细规划的强制性内容存在明显缺陷，不适应经济社会发展需要的；
（四）法律、法规规定需要作出修改的其他情形。
任一情形 · 「但有下列情形之一，确需修改的，应当按照本条例第二章、第三章规定的编制、审批程序进行：」
-/
def check_466bca7dd46a_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_466bca7dd46a_24 (x1 x2 x3 x4 : Bool) :
    check_466bca7dd46a_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_466bca7dd46a_24, and_assoc]
example : (check_466bca7dd46a_24 false false false false, check_466bca7dd46a_24 false false false true, check_466bca7dd46a_24 true false false false) =
    (false, true, true) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文
第二十五条　公民、法人或者其他组织对违反控制性详细规划的行为可以向城乡规划行政主管部门和镇人民政府举报。城乡规划行政主管部门和镇人民政府接到举报后，应当及时查处，并在三十日内将处理情况回复举报人。
公民、法人或者其他组织认为城乡规划行政主管部门和省人民政府确定的镇人民政府违反控制性详细规划，出具规划条件、核发建设用地规划许可证或者建设工程规划许可证的，可以向其本级人民政府或者上级人民政府城乡规划行政主管部门举报，接到举报的人民政府或者城乡规划行政主管部门应当及时处理，并在六十日内将处理情况回复举报人。
日数余量 · 「三十日内」
-/
def check_466bca7dd46a_25 := remaining .day 30
theorem rule_466bca7dd46a_25 (used : Nat) :
    (∃ r : Int, check_466bca7dd46a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_466bca7dd46a_25 .day 29, check_466bca7dd46a_25 .day 30, check_466bca7dd46a_25 .day 31, check_466bca7dd46a_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文
第二十条　以划拨方式取得的土地使用权，确需转让的，必须按本条例第九条的规定，报有批准权的人民政府批准；但以划拨方式取得的土地使用权属于省直机关或者中央、省属企业、事业单位的，必须报省人民政府批准。
有下列情形之一的，适用前款规定：
（一）一方提供土地使用权，另一方提供资金合作开发建设房屋，并以产权分成的；
（二）以土地使用权出资与他人合资经营，土地使用权已成为合资经营的企业拥有的；
（三）以土地使用权作价入股的；
（四）收购、合并或者分立企业时，土地使用权转移给新的权利人所有的；
（五）以土地使用权抵债的；
（六）法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的，适用前款规定：」
-/
def check_0a05f7f7fd9a_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0a05f7f7fd9a_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0a05f7f7fd9a_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0a05f7f7fd9a_20, and_assoc]
example : (check_0a05f7f7fd9a_20 false false false false false false, check_0a05f7f7fd9a_20 false false false false false true, check_0a05f7f7fd9a_20 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文
第十条　设立房地产开发企业，应当符合下列条件：
(一)有自己的名称和组织机构；
(二)有固定的经营场所；
(三)有一百万元以上的注册资本，并应当提供具有验资资格的中介服务机构出具的验资证明；
(四)有五名以上持有资格证书的房地产专业、建筑工程专业的专职技术人员，两名以上持有资格证书的专职会计人员；
(五)法律、法规规定的其他条件。
全部条件 · 「设立房地产开发企业，应当符合下列条件：」
-/
def check_8f8537c30b88_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8f8537c30b88_10 (x1 x2 x3 x4 x5 : Bool) :
    check_8f8537c30b88_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8f8537c30b88_10, and_assoc]
example : (check_8f8537c30b88_10 true true true true true, check_8f8537c30b88_10 true true true true false, check_8f8537c30b88_10 false true true true true) =
    (true, false, false) := by decide

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文
第十一条　设立房地产开发企业，应当向县级以上人民政府工商行政管理机关申请登记。工商行政管理机关对符合本条例第十条规定条件的，应当在接到申请之日起三十日内予以登记，发给营业执照；对不符合规定条件的，不予登记。
日数余量 · 「三十日内」
-/
def check_8f8537c30b88_11 := remaining .day 30
theorem rule_8f8537c30b88_11 (used : Nat) :
    (∃ r : Int, check_8f8537c30b88_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8f8537c30b88_11 .day 29, check_8f8537c30b88_11 .day 30, check_8f8537c30b88_11 .day 31, check_8f8537c30b88_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文
第十二条　房地产开发企业在领取营业执照之日起三十日内，应当到登记机关所在地的县级以上人民政府房产主管部门备案，并按国家规定申请房地产开发企业资质等级。
备案必须提交以下文件：
(一)企业的营业执照复印件；
(二)企业的验资证明；
(三)专业技术人员的资格证书及聘用合同；
(四)法律、法规规定的其他文件。
日数余量 · 「三十日内」
-/
def check_8f8537c30b88_12 := remaining .day 30
theorem rule_8f8537c30b88_12 (used : Nat) :
    (∃ r : Int, check_8f8537c30b88_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8f8537c30b88_12 .day 29, check_8f8537c30b88_12 .day 30, check_8f8537c30b88_12 .day 31, check_8f8537c30b88_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文
第二十七条　已竣工的商品房在竣工验收合格之日起三十日内，应当向市、县人民政府房产主管部门申请确认产权，并领取房屋所有权证。
日数余量 · 「三十日内」
-/
def check_8f8537c30b88_27 := remaining .day 30
theorem rule_8f8537c30b88_27 (used : Nat) :
    (∃ r : Int, check_8f8537c30b88_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8f8537c30b88_27 .day 29, check_8f8537c30b88_27 .day 30, check_8f8537c30b88_27 .day 31, check_8f8537c30b88_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文
第四十八条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_17ff11528cde_48 := reached 20251101
theorem rule_17ff11528cde_48 (d : Nat) (h : check_17ff11528cde_48 d) (later : Nat) (le : d ≤ later) :
    check_17ff11528cde_48 later := reached_later h le
example : ¬ check_17ff11528cde_48 20251031 ∧ check_17ff11528cde_48 20251101 := by
  unfold check_17ff11528cde_48 reached
  decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第六十六条　违反本条例第十八条第二款规定，在设区的市城市建成区内，新建每小时二十蒸吨以下的燃烧煤炭、重油、渣油以及直接燃用生物质的锅炉，其他地区新建每小时十蒸吨以下的燃烧煤炭、重油、渣油以及直接燃用生物质的锅炉的，由生态环境主管部门报本级人民政府责令限期拆除，处二万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_22c0a992b1de_66 := inBand 2000000 10000000
theorem rule_22c0a992b1de_66 (fen : Nat) :
    check_22c0a992b1de_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_22c0a992b1de_66 1999999, check_22c0a992b1de_66 2000000, check_22c0a992b1de_66 10000000, check_22c0a992b1de_66 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
