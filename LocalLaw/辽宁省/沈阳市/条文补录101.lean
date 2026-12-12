import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文
第十二条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当提出书面申请并出具县级以上医疗机构证明，由区、县（市）教育行政部门批准。延缓入学或者休学的期限为一年，期满后仍不能入学的，申请人应当重新办理审批手续。延缓入学或者休学的情形消除后，适龄儿童、少年应当继续接受并完成义务教育。
年满周岁 · 「年满六周岁」
-/
def check_2f77d31f0e78_12 := floorMet 6
theorem rule_2f77d31f0e78_12 (actual : Nat) : check_2f77d31f0e78_12 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_2f77d31f0e78_12 5, check_2f77d31f0e78_12 6, check_2f77d31f0e78_12 7) = (false, true, true) := by decide

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文
第十五条　公共体育设施应当全年向公众开放，每天开放时间应当不低于十二小时，但因维修、保养、赛事、教学、公共安全等因素关闭的除外。
法定节假日和学校寒暑假期间，公共体育设施应当适当延长每天开放时间。
公共体育设施需要临时调整开放时间的，公共体育设施管理单位应当提前三天向公众公告。
数量下限 · 「不低于十二小时」
-/
def check_e2642e249346_15 := floorMet 12
theorem rule_e2642e249346_15 (actual : Nat) : check_e2642e249346_15 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_e2642e249346_15 11, check_e2642e249346_15 12, check_e2642e249346_15 13) = (false, true, true) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第十八条　在公路上进行施工作业的，必须设立明显警告标志，夜间还必须悬挂警示红灯。施工作业影响车辆通行，需要绕行的，必须在绕行路口设置标志；不能绕行的，必须修建临时道路，保证车辆和行人通行；确需封闭道路中断交通的，施工单位除紧急情况外，应当提前5日向社会公告，同时在前段路口设立标志。
提前量 · 「提前5日」
-/
def check_1dd93ce1ee1b_18 := leadDifference 5
theorem rule_1dd93ce1ee1b_18 (actual : Nat) : check_1dd93ce1ee1b_18 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_1dd93ce1ee1b_18 4, check_1dd93ce1ee1b_18 5, check_1dd93ce1ee1b_18 6) = (-1, 0, 1) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第二十三条　公路两侧建筑控制区的范围是：国道不少于20米；省道不少于15米；县道不少于10米；乡道不少于5米；村道不少于3米。公路两侧无明显边沟、边坡的，以公路路肩外缘起，国（省）道4米、县道3米、乡（村）道2米的距离内视为公路边沟。公路弯道内侧及平交道口附近公路控制区的控制范围，应当按照国家规定，根据行车视距或者改作立体交叉的需要，由交通行政主管部门和土地管理部门共同研究确定。按照管理权限，交通行政主管部门应当设置公路两侧建筑控制区的标桩、界桩。任何单位和个人不得损坏、擅自挪动标桩和界桩。
数量下限 · 「不少于20米」
-/
def check_1dd93ce1ee1b_23 := floorMet 20
theorem rule_1dd93ce1ee1b_23 (actual : Nat) : check_1dd93ce1ee1b_23 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_1dd93ce1ee1b_23 19, check_1dd93ce1ee1b_23 20, check_1dd93ce1ee1b_23 21) = (false, true, true) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第二十五条　在国道、省道、县道和乡道沿线规划和新建村镇、住宅小区和集市的，应当与公路保持一定的距离，并避免在公路两侧对应进行。其建筑物的边缘与同侧公路边沟外缘的距离为：国道、省道不少于100米；县道不少于60米；乡道、村道不少于30米。
数量下限 · 「不少于100米」
-/
def check_1dd93ce1ee1b_25 := floorMet 100
theorem rule_1dd93ce1ee1b_25 (actual : Nat) : check_1dd93ce1ee1b_25 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_1dd93ce1ee1b_25 99, check_1dd93ce1ee1b_25 100, check_1dd93ce1ee1b_25 101) = (false, true, true) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第二十六条　违反本条例第八条规定，擅自在公路上设卡、收费的，按照管理权限，由交通行政主管部门责令其停止违法行为，没收违法所得，并处以违法所得3倍以下罚款，没有违法所得的，处以2万元以下罚款。对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分。
罚款上限 · 「2万元以下罚款」
-/
def check_1dd93ce1ee1b_26 := ceilingMet 2000000
theorem rule_1dd93ce1ee1b_26 (actual : Nat) : check_1dd93ce1ee1b_26 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_1dd93ce1ee1b_26 1999999, check_1dd93ce1ee1b_26 2000000, check_1dd93ce1ee1b_26 2000001) = (true, true, false) := by decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文
第十九条　再生资源经营者在收购生产性废旧金属时，应当查验、登记出售人的姓名、住址和身份证号码，并对收购物品的名称、数量和新旧程度进行登记。登记资料保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_66861cdfde92_19 := floorMet 2
theorem rule_66861cdfde92_19 (actual : Nat) : check_66861cdfde92_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66861cdfde92_19 1, check_66861cdfde92_19 2, check_66861cdfde92_19 3) = (false, true, true) := by decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文
第二十八条　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_cbc36c1f145c_28 := moreThanHalf
theorem rule_cbc36c1f145c_28 (total yes : Nat) :
    check_cbc36c1f145c_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cbc36c1f145c_28 6 3, check_cbc36c1f145c_28 6 4, check_cbc36c1f145c_28 5 3, check_cbc36c1f145c_28 5 6, check_cbc36c1f145c_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文
