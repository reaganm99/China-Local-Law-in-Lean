import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文
第二十八条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_97292c2c5e99_28 := moreThanHalf
theorem rule_97292c2c5e99_28 (total yes : Nat) :
    check_97292c2c5e99_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97292c2c5e99_28 6 3, check_97292c2c5e99_28 6 4, check_97292c2c5e99_28 5 3, check_97292c2c5e99_28 5 6, check_97292c2c5e99_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文
第四十五条　法规草案修改稿须经常务委员会会议审议，再由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿提请常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款先行提请常务委员会会议单独表决。
主任会议根据重要条款单独表决的情况，可以决定将法规草案表决稿提请表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_97292c2c5e99_45 := moreThanHalf
theorem rule_97292c2c5e99_45 (total yes : Nat) :
    check_97292c2c5e99_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97292c2c5e99_45 6 3, check_97292c2c5e99_45 6 4, check_97292c2c5e99_45 5 3, check_97292c2c5e99_45 5 6, check_97292c2c5e99_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文
第五十四条　地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
地方性法规解释报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_97292c2c5e99_54 := moreThanHalf
theorem rule_97292c2c5e99_54 (total yes : Nat) :
    check_97292c2c5e99_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97292c2c5e99_54 6 3, check_97292c2c5e99_54 6 4, check_97292c2c5e99_54 5 3, check_97292c2c5e99_54 5 6, check_97292c2c5e99_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第十条　新建、改建、扩建工程建设项目，其绿化用地面积占建设用地面积的比例应当符合下列规定：
（一）新建居住区不低于百分之三十五，旧城改造区居住区不低于百分之三十；其中用于建设集中绿地的面积不得低于居住区用地总面积的百分之十；
（二）新建单位不低于百分之三十，旧城改造区新建单位不低于百分之二十五；其中新建教育科研机构、医疗卫生机构、体育场馆、污水处理厂、公共文化场所等不低于百分之三十五；传染病医院应当建设宽度不少于五十米的防护绿地；
（三）新建城市道路红线宽度五十米（含）以上的，不低于百分之三十；道路红线宽度四十米（含）以上五十米以下的，不低于百分之二十五；道路红线宽度四十米以下的，不低于百分之二十；
（四）新建商业中心、交通枢纽、仓储等不低于百分之二十；
（五）因新建有大气污染等生产工艺要求特殊的、需要一定比例绿地的工业企业和铁路两侧防护绿地按有关规定执行；
（六）其他建设项目最低比例，由市、县（市、区）人民政府另行规定。
在历史文化遗产、文化街区和优秀历史建筑保护范围内进行建设活动，不得减少原有绿地面积。
数量下限 · 「不少于五十米」
-/
def check_aa8f62a46f6d_10 := floorMet 50
theorem rule_aa8f62a46f6d_10 (actual : Nat) : check_aa8f62a46f6d_10 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_aa8f62a46f6d_10 49, check_aa8f62a46f6d_10 50, check_aa8f62a46f6d_10 51) = (false, true, true) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第三十五条　违反本条例第二十条规定的，擅自占用城市绿地的，由城市绿化行政执法部门责令限期改正，并处所占绿地价值三倍以上五倍以下的罚款。
经批准临时占用绿地逾期不归还的，依照前款规定处罚。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_aa8f62a46f6d_35 := scaledBand 3 5
theorem rule_aa8f62a46f6d_35 (base paid : Nat) :
    check_aa8f62a46f6d_35 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_aa8f62a46f6d_35 101 302, check_aa8f62a46f6d_35 101 303, check_aa8f62a46f6d_35 101 505, check_aa8f62a46f6d_35 101 506, check_aa8f62a46f6d_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第三十七条　违反本条例第二十二条第三款规定，擅自移植古树名木的，由城市绿化行政执法部门责令限期改正；非法购买古树名木的，没收树木或者其变卖所得，可以并处购买价一倍以上三倍以下的罚款；擅自砍伐古树名木或者擅自移植致使古树名木死亡的，处死亡古树名木价值三倍以上五倍以下的罚款。构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_aa8f62a46f6d_37 := scaledBand 1 3
theorem rule_aa8f62a46f6d_37 (base paid : Nat) :
    check_aa8f62a46f6d_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_aa8f62a46f6d_37 101 100, check_aa8f62a46f6d_37 101 101, check_aa8f62a46f6d_37 101 303, check_aa8f62a46f6d_37 101 304, check_aa8f62a46f6d_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第三十八条　违反本条例第二十三条、第二十四条规定，擅自移植或者砍伐树木的，责令限期补植。擅自移植的，由城市绿化行政执法部门处每株树木价值的三倍以上五倍以下罚款；擅自砍伐的，由城市绿化行政执法部门处被砍伐树木价值五倍以上十倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_aa8f62a46f6d_38 := scaledBand 3 5
theorem rule_aa8f62a46f6d_38 (base paid : Nat) :
    check_aa8f62a46f6d_38 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_aa8f62a46f6d_38 101 302, check_aa8f62a46f6d_38 101 303, check_aa8f62a46f6d_38 101 505, check_aa8f62a46f6d_38 101 506, check_aa8f62a46f6d_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文
第八条　从事产生含挥发性有机物废气的生产和服务活动的企业应建立环境管理台账，记录防治污染设施运行管理、监测记录以及含挥发性有机物原辅料和产品的名称、使用量、回收量、废弃量、去向、挥发性有机物含量等信息，并对台账的真实性和完整性负责。台账保存期限不少于三年。
数量下限 · 「不少于三年」
-/
def check_c1b8c3268ce2_8 := floorMet 3
theorem rule_c1b8c3268ce2_8 (actual : Nat) : check_c1b8c3268ce2_8 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c1b8c3268ce2_8 2, check_c1b8c3268ce2_8 3, check_c1b8c3268ce2_8 4) = (false, true, true) := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第二十二条　电梯维护保养单位应当履行下列义务：
（一）按照规定聘用具有相应资格的人员按照安全技术规范要求定期对电梯进行清洁、润滑、调整和检查等维护保养，不得使用已经报废或者不符合安全技术规范的零部件；
（二）每名维护保养人员负责维护保养的电梯不得超过三十台，每年至少组织一次对维护保养人员的安全教育与培训，如实记录安全生产教育和培训情况；
（三）实施维护保养时现场作业人员不得少于二人，在维护保养期间采取围蔽、警示等安全防护措施；
（四）真实记录维护保养情况，建立维护保养档案，档案保存期不得少于四年；
（五）每年至少对电梯进行一次自行检查，并且向电梯使用单位出具自检报告；
（六）发现电梯事故隐患或者故障时，及时书面通知电梯使用单位暂停使用电梯，并且配合采取有效的安全措施；
（七）电梯配备具有运行参数采集和网络远程传输功能的监测装置的，应当将监测装置纳入维护保养范围；
（八）对公共场所的电梯和使用年限超过十五年的电梯，根据实际状况，增加维护保养项目和维护保养频次；
（九）法律、法规规定的其他义务。
鼓励电梯维护保养单位采用现代信息管理技术，对电梯维护保养质量和维护保养行为实施监控。
数量下限 · 「不得少于二人」
-/
def check_729e86370a9c_22 := floorMet 2
theorem rule_729e86370a9c_22 (actual : Nat) : check_729e86370a9c_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_729e86370a9c_22 1, check_729e86370a9c_22 2, check_729e86370a9c_22 3) = (false, true, true) := by decide

end LocalLaw.Supplement
