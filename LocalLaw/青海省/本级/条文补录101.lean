import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文
第三十四条　违反本条例规定，盗伐林木的，由县级以上人民政府林业草原行政管理部门责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_4ca40e61779d_34 := scaledBand 5 10
theorem rule_4ca40e61779d_34 (base paid : Nat) :
    check_4ca40e61779d_34 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_4ca40e61779d_34 101 504, check_4ca40e61779d_34 101 505, check_4ca40e61779d_34 101 1010, check_4ca40e61779d_34 101 1011, check_4ca40e61779d_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文
第三十五条　破坏普氏原羚、黑颈鹤、大天鹅等珍贵、濒危陆生野生动物主要生息繁衍场所的，由县级以上人民政府林业草原行政管理部门责令停止违法行为，限期恢复原状，处以相当于恢复原状所需费用二倍以上三倍以下的罚款。
倍数罚款 · 「二倍以上三倍以下的罚款」
-/
def check_4ca40e61779d_35 := scaledBand 2 3
theorem rule_4ca40e61779d_35 (base paid : Nat) :
    check_4ca40e61779d_35 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 1 * base :=
  scaled_offset 2 3 base paid (by decide)
example : (check_4ca40e61779d_35 101 201, check_4ca40e61779d_35 101 202, check_4ca40e61779d_35 101 303, check_4ca40e61779d_35 101 304, check_4ca40e61779d_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文
第三十七条　违反本条例规定，为明知是假冒专利的行为提供便利条件的，由专利管理部门责令改正，没收违法所得。拒不改正的，处违法所得一倍以上三倍以下的罚款；没有违法所得的，处三万元以下罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_aeb4c8f906f4_37 := scaledBand 1 3
theorem rule_aeb4c8f906f4_37 (base paid : Nat) :
    check_aeb4c8f906f4_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_aeb4c8f906f4_37 101 100, check_aeb4c8f906f4_37 101 101, check_aeb4c8f906f4_37 101 303, check_aeb4c8f906f4_37 101 304, check_aeb4c8f906f4_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文
第三十八条　违反本条例规定，在专利侵权纠纷行政裁决或者判决生效后，侵权人再次侵犯同一专利权、扰乱市场秩序的，由专利管理部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，处十万元以下罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_aeb4c8f906f4_38 := scaledBand 1 3
theorem rule_aeb4c8f906f4_38 (base paid : Nat) :
    check_aeb4c8f906f4_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_aeb4c8f906f4_38 101 100, check_aeb4c8f906f4_38 101 101, check_aeb4c8f906f4_38 101 303, check_aeb4c8f906f4_38 101 304, check_aeb4c8f906f4_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文
第十四条　从事中医医疗活动的人员，应当依法取得中医医师资格，并进行执业注册。
以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少两名中医医师推荐，经省人民政府中医药主管部门组织实践技能和效果考核合格后，即可取得中医医师资格；按照考核内容进行执业注册后，即可在注册的执业范围内，以个人开业的方式或者在医疗机构内从事中医医疗活动。
数量下限 · 「至少两名」
-/
def check_2856aecad94c_14 := floorMet 2
theorem rule_2856aecad94c_14 (actual : Nat) : check_2856aecad94c_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2856aecad94c_14 1, check_2856aecad94c_14 2, check_2856aecad94c_14 3) = (false, true, true) := by decide

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文
第九条　乡、民族乡、镇人民代表大会会议每年至少举行两次，第一次会议一般应于第一季度举行。
乡、民族乡、镇人民代表大会会议每次会期不少于一天，有选举事项时，会期适当延长。
经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。临时举行的乡、民族乡、镇人民代表大会会议会期可以少于一天。
乡、民族乡、镇的人民代表大会举行会议的时候，由主席团主持会议，并负责召集下一次的本级人民代表大会会议。
数量下限 · 「不少于一天」
-/
def check_9b97a36c3f65_9 := floorMet 1
theorem rule_9b97a36c3f65_9 (actual : Nat) : check_9b97a36c3f65_9 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9b97a36c3f65_9 0, check_9b97a36c3f65_9 1, check_9b97a36c3f65_9 2) = (false, true, true) := by decide

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文
第二十二条　乡、民族乡、镇人民代表大会进行选举和通过决议、决定，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9b97a36c3f65_22 := moreThanHalf
theorem rule_9b97a36c3f65_22 (total yes : Nat) :
    check_9b97a36c3f65_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b97a36c3f65_22 6 3, check_9b97a36c3f65_22 6 4, check_9b97a36c3f65_22 5 3, check_9b97a36c3f65_22 5 6, check_9b97a36c3f65_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文
第二十六条　乡、民族乡、镇人民代表大会闭会期间，主席团会议一般每三个月举行一次，必要时可以临时举行会议。
主席团会议有一半以上的成员出席，方能举行。
主席团会议由乡、民族乡、镇人民代表大会主席或者主席委托的副主席召集并主持。
主席团会议的决定，以主席团成员的过半数通过。
根据工作需要，主席团可以要求乡、民族乡、镇人民政府和有关单位负责人列席主席团会议。
过半数 · 「过半数」
-/
def check_9b97a36c3f65_26 := moreThanHalf
theorem rule_9b97a36c3f65_26 (total yes : Nat) :
    check_9b97a36c3f65_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b97a36c3f65_26 6 3, check_9b97a36c3f65_26 6 4, check_9b97a36c3f65_26 5 3, check_9b97a36c3f65_26 5 6, check_9b97a36c3f65_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文
第四十二条　乡、民族乡、镇人民代表大会代表受选民的监督。选民有权罢免自己选出的代表。罢免代表须经原选区过半数的选民通过。
对乡、民族乡、镇人民代表大会代表，原选区选民三十人以上联名，可以向县级人民代表大会常务委员会书面提出罢免要求。表决罢免要求，由县级人民代表大会常务委员会派有关负责人主持。
代表在任期内因故出缺，由原选区补选。
过半数 · 「过半数」
-/
def check_9b97a36c3f65_42 := moreThanHalf
theorem rule_9b97a36c3f65_42 (total yes : Nat) :
    check_9b97a36c3f65_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9b97a36c3f65_42 6 3, check_9b97a36c3f65_42 6 4, check_9b97a36c3f65_42 5 3, check_9b97a36c3f65_42 5 6, check_9b97a36c3f65_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文
第四十四条　乡、民族乡、镇人民代表大会主席团应当有计划地组织好代表的学习培训工作。每届培训不少于一次，培训时间不少于一天。
县级以上人民代表大会常务委员会应当对乡、民族乡、镇人民代表大会代表学习培训工作予以指导和支持。
数量下限 · 「不少于一次」
-/
def check_9b97a36c3f65_44 := floorMet 1
theorem rule_9b97a36c3f65_44 (actual : Nat) : check_9b97a36c3f65_44 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9b97a36c3f65_44 0, check_9b97a36c3f65_44 1, check_9b97a36c3f65_44 2) = (false, true, true) := by decide

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文
第八条　注重提高履职质量
（一）省人大代表应加强调查研究，既要了解本职领域情况，也要了解其他领域情况；既要了解法律政策实施情况，也要了解社情民意，准确掌握第一手资料，增强参与人大及其常委会活动的实效，提升履行职责的能力。
（二）召开会议或开展活动前，组织单位应当提前三日发送有关会议或活动材料，便于代表熟悉相关内容，围绕议题开展调查研究，为出席会议或活动做好准备。会议或活动期间，代表应围绕议题认真思考，踊跃发言，积极建言献策，提高履职质量。
（三）省人大代表在会议上或活动中的发言，应当内容详实、紧扣议题、简明扼要，准确反映意见建议。表述不够充分的，可以提交书面审议意见或以议案、建议、批评和意见的形式提出。
（四）组织单位应当及时归纳梳理省人大代表提出的意见建议，并交相关部门研究办理。办理部门应当将办理情况及时反馈省人大常委会代表工作部门和提出意见建议的省人大代表。
提前量 · 「提前三日」
-/
def check_a595edca2ff9_8 := leadDifference 3
theorem rule_a595edca2ff9_8 (actual : Nat) : check_a595edca2ff9_8 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_a595edca2ff9_8 2, check_a595edca2ff9_8 3, check_a595edca2ff9_8 4) = (-1, 0, 1) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文
第二十六条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e847b4816944_26 := moreThanHalf
theorem rule_e847b4816944_26 (total yes : Nat) :
    check_e847b4816944_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e847b4816944_26 6 3, check_e847b4816944_26 6 4, check_e847b4816944_26 5 3, check_e847b4816944_26 5 6, check_e847b4816944_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于二十日」
