import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文
第十五条　浏阳河堤防管理范围为背水坡脚向外水平延伸三十米，城镇堤段不得少于十米。
数量下限 · 「不得少于十米」
-/
def check_9723e4b8a9b8_15 := floorMet 10
theorem rule_9723e4b8a9b8_15 (actual : Nat) : check_9723e4b8a9b8_15 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_9723e4b8a9b8_15 9, check_9723e4b8a9b8_15 10, check_9723e4b8a9b8_15 11) = (false, true, true) := by decide

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文
第十六条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据审议的意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d3f3ca786257_16 := moreThanHalf
theorem rule_d3f3ca786257_16 (total yes : Nat) :
    check_d3f3ca786257_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d3f3ca786257_16 6 3, check_d3f3ca786257_16 6 4, check_d3f3ca786257_16 5 3, check_d3f3ca786257_16 5 6, check_d3f3ca786257_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文
第二十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案在《长沙晚报》或者其他媒体上向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。公民、法人和其他组织提出的意见送常务委员会立法工作机构。
向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
长沙人大网应当相应地刊载地方性法规草案的起草、修改说明。
数量下限 · 「不少于三十日」
-/
def check_d3f3ca786257_29 := floorMet 30
theorem rule_d3f3ca786257_29 (actual : Nat) : check_d3f3ca786257_29 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d3f3ca786257_29 29, check_d3f3ca786257_29 30, check_d3f3ca786257_29 31) = (false, true, true) := by decide

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文
第三十三条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_d3f3ca786257_33 := moreThanHalf
theorem rule_d3f3ca786257_33 (total yes : Nat) :
    check_d3f3ca786257_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d3f3ca786257_33 6 3, check_d3f3ca786257_33 6 4, check_d3f3ca786257_33 5 3, check_d3f3ca786257_33 5 6, check_d3f3ca786257_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文
第四十一条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_d3f3ca786257_41 := moreThanHalf
theorem rule_d3f3ca786257_41 (total yes : Nat) :
    check_d3f3ca786257_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d3f3ca786257_41 6 3, check_d3f3ca786257_41 6 4, check_d3f3ca786257_41 5 3, check_d3f3ca786257_41 5 6, check_d3f3ca786257_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第七条　管委会应当定期召开会议，一年不得少于两次。必要时，由管委会主任、五分之一以上成员联名或者管理中心提议，可以临时召开会议。
管委会的决定须经管委会全体成员的三分之二以上人数通过。
数量下限 · 「不得少于两次」
-/
def check_1d3b17c1168b_7 := floorMet 2
theorem rule_1d3b17c1168b_7 (actual : Nat) : check_1d3b17c1168b_7 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1d3b17c1168b_7 1, check_1d3b17c1168b_7 2, check_1d3b17c1168b_7 3) = (false, true, true) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第十一条　监委会对市人民政府和缴存人负责，监督管委会和管理中心的工作。
监委会实行任期制，每届任期5年。
监委会由市监察、财政、审计、银行监管等部门代表和单位代表、职工代表及其他特邀社会人士组成。监委会成员总人数为13人以上17人以下。监委会主任从监委会成员中选举产生。监委会和管委会成员不得互相兼任。
监委会向市人民政府提交监督检查报告和向社会公布监督检查结果以及决定其他重大事项，应当经监委会全体成员三分之二以上人数通过。
比例下限 · 「三分之二以上」
-/
def check_1d3b17c1168b_11 := fractionMin 2 3
theorem rule_1d3b17c1168b_11 (total part : Nat) :
    check_1d3b17c1168b_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_1d3b17c1168b_11 3 1, check_1d3b17c1168b_11 3 2, check_1d3b17c1168b_11 3 3, check_1d3b17c1168b_11 0 0, check_1d3b17c1168b_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文
