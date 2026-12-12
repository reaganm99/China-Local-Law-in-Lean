import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文
第九条　单位有下列情形之一，缴存住房公积金确有困难的，经本单位职工代表大会讨论通过；未设立职工代表大会的，经职工大会或者工会讨论通过，报公积金管理中心审核、公积金管委会批准后，可以降低住房公积金缴存比例或者缓缴住房公积金：
（一）经依法批准缓缴养老和失业保险金的；
（二）处于停产（含停业）、半停产状态的。
单位降低住房公积金缴存比例或者缓缴住房公积金期限不超过一年，需要继续降低缴存比例或者缓缴的，应当在期满前三十日内按照前款规定办理相关手续。
经批准降低住房公积金缴存比例或者缓缴住房公积金的单位，待本条第一款规定的情形消失后，应当恢复正常缴存比例或者补缴缓缴款。
数量上限 · 「不超过一年」
-/
def check_e181b4e11718_9 := ceilingMet 1
theorem rule_e181b4e11718_9 (actual : Nat) : check_e181b4e11718_9 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e181b4e11718_9 0, check_e181b4e11718_9 1, check_e181b4e11718_9 2) = (true, true, false) := by decide

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文
第三十条　承办单位办理建议，一般应当从交办之次日起，三个月内答复代表；如有特殊情况不能按时答复的，应当书面报告交办单位，并向有关代表说明情况，但是最迟不得超过五个月；需要及时办理的代表建议，交办单位可以根据实际情况确定办理期限，承办单位应当按期答复代表。
数量上限 · 「不得超过五个月」
-/
def check_17f5b6d06518_30 := ceilingMet 5
theorem rule_17f5b6d06518_30 (actual : Nat) : check_17f5b6d06518_30 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_17f5b6d06518_30 4, check_17f5b6d06518_30 5, check_17f5b6d06518_30 6) = (true, true, false) := by decide

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文
第二十六条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e5f148387d01_26 := moreThanHalf
theorem rule_e5f148387d01_26 (total yes : Nat) :
    check_e5f148387d01_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e5f148387d01_26 6 3, check_e5f148387d01_26 6 4, check_e5f148387d01_26 5 3, check_e5f148387d01_26 5 6, check_e5f148387d01_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文
第四十三条　地方性法规草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e5f148387d01_43 := moreThanHalf
theorem rule_e5f148387d01_43 (total yes : Nat) :
    check_e5f148387d01_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e5f148387d01_43 6 3, check_e5f148387d01_43 6 4, check_e5f148387d01_43 5 3, check_e5f148387d01_43 5 6, check_e5f148387d01_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文
第五十五条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
地方性法规解释的报批和公布适用本办法第五章的有关规定。
过半数 · 「过半数」
-/
def check_e5f148387d01_55 := moreThanHalf
theorem rule_e5f148387d01_55 (total yes : Nat) :
    check_e5f148387d01_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e5f148387d01_55 6 3, check_e5f148387d01_55 6 4, check_e5f148387d01_55 5 3, check_e5f148387d01_55 5 6, check_e5f148387d01_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第五十条　违反本条例第十九条、第二十七条第二款、第三十一条规定，发布虚假房源信息的，由区房屋主管部门责令改正，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_6d3113ccfabc_50 := ceilingMet 1000000