-/
def check_e847b4816944_39 := floorMet 20
theorem rule_e847b4816944_39 (actual : Nat) : check_e847b4816944_39 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_e847b4816944_39 19, check_e847b4816944_39 20, check_e847b4816944_39 21) = (false, true, true) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文
第四十二条　地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_e847b4816944_42 := moreThanHalf
theorem rule_e847b4816944_42 (total yes : Nat) :
    check_e847b4816944_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e847b4816944_42 6 3, check_e847b4816944_42 6 4, check_e847b4816944_42 5 3, check_e847b4816944_42 5 6, check_e847b4816944_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文
第四十九条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出表决稿，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
地方性法规解释与地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_e847b4816944_49 := moreThanHalf
theorem rule_e847b4816944_49 (total yes : Nat) :
    check_e847b4816944_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e847b4816944_49 6 3, check_e847b4816944_49 6 4, check_e847b4816944_49 5 3, check_e847b4816944_49 5 6, check_e847b4816944_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文
第二十条　常务委员会会议每两个月至少举行一次。遇有特殊需要时，可以临时召集常务委员会会议。会议由常务委员会主任召集并主持。主任可以委托副主任主持会议。
常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。
过半数 · 「过半数」
-/
def check_07c7abefa00e_20 := moreThanHalf
theorem rule_07c7abefa00e_20 (total yes : Nat) :
    check_07c7abefa00e_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07c7abefa00e_20 6 3, check_07c7abefa00e_20 6 4, check_07c7abefa00e_20 5 3, check_07c7abefa00e_20 5 6, check_07c7abefa00e_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文
第二十五条　常务委员会会议表决，以全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_07c7abefa00e_25 := moreThanHalf
theorem rule_07c7abefa00e_25 (total yes : Nat) :
    check_07c7abefa00e_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07c7abefa00e_25 6 3, check_07c7abefa00e_25 6 4, check_07c7abefa00e_25 5 3, check_07c7abefa00e_25 5 6, check_07c7abefa00e_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
常务委员会全体会议实行签到制度。
过半数 · 「过半数」
-/
def check_e2000a668a9f_7 := moreThanHalf
theorem rule_e2000a668a9f_7 (total yes : Nat) :
    check_e2000a668a9f_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e2000a668a9f_7 6 3, check_e2000a668a9f_7 6 4, check_e2000a668a9f_7 5 3, check_e2000a668a9f_7 5 6, check_e2000a668a9f_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文
第四十八条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_e2000a668a9f_48 := moreThanHalf
theorem rule_e2000a668a9f_48 (total yes : Nat) :
    check_e2000a668a9f_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e2000a668a9f_48 6 3, check_e2000a668a9f_48 6 4, check_e2000a668a9f_48 5 3, check_e2000a668a9f_48 5 6, check_e2000a668a9f_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文
第八条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
代表应当出席代表大会会议；因病或者其他特殊原因不能出席的，应当按照规定履行书面请假手续。大会秘书处应当向主席团报告代表出席会议的情况和缺席的原因。
比例下限 · 「三分之二以上」
-/
def check_b84ce2eb02a2_8 := fractionMin 2 3
theorem rule_b84ce2eb02a2_8 (total part : Nat) :
    check_b84ce2eb02a2_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_b84ce2eb02a2_8 3 1, check_b84ce2eb02a2_8 3 2, check_b84ce2eb02a2_8 3 3, check_b84ce2eb02a2_8 0 0, check_b84ce2eb02a2_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文
第十二条　省人民代表大会会议举行前召开预备会议，选举本次会议的主席团和秘书长，通过会议议程和会议其他准备事项的决定。预备会议选举和决定事项，由全体代表的过半数通过。
预备会议由省人民代表大会常务委员会主持。每届省人民代表大会第一次会议的预备会议，由上届省人民代表大会常务委员会主持。
预备会议举行前，各代表团审议省人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项，提出意见。
省人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及会议其他准备事项提出调整意见，提请预备会议审议。
过半数 · 「过半数」
-/
def check_b84ce2eb02a2_12 := moreThanHalf
theorem rule_b84ce2eb02a2_12 (total yes : Nat) :
    check_b84ce2eb02a2_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b84ce2eb02a2_12 6 3, check_b84ce2eb02a2_12 6 4, check_b84ce2eb02a2_12 5 3, check_b84ce2eb02a2_12 5 6, check_b84ce2eb02a2_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文
第十三条　主席团履行下列职责：
（一）主持省人民代表大会会议；
（二）向会议提出议案和决议、决定草案；
（三）组织审议列入会议议程的议案和有关报告；
（四）依法确定由会议选举的全国人民代表大会代表、省级国家机关领导人员和组成人员的正式候选人名单；
（五）提出会议选举办法草案，组织选举和宪法宣誓；
（六）决定议案、罢免案、质询案的审议程序和处理意见；
（七）发布公告；
（八）其他应当由主席团履行的职责。
主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_b84ce2eb02a2_13 := moreThanHalf
theorem rule_b84ce2eb02a2_13 (total yes : Nat) :
    check_b84ce2eb02a2_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b84ce2eb02a2_13 6 3, check_b84ce2eb02a2_13 6 4, check_b84ce2eb02a2_13 5 3, check_b84ce2eb02a2_13 5 6, check_b84ce2eb02a2_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文
第四十二条　省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。省人民代表大会常务委员会副主任和省人民政府副省长的候选人数应比应选人数多一人至三人，省人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一，进行差额选举。全国人民代表大会代表候选人的人数应多于应选代表名额的五分之一至二分之一，进行差额选举。
如果提名的候选人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
省人民代表大会换届选举时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_b84ce2eb02a2_42 := floorMet 2
theorem rule_b84ce2eb02a2_42 (actual : Nat) : check_b84ce2eb02a2_42 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b84ce2eb02a2_42 1, check_b84ce2eb02a2_42 2, check_b84ce2eb02a2_42 3) = (false, true, true) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文
第六十三条　大会全体会议表决议案，由全体代表的过半数通过。
表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_b84ce2eb02a2_63 := moreThanHalf
theorem rule_b84ce2eb02a2_63 (total yes : Nat) :
    check_b84ce2eb02a2_63 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b84ce2eb02a2_63 6 3, check_b84ce2eb02a2_63 6 4, check_b84ce2eb02a2_63 5 3, check_b84ce2eb02a2_63 5 6, check_b84ce2eb02a2_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第八条　职工方协商代表由企业工会组织职工民主推举产生，经公示后确定，其中生产一线岗位职工代表不低于代表总数的三分之一。
尚未建立工会的企业，职工方协商代表由上一级工会指导企业职工民主推举，并经企业半数以上职工同意后产生。
根据企业职工性别比例，协商代表中应当有适当名额的女职工代表。
企业方协商代表由企业法定代表人确定。
比例下限 · 「半数以上」
-/
def check_2e4dd505878b_8 := fractionMin 1 2
theorem rule_2e4dd505878b_8 (total part : Nat) :
    check_2e4dd505878b_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_2e4dd505878b_8 2 0, check_2e4dd505878b_8 2 1, check_2e4dd505878b_8 2 2, check_2e4dd505878b_8 0 0, check_2e4dd505878b_8 2 3) =
    (false, true, true, false, false) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第十四条　职工代表人数按照下列标准确定：