第十二条　公路用地范围为公路两侧边沟或截水沟及边坡脚以外，国、省道不少于2米，县、乡道不少于1米。
公路两侧建筑控制区为公路两侧边沟或截水沟外缘以外，国道不少于20米，省道不少于15米，县道不少于10米，乡道不少于5米。交通行政部门应在公路两侧建筑控制区的边缘设置控制标志。
数量下限 · 「不少于2米」
-/
def check_6a80de6dc6a8_12 := floorMet 2
theorem rule_6a80de6dc6a8_12 (actual : Nat) : check_6a80de6dc6a8_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6a80de6dc6a8_12 1, check_6a80de6dc6a8_12 2, check_6a80de6dc6a8_12 3) = (false, true, true) := by decide

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文
第二十一条　违反本规定第十三条第一款第一项至第四项和第十三条第二款，造成公路路面损坏、污染或者影响公路畅通的，或者将公路作为试刹车场地的，由交通行政部门责令停止违法行为，可以处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_6a80de6dc6a8_21 := ceilingMet 500000
theorem rule_6a80de6dc6a8_21 (actual : Nat) : check_6a80de6dc6a8_21 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_6a80de6dc6a8_21 499999, check_6a80de6dc6a8_21 500000, check_6a80de6dc6a8_21 500001) = (true, true, false) := by decide

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文
第二十二条　有下列行为之一的，由交通行政部门责令停止违法行为，可以处三万元以下罚款：
（一）违反本规定第十二条第二款，第十三条第一款第五项，损坏、移动、涂改公路附属设施或者损坏、挪动建筑控制区界碑，可能危及公路安全的；
（二）违反本规定第十四条，从事危及公路安全的作业的；
（三）违反本规定第十五条第一款第一项、第四项至第七项擅自占用、挖掘公路或者使公路改线的，擅自更新砍伐公路用地上树木的，履带车、铁轮车和其他可能损害路面的运输机具擅自在公路上行驶的，车辆擅自超过公路或者公路桥梁限载标准运输的，擅自修建横跨公路的管、线、标牌及建筑物的。
违反本规定第十五条第一款第二项、第三项规定的，按照《中华人民共和国公路法》的规定处罚。
罚款上限 · 「三万元以下罚款」
-/
def check_6a80de6dc6a8_22 := ceilingMet 3000000
theorem rule_6a80de6dc6a8_22 (actual : Nat) : check_6a80de6dc6a8_22 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_6a80de6dc6a8_22 2999999, check_6a80de6dc6a8_22 3000000, check_6a80de6dc6a8_22 3000001) = (true, true, false) := by decide

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文
第二十三条　违反本规定第十六条在公路两侧建筑控制区内修建建筑物、构筑物或者擅自埋设管线、电缆等设施的，由交通行政部门责令限期拆除，并可以处五万元以下的罚款。逾期不拆除的，由交通行政部门拆除，有关费用由建筑者、构筑者承担。
罚款上限 · 「五万元以下的罚款」
-/
def check_6a80de6dc6a8_23 := ceilingMet 5000000
theorem rule_6a80de6dc6a8_23 (actual : Nat) : check_6a80de6dc6a8_23 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_6a80de6dc6a8_23 4999999, check_6a80de6dc6a8_23 5000000, check_6a80de6dc6a8_23 5000001) = (true, true, false) := by decide

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文
第十四条　游行、示威队伍在道路上行进时，必须遵守下列规定：
（一）横队不得超过四人；
（二）机动车辆必须符合交通规则的要求，禁止汽车并列行驶，应当让消防车、救护车、工程抢险车、警备车先行通过；
（三）在划有大型车道、小型车道的道路上，应在靠右的大型车道上行进；
（四）在划有机动车道与非机动车道的道路上，应在沿行进方向中心线右侧的机动车道上行进；
（五）在没有划分中心线的道路上，应在沿行进方向右侧车行道一半的范围内行进。
数量上限 · 「不得超过四人」
-/
def check_0871af04e981_14 := ceilingMet 4
theorem rule_0871af04e981_14 (actual : Nat) : check_0871af04e981_14 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_0871af04e981_14 3, check_0871af04e981_14 4, check_0871af04e981_14 5) = (true, true, false) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文
第二十五条　城市供水企业应当保持不间断供水，不得擅自停止供水。因工程施工、设备维修等原因确需临时停止供水的，城市供水企业应当提前二十四小时向社会公告或者书面通知用户，并严格控制停水时长和范围；停止供水影响较大的，应当报经供水主管部门批准，并采取提供临时供水等措施，保障居民基本生活用水。
因自然灾害或者事故灾难等紧急情况，不能依照前款规定提前通知用户的，城市供水企业应当在抢修的同时通知用户，并向供水主管部门报告。
提前量 · 「提前二十四小时」
-/
def check_d905177eea96_25 := leadDifference 24
theorem rule_d905177eea96_25 (actual : Nat) : check_d905177eea96_25 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_d905177eea96_25 23, check_d905177eea96_25 24, check_d905177eea96_25 25) = (-1, 0, 1) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第三十条　公共客运经营者合并、分立、解散的，应当向公共客运主管部门及有关部门办理相关手续，办理手续期间不得影响正常运营。
公共客运经营者不得擅自停业、歇业。确需停业、歇业的，应当提前2个月向公共客运主管部门提交书面申请。公共客运主管部门应当在接到报告后1个月内给予答复。
提前量 · 「提前2个月」
-/
def check_186f49e2f736_30 := leadDifference 2
theorem rule_186f49e2f736_30 (actual : Nat) : check_186f49e2f736_30 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_186f49e2f736_30 1, check_186f49e2f736_30 2, check_186f49e2f736_30 3) = (-1, 0, 1) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文
第四十三条　违反本条例第二十五条规定，影响地下管线安全并造成危害后果的，由市城乡建设主管部门责令限期改正，可以处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_526bc4b7236d_43 := ceilingMet 2000000
theorem rule_526bc4b7236d_43 (actual : Nat) : check_526bc4b7236d_43 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_526bc4b7236d_43 1999999, check_526bc4b7236d_43 2000000, check_526bc4b7236d_43 2000001) = (true, true, false) := by decide

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文
第三十一条　城市管理行政执法人员查处违法行为时应当统一着装，主动出示执法证件；查处违法行为可以采取以下措施：
（一）要求有关单位和个人就执法事项涉及的问题作出解释和说明；
（二）要求有关单位和个人提供与执法事项有关的文件、资料及其他信息，并可依法进行查阅、复制；
（三）进入涉嫌违法的场所实施现场检查，采取录音、录像、拍照等方式调查取证；
（四）法律、法规规定的其他措施。
城市管理行政执法人员查处违法行为时执法人员不得少于两人，法律另有规定的除外。
数量下限 · 「不得少于两人」
-/
def check_936d43f730bf_31 := floorMet 2
theorem rule_936d43f730bf_31 (actual : Nat) : check_936d43f730bf_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_936d43f730bf_31 1, check_936d43f730bf_31 2, check_936d43f730bf_31 3) = (false, true, true) := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文
第四十六条　违反本条例第三十九条规定，擅自砍伐树木的，由城市绿化行政主管部门责令补种被擅自砍伐的同种同质树木，可以并处擅自砍伐树木价值五倍以上十倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_d1bb891ad64f_46 := scaledBand 5 10
theorem rule_d1bb891ad64f_46 (base paid : Nat) :
    check_d1bb891ad64f_46 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_d1bb891ad64f_46 101 504, check_d1bb891ad64f_46 101 505, check_d1bb891ad64f_46 101 1010, check_d1bb891ad64f_46 101 1011, check_d1bb891ad64f_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文
