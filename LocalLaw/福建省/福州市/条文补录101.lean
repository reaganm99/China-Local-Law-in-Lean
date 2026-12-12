import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文
第二十一条　 
承办单位办理代表建议、批评和意见，应当在交办之日起三个月内办理完毕并书面答复代表；需要延长时间的，应当经市人大常委会代表工作机构同意，并向代表书面说明情况；延长时间不得超过三个月。
对于下一次市人民代表大会会议召开之前不能解决、需跨年度办理的代表建议、批评和意见，承办单位应当向市人大常委会代表工作机构说明情况，经同意后转次年继续办理，并向提出建议、批评和意见的代表反馈。承办单位应当及时将继续办理结果书面答复代表；有关机关应当继续督办。
数量上限 · 「不得超过三个月」
-/
def check_a35e949f4005_21 := ceilingMet 3
theorem rule_a35e949f4005_21 (actual : Nat) : check_a35e949f4005_21 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a35e949f4005_21 2, check_a35e949f4005_21 3, check_a35e949f4005_21 4) = (true, true, false) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9a18f0e06cd7_28 := moreThanHalf
theorem rule_9a18f0e06cd7_28 (total yes : Nat) :
    check_9a18f0e06cd7_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9a18f0e06cd7_28 6 3, check_9a18f0e06cd7_28 6 4, check_9a18f0e06cd7_28 5 3, check_9a18f0e06cd7_28 5 6, check_9a18f0e06cd7_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文
第四十一条　列入常务委员会会议议程的法规案，应当将法规草案在福州人大网或者《福州日报》等媒体上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_9a18f0e06cd7_41 := floorMet 30
theorem rule_9a18f0e06cd7_41 (actual : Nat) : check_9a18f0e06cd7_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9a18f0e06cd7_41 29, check_9a18f0e06cd7_41 30, check_9a18f0e06cd7_41 31) = (false, true, true) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文
第四十三条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9a18f0e06cd7_43 := moreThanHalf
theorem rule_9a18f0e06cd7_43 (total yes : Nat) :
    check_9a18f0e06cd7_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9a18f0e06cd7_43 6 3, check_9a18f0e06cd7_43 6 4, check_9a18f0e06cd7_43 5 3, check_9a18f0e06cd7_43 5 6, check_9a18f0e06cd7_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文
第五十四条　专门委员会、常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报请福建省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_9a18f0e06cd7_54 := moreThanHalf
theorem rule_9a18f0e06cd7_54 (total yes : Nat) :
    check_9a18f0e06cd7_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9a18f0e06cd7_54 6 3, check_9a18f0e06cd7_54 6 4, check_9a18f0e06cd7_54 5 3, check_9a18f0e06cd7_54 5 6, check_9a18f0e06cd7_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文
第二十二条　市人大常委会会议表决任免议案或者任免报告，采用按表决器或者其他无记名投票的表决方式。
市人大常委会组成人员对任免议案或者任免报告可以表示赞成，可以表示反对，也可以弃权。
任免议案或者任免报告以市人大常委会全体组成人员过半数赞成通过。表决结果由会议主持人当场宣布。
任职议案或者任职报告未获通过的，不得在同一次会议上就同一人选再次表决。如果提名机关认为必要，可以向市人大常委会另一次会议作出说明，再次提出同一人选担任同一职务的任职议案或者任职报告；如果再次未获通过，不得再提名其担任同一职务。
过半数 · 「过半数」
-/
def check_06b594e3f5ab_22 := moreThanHalf
theorem rule_06b594e3f5ab_22 (total yes : Nat) :
    check_06b594e3f5ab_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_06b594e3f5ab_22 6 3, check_06b594e3f5ab_22 6 4, check_06b594e3f5ab_22 5 3, check_06b594e3f5ab_22 5 6, check_06b594e3f5ab_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文