（一）职工人数五十人以上不足一百人，建立职工代表大会制度的，职工代表人数不得少于二十人；
（二）职工人数一百人以上不足一千人的，职工代表人数以三十人为基数，职工人数每超过一百人，职工代表人数增加七名；
（三）职工人数一千人以上不足五千人的，职工代表人数以一百人为基数，职工人数每超过一千人，职工代表人数增加二十名；
（四）职工人数五千人以上的，职工代表人数不得少于二百人，具体人数由企业与企业工会协商确定。
数量下限 · 「不得少于二十人」
-/
def check_33061315807e_14 := floorMet 20
theorem rule_33061315807e_14 (actual : Nat) : check_33061315807e_14 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_33061315807e_14 19, check_33061315807e_14 20, check_33061315807e_14 21) = (false, true, true) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第十五条　职工代表大会每届任期三年或者五年，每年至少召开一次会议。经企业管理方、企业工会或者三分之一以上职工代表提议，可以临时召开职工代表大会。
职工代表大会应当有三分之二以上的职工代表出席，方可召开。
比例下限 · 「三分之一以上」
-/
def check_33061315807e_15 := fractionMin 1 3
theorem rule_33061315807e_15 (total part : Nat) :
    check_33061315807e_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 3 * part = 0 :=
  fraction_min_gap 1 3 total part
example : (check_33061315807e_15 3 0, check_33061315807e_15 3 1, check_33061315807e_15 3 2, check_33061315807e_15 0 0, check_33061315807e_15 3 4) =
    (false, true, true, false, false) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第十六条　职工代表大会选举、表决的事项，须经全体职工代表的过半数通过。选举或者对其他重要事项的表决，应当采用无记名投票的方式。
过半数 · 「过半数」
-/
def check_33061315807e_16 := moreThanHalf
theorem rule_33061315807e_16 (total yes : Nat) :
    check_33061315807e_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_33061315807e_16 6 3, check_33061315807e_16 6 4, check_33061315807e_16 5 3, check_33061315807e_16 5 6, check_33061315807e_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第二十二条　职工代表应当由职工民主选举产生，可以连选连任，其任期与职工代表大会任期相同。
职工代表的选举，以分公司、分厂、车间、班组或者科室为选举单位进行，应当有本选举单位全体职工三分之二以上参加。职工代表候选人由职工民主推荐或者自荐产生，获得本选举单位全体职工过半数的同意，方可当选。
职工代表的选举办法由企业工会提出，征求职工意见，与企业协商确定。
过半数 · 「过半数」
-/
def check_33061315807e_22 := moreThanHalf
theorem rule_33061315807e_22 (total yes : Nat) :
    check_33061315807e_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_33061315807e_22 6 3, check_33061315807e_22 6 4, check_33061315807e_22 5 3, check_33061315807e_22 5 6, check_33061315807e_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第二十三条　职工代表中一线职工、技术人员、一般管理人员的比例不得低于百分之五十，企业的中高级管理人员比例不得高于百分之二十。青年职工、女职工、少数民族职工应当有适当比例。
比例下限 · 「不得低于百分之五十」
-/
def check_33061315807e_23 := fractionMin 50 100
theorem rule_33061315807e_23 (total part : Nat) :
    check_33061315807e_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_33061315807e_23 100 49, check_33061315807e_23 100 50, check_33061315807e_23 100 51, check_33061315807e_23 0 0, check_33061315807e_23 100 101) =
    (false, true, true, false, false) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第二十七条　职工代表的罢免案，由原选举单位三分之一以上的职工提出，须经原选举单位职工的过半数通过。罢免职工代表采用无记名投票的方式。
职工代表在任期内与本企业终止或者解除劳动关系的，代表资格自行终止。
职工代表缺额的补选，参照本条例第二十二条第二款的规定办理。
过半数 · 「过半数」
-/
def check_33061315807e_27 := moreThanHalf
theorem rule_33061315807e_27 (total yes : Nat) :
    check_33061315807e_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_33061315807e_27 6 3, check_33061315807e_27 6 4, check_33061315807e_27 5 3, check_33061315807e_27 5 6, check_33061315807e_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第三十七条　职工董事、职工监事的罢免案，由五分之一以上的职工代表或者职工联名提出，经全体职工代表或者全体职工过半数通过，方可罢免。
过半数 · 「过半数」
-/
def check_33061315807e_37 := moreThanHalf
theorem rule_33061315807e_37 (total yes : Nat) :
    check_33061315807e_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_33061315807e_37 6 3, check_33061315807e_37 6 4, check_33061315807e_37 5 3, check_33061315807e_37 5 6, check_33061315807e_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文
第五十一条　制定与市场主体生产经营活动密切相关的规章、行政规范性文件，应当按照国务院规定充分听取市场主体、行业协会商会的意见。除依法需要保密外，应当通过报纸、网络等向社会公开征求意见，并建立健全意见采纳情况反馈机制。向社会公开征求意见的期限一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_b0874dab98fa_51 := floorMet 30
theorem rule_b0874dab98fa_51 (actual : Nat) : check_b0874dab98fa_51 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b0874dab98fa_51 29, check_b0874dab98fa_51 30, check_b0874dab98fa_51 31) = (false, true, true) := by decide

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文
第五十三条　制定与市场主体生产经营活动密切相关的规章、行政规范性文件，应当为市场主体留出一般不少于三十日的适应调整期，涉及国家安全和公布后不立即施行将有碍施行的除外。
数量下限 · 「不少于三十日」
-/
def check_b0874dab98fa_53 := floorMet 30
theorem rule_b0874dab98fa_53 (actual : Nat) : check_b0874dab98fa_53 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b0874dab98fa_53 29, check_b0874dab98fa_53 30, check_b0874dab98fa_53 31) = (false, true, true) := by decide

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文
第二十条　政府设立的高等院校、研究开发机构、国有企业对其持有的科技成果享有自主处置权，可以自主决定转化方式，但应当通过在技术交易市场挂牌交易、协议定价或者拍卖等方式确定价格，涉及国家秘密的除外。
通过协议定价的，应当在本单位公示科技成果名称和拟交易价格，公示期不得少于十五日。
以持有科技成果作价投资的，应当通过发起人协议、投资协议或者公司章程等形式，明确约定科技成果的权属、作价、折股数量、出资比例以及退出方式等事项。
数量下限 · 「不得少于十五日」
-/
def check_ea0b539ec18d_20 := floorMet 15
theorem rule_ea0b539ec18d_20 (actual : Nat) : check_ea0b539ec18d_20 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_ea0b539ec18d_20 14, check_ea0b539ec18d_20 15, check_ea0b539ec18d_20 16) = (false, true, true) := by decide

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文
第三十五条　政府设立的高等院校、研究开发机构的科技人员经所在单位批准，可以离岗创办企业或者在其他组织兼职从事科学技术研究开发和科技成果转化活动。离岗创业的，所在单位应当在三年内保留其人事关系，保障离岗人员离岗期间的合法权益。因特殊情况确需延长离岗期限的，经原批准单位同意，可以延长一次，延长期限不得超过三年。
数量上限 · 「不得超过三年」
-/
def check_ea0b539ec18d_35 := ceilingMet 3
theorem rule_ea0b539ec18d_35 (actual : Nat) : check_ea0b539ec18d_35 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_ea0b539ec18d_35 2, check_ea0b539ec18d_35 3, check_ea0b539ec18d_35 4) = (true, true, false) := by decide

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文
第四十五条　在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由政府有关部门依照管理职责责令改正，取消该奖励和荣誉称号，有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以十万元以下的罚款。给他人造成经济损失的，依法承担民事赔偿责任。构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ea0b539ec18d_45 := scaledBand 1 3
theorem rule_ea0b539ec18d_45 (base paid : Nat) :
    check_ea0b539ec18d_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ea0b539ec18d_45 101 100, check_ea0b539ec18d_45 101 101, check_ea0b539ec18d_45 101 303, check_ea0b539ec18d_45 101 304, check_ea0b539ec18d_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第十三条　举办出版物展销活动的，主办单位应当提前一个月报展销地市、州人民政府出版行政主管部门备案，并取得备案回执。
