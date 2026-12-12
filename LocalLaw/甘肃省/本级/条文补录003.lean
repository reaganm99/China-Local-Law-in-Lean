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

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文
第三十一条　违反本条例规定，有下列情形之一的，由县（市、区）或者嘉峪关市人民政府文物主管部门责令改正，造成严重后果的，对个人处一万元以上五万元以下的罚款，对单位处五万元以上五十万元以下的罚款：
（一）在长城上架设、安装与长城保护无关的设施、设备的；
（二）在长城上驾驶交通工具，或者利用交通工具等跨越长城的；
（三）在长城上展示可能损坏长城的器具的；
（四）在参观游览区接待游客超过游客承载量的；
（五）在长城上开沟、挖渠的；
（六）依托长城建造建筑物、构筑物的；
（七）在长城保护范围内从事爆破、钻探、挖掘、开山、采石采砂、探矿采矿等活动的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县（市、区）或者嘉峪关市人民政府文物主管部门责令改正，造成严重后果的，对个人处一万元以上五万元以下的罚款，对单位处五万元以上五十万元以下的罚款：」
-/
def check_3652e865cf0c_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3652e865cf0c_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3652e865cf0c_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3652e865cf0c_31, and_assoc]
example : (check_3652e865cf0c_31 false false false false false false false, check_3652e865cf0c_31 false false false false false false true, check_3652e865cf0c_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文
第三十二条　违反本条例规定，有下列情形之一的，由县（市、区）或者嘉峪关市人民政府文物主管部门责令改正，给予警告；情节严重的，对个人并处一千元以上五千元以下的罚款，对单位并处一万元以上五万元以下的罚款：
（一）在长城上取土、取砖（石）的；
（二）在长城上种植、养殖、放牧的；
（三）刻划、涂污或者擅自攀爬、踩踏长城的；
（四）挪动、损毁、刻划、涂污、攀爬长城保护标志及保护设施的；
（五）在长城保护范围内堆放垃圾、修建坟墓的；
（六）有组织地在未辟为参观游览区的长城段落举行活动的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_3652e865cf0c_32 := inBand 100000 500000
theorem rule_3652e865cf0c_32 (fen : Nat) :
    check_3652e865cf0c_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3652e865cf0c_32 99999, check_3652e865cf0c_32 100000, check_3652e865cf0c_32 500000, check_3652e865cf0c_32 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文
第三十五条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_3652e865cf0c_35 := reached 20190701
theorem rule_3652e865cf0c_35 (d : Nat) (h : check_3652e865cf0c_35 d) (later : Nat) (le : d ≤ later) :
    check_3652e865cf0c_35 later := reached_later h le
example : ¬ check_3652e865cf0c_35 20190630 ∧ check_3652e865cf0c_35 20190701 := by
  unfold check_3652e865cf0c_35 reached
  decide

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文
第六十五条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_6f8d478bc6cb_65 := reached 20220501
theorem rule_6f8d478bc6cb_65 (d : Nat) (h : check_6f8d478bc6cb_65 d) (later : Nat) (le : d ≤ later) :
    check_6f8d478bc6cb_65 later := reached_later h le
example : ¬ check_6f8d478bc6cb_65 20220430 ∧ check_6f8d478bc6cb_65 20220501 := by
  unfold check_6f8d478bc6cb_65 reached
  decide

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文
第二十七条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_41afca0ff24d_27 := reached 20241001
theorem rule_41afca0ff24d_27 (d : Nat) (h : check_41afca0ff24d_27 d) (later : Nat) (le : d ≤ later) :
    check_41afca0ff24d_27 later := reached_later h le
example : ¬ check_41afca0ff24d_27 20240930 ∧ check_41afca0ff24d_27 20241001 := by
  unfold check_41afca0ff24d_27 reached
  decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第十九条　协商双方均可以向对方以书面形式提出进行集体协商、订立集体合同的要求。一方提出协商要求，另一方应当自收到协商要求之日起二十日内给予书面答复，无正当理由不得拒绝或者拖延协商。
职工一方可以通过工会向用人单位提出协商要求;尚未建立工会组织的，由其上级地方工会或者行业工会指导职工推举代表提出协商要求。
用人单位可以向本单位工会提出协商要求；尚未建立工会组织的，向单位所在地地方工会或者行业工会提出协商要求。
日数余量 · 「自收到协商要求之日起二十日内」
-/
def check_b260650b176f_19 := remaining .day 20
theorem rule_b260650b176f_19 (used : Nat) :
    (∃ r : Int, check_b260650b176f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b260650b176f_19 .day 19, check_b260650b176f_19 .day 20, check_b260650b176f_19 .day 21, check_b260650b176f_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第二十条　有下列行为之一的，属于拒绝或者拖延协商：
(一)对对方提出的协商内容、时间、地点和方式不予及时回应的；
(二)不提供或者不如实提供协商所需资料的；
(三)一方协商代表拒不履行职责使协商无法进行的。
任一情形 · 「有下列行为之一的，属于拒绝或者拖延协商：」
-/
def check_b260650b176f_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b260650b176f_20 (x1 x2 x3 : Bool) :
    check_b260650b176f_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b260650b176f_20, and_assoc]
example : (check_b260650b176f_20 false false false, check_b260650b176f_20 false false true, check_b260650b176f_20 true false false) =
    (false, true, true) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第二十五条　用人单位应当自集体合同订立后十日内，将集体合同文本及相关附件报送有管辖权的县级以上人民政府人力资源和社会保障行政主管部门进行合法性审查。
人力资源和社会保障行政主管部门应当对报送的集体合同文本和相关附件办理登记手续并予以备案。
日数余量 · 「十日内」
-/
def check_b260650b176f_25 := remaining .day 10
theorem rule_b260650b176f_25 (used : Nat) :
    (∃ r : Int, check_b260650b176f_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b260650b176f_25 .day 9, check_b260650b176f_25 .day 10, check_b260650b176f_25 .day 11, check_b260650b176f_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第二十六条　人力资源和社会保障行政主管部门对集体合同的下列内容进行审查：
(一)双方的主体资格是否符合法律、法规的规定；
(二)集体协商是否按照法律、法规规定的原则和程序进行；
(三)合同的内容是否符合法律、法规及有关政策的规定。
人力资源和社会保障行政主管部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效；审查有异议的，应当以《审查意见书》的形式通知双方协商代表，由其进行补充协商。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_b260650b176f_26 := remaining .day 15
theorem rule_b260650b176f_26 (used : Nat) :
    (∃ r : Int, check_b260650b176f_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b260650b176f_26 .day 14, check_b260650b176f_26 .day 15, check_b260650b176f_26 .day 16, check_b260650b176f_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第三十一条　集体合同有效期内，有下列情形之一的，经双方协商一致后，可以变更或者解除：
(一)订立集体合同所依据的法律、法规被修改或者废止的；
(二)用人单位改制、兼并、重组、分立或者经营状况发生重大变化，确使集体合同无法继续履行的；
(三)因不可抗力使集体合同部分或者全部不能履行的；
(四)集体合同约定的变更或者解除条件出现的；
(五)法律、法规规定的其他情形。
用人单位应当自变更或者解除集体合同之日起十日内，上报有管辖权的县级以上人民政府人力资源和社会保障行政主管部门审查、备案。
日数余量 · 「自变更或者解除集体合同之日起十日内」
-/
def check_b260650b176f_31 := remaining .day 10
theorem rule_b260650b176f_31 (used : Nat) :
    (∃ r : Int, check_b260650b176f_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b260650b176f_31 .day 9, check_b260650b176f_31 .day 10, check_b260650b176f_31 .day 11, check_b260650b176f_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文
第二十四条　县级以上人民政府文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定代表性传承人。代表性传承人应当符合下列条件：
（一）长期从事非物质文化遗产传承实践，熟练掌握其传承的非物质文化遗产的知识和核心技艺；
（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
（三）传承谱系清晰，在该项非物质文化遗产的传承中具有重要作用，积极开展传承活动，培养后继人才；
（四）爱国敬业，遵纪守法，德艺双馨。
全部条件 · 「代表性传承人应当符合下列条件：」
-/
def check_3ff8b573fae6_24 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_3ff8b573fae6_24 (x1 x2 x3 x4 : Bool) :
    check_3ff8b573fae6_24 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_3ff8b573fae6_24, and_assoc]
example : (check_3ff8b573fae6_24 true true true true, check_3ff8b573fae6_24 true true true false, check_3ff8b573fae6_24 false true true true) =
    (true, false, false) := by decide

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文
第五十八条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_3ff8b573fae6_58 := reached 20220801
theorem rule_3ff8b573fae6_58 (d : Nat) (h : check_3ff8b573fae6_58 d) (later : Nat) (le : d ≤ later) :
    check_3ff8b573fae6_58 later := reached_later h le
example : ¬ check_3ff8b573fae6_58 20220731 ∧ check_3ff8b573fae6_58 20220801 := by
  unfold check_3ff8b573fae6_58 reached
  decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文
第二十条　预算经县级以上人民代表大会批准之日起，本级人民政府财政部门应当在二十日内向本级各部门批复预算。各部门应当在接到本级人民政府财政部门批复的本部门预算之日起十五日内向所属各单位批复预算。
省人民政府接到中央一般性转移支付和专项转移支付之日起，应当在三十日内正式下达到县级以上人民政府。
县级以上各级预算安排对下级人民政府的一般性转移支付和专项转移支付，应当分别在本级人民代表大会批准预算之日起的三十日和六十日内正式下达。
县级以上人民政府财政部门应当将批复本级各部门的预算和批复下级人民政府的转移支付预算，抄送本级人大财政经济委员会、有关专门委员会和人大常委会有关工作机构。
日数余量 · 「二十日内」
-/
def check_82d8b8c1f167_20 := remaining .day 20
theorem rule_82d8b8c1f167_20 (used : Nat) :
    (∃ r : Int, check_82d8b8c1f167_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_82d8b8c1f167_20 .day 19, check_82d8b8c1f167_20 .day 20, check_82d8b8c1f167_20 .day 21, check_82d8b8c1f167_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第三十六条　违反本条例第十八条规定的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_32153ea0e1b6_36 := inBand 5000000 10000000
theorem rule_32153ea0e1b6_36 (fen : Nat) :
    check_32153ea0e1b6_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_32153ea0e1b6_36 4999999, check_32153ea0e1b6_36 5000000, check_32153ea0e1b6_36 10000000, check_32153ea0e1b6_36 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第三十七条　违反本条例规定，有下列行为之一的，由风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：
（一）在核心景区内建设宾馆、招待所、培训中心、疗养院、游乐设施以及与风景名胜资源保护无关的其他建筑物的；
（二）在风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（三）在风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的。
县级以上人民政府及其有关主管部门批准实施本条第一款规定的行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_32153ea0e1b6_37 := inBand 50000000 100000000
theorem rule_32153ea0e1b6_37 (fen : Nat) :
    check_32153ea0e1b6_37 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_32153ea0e1b6_37 49999999, check_32153ea0e1b6_37 50000000, check_32153ea0e1b6_37 100000000, check_32153ea0e1b6_37 100000001) =
    (false, true, true, false) := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第三十八条　违反本条例规定，个人在风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌的活动的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_32153ea0e1b6_38 := inBand 100000 1000000
theorem rule_32153ea0e1b6_38 (fen : Nat) :
    check_32153ea0e1b6_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_32153ea0e1b6_38 99999, check_32153ea0e1b6_38 100000, check_32153ea0e1b6_38 1000000, check_32153ea0e1b6_38 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第三十九条　违反本条例第二十三条第五项、第六项、第八项、第十项规定的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_32153ea0e1b6_39 := inBand 5000000 10000000
theorem rule_32153ea0e1b6_39 (fen : Nat) :
    check_32153ea0e1b6_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_32153ea0e1b6_39 4999999, check_32153ea0e1b6_39 5000000, check_32153ea0e1b6_39 10000000, check_32153ea0e1b6_39 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第四十一条　违反本条例规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，由风景名胜区管理机构责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_32153ea0e1b6_41 := inBand 2000000 10000000
theorem rule_32153ea0e1b6_41 (fen : Nat) :
    check_32153ea0e1b6_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_32153ea0e1b6_41 1999999, check_32153ea0e1b6_41 2000000, check_32153ea0e1b6_41 10000000, check_32153ea0e1b6_41 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第四十二条　违反本条例第三十三条规定，未取得风景名胜区内交通、服务等项目经营权，擅自在风景名胜区内从事经营活动的，由风景名胜区管理机构责令停止违法行为，没收违法所得，并处二千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_32153ea0e1b6_42 := inBand 200000 2000000
theorem rule_32153ea0e1b6_42 (fen : Nat) :
    check_32153ea0e1b6_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_32153ea0e1b6_42 199999, check_32153ea0e1b6_42 200000, check_32153ea0e1b6_42 2000000, check_32153ea0e1b6_42 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第十七条　开办食品小作坊应当符合下列条件：
（一）有独立的生产加工场所，场所面积与生产加工能力相适应，布局符合工艺流程要求；
（二）生产场所应当清洁卫生；
（三）具备与生产加工食品品种相适应的设施设备，上、下水通畅，有相应的消毒、更衣、盥洗、采光、照明、通风、防腐、防尘、防蝇、防鼠、防虫和洗涤以及必要存放垃圾和废弃物的设备设施；
（四）生产区与生活区有效隔离，防止待加工食品与食品原料、成品及直接入口食品交叉污染，避免食品接触有毒、有害物品或者不洁物品；
（五）地面应用无毒、防滑的硬质材料铺设，无裂缝，排水状况良好；墙壁应当使用浅色无毒材料覆涂；房顶应无灰尘；生产场所内的厕所应为水冲式；
（六）具备法律、法规和食品安全标准规定的其他条件。
全部条件 · 「开办食品小作坊应当符合下列条件：」
-/
def check_7331dedaea1a_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_7331dedaea1a_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7331dedaea1a_17 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_7331dedaea1a_17, and_assoc]
example : (check_7331dedaea1a_17 true true true true true true, check_7331dedaea1a_17 true true true true true false, check_7331dedaea1a_17 false true true true true true) =
    (true, false, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第二十五条　申请食品小销售店登记，应当符合下列条件：
（一）具有与销售的食品品种、数量相适应的经营设备或者设施，有相应的消毒、采光、照明、通风、防腐、防尘、防蝇、防鼠、防虫的设备或者设施；
（二）具有合理的设备布局，防止待加工食品与直接入口食品交叉污染，避免食品接触有毒物、不洁物；
（三）法律、法规规定的其他条件。
全部条件 · 「申请食品小销售店登记，应当符合下列条件：」
-/
def check_7331dedaea1a_25 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_7331dedaea1a_25 (x1 x2 x3 : Bool) :
    check_7331dedaea1a_25 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_7331dedaea1a_25, and_assoc]
example : (check_7331dedaea1a_25 true true true, check_7331dedaea1a_25 true true false, check_7331dedaea1a_25 false true true) =
    (true, false, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第三十一条　有下列情形之一的，原登记部门注销食品小作坊、小经营店和小摊点登记证（卡）：
（一）申请人提出注销申请的；
（二）申请人不再从事食品生产经营的；
（三）登记证（卡）有效期届满未申请延续的；
（四）营业执照等主体资格依法终止的；
（五）食品生产（经营）登记依法被撤回、撤销或者食品登记证（卡）依法被吊销的；
（六）因不可抗力导致登记事项无法实施的；
（七）其他应当注销的情形。
任一情形 · 「有下列情形之一的，原登记部门注销食品小作坊、小经营店和小摊点登记证（卡）：」
-/
def check_7331dedaea1a_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7331dedaea1a_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7331dedaea1a_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7331dedaea1a_31, and_assoc]
example : (check_7331dedaea1a_31 false false false false false false false, check_7331dedaea1a_31 false false false false false false true, check_7331dedaea1a_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第三十八条　食品小作坊、小经营店违反本条例第六条规定，未经登记从事食品生产经营活动的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，没收违法所得和违法生产经营的食品以及用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足五千元的，并处一千元以上五千元以下罚款；货值金额五千元以上的，并处五千元以上五万元以下罚款。
食品小摊点违反本条例第六条规定，未经登记从事食品经营活动的，由县级人民政府市场监督管理部门责令改正；拒不改正的，没收违法所得和违法生产经营的食品，并处五百元以上二千元以下罚款；情节严重的，没收用于违法生产经营的工具、设备、原料等物品。
明知从事本条第一款规定的违法行为，仍为其提供生产经营场所或者其他条件的，由县级人民政府市场监督管理部门责令停止违法行为，没收违法所得，并处月租金五倍以下罚款；使消费者的合法权益受到损害的，应当与食品小作坊、小经营店承担连带责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7331dedaea1a_38 := inBand 100000 500000
theorem rule_7331dedaea1a_38 (fen : Nat) :
    check_7331dedaea1a_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7331dedaea1a_38 99999, check_7331dedaea1a_38 100000, check_7331dedaea1a_38 500000, check_7331dedaea1a_38 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第三十九条　食品小作坊、小经营店和小摊点违反本条例规定，将登记证（卡）出租、出借或者以其他形式转让的，由县级以上人民政府市场监督管理部门没收违法所得，并处五百元以上五千元以下罚款，由原发证（卡）部门吊销其登记证（卡）。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7331dedaea1a_39 := inBand 50000 500000
theorem rule_7331dedaea1a_39 (fen : Nat) :
    check_7331dedaea1a_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7331dedaea1a_39 49999, check_7331dedaea1a_39 50000, check_7331dedaea1a_39 500000, check_7331dedaea1a_39 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第四十条　食品小作坊、小经营店和小摊点违反本条例第十条第一款第三、四、五、六项规定的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得和违法生产经营的食品、食品添加剂；违法生产经营的食品货值金额不足五千元的，对食品小作坊、小经营店并处一千元以上一万元以下罚款，对食品小摊点并处二百元以上二千元以下罚款；货值金额超过五千元以上的，对食品小作坊、小经营店并处一万元以上十万元以下罚款，对食品小摊点并处五百元以上五千元以下罚款；情节严重的，责令停产停业，或者由原发证（卡）部门吊销登记证（卡）。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_7331dedaea1a_40 := inBand 100000 1000000
theorem rule_7331dedaea1a_40 (fen : Nat) :
    check_7331dedaea1a_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7331dedaea1a_40 99999, check_7331dedaea1a_40 100000, check_7331dedaea1a_40 1000000, check_7331dedaea1a_40 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第四十一条　食品小作坊、小经营店和小摊点违反本条例第十条第一款第十一、十二项和第二款规定的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一千元的，对食品小作坊、小经营店并处五千元以上二万元以下罚款，对食品小摊点并处五百元以上二千元以下罚款；货值金额超过一千元以上的，对食品小作坊、小经营店并处货值金额十倍以上二十倍以下罚款，对食品小摊点并处二千元以上一万元以下罚款；情节严重的，责令停产停业，或者由原发证（卡）部门吊销登记证（卡）。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7331dedaea1a_41 := inBand 500000 2000000
theorem rule_7331dedaea1a_41 (fen : Nat) :
    check_7331dedaea1a_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7331dedaea1a_41 499999, check_7331dedaea1a_41 500000, check_7331dedaea1a_41 2000000, check_7331dedaea1a_41 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第四十二条　食品小作坊、小经营店和小摊点违反本条例第九条第一款和第十条第一款第一、二、八、十、十三项以及第十一条、第十二条、第十九条、第二十条、第二十二条规定的，由县级以上人民政府市场监督管理部门责令限期改正，给予警告；拒不改正的，处五百元以上五千元以下罚款；情节严重的，责令停产停业，或者由原发证（卡）部门吊销登记证（卡）。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7331dedaea1a_42 := inBand 50000 500000
theorem rule_7331dedaea1a_42 (fen : Nat) :
    check_7331dedaea1a_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7331dedaea1a_42 49999, check_7331dedaea1a_42 50000, check_7331dedaea1a_42 500000, check_7331dedaea1a_42 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第四十四条　食品小作坊、小经营店和小摊点违反本条例第十八条、第二十四条、第二十七条规定的，由县级以上人民政府市场监督管理部门没收违法所得、违法生产经营的食品和用于违法生产经营的食品添加剂、原辅材料，并可以没收用于违法生产经营的工具、设备等物品；对食品小作坊、小经营店并处五千元以上二万元以下罚款；对食品小摊点并处五百元以上五千元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7331dedaea1a_44 := inBand 500000 2000000
theorem rule_7331dedaea1a_44 (fen : Nat) :
    check_7331dedaea1a_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7331dedaea1a_44 499999, check_7331dedaea1a_44 500000, check_7331dedaea1a_44 2000000, check_7331dedaea1a_44 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第四十五条　食品小作坊违反本条例第二十一条规定的，由县级以上人民政府市场监督管理部门没收违法生产经营的食品，并处五百元以上五千元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_7331dedaea1a_45 := inBand 50000 500000
theorem rule_7331dedaea1a_45 (fen : Nat) :
    check_7331dedaea1a_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7331dedaea1a_45 49999, check_7331dedaea1a_45 50000, check_7331dedaea1a_45 500000, check_7331dedaea1a_45 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第四十九条　食品小作坊、小经营店和小摊点违反本条例规定，拒绝、阻挠、干涉有关部门、机构及其工作人员依法开展食品安全监督检查、事故调查处理的，由县级以上人民政府市场监督管理部门责令停产停业，并处二千元以上二万元以下罚款；情节严重的，由原发证部门吊销登记证（卡）；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7331dedaea1a_49 := inBand 200000 2000000
theorem rule_7331dedaea1a_49 (fen : Nat) :
    check_7331dedaea1a_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7331dedaea1a_49 199999, check_7331dedaea1a_49 200000, check_7331dedaea1a_49 2000000, check_7331dedaea1a_49 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第五十四条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_7331dedaea1a_54 := reached 20210101
theorem rule_7331dedaea1a_54 (d : Nat) (h : check_7331dedaea1a_54 d) (later : Nat) (le : d ≤ later) :
    check_7331dedaea1a_54 later := reached_later h le
example : ¬ check_7331dedaea1a_54 20201231 ∧ check_7331dedaea1a_54 20210101 := by
  unfold check_7331dedaea1a_54 reached
  decide

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文
第三十六条　禁止在高标准农田区域内有下列行为：
（一）建窑、建坟或者擅自建房、挖砂、采石、采矿、取土等；
（二）盗窃、损毁配套建设的水利、电力、气象、监测等设施；
（三）排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等；
（四）排放不达标污水，倾倒、排放、堆存生活垃圾、工业固体废物等；
（五）发展林果业、挖塘养鱼；
（六）种植苗木、草皮等用于绿化装饰以及其他破坏耕作层的植物；
（七）挖湖造景、建设绿化带；
（八）新增占用高标准农田建设畜禽养殖设施、水产养殖设施和破坏耕作层的种植业设施；
（九）法律、法规禁止的其他行为。
禁止行为 · 「禁止在高标准农田区域内有下列行为：」
-/
def check_49d6357abb60_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_49d6357abb60_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_49d6357abb60_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_49d6357abb60_36, and_assoc]
example : (check_49d6357abb60_36 false false false false false false false false false, check_49d6357abb60_36 false false false false false false false false true, check_49d6357abb60_36 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第二十七条　违反本条例规定，有下列行为之一的，由管委会按照以下规定处理：
（一）未按规定倾倒、堆放生活垃圾的，责令停止违法行为，限期清运垃圾，并处二百元以上二千元以下罚款；
（二）散放牲畜，违法放牧的，责令停止违法行为，可以处二百元以上二千元以下罚款；
（三）在禁火区域内燃放带有明火的空中飘移物、焚烧垃圾秸秆、户外生火烧炭、吸烟、燃放烟花爆竹的，责令停止违法行为，可以处二百元以上二千元以下罚款；
（四）在风景名胜区内采砂、取土的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款；
（五）擅自移动、毁损、拆除风景名胜区界碑、界桩、安全设施和警示标识的，责令改正，并处一千元以上一万元以下罚款；
（六）未按规定倾倒、堆放建筑垃圾的，责令停止违法行为，限期清运垃圾，对个人并处一千元以上一万元以下罚款；对单位并处一万元以上五万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由管委会按照以下规定处理：」
-/
def check_d24f97614274_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d24f97614274_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d24f97614274_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d24f97614274_27, and_assoc]
example : (check_d24f97614274_27 false false false false false false, check_d24f97614274_27 false false false false false true, check_d24f97614274_27 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第二十八条　违反本条例规定，在禁止养殖区域内建设畜禽养殖场、养殖小区的，由县级以上人民政府有关主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_d24f97614274_28 := inBand 3000000 10000000
theorem rule_d24f97614274_28 (fen : Nat) :
    check_d24f97614274_28 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_d24f97614274_28 2999999, check_d24f97614274_28 3000000, check_d24f97614274_28 10000000, check_d24f97614274_28 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第二十九条　违反本条例规定，非法占用风景名胜区土地、采伐、毁坏古树名木、猎捕、伤害野生保护动物、破坏野生植物资源的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d24f97614274_29 := inBand 5000000 10000000
theorem rule_d24f97614274_29 (fen : Nat) :
    check_d24f97614274_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d24f97614274_29 4999999, check_d24f97614274_29 5000000, check_d24f97614274_29 10000000, check_d24f97614274_29 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第三十条　违反本条例规定，有下列行为之一的，由管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：
（一）在风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（二）在风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（三）在一级保护区内建设宾馆、招待所、度假村、培训中心、疗养院、房地产开发项目以及与风景名胜资源保护无关的其他建筑物的。
县级以上人民政府及其有关主管部门批准实施本条第一款规定的行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_d24f97614274_30 := inBand 50000000 100000000
theorem rule_d24f97614274_30 (fen : Nat) :
    check_d24f97614274_30 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_d24f97614274_30 49999999, check_d24f97614274_30 50000000, check_d24f97614274_30 100000000, check_d24f97614274_30 100000001) =
    (false, true, true, false) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第三十三条　违反本条例规定，未经管委会审核，在风景名胜区内进行下列活动的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款：
（一）设置、张贴商业广告的；
（二）举办大型游乐、演艺等活动的；
（三）改变水资源、水环境的自然状态的；
（四）进行其他影响风景名胜区景观和生态活动的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d24f97614274_33 := inBand 5000000 10000000
theorem rule_d24f97614274_33 (fen : Nat) :
    check_d24f97614274_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d24f97614274_33 4999999, check_d24f97614274_33 5000000, check_d24f97614274_33 10000000, check_d24f97614274_33 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第三十四条　违反本条例规定，有下列行为之一的，由管委会按照以下规定处理：
（一）未经审核同意拍摄电影电视的，责令停止违法行为；对风景名胜资源造成破坏的，限期恢复原状或者采取其他补救措施，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款；
（二）未经审核同意采集物种标本的，责令停止违法行为，没收违法所得，并处一千元以上一万元以下罚款；情节严重的，并处一万元以上五万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由管委会按照以下规定处理：」
-/
def check_d24f97614274_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d24f97614274_34 (x1 x2 : Bool) :
    check_d24f97614274_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d24f97614274_34]
example : (check_d24f97614274_34 false false, check_d24f97614274_34 false true, check_d24f97614274_34 true false) =
    (false, true, true) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第三十五条　违反本条例规定，在风景名胜区内进行本条例禁止范围以外的建设活动，未经管委会审核的，由管委会责令停止建设、限期拆除，对个人处二万元以上五万元以下罚款，对单位处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d24f97614274_35 := inBand 2000000 5000000
theorem rule_d24f97614274_35 (fen : Nat) :
    check_d24f97614274_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d24f97614274_35 1999999, check_d24f97614274_35 2000000, check_d24f97614274_35 5000000, check_d24f97614274_35 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文
第三十条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_56fc0a052800_30 := reached 20170701
theorem rule_56fc0a052800_30 (d : Nat) (h : check_56fc0a052800_30 d) (later : Nat) (le : d ≤ later) :
    check_56fc0a052800_30 later := reached_later h le
example : ¬ check_56fc0a052800_30 20170630 ∧ check_56fc0a052800_30 20170701 := by
  unfold check_56fc0a052800_30 reached
  decide

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文
第二十三条　违反本条例规定，有下列行为之一的单位和个人，由管理局责令其改正，并可以根据不同情节处一百元以上五千元以下的罚款：
（一）擅自移动或者破坏保护区界标的；
（二）未经批准进入保护区或者在保护区内不服从管理机构管理的；
（三）经批准在保护区的缓冲区内从事科学研究、教学实习和标本采集的单位和个人，不向管理局提交活动成果副本的。
任一情形 · 「违反本条例规定，有下列行为之一的单位和个人，由管理局责令其改正，并可以根据不同情节处一百元以上五千元以下的罚款：」
-/
def check_1e1f4e18ed9e_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1e1f4e18ed9e_23 (x1 x2 x3 : Bool) :
    check_1e1f4e18ed9e_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1e1f4e18ed9e_23, and_assoc]
example : (check_1e1f4e18ed9e_23 false false false, check_1e1f4e18ed9e_23 false false true, check_1e1f4e18ed9e_23 true false false) =
    (false, true, true) := by decide

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文
第二十四条　违反本条例规定，在保护区进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动的单位和个人，除可以依照有关法律、法规规定给予处罚外，由省林业行政主管部门或者管理局没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对保护区造成破坏的，可以处三百元以上一万元以下的罚款。
罚款区间 · 「三百元以上一万元以下的罚款」
-/
def check_1e1f4e18ed9e_24 := inBand 30000 1000000
theorem rule_1e1f4e18ed9e_24 (fen : Nat) :
    check_1e1f4e18ed9e_24 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_1e1f4e18ed9e_24 29999, check_1e1f4e18ed9e_24 30000, check_1e1f4e18ed9e_24 1000000, check_1e1f4e18ed9e_24 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
