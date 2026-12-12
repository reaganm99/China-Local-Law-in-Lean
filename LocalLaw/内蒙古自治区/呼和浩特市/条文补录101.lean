import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文
第三十三条　代表因故不能出席市人民代表大会会议的，应当在会议召开十日前，向市人民代表大会常务委员会书面提出请假，由主任会议批准。代表在一届任期内请假一般不得超过两次。
代表因故不能参加代表联组、代表小组活动时，必须分别向代表联组、代表小组请假。
数量上限 · 「不得超过两次」
-/
def check_271db2382d6f_33 := ceilingMet 2
theorem rule_271db2382d6f_33 (actual : Nat) : check_271db2382d6f_33 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_271db2382d6f_33 1, check_271db2382d6f_33 2, check_271db2382d6f_33 3) = (true, true, false) := by decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文
第二十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6d9f1df4566d_29 := moreThanHalf
theorem rule_6d9f1df4566d_29 (total yes : Nat) :
    check_6d9f1df4566d_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6d9f1df4566d_29 6 3, check_6d9f1df4566d_29 6 4, check_6d9f1df4566d_29 5 3, check_6d9f1df4566d_29 5 6, check_6d9f1df4566d_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文
第四十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其起草、修改的说明向社会公布，征求意见。必要时，法制委员会可以在常务委员会第二次审议后，将地方性法规草案修改稿及修改情况的报告向社会公布，再次征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_6d9f1df4566d_41 := floorMet 30
theorem rule_6d9f1df4566d_41 (actual : Nat) : check_6d9f1df4566d_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6d9f1df4566d_41 29, check_6d9f1df4566d_41 30, check_6d9f1df4566d_41 31) = (false, true, true) := by decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文
第四十二条　常务委员会第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组或者联组会议对地方性法规草案修改稿进行审议。
拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规实施的社会效果和可能出现的问题、出台时机等进行评估。评估情况由法制委员会在审议结果报告中予以说明。
地方性法规有关问题部门间争议较大的，可以引入第三方评估，充分听取各方面意见。
地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿和地方性法规草案修改稿修改情况的报告，由常务委员会主任会议决定提请本次常务委员会全体会议表决，并由法制委员会作地方性法规草案修改稿修改情况的报告。
地方性法规必须由市人民代表大会常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_6d9f1df4566d_42 := moreThanHalf
theorem rule_6d9f1df4566d_42 (total yes : Nat) :
    check_6d9f1df4566d_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6d9f1df4566d_42 6 3, check_6d9f1df4566d_42 6 4, check_6d9f1df4566d_42 5 3, check_6d9f1df4566d_42 5 6, check_6d9f1df4566d_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文
第五十三条　地方性法规解释草案经常务委员会审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出地方性法规解释草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_6d9f1df4566d_53 := moreThanHalf
theorem rule_6d9f1df4566d_53 (total yes : Nat) :
    check_6d9f1df4566d_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6d9f1df4566d_53 6 3, check_6d9f1df4566d_53 6 4, check_6d9f1df4566d_53 5 3, check_6d9f1df4566d_53 5 6, check_6d9f1df4566d_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文
第二十四条　常务委员会会议必须有常务委员会全体组成人员过半数出席，方可举行。
过半数 · 「过半数」
-/
def check_1e6d29cf4ee6_24 := moreThanHalf
theorem rule_1e6d29cf4ee6_24 (total yes : Nat) :
    check_1e6d29cf4ee6_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1e6d29cf4ee6_24 6 3, check_1e6d29cf4ee6_24 6 4, check_1e6d29cf4ee6_24 5 3, check_1e6d29cf4ee6_24 5 6, check_1e6d29cf4ee6_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文
第三十二条　常务委员会表决议案，采用无记名方式、举手方式或者其他方式，以全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_1e6d29cf4ee6_32 := moreThanHalf
theorem rule_1e6d29cf4ee6_32 (total yes : Nat) :
    check_1e6d29cf4ee6_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1e6d29cf4ee6_32 6 3, check_1e6d29cf4ee6_32 6 4, check_1e6d29cf4ee6_32 5 3, check_1e6d29cf4ee6_32 5 6, check_1e6d29cf4ee6_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文