备案时，主办单位应当提供参展单位名单、展销地点、场馆位置图、展销时间、规模、出版物目录等资料。
提前量 · 「提前一个月」
-/
def check_4a241f85d914_13 := leadDifference 1
theorem rule_4a241f85d914_13 (actual : Nat) : check_4a241f85d914_13 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_4a241f85d914_13 0, check_4a241f85d914_13 1, check_4a241f85d914_13 2) = (-1, 0, 1) := by decide

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文
第十条　人力资源社会保障部门依照国务院《劳动保障监察条例》第十一条规定的范围进行劳动保障监察。
人力资源社会保障部门应当依法查处下列劳动保障违法行为：
（一）用人单位违法招用未满十六周岁未成年人的；
（二）用人单位在招用劳动者时收取保证金、押金等费用或者扣押劳动者居民身份证及毕业证、学位证、技能等级证等证件的；
（三）用人单位不依法签订劳动合同或者不将劳动合同文本交付劳动者的；
（四）用人单位违反试用期规定，延长试用期限的；
（五）用人单位违反女职工、未成年工、残疾人特殊劳动保护规定的；
（六）用人单位克扣或者无故拖欠劳动者工资、低于当地最低工资标准支付工资、拒不支付或者不按标准支付加班工资的；
（七）用人单位强迫劳动者延长劳动时间的；
（八）用人单位不依法参加社会保险或者不缴纳社会保险费的；
（九）用人单位违法解除或者终止劳动合同的；
（十）职业介绍机构、职业技能培训机构、职业技能考核鉴定机构违反国家有关职业介绍、职业技能培训、职业技能考核鉴定的规定的；
（十一）其他违反劳动保障法律、法规和规章的行为。
未满周岁 · 「未满十六周岁」
-/
def check_8f6298c8bfef_10 := younger 16
theorem rule_8f6298c8bfef_10 (actual : Nat) : check_8f6298c8bfef_10 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_8f6298c8bfef_10 15, check_8f6298c8bfef_10 16, check_8f6298c8bfef_10 17) = (true, false, false) := by decide

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文
第十六条　劳动保障监察员进行调查、检查时不得少于二人，并应当佩戴劳动保障监察标志，出示劳动保障监察证件，不得妨碍用人单位正常的生产经营活动和工作秩序。
劳动保障监察员应当保守用人单位的商业秘密，不得索取、收受用人单位的财物或者谋取其他不正当利益。
用人单位应当协助、配合人力资源社会保障部门的调查或者检查，不得阻挠，不得出具伪证或者隐匿、毁灭、篡改证据。
数量下限 · 「不得少于二人」
-/
def check_8f6298c8bfef_16 := floorMet 2
theorem rule_8f6298c8bfef_16 (actual : Nat) : check_8f6298c8bfef_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8f6298c8bfef_16 1, check_8f6298c8bfef_16 2, check_8f6298c8bfef_16 3) = (false, true, true) := by decide

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文
第二十四条　用人单位违反本条例规定，扣押劳动者居民身份证的，由人力资源社会保障部门责令限期退还劳动者本人，并移交公安机关依法给予处罚。扣押劳动者毕业证、学位证、技能等级证等证件的，由人力资源社会保障部门责令限期退还劳动者本人；逾期不退还的，按每证处以二百元以下的罚款。给劳动者造成损害的，应当承担赔偿责任。
罚款上限 · 「二百元以下的罚款」
-/
def check_8f6298c8bfef_24 := ceilingMet 20000
theorem rule_8f6298c8bfef_24 (actual : Nat) : check_8f6298c8bfef_24 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_8f6298c8bfef_24 19999, check_8f6298c8bfef_24 20000, check_8f6298c8bfef_24 20001) = (true, true, false) := by decide

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文
第十五条　代表大会表决议案，由主席团决定采用无记名投票、举手或者其它方式进行，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_19b73bc83fbb_15 := moreThanHalf
theorem rule_19b73bc83fbb_15 (total yes : Nat) :
    check_19b73bc83fbb_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_19b73bc83fbb_15 6 3, check_19b73bc83fbb_15 6 4, check_19b73bc83fbb_15 5 3, check_19b73bc83fbb_15 5 6, check_19b73bc83fbb_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第四十九条　未经省人民政府司法行政部门登记的机构和人员从事司法鉴定业务的，由省人民政府司法行政部门责令停止违法活动；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_10e746c3e530_49 := scaledBand 1 3
theorem rule_10e746c3e530_49 (base paid : Nat) :
    check_10e746c3e530_49 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_10e746c3e530_49 101 100, check_10e746c3e530_49 101 101, check_10e746c3e530_49 101 303, check_10e746c3e530_49 101 304, check_10e746c3e530_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第十条　房屋征收范围确定并公布后，不得在房屋征收范围内实施新建、扩建、改建房屋和改变房屋用途等不当增加补偿费用的行为；违反规定实施的，不予补偿。
房屋征收部门应当将前款所列事项书面通知公安、自然资源、市场监管等部门暂停办理相关手续。暂停办理相关手续的书面通知应当载明暂停期限，暂停期限最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_4379b9a28128_10 := ceilingMet 1
theorem rule_4379b9a28128_10 (actual : Nat) : check_4379b9a28128_10 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4379b9a28128_10 0, check_4379b9a28128_10 1, check_4379b9a28128_10 2) = (true, true, false) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第十三条　未经登记的建筑，市、县级人民政府应当组织自然资源、房屋征收等部门依法进行调查、认定和处理。具体办法由市级人民政府依法制定并予以公布。
对认定为合法建筑和未超过批准期限的临时建筑，应当给予补偿；对认定为违法建筑和超过批准期限的临时建筑，不予补偿。
市、县级人民政府应当将未经登记的建筑认定和处理结果在房屋征收范围内公示，公示期不得少于七日。
被征收人对认定和处理结果有异议的，应当在公示期内提出，作出认定和处理的部门应当进行核实并作出处理决定。
数量下限 · 「不得少于七日」
-/
def check_4379b9a28128_13 := floorMet 7
theorem rule_4379b9a28128_13 (actual : Nat) : check_4379b9a28128_13 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_4379b9a28128_13 6, check_4379b9a28128_13 7, check_4379b9a28128_13 8) = (false, true, true) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第十五条　市、县级人民政府应当组织发展改革、财政、自然资源、住房和城乡建设等部门对征收补偿方案进行论证并予以公布，征求公众意见。征求意见期限不得少于三十日。
市、县级人民政府应当将征收补偿方案征求意见和根据公众意见修改的情况及时公布。
数量下限 · 「不得少于三十日」
-/
def check_4379b9a28128_15 := floorMet 30
theorem rule_4379b9a28128_15 (actual : Nat) : check_4379b9a28128_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4379b9a28128_15 29, check_4379b9a28128_15 30, check_4379b9a28128_15 31) = (false, true, true) := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文
第二十八条　设区的市、县级人民政府发布征收土地预公告，应当在拟征收土地所在的乡（镇）和村、村民小组范围内，采用在公共场所书面张贴等有利于社会公众知晓的方式发布，同时在当地人民政府门户网站公布。预公告时间不少于十个工作日，并采取拍照、录像、公证等方式留存记录。
自征收土地预公告发布之日起，任何单位和个人不得在拟征收范围内抢栽抢建；违反规定抢栽抢建的，对抢栽抢建部分不予补偿。
数量下限 · 「不少于十个工作日」
-/
def check_97e01ac587f5_28 := floorMet 10
theorem rule_97e01ac587f5_28 (actual : Nat) : check_97e01ac587f5_28 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_97e01ac587f5_28 9, check_97e01ac587f5_28 10, check_97e01ac587f5_28 11) = (false, true, true) := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文
第二十九条　设区的市、县级人民政府开展拟征收土地现状调查应当查明拟征收土地的位置、权属、地类、面积，以及农村村民住宅、其他地上附着物和青苗等的权属、种类、数量等情况。土地现状调查结果应当由拟征收土地的所有权人、使用权人予以签字或者盖章确认。拟征收土地的所有权人、使用权人对调查结果有异议或者因客观原因无法签字或者盖章确认的，应当在调查结果中注明原因。土地现状调查结果应当公示，公示应当载明异议反馈渠道，公示时间不少于十个工作日。
数量下限 · 「不少于十个工作日」
-/
def check_97e01ac587f5_29 := floorMet 10
theorem rule_97e01ac587f5_29 (actual : Nat) : check_97e01ac587f5_29 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_97e01ac587f5_29 9, check_97e01ac587f5_29 10, check_97e01ac587f5_29 11) = (false, true, true) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第二十五条　出租人转让租赁期限未满的房地产，应当提前九十日书面通知承租人，在同等条件下，承租人有优先受让权；如受让方为非承租人的，出租人应当告知受让方出租事宜，原租赁合同在租赁期限内继续有效。
提前量 · 「提前九十日」
-/
def check_fbe7b8f32a14_25 := leadDifference 90
theorem rule_fbe7b8f32a14_25 (actual : Nat) : check_fbe7b8f32a14_25 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_fbe7b8f32a14_25 89, check_fbe7b8f32a14_25 90, check_fbe7b8f32a14_25 91) = (-1, 0, 1) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文
第五十条　违反本条例规定，销售不符合民用散煤质量标准煤炭的，由县级以上人民政府市场监督主管部门责令改正，没收原材料、产品和违法所得，并处以货值金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_938f4dc14bcd_50 := scaledBand 1 3
theorem rule_938f4dc14bcd_50 (base paid : Nat) :
    check_938f4dc14bcd_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_938f4dc14bcd_50 101 100, check_938f4dc14bcd_50 101 101, check_938f4dc14bcd_50 101 303, check_938f4dc14bcd_50 101 304, check_938f4dc14bcd_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文
