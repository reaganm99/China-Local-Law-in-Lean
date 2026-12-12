import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第五条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_f0f6c9e5c15a_5 := fractionMin 2 3
theorem rule_f0f6c9e5c15a_5 (total part : Nat) :
    check_f0f6c9e5c15a_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f0f6c9e5c15a_5 3 1, check_f0f6c9e5c15a_5 3 2, check_f0f6c9e5c15a_5 3 3, check_f0f6c9e5c15a_5 0 0, check_f0f6c9e5c15a_5 3 4) =
    (false, true, true, false, false) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第十一条　主席团主持市人民代表大会会议，履行下列职责：
（一）向会议提出议案和决议、决定草案；
（二）组织审议列入会议议程的议案和报告；
（三）听取和审议关于议案和有关报告审议、审查情况的报告，决定是否将议案和决议、决定草案提请会议表决；
（四）依法提出市人民代表大会常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，市人民代表大会专门委员会组成人员的人选；
（五）主持会议选举和表决，提出选举和通过人选办法草案；
（六）决定议案、质询案、罢免案的审议程序和处理意见；
（七）发布公告；
（八）其他应当由主席团处理的事项。
主席团作出决定，应当由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_f0f6c9e5c15a_11 := moreThanHalf
theorem rule_f0f6c9e5c15a_11 (total yes : Nat) :
    check_f0f6c9e5c15a_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f0f6c9e5c15a_11 6 3, check_f0f6c9e5c15a_11 6 4, check_f0f6c9e5c15a_11 5 3, check_f0f6c9e5c15a_11 5 6, check_f0f6c9e5c15a_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第十四条　代表团审议议案和有关报告，由代表团全体会议或者代表小组会议审议。
以代表团名义提出的议案、质询案、罢免案以及需要以代表团名义表达的意见，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f0f6c9e5c15a_14 := moreThanHalf
theorem rule_f0f6c9e5c15a_14 (total yes : Nat) :
    check_f0f6c9e5c15a_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f0f6c9e5c15a_14 6 3, check_f0f6c9e5c15a_14 6 4, check_f0f6c9e5c15a_14 5 3, check_f0f6c9e5c15a_14 5 6, check_f0f6c9e5c15a_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第三十三条　市人民代表大会代表在深入了解本地经济社会发展情况和社情民意的基础上，向市人民代表大会提出对各方面工作的建议、批评和意见。代表提出的建议、批评和意见，由市人民代表大会常务委员会代表工作委员会交由有关机关、组织研究办理。
承办的机关、组织应当与代表充分沟通，在了解代表意愿后开展办理工作，并在接到代表的建议、批评和意见之日起三个月内，至迟不得超过六个月，予以答复。代表对答复不满意的，可以提出意见，由市人民代表大会常务委员会代表工作委员会交由有关机关、组织或者其上级机关、组织再作研究处理，并负责答复。
市人民代表大会常务委员会对代表建议、批评和意见办理工作实施监督。代表的建议、批评和意见的办理情况以适当形式向社会公开。
数量上限 · 「不得超过六个月」
-/
def check_f0f6c9e5c15a_33 := ceilingMet 6
theorem rule_f0f6c9e5c15a_33 (actual : Nat) : check_f0f6c9e5c15a_33 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f0f6c9e5c15a_33 5, check_f0f6c9e5c15a_33 6, check_f0f6c9e5c15a_33 7) = (true, true, false) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第四十一条　市人民代表大会常务委员会主任、秘书长，市人民政府市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。市人民代表大会常务委员会副主任，市人民政府副市长的候选人数应当比应选人数多一至三人，市人民代表大会常务委员会委员的候选人数应当比应选人数多十分之一至五分之一，由市人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
如果提名的候选人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人数超过选举办法规定的差额数，由主席团将全部候选人名单提交代表酝酿讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
市人民代表大会换届选举时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_f0f6c9e5c15a_41 := floorMet 2
theorem rule_f0f6c9e5c15a_41 (actual : Nat) : check_f0f6c9e5c15a_41 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f0f6c9e5c15a_41 1, check_f0f6c9e5c15a_41 2, check_f0f6c9e5c15a_41 3) = (false, true, true) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第四十五条　选举省人民代表大会代表的候选人的名额，应多于应选代表名额五分之一至二分之一。
如果所提候选人的人数符合前款规定的差额比例，直接进行投票选举。如果所提候选人的人数超过前款规定的最高差额比例时，进行预选，根据预选时得票多少的顺序，按照市人民代表大会选举办法规定的具体差额比例，确定正式代表候选人名单，进行投票选举。
提名、酝酿代表候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_f0f6c9e5c15a_45 := floorMet 2
theorem rule_f0f6c9e5c15a_45 (actual : Nat) : check_f0f6c9e5c15a_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f0f6c9e5c15a_45 1, check_f0f6c9e5c15a_45 2, check_f0f6c9e5c15a_45 3) = (false, true, true) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文
第六十八条　大会全体会议表决议案、决议、决定，由全体代表的过半数通过。表决结果，由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_f0f6c9e5c15a_68 := moreThanHalf
theorem rule_f0f6c9e5c15a_68 (total yes : Nat) :
    check_f0f6c9e5c15a_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f0f6c9e5c15a_68 6 3, check_f0f6c9e5c15a_68 6 4, check_f0f6c9e5c15a_68 5 3, check_f0f6c9e5c15a_68 5 6, check_f0f6c9e5c15a_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文