第六条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
常务委员会举行会议时，常务委员会组成人员应当出席会议。因病或者其他特殊原因不能出席的，通过常务委员会办公室向常务委员会主任书面请假。
常务委员会办公室应当向常务委员会主任报告常务委员会组成人员出席会议的情况和缺席的原因。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_225dcff0277c_6 := moreThanHalf
theorem rule_225dcff0277c_6 (total yes : Nat) :
    check_225dcff0277c_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_225dcff0277c_6 6 3, check_225dcff0277c_6 6 4, check_225dcff0277c_6 5 3, check_225dcff0277c_6 5 6, check_225dcff0277c_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文
第三十五条　表决议案，由常务委员会全体组成人员的过半数通过。
表决结果，由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_225dcff0277c_35 := moreThanHalf
theorem rule_225dcff0277c_35 (total yes : Nat) :
    check_225dcff0277c_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_225dcff0277c_35 6 3, check_225dcff0277c_35 6 4, check_225dcff0277c_35 5 3, check_225dcff0277c_35 5 6, check_225dcff0277c_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文
第十二条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
市人民代表大会举行会议的时候，市人民代表大会代表应当按时出席会议，因病或者其他特殊原因不能出席的，应当向大会秘书处书面请假。大会秘书处应当向主席团报告代表出席会议的情况和缺席的原因。
代表应当勤勉尽责，认真审议各项议案和报告，积极发表意见，严格遵守会议纪律。
比例下限 · 「三分之二以上」
-/
def check_c55ad1cb84af_12 := fractionMin 2 3
theorem rule_c55ad1cb84af_12 (total part : Nat) :
    check_c55ad1cb84af_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_c55ad1cb84af_12 3 1, check_c55ad1cb84af_12 3 2, check_c55ad1cb84af_12 3 3, check_c55ad1cb84af_12 0 0, check_c55ad1cb84af_12 3 4) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文
第十六条　主席团主持市人民代表大会会议。
主席团会议必须有三分之二以上主席团成员出席，始得举行。主席团的决定由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_c55ad1cb84af_16 := moreThanHalf
theorem rule_c55ad1cb84af_16 (total yes : Nat) :
    check_c55ad1cb84af_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c55ad1cb84af_16 6 3, check_c55ad1cb84af_16 6 4, check_c55ad1cb84af_16 5 3, check_c55ad1cb84af_16 5 6, check_c55ad1cb84af_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文
第二十条　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
以代表团名义提出的议案、质询案，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c55ad1cb84af_20 := moreThanHalf
theorem rule_c55ad1cb84af_20 (total yes : Nat) :
    check_c55ad1cb84af_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c55ad1cb84af_20 6 3, check_c55ad1cb84af_20 6 4, check_c55ad1cb84af_20 5 3, check_c55ad1cb84af_20 5 6, check_c55ad1cb84af_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文
第三十条　列入会议议程的地方性法规案，大会全体会议听取该法规案的说明后，由各代表团审议，并由有关专门委员会审议。
法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和草案修改稿；对重要的不同意见应当在审议结果报告中予以说明，对有关专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。审议结果报告和草案修改稿，经主席团审议通过后，印发会议。
法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
有关的专门委员会的审议意见应当及时印发会议。
过半数 · 「过半数」
-/
def check_c55ad1cb84af_30 := moreThanHalf
theorem rule_c55ad1cb84af_30 (total yes : Nat) :
    check_c55ad1cb84af_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c55ad1cb84af_30 6 3, check_c55ad1cb84af_30 6 4, check_c55ad1cb84af_30 5 3, check_c55ad1cb84af_30 5 6, check_c55ad1cb84af_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文