第十条　 
常委会举行的听证会，听证人为常委会组成人员；专门委员会举行的听证会，听证人为该委员会组成人员，可以邀请常委会组成人员作为听证人；常委会工作机构举行的听证会，听证人为该工作机构的负责人，可以邀请常委会组成人员或者专门委员会组成人员作为听证人。
听证机构可以邀请市人民代表大会代表作为听证人参加听证会。
常委会组织的听证会，听证人不得少于七人；专门委员会、常委会工作机构组织的听证会，听证人不得少于五人。
数量下限 · 「不得少于七人」
-/
def check_71a1000ee845_10 := floorMet 7
theorem rule_71a1000ee845_10 (actual : Nat) : check_71a1000ee845_10 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_71a1000ee845_10 6, check_71a1000ee845_10 7, check_71a1000ee845_10 8) = (false, true, true) := by decide

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文
第十二条　听证机构按照不同观点的各方人数基本相当的原则，合理确定陈述人。陈述人的人数一般不少于十人，最多不超过二十人。
机构确定陈述人后，应当于听证会举行的七日前通知陈述人，并提供法规案文本和听证内容说明，告知有关注意事项。
数量下限 · 「不少于十人」
-/
def check_71a1000ee845_12 := floorMet 10
theorem rule_71a1000ee845_12 (actual : Nat) : check_71a1000ee845_12 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_71a1000ee845_12 9, check_71a1000ee845_12 10, check_71a1000ee845_12 11) = (false, true, true) := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文
第十三条　市人民代表大会会议有三分之二以上代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_89354d4785b3_13 := fractionMin 2 3
theorem rule_89354d4785b3_13 (total part : Nat) :
    check_89354d4785b3_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_89354d4785b3_13 3 1, check_89354d4785b3_13 3 2, check_89354d4785b3_13 3 3, check_89354d4785b3_13 0 0, check_89354d4785b3_13 3 4) =
    (false, true, true, false, false) := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文
第十六条　主席团会议有三分之二以上的主席团成员出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_89354d4785b3_16 := fractionMin 2 3
theorem rule_89354d4785b3_16 (total part : Nat) :
    check_89354d4785b3_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_89354d4785b3_16 3 1, check_89354d4785b3_16 3 2, check_89354d4785b3_16 3 3, check_89354d4785b3_16 0 0, check_89354d4785b3_16 3 4) =
    (false, true, true, false, false) := by decide

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文
第十三条　 
县(市、区)、乡(镇)农民技术员的基础理论水平应当达到中专或相应中专水平；村农民技术员必须接受初等农业技术教育。
中、高级技术人员每年脱产研修本专业业务时间应当不少于12天，初级技术人员不少于7天。继续教育情况应当作为专业技术人员考核、聘任和晋升的条件之一。
数量下限 · 「不少于12天」
-/
def check_10ebe3a58610_13 := floorMet 12
theorem rule_10ebe3a58610_13 (actual : Nat) : check_10ebe3a58610_13 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_10ebe3a58610_13 11, check_10ebe3a58610_13 12, check_10ebe3a58610_13 13) = (false, true, true) := by decide

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文
第二十二条　于山、乌山、屏山之间视线走廊宽度为一百米，视线走廊之内的建筑高度不得超过二十四米，围合范围内的其他区域、历史城区内白马河沿线建筑高度不得超过四十八米。闽江北岸解放大桥青年会广场周边区域建筑高度不得超过十八米，闽江南岸应当凸显烟台山山体轮廓特征。
违反前款规定高度的建筑物，以及现有严重影响于山、乌山、屏山山体景观风貌的建筑物，应当按照历史文化名城保护规划的要求，依法进行整治。
数量上限 · 「不得超过二十四米」
-/
def check_25f57fdafde8_22 := ceilingMet 24
theorem rule_25f57fdafde8_22 (actual : Nat) : check_25f57fdafde8_22 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_25f57fdafde8_22 23, check_25f57fdafde8_22 24, check_25f57fdafde8_22 25) = (true, true, false) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第十二条　各类建设项目应当按照国家规定和园林绿化规划留足绿化用地，其绿地率按下列比例确定：
（一）建设项目（除道路、工业项目外）位于三环路以内的，不低于百分之三十；位于三环路以外城区的，不低于百分之三十五；
（二）马尾区及各县（市）建设项目（除道路、工业项目外）位于旧城区的，不低于百分之三十；位于新建区的，不低于百分之三十五；
（三）红线宽度大于五十米的道路，不低于百分之三十；红线宽度在四十米以上五十米以下的道路，不低于百分之二十五；红线宽度在四十米以下的道路，不低于百分之二十；
（四）工业项目为百分之十五以上百分之二十以下；
（五）公园绿化用地面积不低于其陆地面积的百分之七十；
（六）园林苗圃、花圃的绿化用地面积不低于城市建成区面积的百分之二。
除前款规定外的其他建设项目的绿地率，国家、省已有规定的，从其规定。
城乡规划主管部门审批建设项目时，应当按照第一款规定的比例核实绿化用地面积，未达到要求的，不得核发规划许可证。
比例下限 · 「不低于百分之二十五」
-/
def check_29311054c9b5_12 := fractionMin 25 100
theorem rule_29311054c9b5_12 (total part : Nat) :
    check_29311054c9b5_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_29311054c9b5_12 100 24, check_29311054c9b5_12 100 25, check_29311054c9b5_12 100 26, check_29311054c9b5_12 0 0, check_29311054c9b5_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第十八条　绿化建设费用，应当列入各项建设项目总投资。高层建筑不得低于土建工程总投资的百分之一，非高层建筑不得低于百分之二。