theorem rule_6d3113ccfabc_50 (actual : Nat) : check_6d3113ccfabc_50 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_6d3113ccfabc_50 999999, check_6d3113ccfabc_50 1000000, check_6d3113ccfabc_50 1000001) = (true, true, false) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第五十三条　住房租赁企业从业人员有本条例第二十三条第五项所列行为的，由区房屋主管部门责令限期改正，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_6d3113ccfabc_53 := ceilingMet 1000000
theorem rule_6d3113ccfabc_53 (actual : Nat) : check_6d3113ccfabc_53 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_6d3113ccfabc_53 999999, check_6d3113ccfabc_53 1000000, check_6d3113ccfabc_53 1000001) = (true, true, false) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第五十四条　违反本条例第二十六条第一款规定，房地产经纪从业人员同时在两个以上房地产经纪机构从事房地产经纪业务的，由区房屋主管部门责令限期改正；逾期不改的，处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_6d3113ccfabc_54 := ceilingMet 500000
theorem rule_6d3113ccfabc_54 (actual : Nat) : check_6d3113ccfabc_54 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_6d3113ccfabc_54 499999, check_6d3113ccfabc_54 500000, check_6d3113ccfabc_54 500001) = (true, true, false) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第三十一条　公共供水设施发生故障或者被损坏时，供水单位应当立即组织抢修，同时通知用户；紧急情况下可以先抢修再补办相关手续。任何单位和个人不得妨碍供水单位抢修公共供水设施。
供水单位按照计划更换设备或者检修，确需暂停供水或者降低供水压力的，应当向区水行政主管部门备案，并提前二十四小时通知用户。
供水单位抢修、更换或者检修供水设施，应当在二十四小时内恢复供水。二十四小时内不能恢复供水的，应当采取临时供水措施，保障居民基本生活用水。
提前量 · 「提前二十四小时」
-/
def check_91bbf04d9f30_31 := leadDifference 24
theorem rule_91bbf04d9f30_31 (actual : Nat) : check_91bbf04d9f30_31 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_91bbf04d9f30_31 23, check_91bbf04d9f30_31 24, check_91bbf04d9f30_31 25) = (-1, 0, 1) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第三十三条　供水单位的生产用电应当设置双电源或者二个以上的回路。供电部门应当保障供电，确需停电的，应当提前二十四小时通知供水单位。
提前量 · 「提前二十四小时」
-/
def check_91bbf04d9f30_33 := leadDifference 24
theorem rule_91bbf04d9f30_33 (actual : Nat) : check_91bbf04d9f30_33 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_91bbf04d9f30_33 23, check_91bbf04d9f30_33 24, check_91bbf04d9f30_33 25) = (-1, 0, 1) := by decide

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文
第二十九条　企业、研究开发机构、高等院校转化职务科技成果，应当对完成、转化该项科技成果作出重要贡献的人员给予奖励和报酬。科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准给予奖励和报酬：
（一）将该项科技成果以技术转让或者许可方式实施转化的，按照转让或者许可所得净收入提取不低于百分之七十的比例；
（二）将该项科技成果以作价投资实施转化的，按照形成的股份或者出资比例提取不低于百分之七十的比例；
（三）将该项科技成果自行实施转化或者与他人合作实施转化的，应当在转化项目投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之五的比例给予奖励和报酬，或者参照此比例，给予一次性奖励。
比例下限 · 「不低于百分之五」
-/
def check_ce65f8a77d3f_29 := fractionMin 5 100
theorem rule_ce65f8a77d3f_29 (total part : Nat) :
    check_ce65f8a77d3f_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_ce65f8a77d3f_29 100 4, check_ce65f8a77d3f_29 100 5, check_ce65f8a77d3f_29 100 6, check_ce65f8a77d3f_29 0 0, check_ce65f8a77d3f_29 100 101) =
    (false, true, true, false, false) := by decide

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文
第三十四条　中小学校未按照国家规定开足体育课程、未保证学生在校期间每天不少于一小时参加体育锻炼、或者无正当理由阻止、变相阻止学生课间到校园内教室外活动的，由教育主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。教育督导机构在督导中发现中小学校有前款所列情形的，应当向学校提出整改要求，并将整改要求和学校整改情况记入督导报告，作为对学校及其主要负责人进行考核的依据。学校在法定节假日或者寒、暑假期间未依照本条例第二十三条规定向学生免费开放体育场地的，由学校的主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
数量下限 · 「不少于一小时」
-/
def check_bb68b8c52b37_34 := floorMet 1
theorem rule_bb68b8c52b37_34 (actual : Nat) : check_bb68b8c52b37_34 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bb68b8c52b37_34 0, check_bb68b8c52b37_34 1, check_bb68b8c52b37_34 2) = (false, true, true) := by decide

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文
第十四条　生产性废旧金属和废旧市政公用设施应当交由具有生产性废旧金属经营范围的再生资源回收企业回收。交售方应当与再生资源回收企业签订回收合同，约定所交售的生产性废旧金属、废旧市政公用设施的名称、数量、规格、交售期次和结算方式等。
再生资源回收企业回收生产性废旧金属和废旧市政公用设施时，应当查验交售方出具的报废证明，并如实登记物品名称、数量、规格、新旧程度和出售人的身份证号码、名称、住所、联系方式等，按月向所在地公安部门报送登记资料。再生资源回收企业保存登记资料不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_365204189779_14 := floorMet 2
theorem rule_365204189779_14 (actual : Nat) : check_365204189779_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_365204189779_14 1, check_365204189779_14 2, check_365204189779_14 3) = (false, true, true) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第四十八条　公有优秀历史建筑的使用现状不符合保护图则规定的使用性质和保护要求，为了保护的需要，可以对承租人进行公房使用权调整，承租人应当予以配合。
需要对公有优秀历史建筑使用权进行调整的，区人民政府有关部门应当制订调整安置方案，并征求承租人意见，征求意见期限不得少于十五日。征求意见期满后，区人民政府有关部门将调整安置方案报区人民政府批准，并由区人民政府作出调整决定。承租人对调整决定不服的，可以依法申请行政复议或者提起行政诉讼。
公有优秀历史建筑的经营管理单位可以根据调整决定和调整安置方案，与承租人解除原公有房屋租赁合同并签订调整安置协议。对承租人的补偿标准按照本市国有土地上房屋征收补偿的有关规定执行。
数量下限 · 「不得少于十五日」
-/
def check_a8199ea501d2_48 := floorMet 15
theorem rule_a8199ea501d2_48 (actual : Nat) : check_a8199ea501d2_48 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a8199ea501d2_48 14, check_a8199ea501d2_48 15, check_a8199ea501d2_48 16) = (false, true, true) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文
第四十五条　违反本条例第十八条规定，侵占、损毁、损坏或者擅自移动地质灾害监测设施的，由自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_e1a445aef35f_45 := ceilingMet 5000000
theorem rule_e1a445aef35f_45 (actual : Nat) : check_e1a445aef35f_45 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_e1a445aef35f_45 4999999, check_e1a445aef35f_45 5000000, check_e1a445aef35f_45 5000001) = (true, true, false) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第二十七条　编制城乡规划，应当采取听证会、论证会或者其他方式征求专家和公众的意见。城乡规划报送审批前，应当依法将城乡规划草案向社会予以公示，公示的时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_052e8e0f0cf3_27 := floorMet 30
theorem rule_052e8e0f0cf3_27 (actual : Nat) : check_052e8e0f0cf3_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_052e8e0f0cf3_27 29, check_052e8e0f0cf3_27 30, check_052e8e0f0cf3_27 31) = (false, true, true) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第四十六条　建设单位在取得规划条件和土地供应相关证明文件后，可以申请建设工程规划设计方案技术指导。
建设单位在取得建设用地规划许可证、使用土地的有关文件、符合规划条件的建设工程规划设计方案后，方可向城乡规划主管部门申请办理建设工程规划许可证。
城乡规划主管部门在核发建设工程规划许可证前，应当对拟批准的内容进行公示，公示期不得少于十日；核发后应当将建设工程规划许可证所附的核位红线图的内容予以公布。
数量下限 · 「不得少于十日」
-/
def check_052e8e0f0cf3_46 := floorMet 10
theorem rule_052e8e0f0cf3_46 (actual : Nat) : check_052e8e0f0cf3_46 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_052e8e0f0cf3_46 9, check_052e8e0f0cf3_46 10, check_052e8e0f0cf3_46 11) = (false, true, true) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第二十一条　因城市道路、航道建设、维修和实施交通管制等原因致使营运线路暂时无法通行的，市城市公共客运交通管理机构应当及时通知有关经营者，并调整线路。
除突发事件外，临时调整营运线路，市城市公共客运交通管理机构应当提前三日通过新闻媒体公告。
除本条第一、二款规定的情形外，调整线路及站点对经营者的合法权益造成损失的，应当依法进行补偿。
提前量 · 「提前三日」
-/
def check_1af9c50b099a_21 := leadDifference 3
theorem rule_1af9c50b099a_21 (actual : Nat) : check_1af9c50b099a_21 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_1af9c50b099a_21 2, check_1af9c50b099a_21 3, check_1af9c50b099a_21 4) = (-1, 0, 1) := by decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文
第三十五条　公园应当每天开放。因维修改造、筹备大型活动等原因需要闭园的，公园管理机构应当报园林主管部门同意后，提前三日予以公示。
提前量 · 「提前三日」
-/
def check_2312fd1bb6b7_35 := leadDifference 3
theorem rule_2312fd1bb6b7_35 (actual : Nat) : check_2312fd1bb6b7_35 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_2312fd1bb6b7_35 2, check_2312fd1bb6b7_35 3, check_2312fd1bb6b7_35 4) = (-1, 0, 1) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文
第十八条　建设工程项目配套绿地率应当达到下列标准：
（一）新区建设的住宅项目不低于百分之三十，其中人均公共绿地面积，规划人口居住区（含小区与组团）不低于15平方米、小区（含组团）不低于一平方米、组团不低于05平方米；
（二）旧区改建的住宅项目、保障性住房项目不低于百分之二十五，其中人均公共绿地面积，规划人口居住区（含小区与组团）不低于105平方米、小区（含组团）不低于07平方米、组团不低于035平方米；
（三）新建行政办公、文化、教育科研、体育、医疗卫生等项目不低于百分之三十五；
（四）综合交通枢纽项目不低于百分之二十五；
（五）商业商务设施、娱乐康体、公用设施营业网点等商业服务业设施项目和物流仓储项目不低于百分之二十；
（六）城市主干道不低于百分之二十，次干道不低于百分之十五；
（七）新建工业园区不低于百分之二十，园区内各项目的配套绿地率，由工业园区管理机构确定，但一般不高于百分之二十；园区外新建工业项目配套绿地率，按照国家、省和本市有关规定执行；
（八）其他建设工程项目配套绿地率不低于百分之二十五。
建设工程项目按照国家规定需要建设防护绿带的，应当按照规定建设防护绿带。
在历史文化风貌街区和优秀历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
建设工程项目属于兼容用地性质的，其配套绿地率标准按照所含各类别用地比例的加权平均值确定。
比例下限 · 「不低于百分之三十五」
-/
def check_141d63126827_18 := fractionMin 35 100
theorem rule_141d63126827_18 (total part : Nat) :
    check_141d63126827_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_141d63126827_18 100 34, check_141d63126827_18 100 35, check_141d63126827_18 100 36, check_141d63126827_18 0 0, check_141d63126827_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文
