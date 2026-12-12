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

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文
第七十四条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_614625c854e5_74 := reached 20210501
theorem rule_614625c854e5_74 (d : Nat) (h : check_614625c854e5_74 d) (later : Nat) (le : d ≤ later) :
    check_614625c854e5_74 later := reached_later h le
example : ¬ check_614625c854e5_74 20210430 ∧ check_614625c854e5_74 20210501 := by
  unfold check_614625c854e5_74 reached
  decide

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文
第二十五条　违反本条例第十一条、第十七条规定，改变延安革命遗址原状，损毁、改建、拆除原有的建筑物、构筑物的，由延安市文物行政管理机构责令停止违法行
为，恢复原状，处十万元以上三十万元以下罚款，对直接负责的主管人员和其他直接责任人员由其所在单位或者上级主管机关给予行政处分；构成犯罪的，依法追究
刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_da67c7d32c61_25 := inBand 10000000 30000000
theorem rule_da67c7d32c61_25 (fen : Nat) :
    check_da67c7d32c61_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_da67c7d32c61_25 9999999, check_da67c7d32c61_25 10000000, check_da67c7d32c61_25 30000000, check_da67c7d32c61_25 30000001) =
    (false, true, true, false) := by decide

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文
第二十六条　违反本条例第十八条第二款规定，在延安革命遗址保护范围内的文物、墙壁、碑石、橱窗上刻画、涂抹、留名、题字的，由延安市文物行政管理机构处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_da67c7d32c61_26 := inBand 5000 20000
theorem rule_da67c7d32c61_26 (fen : Nat) :
    check_da67c7d32c61_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_da67c7d32c61_26 4999, check_da67c7d32c61_26 5000, check_da67c7d32c61_26 20000, check_da67c7d32c61_26 20001) =
    (false, true, true, false) := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文
第四十九条　违反本条例规定，假冒专利的，除依法承担民事责任外，由负责专利执法的部门责令改正，并予以公告。有违法所得的，没收违法所得，可以处违法所得二倍以下罚款；情节严重的，可以处违法所得二倍以上五倍以下罚款。没有违法所得或者违法所得在五万元以下的，可以处十万元以下罚款；情节严重的，可以处十万元以上二十五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十五万元以下罚款」
-/
def check_f7f5119d8a14_49 := inBand 10000000 25000000
theorem rule_f7f5119d8a14_49 (fen : Nat) :
    check_f7f5119d8a14_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 15000000 :=
  offset_iff 10000000 25000000 fen (by decide)
example : (check_f7f5119d8a14_49 9999999, check_f7f5119d8a14_49 10000000, check_f7f5119d8a14_49 25000000, check_f7f5119d8a14_49 25000001) =
    (false, true, true, false) := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文
第五十条　违反本条例规定，为明知是假冒专利的行为提供便利条件的，由负责专利执法的部门责令停止违法行为。可以处二千元以上二万元以下罚款；情节严重的，可以处二万元以上五万元以下罚款。其他法律、法规有处罚规定的依照其规定处罚。
为假冒专利制作、发布广告的，按照《中华人民共和国广告法》的有关规定处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_f7f5119d8a14_50 := inBand 200000 2000000
theorem rule_f7f5119d8a14_50 (fen : Nat) :
    check_f7f5119d8a14_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f7f5119d8a14_50 199999, check_f7f5119d8a14_50 200000, check_f7f5119d8a14_50 2000000, check_f7f5119d8a14_50 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文
第五十一条　违反本条例规定，从事专利代理、技术交易、资产评估、信息咨询、文献检索等专利中介服务机构，出具虚假报告或者资料，造成严重后果的，由省人民政府管理专利工作的部门责令改正，予以警告，有违法所得的，没收违法所得，并处五千元以上三万元以下的罚款；没有违法所得的，并处二千元以上五千元以下罚款；给他人造成经济损失的，依法承担民事责任。其他法律、法规有处罚规定的依照其规定处罚。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_f7f5119d8a14_51 := inBand 500000 3000000
theorem rule_f7f5119d8a14_51 (fen : Nat) :
    check_f7f5119d8a14_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_f7f5119d8a14_51 499999, check_f7f5119d8a14_51 500000, check_f7f5119d8a14_51 3000000, check_f7f5119d8a14_51 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文
第二十一条　个体工商户和私营企业不得从事国家明令禁止生产经营的行业，不得生产经营国家禁止生产经营的产品。在生产经营活动中，不得有下列行为：
（一）走私贩私；
（二）欺行霸市，强买强卖，哄抬物价，牟取暴利；
（三）生产、销售假冒伪劣商品和有毒、有害人身健康的食品、用品；
（四）制售、播放和出租非法出版的书刊、音像制品；
（五）非法招用未满十六周岁的未成年人，引诱胁迫职工从事非法活动，侵犯职工合法权益；
（六）克扣或者无故拖欠职工工资，违法延长职工工作时间；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在生产经营活动中，不得有下列行为：」
-/
def check_2b3f3302ce0d_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2b3f3302ce0d_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2b3f3302ce0d_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2b3f3302ce0d_21, and_assoc]
example : (check_2b3f3302ce0d_21 false false false false false false false, check_2b3f3302ce0d_21 false false false false false false true, check_2b3f3302ce0d_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文
第五十八条　有下列情形之一的，由县级以上人民政府依据国家有关规定给予表彰奖励：
（一）在中医药医疗、教育、科研、管理、交流以及促进中西医结合等方面成绩显著的；
（二）捐献或者发掘、整理、保护有价值的中医药学术文献以及有特效的处方、诊疗技术的；
（三）在非物质文化遗产代表性项目传承或者带徒授业方面成绩显著的；
（四）长期在基层医疗卫生机构从事中医药工作成绩显著的；
（五）对促进中医药事业发展有其他突出贡献的。
任一情形 · 「有下列情形之一的，由县级以上人民政府依据国家有关规定给予表彰奖励：」
-/
def check_c552c996af78_58 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c552c996af78_58 (x1 x2 x3 x4 x5 : Bool) :
    check_c552c996af78_58 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c552c996af78_58, and_assoc]
example : (check_c552c996af78_58 false false false false false, check_c552c996af78_58 false false false false true, check_c552c996af78_58 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文
第三十一条　基础设施、公共设施和企业生产经营性设施，应当由具有相应资质的单位进行施工。建设工程竣工后，县级城乡规划主管部门应当自接到建设单位或者个人申请后二十个工作日内，对建设工程是否符合规划条件予以核实，并出具核实结果，未经核实合格的，不得组织竣工验收。
建设单位应当在竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料。
建设工程竣工后，应当及时拆除施工时的各种临时建筑物、构筑物，清理平整施工现场。
工作日数余量 · 「二十个工作日内」
-/
def check_8cf4d2f42fa4_31 := remaining .workday 20
theorem rule_8cf4d2f42fa4_31 (used : Nat) :
    (∃ r : Int, check_8cf4d2f42fa4_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_8cf4d2f42fa4_31 .workday 19, check_8cf4d2f42fa4_31 .workday 20, check_8cf4d2f42fa4_31 .workday 21, check_8cf4d2f42fa4_31 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文
第四十八条　违反本条例第三十条规定，未取得施工许可证进行建设的，由县级建设行政主管部门责令停止建设，限期拆除；尚可采取改正措施的，由县级建设行政主管部门责令限期改正，处违法建筑面积每平方米五元以上十元以下罚款。
罚款区间 · 「五元以上十元以下罚款」
-/
def check_8cf4d2f42fa4_48 := inBand 500 1000
theorem rule_8cf4d2f42fa4_48 (fen : Nat) :
    check_8cf4d2f42fa4_48 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_8cf4d2f42fa4_48 499, check_8cf4d2f42fa4_48 500, check_8cf4d2f42fa4_48 1000, check_8cf4d2f42fa4_48 1001) =
    (false, true, true, false) := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文
第五十条　违反本条例第三十八条规定，未经村民委员会组织定点放线，或者不按照确定的宅基地位置、面积、四至、基础标高、房屋层高建设住宅，严重影响乡村规划的，由县级建设行政主管部门或者乡（镇）人民政府责令停止建设，限期拆除；影响乡村规划，尚可采取改正措施的，由县级建设行政主管部门或者乡（镇）人民政府责令限期改正，处违法建筑面积每平方米五元以上十元以下罚款。
罚款区间 · 「五元以上十元以下罚款」
-/
def check_8cf4d2f42fa4_50 := inBand 500 1000
theorem rule_8cf4d2f42fa4_50 (fen : Nat) :
    check_8cf4d2f42fa4_50 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_8cf4d2f42fa4_50 499, check_8cf4d2f42fa4_50 500, check_8cf4d2f42fa4_50 1000, check_8cf4d2f42fa4_50 1001) =
    (false, true, true, false) := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文
第五十二条　违反本条例第四十四条第二款、第四十五条第一款规定，在乡村规划区内乱堆乱倒垃圾、粪便、废料废渣及其他废弃物或者向道路及公共场所随意排放污水的，由乡（镇）人民政府责令改正，可以处五元以上五十元以下罚款；损毁基础设施、公共设施的，由乡（镇）人民政府责令改正，可以处一百元以上一千元以下罚款。前述行为造成损失的，应当赔偿。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_8cf4d2f42fa4_52 := inBand 500 5000
theorem rule_8cf4d2f42fa4_52 (fen : Nat) :
    check_8cf4d2f42fa4_52 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_8cf4d2f42fa4_52 499, check_8cf4d2f42fa4_52 500, check_8cf4d2f42fa4_52 5000, check_8cf4d2f42fa4_52 5001) =
    (false, true, true, false) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文
第十五条　产品质量检验机构必须对其出具的检验报告负责，不得伪造检验数据和检验结论。
被检验方对检验结果有异议的，可在接到检验结果通知之日起十五日内申请复验，由下达检验任务的市场监督管理部门受理并另行指定产品质量检验机构复验。复验结论为终局结论，所需费用由责任方承担。
日数余量 · 「十五日内」
-/
def check_e3da6f85d14c_15 := remaining .day 15
theorem rule_e3da6f85d14c_15 (used : Nat) :
    (∃ r : Int, check_e3da6f85d14c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e3da6f85d14c_15 .day 14, check_e3da6f85d14c_15 .day 15, check_e3da6f85d14c_15 .day 16, check_e3da6f85d14c_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文
第十八条　有下列情形之一的产品，必须经改正符合规定后，方可生产、销售：
（一）无检验合格证或产品质量监督机构准销证明的；
（二）与明示标准、产品说明、实物样品等表明的质量状况不符，以及属于处理品而未标明的；
（三）标识、包装不符合规定的；
（四）未按规定标明许可证编号、产品标准代号、报验标识的。
任一情形 · 「有下列情形之一的产品，必须经改正符合规定后，方可生产、销售：」
-/
def check_e3da6f85d14c_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e3da6f85d14c_18 (x1 x2 x3 x4 : Bool) :
    check_e3da6f85d14c_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e3da6f85d14c_18, and_assoc]
example : (check_e3da6f85d14c_18 false false false false, check_e3da6f85d14c_18 false false false true, check_e3da6f85d14c_18 true false false false) =
    (false, true, true) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第二十条　县（市、区）、设区的市人力资源社会保障行政部门应当自收到职业中介许可申请之日起五个工作日内依法作出行政许可决定。符合条件的，颁发人力资源服务许可证；不符合条件的，作出不予批准的书面决定并说明理由。