第四十六条　市人民代表大会常务委员会主任、秘书长，市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以进行等额选举。
市人民代表大会常务委员会副主任，副市长的候选人数应比应选人数多一至三人，市人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一，进行差额选举。
市出席自治区人民代表大会代表候选人的名额，应多于应选代表名额五分之一至二分之一，进行差额选举。
市人民代表大会补选市人民代表大会常务委员会主任、副主任、秘书长、委员，市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长，候选人数可以多于应选人数，也可以同应选人数相等。选举办法由本级人民代表大会决定。
在市人民代表大会会议期间，市人民代表大会各专门委员会成员的补选，其人选由主席团在代表中提名，大会通过。
市人民代表大会选举办法草案，经主席团讨论，交各代表团审议后，由主席团提请大会全体会议通过。
市人民代表大会换届选举市国家机关领导人员及市出席自治区人民代表大会代表时，对候选人提名、酝酿的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_c55ad1cb84af_46 := floorMet 2
theorem rule_c55ad1cb84af_46 (actual : Nat) : check_c55ad1cb84af_46 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c55ad1cb84af_46 1, check_c55ad1cb84af_46 2, check_c55ad1cb84af_46 3) = (false, true, true) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文
第六十二条　市人民代表大会进行选举和通过决议，以全体代表的过半数通过。表决结果，由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_c55ad1cb84af_62 := moreThanHalf
theorem rule_c55ad1cb84af_62 (total yes : Nat) :
    check_c55ad1cb84af_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c55ad1cb84af_62 6 3, check_c55ad1cb84af_62 6 4, check_c55ad1cb84af_62 5 3, check_c55ad1cb84af_62 5 6, check_c55ad1cb84af_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文
第四条　在本市行政区域内居住一年以上的适龄公民，每人每年应当义务植树三至五棵，或者承担相应劳动量的其他绿化任务。
未满十八周岁的适龄公民，应当根据实际情况，就近安排义务植树或者参加力所能及的绿化劳动。
未满周岁 · 「未满十八周岁」
-/
def check_8b889ea7ac66_4 := younger 18
theorem rule_8b889ea7ac66_4 (actual : Nat) : check_8b889ea7ac66_4 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_8b889ea7ac66_4 17, check_8b889ea7ac66_4 18, check_8b889ea7ac66_4 19) = (true, false, false) := by decide

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文
第十条　自公路两侧公路用地外缘起的下列范围为公路建筑控制区：
（一）国道不少于二十米；
（二）省道不少于十五米；
（三）县道不少于十米；
（四）乡道不少于五米。
高速公路和一级公路两侧建筑控制区不少于三十米，二级公路不少于二十米。
公路建筑控制区范围内，除公路保护需要外，禁止修建各种建筑物和地面构筑物。
数量下限 · 「不少于十五米」
-/
def check_36fb88c595ba_10 := floorMet 15
theorem rule_36fb88c595ba_10 (actual : Nat) : check_36fb88c595ba_10 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_36fb88c595ba_10 14, check_36fb88c595ba_10 15, check_36fb88c595ba_10 16) = (false, true, true) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第十五条　再生水经营单位应当与用户签订再生水供水合同，水质应当符合国家规定的水质标准，不得擅自停止供水。因工程施工、设备维修等原因需要停止向用户供水的，应当提前四十八小时通知用户。需要紧急抢修的，可以先实施抢修。任何单位和个人不得阻碍再生水利用设施的抢修。
提前量 · 「提前四十八小时」
-/
def check_f939f8f6d0f4_15 := leadDifference 48
theorem rule_f939f8f6d0f4_15 (actual : Nat) : check_f939f8f6d0f4_15 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_f939f8f6d0f4_15 47, check_f939f8f6d0f4_15 48, check_f939f8f6d0f4_15 49) = (-1, 0, 1) := by decide