第三十八条　经批准临时占用绿地的，占用期限不得超过一年；确需延长的，应当办理延期手续，延期最长不超过一年。占用单位应当在占用期限届满前恢复绿地原状。
临时占用绿地造成损失的，应当依法承担民事责任。
数量上限 · 「不得超过一年」
-/
def check_141d63126827_38 := ceilingMet 1
theorem rule_141d63126827_38 (actual : Nat) : check_141d63126827_38 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_141d63126827_38 0, check_141d63126827_38 1, check_141d63126827_38 2) = (true, true, false) := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文
第三十四条　生产、销售或者使用国家有关目录、名录中禁止或者淘汰的落后的、耗水量高的设备、材料、产品，采用国家有关目录、名录中禁止或者淘汰的落后的、耗水量高的技术、工艺，或者将淘汰或者限期淘汰的设备、材料、产品转让给他人使用的，由有关部门按照职责分工责令改正，没收违法所得，并处货值金额一倍以上五倍以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_6282b8a740fe_34 := scaledBand 1 5
theorem rule_6282b8a740fe_34 (base paid : Nat) :
    check_6282b8a740fe_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_6282b8a740fe_34 101 100, check_6282b8a740fe_34 101 101, check_6282b8a740fe_34 101 505, check_6282b8a740fe_34 101 506, check_6282b8a740fe_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文
第二十六条　确需在基本生态控制线范围内尚未编制控制性详细规划、乡规划、村庄规划的区域进行建设的项目，应当进行单独选址论证。建设单位应当编制规划选址论证报告，报城乡规划主管部门确定项目位置及建设控制要求。规划选址在批准前应当向社会公示，公示时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_2d0221cc7fc0_26 := floorMet 30
theorem rule_2d0221cc7fc0_26 (actual : Nat) : check_2d0221cc7fc0_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2d0221cc7fc0_26 29, check_2d0221cc7fc0_26 30, check_2d0221cc7fc0_26 31) = (false, true, true) := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文
第三十四条　擅自设立宗教活动场所的，由市、区人民政府宗教事务部门予以取缔，没收违法所得，并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_95f689ff31a6_34 := scaledBand 1 3
theorem rule_95f689ff31a6_34 (base paid : Nat) :
    check_95f689ff31a6_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_95f689ff31a6_34 101 100, check_95f689ff31a6_34 101 101, check_95f689ff31a6_34 101 303, check_95f689ff31a6_34 101 304, check_95f689ff31a6_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文
第三十七条　非宗教团体、非宗教活动场所组织、举行宗教活动，接受宗教性捐献的，由市、区人民政府宗教事务部门或者管委会责令停止活动；有违法所得的，没收违法所得；情节严重的，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_95f689ff31a6_37 := scaledBand 1 3
theorem rule_95f689ff31a6_37 (base paid : Nat) :
    check_95f689ff31a6_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_95f689ff31a6_37 101 100, check_95f689ff31a6_37 101 101, check_95f689ff31a6_37 101 303, check_95f689ff31a6_37 101 304, check_95f689ff31a6_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第十六条　机动车驾驶证申领人考试合格后，应当按照公安交管部门的规定参加交通安全教育活动，累计时间不少于四小时。