比例下限 · 「不得低于百分之二」
-/
def check_29311054c9b5_18 := fractionMin 2 100
theorem rule_29311054c9b5_18 (total part : Nat) :
    check_29311054c9b5_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 100 * part = 0 :=
  fraction_min_gap 2 100 total part
example : (check_29311054c9b5_18 100 1, check_29311054c9b5_18 100 2, check_29311054c9b5_18 100 3, check_29311054c9b5_18 0 0, check_29311054c9b5_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文
第二十五条　 
违反本办法，有下列情形之一，经劝阻拒不改正的，视情节轻重，予以吊销《温泉取用证》、封井或处以五千元以下罚款处罚；各项行政处罚可以单独或者合并适用。
(一)过量开采或浪费温泉的；
(二)拒装计量水表、用人为方法使水表慢行或故意破坏计量水表的；
(三)不缴纳温泉开采费或资源费，在缴纳滞纳金满一个月仍拒不缴纳的。
罚款上限 · 「五千元以下罚款」
-/
def check_dd06532b5e90_25 := ceilingMet 500000
theorem rule_dd06532b5e90_25 (actual : Nat) : check_dd06532b5e90_25 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_dd06532b5e90_25 499999, check_dd06532b5e90_25 500000, check_dd06532b5e90_25 500001) = (true, true, false) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第二十一条　城乡规划在报批前，组织编制单位应当将规划草案予以公告，广泛征求专家和公众意见。公告时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_563a7d952d40_21 := floorMet 30
theorem rule_563a7d952d40_21 (actual : Nat) : check_563a7d952d40_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_563a7d952d40_21 29, check_563a7d952d40_21 30, check_563a7d952d40_21 31) = (false, true, true) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第三十二条　选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证有效期为一年，建设单位或者个人申请延期的，应当在期限届满三十日前向原审批机关申请延期一次，延长期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_563a7d952d40_32 := ceilingMet 1
theorem rule_563a7d952d40_32 (actual : Nat) : check_563a7d952d40_32 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_563a7d952d40_32 0, check_563a7d952d40_32 1, check_563a7d952d40_32 2) = (true, true, false) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第四十六条　经依法审定的修建性详细规划，以及在取得建设工程规划许可时确定的建设工程设计方案的总平面图，不得擅自修改。确需修改的，城乡规划主管部门应当将原修建性详细规划、建设工程设计方案的总平面图及其修改方案、申请听证的期限以公示的形式告知利害关系人，公示时间不得少于七日；利害关系人申请听证的，城乡规划主管部门应当举行听证，并将听证的时间和地点进行公告。
城乡规划主管部门同意修改总平面图的，应当重新核发建设工程规划许可证，并修正建筑红线图、建筑设计平面图等规划材料。
数量下限 · 「不得少于七日」
-/
def check_563a7d952d40_46 := floorMet 7
theorem rule_563a7d952d40_46 (actual : Nat) : check_563a7d952d40_46 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_563a7d952d40_46 6, check_563a7d952d40_46 7, check_563a7d952d40_46 8) = (false, true, true) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第五十二条　建设单位未按要求在建设工地明显位置公示建设项目的建设工程规划总平面图及其主要规划技术指标的，责令限期改正；逾期未改正的，处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_563a7d952d40_52 := ceilingMet 1000000
theorem rule_563a7d952d40_52 (actual : Nat) : check_563a7d952d40_52 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_563a7d952d40_52 999999, check_563a7d952d40_52 1000000, check_563a7d952d40_52 1000001) = (true, true, false) := by decide

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文
第二十七条　城市排水设施发生突发性故障时，城市排水设施行政主管部门要及时组织抢修；抢修时，有关部门应当配合，保证抢修及时进行。
排水设施的正常维护需要排水户暂停排水的，城市排水设施行政主管部门应提前七日向排水户公告。排水户应当按照公告要求暂停排水。
提前量 · 「提前七日」
-/
def check_148c18c0bd02_27 := leadDifference 7
theorem rule_148c18c0bd02_27 (actual : Nat) : check_148c18c0bd02_27 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_148c18c0bd02_27 6, check_148c18c0bd02_27 7, check_148c18c0bd02_27 8) = (-1, 0, 1) := by decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文
第二十条　 
违反本规定，擅自在广播电视传输线路上接挂收听、收视设备的，由广播电视主管部门责令改正，可以没收其从事违法活动的专用工具、设备，并对个人处以二千元以下的罚款，对单位处以一万元以下的罚款。
罚款上限 · 「二千元以下的罚款」
-/
def check_30e244866e2f_20 := ceilingMet 200000
theorem rule_30e244866e2f_20 (actual : Nat) : check_30e244866e2f_20 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_30e244866e2f_20 199999, check_30e244866e2f_20 200000, check_30e244866e2f_20 200001) = (true, true, false) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第二十七条　商业广告版面闲置时间不得超过十五日；逾期闲置的，应当按照相关规定临时设置公益广告。
数量上限 · 「不得超过十五日」
-/
def check_b3f0046e0a4e_27 := ceilingMet 15
theorem rule_b3f0046e0a4e_27 (actual : Nat) : check_b3f0046e0a4e_27 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_b3f0046e0a4e_27 14, check_b3f0046e0a4e_27 15, check_b3f0046e0a4e_27 16) = (true, true, false) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第十一条　水工程保修期不得低于一年。在保修期内出现工程质量问题，施工单位应当负责维修，所需费用由责任方承担。
数量下限 · 「不得低于一年」
-/
def check_2a1923a44b40_11 := floorMet 1
theorem rule_2a1923a44b40_11 (actual : Nat) : check_2a1923a44b40_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_2a1923a44b40_11 0, check_2a1923a44b40_11 1, check_2a1923a44b40_11 2) = (false, true, true) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第二十八条　违反本条例第八条规定，由水行政主管部门责令停止施工，没收勘测、设计、施工、检测、监理单位的违法所得，可以由有关行政主管部门处以违法所得的一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2a1923a44b40_28 := scaledBand 1 3
theorem rule_2a1923a44b40_28 (base paid : Nat) :
    check_2a1923a44b40_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2a1923a44b40_28 101 100, check_2a1923a44b40_28 101 101, check_2a1923a44b40_28 101 303, check_2a1923a44b40_28 101 304, check_2a1923a44b40_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第三十一条　违反本条例第十七条规定，移动或者损坏水工程管理范围标志的，管理单位应当责令停止违法行为，恢复原状，赔偿损失，由水行政主管部门处以五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_2a1923a44b40_31 := ceilingMet 50000
