import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第十七条　供热企业应当按照供用热合同约定，按时、连续、稳定供热，不得擅自中断或者停止供热。
在采暖期内，因特殊原因需要连续停止供热超过二十四小时的，供热企业应当提前二日告知热用户；因突发事故不能正常供热的，供热企业应当及时组织抢修，并告知受影响区域的热用户，同时向供热主管部门报告。
提前量 · 「提前二日」
-/
def check_bc7809cddabc_17 := leadDifference 2
theorem rule_bc7809cddabc_17 (actual : Nat) : check_bc7809cddabc_17 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_bc7809cddabc_17 1, check_bc7809cddabc_17 2, check_bc7809cddabc_17 3) = (-1, 0, 1) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文
第三十条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fa0e2ee84748_30 := moreThanHalf
theorem rule_fa0e2ee84748_30 (total yes : Nat) :
    check_fa0e2ee84748_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa0e2ee84748_30 6 3, check_fa0e2ee84748_30 6 4, check_fa0e2ee84748_30 5 3, check_fa0e2ee84748_30 5 6, check_fa0e2ee84748_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文
第三十八条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，法制委员会向常务委员会全体会议作地方性法规草案修改稿修改情况的说明。
过半数 · 「过半数」
-/
def check_fa0e2ee84748_38 := moreThanHalf
theorem rule_fa0e2ee84748_38 (total yes : Nat) :
    check_fa0e2ee84748_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa0e2ee84748_38 6 3, check_fa0e2ee84748_38 6 4, check_fa0e2ee84748_38 5 3, check_fa0e2ee84748_38 5 6, check_fa0e2ee84748_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文
第三十九条　经常务委员会会议一次审议即交付表决的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见和社会各方面提出的意见对地方性法规案进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_fa0e2ee84748_39 := moreThanHalf
theorem rule_fa0e2ee84748_39 (total yes : Nat) :
    check_fa0e2ee84748_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa0e2ee84748_39 6 3, check_fa0e2ee84748_39 6 4, check_fa0e2ee84748_39 5 3, check_fa0e2ee84748_39 5 6, check_fa0e2ee84748_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文
第五十二条　地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_fa0e2ee84748_52 := moreThanHalf
theorem rule_fa0e2ee84748_52 (total yes : Nat) :
    check_fa0e2ee84748_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa0e2ee84748_52 6 3, check_fa0e2ee84748_52 6 4, check_fa0e2ee84748_52 5 3, check_fa0e2ee84748_52 5 6, check_fa0e2ee84748_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第二十七条　按照国家规定需要有关部门审批或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关主管部门审批或者核准前，应当持建设项目选址意见书申报表、标明拟选址位置的项目区位图和地形图等材料，向城乡规划主管部门申请核发建设项目选址意见书。   
