import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文
第二十二条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，经全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7e740532c39c_22 := moreThanHalf
theorem rule_7e740532c39c_22 (total yes : Nat) :
    check_7e740532c39c_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7e740532c39c_22 6 3, check_7e740532c39c_22 6 4, check_7e740532c39c_22 5 3, check_7e740532c39c_22 5 6, check_7e740532c39c_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文
第二十八条　地方性法规草案表决稿由主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_7e740532c39c_28 := moreThanHalf
theorem rule_7e740532c39c_28 (total yes : Nat) :
    check_7e740532c39c_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7e740532c39c_28 6 3, check_7e740532c39c_28 6 4, check_7e740532c39c_28 5 3, check_7e740532c39c_28 5 6, check_7e740532c39c_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文
第三十四条　列入常务委员会会议议程的地方性法规案经常务委员会会议第一次审议后，应当将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。
公民、法人和其他组织对地方性法规草案提出的意见，由常务委员会法制工作机构负责收集、整理。
数量下限 · 「不少于二十日」
-/
def check_7e740532c39c_34 := floorMet 20
theorem rule_7e740532c39c_34 (actual : Nat) : check_7e740532c39c_34 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_7e740532c39c_34 19, check_7e740532c39c_34 20, check_7e740532c39c_34 21) = (false, true, true) := by decide

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文
第四十二条　地方性法规解释草案由常务委员会法制工作机构拟订，由主任会议决定列入常务委员会会议议程；经常务委员会会议审议、由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出修改情况说明和地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
地方性法规解释与地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_7e740532c39c_42 := moreThanHalf
theorem rule_7e740532c39c_42 (total yes : Nat) :
    check_7e740532c39c_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7e740532c39c_42 6 3, check_7e740532c39c_42 6 4, check_7e740532c39c_42 5 3, check_7e740532c39c_42 5 6, check_7e740532c39c_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文
第五条　本市行政区域内的机关、社会团体、企事业单位、学校以及其他组织应当按照本条例的规定组织本单位适龄公民履行植树义务。
十八周岁以上的适龄公民应当按照本条例规定，每人每年义务植树不少于三株，或者以抚育管护、自然保护、认种认养、设施修建、捐资捐物、志愿服务、碳汇购买等尽责形式履行相应植树义务。
对不满十八周岁的适龄公民，应当就近安排力所能及的义务植树活动。
鼓励其他年龄的公民根据实际情况，自愿参加力所能及的义务植树活动。
未满周岁 · 「不满十八周岁」
-/
def check_57a001b8b52d_5 := younger 18
theorem rule_57a001b8b52d_5 (actual : Nat) : check_57a001b8b52d_5 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_57a001b8b52d_5 17, check_57a001b8b52d_5 18, check_57a001b8b52d_5 19) = (true, false, false) := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第二十三条　城市市区和县人民政府所在城镇内，养犬人携带犬只外出应当遵守下列规定：
（一）随身携带养犬登记证，为犬只佩戴犬牌；
（二）使用长度一点五米以下的犬绳牵领犬只，或者采取为犬只佩戴嘴套、装入犬袋（笼）等安全措施；
（三）携带清洁用具，即时清除犬只排泄物；
（四）在楼道、电梯及人员密集场所，应当采取怀抱犬只、收紧犬绳、贴身携带犬只等措施；
（五）避让行人；
（六）采取有效措施及时制止犬只持续吠叫、追咬等攻击他人的行为；
（七）携带病犬外出诊疗时，应当将犬只装入犬袋（笼），不得牵领；
（八）不得交由未满十六周岁的未成年人单独携带；
（九）法律、法规的其他规定。
未满周岁 · 「未满十六周岁」
-/
def check_b4919a16664c_23 := younger 16
theorem rule_b4919a16664c_23 (actual : Nat) : check_b4919a16664c_23 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_b4919a16664c_23 15, check_b4919a16664c_23 16, check_b4919a16664c_23 17) = (true, false, false) := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第十四条　出租汽车经营者在车辆经营权期限内，不得擅自暂停或者终止经营。需要变更许可事项或者暂停、终止经营的，应当提前三十日向原许可部门提出申请，依法办理相关手续。出租汽车经营者终止经营的，应当将道路运输经营许可证和道路运输证等交回原许可部门。
提前量 · 「提前三十日」
-/
def check_8dfa612722eb_14 := leadDifference 30
theorem rule_8dfa612722eb_14 (actual : Nat) : check_8dfa612722eb_14 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_8dfa612722eb_14 29, check_8dfa612722eb_14 30, check_8dfa612722eb_14 31) = (-1, 0, 1) := by decide

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文
第八条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，市、县（区）人民政府或者生态环境主管部门会同教育等部门可以对可能产生噪声影响的活动，作出时间和区域的限制性规定，并提前七日向社会公告。
提前量 · 「提前七日」
-/
def check_c2cb99ba4d3c_8 := leadDifference 7
theorem rule_c2cb99ba4d3c_8 (actual : Nat) : check_c2cb99ba4d3c_8 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_c2cb99ba4d3c_8 6, check_c2cb99ba4d3c_8 7, check_c2cb99ba4d3c_8 8) = (-1, 0, 1) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第三十八条　违反本条例第十七条规定，擅自启用公共消防供水设施取水的，由城市供水主管部门责令补缴水费，并处应补缴水费三倍以上五倍以下罚款，最高不超过十万元。造成损失的，依法承担赔偿责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_a9b90ffd6e59_38 := scaledBand 3 5
theorem rule_a9b90ffd6e59_38 (base paid : Nat) :
    check_a9b90ffd6e59_38 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_a9b90ffd6e59_38 101 302, check_a9b90ffd6e59_38 101 303, check_a9b90ffd6e59_38 101 505, check_a9b90ffd6e59_38 101 506, check_a9b90ffd6e59_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第十三条　新建项目绿化用地面积占建设用地总面积的比例（绿地率），应当达到下列标准：
