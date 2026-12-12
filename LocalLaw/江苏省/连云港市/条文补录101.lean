import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文
第三十条　市、县（区）人民政府应当组织有关部门做好以下工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批等事项改革：
（一）优化项目立项、用地规划许可、建设工程规划许可、施工许可等各审批阶段的流程；
（二）根据工程建设项目风险源和风险等级，实行差异化审批和精准化监管。对社会投资的小型低风险项目，由有关部门发布统一的企业开工条件，企业取得用地、满足开工条件后做出相关承诺，有关部门直接发放相关证书，项目即可开工；
（三）推动工程建设项目全流程在线审批，提供工程建设项目全流程网上办理的并联审批、联合测绘、联合验收等政务服务；
（四）对具备条件的房屋建筑工程，探索分阶段办理施工许可、分阶段竣工验收等机制；
（五）在审批流程中试行容缺后补机制，对重大工程建设项目中不影响安全和公共利益的非关键要件，允许市场主体在竣工验收备案前补齐相关材料；
（六）对社会投资的低风险工程建设项目，建设工程规划许可和施工许可可以并联办理，从立项到不动产登记全流程审批时间不超过十五个工作日。
数量上限 · 「不超过十五个工作日」
-/
def check_ee3cb8939a94_30 := ceilingMet 15
theorem rule_ee3cb8939a94_30 (actual : Nat) : check_ee3cb8939a94_30 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_ee3cb8939a94_30 14, check_ee3cb8939a94_30 15, check_ee3cb8939a94_30 16) = (true, true, false) := by decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文
第三十四条　政府运营养老机构的床位费、护理费实行政府定价或者政府指导价，伙食费、代办服务收费和特需服务收费由养老机构依据实际发生的成本自主定价；社会力量举办或者运营的养老机构服务收费实行市场调节价，由经营者自主确定。各类养老机构服务价格的调整周期不得少于一年，并于调整前六十日告知收住的老年人及其监护人、代理人。
养老机构应当将收费项目和标准等内容在经营场所显著位置进行公示，向社会公布，接受社会监督。
数量下限 · 「不得少于一年」
-/
def check_fa42ff21b7f9_34 := floorMet 1
theorem rule_fa42ff21b7f9_34 (actual : Nat) : check_fa42ff21b7f9_34 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fa42ff21b7f9_34 0, check_fa42ff21b7f9_34 1, check_fa42ff21b7f9_34 2) = (false, true, true) := by decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文
第六十一条　本条例下列用语的含义：
（一）重点独居老年人，包括最低生活保障家庭中不满八十周岁的失智、失能独居老年人，以及八十周岁以上独居老年人；
（二）家庭照护床位，是指按照养老机构的服务标准，由养老服务组织在失智、失能、半失能老年人家中设置的养老照护床位。
未满周岁 · 「不满八十周岁」
-/
def check_fa42ff21b7f9_61 := younger 80
theorem rule_fa42ff21b7f9_61 (actual : Nat) : check_fa42ff21b7f9_61 actual = true ↔ 0 < 80 - actual :=
  younger_gap 80 actual
example : (check_fa42ff21b7f9_61 79, check_fa42ff21b7f9_61 80, check_fa42ff21b7f9_61 81) = (true, false, false) := by decide

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文
第十八条　农贸市场开办者应当履行下列责任：
（一）查验场内经营者的营业执照、许可证件等资料，对入场销售自产食用农产品的农民进行登记管理。建立场内经营者档案，记载场内经营者的基本情况、营业执照、许可证件等信息，并留存相关信息期限不少于六个月。
（二）在市场出入口或者场内明显位置设置公示栏，公示市场管理人员以及管理制度、租赁方式和标准、收费标准、举报方式、纠纷处理等其他有关经营管理事项。
（三）建立健全并落实食品安全管理制度，配备专（兼）职食品安全管理人员、专业技术人员。
（四）按照标准配置消防设施、消防器材和消防安全标志，并保持完好有效。配备消防安全管理人员，组织实施消防安全管理工作。制定应急预案，定期进行消防检查、消防培训、消防演练。
（五）定期检查农贸市场建筑物、构筑物和特种设备的使用状况，及时发现、排除安全隐患。
（六）落实市容环卫责任区制度，根据经营面积配备足量的专业保洁人员。设置符合标准的垃圾分类收集容器，督促场内经营者分类投放垃圾，分类处理。
（七）建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作。
（八）按照农贸市场建设标准和划行归市的要求，设置生熟干湿分开的经营区域、摊位和商铺，分区销售。
（九）在农贸市场内明显位置设置公平秤等计量器具。
（十）不得擅自改变规划停车场地用途，引导车辆规范有序停放。
（十一）法律、法规规定的其他责任。
数量下限 · 「不少于六个月」
-/
def check_066b49700ce5_18 := floorMet 6
theorem rule_066b49700ce5_18 (actual : Nat) : check_066b49700ce5_18 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_066b49700ce5_18 5, check_066b49700ce5_18 6, check_066b49700ce5_18 7) = (false, true, true) := by decide

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文
第二十条　农贸市场开办者不得擅自歇业或者终止经营。确需歇业或者终止经营的，应当提前三个月书面告知场内经营者和所在地商务、市场监督管理部门。
政府提供场所的农贸市场终止经营的，由政府另行确定新的农贸市场经营管理者。
提前量 · 「提前三个月」
-/
def check_066b49700ce5_20 := leadDifference 3
theorem rule_066b49700ce5_20 (actual : Nat) : check_066b49700ce5_20 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_066b49700ce5_20 2, check_066b49700ce5_20 3, check_066b49700ce5_20 4) = (-1, 0, 1) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文
第二十九条　拟向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本章第二节的程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求市人民代表大会代表的意见，并反馈有关情况；专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
常务委员会对拟提请市人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_f3d48d5c2350_29 := floorMet 30
theorem rule_f3d48d5c2350_29 (actual : Nat) : check_f3d48d5c2350_29 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f3d48d5c2350_29 29, check_f3d48d5c2350_29 30, check_f3d48d5c2350_29 31) = (false, true, true) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文
第三十七条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f3d48d5c2350_37 := moreThanHalf
theorem rule_f3d48d5c2350_37 (total yes : Nat) :
    check_f3d48d5c2350_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3d48d5c2350_37 6 3, check_f3d48d5c2350_37 6 4, check_f3d48d5c2350_37 5 3, check_f3d48d5c2350_37 5 6, check_f3d48d5c2350_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文
