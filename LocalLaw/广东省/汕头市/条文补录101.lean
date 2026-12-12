import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文
第十四条　举行听证会十二日前，听证机构应当按报名顺序或其他方式，在报名参加听证会的公民、法人或其他组织中确定陈述人。确定陈述人的人数一般不少于八人，最多不超过二十人。陈述人少于八人的，由听证机构决定听证会是否举行。
听证机构根据需要可以直接邀请有关机关、组织以及有关专家学者、人大代表作为陈述人参加听证会。
听证机构应当按照公正、合理、平等的原则确定和邀请陈述人。
数量下限 · 「不少于八人」
-/
def check_273e78f1c4f8_14 := floorMet 8
theorem rule_273e78f1c4f8_14 (actual : Nat) : check_273e78f1c4f8_14 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_273e78f1c4f8_14 7, check_273e78f1c4f8_14 8, check_273e78f1c4f8_14 9) = (false, true, true) := by decide

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文
第六条　常务委员会会议每两个月至少举行一次，遇有特殊需要时，可以临时召集会议。
常务委员会会议由常务委员会主任召集并主持。主任可以委托副主任主持会议。
常务委员会举行会议的日期由常务委员会主任会议（以下简称主任会议）决定。
常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_bc010170df86_6 := moreThanHalf
theorem rule_bc010170df86_6 (total yes : Nat) :
    check_bc010170df86_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bc010170df86_6 6 3, check_bc010170df86_6 6 4, check_bc010170df86_6 5 3, check_bc010170df86_6 5 6, check_bc010170df86_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文
第五十条　表决议案、决议、决定由常务委员会全体组成人员的过半数通过。
常务委员会组成人员对议案、决议、决定可以投赞成票或者反对票或者弃权票。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_bc010170df86_50 := moreThanHalf
theorem rule_bc010170df86_50 (total yes : Nat) :
    check_bc010170df86_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bc010170df86_50 6 3, check_bc010170df86_50 6 4, check_bc010170df86_50 5 3, check_bc010170df86_50 5 6, check_bc010170df86_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文
第十二条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，生态环境主管部门可以对可能产生噪声影响的活动作出时间和区域的限制性规定，并提前七日向社会公告。
在中等学校招生考试、高等学校招生统一考试等特殊活动期间，禁止在生态环境主管部门划定的时间和区域内进行产生噪声污染的建筑施工作业。
提前量 · 「提前七日」
-/
def check_5c10fbd45c80_12 := leadDifference 7
theorem rule_5c10fbd45c80_12 (actual : Nat) : check_5c10fbd45c80_12 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_5c10fbd45c80_12 6, check_5c10fbd45c80_12 7, check_5c10fbd45c80_12 8) = (-1, 0, 1) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第二十二条　经批准临时占用、挖掘城市道路的单位和个人，应当遵守下列规定：
（一）按批准的时间、范围和要求占用、挖掘，不准擅自变更，不准出租、转让，需要移动位置、扩大面积、延长时间的，应当提前十五日办理变更批准手续；
（二）在占用、挖掘现场醒目处悬挂许可证或者标明许可证批准文号，设置明显的警示标志和安全防护设施；
（三）需要对部分车辆限制行驶或临时交通管制的，应当事先报请公安机关交通管理部门批准，并提前五日向社会公告，但紧急情况除外；
（四）挖掘道路时应当精心组织、文明施工，在主要道路上进行横穿道路施工的，应当在夜间进行，白天应当恢复交通；条件不具备时，应当分车道施工，保障道路单向畅通；
（五）挖掘道路不得压占检查井、消防栓、雨水口和边沟，挖掘或修复路面，应当按规定的技术要求进行施工；
（六）挖掘道路遇到测量标志、地下管线、文物保护标志等设施时，应当立即采取保护措施，不得移位、损坏；
（七）挖掘道路有关工程完成后，应当及时按有关技术要求回填夯实，恢复道路原状；
（八）占用、挖掘结束后应当及时清理占用现场，拆除临时设施，清除道路上的障碍物，消除安全隐患，并通知市政设施管理行政主管部门和公安机关交通管理部门检查验收；
（九）因特殊情况批准部门需中止占用道路时，占用单位和个人应当按规定腾退；
（十）横穿道路施工、铺设地下管线应当优先采用非开挖施工等先进技术。
提前量 · 「提前十五日」
-/
def check_cd6c3d1270a5_22 := leadDifference 15
theorem rule_cd6c3d1270a5_22 (actual : Nat) : check_cd6c3d1270a5_22 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_cd6c3d1270a5_22 14, check_cd6c3d1270a5_22 15, check_cd6c3d1270a5_22 16) = (-1, 0, 1) := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文
第十二条　本条例规定应当火化的遗体，殡仪馆应当在接到遗体的四十八小时内将遗体火化。腐烂的遗体应当由卫生防疫部门消毒后就地火化。患传染病死亡的遗体，应当按照《中华人民共和国传染病防治法》的有关规定进行处理。
遗体在殡仪馆确需保存的，一般不得超过七日；特殊情况需要延长保存期限的，须经区、县级以上民政或公安、司法机关批准。
数量上限 · 「不得超过七日」
-/
def check_f739e30f605d_12 := ceilingMet 7
theorem rule_f739e30f605d_12 (actual : Nat) : check_f739e30f605d_12 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_f739e30f605d_12 6, check_f739e30f605d_12 7, check_f739e30f605d_12 8) = (true, true, false) := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文
第三十三条　违反本条例第十九条、第二十一条规定，将骨灰装入棺材土葬，或者在耕地、林地、城市公园、风景名胜区、文物保护区和自然保护区、水库、河海堤防工程和水源保护区及铁路和公路（国道、省道）两侧建墓的，由民政部门责令平毁坟头或限期迁出，恢复原状；拒不改正的，由民政部门会同建设、规划与国土或林业、水利等部门依法强制执行，所需费用由被执行人承担。
违反本条例第二十条规定，未经批准而擅自建设公墓的，由民政部门会同建设、规划与国土等部门予以取缔，责令恢复原状；有违法所得的，没收违法所得，可以并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_f739e30f605d_33 := scaledBand 1 3
theorem rule_f739e30f605d_33 (base paid : Nat) :
    check_f739e30f605d_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_f739e30f605d_33 101 100, check_f739e30f605d_33 101 101, check_f739e30f605d_33 101 303, check_f739e30f605d_33 101 304, check_f739e30f605d_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文