工作日数余量 · 「自收到职业中介许可申请之日起五个工作日内」
-/
def check_0d5e7ec4a0ea_20 := remaining .workday 5
theorem rule_0d5e7ec4a0ea_20 (used : Nat) :
    (∃ r : Int, check_0d5e7ec4a0ea_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0d5e7ec4a0ea_20 .workday 4, check_0d5e7ec4a0ea_20 .workday 5, check_0d5e7ec4a0ea_20 .workday 6, check_0d5e7ec4a0ea_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第二十一条　经营性人力资源服务机构从事下列业务，应当自开展业务之日起十五日内向登记注册地的县（市、区）或者设区的市人力资源社会保障行政部门备案：
（一）人力资源供求信息的收集、发布和咨询服务；
（二）就业创业指导；
（三）人力资源管理咨询服务；
（四）人力资源测评；
（五）人力资源培训；
（六）承接人力资源服务外包；
（七）法律、法规规定的其他人力资源服务。
日数余量 · 「自开展业务之日起十五日内」
-/
def check_0d5e7ec4a0ea_21 := remaining .day 15
theorem rule_0d5e7ec4a0ea_21 (used : Nat) :
    (∃ r : Int, check_0d5e7ec4a0ea_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0d5e7ec4a0ea_21 .day 14, check_0d5e7ec4a0ea_21 .day 15, check_0d5e7ec4a0ea_21 .day 16, check_0d5e7ec4a0ea_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第二十四条　经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当自工商变更登记或者注销登记办理完毕之日起十五日内，书面报告登记注册地的县（市、区）或者设区的市人力资源社会保障行政部门。
日数余量 · 「自工商变更登记或者注销登记办理完毕之日起十五日内」
-/
def check_0d5e7ec4a0ea_24 := remaining .day 15
theorem rule_0d5e7ec4a0ea_24 (used : Nat) :
    (∃ r : Int, check_0d5e7ec4a0ea_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0d5e7ec4a0ea_24 .day 14, check_0d5e7ec4a0ea_24 .day 15, check_0d5e7ec4a0ea_24 .day 16, check_0d5e7ec4a0ea_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第四十六条　人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）不依法作出行政许可决定的；
（二）在办理行政许可或者备案、实施监督检查中，索取或者收受他人财物，或者谋取其他利益的；
（三）不依法履行监督职责或者监督不力，造成严重后果的；
（四）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_0d5e7ec4a0ea_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0d5e7ec4a0ea_46 (x1 x2 x3 x4 : Bool) :
    check_0d5e7ec4a0ea_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0d5e7ec4a0ea_46, and_assoc]
example : (check_0d5e7ec4a0ea_46 false false false false, check_0d5e7ec4a0ea_46 false false false true, check_0d5e7ec4a0ea_46 true false false false) =
    (false, true, true) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第四十七条　违反本条例第十九条第一款规定，未经许可擅自从事职业中介活动的，由县级以上人力资源社会保障行政部门予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0d5e7ec4a0ea_47 := inBand 1000000 5000000
theorem rule_0d5e7ec4a0ea_47 (fen : Nat) :
    check_0d5e7ec4a0ea_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0d5e7ec4a0ea_47 999999, check_0d5e7ec4a0ea_47 1000000, check_0d5e7ec4a0ea_47 5000000, check_0d5e7ec4a0ea_47 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第四十八条　违反本条例第二十一条规定，开展人力资源服务业务未备案，违反本条例第二十三条、第二十四条规定，设立分支机构、办理变更或者注销登记未书面报告的，由县级以上人力资源社会保障行政部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_0d5e7ec4a0ea_48 := inBand 500000 1000000
theorem rule_0d5e7ec4a0ea_48 (fen : Nat) :
    check_0d5e7ec4a0ea_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0d5e7ec4a0ea_48 499999, check_0d5e7ec4a0ea_48 500000, check_0d5e7ec4a0ea_48 1000000, check_0d5e7ec4a0ea_48 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第四十九条　违反本条例第二十八条、第三十一条、第三十二条、第三十三条、第三十四条、第三十六条规定，发布的招聘信息不真实、不合法，未依法开展人力资源服务业务的，由县级以上人力资源社会保障行政部门责令改正；有违法所得的，没收违法所得；拒不改正的，处一万元以上五万元以下的罚款；情节严重的，吊销人力资源服务许可证；给个人造成损害的，依法承担民事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0d5e7ec4a0ea_49 := inBand 1000000 5000000
theorem rule_0d5e7ec4a0ea_49 (fen : Nat) :
    check_0d5e7ec4a0ea_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0d5e7ec4a0ea_49 999999, check_0d5e7ec4a0ea_49 1000000, check_0d5e7ec4a0ea_49 5000000, check_0d5e7ec4a0ea_49 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第五十条　未按照本条例第三十五条规定明示有关事项，未按照本条例第三十七条规定建立健全内部制度或者保存服务台帐，未按照本条例第四十一条规定提交经营情况年度报告的，由县级以上人力资源社会保障行政部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_0d5e7ec4a0ea_50 := inBand 500000 1000000
theorem rule_0d5e7ec4a0ea_50 (fen : Nat) :
    check_0d5e7ec4a0ea_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0d5e7ec4a0ea_50 499999, check_0d5e7ec4a0ea_50 500000, check_0d5e7ec4a0ea_50 1000000, check_0d5e7ec4a0ea_50 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文
第九条　每年省人民代表大会召开前，省人民代表大会常务委员会办事机构会同省人民代表大会各专门委员会和常务委员会各工作委员会研究提出年度讨论、决定重大事项的意见，并加强与有关方面的沟通协商，在省人民代表大会闭会之日起三十日内提出讨论、决定重大事项建议议题，由常务委员会主任会议决定，列入常务委员会年度工作计划。
重大事项议题需要做个别调整或者因特殊情况需要临时调整的，由常务委员会主任会议决定。
日数余量 · 「三十日内」
-/
def check_27f331869016_9 := remaining .day 30
theorem rule_27f331869016_9 (used : Nat) :
    (∃ r : Int, check_27f331869016_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27f331869016_9 .day 29, check_27f331869016_9 .day 30, check_27f331869016_9 .day 31, check_27f331869016_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文
第十四条　省人民代表大会常务委员会就相关重大事项作出决议、决定的，有关国家机关应当遵照执行，并在决定规定的时间内向常务委员会报告执行情况；没有规定报告期限的，应当在决议、决定生效后六个月内报告。
应当向常务委员会报告的重大事项不需要作出决议、决定的，常务委员会办事机构应当在常务委员会会议闭会后十日内将会议中的审议意见和建议转送有关国家机关研究处理。有关国家机关应当在六个月内报告意见建议办理情况。
日数余量 · 「十日内」
-/
def check_27f331869016_14 := remaining .day 10
theorem rule_27f331869016_14 (used : Nat) :
    (∃ r : Int, check_27f331869016_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_27f331869016_14 .day 9, check_27f331869016_14 .day 10, check_27f331869016_14 .day 11, check_27f331869016_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文
第十五条　人民调解委员会可以聘请社会志愿人员担任调解员。人民调解委员会成员、调解员统称人民调解员。
人民调解员应当具备下列条件：
（一）遵守法律、法规和国家政策；
（二）品行端正、办事公道；
（三）有群众威信，热心人民调解工作；
（四）有一定法律知识、政策水平和调解能力。
全部条件 · 「人民调解员应当具备下列条件：」
-/
def check_5f75d21c9deb_15 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_5f75d21c9deb_15 (x1 x2 x3 x4 : Bool) :
    check_5f75d21c9deb_15 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_5f75d21c9deb_15, and_assoc]
example : (check_5f75d21c9deb_15 true true true true, check_5f75d21c9deb_15 true true true false, check_5f75d21c9deb_15 false true true true) =
    (true, false, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第二十六条　听证笔录、听证报告应当在听证会举行后十五日内提交定价机关。
定价机关做出定价决定时应当充分考虑听证会的意见，并将听证意见及其采纳情况向社会公布。
定价听证会的具体程序按照国家和本省有关规定执行。
日数余量 · 「十五日内」
-/
def check_1a4f310e09fc_26 := remaining .day 15
theorem rule_1a4f310e09fc_26 (used : Nat) :
    (∃ r : Int, check_1a4f310e09fc_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1a4f310e09fc_26 .day 14, check_1a4f310e09fc_26 .day 15, check_1a4f310e09fc_26 .day 16, check_1a4f310e09fc_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第二十七条　对实行政府指导价、政府定价的商品和服务，定价机关应当进行价格跟踪调查和评估；有下列情形之一的，应当按照规定的定价权限和程序适时调整价格：
（一）社会平均成本、市场供求状况等定价依据发生重大变化的；
（二）按规定随价格附加收取的专用款项等定价情形发生重大变化的；
（三）商品功能、服务内容等发生重大变化的。
任一情形 · 「有下列情形之一的，应当按照规定的定价权限和程序适时调整价格：」
-/
def check_1a4f310e09fc_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1a4f310e09fc_27 (x1 x2 x3 : Bool) :
    check_1a4f310e09fc_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1a4f310e09fc_27, and_assoc]
example : (check_1a4f310e09fc_27 false false false, check_1a4f310e09fc_27 false false true, check_1a4f310e09fc_27 true false false) =
    (false, true, true) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第四十五条　有下列情形之一的，价格主管部门可以采取公告、会议、书面、约谈等方式，提醒告诫相关经营者、行业组织等应当履行的价格义务和可能承担的法律责任：
（一）重要商品和服务价格显著上涨或者有可能显著上涨时；
（二）市场价格总水平剧烈波动等异常状态时；
（三）价格举报问题集中或者呈上升趋势时；
（四）出现社会反映强烈的价格、收费问题时；
（五）价格、收费政策出台或者变动时；
（六）季节性、周期性价格或者收费行为发生时；
（七）节假日或者重大活动期间；
（八）价格主管部门认为有必要提醒告诫的其他情形。
任一情形 · 「有下列情形之一的，价格主管部门可以采取公告、会议、书面、约谈等方式，提醒告诫相关经营者、行业组织等应当履行的价格义务和可能承担的法律责任：」
-/
def check_1a4f310e09fc_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1a4f310e09fc_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1a4f310e09fc_45 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1a4f310e09fc_45, and_assoc]
example : (check_1a4f310e09fc_45 false false false false false false false false, check_1a4f310e09fc_45 false false false false false false false true, check_1a4f310e09fc_45 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第四十九条　经营者违反本条例第七条第一项规定，不执行政府指导价、政府定价的，由价格主管部门责令改正，没收违法所得，并处违法所得五倍以下罚款；没有违法所得的，处五万元以上五十万元以下罚款，情节较重的处五十万元以上二百万元以下罚款；情节严重的，责令停业整顿。
经营者违反本条例第七条第二项规定，不执行价格干预措施、紧急措施的，由价格主管部门责令改正，没收违法所得，并处违法所得五倍以下罚款；没有违法所得的，处十万元以上一百万元以下罚款，情节较重的处一百万元以上五百万元以下罚款；情节严重的，责令停业整顿。
经营者违反本条例第七条第三项规定，拒绝提供价格监督检查所需资料或者提供虚假资料的，由价格主管部门责令改正，给予警告；逾期不改正的，可以处十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1a4f310e09fc_49 := inBand 5000000 50000000
theorem rule_1a4f310e09fc_49 (fen : Nat) :
    check_1a4f310e09fc_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1a4f310e09fc_49 4999999, check_1a4f310e09fc_49 5000000, check_1a4f310e09fc_49 50000000, check_1a4f310e09fc_49 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第五十一条　经营者违反本条例第九条规定，相互串通，操纵市场价格，造成商品价格较大幅度上涨的，由价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处十万元以上一百万元以下罚款，情节较重的处一百万元以上五百万元以下罚款；情节严重的，责令停业整顿，或者由工商行政管理机关吊销营业执照。
除前款规定情形外，经营者相互串通，操纵市场价格，损害其他经营者或者消费者合法权益的，依照本条例第五十二条的规定处罚。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_1a4f310e09fc_51 := inBand 10000000 100000000
theorem rule_1a4f310e09fc_51 (fen : Nat) :
    check_1a4f310e09fc_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_1a4f310e09fc_51 9999999, check_1a4f310e09fc_51 10000000, check_1a4f310e09fc_51 100000000, check_1a4f310e09fc_51 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第五十三条　经营者违反本条例第十二条禁止推动商品和服务价格过快、过高上涨行为规定的，由价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处五万元以上五十万元以下罚款，情节较重的处五十万元以上三百万元以下罚款；情节严重的，责令停业整顿，或者由工商行政管理机关吊销营业执照。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1a4f310e09fc_53 := inBand 5000000 50000000
theorem rule_1a4f310e09fc_53 (fen : Nat) :
    check_1a4f310e09fc_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1a4f310e09fc_53 4999999, check_1a4f310e09fc_53 5000000, check_1a4f310e09fc_53 50000000, check_1a4f310e09fc_53 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第五十四条　经营者违反本条例第十三条禁止价格欺诈规定的，由价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处五万元以上五十万元以下罚款；情节严重的，责令停业整顿，或者由工商行政管理机关吊销营业执照。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1a4f310e09fc_54 := inBand 5000000 50000000
theorem rule_1a4f310e09fc_54 (fen : Nat) :
    check_1a4f310e09fc_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1a4f310e09fc_54 4999999, check_1a4f310e09fc_54 5000000, check_1a4f310e09fc_54 50000000, check_1a4f310e09fc_54 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第五十五条　经营者违反本条例第十四条禁止变相提高或者压低价格规定的，由价格主管部门责令改正，没收违法所得，并处违法所得五倍以下罚款；没有违法所得的，处二万元以上二十万元以下罚款；情节严重的，责令停业整顿，或者由工商行政管理机关吊销营业执照。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_1a4f310e09fc_55 := inBand 2000000 20000000
theorem rule_1a4f310e09fc_55 (fen : Nat) :
    check_1a4f310e09fc_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1a4f310e09fc_55 1999999, check_1a4f310e09fc_55 2000000, check_1a4f310e09fc_55 20000000, check_1a4f310e09fc_55 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第五十八条　本条例第五十条第一款、第五十四条、第五十六条、第五十七条规定中经营者为个人的，对其没有违法所得的价格违法行为，可以处十万元以下罚款。
本条例第五十条第二款、第五十二条、第五十五条规定中经营者为个人的，对其没有违法所得的价格违法行为，可以处十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_1a4f310e09fc_58 := inBand 10000000 50000000
theorem rule_1a4f310e09fc_58 (fen : Nat) :
    check_1a4f310e09fc_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_1a4f310e09fc_58 9999999, check_1a4f310e09fc_58 10000000, check_1a4f310e09fc_58 50000000, check_1a4f310e09fc_58 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文
第三十八条　用人单位违反本条例规定,有下列行为之一的,由人力资源和社会保障行政部门责令限期改正;逾期未改正的,对用人单位处以一千元以上五千元以下罚款;对劳动者造成损害的,用人单位应当承担赔偿责任:
(一)未与劳动者在集体合同或者劳动合同中约定工资支付事项的;
(二)以实物、有价证券等替代货币支付劳动者工资的;
(三)未向劳动者提供工资清单或者未编制工资支付表的;
(四)停工停业期间未支付劳动者生活费的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0abbfd823baa_38 := inBand 100000 500000
theorem rule_0abbfd823baa_38 (fen : Nat) :
    check_0abbfd823baa_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0abbfd823baa_38 99999, check_0abbfd823baa_38 100000, check_0abbfd823baa_38 500000, check_0abbfd823baa_38 500001) =
    (false, true, true, false) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第十条　职工方协商代表由企业工会提名，并经职工大会或者职工代表大会选举产生；企业尚未建立工会的，由当地地方工会指导企业职工推举，并经企业全体职工过半数同意通过。
企业中女职工、残疾职工、劳务派遣工分别占到职工总数百分之八以上的，应当有协商代表。
职工方协商代表产生后三个工作日内应当在本企业内公示。
职工方首席代表一般由企业工会主席或者工会负责人担任；尚未建立工会的，由当地地方工会指导职工方协商代表推举产生。
工作日数余量 · 「三个工作日内」
-/
def check_99a20e2e8c05_10 := remaining .workday 3
theorem rule_99a20e2e8c05_10 (used : Nat) :
    (∃ r : Int, check_99a20e2e8c05_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_99a20e2e8c05_10 .workday 2, check_99a20e2e8c05_10 .workday 3, check_99a20e2e8c05_10 .workday 4, check_99a20e2e8c05_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第二十一条　企业方和职工方均可以提出工资集体协商要约或者要约邀请，要约或者要约邀请应当采取书面形式。提出要约的，应当明确协商的时间、地点、协商的具体内容。另一方应当在接到要约或者要约邀请后十个工作日内予以书面回复。
地方工会、产业工会可以接受职工方的委托，代其向企业方提出协商要约或者要约邀请。
工作日数余量 · 「十个工作日内」
-/
def check_99a20e2e8c05_21 := remaining .workday 10
theorem rule_99a20e2e8c05_21 (used : Nat) :
    (∃ r : Int, check_99a20e2e8c05_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_99a20e2e8c05_21 .workday 9, check_99a20e2e8c05_21 .workday 10, check_99a20e2e8c05_21 .workday 11, check_99a20e2e8c05_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第二十四条　协商未达成一致意见或者出现导致协商无法继续进行的情形，经协商双方同意，可以中止协商。恢复工资集体协商的时间、地点、内容等由双方商定。
工资集体协商自首次会议之日起三十日内未达成一致意见的，协商双方均可申请属地人力资源和社会保障行政主管部门协调处理。人力资源和社会保障行政主管部门应当自接到申请之日起五个工作日内协调解决，争议仍未解决的，启动协调劳动关系三方会议协调。
日数余量 · 「自首次会议之日起三十日内」
-/
def check_99a20e2e8c05_24 := remaining .day 30
theorem rule_99a20e2e8c05_24 (used : Nat) :
    (∃ r : Int, check_99a20e2e8c05_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_99a20e2e8c05_24 .day 29, check_99a20e2e8c05_24 .day 30, check_99a20e2e8c05_24 .day 31, check_99a20e2e8c05_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第二十八条　企业方应当在工资专项集体合同签订之日起五个工作日内，将合同文本及相关资料按照有关规定报送人力资源和社会保障行政主管部门审查。
企业方报送的资料包括：合同文本、双方协商代表名单、要约书、协商会议记录、职工大会或者职工代表大会表决通过的决议。
工作日数余量 · 「五个工作日内」
-/
def check_99a20e2e8c05_28 := remaining .workday 5
theorem rule_99a20e2e8c05_28 (used : Nat) :
    (∃ r : Int, check_99a20e2e8c05_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_99a20e2e8c05_28 .workday 4, check_99a20e2e8c05_28 .workday 5, check_99a20e2e8c05_28 .workday 6, check_99a20e2e8c05_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第三十一条　企业应当在工资专项集体合同生效后五个工作日内，将合同内容向全体职工公布。
工作日数余量 · 「五个工作日内」
-/
def check_99a20e2e8c05_31 := remaining .workday 5
theorem rule_99a20e2e8c05_31 (used : Nat) :
    (∃ r : Int, check_99a20e2e8c05_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_99a20e2e8c05_31 .workday 4, check_99a20e2e8c05_31 .workday 5, check_99a20e2e8c05_31 .workday 6, check_99a20e2e8c05_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第三十五条　有下列情形之一的，企业方或者职工方均可以解除工资专项集体合同，同时应当以书面形式说明理由，并提供相关证明材料：
（一）订立工资专项集体合同时所依据的法律、法规修改或者废止，致使工资专项集体合同无法履行的；
（二）企业破产重组的；
（三）企业因经营亏损、合并分立等原因致使工资专项集体合同无法履行的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，企业方或者职工方均可以解除工资专项集体合同，同时应当以书面形式说明理由，并提供相关证明材料：」
-/
def check_99a20e2e8c05_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_99a20e2e8c05_35 (x1 x2 x3 x4 : Bool) :
    check_99a20e2e8c05_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_99a20e2e8c05_35, and_assoc]
example : (check_99a20e2e8c05_35 false false false false, check_99a20e2e8c05_35 false false false true, check_99a20e2e8c05_35 true false false false) =
    (false, true, true) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第三十六条　有下列情形之一的，工资专项集体合同终止：
（一）工资专项集体合同期限届满的；
（二）企业破产的；
（三）企业被吊销营业执照、责令关闭、撤销或者企业决定解散的；
（四）因自然灾害等不可抗力因素致使工资专项集体合同无法履行的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，工资专项集体合同终止：」
-/
def check_99a20e2e8c05_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_99a20e2e8c05_36 (x1 x2 x3 x4 x5 : Bool) :
    check_99a20e2e8c05_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_99a20e2e8c05_36, and_assoc]
example : (check_99a20e2e8c05_36 false false false false false, check_99a20e2e8c05_36 false false false false true, check_99a20e2e8c05_36 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第四十二条　区域性行业性企业代表组织应当自工资专项集体合同生效后五个工作日内向成员企业的全体职工公布。区域性行业性工会有权对合同履行情况进行监督。
工作日数余量 · 「五个工作日内」
-/
def check_99a20e2e8c05_42 := remaining .workday 5
theorem rule_99a20e2e8c05_42 (used : Nat) :
    (∃ r : Int, check_99a20e2e8c05_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_99a20e2e8c05_42 .workday 4, check_99a20e2e8c05_42 .workday 5, check_99a20e2e8c05_42 .workday 6, check_99a20e2e8c05_42 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第四十七条　企业方违反本条例第二十三条规定，拒不提供与协商有关的资料或者提供虚假资料的，由县级以上人力资源和社会保障行政主管部门处以一万元以上二万元以下的罚款，并责令如实提供与协商有关的资料。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_99a20e2e8c05_47 := inBand 1000000 2000000
theorem rule_99a20e2e8c05_47 (fen : Nat) :
    check_99a20e2e8c05_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_99a20e2e8c05_47 999999, check_99a20e2e8c05_47 1000000, check_99a20e2e8c05_47 2000000, check_99a20e2e8c05_47 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第五十四条　本条例自2019年3 月 1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_99a20e2e8c05_54 := reached 20190301
theorem rule_99a20e2e8c05_54 (d : Nat) (h : check_99a20e2e8c05_54 d) (later : Nat) (le : d ≤ later) :
    check_99a20e2e8c05_54 later := reached_later h le
example : ¬ check_99a20e2e8c05_54 20190228 ∧ check_99a20e2e8c05_54 20190301 := by
  unfold check_99a20e2e8c05_54 reached
  decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文
第七条　企业职工一方有权向企业提出进行集体协商的要求，企业不得拒绝，应当在职工一方提出要求之日起十五日内进行集体协商。
日数余量 · 「十五日内」
-/
def check_2ad3164c83ee_7 := remaining .day 15
theorem rule_2ad3164c83ee_7 (used : Nat) :
    (∃ r : Int, check_2ad3164c83ee_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2ad3164c83ee_7 .day 14, check_2ad3164c83ee_7 .day 15, check_2ad3164c83ee_7 .day 16, check_2ad3164c83ee_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文
第十八条　集体合同签订后，企业应当在七日内将集体合同及附件报送企业工商登记机关的同级劳动行政主管部门审查登记。劳动行政主管部门自收到集体合同文本之日起十五日内，未提出书面异议的，集体合同即行生效。
集体合同生效后，企业应当在七日内向全体职工公布。
企业工会应当在七日内将生效的集体合同报送上一级工会。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_2ad3164c83ee_18 := remaining .day 15
theorem rule_2ad3164c83ee_18 (used : Nat) :
    (∃ r : Int, check_2ad3164c83ee_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2ad3164c83ee_18 .day 14, check_2ad3164c83ee_18 .day 15, check_2ad3164c83ee_18 .day 16, check_2ad3164c83ee_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文
第二十七条　劳动行政主管部门协调处理在集体协商、签订集体合同过程中发生的争议，应当自决定受理之日起三十日内处理完毕；情况复杂确需延长协调时间的，延长时间不得超过十五日。
日数余量 · 「自决定受理之日起三十日内」
-/
def check_2ad3164c83ee_27 := remaining .day 30
theorem rule_2ad3164c83ee_27 (used : Nat) :
    (∃ r : Int, check_2ad3164c83ee_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2ad3164c83ee_27 .day 29, check_2ad3164c83ee_27 .day 30, check_2ad3164c83ee_27 .day 31, check_2ad3164c83ee_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文
第六十二条　政府采购和招标活动中，不得有下列行为：
（一）限定潜在供应商或者投标人的所有制形式或者组织形式；
（二）要求潜在供应商或者投标人设立分支机构；
（三）以特定行政区域或者特定行业的业绩、奖项作为加分条件；
（四）违反规定限定或者指定特定的资质、专利、商标、品牌、原产地或者供应商等；
（五）其他限制或者排斥潜在供应商或者投标人的行为。
禁止行为 · 「政府采购和招标活动中，不得有下列行为：」
-/
def check_7d5f79c19065_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7d5f79c19065_62 (x1 x2 x3 x4 x5 : Bool) :
    check_7d5f79c19065_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7d5f79c19065_62, and_assoc]
example : (check_7d5f79c19065_62 false false false false false, check_7d5f79c19065_62 false false false false true, check_7d5f79c19065_62 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文
第七十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_7d5f79c19065_77 := reached 20210101
theorem rule_7d5f79c19065_77 (d : Nat) (h : check_7d5f79c19065_77 d) (later : Nat) (le : d ≤ later) :
    check_7d5f79c19065_77 later := reached_later h le
example : ¬ check_7d5f79c19065_77 20201231 ∧ check_7d5f79c19065_77 20210101 := by
  unfold check_7d5f79c19065_77 reached
  decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第九条　申请保健用品注册的企业应当具备下列条件：
(一)具有健全的生产卫生管理制度；
(二)具有符合要求的专业技术人员；
(三)具有符合保健用品生产要求的场所、设施设备和卫生环境；
(四)具有能对所生产的保健用品原材料、成品进行质量检验的场所、机构或者人员以及相应的检验设施。
全部条件 · 「申请保健用品注册的企业应当具备下列条件：」
-/
def check_96f5d98f296a_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_96f5d98f296a_9 (x1 x2 x3 x4 : Bool) :
    check_96f5d98f296a_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_96f5d98f296a_9, and_assoc]
example : (check_96f5d98f296a_9 true true true true, check_96f5d98f296a_9 true true true false, check_96f5d98f296a_9 false true true true) =
    (true, false, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第十九条　保健用品生产批准证书载明的事项需要变更时，生产企业应当向省食品药品监督管理部门提出变更申请。但保健用品的名称、原料、生产工艺、使用方法和可能影响安全性能或者保健功能的技术标准不得变更。
省食品药品监督管理部门自受理变更申请之日起二十日内做出审查决定。二十日内不能做出决定的，经本部门负责人批准，可以延长十日，并将延长期限的理由告知申请人。变更批准文件的有效期与原批准证书相同。
经省食品药品监督管理部门同意的增加功能项目、变更辅料或者生产场地的申请，还应当对样品检验。检验所需时间不计算在审查期限之内。
日数余量 · 「自受理变更申请之日起二十日内」
-/
def check_96f5d98f296a_19 := remaining .day 20
theorem rule_96f5d98f296a_19 (used : Nat) :
    (∃ r : Int, check_96f5d98f296a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_96f5d98f296a_19 .day 19, check_96f5d98f296a_19 .day 20, check_96f5d98f296a_19 .day 21, check_96f5d98f296a_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第二十二条　保健用品必须执行相关的国家强制性标准。保健用品没有国家标准、行业标准而需要制定地方标准的，由省食品药品监督管理部门组织制定和修订，省质量技术监督部门统一立项、编号和发布。
保健用品生产企业的产品没有国家标准、行业标准和地方标准的，应当制定企业标准，作为组织生产的依据。企业标准必须符合保障人体健康和安全的要求。鼓励企业制定严于国家标准、行业标准或者地方标准要求的企业标准，在企业内部适用。
保健用品生产企业制定的企业标准应当在发布后三十日内，向省质量技术监督部门和省食品药品监督管理部门备案。
日数余量 · 「三十日内」
-/
def check_96f5d98f296a_22 := remaining .day 30
theorem rule_96f5d98f296a_22 (used : Nat) :
    (∃ r : Int, check_96f5d98f296a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_96f5d98f296a_22 .day 29, check_96f5d98f296a_22 .day 30, check_96f5d98f296a_22 .day 31, check_96f5d98f296a_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第三十八条　违反本条例规定，检验机构未按照保健用品检验与评价技术规范对保健用品检验，伪造数据，出具虚假检验报告，从事或者参与保健用品的研制、生产、经营和有偿技术咨询等活动的，由县级以上质量技术监督部门责令改正，对检验机构处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；有违法所得的，没收违法所得；情节严重的，由发证机关吊销资质证书。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_96f5d98f296a_38 := inBand 5000000 10000000
theorem rule_96f5d98f296a_38 (fen : Nat) :
    check_96f5d98f296a_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_96f5d98f296a_38 4999999, check_96f5d98f296a_38 5000000, check_96f5d98f296a_38 10000000, check_96f5d98f296a_38 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第四十条　违反本条例规定，保健用品生产企业涂改、倒卖、出租、出借、转让保健用品生产批准证书或者省外保健用品生产批准证明文件的，由县级以上食品药品监督管理部门没收违法生产的产品和违法所得，处一万元以上三万元以下罚款；情节严重的，吊销保健用品生产批准证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_96f5d98f296a_40 := inBand 1000000 3000000
theorem rule_96f5d98f296a_40 (fen : Nat) :
    check_96f5d98f296a_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_96f5d98f296a_40 999999, check_96f5d98f296a_40 1000000, check_96f5d98f296a_40 3000000, check_96f5d98f296a_40 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级以上食品药品监督管理部门责令停产整顿，没收违法生产的产品和违法所得，违法所得一万元以上的，处违法所得二倍以上五倍以下罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下罚款；情节严重的，吊销保健用品生产批准证书：
（一）擅自改变保健用品的名称、原料、组方或者构造、生产工艺、质量标准、包装、标签、说明书或者生产批准证书的批准事项的；
（二）委托生产保健用品或者降低原核准的生产条件的；
（三）生产原料未经检验或者用检验不合格原料生产保健用品的；
（四）将未经检验、检验不合格保健用品出厂销售的；
（五）保健用品未附有说明书或者说明书未按规定注明有关事项的；
（六）保健用品说明书、产品或者包装、标签的标示图文超出省级保健用品行政主管部门核准的说明书内容或者未注明生产日期、有效期限的；
（七）产品或者包装上未标明生产批号、生产日期，限期使用的产品未标明安全使用期或者失效日期的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_96f5d98f296a_42 := inBand 1000000 3000000
theorem rule_96f5d98f296a_42 (fen : Nat) :
    check_96f5d98f296a_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_96f5d98f296a_42 999999, check_96f5d98f296a_42 1000000, check_96f5d98f296a_42 3000000, check_96f5d98f296a_42 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第四十三条　违反本条例规定，在本省生产省外批准注册的保健用品，未向省食品药品监督管理部门备案的，由县级以上食品药品监督管理部门责令改正，处二万元以上五万元以下罚款。
违反本条例规定，保健用品生产企业制定的企业标准未向省质量技术监督部门和省食品药品监督管理部门备案的，由省质量技术监督部门或者省食品药品监督管理部门给予警告，责令限期改正；逾期不改正的，处二千元以上五千元以下罚款；情节严重的，吊销保健用品生产批准证书。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_96f5d98f296a_43 := inBand 2000000 5000000
theorem rule_96f5d98f296a_43 (fen : Nat) :
    check_96f5d98f296a_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_96f5d98f296a_43 1999999, check_96f5d98f296a_43 2000000, check_96f5d98f296a_43 5000000, check_96f5d98f296a_43 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第四十四条　违反本条例规定，擅自使用保健用品标志的，由县级以上食品药品监督管理部门责令改正，没收生产的产品和违法所得，处三万元以上十万元以下罚款。
未按规定使用保健用品标志的，由县级以上食品药品监督管理部门责令限期改正，逾期不改的，处五千元以上三万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_96f5d98f296a_44 := inBand 3000000 10000000
theorem rule_96f5d98f296a_44 (fen : Nat) :
    check_96f5d98f296a_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_96f5d98f296a_44 2999999, check_96f5d98f296a_44 3000000, check_96f5d98f296a_44 10000000, check_96f5d98f296a_44 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第四十七条　违反本条例规定，保健用品生产企业未建立、保存生产、检验或者销售记录的，保健用品经营者未按规定索取保健用品生产批准证明文件、质量标准的复印件，或者未如实记录、保存保健用品购销查验台账的，由县级以上食品药品监督管理部门责令限期改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_96f5d98f296a_47 := inBand 500000 3000000
theorem rule_96f5d98f296a_47 (fen : Nat) :
    check_96f5d98f296a_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_96f5d98f296a_47 499999, check_96f5d98f296a_47 500000, check_96f5d98f296a_47 3000000, check_96f5d98f296a_47 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第四十九条　违反本条例规定，保健用品生产经营者以举办健康讲座、免费试用、体检、培训等方式欺骗或者误导消费者购买其保健用品的，由县级以上食品药品监督管理部门责令停止违法行为，没收违法所得，处五千元以上三万元以下罚款；情节严重的，吊销保健用品生产批准证书。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_96f5d98f296a_49 := inBand 500000 3000000
theorem rule_96f5d98f296a_49 (fen : Nat) :
    check_96f5d98f296a_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_96f5d98f296a_49 499999, check_96f5d98f296a_49 500000, check_96f5d98f296a_49 3000000, check_96f5d98f296a_49 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文
第六十三条　违反本条例第五十四条规定，超出资格证书规定范围从事体育健身指导服务，或者未取得社会体育指导员资格从事经营性体育健身指导服务的，由县级以上人民政府体育主管部门给予警告，责令停止违法行为，没收违法所得，可处以五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_754ec10b081f_63 := inBand 50000 300000
theorem rule_754ec10b081f_63 (fen : Nat) :
    check_754ec10b081f_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_754ec10b081f_63 49999, check_754ec10b081f_63 50000, check_754ec10b081f_63 300000, check_754ec10b081f_63 300001) =
    (false, true, true, false) := by decide

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文
第六十六条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_754ec10b081f_66 := reached 20210901
theorem rule_754ec10b081f_66 (d : Nat) (h : check_754ec10b081f_66 d) (later : Nat) (le : d ≤ later) :
    check_754ec10b081f_66 later := reached_later h le
example : ¬ check_754ec10b081f_66 20210831 ∧ check_754ec10b081f_66 20210901 := by
  unfold check_754ec10b081f_66 reached
  decide

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文
第五十三条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_4856bd18d1e6_53 := reached 20190701
theorem rule_4856bd18d1e6_53 (d : Nat) (h : check_4856bd18d1e6_53 d) (later : Nat) (le : d ≤ later) :
    check_4856bd18d1e6_53 later := reached_later h le
example : ¬ check_4856bd18d1e6_53 20190630 ∧ check_4856bd18d1e6_53 20190701 := by
  unfold check_4856bd18d1e6_53 reached
  decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文
第十四条　公路、公路用地范围内禁止下列行为：
（一）打场晒粮、种植作物、积肥堆土、放养牲畜；
（二）摆摊设点、堆放物品，修车洗车，排放污水、倾倒废弃物，设置电杆、变压器等设施；
（三）堵塞、损坏、利用公路排水设施；
（四）采石采矿、挖砂取土、挖沟引水、爆破、烧窑；
（五）破坏、损坏、涂改和擅自移动公路标志、标线、标桩、护栏和其他公路附属设施；
（六）运输车辆载物拖地行驶或者泄漏、抛撒物品损坏、污染公路及其附属设施；
（七）在桥梁、隧道、涵洞内铺设输送易燃、易爆和有害气体、液体的管道；
（八）将公路作为检验机动车制动性能的试车场地和驾驶培训、考试场地；
（九）其他影响公路畅通和损坏公路的行为。
禁止行为 · 「公路、公路用地范围内禁止下列行为：」
-/
def check_ac112346eb59_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_ac112346eb59_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_ac112346eb59_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_ac112346eb59_14, and_assoc]
example : (check_ac112346eb59_14 false false false false false false false false false, check_ac112346eb59_14 false false false false false false false false true, check_ac112346eb59_14 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文
第二十六条　经检测属于超限运输的车辆，承运人应当卸去超限部分的物品；属于不可解体的物资、设备的，按规定补办超限运输手续。
固定超限超载检测站、卸货场应当对卸载货物妥善保管，并将货物保管有关事项书面告知承运人。砂石、煤炭、水泥等易产生扬尘的货物应当密闭，不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
承运人应当在七日内对卸载货物进行处置；逾期不处置的，依照国家有关规定处理。
日数余量 · 「七日内」
-/
def check_ac112346eb59_26 := remaining .day 7
theorem rule_ac112346eb59_26 (used : Nat) :
    (∃ r : Int, check_ac112346eb59_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ac112346eb59_26 .day 6, check_ac112346eb59_26 .day 7, check_ac112346eb59_26 .day 8, check_ac112346eb59_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文
第五十一条　养老服务从业人员不得有下列行为：
（一）恐吓、谩骂、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人的隐私；
（四）其他违反法律、法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务从业人员不得有下列行为：」
-/
def check_a2b3d4085241_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a2b3d4085241_51 (x1 x2 x3 x4 : Bool) :
    check_a2b3d4085241_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a2b3d4085241_51, and_assoc]
example : (check_a2b3d4085241_51 false false false false, check_a2b3d4085241_51 false false false true, check_a2b3d4085241_51 true false false false) =
    (false, true, true) := by decide

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文
第八十条　养老机构有下列行为之一的，由县级以上民政部门责令改正，给予警告；情节严重的，处三千元以上三万元以下罚款：
（一）未按照规定开展入院评估的；
（二）未与老年人或者其代理人签订服务合同，或者未按照合同约定提供服务的；
（三）未按照有关强制性国家标准提供服务的；
（四）利用养老机构的设施开展与养老服务无关活动的；
（五）未按照本条例规定预防和处置突发事件的；
（六）歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益行为的；
（七）向负责监督检查的相关部门隐瞒有关情况、提供虚假材料或者拒绝提供真实材料的；
（八）法律、法规规定的其他违法行为。
前款规定的行为，侵害老年人合法权益的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_a2b3d4085241_80 := inBand 300000 3000000
theorem rule_a2b3d4085241_80 (fen : Nat) :
    check_a2b3d4085241_80 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_a2b3d4085241_80 299999, check_a2b3d4085241_80 300000, check_a2b3d4085241_80 3000000, check_a2b3d4085241_80 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文
第八十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_a2b3d4085241_83 := reached 20230101
theorem rule_a2b3d4085241_83 (d : Nat) (h : check_a2b3d4085241_83 d) (later : Nat) (le : d ≤ later) :
    check_a2b3d4085241_83 later := reached_later h le
example : ¬ check_a2b3d4085241_83 20221231 ∧ check_a2b3d4085241_83 20230101 := by
  unfold check_a2b3d4085241_83 reached
  decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第十五条　中标人应当自领取中标确认书之日起三十日内，持中标确认书和经营权有偿使用费缴费证明等有关材料，到组织招投标活动的市、县（区）出租汽车行业管理机构领取出租汽车经营许可证件。
出租汽车经营者应当在出租汽车经营许可证件核准的经营期限和营运区域内营运。
未取得出租汽车经营许可证件和车辆营运证件的单位和个人，不得从事出租汽车经营活动。
日数余量 · 「自领取中标确认书之日起三十日内」
-/
def check_10a1aa0ae19d_15 := remaining .day 30
theorem rule_10a1aa0ae19d_15 (used : Nat) :
    (∃ r : Int, check_10a1aa0ae19d_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_10a1aa0ae19d_15 .day 29, check_10a1aa0ae19d_15 .day 30, check_10a1aa0ae19d_15 .day 31, check_10a1aa0ae19d_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第十七条　出租汽车客运经营权，可以依法转让和继承。实际经营时间未满三年的，不得转让；遇有特殊情况确需转让的，应当经出租汽车行业管理机构批准。
转让出租汽车客运经营权的，受让人应当符合本条例第二十一条、第二十二条规定的条件，并签订转让合同，自转让合同签订之日起十五日内到出租汽车行业管理机构办理经营权变更登记。
继承出租汽车客运经营权的，继承人应当持有关证明到出租汽车行业管理机构办理经营权变更登记。
日数余量 · 「自转让合同签订之日起十五日内」
-/
def check_10a1aa0ae19d_17 := remaining .day 15
theorem rule_10a1aa0ae19d_17 (used : Nat) :
    (∃ r : Int, check_10a1aa0ae19d_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_10a1aa0ae19d_17 .day 14, check_10a1aa0ae19d_17 .day 15, check_10a1aa0ae19d_17 .day 16, check_10a1aa0ae19d_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第三十条　出租汽车驾驶员应当具备下列条件：
（一）有合法有效的身份证明；
（二）身体健康，年龄不超过六十周岁；
（三）有相应的机动车驾驶证，并有两年以上驾龄，无重大以上交通责任事故记录；
（四）经职业培训合格，取得出租汽车驾驶员从业资格证件；
（五）法律、法规规定的其他条件。
出租汽车行业管理机构对取得出租汽车驾驶员从业资格证件的人员，应当在五日内向同级公安机关提供相关资料进行登记备案。
日数余量 · 「五日内」
-/
def check_10a1aa0ae19d_30 := remaining .day 5
theorem rule_10a1aa0ae19d_30 (used : Nat) :
    (∃ r : Int, check_10a1aa0ae19d_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_10a1aa0ae19d_30 .day 4, check_10a1aa0ae19d_30 .day 5, check_10a1aa0ae19d_30 .day 6, check_10a1aa0ae19d_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第三十一条　出租汽车经营者变更工商登记项目或者停业、歇业的，自变更或者停业、歇业之日起十日内，持工商行政管理、税务部门的证明文件，到当地出租汽车行业管理机构备案。停业、歇业的，应当交回出租汽车经营许可证件和车辆营运证件。
日数余量 · 「自变更或者停业、歇业之日起十日内」
-/
def check_10a1aa0ae19d_31 := remaining .day 10
theorem rule_10a1aa0ae19d_31 (used : Nat) :
    (∃ r : Int, check_10a1aa0ae19d_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_10a1aa0ae19d_31 .day 9, check_10a1aa0ae19d_31 .day 10, check_10a1aa0ae19d_31 .day 11, check_10a1aa0ae19d_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第三十四条　禁止出租汽车驾驶员营运时有下列行为：
（一）待租时拒载；
（二）营运途中甩客；
（三）未经乘客同意招徕其他乘客同乘；
（四）无故绕行；
（五）计价器故障、失准时继续营运；
（六）将出租汽车交给无从业资格证件的人员驾驶；
（七）不出具出租汽车专用发票；
（八）刁难、欺骗、勒索乘客的其他行为。
禁止行为 · 「禁止出租汽车驾驶员营运时有下列行为：」
-/
def check_10a1aa0ae19d_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_10a1aa0ae19d_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_10a1aa0ae19d_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_10a1aa0ae19d_34, and_assoc]
example : (check_10a1aa0ae19d_34 false false false false false false false false, check_10a1aa0ae19d_34 false false false false false false false true, check_10a1aa0ae19d_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第三十七条　有下列情形之一的，乘客有权拒绝支付租车费用：
（一）计价器未经检定合格或者发生故障、失准时继续营运的；
（二）驾驶员不向乘客出具出租汽车专用发票的；
（三）驾驶员无故绕行的；
（四）驾驶员因违章接受处理不能将乘客送达目的地的；
（五）出租汽车在起步里程内发生故障或者交通事故，无法继续提供运送服务的。
任一情形 · 「有下列情形之一的，乘客有权拒绝支付租车费用：」
-/
def check_10a1aa0ae19d_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_10a1aa0ae19d_37 (x1 x2 x3 x4 x5 : Bool) :
    check_10a1aa0ae19d_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_10a1aa0ae19d_37, and_assoc]
example : (check_10a1aa0ae19d_37 false false false false false, check_10a1aa0ae19d_37 false false false false true, check_10a1aa0ae19d_37 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第五十一条　违反本条例规定，未依法取得出租汽车经营许可证件和车辆营运证件从事出租汽车营运的，出租汽车行业管理机构可以暂扣车辆，没收违法所得，并处以一万元以上五万元以下罚款，向社会公布非法经营者及其车辆号牌。
出租汽车行业管理机构决定暂扣车辆的，应当向当事人出具暂扣凭证并妥善保管被扣车辆。当事人应当在十五日内到指定地点接受处理。当事人接受处理的，出租汽车行业管理机构应当立即归还车辆；因保管不善，造成被扣车辆丢失、损毁的，应当依法予以赔偿；超过九十日不接受处理的，可以申请人民法院依法拍卖被扣车辆，拍卖所得抵缴罚款；抵缴罚款后有剩余的，应当退还当事人。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_10a1aa0ae19d_51 := inBand 1000000 5000000
theorem rule_10a1aa0ae19d_51 (fen : Nat) :
    check_10a1aa0ae19d_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_10a1aa0ae19d_51 999999, check_10a1aa0ae19d_51 1000000, check_10a1aa0ae19d_51 5000000, check_10a1aa0ae19d_51 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第五十二条　违反本条例规定，有下列行为之一的，由出租汽车行业管理机构责令改正，处以二十元以上二百元以下罚款：
（一）未随车携带车辆营运证件和驾驶员从业资格证件的；
（二）未按规定设置出租汽车服务监督卡的；
（三）车容车貌达不到规定要求的；
（四）不按要求向出租汽车管理机构报送统计报表的；
（五）出租汽车经营者聘用、更换驾驶员未按规定备案的；
（六）转让、继承出租汽车经营权后，未按规定办理变更登记手续的；
（七）停业、歇业未按规定备案的。
任一情形 · 「违反本条例规定，有下列行为之一的，由出租汽车行业管理机构责令改正，处以二十元以上二百元以下罚款：」
-/
def check_10a1aa0ae19d_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_10a1aa0ae19d_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_10a1aa0ae19d_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_10a1aa0ae19d_52, and_assoc]
example : (check_10a1aa0ae19d_52 false false false false false false false, check_10a1aa0ae19d_52 false false false false false false true, check_10a1aa0ae19d_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第五十三条　违反本条例第三十四条规定的，由出租汽车行业管理机构处以三百元以上一千元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_10a1aa0ae19d_53 := inBand 30000 100000
theorem rule_10a1aa0ae19d_53 (fen : Nat) :
    check_10a1aa0ae19d_53 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_10a1aa0ae19d_53 29999, check_10a1aa0ae19d_53 30000, check_10a1aa0ae19d_53 100000, check_10a1aa0ae19d_53 100001) =
    (false, true, true, false) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第五十四条　违反本条例规定，在车辆营运证件划定的营运范围以外驻地营运的，当地出租汽车行业管理机构可以暂扣车辆营运证件，没收违法所得，并处以一千元以上一万元以下罚款。情节严重的，由核发出租汽车经营许可证件的出租汽车行业管理机构吊销出租汽车经营许可证件和车辆营运证件。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_10a1aa0ae19d_54 := inBand 100000 1000000
theorem rule_10a1aa0ae19d_54 (fen : Nat) :
    check_10a1aa0ae19d_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_10a1aa0ae19d_54 99999, check_10a1aa0ae19d_54 100000, check_10a1aa0ae19d_54 1000000, check_10a1aa0ae19d_54 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第五十五条　擅自关闭或者改变出租汽车站场用途的，由交通运输行政主管部门责令限期改正；逾期未改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_10a1aa0ae19d_55 := inBand 500000 2000000
theorem rule_10a1aa0ae19d_55 (fen : Nat) :
    check_10a1aa0ae19d_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_10a1aa0ae19d_55 499999, check_10a1aa0ae19d_55 500000, check_10a1aa0ae19d_55 2000000, check_10a1aa0ae19d_55 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文
第二十七条　劳动保障行政部门对投诉举报或者劳动监察中发现的违反劳动保障法律、法规行为，应当在七日内决定是否立案，并告知投诉人或者举报人。
对不属于劳动保障行政部门职权范围内的投诉和举报，应当告知当事人向有关机关反映。
日数余量 · 「七日内」
-/
def check_f5b1dab6d0c9_27 := remaining .day 7
theorem rule_f5b1dab6d0c9_27 (used : Nat) :
    (∃ r : Int, check_f5b1dab6d0c9_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f5b1dab6d0c9_27 .day 6, check_f5b1dab6d0c9_27 .day 7, check_f5b1dab6d0c9_27 .day 8, check_f5b1dab6d0c9_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文
第二十九条　劳动保障行政部门应当按照下列程序办理劳动监察案件：
（一）填写立案登记表，由劳动保障行政部门负责人批准，予以立案；
（二）依照法律、法规的规定，全面、客观、公正地调查，收集有关证据，并制作询问笔录、现场笔录；
（三）根据查证的违法事实和证据，依据法律、法规规定，提出处理意见；
（四）告知当事人已查证的事实和拟做出行政处理决定或者行政处罚决定的内容，并告知当事人有权进行陈述和申辩；
（五）听取当事人陈述和申辩，对当事人新提出的事实、证据进行复核；
（六）依法制作行政处理决定书或者行政处罚决定书，报劳动保障行政部门负责人批准；
（七）行政处理决定书或者行政处罚决定书应当在宣告后当场交付当事人，当事人不在场的，应当在七日内依照民事诉讼法的有关规定送达当事人。
依据法律、法规规定在做出行政处罚决定前当事人要求听证的，按照《中华人民共和国行政处罚法》的有关规定办理。
日数余量 · 「七日内」
-/
def check_f5b1dab6d0c9_29 := remaining .day 7
theorem rule_f5b1dab6d0c9_29 (used : Nat) :
    (∃ r : Int, check_f5b1dab6d0c9_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f5b1dab6d0c9_29 .day 6, check_f5b1dab6d0c9_29 .day 7, check_f5b1dab6d0c9_29 .day 8, check_f5b1dab6d0c9_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文
第三十五条　用人单位有下列行为之一的，由劳动保障行政部门责令限期改正；情节严重的，可以处二千元以上二万元以下的罚款，对直接负责的主管人员和其他直接责任人员可以处二百元以上二千元以下的罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚；构成犯罪的，移送司法机关依法追究刑事责任：
（一）无理阻挠劳动监察员依法行使劳动监察职权的；
（二）隐瞒事实真相，出具伪证或者隐匿、毁灭证据的；
（三）拒绝提供有关情况、材料的；
（四）拒绝执行劳动保障行政部门下达的询问通知书或者限期改正指令书的；
（五）打击报复举报人的。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_f5b1dab6d0c9_35 := inBand 200000 2000000
theorem rule_f5b1dab6d0c9_35 (fen : Nat) :
    check_f5b1dab6d0c9_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f5b1dab6d0c9_35 199999, check_f5b1dab6d0c9_35 200000, check_f5b1dab6d0c9_35 2000000, check_f5b1dab6d0c9_35 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文
第八条　医疗机构及其医务人员在医疗纠纷处理中，不得有下列行为：
（一）伪造、篡改或者违法销毁病历资料；
（二）隐匿或者拒绝为患者提供查阅、复制病历资料；
（三）提供虚假证明材料；
（四）隐瞒、谎报、缓报重大医疗纠纷；
（五）遗失或者未按规定封存、保管、启封病历资料和现场实物；
（六）其他侵害患者合法权益的行为。
禁止行为 · 「医疗机构及其医务人员在医疗纠纷处理中，不得有下列行为：」
-/
def check_de60116f8dbe_8 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_de60116f8dbe_8 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_de60116f8dbe_8 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_de60116f8dbe_8, and_assoc]
example : (check_de60116f8dbe_8 false false false false false false, check_de60116f8dbe_8 false false false false false true, check_de60116f8dbe_8 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文
第九条　患者及其近亲属应当遵守医疗机构诊疗制度和医疗秩序，对诊疗活动有异议的，应当通过合法途径表达意见和诉求。任何单位和个人不得有下列行为：
（一）侮辱、威胁、恐吓、故意伤害医务人员或者限制医务人员人身自由，或者威胁其他人员人身安全的行为；
（二）在医疗机构内故意损毁公私财物；
（三）在医疗机构及其周边违规停放尸体、私设灵堂、摆放花圈、焚烧纸钱、悬挂横幅、散发传单、堵塞大门或者重要出入口；
（四）非法携带易燃、易爆危险物品或者管制器具进入医疗机构；
（五）冲击或者占据医疗机构办公、诊疗场所；
（六）组织、教唆他人实施扰乱医疗秩序的行为；
（七）其他危害医务人员人身安全、扰乱医疗秩序的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_de60116f8dbe_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_de60116f8dbe_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_de60116f8dbe_9 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_de60116f8dbe_9, and_assoc]
example : (check_de60116f8dbe_9 false false false false false false false, check_de60116f8dbe_9 false false false false false false true, check_de60116f8dbe_9 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文
第二十八条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_de60116f8dbe_28 := reached 20260601
theorem rule_de60116f8dbe_28 (d : Nat) (h : check_de60116f8dbe_28 d) (later : Nat) (le : d ≤ later) :
    check_de60116f8dbe_28 later := reached_later h le
example : ¬ check_de60116f8dbe_28 20260531 ∧ check_de60116f8dbe_28 20260601 := by
  unfold check_de60116f8dbe_28 reached
  decide

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文
第三十八条　违反本条例第十三条第一款、第二十条规定，有下列行为之一的，由华山风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：
（一）在华山风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（二）在华山风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（三）在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物、构筑物的。
县级以上人民政府及其有关主管部门批准实施前款规定行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_c4b4f35d218b_38 := inBand 50000000 100000000
theorem rule_c4b4f35d218b_38 (fen : Nat) :
    check_c4b4f35d218b_38 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_c4b4f35d218b_38 49999999, check_c4b4f35d218b_38 50000000, check_c4b4f35d218b_38 100000000, check_c4b4f35d218b_38 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文
第三十九条　违反本条例第十八条规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源、地形地貌造成破坏的，由华山风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，由华山风景名胜区管理机构责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c4b4f35d218b_39 := inBand 2000000 10000000
theorem rule_c4b4f35d218b_39 (fen : Nat) :
    check_c4b4f35d218b_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c4b4f35d218b_39 1999999, check_c4b4f35d218b_39 2000000, check_c4b4f35d218b_39 10000000, check_c4b4f35d218b_39 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文
第四十一条　未经华山风景名胜区管理机构审核，在华山风景名胜区进行本条例第二十三条所列活动的，由华山风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c4b4f35d218b_41 := inBand 5000000 10000000
theorem rule_c4b4f35d218b_41 (fen : Nat) :
    check_c4b4f35d218b_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c4b4f35d218b_41 4999999, check_c4b4f35d218b_41 5000000, check_c4b4f35d218b_41 10000000, check_c4b4f35d218b_41 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第二十条　历史建筑确定公布后，所在地的市、县历史文化名城名镇名村保护主管部门会同有关部门应当按照规定时限组织编制保护方案，报本级人民政府批准后三十日内公布。
历史建筑保护方案应当明确历史建筑基本信息、保护范围、保护内容、重要管控措施、使用要求等内容。
日数余量 · 「三十日内」
-/
def check_d3e0ed22b841_20 := remaining .day 30
theorem rule_d3e0ed22b841_20 (used : Nat) :
    (∃ r : Int, check_d3e0ed22b841_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d3e0ed22b841_20 .day 29, check_d3e0ed22b841_20 .day 30, check_d3e0ed22b841_20 .day 31, check_d3e0ed22b841_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第六十二条　违反本条例规定，擅自设置、移动、涂改或者损毁历史文化街区、名镇、名村标志牌的，由市、县（区）历史文化名城名镇名村保护主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d3e0ed22b841_62 := inBand 1000000 5000000
theorem rule_d3e0ed22b841_62 (fen : Nat) :
    check_d3e0ed22b841_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d3e0ed22b841_62 999999, check_d3e0ed22b841_62 1000000, check_d3e0ed22b841_62 5000000, check_d3e0ed22b841_62 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第六十三条　违反本条例规定，拆卸、转让、损毁历史建筑的构件的，由市、县（区）历史文化名城名镇名村保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d3e0ed22b841_63 := inBand 5000000 10000000
theorem rule_d3e0ed22b841_63 (fen : Nat) :
    check_d3e0ed22b841_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d3e0ed22b841_63 4999999, check_d3e0ed22b841_63 5000000, check_d3e0ed22b841_63 10000000, check_d3e0ed22b841_63 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第六十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_d3e0ed22b841_67 := reached 20240101
theorem rule_d3e0ed22b841_67 (d : Nat) (h : check_d3e0ed22b841_67 d) (later : Nat) (le : d ≤ later) :
    check_d3e0ed22b841_67 later := reached_later h le
example : ¬ check_d3e0ed22b841_67 20231231 ∧ check_d3e0ed22b841_67 20240101 := by
  unfold check_d3e0ed22b841_67 reached
  decide

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文
第十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_87fbb739f86f_17 := reached 20250101
theorem rule_87fbb739f86f_17 (d : Nat) (h : check_87fbb739f86f_17 d) (later : Nat) (le : d ≤ later) :
    check_87fbb739f86f_17 later := reached_later h le
example : ¬ check_87fbb739f86f_17 20241231 ∧ check_87fbb739f86f_17 20250101 := by
  unfold check_87fbb739f86f_17 reached
  decide

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文
第四十六条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_b81869629ec6_46 := reached 20261101
theorem rule_b81869629ec6_46 (d : Nat) (h : check_b81869629ec6_46 d) (later : Nat) (le : d ≤ later) :
    check_b81869629ec6_46 later := reached_later h le
example : ¬ check_b81869629ec6_46 20261031 ∧ check_b81869629ec6_46 20261101 := by
  unfold check_b81869629ec6_46 reached
  decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第十条　申请登记设立司法鉴定机构应当具备下列条件：
（一）有自己的名称、住所和开展司法鉴定业务所必需的资金；
（二）有明确的司法鉴定业务范围；
（三）有业务范围内所必需的场所、仪器、设备；
（四）有业务范围内所必需的通过资质认定（包括计量认证）或者实验室认可的检测实验室；
（五）每项司法鉴定业务有三名以上司法鉴定人；
（六）法律、法规规定的其他条件。
全部条件 · 「申请登记设立司法鉴定机构应当具备下列条件：」
-/
def check_081fce7e2528_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_081fce7e2528_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_081fce7e2528_10 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_081fce7e2528_10, and_assoc]
example : (check_081fce7e2528_10 true true true true true true, check_081fce7e2528_10 true true true true true false, check_081fce7e2528_10 false true true true true true) =
    (true, false, false) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第十二条　申请从事司法鉴定业务的机构，应当向所在地设区的市司法行政部门申请并提交相关材料；申请从事司法鉴定业务的个人，应当通过拟执业的司法鉴定机构，向所在地设区的市司法行政部门申请并提交相关材料。
申请材料齐全、符合法定形式的，设区的市司法行政部门应当受理，并自受理之日起五个工作日内进行审查，将审查意见和全部申请材料报送至省司法行政部门。
省司法行政部门应当自收到申请材料之日起十五个工作日内完成审核，符合条件的，予以登记，颁发《司法鉴定许可证》或者《司法鉴定人执业证》；不符合条件的，作出不予登记的书面决定并说明理由。
对申请从事司法鉴定业务的法人或者其他组织，省司法行政部门应当组织专家对其执业场所、实验室和仪器设备等进行评审。对申请从事司法鉴定业务的个人，省司法行政部门应当组织专家开展司法鉴定法律法规知识、专业技术能力等考核评价。专家评审所需时间不计算在前款规定的审核期限内。
工作日数余量 · 「自受理之日起五个工作日内」
-/
def check_081fce7e2528_12 := remaining .workday 5
theorem rule_081fce7e2528_12 (used : Nat) :
    (∃ r : Int, check_081fce7e2528_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_081fce7e2528_12 .workday 4, check_081fce7e2528_12 .workday 5, check_081fce7e2528_12 .workday 6, check_081fce7e2528_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第十五条　司法鉴定机构有下列情形之一的，省司法行政部门应当注销登记并予以公告：
（一）申请终止司法鉴定业务活动的；
（二）自愿解散、停业或者被依法撤销登记的；
（三）《司法鉴定许可证》有效期满未申请延续的；
（四）登记事项发生变化，不符合设立条件的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，省司法行政部门应当注销登记并予以公告：」
-/
def check_081fce7e2528_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_081fce7e2528_15 (x1 x2 x3 x4 x5 : Bool) :
    check_081fce7e2528_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_081fce7e2528_15, and_assoc]
example : (check_081fce7e2528_15 false false false false false, check_081fce7e2528_15 false false false false true, check_081fce7e2528_15 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第十六条　司法鉴定人有下列情形之一的，省司法行政部门应当注销登记并予以公告：
（一）申请终止司法鉴定执业活动的；
（二）《司法鉴定人执业证》有效期满未申请延续的；
（三）所在司法鉴定机构被注销或者撤销，个人未通过其他司法鉴定机构申请执业的；
（四）个人相关专业资格被有关行政主管部门撤销的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，省司法行政部门应当注销登记并予以公告：」
-/
def check_081fce7e2528_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_081fce7e2528_16 (x1 x2 x3 x4 x5 : Bool) :
    check_081fce7e2528_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_081fce7e2528_16, and_assoc]
example : (check_081fce7e2528_16 false false false false false, check_081fce7e2528_16 false false false false true, check_081fce7e2528_16 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第二十六条　有下列情形之一的，司法鉴定机构不得受理鉴定委托：
（一）委托鉴定事项超出本机构司法鉴定业务范围的；
（二）发现鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定用途不合法或者违背公序良俗的；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术标准、操作规范的；
（五）鉴定要求超出本机构技术条件或者鉴定能力的；
（六）委托人就同一案件鉴定事项同时委托其他司法鉴定机构进行鉴定的；
（七）其他不符合法律、法规规定的情形。
任一情形 · 「有下列情形之一的，司法鉴定机构不得受理鉴定委托：」
-/
def check_081fce7e2528_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_081fce7e2528_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_081fce7e2528_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_081fce7e2528_26, and_assoc]
example : (check_081fce7e2528_26 false false false false false false false, check_081fce7e2528_26 false false false false false false true, check_081fce7e2528_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第三十三条　司法鉴定机构应当自受理司法鉴定委托之日起三十个工作日内完成委托事项，并出具司法鉴定意见书。
司法鉴定事项涉及复杂、疑难、特殊的技术问题或者鉴定过程需要较长时间的，经司法鉴定机构负责人批准，完成司法鉴定的时间可以延长，但延长时间不得超过三十个工作日。
司法鉴定机构与委托人对完成司法鉴定时限另有约定的，从其约定。
司法鉴定过程中补充或者重新提取鉴定材料所需的时间，不计入司法鉴定时限。
工作日数余量 · 「自受理司法鉴定委托之日起三十个工作日内」
-/
def check_081fce7e2528_33 := remaining .workday 30
theorem rule_081fce7e2528_33 (used : Nat) :
    (∃ r : Int, check_081fce7e2528_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_081fce7e2528_33 .workday 29, check_081fce7e2528_33 .workday 30, check_081fce7e2528_33 .workday 31, check_081fce7e2528_33 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第四十六条　司法鉴定机构有下列情形之一的，由设区的市司法行政部门给予警告，责令限期改正；逾期未改正的，处五千元以上二万元以下罚款：
（一）违反本条例第二十六条规定受理鉴定委托的；
（二）出借、出租、涂改、转让《司法鉴定许可证》的；
（三）违反管理规定擅自设立分支机构的；
（四）未依法办理变更登记的；
（五）组织未取得《司法鉴定人执业证》的人员进行司法鉴定的；
（六）无正当理由拒绝受理司法鉴定委托的；
（七）违反司法鉴定程序、技术标准、操作规范进行鉴定的；
（八）支付回扣、介绍费，进行虚假宣传等不正当行为的；
（九）拒绝接受司法行政部门监督检查或者提供虚假材料的；
（十）违反法律、法规规定的其他情形。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_081fce7e2528_46 := inBand 500000 2000000
theorem rule_081fce7e2528_46 (fen : Nat) :
    check_081fce7e2528_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_081fce7e2528_46 499999, check_081fce7e2528_46 500000, check_081fce7e2528_46 2000000, check_081fce7e2528_46 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第四十七条　司法鉴定人有下列情形之一的，由设区的市司法行政部门给予警告，责令限期改正；逾期未改正的，处五百元以上三千元以下罚款：
（一）出借、出租、涂改、转让《司法鉴定人执业证》的；
（二）同时在两个以上司法鉴定机构执业的；
（三）超出登记的执业范围进行司法鉴定的；
（四）私自接受司法鉴定委托的；
（五）私自收取鉴定费用的；
（六）违反司法鉴定程序、技术标准、操作规范进行鉴定的；
（七）违反回避、保密规定的；
（八）接受委托人、当事人、利害关系人的财物，违反规定会见诉讼当事人及其委托的人等的；
（九）违反法律、法规规定的其他情形。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_081fce7e2528_47 := inBand 50000 300000
theorem rule_081fce7e2528_47 (fen : Nat) :
    check_081fce7e2528_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_081fce7e2528_47 49999, check_081fce7e2528_47 50000, check_081fce7e2528_47 300000, check_081fce7e2528_47 300001) =
    (false, true, true, false) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第五十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_081fce7e2528_54 := reached 20250901
theorem rule_081fce7e2528_54 (d : Nat) (h : check_081fce7e2528_54 d) (later : Nat) (le : d ≤ later) :
    check_081fce7e2528_54 later := reached_later h le
example : ¬ check_081fce7e2528_54 20250831 ∧ check_081fce7e2528_54 20250901 := by
  unfold check_081fce7e2528_54 reached
  decide

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文
第十条　报送备案的规范性文件，由人大常委会办公厅（室）负责接收、登记、分送、存档。
人大常委会办公厅（室）自收到备案的规范性文件及有关材料后，应当按照第九条规定进行形式审查。不符合规定的，采取退回、要求补充或者更正后重新报送等方式及时处理；符合规定的，予以登记，并在两个工作日内按照职责分工，分送法制工作委员会和有关委员会（以下统称备案审查机构）进行审查。
人大常委会办公厅（室）应当对规范性文件制定机关的报送工作进行督促检查，并对瞒报、迟报、漏报等情况予以通报。
工作日数余量 · 「两个工作日内」
-/
def check_94ecc577ad9b_10 := remaining .workday 2
theorem rule_94ecc577ad9b_10 (used : Nat) :
    (∃ r : Int, check_94ecc577ad9b_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_94ecc577ad9b_10 .workday 1, check_94ecc577ad9b_10 .workday 2, check_94ecc577ad9b_10 .workday 3, check_94ecc577ad9b_10 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文
第三十六条　禁止下列处置危险废物的行为：
（一）露天焚烧危险废物的；
（二）将危险废物混入一般工业固体废物或者生活垃圾处置的；
（三）超过国家危险废物填埋污染控制标准，以填埋方式直接处置危险废物的；
（四）利用渗井、渗坑或者裂隙填埋处置危险废物的；
（五）其他不符合生态环境保护要求的方式处置危险废物的。
禁止行为 · 「禁止下列处置危险废物的行为：」
-/
def check_6f3bf14badb0_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6f3bf14badb0_36 (x1 x2 x3 x4 x5 : Bool) :
    check_6f3bf14badb0_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6f3bf14badb0_36, and_assoc]
example : (check_6f3bf14badb0_36 false false false false false, check_6f3bf14badb0_36 false false false false true, check_6f3bf14badb0_36 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文
第五十七条　违反本条例第十七条规定，将固体废物交由不具备主体资格和技术能力的单位处理，由县级以上生态环境主管部门责令改正，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；造成生态环境污染的，由产生固体废物的单位和第三方共同承担连带责任。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_6f3bf14badb0_57 := inBand 10000000 100000000
theorem rule_6f3bf14badb0_57 (fen : Nat) :
    check_6f3bf14badb0_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6f3bf14badb0_57 9999999, check_6f3bf14badb0_57 10000000, check_6f3bf14badb0_57 100000000, check_6f3bf14badb0_57 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文
第五十八条　违反本条例第三十一条第二款、第四十五条第二款规定，未建立危险废物台账并如实记录的，由县级以上生态环境主管部门责令改正，没收违法所得，并处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_6f3bf14badb0_58 := inBand 5000000 20000000
theorem rule_6f3bf14badb0_58 (fen : Nat) :
    check_6f3bf14badb0_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6f3bf14badb0_58 4999999, check_6f3bf14badb0_58 5000000, check_6f3bf14badb0_58 20000000, check_6f3bf14badb0_58 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文
第五十九条　违反本条例第三十五条第一款、第三十六条规定，未填写、运行危险废物转移联单或者未按规定处置危险废物的，由县级以上生态环境主管部门责令改正，没收违法所得，并处五万元以上二十万元以下的罚款；拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_6f3bf14badb0_59 := inBand 5000000 20000000
theorem rule_6f3bf14badb0_59 (fen : Nat) :
    check_6f3bf14badb0_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6f3bf14badb0_59 4999999, check_6f3bf14badb0_59 5000000, check_6f3bf14badb0_59 20000000, check_6f3bf14badb0_59 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文
第六十条　违反本条例第四十五条第三款规定，未取得相应许可资质擅自从事报废机动车拆解的，由县级以上商务主管部门会同有关部门没收非法回收拆解的报废机动车、报废机动车主要部件和其他零部件，没收违法所得；违法所得在五万元以上的，并处违法所得二倍以上五倍以下的罚款；违法所得不足五万元或者没有违法所得的，并处五万元以上十万元以下的罚款。
违反本条例第四十五条第三款规定，未取得相应许可资质擅自从事废弃电器电子产品拆解的，由县级以上生态环境主管部门责令停业、关闭，没收违法所得，并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6f3bf14badb0_60 := inBand 5000000 10000000
theorem rule_6f3bf14badb0_60 (fen : Nat) :
    check_6f3bf14badb0_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6f3bf14badb0_60 4999999, check_6f3bf14badb0_60 5000000, check_6f3bf14badb0_60 10000000, check_6f3bf14badb0_60 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文
第十九条　审计人员取得的建设管理、工程决（结）算、财政财务收支等审计事项的审计证据材料，应当由提供证据的有关人员、单位签名或者盖章。
有关人员、单位收到审计机关送达的相关审计证据后，应当在十个工作日内签名或者盖章或者以书面形式提出异议；涉及代建、施工、监理等相关单位的审计证据，由项目法人或者建设单位代为征求意见。
审计证据逾期不能取得签名或者盖章不影响事实存在的，该审计证据仍然有效，审计机关可以依法作出审计结论，但审计人员应当注明原因。
工作日数余量 · 「十个工作日内」
-/
def check_17f1625481ff_19 := remaining .workday 10
theorem rule_17f1625481ff_19 (used : Nat) :
    (∃ r : Int, check_17f1625481ff_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_17f1625481ff_19 .workday 9, check_17f1625481ff_19 .workday 10, check_17f1625481ff_19 .workday 11, check_17f1625481ff_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文
第二十五条　国家建设项目审批部门、主管部门、项目法人或者建设单位等有下列行为之一的，审计机关可以提请本级人民政府进行督办：
（一）未按规定将本年度国家建设项目的批复文件和投资计划抄送同级审计机关的；
（二）未按规定提交本年度已经开工，以及下一年度具备竣工决算审计条件的国家建设项目的；
（三）未根据审计报告和审计决定进行整改的；
（四）其他需要进行督办的事项。
任一情形 · 「国家建设项目审批部门、主管部门、项目法人或者建设单位等有下列行为之一的，审计机关可以提请本级人民政府进行督办：」
-/
def check_17f1625481ff_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_17f1625481ff_25 (x1 x2 x3 x4 : Bool) :
    check_17f1625481ff_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_17f1625481ff_25, and_assoc]
example : (check_17f1625481ff_25 false false false false, check_17f1625481ff_25 false false false true, check_17f1625481ff_25 true false false false) =
    (false, true, true) := by decide

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文
第十二条　拍卖出让土地使用权程序：
（一）出让方发布土地使用权拍卖公告；
（二）竞买者在公开拍卖日五日之前，持身份证件，授权委托书和其他法定文件到指定地点报名登记并交付保证金，领取竞买牌号；
（三）出让方按公告规定的时间、地点，组织公开拍卖，以应价高者为取得该宗土地使用权的受让方，并现场签订出让合同，交付不低于出让金总额百分之五的定金；
（四）受让方从土地使用权出让合同签订之日起六十日内，交付全部出让金，办理土地使用权登记手续，领取《国有土地使用证》。
受让方在签订拍卖出让合同时，不能当即交付定金的，视为违约，保证金不予退还，并应赔偿拍卖活动支出的全部费用和该宗土地三个月以内再行拍卖所得出让金低于前次拍卖的差额部分。
竞买者最高应价低于拍卖底价的，拍卖主持人有权中止拍卖。
日数余量 · 「六十日内」
-/
def check_550fe6edd2e0_12 := remaining .day 60
theorem rule_550fe6edd2e0_12 (used : Nat) :
    (∃ r : Int, check_550fe6edd2e0_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_550fe6edd2e0_12 .day 59, check_550fe6edd2e0_12 .day 60, check_550fe6edd2e0_12 .day 61, check_550fe6edd2e0_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文
第十四条　协议出让土地使用权程序：
（一）用地人持申请用地报告和建设项目批准文件、建设用地规划许可证以及资信证明，向出让方提出申请；
（二）出让方在接到申请之日起十五日内就协商事项书面通知申请人，并提供拟出让地块的有关资料；
（三）经协商达成协议，出让方与受让方签订土地使用权出让合同，受让方交付不低于出让金总额百分之五的定金，六十日内按合同约定支付全部出让金，办理土地使用权登记手续，领取《国有土地使用证》。
日数余量 · 「十五日内」
-/
def check_550fe6edd2e0_14 := remaining .day 15
theorem rule_550fe6edd2e0_14 (used : Nat) :
    (∃ r : Int, check_550fe6edd2e0_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_550fe6edd2e0_14 .day 14, check_550fe6edd2e0_14 .day 15, check_550fe6edd2e0_14 .day 16, check_550fe6edd2e0_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文
第二十六条　抵押人到期未能清偿债务或者在抵押期间宣告解散、破产的，抵押权人有权依照国家法律、法规的规定和抵押合同的约定处分抵押财产，并依照规定办理过户登记。
抵押权因债务清偿或其他原因而灭失的，抵押双方从抵押权终止之日起二十日内到原登记机关办理注销抵押登记。
日数余量 · 「二十日内」
-/
def check_550fe6edd2e0_26 := remaining .day 20
theorem rule_550fe6edd2e0_26 (used : Nat) :
    (∃ r : Int, check_550fe6edd2e0_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_550fe6edd2e0_26 .day 19, check_550fe6edd2e0_26 .day 20, check_550fe6edd2e0_26 .day 21, check_550fe6edd2e0_26 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文
第四十六条　县级以上水行政主管部门应当建立地下水取水工程登记管理制度，对地下水取水工程的数量、位置、设备运行和管理使用等情况登记造册，实行信息动态管理。
报废的矿井、钻井、地下水取水工程，或者未建成、已完成勘探任务、依法应当停止取水的地下水取水工程，应当由工程所有权人或者管理单位在停止取水、施工或者勘探任务结束之日起十五个工作日内按照有关标准规范实施封井或者回填，并将封井或者回填情况告知县级以上水行政主管部门；无法确定所有权人或者管理单位的，由县级以上人民政府或者其授权的部门负责组织实施封井或者回填。
工作日数余量 · 「十五个工作日内」
-/
def check_5cbe3c1717c0_46 := remaining .workday 15
theorem rule_5cbe3c1717c0_46 (used : Nat) :
    (∃ r : Int, check_5cbe3c1717c0_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_5cbe3c1717c0_46 .workday 14, check_5cbe3c1717c0_46 .workday 15, check_5cbe3c1717c0_46 .workday 16, check_5cbe3c1717c0_46 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文
第五十二条　违反本条例第二十三条规定，地下水取水工程未安装计量设施的，由县级以上水行政主管部门责令限期安装，并按照日最大取水能力计算的取水量计征相关费用，处十万元以上五十万元以下罚款；情节严重的，吊销取水许可证。
计量设施不合格或者运行不正常的，由县级以上水行政主管部门责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量计征相关费用，处十万元以上五十万元以下罚款；情节严重的，吊销取水许可证。
在黄河流域未按规定安装在线计量设施的，由县级以上水行政主管部门责令限期安装，并按照日最大取水能力计算的取水量计征相关费用，处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款，吊销取水许可证；在线计量设施不合格或者运行不正常的，由县级以上水行政主管部门责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量计征相关费用，处五万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5cbe3c1717c0_52 := inBand 2000000 10000000
theorem rule_5cbe3c1717c0_52 (fen : Nat) :
    check_5cbe3c1717c0_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5cbe3c1717c0_52 1999999, check_5cbe3c1717c0_52 2000000, check_5cbe3c1717c0_52 10000000, check_5cbe3c1717c0_52 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文
第五十三条　违反本条例第二十七条第一款规定，矿产资源开采、地下工程建设疏干排水应当定期报送疏干排水量和地下水水位状况而未报送的，由县级以上水行政主管部门责令限期补报；逾期不补报的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5cbe3c1717c0_53 := inBand 2000000 10000000
theorem rule_5cbe3c1717c0_53 (fen : Nat) :
    check_5cbe3c1717c0_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5cbe3c1717c0_53 1999999, check_5cbe3c1717c0_53 2000000, check_5cbe3c1717c0_53 10000000, check_5cbe3c1717c0_53 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文
第五十五条　违反本条例第四十一条规定，侵占、毁坏或者擅自移动地下水监测设施设备和监测标志的，由县级以上水利、自然资源、生态环境主管部门责令停止违法行为，限期采取补救措施，处二万元以上二十万元以下罚款；逾期不采取补救措施的，由县级以上水利、自然资源、生态环境主管部门组织补救，所需费用由违法行为人承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_5cbe3c1717c0_55 := inBand 2000000 20000000
theorem rule_5cbe3c1717c0_55 (fen : Nat) :
    check_5cbe3c1717c0_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5cbe3c1717c0_55 1999999, check_5cbe3c1717c0_55 2000000, check_5cbe3c1717c0_55 20000000, check_5cbe3c1717c0_55 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第八十七条　省人民代表大会常务委员会制定和批准的地方性法规、省和设区的市人民政府的规章有下列情形之一的，由有关机关依照本条例第八十八条规定的权限予以改变或者撤销：
（一）超越权限的；
（二）违反宪法、法律、行政法规规定的；
（三）地方政府规章违反省地方性法规规定的；
（四）设区的市人民政府规章违反本市地方性法规规定或者违反省人民政府规章规定的；
（五）设区的市地方性法规与省人民政府规章对同一事项的规定不一致，经裁决应当改变或者撤销一方的规定的；
（六）地方政府规章的规定被认为不适当，应当予以改变或者撤销的；
（七）违背法定程序的。
任一情形 · 「省人民代表大会常务委员会制定和批准的地方性法规、省和设区的市人民政府的规章有下列情形之一的，由有关机关依照本条例第八十八条规定的权限予以改变或者撤销：」
-/
def check_83bf6fcfef56_87 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_83bf6fcfef56_87 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_83bf6fcfef56_87 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_83bf6fcfef56_87, and_assoc]
example : (check_83bf6fcfef56_87 false false false false false false false, check_83bf6fcfef56_87 false false false false false false true, check_83bf6fcfef56_87 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第八十九条　省和设区的市的人民代表大会及其常务委员会制定的地方性法规应当在公布后的三十日内，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
设区的市的人民代表大会常务委员会应当在地方性法规公布后的五日内，将公布地方性法规的公告、地方性法规文本和有关资料报省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_83bf6fcfef56_89 := remaining .day 30
theorem rule_83bf6fcfef56_89 (used : Nat) :
    (∃ r : Int, check_83bf6fcfef56_89 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_83bf6fcfef56_89 .day 29, check_83bf6fcfef56_89 .day 30, check_83bf6fcfef56_89 .day 31, check_83bf6fcfef56_89 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第三十二条　有下列情形之一的，地方金融监督管理部门应当实施现场检查：
（一）对地方金融组织的举报、投诉经核查需要进一步查处的；
（二）获得地方金融组织涉嫌违法违规的线索或者证据的；
（三）发现地方金融组织存在重大风险隐患的；
（四）上级金融监督管理部门或者本级人民政府部署检查的；
（五）其他依法需要实施现场检查的。
任一情形 · 「有下列情形之一的，地方金融监督管理部门应当实施现场检查：」
-/
def check_7c3dff007c0a_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7c3dff007c0a_32 (x1 x2 x3 x4 x5 : Bool) :
    check_7c3dff007c0a_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7c3dff007c0a_32, and_assoc]
example : (check_7c3dff007c0a_32 false false false false false, check_7c3dff007c0a_32 false false false false true, check_7c3dff007c0a_32 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第四十条　地方金融监督管理部门应当建立信息公示制度，以便于公众知晓的方式公布并及时更新地方金融组织名单及其相关许可、备案信息和其他涉及经营风险的重要信息。
地方金融组织有下列情形之一的，市场监督管理部门应当按照有关规定将其列入经营异常名录：
（一）未按照规定公示有关企业信息的；
（二）企业公示信息隐瞒真实情况、弄虚作假的；
（三）通过登记的住所或者经营场所无法联系的；
（四）法律、行政法规以及国家规定的其他情形。
任一情形 · 「地方金融组织有下列情形之一的，市场监督管理部门应当按照有关规定将其列入经营异常名录：」
-/
def check_7c3dff007c0a_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7c3dff007c0a_40 (x1 x2 x3 x4 : Bool) :
    check_7c3dff007c0a_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7c3dff007c0a_40, and_assoc]
example : (check_7c3dff007c0a_40 false false false false, check_7c3dff007c0a_40 false false false true, check_7c3dff007c0a_40 true false false false) =
    (false, true, true) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第五十条　违反本条例第八条第三款规定，地方金融组织未按照许可或者批准的区域和经营范围开展金融业务活动的，由地方金融监督管理部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上二十万元以下罚款；情节严重的，责令停业整顿，或者吊销相关经营证件。
违反本条例第八条第四款规定，擅自设立地方金融组织或者从事、变相从事相关地方金融组织业务活动的，由地方金融监督管理部门责令停止经营，没收违法所得，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得不足十万元的，处十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7c3dff007c0a_50 := inBand 5000000 20000000
theorem rule_7c3dff007c0a_50 (fen : Nat) :
    check_7c3dff007c0a_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7c3dff007c0a_50 4999999, check_7c3dff007c0a_50 5000000, check_7c3dff007c0a_50 20000000, check_7c3dff007c0a_50 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第五十一条　违反本条例第九条规定，地方金融组织发生变更事项未经批准或者备案的，由地方金融监督管理部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；情节严重的，责令停业整顿，或者吊销相关经营证件。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7c3dff007c0a_51 := inBand 5000000 20000000
theorem rule_7c3dff007c0a_51 (fen : Nat) :
    check_7c3dff007c0a_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7c3dff007c0a_51 4999999, check_7c3dff007c0a_51 5000000, check_7c3dff007c0a_51 20000000, check_7c3dff007c0a_51 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第五十二条　违反本条例第十条第一款规定，省外注册设立的地方金融组织未按规定报告业务开展情况的，由地方金融监督管理部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；情节严重的，责令停业整顿，或者吊销相关经营证件。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7c3dff007c0a_52 := inBand 5000000 20000000
theorem rule_7c3dff007c0a_52 (fen : Nat) :
    check_7c3dff007c0a_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7c3dff007c0a_52 4999999, check_7c3dff007c0a_52 5000000, check_7c3dff007c0a_52 20000000, check_7c3dff007c0a_52 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第五十三条　违反本条例第十二条规定，由地方金融监督管理部门责令限期改正，没收违法所得，处二十万元以上五十万元以下罚款；情节严重的，责令停业整顿，或者吊销相关经营证件。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_7c3dff007c0a_53 := inBand 20000000 50000000
theorem rule_7c3dff007c0a_53 (fen : Nat) :
    check_7c3dff007c0a_53 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_7c3dff007c0a_53 19999999, check_7c3dff007c0a_53 20000000, check_7c3dff007c0a_53 50000000, check_7c3dff007c0a_53 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第五十五条　违反本条例第三十九条规定，地方金融组织拒绝采取措施消除重大风险隐患的，由地方金融监督管理部门责令限期改正；逾期不改正的，处十万元以上五十万元以下罚款；情节严重的，责令停业整顿，或者吊销相关经营证件。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_7c3dff007c0a_55 := inBand 10000000 50000000
theorem rule_7c3dff007c0a_55 (fen : Nat) :
    check_7c3dff007c0a_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_7c3dff007c0a_55 9999999, check_7c3dff007c0a_55 10000000, check_7c3dff007c0a_55 50000000, check_7c3dff007c0a_55 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第五十六条　地方金融监督管理部门对地方金融组织作出行政处罚的，可以同时对负有责任的董事、监事、高级管理人员、实际控制人、法定代表人和其他直接责任人员给予警告，并处一万元以上十万元以下罚款；情节严重的，可以禁止其在一定期限内担任相关职务或者从事相关业务活动；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7c3dff007c0a_56 := inBand 1000000 10000000
theorem rule_7c3dff007c0a_56 (fen : Nat) :
    check_7c3dff007c0a_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7c3dff007c0a_56 999999, check_7c3dff007c0a_56 1000000, check_7c3dff007c0a_56 10000000, check_7c3dff007c0a_56 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第五十七条　违反本条例规定，地方金融组织拒绝、阻碍监督检查或者毁灭、转移相关材料的，由地方金融监督管理部门责令限期改正，处一万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7c3dff007c0a_57 := inBand 1000000 10000000
theorem rule_7c3dff007c0a_57 (fen : Nat) :
    check_7c3dff007c0a_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7c3dff007c0a_57 999999, check_7c3dff007c0a_57 1000000, check_7c3dff007c0a_57 10000000, check_7c3dff007c0a_57 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第六十二条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_7c3dff007c0a_62 := reached 20220701
theorem rule_7c3dff007c0a_62 (d : Nat) (h : check_7c3dff007c0a_62 d) (later : Nat) (le : d ≤ later) :
    check_7c3dff007c0a_62 later := reached_later h le
example : ¬ check_7c3dff007c0a_62 20220630 ∧ check_7c3dff007c0a_62 20220701 := by
  unfold check_7c3dff007c0a_62 reached
  decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第三十四条　用水户未按合同约定交纳水费的，供水单位可以向欠费的用水户送达催款通知单，用水户收到催款通知单后30日内仍未交纳水费的，供水单位可以按照合同约定停止供水。被停止供水的用水户交清拖欠的水费后，供水单位应当在12小时内恢复供水。
供水单位对欠费用水户停止供水的，不得影响对其他正常交费用水户的供水。
日数余量 · 「30日内」
-/
def check_d676c5667999_34 := remaining .day 30
theorem rule_d676c5667999_34 (used : Nat) :
    (∃ r : Int, check_d676c5667999_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d676c5667999_34 .day 29, check_d676c5667999_34 .day 30, check_d676c5667999_34 .day 31, check_d676c5667999_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级以上供水行政主管部门责令改正，按照以下规定予以处罚；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任：
（一）将生产、使用有毒有害物质的设施与城镇公共供水管道或者乡村集中供水管道连接的，处五万元以上三十万元以下罚款；
（二）擅自将自建的供水设施与城镇公共供水管道或者乡村集中供水管道连接的，处五千元以上三万元以下罚款；
（三）危害城镇公共供水、乡村集中供水设施安全的，处二千元以上一万元以下罚款；
（四）擅自改装、迁移或者拆除城镇公共供水、乡村集中供水设施的，处二千元以上二万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_d676c5667999_42 := inBand 5000000 30000000
theorem rule_d676c5667999_42 (fen : Nat) :
    check_d676c5667999_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_d676c5667999_42 4999999, check_d676c5667999_42 5000000, check_d676c5667999_42 30000000, check_d676c5667999_42 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第四十三条　供水单位违反本条例规定，有下列行为之一的，由县级以上供水行政主管部门责令限期改正，可处五千元以上五万元以下罚款；造成损失的，赔偿损失：
（一）供水水质不符合国家规定标准的；
（二）在正常供水情况下，供水水压达不到国家规定标准的；
（三）擅自停止供水或者未履行停水通知义务的；
（四）供水设施发生故障，未及时组织抢修的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d676c5667999_43 := inBand 500000 5000000
theorem rule_d676c5667999_43 (fen : Nat) :
    check_d676c5667999_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d676c5667999_43 499999, check_d676c5667999_43 500000, check_d676c5667999_43 5000000, check_d676c5667999_43 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第四十四条　二次供水设施管理者未按规定对其供水设施清洗消毒，或者二次供水水质不符合国家标准的，由县级以上供水行政主管部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d676c5667999_44 := inBand 500000 2000000
theorem rule_d676c5667999_44 (fen : Nat) :
    check_d676c5667999_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d676c5667999_44 499999, check_d676c5667999_44 500000, check_d676c5667999_44 2000000, check_d676c5667999_44 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第四十五条　违反本条例规定，有下列行为之一的，由县级以上供水行政主管部门按照以下规定予以处罚；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任：
（一）用水户盗用公共供水的，责令改正，补交水费，对单位可处三千元以上二万元以下罚款，对个人可处二百元以上一千元以下罚款；
（二）擅自拆卸、启封、围压、堆占用于结算水表的，责令改正，可处五十元以上五百元以下罚款；
（三）擅自转供公共供水的，责令改正，拆除转供水设施；转供公共供水牟利的，没收其违法所得，并处三千元以上三万元以下罚款；
（四）擅自改变用水性质的，责令改正，补交水费，处二千元以上一万元以下罚款；
（五）在公共供水管道上直接装泵抽水的，责令改正，没收抽水装置，并处二百元以上一千元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_d676c5667999_45 := inBand 300000 2000000
theorem rule_d676c5667999_45 (fen : Nat) :
    check_d676c5667999_45 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_d676c5667999_45 299999, check_d676c5667999_45 300000, check_d676c5667999_45 2000000, check_d676c5667999_45 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第二十三条　区域性城镇体系规划、城乡一体化建设规划、城市总体规划、镇总体规划批准前，审批机关应当组织规划、环境保护、交通、土地利用等有关部门和专家进行审查。
县人民政府所在地的镇总体规划批准前，审批机关应当报省城乡规划主管部门进行技术审查。县人民政府所在地的镇总体规划在批准后三十日内，报省规划行政主管部门备案。
日数余量 · 「三十日内」
-/
def check_ec7ce2025d74_23 := remaining .day 30
theorem rule_ec7ce2025d74_23 (used : Nat) :
    (∃ r : Int, check_ec7ce2025d74_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ec7ce2025d74_23 .day 29, check_ec7ce2025d74_23 .day 30, check_ec7ce2025d74_23 .day 31, check_ec7ce2025d74_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第二十五条　城乡规划批准后，组织编制机关应当在三十日内向社会公布，并提供条件方便公众查询。但法律、行政法规规定不得公开的内容除外。
各级人民政府应当建立城乡规划展示场所，免费向公众开放。
日数余量 · 「三十日内」
-/
def check_ec7ce2025d74_25 := remaining .day 30
theorem rule_ec7ce2025d74_25 (used : Nat) :
    (∃ r : Int, check_ec7ce2025d74_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ec7ce2025d74_25 .day 29, check_ec7ce2025d74_25 .day 30, check_ec7ce2025d74_25 .day 31, check_ec7ce2025d74_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第四十三条　在城市、镇规划区内的建设工程，经设区的市、县（市）城乡规划主管部门现场验线后，方可开工；在乡、村庄规划区内的建设工程，经乡、镇人民政府现场验线后，方可开工。
设区的市、县（市）城乡规划主管部门应当在接到建设单位或者个人申请后三个工作日内进行现场验线。
工作日数余量 · 「三个工作日内」
-/
def check_ec7ce2025d74_43 := remaining .workday 3
theorem rule_ec7ce2025d74_43 (used : Nat) :
    (∃ r : Int, check_ec7ce2025d74_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ec7ce2025d74_43 .workday 2, check_ec7ce2025d74_43 .workday 3, check_ec7ce2025d74_43 .workday 4, check_ec7ce2025d74_43 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文
第三十五条　有下列情形之一的，不得设置户外广告设施：
（一）利用或者遮挡指路牌、交通信号灯、电子监控等交通安全设施、交通标志及其支架的；
（二）霓虹灯、LED等光源性广告设施与交通信号灯、电子监控设施距离过近，户外广告设施的形式与交通安全设施、交通标志相近，影响交通安全设施、交通标志正常使用的；
（三）影响道路交通安全的区域；
（四）破坏建筑物、构筑物结构安全，影响市政公共设施、无障碍设施使用的；
（五）影响消防安全设施使用，妨碍消防车通行以及影响逃生、灭火救援和消防登高扑救的；
（六）利用立交、高架道路桥梁、危房、违章建筑的；
（七）利用行道树、绿化带，侵占、损毁绿地，占用机动车道、人行道路面或者阻碍机动车、行人通行的；
（八）禁止设置户外广告的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_36bb073df22f_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_36bb073df22f_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_36bb073df22f_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_36bb073df22f_35, and_assoc]
example : (check_36bb073df22f_35 false false false false false false false false, check_36bb073df22f_35 false false false false false false false true, check_36bb073df22f_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文
第三十四条　城市旧城区改造，符合技术安全标准和相关条件的，地下管线工程应当采用地下管线综合管廊技术；尚不具备条件的，地下管线产权、管理单位应当将架空线路改造为地下管线，并在改造工程完工后三十日内拆除地上线路及其附属设施。
日数余量 · 「三十日内」
-/
def check_9243aba48f93_34 := remaining .day 30
theorem rule_9243aba48f93_34 (used : Nat) :
    (∃ r : Int, check_9243aba48f93_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9243aba48f93_34 .day 29, check_9243aba48f93_34 .day 30, check_9243aba48f93_34 .day 31, check_9243aba48f93_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文
第四十二条　地下管线安全保护范围内禁止下列行为：
（一）压占地下管线进行建设；
（二）损坏、占用、挪移地下管线及其附属设施；
（三）擅自移动、覆盖、涂改、拆除、损坏地下管线的安全警示标志；
（四）排放、倾倒腐蚀性液体、气体；
（五）堆放易燃、易爆、有腐蚀性的物质；
（六）擅自接驳地下管线；
（七）其他危及地下管线安全、妨碍地下管线正常使用的行为。
禁止行为 · 「地下管线安全保护范围内禁止下列行为：」
-/
def check_9243aba48f93_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9243aba48f93_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9243aba48f93_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9243aba48f93_42, and_assoc]
example : (check_9243aba48f93_42 false false false false false false false, check_9243aba48f93_42 false false false false false false true, check_9243aba48f93_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文
第五十七条　违反本条例第二十条第二款、第三款规定，地下管线建设单位未按规定报送年度城市地下管线建设计划或者未按城市道路地下管线工程建设年度计划的安排进行建设的，由住房城乡建设主管部门责令改正，可以处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_9243aba48f93_57 := inBand 1000000 10000000
theorem rule_9243aba48f93_57 (fen : Nat) :
    check_9243aba48f93_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9243aba48f93_57 999999, check_9243aba48f93_57 1000000, check_9243aba48f93_57 10000000, check_9243aba48f93_57 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文
第五十八条　违反本条例第三十一条规定，地下管线产权、管理单位擅自迁移、变更地下管线的，由城市规划主管部门责令限期改正，可以处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_9243aba48f93_58 := inBand 5000000 10000000
theorem rule_9243aba48f93_58 (fen : Nat) :
    check_9243aba48f93_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9243aba48f93_58 4999999, check_9243aba48f93_58 5000000, check_9243aba48f93_58 10000000, check_9243aba48f93_58 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文
第五十九条　地下管线产权、管理单位违反本条例第三十二条、第三十四条规定，未按规定拆除废弃管线、封填管道及其检查井，或者架空线路改为地下管线后三十日内未拆除地上线路及其附属设施的，由住房城乡建设主管部门责令限期改正，可以处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_9243aba48f93_59 := inBand 5000000 10000000
theorem rule_9243aba48f93_59 (fen : Nat) :
    check_9243aba48f93_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9243aba48f93_59 4999999, check_9243aba48f93_59 5000000, check_9243aba48f93_59 10000000, check_9243aba48f93_59 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第十八条　主要街道两侧和重点区域的临街建筑物、构筑物的屋顶、阳台外和窗外不得吊挂、晾晒或者堆放影响市容的物品，平台、阳台内堆放的物品不得超出护栏。违反规定的，责令限期改正；逾期未改正的，可以并处二十元以上五十元以下罚款。
临街建筑物的外墙安装的防护栏、空调外机、遮阳棚，应当统一规范并保持安全、整洁。防护栏不得超出外墙立面，空调外机下沿与地面距离不得小于两米，冷却水不得向街面排放。违反规定的，责令限期改正；逾期未改正的，可以并处五十元以上二百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_2e08932e9c88_18 := inBand 2000 5000
theorem rule_2e08932e9c88_18 (fen : Nat) :
    check_2e08932e9c88_18 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_2e08932e9c88_18 1999, check_2e08932e9c88_18 2000, check_2e08932e9c88_18 5000, check_2e08932e9c88_18 5001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第二十四条　城市道路及其他公共场所设置的交通、电信、邮政、电力、环境卫生等各类设施，应当保持整洁、完好，并与周围景观相协调，出现破旧、污损、丢失的，维护管理单位应当及时维修、更换、清洗或者补设。施工作业完成后，应当及时清理现场，不得存留废弃物。未清理现场的，责令限期改正，可以并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_2e08932e9c88_24 := inBand 20000 200000
theorem rule_2e08932e9c88_24 (fen : Nat) :
    check_2e08932e9c88_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_2e08932e9c88_24 19999, check_2e08932e9c88_24 20000, check_2e08932e9c88_24 200000, check_2e08932e9c88_24 200001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第二十六条　城市道路、立交桥、过街桥、人行地下通道以及其他公共场所禁止堆放物料、搭建建筑物、构筑物。因特殊需要，临时堆放物料、搭建建筑物、构筑物或者其他设施的，必须征得市容环境卫生行政主管部门同意后，按照有关规定办理审批手续。违反规定堆放物料的，责令停止违法行为，限期清理，可以并处一百元以上一千元以下罚款。违反规定搭建建筑物、构筑物或者其他设施的，依照《陕西省城乡规划条例》有关规定处罚。
城市道路、立交桥、过街桥、人行地下通道以及其他公共场所禁止摆摊设点。在不影响城市交通和市容环境卫生的情况下，市、县（区）人民政府可以确定特定路段、场地、时间准许设置临时零售点。违反规定摆摊设点的，责令停止违法行为；拒不改正的，可以暂扣其兜售的物品及其装盛器具，并处以二十元以上二百元以下罚款。实施暂扣的，应当出具暂扣清单，并通知违法行为人按照规定时间到指定地点接受处理；逾期不到指定地点接受处理造成损失的，由违法行为人承担。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_2e08932e9c88_26 := inBand 10000 100000
theorem rule_2e08932e9c88_26 (fen : Nat) :
    check_2e08932e9c88_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_2e08932e9c88_26 9999, check_2e08932e9c88_26 10000, check_2e08932e9c88_26 100000, check_2e08932e9c88_26 100001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第二十七条　临街的商业、饮食业、车辆清洗维修等行业的经营者，不得店外占道经营、作业或者展示商品。违反规定的，责令停止违法行为，并处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2e08932e9c88_27 := inBand 10000 50000
theorem rule_2e08932e9c88_27 (fen : Nat) :
    check_2e08932e9c88_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2e08932e9c88_27 9999, check_2e08932e9c88_27 10000, check_2e08932e9c88_27 50000, check_2e08932e9c88_27 50001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第三十条　户外广告设施应当统一规划，按照规划的要求和规定的期限设置。设置户外广告不符合规划要求或者到期后未拆除的，由户外广告设施行政主管部门责令限期改正，可以并处一千元以上三万元以下罚款。
户外广告及其设施应当保持安全、整洁、完好。户外广告设施空置超过六十日的，户外广告经营者应当按照户外广告设施行政主管部门指定的内容设置公益广告。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_2e08932e9c88_30 := inBand 100000 3000000
theorem rule_2e08932e9c88_30 (fen : Nat) :
    check_2e08932e9c88_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_2e08932e9c88_30 99999, check_2e08932e9c88_30 100000, check_2e08932e9c88_30 3000000, check_2e08932e9c88_30 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第三十二条　公共场所的阅报栏、信息栏、条幅、布幔、旗帜、充气装置、实物造型应当在规定的时间、地点设置，并保持整洁、美观，出现破旧、污损的，应当及时更换。违反规定的，责令限期改正；逾期未改正的，可以并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2e08932e9c88_32 := inBand 20000 50000
theorem rule_2e08932e9c88_32 (fen : Nat) :
    check_2e08932e9c88_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2e08932e9c88_32 19999, check_2e08932e9c88_32 20000, check_2e08932e9c88_32 50000, check_2e08932e9c88_32 50001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第三十三条　街道办事处或者镇人民政府可以在街巷、居住区等适当的地点设置公众信息栏，为发布信息者提供方便。
禁止在城市的建筑物、构筑物、公共设施、路面和树木等处刻画、涂写、喷涂等影响市容的行为。张贴、悬挂宣传品的，应当经市容环境卫生行政主管部门批准。违反规定的，责令行为人限期清除，并处以一百元以上五百元以下罚款。
违反前款规定刻画、涂写、喷涂、张贴的非法广告、信息，内容涉及伪造证件、印章、票据等违法行为的，由公安部门依法查处。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2e08932e9c88_33 := inBand 10000 50000
theorem rule_2e08932e9c88_33 (fen : Nat) :
    check_2e08932e9c88_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2e08932e9c88_33 9999, check_2e08932e9c88_33 10000, check_2e08932e9c88_33 50000, check_2e08932e9c88_33 50001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第三十四条　依照国家有关规定和城市市容环境卫生专业规划配套建设的环境卫生设施，应当与主体工程同时设计、同时施工、同时验收、同时交付使用，所需费用纳入建设工程概算。
建设工程未按规定配套设计环境卫生设施的，不得颁发施工许可证。环境卫生设施未经验收或者验收不合格即投入使用的，责令限期改正，并处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2e08932e9c88_34 := inBand 200000 2000000
theorem rule_2e08932e9c88_34 (fen : Nat) :
    check_2e08932e9c88_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2e08932e9c88_34 199999, check_2e08932e9c88_34 200000, check_2e08932e9c88_34 2000000, check_2e08932e9c88_34 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第三十六条　环境卫生设施的产权人或者管理者应当做好环境卫生设施的维修、保养，保持其整洁、完好。
任何单位和个人不得占用、损毁或者擅自拆迁、改建、封闭环境卫生设施。因建设需要必须拆迁、改建、封闭环境卫生设施的，建设单位应当报市容环境卫生行政主管部门批准。违反规定的，责令限期改正，可以并处二千元以上二万元以下罚款。造成环境卫生设施损毁或者丧失使用功能的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2e08932e9c88_36 := inBand 200000 2000000
theorem rule_2e08932e9c88_36 (fen : Nat) :
    check_2e08932e9c88_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2e08932e9c88_36 199999, check_2e08932e9c88_36 200000, check_2e08932e9c88_36 2000000, check_2e08932e9c88_36 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第四十二条　建设工程施工现场应当按照规定设置围挡、垃圾收集容器等临时环境卫生设施。竣工后应当及时清理施工现场，清除废弃物料，拆除临时环境卫生设施。违反规定的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2e08932e9c88_42 := inBand 100000 500000
theorem rule_2e08932e9c88_42 (fen : Nat) :
    check_2e08932e9c88_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2e08932e9c88_42 99999, check_2e08932e9c88_42 100000, check_2e08932e9c88_42 500000, check_2e08932e9c88_42 500001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第四十四条　从事车辆清洗维修、废品收购等行业的经营者，应当保持经营场所周边的环境卫生整洁，防止污水外流或者废弃物向外散落。违反规定的，处以二百元以上五百元以下罚款。
在城市运行的机动车辆应当保持外形完好、整洁，及时清洗车身的泥土、污物。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2e08932e9c88_44 := inBand 20000 50000
theorem rule_2e08932e9c88_44 (fen : Nat) :
    check_2e08932e9c88_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2e08932e9c88_44 19999, check_2e08932e9c88_44 20000, check_2e08932e9c88_44 50000, check_2e08932e9c88_44 50001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第四十五条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢瓜皮、果核、烟头、纸屑、口香糖、饮料瓶、包装袋等废弃物；
（三）乱倒垃圾、污水、粪便，乱弃动物尸体；
（四）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（五）抛撒、焚烧纸钱冥币；
（六）在实施城市生活垃圾分类投放的区域，乱丢废电池、荧光灯管、电子显示屏等有毒有害废弃物；
（七）其他影响城市环境卫生的行为。
违反前款第（一）项、第（五）项规定的，处以十元以上五十元以下罚款；违反前款第（二）项规定的，处以十元以上二十元以下罚款；违反前款第（三）项规定的，对个人处以二十元以上二百元以下罚款，对单位处以二百元以上二千元以下罚款；违反前款第（四）项规定的，对个人处以十元以上五十元以下罚款，对单位处以二百元以上二千元以下罚款；违反前款第（六）项规定的，处以五十元以上二百元以下罚款。
罚款区间 · 「十元以上二十元以下罚款」
-/
def check_2e08932e9c88_45 := inBand 1000 2000
theorem rule_2e08932e9c88_45 (fen : Nat) :
    check_2e08932e9c88_45 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_2e08932e9c88_45 999, check_2e08932e9c88_45 1000, check_2e08932e9c88_45 2000, check_2e08932e9c88_45 2001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第四十六条　禁止在设区的市和县级市的市区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家禽家畜。违反规定的，责令限期处理；逾期未处理的，予以没收，并处以十元以上五十元以下罚款。因教学、科研以及其他特殊需要饲养家禽家畜的，依照有关规定执行。
城市居民饲养宠物不得影响环境卫生，对宠物在公共场所排放的粪便，饲养人应当即时清除。违反规定的，处以五元以上五十元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_2e08932e9c88_46 := inBand 1000 5000
theorem rule_2e08932e9c88_46 (fen : Nat) :
    check_2e08932e9c88_46 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_2e08932e9c88_46 999, check_2e08932e9c88_46 1000, check_2e08932e9c88_46 5000, check_2e08932e9c88_46 5001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第四十七条　市、县（区）人民政府应当采取措施减少生活垃圾等废弃物的产生，实行生活垃圾分类收集和综合利用，提高生活垃圾等废弃物的无害化处理水平，实现生活垃圾等废弃物的减量化、资源化和无害化。
县级以上人民政府应当按照城市环境卫生专项规划、国家规定的技术标准和环境保护的要求，建设垃圾处理场（厂）。
禁止单位和个人擅自建立垃圾处理场（厂）。违反规定的，予以取缔，并处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2e08932e9c88_47 := inBand 200000 2000000
theorem rule_2e08932e9c88_47 (fen : Nat) :
    check_2e08932e9c88_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2e08932e9c88_47 199999, check_2e08932e9c88_47 200000, check_2e08932e9c88_47 2000000, check_2e08932e9c88_47 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第五十条　装饰装修产生的垃圾，由单位和居民自行或者委托环境卫生作业单位清运到规定的处理场所。违反规定的，责令限期改正；逾期未改正的，对个人可以并处五十元以上五百元以下罚款，对单位可以并处二千元以上二万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_2e08932e9c88_50 := inBand 5000 50000
theorem rule_2e08932e9c88_50 (fen : Nat) :
    check_2e08932e9c88_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_2e08932e9c88_50 4999, check_2e08932e9c88_50 5000, check_2e08932e9c88_50 50000, check_2e08932e9c88_50 50001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第五十二条　餐饮业和单位应当按照市容环境卫生行政主管部门的规定收集、清运、处理泔水，不得将泔水排入下水道、河道、公共厕所和垃圾收集设施等，不得与其他垃圾混倒。违反规定的，对个人处以二十元以上二百元以下罚款，对单位处以二百元以上二千元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_2e08932e9c88_52 := inBand 2000 20000
theorem rule_2e08932e9c88_52 (fen : Nat) :
    check_2e08932e9c88_52 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_2e08932e9c88_52 1999, check_2e08932e9c88_52 2000, check_2e08932e9c88_52 20000, check_2e08932e9c88_52 20001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第五十三条　建筑垃圾、工程渣土等废弃物不得与生活垃圾混放，施工单位应当向市容环境卫生主管部门申报处理方案，并按照市容环境卫生主管部门指定的时间、路线和处理场所自行或者委托环境卫生作业单位清运。违反规定的，责令改正，并处以一千元以上一万元以下罚款。
车辆运输建筑垃圾、工程渣土不得遗撒、滴漏。违反规定的，责令清除，并对承运人处以五十元以上五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2e08932e9c88_53 := inBand 100000 1000000
theorem rule_2e08932e9c88_53 (fen : Nat) :
    check_2e08932e9c88_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2e08932e9c88_53 99999, check_2e08932e9c88_53 100000, check_2e08932e9c88_53 1000000, check_2e08932e9c88_53 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第五十九条　市容环境卫生行政主管部门应当建立市容环境卫生监督举报制度。
任何单位和个人对破坏市容环境卫生设施、影响环境卫生的行为以及市容环境卫生执法中的违法行为，有权向市容环境卫生行政主管部门举报。市容环境卫生行政主管部门应当为举报人保密。
市容环境卫生行政主管部门接到举报后，应当及时调查处理，并于五日内将处理结果告知举报人。
日数余量 · 「五日内」
-/
def check_2e08932e9c88_59 := remaining .day 5
theorem rule_2e08932e9c88_59 (used : Nat) :
    (∃ r : Int, check_2e08932e9c88_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_2e08932e9c88_59 .day 4, check_2e08932e9c88_59 .day 5, check_2e08932e9c88_59 .day 6, check_2e08932e9c88_59 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文
第十六条　禁止下列损害城市道路、桥涵的行为：
（一）擅自占用、挖掘道路和占用桥涵；
（二）在道路、桥涵保护范围内取土、采砂、爆破、取石、打井、倾倒垃圾和存放易燃、易爆物品；
（三）在道路和桥涵上冲洗车辆、焚烧杂物、倾倒污水、晾晒碾打农作物；
（四）在非指定的道路和桥涵上试刹车，履带车、铁轮车或超重、超高、超长车辆在道路、桥涵上擅自行驶；
（五）擅自在道路、桥涵上设置广告，牵引、吊装作业；
（六）擅自在道路、桥涵及其保护范围内修筑建筑物、构筑物；
（七）在桥涵上架设压力在四公斤／平方厘米以上的煤气管道、十千伏以上的高压电线和其他易燃易爆管线；
（八）其他损害道路、桥涵设施的行为。
禁止行为 · 「禁止下列损害城市道路、桥涵的行为：」
-/
def check_791e915abcf8_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_791e915abcf8_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_791e915abcf8_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_791e915abcf8_16, and_assoc]
example : (check_791e915abcf8_16 false false false false false false false false, check_791e915abcf8_16 false false false false false false false true, check_791e915abcf8_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文
第二十四条　禁止下列损害城市排水、防洪设施的行为：
（一）盗窃、毁坏排水井盖、井箅、阀门、管道；
（二）向排水、防洪设施内倾倒垃圾杂物和排放不符合标准的污水和其他有害物质；
（三）拦渠筑坝，设障阻水，堵塞排水、防洪管渠；
（四）在排水、防洪设施及其保护范围内取土、挖砂、破堤、填埋、堆物、垦植、打井和修筑建筑物、构筑物；
（五）擅自连接、更改排水管线。
禁止行为 · 「禁止下列损害城市排水、防洪设施的行为：」
-/
def check_791e915abcf8_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_791e915abcf8_24 (x1 x2 x3 x4 x5 : Bool) :
    check_791e915abcf8_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_791e915abcf8_24, and_assoc]
example : (check_791e915abcf8_24 false false false false false, check_791e915abcf8_24 false false false false true, check_791e915abcf8_24 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文
第二十八条　禁止下列损害城市道路照明设施的行为：
（一）在城市照明设施上刻划、涂污；
（二）在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；
（三）擅自在城市照明设施上张贴、悬挂、设置宣传品、广告；
（四）擅自在城市照明设施上架设线缆、安置其它设施或者接用电源；
（五）擅自迁移、拆除、利用城市照明设施；
（六）其他可能影响城市照明设施正常运行的行为。
禁止行为 · 「禁止下列损害城市道路照明设施的行为：」
-/
def check_791e915abcf8_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_791e915abcf8_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_791e915abcf8_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_791e915abcf8_28, and_assoc]
example : (check_791e915abcf8_28 false false false false false false, check_791e915abcf8_28 false false false false false true, check_791e915abcf8_28 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文
第三十一条　禁止下列损害城市供水、供热、燃气设施的行为：
（一）盗窃、损坏供水、供热、燃气设施的管道、井盖、阀门；
（二）非管理人员私自启闭供水、供热、燃气管道的井盖、阀门；
（三）在供水、供热、燃气设施的保护范围内采砂、取石、爆破、堆放物料、存放易燃易爆物品和擅自修筑建筑物、构筑物；
（四）利用或依附供水、供热、燃气管道拉绳挂物或牵拉、吊装作业；
（五）向供水、供热、燃气管道的控制设施中排放雨水、污水、工业废液和易燃易爆残液或倾倒垃圾和其他杂物；
（六）擅自改装、拆除、迁移、连接供水、供热、燃气管道及其附属设施。
禁止行为 · 「禁止下列损害城市供水、供热、燃气设施的行为：」
-/
def check_791e915abcf8_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_791e915abcf8_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_791e915abcf8_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_791e915abcf8_31, and_assoc]
example : (check_791e915abcf8_31 false false false false false false, check_791e915abcf8_31 false false false false false true, check_791e915abcf8_31 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文
第三十五条　禁止下列损害城市公共交通设施的行为：
（一）盗窃、污损公共交通设施；
（二）擅自迁移、占用公共交通停车场、调度室和站台、站牌及其设施；
（三）携带易燃、易爆等危险品及严重污染车辆的物品乘车；
（四）其他危害城市公共交通设施安全的行为。
禁止行为 · 「禁止下列损害城市公共交通设施的行为：」
-/
def check_791e915abcf8_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_791e915abcf8_35 (x1 x2 x3 x4 : Bool) :
    check_791e915abcf8_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_791e915abcf8_35, and_assoc]
example : (check_791e915abcf8_35 false false false false, check_791e915abcf8_35 false false false true, check_791e915abcf8_35 true false false false) =
    (false, true, true) := by decide

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文
第七条　设立房地产开发企业，应当向工商行政管理部门申请设立登记，领取营业执照。并在领取营业执照后三十日内到建设行政主管部门备案，到当地税务部门办理税务登记。
建设行政主管部门根据有关规定对房地产开发企业进行审查，颁发《房地产开发企业资质证书》。对不符合条件的，提请工商行政管理部门处理。
日数余量 · 「三十日内」
-/
def check_08a127f5685d_7 := remaining .day 30
theorem rule_08a127f5685d_7 (used : Nat) :
    (∃ r : Int, check_08a127f5685d_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_08a127f5685d_7 .day 29, check_08a127f5685d_7 .day 30, check_08a127f5685d_7 .day 31, check_08a127f5685d_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文
第十八条　房产管理部门在接到房地产开发企业预售商品房的申请后，应当详细查验各项证件和资料，并到现场进行查勘，符合规定的，应当在接到申请后的十五日内核发商品房预售许可证。
日数余量 · 「十五日内」
-/
def check_08a127f5685d_18 := remaining .day 15
theorem rule_08a127f5685d_18 (used : Nat) :
    (∃ r : Int, check_08a127f5685d_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_08a127f5685d_18 .day 14, check_08a127f5685d_18 .day 15, check_08a127f5685d_18 .day 16, check_08a127f5685d_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文
第二十三条　房地产转让当事人应当在转让合同签订后三十日内，到房产管理部门和土地管理部门办理房屋所有权和土地使用权变更登记，领取权属证书。
日数余量 · 「三十日内」
-/
def check_08a127f5685d_23 := remaining .day 30
theorem rule_08a127f5685d_23 (used : Nat) :
    (∃ r : Int, check_08a127f5685d_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_08a127f5685d_23 .day 29, check_08a127f5685d_23 .day 30, check_08a127f5685d_23 .day 31, check_08a127f5685d_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