第四十五条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_cbc36c1f145c_45 := moreThanHalf
theorem rule_cbc36c1f145c_45 (total yes : Nat) :
    check_cbc36c1f145c_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cbc36c1f145c_45 6 3, check_cbc36c1f145c_45 6 4, check_cbc36c1f145c_45 5 3, check_cbc36c1f145c_45 5 6, check_cbc36c1f145c_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文
第六十二条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报请省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_cbc36c1f145c_62 := moreThanHalf
theorem rule_cbc36c1f145c_62 (total yes : Nat) :
    check_cbc36c1f145c_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cbc36c1f145c_62 6 3, check_cbc36c1f145c_62 6 4, check_cbc36c1f145c_62 5 3, check_cbc36c1f145c_62 5 6, check_cbc36c1f145c_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文
第十六条　违反本条例第五条规定，损毁文物保护单位标志，刻画、涂污或者损坏不可移动文物尚不严重的，由公安机关或者文物保护单位的管理单位给予警告，并处200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_37542dca459f_16 := ceilingMet 20000
theorem rule_37542dca459f_16 (actual : Nat) : check_37542dca459f_16 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_37542dca459f_16 19999, check_37542dca459f_16 20000, check_37542dca459f_16 20001) = (true, true, false) := by decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文
第二十一条　地铁工程竣工后，地铁建设单位应当按照设计标准和国家有关规定组织验收，市建设主管部门应当参加并负责监督。验收合格后，地铁建设单位应当组织不少于三个月的不载客试运行。
试运行期满后，地铁建设单位应当办理地铁设施及相关项目验收。验收合格的，按照国家有关规定进行试运营基本条件评审，评审合格后方可移交地铁运营单位进行不少于一年的试运营。
试运营期满，市人民政府应当按照规定报请国家有关部门对地铁工程进行验收。验收合格后，地铁建设单位应当及时办理移交手续。
数量下限 · 「不少于三个月」
-/
def check_7cf88e5d32b3_21 := floorMet 3
theorem rule_7cf88e5d32b3_21 (actual : Nat) : check_7cf88e5d32b3_21 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_7cf88e5d32b3_21 2, check_7cf88e5d32b3_21 3, check_7cf88e5d32b3_21 4) = (false, true, true) := by decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文
第四十二条　因节假日、大型群众活动等原因造成客流量上升的，地铁运营单位应当及时增加运力。
发生地铁客流量激增等危及运营安全的情况时，地铁运营单位可以采取乘客限量进站的临时措施，确保运营安全。
采取乘客限量进站的措施无法保证运营安全时，地铁运营单位可以停止地铁部分区段或者全线运营，向地铁运营管理机构和市人民政府报告，并及时向社会公告。
组织运动会、演出等大型活动，需要提前或者延迟地铁运营的，主办单位应当提前十日与地铁运营单位协商，并配合地铁运营单位做好相关工作。
提前量 · 「提前十日」
-/
def check_7cf88e5d32b3_42 := leadDifference 10
theorem rule_7cf88e5d32b3_42 (actual : Nat) : check_7cf88e5d32b3_42 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_7cf88e5d32b3_42 9, check_7cf88e5d32b3_42 10, check_7cf88e5d32b3_42 11) = (-1, 0, 1) := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文
第十条　城乡规划编制过程中，组织编制机关应当采取论证会、座谈会或者其他方式征求专业部门和专家的意见，并根据意见对城乡规划草案予以修改完善。城乡规划报送审批前，组织编制机关应当将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求公众意见。城乡规划草案公告时间不得少于三十日，公告的时间、地点以及意见征集方式应当在本市有关政府网站或者新闻媒体上予以公布。城乡规划批准后，组织编制机关应当在有关政府网站上对公众意见的采纳情况予以分类答复。
数量下限 · 「不得少于三十日」
-/
def check_3b41a35a9a30_10 := floorMet 30
theorem rule_3b41a35a9a30_10 (actual : Nat) : check_3b41a35a9a30_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3b41a35a9a30_10 29, check_3b41a35a9a30_10 30, check_3b41a35a9a30_10 31) = (false, true, true) := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文
第四十二条　违法建设的建设单位或者个人无法确定的，市城乡规划主管部门应当在公共媒体和违法建设所在地发布公告，公告期不得少于三十日。公告期满不接受处理的，市城市管理行政执法部门、县（市）人民政府依法予以拆除。
数量下限 · 「不得少于三十日」
-/
def check_3b41a35a9a30_42 := floorMet 30
theorem rule_3b41a35a9a30_42 (actual : Nat) : check_3b41a35a9a30_42 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3b41a35a9a30_42 29, check_3b41a35a9a30_42 30, check_3b41a35a9a30_42 31) = (false, true, true) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第三十八条　城市公共供水单位应当保证结算水表的计量准确，用户如发现结算水表损坏的，应当及时报告城市公共供水单位；城市公共供水单位应当及时维修或者更换，因城市公共供水单位未及时维修、更换造成水表计量数据增加或者无法计算水量的，由城市公共供水单位负担有关水费。
双方应当按照结算水表计量结算水费。用水不能依表计量的，按照下列规定收费：
（一）水表自然损坏的，按照用户前三个月的平均用水量收费；
（二）因特殊原因不能安装水表的，按照供用双方约定水量收费；
（三）用户采取改装或者损坏水表、私自开启水表封印、私自拆卸水表、私自更换水表、倒装水表、表前接管、对预付费充值类计量器具进行非法充值、非消防需要擅自启用公共消防供水设施等方式窃水的，按照技术推定的方式赔偿损失。
技术推定的方法为：单位时间管径流量×时间×水价。在对窃水时间无法认定时，按照不少于一百八十日不多于三百六十日计算；居民用水户每日不少于六小时不多于十小时；非居民用户按照每日营业时间或者工作时间的二倍计算。
数量下限 · 「不少于一百八十日」
-/
def check_f2d8f4d6441a_38 := floorMet 180
theorem rule_f2d8f4d6441a_38 (actual : Nat) : check_f2d8f4d6441a_38 actual = true ↔ 180 - actual = 0 :=
  floor_gap 180 actual