第十三条　农村村民一户只能拥有一处农村宅基地，面积不得超过本省的规定。
农村住房建设每户建筑面积不得超过三百五十平方米，住房层数不得超过三层，住房檐口高度不得超过十一米。
数量上限 · 「不得超过十一米」
-/
def check_714b3f54f059_13 := ceilingMet 11
theorem rule_714b3f54f059_13 (actual : Nat) : check_714b3f54f059_13 actual = true ↔ actual - 11 = 0 :=
  ceiling_excess 11 actual
example : (check_714b3f54f059_13 10, check_714b3f54f059_13 11, check_714b3f54f059_13 12) = (true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第二十八条　户外广告的设置应当安全牢固、整洁美观、内容合法，不违背公序良俗，符合户外广告设置专项规划和国家、省规定的城市容貌标准。
违法设置的户外广告设施，无法确定其所有人和管理人的，城市管理主管部门应当在公共媒体发布公告，督促所有权人或者管理人改正。公告期不得少于六十日。公告期满，未改正的，由城市管理主管部门依法处理。
数量下限 · 「不得少于六十日」
-/
def check_cbe634df6daf_28 := floorMet 60
theorem rule_cbe634df6daf_28 (actual : Nat) : check_cbe634df6daf_28 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_cbe634df6daf_28 59, check_cbe634df6daf_28 60, check_cbe634df6daf_28 61) = (false, true, true) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第五十四条　城市管理行政执法时，执法人员不得少于两人，按照规定着装、佩戴标志，遵守执法程序，主动出示行政执法证件，并通过文字、音像等方式记录执法全过程，做到公平、公正、文明执法。
城市管理主管部门在作出行政处罚决定之前，应当告知当事人作出行政处罚决定的事实、理由及依据，并告知当事人依法享有的权利。
数量下限 · 「不得少于两人」
-/
def check_cbe634df6daf_54 := floorMet 2
theorem rule_cbe634df6daf_54 (actual : Nat) : check_cbe634df6daf_54 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cbe634df6daf_54 1, check_cbe634df6daf_54 2, check_cbe634df6daf_54 3) = (false, true, true) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十条　违反本条例第十五条第一款第一项、第三项和第四项规定的，按照本条例第五十九条的规定处理。
违反本条例第十五条第一款第二项规定的，由城市管理主管部门责令限期拆除，可以并处建设工程造价一倍以下罚款；逾期不拆除的，县级以上人民政府可以责令有关部门采取查封施工现场、强制拆除等措施。
违反本条例第十五条第二款规定的，由城市管理主管部门责令限期改正或者拆除；逾期未改正或者未拆除的，处二百元以下罚款。
违反前款规定，逾期未改正或者未拆除的，依法强制拆除。
罚款上限 · 「二百元以下罚款」
-/
def check_cbe634df6daf_60 := ceilingMet 20000
theorem rule_cbe634df6daf_60 (actual : Nat) : check_cbe634df6daf_60 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_cbe634df6daf_60 19999, check_cbe634df6daf_60 20000, check_cbe634df6daf_60 20001) = (true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十六条　违反本条例第四十二条第一项、第三项至六项规定的，由城市管理主管部门责令停止侵害，恢复原状，赔偿损失，可以处一百元以下罚款；违反第二项规定的，由城市管理主管部门责令停止侵害，赔偿损失，可以并处赔偿额两倍以下罚款。
罚款上限 · 「一百元以下罚款」
-/
def check_cbe634df6daf_76 := ceilingMet 10000
theorem rule_cbe634df6daf_76 (actual : Nat) : check_cbe634df6daf_76 actual = true ↔ actual - 10000 = 0 :=
  ceiling_excess 10000 actual
example : (check_cbe634df6daf_76 9999, check_cbe634df6daf_76 10000, check_cbe634df6daf_76 10001) = (true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十七条　违反本条例第四十三条第一项至三项规定的，由城市管理主管部门责令停止违法行为，可以处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_cbe634df6daf_77 := ceilingMet 20000
theorem rule_cbe634df6daf_77 (actual : Nat) : check_cbe634df6daf_77 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_cbe634df6daf_77 19999, check_cbe634df6daf_77 20000, check_cbe634df6daf_77 20001) = (true, true, false) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第八条　道路管理部门或者道路经营单位应当按照国家标准划设机动车道、非机动车道、人行道，根据道路条件和通行需要合理划设二轮车道、二轮车等候区。新建、改建、扩建道路时，应当将交通信号灯、交通标志、交通标线、交通监控、交通护栏、公交站台、智慧交通设备等交通设施与道路同时设计、同时施工、同时投入使用。有关单位在城市道路交通安全设施设计时，应当征求公安机关交通管理部门意见。在交通安全设施交付使用验收时，应当通知公安机关交通管理、应急管理等部门参加。交通设施竣工验收合格后方可通车运行。
交通信号灯、交通技术监控设备由公安机关交通管理部门负责维护和管理，其他交通安全设施由道路管理部门或者道路经营单位负责维护和管理。公安机关交通管理部门、道路管理部门的维护和管理经费纳入本级财政预算。
供电部门因检修、系统升级等工作需要对交通信号灯和交通监控采取停电措施，应当提前二十四小时通知当地公安机关交通管理部门。
提前量 · 「提前二十四小时」
-/
def check_ea365291c51e_8 := leadDifference 24
theorem rule_ea365291c51e_8 (actual : Nat) : check_ea365291c51e_8 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_ea365291c51e_8 23, check_ea365291c51e_8 24, check_ea365291c51e_8 25) = (-1, 0, 1) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第二十二条　电动自行车、残疾人机动轮椅车上道路行驶时，应当遵守下列规定：
（一）驾驶人应当年满十六周岁。
（二）设有非机动车道或者二轮车道的，应当在非机动车道或者二轮车道内行驶，未设非机动车道和二轮车道的，应当从靠车行道的右侧边缘算起1.5米范围内行驶，不得逆向行驶；行驶受阻不能正常通行时，可以借道行驶，并在通过后迅速驶回原车道。
（三）通过有交通信号灯控制的交叉路口，在二轮车等候区或者停止线以外等候放行时，设有非机动车信号灯的，按照非机动车信号灯的表示通行；未设非机动车信号灯的，按照机动车信号灯的表示通行。
（四）通过未设交通信号灯控制的交叉路口，在进入路口前慢行或者停车瞭望，应当让右方道路的来车先行。相对方向行驶的右转弯的车辆应当让左转弯的车辆先行。
（五）车辆转弯时，应当提前开启转向灯。夜间行驶时，应当开启前照灯和后位灯。
（六）与相邻行驶的车辆保持安全距离，在与行人混行的道路上应当避让行人。
（七）在人行道上的车辆应当就近驶入车行道。
（八）电动自行车限载一名十二周岁以下未成年人，搭载学龄前儿童的，应当使用安全座椅；残疾人机动轮椅车不得载人。
（九）驾驶人不得以手持方式使用手机。
（十）不得醉酒驾驶。
（十一）禁止加装遮阳遮雨、电瓶、高音喇叭等影响交通安全的装置。
（十二）法律法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_ea365291c51e_22 := floorMet 16
theorem rule_ea365291c51e_22 (actual : Nat) : check_ea365291c51e_22 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_ea365291c51e_22 15, check_ea365291c51e_22 16, check_ea365291c51e_22 17) = (false, true, true) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第二十三条　不符合国家标准的电动自行车上道路行驶时，除应当遵守本规定第二十二条第二至七项、第九项、第十一项的规定外，还应当遵守以下规定：
（一）驾驶人应当年满十八周岁；
（二）限搭载一人；
（三）驾驶人及乘坐人员应当佩戴安全头盔；
（四）不得酒后驾驶。
年满周岁 · 「年满十八周岁」
-/
def check_ea365291c51e_23 := floorMet 18
theorem rule_ea365291c51e_23 (actual : Nat) : check_ea365291c51e_23 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_ea365291c51e_23 17, check_ea365291c51e_23 18, check_ea365291c51e_23 19) = (false, true, true) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文
第三十一条　违反本条例第九条第一款规定新种植脐橙、油茶等经济林的，由市、县级人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照违法开垦或者种植面积，可以对个人处每平方米二元以下的罚款、对单位处每平方米十元以下的罚款。
罚款上限 · 「二元以下的罚款」
-/
def check_184970c0b804_31 := ceilingMet 200
theorem rule_184970c0b804_31 (actual : Nat) : check_184970c0b804_31 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_184970c0b804_31 199, check_184970c0b804_31 200, check_184970c0b804_31 201) = (true, true, false) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第二十七条　市、县（市、区）人民政府燃气主管部门应当会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布：
（一）低压管道的管壁外缘两侧不小于0.5米范围内的区域；
（二）中压管道的管壁外缘两侧不小于一米范围内的区域；
（三）次高压管道的管壁外缘两侧不小于二米范围内的区域；
（四）高压管道的管壁外缘两侧不小于五米范围内的区域；
（五）总储量二百立方米以下的燃气储配站周边不少于五十米内的区域；
（六）总储量二百立方米以上的燃气储配站周边不少于七十米内的区域；
（七）阀门井（室）、调压装置、计量装置、阴极保护装置等管道附属设施外壁不少于一米范围内的区域。
数量下限 · 「不少于五十米」
-/
def check_0193af348d4b_27 := floorMet 50
theorem rule_0193af348d4b_27 (actual : Nat) : check_0193af348d4b_27 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_0193af348d4b_27 49, check_0193af348d4b_27 50, check_0193af348d4b_27 51) = (false, true, true) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文
第二十九条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。法规通过后，依照第六章的规定报批与公布。
过半数 · 「过半数」
-/
def check_b2672f70f034_29 := moreThanHalf
theorem rule_b2672f70f034_29 (total yes : Nat) :
    check_b2672f70f034_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b2672f70f034_29 6 3, check_b2672f70f034_29 6 4, check_b2672f70f034_29 5 3, check_b2672f70f034_29 5 6, check_b2672f70f034_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文