第二十条　宗教团体和寺院、宫观、清真寺、教堂（以下简称寺观教堂）培养宗教教职人员、学习时间在三个月以上的宗教教育培训，应当报市（州）以上人民政府宗教事务部门审批。学习时间不超过三个月的，应当报举办地县级人民政府宗教事务部门备案。
数量上限 · 「不超过三个月」
-/
def check_f3c20823b84a_20 := ceilingMet 3
theorem rule_f3c20823b84a_20 (actual : Nat) : check_f3c20823b84a_20 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f3c20823b84a_20 2, check_f3c20823b84a_20 3, check_f3c20823b84a_20 4) = (true, true, false) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文
第二十九条　宗教活动场所应当成立管理组织，实行民主管理。
宗教活动场所管理组织的成员，应当爱国爱教、遵纪守法、办事公道、具备一定宗教学识和管理能力。成员一般由宗教教职人员、符合本宗教规定的主持宗教活动的其他人员、所在地信教公民代表等人员中民主协商推选产生，并报该场所的登记管理机关备案。
宗教活动场所管理组织每届任期不超过五年。管理组织成员未按规定履行职责，应当及时进行调整。
数量上限 · 「不超过五年」
-/
def check_f3c20823b84a_29 := ceilingMet 5
theorem rule_f3c20823b84a_29 (actual : Nat) : check_f3c20823b84a_29 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_f3c20823b84a_29 4, check_f3c20823b84a_29 5, check_f3c20823b84a_29 6) = (true, true, false) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文
第三十二条　宗教临时活动地点的申请、指定和监管，按照国家有关规定执行。
县级人民政府宗教事务部门在指定宗教临时活动地点前，应当征求同级人民政府教育部门和宗教团体、所在地乡（镇）人民政府、街道办事处意见；必要时，可以通过公告、听证会、座谈会等形式，听取周围单位和居民的意见。
宗教临时活动地点有效期最长为三年。期满后仍不具备设立宗教活动场所条件，且信教公民仍有举行经常性集体宗教活动需要的，应当重新申请。具备设立宗教活动场所条件的，依法办理宗教活动场所审批和登记手续。
数量上限 · 「最长为三年」
-/
def check_f3c20823b84a_32 := ceilingMet 3
theorem rule_f3c20823b84a_32 (actual : Nat) : check_f3c20823b84a_32 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f3c20823b84a_32 2, check_f3c20823b84a_32 3, check_f3c20823b84a_32 4) = (true, true, false) := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文
第二十六条　有下列行为之一的，由县级以上人民政府人民防空主管部门对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失：
（一）侵占人民防空工程的；
（二）不按照国家规定的防护标准和质量标准修建人民防空工程的；
（三）违反国家有关规定，改变人民防空工程主体结构、拆除人民防空工程设备设施或者采用其他方法危害人民防空工程的安全和使用效能的；
（四）拆除人民防空工程后拒不补建的；
（五）占有人民防空通信专用频率、使用与防空警报相同的音响信号或者擅自拆除人民防空通信、警报设备设施的；
（六）阻挠安装人民防空通信、警报设施，拒不改正的；
（七）向人民防空工程内排入废水、废气或者倾倒废弃物的。
罚款上限 · 「五千元以下的罚款」
-/
def check_68c14068fbf3_26 := ceilingMet 500000
theorem rule_68c14068fbf3_26 (actual : Nat) : check_68c14068fbf3_26 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_68c14068fbf3_26 499999, check_68c14068fbf3_26 500000, check_68c14068fbf3_26 500001) = (true, true, false) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文
第二十四条　县级以上的地方各级人民代表大会代表，在本级或者下级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团的协助下，可以按照便于组织和开展活动的原则，根据地域、领域等组成代表小组。代表小组可以由同一级代表组成，也可以由几级代表混合组成。代表小组应当推选一至二名代表为召集人，负责组织代表开展活动。代表小组活动的次数，由各地视工作需要决定，但每年不得少于两次。
数量下限 · 「不得少于两次」
-/
def check_934efe060df5_24 := floorMet 2
theorem rule_934efe060df5_24 (actual : Nat) : check_934efe060df5_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_934efe060df5_24 1, check_934efe060df5_24 2, check_934efe060df5_24 3) = (false, true, true) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文
第十六条　设区的市、自治州、不设区的市、市辖区、县、自治县的人民代表大会代表的具体名额，由省人民代表大会常务委员会依照选举法确定，报全国人民代表大会常务委员会备案。乡、民族乡、镇的人民代表大会代表的具体名额，由县级人民代表大会常务委员会依照选举法确定，报上一级人民代表大会常务委员会备案。具体规定如下：
（一）设区的市、自治州的代表名额基数为二百四十名，每二万五千人可以增加一名代表；人口不足三十万的，代表总名额可以少于二百四十名；
（二）不设区的市、市辖区、县、自治县的代表名额基数为一百四十名，每五千人可以增加一名代表；人口不足五万的，代表总名额可以少于一百四十名；
（三）乡、民族乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
数量上限 · 「不得超过一百六十名」
-/
def check_3f133be2ef77_16 := ceilingMet 160
theorem rule_3f133be2ef77_16 (actual : Nat) : check_3f133be2ef77_16 actual = true ↔ actual - 160 = 0 :=
  ceiling_excess 160 actual
example : (check_3f133be2ef77_16 159, check_3f133be2ef77_16 160, check_3f133be2ef77_16 161) = (true, true, false) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文
第三十四条　在投票选举之前，应当对选民进行核实。如有迁入、迁出、死亡等，应当予以登记或者除名；如原定选举日期推迟，对新增加的年满十八周岁的选民应当予以登记。
年满周岁 · 「年满十八周岁」
-/
def check_3f133be2ef77_34 := floorMet 18
theorem rule_3f133be2ef77_34 (actual : Nat) : check_3f133be2ef77_34 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_3f133be2ef77_34 17, check_3f133be2ef77_34 18, check_3f133be2ef77_34 19) = (false, true, true) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文
第三十七条　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。各该级人民代表大会主席团应当将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。如果所提候选人的人数符合本细则第三十八条规定的差额比例，直接进行投票选举。如果所提候选人的人数超过本细则第三十八条规定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法根据本细则规定的具体差额比例，确定正式代表候选人名单，进行投票选举。
选民直接选举人民代表大会代表时，由选举委员会将各政党、各人民团体和选民提出的代表候选人名单及代表候选人的基本情况汇总后，在选举日的十五日以前公布，交各该选区的选民小组讨论、协商，确定正式代表候选人名单。如果所提候选人的人数超过本细则第三十八条规定的最高差额比例，由选举委员会交各该选区的选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单；对正式代表候选人不能形成较为一致意见的，进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前按姓氏笔划为序公布。
数量下限 · 「不得少于两天」
-/
def check_3f133be2ef77_37 := floorMet 2
theorem rule_3f133be2ef77_37 (actual : Nat) : check_3f133be2ef77_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3f133be2ef77_37 1, check_3f133be2ef77_37 2, check_3f133be2ef77_37 3) = (false, true, true) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文
第四十八条　选民如果在选举期间外出，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_3f133be2ef77_48 := ceilingMet 3
theorem rule_3f133be2ef77_48 (actual : Nat) : check_3f133be2ef77_48 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_3f133be2ef77_48 2, check_3f133be2ef77_48 3, check_3f133be2ef77_48 4) = (true, true, false) := by decide

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文
第二十三条　以其他方式承包农村牧区土地的，应当签订承包合同。当事人的权利和义务、承包期限等，由双方协商确定。承包合同签订前，应当向本集体经济组织成员公布，公布时间不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_3f743455ffc4_23 := floorMet 15
theorem rule_3f743455ffc4_23 (actual : Nat) : check_3f743455ffc4_23 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_3f743455ffc4_23 14, check_3f743455ffc4_23 15, check_3f743455ffc4_23 16) = (false, true, true) := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文
第五十四条　撤职案的表决采用无记名投票方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_29cdf146ee94_54 := moreThanHalf
theorem rule_29cdf146ee94_54 (total yes : Nat) :
    check_29cdf146ee94_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_29cdf146ee94_54 6 3, check_29cdf146ee94_54 6 4, check_29cdf146ee94_54 5 3, check_29cdf146ee94_54 5 6, check_29cdf146ee94_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文