第五十二条　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案及其起草、修改的说明等向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案发送相关领域的市人民代表大会代表、县级人民代表大会常务委员会、基层立法联系点、立法咨询专家以及有关部门、组织等方面征求意见。
各机关、组织和公民等方面提出的意见送法制工作委员会，由法制工作委员会将意见整理后送法制委员会和有关专门委员会或者常务委员会工作机构，并根据需要印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_f3d48d5c2350_52 := floorMet 30
theorem rule_f3d48d5c2350_52 (actual : Nat) : check_f3d48d5c2350_52 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f3d48d5c2350_52 29, check_f3d48d5c2350_52 30, check_f3d48d5c2350_52 31) = (false, true, true) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文
第五十六条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_f3d48d5c2350_56 := moreThanHalf
theorem rule_f3d48d5c2350_56 (total yes : Nat) :
    check_f3d48d5c2350_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3d48d5c2350_56 6 3, check_f3d48d5c2350_56 6 4, check_f3d48d5c2350_56 5 3, check_f3d48d5c2350_56 5 6, check_f3d48d5c2350_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文
第六十七条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县级人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
法制工作委员会研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并及时在《连云港市人民代表大会常务委员会公报》、连云港人大网、本行政区域内公开发行的报刊上刊载。
过半数 · 「过半数」
-/
def check_f3d48d5c2350_67 := moreThanHalf
theorem rule_f3d48d5c2350_67 (total yes : Nat) :
    check_f3d48d5c2350_67 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3d48d5c2350_67 6 3, check_f3d48d5c2350_67 6 4, check_f3d48d5c2350_67 5 3, check_f3d48d5c2350_67 5 6, check_f3d48d5c2350_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文
第十四条　任何单位和个人不得在禁养区内饲养市、县（区）人民政府禁止饲养的大型犬、烈性犬。盲人饲养导盲犬和军犬、警犬的管理，按照国家有关规定执行。
携犬出户应当由完全民事行为能力人使用长度不超过2米的束犬链（绳），为允许饲养的大型犬、烈性犬佩戴嘴套，及时清理犬类粪便。
大型犬、烈性犬的体型和种类认定标准以及禁养区范围由市、县（区）人民政府确定并公布。
数量上限 · 「不超过2米」
-/
def check_f27d0c44ca15_14 := ceilingMet 2
theorem rule_f27d0c44ca15_14 (actual : Nat) : check_f27d0c44ca15_14 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f27d0c44ca15_14 1, check_f27d0c44ca15_14 2, check_f27d0c44ca15_14 3) = (true, true, false) := by decide

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文
第三十五条　市、县（区）福利彩票公益金每年安排不低于百分之二十的经费用于残疾人事业，体育行政部门每年在体育彩票本级留成公益金群众体育经费中，安排一定比例的经费用于支持残疾人体育事业。
比例下限 · 「不低于百分之二十」
-/
def check_7040f54ed273_35 := fractionMin 20 100
theorem rule_7040f54ed273_35 (total part : Nat) :
    check_7040f54ed273_35 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_7040f54ed273_35 100 19, check_7040f54ed273_35 100 20, check_7040f54ed273_35 100 21, check_7040f54ed273_35 0 0, check_7040f54ed273_35 100 101) =
    (false, true, true, false, false) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文