第五十条　常务委员会会议表决法规草案表决稿，由全体组成人员的过半数通过。法规通过后，依照第六章的规定报批与公布。
过半数 · 「过半数」
-/
def check_b2672f70f034_50 := moreThanHalf
theorem rule_b2672f70f034_50 (total yes : Nat) :
    check_b2672f70f034_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b2672f70f034_50 6 3, check_b2672f70f034_50 6 4, check_b2672f70f034_50 5 3, check_b2672f70f034_50 5 6, check_b2672f70f034_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十八条　违反本条例规定，在饮用水水源保护区、准保护区毁坏水源林、护岸林和水源保护相关植被的，由县级以上人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款；拒不补种树木或者补种不符合国家有关规定的，由县级以上人民政府林业主管部门代为补种，所需费用由违法者承担。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_a65a7667c67c_38 := scaledBand 1 5
theorem rule_a65a7667c67c_38 (base paid : Nat) :
    check_a65a7667c67c_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_a65a7667c67c_38 101 100, check_a65a7667c67c_38 101 101, check_a65a7667c67c_38 101 505, check_a65a7667c67c_38 101 506, check_a65a7667c67c_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第四十条　违反本条例规定，使用炸鱼、毒鱼、电鱼等方法进行捕捞，或者在饮用水水源一级保护区进行捕捞作业的，由县级以上人民政府渔业主管部门没收渔获物和违法所得，并处五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
罚款上限 · 「五万元以下的罚款」
-/
def check_a65a7667c67c_40 := ceilingMet 5000000
theorem rule_a65a7667c67c_40 (actual : Nat) : check_a65a7667c67c_40 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a65a7667c67c_40 4999999, check_a65a7667c67c_40 5000000, check_a65a7667c67c_40 5000001) = (true, true, false) := by decide

end LocalLaw.Supplement