第四十八条　违反本条例第四十二条规定，砍伐、擅自移栽以及其他行为导致古树名木损坏或者死亡的，由林业行政主管部门责令停止侵害，按照损失的评估值赔偿，并处以损失的评估值五倍以上十倍以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_d1bb891ad64f_48 := scaledBand 5 10
theorem rule_d1bb891ad64f_48 (base paid : Nat) :
    check_d1bb891ad64f_48 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_d1bb891ad64f_48 101 504, check_d1bb891ad64f_48 101 505, check_d1bb891ad64f_48 101 1010, check_d1bb891ad64f_48 101 1011, check_d1bb891ad64f_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文
第十条　  电动车、电动自行车上道路行驶应当遵守以下规定：
（一）在非机动车道内行驶，没有划分非机动车道的道路，应在距右侧道路边缘一点五米的范围内行驶；
（二）载物高度从地面起不得超过一点五米，宽度左右各不得超出车把零点一五米，长度前端不得超出车轮，后端不得超出车身零点三米；
（三）电动车驾驶人必须年满十八周岁，电动自行车驾驶人必须年满十六周岁；
（四）电动车驾驶人不得饮酒后驾驶，电动自行车驾驶人不得醉酒驾驶；
（五）电动车、电动自行车驾驶人不得接听手机、戴耳机；
（六）电动车必须悬挂编号牌，电动自行车必须悬挂号牌；电动车编号牌和电动自行车号牌应安装在车辆正前方；
（七）随车携带电动车行车证、电动自行车行驶证；
（八）不得加装固定遮阳遮雨装置、电瓶等妨碍道路交通安全通行的装置；
（九）电动车可以搭乘一名六周岁至十二周岁且身高不超过一百五十五厘米的未成年人，禁止搭乘未达到六周岁、超过十二周岁或者身高超过一百五十五厘米的人员。
（十）禁止电动车、电动自行车从事客运经营。
年满周岁 · 「年满十八周岁」
-/
def check_35bf5e19674b_10 := floorMet 18
theorem rule_35bf5e19674b_10 (actual : Nat) : check_35bf5e19674b_10 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_35bf5e19674b_10 17, check_35bf5e19674b_10 18, check_35bf5e19674b_10 19) = (false, true, true) := by decide

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文
第三十条　市、区县（市）人民政府应当设立养老服务专项资金。
市、区县（市）两级留成的福利彩票公益金应当按照不低于百分之五十五的比例用于支持发展养老服务。
比例下限 · 「不低于百分之五十五」
-/
def check_74641ee329ee_30 := fractionMin 55 100
theorem rule_74641ee329ee_30 (total part : Nat) :
    check_74641ee329ee_30 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_74641ee329ee_30 100 54, check_74641ee329ee_30 100 55, check_74641ee329ee_30 100 56, check_74641ee329ee_30 0 0, check_74641ee329ee_30 100 101) =
    (false, true, true, false, false) := by decide

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文
第十条　征地范围内的坟墓，按照规定标准补助后，由墓主亲属自行处理。逾期未处理的，由土地征收实施机构会同有关单位依法处理，并做好相关记录。
无亲属认领的坟墓，由县（市、区）土地征收实施机构在乡（镇）人民政府、街道办事处政务公开栏，村（社区）务公开栏，村（居）民小组显著位置和县（市、区）人民政府网站、市级以上公开发行的报纸等媒体、平台发布认领坟墓的公告，公告期限不得少于六十日。公告期限届满仍无亲属认领的，由土地征收实施机构依法处理，并做好相关记录。
数量下限 · 「不得少于六十日」
-/
def check_c5d8a3f74220_10 := floorMet 60
theorem rule_c5d8a3f74220_10 (actual : Nat) : check_c5d8a3f74220_10 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_c5d8a3f74220_10 59, check_c5d8a3f74220_10 60, check_c5d8a3f74220_10 61) = (false, true, true) := by decide

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文
第二十四条　违反本条例第十九条第二款规定，对湿地野生动物栖息地和迁徙通道、鱼类洄游通道造成破坏的，由林业或者农业农村管理部门依法责令停止破坏行为，限期恢复原状，处恢复原状所需费用一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_b8f0e46ee953_24 := scaledBand 1 2
theorem rule_b8f0e46ee953_24 (base paid : Nat) :
    check_b8f0e46ee953_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_b8f0e46ee953_24 101 100, check_b8f0e46ee953_24 101 101, check_b8f0e46ee953_24 101 202, check_b8f0e46ee953_24 101 203, check_b8f0e46ee953_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文