机动车驾驶人在一个记分周期内记分达到十二分的，应当参加为期七日的道路交通安全法律、法规和相关知识学习，或者自愿参加不少于两日的交通安全教育活动。参加学习或者教育活动的机动车驾驶人经考试合格的，其驾驶证记分予以清除。
电动自行车所有人初次申请办理登记前，公安交管部门应当组织其参加交通安全教育活动，累计时间不少于二小时。
数量下限 · 「不少于四小时」
-/
def check_d0d85bf6baa2_16 := floorMet 4
theorem rule_d0d85bf6baa2_16 (actual : Nat) : check_d0d85bf6baa2_16 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_d0d85bf6baa2_16 3, check_d0d85bf6baa2_16 4, check_d0d85bf6baa2_16 5) = (false, true, true) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第二十六条　公安交管、城市管理、交通运输等部门应当依据职责分工，加强对道路交通设施的维护和管理，保持交通信号灯、交通标志、交通标线的清晰、醒目、准确、完好，保证交通隔离设施、交通技术监控设备的正常使用，并定期组织巡查和评估，及时进行调整、修复、更新。
供电单位应当为交通信号灯、交通监控设施等交通设施所需的专用供电设施提供专用电源。因检修、错峰用电、系统升级等原因需要对交通设施采取停电措施的，供电单位应当提前四十八小时书面通知公安交管部门。
提前量 · 「提前四十八小时」
-/
def check_d0d85bf6baa2_26 := leadDifference 48
theorem rule_d0d85bf6baa2_26 (actual : Nat) : check_d0d85bf6baa2_26 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_d0d85bf6baa2_26 47, check_d0d85bf6baa2_26 48, check_d0d85bf6baa2_26 49) = (-1, 0, 1) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第四十三条　驾驶电动自行车、残疾人机动轮椅车应当遵守下列规定：
（一）随车携带行驶证，按照规定悬挂号牌，保持号牌清晰、完整，不得故意遮挡、污损；
（二）驾驶人年满十六周岁；
（三）按照交通信号灯、交通标志、交通标线的指示通行，服从交通警察的指挥；
（四）在非机动车道内行驶；在没有非机动车道的道路上，靠车行道的右侧行驶，不得曲折竞驶、逆向行驶；最高时速不得超过十五公里；
（五）在规定的非机动车停放区域停放；未设停放区域的，停放时不得妨碍其他车辆和行人通行；
（六）不得在城市快速路、高架桥、隧道行驶；
（七）不得饮酒驾驶；
（八）不得从事载客营运；
（九）法律、法规的其他规定。
驾驶电动自行车只能搭载一名十二周岁以下的儿童，残疾人驾驶残疾人机动轮椅车不得搭载人员。
年满周岁 · 「年满十六周岁」
-/
def check_d0d85bf6baa2_43 := floorMet 16
theorem rule_d0d85bf6baa2_43 (actual : Nat) : check_d0d85bf6baa2_43 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_d0d85bf6baa2_43 15, check_d0d85bf6baa2_43 16, check_d0d85bf6baa2_43 17) = (false, true, true) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第六十二条　非机动车驾驶人违反道路通行规定，对违法情节轻微，自愿申请参加交通安全教育活动二小时的，免予处罚。对一年内参加交通安全教育活动两次以上的驾驶人，自第三次起，每次教育活动时间不少于四小时。
数量下限 · 「不少于四小时」
-/
def check_d0d85bf6baa2_62 := floorMet 4
theorem rule_d0d85bf6baa2_62 (actual : Nat) : check_d0d85bf6baa2_62 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_d0d85bf6baa2_62 3, check_d0d85bf6baa2_62 4, check_d0d85bf6baa2_62 5) = (false, true, true) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第十七条　巡游车营运年限最长不超过八年。
巡游车退出营运时，巡游车经营者应当改变车身颜色，拆除营运标志和专用设施。
严禁在非巡游车上喷涂巡游车专用颜色、安装巡游车计价器、顶灯和空车待租标志灯等专用设施。
数量上限 · 「不超过八年」
-/
def check_4def67cc9945_17 := ceilingMet 8
theorem rule_4def67cc9945_17 (actual : Nat) : check_4def67cc9945_17 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_4def67cc9945_17 7, check_4def67cc9945_17 8, check_4def67cc9945_17 9) = (true, true, false) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第三十五条　网约车平台公司应当承担承运人责任，按照国家网约车管理规定和服务规范开展经营服务，并遵守下列规定：
（一）合理确定营运价格，实行明码标价；确需动态调整营运价格的，应当提前十五日公布调价规则，报市价格主管部门备案，并向社会公告；
（二）建立对营运车辆、驾驶员的审查制度，不得向未取得经营许可的车辆或者驾驶员提供网约车营运服务信息对接；
（三）加强网络数据安全保护和管理，配合相关主管部门调取查阅相关数据信息；
（四）保证线上约定服务的车辆、驾驶员与线下实际提供服务的车辆、驾驶员一致；
（五）不得为排挤竞争对手或者独占市场，以低于成本的价格营运；
（六）不得利用网络服务平台发布危害社会稳定以及其他法律法规禁止传播的信息；
（七）法律、法规、规章规定的其他要求。
提前量 · 「提前十五日」
-/
def check_4def67cc9945_35 := leadDifference 15
theorem rule_4def67cc9945_35 (actual : Nat) : check_4def67cc9945_35 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_4def67cc9945_35 14, check_4def67cc9945_35 15, check_4def67cc9945_35 16) = (-1, 0, 1) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文
第八条　各级工会经审会由同级工会会员大会或者会员代表大会选举产生，向同级工会会员大会或者会员代表大会负责并定期报告工作。在大会闭会期间，向同级工会委员会报告工作。
工会经审会委员人数不得少于三人，市、区总工会经审会委员人数不得少于五人，且不少于同级工会委员会委员人数的百分之二十。
工会经审会委员中具有审计、财会等相关专业知识的人员一般不少于三分之二。工会经审会委员的任期与同级工会委员会委员的任期相同。工会经审会委员实行替补制。
工会主席、分管财务的副主席以及工会财务和资产管理部门的人员不得担任同级工会经审会委员。
工会经审会主任、副主任由工会经审会全体会议选举产生。工会经审会主任候选人的提出或者经审会主任人事变动，应当事先书面征求上一级工会经审会的意见。
数量下限 · 「不得少于三人」
-/
def check_c6bac84f89d1_8 := floorMet 3
theorem rule_c6bac84f89d1_8 (actual : Nat) : check_c6bac84f89d1_8 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c6bac84f89d1_8 2, check_c6bac84f89d1_8 3, check_c6bac84f89d1_8 4) = (false, true, true) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文
第十条　工会经审会应当定期召开会议，讨论和决定与工会审计相关的重大问题。定期会议每年度不得少于二次。
市、区总工会经审会主任应当参加同级工会常委会议、主席办公会议；工会经审办主任应当参加涉及工会经费收支、资产管理或者其他经济活动的会议。
各级工会研究制定工会经费、财产管理制度和所属单位的资产管理办法，应当征求同级工会经审会的意见。
数量下限 · 「不得少于二次」
-/
def check_c6bac84f89d1_10 := floorMet 2
theorem rule_c6bac84f89d1_10 (actual : Nat) : check_c6bac84f89d1_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c6bac84f89d1_10 1, check_c6bac84f89d1_10 2, check_c6bac84f89d1_10 3) = (false, true, true) := by decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文
第十二条　全市各级工会组织按照民主集中制原则建立。
各级工会委员会及其经费审查委员会由会员（代表）大会民主选举产生。
市、区总工会以及产业（行业）工会每届任期五年。基层工会委员会每届任期三年或者五年。任期届满未换届的，上级工会应当督促其限期换届。
基层工会主席、副主席，可以由会员（代表）大会直接选举产生。基层工会主席、副主席和委员，可以连选连任。
工会主席、副主席缺额时，应当及时补选，缺额时间一般不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_045fd4103b9f_12 := ceilingMet 3
theorem rule_045fd4103b9f_12 (actual : Nat) : check_045fd4103b9f_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_045fd4103b9f_12 2, check_045fd4103b9f_12 3, check_045fd4103b9f_12 4) = (true, true, false) := by decide

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文
第三十四条　生产单位违反本条例规定生产实心粘土砖或者其他禁止使用的墙体材料的，由建设主管部门责令改正，没收违法所得，并处货值金额一倍以上五倍以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。对违法占用耕地、毁田取土的，由自然资源主管部门依法查处。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_72b048b017f6_34 := scaledBand 1 5
theorem rule_72b048b017f6_34 (base paid : Nat) :
    check_72b048b017f6_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_72b048b017f6_34 101 100, check_72b048b017f6_34 101 101, check_72b048b017f6_34 101 505, check_72b048b017f6_34 101 506, check_72b048b017f6_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文
