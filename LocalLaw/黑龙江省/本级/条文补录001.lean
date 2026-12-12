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

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文
第四十九条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_113d7b3ae463_49 := reached 20240601
theorem rule_113d7b3ae463_49 (d : Nat) (h : check_113d7b3ae463_49 d) (later : Nat) (le : d ≤ later) :
    check_113d7b3ae463_49 later := reached_later h le
example : ¬ check_113d7b3ae463_49 20240531 ∧ check_113d7b3ae463_49 20240601 := by
  unfold check_113d7b3ae463_49 reached
  decide

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第十四条　国有资产占有单位有下列情形之一的，应当由依法成立的资产评估机构按照国家有关规定进行专利资产评估：
（一）转让专利申请权、专利权的；
（二）国有企业、事业单位在合并、分立或者终止前需要对其专利资产作价的；
（三）以国有专利资产与国外、香港、澳门、台湾地区的企业、个人进行合资、合作的；
（四）以国有专利资产作价出资参与成立有限责任公司或者股份有限公司的；
（五）从国外引进专利技术的。
任一情形 · 「国有资产占有单位有下列情形之一的，应当由依法成立的资产评估机构按照国家有关规定进行专利资产评估：」
-/
def check_5798946539f6_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5798946539f6_14 (x1 x2 x3 x4 x5 : Bool) :
    check_5798946539f6_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5798946539f6_14, and_assoc]