第六条　居民会议由居民委员会召集和主持，每年至少召开一次。在有五分之一以上年满18周岁的居民或五分之一以上户代表或者三分之一以上居民小组提议的情况下，应当召开居民会议。
年满周岁 · 「年满18周岁」
-/
def check_2e3d8934cd13_6 := floorMet 18
theorem rule_2e3d8934cd13_6 (actual : Nat) : check_2e3d8934cd13_6 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_2e3d8934cd13_6 17, check_2e3d8934cd13_6 18, check_2e3d8934cd13_6 19) = (false, true, true) := by decide

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文
第十五条　工会主席、副主席、委员按照《中国工会章程》民主选举产生，其任期与工会委员会的任期相同。工会主席、副主席缺额时，应当及时补选，空缺时间最长不得超过六个月。
基层工会专职主席、副主席或者委员自任职之日起，其劳动合同期限自动延长，延长期限至任期期满。非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任期期满。任职期间因个人严重过失或者达到法定退休年龄的除外。
数量上限 · 「最长不得超过六个月」
-/
def check_caa763980188_15 := ceilingMet 6
theorem rule_caa763980188_15 (actual : Nat) : check_caa763980188_15 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_caa763980188_15 5, check_caa763980188_15 6, check_caa763980188_15 7) = (true, true, false) := by decide

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文
第三十二条　县级以上人民政府建立与同级工会的联席会议制度，通报政府的重要的工作部署和与工会工作有关的行政措施，研究解决工会反映的职工群众的意见和要求。联席会议每年召开不少于一次。乡镇、街道和开发区、工业园区探索建立联席会议制度。
产业工会、行业性工会联合会参照前款规定，结合实际推动建立和完善与相应人民政府职能部门或者行业协会的联席会议制度。
数量下限 · 「不少于一次」
-/
def check_caa763980188_32 := floorMet 1
theorem rule_caa763980188_32 (actual : Nat) : check_caa763980188_32 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_caa763980188_32 0, check_caa763980188_32 1, check_caa763980188_32 2) = (false, true, true) := by decide

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文
第四十条　基层工会的非专职委员占用生产或者工作时间参加会议或者从事工会工作，每月不超过三个工作日，其工资照发，其他待遇不受影响。依法履行劳动法律监督、劳动人事争议调解、劳动保护监督等职责，工作时间可不受三个工作日限制。
基层工会委员会召开会议或者组织职工活动，应当在生产或者工作时间以外进行，需要占用生产或者工作时间的，应当事先征得企业、事业单位、社会组织的同意。
数量上限 · 「不超过三个工作日」
-/
def check_caa763980188_40 := ceilingMet 3
theorem rule_caa763980188_40 (actual : Nat) : check_caa763980188_40 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_caa763980188_40 2, check_caa763980188_40 3, check_caa763980188_40 4) = (true, true, false) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文
第三十六条　违反本办法规定，应当公开招标的项目，未经项目审批部门核准擅自邀请招标的，招标结果无效。有关行政部门应当责令招标人限期改正，可以处十万元以下的罚款。使用国有资金的，可以暂停项目执行或者暂停资金的拨付；对单位直接负责的主管人员和其他直接责任人员依法给予处分。
罚款上限 · 「十万元以下的罚款」
-/
def check_d9776e78a871_36 := ceilingMet 10000000
theorem rule_d9776e78a871_36 (actual : Nat) : check_d9776e78a871_36 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_d9776e78a871_36 9999999, check_d9776e78a871_36 10000000, check_d9776e78a871_36 10000001) = (true, true, false) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第五十三条　违反本办法第十四条规定，擅自移动、损毁文物保护标志的，由文物行政部门责令恢复原状、赔偿损失，并处以二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_b050fcd417b2_53 := ceilingMet 20000
theorem rule_b050fcd417b2_53 (actual : Nat) : check_b050fcd417b2_53 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_b050fcd417b2_53 19999, check_b050fcd417b2_53 20000, check_b050fcd417b2_53 20001) = (true, true, false) := by decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文
第十一条　村民会议由本村十八周岁以上的村民组成。
村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前十日通知村民。
提前量 · 「提前十日」
-/
def check_655de84c6799_11 := leadDifference 10
theorem rule_655de84c6799_11 (actual : Nat) : check_655de84c6799_11 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_655de84c6799_11 9, check_655de84c6799_11 10, check_655de84c6799_11 11) = (-1, 0, 1) := by decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文
第二十三条　召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
村民小组会议可以邀请村民委员会成员参加。
过半数 · 「过半数」
-/
def check_655de84c6799_23 := moreThanHalf
theorem rule_655de84c6799_23 (total yes : Nat) :
    check_655de84c6799_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_655de84c6799_23 6 3, check_655de84c6799_23 6 4, check_655de84c6799_23 5 3, check_655de84c6799_23 5 6, check_655de84c6799_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文
第二十六条　水产品捕捞标准：湟鱼尾重为250克以上；其他鱼类捕捞标准由省渔业行政主管部门制定。
渔获物中的幼鱼比例不得超过百分之十。
比例上限 · 「不得超过百分之十」
-/
def check_a0f29f0a6fec_26 := fractionMax 10 100
theorem rule_a0f29f0a6fec_26 (total part : Nat) :
    check_a0f29f0a6fec_26 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_a0f29f0a6fec_26 100 9, check_a0f29f0a6fec_26 100 10, check_a0f29f0a6fec_26 100 11, check_a0f29f0a6fec_26 0 0, check_a0f29f0a6fec_26 100 101) =
    (true, true, false, false, false) := by decide

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文
第二十四条　矿山企业从矿产品销售额中按照下列比例提取安全技术措施专项费用，全部用于改善本矿山安全生产条件。
（一）石油、天然气、盐湖、露天矿山开采企业不低于百分之一；
（二）其他矿山企业不低于百分之四。
比例下限 · 「不低于百分之一」
-/
def check_92ee84967417_24 := fractionMin 1 100
theorem rule_92ee84967417_24 (total part : Nat) :
    check_92ee84967417_24 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 100 * part = 0 :=
  fraction_min_gap 1 100 total part
example : (check_92ee84967417_24 100 0, check_92ee84967417_24 100 1, check_92ee84967417_24 100 2, check_92ee84967417_24 0 0, check_92ee84967417_24 100 101) =
    (false, true, true, false, false) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第十五条　机动车有下列情形之一的，机动车所有人应当向当地公安机关交通管理部门申领临时通行牌证：