（一）公园不低于百分之七十；
（二）居住区不低于百分之三十五；
（三）城市道路红线宽度大于五十米的，不低于百分之三十；红线宽度在四十米以上五十米以下的，不低于百分之二十五；红线宽度在三十米以上四十米以下的，不低于百分之二十；红线宽度小于三十米的，不低于百分之十五；
（四）工业企业、交通枢纽、仓储、商业中心等不低于百分之二十；
（五）产生有害气体及污染的工厂不低于百分之三十，并根据国家标准设立不少于五十米的防护林带；
（六）机关、团体、学校、医院、休（疗）养院（所）、科研单位、公共文化设施以及部队等单位不低于百分之三十五；
（七）其他类型的建设项目绿地率应当符合国家和本市相关规定。
列入旧城改造的建设工程项目绿地率达不到前款规定标准的，可以比照规定的标准降低百分之十；零星改造项目、独体建筑可以比照规定的标准降低百分之十五。
数量下限 · 「不少于五十米」
-/
def check_1afd785b7837_13 := floorMet 50
theorem rule_1afd785b7837_13 (actual : Nat) : check_1afd785b7837_13 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_1afd785b7837_13 49, check_1afd785b7837_13 50, check_1afd785b7837_13 51) = (false, true, true) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第二十八条　临时占用城市园林绿地的，应当按照批准的面积和期限归还，并恢复绿地。
临时占用城市园林绿地期限不得超过一年。期满后确需继续占用的，经批准最长可以延期一年。
数量上限 · 「不得超过一年」
-/
def check_1afd785b7837_28 := ceilingMet 1
theorem rule_1afd785b7837_28 (actual : Nat) : check_1afd785b7837_28 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_1afd785b7837_28 0, check_1afd785b7837_28 1, check_1afd785b7837_28 2) = (true, true, false) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第四十五条　违反本条例第三十二条第二款规定，擅自修剪、移植、砍伐古树名木及古树后备资源的，由园林绿化行政主管部门责令停止侵害，赔偿损失，并处以损失价值五倍以上十倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_1afd785b7837_45 := scaledBand 5 10
theorem rule_1afd785b7837_45 (base paid : Nat) :
    check_1afd785b7837_45 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_1afd785b7837_45 101 504, check_1afd785b7837_45 101 505, check_1afd785b7837_45 101 1010, check_1afd785b7837_45 101 1011, check_1afd785b7837_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文
第二十七条　违反本条例规定，有下列行为之一的，由科学技术行政管理部门责令改正，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款：
（一）技术中介服务机构或者从事技术交易的经纪人提供虚假技术或者技术信息、检测结果和评估报告的；
（二）技术中介服务机构或者经纪人欺骗委托人的，或者与当事人一方串通欺骗另一方当事人的。
违反本条例规定，给当事人造成损失的，依法承担民事责任；情节严重构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_c66e1fa99fdb_27 := scaledBand 1 3
theorem rule_c66e1fa99fdb_27 (base paid : Nat) :
    check_c66e1fa99fdb_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c66e1fa99fdb_27 101 100, check_c66e1fa99fdb_27 101 101, check_c66e1fa99fdb_27 101 303, check_c66e1fa99fdb_27 101 304, check_c66e1fa99fdb_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文
