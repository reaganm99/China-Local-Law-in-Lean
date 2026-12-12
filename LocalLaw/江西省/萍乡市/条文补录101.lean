import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第十八条　管道燃气经营者除遵守本条例第十七条规定外，还应当遵守下列规定：
1.  按照燃气发展规划和用户需求，制定年度计划，并向燃气主管部门报告计划实施情况；
2.  公布管道燃气报装、改装条件，不得拒绝供气区域内符合用气条件的单位和个人的报装、改装申请;
3.  在供气区域内向具备用气条件的单位和个人提供供气服务，并保证安全稳定供气；
4.  设立并公布二十四小时用户服务电话，并通过网络、微信等平台为用户缴纳、查询燃气收费等提供便利化服务；
5.  因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前七十二小时予以公告或者书面通知用户，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知用户；
6.  因气源供应紧张确需限制用户用气量的，应当向燃气主管部门报告，并提前告知用户； 
7.  建立燃气管网地理信息系统，每年向燃气主管部门和相关部门报送燃气管网设施现状图；
8.  停业或者歇业的，应当事先对其供气范围内的用户的正常用气作出妥善安排，并提前九十个工作日向所在地的县（区）燃气主管部门提出申请，经批准后，方可停业或者歇业；
9.  不得使用不符合国家标准、未经计量检定合格的计量装置。
提前量 · 「提前七十二小时」
-/
def check_481862debaf4_18 := leadDifference 72
theorem rule_481862debaf4_18 (actual : Nat) : check_481862debaf4_18 actual = 0 ↔ actual = 72 :=
  lead_exact 72 actual
example : (check_481862debaf4_18 71, check_481862debaf4_18 72, check_481862debaf4_18 73) = (-1, 0, 1) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第五十条　有下列行为之一的，由燃气主管部门责令限期改正；逾期不改正的，对单位可以处五万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任：
1.  违反本条例第二十五条第一款第八项规定，改变燃气用途或者转供燃气的；
2.  违反本条例第二十五条第一款第九项规定，擅自安装、改装、拆除户内燃气设施和燃气计量装置的；
3.  违反本条例第二十九条规定，未设立售后服务站点或者未配备经考核合格的燃气燃烧器具安装、维修人员的；
4.  违反本条例第三十条第一款规定，燃气燃烧器具的安装、维修作业不符合国家有关标准或者安装、使用不符合气源要求的燃气燃烧器具的。
罚款上限 · 「五万元以下罚款」
-/
def check_481862debaf4_50 := ceilingMet 5000000
theorem rule_481862debaf4_50 (actual : Nat) : check_481862debaf4_50 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_481862debaf4_50 4999999, check_481862debaf4_50 5000000, check_481862debaf4_50 5000001) = (true, true, false) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文
第二十七条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_918c4982f5e0_27 := moreThanHalf
theorem rule_918c4982f5e0_27 (total yes : Nat) :
    check_918c4982f5e0_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_918c4982f5e0_27 6 3, check_918c4982f5e0_27 6 4, check_918c4982f5e0_27 5 3, check_918c4982f5e0_27 5 6, check_918c4982f5e0_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文
第四十条　列入常务委员会会议议程的法规案，常务委员会有关工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在萍乡人大网站等媒体上向社会公布，征求意见，但是经主任会议决定不公开的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_918c4982f5e0_40 := floorMet 30
theorem rule_918c4982f5e0_40 (actual : Nat) : check_918c4982f5e0_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_918c4982f5e0_40 29, check_918c4982f5e0_40 30, check_918c4982f5e0_40 31) = (false, true, true) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文
第四十四条　法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_918c4982f5e0_44 := moreThanHalf
theorem rule_918c4982f5e0_44 (total yes : Nat) :
    check_918c4982f5e0_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_918c4982f5e0_44 6 3, check_918c4982f5e0_44 6 4, check_918c4982f5e0_44 5 3, check_918c4982f5e0_44 5 6, check_918c4982f5e0_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文
第五十八条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_918c4982f5e0_58 := moreThanHalf
theorem rule_918c4982f5e0_58 (total yes : Nat) :
    check_918c4982f5e0_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_918c4982f5e0_58 6 3, check_918c4982f5e0_58 6 4, check_918c4982f5e0_58 5 3, check_918c4982f5e0_58 5 6, check_918c4982f5e0_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文
第九条　市、县（区）人民政府应当会同株洲市同级人民政府建立联合河长制，每年对萍水河—渌水流域开展联合巡河不少于两次，会商解决巡河中发现的问题。
数量下限 · 「不少于两次」
-/
def check_b17670554fed_9 := floorMet 2
theorem rule_b17670554fed_9 (actual : Nat) : check_b17670554fed_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b17670554fed_9 1, check_b17670554fed_9 2, check_b17670554fed_9 3) = (false, true, true) := by decide

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文
第十五条　市人民代表大会常务委员会会同株洲市人民代表大会常务委员会对萍水河—渌水流域保护相关法律法规实施情况，每年协同开展监督不少于一次。
市、县（区）人民政府应当每年向本级人民代表大会常务委员会报告萍水河—渌水流域协同保护工作。
数量下限 · 「不少于一次」
-/
def check_b17670554fed_15 := floorMet 1
theorem rule_b17670554fed_15 (actual : Nat) : check_b17670554fed_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b17670554fed_15 0, check_b17670554fed_15 1, check_b17670554fed_15 2) = (false, true, true) := by decide

end LocalLaw.Supplement
