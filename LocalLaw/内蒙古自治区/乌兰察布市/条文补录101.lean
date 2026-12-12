import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文
第二十六条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0250b44c6cf1_26 := moreThanHalf
theorem rule_0250b44c6cf1_26 (total yes : Nat) :
    check_0250b44c6cf1_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0250b44c6cf1_26 6 3, check_0250b44c6cf1_26 6 4, check_0250b44c6cf1_26 5 3, check_0250b44c6cf1_26 5 6, check_0250b44c6cf1_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文
第四十四条　地方性法规草案表决稿和修改地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会或者常务委员会有关工作机构进一步研究。
常务委员会会议表决地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0250b44c6cf1_44 := moreThanHalf
theorem rule_0250b44c6cf1_44 (total yes : Nat) :
    check_0250b44c6cf1_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0250b44c6cf1_44 6 3, check_0250b44c6cf1_44 6 4, check_0250b44c6cf1_44 5 3, check_0250b44c6cf1_44 5 6, check_0250b44c6cf1_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文
第五十四条　地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_0250b44c6cf1_54 := moreThanHalf
theorem rule_0250b44c6cf1_54 (total yes : Nat) :
    check_0250b44c6cf1_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0250b44c6cf1_54 6 3, check_0250b44c6cf1_54 6 4, check_0250b44c6cf1_54 5 3, check_0250b44c6cf1_54 5 6, check_0250b44c6cf1_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第十条　各类建设项目的绿地率，应当符合下列指标：
（一）新建居住区绿地率不得低于百分之三十五，改建、扩建居住区绿地率不得低于百分之二十五；
（二）新建行政办公、文化娱乐、体育、医疗卫生、教育科研等设施用地的附属绿地率不得低于百分之三十五，改建的单位附属绿地率不得低于百分之三十；
（三）新建城市道路红线宽度五十米以上的，绿地率不得低于百分之二十五；道路红线宽度四十米以上不满五十米的，绿地率不得低于百分之二十；道路红线宽度不满四十米的，绿地率不得低于百分之十五；
（四）新建商业设施附属绿地率不得低于百分之十五；
（五）新建交通枢纽、仓储项目附属绿地率不得低于百分之二十；
（六）新建工业园区的绿地率不得低于百分之三十五，工业园区内各项目的具体绿地比例，由工业园区管理机构确定；新建产生有毒、有害气体项目的绿地率不得低于百分之三十，并应当建设宽度不少于五十米的防护林带；
（七）其他建设项目的绿地率，由市人民政府城市园林绿化主管部门按照国家和自治区有关规定确定。
数量下限 · 「不少于五十米」
-/
def check_3b4c1bf9b062_10 := floorMet 50
theorem rule_3b4c1bf9b062_10 (actual : Nat) : check_3b4c1bf9b062_10 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_3b4c1bf9b062_10 49, check_3b4c1bf9b062_10 50, check_3b4c1bf9b062_10 51) = (false, true, true) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第四十四条　违反本条例第二十五条规定，新建、改建、扩建工程的各种管线未按照规定，采取保护措施，造成树木倒伏、死亡的，责令建设单位恢复原状，处树木价值一倍以上三倍以下罚款；造成其他损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_3b4c1bf9b062_44 := scaledBand 1 3
theorem rule_3b4c1bf9b062_44 (base paid : Nat) :
    check_3b4c1bf9b062_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_3b4c1bf9b062_44 101 100, check_3b4c1bf9b062_44 101 101, check_3b4c1bf9b062_44 101 303, check_3b4c1bf9b062_44 101 304, check_3b4c1bf9b062_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第四十五条　违反本条例第二十六条规定，擅自移植或者重修剪树木，责令停止违法行为，处所移植、重修剪树木价值一倍以上三倍以下罚款；造成其他损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_3b4c1bf9b062_45 := scaledBand 1 3
theorem rule_3b4c1bf9b062_45 (base paid : Nat) :
    check_3b4c1bf9b062_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_3b4c1bf9b062_45 101 100, check_3b4c1bf9b062_45 101 101, check_3b4c1bf9b062_45 101 303, check_3b4c1bf9b062_45 101 304, check_3b4c1bf9b062_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文