第三十五条　销售单位或者个人违反本条例的规定销售实心粘土砖或者其他禁止使用的墙体材料的，由市场监督管理部门责令改正，没收违法所得，并处货值金额一倍以上五倍以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_72b048b017f6_35 := scaledBand 1 5
theorem rule_72b048b017f6_35 (base paid : Nat) :
    check_72b048b017f6_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_72b048b017f6_35 101 100, check_72b048b017f6_35 101 101, check_72b048b017f6_35 101 505, check_72b048b017f6_35 101 506, check_72b048b017f6_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文
第四十一条　托育服务组织骗取补助、补贴的，由区卫生健康主管部门责令退回，并处骗取补助、补贴数额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a361da0f0272_41 := scaledBand 1 3
theorem rule_a361da0f0272_41 (base paid : Nat) :
    check_a361da0f0272_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a361da0f0272_41 101 100, check_a361da0f0272_41 101 101, check_a361da0f0272_41 101 303, check_a361da0f0272_41 101 304, check_a361da0f0272_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文
第二十三条　经认定登记的技术合同，属于职务技术成果的，卖方应当从技术交易的净收入中提取不低于百分之二十的资金，奖励该项技术成果的完成人。
经认定登记的技术合同的买方，可以从实施所获技术年新增税后利润中提取一定比例，奖励为实施该项技术做出重要贡献的人员。
采取股份形式的企业实施科技成果转化的，可以用不低于科技成果入股时作价金额百分之二十的股份奖励该项技术成果的完成人和为成果转化做出突出贡献的人员；其中，对技术成果主要完成者的奖励累计不低于奖励总额的百分之五十。
比例下限 · 「不低于百分之二十」
-/
def check_95c40482375e_23 := fractionMin 20 100
theorem rule_95c40482375e_23 (total part : Nat) :
    check_95c40482375e_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_95c40482375e_23 100 19, check_95c40482375e_23 100 20, check_95c40482375e_23 100 21, check_95c40482375e_23 0 0, check_95c40482375e_23 100 101) =
    (false, true, true, false, false) := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文
