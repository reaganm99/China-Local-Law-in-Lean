import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_661ebb005e7d_21 := moreThanHalf
theorem rule_661ebb005e7d_21 (total yes : Nat) :
    check_661ebb005e7d_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_661ebb005e7d_21 6 3, check_661ebb005e7d_21 6 4, check_661ebb005e7d_21 5 3, check_661ebb005e7d_21 5 6, check_661ebb005e7d_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第二十五条　拟提请常务委员会会议审议的法规草案，应当在常务委员会会议举行的十五日前报送常务委员会，常务委员会工作机构应当及时送交有关专门委员会。未能提前十五日报送的，一般不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，应当在会议举行的七日前将法规草案以及说明等相关材料发给常务委员会组成人员。
提前量 · 「提前十五日」
-/
def check_661ebb005e7d_25 := leadDifference 15
theorem rule_661ebb005e7d_25 (actual : Nat) : check_661ebb005e7d_25 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_661ebb005e7d_25 14, check_661ebb005e7d_25 15, check_661ebb005e7d_25 16) = (-1, 0, 1) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第三十三条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等在《三峡日报》、宜昌人大网上向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
常务委员会工作机构应当将法规草案发送下级人民代表大会常务委员会、相关领域的市人民代表大会代表以及有关部门、团体、组织和专家征求意见。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_661ebb005e7d_33 := floorMet 30
theorem rule_661ebb005e7d_33 (actual : Nat) : check_661ebb005e7d_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_661ebb005e7d_33 29, check_661ebb005e7d_33 30, check_661ebb005e7d_33 31) = (false, true, true) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第四十条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_661ebb005e7d_40 := moreThanHalf
theorem rule_661ebb005e7d_40 (total yes : Nat) :
    check_661ebb005e7d_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_661ebb005e7d_40 6 3, check_661ebb005e7d_40 6 4, check_661ebb005e7d_40 5 3, check_661ebb005e7d_40 5 6, check_661ebb005e7d_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第五十条　常务委员会报请省人民代表大会常务委员会批准地方性法规，应当提供法规文本、法规说明和必要的参阅资料。
地方性法规经批准后，常务委员会发布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
地方性法规经批准后，常务委员会工作机构应当及时将常务委员会公告和法规文本在常务委员会公报、《三峡日报》和宜昌人大网上刊登。
数量下限 · 「不得少于六十日」
-/
def check_661ebb005e7d_50 := floorMet 60
theorem rule_661ebb005e7d_50 (actual : Nat) : check_661ebb005e7d_50 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_661ebb005e7d_50 59, check_661ebb005e7d_50 60, check_661ebb005e7d_50 61) = (false, true, true) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第十六条　召开业主大会会议，业主委员会应当于会议召开十五日前通知全体业主，将会议议题及其具体内容、时间、地点、召开方式等在住宅小区内显著位置公布，并报住宅小区所在地的居（村）民委员会。居（村）民委员会应当派代表列席会议。
业主大会会议不得就已公布议题以外的事项进行表决。
业主大会会议结束后，业主委员会应当将业主大会会议投票表决情况和相关材料报送街道办事处、乡镇人民政府、居（村）民委员会，并在住宅小区内显著位置公布，公布期限不少于七日。
数量下限 · 「不少于七日」
-/
def check_e2d60c21cc54_16 := floorMet 7
theorem rule_e2d60c21cc54_16 (actual : Nat) : check_e2d60c21cc54_16 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_e2d60c21cc54_16 6, check_e2d60c21cc54_16 7, check_e2d60c21cc54_16 8) = (false, true, true) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第十七条　业主委员会由业主大会选举产生，依法履行法律、法规规定的职责和业主大会赋予的职责，并接受业主大会的监督。
业主委员会任期自选举产生之日起计算，每届不超过五年，可以连选连任。业主委员会委员、候补委员任期与业主委员会任期相同。
数量上限 · 「不超过五年」
-/
def check_e2d60c21cc54_17 := ceilingMet 5
theorem rule_e2d60c21cc54_17 (actual : Nat) : check_e2d60c21cc54_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_e2d60c21cc54_17 4, check_e2d60c21cc54_17 5, check_e2d60c21cc54_17 6) = (true, true, false) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第二十二条　业主委员会会议由主任召集和主持，主任因故不能履行职责的，可以委托副主任召集和主持。业主委员会会议应当有过半数的委员出席，作出的决定必须经全体委员半数以上同意。
业主委员会主任、副主任无正当理由不召集业主委员会会议的，业主委员会其他委员或者业主可以请求街道办事处、乡镇人民政府责令限期召集；逾期仍未召集的，由街道办事处、乡镇人民政府组织召集，并重新推选业主委员会主任、副主任。
业主委员会应当于会议召开七日前，在住宅小区内显著位置公布会议议题及其具体内容、时间、地点。
过半数 · 「过半数」
-/
def check_e2d60c21cc54_22 := moreThanHalf
theorem rule_e2d60c21cc54_22 (total yes : Nat) :
    check_e2d60c21cc54_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e2d60c21cc54_22 6 3, check_e2d60c21cc54_22 6 4, check_e2d60c21cc54_22 5 3, check_e2d60c21cc54_22 5 6, check_e2d60c21cc54_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第二十四条　业主委员会应当在住宅小区内显著位置向业主公布下列资料和情况：
