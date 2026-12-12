import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文
第三十二条　城市道路范围内，在不影响行人、车辆通行的情况下，由市公安机关交通管理部门会同市城市管理执法部门组织施划道路停车泊位。设置道路停车泊位的方案草案应当在网络、媒体等平台公示，征求公众的意见。公示期不得少于5个工作日。
其他任何单位和个人不得擅自施划、撤除、占用道路停车泊位或者设置影响道路停车泊位使用的障碍物。
数量下限 · 「不得少于5个工作日」
-/
def check_ba7e7447f6be_32 := floorMet 5
theorem rule_ba7e7447f6be_32 (actual : Nat) : check_ba7e7447f6be_32 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_ba7e7447f6be_32 4, check_ba7e7447f6be_32 5, check_ba7e7447f6be_32 6) = (false, true, true) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第十六条　市场开办者、市场经营管理者需要歇业或者终止经营的，应当提前三个月书面告知市场监督管理部门和场内经营者，并进行公示。
政府提供场所的农贸市场终止经营的，由政府收回经营权，并另行确定新的市场经营管理者。
其他农贸市场终止经营，且没有新的市场经营管理者的，市场监督管理部门应当会同自然资源、住房城乡建设等有关部门和辖区人民政府进行论证。该区域确需设立农贸市场的，政府可以采取协议收购或者置换产权等方式，重新选择市场经营管理者。
提前量 · 「提前三个月」
-/
def check_70c63090629f_16 := leadDifference 3
theorem rule_70c63090629f_16 (actual : Nat) : check_70c63090629f_16 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_70c63090629f_16 2, check_70c63090629f_16 3, check_70c63090629f_16 4) = (-1, 0, 1) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第二十五条　市场开办者或者市场经营管理者在实施影响经营的市场升级改造、维修等行为时，应当提前三十日告知场内经营者，因不可抗力造成的突发事件除外。
提前量 · 「提前三十日」
-/
def check_70c63090629f_25 := leadDifference 30
theorem rule_70c63090629f_25 (actual : Nat) : check_70c63090629f_25 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_70c63090629f_25 29, check_70c63090629f_25 30, check_70c63090629f_25 31) = (-1, 0, 1) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第三十一条　消费者和进入市场其他人员违反本条例第二十三条规定，未按规定的区域停放车辆的，由公安机关交通管理部门责令改正，拒不改正的，机动车处二百元以下罚款，非机动车处二十元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_70c63090629f_31 := ceilingMet 20000
theorem rule_70c63090629f_31 (actual : Nat) : check_70c63090629f_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_70c63090629f_31 19999, check_70c63090629f_31 20000, check_70c63090629f_31 20001) = (true, true, false) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文
第十八条　市住房城乡建设主管部门会同同级城乡规划、文物行政主管等部门编制历史文化街区保护规划，报市人民政府审批后向社会公布。保护规划应当和国民经济与社会发展规划、国土空间规划、环境保护规划、文物保护规划、旅游发展规划等相衔接。
编制历史文化街区保护规划，可以将历史文化街区保护范围外相邻街巷与历史文化保护传承相关的古城墙、古井、古码头等历史环境要素一并纳入。
历史文化街区保护规划报送审批前，市住房城乡建设主管部门应当将保护规划草案进行公示，并采取论证会等方式征求有关部门、专家、利害关系人和社会公众的意见；必要时，可以举行听证。公示期不少于三十日。
经批准的历史文化街区保护规划，不得擅自修改；确需修改的，应当按照规定的权限和程序进行。
数量下限 · 「不少于三十日」
-/
def check_cea88217bc4f_18 := floorMet 30
theorem rule_cea88217bc4f_18 (actual : Nat) : check_cea88217bc4f_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_cea88217bc4f_18 29, check_cea88217bc4f_18 30, check_cea88217bc4f_18 31) = (false, true, true) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第九条　编制城市绿化规划，城市建成区绿化覆盖率不低于百分之四十五，绿地率不低于百分之三十九点一，人均公园绿地面积不低于十四点六平方米，生产绿地面积不低于城市建成区总面积的百分之二。
比例下限 · 「不低于百分之四十五」
-/
def check_0905b5692c5c_9 := fractionMin 45 100
theorem rule_0905b5692c5c_9 (total part : Nat) :
    check_0905b5692c5c_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 45 * total - 100 * part = 0 :=
  fraction_min_gap 45 100 total part