第十条　市、区（县）、镇（街道）总河长是本行政区域推行河长制的第一责任人，对辖区内河湖治理管护负总责，负责本级河长制工作的组织领导、决策部署和统筹协调，履行下列主要职责：
（一）审定河湖治理管护工作涉及重大事项以及实施河长制重要制度文件，协调解决河长制推行中涉及全局性的重大问题；
（二）开展河湖巡查工作，市总河长每年巡查不少于一次，区（县）、镇（街道）总河长结合地方实际加密巡查频次；
（三）市、区（县）总河长负责监督指导本级河长、河长制工作责任单位和下级总河长履行职责；镇（街道）总河长负责协调解决河湖治理管护具体问题，监督指导本级和村（社区）级河长履行职责；
（四）国家、省和市规定的其他职责。
数量下限 · 「不少于一次」
-/
def check_41ed45dc8920_10 := floorMet 1
theorem rule_41ed45dc8920_10 (actual : Nat) : check_41ed45dc8920_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_41ed45dc8920_10 0, check_41ed45dc8920_10 1, check_41ed45dc8920_10 2) = (false, true, true) := by decide

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文
第十二条　镇（街道）级河长履行下列主要职责：
（一）开展河湖经常性巡查，每旬不少于一次；对巡查发现的问题组织整改，不能解决的问题及时向上级河长或者河长制工作机构、相关部门报告；
（二）组织开展责任河湖漂浮物清理等日常保洁工作，配合开展责任河湖问题治理和执法监管；
（三）监督指导村（社区）级河长履行河湖治理管护职责；
（四）完成上级河长和本级总河长交办的任务；
（五）国家、省和市规定的其他职责。
数量下限 · 「不少于一次」
-/
def check_41ed45dc8920_12 := floorMet 1
theorem rule_41ed45dc8920_12 (actual : Nat) : check_41ed45dc8920_12 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_41ed45dc8920_12 0, check_41ed45dc8920_12 1, check_41ed45dc8920_12 2) = (false, true, true) := by decide

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文
第十三条　村（社区）级河长履行下列主要职责：
（一）开展河湖日常巡查，每周不少于一次；
（二）及时劝阻、制止涉河湖违法行为；对劝阻、制止无效的，应当及时向上级河长或者河长制工作机构、相关部门报告；
（三）在村（居）民中组织开展河湖保护宣传；
（四）完成上级河长交办的任务；
（五）国家、省和市规定的其他职责。
数量下限 · 「不少于一次」
-/
def check_41ed45dc8920_13 := floorMet 1
theorem rule_41ed45dc8920_13 (actual : Nat) : check_41ed45dc8920_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_41ed45dc8920_13 0, check_41ed45dc8920_13 1, check_41ed45dc8920_13 2) = (false, true, true) := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文
第五十二条　违反本条例第四十八条规定，非法出售、收购废旧电力设施器材的，由公安部门没收其违法所得，并处以违法所得二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_efe8b96558f0_52 := scaledBand 2 5
theorem rule_efe8b96558f0_52 (base paid : Nat) :
    check_efe8b96558f0_52 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_efe8b96558f0_52 101 201, check_efe8b96558f0_52 101 202, check_efe8b96558f0_52 101 505, check_efe8b96558f0_52 101 506, check_efe8b96558f0_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文
第二十四条　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_93fd6904b1ab_24 := moreThanHalf
theorem rule_93fd6904b1ab_24 (total yes : Nat) :
    check_93fd6904b1ab_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_93fd6904b1ab_24 6 3, check_93fd6904b1ab_24 6 4, check_93fd6904b1ab_24 5 3, check_93fd6904b1ab_24 5 6, check_93fd6904b1ab_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文
