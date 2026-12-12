import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文
第三十三条　违反本条例，对破损山体不予修复治理或者修复治理未达到规定要求的，除承担本条例第二十七条规定的修复治理责任外，由市林业部门或者市城市管理执法部门处以修复治理费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_7adbee12c46d_33 := scaledBand 1 3
theorem rule_7adbee12c46d_33 (base paid : Nat) :
    check_7adbee12c46d_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7adbee12c46d_33 101 100, check_7adbee12c46d_33 101 101, check_7adbee12c46d_33 101 303, check_7adbee12c46d_33 101 304, check_7adbee12c46d_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e85621a53e60_21 := moreThanHalf
theorem rule_e85621a53e60_21 (total yes : Nat) :
    check_e85621a53e60_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e85621a53e60_21 6 3, check_e85621a53e60_21 6 4, check_e85621a53e60_21 5 3, check_e85621a53e60_21 5 6, check_e85621a53e60_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第二十五条　拟提请常务委员会会议审议的法规草案，应当在常务委员会会议举行的十五日前报送常务委员会，常务委员会工作机构应当及时送交有关专门委员会。未能提前十五日报送的，一般不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，应当在会议举行的七日前将法规草案以及说明等相关材料发给常务委员会组成人员。
提前量 · 「提前十五日」
-/
def check_e85621a53e60_25 := leadDifference 15
theorem rule_e85621a53e60_25 (actual : Nat) : check_e85621a53e60_25 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_e85621a53e60_25 14, check_e85621a53e60_25 15, check_e85621a53e60_25 16) = (-1, 0, 1) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第三十三条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
常务委员会工作机构应当将法规草案发送下级人民代表大会常务委员会、相关领域的市人民代表大会代表以及有关部门、团体、组织和专家征求意见。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_e85621a53e60_33 := floorMet 30
theorem rule_e85621a53e60_33 (actual : Nat) : check_e85621a53e60_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e85621a53e60_33 29, check_e85621a53e60_33 30, check_e85621a53e60_33 31) = (false, true, true) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第四十条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_e85621a53e60_40 := moreThanHalf
theorem rule_e85621a53e60_40 (total yes : Nat) :
    check_e85621a53e60_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e85621a53e60_40 6 3, check_e85621a53e60_40 6 4, check_e85621a53e60_40 5 3, check_e85621a53e60_40 5 6, check_e85621a53e60_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第五十条　常务委员会报请省人民代表大会常务委员会批准地方性法规，应当提供法规文本、法规说明和必要的参阅资料。
地方性法规经批准后，常务委员会发布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
地方性法规经批准后，常务委员会工作机构应当及时将常务委员会公告和法规文本在常务委员会公报、《十堰日报》和十堰人大网上刊登。
数量下限 · 「不得少于六十日」
-/
def check_e85621a53e60_50 := floorMet 60
theorem rule_e85621a53e60_50 (actual : Nat) : check_e85621a53e60_50 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_e85621a53e60_50 59, check_e85621a53e60_50 60, check_e85621a53e60_50 61) = (false, true, true) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第二十四条　业主委员会会议由主任召集，于会议召开七日前在物业区域显著位置公布会议时间、地点、议题等。主任因故不能履行职责的，可以委托副主任召集。业主委员会会议应当有过半数的委员出席，作出的决定必须经全体委员半数以上签字同意。
业主委员会主任、副主任无正当理由不召集业主委员会会议的，其他委员或者业主可以请求街道办事处、乡镇人民政府责令限期召集；逾期仍未召集的，由街道办事处、乡镇人民政府组织召集。
过半数 · 「过半数」
-/
def check_2c1429b4073b_24 := moreThanHalf
theorem rule_2c1429b4073b_24 (total yes : Nat) :
    check_2c1429b4073b_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2c1429b4073b_24 6 3, check_2c1429b4073b_24 6 4, check_2c1429b4073b_24 5 3, check_2c1429b4073b_24 5 6, check_2c1429b4073b_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第三十条　不具备条件成立业主大会或者未能选举产生业主委员会的物业区域，街道办事处、乡镇人民政府可以组织成立物业管理委员会并确定其负责人。
