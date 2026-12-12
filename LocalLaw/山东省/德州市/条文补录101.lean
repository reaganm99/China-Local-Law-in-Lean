import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文
第十六条　乐陵金丝小枣种植企业、农民专业合作社、农业社会化服务组织应当建立生产记录，如实记载使用农业投入品的名称、来源、用法、用量和使用、停用的日期，病虫害的发生和防治情况，采摘日期等信息。
生产记录保存期限不得少于二年。禁止伪造、变造生产记录。
鼓励其他乐陵金丝小枣种植者建立生产记录。
数量下限 · 「不得少于二年」
-/
def check_44f21b9e8bee_16 := floorMet 2
theorem rule_44f21b9e8bee_16 (actual : Nat) : check_44f21b9e8bee_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_44f21b9e8bee_16 1, check_44f21b9e8bee_16 2, check_44f21b9e8bee_16 3) = (false, true, true) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文
第三十九条　在采暖供热期内，因特殊原因需要连续停止供热超过二十四小时的，供热企业应当提前二日通知热用户；因突发事故不能正常供热的，供热企业应当立即组织抢修并报告供热主管部门，及时通知受影响区域的热用户。连续停止供热二十四小时以上的，供热企业应当依据停供时间退还或者减收相应热费。
提前量 · 「提前二日」
-/
def check_43aa2e61ea56_39 := leadDifference 2
theorem rule_43aa2e61ea56_39 (actual : Nat) : check_43aa2e61ea56_39 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_43aa2e61ea56_39 1, check_43aa2e61ea56_39 2, check_43aa2e61ea56_39 3) = (-1, 0, 1) := by decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文
第二十条　公共体育场地设施应当向公众开放，开放时间与当地公众的工作、学习时间适当错开，并在公休日、国家法定节假日、学校寒暑假延长开放时间。
公共体育场地设施因维修、保养等原因需要暂时停止开放的，应当提前七日向社会公告，涉及重大安全隐患等紧急情况的除外。
提前量 · 「提前七日」
-/
def check_01a8c92a13f5_20 := leadDifference 7
theorem rule_01a8c92a13f5_20 (actual : Nat) : check_01a8c92a13f5_20 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_01a8c92a13f5_20 6, check_01a8c92a13f5_20 7, check_01a8c92a13f5_20 8) = (-1, 0, 1) := by decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文
第二十八条　学校应当按照国家有关规定开齐开足体育课、配足合格的体育教师，根据学生的年龄、性别和体质状况实施体育课教学，不得削减、占用或者变相占用体育课时间。
学校应当在大课间组织开展广播体操、眼保健操等体育活动，利用课后服务时段开展多种形式的体育运动，保证学生每天不少于一小时的校内锻炼时间。鼓励中小学校适当延长课间活动时间。
学校应当开展普及性体育运动，每学年至少举办一次全校性体育运动会，推动学生积极参加常规课余训练和体育竞赛。
提倡营造良好的家庭体育运动氛围，引导青少年进行户外体育锻炼和每天校外一小时体育活动。
数量下限 · 「不少于一小时」
-/
def check_01a8c92a13f5_28 := floorMet 1
theorem rule_01a8c92a13f5_28 (actual : Nat) : check_01a8c92a13f5_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_01a8c92a13f5_28 0, check_01a8c92a13f5_28 1, check_01a8c92a13f5_28 2) = (false, true, true) := by decide

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文
第六十七条　违反本条例规定，建设单位未按照规定建设配套社区养老服务设施将城镇居住区建设项目交付使用的，或者未按照规定将配套社区养老服务设施以及有关建设资料全部无偿移交所在地县（市、区）民政部门的，由住房城乡建设部门责令限期改正；逾期不改正的，处配套社区养老服务设施建设工程造价二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_ea2533851d58_67 := scaledBand 2 5
theorem rule_ea2533851d58_67 (base paid : Nat) :
    check_ea2533851d58_67 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_ea2533851d58_67 101 201, check_ea2533851d58_67 101 202, check_ea2533851d58_67 101 505, check_ea2533851d58_67 101 506, check_ea2533851d58_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文
第二十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_36473c9b213a_29 := moreThanHalf
theorem rule_36473c9b213a_29 (total yes : Nat) :
    check_36473c9b213a_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_36473c9b213a_29 6 3, check_36473c9b213a_29 6 4, check_36473c9b213a_29 5 3, check_36473c9b213a_29 5 6, check_36473c9b213a_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文
第四十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_36473c9b213a_46 := moreThanHalf
theorem rule_36473c9b213a_46 (total yes : Nat) :
    check_36473c9b213a_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_36473c9b213a_46 6 3, check_36473c9b213a_46 6 4, check_36473c9b213a_46 5 3, check_36473c9b213a_46 5 6, check_36473c9b213a_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文
第七十一条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
地方性法规解释的报批和公布适用本条例第四章的有关规定。
过半数 · 「过半数」
-/
def check_36473c9b213a_71 := moreThanHalf
theorem rule_36473c9b213a_71 (total yes : Nat) :
    check_36473c9b213a_71 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_36473c9b213a_71 6 3, check_36473c9b213a_71 6 4, check_36473c9b213a_71 5 3, check_36473c9b213a_71 5 6, check_36473c9b213a_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文
第三十条　供水单位因工程施工、设备设施维修等原因确需停止供水的，应当经城乡供水主管部门批准，并提前二十四小时通知相关用水户；因发生灾害或者紧急事故造成停水的，供水单位应当及时通知相关用水户，尽快恢复正常供水，并报告城乡供水主管部门。
连续超过十二小时不能恢复正常供水的，供水单位应当启动供水应急预案，保证居民基本生活用水需求。
提前量 · 「提前二十四小时」
-/
def check_85f4f6db0340_30 := leadDifference 24
theorem rule_85f4f6db0340_30 (actual : Nat) : check_85f4f6db0340_30 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_85f4f6db0340_30 23, check_85f4f6db0340_30 24, check_85f4f6db0340_30 25) = (-1, 0, 1) := by decide

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文
第十条　新建居住区、学校、医院、机关团体、部队、疗养院、公共文化设施等建设项目的绿地率不得低于百分之三十五，其他建设项目的绿地率应当符合国家相关规定。
比例下限 · 「不得低于百分之三十五」
-/
def check_fc2b1d646032_10 := fractionMin 35 100
theorem rule_fc2b1d646032_10 (total part : Nat) :
    check_fc2b1d646032_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_fc2b1d646032_10 100 34, check_fc2b1d646032_10 100 35, check_fc2b1d646032_10 100 36, check_fc2b1d646032_10 0 0, check_fc2b1d646032_10 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