建设项目选址意见书的有效期为一年。有效期内未取得建设项目批准或者核准文件的，申请人可以在期限届满三十日前向原核发机关申请延期，经批准可以延期一次，延期期限不得超过一年。有效期届满或者未获得延期批准的，建设项目选址意见书自行失效。
数量上限 · 「不得超过一年」
-/
def check_9565b474d907_27 := ceilingMet 1
theorem rule_9565b474d907_27 (actual : Nat) : check_9565b474d907_27 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9565b474d907_27 0, check_9565b474d907_27 1, check_9565b474d907_27 2) = (true, true, false) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第三十四条　在菏泽市城市总体规划、县城总体规划、镇总体规划确定的建设用地范围内，使用国有土地进行建设活动的,以划拨方式提供国有土地使用权的建设项目，建设单位应当持有关部门批准、核准、备案文件和建设项目选址意见书，向城乡规划主管部门申请办理建设用地规划许可证;以出让方式取得国有土地使用权的建设项目，建设单位和个人应当持建设项目批准、核准、备案文件和国有土地使用权出让合同等材料，向城乡规划主管部门申请办理建设用地规划许可证。建设用地规划许可证应当附规划条件、用地红线图等材料。
建设用地规划许可证的有效期为一年。有效期内未取得土地使用权属证明文件的，申请人应当在期限届满三十日前向原核发机关提出延期申请，经批准可以延期一次，期限不得超过一年；有效期届满或者未获得延期批准的，建设用地规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_9565b474d907_34 := ceilingMet 1
theorem rule_9565b474d907_34 (actual : Nat) : check_9565b474d907_34 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9565b474d907_34 0, check_9565b474d907_34 1, check_9565b474d907_34 2) = (true, true, false) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第三十七条　有下列情形之一的，经批准的建设工程设计方案不得调整，国家有关强制性规范发生变化的除外：
1.  容积率或者建筑密度高于原批准建设工程设计方案的；
2.  绿地率低于原批准建设工程设计方案的；
（三）建筑物已回迁或者预售的；
（四）建设单位在该规划地段内有违法建设行为且未处理完毕的。
建设工程设计方案确需调整的，城乡规划主管部门应当在批准前将调整申请、调整内容在政府（部门）网站、主要新闻媒体、建设工程现场醒目位置进行公示，公示时间不得少于七日。因调整建设工程设计方案给利害关系人合法权益造成损失的，应当依法给予补偿。
数量下限 · 「不得少于七日」
-/
def check_9565b474d907_37 := floorMet 7
theorem rule_9565b474d907_37 (actual : Nat) : check_9565b474d907_37 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_9565b474d907_37 6, check_9565b474d907_37 7, check_9565b474d907_37 8) = (false, true, true) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第三十八条　建设工程规划许可证有效期为一年。有效期内未取得建筑工程施工许可证的，应当在期限届满三十日前，向原核发机关申请延期，经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定期限内未取得建筑工程施工许可证的，建设工程规划许可证自行失效。
需要分期建设的项目，建设单位和个人应当提供分期建设计划，经城乡规划主管部门审查同意后，可以分期办理建设工程规划许可证。
分期建设计划应当包括分期建设的批次、用地范围、建设规模和配套设施等内容，并确定同步建设的基础设施和公共服务设施的建设时序。
数量上限 · 「不得超过一年」
-/
def check_9565b474d907_38 := ceilingMet 1
theorem rule_9565b474d907_38 (actual : Nat) : check_9565b474d907_38 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9565b474d907_38 0, check_9565b474d907_38 1, check_9565b474d907_38 2) = (true, true, false) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第四十一条　在城乡规划区内进行临时建设的，建设单位和个人应当持土地使用的有关证明文件、建设项目相关批准文件、建设工程设计方案等材料向城乡规划主管部门申请核发临时建设工程规划许可证。临时建设影响近期建设规划或者控制性详细规划实施以及交通、市容、安全的，不得办理临时建设工程规划许可证。
临时建筑不得超过二层，高度不得超过八米，确因公共利益需要的除外。临时建筑应当在临时建设工程规划许可证的有效期届满前自行拆除，并清理场地。
数量上限 · 「不得超过八米」
-/
def check_9565b474d907_41 := ceilingMet 8
theorem rule_9565b474d907_41 (actual : Nat) : check_9565b474d907_41 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_9565b474d907_41 7, check_9565b474d907_41 8, check_9565b474d907_41 9) = (true, true, false) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第四十七条　 乡村建设规划许可证有效期一年。自核发之日起，一年内未开工建设的，建设单位和个人或者村民应当在期限届满三十日前向原核发机关申请延期，经批准可以延期一次，期限不得超过一年；超出规定期限或者未获得延期批准的，乡村建设规划许可证自行失效。
县人民政府城乡规划主管部门、镇（乡）人民政府不得在城乡规划确定的建设用地范围以外作出乡村建设规划许可。
数量上限 · 「不得超过一年」
-/
def check_9565b474d907_47 := ceilingMet 1
theorem rule_9565b474d907_47 (actual : Nat) : check_9565b474d907_47 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9565b474d907_47 0, check_9565b474d907_47 1, check_9565b474d907_47 2) = (true, true, false) := by decide

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文
第三十七条　违反本条例第二十六条、第二十七条第一款规定，有下列情形之一的，责令停止侵害，可以并处罚款；造成损失的，应当赔偿；应当给予治安管理处罚的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：
（一）损坏城市树木花草或者绿化设施的，处以被损坏物评估价值一倍以上三倍以下的罚款；
（二）擅自砍伐城市树木的，处以树木赔偿费三倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_599dd72c644a_37 := scaledBand 1 3
theorem rule_599dd72c644a_37 (base paid : Nat) :
    check_599dd72c644a_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_599dd72c644a_37 101 100, check_599dd72c644a_37 101 101, check_599dd72c644a_37 101 303, check_599dd72c644a_37 101 304, check_599dd72c644a_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文