物业管理委员会任期一般不超过三年，可以由居（村）民委员会、公安派出所、建设单位、业主代表等五至十一人单数组成，其中业主代表不少于二分之一。物业管理委员会成员名单应当在物业区域显著位置公告。
物业管理委员会暂时代行业主委员会职责，组织业主决定管理事项，推动业主大会、业主委员会成立。
物业管理委员会组建和运行的具体办法，由市人民政府制定。
数量上限 · 「不超过三年」
-/
def check_2c1429b4073b_30 := ceilingMet 3
theorem rule_2c1429b4073b_30 (actual : Nat) : check_2c1429b4073b_30 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_2c1429b4073b_30 2, check_2c1429b4073b_30 3, check_2c1429b4073b_30 4) = (true, true, false) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第三十八条　物业服务期限届满前，业主大会决定续聘的，应当与原物业服务人在合同期限届满前续订物业服务合同；物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主委员会或者业主，合同对通知期限另有约定的除外。
物业服务期限届满后，业主大会没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期；如果业主大会或者物业服务人提出解除物业服务合同的，应当提前六十日书面通知对方。
提前量 · 「提前六十日」
-/
def check_2c1429b4073b_38 := leadDifference 60
theorem rule_2c1429b4073b_38 (actual : Nat) : check_2c1429b4073b_38 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_2c1429b4073b_38 59, check_2c1429b4073b_38 60, check_2c1429b4073b_38 61) = (-1, 0, 1) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第四十八条　物业区域内按照建设工程规划许可证确定且初始登记在建设单位名下的车位（库），不得销售给业主以外的单位和个人。在首先满足业主的需要后，将车位（库）出租给业主以外的单位或者个人的，每次租赁期限不得超过一年。业主要求承租尚未出售、出租的车位（库）的，建设单位应当出租。
住宅小区内依法配建的人民防空工程不得出售、附赠，平时用于停放车辆的，由停车位使用费收取方负责维修、保养。
占用业主共有道路或者场地用于停放车辆的车位，属于全体业主共有，分配、使用及收费管理等事项由业主大会决定；建设单位、物业服务人不得销售或者变相销售。
物业区域内划定车位、停放车辆，不得占用、堵塞、封闭疏散通道、安全出口、消防通道，不得妨碍其他车辆和行人的正常通行。
数量上限 · 「不得超过一年」
-/
def check_2c1429b4073b_48 := ceilingMet 1
theorem rule_2c1429b4073b_48 (actual : Nat) : check_2c1429b4073b_48 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_2c1429b4073b_48 0, check_2c1429b4073b_48 1, check_2c1429b4073b_48 2) = (true, true, false) := by decide

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文
第二十七条　损毁、涂改、遮挡或者擅自拆除、移动恐龙地质遗迹自然保护区界线标志的，由自然保护区管理机构责令停止违法行为、采取补救措施，可以处二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_3641c42cccde_27 := ceilingMet 2000000
theorem rule_3641c42cccde_27 (actual : Nat) : check_3641c42cccde_27 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_3641c42cccde_27 1999999, check_3641c42cccde_27 2000000, check_3641c42cccde_27 2000001) = (true, true, false) := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第十八条　装饰装修施工应当遵守下列规定：
（一）对易产生扬尘的装饰装修材料进行覆盖，粉末状材料密封存放；
（二）高层或者多层建筑清理装饰装修垃圾不得高空抛撒；
（三）装饰装修垃圾在指定地点堆放，不得随处丢弃。临时放置室外的及时覆盖，堆放时间不得超过四十八小时。
数量上限 · 「不得超过四十八小时」
-/
def check_9ac9a2dbc9d8_18 := ceilingMet 48
theorem rule_9ac9a2dbc9d8_18 (actual : Nat) : check_9ac9a2dbc9d8_18 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_9ac9a2dbc9d8_18 47, check_9ac9a2dbc9d8_18 48, check_9ac9a2dbc9d8_18 49) = (true, true, false) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第二十三条　管道燃气经营者因施工、检修等非突发性原因需要临时调整供气量、降压或者暂停供气的，应当将作业时间、恢复供气的时间和影响区域，提前七十二小时予以公告或者书面通知燃气用户和燃气主管部门，并按时恢复正常供气。暂停供气的时间一般不得超过二十四小时。恢复供气的时间不得安排在当日二十二时至次日六时之间。
因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
数量上限 · 「不得超过二十四小时」
-/
def check_0a8b83b4af27_23 := ceilingMet 24
theorem rule_0a8b83b4af27_23 (actual : Nat) : check_0a8b83b4af27_23 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_0a8b83b4af27_23 23, check_0a8b83b4af27_23 24, check_0a8b83b4af27_23 25) = (true, true, false) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第三十九条　燃气经营者应当组织专业人员入户，对用户的燃烧器具及室内燃气管道等燃气设施、用气条件、用气环境进行全面检查，燃气用户应当配合。村（居）民委员会、物业服务企业应当配合燃气经营者开展入户安全检查。
管道燃气经营者应当免费为非居民用户提供每半年至少一次、居民用户每年至少一次的入户安全检查。燃气经营者应当建立完整的检查档案，检查档案保存时间不少于二年。
燃气经营者在入户安全检查中，不得要求燃气用户购买其指定的产品或者接受其提供的服务。
数量下限 · 「不少于二年」
-/
def check_0a8b83b4af27_39 := floorMet 2
theorem rule_0a8b83b4af27_39 (actual : Nat) : check_0a8b83b4af27_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0a8b83b4af27_39 1, check_0a8b83b4af27_39 2, check_0a8b83b4af27_39 3) = (false, true, true) := by decide

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文
第十七条　持卡人出租、出借本人的社会保障卡谋取利益的，人力资源和社会保障部门可以中止其社会保障卡的社会保障应用功能，并责令改正，由相关部门依职权追缴违法所得；构成犯罪的，依法追究刑事责任。
冒领、冒用、盗用他人的社会保障卡，骗取社会保险基金的，由相关部门按照职责责令退回骗取的社会保险基金，处骗取金额二倍以上五倍以下的罚款；骗取财政补贴资金的，按照有关规定处罚；构成犯罪的，依法追究刑事责任。
买卖、伪造、变造社会保障卡，买卖或者使用伪造、变造的社会保障卡，有违反治安管理行为的，由公安机关依法予以治安管理处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_60a17cdb9197_17 := scaledBand 2 5
theorem rule_60a17cdb9197_17 (base paid : Nat) :
    check_60a17cdb9197_17 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_60a17cdb9197_17 101 201, check_60a17cdb9197_17 101 202, check_60a17cdb9197_17 101 505, check_60a17cdb9197_17 101 506, check_60a17cdb9197_17 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