（一）管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；
（二）业主委员会委员、候补委员名单；
（三）物业服务合同；
（四）住宅专项维修资金的筹集、使用情况；
（五）业主共有部分的使用和经营收益情况；
（六）占用业主共有的道路或者其他场地用于停放车辆的车位使用情况；
（七）法律、法规规定的其他资料和情况。
前款第四项至第六项情况应当每年至少公布一次，公布期限不少于一个月。业主委员会未公布前款资料和情况的，街道办事处、乡镇人民政府应当责令其公布。
数量下限 · 「不少于一个月」
-/
def check_e2d60c21cc54_24 := floorMet 1
theorem rule_e2d60c21cc54_24 (actual : Nat) : check_e2d60c21cc54_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e2d60c21cc54_24 0, check_e2d60c21cc54_24 1, check_e2d60c21cc54_24 2) = (false, true, true) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第三十九条　物业服务期限届满前，业主大会决定续聘的，应当与原物业服务人在合同期限届满前续订物业服务合同；物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主委员会或者业主，但是合同对通知期限另有约定的除外。
物业服务期限届满后，业主大会没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。业主大会和物业服务人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
提前量 · 「提前六十日」
-/
def check_e2d60c21cc54_39 := leadDifference 60
theorem rule_e2d60c21cc54_39 (actual : Nat) : check_e2d60c21cc54_39 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_e2d60c21cc54_39 59, check_e2d60c21cc54_39 60, check_e2d60c21cc54_39 61) = (-1, 0, 1) := by decide

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文
第十二条　编制、调整城区滨江风貌专项规划、控制性详细规划和城市设计，应当进行科学论证，广泛征求有关单位、专家和社会公众意见，并向社会公示，公示时间不少于三十日。公示结束后，经市人民代表大会常务委员会审议通过，再按照法定程序报请批准并向社会公布。
数量下限 · 「不少于三十日」
-/
def check_6fdaed2cfb66_12 := floorMet 30
theorem rule_6fdaed2cfb66_12 (actual : Nat) : check_6fdaed2cfb66_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6fdaed2cfb66_12 29, check_6fdaed2cfb66_12 30, check_6fdaed2cfb66_12 31) = (false, true, true) := by decide

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文
第十五条　在长江南岸实行建筑高度管控：
（一）滨江一线山体山前区域建筑高度不超过十八米；
（二）距长江江岸小于两公里的山后区域建筑高度不超过三十米，距长江江岸两公里至四公里以内的山后区域建筑高度不超过四十米；
（三）中心地区的建筑高度不超过六十米，且与周边区域建筑形成梯度变化。
数量上限 · 「不超过十八米」
-/
def check_6fdaed2cfb66_15 := ceilingMet 18
theorem rule_6fdaed2cfb66_15 (actual : Nat) : check_6fdaed2cfb66_15 actual = true ↔ actual - 18 = 0 :=
  ceiling_excess 18 actual
example : (check_6fdaed2cfb66_15 17, check_6fdaed2cfb66_15 18, check_6fdaed2cfb66_15 19) = (true, true, false) := by decide

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文
第十二条　确因公共利益需要临时占用城区重点绿地的，市人民政府有关主管部门应当征求城市园林绿化主管部门的意见，并报市人民政府批准。批准临时占用的，报市人民代表大会常务委员会备案，并向社会公布。
临时占用城区重点绿地不得超过二年。
市、区人民政府城市园林绿化主管部门应当对临时占用行为进行监督。临时占用城区重点绿地，造成绿地损毁的，占用者应当进行恢复；也可以由城区重点绿地管养单位组织进行恢复，占用者全额支付恢复费用。
数量上限 · 「不得超过二年」
-/
def check_b0a44e93ee50_12 := ceilingMet 2
theorem rule_b0a44e93ee50_12 (actual : Nat) : check_b0a44e93ee50_12 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_b0a44e93ee50_12 1, check_b0a44e93ee50_12 2, check_b0a44e93ee50_12 3) = (true, true, false) := by decide

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文
第十一条　公安机关交通管理部门应当查验办理登记的电动自行车，审查提交的证明、凭证，并依照实际情况作如下处理：
（一）符合国家安全技术标准的，予以登记，发放电动自行车登记证书、行驶证和号牌；
（二）不符合国家安全技术标准，本条例施行前购买的，实行限期退出制度，退出期限不超过三年；限期内驾驶人应当遵守非机动车道路通行规定，期满后不得上道路行驶；
（三）不符合国家安全技术标准，本条例施行后购买的，告知不得上道路行驶。
公安机关交通管理部门查验办理登记的电动自行车，发现有非法改装设施的，办理登记和发放牌证前，应当责令当事人拆除。
数量上限 · 「不超过三年」
-/
def check_86e94c4effaf_11 := ceilingMet 3
theorem rule_86e94c4effaf_11 (actual : Nat) : check_86e94c4effaf_11 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_86e94c4effaf_11 2, check_86e94c4effaf_11 3, check_86e94c4effaf_11 4) = (true, true, false) := by decide

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文
第十八条　驾驶电动自行车，应当遵守下列规定：
（一）驾驶人年满十六周岁；
（二）按照规定悬挂号牌；
（三）在非机动车道内行驶，没有非机动车道的靠车行道右侧行驶，在确认安全后驶入相应车道；
（四）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥；
（五）在非机动车道内行驶时速不得超过十五公里，在未设置非机动车道的混合道路上行驶时速不得超过国家规定标准；
（六）转弯、变更车道、靠边停车时减速慢行，并提前开启转向灯或者鸣喇叭；
（七）佩戴安全头盔；
（八）限载一名十二周岁以下未成年人；
（九）法律、法规的其他规定。
年满周岁 · 「年满十六周岁」
-/
def check_86e94c4effaf_18 := floorMet 16
theorem rule_86e94c4effaf_18 (actual : Nat) : check_86e94c4effaf_18 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_86e94c4effaf_18 15, check_86e94c4effaf_18 16, check_86e94c4effaf_18 17) = (false, true, true) := by decide

end LocalLaw.Supplement