example : (check_f2d8f4d6441a_38 179, check_f2d8f4d6441a_38 180, check_f2d8f4d6441a_38 181) = (false, true, true) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第四十四条　城市供水单位应当对其供水管网进行日常维护保养，保证管网漏损率符合国家和行业标准；发现漏损或者接到漏损报告后应当及时抢修。
城市供水单位应当建立漏损台账，台账保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_f2d8f4d6441a_44 := floorMet 3
theorem rule_f2d8f4d6441a_44 (actual : Nat) : check_f2d8f4d6441a_44 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_f2d8f4d6441a_44 2, check_f2d8f4d6441a_44 3, check_f2d8f4d6441a_44 4) = (false, true, true) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第三十条　经营者不得擅自停止运营，因特殊情况确需停止运营的，应当提前三个月向市或者县（市）公共交通管理机构提出书面申请。
经营者因特殊原因不能正常运营时，市或者县（市）公共交通管理机构可以采取委托其他经营者临时运营等措施，保障公众出行。
提前量 · 「提前三个月」
-/
def check_d2495461dbe2_30 := leadDifference 3
theorem rule_d2495461dbe2_30 (actual : Nat) : check_d2495461dbe2_30 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d2495461dbe2_30 2, check_d2495461dbe2_30 3, check_d2495461dbe2_30 4) = (-1, 0, 1) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第三十二条　由于道路交通管制、城市建设、道路改造、重大活动等因素影响公共汽车客运线路运行的，有关部门应当提前七个工作日告知市或者县（市）公共交通管理机构；因突发事件导致公共汽车客运线路临时变更的，有关部门应当及时告知市或者县（市）公共交通管理机构，由市或者县（市）公共交通管理机构作出临时调整的决定，及时通知经营者，并向社会公告。
提前量 · 「提前七个工作日」
-/
def check_d2495461dbe2_32 := leadDifference 7
theorem rule_d2495461dbe2_32 (actual : Nat) : check_d2495461dbe2_32 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_d2495461dbe2_32 6, check_d2495461dbe2_32 7, check_d2495461dbe2_32 8) = (-1, 0, 1) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第三十五条　经营者应当遵守下列规定：
（一）在经营期限内发生分立、合并等情形或者发生资产变更等影响经营的重大事项，应当提前一个月向市或者县（市）公共交通管理机构报告；
（二）依法为职工缴纳各类保险，保障职工休息休假等权益，为职工提供必要的就餐、饮水和休息等设施；
（三）执行安全生产各项规定；
（四）按照规定开展从业人员岗前及在岗培训教育；
（五）执行核定的收费标准，使用统一印制的票据；
（六）按照运营方案，合理调度车辆，确保车隔正常；
（七）不得擅自将公共汽车客运车辆用于非公共汽车客运运营；
（八）法律、法规规定的其他事项。
提前量 · 「提前一个月」
-/
def check_d2495461dbe2_35 := leadDifference 1
theorem rule_d2495461dbe2_35 (actual : Nat) : check_d2495461dbe2_35 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_d2495461dbe2_35 0, check_d2495461dbe2_35 1, check_d2495461dbe2_35 2) = (-1, 0, 1) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十一条　违反本条例第十一条第四项规定，建筑物的所有权人和使用人未经批准擅自改建窗门、阳台或者经批准改建，不符合城市容貌标准的，由行政执法部门责令停止违法行为，限期拆除违法设施，或者采取其他补救措施，并对非经营性行为，处一百元以上一千元以下罚款；对经营性行为且有违法所得的，处违法所得一倍以上三倍以下罚款，最高不得超过三万元；对经营性行为而无违法所得的，处一百元以上一千元以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_2f130a0cf90e_51 := scaledBand 1 3
theorem rule_2f130a0cf90e_51 (base paid : Nat) :
    check_2f130a0cf90e_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2f130a0cf90e_51 101 100, check_2f130a0cf90e_51 101 101, check_2f130a0cf90e_51 101 303, check_2f130a0cf90e_51 101 304, check_2f130a0cf90e_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十五条　违反本条例第二十二条第一项、第二项规定，未经批准，擅自设置户外广告的，由行政执法部门责令停止违法行为，限期拆除违法设施，并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_2f130a0cf90e_55 := scaledBand 1 3