/- 《呼和浩特市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be
原文
第九条　国家机关、社会团体应当根据工作性质和特点，通过短期培训、专题讲座、国防形势报告会、过军事活动日等形式，每年开展国防教育活动不少于两次。
数量下限 · 「不少于两次」
-/
def check_e3b179dc95d2_9 := floorMet 2
theorem rule_e3b179dc95d2_9 (actual : Nat) : check_e3b179dc95d2_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e3b179dc95d2_9 1, check_e3b179dc95d2_9 2, check_e3b179dc95d2_9 3) = (false, true, true) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文
第三十三条　违反本条例的规定，市和旗县区人民政府地名行政主管部门和乡（镇）人民政府应当设置地名标志的没有设置或者未按照国家规定的标准设置的，由其上级行政主管部门责令限期改正。其他责任主体应当设置地名标志没有设置或者未按照国家规定的标准设置的，由市和旗县区人民政府地名行政主管部门责令其按照国家标准设置，逾期不按规定设置的，处以制作地名标志所需费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_9eac690d36ba_33 := scaledBand 1 3
theorem rule_9eac690d36ba_33 (base paid : Nat) :
    check_9eac690d36ba_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9eac690d36ba_33 101 100, check_9eac690d36ba_33 101 101, check_9eac690d36ba_33 101 303, check_9eac690d36ba_33 101 304, check_9eac690d36ba_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第二十条　城乡规划编制过程中，组织编制机关应当将城乡规划草案予以公告，并采取论证会、听证会或者其他方式广泛征求社会公众意见。公告时间不得少于三十日。组织编制机关应当充分考虑专家、公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