example : (check_0905b5692c5c_9 100 44, check_0905b5692c5c_9 100 45, check_0905b5692c5c_9 100 46, check_0905b5692c5c_9 0 0, check_0905b5692c5c_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第十一条　新建、扩建、改建建设工程项目应当按照规划安排绿化用地，绿地率应当达到下列标准：
（一）居住区不得低于百分之三十；
（二）城市道路绿地率应符合下列规定：红线宽度大于四十五米的道路绿地率不得低于百分之二十五；红线宽度大于三十至四十五米的道路绿地率不得低于百分之二十；红线宽度在十五至三十米的道路绿地率不得低于百分之十五；红线宽度小于十五米的道路合理设计，尽量满足遮阴和景观要求；
（三）学校、医院、休疗养院所、公共文化设施不得低于百分之三十五；
（四）交通枢纽、商业中心不得低于百分之二十。
前款规定以外的其他新建、扩建、改建项目的绿地率按照国家有关规定执行。
属于旧城改造项目的，本条第一款规定的绿地率可以降低五个百分点。旧城改造项目绿地率达不到规定标准的，应当进行异地补绿，异地补绿方案报市城市规划行政主管部门按照程序审批。不能异地补绿的，应当按规定缴纳缺少的绿化用地面积补偿费，按照城市绿化规划统一进行绿化建设。
比例下限 · 「不得低于百分之二十五」
-/
def check_0905b5692c5c_11 := fractionMin 25 100
theorem rule_0905b5692c5c_11 (total part : Nat) :
    check_0905b5692c5c_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_0905b5692c5c_11 100 24, check_0905b5692c5c_11 100 25, check_0905b5692c5c_11 100 26, check_0905b5692c5c_11 0 0, check_0905b5692c5c_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文
第三十一条　法规草案修改稿经各代表团审议，由法制监察司法委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_89df44f09412_31 := moreThanHalf
theorem rule_89df44f09412_31 (total yes : Nat) :
    check_89df44f09412_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_89df44f09412_31 6 3, check_89df44f09412_31 6 4, check_89df44f09412_31 5 3, check_89df44f09412_31 5 6, check_89df44f09412_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文
第四十三条　列入常务委员会会议议程的法规案，法制监察司法委员会、有关的专门委员会和常务委员会法制工作机构应当采取座谈会、论证会、听证会等多种形式广泛听取各方面意见。
法规案有关问题专业性较强，需要进行可行性评估的，应当召开论证会，听取有关专家、部门、市人民代表大会代表等方面的意见。论证情况应当向常务委员会报告。
法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群体代表、部门、人民团体、专家、市人民代表大会代表和社会有关方面的意见。听证情况应当向常务委员会报告。
常务委员会法制工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（区）人民代表大会常务委员会以及有关部门、组织和专家等征求意见。在常务委员会会议后，将法规草案及其起草、修改的说明等在贺州人大网或者其他媒体上公布，向社会公开征求意见，但是经主任会议决定不公开的除外。向社会公开征求意见的时间一般不少于三十日。
向社会公开征求意见的情况，由常务委员会法制工作机构收集并研究处理。
数量下限 · 「不少于三十日」
-/
def check_89df44f09412_43 := floorMet 30
theorem rule_89df44f09412_43 (actual : Nat) : check_89df44f09412_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_89df44f09412_43 29, check_89df44f09412_43 30, check_89df44f09412_43 31) = (false, true, true) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文
第四十六条　法规草案修改稿经常务委员会会议审议后，法制监察司法委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_89df44f09412_46 := moreThanHalf
theorem rule_89df44f09412_46 (total yes : Nat) :
    check_89df44f09412_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_89df44f09412_46 6 3, check_89df44f09412_46 6 4, check_89df44f09412_46 5 3, check_89df44f09412_46 5 6, check_89df44f09412_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文