theorem rule_2f130a0cf90e_55 (base paid : Nat) :
    check_2f130a0cf90e_55 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2f130a0cf90e_55 101 100, check_2f130a0cf90e_55 101 101, check_2f130a0cf90e_55 101 303, check_2f130a0cf90e_55 101 304, check_2f130a0cf90e_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第六十二条　违反本条例第三十七条、第三十八条规定，未按照规定配套建设环境卫生设施的，由行政执法部门责令限期改正，并处一万元以下的罚款。未建的配套设施由市容和环境卫生主管部门代为建设，建设费用由违法行为人承担。
罚款上限 · 「一万元以下的罚款」
-/
def check_2f130a0cf90e_62 := ceilingMet 1000000
theorem rule_2f130a0cf90e_62 (actual : Nat) : check_2f130a0cf90e_62 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_2f130a0cf90e_62 999999, check_2f130a0cf90e_62 1000000, check_2f130a0cf90e_62 1000001) = (true, true, false) := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第十五条　居民住宅区建筑区划内，规划用于停放机动车的车位、车库应当首先满足业主的需要，其归属由当事人通过出售、附赠或者出租等方式约定。在满足本物业管理区域内业主的购买和承租需要后还有剩余车位、车库的，可以出租给本物业管理区域外的使用人，但租赁期限不得超过六个月。
建设单位按照规划配建的用于停放机动车的车位、车库不得只售不租，未出售或者未附赠的车位、车库应当公开并采取多种形式租赁，本物业管理区域内的业主要求承租的，开发建设单位不得拒绝。
物业管理区域内依法配建的人民防空工程平时用作停车位的，应当按照设计在实地标注，并以租赁形式向全体业主开放。建设单位不得将停车位出售、附赠，法律、法规另有规定的，从其规定。
数量上限 · 「不得超过六个月」
-/
def check_2429ea763ce3_15 := ceilingMet 6
theorem rule_2429ea763ce3_15 (actual : Nat) : check_2429ea763ce3_15 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_2429ea763ce3_15 5, check_2429ea763ce3_15 6, check_2429ea763ce3_15 7) = (true, true, false) := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文
第四十六条　违反本条例第三十一条规定，擅自移植、砍伐城市树木的，由市或者区、县（市）城市绿化主管部门责令停止违法行为，限期补植树木，并可以处所移植树木价值三倍以上五倍以下罚款；造成损失的，应当依法承担赔偿责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_a1efe5e31b9a_46 := scaledBand 3 5
theorem rule_a1efe5e31b9a_46 (base paid : Nat) :
    check_a1efe5e31b9a_46 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_a1efe5e31b9a_46 101 302, check_a1efe5e31b9a_46 101 303, check_a1efe5e31b9a_46 101 505, check_a1efe5e31b9a_46 101 506, check_a1efe5e31b9a_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文
