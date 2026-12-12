import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文
第二十七条　承办单位应当自交办之日起三个月内就办理情况和意见作出答复；涉及面广、办理难度大，需要延长办理时间的，应当向市人大常委会代表工作机构说明情况并告知代表，可以延长办理期限，但延长时间不得超过三个月。
协办单位应当自交办之日起二个月内将协办意见送主办单位。主办单位答复代表时，应当说明协办单位的意见。
数量上限 · 「不得超过三个月」
-/
def check_f8b6c7fc22d6_27 := ceilingMet 3
theorem rule_f8b6c7fc22d6_27 (actual : Nat) : check_f8b6c7fc22d6_27 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f8b6c7fc22d6_27 2, check_f8b6c7fc22d6_27 3, check_f8b6c7fc22d6_27 4) = (true, true, false) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文
第二十七条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1da5582e4105_27 := moreThanHalf
theorem rule_1da5582e4105_27 (total yes : Nat) :
    check_1da5582e4105_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1da5582e4105_27 6 3, check_1da5582e4105_27 6 4, check_1da5582e4105_27 5 3, check_1da5582e4105_27 5 6, check_1da5582e4105_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文
第三十四条　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会审议报告，对法规草案进行审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况及其他主要问题的汇报，对法规草案修改稿进行审议。
常务委员会会议第三次审议法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，对法规草案修改稿进行审议。
法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，形成法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_1da5582e4105_34 := moreThanHalf
theorem rule_1da5582e4105_34 (total yes : Nat) :
    check_1da5582e4105_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1da5582e4105_34 6 3, check_1da5582e4105_34 6 4, check_1da5582e4105_34 5 3, check_1da5582e4105_34 5 6, check_1da5582e4105_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文
第四十条　用人单位违反本条例第三十一条规定招用新的劳动者的，由劳动和社会保障行政部门按照实际新招用人数每人每月处以一百元以下罚款。
罚款上限 · 「一百元以下罚款」
-/
def check_6a04c9e59538_40 := ceilingMet 10000
theorem rule_6a04c9e59538_40 (actual : Nat) : check_6a04c9e59538_40 actual = true ↔ actual - 10000 = 0 :=
  ceiling_excess 10000 actual
example : (check_6a04c9e59538_40 9999, check_6a04c9e59538_40 10000, check_6a04c9e59538_40 10001) = (true, true, false) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文
第十二条　农村审计机构可以派出审计人员到被审计单位进行现场审计，必要时也可以要求被审计单位将审计所需资料按规定时间报送审计机构进行审计。
农村审计机构进行审计时，应当指派至少两名审计人员组成审计组，并在实施审计的三日前，向被审计单位送达审计通知书。被审计单位应当配合审计工作，提供必要的工作条件。
数量下限 · 「至少两名」
-/
def check_3e68379f5f17_12 := floorMet 2
theorem rule_3e68379f5f17_12 (actual : Nat) : check_3e68379f5f17_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3e68379f5f17_12 1, check_3e68379f5f17_12 2, check_3e68379f5f17_12 3) = (false, true, true) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第二十五条　规划条件分为强制性规划条件、限制性规划条件和建议性规划条件。建设单位或者个人应当按照规划条件进行建设，不得擅自变更。
因国家政策调整、重大基础设施建设、公益性公共设施建设、生态环境保护和文物保护等需要，确需变更强制性规划条件的，由市城乡规划主管部门会同市土地主管部门组织论证、公示后，报市人民政府决定并向社会公布。
变更限制性和建议性规划条件的，由建设单位或者个人报市城乡规划主管部门审查。决定变更的，由市城乡规划主管部门向社会公布。其中，变更限制性规划条件须由市城乡规划主管部门组织论证、公示，并将变更后的规划条件通报市土地主管部门。
上述公示时间不得少于十日。
数量下限 · 「不得少于十日」
-/
def check_480b70ef33e5_25 := floorMet 10
theorem rule_480b70ef33e5_25 (actual : Nat) : check_480b70ef33e5_25 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_480b70ef33e5_25 9, check_480b70ef33e5_25 10, check_480b70ef33e5_25 11) = (false, true, true) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第三十一条　依法需要办理建设项目选址意见书的，建设单位或者个人应当在取得选址意见书之日起一年内依法办理建设项目审批、核准手续。
建设单位或者个人应当在建设用地规划许可证核发之日起一年内依法办理用地批准手续，在取得建设工程规划许可证、乡村建设规划许可证之日起一年内依法办理建设工程施工许可证。
确需延期的，建设单位或者个人可以在本条第一款、第二款规定期限届满前三十日内向原审批机关提出申请，经批准可以延期一次，延长期限不得超过一年。建设单位或者个人未在规定的期限内办理相关手续，又未申请延期的，原建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_480b70ef33e5_31 := ceilingMet 1
theorem rule_480b70ef33e5_31 (actual : Nat) : check_480b70ef33e5_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_480b70ef33e5_31 0, check_480b70ef33e5_31 1, check_480b70ef33e5_31 2) = (true, true, false) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文
第四十八条　违反本条例第二十条第一款规定的，按照所偷取和破坏的管线井盖的数额，每个处一千元罚款。违反第二十条第二款规定的，没收违法所得，并按照所收购的管线井盖及器材的价值处以五倍以上十倍以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_18b1a9e58074_48 := scaledBand 5 10
theorem rule_18b1a9e58074_48 (base paid : Nat) :
    check_18b1a9e58074_48 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_18b1a9e58074_48 101 504, check_18b1a9e58074_48 101 505, check_18b1a9e58074_48 101 1010, check_18b1a9e58074_48 101 1011, check_18b1a9e58074_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文