经依法批准的城乡规划，除法律、法规规定不得公开的内容外，应当通过城市规划展览馆、公示栏、新闻媒体或者城乡规划主管部门网站等进行公布。
数量下限 · 「不得少于三十日」
-/
def check_24cb41f81f3e_20 := floorMet 30
theorem rule_24cb41f81f3e_20 (actual : Nat) : check_24cb41f81f3e_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_24cb41f81f3e_20 29, check_24cb41f81f3e_20 30, check_24cb41f81f3e_20 31) = (false, true, true) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第三十四条　建设项目选址意见书有效期为一年，确需延期的，应当在期满三十日前向城乡规划主管部门提出申请，经批准后可延续一次，期限不得超过一年。未获得延续批准或者在有效期内未取得建设用地规划许可证的，建设项目选址意见书失效。
数量上限 · 「不得超过一年」
-/
def check_24cb41f81f3e_34 := ceilingMet 1
theorem rule_24cb41f81f3e_34 (actual : Nat) : check_24cb41f81f3e_34 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_24cb41f81f3e_34 0, check_24cb41f81f3e_34 1, check_24cb41f81f3e_34 2) = (true, true, false) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第三十六条　以出让方式提供国有土地使用权的，在国有土地使用权出让前，城乡规划主管部门应当依据控制性详细规划，提出出让地块的位置、使用性质、开发强度等规划条件，作为国有土地使用权出让合同的组成部分。未确定规划条件的地块，不得出让国有土地使用权。
城乡规划主管部门不得在建设用地规划许可证中，擅自改变作为国有土地使用权出让合同组成部分的规划条件。
已经投入使用的土地及其地上建筑物、构筑物和其他设施发生出让、转让且无建设要求的，应当将现状条件作为国有土地使用权出让、转让合同的规划条件予以出让、转让；有建设要求的，需另行申请规划条件。
规划条件书的有效期为一年，确需延期的，应当在期满三十日前向城乡规划主管部门提出申请，经批准后可延续一次，期限不得超过一年。未获得延续批准或者在有效期内未得到有关部门批准或者核准的，规划条件书失效。
数量上限 · 「不得超过一年」
-/
def check_24cb41f81f3e_36 := ceilingMet 1
theorem rule_24cb41f81f3e_36 (actual : Nat) : check_24cb41f81f3e_36 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_24cb41f81f3e_36 0, check_24cb41f81f3e_36 1, check_24cb41f81f3e_36 2) = (true, true, false) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第三十九条　建设单位或者个人在取得建设用地规划许可证后，方可办理用地审批手续。
建设用地规划许可证有效期为一年，确需延期的，建设单位或者个人应当在期满三十日前向城乡规划主管部门提出申请，经批准后可延续一次，期限不得超过一年。未获得延续批准或者在有效期内未取得土地主管部门批准用地文件的，建设用地规划许可证失效。
数量上限 · 「不得超过一年」
-/
def check_24cb41f81f3e_39 := ceilingMet 1
theorem rule_24cb41f81f3e_39 (actual : Nat) : check_24cb41f81f3e_39 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_24cb41f81f3e_39 0, check_24cb41f81f3e_39 1, check_24cb41f81f3e_39 2) = (true, true, false) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第四十二条　建设工程规划许可证有效期为二年。确需延期的，建设单位或者个人应当在期满三十日前向城乡规划主管部门提出申请，经批准后可延续一次，期限不得超过一年。未获得延续批准或者未按照相关法律法规规定期限开工建设的，建设工程规划许可证失效。
数量上限 · 「不得超过一年」
-/
def check_24cb41f81f3e_42 := ceilingMet 1
theorem rule_24cb41f81f3e_42 (actual : Nat) : check_24cb41f81f3e_42 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_24cb41f81f3e_42 0, check_24cb41f81f3e_42 1, check_24cb41f81f3e_42 2) = (true, true, false) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第四十五条　涉及日照需求的建筑间距，应当符合国家强制性标准，采取日照间距系数或者日照分析方法确定。建筑高度24米以下的建筑物与其北侧住宅的建筑间距系数不少于1.73；建筑高度24米以上的建筑物与其北侧住宅的建筑间距，应当按照北侧住宅大寒日不少于两小时的日照标准确定。
采取日照分析方法确定建筑间距时，编制日照分析报告的单位应当具备城乡规划编制资质，采用经国家技术检测、鉴定合格的日照分析软件。
数量下限 · 「不少于两小时」
-/
def check_24cb41f81f3e_45 := floorMet 2
theorem rule_24cb41f81f3e_45 (actual : Nat) : check_24cb41f81f3e_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_24cb41f81f3e_45 1, check_24cb41f81f3e_45 2, check_24cb41f81f3e_45 3) = (false, true, true) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第五十条　乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设应当使用集体建设用地。城乡规划主管部门在核发乡村建设规划许可证前，应当书面征询土地主管部门意见。建设单位或者个人在取得乡村建设规划许可证后，方可办理用地审批手续。
乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设竣工验收和竣工资料报送的具体办法由市人民政府制定。
乡村建设规划许可证有效期为二年，确需延期的，应当在期满三十日前向城乡规划主管部门提出申请，经批准后可延续一次，期限不得超过一年。未获得延续批准或者在有限期限内未取得土地主管部门的批准文件的，乡村建设规划许可证失效。
数量上限 · 「不得超过一年」
-/
def check_24cb41f81f3e_50 := ceilingMet 1
theorem rule_24cb41f81f3e_50 (actual : Nat) : check_24cb41f81f3e_50 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_24cb41f81f3e_50 0, check_24cb41f81f3e_50 1, check_24cb41f81f3e_50 2) = (true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第三十三条　供水企业应当保持不间断供水，不得擅自停止供水。
因工程施工、设备维修等原因确需停止供水的，应当经市人民政府供水行政主管部门批准并提前二十四小时通知用水户；需大面积停水的，应当提前四十八小时通过电视台、广播电台、报纸、官方网站等新闻媒体向社会发布公告。因维修、抢修停止供水超过四十八小时的，供水企业应当向居民用水户提供临时用水，保证居民基本生活用水需求；因发生灾害或者突发性事故不能提前通知的，应当在抢修的同时通知用水户，并向市人民政府供水行政主管部门报告，尽快恢复正常供水。
提前量 · 「提前二十四小时」
-/
def check_b3d531296679_33 := leadDifference 24
theorem rule_b3d531296679_33 (actual : Nat) : check_b3d531296679_33 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_b3d531296679_33 23, check_b3d531296679_33 24, check_b3d531296679_33 25) = (-1, 0, 1) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第四十五条　任何用水户不得阻碍供水企业根据供水管网负荷能力发展新用水户，不得妨碍供水企业统一管理、维护供水管网设施。
供电部门应当保证供水企业连续用电，确需停电维护时应当提前四十八小时通知供水企业。非供水企业原因造成停水的，由造成停水的企业或者个人承担相应的法律责任。
提前量 · 「提前四十八小时」
-/
def check_b3d531296679_45 := leadDifference 48
theorem rule_b3d531296679_45 (actual : Nat) : check_b3d531296679_45 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_b3d531296679_45 47, check_b3d531296679_45 48, check_b3d531296679_45 49) = (-1, 0, 1) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文
第十四条　在中心城区城镇开发边界内，各类建设项目的绿地率应当达到下列标准：
（一）新建居住用地绿地率不得低于百分之三十五，旧城改造区新建居住用地绿地率不得低于百分之三十；大中专院校、医院、休疗养院所、机关团体、公共文化设施、部队等单位的绿地率不得低于百分之三十五；交通枢纽、商业中心的绿地率不得低于百分之二十；工业用地和物流仓储用地绿地率不宜大于百分之二十；
（二）城市新建道路，主干道每侧绿地宽度不得低于十五米，次干道每侧绿地宽度不得低于十米；
（三）其它绿地按照《国土空间调查、规划、用途等管制用地用海分类指南（试行）》和《公园设计规范》等国家规范标准执行。
数量下限 · 「不得低于十五米」
-/
def check_e4c762e9c138_14 := floorMet 15
theorem rule_e4c762e9c138_14 (actual : Nat) : check_e4c762e9c138_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e4c762e9c138_14 14, check_e4c762e9c138_14 15, check_e4c762e9c138_14 16) = (false, true, true) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第二十七条　城市道路照明设施应当保持经常性完好率，建立严格的检查和考核制度，使亮灯率不低于百分之九十五。因工程建设和其他原因需要拆除、迁移、占用城市道路照明设施或者接用路灯电源的，应当经市城乡建设行政主管部门批准，并缴纳有关费用。
城市道路照明设施发生故障，市城乡建设行政主管部门应当及时抢修，恢复照明。
比例下限 · 「不低于百分之九十五」
-/
def check_096d2dc21377_27 := fractionMin 95 100
theorem rule_096d2dc21377_27 (total part : Nat) :
    check_096d2dc21377_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 95 * total - 100 * part = 0 :=
  fraction_min_gap 95 100 total part