第十三条　幼儿园变更登记事项或者终止办园的，举办者应当到原审批机关办理变更或者终止手续，并提前三个月告知家长，妥善安置在园儿童。
幼儿园终止办园的，应当依法进行清算，经核准后，由原审批机关收回办园许可证，并由原登记机关注销登记。
提前量 · 「提前三个月」
-/
def check_7cc8d1f1f843_13 := leadDifference 3
theorem rule_7cc8d1f1f843_13 (actual : Nat) : check_7cc8d1f1f843_13 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_7cc8d1f1f843_13 2, check_7cc8d1f1f843_13 3, check_7cc8d1f1f843_13 4) = (-1, 0, 1) := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文
第二十五条　生产经营单位的主要负责人和安全生产管理人员必须具备与本单位所从事的生产经营活动相应的安全生产知识和管理能力。
危险物品的生产、经营、储存、装卸单位以及矿山、金属冶炼、建筑施工、运输单位的主要负责人和安全生产管理人员，应当由主管的负有安全生产监督管理职责的部门对其安全生产知识和管理能力考核合格。考核不得收费。
生产经营单位应当对在岗的从业人员定期进行安全生产教育和培训；对新进的、离岗六个月以上或者换岗的从业人员，采用新工艺、新技术、新材料或者使用新设备后的有关从业人员，及时进行安全生产教育和培训。未经安全生产教育和培训合格的从业人员，不得上岗作业。
生产经营单位的安全生产培训档案的保存期限不得少于三年。法律法规另有规定的，从其规定。
数量下限 · 「不得少于三年」
-/
def check_0d54bd2d8dd6_25 := floorMet 3
theorem rule_0d54bd2d8dd6_25 (actual : Nat) : check_0d54bd2d8dd6_25 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_0d54bd2d8dd6_25 2, check_0d54bd2d8dd6_25 3, check_0d54bd2d8dd6_25 4) = (false, true, true) := by decide

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文
第五条　市和区、县（市）人民政府应当履行下列职责：
（一）将居家养老服务工作纳入国民经济和社会发展规划；
（二）建立与老年人口增长和经济社会发展水平相适应的财政保障机制，在地方留成的福利彩票公益金中安排不低于百分之五十五的资金用于养老服务业，并随着老年人口的增加逐步提高投入比例；
（三）完善与养老相关的基本养老保险、基本医疗保险、最低生活保障等社会保障制度，并根据国民经济和社会发展情况，逐步提高老年人的社会保障水平；
（四）在符合国土空间总体规划的前提下，统筹编制居家养老服务设施建设规划，按标准设置养老服务设施；
（五）逐步将居家养老服务纳入政府购买服务指导性目录；
（六）制定居家养老服务规范、标准，加强养老服务市场综合监管和养老服务信息化建设；
（七）完善扶持政策，引导、鼓励社会力量开展居家养老服务；
（八）培育养老服务产业集群，扶持发展龙头企业，实施品牌战略；
（九）加强对养老服务人才培养，并将其纳入人才教育培训规划，开展职业化教育和培训；
（十）探索实施长期护理保险制度，鼓励商业保险公司开发长期护理保险产品，满足老年人居家养老护理保障需求；
（十一）明确各部门职责，制定工作标准，将居家养老服务工作落实情况纳入绩效考核，并建立责任追究制度。
比例下限 · 「不低于百分之五十五」
-/
def check_cc39fc899056_5 := fractionMin 55 100
theorem rule_cc39fc899056_5 (total part : Nat) :
    check_cc39fc899056_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_cc39fc899056_5 100 54, check_cc39fc899056_5 100 55, check_cc39fc899056_5 100 56, check_cc39fc899056_5 0 0, check_cc39fc899056_5 100 101) =
    (false, true, true, false, false) := by decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文