第四十九条　违反本条例第二十三条、第四十六条规定，或者有下列行为之一的，责令其限期改正，可并处二万元以下的罚款；造成损失的，应当依法承担赔偿责任：
（一）对设在城市道路范围内的各类管线井盖的缺损未及时补缺或者修复的；
（二）在市政工程设施施工现场未设置明显标志和安全防围设施的；
（三）占用城市道路期满或者挖掘城市道路后不及时清理现场的；
（四）依附桥涵架设管线不按照规定办理批准手续的；
（五）破路抢修地下管线，不按照规定补办审批手续的。
罚款上限 · 「二万元以下的罚款」
-/
def check_18b1a9e58074_49 := ceilingMet 2000000
theorem rule_18b1a9e58074_49 (actual : Nat) : check_18b1a9e58074_49 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_18b1a9e58074_49 1999999, check_18b1a9e58074_49 2000000, check_18b1a9e58074_49 2000001) = (true, true, false) := by decide

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文
第五十一条　违反本条例第三十三条、第四十二条、第四十三条规定，或者有下列行为之一的，责令其限期改正，可并处二万元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）排水户未经许可向城市排水设施排放污水的；
（二）排水户排水水质不符合国家、省、市有关标准的；
（三）排水户不按照规定提供排水资料的；
（四）动迁城市排水设施不按照规定办理批准手续，或者未先建设替代的城市排水设施的；
（五）地下管线穿越城市排水设施不按照规定办理批准手续，或者未采取安全、保障措施的；
（六）排水户或者个人因意外事故致使有毒、有害或易燃、易爆物质进入排水管道未立即采取紧急措施并报告的；
（七）占用城市防洪防海潮设施期满后不及时清理现场的。
罚款上限 · 「二万元以下罚款」
-/
def check_18b1a9e58074_51 := ceilingMet 2000000
theorem rule_18b1a9e58074_51 (actual : Nat) : check_18b1a9e58074_51 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_18b1a9e58074_51 1999999, check_18b1a9e58074_51 2000000, check_18b1a9e58074_51 2000001) = (true, true, false) := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文
第二十九条　保障对象有下列行为之一的，由区民政部门给予批评教育或者警告，追回其冒领的最低生活保障补助金；情节严重的，处冒领金额一倍以上三倍以下罚款：
(一)采取虚报、隐瞒、伪造等手段，骗取享受最低生活保障待遇的；
(二)在保障期限内家庭收入、家庭财产情况好转或者家庭人口减少的，不按照规定向管理机关履行告知义务，继续享受最低生活保障待遇的。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_1ae0a8d58382_29 := scaledBand 1 3
theorem rule_1ae0a8d58382_29 (base paid : Nat) :
    check_1ae0a8d58382_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1ae0a8d58382_29 101 100, check_1ae0a8d58382_29 101 101, check_1ae0a8d58382_29 101 303, check_1ae0a8d58382_29 101 304, check_1ae0a8d58382_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第十一条　首届业主委员会委员候选人由业主自荐和推荐产生，并按照物业管理区域内不同物业类型、不同幢(梯)及相应建筑面积均衡分布。同一物业类型、同一幢(梯)按照推荐票多少顺序确定委员候选人。