第十八条　市、旗县级人民政府交通运输主管部门可以在货物运输主要通道、重要桥梁、重要隧道、以及货物运输流量较大的路段和节点设置不停车超限超载检测技术监控设备，对货物运输车辆进行违法超限超载运输检测，并将货物运输车辆检测信息实时传输至治理货物运输违法超限超载信息平台。
投入使用不停车超限超载检测技术监控设备，应当提前十五个工作日向社会公告。公告包括设置地点、启用时间、配属治超站点名称、违法行为处罚机关和地址等内容。
提前量 · 「提前十五个工作日」
-/
def check_bdf1d6c99213_18 := leadDifference 15
theorem rule_bdf1d6c99213_18 (actual : Nat) : check_bdf1d6c99213_18 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_bdf1d6c99213_18 14, check_bdf1d6c99213_18 15, check_bdf1d6c99213_18 16) = (-1, 0, 1) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第十条　业主大会会议按照业主大会议事规则的规定召开，每年不少于一次。
数量下限 · 「不少于一次」
-/
def check_2220f4bfd8f0_10 := floorMet 1
theorem rule_2220f4bfd8f0_10 (actual : Nat) : check_2220f4bfd8f0_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_2220f4bfd8f0_10 0, check_2220f4bfd8f0_10 1, check_2220f4bfd8f0_10 2) = (false, true, true) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第十四条　业主委员会讨论、决定物业管理事项，应当召开委员会会议，并于会议召开七日前在物业管理区域内以书面形式公告会议研究事项。
业主委员会决定事项，需经全体成员过半数同意。
过半数 · 「过半数」
-/
def check_2220f4bfd8f0_14 := moreThanHalf
theorem rule_2220f4bfd8f0_14 (total yes : Nat) :
    check_2220f4bfd8f0_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2220f4bfd8f0_14 6 3, check_2220f4bfd8f0_14 6 4, check_2220f4bfd8f0_14 5 3, check_2220f4bfd8f0_14 5 6, check_2220f4bfd8f0_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第二十九条　业主委员会或者物业服务人提前解除物业服务合同的，应当提前九十日与对方协商。协商不成的，按照物业服务合同约定的方式解决。在争议解决期间任何一方不得中止履行合同约定的义务。
提前量 · 「提前九十日」
-/
def check_2220f4bfd8f0_29 := leadDifference 90
theorem rule_2220f4bfd8f0_29 (actual : Nat) : check_2220f4bfd8f0_29 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_2220f4bfd8f0_29 89, check_2220f4bfd8f0_29 90, check_2220f4bfd8f0_29 91) = (-1, 0, 1) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第四十条　违反本条例第十九条规定，建设单位未通过招投标的方式选聘物业服务企业或者未经批准，擅自采用协议方式选聘物业服务企业的，由旗县级以上人民政府城市管理综合执法部门责令限期改正，给予警告，可以并处10万元以下的罚款。
罚款上限 · 「10万元以下的罚款」
-/
def check_2220f4bfd8f0_40 := ceilingMet 10000000
theorem rule_2220f4bfd8f0_40 (actual : Nat) : check_2220f4bfd8f0_40 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_2220f4bfd8f0_40 9999999, check_2220f4bfd8f0_40 10000000, check_2220f4bfd8f0_40 10000001) = (true, true, false) := by decide

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文
第十四条　对拟确认的见义勇为人员，应当进行公示，公示时间不得少于五个工作日。
因涉及国家秘密、人身安全等特殊情况需要保密的，不予公示。
数量下限 · 「不得少于五个工作日」
-/
def check_9905b1f4c055_14 := floorMet 5
theorem rule_9905b1f4c055_14 (actual : Nat) : check_9905b1f4c055_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_9905b1f4c055_14 4, check_9905b1f4c055_14 5, check_9905b1f4c055_14 6) = (false, true, true) := by decide

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文
第十一条　在辉腾锡勒草原上开展经营性旅游活动，应当符合有关草原保护、建设、利用规划，并不得侵犯草原所有者、使用者和承包经营者的合法权益，不得破坏草原植被。
需要临时占用草原的，应当按照审批权限，经相应的人民政府林业和草原行政主管部门审核同意。
临时占用草原的期限不得超过二年，并不得在临时占用的草原上修建永久性建筑物、构筑物；占用期满，用地单位必须恢复草原植被并及时退还。
数量上限 · 「不得超过二年」
-/
def check_7453f5508b8e_11 := ceilingMet 2
theorem rule_7453f5508b8e_11 (actual : Nat) : check_7453f5508b8e_11 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_7453f5508b8e_11 1, check_7453f5508b8e_11 2, check_7453f5508b8e_11 3) = (true, true, false) := by decide

end LocalLaw.Supplement