example : (check_5798946539f6_14 false false false false false, check_5798946539f6_14 false false false false true, check_5798946539f6_14 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第十九条　专利管理部门在收到专利纠纷请求书之日起七日内作出是否受理的书面决定，并送达请求人，在受理之日起七日内将请求书及其附件送达被请求人。
被请求人应当在收到请求书及其附件之日起十五日内提交答辩书，被请求人逾期不提交答辩书的，不影响专利管理部门对专利侵权纠纷的处理。
日数余量 · 「十五日内」
-/
def check_5798946539f6_19 := remaining .day 15
theorem rule_5798946539f6_19 (used : Nat) :
    (∃ r : Int, check_5798946539f6_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5798946539f6_19 .day 14, check_5798946539f6_19 .day 15, check_5798946539f6_19 .day 16, check_5798946539f6_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第二十二条　专利管理部门发现假冒他人专利、冒充专利的案件或者接到举报后，应当在七日内立案，并在立案之日起六个月内依法作出处理决定。
日数余量 · 「七日内」
-/
def check_5798946539f6_22 := remaining .day 7
theorem rule_5798946539f6_22 (used : Nat) :
    (∃ r : Int, check_5798946539f6_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5798946539f6_22 .day 6, check_5798946539f6_22 .day 7, check_5798946539f6_22 .day 8, check_5798946539f6_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第二十九条　专利服务中介机构出具虚假报告，与当事人串通谋取不正当利益，损害其他当事人的合法权益和社会公共利益的，由专利管理部门对专利服务中介机构给予警告、没收违法所得，并处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5798946539f6_29 := inBand 500000 2000000
theorem rule_5798946539f6_29 (fen : Nat) :
    check_5798946539f6_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5798946539f6_29 499999, check_5798946539f6_29 500000, check_5798946539f6_29 2000000, check_5798946539f6_29 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第三十一条　专利管理部门在调查核实专利侵权、查处假冒他人专利或者冒充专利时，有关单位或者个人拒不提供或者隐瞒、转移、毁灭与案件有关的档案、合同、图纸、账册等资料的，由专利管理部门处以五千元以上二万元以下的罚款；擅自启封、转移被封存、暂扣与案件有关的物品的，由专利管理部门处以三万元以上五万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5798946539f6_31 := inBand 500000 2000000
theorem rule_5798946539f6_31 (fen : Nat) :
    check_5798946539f6_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5798946539f6_31 499999, check_5798946539f6_31 500000, check_5798946539f6_31 2000000, check_5798946539f6_31 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文
第六十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_ff926fcc50f5_63 := reached 20210101
theorem rule_ff926fcc50f5_63 (d : Nat) (h : check_ff926fcc50f5_63 d) (later : Nat) (le : d ≤ later) :
    check_ff926fcc50f5_63 later := reached_later h le
example : ¬ check_ff926fcc50f5_63 20201231 ∧ check_ff926fcc50f5_63 20210101 := by
  unfold check_ff926fcc50f5_63 reached
  decide

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文
第七十一条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_2774f6746c99_71 := reached 20240301
theorem rule_2774f6746c99_71 (d : Nat) (h : check_2774f6746c99_71 d) (later : Nat) (le : d ≤ later) :
    check_2774f6746c99_71 later := reached_later h le
example : ¬ check_2774f6746c99_71 20240229 ∧ check_2774f6746c99_71 20240301 := by
  unfold check_2774f6746c99_71 reached
  decide

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文
第十六条　在重碳酸 ——碳酸矿泉水带内（包括南饮泉、北饮泉），现有的单位和居民，应当按照总体规划的规定，由管委会组织逐步迁出；对已关闭的水井、渗井未经批准不得重新启用；并禁止下列行为：
（一）任何建设开发活动；
（二）凿井，修建渗井；
（三）排放污水及生活垃圾。
禁止行为 · 「并禁止下列行为：」
-/
def check_c8471662bcb3_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c8471662bcb3_16 (x1 x2 x3 : Bool) :
    check_c8471662bcb3_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c8471662bcb3_16, and_assoc]
example : (check_c8471662bcb3_16 false false false, check_c8471662bcb3_16 false false true, check_c8471662bcb3_16 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文
第二十七条　依照本条例规定由管委会批准或者备案的事项，有法律、法规规定其批准、备案程序的从其规定；没有规定的按照以下规定办理：
（一）申请人向管委会提出书面申请；
（二）管委会接到申请后，应当在两日内作出是否受理决定；
（三）受理申请的，管委会应当在二十日内作出是否批准的决定；五日内答复是否予以备案或者采取其他措施。
日数余量 · 「两日内」
-/
def check_c8471662bcb3_27 := remaining .day 2
theorem rule_c8471662bcb3_27 (used : Nat) :
    (∃ r : Int, check_c8471662bcb3_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_c8471662bcb3_27 .day 1, check_c8471662bcb3_27 .day 2, check_c8471662bcb3_27 .day 3, check_c8471662bcb3_27 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文
第三十五条　管委会及其工作人员滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，由有关机关对其主要负责人和直接责任人给予行政处分：
（一）不执行总体规划的；
（二）不履行地质公园管理机构职责的；
（三）发现违法行为未及时处理的；
（四）违反本条例其他行为的。
任一情形 · 「管委会及其工作人员滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，由有关机关对其主要负责人和直接责任人给予行政处分：」
-/
def check_c8471662bcb3_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c8471662bcb3_35 (x1 x2 x3 x4 : Bool) :
    check_c8471662bcb3_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c8471662bcb3_35, and_assoc]
example : (check_c8471662bcb3_35 false false false false, check_c8471662bcb3_35 false false false true, check_c8471662bcb3_35 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文
第三十七条　违反本条例，有下列行为之一的，由管委会责令停止或者纠正违法行为，消除危害后果，并对直接责任人按照下列规定处罚处理：
（一）违反第六条第三款、第二十四条的规定,管委会应当责令其停止违法活动、限期改正，并处以所造成损失或者工程造价一至二倍的罚款。对违法建设工程，管委会可以查封或者依法没收；
（二）违反第十一条的规定，损坏火山锥体、熔岩、喷气锥（碟）、熔岩洞穴的，处以五万元以上十万元以下罚款；
（三）违反第二十三条的规定,污染、破坏水体的,处以十万元以上二十万元以下罚款；造成水污染事故的，按照《中华人民共和国水污染防治法》的相关规定进行处罚；
（四）违反第二十五条的规定,没收地质遗迹产品、物品和非法所得,并对责任人处以二千元以上一万元以下罚款；
（五）违反第三十条第二款、第三款，第三十二条第二款的规定，对直接责任人处以二百元以上一千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c8471662bcb3_37 := inBand 5000000 10000000
theorem rule_c8471662bcb3_37 (fen : Nat) :
    check_c8471662bcb3_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c8471662bcb3_37 4999999, check_c8471662bcb3_37 5000000, check_c8471662bcb3_37 10000000, check_c8471662bcb3_37 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第二十八条　立法建议项目有下列情形之一的，不予列入年度立法计划：
（一）超越立法权限或者主要内容与上位法相抵触的；
（二）拟解决的主要问题已经通过其他立法解决的；
（三）立法目的不明确，或者拟设定的制度、规范难以实现立法目的的；
（四）主要内容难以操作执行的；
（五）与主要内容相关的上位法正在修改，即将出台的。
任一情形 · 「立法建议项目有下列情形之一的，不予列入年度立法计划：」
-/
def check_56ec4f7d4708_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_56ec4f7d4708_28 (x1 x2 x3 x4 x5 : Bool) :
    check_56ec4f7d4708_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_56ec4f7d4708_28, and_assoc]
example : (check_56ec4f7d4708_28 false false false false false, check_56ec4f7d4708_28 false false false false true, check_56ec4f7d4708_28 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第九十七条　省人民代表大会及其常务委员会制定和批准的地方性法规，应当在公布后的30日内由常务委员会报全国人民代表大会常务委员会和国务院备案。
自治县的人民代表大会制定的自治条例和单行条例，由常务委员会报全国人民代表大会常务委员会和国务院备案；自治条例、单行条例报送备案时，应当说明对法律、行政法规、地方性法规作出变通的情况。
设区的市和自治县人民代表大会常务委员会应当在地方性法规、自治条例和单行条例批准后7个工作日内将备案所需材料报常务委员会，并同时报送相关电子文本。
日数余量 · 「30日内」
-/
def check_56ec4f7d4708_97 := remaining .day 30
theorem rule_56ec4f7d4708_97 (used : Nat) :
    (∃ r : Int, check_56ec4f7d4708_97 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_56ec4f7d4708_97 .day 29, check_56ec4f7d4708_97 .day 30, check_56ec4f7d4708_97 .day 31, check_56ec4f7d4708_97 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第九十八条　省人民政府、设区的市人民政府规章应当在公布后30日内报国务院备案，同时报本级人民代表大会常务委员会备案；设区的市人民政府制定的规章应当同时报常务委员会和省人民政府备案。
日数余量 · 「30日内」
-/
def check_56ec4f7d4708_98 := remaining .day 30
theorem rule_56ec4f7d4708_98 (used : Nat) :
    (∃ r : Int, check_56ec4f7d4708_98 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_56ec4f7d4708_98 .day 29, check_56ec4f7d4708_98 .day 30, check_56ec4f7d4708_98 .day 31, check_56ec4f7d4708_98 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文
第三十九条　常务委员会组成人员对各项报告的审议意见由有关专门委员会或者常务委员会工作部门、办公厅及时进行汇总整理，并在常务委员会会议结束后的十日内，由常务委员会办公厅转交省人民政府、省监察委员会、省高级人民法院、省人民检察院研究处理。除另有规定外，省人民政府、省监察委员会、省高级人民法院、省人民检察院应当将研究处理情况在三个月内向常务委员会提出书面报告。
有关专门委员会或者常务委员会工作部门应当与报告涉及的机关或者部门就审议意见进行沟通，了解掌握其主要负责人研究处理常务委员会组成人员审议意见的情况。
常务委员会办公厅对审议意见研究处理情况适时督办。
日数余量 · 「十日内」
-/
def check_7e6495edd671_39 := remaining .day 10
theorem rule_7e6495edd671_39 (used : Nat) :
    (∃ r : Int, check_7e6495edd671_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7e6495edd671_39 .day 9, check_7e6495edd671_39 .day 10, check_7e6495edd671_39 .day 11, check_7e6495edd671_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文
第三十四条　本条例自2007年12月1日起施行。
施行日 · 「本条例自2007年12月1日起施行。」
-/
def check_6093593b1cdf_34 := reached 20071201
theorem rule_6093593b1cdf_34 (d : Nat) (h : check_6093593b1cdf_34 d) (later : Nat) (le : d ≤ later) :
    check_6093593b1cdf_34 later := reached_later h le
example : ¬ check_6093593b1cdf_34 20071130 ∧ check_6093593b1cdf_34 20071201 := by
  unfold check_6093593b1cdf_34 reached
  decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文
第二十九条　本省通过下列方式提高行政许可服务效能：
（一）县级以上人民政府应当根据投资项目性质、投资规模等分类规范投资许可程序，精简许可要件，简化技术审查事项，强化项目决策与用地、规划等建设条件落实的协同，实行与相关许可在线并联办理；
（二）设区的市级以上人民政府（行政公署）应当按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）许可流程，推行并联审批、联合勘验、联合测绘、联合审图、联合竣工验收等方式，简化许可手续；
（三）建设施工受季节影响较大的投资项目，县级以上人民政府应当组织有关部门在冬季停工期集中办理开工建设所需的行政许可事项；
（四）市场主体依法取得土地使用权的投资项目，除房地产开发项目外，县级以上人民政府确定的部门应当自市场主体依法取得土地使用权之日起十日内组织自然资源、住建、人防、生态环境等部门提供联合预审服务；
（五）依法设立的行使相对集中行政许可权的政务服务机构办理的行政许可事项，加盖政务服务机构印章后具有法律效力，原实施机关不得重复审批。
依法需要现场勘验的，有关部门应当明确勘验期限，并根据实际情况对申请人开展指导。
市场主体依法取得资格、资质，在本省从事生产经营活动的，不得要求重复认定。
县级以上人民政府应当定期评价行政许可实施情况，优化办事流程，不得将行业规划布局和限制市场主体数量等不合理内容作为行政许可的条件，法律、行政法规另有规定的除外。
日数余量 · 「自市场主体依法取得土地使用权之日起十日内」
-/
def check_d525f3e32ae3_29 := remaining .day 10
theorem rule_d525f3e32ae3_29 (used : Nat) :
    (∃ r : Int, check_d525f3e32ae3_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d525f3e32ae3_29 .day 9, check_d525f3e32ae3_29 .day 10, check_d525f3e32ae3_29 .day 11, check_d525f3e32ae3_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文
第五十七条　县级以上人民政府应当组织有关部门梳理惠企政策清单，在黑龙江政务服务网、本级政府网站公布，并公布政策细则、政策解读、办事指南、兑现部门、联系人、联系方式。
县级以上人民政府和有关部门应当按照谁实施、谁负责的原则，在惠企政策发布后的七日内，主动通过手机短信、微信、小程序等市场主体容易获取的方式推送惠企政策。
县级以上人民政府和有关部门应当运用现代信息通信技术和方式按照有关规定及时共享各类涉及市场主体的数据，推行惠企政策精准推送、免申即享，符合条件的市场主体可以免予申报、直接享受政策；确需提出申请的，应当合理设置申请条件，公开申请程序，简化申报手续，加快推进一次申报、全程网办、快速兑现。
县级以上人民政府和有关部门应当在惠企政策兑现后按照规定开展政策评估。
日数余量 · 「七日内」
-/
def check_d525f3e32ae3_57 := remaining .day 7
theorem rule_d525f3e32ae3_57 (used : Nat) :
    (∃ r : Int, check_d525f3e32ae3_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d525f3e32ae3_57 .day 6, check_d525f3e32ae3_57 .day 7, check_d525f3e32ae3_57 .day 8, check_d525f3e32ae3_57 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文
第九十条　各级人民政府和有关部门、监察机关、司法机关及其工作人员不得有下列行为：
（一）干预工程建设、采购或者对合作者的自由选择；
（二）滥用权力袒护有关市场主体进行不正当竞争；
（三）强制或者变相强制市场主体购买指定商品，接受有偿服务、有偿宣传或者征订报刊、图书、音像资料等；
（四）向市场主体索要产品或者强行低价购买产品，要求市场主体无偿或者不合理低价提供劳务或者技术；
（五）借用市场主体财物，占用依法应当划拨给市场主体的拨款或者依法应当退还市场主体的税金、收费、政府性基金、补助资金等财物；
（六）要求市场主体接受法律、法规规定之外的经营性培训；
（七）侵害市场主体知识产权，或者泄露涉及市场主体商业秘密的信息；
（八）强制或者变相强制市场主体为其他单位、个人的金融借款提供担保，或者以市场主体名义借款给其他单位、个人使用；
（九）向市场主体摊派、索要赞助或者强制市场主体捐赠捐献、参加商业保险；
（十）强制或者变相强制市场主体在接受有关检查时暂停法律、法规许可的正常生产经营活动；
（十一）不及时公开惠企政策，造成市场主体不能公平享受惠企政策；
（十二）其他损害营商环境或者侵害市场主体合法权益的行为。
禁止行为 · 「各级人民政府和有关部门、监察机关、司法机关及其工作人员不得有下列行为：」
-/
def check_d525f3e32ae3_90 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_d525f3e32ae3_90 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_d525f3e32ae3_90 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_d525f3e32ae3_90, and_assoc]
example : (check_d525f3e32ae3_90 false false false false false false false false false false false false, check_d525f3e32ae3_90 false false false false false false false false false false false true, check_d525f3e32ae3_90 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文
第九十三条　各级人民政府和有关部门、司法机关及其工作人员违反本条例规定、损害营商环境，有下列情形之一的，监察机关或者其他有权机关应当依纪依法从重处理：
（一）造成重大损失或者恶劣影响的；
（二）不在规定期限内解决历史遗留问题的；
（三）一年内受到两次以上处理的；
（四）弄虚作假、隐瞒事实或者干扰、阻碍调查处理的；
（五）打击、报复、威胁投诉人、举报人、办案人、证人或者通过行政执法手段施加压力的；
（六）与违法人员相互勾结，包庇、纵容违法的；
（七）枉法办案、徇私舞弊的；
（八）其他依纪依法应当从重处理的情形。
任一情形 · 「各级人民政府和有关部门、司法机关及其工作人员违反本条例规定、损害营商环境，有下列情形之一的，监察机关或者其他有权机关应当依纪依法从重处理：」
-/
def check_d525f3e32ae3_93 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d525f3e32ae3_93 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d525f3e32ae3_93 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d525f3e32ae3_93, and_assoc]
example : (check_d525f3e32ae3_93 false false false false false false false false, check_d525f3e32ae3_93 false false false false false false false true, check_d525f3e32ae3_93 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文
第九十九条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_d525f3e32ae3_99 := reached 20260301
theorem rule_d525f3e32ae3_99 (d : Nat) (h : check_d525f3e32ae3_99 d) (later : Nat) (le : d ≤ later) :
    check_d525f3e32ae3_99 later := reached_later h le
example : ¬ check_d525f3e32ae3_99 20260228 ∧ check_d525f3e32ae3_99 20260301 := by
  unfold check_d525f3e32ae3_99 reached
  decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第十五条　符合首次业主大会会议召开条件的，街道办事处或者乡镇人民政府应当自收到筹备业主大会书面申请之日起四十五日内，组织、指导成立首次业主大会会议筹备组（以下简称筹备组）。
筹备组成员除业主代表，街道办事处或者乡镇人民政府，居（村）民委员会代表外，可以吸收建设单位、辖区公安派出所等单位代表参加，组长由街道办事处或者乡镇人民政府代表担任。筹备组成员人数应当为九人以上单数，其中业主代表所占比例不得低于筹备组总人数的百分之五十。
筹备组中的业主代表由街道办事处或者乡镇人民政府在业主自荐或者推荐的基础上确定，业主代表应当符合本条例第十九条有关业主委员会成员条件的规定。筹备组成员中应当有中国共产党党员，鼓励和支持各级人大代表、政协委员参加筹备组。
筹备组应当自成立之日起三日内，将成员名单以及与筹备工作相关的个人信息、工作职责在物业管理区域显著位置公示，公示期不少于七日。业主对筹备组成员有异议的，由街道办事处或者乡镇人民政府协调处理。
筹备组决定重大事项须经筹备组成员过半数同意方为有效。
筹备组发布的通知或者公告，应当加盖居（村）民委员会公章。
日数余量 · 「自收到筹备业主大会书面申请之日起四十五日内」
-/
def check_e2ed5c52b1e0_15 := remaining .day 45
theorem rule_e2ed5c52b1e0_15 (used : Nat) :
    (∃ r : Int, check_e2ed5c52b1e0_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_e2ed5c52b1e0_15 .day 44, check_e2ed5c52b1e0_15 .day 45, check_e2ed5c52b1e0_15 .day 46, check_e2ed5c52b1e0_15 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第十六条　筹备组履行下列职责：
（一）确认并公示业主身份、业主人数以及所拥有的专有部分面积；
（二）确定首次业主大会会议召开的时间、地点、形式和内容；
（三）草拟管理规约、业主大会议事规则；
（四）确定首次业主大会会议表决规则；
（五）制定业主委员会成员候选人产生办法，确定业主委员会成员候选人名单；
（六）制定业主委员会选举办法；
（七）完成召开首次业主大会会议的其他准备工作。
前款内容应当在首次业主大会会议召开十五日前，在物业管理区域显著位置公示。业主对公示内容有异议的，筹备组应当记录并作出答复。
筹备组应当自组建之日起九十日内组织召开首次业主大会会议。首次业主大会会议结束时，筹备组自动解散。
日数余量 · 「自组建之日起九十日内」
-/
def check_e2ed5c52b1e0_16 := remaining .day 90
theorem rule_e2ed5c52b1e0_16 (used : Nat) :
    (∃ r : Int, check_e2ed5c52b1e0_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_e2ed5c52b1e0_16 .day 89, check_e2ed5c52b1e0_16 .day 90, check_e2ed5c52b1e0_16 .day 91, check_e2ed5c52b1e0_16 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第十九条　业主委员会由五至十五人的单数成员组成，每届任期一般不超过五年，成员可以连选连任。一个物业管理区域分期建设或者尚有部分物业未交付使用的，应当预留成员名额，待交付使用后陆续补充。业主委员会主任、副主任在业主委员会成员中推选产生。鼓励、支持中国共产党党员和各级人大代表、政协委员参加业主委员会。
业主委员会成员应当是物业管理区域内的业主，并具备下列条件：
（一）具有完全民事行为能力；
（二）遵守法律、法规，热心公益事业，责任心强，具有一定的组织能力和文化水平，具备必要的工作时间；
（三）未被列为失信被执行人；
（四）本人、配偶及其直系亲属未在为本物业管理区域服务的物业服务企业任职；
（五）未有本条例规定的物业使用和维护禁止性规定的行为；
（六）未有法律、法规规定的其他不宜担任业主委员会成员的情形。
业主委员会成员候选人应当书面承诺符合前款规定的条件，全面履行工作职责，不以权谋私。
业主委员会成员可以实行差额或者等额选举，具体选举办法由业主大会议事规则规定。实行差额选举的，未当选但得票数达到规定票数的候选人，可以当选候补成员，并按照得票多少的顺序在业主委员会成员出现空缺时依次递补。候补成员人数不得超过业主委员会成员总数的百分之五十；候补成员可以列席业主委员会会议，可以发表意见，但不享有表决权。
业主委员会应当自依法选举产生之日起五日内，在物业管理区域显著位置公示业主委员会成员、候补成员名单以及联系方式。
日数余量 · 「自依法选举产生之日起五日内」
-/
def check_e2ed5c52b1e0_19 := remaining .day 5
theorem rule_e2ed5c52b1e0_19 (used : Nat) :
    (∃ r : Int, check_e2ed5c52b1e0_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e2ed5c52b1e0_19 .day 4, check_e2ed5c52b1e0_19 .day 5, check_e2ed5c52b1e0_19 .day 6, check_e2ed5c52b1e0_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第二十条　业主委员会应当自选举产生之日起三十日内，向物业所在地街道办事处或者乡镇人民政府备案，并提供下列资料：
（一）业主大会会议记录和会议决定；
（二）业主大会议事规则；
（三）管理规约；
（四）业主委员会首次会议记录和会议决定；
（五）业主委员会成员和候补成员名单等基本信息。
街道办事处或者乡镇人民政府对符合前款规定条件的，应当在五日内予以备案，并出具业主大会、业主委员会备案证明和印章刻制证明。业主委员会可以持备案证明和印章刻制证明按照有关规定刻制业主大会印章和业主委员会印章。业主委员会印章印文中应当包含名称和届别。
备案事项发生变更的，业主委员会应当自变更之日起三十日内，向原备案机关备案。
街道办事处或者乡镇人民政府应当将备案情况及时告知所在地县级物业行政主管部门。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_e2ed5c52b1e0_20 := remaining .day 30
theorem rule_e2ed5c52b1e0_20 (used : Nat) :
    (∃ r : Int, check_e2ed5c52b1e0_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2ed5c52b1e0_20 .day 29, check_e2ed5c52b1e0_20 .day 30, check_e2ed5c52b1e0_20 .day 31, check_e2ed5c52b1e0_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第二十七条　业主委员会成员有下列情形之一的，成员资格应当终止：
（一）以书面形式向业主委员会提出辞职的；
（二）不再是本物业管理区域内业主的；
（三）因健康等原因无法履行职责但未提出辞职的；
（四）拒不召集、拒不参加或者阻挠召开业主委员会会议的；
（五）违反书面承诺的；
（六）一年内累计缺席业主委员会会议总次数一半以上的；
（七）法律、法规以及管理规约规定的其他情形。
属于前款第一项、第二项情形的，其成员资格自情形发生之日起自然终止；属于前款第三项情形的，经业主大会会议讨论通过，其成员资格终止；属于前款第四项、第五项、第六项情形的，经业主大会会议讨论通过，罢免其成员资格；属于前款第七项情形的，按照相关规定处理。
业主委员会成员资格根据本条例规定自然终止、被终止或者被罢免的，业主委员会应当停止其履行职责，报所在地街道办事处、乡镇人民政府备案，并在物业管理区域显著位置公示。
业主委员会成员应当自资格终止之日起五日内将其保管的有关财务账簿凭证、档案等文件资料、印章以及其他属于全体业主所有的财物移交给业主委员会。
日数余量 · 「自资格终止之日起五日内」
-/
def check_e2ed5c52b1e0_27 := remaining .day 5
theorem rule_e2ed5c52b1e0_27 (used : Nat) :
    (∃ r : Int, check_e2ed5c52b1e0_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e2ed5c52b1e0_27 .day 4, check_e2ed5c52b1e0_27 .day 5, check_e2ed5c52b1e0_27 .day 6, check_e2ed5c52b1e0_27 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第三十九条　业主委员会应当与业主大会依法选聘的物业服务人订立书面物业服务合同。
物业服务合同的内容一般包括服务事项、服务质量、服务费用的标准和收取办法、维修资金的使用、服务用房的管理和使用、服务期限、服务交接、纠纷解决方式、双方违约责任、解除合同条件等条款。
物业服务合同示范文本由省物业行政主管部门制定，报省市场监督管理部门备案。
物业服务人公开作出的有利于业主的服务承诺，为物业服务合同的组成部分。
物业服务人应当自物业服务合同订立或者变更之日起十五日内，向物业所在地县级物业行政主管部门备案。
物业行政主管部门应当将备案情况及时告知街道办事处或者乡镇人民政府。
日数余量 · 「自物业服务合同订立或者变更之日起十五日内」
-/
def check_e2ed5c52b1e0_39 := remaining .day 15
theorem rule_e2ed5c52b1e0_39 (used : Nat) :
    (∃ r : Int, check_e2ed5c52b1e0_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e2ed5c52b1e0_39 .day 14, check_e2ed5c52b1e0_39 .day 15, check_e2ed5c52b1e0_39 .day 16, check_e2ed5c52b1e0_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第四十七条　物业服务合同当事人一方依法提出解除物业服务合同的，应当按照有关规定执行。物业服务合同未约定通知期限的，提出解除合同的当事人应当提前六十日书面通知另一方，并在物业管理区域显著位置公示。
业主依法共同决定续聘的，业主委员会或者物业管理委员会应当在物业服务合同期满前三十日内与物业服务人续订物业服务合同。
解除物业服务合同前，物业服务人不得擅自停止物业服务。解除物业服务合同后，业主委员会或者物业管理委员会应当在五日内向所在地县级物业行政主管部门备案。物业行政主管部门应当将备案情况及时告知街道办事处或者乡镇人民政府，并在物业管理信息平台公示相关信息。
日数余量 · 「五日内」
-/
def check_e2ed5c52b1e0_47 := remaining .day 5
theorem rule_e2ed5c52b1e0_47 (used : Nat) :
    (∃ r : Int, check_e2ed5c52b1e0_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e2ed5c52b1e0_47 .day 4, check_e2ed5c52b1e0_47 .day 5, check_e2ed5c52b1e0_47 .day 6, check_e2ed5c52b1e0_47 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第四十八条　物业服务合同终止的，原物业服务人应当在约定期限或者物业服务合同依法解除后十五日内，或者在接到解聘通知之日起三十日内退出物业管理区域，结清预收、代收和预付、代付的有关费用，将物业共用部位、共用设施设备、物业服务用房等资产和相关设施，以及物业服务所必须的相关资料，交还给业主委员会、物业管理委员会、决定自行管理的业主或者其指定的人，并配合新选聘的物业服务人做好其他交接工作。
原物业服务人不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠、干扰、妨碍新选聘的物业服务人进行服务。
新选聘的物业服务人按照约定承接物业时，应当对物业共用部位、共用设施设备进行查验，并保存查验记录。
日数余量 · 「十五日内」
-/
def check_e2ed5c52b1e0_48 := remaining .day 15
theorem rule_e2ed5c52b1e0_48 (used : Nat) :
    (∃ r : Int, check_e2ed5c52b1e0_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e2ed5c52b1e0_48 .day 14, check_e2ed5c52b1e0_48 .day 15, check_e2ed5c52b1e0_48 .day 16, check_e2ed5c52b1e0_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第六十八条　违反本条例规定，物业行政主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门的工作人员不依法履行监督管理职责，有下列行为之一的，由有权机关依法给予处分：
（一）与物业服务人串通，阻碍业主大会成立、业主委员会选举的；
（二）对符合备案条件的申请，不予备案的；
（三）对物业管理区域内违法行为不予查处的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，物业行政主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门的工作人员不依法履行监督管理职责，有下列行为之一的，由有权机关依法给予处分：」
-/
def check_e2ed5c52b1e0_68 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e2ed5c52b1e0_68 (x1 x2 x3 x4 : Bool) :
    check_e2ed5c52b1e0_68 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e2ed5c52b1e0_68, and_assoc]
example : (check_e2ed5c52b1e0_68 false false false false, check_e2ed5c52b1e0_68 false false false true, check_e2ed5c52b1e0_68 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第六十九条　违反本条例规定，建设单位未对承接查验全过程进行影像记录，或者在业主办理入住手续时，未主动公开承接查验协议或者现场未播放承接查验影像资料，或者影像资料未包含安防监控、消防、特种设备等重要设施设备查验内容的，由市、县级物业行政主管部门处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e2ed5c52b1e0_69 := inBand 1000000 3000000
theorem rule_e2ed5c52b1e0_69 (fen : Nat) :
    check_e2ed5c52b1e0_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e2ed5c52b1e0_69 999999, check_e2ed5c52b1e0_69 1000000, check_e2ed5c52b1e0_69 3000000, check_e2ed5c52b1e0_69 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第七十条　违反本条例规定，对物业承接查验发现的问题，建设单位未按照约定期限整改落实或者未签订承接查验协议的，由市、县级物业行政主管部门责令限期改正；逾期不改正的，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_e2ed5c52b1e0_70 := inBand 5000000 10000000
theorem rule_e2ed5c52b1e0_70 (fen : Nat) :
    check_e2ed5c52b1e0_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e2ed5c52b1e0_70 4999999, check_e2ed5c52b1e0_70 5000000, check_e2ed5c52b1e0_70 10000000, check_e2ed5c52b1e0_70 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第七十一条　违反本条例规定，建设单位有下列行为之一的，由市、县级物业行政主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款：
（一）未备案物业管理区域的；
（二）未在房屋买卖合同中明示经备案的物业管理区域的；
（三）未提出召开首次业主大会会议申请或者提供筹备首次业主大会会议所需资料的；
（四）未承担前期物业承接查验费用和首次业主大会会议筹备经费的；
（五）未在销售场所公示前期物业服务合同的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e2ed5c52b1e0_71 := inBand 1000000 3000000
theorem rule_e2ed5c52b1e0_71 (fen : Nat) :
    check_e2ed5c52b1e0_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e2ed5c52b1e0_71 999999, check_e2ed5c52b1e0_71 1000000, check_e2ed5c52b1e0_71 3000000, check_e2ed5c52b1e0_71 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第七十四条　违反本条例规定，前期物业服务人未按照规定在交接后办理备案或者物业服务人在订立、变更物业服务合同后未按照规定备案的，由县级物业行政主管部门责令限期改正；逾期不改正的，处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_e2ed5c52b1e0_74 := inBand 3000000 5000000
theorem rule_e2ed5c52b1e0_74 (fen : Nat) :
    check_e2ed5c52b1e0_74 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_e2ed5c52b1e0_74 2999999, check_e2ed5c52b1e0_74 3000000, check_e2ed5c52b1e0_74 5000000, check_e2ed5c52b1e0_74 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第七十五条　违反本条例规定，物业服务人有下列行为之一的，由市、县级物业行政主管部门处以十万元以上二十万元以下罚款，并在二年以内不得参加物业服务招投标活动；有违法所得的，没收违法所得：
（一）未经法定程序，擅自接管物业服务项目的；
（二）违反法律、法规规定或者物业服务合同约定，停止物业服务的；
（三）被解聘或者物业服务合同终止后，拒不退出物业管理区域的。
两次违反前款第二项规定的，除依法处罚外，该物业服务企业不得承接新的物业服务项目，其法定代表人和股东不得在新成立的物业服务企业担任法定代表人或者股东。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_e2ed5c52b1e0_75 := inBand 10000000 20000000
theorem rule_e2ed5c52b1e0_75 (fen : Nat) :
    check_e2ed5c52b1e0_75 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e2ed5c52b1e0_75 9999999, check_e2ed5c52b1e0_75 10000000, check_e2ed5c52b1e0_75 20000000, check_e2ed5c52b1e0_75 20000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第七十六条　违反本条例规定，物业服务人有下列行为之一的，由市、县级物业行政主管部门责令限期改正；逾期不改正的，处以一万元以上十万元以下罚款，并在二年以内不得参加物业服务招投标活动：
（一）未按照规定办理交接手续的；
（二）拒不移交有关资料、财物、资产的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e2ed5c52b1e0_76 := inBand 1000000 10000000
theorem rule_e2ed5c52b1e0_76 (fen : Nat) :
    check_e2ed5c52b1e0_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e2ed5c52b1e0_76 999999, check_e2ed5c52b1e0_76 1000000, check_e2ed5c52b1e0_76 10000000, check_e2ed5c52b1e0_76 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第七十七条　违反本条例规定，物业服务人有下列行为之一的，由市、县级物业行政主管部门责令限期改正；逾期不改正的，处以五千元以上二万元以下罚款：
（一）物业档案资料缺失的；
（二）在不得设置车位的物业管理区域设置车位的；
（三）采取停止供电、供水、供热、供气，限制业主进出小区、入户、使用电梯以及车辆进出车位方式，催交物业费的；
（四）泄露业主信息的；
（五）未按照规定提供免费代投递服务或者提供免费寄存场所的；
（六）除执行政府依法实施的应急处置措施和其他管理措施等原因外，限制、阻碍专业经营单位进入物业管理区域提供相应服务的；
（七）未公示有关信息的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e2ed5c52b1e0_77 := inBand 500000 2000000
theorem rule_e2ed5c52b1e0_77 (fen : Nat) :
    check_e2ed5c52b1e0_77 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e2ed5c52b1e0_77 499999, check_e2ed5c52b1e0_77 500000, check_e2ed5c52b1e0_77 2000000, check_e2ed5c52b1e0_77 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第七十九条　业主、物业使用人和物业服务人违反本条例禁止行为规定的，由县级物业行政主管部门或者其他有关行政主管部门，依照相关法律、法规给予行政处罚。
物业服务人对业主和物业使用人违反本条例规定的禁止行为负有报告义务而未及时报告的，处以二千元以上五千元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e2ed5c52b1e0_79 := inBand 200000 500000
theorem rule_e2ed5c52b1e0_79 (fen : Nat) :
    check_e2ed5c52b1e0_79 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e2ed5c52b1e0_79 199999, check_e2ed5c52b1e0_79 200000, check_e2ed5c52b1e0_79 500000, check_e2ed5c52b1e0_79 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第八十条　违反本条例规定，业主委员会未按照业主大会议事规则、管理规约履行工作职责的，由县级物业行政主管部门责令限期改正；有违法所得的，没收违法所得，并对直接负责的主管人员和其他直接责任人员处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_e2ed5c52b1e0_80 := inBand 300000 1000000
theorem rule_e2ed5c52b1e0_80 (fen : Nat) :
    check_e2ed5c52b1e0_80 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_e2ed5c52b1e0_80 299999, check_e2ed5c52b1e0_80 300000, check_e2ed5c52b1e0_80 1000000, check_e2ed5c52b1e0_80 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文
第七十条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_c60da1b0126d_70 := reached 20220701
theorem rule_c60da1b0126d_70 (d : Nat) (h : check_c60da1b0126d_70 d) (later : Nat) (le : d ≤ later) :
    check_c60da1b0126d_70 later := reached_later h le
example : ¬ check_c60da1b0126d_70 20220630 ∧ check_c60da1b0126d_70 20220701 := by
  unfold check_c60da1b0126d_70 reached
  decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第九条　发展散装水泥、预拌混凝土和预拌砂浆有下列情形之一，确需给予补贴的，由散装水泥管理机构按照国家有关规定办理：
（一）散装水泥、预拌混凝土和预拌砂浆新技术、新产品研发和应用项目；
（二）散装水泥、预拌混凝土和预拌砂浆物流及应用、农村散装水泥配送网点建设，地区散装水泥物流中心建设等方面的试点、示范项目；
（三）散装水泥、预拌混凝土和预拌砂浆标准体系建设；
（四）符合国家规定的其他项目。
任一情形 · 「发展散装水泥、预拌混凝土和预拌砂浆有下列情形之一，确需给予补贴的，由散装水泥管理机构按照国家有关规定办理：」
-/
def check_7511d632e827_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7511d632e827_9 (x1 x2 x3 x4 : Bool) :
    check_7511d632e827_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7511d632e827_9, and_assoc]
example : (check_7511d632e827_9 false false false false, check_7511d632e827_9 false false false true, check_7511d632e827_9 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第二十一条　建设单位有下列情形之一的，应当向散装水泥管理机构提出申请，经散装水泥管理机构批准，可以使用袋装水泥或者现场搅拌混凝土、砂浆：
（一）因交通运输条件限制，散装水泥、预拌混凝土和预拌砂浆专用车辆无法达到施工现场的；
（二）需要使用特种水泥、混凝土和砂浆，生产企业无法有效供应的；
（三）施工现场一百公里以内无法供应散装水泥或者四十公里以内无法供应预拌混凝土和预拌砂浆的；
（四）建设工程水泥使用总量三十吨以下，混凝土使用总量二百立方米以下，砂浆使用总量一百吨以下的。
任一情形 · 「建设单位有下列情形之一的，应当向散装水泥管理机构提出申请，经散装水泥管理机构批准，可以使用袋装水泥或者现场搅拌混凝土、砂浆：」
-/
def check_7511d632e827_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7511d632e827_21 (x1 x2 x3 x4 : Bool) :
    check_7511d632e827_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7511d632e827_21, and_assoc]
example : (check_7511d632e827_21 false false false false, check_7511d632e827_21 false false false true, check_7511d632e827_21 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第三十二条　违反本条例规定，水泥生产企业、水泥使用单位未达到规定的水泥散装率、散装水泥使用率的，由散装水泥行政主管部门委托其所属的散装水泥管理机构责令改正，并按照袋装水泥销售量或者使用量处以每吨二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_7511d632e827_32 := inBand 2000 5000
theorem rule_7511d632e827_32 (fen : Nat) :
    check_7511d632e827_32 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_7511d632e827_32 1999, check_7511d632e827_32 2000, check_7511d632e827_32 5000, check_7511d632e827_32 5001) =
    (false, true, true, false) := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第三十三条　违反本条例第十五条、第十六条、第十七条规定的，由散装水泥管理机构责令限期改正；逾期未改正的, 由散装水泥行政主管部门委托其所属的散装水泥管理机构处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_7511d632e827_33 := inBand 3000000 5000000
theorem rule_7511d632e827_33 (fen : Nat) :
    check_7511d632e827_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_7511d632e827_33 2999999, check_7511d632e827_33 3000000, check_7511d632e827_33 5000000, check_7511d632e827_33 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第三十四条　违反本条例第十八条规定，工程监理机构在实施监理过程中未履行职责的，由散装水泥行政主管部门委托其所属的散装水泥管理机构处以三万元以上五万元以下罚款；工程监理人员未履行职责的，处以三千元以上五千元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_7511d632e827_34 := inBand 3000000 5000000
theorem rule_7511d632e827_34 (fen : Nat) :
    check_7511d632e827_34 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_7511d632e827_34 2999999, check_7511d632e827_34 3000000, check_7511d632e827_34 5000000, check_7511d632e827_34 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第三十六条　违反本条例第二十四条规定，水泥生产企业新建、扩建或者改建水泥生产项目，未按照规定的标准进行设计和同步建设的，由散装水泥行政主管部门委托其所属的散装水泥管理机构责令改正，并处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_7511d632e827_36 := inBand 3000000 5000000
theorem rule_7511d632e827_36 (fen : Nat) :
    check_7511d632e827_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_7511d632e827_36 2999999, check_7511d632e827_36 3000000, check_7511d632e827_36 5000000, check_7511d632e827_36 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第四十条　违反本条例第三十一条第二款规定，水泥生产企业，应当使用散装水泥的建设单位、预拌混凝土和预拌砂浆生产企业、水泥制品企业，拒绝检查、核实或者不提供相关票据和资料的，由散装水泥行政主管部门委托其所属的散装水泥管理机构责令改正，并处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_7511d632e827_40 := inBand 3000000 5000000
theorem rule_7511d632e827_40 (fen : Nat) :
    check_7511d632e827_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_7511d632e827_40 2999999, check_7511d632e827_40 3000000, check_7511d632e827_40 5000000, check_7511d632e827_40 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文
第五十一条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_e2406d99cb28_51 := reached 20251201
theorem rule_e2406d99cb28_51 (d : Nat) (h : check_e2406d99cb28_51 d) (later : Nat) (le : d ≤ later) :
    check_e2406d99cb28_51 later := reached_later h le
example : ¬ check_e2406d99cb28_51 20251130 ∧ check_e2406d99cb28_51 20251201 := by
  unfold check_e2406d99cb28_51 reached
  decide

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文
第二十四条　县级以上人民政府绿化委员会办公室工作人员或者主管人员有下列行为之一的，由其所在单位或者上一级部门对直接负责的主管人员和其他直接责任人员给予行政处分：
（一）贪污、挪用认种认养费、社会捐赠资金和物资的；
（二）提供的苗木不符合规定标准造成损失的；
（三）瞒报、拒报义务植树适龄公民人数和义务植树任务完成情况的；
（四）在义务植树活动的组织、管理和检查验收中严重失职的；
（五）其他有滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「县级以上人民政府绿化委员会办公室工作人员或者主管人员有下列行为之一的，由其所在单位或者上一级部门对直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_b4b01a578af5_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b4b01a578af5_24 (x1 x2 x3 x4 x5 : Bool) :
    check_b4b01a578af5_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b4b01a578af5_24, and_assoc]
example : (check_b4b01a578af5_24 false false false false false, check_b4b01a578af5_24 false false false false true, check_b4b01a578af5_24 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第八条　符合公章刻制业、旅馆业开办条件的，应当在取得市场监督管理部门登记后三十日内，向所在地县级公安机关提出申请，取得《特种行业许可证》。
日数余量 · 「三十日内」
-/
def check_864f6caba34a_8 := remaining .day 30
theorem rule_864f6caba34a_8 (used : Nat) :
    (∃ r : Int, check_864f6caba34a_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_864f6caba34a_8 .day 29, check_864f6caba34a_8 .day 30, check_864f6caba34a_8 .day 31, check_864f6caba34a_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第三十二条　违反本条例，有下列情形之一的，处以警告；警告后仍未改正的，处以二百元以上五百元以下罚款：
（一）治安员或者保安员违反第十五条第二款规定，未依法履行职责的；
（二）旅馆业留宿无身份证件的旅客，未向公安机关报告的。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_864f6caba34a_32 := inBand 20000 50000
theorem rule_864f6caba34a_32 (fen : Nat) :
    check_864f6caba34a_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_864f6caba34a_32 19999, check_864f6caba34a_32 20000, check_864f6caba34a_32 50000, check_864f6caba34a_32 50001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第三十五条　除娱乐场所、互联网上网服务营业场所外的公共场所和除旅馆业、典当业以外的特种行业，在经营过程中发现违反治安管理或者涉嫌犯罪的行为、违禁物品、公安机关通报协查的人员或者物品，未按照规定向公安机关报告的，给予警告；情节严重的，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_864f6caba34a_35 := inBand 50000 100000
theorem rule_864f6caba34a_35 (fen : Nat) :
    check_864f6caba34a_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_864f6caba34a_35 49999, check_864f6caba34a_35 50000, check_864f6caba34a_35 100000, check_864f6caba34a_35 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第三十六条　违反本条例，有下列情形之一的，责令限期改正，处以二百元以上五百元以下罚款：
（一）旅馆业、公章刻制业、典当业未配备符合治安管理信息系统要求的设施或者未按规定向公安机关报送相关信息的；
（二）公章刻制业刻制公章后，未按规定备案的；
（三）公章刻制业对作废的公章未按规定销毁或者未按规定送交公安机关处理的；
（四）旧移动电话、电脑交易业收售无原始发票和无本人有效身份证件的旧移动电话、电脑的。
任一情形 · 「违反本条例，有下列情形之一的，责令限期改正，处以二百元以上五百元以下罚款：」
-/
def check_864f6caba34a_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_864f6caba34a_36 (x1 x2 x3 x4 : Bool) :
    check_864f6caba34a_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_864f6caba34a_36, and_assoc]
example : (check_864f6caba34a_36 false false false false, check_864f6caba34a_36 false false false true, check_864f6caba34a_36 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第三十七条　违反本条例，有下列情形之一的，责令限期改正，处以五百元以上一千元以下罚款：
（一）洗浴等场所提供住宿服务，在零时后未对留宿旅客进行登记的；
（二）旅馆业对旅客遗留的财物，未妥善保管或者未送交公安机关处理的；
（三）公章刻制业委托其他单位和个人加工、制作公章的；
（四）经营开锁业，违反第二十条第一项、第三项、第四项规定的；
（五）在登记的场所外从事旧移动电话、电脑交易的；
（六）废旧金属收购业违反第二十二条第二项规定的；
（七）收当、寄卖无民事行为能力人、限制民事行为能力人所持有的贵重物品，收购无民事行为能力人、限制民事行为能力人所持有的旧移动电话、电脑，加工、置换无民事行为能力人、限制民事行为能力人所持有的金银首饰的；
（八）除旅馆业、废旧金属收购业、机动车维修业以外的其他特种行业，违反第十六条第六项规定的。
任一情形 · 「违反本条例，有下列情形之一的，责令限期改正，处以五百元以上一千元以下罚款：」
-/
def check_864f6caba34a_37 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_864f6caba34a_37 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_864f6caba34a_37 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_864f6caba34a_37, and_assoc]
example : (check_864f6caba34a_37 false false false false false false false false, check_864f6caba34a_37 false false false false false false false true, check_864f6caba34a_37 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第三十八条　违反本条例，有下列情形之一的，责令限期改正，逾期不改的，处以五百元以上一千元以下罚款：
（一）旅馆业、公章刻制业有变更、注销情形，未按规定到公安机关办理变更、注销手续的；
（二）治安责任人未依法履行第十一条规定的责任的；
（三）公共场所和特种行业的法定代表人或者负责人、保安员、治安员，未按规定接受治安业务培训的。
任一情形 · 「违反本条例，有下列情形之一的，责令限期改正，逾期不改的，处以五百元以上一千元以下罚款：」
-/
def check_864f6caba34a_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_864f6caba34a_38 (x1 x2 x3 : Bool) :
    check_864f6caba34a_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_864f6caba34a_38, and_assoc]
example : (check_864f6caba34a_38 false false false, check_864f6caba34a_38 false false true, check_864f6caba34a_38 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第三十九条　废旧金属收购业违反第十六条第六项规定的，责令改正，视情节轻重，处以二千元以上五千元以下的罚款、责令停业整顿。
机动车维修业违反第十六条第六项规定的，责令改正，处以五百元以上三千元以下罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_864f6caba34a_39 := inBand 200000 500000
theorem rule_864f6caba34a_39 (fen : Nat) :
    check_864f6caba34a_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_864f6caba34a_39 199999, check_864f6caba34a_39 200000, check_864f6caba34a_39 500000, check_864f6caba34a_39 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第四十一条　娱乐场所为第十六条第一项所列违法犯罪活动提供条件的，没收违法所得和非法财物，责令停业整顿三个月至六个月；情节严重的，对直接负责的主管人员和其他直接责任人员处以一万元以上二万元以下罚款。
其他公共场所和特种行业为第十六条第一项所列违法犯罪活动提供条件的，依照《中华人民共和国治安管理处罚法》等有关法律、法规的规定处罚；有关法律、法规未作出规定的，责令改正，处以五百元以上一千元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_864f6caba34a_41 := inBand 1000000 2000000
theorem rule_864f6caba34a_41 (fen : Nat) :
    check_864f6caba34a_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_864f6caba34a_41 999999, check_864f6caba34a_41 1000000, check_864f6caba34a_41 2000000, check_864f6caba34a_41 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第二十二条　任何单位和个人不得有下列行为：
（一）擅自拆除、损坏安全技术防范系统的设备、设施；
（二）擅自改变安全技术防范系统的用途和使用范围；
（三）擅自删除、修改、破坏安全技术防范系统的运行程序或者记录；
（四）其他破坏或者妨碍安全技术防范系统正常使用的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4291c2ce2b84_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4291c2ce2b84_22 (x1 x2 x3 x4 : Bool) :
    check_4291c2ce2b84_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4291c2ce2b84_22, and_assoc]
example : (check_4291c2ce2b84_22 false false false false, check_4291c2ce2b84_22 false false false true, check_4291c2ce2b84_22 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第二十七条　任何单位和个人不得有下列行为：
（一）非法使用、传播安全技术防范系统信息资料；
（二）隐匿、删改、毁弃安全技术防范系统采集的信息资料；
（三）其他违法使用安全技术防范系统信息的情形。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4291c2ce2b84_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4291c2ce2b84_27 (x1 x2 x3 : Bool) :
    check_4291c2ce2b84_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4291c2ce2b84_27, and_assoc]
example : (check_4291c2ce2b84_27 false false false, check_4291c2ce2b84_27 false false true, check_4291c2ce2b84_27 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第三十三条　违反本条例规定，未经备案，销售未纳入工业产品生产许可证制度或者安全认证制度管理的安全技术防范产品的，处三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_4291c2ce2b84_33 := inBand 300000 500000
theorem rule_4291c2ce2b84_33 (fen : Nat) :
    check_4291c2ce2b84_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_4291c2ce2b84_33 299999, check_4291c2ce2b84_33 300000, check_4291c2ce2b84_33 500000, check_4291c2ce2b84_33 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第三十四条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，处三千元以上一万元以下罚款：
（一）应当安装安全技术防范系统而未安装的；
（二）安全技术防范系统的设计方案应当经公安机关审核而未审核的；
（三）安全技术防范系统未经验收或者验收不合格，擅自投入使用的；
（四）未经批准擅自在社会公共区域安装安全技术防范产品和系统的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_4291c2ce2b84_34 := inBand 300000 1000000
theorem rule_4291c2ce2b84_34 (fen : Nat) :
    check_4291c2ce2b84_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_4291c2ce2b84_34 299999, check_4291c2ce2b84_34 300000, check_4291c2ce2b84_34 1000000, check_4291c2ce2b84_34 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第三十七条　违反本条例第二十条第一项、第二项、第三项规定的，责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。违反本条例第二十条第四项规定并且没有委托运营服务单位的，责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_4291c2ce2b84_37 := inBand 100000 300000
theorem rule_4291c2ce2b84_37 (fen : Nat) :
    check_4291c2ce2b84_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_4291c2ce2b84_37 99999, check_4291c2ce2b84_37 100000, check_4291c2ce2b84_37 300000, check_4291c2ce2b84_37 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第三十八条　违反本条例第二十二条、第二十七条规定的，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4291c2ce2b84_38 := inBand 100000 500000
theorem rule_4291c2ce2b84_38 (fen : Nat) :
    check_4291c2ce2b84_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4291c2ce2b84_38 99999, check_4291c2ce2b84_38 100000, check_4291c2ce2b84_38 500000, check_4291c2ce2b84_38 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文
第十条　具有下列情形之一的人员，同等条件下，应当优先招聘为辅警：
（一）烈士、因公牺牲人民警察和辅警的配偶、子女；
（二）退役军人、见义勇为人员；
（三）警察类、政法类院校或者政法专业毕业生；
（四）国家和省规定的其他应当优先招聘人员。
任一情形 · 「具有下列情形之一的人员，同等条件下，应当优先招聘为辅警：」
-/
def check_1c05df9149d2_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c05df9149d2_10 (x1 x2 x3 x4 : Bool) :
    check_1c05df9149d2_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c05df9149d2_10, and_assoc]
example : (check_1c05df9149d2_10 false false false false, check_1c05df9149d2_10 false false false true, check_1c05df9149d2_10 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文
第十一条　具有下列情形之一的，不得招聘为辅警：
（一）曾被追究刑事责任或者涉嫌违法犯罪被立案调查、侦查尚未结案的；
（二）曾受到行政拘留、司法拘留处罚的；
（三）被开除公职、开除军籍或者因违纪违规被辞退解聘的；
（四）被依法列为失信联合惩戒对象的；
（五）从事辅警工作合同期未满擅自离职的；
（六）国家和省规定的不适宜从事警务辅助工作的其他情形。
任一情形 · 「具有下列情形之一的，不得招聘为辅警：」
-/
def check_1c05df9149d2_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1c05df9149d2_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1c05df9149d2_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1c05df9149d2_11, and_assoc]
example : (check_1c05df9149d2_11 false false false false false false, check_1c05df9149d2_11 false false false false false true, check_1c05df9149d2_11 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文
第四十四条　有下列情形之一的，公安机关应当解除劳动合同：
（一）编造或者散布有损国家声誉、反对党的路线方针政策、违反国家法律法规信息的；
（二）严重违反公安机关工作纪律或者辅警管理有关规定的；
（三）工作中出现严重失误，造成重大影响或者严重后果的；
（四）违反社会公德，或者从事有损公安机关、辅警形象的活动，造成不良社会影响的；
（五）利用辅警身份或者工作便利从事非法活动的；
（六）擅自行使应当由人民警察行使的职权造成不良后果的；
（七）违反保密规定，泄露警务工作秘密的；
（八）被证明不适宜继续从事辅警工作的其他情形。
任一情形 · 「有下列情形之一的，公安机关应当解除劳动合同：」
-/
def check_1c05df9149d2_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1c05df9149d2_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1c05df9149d2_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1c05df9149d2_44, and_assoc]
example : (check_1c05df9149d2_44 false false false false false false false false, check_1c05df9149d2_44 false false false false false false false true, check_1c05df9149d2_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文
第二十六条　在高速公路和公路封闭路段上禁止下列行为：
（一）拦截或检查车辆；
（二）停车乘降旅客；
（三）非机动车、行人和牲畜进入。
禁止行为 · 「在高速公路和公路封闭路段上禁止下列行为：」
-/
def check_847340ced319_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_847340ced319_26 (x1 x2 x3 : Bool) :
    check_847340ced319_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_847340ced319_26, and_assoc]
example : (check_847340ced319_26 false false false, check_847340ced319_26 false false true, check_847340ced319_26 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文
第十七条　申报农产品气候品质评价应当符合下列条件：
（一）农产品已列入农产品气候品质评价备选目录；
（二）农产品品质与所在区域气候条件密切相关；
（三）农产品具有相应的气候品质评价指标；
（四）农产品主要生产区域有满足评价需求的区域自动气象站或者农田小气候站；
（五）农产品质量和产地环境符合国家强制性技术标准和规范要求。
全部条件 · 「申报农产品气候品质评价应当符合下列条件：」
-/
def check_d1fd2b37119a_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_d1fd2b37119a_17 (x1 x2 x3 x4 x5 : Bool) :
    check_d1fd2b37119a_17 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_d1fd2b37119a_17, and_assoc]
example : (check_d1fd2b37119a_17 true true true true true, check_d1fd2b37119a_17 true true true true false, check_d1fd2b37119a_17 false true true true true) =
    (true, false, false) := by decide

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文
第三十二条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_d1fd2b37119a_32 := reached 20230601
theorem rule_d1fd2b37119a_32 (d : Nat) (h : check_d1fd2b37119a_32 d) (later : Nat) (le : d ≤ later) :
    check_d1fd2b37119a_32 later := reached_later h le
example : ¬ check_d1fd2b37119a_32 20230531 ∧ check_d1fd2b37119a_32 20230601 := by
  unfold check_d1fd2b37119a_32 reached
  decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文
第三十二条　在村道上禁止下列行为：
（一）非法设卡、收费、罚款和拦截车辆；
（二）在村道建筑控制区范围内修建建筑物和地面构筑物；
（三）损坏村道附属设施；
（四）在村道及村道用地范围内进行损坏、污染和影响村道畅通的活动。
禁止行为 · 「在村道上禁止下列行为：」
-/
def check_9f51e910a6a9_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9f51e910a6a9_32 (x1 x2 x3 x4 : Bool) :
    check_9f51e910a6a9_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9f51e910a6a9_32, and_assoc]
example : (check_9f51e910a6a9_32 false false false false, check_9f51e910a6a9_32 false false false true, check_9f51e910a6a9_32 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文
第四十二条　违反本条例规定，有下列行为之一的，由交通运输主管部门责令限期改正，并给予下列处罚：
（一）未经批准擅自修改建设标准的，处以三万元以上五万元以下罚款；
（二）转包或者违法分包公路设计、施工和监理业务的，没收违法所得，三年内不得进入公路设计、施工和监理市场，并处以公路设计、施工和监理费用的百分之十至百分之二十的罚款；造成工程质量责任事故的单位，依法承担建设单位的经济损失，并处事故造成全部损失费用的百分之五至百分之十罚款；
（三）未按规定办理施工许可擅自施工的，处以五千元以上一万元以下罚款；
（四）未组织项目交工验收或者验收不合格擅自投入使用的，处以二万元以上三万元以下罚款；
（五）在村道上非法设卡、收费、罚款和拦截车辆的，由县级交通运输主管部门责令改正，没收违法所得，并处违法所得三倍以下罚款；没有违法所得的，处以一万元以下罚款。对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_9f51e910a6a9_42 := inBand 3000000 5000000
theorem rule_9f51e910a6a9_42 (fen : Nat) :
    check_9f51e910a6a9_42 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_9f51e910a6a9_42 2999999, check_9f51e910a6a9_42 3000000, check_9f51e910a6a9_42 5000000, check_9f51e910a6a9_42 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文
第四十四条　违反本条例规定，有下列行为之一的，由农村公路管理机构责令限期改正，并处五千元以下罚款：
（一）擅自占用、挖掘村道的；
（二）损坏村道附属设施的；
（三）在村道及村道用地范围内进行损坏、污染和影响村道畅通活动的；
（四）擅自在村道上增设平面交叉道口的；
（五）车辆超过限高、限长、限宽及限重规定标准擅自在村道上行驶的。
任一情形 · 「违反本条例规定，有下列行为之一的，由农村公路管理机构责令限期改正，并处五千元以下罚款：」
-/
def check_9f51e910a6a9_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9f51e910a6a9_44 (x1 x2 x3 x4 x5 : Bool) :
    check_9f51e910a6a9_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9f51e910a6a9_44, and_assoc]
example : (check_9f51e910a6a9_44 false false false false false, check_9f51e910a6a9_44 false false false false true, check_9f51e910a6a9_44 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文
第三十六条　从事农村可再生能源开发利用的国家工作人员有下列行为之一的，由有关部门依法给予行政处分：
（一）不执行国家和省下达的农村可再生能源开发利用项目建设计划的；
（二）对需要进行技术审核的农村可再生能源开发利用工程项目，未依法进行技术审核的；
（三）不履行管理和服务职责，或者发现违反本条例的行为未及时依法查处的；
（四）利用职权限制或者阻碍农村可再生能源开发利用的；
（五）徇私舞弊、玩忽职守，以及其他违反本条例的行为。
任一情形 · 「从事农村可再生能源开发利用的国家工作人员有下列行为之一的，由有关部门依法给予行政处分：」
-/
def check_fbffbd5cd8bd_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fbffbd5cd8bd_36 (x1 x2 x3 x4 x5 : Bool) :
    check_fbffbd5cd8bd_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fbffbd5cd8bd_36, and_assoc]
example : (check_fbffbd5cd8bd_36 false false false false false, check_fbffbd5cd8bd_36 false false false false true, check_fbffbd5cd8bd_36 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第四十七条　违反本条例规定，各级人民政府、相关部门或者其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）侵占集体资产的；
（二）将征地补偿费集体留存部分和非经营性收益分给成员的；
（三）向农村集体经济组织或者其成员进行摊派的；
（四）强制农村集体经济组织或者其成员提供劳务或者捐助的；
（五）强制农村集体经济组织安排配套资金的；
（六）违规干预农村集体经济组织运营造成损失的；
（七）未依法履行农村集体经济组织管理职责的；
（八）滥用职权、玩忽职守、徇私舞弊的其他行为。
任一情形 · 「违反本条例规定，各级人民政府、相关部门或者其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_dfdb2f762c2a_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_dfdb2f762c2a_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_dfdb2f762c2a_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_dfdb2f762c2a_47, and_assoc]
example : (check_dfdb2f762c2a_47 false false false false false false false false, check_dfdb2f762c2a_47 false false false false false false false true, check_dfdb2f762c2a_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第四十八条　违反本条例规定，挪用、截留集体资产，将农村集体经济组织资金作为国有资金管理或者存入个人账户的，责令限期改正，有违法所得的，没收违法所得，对直接责任人员处以两万元罚款；没有违法所得的，对直接责任人员处以一万元罚款。侵占、私分集体资产的，责令退赔，对直接责任人员处以两万元罚款。对哄抢、破坏集体资产的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
固定资产报废、资产盘亏和坏账损失处理未报送核准的，责令限期改正，对直接责任人员处以三千元以上五千元以下罚款；造成损失的，责令赔偿。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_dfdb2f762c2a_48 := inBand 300000 500000
theorem rule_dfdb2f762c2a_48 (fen : Nat) :
    check_dfdb2f762c2a_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_dfdb2f762c2a_48 299999, check_dfdb2f762c2a_48 300000, check_dfdb2f762c2a_48 500000, check_dfdb2f762c2a_48 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第四十九条　违反本条例规定，农村集体经济组织未按规定进行资产评估和价值重估的，对直接责任人员处以三千元以上五千元以下罚款；造成损失的，责令赔偿。
农村集体经济组织未按规定期限发包机动地的，对直接责任人员处以一万元以上二万元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_dfdb2f762c2a_49 := inBand 300000 500000
theorem rule_dfdb2f762c2a_49 (fen : Nat) :
    check_dfdb2f762c2a_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_dfdb2f762c2a_49 299999, check_dfdb2f762c2a_49 300000, check_dfdb2f762c2a_49 500000, check_dfdb2f762c2a_49 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第五十条　违反本条例规定，农村集体经济组织违规举债的，责令限期改正，对直接责任人员处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_dfdb2f762c2a_50 := inBand 1000000 2000000
theorem rule_dfdb2f762c2a_50 (fen : Nat) :
    check_dfdb2f762c2a_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_dfdb2f762c2a_50 999999, check_dfdb2f762c2a_50 1000000, check_dfdb2f762c2a_50 2000000, check_dfdb2f762c2a_50 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第五十一条　违反本条例规定，农村集体经济组织未按规定通过产权交易平台进行交易的，责令限期改正，对直接责任人员处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_dfdb2f762c2a_51 := inBand 300000 1000000
theorem rule_dfdb2f762c2a_51 (fen : Nat) :
    check_dfdb2f762c2a_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_dfdb2f762c2a_51 299999, check_dfdb2f762c2a_51 300000, check_dfdb2f762c2a_51 1000000, check_dfdb2f762c2a_51 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第五十二条　违反本条例规定，滞留、挪用、截留专项用于农村集体经济组织项目资金或者款物的，农村集体经济组织未按规定进行财务公开的，责令限期改正；逾期拒不改正的，对直接责任人员处以一万元罚款。
授意或者强令农村集体经济组织财会人员伪造凭证、账簿或者提供虚假财务报告的，对直接责任人员处以五千元以上五万元以下罚款。
出租、出借银行账户的，有违法所得的，没收违法所得，对直接责任人员处以二万元罚款；没有违法所得的，对直接责任人员处以一万元罚款；造成损失的，责令赔偿。
坐收坐支、设账外账的，责令限期改正，对直接责任人员处以五千元罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_dfdb2f762c2a_52 := inBand 500000 5000000
theorem rule_dfdb2f762c2a_52 (fen : Nat) :
    check_dfdb2f762c2a_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_dfdb2f762c2a_52 499999, check_dfdb2f762c2a_52 500000, check_dfdb2f762c2a_52 5000000, check_dfdb2f762c2a_52 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文
第二十六条　禁止危害农田水利工程设施的下列行为：
（一）侵占、损毁农田水利工程设施；
（二）危害农田水利工程设施安全的爆破、打井、采石、取土等活动；
（三）堆放阻碍蓄水、输水、排水的物体；
（四）建设妨碍蓄水、输水、排水的建筑物和构筑物；
（五）向塘坝、沟渠排放污水、倾倒垃圾以及其他废弃物。
禁止行为 · 「禁止危害农田水利工程设施的下列行为：」
-/
def check_342de8a767b8_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_342de8a767b8_26 (x1 x2 x3 x4 x5 : Bool) :
    check_342de8a767b8_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_342de8a767b8_26, and_assoc]
example : (check_342de8a767b8_26 false false false false false, check_342de8a767b8_26 false false false false true, check_342de8a767b8_26 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文
第三十八条　水行政主管部门和其他相关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）农田水利工程建设不符合农田水利规划的；
（二）对符合法定条件的农田水利工程取水申请不予受理或者不在法定期限内批准的；
（三）对不符合法定条件的农田水利工程项目申请人签发取水申请批准文件或者发放取水许可证的；
（四）截留、挤占、挪用国家投入的农田水利建设资金的；
（五）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「水行政主管部门和其他相关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_342de8a767b8_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_342de8a767b8_38 (x1 x2 x3 x4 x5 : Bool) :
    check_342de8a767b8_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_342de8a767b8_38, and_assoc]
example : (check_342de8a767b8_38 false false false false false, check_342de8a767b8_38 false false false false true, check_342de8a767b8_38 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文
第四十一条　违反本条例规定，未经水行政主管部门批准占用农业灌溉水源、灌排工程的，由县以上水行政主管部门责令停止违法行为，限期改正；造成灌排工程报废或者失去部分功能的，限期拆除违法设施、恢复原状或者赔偿损失，并处以一万元以上五万元以下的罚款；逾期不拆除违法设施的，强制拆除，所需费用由违法单位或者个人承担。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_342de8a767b8_41 := inBand 1000000 5000000
theorem rule_342de8a767b8_41 (fen : Nat) :
    check_342de8a767b8_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_342de8a767b8_41 999999, check_342de8a767b8_41 1000000, check_342de8a767b8_41 5000000, check_342de8a767b8_41 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文
第八条　经营者有下列情形之一的，属于不正当价格行为：
（一）相互串通，操纵市场价格，损害其他经营者或者消费者的合法权益；
（二）在依法降价处理鲜活商品、季节性商品、积压商品等商品外，为了排挤竞争对手或者独占市场，以低于成本的价格倾销，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益；
（三）捏造、散布涨价信息，哄抬价格，推动商品价格过高上涨的；
（四）利用虚假的或者使人误解的价格手段，诱骗消费者或者其他经营者与其进行交易；
（五）提供相同商品或者服务，对具有同等交易条件的其他经营者实行价格歧视；
（六）采取抬高等级或者压低等级等手段收购、销售商品或者提供服务，变相提高或者压低价格；
（七）法律、行政法规禁止的其他不正当价格行为。
任一情形 · 「经营者有下列情形之一的，属于不正当价格行为：」
-/
def check_5381e953ac77_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5381e953ac77_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5381e953ac77_8 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5381e953ac77_8, and_assoc]
example : (check_5381e953ac77_8 false false false false false false false, check_5381e953ac77_8 false false false false false false true, check_5381e953ac77_8 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文
第四十条　违反本条例规定，通过道路跨省运输动物，未经省人民政府设立的指定通道入省境或者过省境，或者未经动物防疫监督检查站在《动物检疫合格证明》上加盖指定通道专用章的，由县级以上人民政府农业农村主管部门对运输人处五千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
接收动物的《动物检疫合格证明》上未加盖指定通道专用章的，由县级以上人民政府农业农村主管部门对接收人处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d327951cded6_40 := inBand 1000000 5000000
theorem rule_d327951cded6_40 (fen : Nat) :
    check_d327951cded6_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d327951cded6_40 999999, check_d327951cded6_40 1000000, check_d327951cded6_40 5000000, check_d327951cded6_40 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文
第四十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_d327951cded6_42 := reached 20220101
theorem rule_d327951cded6_42 (d : Nat) (h : check_d327951cded6_42 d) (later : Nat) (le : d ≤ later) :
    check_d327951cded6_42 later := reached_later h le
example : ¬ check_d327951cded6_42 20211231 ∧ check_d327951cded6_42 20220101 := by
  unfold check_d327951cded6_42 reached
  decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第十三条　人力资源和社会保障行政部门在实施劳动保障监察过程中发现案件不属于自己管辖的，应当在五个工作日内移送有管辖权的人力资源和社会保障行政部门管辖。对用人单位责任人欠薪逃匿涉嫌诈骗等犯罪的，应当移送公安机关。
工作日数余量 · 「五个工作日内」
-/
def check_87247e0a3ac6_13 := remaining .workday 5
theorem rule_87247e0a3ac6_13 (used : Nat) :
    (∃ r : Int, check_87247e0a3ac6_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_87247e0a3ac6_13 .workday 4, check_87247e0a3ac6_13 .workday 5, check_87247e0a3ac6_13 .workday 6, check_87247e0a3ac6_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第十九条　人力资源和社会保障行政部门对于有下列情形之一的，应当作出不予受理决定并告知举报、投诉人：
（一） 举报、投诉事项不属于劳动保障监察事项的；
（二） 举报、投诉事项应当或者已经按照劳动争议处理程序申请仲裁，或者已经提起诉讼的；
（三） 举报、投诉人不能提供被举报、投诉用人单位的名称、住所以及合法权益受侵害的相关事实材料的；
（四） 举报、投诉事项不属于自己管辖的；
（五） 被举报、投诉的违反劳动保障法律、法规或者规章的行为在二年内未被人力资源和社会保障行政部门发现的。
任一情形 · 「人力资源和社会保障行政部门对于有下列情形之一的，应当作出不予受理决定并告知举报、投诉人：」
-/
def check_87247e0a3ac6_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_87247e0a3ac6_19 (x1 x2 x3 x4 x5 : Bool) :
    check_87247e0a3ac6_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_87247e0a3ac6_19, and_assoc]
example : (check_87247e0a3ac6_19 false false false false false, check_87247e0a3ac6_19 false false false false true, check_87247e0a3ac6_19 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第二十一条　经人力资源和社会保障行政部门立案调查的案件因当事人逃匿、死亡、无法取得相关证据或者其他法定事由，致使调查无法进行的，经本级人力资源和社会保障行政部门负责人批准，中止案件的调查。中止调查的情形消除后，人力资源和社会保障行政部门应当恢复调查。调查期限自恢复调查之日起继续计算。    延长调查期限和中止调查的案件有投诉人的，人力资源和社会保障行政部门应当自批准延长调查期限或者中止调查之日起三个工作日内书面告知投诉人。
工作日数余量 · 「自批准延长调查期限或者中止调查之日起三个工作日内」
-/
def check_87247e0a3ac6_21 := remaining .workday 3
theorem rule_87247e0a3ac6_21 (used : Nat) :
    (∃ r : Int, check_87247e0a3ac6_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_87247e0a3ac6_21 .workday 2, check_87247e0a3ac6_21 .workday 3, check_87247e0a3ac6_21 .workday 4, check_87247e0a3ac6_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第二十二条　人力资源和社会保障行政部门在劳动保障监察案件立案后经调查核实，对有下列情形之一的，可以撤销立案，有举报、投诉人的，应当告知举报、投诉人：
（一）违法情节轻微，且已改正的；
（二）违法事实不能成立的；
（三）被调查的用人单位依法宣告破产、解散、关闭，没有财产进行分配，并且没有相关义务承受人的；
（四）不属于立案的人力资源和社会保障行政部门管辖的；
（五）不属于人力资源和社会保障行政部门监察事项的；
（六）应当通过劳动争议处理程序解决或者已经申请调解、仲裁或者提起诉讼的；
（七）本条例第十九条第五项规定的情形；
（八）其他法律、法规或者规章规定应当撤销立案的情形。
任一情形 · 「人力资源和社会保障行政部门在劳动保障监察案件立案后经调查核实，对有下列情形之一的，可以撤销立案，有举报、投诉人的，应当告知举报、投诉人：」
-/
def check_87247e0a3ac6_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_87247e0a3ac6_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_87247e0a3ac6_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_87247e0a3ac6_22, and_assoc]
example : (check_87247e0a3ac6_22 false false false false false false false false, check_87247e0a3ac6_22 false false false false false false false true, check_87247e0a3ac6_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第三十一条　对用人单位易造成重大经济损失等不利于监管的特定岗位，用人单位与劳动者可以在自愿、平等、协商一致原则下约定相应的责任事项，并自约定之日起三个工作日内到用人单位所在地的县级人力资源和社会保障行政部门备案。县级人力资源和社会保障行政部门经备案审查，发现双方约定的责任事项违反有关法律、法规、规章规定或者显失公平的，应当责令予以改正。
工作日数余量 · 「自约定之日起三个工作日内」
-/
def check_87247e0a3ac6_31 := remaining .workday 3
theorem rule_87247e0a3ac6_31 (used : Nat) :
    (∃ r : Int, check_87247e0a3ac6_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_87247e0a3ac6_31 .workday 2, check_87247e0a3ac6_31 .workday 3, check_87247e0a3ac6_31 .workday 4, check_87247e0a3ac6_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第三十四条　用人单位招（聘）用劳动者，未建立职工名册、职工工资支付明细表的，由人力资源和社会保障行政部门责令限期改正；逾期不改的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_87247e0a3ac6_34 := inBand 200000 1000000
theorem rule_87247e0a3ac6_34 (fen : Nat) :
    check_87247e0a3ac6_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_87247e0a3ac6_34 199999, check_87247e0a3ac6_34 200000, check_87247e0a3ac6_34 1000000, check_87247e0a3ac6_34 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第三十七条　用人单位未按照规定办理社会保险登记、变更登记或者注销登记的，由人力资源和社会保障行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员处一千元以上五千元以下的罚款；情节特别严重的，对直接负责的主管人员和其他直接责任人员处五千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_87247e0a3ac6_37 := inBand 100000 500000
theorem rule_87247e0a3ac6_37 (fen : Nat) :
    check_87247e0a3ac6_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_87247e0a3ac6_37 99999, check_87247e0a3ac6_37 100000, check_87247e0a3ac6_37 500000, check_87247e0a3ac6_37 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第三十九条　职业介绍机构有下列行为之一的，由人力资源和社会保障行政部门责令限期改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，由审批机关吊销许可证：
（一）以提供虚假招聘信息等欺诈方式进行职业介绍活动的；
（二）为无合法证照的用人单位或者无合法身份证件的求职者进行职业介绍服务活动的；
（三）出租、出借职业介绍许可证的。职业中介机构在职业中介服务不成功后未向劳动者退还所收取的中介服务费的，由人力资源和社会保障行政部门责令改正，并处一千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_87247e0a3ac6_39 := inBand 1000000 5000000
theorem rule_87247e0a3ac6_39 (fen : Nat) :
    check_87247e0a3ac6_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_87247e0a3ac6_39 999999, check_87247e0a3ac6_39 1000000, check_87247e0a3ac6_39 5000000, check_87247e0a3ac6_39 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十条　违反本条例第二十八条第二款规定的，由人力资源和社会保障行政部门责令改正，并处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_87247e0a3ac6_40 := inBand 200000 500000
theorem rule_87247e0a3ac6_40 (fen : Nat) :
    check_87247e0a3ac6_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_87247e0a3ac6_40 199999, check_87247e0a3ac6_40 200000, check_87247e0a3ac6_40 500000, check_87247e0a3ac6_40 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十一条　职业技能培训机构有下列行为之一的，由人力资源和社会保障行政部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，由审批机关取消资格或者吊销许可证：
（一）发布虚假培训信息的；
（二）超出职业技能培训许可的业务范围从事职业技能培训活动的；
（三）非法颁发培训证书、结业证书、职业资格证书的；
（四）提交虚假证明文件或者采取其他欺诈手段骗取职业培训许可证的；
（五）出租、出借职业培训许可证的；
（六）恶意终止培训，骗取或者挪用职业培训经费的；
（七）其他违反有关职业技能培训法律、法规或者规章规定的行为。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_87247e0a3ac6_41 := inBand 1000000 5000000
theorem rule_87247e0a3ac6_41 (fen : Nat) :
    check_87247e0a3ac6_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_87247e0a3ac6_41 999999, check_87247e0a3ac6_41 1000000, check_87247e0a3ac6_41 5000000, check_87247e0a3ac6_41 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十二条　职业技能考核鉴定机构有下列行为之一的，由人力资源和社会保障行政部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，由审批机关吊销许可证：
（一）超出职业技能鉴定许可的业务范围从事职业技能考核鉴定活动的；
（二）违反职业技能鉴定程序或者降低职业技能考核鉴定标准的；
（三）非法颁发职业资格证书的；
（四）其他违反国家有关职业技能考核鉴定法律、法规或者规章规定的行为。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_87247e0a3ac6_42 := inBand 1000000 5000000
theorem rule_87247e0a3ac6_42 (fen : Nat) :
    check_87247e0a3ac6_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_87247e0a3ac6_42 999999, check_87247e0a3ac6_42 1000000, check_87247e0a3ac6_42 5000000, check_87247e0a3ac6_42 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十三条　未经人力资源和社会保障行政部门许可，擅自从事职业介绍的组织或者个人，由人力资源和社会保障行政部门或者其他主管部门依法予以取缔；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_87247e0a3ac6_43 := inBand 1000000 5000000
theorem rule_87247e0a3ac6_43 (fen : Nat) :
    check_87247e0a3ac6_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_87247e0a3ac6_43 999999, check_87247e0a3ac6_43 1000000, check_87247e0a3ac6_43 5000000, check_87247e0a3ac6_43 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十七条　用人单位或者外国人冒用、转让外国人就业证或者就业许可证书的，由人力资源和社会保障行政部门收缴外国人就业证和就业许可证书，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_87247e0a3ac6_47 := inBand 1000000 5000000
theorem rule_87247e0a3ac6_47 (fen : Nat) :
    check_87247e0a3ac6_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_87247e0a3ac6_47 999999, check_87247e0a3ac6_47 1000000, check_87247e0a3ac6_47 5000000, check_87247e0a3ac6_47 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文
第十四条　用人单位招用人员时，禁止下列行为：
（一）提供虚假招聘信息；
（二）招用无合法证件的人员；
（三）向求职者收取招聘费用；
（四）向被招用人员收取保证金或者抵押金以及其他有价证券；
（五）扣押被招用人员的身份证等证件；
（六）以招用人员为名牟取不正当利益或者进行其他违法活动。
禁止行为 · 「用人单位招用人员时，禁止下列行为：」
-/
def check_84da2867285b_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_84da2867285b_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_84da2867285b_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_84da2867285b_14, and_assoc]
example : (check_84da2867285b_14 false false false false false false, check_84da2867285b_14 false false false false false true, check_84da2867285b_14 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文
第二十一条　开办职业中介机构应当具备下列条件：
（一）有明确的业务范围、机构章程和管理制度；
（二）具备开展职业中介业务所必备的固定场所、办公设施和５万元以上的开办资金；
（三）有３名以上取得相应职业资格证书的专职工作人员；
（四）法律、法规规定的其他条件。
全部条件 · 「开办职业中介机构应当具备下列条件：」
-/
def check_84da2867285b_21 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_84da2867285b_21 (x1 x2 x3 x4 : Bool) :
    check_84da2867285b_21 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_84da2867285b_21, and_assoc]
example : (check_84da2867285b_21 true true true true, check_84da2867285b_21 true true true false, check_84da2867285b_21 false true true true) =
    (true, false, false) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文
第二十五条　禁止职业中介机构有下列行为：
（一）超出核准的业务范围经营；
（二）提供虚假信息；
（三）介绍求职者从事法律、法规、规章禁止从事的职业、岗位和活动；
（四）为无本条例规定的有关文件的用人单位或者无合法身份证件及相关有效证件的求职者提供职业介绍服务活动；
（五）以暴力、胁迫、欺诈等方式进行职业介绍活动；
（六）转借、转让、变造、伪造批准文件；
（七）以职业介绍为名牟取不正当利益或者其他违法活动。
禁止行为 · 「禁止职业中介机构有下列行为：」
-/
def check_84da2867285b_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_84da2867285b_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_84da2867285b_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_84da2867285b_25, and_assoc]
example : (check_84da2867285b_25 false false false false false false false, check_84da2867285b_25 false false false false false false true, check_84da2867285b_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文
第三十五条　违反本条例有下列行为之一的，由人力资源和社会保障行政部门按下列规定予以处理：
（一）转借、转让、变造、伪造《职业中介许可证》的，责令改正，没收违法所得，并处以１万元至5万元罚款；情节严重的，吊销《职业中介许可证》；
（二）介绍未满16周岁的未成年人就业的，责令改正，并按照每介绍1人处以5000元罚款的标准给予处罚；职业中介机构为不满16周岁的未成年人介绍就业的，并由人力资源和社会保障行政部门吊销其《职业中介许可证》；
（三）介绍或者招用求职人员从事法律、法规、规章禁止从事的职业、岗位或者活动的，责令其终止介绍或者招用活动，并处以5000元至１万元罚款，并由原批准机关收回《职业中介许可证》；
（四）以暴力、胁迫、欺诈方式进行职业介绍活动的，责令改正，没有违法所得的，可处以1万元以下的罚款；有违法所得的，可处以不超过违法所得3倍的罚款，但最高不得超过3万元；
（五）擅自从事涉外职业介绍活动的，责令停业，并按照每介绍１人处以1000元至5000元罚款，并没收违法所得。
任一情形 · 「违反本条例有下列行为之一的，由人力资源和社会保障行政部门按下列规定予以处理：」
-/
def check_84da2867285b_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_84da2867285b_35 (x1 x2 x3 x4 x5 : Bool) :
    check_84da2867285b_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_84da2867285b_35, and_assoc]
example : (check_84da2867285b_35 false false false false false, check_84da2867285b_35 false false false false true, check_84da2867285b_35 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文
第三十八条　人力资源和社会保障行政部门或者有关部门及其工作人员在劳动力市场管理工作中，有下列行为之一的，对其主管人员和直接责任人员依法给予行政处分：
（一）无正当理由对应当许可、批准的事项不予许可、批准，或者逾期不做答复，也不说明理由的；
（二）对违反本条例的行为不查处或者不及时查处的；
（三）无法定依据或者超过法定种类、幅度实施行政处罚的；
（四）违反法定程序规定实施行政处罚的；
（五）对罚没款、罚没物品违法予以处理的；
（六）利用职务的便利，索取或者收受他人的财物，情节轻微的；
（七）依照法律、法规和规章规定承担行政执法过错责任的其他行为。
任一情形 · 「人力资源和社会保障行政部门或者有关部门及其工作人员在劳动力市场管理工作中，有下列行为之一的，对其主管人员和直接责任人员依法给予行政处分：」
-/
def check_84da2867285b_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_84da2867285b_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_84da2867285b_38 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_84da2867285b_38, and_assoc]
example : (check_84da2867285b_38 false false false false false false false, check_84da2867285b_38 false false false false false false true, check_84da2867285b_38 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第十一条　用人单位参保缴费时不得有下列行为：
（一）不按照规定办理职工基本医疗保险参保登记或者变更手续；
（二）瞒报职工工资总额或者参保人员信息；
（三）出具虚假劳动人事关系证明；
（四）截留或者挪用参保人员缴纳的职工基本医疗保险费；
（五）欠缴职工基本医疗保险费；
（六）违反基本医疗保险管理规定的其他行为。
禁止行为 · 「用人单位参保缴费时不得有下列行为：」
-/
def check_afcbd31cdcbd_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_afcbd31cdcbd_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_afcbd31cdcbd_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_afcbd31cdcbd_11, and_assoc]
example : (check_afcbd31cdcbd_11 false false false false false false, check_afcbd31cdcbd_11 false false false false false true, check_afcbd31cdcbd_11 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第二十六条　医疗保障经办机构应当完善医疗保障服务定点申请、专业评估和动态管理等机制，并通过协商谈判与定点医药机构签订服务协议，约定服务事项、支付方式、结算和拨付时限、医疗服务监督管理、信息系统管理等内容，明确违反服务协议的行为及其责任。
医疗保障经办机构应当于签订服务协议之日起十五日内向社会公布签订服务协议的定点医药机构的名称、地址等信息。
日数余量 · 「十五日内」
-/
def check_afcbd31cdcbd_26 := remaining .day 15
theorem rule_afcbd31cdcbd_26 (used : Nat) :
    (∃ r : Int, check_afcbd31cdcbd_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_afcbd31cdcbd_26 .day 14, check_afcbd31cdcbd_26 .day 15, check_afcbd31cdcbd_26 .day 16, check_afcbd31cdcbd_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第二十七条　医疗保障经办机构应当按照服务协议的约定，及时结算和拨付医疗保障基金；服务协议没有约定或者约定不明确的，应当在定点医药机构申报之日起三十个工作日内结算和拨付医疗保障基金。
鼓励医疗保障经办机构向定点医药机构预付部分医疗保障基金。
工作日数余量 · 「三十个工作日内」
-/
def check_afcbd31cdcbd_27 := remaining .workday 30
theorem rule_afcbd31cdcbd_27 (used : Nat) :
    (∃ r : Int, check_afcbd31cdcbd_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_afcbd31cdcbd_27 .workday 29, check_afcbd31cdcbd_27 .workday 30, check_afcbd31cdcbd_27 .workday 31, check_afcbd31cdcbd_27 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第六十一条　违反本条例规定，定点医药机构及其工作人员以外的单位或者个人，协助他人以欺诈、伪造证明材料或者其他手段骗取医疗保障基金的，由县级以上人民政府医疗保障行政部门责令退回，对单位处以骗取金额一倍以上三倍以下罚款，对个人处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_afcbd31cdcbd_61 := inBand 500000 2000000
theorem rule_afcbd31cdcbd_61 (fen : Nat) :
    check_afcbd31cdcbd_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_afcbd31cdcbd_61 499999, check_afcbd31cdcbd_61 500000, check_afcbd31cdcbd_61 2000000, check_afcbd31cdcbd_61 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第六十五条　本条例自2023年4月1日起施行。
施行日 · 「本条例自2023年4月1日起施行。」
-/
def check_afcbd31cdcbd_65 := reached 20230401
theorem rule_afcbd31cdcbd_65 (d : Nat) (h : check_afcbd31cdcbd_65 d) (later : Nat) (le : d ≤ later) :
    check_afcbd31cdcbd_65 later := reached_later h le
example : ¬ check_afcbd31cdcbd_65 20230331 ∧ check_afcbd31cdcbd_65 20230401 := by
  unfold check_afcbd31cdcbd_65 reached
  decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文
第十三条　城市、县城乡规划主管部门应当会同同级文物主管部门，根据普查和推荐等情况，拟订历史建筑名录，在组织有关部门论证、专家评审和征求社会意见后，报本级人民政府认定。城市、县人民政府应当自历史建筑认定之日起十五日内，向社会公布历史建筑名录。
依法认定的历史建筑，未经法定程序不得调整或者撤销；确需调整或者撤销的，应当履行前款规定的程序。
日数余量 · 「自历史建筑认定之日起十五日内」
-/
def check_6a7768162515_13 := remaining .day 15
theorem rule_6a7768162515_13 (used : Nat) :
    (∃ r : Int, check_6a7768162515_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6a7768162515_13 .day 14, check_6a7768162515_13 .day 15, check_6a7768162515_13 .day 16, check_6a7768162515_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文
第三十八条　违反本条例规定使用、维护或者修缮历史建筑的，责令限期改正；逾期不改正的，对单位处以五万元以上十万元以下的罚款，对个人处以一万元以上五万元以下的罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6a7768162515_38 := inBand 5000000 10000000
theorem rule_6a7768162515_38 (fen : Nat) :
    check_6a7768162515_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6a7768162515_38 4999999, check_6a7768162515_38 5000000, check_6a7768162515_38 10000000, check_6a7768162515_38 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文
第三十九条　违反本条例规定，在历史文化建筑上设置广告标牌、条幅、电子显示屏等严重影响历史文化建筑外观的外部设施的，责令限期改正；逾期不改正的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6a7768162515_39 := inBand 200000 1000000
theorem rule_6a7768162515_39 (fen : Nat) :
    check_6a7768162515_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6a7768162515_39 199999, check_6a7768162515_39 200000, check_6a7768162515_39 1000000, check_6a7768162515_39 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文
第四十条　违反本条例规定，从事危及历史建筑安全的爆破、钻探或者挖掘等作业的，责令改正；造成严重后果的，对单位处以十万元以上二十万元以下的罚款，对个人处以五万元以上十万元以下的罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_6a7768162515_40 := inBand 10000000 20000000
theorem rule_6a7768162515_40 (fen : Nat) :
    check_6a7768162515_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_6a7768162515_40 9999999, check_6a7768162515_40 10000000, check_6a7768162515_40 20000000, check_6a7768162515_40 20000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文
第四十一条　违反本条例规定，在历史文化建筑保护范围内生产、储存或者使用具有毒害、腐蚀、爆炸、燃烧、助燃等性质的危险物品的，责令限期改正；逾期不改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6a7768162515_41 := inBand 1000000 5000000
theorem rule_6a7768162515_41 (fen : Nat) :
    check_6a7768162515_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6a7768162515_41 999999, check_6a7768162515_41 1000000, check_6a7768162515_41 5000000, check_6a7768162515_41 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文
第四十二条　违反本条例规定，擅自设置、移动、涂改或者损毁历史文化建筑标志说明、保护标志的，责令限期改正；逾期不改正的，对单位处以一万元以上五万元以下的罚款，对个人处以一千元以上五千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6a7768162515_42 := inBand 1000000 5000000
theorem rule_6a7768162515_42 (fen : Nat) :
    check_6a7768162515_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6a7768162515_42 999999, check_6a7768162515_42 1000000, check_6a7768162515_42 5000000, check_6a7768162515_42 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第二十四条　经营者的合法权益受到不正当竞争行为侵害的，有权向工商行政管理部门或者其他有关部门申诉;工商行政管理部门或者其他有关部门收到当事人的申诉后，应当在10日内作出是否受理的决定，并书面通知当事人，工商行政管理部门或者其他有关部门对决定受理的申诉应当在国家规定的期限内作出处理。
日数余量 · 「10日内」
-/
def check_edfff2d48ad5_24 := remaining .day 10
theorem rule_edfff2d48ad5_24 (used : Nat) :
    (∃ r : Int, check_edfff2d48ad5_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_edfff2d48ad5_24 .day 9, check_edfff2d48ad5_24 .day 10, check_edfff2d48ad5_24 .day 11, check_edfff2d48ad5_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第二十九条　有下列行为之一的，工商行政管理部门应当责令停止违法行为，有违法所得的，没收违法所得，可以对情节较轻的，处以1万元以上5万元以下罚款;情节较重的，处以5万元以上10万元以下罚款;情节严重的，处以10万元以上20万元以下罚款:
（一）经营者和广告的经营者、发布者利用广告或者其他方法，对商品作虚假的或者引人误解的宣传;
（二）侵犯商业秘密;
（三）采用各种贿赂手段销售或者购买商品。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_edfff2d48ad5_29 := inBand 1000000 5000000
theorem rule_edfff2d48ad5_29 (fen : Nat) :
    check_edfff2d48ad5_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_edfff2d48ad5_29 999999, check_edfff2d48ad5_29 1000000, check_edfff2d48ad5_29 5000000, check_edfff2d48ad5_29 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第三十条　公用企业或者其他依法具有独占地位的经营者，以排挤其他经营者的公平竞争为目的，限定、强制他人购买其提供的商品或者其指定的经营者提供商品的，由省或者设区的市的工商行政管理部门责令停止违法行为，可以对情节较轻的，处以5万元以上7万元以下罚款;情节较重的，处以7万元以上10万元以下罚款;情节严重的，处以10万元以上20万元以下罚款。
被指定的经营者借此销售质次价高商品或者滥收费用的，工商行政管理部门应当没收违法所得，可以根据情节处以违法所得1倍以上3倍以下罚款。
罚款区间 · 「5万元以上7万元以下罚款」
-/
def check_edfff2d48ad5_30 := inBand 5000000 7000000
theorem rule_edfff2d48ad5_30 (fen : Nat) :
    check_edfff2d48ad5_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 2000000 :=
  offset_iff 5000000 7000000 fen (by decide)
example : (check_edfff2d48ad5_30 4999999, check_edfff2d48ad5_30 5000000, check_edfff2d48ad5_30 7000000, check_edfff2d48ad5_30 7000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第三十三条　投标者串通投标或者投标者和招标者相互勾结，以排挤竞争对手公平竞争的，其中标无效，工商行政管理部门可以对情节较轻的，处以1万元以上5万元以下罚款;情节较重的，处以5万元以上10万元以下罚款;情节严重的，处以10万元以上20万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_edfff2d48ad5_33 := inBand 1000000 5000000
theorem rule_edfff2d48ad5_33 (fen : Nat) :
    check_edfff2d48ad5_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_edfff2d48ad5_33 999999, check_edfff2d48ad5_33 1000000, check_edfff2d48ad5_33 5000000, check_edfff2d48ad5_33 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第十五条　符合本条例第三条规定，有下列情形之一的，应当认定为窃电行为：
（一）擅自在供电企业或者其他单位、个人的供用电设施上接线用电；
（二）绕越合法安装的用电计量装置用电；
（三）开启用电计量装置封印用电；
（四）故意损坏合法安装的用电计量装置或者使其计量不准、失效；
（五）安装、使用窃取电能装置；
（六）删除、修改供电企业计量电费的信息系统中存储、处理或者传输的数据或者应用程序；
（七）使用伪造、变造或者非法充值的电费卡充值用电；
（八）未安装用电计量装置的临时用电户超过约定的时间和条件用电；
（九）在电价低的供电线路上擅自接用电价高的用电设备或者私自改变用电类别；
（十）采用其他方法窃取电能。
任一情形 · 「符合本条例第三条规定，有下列情形之一的，应当认定为窃电行为：」
-/
def check_ad98c66443ab_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ad98c66443ab_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ad98c66443ab_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ad98c66443ab_15, and_assoc]
example : (check_ad98c66443ab_15 false false false false false false false false false false, check_ad98c66443ab_15 false false false false false false false false false true, check_ad98c66443ab_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第二十九条　有下列情形之一的，供电企业可以视情况依法中断供电：
（一）为制止正在发生的窃电行为；
（二）拒绝、阻碍、拖延电力监督检查人员依法履行职务或者用电检查人员依法执行工作任务，情节严重的。
供电企业中断供电，不得影响其他用电户正常用电，不得影响社会公共利益或者危害社会公共安全。
用电户对供电企业中断供电有异议的，可以向供电企业上级单位或者电力行政管理部门投诉。受理投诉的单位应当在三日内依法处理。
日数余量 · 「三日内」
-/
def check_ad98c66443ab_29 := remaining .day 3
theorem rule_ad98c66443ab_29 (used : Nat) :
    (∃ r : Int, check_ad98c66443ab_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ad98c66443ab_29 .day 2, check_ad98c66443ab_29 .day 3, check_ad98c66443ab_29 .day 4, check_ad98c66443ab_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第三十三条　电力行政管理部门应当自供电企业提请处理或者接到举报的窃电行为之日起五个工作日内作出是否立案的决定；不予立案的，应当说明理由。
电力行政管理部门对电力监督检查人员发现的窃电行为应当立案处理。
电力行政管理部门立案后，应当指派电力监督检查人员进行调查。
工作日数余量 · 「自供电企业提请处理或者接到举报的窃电行为之日起五个工作日内」
-/
def check_ad98c66443ab_33 := remaining .workday 5
theorem rule_ad98c66443ab_33 (used : Nat) :
    (∃ r : Int, check_ad98c66443ab_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ad98c66443ab_33 .workday 4, check_ad98c66443ab_33 .workday 5, check_ad98c66443ab_33 .workday 6, check_ad98c66443ab_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第三十五条　电力行政管理部门应当自立案之日起三十日内根据电力监督检查人员调查收集的证据以及供电企业、用电户提供的证据，作出下列处理决定：
（一）证据不足，不能认定为窃电的，撤销立案；
（二）证据确凿的，依法给予行政处罚；
（三）涉嫌犯罪的，依法向司法机关移送。
日数余量 · 「自立案之日起三十日内」
-/
def check_ad98c66443ab_35 := remaining .day 30
theorem rule_ad98c66443ab_35 (used : Nat) :
    (∃ r : Int, check_ad98c66443ab_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ad98c66443ab_35 .day 29, check_ad98c66443ab_35 .day 30, check_ad98c66443ab_35 .day 31, check_ad98c66443ab_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第四十二条　违反本条例规定，教唆、协助他人窃电或者传授窃电方法的，由电力行政管理部门责令其停止违法行为，并处五千元以上两万元以下罚款。
以营利为目的，为窃电提供服务的，由电力行政管理部门责令停止违法行为，没收窃电工具、窃电装置和违法所得，并处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_ad98c66443ab_42 := inBand 500000 2000000
theorem rule_ad98c66443ab_42 (fen : Nat) :
    check_ad98c66443ab_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ad98c66443ab_42 499999, check_ad98c66443ab_42 500000, check_ad98c66443ab_42 2000000, check_ad98c66443ab_42 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第四十三条　违反本条例规定，生产、销售窃电装置的，由质量技术监督部门或者工商行政管理部门依照职责责令其停止违法行为，没收生产、销售的窃电装置，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_ad98c66443ab_43 := inBand 500000 3000000
theorem rule_ad98c66443ab_43 (fen : Nat) :
    check_ad98c66443ab_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_ad98c66443ab_43 499999, check_ad98c66443ab_43 500000, check_ad98c66443ab_43 3000000, check_ad98c66443ab_43 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第四十四条　违反本条例规定，有下列情形之一的，由公安机关依法给予治安处罚：
（一）殴打、侮辱履行职务的用电检查人员或者抄表收费人员的；
（二）拒绝、阻碍电力监督检查人员依法执行职务的。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关依法给予治安处罚：」
-/
def check_ad98c66443ab_44 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ad98c66443ab_44 (x1 x2 : Bool) :
    check_ad98c66443ab_44 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ad98c66443ab_44]
example : (check_ad98c66443ab_44 false false, check_ad98c66443ab_44 false true, check_ad98c66443ab_44 true false) =
    (false, true, true) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第四十五条　供电企业及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级单位给予处分：
（一）利用职务上的便利，索取、收受他人财物，为他人窃电提供条件的；
（二）利用职务上的便利窃电的；
（三）包庇、纵容窃电行为的。
任一情形 · 「供电企业及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级单位给予处分：」
-/
def check_ad98c66443ab_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ad98c66443ab_45 (x1 x2 x3 : Bool) :
    check_ad98c66443ab_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ad98c66443ab_45, and_assoc]
example : (check_ad98c66443ab_45 false false false, check_ad98c66443ab_45 false false true, check_ad98c66443ab_45 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第四十六条　电力行政管理部门和有关行政管理部门及其工作人员在反窃电工作过程中有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由有关部门依法给予行政处分：
（一）对举报、投诉未及时处理或者应当受理而未依法受理的；
（二）对窃电行为未制止或者故意拖延查处等应当作为而未作为的；
（三）利用职务便利索取财物、收受贿赂，为他人窃电提供条件的；
（四）利用职务上的便利窃电的；
（五）未对举报者保密的；
（六）违反本条例的其他行为。
任一情形 · 「电力行政管理部门和有关行政管理部门及其工作人员在反窃电工作过程中有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由有关部门依法给予行政处分：」
-/
def check_ad98c66443ab_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ad98c66443ab_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ad98c66443ab_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ad98c66443ab_46, and_assoc]
example : (check_ad98c66443ab_46 false false false false false false, check_ad98c66443ab_46 false false false false false true, check_ad98c66443ab_46 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文
第四十四条　本条例自2019年11月1日起施行。
施行日 · 「本条例自2019年11月1日起施行。」
-/
def check_1f71c0aa5ab6_44 := reached 20191101
theorem rule_1f71c0aa5ab6_44 (d : Nat) (h : check_1f71c0aa5ab6_44 d) (later : Nat) (le : d ≤ later) :
    check_1f71c0aa5ab6_44 later := reached_later h le
example : ¬ check_1f71c0aa5ab6_44 20191031 ∧ check_1f71c0aa5ab6_44 20191101 := by
  unfold check_1f71c0aa5ab6_44 reached
  decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第十条　县级以上司法行政部门应当将司法鉴定机构和司法鉴定人变更、行政处罚等情况及时向同级人民法院、人民检察院和公安机关通报，并向社会公开。
县级以上人民法院、人民检察院应当将司法鉴定机构和司法鉴定人的鉴定意见的采信情况，以及违法违规行为及时向司法鉴定机构所在地的市（地）司法行政部门提出司法建议或者检察建议。司法行政部门应当将司法建议、检察建议作为对司法鉴定机构资质等级评估、司法鉴定质量评估、司法鉴定人诚信评估、年度执业审核的重要依据。
县级以上人民法院应当将司法鉴定机构和司法鉴定人经人民法院依法通知拒绝出庭作证的情况，在开庭后三十日内向司法鉴定机构所在地的市（地）司法行政部门通报，司法行政部门接到通报后应当依法进行调查处理。
省司法行政部门应当对司法鉴定机构和司法鉴定人的相关信息建立电子平台，对其业务范围、资质等级、鉴定意见的采信状况、受到行政处罚情况等信息进行统计，并向社会公开和公示。
日数余量 · 「三十日内」
-/
def check_a7757cac9279_10 := remaining .day 30
theorem rule_a7757cac9279_10 (used : Nat) :
    (∃ r : Int, check_a7757cac9279_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a7757cac9279_10 .day 29, check_a7757cac9279_10 .day 30, check_a7757cac9279_10 .day 31, check_a7757cac9279_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第十五条　申请司法鉴定执业的人员，应当具备下列条件：
（一）身体健康，能够适应司法鉴定工作需要；
（二）具有与所申请从事的司法鉴定业务相关的高级专业技术职称；或者相关的行业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；
（三）申请从事经验鉴定型或者技能鉴定型司法鉴定业务的，应当具备相关专业工作十年以上经历和较强的专业技能；
（四）所申请从事的司法鉴定业务，行业有特殊规定的，应当符合行业规定；
（五）拟执业机构已经取得或者正在申请《司法鉴定许可证》的。
全部条件 · 「申请司法鉴定执业的人员，应当具备下列条件：」
-/
def check_a7757cac9279_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_a7757cac9279_15 (x1 x2 x3 x4 x5 : Bool) :
    check_a7757cac9279_15 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_a7757cac9279_15, and_assoc]
example : (check_a7757cac9279_15 true true true true true, check_a7757cac9279_15 true true true true false, check_a7757cac9279_15 false true true true true) =
    (true, false, false) := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第十八条　司法鉴定机构变更原登记事项的，应当向省司法行政部门申请。
司法鉴定人变更登记事项的，应当由其执业的司法鉴定机构向省司法行政部门申请。
侦查机关所属的鉴定机构及鉴定人变更备案事项的，应当通过其主管部门在七个工作日内书面告知省司法行政部门。
省司法行政部门应当在变更登记或者备案后十个工作日内予以公告。
工作日数余量 · 「十个工作日内」
-/
def check_a7757cac9279_18 := remaining .workday 10
theorem rule_a7757cac9279_18 (used : Nat) :
    (∃ r : Int, check_a7757cac9279_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a7757cac9279_18 .workday 9, check_a7757cac9279_18 .workday 10, check_a7757cac9279_18 .workday 11, check_a7757cac9279_18 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第十九条　司法鉴定机构有下列情形之一的，省司法行政部门应当依法注销登记并予以公告：
（一）依法申请终止司法鉴定活动的；
（二）自愿解散或者无正当理由停止执业一年以上的；
（三）登记事项发生变化，不符合设立条件，且在六个月内没有补足的；
（四）《司法鉴定许可证》有效期限届满未申请延续的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，省司法行政部门应当依法注销登记并予以公告：」
-/
def check_a7757cac9279_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a7757cac9279_19 (x1 x2 x3 x4 x5 : Bool) :
    check_a7757cac9279_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a7757cac9279_19, and_assoc]
example : (check_a7757cac9279_19 false false false false false, check_a7757cac9279_19 false false false false true, check_a7757cac9279_19 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第二十条　  司法鉴定人有下列情形之一的，省司法行政部门应当依法注销登记并予以公告：
     （一）申请终止司法鉴定执业的；
     （二）死亡或者丧失行为能力的；
     （三）无正当理由停止执业一年以上的；
  （四）《司法鉴定人执业证》有效期届满未申请延续的；
     （五）所在司法鉴定机构被注销或者撤销登记的，且六个月内未依法申请变更执业机构的；
     （六）相关的专业执业资格被有关行政主管部门撤销的；
（七）法律、法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，省司法行政部门应当依法注销登记并予以公告：」
-/
def check_a7757cac9279_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a7757cac9279_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a7757cac9279_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a7757cac9279_20, and_assoc]
example : (check_a7757cac9279_20 false false false false false false false, check_a7757cac9279_20 false false false false false false true, check_a7757cac9279_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第三十条　有下列情形之一的，司法鉴定机构可以根据委托人的请求进行补充鉴定：
（一）委托人增加新的鉴定要求的；
（二）委托人发现委托的鉴定事项被遗漏的；
（三）委托人在鉴定过程中又补充提供新的鉴定材料的；
（四）其他需要补充鉴定的情形。
任一情形 · 「有下列情形之一的，司法鉴定机构可以根据委托人的请求进行补充鉴定：」
-/
def check_a7757cac9279_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a7757cac9279_30 (x1 x2 x3 x4 : Bool) :
    check_a7757cac9279_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a7757cac9279_30, and_assoc]
example : (check_a7757cac9279_30 false false false false, check_a7757cac9279_30 false false false true, check_a7757cac9279_30 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第四十条　违反本条例规定，司法鉴定机构有下列情形之一的，由省或市（地）司法行政部门警告并责令改正，可以处以一万元以上五万元以下的罚款；有违法所得的，没收违法所得：
（一）超出登记业务范围从事司法鉴定业务的；
（二）登记事项发生变化，未依法申请变更登记的；
（三）涂改、出借、出租、转让《司法鉴定许可证》的；
（四）未经登记擅自设立分支机构的；
（五）组织未取得《司法鉴定人执业证》的人员从事司法鉴定业务的或者组织司法鉴定人超出本人登记的业务范围执业的；
（六）以支付回扣、介绍费，进行虚假宣传等不正当手段招揽司法鉴定业务的；
（七）无正当理由拒绝接受司法鉴定委托或者不按时出具司法鉴定文书的；
（八）组织司法鉴定人违反司法鉴定程序、标准和技术规范进行鉴定的;
（九）拒绝履行司法鉴定援助义务的；
（十）拒绝接受司法行政部门监督检查或者提供虚假材料的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a7757cac9279_40 := inBand 1000000 5000000
theorem rule_a7757cac9279_40 (fen : Nat) :
    check_a7757cac9279_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a7757cac9279_40 999999, check_a7757cac9279_40 1000000, check_a7757cac9279_40 5000000, check_a7757cac9279_40 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第四十一条　违反本条例规定，司法鉴定人有下列情形之一的，由省或市（地）司法行政部门警告并责令改正，可以处以二千元以上二万元以下的罚款；有违法所得的，没收违法所得：
（一）超出登记执业类别执业的；
（二）同时在两个以上司法鉴定机构执业的；
（三）涂改、出借、出租、转让《司法鉴定人执业证》的；
（四）私自接受委托、收取费用或者当事人财物的；
（五）擅自变更鉴定事项的；
（六）违反保密或者回避规定的;
（七）违反司法鉴定程序、标准和技术规范进行鉴定的;
（八）拒绝履行司法鉴定法律援助义务的；
（九）无正当理由拒绝或者不按时出具司法鉴定文书的；
（十）拒绝接受司法行政部门监督检查或者提供虚假材料的。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a7757cac9279_41 := inBand 200000 2000000
theorem rule_a7757cac9279_41 (fen : Nat) :
    check_a7757cac9279_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a7757cac9279_41 199999, check_a7757cac9279_41 200000, check_a7757cac9279_41 2000000, check_a7757cac9279_41 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文
第十二条　规范性文件应当自公布之日起15日内报送备案。
报送的备案材料包括备案报告，事前审查机构的合法性审查意见，规范性文件正式文本和说明，制定或者修改、废止的主要依据以及其他参考资料等。
制定机关应当按照规定的格式标准和要求报送一式五份的纸质材料及其电子文本。电子文本应当通过备案审查信息平台报送。
每年1月31日前，制定机关应当将其上一年度制定、修改和废止的规范性文件目录报送备案审查工作机构。
日数余量 · 「自公布之日起15日内」
-/
def check_f488c3c61add_12 := remaining .day 15
theorem rule_f488c3c61add_12 (used : Nat) :
    (∃ r : Int, check_f488c3c61add_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f488c3c61add_12 .day 14, check_f488c3c61add_12 .day 15, check_f488c3c61add_12 .day 16, check_f488c3c61add_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文
第十三条　备案审查工作机构应当自收到备案材料之日起10日内进行形式审查，对符合备案要求的，予以登记、存档。对不属于本条例规定的备案范围的，予以退回并说明理由。对不符合格式标准和其他备案要求的，备案审查工作机构暂缓登记，并通知制定机关重新报送；制定机关应当自收到通知之日起10日内重新报送备案。
备案审查工作机构应当对制定机关的报送备案工作进行督促检查，并对瞒报、迟报、漏报等情况予以通报。
日数余量 · 「自收到备案材料之日起10日内」
-/
def check_f488c3c61add_13 := remaining .day 10
theorem rule_f488c3c61add_13 (used : Nat) :
    (∃ r : Int, check_f488c3c61add_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f488c3c61add_13 .day 9, check_f488c3c61add_13 .day 10, check_f488c3c61add_13 .day 11, check_f488c3c61add_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文
第十八条　对备案登记的规范性文件，备案审查工作机构应当自备案登记之日起5个工作日内，按照职责分工，分送有关专门委员会、常务委员会工作机构开展同步审查。
有关专门委员会和常务委员会工作机构应当将审查意见向备案审查工作机构反馈。
工作日数余量 · 「自备案登记之日起5个工作日内」
-/
def check_f488c3c61add_18 := remaining .workday 5
theorem rule_f488c3c61add_18 (used : Nat) :
    (∃ r : Int, check_f488c3c61add_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f488c3c61add_18 .workday 4, check_f488c3c61add_18 .workday 5, check_f488c3c61add_18 .workday 6, check_f488c3c61add_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文
第二十一条　备案审查工作机构经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）建议审查的规范性文件，制定机关同意修改或者废止并提出书面处理计划的；
（五）其他不需要启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起10日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起10日内」
-/
def check_f488c3c61add_21 := remaining .day 10
theorem rule_f488c3c61add_21 (used : Nat) :
    (∃ r : Int, check_f488c3c61add_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f488c3c61add_21 .day 9, check_f488c3c61add_21 .day 10, check_f488c3c61add_21 .day 11, check_f488c3c61add_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文
第三十四条　经沟通不能取得一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，制定机关应当在60日内提出处理意见。
日数余量 · 「60日内」
-/
def check_f488c3c61add_34 := remaining .day 60
theorem rule_f488c3c61add_34 (used : Nat) :
    (∃ r : Int, check_f488c3c61add_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f488c3c61add_34 .day 59, check_f488c3c61add_34 .day 60, check_f488c3c61add_34 .day 61, check_f488c3c61add_34 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第六条　下列合同含有格式条款的，经营者应当自合同文本使用之日起三十日内，将合同文本报核发其营业执照的工商行政管理部门备案：
( 一 ) 房屋买卖、住宅装修装饰合同；
( 二 ) 物业管理合同；
( 三 ) 旅游合同；
( 四 ) 供用电、水、气、热合同；
( 五 ) 邮政、电信、有线电视合同；
( 六 ) 消费贷款和人身、财产保险合同；
( 七 ) 经营性教育、医疗合同；
( 八 ) 省人民政府规定应当备案的其他含有格式条款的合同。
经营者采用其上级部门或者单位统一制定或者推行的合同文本，其上级部门或者单位已经向工商行政管理部门备案的，经营者不再重复备案，但对该合同文本已进行修改的除外。
日数余量 · 「自合同文本使用之日起三十日内」
-/
def check_89e90b813dbc_6 := remaining .day 30
theorem rule_89e90b813dbc_6 (used : Nat) :
    (∃ r : Int, check_89e90b813dbc_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_89e90b813dbc_6 .day 29, check_89e90b813dbc_6 .day 30, check_89e90b813dbc_6 .day 31, check_89e90b813dbc_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第七条　经备案的合同文本中的格式条款变更的，经营者应当在格式条款变更后十五日内，将变更后的合同文本报原备案部门备案。
日数余量 · 「十五日内」
-/
def check_89e90b813dbc_7 := remaining .day 15
theorem rule_89e90b813dbc_7 (used : Nat) :
    (∃ r : Int, check_89e90b813dbc_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_89e90b813dbc_7 .day 14, check_89e90b813dbc_7 .day 15, check_89e90b813dbc_7 .day 16, check_89e90b813dbc_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第十二条　工商行政管理部门发现格式条款违反本条例第九条规定或者其他法律、法规规定的，应当书面通知经营者修改。
经营者对修改通知无异议的，应当自收到修改通知之日起十五日内作出修改。属于本条例规定备案范围的合同文本应当在修改后重新报原备案部门备案。
经营者对修改通知有异议的，应当自收到修改通知之日起七日内书面向工商行政管理部门提出申辩，并可以要求听证。
日数余量 · 「自收到修改通知之日起十五日内」
-/
def check_89e90b813dbc_12 := remaining .day 15
theorem rule_89e90b813dbc_12 (used : Nat) :
    (∃ r : Int, check_89e90b813dbc_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_89e90b813dbc_12 .day 14, check_89e90b813dbc_12 .day 15, check_89e90b813dbc_12 .day 16, check_89e90b813dbc_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第十三条　工商行政管理部门应当在接到经营者提出申辩之日起十五日内作出书面答复。
经营者要求听证的，工商行政管理部门对属于本条例规定备案范围的合同文本应当组织听证，对本条例规定备案范围以外的格式条款可以根据实际情况决定是否组织听证。
日数余量 · 「十五日内」
-/
def check_89e90b813dbc_13 := remaining .day 15
theorem rule_89e90b813dbc_13 (used : Nat) :
    (∃ r : Int, check_89e90b813dbc_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_89e90b813dbc_13 .day 14, check_89e90b813dbc_13 .day 15, check_89e90b813dbc_13 .day 16, check_89e90b813dbc_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第十五条　工商行政管理部门对经营者申辩的答复和听证结束后的答复仍要求经营者修改格式条款的，经营者应当在接到答复之日起十五日内修改。
日数余量 · 「十五日内」
-/
def check_89e90b813dbc_15 := remaining .day 15
theorem rule_89e90b813dbc_15 (used : Nat) :
    (∃ r : Int, check_89e90b813dbc_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_89e90b813dbc_15 .day 14, check_89e90b813dbc_15 .day 15, check_89e90b813dbc_15 .day 16, check_89e90b813dbc_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第二十条　经营者违反本条例第五条、第六条、第七条规定的，由工商行政管理部门责令限期改正；逾期不改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_89e90b813dbc_20 := inBand 50000 100000
theorem rule_89e90b813dbc_20 (fen : Nat) :
    check_89e90b813dbc_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_89e90b813dbc_20 49999, check_89e90b813dbc_20 50000, check_89e90b813dbc_20 100000, check_89e90b813dbc_20 100001) =
    (false, true, true, false) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第二十一条　工商行政管理部门和有关行政主管部门的行政执法人员在合同格式条款监督工作中有下列情形之一的，依法给予行政处分：
( 一 ) 不履行法定职责侵害经营者和消费者合法权益的；
( 二 ) 违反法律、法规规定采取行政强制措施的；
( 三 ) 利用职务便利索取或者收受经营者财物的；
( 四 ) 违反规定进行处罚或者私自处理罚款的；
( 五 ) 其他应当依法给予行政处分的行为。
任一情形 · 「工商行政管理部门和有关行政主管部门的行政执法人员在合同格式条款监督工作中有下列情形之一的，依法给予行政处分：」
-/
def check_89e90b813dbc_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_89e90b813dbc_21 (x1 x2 x3 x4 x5 : Bool) :
    check_89e90b813dbc_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_89e90b813dbc_21, and_assoc]
example : (check_89e90b813dbc_21 false false false false false, check_89e90b813dbc_21 false false false false true, check_89e90b813dbc_21 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文
第六十条　本条例自2020年2月1日起施行。
施行日 · 「本条例自2020年2月1日起施行。」
-/
def check_f25e31399f35_60 := reached 20200201
theorem rule_f25e31399f35_60 (d : Nat) (h : check_f25e31399f35_60 d) (later : Nat) (le : d ≤ later) :
    check_f25e31399f35_60 later := reached_later h le
example : ¬ check_f25e31399f35_60 20200131 ∧ check_f25e31399f35_60 20200201 := by
  unfold check_f25e31399f35_60 reached
  decide

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文
第四十六条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_0f36afe8b8b3_46 := reached 20221001
theorem rule_0f36afe8b8b3_46 (d : Nat) (h : check_0f36afe8b8b3_46 d) (later : Nat) (le : d ≤ later) :
    check_0f36afe8b8b3_46 later := reached_later h le
example : ¬ check_0f36afe8b8b3_46 20220930 ∧ check_0f36afe8b8b3_46 20221001 := by
  unfold check_0f36afe8b8b3_46 reached
  decide

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文
第十一条　本办法自2018年9月1日起施行。
施行日 · 「本办法自2018年9月1日起施行。」
-/
def check_eeac87be37d4_11 := reached 20180901
theorem rule_eeac87be37d4_11 (d : Nat) (h : check_eeac87be37d4_11 d) (later : Nat) (le : d ≤ later) :
    check_eeac87be37d4_11 later := reached_later h le
example : ¬ check_eeac87be37d4_11 20180831 ∧ check_eeac87be37d4_11 20180901 := by
  unfold check_eeac87be37d4_11 reached
  decide

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文
第六十三条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_84ad85b43a94_63 := reached 20260701
theorem rule_84ad85b43a94_63 (d : Nat) (h : check_84ad85b43a94_63 d) (later : Nat) (le : d ≤ later) :
    check_84ad85b43a94_63 later := reached_later h le
example : ¬ check_84ad85b43a94_63 20260630 ∧ check_84ad85b43a94_63 20260701 := by
  unfold check_84ad85b43a94_63 reached
  decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第二十条　有下列情形之一的，方可启动控制性详细规划和城市设计修改的法定程序：
（一）总体规划修改后，用地布局和功能发生调整的；
（二）实施国家、省重点工程需要修改的；
（三）建设重要基础设施、公共服务设施等工程需要修改的；
（四）控制性详细规划经评估确需修改的。
任一情形 · 「有下列情形之一的，方可启动控制性详细规划和城市设计修改的法定程序：」
-/
def check_2f5df1a2147b_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2f5df1a2147b_20 (x1 x2 x3 x4 : Bool) :
    check_2f5df1a2147b_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2f5df1a2147b_20, and_assoc]
example : (check_2f5df1a2147b_20 false false false false, check_2f5df1a2147b_20 false false false true, check_2f5df1a2147b_20 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第二十一条　有下列情形之一的，方可启动修建性详细规划修改的法定程序：
（一）因控制性详细规划修改，原修建性详细规划无法实施的；
（二）涉及文物保护、地质灾害、公共安全等原因，原修建性详细规划无法实施的；
（三）确需修改原修建性详细规划，并且不改变控制性详细规划强制性内容的。
任一情形 · 「有下列情形之一的，方可启动修建性详细规划修改的法定程序：」
-/
def check_2f5df1a2147b_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2f5df1a2147b_21 (x1 x2 x3 : Bool) :
    check_2f5df1a2147b_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2f5df1a2147b_21, and_assoc]
example : (check_2f5df1a2147b_21 false false false, check_2f5df1a2147b_21 false false true, check_2f5df1a2147b_21 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第三十一条　城市、镇规划区内临时建设应当办理临时用地、临时工程规划审批手续，但建设项目用地范围内因施工需要的临时建设除外。
临时建设的建筑物不得超过二层，不得办理房屋产权登记，不得擅自改变使用性质或者转让。
城乡基础设施、公共服务设施和公共安全设施建设项目因施工需要搭建的工棚、库房、管理用房、围墙等临时建设的使用期限至建设项目竣工之日止。其他临时建设的使用期限不得超过二年；确需延长使用期限的，建设单位或者个人应当在使用期满三十日前向城市、县城乡规划主管部门提出申请，经批准可以延续一次，延续期限不得超过一年。
临时建设应当在批准的使用期限内自行拆除。因城市、镇规划建设需要提前拆除的，应当在接到原批准机关通知之日起三十日内自行拆除。需要恢复场地原貌的，应当按照要求恢复。建设项目用地范围内因施工需要进行的临时建设，应当在规划条件核实前自行拆除。
日数余量 · 「三十日内」
-/
def check_2f5df1a2147b_31 := remaining .day 30
theorem rule_2f5df1a2147b_31 (used : Nat) :
    (∃ r : Int, check_2f5df1a2147b_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2f5df1a2147b_31 .day 29, check_2f5df1a2147b_31 .day 30, check_2f5df1a2147b_31 .day 31, check_2f5df1a2147b_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第三十二条　有下列情形之一的，城市、县城乡规划主管部门不得批准进行临时建设：
（一）在历史文化名镇、名村、历史文化街区和文物保护单位核心保护范围内的；
（二）在国家和省级风景名胜区、自然保护区核心区、城市防洪区保护范围内的；
（三）影响近期建设规划、控制性详细规划实施的；
（四）影响交通、安全、市容的；
（五）占用绿地、水面和广场、公共停车场等公共空间场地的；
（六）占用城市主干道和城市重要交通节点红线内用地的；
（七）法律、法规禁止的其他情形。
任一情形 · 「有下列情形之一的，城市、县城乡规划主管部门不得批准进行临时建设：」
-/
def check_2f5df1a2147b_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2f5df1a2147b_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2f5df1a2147b_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2f5df1a2147b_32, and_assoc]
example : (check_2f5df1a2147b_32 false false false false false false false, check_2f5df1a2147b_32 false false false false false false true, check_2f5df1a2147b_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第四十一条　建设工程开工和地下管线隐蔽工程覆土前，建设单位或者个人应当向城市、县城乡规划主管部门申请验线。
城市、县城乡规划主管部门收到验线申请后，应当于五日内完成验线核实。
日数余量 · 「五日内」
-/
def check_2f5df1a2147b_41 := remaining .day 5
theorem rule_2f5df1a2147b_41 (used : Nat) :
    (∃ r : Int, check_2f5df1a2147b_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_2f5df1a2147b_41 .day 4, check_2f5df1a2147b_41 .day 5, check_2f5df1a2147b_41 .day 6, check_2f5df1a2147b_41 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第四十二条　建设工程竣工后，建设单位或者个人应当向城市、县城乡规划主管部门提交竣工图和竣工测绘报告等资料，申请规划条件核实；经核实符合规划条件的，方可组织竣工验收，并按照国家和省有关城乡建设档案管理的规定，及时向有关部门移交建设工程档案资料。
城市、县城乡规划主管部门受理申请后，应当在十五日内完成规划条件核实。
日数余量 · 「十五日内」
-/
def check_2f5df1a2147b_42 := remaining .day 15
theorem rule_2f5df1a2147b_42 (used : Nat) :
    (∃ r : Int, check_2f5df1a2147b_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2f5df1a2147b_42 .day 14, check_2f5df1a2147b_42 .day 15, check_2f5df1a2147b_42 .day 16, check_2f5df1a2147b_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第五十一条　违反本条例规定，城市、县人民政府在城乡规划管理活动中有下列行为之一的，由上级人民政府责令改正，通报批评，对有关人民政府负责人和其他直接责任人员依法给予处分：
（一）未履行城乡规划组织编制义务的；
（二）未按照法定程序和要求组织编制、审批、修改城乡规划的；
（三）未按照城市、镇总体规划确定的建设用地范围和布局设立城市新区、各类园区、开发区的；
（四）对设立的城市新区、各类园区、开发区未依法实施规划管理的；
（五）未按照法定要求进行规划备案的；
（六）法律、法规规定的其他情形。
任一情形 · 「违反本条例规定，城市、县人民政府在城乡规划管理活动中有下列行为之一的，由上级人民政府责令改正，通报批评，对有关人民政府负责人和其他直接责任人员依法给予处分：」
-/
def check_2f5df1a2147b_51 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2f5df1a2147b_51 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2f5df1a2147b_51 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2f5df1a2147b_51, and_assoc]
example : (check_2f5df1a2147b_51 false false false false false false, check_2f5df1a2147b_51 false false false false false true, check_2f5df1a2147b_51 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第五十四条　违反本条例规定，建设单位或者个人有下列情形之一的，由城市、县城乡规划主管部门按照以下规定给予处罚：
（一）未依法办理建设工程规划审批手续，擅自进行地下空间开发建设，或者擅自改变经规划审批的地下空间的使用功能、层数和面积，以及在经规划核实合格后的建筑内擅自新建地下建筑物、构筑物的，责令停止建设，限期改正，并处以违法建设工程造价一倍的罚款；
（二）擅自变更经批准的城市设计或者建设工程设计方案所确定的建筑物造型、色彩的，责令限期恢复原状，并处以二万元以上五万元以下的罚款；
（三）未经城市、县城乡规划主管部门验线核准，擅自开工的，责令限期改正，补办相关手续，可以并处三万元的罚款；
（四）未在建设项目施工现场设置建设项目工程规划许可公告牌或者公示内容不符合规定的，责令限期改正；逾期未改正的，对建设单位处以三万元的罚款。
任一情形 · 「违反本条例规定，建设单位或者个人有下列情形之一的，由城市、县城乡规划主管部门按照以下规定给予处罚：」
-/
def check_2f5df1a2147b_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2f5df1a2147b_54 (x1 x2 x3 x4 : Bool) :
    check_2f5df1a2147b_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2f5df1a2147b_54, and_assoc]
example : (check_2f5df1a2147b_54 false false false false, check_2f5df1a2147b_54 false false false true, check_2f5df1a2147b_54 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第五十五条　建设单位或者个人有下列行为之一的，由所在地城市、县人民政府城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列行为之一的，由所在地城市、县人民政府城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：」
-/
def check_2f5df1a2147b_55 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2f5df1a2147b_55 (x1 x2 x3 : Bool) :
    check_2f5df1a2147b_55 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2f5df1a2147b_55, and_assoc]
example : (check_2f5df1a2147b_55 false false false, check_2f5df1a2147b_55 false false true, check_2f5df1a2147b_55 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第二十三条　供热单位拟停止供热的，应当在供热期开始120日前向当地供热主管部门提出退出供热市场申请，经当地人民政府同意后方可停止供热经营。当地供热主管部门应当在30日内作出是否批准的决定。超过期限未作出决定的，视为同意。
日数余量 · 「30日内」
-/
def check_4e963ceef32e_23 := remaining .day 30
theorem rule_4e963ceef32e_23 (used : Nat) :
    (∃ r : Int, check_4e963ceef32e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4e963ceef32e_23 .day 29, check_4e963ceef32e_23 .day 30, check_4e963ceef32e_23 .day 31, check_4e963ceef32e_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第三十三条　实行分户供热的用户申请停止供热的，应当在本供热期开始30日前向供热单位提出申请，供热单位应于接到申请后10日内形成书面答复意见。对不同意停止供热的，应当说明理由。
停止用热的用户，应当向供热单位交纳供热设施运行基础费。供热设施运行基础费的收取标准由市、县人民政府确定。
有下列情况之一的，不得申请停止用热：
（一）非分户供热用户；
（二）新建建筑在供热设施保修期内；
（三）市、县人民政府确定的可能危害相邻用户用热和室内公共设施安全运行的其他情形。
用户停止用热，造成相邻用户室内温度持续低于本条例规定的最低温度的，供热单位应当恢复供热。具体办法由市、县人民政府制定。
日数余量 · 「10日内」
-/
def check_4e963ceef32e_33 := remaining .day 10
theorem rule_4e963ceef32e_33 (used : Nat) :
    (∃ r : Int, check_4e963ceef32e_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4e963ceef32e_33 .day 9, check_4e963ceef32e_33 .day 10, check_4e963ceef32e_33 .day 11, check_4e963ceef32e_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第四十七条　城市供热设施地面及地下安全保护范围内，禁止下列行为：
（一）修建建筑物、构筑物；
（二）挖坑、掘土、植树、打桩；
（三）爆破作业；
（四）堆放垃圾、杂物等；
（五）其他影响供热设施安全的行为。
禁止行为 · 「城市供热设施地面及地下安全保护范围内，禁止下列行为：」
-/
def check_4e963ceef32e_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4e963ceef32e_47 (x1 x2 x3 x4 x5 : Bool) :
    check_4e963ceef32e_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4e963ceef32e_47, and_assoc]
example : (check_4e963ceef32e_47 false false false false false, check_4e963ceef32e_47 false false false false true, check_4e963ceef32e_47 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第五十六条　建设单位或者其他单位违反本条例第九条规定，由供热主管部门给予以下处罚：
（一）未按照供热专项规划进行建设的，责令停止建设，逾期不改正的，予以拆除，并处10万元以上20万元以下罚款；
（二）未经验收或者验收不合格的供热工程投入使用的，责令限期改正并处以供热工程合同造价10%至15%的罚款。
各类工程施工单位违反本条例第四十九条规定，因施工造成供热设施损坏的，处以1万元以上3万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_4e963ceef32e_56 := inBand 10000000 20000000
theorem rule_4e963ceef32e_56 (fen : Nat) :
    check_4e963ceef32e_56 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4e963ceef32e_56 9999999, check_4e963ceef32e_56 10000000, check_4e963ceef32e_56 20000000, check_4e963ceef32e_56 20000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第五十七条　热源单位或者供热单位违反本条例规定，由供热主管部门给予以下处罚：
（一）违反本条例第九条规定，未按照供热专项规划确定的管网布局，擅自为建设单位接入供热管网的，没收其违法所得，并处以5万元以上10万元以下罚款；
（二）违反本条例第十二条第四款规定，擅自拆除、迁移、改建、变卖热源设施的，没收其违法所得，并处以5万元以上10万元以下罚款；
（三）违反本条例第十七条规定，未取得《供热许可证》擅自从事供热经营的，责令停止违法活动，没收违法所得，并处以5万元以上10万元以下罚款；
（四）违反本条例第二十五条规定，拒不与用户签订合同的，处以5千元以上1万元以下罚款；
（五）违反本条例第二十六条第二款规定，供热设施超负荷运行的，处以5万元以上10万元以下罚款；
（六）违反本条例第二十八条规定，停热8小时以上未及时通知用户的，处以5千元罚款；供热设施发生故障，未立即组织抢修恢复供热的，处以1万元以上2万元以下罚款；
（七）违反本条例第二十九条规定，分散锅炉间歇式供热运行时间少于16小时的，处以1万元罚款；
（八）违反本条例第三十条第二款规定的，应当按照推迟供热或者提前停热日数退还用户热费，并处以等额罚款；
（九）违反本条例第三十条第三款规定，截留、倒卖或者转售热能的，或者以节能减排、低温长供等为由降低供热温度的，处以10万元以上20万元以下罚款；
（十）违反本条例第三十四条规定，未按照规定向居民用户退还热费的，责令退还，并处以应退还热费金额3倍以上5倍以下罚款；
（十一）违反本条例第五十一条规定，拒绝接受委托，未对居民室内供热设施进行维修、养护、清洗、除锈的，处以2万元以上10万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_4e963ceef32e_57 := inBand 1000000 2000000
theorem rule_4e963ceef32e_57 (fen : Nat) :
    check_4e963ceef32e_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_4e963ceef32e_57 999999, check_4e963ceef32e_57 1000000, check_4e963ceef32e_57 2000000, check_4e963ceef32e_57 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第五十八条　用户违反本条例下列规定的，由供热主管部门给予以下处罚：
（一）违反本条例第三十六条第一项、第二项、第三项、第四项、第五项的，责令停止违法行为，限期改正；逾期不改的，处以5千元以上1万元以下罚款。
（二）违反本条例第三十六条第六项规定，擅自改变供热采暖方式的，责令限期改正；对其他用户造成损害的，由用户负责赔偿。
（三）违反本条例第三十七条第二款规定，盗用供热系统热水的，处以2万元以上3万元以下罚款。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def check_4e963ceef32e_58 := inBand 2000000 3000000
theorem rule_4e963ceef32e_58 (fen : Nat) :
    check_4e963ceef32e_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_4e963ceef32e_58 1999999, check_4e963ceef32e_58 2000000, check_4e963ceef32e_58 3000000, check_4e963ceef32e_58 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第六十条　供热主管部门和有关部门及其工作人员违反本条例规定，有下列行为之一，尚未构成犯罪的，对直接负责的主管人员和其他责任人员依法给予处分：
（一）供热主管部门擅自变更经批准的供热专项规划的；
（二）供热主管部门违反本条例第十二条规定擅自批准建设供热工程项目的；
（三）供热主管部门挪用供热基础设施配套费的；
（四）供热主管部门接到举报、投诉不及时受理，或者发现违法行为未及时查处的；
（五）电力行政管理部门以电量指标限制热电厂对外供热的 。
任一情形 · 「供热主管部门和有关部门及其工作人员违反本条例规定，有下列行为之一，尚未构成犯罪的，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_4e963ceef32e_60 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4e963ceef32e_60 (x1 x2 x3 x4 x5 : Bool) :
    check_4e963ceef32e_60 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4e963ceef32e_60, and_assoc]
example : (check_4e963ceef32e_60 false false false false false, check_4e963ceef32e_60 false false false false true, check_4e963ceef32e_60 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文
第四十一条　违反市容管理规定，有下列行为之一的，由城市市容环境卫生行政主管部门按照以下规定处理：
（一）在主要街道两侧建筑物阳台外或者窗外吊挂、摆放影响观瞻的物品的，责令改正；拒不改正的，处以 100 元以上 200 元以下罚款。
（二）擅自对主要街道两侧的建筑物进行门窗改建、外部装修、搭建或者封闭阳台的，责令停止违法行为、恢复原状，并处以 1000 元以上 5000 元以下的罚款。
（三）擅自占用道路、人行过街天桥和地下通道、广场周边摆摊设点、堆放物料的，责令停止违法行为，限期改正；逾期未改正或者继续违法行为的，处以 50 元以上 200 元以下罚款，并可以暂扣其经营器具。
（四）在道路两侧及广场周边进行店外经营、作业、展示商品、摆放物品的，责令停止违法行为，限期清理；逾期未清理或者继续违法行为的，可以暂扣其经营器具，并处以 200 元以上 500 元以下罚款。
（五）在护栏、电线杆、树木、绿篱、围墙等处晾晒衣物、吊挂物品的，责令改正；拒不改正的，处以 100 元的罚款。
（六）施工现场出入口未按规定硬铺装、不设置封闭性护栏或者围墙遮挡的，停工场地未及时整理并做必要覆盖的，责令限期改正；逾期未改正的，处以 2000 元以上 5000 元以下罚款。
（七）工程 竣工后未及时清除废弃物料、拆除临时设施或者铺装施工场地的， 责令限期改正；逾期未改正的，处以 20000 元以上 50000 元以下罚款。
（八） 未对驶出施工现场的车辆轮胎进行清洗，污染道路的， 运输建筑垃圾及散装货物、液体货物的车辆不密闭运输，遗撒、泄漏污染道路的，按每辆车处以 500 元以上 1000 元以下罚款；拒不接受处理，情节严重的，可以滞留车辆。
（九）未经批准设置户外牌匾、广告标牌等户外设施的，处以 500 元以上 2000 元以下罚款，并责令限期拆除；逾期不拆除的，依法强制拆除。
（十）在树木、建筑物、构筑物、市政设施及地面上乱喷涂、乱刻画、乱张贴的，责令清除，并处以每处 200 元以上 500 元以下罚款。在喷涂、刻画、张贴的内容中公布通信工具号码的，通知通信部门按照有关规定处理。
罚款区间 · 「100元以上200元以下罚款」
-/
def check_0de4efdd2590_41 := inBand 10000 20000
theorem rule_0de4efdd2590_41 (fen : Nat) :
    check_0de4efdd2590_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0de4efdd2590_41 9999, check_0de4efdd2590_41 10000, check_0de4efdd2590_41 20000, check_0de4efdd2590_41 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