第十九条　因故需要停止供热时，工业热力经营单位应当按照下列要求事先通知使用单位：（一）按照工业热力设施检修计划需要停止供热时，应当提前七天通知使用单位；（二）工业热力设施临时检修需要停止供热时，应当提前二十四小时通知使用单位；（三）工业热力设施发生故障或者事故需要停止供热或者限制供热时，应当及时通知使用单位，并向市工业热力管理机构报告。引起停止供热或者限制供热的原因消除后，应当尽快恢复供热。
提前量 · 「提前七天」
-/
def check_e37fe7aefd50_19 := leadDifference 7
theorem rule_e37fe7aefd50_19 (actual : Nat) : check_e37fe7aefd50_19 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_e37fe7aefd50_19 6, check_e37fe7aefd50_19 7, check_e37fe7aefd50_19 8) = (-1, 0, 1) := by decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文
第二十四条　单位或者个人违反本条例第十四条规定，从事危害工业热力设施安全活动的，由市工业热力管理机构责令改正，对未造成设施损坏的，处以二千元以下的罚款；对造成设施损坏的，责令赔偿损失，并可处以赔偿费一到五倍的罚款。
罚款上限 · 「二千元以下的罚款」
-/
def check_e37fe7aefd50_24 := ceilingMet 200000
theorem rule_e37fe7aefd50_24 (actual : Nat) : check_e37fe7aefd50_24 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_e37fe7aefd50_24 199999, check_e37fe7aefd50_24 200000, check_e37fe7aefd50_24 200001) = (true, true, false) := by decide

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文
第四十七条　违反本条例第二十一条规定，志愿服务组织、志愿者向志愿服务对象收取或者变相收取报酬的，由市或者区、县（市）民政部门予以警告，责令退还收取的报酬；情节严重的，对有关组织或者个人并处所收取报酬一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_f4a13763b3db_47 := scaledBand 1 5
theorem rule_f4a13763b3db_47 (base paid : Nat) :
    check_f4a13763b3db_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_f4a13763b3db_47 101 100, check_f4a13763b3db_47 101 101, check_f4a13763b3db_47 101 505, check_f4a13763b3db_47 101 506, check_f4a13763b3db_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文
第二十二条　违反本条例第十条规定，禁止吸烟的室内工作场所、室内公共场所、公共交通工具以及室外区域的管理者或者经营者未履行义务的，由市或者区、县（市）相关主管部门责令改正；未成年人集中活动的室内公共场所、室外区域的管理者或者经营者未及时制止吸烟的，由市或者区、县（市）卫生健康、教育、市场监督管理等主管部门按照职责分工给予警告，并处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_2b3a1814a6e5_22 := ceilingMet 1000000
theorem rule_2b3a1814a6e5_22 (actual : Nat) : check_2b3a1814a6e5_22 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_2b3a1814a6e5_22 999999, check_2b3a1814a6e5_22 1000000, check_2b3a1814a6e5_22 1000001) = (true, true, false) := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文
第三十二条　违反本条例规定，砍伐、破坏和擅自移植古树名木及风景林木的，由市园林绿化行政部门处树木评估价值3倍以上5倍以下的罚款。
倍数罚款 · 「3倍以上5倍以下的罚款」
-/
def check_61f5ef844891_32 := scaledBand 3 5
theorem rule_61f5ef844891_32 (base paid : Nat) :
    check_61f5ef844891_32 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_61f5ef844891_32 101 302, check_61f5ef844891_32 101 303, check_61f5ef844891_32 101 505, check_61f5ef844891_32 101 506, check_61f5ef844891_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文