example : (check_096d2dc21377_27 100 94, check_096d2dc21377_27 100 95, check_096d2dc21377_27 100 96, check_096d2dc21377_27 0 0, check_096d2dc21377_27 100 101) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第三十八条　   违反本条例规定，有下列行为之一的，由市城乡建设行政主管部门责令限期改正，可以处以两万元以下罚款；对他人造成人身伤害或者财产损失的，由挖掘、占用城市道路方承担赔偿责任；造成严重后果的应当追究刑事责任。
（一）超范围、超期限挖掘或者占用城市道路设施的；
（二）挖掘或者占用城市道路设施未按规定设置交通安全护栏和警示标志的；
（三）挖掘完工后未按规定回填的；
（四）挖掘、占用结束后未及时清理现场、拆除临时设施的。
罚款上限 · 「两万元以下罚款」
-/
def check_096d2dc21377_38 := ceilingMet 2000000
theorem rule_096d2dc21377_38 (actual : Nat) : check_096d2dc21377_38 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_096d2dc21377_38 1999999, check_096d2dc21377_38 2000000, check_096d2dc21377_38 2000001) = (true, true, false) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第三十九条　  违反本条例规定，城市地下管线产权单位未补办批准手续的，由市城乡建设行政主管部门责令改正，可以处以两万元以下罚款。
罚款上限 · 「两万元以下罚款」
-/
def check_096d2dc21377_39 := ceilingMet 2000000
theorem rule_096d2dc21377_39 (actual : Nat) : check_096d2dc21377_39 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_096d2dc21377_39 1999999, check_096d2dc21377_39 2000000, check_096d2dc21377_39 2000001) = (true, true, false) := by decide

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文
第二十五条　违反本条例规定，擅自移动或者损坏基本菜田保护标志的，由旗县区农业行政主管部门责令其限期恢复原状，可以处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_e87c20c9ba9e_25 := ceilingMet 100000
theorem rule_e87c20c9ba9e_25 (actual : Nat) : check_e87c20c9ba9e_25 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_e87c20c9ba9e_25 99999, check_e87c20c9ba9e_25 100000, check_e87c20c9ba9e_25 100001) = (true, true, false) := by decide

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文
第二十九条　有机化工、制药、电子设备制造、包装印刷、家具制造以及其他产生含挥发性有机物废气的生产和服务活动，应当在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施，保持正常运行；无法密闭的，应当采取措施减少废气排放，达到国家、自治区规定和本市执行的大气排放标准，防止污染周边环境。新建、扩建和改建以上排放挥发性有机物的企业，应当使用低（无）挥发性有机物含量的原辅材料。
工业涂装企业和涉及喷涂作业的机动车维修服务企业，应当按照规定安装、使用污染防治设施，使用低挥发性有机物含量的涂料，或者进行工艺改造，并对原辅材料储运、加工生产、废弃物处置等环节实施全过程控制，确保排放达到国家、自治区规定和本市执行的大气排放标准；应当建立与挥发性有机物排放有关的台账，台账的保存时间不得少于五年。
石油、化工及其他生产和使用有机溶剂的企业，应当采取措施对管道、设备进行日常维护、维修，减少物料的泄漏，对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制，确有排放的，应当达到国家、自治区规定和本市执行的大气排放标准；物料已经泄漏的，应当及时收集处理。
储油储气库、加油加气站和油罐车、气罐车等，应当开展油气回收治理，按照国家有关规定安装油气回收装置并保持正常使用，油气排放应当达到国家、自治区规定和本市执行的大气排放标准。
数量下限 · 「不得少于五年」
-/
def check_27e40f54ab2c_29 := floorMet 5
theorem rule_27e40f54ab2c_29 (actual : Nat) : check_27e40f54ab2c_29 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_27e40f54ab2c_29 4, check_27e40f54ab2c_29 5, check_27e40f54ab2c_29 6) = (false, true, true) := by decide

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文
第四十二条　市、旗县区人民政府建立就业困难人员就业援助制度。
人力资源和社会保障行政部门严格执行就业困难人员认定标准，对就业困难人员实施动态管理和跟踪服务，通过开发公益性岗位、提供社会保险补贴、组织职业技能培训、推送岗位信息等措施实施精准援助，促进就业困难人员就业。
法定劳动年龄内的家庭人员均处于失业状况的城市居民家庭，可以向居住地的街道、社区公共就业服务机构申请就业援助。经街道、社区公共就业服务机构确认属实的，应当为该家庭提供就业岗位，确保至少一人实现就业。
数量下限 · 「至少一人」
-/
def check_b867e2a67988_42 := floorMet 1
theorem rule_b867e2a67988_42 (actual : Nat) : check_b867e2a67988_42 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b867e2a67988_42 0, check_b867e2a67988_42 1, check_b867e2a67988_42 2) = (false, true, true) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第三十六条　评标委员会完成评标后，应当通过招标投标交易平台向招标人提交评标报告，阐明评标委员会对各投标文件的评审和比较意见，并按照招标文件中规定的评标方法，推荐不超过三名有排序的合格的中标候选人。
评标报告的内容应当符合国家有关规定，由评标委员会全体成员签名确认。评标委员会成员对评标结果有不同意见的，应当在评标报告中注明不同意见和理由，评标委员会成员拒绝在评标报告上签名又不书面说明其不同意见和理由的，视为同意评标结果。
招标人应当在中标候选人公示前认真审查评标委员会提交的评标报告，发现异常情形的，依照法定程序进行复核，确认存在问题的，依照法定程序予以纠正。
数量上限 · 「不超过三名」
-/
def check_ec59706402f5_36 := ceilingMet 3
theorem rule_ec59706402f5_36 (actual : Nat) : check_ec59706402f5_36 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_ec59706402f5_36 2, check_ec59706402f5_36 3, check_ec59706402f5_36 4) = (true, true, false) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第四十八条　违反本条例规定，在丧事活动中进行封建迷信活动的，或者利用遗体进行刁难、威胁、恐吓的，由民政部门会同有关部门责令改正；拒不改正的，可以处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_8804e5c6d0ff_48 := ceilingMet 100000
theorem rule_8804e5c6d0ff_48 (actual : Nat) : check_8804e5c6d0ff_48 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_8804e5c6d0ff_48 99999, check_8804e5c6d0ff_48 100000, check_8804e5c6d0ff_48 100001) = (true, true, false) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第五十一条　违反本条例规定，公墓经营者未建立骨灰安放保存档案并长期保存的，由民政部门责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
违反本条例规定，违规出售寿穴的，由民政部门责令限期改正，没收违法所得，并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_8804e5c6d0ff_51 := scaledBand 1 3
theorem rule_8804e5c6d0ff_51 (base paid : Nat) :
    check_8804e5c6d0ff_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8804e5c6d0ff_51 101 100, check_8804e5c6d0ff_51 101 101, check_8804e5c6d0ff_51 101 303, check_8804e5c6d0ff_51 101 304, check_8804e5c6d0ff_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第五十二条　违反本条例规定，非法出租、转让墓穴的，由民政部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_8804e5c6d0ff_52 := scaledBand 1 3