theorem rule_2a1923a44b40_31 (actual : Nat) : check_2a1923a44b40_31 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_2a1923a44b40_31 49999, check_2a1923a44b40_31 50000, check_2a1923a44b40_31 50001) = (true, true, false) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文
第十八条　进行供油、供电、供水、维修、过驳、船舶污染物收集等作业的船舶需要在码头并靠的，并靠宽度不得超过该码头的前沿停泊水域宽度。
船舶并靠时，不得危及其他船舶和港口设施的安全，不得影响附近水域的通航环境。
在闽江口内港区锚地并靠的船舶总宽度不得超过三十米。
数量上限 · 「不得超过三十米」
-/
def check_229fb5a4feb6_18 := ceilingMet 30
theorem rule_229fb5a4feb6_18 (actual : Nat) : check_229fb5a4feb6_18 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_229fb5a4feb6_18 29, check_229fb5a4feb6_18 30, check_229fb5a4feb6_18 31) = (true, true, false) := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文
第三十一条　生产、销售消防产品应当建立生产、销售记录。记录的保存期限不得少于二年。
消防产品维修单位应当保证维修后的产品符合国家有关标准，并在维修后的产品上张贴维修标识，标明维修单位、日期和安全使用期等规定内容。
数量下限 · 「不得少于二年」
-/
def check_31bbeea1599a_31 := floorMet 2
theorem rule_31bbeea1599a_31 (actual : Nat) : check_31bbeea1599a_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_31bbeea1599a_31 1, check_31bbeea1599a_31 2, check_31bbeea1599a_31 3) = (false, true, true) := by decide

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文
第二条　在本市行政区域内从事湿地保护、修复、利用以及相关管理活动，适用本办法。
本办法所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。
数量上限 · 「不超过六米」
-/
def check_39f63e2f1184_2 := ceilingMet 6
theorem rule_39f63e2f1184_2 (actual : Nat) : check_39f63e2f1184_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_39f63e2f1184_2 5, check_39f63e2f1184_2 6, check_39f63e2f1184_2 7) = (true, true, false) := by decide

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文
第三十二条　国家湿地公园、省级湿地公园的建设和管理，按照国家和省有关规定执行。
在一般湿地范围内，湿地率不低于百分之五十，并具备下列条件之一的，可以申请建立市级、县级湿地公园：
（一）湿地生态系统在本行政区域范围内具有典型性、代表性；
（二）湿地生物多样性丰富，具有重要科学研究价值，能够在保护湿地野生生物方面发挥重要作用；
（三）自然景观优美、能够保持湿地生态完整，适宜开展游览休闲、湿地科普宣传教育等活动。
市级湿地公园的面积不低于十五公顷，县级湿地公园的面积不低于十公顷。
市级、县级湿地公园认定管理办法由市人民政府制定。
比例下限 · 「不低于百分之五十」
-/
def check_39f63e2f1184_32 := fractionMin 50 100
theorem rule_39f63e2f1184_32 (total part : Nat) :
    check_39f63e2f1184_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_39f63e2f1184_32 100 49, check_39f63e2f1184_32 100 50, check_39f63e2f1184_32 100 51, check_39f63e2f1184_32 0 0, check_39f63e2f1184_32 100 101) =
    (false, true, true, false, false) := by decide

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文
第十三条　 
燃气经营企业停业，应当提前30天向燃气行政主管部门提出书面报告，同时负责为用户办理转移供气手续后，按照规定办理停业手续。
提前量 · 「提前30天」
-/
def check_101afdfa5aa6_13 := leadDifference 30
theorem rule_101afdfa5aa6_13 (actual : Nat) : check_101afdfa5aa6_13 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_101afdfa5aa6_13 29, check_101afdfa5aa6_13 30, check_101afdfa5aa6_13 31) = (-1, 0, 1) := by decide

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文
第二十条　 
管道燃气经营企业进行停气、降压作业后，不得在夜间21时至凌晨6时恢复供气。除紧急事故外，停气、恢复供气应提前48小时通知用户。
提前量 · 「提前48小时」
-/
def check_101afdfa5aa6_20 := leadDifference 48
theorem rule_101afdfa5aa6_20 (actual : Nat) : check_101afdfa5aa6_20 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_101afdfa5aa6_20 47, check_101afdfa5aa6_20 48, check_101afdfa5aa6_20 49) = (-1, 0, 1) := by decide

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文
第十五条　中考、高考期间，市、县（市）生态环境主管部门可以根据同级人民政府授权，划定限制产生环境噪声污染的区域和时间，并提前七日向社会公告。
提前量 · 「提前七日」
-/
def check_64e94754a8af_15 := leadDifference 7
theorem rule_64e94754a8af_15 (actual : Nat) : check_64e94754a8af_15 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_64e94754a8af_15 6, check_64e94754a8af_15 7, check_64e94754a8af_15 8) = (-1, 0, 1) := by decide

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文
第十七条　 
私营企业工会开展活动一般在非生产时间进行，确需占用生产时间的，应当事先征得企业同意，职工参加工会活动的，其工资和福利待遇不受影响。
职工会主席、副主席从事工会工作占用生产时间的，每月不超过三个工作日。需要超过的，应当征得企业同意。
数量上限 · 「不超过三个工作日」
-/
def check_5fb2c26f7de6_17 := ceilingMet 3
theorem rule_5fb2c26f7de6_17 (actual : Nat) : check_5fb2c26f7de6_17 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_5fb2c26f7de6_17 2, check_5fb2c26f7de6_17 3, check_5fb2c26f7de6_17 4) = (true, true, false) := by decide

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文
第二十条　 
外商投资企业发生年度亏损，可以用下一纳税年度的所得弥补；下一纳税年度的所得额不足弥补的，可以逐年延续弥补，但最长不得超过五年。
数量上限 · 「最长不得超过五年」
-/
def check_de5e858c9b1f_20 := ceilingMet 5
theorem rule_de5e858c9b1f_20 (actual : Nat) : check_de5e858c9b1f_20 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_de5e858c9b1f_20 4, check_de5e858c9b1f_20 5, check_de5e858c9b1f_20 6) = (true, true, false) := by decide

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文
第二十七条　对达到法定退休年龄但未满六十周岁的人员参与老年教育活动的，可以参照本规定执行。
未满周岁 · 「未满六十周岁」
-/
def check_d7bf4fdee09a_27 := younger 60
theorem rule_d7bf4fdee09a_27 (actual : Nat) : check_d7bf4fdee09a_27 actual = true ↔ 0 < 60 - actual :=
  younger_gap 60 actual