第六十条　地方性法规解释草案经常务委员会会议审议，由法制监察司法委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_89df44f09412_60 := moreThanHalf
theorem rule_89df44f09412_60 (total yes : Nat) :
    check_89df44f09412_60 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_89df44f09412_60 6 3, check_89df44f09412_60 6 4, check_89df44f09412_60 5 3, check_89df44f09412_60 5 6, check_89df44f09412_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文
第十四条　对无法确定违法建设工程的建设单位或者所有人、管理人的，防控查处机关可以在违法建设现场显著位置或者违法建设所在地县级以上公共媒体发布公告，督促建设单位或者其所有人、管理人依法接受处理，公告期间不得少于十五日。公告期间届满，仍无法确定建设单位、所有人、管理人或者建设单位、所有人、管理人拒不接受处理的，报经县级以上人民政府批准后强制拆除或者没收。
数量下限 · 「不得少于十五日」
-/
def check_feb7e2f8412a_14 := floorMet 15
theorem rule_feb7e2f8412a_14 (actual : Nat) : check_feb7e2f8412a_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_feb7e2f8412a_14 14, check_feb7e2f8412a_14 15, check_feb7e2f8412a_14 16) = (false, true, true) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第十条　核心保护区坚持整体保护与原址保护相结合的原则，按照下列标准和措施进行保护：
（一）保持传统格局、历史风貌、空间尺度、自然景观的整体衔接；
（二）文物建筑应当完整保留；
（三）重点保护传统建筑及其街巷整体空间，包括古民居、石板街、宗祠、城墙、寨门、桥梁、古井等；
（四）各种建筑的维护、修缮和装饰应当符合保护规划的要求，保证建筑形式、体量、风格、色彩以及构造装饰与传统街区整体风格协调一致；
（五）除必要的基础设施和公共服务设施外，不得新建、扩建建筑；
（六）鼓励对传统建筑进行保护性维修和功能利用，但不得擅自改建或者拆除；
（七）与传统建筑尺度协调的新建筑可以进行整治和重新装饰；
（八）修复的建筑层数控制在两层以内，檐口高度不得超过六米，屋顶应当采用古镇传统民居青瓦坡屋顶的形式。
数量上限 · 「不得超过六米」
-/
def check_ce885d2d1320_10 := ceilingMet 6
theorem rule_ce885d2d1320_10 (actual : Nat) : check_ce885d2d1320_10 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ce885d2d1320_10 5, check_ce885d2d1320_10 6, check_ce885d2d1320_10 7) = (true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第十一条　建设控制地带应当按照下列标准和措施进行保护：
（一）不得擅自新建建筑，经批准新建的建筑应当与核心保护区的风貌保持协调；
（二）现有与核心保护区风貌不相协调的建筑，应当进行改造；
（三）各种建筑的维修、改建、扩建和整体装饰应当符合保护规划的要求，保证建筑形式、体量、风格、色彩以及构造装饰与传统街区整体风格协调一致；
（四）建筑层数控制在三层以内，檐口高度不得超过九米，建筑色彩应当采用灰白色系。
数量上限 · 「不得超过九米」
-/
def check_ce885d2d1320_11 := ceilingMet 9
theorem rule_ce885d2d1320_11 (actual : Nat) : check_ce885d2d1320_11 actual = true ↔ actual - 9 = 0 :=
  ceiling_excess 9 actual
example : (check_ce885d2d1320_11 8, check_ce885d2d1320_11 9, check_ce885d2d1320_11 10) = (true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第十二条　环境协调区应当按照下列标准和措施进行保护：
（一）以自然环境保护为基础，为核心保护区和建设控制地带提供良好的景观背景；
（二）控制建设规模、建筑体量、风格和造型；
（三）新建建筑檐口高度不得超过十五米，风貌与古镇传统街区和自然景观相协调。
数量上限 · 「不得超过十五米」
-/
def check_ce885d2d1320_12 := ceilingMet 15
theorem rule_ce885d2d1320_12 (actual : Nat) : check_ce885d2d1320_12 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_ce885d2d1320_12 14, check_ce885d2d1320_12 15, check_ce885d2d1320_12 16) = (true, true, false) := by decide

end LocalLaw.Supplement