第二十条　执法机关无法确定违法建设当事人的，应当通过政府网站、公示栏、有关媒体并在该违法建设场地醒目位置发布公告等，督促违法建设当事人依法接受处理，公告期不少于六十日。公告期届满，仍无法确定违法建设当事人的，由执法机关依法予以处理。
数量下限 · 「不少于六十日」
-/
def check_382b34c31b66_20 := floorMet 60
theorem rule_382b34c31b66_20 (actual : Nat) : check_382b34c31b66_20 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_382b34c31b66_20 59, check_382b34c31b66_20 60, check_382b34c31b66_20 61) = (false, true, true) := by decide

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文
第三十三条　利用财政性资金设立的高等学校、科研院所、医疗卫生机构、新型研发机构等单位，在不损害国家安全、国家利益和重大社会公共利益的情况下，可以将职务科技成果所有权或者长期使用权赋予科技成果完成人或者团队。赋予科技成果完成人或者团队长期使用权的，许可使用期限不少于十年。
科技成果完成单位可以按照有关规定奖励对完成、转化职务科技成果作出重要贡献的人员。给予的现金奖励，计入当年本单位绩效工资总量，不受核定的绩效工资总量限制，不纳入绩效工资总量基数。
市财政、国有资产监督管理、科技创新等部门应当探索职务科技成果类无形资产在国有资产管理中实行单列管理制度，在资产评估、入账、考核、处置等方面改革创新。
数量下限 · 「不少于十年」
-/
def check_0a33ebb02b22_33 := floorMet 10
theorem rule_0a33ebb02b22_33 (actual : Nat) : check_0a33ebb02b22_33 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_0a33ebb02b22_33 9, check_0a33ebb02b22_33 10, check_0a33ebb02b22_33 11) = (false, true, true) := by decide

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文
第三十条　旅行社组织旅游活动，应当依法与旅游者签订书面旅游合同。签订旅游合同，推荐使用旅游主管部门和工商行政管理部门共同制定的旅游合同示范文本。
旅行社应当按照规定为每个旅游团队制作和保存完整规范的业务档案，保存期不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_8ae7d6606ffe_30 := floorMet 3
theorem rule_8ae7d6606ffe_30 (actual : Nat) : check_8ae7d6606ffe_30 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_8ae7d6606ffe_30 2, check_8ae7d6606ffe_30 3, check_8ae7d6606ffe_30 4) = (false, true, true) := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第二条　本市行政区域内未满十八周岁公民的保护，适用本条 例。
未满周岁 · 「未满十八周岁」
-/
def check_486b456528a5_2 := younger 18
theorem rule_486b456528a5_2 (actual : Nat) : check_486b456528a5_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_486b456528a5_2 17, check_486b456528a5_2 18, check_486b456528a5_2 19) = (true, false, false) := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第八条　父母或者其他监护人应当为未满八周岁的未成年人提供充分监护，不得使其处于无人看护状态或者将其委托给无看护能力者看护；不得使其处于容易触电、溺水、高空坠落等场所。
父母或者其他监护人以及其他成年人携带未满十二周岁未成年人乘车的，不得安排其乘坐副驾驶座位，不得将未满八周岁未成年人单独留在车内；携带未满四周岁的未成年人乘坐家庭乘用车，应当使用儿童安全座椅。父母或者其他监护人不得让未满十二周岁未成年人在道路上驾驶自行车，不得让未满十六周岁未成年人在道路上驾驶电动自行车和残疾人机动轮椅车。
未满周岁 · 「未满四周岁」
-/
def check_486b456528a5_8 := younger 4
theorem rule_486b456528a5_8 (actual : Nat) : check_486b456528a5_8 actual = true ↔ 0 < 4 - actual :=
  younger_gap 4 actual
example : (check_486b456528a5_8 3, check_486b456528a5_8 4, check_486b456528a5_8 5) = (true, false, false) := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第二十三条　学校、幼儿园应当将安全教育列入教学计划，制定针对各种灾害、传染性疾病、食物中毒、意外伤害等突发事件的应急预案，并定期组织演练，每学期不少于一次。
学校、幼儿园应当安装安全视频设施，有条 件的，与公安机关实施联网监控。
学校、幼儿园组织学生参加集会、文化娱乐、体育、社会实践等集体活动应当采取安全措施。发生突发事件和学生人身伤害事故时，应当优先保护学生的安全，并及时向有关部门报告。
学校、幼儿园应当参加学校责任保险，提倡学生自愿参加意外伤害险。
数量下限 · 「不少于一次」
-/
def check_486b456528a5_23 := floorMet 1
theorem rule_486b456528a5_23 (actual : Nat) : check_486b456528a5_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_486b456528a5_23 0, check_486b456528a5_23 1, check_486b456528a5_23 2) = (false, true, true) := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第三十八条　对被刑事拘留、逮捕和执行刑罚的未成年人，应当依法与成年人分别关押、分别管理、分别教育。
犯罪的时候不满十八周岁，被判处五年有期徒刑以下刑罚的，应当依法对相关犯罪记录予以封存。
未满周岁 · 「不满十八周岁」
-/
def check_486b456528a5_38 := younger 18
theorem rule_486b456528a5_38 (actual : Nat) : check_486b456528a5_38 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_486b456528a5_38 17, check_486b456528a5_38 18, check_486b456528a5_38 19) = (true, false, false) := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第五十一条　任何组织或者个人不得招用未满十六周岁的未成年人，法律、法规另有规定的除外。
依照国家有关规定招用已满十六周岁的未成年人，应当执行国家有关工种、劳动时间、劳动强度和劳动保护措施的规定，不得安排其从事过重、有毒、有害等危害未成年人身心健康的劳动或者危险作业。
任何组织或者个人发现违反前款规定的行为，有权向人力资源和社会保障部门进行举报，也可以向未成年人保护综合服务平台报告，由其转送有关部门依法处理。
未满周岁 · 「未满十六周岁」
-/
def check_486b456528a5_51 := younger 16
theorem rule_486b456528a5_51 (actual : Nat) : check_486b456528a5_51 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_486b456528a5_51 15, check_486b456528a5_51 16, check_486b456528a5_51 17) = (true, false, false) := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第五十六条　市、区人民政府应当对残疾未成年人在康复、教育、文化生活等方面予以特殊保护，鼓励社会组织和个人兴办残疾未成年人福利事业。
人力资源和社会保障部门应当为已满十六周岁有劳动能力的残疾未成年人就业创造条
件。
年满周岁 · 「已满十六周岁」
-/
def check_486b456528a5_56 := floorMet 16
theorem rule_486b456528a5_56 (actual : Nat) : check_486b456528a5_56 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_486b456528a5_56 15, check_486b456528a5_56 16, check_486b456528a5_56 17) = (false, true, true) := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文
第七条　本市年满十六周岁、在本市籍船舶上生活或者工作的人员，应当持本人户籍证明或者居民身份证到船舶户籍登记地公安机关申领《船民证》。
本市水上常住人口和暂住人口的户籍管理，按照有关规定执行。
年满周岁 · 「年满十六周岁」
-/
def check_8cc97f50a3f3_7 := floorMet 16
theorem rule_8cc97f50a3f3_7 (actual : Nat) : check_8cc97f50a3f3_7 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_8cc97f50a3f3_7 15, check_8cc97f50a3f3_7 16, check_8cc97f50a3f3_7 17) = (false, true, true) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第十七条　管道燃气经营者除应当遵守本条例第十六条的规定外，还应当遵守下列规定：
（一）设立并公布二十四小时用户服务电话，并为用户缴纳、查询燃气收费和其他服务提供便利；
（二）公布管道燃气报装、改装条件，不得拒绝燃气管网覆盖范围内符合用气条件的单位和个人的报装、改装申请；不得拒绝向经验收合格的管道燃气设施供气；
（三）未经市发展改革部门和市燃气主管部门同意，不得限制用户用气量；
（四）因施工、检修等原因需对用户进行降压或者暂停供气的，提前七十二小时公告或者书面通知可能受到影响的用户；暂停供气的时间一般不得超过三十六小时。恢复供气的时间不得安排在当日二十二时至次日六时之间。因突发事故降压或者暂停供气的，及时采取紧急措施，通知用户并报告市燃气管理机构；
（五）每年至少对用户的室内燃气设施进行一次预约上门免费安全检查，将检查结果书面告知用户，并对用户进行安全用气指导；从事上门服务、安全检查时，工作人员佩带统一标识并出示有效工作证件。
数量上限 · 「不得超过三十六小时」
-/
def check_6d4f35d209c5_17 := ceilingMet 36
theorem rule_6d4f35d209c5_17 (actual : Nat) : check_6d4f35d209c5_17 actual = true ↔ actual - 36 = 0 :=
  ceiling_excess 36 actual