theorem rule_8804e5c6d0ff_52 (base paid : Nat) :
    check_8804e5c6d0ff_52 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8804e5c6d0ff_52 101 100, check_8804e5c6d0ff_52 101 101, check_8804e5c6d0ff_52 101 303, check_8804e5c6d0ff_52 101 304, check_8804e5c6d0ff_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第三十三条　燃气燃烧器具安装维修企业聘用的安装维修人员，应当按照国家规定取得燃气燃烧器具安装维修岗位证书。从事安装维修活动应当遵守安全和技术标准规定，符合燃气使用要求，并指导燃气用户安全使用燃气器具。
安装燃气燃烧器具应当设定保修期，保修期不得低于一年。
数量下限 · 「不得低于一年」
-/
def check_88d370355f8e_33 := floorMet 1
theorem rule_88d370355f8e_33 (actual : Nat) : check_88d370355f8e_33 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_88d370355f8e_33 0, check_88d370355f8e_33 1, check_88d370355f8e_33 2) = (false, true, true) := by decide

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文
第三十七条　  市和旗县区爱国卫生工作机构在开展卫生创建考核评选活动时，应当邀请群众代表参与，采取定期检查与随机抽查相结合、明查与暗访相结合的方式进行。
在考核评选过程中，应当将考核标准、申报单位向社会公开征求意见，公开征求意见的期限不得少于十日。对在有效期内提出异议的，爱国卫生工作机构应当认真调查核实，确有弄虚作假的，取消参选资格。
数量下限 · 「不得少于十日」
-/
def check_0efe65f382f1_37 := floorMet 10
theorem rule_0efe65f382f1_37 (actual : Nat) : check_0efe65f382f1_37 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_0efe65f382f1_37 9, check_0efe65f382f1_37 10, check_0efe65f382f1_37 11) = (false, true, true) := by decide

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文
第二十四条　违反本办法第十九条第一款规定，生产、销售应当登记而未登记的肥料的，由市、旗县区人民政府农业农村主管部门依法对生产、销售者给予警告，并处违法所得三倍以下罚款，但最高不得超过3万元；没有违法所得的，处1万元以下罚款。
罚款上限 · 「1万元以下罚款」
-/
def check_869544b9b7d2_24 := ceilingMet 1000000
theorem rule_869544b9b7d2_24 (actual : Nat) : check_869544b9b7d2_24 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_869544b9b7d2_24 999999, check_869544b9b7d2_24 1000000, check_869544b9b7d2_24 1000001) = (true, true, false) := by decide

end LocalLaw.Supplement