第三十一条　设置大型户外广告，应当征得城市管理行政主管部门同意后，按照有关规定办理审批手续。
户外广告设施应当设置不少于百分之三十的公益广告。户外广告设施空置的，设置人应当临时设置公益广告。
对陈旧毁损、色彩剥蚀等影响城镇容貌的户外广告，设置人应当及时整修、清洗或者更换；对有安全隐患的，设置人应当加固或者拆除；对超过批准时限或者失去使用价值的，设置人应当及时拆除。
比例下限 · 「不少于百分之三十」
-/
def check_8a8b041c14cb_31 := fractionMin 30 100
theorem rule_8a8b041c14cb_31 (total part : Nat) :
    check_8a8b041c14cb_31 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_8a8b041c14cb_31 100 29, check_8a8b041c14cb_31 100 30, check_8a8b041c14cb_31 100 31, check_8a8b041c14cb_31 0 0, check_8a8b041c14cb_31 100 101) =
    (false, true, true, false, false) := by decide

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文
第三十一条　符合省规定的产生含挥发性有机物废气的活动，应当在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取其他措施实现废气达标排放。
使用挥发性有机溶剂的工业企业应当建立管理台账，如实记录生产原料、辅料的使用量、废弃量、去向和挥发性有机物含量。管理台账保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_27cc98f88101_31 := floorMet 5
theorem rule_27cc98f88101_31 (actual : Nat) : check_27cc98f88101_31 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_27cc98f88101_31 4, check_27cc98f88101_31 5, check_27cc98f88101_31 6) = (false, true, true) := by decide

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文
第十九条　有本条例第六条第七项行为的，由城市管理行政主管部门责令改正；拒不改正的，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_a34fb5399ec2_19 := ceilingMet 20000
theorem rule_a34fb5399ec2_19 (actual : Nat) : check_a34fb5399ec2_19 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_a34fb5399ec2_19 19999, check_a34fb5399ec2_19 20000, check_a34fb5399ec2_19 20001) = (true, true, false) := by decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文
第二十六条　城市、镇（乡）污水集中处理设施的运营单位应当取得排污许可证。向城市、镇（乡）污水集中处理设施排放水污染物，应当符合水污染物排放标准。城市、镇（乡）污水集中处理设施的运营单位外排污染物应当符合排污许可证规定的排放种类、浓度、总量和排放去向等要求。
城市、镇（乡）污水集中处理设施的运营单位或者污泥处理处置单位应当安全处理处置污泥，保证处理处置后的污泥符合国家有关标准，对产生的污泥以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并建立台账，向城镇排水主管部门和生态环境主管部门报告。原始记录保存不得少于五年。
城市、镇（乡）污水集中处理设施的运营单位应当保证城市、镇（乡）污水集中处理设施正常运行，不得擅自停运。因设施检修、维护等原因需要停运或者部分停运的，应当在九十个工作日前向城镇排水主管部门和生态环境主管部门报告；发生事故或者其他突发性事件，应当及时采取应急处理措施并向城镇排水主管部门和生态环境主管部门报告；因故可能对排水造成严重影响的，应当采取应急处理措施，并向社会公告。
数量下限 · 「不得少于五年」
-/
def check_0556c9396557_26 := floorMet 5
theorem rule_0556c9396557_26 (actual : Nat) : check_0556c9396557_26 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_0556c9396557_26 4, check_0556c9396557_26 5, check_0556c9396557_26 6) = (false, true, true) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第十条　业主委员会一般由五至十一人的单数组成，每届任期不超过五年，可以连选连任。具体人数、任期由业主大会议事规则约定。业主委员会成员在业主中选举产生，业主委员会主任、副主任在业主委员会成员中推选产生。
分期开发建设的住宅小区，先期开发部分符合业主大会成立条件的，可以成立业主大会、选举产生业主委员会。首次业主大会会议应当根据分期开发的物业面积和进度等因素，在业主大会议事规则中明确增补业主委员会成员的办法。
数量上限 · 「不超过五年」
-/
def check_1eda1e2d04f7_10 := ceilingMet 5
theorem rule_1eda1e2d04f7_10 (actual : Nat) : check_1eda1e2d04f7_10 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_1eda1e2d04f7_10 4, check_1eda1e2d04f7_10 5, check_1eda1e2d04f7_10 6) = (true, true, false) := by decide

end LocalLaw.Supplement