第十八条　违反本条例第十一条规定的，由市场监管主管部门责令改正，并处以广告、促销及赞助费用一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_6468c4915423_18 := scaledBand 1 5
theorem rule_6468c4915423_18 (base paid : Nat) :
    check_6468c4915423_18 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_6468c4915423_18 101 100, check_6468c4915423_18 101 101, check_6468c4915423_18 101 505, check_6468c4915423_18 101 506, check_6468c4915423_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文
第二十三条　运至殡仪馆的遗体应当在七日内火化。丧属或者丧事承办人在七日内未办理火化手续的，殡仪馆应当书面通知其限期办理。因特殊情况需延期火化的，丧属或者丧事承办人应当报经市、县民政部门批准，延期时间不得超过三个月。
丧属或者丧事承办人逾期未办理或者延期期满后未办理火化手续的，殡仪馆报经市、县民政部门批准，可以火化遗体。
遗体存放费、火化费由丧属或者丧事承办人承担。
数量上限 · 「不得超过三个月」
-/
def check_907ec1880fad_23 := ceilingMet 3
theorem rule_907ec1880fad_23 (actual : Nat) : check_907ec1880fad_23 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_907ec1880fad_23 2, check_907ec1880fad_23 3, check_907ec1880fad_23 4) = (true, true, false) := by decide

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文
第三十条　违反本条例规定，未经批准，擅自兴建殡葬设施的，由民政部门会同城乡建设、自然资源规划主管部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_907ec1880fad_30 := scaledBand 1 3
theorem rule_907ec1880fad_30 (base paid : Nat) :
    check_907ec1880fad_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_907ec1880fad_30 101 100, check_907ec1880fad_30 101 101, check_907ec1880fad_30 101 303, check_907ec1880fad_30 101 304, check_907ec1880fad_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文
第三十一条　违反本条例规定，墓穴占地面积超过规定标准的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_907ec1880fad_31 := scaledBand 1 3
theorem rule_907ec1880fad_31 (base paid : Nat) :
    check_907ec1880fad_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_907ec1880fad_31 101 100, check_907ec1880fad_31 101 101, check_907ec1880fad_31 101 303, check_907ec1880fad_31 101 304, check_907ec1880fad_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第二十五条　十名以上业主联名可以向筹备组推荐业主委员会委员候选人，物业所在地社区居（村）民委员会可以向筹备组推荐业主委员会委员候选人。同一业主只能推荐一名业主委员会委员候选人。