第五十一条　常务委员会表决法规草案表决稿，由全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_93fd6904b1ab_51 := moreThanHalf
theorem rule_93fd6904b1ab_51 (total yes : Nat) :
    check_93fd6904b1ab_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_93fd6904b1ab_51 6 3, check_93fd6904b1ab_51 6 4, check_93fd6904b1ab_51 5 3, check_93fd6904b1ab_51 5 6, check_93fd6904b1ab_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文
第五十七条　市人民政府、市中级人民法院、市人民检察院、专门委员会以及区（县）人民代表大会常务委员会可以向常务委员会提出法规解释要求。
法制工作委员会应当对法规解释要求进行审查，认为有必要作出解释的，应当研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
列入常务委员会会议议程的法规解释案，由法制工作委员会在会议上作法规解释草案说明，由分组会议对法规解释草案进行审议。
法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
常务委员会表决法规解释草案表决稿，由全体组成人员的过半数通过。
法规解释草案表决稿经表决通过后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_93fd6904b1ab_57 := moreThanHalf
theorem rule_93fd6904b1ab_57 (total yes : Nat) :
    check_93fd6904b1ab_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_93fd6904b1ab_57 6 3, check_93fd6904b1ab_57 6 4, check_93fd6904b1ab_57 5 3, check_93fd6904b1ab_57 5 6, check_93fd6904b1ab_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文
第二十三条　行政执法监督机构及其督察人员对被监督事项进行调查时，督察人员与所承办的监督事项有利害关系或者其他可能影响公正履行职责关系的，应当回避。督察人员的回避由监督机构负责人决定，监督机构负责人的回避由监督机关负责人决定。
除对当场发现必须及时予以纠正的违法或者不当行政执法行为进行检查外，督察人员履行监督职责时不得少于两人，并应当出示行政执法督察证件。
数量下限 · 「不得少于两人」
-/
def check_b08768e9fe3f_23 := floorMet 2
theorem rule_b08768e9fe3f_23 (actual : Nat) : check_b08768e9fe3f_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b08768e9fe3f_23 1, check_b08768e9fe3f_23 2, check_b08768e9fe3f_23 3) = (false, true, true) := by decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文
第十九条　有下列情形之一的，供电企业应当立即恢复供电，最迟不得超过二十四小时：
（一）被中断供电的用户停止窃电行为并承担相应责任的；
（二）被中断供电的用户依法提供担保的；
（三）电力行政主管部门作出恢复供电决定的。
供电企业由于供电设备的原因不能按照前款规定的时间恢复供电的，应当向用户说明情况，并同时告知恢复供电时间。
数量上限 · 「不得超过二十四小时」
-/
def check_a2babab9d3f5_19 := ceilingMet 24
theorem rule_a2babab9d3f5_19 (actual : Nat) : check_a2babab9d3f5_19 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_a2babab9d3f5_19 23, check_a2babab9d3f5_19 24, check_a2babab9d3f5_19 25) = (true, true, false) := by decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文
第二十一条　窃电量按下列方法计算确定：
（一）擅自在供电企业的供电设施或者他人的用电设施上接线用电的，按照私接设备的额定容量（千伏安视同千瓦）乘以窃电时间计算；
（二）采用其他方式窃电的，按照计费电能表标定的电流值（对装有限流器的，按限流器整定电流值）所指的容量乘以窃电时间计算。其中，对于计量装置有倍率的，还应当乘以相应的倍率。
窃电时间按照窃电日数乘以日窃电时间计算确定。
窃电时间无法查明的，窃电日数至少以一百八十日计算，但最多不超过三百六十五日。生产经营用户日窃电时间至少按十二小时计算，其他用户日窃电时间按六小时计算。
数量上限 · 「不超过三百六十五日」
-/
def check_a2babab9d3f5_21 := ceilingMet 365
theorem rule_a2babab9d3f5_21 (actual : Nat) : check_a2babab9d3f5_21 actual = true ↔ actual - 365 = 0 :=
  ceiling_excess 365 actual
example : (check_a2babab9d3f5_21 364, check_a2babab9d3f5_21 365, check_a2babab9d3f5_21 366) = (true, true, false) := by decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文
第二十四条　电力监督检查人员进行监督检查时，有权向供电企业或者用户了解有关执行电力法律、法规的情况，查阅有关资料，有权进入用电现场进行检查，对窃电行为进行调查、取证。
供电企业和用户对执行监督检查任务的电力监督检查人员应当提供方便。
电力监督检查人员进行监督检查时，不得少于两人，并出示广东省人民政府颁发的行政执法证。
数量下限 · 「不得少于两人」
-/
def check_a2babab9d3f5_24 := floorMet 2
theorem rule_a2babab9d3f5_24 (actual : Nat) : check_a2babab9d3f5_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a2babab9d3f5_24 1, check_a2babab9d3f5_24 2, check_a2babab9d3f5_24 3) = (false, true, true) := by decide

end LocalLaw.Supplement