第七条　从事药物混合、造粒、筛选、装药、筑药、压药、制引、切引、搬运、保管等涉药危险岗位工作的作业人员应当按照规定经应急管理部门考核合格，分别持证上岗。
从事装卸、特种设备使用维护等特种作业的人员应当按照有关规定取得相应资质，持证上岗。
涉药危险岗位严禁使用未满十八周岁和已满六十周岁的人员以及有身体缺陷、精神障碍等可能影响安全生产的人员。
未满周岁 · 「未满十八周岁」
-/
def check_414fb8b19e32_7 := younger 18
theorem rule_414fb8b19e32_7 (actual : Nat) : check_414fb8b19e32_7 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_414fb8b19e32_7 17, check_414fb8b19e32_7 18, check_414fb8b19e32_7 19) = (true, false, false) := by decide

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文
第十条　生产企业应当针对不同岗位特点组织作业人员进行应急救援、操作规程等安全生产教育和培训，培训内容和学时应当符合相关规定，并按照规定组织生产安全事故应急预案演练，每年不少于两次。
数量下限 · 「不少于两次」
-/
def check_414fb8b19e32_10 := floorMet 2
theorem rule_414fb8b19e32_10 (actual : Nat) : check_414fb8b19e32_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_414fb8b19e32_10 1, check_414fb8b19e32_10 2, check_414fb8b19e32_10 3) = (false, true, true) := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文
第十八条　管道燃气经营企业因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户，并按照有关规定及时恢复正常供气；因突发事件需要中断供气时，应当及时发出公告或者通知用户，同时报告燃气主管部门，恢复供气前应当及时通知用户。
燃气经营企业未经燃气主管部门批准，不得擅自停业、歇业。确需停业、歇业的，应当事先对供应范围内的用户用气需求作出妥善安排。
提前量 · 「提前四十八小时」
-/
def check_a17f0c8551a5_18 := leadDifference 48
theorem rule_a17f0c8551a5_18 (actual : Nat) : check_a17f0c8551a5_18 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_a17f0c8551a5_18 47, check_a17f0c8551a5_18 48, check_a17f0c8551a5_18 49) = (-1, 0, 1) := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文
第四十六条　燃气经营企业违反本条例第十九条第二款规定，未实时上传燃气设施、用户档案等燃气监管所需数据至政府燃气信息监管系统的，由燃气主管部门责令限期改正，逾期不改正的，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_a17f0c8551a5_46 := ceilingMet 1000000
theorem rule_a17f0c8551a5_46 (actual : Nat) : check_a17f0c8551a5_46 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_a17f0c8551a5_46 999999, check_a17f0c8551a5_46 1000000, check_a17f0c8551a5_46 1000001) = (true, true, false) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文
第三十二条　轨道交通建设工程完工后，轨道交通建设单位应当组织项目工程验收，市住房和城乡建设等有关行政主管部门应当进行现场监督。项目工程验收合格后，轨道交通建设单位应当组织不少于三个月的试运行。
试运行期满后，轨道交通建设单位应当依法办理轨道交通设施及有关项目的竣工验收。竣工验收合格的，按照国家有关规定由市交通运输行政主管部门组织初期运营前安全评估。通过初期运营前安全评估的，依法办理初期运营手续。
数量下限 · 「不少于三个月」
-/
def check_22e2bec29548_32 := floorMet 3
theorem rule_22e2bec29548_32 (actual : Nat) : check_22e2bec29548_32 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_22e2bec29548_32 2, check_22e2bec29548_32 3, check_22e2bec29548_32 4) = (false, true, true) := by decide

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文
第三十二条　违反本条例规定，涂污、刻划或者损坏文物尚不严重的，由长沙铜官窑遗址保护管理机构或者公安机关责令改正，并给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_ccf8c61819f7_32 := ceilingMet 20000
theorem rule_ccf8c61819f7_32 (actual : Nat) : check_ccf8c61819f7_32 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_ccf8c61819f7_32 19999, check_ccf8c61819f7_32 20000, check_ccf8c61819f7_32 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