（一）因办理注册登记需要临时上道路行驶的；
（二）因办理转移登记需要临时上道路行驶的；
（三）补领机动车号牌期间需要上道路行驶的。
按前款第（一）项规定申领临时通行牌证的，应当提供机动车所有人身份证明、车辆来历证明、整车出厂合格证明或者进口机动车进口凭证、机动车交通事故责任强制保险单。
核发临时通行牌证时，应当载明机动车所有人、机动车厂牌型号、车辆识别代码（车架号码）、发动机号码、行驶区域、发证机关、发牌日期和有效期等内容。临时通行牌证有效期最长不超过三十日。
数量上限 · 「不超过三十日」
-/
def check_066e86fbdc3a_15 := ceilingMet 30
theorem rule_066e86fbdc3a_15 (actual : Nat) : check_066e86fbdc3a_15 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_066e86fbdc3a_15 29, check_066e86fbdc3a_15 30, check_066e86fbdc3a_15 31) = (true, true, false) := by decide

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文
第二条　本省行政区域内未成年人保护适用本条例。
本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_d6fcc620bbf9_2 := younger 18
theorem rule_d6fcc620bbf9_2 (actual : Nat) : check_d6fcc620bbf9_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_d6fcc620bbf9_2 17, check_d6fcc620bbf9_2 18, check_d6fcc620bbf9_2 19) = (true, false, false) := by decide

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文
第十四条　未成年人的父母或者其他监护人不得实施下列行为：
（一）虐待、遗弃、非法送养或者对未成年人实施家庭暴力；
（二）放任、教唆或者利用未成年人实施违法犯罪行为；
（三）因性别、身心健康状况、违法犯罪等歧视未成年人；
（四）允许、迫使未成年人结婚、同居或者为未成年人订立婚约；
（五）放任、唆使未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害；
（六）诱使、强迫未成年人参加宗教活动；
（七）放任或者迫使应当接受义务教育的未成年人失学、辍学；
（八）放任未满十六周岁的未成年人脱离监护单独生活；
（九）其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
未满周岁 · 「未满十六周岁」
-/
def check_d6fcc620bbf9_14 := younger 16
theorem rule_d6fcc620bbf9_14 (actual : Nat) : check_d6fcc620bbf9_14 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_d6fcc620bbf9_14 15, check_d6fcc620bbf9_14 16, check_d6fcc620bbf9_14 17) = (true, false, false) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第四条　村民委员会每届任期五年，其成员可以连选连任。届满应当及时举行换届选举，因特殊原因需要提前或者延期的，由乡(镇)人民政府提出，经村民会议或者村民代表会议讨论通过后，报县级人民政府批准，提前或者延期不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_a93a589f7836_4 := ceilingMet 6
theorem rule_a93a589f7836_4 (actual : Nat) : check_a93a589f7836_4 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a93a589f7836_4 5, check_a93a589f7836_4 6, check_a93a589f7836_4 7) = (true, true, false) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第十二条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是依照法律被剥夺政治权利的人除外。
选民的年龄计算以本村的选举日为截止时间。选民的出生日期，以居民身份证为准；无居民身份证的，以户籍登记为准。
年满周岁 · 「年满十八周岁」
-/
def check_a93a589f7836_12 := floorMet 18
theorem rule_a93a589f7836_12 (actual : Nat) : check_a93a589f7836_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_a93a589f7836_12 17, check_a93a589f7836_12 18, check_a93a589f7836_12 19) = (false, true, true) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第二十三条　选民因外出不能参加投票选举的，可以书面委托本村有选举权的近亲属代为投票，没有近亲属的可以委托其他选民代为投票。受委托人应当是除正式候选人以外的本村选民。每一位受委托人接受委托投票不得超过三人。
村民选举委员会应当在选举日前对委托投票情况进行公告，未经公告的委托无效。
受委托人不得违背或者泄漏委托人的意愿。
数量上限 · 「不得超过三人」
-/
def check_a93a589f7836_23 := ceilingMet 3
theorem rule_a93a589f7836_23 (actual : Nat) : check_a93a589f7836_23 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a93a589f7836_23 2, check_a93a589f7836_23 3, check_a93a589f7836_23 4) = (true, true, false) := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文
第四十条　应服民兵、预备役义务的公民有下列行为之一的，由县级人民政府责令限期改正，逾期不改的，由县级人民政府强制其履行兵役义务，并可以处以500元以下的罚款：
（一）拒绝、逃避兵役登记的；
（二）拒绝、逃避参加民兵组织、预备役部队的；
（三）拒绝、逃避参加军事训练和执行战备勤务、维护社会治安任务的。
战时有前款（二）、（三）项行为，构成犯罪的，依法追究刑事责任。
罚款上限 · 「500元以下的罚款」
-/
def check_36f94840e319_40 := ceilingMet 50000
theorem rule_36f94840e319_40 (actual : Nat) : check_36f94840e319_40 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_36f94840e319_40 49999, check_36f94840e319_40 50000, check_36f94840e319_40 50001) = (true, true, false) := by decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文
第三十八条　违反本条例规定，有下列行为之一的，由气象主管机构责令改正，给予警告，有违法所得的，没收违法所得；逾期不改正的，处三万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）对已经申请检测的雷电防护装置未及时检测而造成雷电灾害的；
（二）变更雷电防护装置设计文件未经原审查机构同意的；
（三）拒绝接受雷电防护装置检测、抽检或者经检测不合格又不按期整改的；
（四）应当安装雷电防护装置拒不安装的；
（五）对重大雷电灾害事故隐瞒不报的。
罚款上限 · 「三万元以下的罚款」
-/
def check_88d50fc3e043_38 := ceilingMet 3000000
theorem rule_88d50fc3e043_38 (actual : Nat) : check_88d50fc3e043_38 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_88d50fc3e043_38 2999999, check_88d50fc3e043_38 3000000, check_88d50fc3e043_38 3000001) = (true, true, false) := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第三十七条　违反本条例规定，货物运输车辆驾驶人采取避站绕行、短途驳载、使用干扰装置等方式逃避检测的，由县级以上人民政府交通运输主管部门强制拖离或者扣留车辆，处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_673cae17021f_37 := ceilingMet 3000000
theorem rule_673cae17021f_37 (actual : Nat) : check_673cae17021f_37 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_673cae17021f_37 2999999, check_673cae17021f_37 3000000, check_673cae17021f_37 3000001) = (true, true, false) := by decide

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文
第二十条　建设项目确需临时占用湿地的，用地单位或者个人应当依据土地管理法、水法、森林法、草原法等有关法律法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用期满后一年内，用地单位或者个人应当按照临时占用方案恢复湿地面积和生态条件。临时占用的审批部门应当对恢复湿地的情况进行监督。
数量上限 · 「不得超过二年」
-/
def check_5b2da4494e73_20 := ceilingMet 2
theorem rule_5b2da4494e73_20 (actual : Nat) : check_5b2da4494e73_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_5b2da4494e73_20 1, check_5b2da4494e73_20 2, check_5b2da4494e73_20 3) = (true, true, false) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第三十二条　业主委员会由五人以上单数组成，具体人数由业主大会议事规则确定。业主委员会每届任期三年，委员可以连选连任，业主委员会主任、副主任在业主委员会委员中推选产生。
业主委员会会议应当有过半数委员出席，作出的决定必须经全体委员半数以上同意。业主委员会作出的决定，应书面告知社区居（村）民委员会。
过半数 · 「过半数」
-/
def check_e5747f0801cf_32 := moreThanHalf
theorem rule_e5747f0801cf_32 (total yes : Nat) :
    check_e5747f0801cf_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e5747f0801cf_32 6 3, check_e5747f0801cf_32 6 4, check_e5747f0801cf_32 5 3, check_e5747f0801cf_32 5 6, check_e5747f0801cf_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第五十六条　物业服务企业应当在物业管理区域内公示服务内容、服务标准、收费标准等事项。