example : (check_6d4f35d209c5_17 35, check_6d4f35d209c5_17 36, check_6d4f35d209c5_17 37) = (true, true, false) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第二十八条　燃气器具安装维修企业从事安装维修活动，应当符合安全和技术标准的规定，符合燃气使用要求，并指导用户安全使用燃气器具。
燃气器具的安装应当设定保修期，保修期不得低于一年。
数量下限 · 「不得低于一年」
-/
def check_6d4f35d209c5_28 := floorMet 1
theorem rule_6d4f35d209c5_28 (actual : Nat) : check_6d4f35d209c5_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6d4f35d209c5_28 0, check_6d4f35d209c5_28 1, check_6d4f35d209c5_28 2) = (false, true, true) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第五十条　业主共同决定解聘物业服务企业的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务企业，但是合同对通知期限另有约定的除外。解除合同造成物业服务企业损失的，除不可归责于业主的事由外，业主应当赔偿损失。
物业服务合同期限届满前，业主共同决定续聘物业服务企业的，双方应当在合同期限届满前续订物业服务合同。
物业服务期限届满前，物业服务企业不同意续聘的，应当在物业服务合同期限届满前九十日书面通知业主委员会或者业主，但是合同对通知期限另有约定的除外。
物业服务期限届满后，业主没有作出选聘或者续聘的共同决定，物业服务企业继续提供服务的，原物业服务合同继续有效，但服务期限为不定期。当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
物业服务合同终止后，在业主共同决定选聘的新物业服务企业或者决定自行管理的业主接管之前，原物业服务企业应当继续处理物业服务事项，并可以请求业主支付该期间的物业服务费。原物业服务企业无法再提供物业服务，或者业主共同决定不接受原物业服务企业继续提供服务，也没有自行管理的，街道办事处、乡镇人民政府应当会同区房屋主管部门，经征求业主意见后选择一家物业服务企业，临时提供保安、保洁、共用设施设备运行等基本物业服务，并将临时物业服务内容、期限、费用等在物业管理区域内显著位置公示。临时物业服务期限一般不超过六个月，费用由全体业主承担。临时物业服务期间，街道办事处、乡镇人民政府应当组织业主共同决定后续的物业管理方式。
数量上限 · 「不超过六个月」
-/
def check_e20e554c4e88_50 := ceilingMet 6
theorem rule_e20e554c4e88_50 (actual : Nat) : check_e20e554c4e88_50 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e20e554c4e88_50 5, check_e20e554c4e88_50 6, check_e20e554c4e88_50 7) = (true, true, false) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第六十三条　物业管理区域内规划用于停放汽车的车位、车库，应当首先满足业主的需要，其归属由当事人通过出售、附赠或者出租等方式约定，不得销售给业主以外的单位和个人。
建设单位按照规划确定的配置比例将车位、车库以出售、附赠或者出租等方式处分给业主的，认定为首先满足业主的需要。
在满足业主的需要后，将车位、车库出租给业主以外的单位或者个人的，每次租赁期限不得超过一年。出租的车位、车库应当向全体业主公告，租赁合同应当向物业服务企业备案，业主及业主委员会有权查询。
业主、物业使用人需要承租尚未出售、出租的车位、车库的，建设单位应当出租。
数量上限 · 「不得超过一年」
-/
def check_e20e554c4e88_63 := ceilingMet 1
theorem rule_e20e554c4e88_63 (actual : Nat) : check_e20e554c4e88_63 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e20e554c4e88_63 0, check_e20e554c4e88_63 1, check_e20e554c4e88_63 2) = (true, true, false) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第七十六条　有本条例第四十六条第三项、第四项所列情形之一，物业服务企业未按照规定及时报告的，由区房屋主管部门责令改正，可以处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_e20e554c4e88_76 := ceilingMet 3000000
theorem rule_e20e554c4e88_76 (actual : Nat) : check_e20e554c4e88_76 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_e20e554c4e88_76 2999999, check_e20e554c4e88_76 3000000, check_e20e554c4e88_76 3000001) = (true, true, false) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第二十条　邮政、快递、物流寄递企业应当严格执行寄递实名登记制度和收寄验视制度，发现寄递疑似毒品或者非法寄递易制毒化学品的，及时向相关主管部门和公安机关报告。实名登记相关信息的保存期限不得少于一年。
货物代理、报关单位应当如实申报进出口货物品名、数量，发现疑似毒品和易制毒化学品的，及时向相关主管部门和公安机关报告。
数量下限 · 「不得少于一年」
-/
def check_88dc54c14d2b_20 := floorMet 1
theorem rule_88dc54c14d2b_20 (actual : Nat) : check_88dc54c14d2b_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_88dc54c14d2b_20 0, check_88dc54c14d2b_20 1, check_88dc54c14d2b_20 2) = (false, true, true) := by decide

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文
第二十条　企业、研究开发机构、高等院校转化职务科技成果，应当对完成、转化该项科技成果作出重要贡献的人员给予奖励和报酬。科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准给予奖励和报酬：
（一）将该项科技成果以技术转让或者许可方式实施转化的，按照转让或者许可所得净收入提取不低于百分之七十的比例；
（二）将该项科技成果以作价投资实施转化的，按照形成的股份或者出资比例提取不低于百分之七十的比例；
（三）将该项科技成果自行实施转化或者与他人合作实施转化的，应当在转化项目投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之五的比例给予奖励和报酬，或者参照此比例，给予一次性奖励。
比例下限 · 「不低于百分之五」
-/
def check_7255433f243b_20 := fractionMin 5 100
theorem rule_7255433f243b_20 (total part : Nat) :
    check_7255433f243b_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_7255433f243b_20 100 4, check_7255433f243b_20 100 5, check_7255433f243b_20 100 6, check_7255433f243b_20 0 0, check_7255433f243b_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文