业主委员会可以设立候补委员，候补委员人数不得超过委员人数的百分之五十。候补委员可以列席业主委员会会议，但不具有表决权。
业主委员会委员候选人、候补委员候选人由筹备组进行资格审查与确定。
业主委员会委员实行差额选举，差额比例不得低于百分之二十。
筹备组确定业主委员会委员候选人、候补委员候选人名单后，应当予以公示。
社区党组织引导和支持业主中的党员积极参选业主委员会委员，通过法定程序担任业主委员会委员。
比例下限 · 「不得低于百分之二十」
-/
def check_0e50ab69a8e7_25 := fractionMin 20 100
theorem rule_0e50ab69a8e7_25 (total part : Nat) :
    check_0e50ab69a8e7_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_0e50ab69a8e7_25 100 19, check_0e50ab69a8e7_25 100 20, check_0e50ab69a8e7_25 100 21, check_0e50ab69a8e7_25 0 0, check_0e50ab69a8e7_25 100 101) =
    (false, true, true, false, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第三十八条　前期物业服务合同期限由建设单位和物业服务人约定，房屋交付后最长服务期不超过二年。
前期物业服务合同期限届满前九十日，建设单位应当书面告知业主或者业主委员会，同时书面告知县（区）物业管理行政主管部门、街道办事处、乡（镇）人民政府。已成立业主大会的，由业主大会选聘物业服务人；未成立业主大会的，可以由街道办事处、乡（镇）人民政府、
社区居（村）民委员会、建设单位、业主代表等组成所在物业管理区域内的物业管理委员会，代行业主大会和业主委员会职责，通过招投标方式选聘物业服务人提供物业服务。
数量上限 · 「不超过二年」
-/
def check_0e50ab69a8e7_38 := ceilingMet 2
theorem rule_0e50ab69a8e7_38 (actual : Nat) : check_0e50ab69a8e7_38 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_0e50ab69a8e7_38 1, check_0e50ab69a8e7_38 2, check_0e50ab69a8e7_38 3) = (true, true, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第四十八条　物业管理区域突发失管状态时，街道办事处、乡（镇）人民政府应当确定应急物业服务人，提供供水、垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，街道办事处、乡（镇）人民政府应当将服务内容、服务期限、服务费用等相关内容在物业管理区域内公示。应急物业服务期限不超过一年，费用由全体业主承担。
应急物业服务期间，街道办事处、乡（镇）人民政府应当组织业主共同决定选聘新的物业服务人，协调新的物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过一年」
-/
def check_0e50ab69a8e7_48 := ceilingMet 1
theorem rule_0e50ab69a8e7_48 (actual : Nat) : check_0e50ab69a8e7_48 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_0e50ab69a8e7_48 0, check_0e50ab69a8e7_48 1, check_0e50ab69a8e7_48 2) = (true, true, false) := by decide

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文
第三十四条　市人民政府或者其授权的主管部门可以在中考、高考、全市性重大活动等特殊时段，对可能产生环境噪声影响的活动作出时间和区域的限制性规定，并提前七日向社会公布。
提前量 · 「提前七日」
-/
def check_666ea80f18bf_34 := leadDifference 7
theorem rule_666ea80f18bf_34 (actual : Nat) : check_666ea80f18bf_34 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_666ea80f18bf_34 6, check_666ea80f18bf_34 7, check_666ea80f18bf_34 8) = (-1, 0, 1) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第三十六条　从事生活垃圾转运设施运营的单位应当遵守下列规定：
（一）按照规定和技术标准分类转运生活垃圾，保持生活垃圾转运设施设备正常运行；
（二）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的废气、废渣、噪音、粉尘、污水、渗滤液等，保证各类污染物排放达到有关标准；
（三）经中转站转运的生活垃圾，应当密闭存放、及时转运，存放时间最长不超过二十四小时；
（四）法律法规的其他规定。
数量上限 · 「不超过二十四小时」
-/
def check_31c67b253720_36 := ceilingMet 24
theorem rule_31c67b253720_36 (actual : Nat) : check_31c67b253720_36 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_31c67b253720_36 23, check_31c67b253720_36 24, check_31c67b253720_36 25) = (true, true, false) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第四十一条　生活垃圾收集、运输、处理单位，不得擅自停止收集、运输、处理活动。
因故需要停止收集、运输、处理活动的，提前十五日向当地城市管理主管部门报告，由城市管理主管部门统筹安排生活垃圾的收集、运输和处理。
提前量 · 「提前十五日」
-/
def check_31c67b253720_41 := leadDifference 15
theorem rule_31c67b253720_41 (actual : Nat) : check_31c67b253720_41 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_31c67b253720_41 14, check_31c67b253720_41 15, check_31c67b253720_41 16) = (-1, 0, 1) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第二十四条　从事餐厨垃圾处置服务企业，应当具备以下条件：
（一）具备企业法人资格，处置能力应当大于一百吨/日；
（二）处置场（厂）的选址符合城乡规划，并取得规划许可；
（三）采用的技术、工艺符合国家有关标准；
（四）有至少五名具有国家认定的初级以上专业技术职称的人员，其中包括环境工程、机械、环境监测等专业的技术人员。技术负责人具有五年以上餐厨垃圾处置工作经历，并具有中级以上专业技术职称；
（五）具有完善的工艺运行、设备管理、环境监测与保护、财务管理、生产安全、计量统计等方面的管理制度并得到有效执行；
（六）具有完善的餐厨垃圾废水、废气、废渣处置技术方案，具有餐厨垃圾处置的废水、废气、废渣等残余物达标处置排放方案；
（七）有控制污染和突发事件的预案；
（八）法律、法规和规章规定的其他条件。
数量下限 · 「至少五名」
-/
def check_d4c7f8dc6bba_24 := floorMet 5
theorem rule_d4c7f8dc6bba_24 (actual : Nat) : check_d4c7f8dc6bba_24 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d4c7f8dc6bba_24 4, check_d4c7f8dc6bba_24 5, check_d4c7f8dc6bba_24 6) = (false, true, true) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第三十二条　餐厨垃圾产生单位未按规定缴纳餐厨垃圾处理费的，由市容环境卫生主管部门责令限期改正，逾期不改正的，并处应交餐厨垃圾处理费一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_d4c7f8dc6bba_32 := scaledBand 1 3
theorem rule_d4c7f8dc6bba_32 (base paid : Nat) :
    check_d4c7f8dc6bba_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d4c7f8dc6bba_32 101 100, check_d4c7f8dc6bba_32 101 101, check_d4c7f8dc6bba_32 101 303, check_d4c7f8dc6bba_32 101 304, check_d4c7f8dc6bba_32 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