物业服务企业应当按照物业服务合同的约定，定期将物业服务费用和经营设施收益收支情况、公共水电费分摊情况如实公示。
物业服务费按月计收，最长预收期限不得超过六个月，业主自愿交纳的除外。
数量上限 · 「不得超过六个月」
-/
def check_e5747f0801cf_56 := ceilingMet 6
theorem rule_e5747f0801cf_56 (actual : Nat) : check_e5747f0801cf_56 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e5747f0801cf_56 5, check_e5747f0801cf_56 6, check_e5747f0801cf_56 7) = (true, true, false) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第十五条　畜禽定点屠宰厂（场）点应当建立并执行畜禽以及畜禽产品进出厂（场）点查验登记制度。查验登记凭证、记录保存期限不得少于二年。
进厂（场）点时应当依法查验动物检疫证明等文件，如实记录畜禽的来源、种类、数量、动物检疫证明号和供货方姓名（名称）、地址、联系方式等信息。
出厂（场）点时应当如实记录畜禽产品的名称、规格、数量、动物检疫证明号、肉品品质检验合格证号、屠宰日期、出厂（场）点日期以及购货方姓名（名称）、地址、联系方式等信息。
数量下限 · 「不得少于二年」
-/
def check_0c10d2f0eeb1_15 := floorMet 2
theorem rule_0c10d2f0eeb1_15 (actual : Nat) : check_0c10d2f0eeb1_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0c10d2f0eeb1_15 1, check_0c10d2f0eeb1_15 2, check_0c10d2f0eeb1_15 3) = (false, true, true) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第二十九条　违反本条例规定，未经定点从事畜禽屠宰活动的，由县级以上人民政府农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具、设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。
冒用或者使用伪造的畜禽定点屠宰证书或者定点屠宰标志牌的，依照前款的规定处罚。
畜禽定点屠宰厂（场）点出借、转让畜禽定点屠宰证书或者定点屠宰标志牌的，由市（州）人民政府吊销畜禽定点屠宰证书；有违法所得的，由县级以上人民政府农业农村主管部门没收违法所得，并处五万元以上十万元以下的罚款。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_0c10d2f0eeb1_29 := scaledBand 10 20
theorem rule_0c10d2f0eeb1_29 (base paid : Nat) :
    check_0c10d2f0eeb1_29 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_0c10d2f0eeb1_29 101 1009, check_0c10d2f0eeb1_29 101 1010, check_0c10d2f0eeb1_29 101 2020, check_0c10d2f0eeb1_29 101 2021, check_0c10d2f0eeb1_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第十六条　矿产资源勘查许可证有效期限最长为三年。探矿权人需要延长勘查工作期限的，应当在勘查许可证有效期届满前三十日内，到原审批发证机关办理延续登记手续。逾期不办理延续登记的，勘查许可证自行废止。
数量上限 · 「最长为三年」
-/
def check_06a1ef19c08b_16 := ceilingMet 3
theorem rule_06a1ef19c08b_16 (actual : Nat) : check_06a1ef19c08b_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_06a1ef19c08b_16 2, check_06a1ef19c08b_16 3, check_06a1ef19c08b_16 4) = (true, true, false) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第二十九条　矿区范围划定后，地质矿产主管部门对该区域的申请不再受理。采矿权申请人应当在矿区范围预留期内申请采矿权，领取采矿许可证。
矿区范围预留期为一年。因特殊原因在矿区范围预留期内不能完成规定的工作，应在期满前三个月内向原审批发证机关申请延长矿区范围预留期，预留期延长不得超过一年。
采矿权申请人逾期不申请延长矿区范围预留期，又不申请办理采矿登记的，视为自动放弃。
数量上限 · 「不得超过一年」
-/
def check_06a1ef19c08b_29 := ceilingMet 1
theorem rule_06a1ef19c08b_29 (actual : Nat) : check_06a1ef19c08b_29 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_06a1ef19c08b_29 0, check_06a1ef19c08b_29 1, check_06a1ef19c08b_29 2) = (true, true, false) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第三十四条　采矿许可证有效期，按照矿山建设规模确定：大型以上的最长为三十年；中型的，最长为二十年；小型的，最长为十年。
采矿许可证有效期满，需要继续采矿的，采矿权人可在有效期届满前三十日内到原审批发证机关申请办理延续登记手续。逾期不办理延续登记手续的，采矿许可证自行废止。
数量上限 · 「最长为三十年」
-/
def check_06a1ef19c08b_34 := ceilingMet 30
theorem rule_06a1ef19c08b_34 (actual : Nat) : check_06a1ef19c08b_34 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_06a1ef19c08b_34 29, check_06a1ef19c08b_34 30, check_06a1ef19c08b_34 31) = (true, true, false) := by decide

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文
第十四条　凡年满十八周岁至六十周岁的男性公民和年满十八周岁至五十五周岁的女性公民，除丧失劳动能力者以外，每人每年应义务植树三至五株。未满十八周岁的青少年，可就近安排力所能及的绿化劳动。
未满周岁 · 「未满十八周岁」
-/
def check_485e4db4bdc5_14 := younger 18
theorem rule_485e4db4bdc5_14 (actual : Nat) : check_485e4db4bdc5_14 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_485e4db4bdc5_14 17, check_485e4db4bdc5_14 18, check_485e4db4bdc5_14 19) = (true, false, false) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第十九条　提供邮政普遍服务的邮政营业场所在城市每周的营业时间应当不少于六天，投递邮件每天至少一次；在乡、镇人民政府所在地每周的营业时间应当不少于五天,投递邮件每周至少五次；在村民委员会所在地或者村邮站投递邮件每周至少二次。在乡、镇人民政府所在地及农村地区逢赶集日应当营业。
在交通不便的边远地区,按照国务院邮政管理部门制定的标准执行。
数量下限 · 「不少于六天」
-/
def check_66dc5d6ff3a0_19 := floorMet 6
theorem rule_66dc5d6ff3a0_19 (actual : Nat) : check_66dc5d6ff3a0_19 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_66dc5d6ff3a0_19 5, check_66dc5d6ff3a0_19 6, check_66dc5d6ff3a0_19 7) = (false, true, true) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第三十五条　邮政企业、快递企业应当建立邮件、快件安全管理制度，及时发现并消除事故隐患。
邮政企业、快递企业应当按照有关规定，在邮件、快件营业场所和处理场所安装安全监控设备。安全监控设备应当保持全天二十四小时运转，保存连续完整的监控资料，保存时间不得少于三十日。营业场所交寄、接收、验视、安检、提取区域以及智能快件（信包）箱放置区域的监控资料保存时间不得少于九十日。
邮政企业、快递企业应当按照有关规定，在邮件、快件处理场所安装符合强制性国家标准的安全检查设备，配备专业安检员。
数量下限 · 「不得少于三十日」
-/
def check_66dc5d6ff3a0_35 := floorMet 30
theorem rule_66dc5d6ff3a0_35 (actual : Nat) : check_66dc5d6ff3a0_35 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_66dc5d6ff3a0_35 29, check_66dc5d6ff3a0_35 30, check_66dc5d6ff3a0_35 31) = (false, true, true) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第四十二条　邮政管理部门依法进行监督检查时，监督检查人员不得少于两人，并应当出示执法证件。有关单位和个人应当配合监督检查，不得拒绝、拖延、阻碍。
数量下限 · 「不得少于两人」
-/
def check_66dc5d6ff3a0_42 := floorMet 2
theorem rule_66dc5d6ff3a0_42 (actual : Nat) : check_66dc5d6ff3a0_42 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66dc5d6ff3a0_42 1, check_66dc5d6ff3a0_42 2, check_66dc5d6ff3a0_42 3) = (false, true, true) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第六十一条　违反本条例第四十四条第二款、第四款规定，未在规定时限内妥善处理用户投诉和邮政管理部门转办的申诉的，由邮政管理部门责令改正；逾期未改正的，可以处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_66dc5d6ff3a0_61 := ceilingMet 500000
theorem rule_66dc5d6ff3a0_61 (actual : Nat) : check_66dc5d6ff3a0_61 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_66dc5d6ff3a0_61 499999, check_66dc5d6ff3a0_61 500000, check_66dc5d6ff3a0_61 500001) = (true, true, false) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第二十三条　食品摊贩从事经营活动应当遵守下列规定：
（一）按照登记的食品经营范围从事经营活动；
（二）具有保障食品卫生的亭、棚、网罩等以及密闭的废弃物存放设备，食品器具、工作台面应当及时清洗、消毒；
（三）贮存、运输和装卸食品的器具和设备无毒、无害，清洁卫生；
（四）按照规定要求清洗、消毒餐饮具。不具备清洗、消毒条件的，应当使用集中消毒餐饮具或者使用符合规定的一次性餐饮具；
（五）生熟食品隔离，生熟食品加工器具区分使用；
（六）用水符合国家规定的生活饮用水卫生标准；
（七）使用无毒、无害、清洁的材料包装制售食品；
（八）从业人员保持个人卫生，每年进行健康检查，持有效健康证明；
（九）索取和保留原料进货票据，保存期限不少于九十日；
（十）法律、法规有关食品安全的其他规定。
数量下限 · 「不少于九十日」
-/
def check_356f829d330f_23 := floorMet 90
theorem rule_356f829d330f_23 (actual : Nat) : check_356f829d330f_23 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_356f829d330f_23 89, check_356f829d330f_23 90, check_356f829d330f_23 91) = (false, true, true) := by decide

end LocalLaw.Supplement