第八条　平安建设主管机关是见义勇为的确认机构。下列单位或者人员可以向行为发生地的区见义勇为促进会申请、举荐见义勇为人员，也可以直接向市见义勇为基金会申请、举荐：
（一）受益人；
（二）行为人及其近亲属；
（三）行为人所在单位、居民委员会、村民委员会；
（四）其他相关单位或人员。
申请、举荐见义勇为人员的，应当自行为发生之日起一年内提出，情况复杂的，不超过两年；没有单位和人员申请、举荐的，平安建设主管机关可以依照职权予以确认。
数量上限 · 「不超过两年」
-/
def check_1de8a7f27c28_8 := ceilingMet 2
theorem rule_1de8a7f27c28_8 (actual : Nat) : check_1de8a7f27c28_8 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_1de8a7f27c28_8 1, check_1de8a7f27c28_8 2, check_1de8a7f27c28_8 3) = (true, true, false) := by decide

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文
第十一条　对拟确认为见义勇为的，平安建设主管机关应当将见义勇为人员名单和主要事迹向社会公示，公示期不少于七日。因保护见义勇为人员及其近亲属安全或者其他情况需要保密的，可以不公示。
对公示期满无异议或者经审查异议不成立的，予以确认，并颁发见义勇为证书；对不予确认为见义勇为的，应当作出不予确认的书面决定，并通知申请人、举荐人。
申请人、举荐人对不予确认的书面决定有异议的，可以依法申请行政复议或者提起行政诉讼。
数量下限 · 「不少于七日」
-/
def check_1de8a7f27c28_11 := floorMet 7
theorem rule_1de8a7f27c28_11 (actual : Nat) : check_1de8a7f27c28_11 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_1de8a7f27c28_11 6, check_1de8a7f27c28_11 7, check_1de8a7f27c28_11 8) = (false, true, true) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第二十六条　轨道交通建设工程完工后，应当按照下列步骤组织竣工验收，办理运营手续：
（一）轨道交通建设单位按照设计标准组织验收，并组织不少于三个月的试运行；
（二）结合试运行效果，按照有关规定组织竣工验收；
（三）竣工验收合格后，市交通运输主管部门按照规定组织初期运营前安全评估，安全评估合格后，依法办理初期运营手续；
（四）初期运营期满一年后，市交通运输主管部门按照规定组织正式运营前安全评估，安全评估合格后，依法办理正式运营手续。
数量下限 · 「不少于三个月」
-/
def check_172e9ad8f38b_26 := floorMet 3
theorem rule_172e9ad8f38b_26 (actual : Nat) : check_172e9ad8f38b_26 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_172e9ad8f38b_26 2, check_172e9ad8f38b_26 3, check_172e9ad8f38b_26 4) = (false, true, true) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第六十八条　有本条例第五十三条第一款第一项至第七项行为之一的，由公安机关依法查处。
有本条例第五十三条第一款第八项至第十六项行为之一的，由市交通运输主管部门责令改正，可以对单位处三万元以下罚款，对个人处五千元以下罚款；违反治安管理规定的，由公安机关依法处理。
罚款上限 · 「三万元以下罚款」
-/
def check_172e9ad8f38b_68 := ceilingMet 3000000
theorem rule_172e9ad8f38b_68 (actual : Nat) : check_172e9ad8f38b_68 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_172e9ad8f38b_68 2999999, check_172e9ad8f38b_68 3000000, check_172e9ad8f38b_68 3000001) = (true, true, false) := by decide

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文
第三十四条　  外商投资企业和外国企业在开发区设立的从事生产、经营的机构、场所发生年度亏损，可以用下一纳税年度的所得弥补；下一纳税年度所得不足弥补的，可逐年延续弥补，但最长不得超过5年。
数量上限 · 「最长不得超过5年」
-/
def check_159c8e3f5e67_34 := ceilingMet 5
theorem rule_159c8e3f5e67_34 (actual : Nat) : check_159c8e3f5e67_34 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_159c8e3f5e67_34 4, check_159c8e3f5e67_34 5, check_159c8e3f5e67_34 6) = (true, true, false) := by decide

end LocalLaw.Supplement
