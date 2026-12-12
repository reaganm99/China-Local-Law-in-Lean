import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第五十六条　违反本条例第四十一条的规定，建设单位应当依法通过招标方式选聘物业服务人而未招标，或者未经批准擅自采用协议方式选聘物业服务人的，由市、县（区）住房和城乡建设主管部门给予警告并责令限期改正；逾期未改正的，处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_6e1c84881818_56 := ceilingMet 10000000
theorem rule_6e1c84881818_56 (actual : Nat) : check_6e1c84881818_56 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_6e1c84881818_56 9999999, check_6e1c84881818_56 10000000, check_6e1c84881818_56 10000001) = (true, true, false) := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文
第二十九条　农村供水工程管理单位不得擅自停止供水或者退出经营，确需退出供水经营的，应当提前三个月向县（区）人民政府水行政主管部门和所在地镇人民政府、街道办事处报告，有关人民政府应当采取相应措施保证供水。
提前量 · 「提前三个月」
-/
def check_30ee02ec2b22_29 := leadDifference 3
theorem rule_30ee02ec2b22_29 (actual : Nat) : check_30ee02ec2b22_29 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_30ee02ec2b22_29 2, check_30ee02ec2b22_29 3, check_30ee02ec2b22_29 4) = (-1, 0, 1) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_38e1a8e9af7a_21 := moreThanHalf
theorem rule_38e1a8e9af7a_21 (total yes : Nat) :
    check_38e1a8e9af7a_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38e1a8e9af7a_21 6 3, check_38e1a8e9af7a_21 6 4, check_38e1a8e9af7a_21 5 3, check_38e1a8e9af7a_21 5 6, check_38e1a8e9af7a_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文
第三十八条　法规草案审议稿经常务委员会会议审议后，常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议，提出法规草案表决稿，经主任会议讨论决定提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_38e1a8e9af7a_38 := moreThanHalf
theorem rule_38e1a8e9af7a_38 (total yes : Nat) :
    check_38e1a8e9af7a_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38e1a8e9af7a_38 6 3, check_38e1a8e9af7a_38 6 4, check_38e1a8e9af7a_38 5 3, check_38e1a8e9af7a_38 5 6, check_38e1a8e9af7a_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文
第四十四条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报陕西省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_38e1a8e9af7a_44 := moreThanHalf
theorem rule_38e1a8e9af7a_44 (total yes : Nat) :
    check_38e1a8e9af7a_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38e1a8e9af7a_44 6 3, check_38e1a8e9af7a_44 6 4, check_38e1a8e9af7a_44 5 3, check_38e1a8e9af7a_44 5 6, check_38e1a8e9af7a_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文
第五十五条　市地方性法规应当明确规定施行日期。
市地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_38e1a8e9af7a_55 := floorMet 3
theorem rule_38e1a8e9af7a_55 (actual : Nat) : check_38e1a8e9af7a_55 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_38e1a8e9af7a_55 2, check_38e1a8e9af7a_55 3, check_38e1a8e9af7a_55 4) = (false, true, true) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文
第七十四条　依照本条例第七十三条第二款规定，提请市人民代表大会常务委员会裁决的，由常务委员会法制工作委员会进行审查，提出意见，经法制委员会审议提出裁决决定草案，由主任会议决定，列入常务委员会会议议程。裁决决定草案经常务委员会会议审议，由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_38e1a8e9af7a_74 := moreThanHalf
theorem rule_38e1a8e9af7a_74 (total yes : Nat) :
    check_38e1a8e9af7a_74 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_38e1a8e9af7a_74 6 3, check_38e1a8e9af7a_74 6 4, check_38e1a8e9af7a_74 5 3, check_38e1a8e9af7a_74 5 6, check_38e1a8e9af7a_74 0 0) =
    (false, true, true, false, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第二十八条　石化、有机化工、电子、装备制造、涂装、包装印刷、家具制造等行业，应当使用低挥发性有机物含量的涂料或溶剂，在密闭环境进行作业，安装、使用废气收集系统和污染治理设备，保证其正常使用，并建立台账，记录生产原辅料的挥发性有机物含量、使用量、废弃量和去向，生产设施以及污染控制设备的主要操作参数、运行情况和保养维护等事项，相关台账保存期限不得少于三年；无法在密闭环境中作业的，应当采取有效措施减少废气排放。
数量下限 · 「不得少于三年」
-/
def check_dec71b6852e1_28 := floorMet 3
theorem rule_dec71b6852e1_28 (actual : Nat) : check_dec71b6852e1_28 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_dec71b6852e1_28 2, check_dec71b6852e1_28 3, check_dec71b6852e1_28 4) = (false, true, true) := by decide

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文
第十三条　驾驶电动自行车应当年满十六周岁，驾驶其他电动车应当年满十八周岁。
年满周岁 · 「年满十六周岁」
-/
def check_9a52990f049d_13 := floorMet 16
theorem rule_9a52990f049d_13 (actual : Nat) : check_9a52990f049d_13 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_9a52990f049d_13 15, check_9a52990f049d_13 16, check_9a52990f049d_13 17) = (false, true, true) := by decide

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文
第十八条　电动车载人载物应当遵守下列规定：
（一）年满十六周岁的未成年人驾驶电动自行车不得载人；
（二）成年人驾驶电动自行车可以搭载一名不超过十二周岁的未成年人，六周岁以下儿童应当乘坐在固定座椅内；
（三）驾驶互联网租赁电动自行车不得载人；
（四）驾驶非国标电动三轮车车厢内不得载人；
（五）电动车载物应当符合核定的载质量，严禁超载，载物的长、宽、高不得违反装载要求，不得遗洒、飘散载运物。
年满周岁 · 「年满十六周岁」
-/
def check_9a52990f049d_18 := floorMet 16
theorem rule_9a52990f049d_18 (actual : Nat) : check_9a52990f049d_18 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_9a52990f049d_18 15, check_9a52990f049d_18 16, check_9a52990f049d_18 17) = (false, true, true) := by decide

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文
第十九条　县级以上公安机关交通管理部门根据道路和交通流量的具体情况，可以对电动车采取限制通行、禁止通行等措施，除紧急情况外，应当提前五日向社会公告;确需通行的，应当到县级以上公安机关交通管理部门办理通行证件。
提前量 · 「提前五日」
-/
def check_9a52990f049d_19 := leadDifference 5
theorem rule_9a52990f049d_19 (actual : Nat) : check_9a52990f049d_19 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_9a52990f049d_19 4, check_9a52990f049d_19 5, check_9a52990f049d_19 6) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