第二十条　建设项目等需要临时使用林地的，依照管理权限，应当经市或者区、县（市）自然资源主管部门批准；临时使用林地的期限一般不超过二年，并不得在临时使用的林地上修建永久性建筑物。
临时使用林地期满后一年内，用地单位或者个人应当恢复植被和林业生产条件。
市或者区、县（市）自然资源主管部门应当加强对用地单位或者个人临时使用林地情况的监管，督促用地单位或者个人及时恢复林业生产条件。
数量上限 · 「不超过二年」
-/
def check_ea5a2d1917e1_20 := ceilingMet 2
theorem rule_ea5a2d1917e1_20 (actual : Nat) : check_ea5a2d1917e1_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ea5a2d1917e1_20 1, check_ea5a2d1917e1_20 2, check_ea5a2d1917e1_20 3) = (true, true, false) := by decide

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文
第四十一条　违反本条例规定，有下列行为之一的，由市和区、县（市）气象主管机构责令改正，给予警告，可以处五万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布灾害性天气警报和气象灾害预警信号的；
（二）广播、电视、报纸、电信等媒体未按照要求播发、刊登灾害性天气警报和气象灾害预警信号的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
罚款上限 · 「五万元以下的罚款」
-/
def check_2fdd046dfc54_41 := ceilingMet 5000000
theorem rule_2fdd046dfc54_41 (actual : Nat) : check_2fdd046dfc54_41 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_2fdd046dfc54_41 4999999, check_2fdd046dfc54_41 5000000, check_2fdd046dfc54_41 5000001) = (true, true, false) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文
第十七条　市生态环境主管部门对排污单位开展水污染物排放状况监督性监测，监测数据作为环境执法和环境管理的重要依据。
实行排污许可管理的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范对所排放的水污染物进行自行监测，并建立监测数据台账，原始监测记录保存期限不少于五年；不具备监测能力的，可以委托有资质的环境监测机构进行监测。
数量下限 · 「不少于五年」
-/
def check_f52b376657da_17 := floorMet 5
theorem rule_f52b376657da_17 (actual : Nat) : check_f52b376657da_17 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f52b376657da_17 4, check_f52b376657da_17 5, check_f52b376657da_17 6) = (false, true, true) := by decide

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文
第十六条　建设项目确需临时占用湿地的，应当依照《中华人民共和国土地管理法》、《中华人民共和国水法》、《中华人民共和国森林法》、《中华人民共和国草原法》等有关法律法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_72b2a6ac4a80_16 := ceilingMet 2
theorem rule_72b2a6ac4a80_16 (actual : Nat) : check_72b2a6ac4a80_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_72b2a6ac4a80_16 1, check_72b2a6ac4a80_16 2, check_72b2a6ac4a80_16 3) = (true, true, false) := by decide

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文
第十七条　管道燃气经营者因施工、检修等原因需要临时调整供气量、降压或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户，并及时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
燃气经营者停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气制定安排方案，并在九十个工作日前向市或者区、县（市）城乡建设主管部门报告，经批准方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_0c4013472330_17 := leadDifference 48
theorem rule_0c4013472330_17 (actual : Nat) : check_0c4013472330_17 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_0c4013472330_17 47, check_0c4013472330_17 48, check_0c4013472330_17 49) = (-1, 0, 1) := by decide

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文
第二十条　利用财政性资金设立的科学技术研究开发机构、高等学校获得的职务科技成果，应当依法将不低于百分之七十的转化收入作为对完成、转化职务科技成果做出重要贡献的集体和个人的奖励和报酬。其中，对研发和成果转化做出主要贡献人员的奖励份额不低于奖励总额的百分之七十。
对科技人员在科技成果转化工作中开展技术开发、技术咨询、技术服务等活动给予的奖励，可以按照《中华人民共和国促进科技成果转化法》等有关规定执行。
比例下限 · 「不低于百分之七十」
-/
def check_c66ead70a2b7_20 := fractionMin 70 100
theorem rule_c66ead70a2b7_20 (total part : Nat) :
    check_c66ead70a2b7_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_c66ead70a2b7_20 100 69, check_c66ead70a2b7_20 100 70, check_c66ead70a2b7_20 100 71, check_c66ead70a2b7_20 0 0, check_c66ead70a2b7_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第三十九条　用人单位违反本条例第十二条、第十八条、第十九条、第二十七条第（二）项的规定，有下列行为之一的，由市或者区、县（市）安全生产监督管理部门给予警告，责令限期改正；逾期不改正的，处十万元以下的罚款：