筹备组应当将前款规定的候选人名单在物业管理区域内公示，公示时间应当不少于七日。业主有异议的，筹备组应当核实和处理，及时向业主反馈，并将处理情况向业主大会会议报告。
数量下限 · 「不少于七日」
-/
def check_19c266686d9d_11 := floorMet 7
theorem rule_19c266686d9d_11 (actual : Nat) : check_19c266686d9d_11 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_19c266686d9d_11 6, check_19c266686d9d_11 7, check_19c266686d9d_11 8) = (false, true, true) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第十二条　业主委员会由委员五至十三人的单数组成，每名委员具有同等表决权；业主委员会委员实行差额选举，按照候选人得票多少顺序当选。
每届业主委员会委员任期不超过五年，可以连选连任；委员的条件、人数、任期等具体事项由业主大会决定。
数量上限 · 「不超过五年」
-/
def check_19c266686d9d_12 := ceilingMet 5
theorem rule_19c266686d9d_12 (actual : Nat) : check_19c266686d9d_12 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_19c266686d9d_12 4, check_19c266686d9d_12 5, check_19c266686d9d_12 6) = (true, true, false) := by decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文
第四十四条　禁止十二时至十四时三十分、二十二时至次日六时在居住区、文教区以及其他噪声敏感建筑物集中区域从事噪声、振动超标的经营、作业。但抢修、抢险作业和因生产工艺要求或者其他特殊需要必须连续作业的建设施工除外。
在前款规定的时间段内因生产工艺要求或者其他特殊需要必须连续进行建设施工作业的，应当有生态环境主管部门出具的证明，法律、法规另有规定的除外。生态环境主管部门出具证明需要行政协助的，有关工程建设主管部门应当按照规定提供必要的行政协助。噪声排放者应当提前三日将具体施工内容、施工时段和减振降噪措施告知可能受影响的单位和居民。
中、高考前十五日内和考试期间，在居住区、文教区以及居住、商业、工业混杂区，不得从事产生噪声、振动超标活动。在考试期间考场周围三百米范围内按照居住区、文教区I类噪声、振动排放标准执行。
提前量 · 「提前三日」
-/
def check_993539fdd7ec_44 := leadDifference 3
theorem rule_993539fdd7ec_44 (actual : Nat) : check_993539fdd7ec_44 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_993539fdd7ec_44 2, check_993539fdd7ec_44 3, check_993539fdd7ec_44 4) = (-1, 0, 1) := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第四十条　承租社会保障性住房的，其家庭人口、户籍、收入（资产）、住房等情况发生变化时，应当主动申报。市住房保障行政管理部门对不符合承租条件的，收回社会保障性住房。
承租社会保障性住房合同期满需继续承租的，应当提前三个月向市住房保障行政管理部门提出申请。经审核仍符合承租条件的，续签租赁合同，并按照规定实行租金补助。
租赁合同期满未再申请或者经审核不符合承租条件的，房屋由市住房保障行政管理部门收回。
提前量 · 「提前三个月」
-/
def check_8714938a5e45_40 := leadDifference 3
theorem rule_8714938a5e45_40 (actual : Nat) : check_8714938a5e45_40 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_8714938a5e45_40 2, check_8714938a5e45_40 3, check_8714938a5e45_40 4) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