第三十一条　违反本条例第十九条规定，未依法取得无居民海岛使用权或者以欺骗手段获取无居民海岛使用权的，由海洋行政主管部门责令退还非法占用的无居民海岛，没收违法所得，并处非法占用无居民海岛面积应缴纳无居民海岛使用金五倍以上十倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_6cff3ba4926c_31 := scaledBand 5 10
theorem rule_6cff3ba4926c_31 (base paid : Nat) :
    check_6cff3ba4926c_31 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_6cff3ba4926c_31 101 504, check_6cff3ba4926c_31 101 505, check_6cff3ba4926c_31 101 1010, check_6cff3ba4926c_31 101 1011, check_6cff3ba4926c_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文
第三十四条　违反本条例规定，以拖延、围堵、滞留等方式拒绝、阻扰海洋、渔业行政主管部门执法人员监督检查，弄虚作假或者不提供有关文件和资料的，由海洋、渔业行政主管部门责令改正，可以处二万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_6cff3ba4926c_34 := ceilingMet 2000000
theorem rule_6cff3ba4926c_34 (actual : Nat) : check_6cff3ba4926c_34 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_6cff3ba4926c_34 1999999, check_6cff3ba4926c_34 2000000, check_6cff3ba4926c_34 2000001) = (true, true, false) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文
第三条　本条例所称滨海湿地，是指低潮时水深浅于六米的水域及其沿岸浸湿地带，包括水深不超过六米的永久性水域、基岩海岸、砂质海岸、淤泥质海岸、河口水域、沿海低地以及重点保护野生动物栖息地或者重点保护野生植物的原生地等自然湿地和人工湿地。
本条例所称滨海湿地资源是指滨海湿地以及依附滨海湿地栖息、繁衍、生存的野生动物资源和植物资源。
数量上限 · 「不超过六米」
-/
def check_d34e704fd617_3 := ceilingMet 6
theorem rule_d34e704fd617_3 (actual : Nat) : check_d34e704fd617_3 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d34e704fd617_3 5, check_d34e704fd617_3 6, check_d34e704fd617_3 7) = (true, true, false) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文
第二十七条　因依法批准的建设项目施工确需临时占用滨海湿地的，用地单位应当依法办理相关手续，并提交湿地临时占用方案，明确湿地占用范围、期限、用途、相应的保护措施以及使用期满后的恢复方案等。国土资源、水利、海洋与渔业等部门在办理相关手续时，应当根据滨海湿地保护级别征求相应林业主管部门意见，林业主管部门应当根据滨海湿地生态红线和滨海湿地保护规划，在十个工作日内出具意见。
经批准临时占用滨海湿地的，不得修筑永久性建筑物、构筑物，不得改变滨海湿地生态系统的基本功能。
临时占用滨海湿地的期限不超过二年。临时占用滨海湿地期限届满后，用地单位应当按照滨海湿地恢复方案及时恢复滨海湿地。
因防洪抢险等突发事件需要占用滨海湿地的，依照有关法律、法规规定执行。
数量上限 · 「不超过二年」
-/
def check_d34e704fd617_27 := ceilingMet 2
theorem rule_d34e704fd617_27 (actual : Nat) : check_d34e704fd617_27 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d34e704fd617_27 1, check_d34e704fd617_27 2, check_d34e704fd617_27 3) = (true, true, false) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第三十一条　特种设备安全监督管理部门建立的电梯应急救援公共服务平台，应当采用大数据、物联网、现代通信等技术，统一协调指挥电梯应急救援工作。
配备远程监控装置的乘客电梯，应当将所采集的电梯运行数据传输至电梯应急救援公共服务平台。
签约电梯维护保养单位接到困人故障救援信息后，应当及时抵达现场实施救援，市区抵达时间不得超过三十分钟，其他地区不得超过一小时。其他维护保养单位接到电梯应急救援公共服务平台指令后，应当积极配合救援。
数量上限 · 「不得超过一小时」
-/
def check_27f5de6fba15_31 := ceilingMet 1
theorem rule_27f5de6fba15_31 (actual : Nat) : check_27f5de6fba15_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_27f5de6fba15_31 0, check_27f5de6fba15_31 1, check_27f5de6fba15_31 2) = (true, true, false) := by decide

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文
第二十二条　违反本条例第十一条规定，擅自移动、拆除、损毁石刻保护标志的，由公安机关责令改正，给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_8d82ef973d90_22 := ceilingMet 20000
theorem rule_8d82ef973d90_22 (actual : Nat) : check_8d82ef973d90_22 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_8d82ef973d90_22 19999, check_8d82ef973d90_22 20000, check_8d82ef973d90_22 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