example : (check_d7bf4fdee09a_27 59, check_d7bf4fdee09a_27 60, check_d7bf4fdee09a_27 61) = (true, false, false) := by decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第八条　 供电企业的用电检查人员对供用电设施进行用电安全检查时，不得少于二人，并且应当出示《用电检查证》。用户应当配合检查，提供方便。
数量下限 · 「不得少于二人」
-/
def check_3bb53ac0bd19_8 := floorMet 2
theorem rule_3bb53ac0bd19_8 (actual : Nat) : check_3bb53ac0bd19_8 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3bb53ac0bd19_8 1, check_3bb53ac0bd19_8 2, check_3bb53ac0bd19_8 3) = (false, true, true) := by decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第十六条　 
实际窃电时间无法查明，并且窃电用户也无法证明窃电时间的，窃电日数至少以一百八十天计算，最长不超过二年。窃电时间以发现窃电之日起向前推算。
每日窃电时间，照明用户按照六小时计算；其他电力用户按照十二小时计算。
数量上限 · 「不超过二年」
-/
def check_3bb53ac0bd19_16 := ceilingMet 2
theorem rule_3bb53ac0bd19_16 (actual : Nat) : check_3bb53ac0bd19_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_3bb53ac0bd19_16 1, check_3bb53ac0bd19_16 2, check_3bb53ac0bd19_16 3) = (true, true, false) := by decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第十八条　 违反本条例规定窃电的，由电力行政管理部门责令停止违法行为，追缴电费并处应交电费二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_3bb53ac0bd19_18 := scaledBand 2 5
theorem rule_3bb53ac0bd19_18 (base paid : Nat) :
    check_3bb53ac0bd19_18 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_3bb53ac0bd19_18 101 201, check_3bb53ac0bd19_18 101 202, check_3bb53ac0bd19_18 101 505, check_3bb53ac0bd19_18 101 506, check_3bb53ac0bd19_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第二十二条　 
供电企业未按规定对用户中断用电的，由电力行政管理部门责令其改正，给予警告，并处在停电时间内用户可能用电量电费的二倍以上五倍以下的罚款；给用户造成损失的，应当承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_3bb53ac0bd19_22 := scaledBand 2 5
theorem rule_3bb53ac0bd19_22 (base paid : Nat) :
    check_3bb53ac0bd19_22 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_3bb53ac0bd19_22 101 201, check_3bb53ac0bd19_22 101 202, check_3bb53ac0bd19_22 101 505, check_3bb53ac0bd19_22 101 506, check_3bb53ac0bd19_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文
第三十二条　 
外商投资企业发生年度亏损，可以用下一个纳税年度的所得弥补；下一个纳税年度的所得额不足弥补的，可以逐年延续弥补，但最长不得超过5年。
数量上限 · 「最长不得超过5年」
-/
def check_30687452a989_32 := ceilingMet 5
theorem rule_30687452a989_32 (actual : Nat) : check_30687452a989_32 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_30687452a989_32 4, check_30687452a989_32 5, check_30687452a989_32 6) = (true, true, false) := by decide

end LocalLaw.Supplement