（一）未按照规定设置或者指定职业卫生管理机构或者组织，或者未配备专职或者兼职的职业卫生管理人员的；
（二）工作场所职业病危害因素检测、评价结果没有存档、上报、公布的；
（三）未按照规定组织劳动者进行职业卫生培训，或者未对劳动者个人职业病防护采取指导、督促措施的；
（四）未按照规定建立、健全、公布有关职业病防治的规章制度、操作规程的。
罚款上限 · 「十万元以下的罚款」
-/
def check_2510e7210ace_39 := ceilingMet 10000000
theorem rule_2510e7210ace_39 (actual : Nat) : check_2510e7210ace_39 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_2510e7210ace_39 9999999, check_2510e7210ace_39 10000000, check_2510e7210ace_39 10000001) = (true, true, false) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第九条　已经建立工会的用人单位，职工一方协商代表由本单位工会选派，也可以在本单位工会指导下通过竞选的方式产生，首席代表由工会主要负责人担任，也可以由其书面委托的本单位其他协商代表担任；尚未建立工会的用人单位，职工一方协商代表由上级工会指导职工自荐或者民主推荐，并经全体职工半数以上同意，首席代表从协商代表中民主推举产生。
职工一方协商代表中应当有相应比例的生产一线岗位职工代表；女职工较多的，应当有女职工协商代表。
用人单位行政负责人、控股股东、合伙人及其近亲属、人力资源部门负责人不得担任职工一方协商代表。
比例下限 · 「半数以上」
-/
def check_eb56fef7b0da_9 := fractionMin 1 2
theorem rule_eb56fef7b0da_9 (total part : Nat) :
    check_eb56fef7b0da_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_eb56fef7b0da_9 2 0, check_eb56fef7b0da_9 2 1, check_eb56fef7b0da_9 2 2, check_eb56fef7b0da_9 0 0, check_eb56fef7b0da_9 2 3) =
    (false, true, true, false, false) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第十八条　双方就协商事项达成一致意见的，应当形成集体合同草案。双方未达成一致意见的，经双方首席代表同意，可以中止协商。中止期限及恢复协商的时间、地点、内容由双方商定，但中止协商的期限累计不得超过六十日。
数量上限 · 「不得超过六十日」
-/
def check_eb56fef7b0da_18 := ceilingMet 60
theorem rule_eb56fef7b0da_18 (actual : Nat) : check_eb56fef7b0da_18 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_eb56fef7b0da_18 59, check_eb56fef7b0da_18 60, check_eb56fef7b0da_18 61) = (true, true, false) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第二十一条　集体合同草案应当提交职工代表大会或者全体职工讨论。职工一方的协商代表应当就集体协商的情况和集体合同草案的内容向职工代表大会或者全体职工作出说明。
集体合同草案经职工代表或者全体职工半数以上同意，获得通过，并由职工一方的首席代表将讨论通过的情况书面告知用人单位一方。
集体合同由工会代表职工一方与用人单位订立，尚未建立工会的用人单位，由上级工会指导职工推举的代表与用人单位订立。
双方首席代表应当在集体合同文本上签字。
比例下限 · 「半数以上」
-/
def check_eb56fef7b0da_21 := fractionMin 1 2
theorem rule_eb56fef7b0da_21 (total part : Nat) :
    check_eb56fef7b0da_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_eb56fef7b0da_21 2 0, check_eb56fef7b0da_21 2 1, check_eb56fef7b0da_21 2 2, check_eb56fef7b0da_21 0 0, check_eb56fef7b0da_21 2 3) =
    (false, true, true, false, false) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第三十条　进行行业性或者区域性集体协商时，双方出席的协商代表不得少于本方协商代表总数的五分之四。双方协商一致形成的集体合同草案应当提交行业或者区域职工代表大会讨论，职工代表半数以上同意，草案获得通过。审议通过的集体合同草案应当经行业或者区域内的用人单位法定代表人签字并盖公章确认。
行业性或者区域性集体合同由行业工会、基层工会联合会或者联合工会代表职工一方与用人单位代表组织或者用人单位方面代表订立，并由双方首席代表签字。
比例下限 · 「半数以上」
-/
def check_eb56fef7b0da_30 := fractionMin 1 2
theorem rule_eb56fef7b0da_30 (total part : Nat) :
    check_eb56fef7b0da_30 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_eb56fef7b0da_30 2 0, check_eb56fef7b0da_30 2 1, check_eb56fef7b0da_30 2 2, check_eb56fef7b0da_30 0 0, check_eb56fef7b0da_30 2 3) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
