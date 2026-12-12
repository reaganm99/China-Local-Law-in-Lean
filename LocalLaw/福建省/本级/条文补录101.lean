import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文
第六条　专业技术人员享有下列继续教育的权利：
（一）专业技术人员每年脱产或者集中参加继续教育的时间累计不少于12天或者72学时；
（二）脱产学习期间享受国家规定的工资福利待遇；
（三）当继续教育权利受到侵害时，有权向所在单位上级行政主管部门或人事行政部门提出申诉。
数量下限 · 「不少于12天」
-/
def check_60835743f05b_6 := floorMet 12
theorem rule_60835743f05b_6 (actual : Nat) : check_60835743f05b_6 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_60835743f05b_6 11, check_60835743f05b_6 12, check_60835743f05b_6 13) = (false, true, true) := by decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文
第二十九条　管理专利工作的部门处理专利侵权纠纷，应当自立案之日起三个月内结案。案件复杂需要延长期限的，应当由管理专利工作的部门负责人批准，延长的期限不超过一个月。案件特别复杂或者有其他特殊情况，延期后仍不能结案，应当由上一级管理专利工作的部门批准，继续延长的期限不超过两个月。
被请求人在答辩期内提出宣告专利权无效请求并被国务院专利行政部门受理的，可以向管理专利工作的部门提出中止处理的书面申请。是否中止处理，由管理专利工作的部门审查后书面通知当事人。
案件处理过程中的公告、中止、检验鉴定、管辖异议和当事人申请的延长举证期限与和解期间不计算在专利侵权纠纷处理期限内。
当事人不服处理决定的，可以依法申请行政复议或者提起行政诉讼。
数量上限 · 「不超过一个月」
-/
def check_cb3d125c8f0f_29 := ceilingMet 1
theorem rule_cb3d125c8f0f_29 (actual : Nat) : check_cb3d125c8f0f_29 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_cb3d125c8f0f_29 0, check_cb3d125c8f0f_29 1, check_cb3d125c8f0f_29 2) = (true, true, false) := by decide

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文
第三十八条　学校建立学生体质健康监测机制，强化体育课和课外锻炼，组织形式多样、全员参与的学生体育活动，保证学生每天至少一小时校园体育活动时间，保证每学年至少举办一次全校性体育运动会。
数量下限 · 「至少一小时」
-/
def check_6d460a97e7f6_38 := floorMet 1
theorem rule_6d460a97e7f6_38 (actual : Nat) : check_6d460a97e7f6_38 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6d460a97e7f6_38 0, check_6d460a97e7f6_38 1, check_6d460a97e7f6_38 2) = (false, true, true) := by decide

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文
第十条　强化乡村产业用地保障，建设用地指标应当向乡村发展用地倾斜，县域内新增耕地指标应当重点保障乡村产业发展所需耕地占补平衡需求。
编制县乡级国土空间规划应当安排不少于百分之十的建设用地指标，重点用于保障乡村产业用地，满足合理需求。
在符合国土空间规划前提下，通过村庄整治、土地整理等方式节余的农村集体建设用地优先用于发展乡村产业项目。
比例下限 · 「不少于百分之十」
-/
def check_08a28d5b3716_10 := fractionMin 10 100
theorem rule_08a28d5b3716_10 (total part : Nat) :
    check_08a28d5b3716_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_08a28d5b3716_10 100 9, check_08a28d5b3716_10 100 10, check_08a28d5b3716_10 100 11, check_08a28d5b3716_10 0 0, check_08a28d5b3716_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文
第十四条　代表建议、批评和意见，可以由代表一人提出，可以由代表联名提出，也可以以代表团名义提出。
由代表联名提出的，领衔代表应当组织联名的代表充分酝酿讨论，参加联名的代表应当确认建议、批评和意见的内容能够真实表达本人意愿。
以代表团名义提出的，应当经代表团全体代表的过半数同意通过，并由代表团负责人签署。
过半数 · 「过半数」
-/
def check_99fcf72dac5d_14 := moreThanHalf
theorem rule_99fcf72dac5d_14 (total yes : Nat) :
    check_99fcf72dac5d_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_99fcf72dac5d_14 6 3, check_99fcf72dac5d_14 6 4, check_99fcf72dac5d_14 5 3, check_99fcf72dac5d_14 5 6, check_99fcf72dac5d_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文
第十六条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a8dc95d80edd_16 := moreThanHalf
theorem rule_a8dc95d80edd_16 (total yes : Nat) :
    check_a8dc95d80edd_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8dc95d80edd_16 6 3, check_a8dc95d80edd_16 6 4, check_a8dc95d80edd_16 5 3, check_a8dc95d80edd_16 5 6, check_a8dc95d80edd_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文
第二十六条　列入常务委员会会议议程的法规案，应当将法规草案在福建人大网或者本省的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_a8dc95d80edd_26 := floorMet 30
theorem rule_a8dc95d80edd_26 (actual : Nat) : check_a8dc95d80edd_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a8dc95d80edd_26 29, check_a8dc95d80edd_26 30, check_a8dc95d80edd_26 31) = (false, true, true) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文
第三十一条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a8dc95d80edd_31 := moreThanHalf
theorem rule_a8dc95d80edd_31 (total yes : Nat) :
    check_a8dc95d80edd_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8dc95d80edd_31 6 3, check_a8dc95d80edd_31 6 4, check_a8dc95d80edd_31 5 3, check_a8dc95d80edd_31 5 6, check_a8dc95d80edd_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文
第三十六条　专门委员会、常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_a8dc95d80edd_36 := moreThanHalf
theorem rule_a8dc95d80edd_36 (total yes : Nat) :
    check_a8dc95d80edd_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8dc95d80edd_36 6 3, check_a8dc95d80edd_36 6 4, check_a8dc95d80edd_36 5 3, check_a8dc95d80edd_36 5 6, check_a8dc95d80edd_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文
第五条　主任会议必须有主任会议全体组成人员过半数出席，才能举行。
过半数 · 「过半数」
-/
def check_08620a7be872_5 := moreThanHalf
theorem rule_08620a7be872_5 (total yes : Nat) :
    check_08620a7be872_5 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_08620a7be872_5 6 3, check_08620a7be872_5 6 4, check_08620a7be872_5 5 3, check_08620a7be872_5 5 6, check_08620a7be872_5 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文
第六条　主任会议讨论决定问题，实行民主集中制，严格依法办事。
主任会议的决定，必须经全体组成人员的过半数同意。
过半数 · 「过半数」
-/
def check_08620a7be872_6 := moreThanHalf
theorem rule_08620a7be872_6 (total yes : Nat) :
    check_08620a7be872_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_08620a7be872_6 6 3, check_08620a7be872_6 6 4, check_08620a7be872_6 5 3, check_08620a7be872_6 5 6, check_08620a7be872_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文
第二十二条　省人大常委会会议表决任免案，采用按表决器或者其他无记名的表决方式。
省人大常委会组成人员对任免案可以表示赞成，可以表示反对，也可以弃权。
任免案以省人大常委会全体组成人员过半数赞成通过。
任命案未获通过的，不得在同一次会议上就同一人选再次表决。如果提名人认为必要，可以向省人大常委会另一次会议作出说明，再次提出同一人选担任同一职务的任命案；如果再次未获通过，不得再提名其担任同一职务。
任免案表决结果，由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_810702b3ed5d_22 := moreThanHalf
theorem rule_810702b3ed5d_22 (total yes : Nat) :
    check_810702b3ed5d_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_810702b3ed5d_22 6 3, check_810702b3ed5d_22 6 4, check_810702b3ed5d_22 5 3, check_810702b3ed5d_22 5 6, check_810702b3ed5d_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_4a0f2003a56d_7 := moreThanHalf
theorem rule_4a0f2003a56d_7 (total yes : Nat) :
    check_4a0f2003a56d_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4a0f2003a56d_7 6 3, check_4a0f2003a56d_7 6 4, check_4a0f2003a56d_7 5 3, check_4a0f2003a56d_7 5 6, check_4a0f2003a56d_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文
第三十八条　常务委员会组成人员五人以上书面联名，提出对有关报告不满意并要求补充报告或者重新报告的议案，由主任会议决定是否提请常务委员会会议审议。提请常务委员会会议审议的，经表决，常务委员会组成人员过半数通过的，常务委员会应当责成报告机关在本次或者下次常务委员会会议上补充报告或者重新报告。
过半数 · 「过半数」
-/
def check_4a0f2003a56d_38 := moreThanHalf
theorem rule_4a0f2003a56d_38 (total yes : Nat) :
    check_4a0f2003a56d_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4a0f2003a56d_38 6 3, check_4a0f2003a56d_38 6 4, check_4a0f2003a56d_38 5 3, check_4a0f2003a56d_38 5 6, check_4a0f2003a56d_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文
第四十九条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_4a0f2003a56d_49 := moreThanHalf
theorem rule_4a0f2003a56d_49 (total yes : Nat) :
    check_4a0f2003a56d_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4a0f2003a56d_49 6 3, check_4a0f2003a56d_49 6 4, check_4a0f2003a56d_49 5 3, check_4a0f2003a56d_49 5 6, check_4a0f2003a56d_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文
第五十三条　常务委员会组成人员五人以上书面联名，提出对审议意见研究处理情况报告不满意并要求重新办理的议案，由主任会议决定是否提请常务委员会会议审议。提请常务委员会会议审议的，经表决，常务委员会组成人员过半数通过的，常务委员会应当责成报告机关重新办理，重新办理的报告应当印发下一次常务委员会会议。
过半数 · 「过半数」
-/
def check_4a0f2003a56d_53 := moreThanHalf
theorem rule_4a0f2003a56d_53 (total yes : Nat) :
    check_4a0f2003a56d_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4a0f2003a56d_53 6 3, check_4a0f2003a56d_53 6 4, check_4a0f2003a56d_53 5 3, check_4a0f2003a56d_53 5 6, check_4a0f2003a56d_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文
第十三条　省人民代表大会会议有三分之二以上代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_5c39907991c8_13 := fractionMin 2 3
theorem rule_5c39907991c8_13 (total part : Nat) :
    check_5c39907991c8_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_5c39907991c8_13 3 1, check_5c39907991c8_13 3 2, check_5c39907991c8_13 3 3, check_5c39907991c8_13 0 0, check_5c39907991c8_13 3 4) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文
第十六条　主席团会议有三分之二以上的主席团成员出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_5c39907991c8_16 := fractionMin 2 3
theorem rule_5c39907991c8_16 (total part : Nat) :
    check_5c39907991c8_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_5c39907991c8_16 3 1, check_5c39907991c8_16 3 2, check_5c39907991c8_16 3 3, check_5c39907991c8_16 0 0, check_5c39907991c8_16 3 4) =
    (false, true, true, false, false) := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文
第六十三条　省人民代表大会预备会议和主席团决定事项，大会全体会议表决议案，采用无记名按电子表决器的方式，由全体代表或者主席团成员过半数通过，表决结果由会议主持人当场宣布。如电子表决器系统在使用中发生故障，采用举手方式表决。
过半数 · 「过半数」
-/
def check_5c39907991c8_63 := moreThanHalf
theorem rule_5c39907991c8_63 (total yes : Nat) :
    check_5c39907991c8_63 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5c39907991c8_63 6 3, check_5c39907991c8_63 6 4, check_5c39907991c8_63 5 3, check_5c39907991c8_63 5 6, check_5c39907991c8_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文
第二十四条　经营者违反本条例第六条规定，责令其改正，没收违法所得，可并处五千元以下罚款。违反本条例第七条规定，责令其改正或给予警告；拒不改正的，可处三千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_888be99381b8_24 := ceilingMet 500000
theorem rule_888be99381b8_24 (actual : Nat) : check_888be99381b8_24 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_888be99381b8_24 499999, check_888be99381b8_24 500000, check_888be99381b8_24 500001) = (true, true, false) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第七条　集体协商是指企业职工一方与企业就劳动报酬、工作时间、劳动安全与卫生等劳动关系有关事项，进行平等商谈的活动。
集体协商由双方分别派出同等数量代表进行，每方至少三人，并各确定一名首席代表。
集体协商代表（以下统称协商代表）按照法定程序产生，并有权代表本方进行集体协商。
数量下限 · 「至少三人」
-/
def check_4f4d54f4ee91_7 := floorMet 3
theorem rule_4f4d54f4ee91_7 (actual : Nat) : check_4f4d54f4ee91_7 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_4f4d54f4ee91_7 2, check_4f4d54f4ee91_7 3, check_4f4d54f4ee91_7 4) = (false, true, true) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第八条　企业职工一方的协商代表由企业工会选派，企业的协商代表由企业法定代表人指派。企业工会主席和企业法定代表人应当担任本方首席代表，因故不能担任的，应当由其书面委托本方一名代表担任。企业女职工委员会主任应当作为职工方的协商代表。
尚未建立工会的，企业职工一方的协商代表由上级工会或者行业工会指导企业职工民主推荐产生，并经企业半数以上职工同意，首席代表从协商代表中民主推举产生。
在县级以下区域内，加工制造业、建筑业、采矿业、餐饮服务业等行业，职工一方可以通过行业性、区域性工会与本行业、本区域的企业方开展行业性、区域性集体协商。
行业性、区域性集体协商代表，职工一方由行业性、区域性工会组织或者上级工会选派，首席代表由行业性、区域性工会主要负责人担任；企业方由本行业、本区域的企业组织选派，也可以由代表企业方面的组织召集本行业、本区域内企业民主推荐产生，首席代表从协商代表中民主推举产生。
比例下限 · 「半数以上」
-/
def check_4f4d54f4ee91_8 := fractionMin 1 2
theorem rule_4f4d54f4ee91_8 (total part : Nat) :
    check_4f4d54f4ee91_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_4f4d54f4ee91_8 2 0, check_4f4d54f4ee91_8 2 1, check_4f4d54f4ee91_8 2 2, check_4f4d54f4ee91_8 0 0, check_4f4d54f4ee91_8 2 3) =
    (false, true, true, false, false) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第二十条　集体合同草案由集体协商会议指定专人草拟。协商达成一致的集体合同草案，应当提交企业职工代表大会或者全体职工大会讨论。讨论集体合同草案应当有三分之二以上职工代表或者职工出席，且须经全体职工代表半数以上或者全体职工半数以上同意方获通过，并形成书面决议。行业性、区域性集体合同草案应当提交行业性、区域性职工代表大会讨论通过。
集体合同草案未获通过的，由双方重新协商修改后，在六十日内再次提交讨论通过。
比例下限 · 「三分之二以上」
-/
def check_4f4d54f4ee91_20 := fractionMin 2 3
theorem rule_4f4d54f4ee91_20 (total part : Nat) :
    check_4f4d54f4ee91_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_4f4d54f4ee91_20 3 1, check_4f4d54f4ee91_20 3 2, check_4f4d54f4ee91_20 3 3, check_4f4d54f4ee91_20 0 0, check_4f4d54f4ee91_20 3 4) =
    (false, true, true, false, false) := by decide

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文
第十四条　研究开发机构、高等院校等事业单位应当通过协议定价、第三方评估定价、技术交易市场挂牌交易、拍卖等方式确定科技成果价格。通过协议定价或第三方评估定价的，科技成果持有单位应当在本单位公示科技成果名称和拟交易价格，公示时间不少于十五日。
研究开发机构、高等院校等事业单位可以通过签订协议的方式，授予科技成果完成团队或者个人对该成果的处置权，并协商确定成果转让、许可或者作价投资的最低可成交价格。科技成果的完成团队或者完成人可以在最低可成交价格的基础上，通过市场化方式，确定科技成果转让、许可或者投资价格。
数量下限 · 「不少于十五日」
-/
def check_36b1793e431f_14 := floorMet 15
theorem rule_36b1793e431f_14 (actual : Nat) : check_36b1793e431f_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_36b1793e431f_14 14, check_36b1793e431f_14 15, check_36b1793e431f_14 16) = (false, true, true) := by decide

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文
第四十四条　研究开发机构、高等院校等事业单位依法对完成、转化职务科技成果做出重要贡献的人员给予奖励时，按照下列规定执行：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之七十的比例用于奖励；
（二）以职务科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之七十的比例用于奖励；
（三）自行实施或者与他人合作实施职务科技成果的，在实施转化成功投产后，可以从开始盈利的年度起连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例用于奖励。
研究开发机构、高等院校等事业单位对完成、转化职务科技成果的主要贡献人员给予奖励的份额不低于奖励总额的百分之七十。
研究开发机构、高等院校等事业单位可以在科技成果转化过程中，奖励科技成果完成人一定比例的科技成果权属份额，取得科技成果权属份额的科技成果完成人不再参与该项科技成果转化后单位所获收益的分配。科技成果完成人要求按照前两款规定获取奖励的除外。
本条第一款所称净收入是指技术合同的实际成交额扣除成本和税金后的余值，其中前期项目研发投入不列入成本。
比例下限 · 「不低于百分之十」
-/
def check_36b1793e431f_44 := fractionMin 10 100
theorem rule_36b1793e431f_44 (total part : Nat) :
    check_36b1793e431f_44 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_36b1793e431f_44 100 9, check_36b1793e431f_44 100 10, check_36b1793e431f_44 100 11, check_36b1793e431f_44 0 0, check_36b1793e431f_44 100 101) =
    (false, true, true, false, false) := by decide

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文
第五十一条　科技成果转化专业服务机构及其从业人员违反本条例的规定，故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由县级以上地方人民政府有关部门责令改正，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以十万元以下的罚款；情节严重的，由工商行政管理部门依法吊销营业执照；造成他人经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_36b1793e431f_51 := scaledBand 1 3
theorem rule_36b1793e431f_51 (base paid : Nat) :
    check_36b1793e431f_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_36b1793e431f_51 101 100, check_36b1793e431f_51 101 101, check_36b1793e431f_51 101 303, check_36b1793e431f_51 101 304, check_36b1793e431f_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文
第五十三条　在科技成果转化活动中骗取奖励、报酬和荣誉称号的，由县级以上地方人民政府有关部门依照规定取消该奖励、报酬和荣誉称号，并处以骗取的奖励和报酬数额一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_36b1793e431f_53 := scaledBand 1 3
theorem rule_36b1793e431f_53 (base paid : Nat) :
    check_36b1793e431f_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_36b1793e431f_53 101 100, check_36b1793e431f_53 101 101, check_36b1793e431f_53 101 303, check_36b1793e431f_53 101 304, check_36b1793e431f_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文
第二十八条　实行茶叶质量可追溯制度。
县级以上地方人民政府应当逐步建立茶叶质量安全追溯信息服务平台。
茶叶生产企业和农民专业合作经济组织应当建立茶叶生产记录制度，做好对所生产茶叶的检验检测，不得销售不符合茶叶质量安全标准的茶叶产品。任何单位和个人不得伪造茶叶生产记录。
茶叶经营企业对其销售的茶叶产品，应当建立进货查验记录制度，如实记录茶叶的名称、规格、数量、供货者名称、地址、联系方式等内容，并保存相关凭证。记录和凭证保存期限不得少于茶叶保质期满后六个月；没有明确保质期的，保存期不得少于二年。不得销售不符合食品安全标准的茶叶产品。
数量下限 · 「不得少于二年」
-/
def check_f3dcf22360fa_28 := floorMet 2
theorem rule_f3dcf22360fa_28 (actual : Nat) : check_f3dcf22360fa_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f3dcf22360fa_28 1, check_f3dcf22360fa_28 2, check_f3dcf22360fa_28 3) = (false, true, true) := by decide

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文
第七条　已居住华侨房屋未与出租人签订书面租赁合同、办理《房屋租赁证》的，应依照本规定签订租赁合同，明确约定租金、租期、用途和修缮责任。
租金由租赁双方根据公平、合理的原则，依照当地同类房屋租金确定。
居住用房的租期一般不超过三年，出租人同意延长者除外。
数量上限 · 「不超过三年」
-/
def check_6e78ac9ad7a7_7 := ceilingMet 3
theorem rule_6e78ac9ad7a7_7 (actual : Nat) : check_6e78ac9ad7a7_7 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6e78ac9ad7a7_7 2, check_6e78ac9ad7a7_7 3, check_6e78ac9ad7a7_7 4) = (true, true, false) := by decide

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文
第三十三条　公共体育设施应当向公众免费或者低收费开放，除季节性、突发事件应急处置等情形关闭外，每年开放时间不少于三百三十日，且每周不少于五十六小时。开放时间应当与当地公众的工作和学习时间适当错开，在公休日、法定节假日、学校寒暑假期间应当延长。有条件的公共体育设施可以增加免费开放天数。
公共体育设施在开放过程中提供服务的，可以适当收取费用。收取的费用应当用于公共体育设施的维护、管理和全民健身事业发展，不得挪作他用。
公共体育设施管理责任单位应当在设施醒目位置或者官方网站公示服务内容、开放时间、收费项目、收费标准等，因维修、保养等原因需要暂时停止开放的，应当提前七日向社会公告。
数量下限 · 「不少于三百三十日」
-/
def check_5c63d7728e3c_33 := floorMet 330
theorem rule_5c63d7728e3c_33 (actual : Nat) : check_5c63d7728e3c_33 actual = true ↔ 330 - actual = 0 :=
  floor_gap 330 actual
example : (check_5c63d7728e3c_33 329, check_5c63d7728e3c_33 330, check_5c63d7728e3c_33 331) = (false, true, true) := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文
第四十四条　违反本条例第十三条规定，擅自移动、损毁特定农产品禁止生产区域标示牌或者更改标示牌内容的，由县级以上地方人民政府农业农村、海洋与渔业、林业主管部门按照各自职责责令限期改正，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_7638779670e2_44 := ceilingMet 100000
theorem rule_7638779670e2_44 (actual : Nat) : check_7638779670e2_44 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_7638779670e2_44 99999, check_7638779670e2_44 100000, check_7638779670e2_44 100001) = (true, true, false) := by decide

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文
第十二条　经普查、调查后拟申请认定为华侨历史文化遗存的，县（市、区）人民政府应当在遗存所在地进行公示，公示期不得少于二十日。
公示期间有异议的，县（市、区）人民政府应当组织专家对异议情况进行核查，认为异议成立的，不予申请；认为异议不成立的，自收到异议之日起二十日以内以书面形式告知异议人，并说明理由。公示期满无异议或者异议不成立的，县（市、区）人民政府应当向设区的市人民政府侨务主管部门申请认定。
数量下限 · 「不得少于二十日」
-/
def check_b7c73e090ffa_12 := floorMet 20
theorem rule_b7c73e090ffa_12 (actual : Nat) : check_b7c73e090ffa_12 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_b7c73e090ffa_12 19, check_b7c73e090ffa_12 20, check_b7c73e090ffa_12 21) = (false, true, true) := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文
第二十条　保护规划报送审批前，组织编制机关应当将规划草案公告，并通过论证会等方式征求专家和公众的意见，必要时，可以举行听证。公告时间不少于三十日。
组织编制机关应当充分考虑专家和公众的意见，在报送审批的材料中附具意见采纳情况以及理由。经听证的，还应当附具听证笔录。
数量下限 · 「不少于三十日」
-/
def check_87beb5c038b7_20 := floorMet 30
theorem rule_87beb5c038b7_20 (actual : Nat) : check_87beb5c038b7_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_87beb5c038b7_20 29, check_87beb5c038b7_20 30, check_87beb5c038b7_20 31) = (false, true, true) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第三条　中华人民共和国年满十八周岁的公民，都有选举权和被选举权。依照法律被剥夺政治权利的人没有选举权和被选举权。
县级、乡镇人民代表大会的代表，由选民直接选举。每一选民在一次选举中只有一个投票权。
年满周岁 · 「年满十八周岁」
-/
def check_27c48bbf3fdd_3 := floorMet 18
theorem rule_27c48bbf3fdd_3 (actual : Nat) : check_27c48bbf3fdd_3 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_27c48bbf3fdd_3 17, check_27c48bbf3fdd_3 18, check_27c48bbf3fdd_3 19) = (false, true, true) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第十三条　县、乡两级人民代表大会代表名额，按照下列规定确定：
（一）县级人民代表大会代表名额基数为一百四十名，再按人口数每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名；
（二）乡镇人民代表大会代表名额基数为四十五名，再按人口数每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
按照前款规定的县、乡两级人民代表大会的代表名额基数与按人口数增加的代表数相加，即为县、乡两级人民代表大会的代表总名额。
聚居的少数民族多或者人口居住分散的县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_27c48bbf3fdd_13 := ceilingMet 450
theorem rule_27c48bbf3fdd_13 (actual : Nat) : check_27c48bbf3fdd_13 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_27c48bbf3fdd_13 449, check_27c48bbf3fdd_13 450, check_27c48bbf3fdd_13 451) = (true, true, false) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第二十五条　计算选民年满十八周岁的时间，从出生日期至当地规定的选举日为止。出生日期原用农历的，应当按公历换算。
年满周岁 · 「年满十八周岁」
-/
def check_27c48bbf3fdd_25 := floorMet 18
theorem rule_27c48bbf3fdd_25 (actual : Nat) : check_27c48bbf3fdd_25 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_27c48bbf3fdd_25 17, check_27c48bbf3fdd_25 18, check_27c48bbf3fdd_25 19) = (false, true, true) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第四十条　选民如果在选举期间外出，经选举委员会或者选举委员会授权的选举办事处同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
选民如果是文盲或者因残疾不能写选票的，可以委托除代表候选人之外的他信任的选民代写，代写人不得违背委托人的意志。
数量上限 · 「不得超过三人」
-/
def check_27c48bbf3fdd_40 := ceilingMet 3
theorem rule_27c48bbf3fdd_40 (actual : Nat) : check_27c48bbf3fdd_40 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_27c48bbf3fdd_40 2, check_27c48bbf3fdd_40 3, check_27c48bbf3fdd_40 4) = (true, true, false) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第五十三条　表决罢免要求，由县级人民代表大会常务委员会派有关负责人员主持，由乡镇人民代表大会主席团协助做好组织工作。罢免代表采用无记名的表决方式，并须经原选区过半数的选民通过。
县级人民代表大会常务委员会组成人员、县级人民代表大会专门委员会成员或者乡镇人民代表大会主席团成员的代表职务被罢免的，其县级人民代表大会常务委员会组成人员、县级人民代表大会专门委员会成员或者乡镇人民代表大会主席团成员的职务相应撤销。
过半数 · 「过半数」
-/
def check_27c48bbf3fdd_53 := moreThanHalf
theorem rule_27c48bbf3fdd_53 (total yes : Nat) :
    check_27c48bbf3fdd_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_27c48bbf3fdd_53 6 3, check_27c48bbf3fdd_53 6 4, check_27c48bbf3fdd_53 5 3, check_27c48bbf3fdd_53 5 6, check_27c48bbf3fdd_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文
第十七条　任何单位和个人经营进口货物、物品，应当留存进口货物、物品的合法来源证明，建立进货、销售台账，保存期限不得少于两年。
进口货物、物品合法来源证明包括进口货物报关单、进口关税和进口环节海关代征税纳税凭证、进货发票、运输单证、依法拍卖成交确认书等商业单证或者其他可以证明合法来源的材料。
数量下限 · 「不得少于两年」
-/
def check_3f50f37c1f6e_17 := floorMet 2
theorem rule_3f50f37c1f6e_17 (actual : Nat) : check_3f50f37c1f6e_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3f50f37c1f6e_17 1, check_3f50f37c1f6e_17 2, check_3f50f37c1f6e_17 3) = (false, true, true) := by decide

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文
第三十条　违反本条例第二十二条第二项规定，拒绝配合查阅、复制或者登记保存与涉嫌违法行为有关的电子数据、合同、票据、账簿以及其他相关资料的，由相关部门给予警告，可以并处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_3f50f37c1f6e_30 := ceilingMet 5000000
theorem rule_3f50f37c1f6e_30 (actual : Nat) : check_3f50f37c1f6e_30 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_3f50f37c1f6e_30 4999999, check_3f50f37c1f6e_30 5000000, check_3f50f37c1f6e_30 5000001) = (true, true, false) := by decide

/- 《福建省发挥村规民约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a21b1d0e81
原文
第五条　制定村规民约时，村民委员会应当广泛征求村民意见，提出需要规范的内容和解决的问题，组织村民协商，根据协商意见拟定草案，同时听取本村党代表、人大代表、政协委员、妇联执委、法律顾问、乡贤等的意见建议。村规民约应当经村民会议到会人员的过半数通过。
村规民约应当根据国家政策调整、经济社会发展以及村民需求变化等适时进行修订，修订程序参照制定程序执行。
过半数 · 「过半数」
-/
def check_afb6a2c5458e_5 := moreThanHalf
theorem rule_afb6a2c5458e_5 (total yes : Nat) :
    check_afb6a2c5458e_5 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_afb6a2c5458e_5 6 3, check_afb6a2c5458e_5 6 4, check_afb6a2c5458e_5 5 3, check_afb6a2c5458e_5 5 6, check_afb6a2c5458e_5 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第十八条　登记部门对申请登记的土地需要进行权属调查的，应当按下列规定，提前五日书面通知被调查宗地和相邻宗地的权利人到现场共同指界：
（一）单位拥有或使用的土地，由其法定代表人或其代理人持身份证件出席指界；
（二）个人使用的土地，由户主或其代理人持身份证明或户籍证件到现场指界。
宗地权属界线经指界认可后，指界人必须在地籍调查表上签字或盖章，由登记部门设立权属界址标志。指界人指界认可，但拒绝在地籍调查表上签字或盖章的，视同缺席指界。
指界人对土地权属界线有争议的，由登记部门调解；调解不成的，按土地权属争议处理。
提前量 · 「提前五日」
-/
def check_2e6325da2d62_18 := leadDifference 5
theorem rule_2e6325da2d62_18 (actual : Nat) : check_2e6325da2d62_18 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_2e6325da2d62_18 4, check_2e6325da2d62_18 5, check_2e6325da2d62_18 6) = (-1, 0, 1) := by decide

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文
第二十条　承办人员在调查取证时不得少于二人，并应出示省人民政府统一制作的行政执法标志和证件。
数量下限 · 「不得少于二人」
-/
def check_358088361cfc_20 := floorMet 2
theorem rule_358088361cfc_20 (actual : Nat) : check_358088361cfc_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_358088361cfc_20 1, check_358088361cfc_20 2, check_358088361cfc_20 3) = (false, true, true) := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文
第三十四条　国有建设用地使用权人应当在国有建设用地使用权有偿使用合同或者划拨决定书约定、规定的动工开发日期内动工。因政府、政府有关部门的行为，或者因自然灾害等不可抗力造成动工开发延迟导致土地闲置的，国有建设用地使用权人应当向设区的市、县（市、区）人民政府自然资源主管部门提供土地闲置原因说明材料，经审核属实的，依照相关规定处置。采取延长动工开发期限的，应当签订补充协议，从补充协议约定的动工开发日期起，延长动工开发期限最长不得超过一年。
除前款规定的情形外，闲置土地按照下列方式处理：
（一）未动工开发满一年不满两年的，设区的市、县（市、区）人民政府自然资源主管部门应当拟订闲置土地处置方案，报经本级人民政府批准后，由税务部门对国有建设用地使用权人按照土地出让或者划拨价款的百分之二十征缴土地闲置费；
（二）未动工开发满两年的，设区的市、县（市、区）人民政府自然资源主管部门应当拟订闲置土地处置方案，报经有批准权的人民政府批准后，无偿收回国有建设用地使用权。
数量上限 · 「最长不得超过一年」
-/
def check_a6764ba02342_34 := ceilingMet 1
theorem rule_a6764ba02342_34 (actual : Nat) : check_a6764ba02342_34 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_a6764ba02342_34 0, check_a6764ba02342_34 1, check_a6764ba02342_34 2) = (true, true, false) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第二十八条　地方金融监管部门在开展现场检查时，可以采取下列措施：
（一）进入地方金融组织以及有关单位经营活动场所进行检查；
（二）询问地方金融组织以及有关单位工作人员，要求其对检查事项作出说明；
（三）检查相关业务数据管理系统；
（四）调取、查阅、复制与检查事项有关的文件资料；
（五）对可能被转移、隐匿或者毁损的文件、资料、数据存储设备予以封存；
（六）法律、法规规定的其他措施。
进行现场检查，应当经地方金融监管部门负责人批准。检查人员不得少于二人，并出示执法证件和检查通知书。
有关单位和个人应当配合检查，如实说明有关情况并提供文件资料，不得妨碍、拒绝和阻挠。
数量下限 · 「不得少于二人」
-/
def check_1559be5bd051_28 := floorMet 2
theorem rule_1559be5bd051_28 (actual : Nat) : check_1559be5bd051_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1559be5bd051_28 1, check_1559be5bd051_28 2, check_1559be5bd051_28 3) = (false, true, true) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第四十六条　地方金融监管部门依照本条例规定对地方金融组织给予行政处罚的，可以对负有责任的法定代表人、董事、监事、其他高级管理人员和直接责任人员给予警告；情节严重的，可以对责任人员处五万元以下罚款，禁止其三年内担任地方金融组织的法定代表人、董事、监事或者其他高级管理人员。
罚款上限 · 「五万元以下罚款」
-/
def check_1559be5bd051_46 := ceilingMet 5000000
theorem rule_1559be5bd051_46 (actual : Nat) : check_1559be5bd051_46 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1559be5bd051_46 4999999, check_1559be5bd051_46 5000000, check_1559be5bd051_46 5000001) = (true, true, false) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第十七条　水利工程管理单位向供水单位提供供水水源的，应当做好原水水质监控和检测工作，与供水单位签订供水合同，按照合同约定的水质、水量稳定、不间断供水，禁止擅自停止或者减少供水；因设施检修等原因确需减少供水量或者暂停供水的，应当提前七个工作日通知供水单位并报告水行政和城乡供水主管部门。发现水质异常，应当立即通知供水单位并报告水行政和城乡供水主管部门。
提前量 · 「提前七个工作日」
-/
def check_0188c5294eeb_17 := leadDifference 7
theorem rule_0188c5294eeb_17 (actual : Nat) : check_0188c5294eeb_17 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_0188c5294eeb_17 6, check_0188c5294eeb_17 7, check_0188c5294eeb_17 8) = (-1, 0, 1) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第五十八条　供水单位因工程施工、设施检修或者突发事件等原因需计划性停水或降低水压，应当提前二十四小时通知用户；因发生灾害或者紧急事故不能提前通知的，应当在抢修的同时对外发布抢修信息，并按照有关规定及时通知用户。
连续停水二十四小时以上的，地方人民政府应当组织供水相关单位采取临时供水设施，并及时通知用户，保证居民基本生活用水的需要。
提前量 · 「提前二十四小时」
-/
def check_0188c5294eeb_58 := leadDifference 24
theorem rule_0188c5294eeb_58 (actual : Nat) : check_0188c5294eeb_58 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_0188c5294eeb_58 23, check_0188c5294eeb_58 24, check_0188c5294eeb_58 25) = (-1, 0, 1) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第六十七条　违反本条例规定，窃水或者擅自改变用水性质的，由县级以上地方人民政府城乡供水主管部门责令改正，除补缴水费外，并处补缴水费三倍以上五倍以下的罚款；造成损失的，依法赔偿；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_0188c5294eeb_67 := scaledBand 3 5
theorem rule_0188c5294eeb_67 (base paid : Nat) :
    check_0188c5294eeb_67 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_0188c5294eeb_67 101 302, check_0188c5294eeb_67 101 303, check_0188c5294eeb_67 101 505, check_0188c5294eeb_67 101 506, check_0188c5294eeb_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文
第十二条　城建监察人员进行调查取证时，应当遵守下列规定：
（一）城建监察人员应不少于二人；
（二）制作调查笔录并经被调查人签名或盖章；
（三）现场勘验检查应通知行政执法相对人（以下简称相对人）到场，相对人不到场的，应邀请现场人员二人以上见证；
（四）勘验检查笔录应载明时间、地点、对象、内容，并经相对人或见证人签名或盖章；
（五）涉及专门性问题，应由法定部门鉴定。
数量下限 · 「不少于二人」
-/
def check_f3cf5c86687a_12 := floorMet 2
theorem rule_f3cf5c86687a_12 (actual : Nat) : check_f3cf5c86687a_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f3cf5c86687a_12 1, check_f3cf5c86687a_12 2, check_f3cf5c86687a_12 3) = (false, true, true) := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文
第十七条　企业和城镇个体劳动者有下列情形之一的，可向当地地方税务机关申请缓缴基本养老保险费：
（一）企业由于濒临破产，在法定整顿期间的；
（二）企业经营发生严重困难，依法停产整顿三个月以上并且发不足或者发不出工资的；
（三）因自然灾害造成严重损失，企业无法正常生产经营，经当地县级以上人民政府批准停产期间的；
（四）经县级以上人民政府工商行政管理部门批准办理停业、歇业手续的个体工商户。经批准缓缴的，在缓缴期内免缴滞纳金。缓缴期满后，应当如数补缴基本养老保险费及其利息。缓缴期最长不超过十二个月。
数量上限 · 「不超过十二个月」
-/
def check_ba140424a521_17 := ceilingMet 12
theorem rule_ba140424a521_17 (actual : Nat) : check_ba140424a521_17 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_ba140424a521_17 11, check_ba140424a521_17 12, check_ba140424a521_17 13) = (true, true, false) := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文
第四十条　企业和城镇个体劳动者不按规定参加基本养老保险办理登记手续的，由受劳动保障行政部门委托的地方税务机关责令其限期参加；逾期仍不参加的，追办基本养老保险登记手续，并对企业法定代表人处以五千元至一万元罚款。
企业和城镇个体劳动者不按规定期限足额缴纳基本养老保险费的，自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由有关行政部门处欠缴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ba140424a521_40 := scaledBand 1 3
theorem rule_ba140424a521_40 (base paid : Nat) :
    check_ba140424a521_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ba140424a521_40 101 100, check_ba140424a521_40 101 101, check_ba140424a521_40 101 303, check_ba140424a521_40 101 304, check_ba140424a521_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文
第十一条　外商投资企业处分职工，应当听取被处分职工本人申辩，提前征求工会意见；工会认为对职工处分不适当的，应当提出意见，与企业协商解决；协商不能解决的，职工可以向劳动争议仲裁委员会申请仲裁；不服仲裁裁决的，可以向人民法院提起诉讼。
外商投资企业单方面解除职工劳动合同时，应当提前七日将理由通知工会。
提前量 · 「提前七日」
-/
def check_397580c0f0a6_11 := leadDifference 7
theorem rule_397580c0f0a6_11 (actual : Nat) : check_397580c0f0a6_11 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_397580c0f0a6_11 6, check_397580c0f0a6_11 7, check_397580c0f0a6_11 8) = (-1, 0, 1) := by decide

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文
第十五条　工会开展活动，需占用生产时间的，应当事先征得企业同意。非专职的工会主席、副主席、委员因工会工作需要占用生产时间的，每人每月不超过三个工作日，其工资由企业照发，劳动（工作）量计算、职称评聘等其他待遇不受影响。
数量上限 · 「不超过三个工作日」
-/
def check_397580c0f0a6_15 := ceilingMet 3
theorem rule_397580c0f0a6_15 (actual : Nat) : check_397580c0f0a6_15 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_397580c0f0a6_15 2, check_397580c0f0a6_15 3, check_397580c0f0a6_15 4) = (true, true, false) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文
第十九条　失业人员失业前所在单位和本人按照规定累计缴费时间每满一年领取二个月失业保险金，最长期限为二十四个月。失业人员重新就业后，再次失业的，享受的失业保险待遇和期限重新计算，领取失业保险金的期限可与前次失业应领取而未领取的失业保险金的期限合并计算，但最长不超过二十四个月。
数量上限 · 「不超过二十四个月」
-/
def check_0bf2f3cfdc27_19 := ceilingMet 24
theorem rule_0bf2f3cfdc27_19 (actual : Nat) : check_0bf2f3cfdc27_19 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_0bf2f3cfdc27_19 23, check_0bf2f3cfdc27_19 24, check_0bf2f3cfdc27_19 25) = (true, true, false) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文
第二十六条　单位招用的农民合同制工人，连续工作满一年以上，单位已缴纳失业保险费，本人未缴纳失业保险费，劳动合同期满未续订或者提前解除劳动关系的，由失业保险经办机构按其缴费年限，每满一年，支付一个月当地法定最低工资百分之六十的一次性生活补助费。补助期限最高不超过二十四个月。但农民合同制工人已自愿缴纳其月工资总额百分之一的失业保险费的，享受与城镇失业人员同等的失业保险待遇。
数量上限 · 「不超过二十四个月」
-/
def check_0bf2f3cfdc27_26 := ceilingMet 24
theorem rule_0bf2f3cfdc27_26 (actual : Nat) : check_0bf2f3cfdc27_26 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_0bf2f3cfdc27_26 23, check_0bf2f3cfdc27_26 24, check_0bf2f3cfdc27_26 25) = (true, true, false) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文
第三十二条　违反本条例规定，用人单位未按时足额缴纳社会保险费的，由社会保险费征收机关责令其限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由有关行政部门处欠缴数额一倍以上三倍以下的罚款。
单位不按规定参加失业保险或者不按规定缴纳失业保险费，致使解除或者终止劳动关系的职工不能享受失业保险待遇的，单位应当按照本条例有关规定如数赔偿由此给享受失业保险待遇的人员造成的经济损失。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_0bf2f3cfdc27_32 := scaledBand 1 3
theorem rule_0bf2f3cfdc27_32 (base paid : Nat) :
    check_0bf2f3cfdc27_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0bf2f3cfdc27_32 101 100, check_0bf2f3cfdc27_32 101 101, check_0bf2f3cfdc27_32 101 303, check_0bf2f3cfdc27_32 101 304, check_0bf2f3cfdc27_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文
第三十四条　虚报、冒领失业保险金和其他失业保险费用的，由社会保障主管部门追回其全部违法所得，并处以虚报、冒领额一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_0bf2f3cfdc27_34 := scaledBand 1 3
theorem rule_0bf2f3cfdc27_34 (base paid : Nat) :
    check_0bf2f3cfdc27_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0bf2f3cfdc27_34 101 100, check_0bf2f3cfdc27_34 101 101, check_0bf2f3cfdc27_34 101 303, check_0bf2f3cfdc27_34 101 304, check_0bf2f3cfdc27_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文
第十六条　女职工在法定产假期间，由所在地县级以上基本医疗保险经办机构发放生育津贴。符合《福建省人口与计划生育条例》规定生育子女的，生育津贴发放天数不少于一百二十八天，并根据经济和社会发展情况逐步提高；怀孕流产的，生育津贴发放天数按照本条例第十三条第二款的规定执行。生育津贴按女职工所在用人单位上年度职工月平均工资，以每月三十天进行折算。国家机关、财政核拨或者核补的事业单位女职工生育期间仍按原渠道领取工资，不享受生育津贴。
女职工生育医疗费用由基本医疗保险经办机构按照有关法律、法规、规章的规定支付。
在领取失业保险金期间分娩的失业人员，失业前已经参加生育保险的，可以向所在地失业保险经办机构领取相当于本人三个月失业保险金的生育补助。
数量下限 · 「不少于一百二十八天」
-/
def check_6c1afcf18f76_16 := floorMet 128
theorem rule_6c1afcf18f76_16 (actual : Nat) : check_6c1afcf18f76_16 actual = true ↔ 128 - actual = 0 :=
  floor_gap 128 actual
example : (check_6c1afcf18f76_16 127, check_6c1afcf18f76_16 128, check_6c1afcf18f76_16 129) = (false, true, true) := by decide

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文
第二十二条　用人单位未按时足额缴纳生育保险费的，由生育保险费征收机构责令限期缴纳或者补足，并自欠缴之日起按日加收万分之五的滞纳金，逾期仍不缴纳的，由县级以上地方人民政府生育保险费征收行政主管部门处欠缴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_6c1afcf18f76_22 := scaledBand 1 3
theorem rule_6c1afcf18f76_22 (base paid : Nat) :
    check_6c1afcf18f76_22 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6c1afcf18f76_22 101 100, check_6c1afcf18f76_22 101 101, check_6c1afcf18f76_22 101 303, check_6c1afcf18f76_22 101 304, check_6c1afcf18f76_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文
第二十四条　安全设施、设备的设计、制造、安装、使用、检测、维修、改造和报废，应当符合国家标准或者行业标准。
生产经营单位应当按照有关规定安装符合国家标准或者行业标准的安全设备，并对安全设施、设备进行经常性维护、保养、检查和定期检测，保证正常运转，作好记录并归档保存，保存期不得少于二年。
特种设备使用单位应当建立健全特种设备使用安全管理制度，落实使用安全责任制，保证特种设备安全运行。
数量下限 · 「不得少于二年」
-/
def check_9fd29a9da5cc_24 := floorMet 2
theorem rule_9fd29a9da5cc_24 (actual : Nat) : check_9fd29a9da5cc_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9fd29a9da5cc_24 1, check_9fd29a9da5cc_24 2, check_9fd29a9da5cc_24 3) = (false, true, true) := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第十九条　宗教团体和寺院、宫观、清真寺、教堂（以下简称寺观教堂）开展宗教教职人员教育培训，学习时间三个月以上的，应当报举办地设区的市级地方人民政府宗教事务部门审批，并报省人民政府宗教事务部门备案；学习时间不超过三个月的，应当在培训前将培训内容、人数、地点、授课人员等情况报举办地县级地方人民政府宗教事务部门备案。宗教教育培训招收本省以外教职人员的，应当报省人民政府宗教事务部门备案。
数量上限 · 「不超过三个月」
-/
def check_ac423f2b220e_19 := ceilingMet 3
theorem rule_ac423f2b220e_19 (actual : Nat) : check_ac423f2b220e_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_ac423f2b220e_19 2, check_ac423f2b220e_19 3, check_ac423f2b220e_19 4) = (true, true, false) := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第二十一条　宗教活动场所的筹备设立事项应当在筹备设立期内完成，寺观教堂不超过五年，其他固定宗教活动处所不超过三年。筹备设立期内未完成的，报经筹备设立批准机关同意后可以适当延长，但最长不得超过两年。筹备设立事项在延长期限内仍然无法完成的，由批准机关撤销许可。
其他固定宗教活动处所变更为寺观教堂的，应当按照筹备设立程序重新办理审批。
数量上限 · 「不超过五年」
-/
def check_ac423f2b220e_21 := ceilingMet 5
theorem rule_ac423f2b220e_21 (actual : Nat) : check_ac423f2b220e_21 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_ac423f2b220e_21 4, check_ac423f2b220e_21 5, check_ac423f2b220e_21 6) = (true, true, false) := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第二十二条　已经县级人民政府宗教事务部门依法登记的宗教活动场所，有下列情形之一的，所在地宗教团体应当向县级人民政府宗教事务部门申请注销登记：
（一）无宗教教职人员或者不符合本宗教规定的其他人员主持宗教活动；
（二）所在地信教公民不再有经常进行集体宗教活动需要；
（三）长期未开展宗教活动；
（四）其他不再具备设立条件的情形。
县级人民政府宗教事务部门在收到申请后应当将拟注销登记情况向社会公示，公示时间不少于十日；公示无异议或者异议不成立的，收回宗教活动场所登记证书，指导宗教活动场所成立清算组织，依法进行清算。清算工作完成后，未取得法人资格的宗教活动场所由宗教事务部门办理注销登记；取得法人资格的宗教活动场所按照国家有关规定办理法人注销登记。
对依法应当注销的宗教活动场所，所在地宗教团体未申请办理注销登记的，县级人民政府宗教事务部门可以在征求所在地宗教团体、乡（镇）人民政府、街道办事处的意见后，按照前款规定办理注销登记。
数量下限 · 「不少于十日」
-/
def check_ac423f2b220e_22 := floorMet 10
theorem rule_ac423f2b220e_22 (actual : Nat) : check_ac423f2b220e_22 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_ac423f2b220e_22 9, check_ac423f2b220e_22 10, check_ac423f2b220e_22 11) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文
第十九条　在地方各级人民代表大会会议期间和闭会期间，代表有权向本级人民代表大会及其常务委员会，乡、民族乡、镇的人民代表大会及其主席团书面提出对各方面工作的建议、批评和意见。代表提出建议、批评和意见，应当一事一议，内容明确具体，注重反映实际情况和问题。
县级以上的地方各级人民代表大会常务委员会代表工作机构，乡、民族乡、镇的人民代表大会主席团应当及时将代表的建议、批评和意见交有关机关、组织研究办理。承办单位应当加强组织领导，认真办理，提高工作质效，并在交办之日起三个月内办理完毕并答复代表。对于涉及面广、处理难度大、需要延长办理期限的，应当向交办机关说明情况并书面告知代表，延长期限不得超过三个月。
代表对承办单位办理工作评价为不满意的，应当说明具体情况和理由，由本级人民代表大会常务委员会代表工作机构，乡、民族乡、镇的人民代表大会主席团交承办单位重新办理。承办单位应当在一个月内重新办理完毕并答复代表。
数量上限 · 「不得超过三个月」
-/
def check_79188b42c64e_19 := ceilingMet 3
theorem rule_79188b42c64e_19 (actual : Nat) : check_79188b42c64e_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_79188b42c64e_19 2, check_79188b42c64e_19 3, check_79188b42c64e_19 4) = (true, true, false) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第二十九条　公路、水上、航空、铁路的货运和邮政、快递等物流营运单位应当实行安全查验制度，履行下列职责：
（一）配备安全检查员、符合国家标准或者行业标准的安全检查设备；
（二）在业务操作场所建立视频图像监控和存储系统，对运输、寄递物品进行安全检查或者开封验视，收寄区域视频保存期限不少于九十日；
（三）对禁止运输、寄递，存在重大安全隐患，或者客户拒绝安全查验的物品，不得运输、寄递。
数量下限 · 「不少于九十日」
-/
def check_9a3a72d2880f_29 := floorMet 90
theorem rule_9a3a72d2880f_29 (actual : Nat) : check_9a3a72d2880f_29 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_9a3a72d2880f_29 89, check_9a3a72d2880f_29 90, check_9a3a72d2880f_29 91) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第三十四条　寄递物流、旅馆以及其他提供住宿服务、共享汽车、网络预约出租车、二手机动车交易的身份查验、交易记录等相关信息的保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_9a3a72d2880f_34 := floorMet 1
theorem rule_9a3a72d2880f_34 (actual : Nat) : check_9a3a72d2880f_34 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9a3a72d2880f_34 0, check_9a3a72d2880f_34 1, check_9a3a72d2880f_34 2) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第三十五条　散装汽油、瓶装燃气销售等业务经营者、服务提供者应当如实登记购买人的单位、身份信息、通信方式和购买数量以及用途等信息，录入相关信息管理系统。对身份不明或者拒绝查验身份的，不得销售。
成品油销售、瓶装燃气灌装站应当确定散装汽油加油、瓶装燃气灌装的设备和区域，对加油、灌装作业过程全程监督。散装汽油加油区域、瓶装燃气灌装区域以及其他重点部位实行二十四小时视频监控，纳入重点目标管理的单位采集视频图像信息的保存期限不得少于九十日，其他单位不得少于三十日。
数量下限 · 「不得少于九十日」
-/
def check_9a3a72d2880f_35 := floorMet 90
theorem rule_9a3a72d2880f_35 (actual : Nat) : check_9a3a72d2880f_35 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_9a3a72d2880f_35 89, check_9a3a72d2880f_35 90, check_9a3a72d2880f_35 91) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文
第五十四条　常务委员会依照前条第三款规定对撤职案进行调查期间，被提出撤职的人员是否暂停执行职务，由常务委员会决定。
对撤职案进行调查的期限不得超过六十日。有关调查的具体事项由主任会议决定。
数量上限 · 「不得超过六十日」
-/
def check_0b08bedcdc43_54 := ceilingMet 60
theorem rule_0b08bedcdc43_54 (actual : Nat) : check_0b08bedcdc43_54 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_0b08bedcdc43_54 59, check_0b08bedcdc43_54 60, check_0b08bedcdc43_54 61) = (true, true, false) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文
第五十五条　撤职案应当采用书面形式，写明撤职的对象和理由，并提供有关材料。
撤职案提交表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0b08bedcdc43_55 := moreThanHalf
theorem rule_0b08bedcdc43_55 (total yes : Nat) :
    check_0b08bedcdc43_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0b08bedcdc43_55 6 3, check_0b08bedcdc43_55 6 4, check_0b08bedcdc43_55 5 3, check_0b08bedcdc43_55 5 6, check_0b08bedcdc43_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第二十八条　建设项目选址意见书实行分级审批：
(一)需经国务院有关部门审批与核准的建设项目以及省域城镇体系规划确定的重点监管区域内的建设项目，由省人民政府城乡规划主管部门核发建设项目选址意见书；
(二)省级以下地方人民政府有关部门审批、核准的建设项目，由项目所在地城市、县人民政府城乡规划主管部门核发建设项目选址意见书；
(三)跨行政区域的建设项目由共同的上一级人民政府城乡规划主管部门核发建设项目选址意见书。
规划区与风景名胜区重合区域内的建设项目的选址方案，应当按规定程序报经风景名胜区主管部门核准后，由所在地城市、县人民政府城乡规划主管部门核发建设项目选址意见书。
城乡规划主管部门在核发涉及群众切身利益的重大建设项目选址意见书前，应当通过当地政府网站、主要报刊或者其他形式征求公众意见，时间不少于七日。公众意见应当作为核发选址意见书的重要依据。
数量下限 · 「不少于七日」
-/
def check_8bb9819fece5_28 := floorMet 7
theorem rule_8bb9819fece5_28 (actual : Nat) : check_8bb9819fece5_28 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_8bb9819fece5_28 6, check_8bb9819fece5_28 7, check_8bb9819fece5_28 8) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第四十一条　依法需要办理建设项目选址意见书的，建设单位应当在取得建设项目选址意见书之日起一年内依法办理建设项目审批、核准手续。
建设单位或者个人应当在取得建设用地规划许可证之日起一年内依法办理用地批准手续，在取得建设工程规划许可证、乡村建设规划许可证之日起一年内依法办理施工许可证。
确需延期的，建设单位或者个人可以在本条第一款、第二款规定期限届满前三十日内，向原审批机关申请延期一次，延长期限不得超过一年。建设单位或者个人未在规定的期限内办理相关手续，又未申请延期的，原建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证自动失效。
数量上限 · 「不得超过一年」
-/
def check_8bb9819fece5_41 := ceilingMet 1
theorem rule_8bb9819fece5_41 (actual : Nat) : check_8bb9819fece5_41 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8bb9819fece5_41 0, check_8bb9819fece5_41 1, check_8bb9819fece5_41 2) = (true, true, false) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第五十三条　修改经依法审定的修建性详细规划、建设工程设计方案的总平面图，采取听证会形式听取意见的，城乡规划主管部门应当将原修建性详细规划、建设工程设计方案的总平面图及其修改方案、申请听证的期限，在规划地段、区域内的公共场所、当地政府网站、主要报刊或者其他渠道以公告形式告知利害关系人，公告时间不得少于七日。利害关系人申请听证的，城乡规划主管部门应当举行听证。
城乡规划主管部门应当将修改后的修建性详细规划、建设工程设计方案的总平面图，在规划地段、区域内的公共场所、当地政府网站、主要报刊或者其他渠道公告。
数量下限 · 「不得少于七日」
-/
def check_8bb9819fece5_53 := floorMet 7
theorem rule_8bb9819fece5_53 (actual : Nat) : check_8bb9819fece5_53 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_8bb9819fece5_53 6, check_8bb9819fece5_53 7, check_8bb9819fece5_53 8) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第六十四条　测绘单位违反本办法第四十八条规定的，由县级以上地方人民政府城乡规划主管部门责令限期改正，处合同约定的测绘费用一倍以上二倍以下的罚款；情节严重的，可以依法由颁发资质证书的机关责令停业整顿、降低资质等级或者吊销资质证书；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_8bb9819fece5_64 := scaledBand 1 2
theorem rule_8bb9819fece5_64 (base paid : Nat) :
    check_8bb9819fece5_64 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_8bb9819fece5_64 101 100, check_8bb9819fece5_64 101 101, check_8bb9819fece5_64 101 202, check_8bb9819fece5_64 101 203, check_8bb9819fece5_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第六十八条　对无法确定所有人、管理人的违法建设工程，城乡规划主管部门应当通过主要媒体或者在该违法建设工程所在地发布公告，督促其所有人、管理人依法接受处理。公告期限不得少于三十日。公告期届满，仍无法确定所有人、管理人或者所有人、管理人拒不接受处理的，报经建设工程所在地县级以上地方人民政府批准后拆除。
数量下限 · 「不得少于三十日」
-/
def check_8bb9819fece5_68 := floorMet 30
theorem rule_8bb9819fece5_68 (actual : Nat) : check_8bb9819fece5_68 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8bb9819fece5_68 29, check_8bb9819fece5_68 30, check_8bb9819fece5_68 31) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文
第二十二条　基层工会的非专职委员从事工会工作，工资、职称评聘等待遇不受影响，占用的工作时间每月不得超过三个工作日（三个工作日可以按年度累计计算）。
基层工会的工作人员依法履行劳动法律监督、劳动人事争议调解、集体协商、劳动保护监督等职责，工作时间不受三个工作日的限制。
数量上限 · 「不得超过三个工作日」
-/
def check_e6a3cf3b0c02_22 := ceilingMet 3
theorem rule_e6a3cf3b0c02_22 (actual : Nat) : check_e6a3cf3b0c02_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e6a3cf3b0c02_22 2, check_e6a3cf3b0c02_22 3, check_e6a3cf3b0c02_22 4) = (true, true, false) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第十三条　村民委员会成员受村民监督。本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以要求罢免村民委员会成员。罢免村民委员会成员须有登记参加选举的村民过半数投票，并须经投票的村民过半数通过。
比例下限 · 「五分之一以上」
-/
def check_e013f4ca8f2e_13 := fractionMin 1 5
theorem rule_e013f4ca8f2e_13 (total part : Nat) :
    check_e013f4ca8f2e_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_e013f4ca8f2e_13 5 0, check_e013f4ca8f2e_13 5 1, check_e013f4ca8f2e_13 5 2, check_e013f4ca8f2e_13 0 0, check_e013f4ca8f2e_13 5 6) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第十六条　村民会议由本村十八周岁以上的村民组成。
召开村民会议，应当有本村十八周岁以上村民的过半数参加，或者有本村三分之二以上的户的代表参加，所作决定应当经到会人员的过半数通过。
村民会议由村民委员会召集，每年至少举行一次，人口较多或者居住分散的村可以分片召开。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前十日通知村民，并告知村民会议讨论的事项；但遇紧急情况的，应当及时召开。
提前量 · 「提前十日」
-/
def check_e013f4ca8f2e_16 := leadDifference 10
theorem rule_e013f4ca8f2e_16 (actual : Nat) : check_e013f4ca8f2e_16 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_e013f4ca8f2e_16 9, check_e013f4ca8f2e_16 10, check_e013f4ca8f2e_16 11) = (-1, 0, 1) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第十九条　本村民小组五分之一以上有选举权的村民认为村民代表不称职的，可以提出更换要求。更换村民代表的村民小组会议由村民小组长或者村民委员会召集，本小组有选举权的村民三分之二以上或者三分之二以上的户的代表参加，并须经到会人员的过半数同意始得更换。
村民代表无故连续三次不参加村民代表会议、丧失行为能力或者被判处刑罚的，由村民代表会议确认后公告，其本届村民代表的资格自行终止。
补选村民代表，按原产生方式进行。其他任何组织、个人不得指定、委派或者更换村民代表。
过半数 · 「过半数」
-/
def check_e013f4ca8f2e_19 := moreThanHalf
theorem rule_e013f4ca8f2e_19 (total yes : Nat) :
    check_e013f4ca8f2e_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e013f4ca8f2e_19 6 3, check_e013f4ca8f2e_19 6 4, check_e013f4ca8f2e_19 5 3, check_e013f4ca8f2e_19 5 6, check_e013f4ca8f2e_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第二十条　村民代表会议由村民委员会召集，至少每季度举行一次，特殊情况或者有五分之一以上村民代表提议，应当召集村民代表会议。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_e013f4ca8f2e_20 := moreThanHalf
theorem rule_e013f4ca8f2e_20 (total yes : Nat) :
    check_e013f4ca8f2e_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e013f4ca8f2e_20 6 3, check_e013f4ca8f2e_20 6 4, check_e013f4ca8f2e_20 5 3, check_e013f4ca8f2e_20 5 6, check_e013f4ca8f2e_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第二十二条　村民委员会可以根据村民居住状况、集体土地所有权关系等分设若干村民小组。村民小组设组长一人，根据工作需要，也可以设副组长一至二人。村民小组长由村民小组会议推选或者直接选举产生，任期与村民委员会的任期相同，可以连选连任。本村民小组五分之一以上有选举权的村民对小组长工作不满意的，可以提出更换要求。更换小组长的村民小组会议由村民委员会召集，本小组有选举权的村民三分之二以上或者三分之二以上的户的代表参加，并须经到会人员的过半数同意始得更换。补选村民小组长，按原产生方式进行。
村民小组长的主要职责：
（一）组织本小组村民开展各种生产、生活服务，管理本小组财务；
（二）传达村民委员会作出的有关规定，组织完成村民委员会下达的各项工作任务；
（三）听取并反映本小组村民的意见、建议；
（四）召集村民小组会议讨论决定本小组的有关事项。
过半数 · 「过半数」
-/
def check_e013f4ca8f2e_22 := moreThanHalf
theorem rule_e013f4ca8f2e_22 (total yes : Nat) :
    check_e013f4ca8f2e_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e013f4ca8f2e_22 6 3, check_e013f4ca8f2e_22 6 4, check_e013f4ca8f2e_22 5 3, check_e013f4ca8f2e_22 5 6, check_e013f4ca8f2e_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第二十三条　村民小组会议由村民小组长召集，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_e013f4ca8f2e_23 := moreThanHalf
theorem rule_e013f4ca8f2e_23 (total yes : Nat) :
    check_e013f4ca8f2e_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e013f4ca8f2e_23 6 3, check_e013f4ca8f2e_23 6 4, check_e013f4ca8f2e_23 5 3, check_e013f4ca8f2e_23 5 6, check_e013f4ca8f2e_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第二十五条　村民委员会依法实行村务公开制度。对《中华人民共和国村民委员会组织法》第三十五条规定的事项和村民会议或者村民代表会议决定公开的其他事项，村民委员会应当及时公布，接受村民监督。一般事项至少每季度公布一次；财务往来较多的，财务收支情况应当每月公布一次；涉及村民利益的重大事项应当随时公布。公布的时间不得少于十五日。
村民委员会应当结合实际需要，在便于村民观看的地点设置固定的村务公开栏，可以采用互联网等现代信息技术进行村务公开。村务公开应当依法、及时、全面、真实，并接受村民的查询和村务监督委员会的监督、检查。
村民委员会和村务监督委员会应当依法建立村务档案，并建立档案查阅利用制度，为本村村民提供查阅服务。
数量下限 · 「不得少于十五日」
-/
def check_e013f4ca8f2e_25 := floorMet 15
theorem rule_e013f4ca8f2e_25 (actual : Nat) : check_e013f4ca8f2e_25 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e013f4ca8f2e_25 14, check_e013f4ca8f2e_25 15, check_e013f4ca8f2e_25 16) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第二十九条　村民会议应当设立由三至五人组成的村务监督委员会，成员由村民选举委员会召开村民会议或者村民代表会议在村民中推选或者直接选举产生，其中应有具备财会、管理知识的人员。村务监督委员会主任由该委员会成员推选产生。村民委员会成员及其近亲属、村财会人员不得担任村务监督委员会成员。村务监督委员会的任期与村民委员会的任期相同，其成员可以连选连任。
村务监督委员会向村民会议和村民代表会议负责，其成员可以列席村民委员会会议和村民代表会议，参加各项协商活动。
本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以提出更换村务监督委员会成员的要求。更换村务监督委员会成员，由本村有选举权的村民过半数或者三分之二以上的户的代表或者三分之二以上的村民代表会议组成人员参加，并须经到会人员的过半数同意始得更换。更换和补选村务监督委员会成员由村民委员会主持，按原产生方式进行。
比例下限 · 「五分之一以上」
-/
def check_e013f4ca8f2e_29 := fractionMin 1 5
theorem rule_e013f4ca8f2e_29 (total part : Nat) :
    check_e013f4ca8f2e_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_e013f4ca8f2e_29 5 0, check_e013f4ca8f2e_29 5 1, check_e013f4ca8f2e_29 5 2, check_e013f4ca8f2e_29 0 0, check_e013f4ca8f2e_29 5 6) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第三十条　村务监督委员会的主要职责：
（一）督促村民委员会建立、健全村民自治和村民委员会成员管理的各项制度；
（二）检查、督促村民委员会落实村民会议或者村民代表会议决定的事项；
（三）参与制定本村集体的财务计划和各项财务管理制度；
（四）检查、审核财务账目以及相关的经济活动事项；
（五）监督村集体负责人和财会人员执行财务制度、遵守财经纪律的情况；
（六）检查、监督村民委员会村务公开的内容、时间、形式和程序；
（七）反映村民的合理意见、建议，督促村民委员会及时办理。
村务监督委员会决定问题，采取少数服从多数的原则，每年至少两次向村民会议或者村民代表会议报告工作。
数量下限 · 「至少两次」
-/
def check_e013f4ca8f2e_30 := floorMet 2
theorem rule_e013f4ca8f2e_30 (actual : Nat) : check_e013f4ca8f2e_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e013f4ca8f2e_30 1, check_e013f4ca8f2e_30 2, check_e013f4ca8f2e_30 3) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文
第八条　残疾人事业经费列入同级财政预算，并随着国民经济发展和财政收入增长逐步增加，建立稳定的支持残疾人事业的经费保障机制。
福利彩票公益金应当按照当年本级留成，安排不低于百分之十的比例用于发展残疾人事业。体育彩票公益金应当按照当年本级留成，安排适当比例专项用于发展残疾人体育事业。
比例下限 · 「不低于百分之十」
-/
def check_1b7ae0a399a8_8 := fractionMin 10 100
theorem rule_1b7ae0a399a8_8 (total part : Nat) :
    check_1b7ae0a399a8_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_1b7ae0a399a8_8 100 9, check_1b7ae0a399a8_8 100 10, check_1b7ae0a399a8_8 100 11, check_1b7ae0a399a8_8 0 0, check_1b7ae0a399a8_8 100 101) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文
第六十二条　经营者违反本条例第三十八条规定的，由有关行政部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上十倍以下的罚款，没有违法所得的，处以五十万元以下的罚款；情节严重的，责令停业整顿，依照《中华人民共和国消费者权益保护法实施条例》的规定吊销营业执照。
倍数罚款 · 「一倍以上十倍以下的罚款」
-/
def check_daa5c4dc28a9_62 := scaledBand 1 10
theorem rule_daa5c4dc28a9_62 (base paid : Nat) :
    check_daa5c4dc28a9_62 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_daa5c4dc28a9_62 101 100, check_daa5c4dc28a9_62 101 101, check_daa5c4dc28a9_62 101 1010, check_daa5c4dc28a9_62 101 1011, check_daa5c4dc28a9_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文
第六十三条　经营者违反本办法规定，侵害消费者权益，其他有关法律、法规对处罚机关和处罚方式有规定的，从其规定。法律、法规未作规定的，由市场监督管理部门或者其他有关行政管理部门责令改正，并根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得难以计算的，处以一万元以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_daa5c4dc28a9_63 := scaledBand 1 5
theorem rule_daa5c4dc28a9_63 (base paid : Nat) :
    check_daa5c4dc28a9_63 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_daa5c4dc28a9_63 101 100, check_daa5c4dc28a9_63 101 101, check_daa5c4dc28a9_63 101 505, check_daa5c4dc28a9_63 101 506, check_daa5c4dc28a9_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文
第五十条　违反本办法第二十八条第一款规定，未按照规定配备职务船员和经过专业技术训练的其他船员，或者未保证渔业船舶符合适航和安全要求的，对渔业船舶所有者或者经营者责令限期改正，处五万元以下的罚款；逾期未改正的，责令渔船停航整顿，处五万元至十万元的罚款。
违反本办法第二十八条第二款规定，未组织实施交通、生产各项安全作业制度和规程，或者不服从县级以上地方人民政府及其指挥机构、渔业行政主管部门安全指挥的，对船长处五千元至二万元的罚款；情节严重的，可以依法暂扣或者吊销渔业船舶船长的职务船员证书；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_8324ad2d5752_50 := ceilingMet 5000000
theorem rule_8324ad2d5752_50 (actual : Nat) : check_8324ad2d5752_50 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_8324ad2d5752_50 4999999, check_8324ad2d5752_50 5000000, check_8324ad2d5752_50 5000001) = (true, true, false) := by decide

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文
第五十一条　违反本办法第二十九条第三款规定，渔业船舶未按照规定安装安全救助终端设备，擅自拆卸、故意损坏、故意屏蔽安全救助终端设备，或者其他未按照规定使用安全救助终端设备的，责令限期改正，处五万元以下的罚款；逾期未改正的，责令渔船停航整顿，处五万元至二十万元的罚款；造成水上安全生产事故的，依法追究渔业船舶所有者或者经营者、船长等相关人员的责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_8324ad2d5752_51 := ceilingMet 5000000
theorem rule_8324ad2d5752_51 (actual : Nat) : check_8324ad2d5752_51 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_8324ad2d5752_51 4999999, check_8324ad2d5752_51 5000000, check_8324ad2d5752_51 5000001) = (true, true, false) := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文
第六条　地质勘探报告书必须包含以下有关安全生产的内容：
（一）较大断层、破碎带、滑坡、泥石流的性质和规模；
（二）含水层（包括溶洞）和隔水层的岩性、层厚、产状，各含水层之间，地表水与地下水之间的水力联系，地下水的潜水位、水质、水量和流向，地面水流系统和有关水利工程的疏水能力以及当地历年降水量和最高洪水位；
（三）小窑、老窿的分布范围、开采深度和积水情况；
（四）瓦斯、二氧化碳赋存情况、矿物自然发火倾向和煤尘爆炸性；
（五）对人体有害的矿物组份、含量和变化规律，勘探区至少一年的天然放射性本底数据；
（六）地温异常和热水矿区的岩石热导率、地温梯度、热水来源、水温、水压和水量，并圈定热害区范围；
（七）工业、生活用水的水源和水质；
（八）钻孔封孔资料。
数量下限 · 「至少一年」
-/
def check_536d3066d874_6 := floorMet 1
theorem rule_536d3066d874_6 (actual : Nat) : check_536d3066d874_6 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_536d3066d874_6 0, check_536d3066d874_6 1, check_536d3066d874_6 2) = (false, true, true) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文
第五十二条　机动车与非机动车驾驶人、行人之间发生交通事故造成人身伤亡、财产损失的，由保险公司在机动车交通事故责任强制保险限额范围内予以赔偿。机动车所有人或者管理人未参加机动车交通事故责任强制保险的，由机动车所有人或者管理人承担相当于机动车交通事故责任强制保险责任限额部分的赔偿责任。对于超过限额的部分，由机动车一方承担赔偿责任；但有证据证明非机动车驾驶人、行人违反道路交通安全法律、法规，机动车驾驶人已经采取必要处置措施的，机动车一方按照以下规定承担赔偿责任:
（一）非机动车驾驶人、行人负事故全部责任的，机动车一方承担不超过百分之十的赔偿责任；
（二）非机动车驾驶人、行人负事故主要责任的，机动车一方承担百分之四十的赔偿责任；
（三）非机动车驾驶人、行人负事故同等责任的，机动车一方承担百分之六十的赔偿责任；
（四）非机动车驾驶人、行人负事故次要责任的，机动车一方承担百分之八十的赔偿责任；
（五）机动车停放、临时停车没有违反道路交通安全法律、法规规定，与非机动车驾驶人、行人发生道路交通事故的，机动车一方不承担赔偿责任。
国家法律、法规另有规定的，从其规定。
比例上限 · 「不超过百分之十」
-/
def check_cfc84faa2a5f_52 := fractionMax 10 100
theorem rule_cfc84faa2a5f_52 (total part : Nat) :
    check_cfc84faa2a5f_52 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_cfc84faa2a5f_52 100 9, check_cfc84faa2a5f_52 100 10, check_cfc84faa2a5f_52 100 11, check_cfc84faa2a5f_52 0 0, check_cfc84faa2a5f_52 100 101) =
    (true, true, false, false, false) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文
第六十五条　机动车驾驶人有下列行为之一的，处以警告，警告后不改正的，处以二十元罚款:
（一）驾驶机动车上道路行驶未随车携带机动车行驶证、机动车驾驶证的；
（二）驾驶机动车上道路行驶未放置机动车检验合格标志、保险标志的；
（三）驾驶机动车上道路行驶不按规定安装机动车号牌或者不按规定放置临时号牌的；
（四）机动车驾驶证丢失、损毁期间驾驶机动车上道路行驶的；
（五）在机动车驾驶室的前后窗范围内悬挂、放置妨碍驾驶人视线的物品的；
（六）在车门、车厢没有关好时行车的；
（七）机动车未按规定鸣喇叭示意的；
（八）机动车在禁止鸣喇叭的区域或者路段鸣喇叭的；
（九）机动车在道路上违反规定临时停车的；
（十）非汽车类机动车在道路上违反规定停放的；
（十一）驾驶轻便摩托车载人的；
（十二）驾驶摩托车时在车把上悬挂物品的；
（十三）摩托车后座乘坐未满十二周岁的未成年人的。
未满周岁 · 「未满十二周岁」
-/
def check_cfc84faa2a5f_65 := younger 12
theorem rule_cfc84faa2a5f_65 (actual : Nat) : check_cfc84faa2a5f_65 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_cfc84faa2a5f_65 11, check_cfc84faa2a5f_65 12, check_cfc84faa2a5f_65 13) = (true, false, false) := by decide

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文
第十七条　游行、示威队伍在道路上行进时，横排宽度不得超过四米。在划有大型车、小型车道的道路上，须在大型车道上行进；在划有机动车与非机动车道的道路上，须在沿行进方向中心线右侧的机动车道上行进；在没有划分中心线的道路上，只能沿行进方向右侧占用车行道的一半。
数量上限 · 「不得超过四米」
-/
def check_1f0192212018_17 := ceilingMet 4
theorem rule_1f0192212018_17 (actual : Nat) : check_1f0192212018_17 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_1f0192212018_17 3, check_1f0192212018_17 4, check_1f0192212018_17 5) = (true, true, false) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第十一条　年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
居民的年龄计算以选举日为截止日期，出生日期以居民身份证为准，无居民身份证的，以户籍登记为准。
年满周岁 · 「年满十八周岁」
-/
def check_0e1c11fbaba7_11 := floorMet 18
theorem rule_0e1c11fbaba7_11 (actual : Nat) : check_0e1c11fbaba7_11 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_0e1c11fbaba7_11 17, check_0e1c11fbaba7_11 18, check_0e1c11fbaba7_11 19) = (false, true, true) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第二十五条　选民应当在选举投票日当日的规定时间内凭本人参选证领取选票。
选民因故不能参加现场投票的，应当自选民名单公布之日至选举日前五日内，书面委托本社区其他选民代为投票，同时告知居民选举委员会。居民选举委员会经核查确认委托有效后，应当在选举日二日前公布委托人和受委托人名单，并发放委托投票证。受委托人凭委托投票证领取选票并代写、代投选票。采取居民代表选举方式的，不实行委托投票。
每一选民接受委托投票不得超过三人，且不得违背委托人意愿，不得将受托事项再委托他人。选民的委托投票申请在委托投票名单公布后不得变更。候选人不得接受委托投票。
因文盲或者手、眼残疾不能填写选票的选民，可以委托除正式候选人以外的本社区其他选民或者居民选举委员会指定的代写人员在规定的场所代写。代写人不得违背委托人的意愿。
数量上限 · 「不得超过三人」
-/
def check_0e1c11fbaba7_25 := ceilingMet 3
theorem rule_0e1c11fbaba7_25 (actual : Nat) : check_0e1c11fbaba7_25 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_0e1c11fbaba7_25 2, check_0e1c11fbaba7_25 3, check_0e1c11fbaba7_25 4) = (true, true, false) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第三十二条　居民委员会成员受居民监督。居民会议、居民代表会议有权罢免居民委员会成员。
本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表联名，可以提出罢免居民委员会成员的要求，并说明要求罢免的理由。被提出罢免的居民委员会成员有权提出申辩意见。罢免要求在提交居民委员会的同时，报街道办事处和区（市、县）基层群众自治指导监督部门备案。
居民委员会在接到罢免要求的一个月内，应当按照产生时的选举方式组织投票表决，街道办事处和区（市、县）基层群众自治指导监督部门应当予以指导。有选民或者户的代表过半数，或者超过三分之二的居民代表参加投票，并经投票人员过半数通过，罢免有效。罢免未获通过的，一年内以同样理由对同一对象再次提出罢免要求的，不予采纳。表决结果应当报街道办事处和区（市、县）基层群众自治指导监督部门备案。罢免居民委员会成员不得实行委托投票。
罢免会议由居民委员会召集和主持。居民委员会不按本条规定期限召集罢免会议的，由街道办事处在一个月内召集和主持。罢免会议未召开之前，被罢免者提出书面辞职报告，并被居民会议或者居民代表会议接受的，罢免程序终止。
比例下限 · 「十分之一以上」
-/
def check_0e1c11fbaba7_32 := fractionMin 1 10
theorem rule_0e1c11fbaba7_32 (total part : Nat) :
    check_0e1c11fbaba7_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_0e1c11fbaba7_32 10 0, check_0e1c11fbaba7_32 10 1, check_0e1c11fbaba7_32 10 2, check_0e1c11fbaba7_32 0 0, check_0e1c11fbaba7_32 10 11) =
    (false, true, true, false, false) := by decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文
第二十六条　退役士兵符合下列条件之一的，由县（市、区）人民政府安排工作：
（一）士官服现役满十二年的；
（二）服现役期间平时荣获二等功以上奖励或者战时荣获三等功以上奖励的；
（三）因战致残被评定为五级至八级残疾等级的；
（四）是烈士子女的。
符合安排工作条件的退役士兵待安排工作期限为六个月，确有困难的，可以适当延长，但最长不超过一年。待安排工作期间由安置地县（市、区）人民政府按照不低于当地居民最低生活保障水平的标准，按月发给生活补助费。
数量上限 · 「不超过一年」
-/
def check_39a786f2b6fd_26 := ceilingMet 1
theorem rule_39a786f2b6fd_26 (actual : Nat) : check_39a786f2b6fd_26 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_39a786f2b6fd_26 0, check_39a786f2b6fd_26 1, check_39a786f2b6fd_26 2) = (true, true, false) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第三十一条　依法必须进行招标的项目，招标文件或者资格审查文件出售时间不得少于五日，出售价格依据物价部门核定的印刷成本确定。
数量下限 · 「不得少于五日」
-/
def check_e6718b0a6d5c_31 := floorMet 5
theorem rule_e6718b0a6d5c_31 (actual : Nat) : check_e6718b0a6d5c_31 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e6718b0a6d5c_31 4, check_e6718b0a6d5c_31 5, check_e6718b0a6d5c_31 6) = (false, true, true) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第四十四条　评标委员会评标工作规则：
（一）按照招标文件规定的评标程序、标准和方法对投标文件进行评审和比较；
（二）对投标文件中含义不明确的内容，要求投标人作出澄清或者说明。澄清或者说明必须符合原投标文件的范围，并不得改变其实质性内容；
（三）对报价明显低于其他投标人或者明显低于标底的，应当要求投标人具体说明并提供相关证明材料。投标人不能合理说明或者不能提供相关证明材料的，作废标处理；
（四）对符合招标文件实质性要求，但在个别地方存在遗漏或者技术信息和数据不全等细微偏差的投标文件，应当要求该投标人在评标结束前予以补正；
（五）推荐一至三个中标候选人，并标明排列顺序，或者根据招标人授权直接确定中标候选人；
（六）对评标过程中需要以表决方式决定的事项，实行一人一票，并经评标委员会成员过半数通过。
评标委员会表决通过的评标事项被确认为违法或者违反招标文件规定的，评标委员会成员应当承担责任，但在表决中持反对意见并记载于会议记录的，可以免除责任。
过半数 · 「过半数」
-/
def check_e6718b0a6d5c_44 := moreThanHalf
theorem rule_e6718b0a6d5c_44 (total yes : Nat) :
    check_e6718b0a6d5c_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e6718b0a6d5c_44 6 3, check_e6718b0a6d5c_44 6 4, check_e6718b0a6d5c_44 5 3, check_e6718b0a6d5c_44 5 6, check_e6718b0a6d5c_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第七十三条　投诉人故意捏造事实、伪造证明材料的，属于虚假、恶意投诉，由有关行政监督部门驳回投诉，并给予警告；情节严重的，可以并处一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一万元以下罚款」
-/
def check_e6718b0a6d5c_73 := ceilingMet 1000000
theorem rule_e6718b0a6d5c_73 (actual : Nat) : check_e6718b0a6d5c_73 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_e6718b0a6d5c_73 999999, check_e6718b0a6d5c_73 1000000, check_e6718b0a6d5c_73 1000001) = (true, true, false) := by decide

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文
第九条　无线电台使用的无线电频率依法需要取得无线电频率使用许可的，其无线电台执照的有效期不得超过无线电频率使用许可证规定的期限；依法不需要取得无线电频率使用许可的，无线电台执照的有效期不超过5年，期满后需继续使用的，必须在期限届满30个工作日前按照本条例第七条规定提出延续申请。
数量上限 · 「不超过5年」
-/
def check_e46d7b36361b_9 := ceilingMet 5
theorem rule_e46d7b36361b_9 (actual : Nat) : check_e46d7b36361b_9 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_e46d7b36361b_9 4, check_e46d7b36361b_9 5, check_e46d7b36361b_9 6) = (true, true, false) := by decide

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文
第十六条　频率的有效使用期限最长为10年；使用期满仍需继续使用的，应当在期限届满30个工作日前，向原许可机构办理续用手续。逾期未申请的，使用期满后其频率由原许可机构收回。
数量上限 · 「最长为10年」
-/
def check_e46d7b36361b_16 := ceilingMet 10
theorem rule_e46d7b36361b_16 (actual : Nat) : check_e46d7b36361b_16 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_e46d7b36361b_16 9, check_e46d7b36361b_16 10, check_e46d7b36361b_16 11) = (true, true, false) := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文
第五十一条　人力资源和社会保障、教育部门以及乡（镇）人民政府、街道办事处应当为已经完成义务教育、但未能继续就学且年满十六周岁的未成年人，提供职业培训的信息，并为其参加培训提供帮助。
年满周岁 · 「年满十六周岁」
-/
def check_db4030f7699c_51 := floorMet 16
theorem rule_db4030f7699c_51 (actual : Nat) : check_db4030f7699c_51 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_db4030f7699c_51 15, check_db4030f7699c_51 16, check_db4030f7699c_51 17) = (false, true, true) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第十一条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
计算年龄的时间，以选举日为准。村民出生日期以居民身份证为准；无居民身份证的，以户籍登记为准。
年满周岁 · 「年满十八周岁」
-/
def check_ef70b5ebcc81_11 := floorMet 18
theorem rule_ef70b5ebcc81_11 (actual : Nat) : check_ef70b5ebcc81_11 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_ef70b5ebcc81_11 17, check_ef70b5ebcc81_11 18, check_ef70b5ebcc81_11 19) = (false, true, true) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第十四条　选民登记日应当确定在选举日的二十五日前。选民登记工作应当在五日内完成。
登记参加选举的村民选举期间外出的，村民选举委员会应当及时通知其回村参加选举。登记参加选举的村民不能回村参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票，但每一村民接受委托投票不得超过三人。候选人不得接受委托投票。委托人或者受委托人应当自登记参加选举的村民名单公布之日至选举日前五日内到村民选举委员会办理委托手续，村民选举委员会应当进行审核并于选举日的二日前将委托人和受委托人名单予以公布。未经上述程序和超出时限的，委托无效。
受委托人不得违背、泄露委托人的意愿，不得将受托事项再委托他人。
登记参加选举的村民不能回村参加投票选举，又未委托他人代为投票的，不计算在本届登记参加选举的村民数内。
数量上限 · 「不得超过三人」
-/
def check_ef70b5ebcc81_14 := ceilingMet 3
theorem rule_ef70b5ebcc81_14 (actual : Nat) : check_ef70b5ebcc81_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_ef70b5ebcc81_14 2, check_ef70b5ebcc81_14 3, check_ef70b5ebcc81_14 4) = (true, true, false) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第二十九条　村民委员会成员受村民监督。村民会议有权罢免村民委员会成员。
本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以提出罢免村民委员会成员的要求。罢免要求应当提出罢免理由。被提出罢免的村民委员会成员有权提出申辩意见。罢免要求在提交村民委员会的同时，报乡、民族乡、镇的人民政府和县（市、区）基层群众自治指导监督部门备案。村民委员会在接到罢免要求的一个月内，应当召开有登记参加选举的村民参加的村民会议，进行投票表决；乡、民族乡、镇的人民政府和县（市、区）基层群众自治指导监督部门应当予以指导。应当有登记参加选举的村民过半数投票，并经投票的村民过半数通过；罢免未获通过的，一年内以同样理由对同一对象再次提出罢免要求的，不予采纳。表决结果应当报乡、民族乡、镇的人民政府和县（市、区）基层群众自治指导监督部门备案。罢免村民委员会成员不得实行委托投票。
村民委员会不按本条规定期限召集村民会议表决罢免要求的，由乡、民族乡、镇的人民政府在一个月内主持召集。
比例下限 · 「五分之一以上」
-/
def check_ef70b5ebcc81_29 := fractionMin 1 5
theorem rule_ef70b5ebcc81_29 (total part : Nat) :
    check_ef70b5ebcc81_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_ef70b5ebcc81_29 5 0, check_ef70b5ebcc81_29 5 1, check_ef70b5ebcc81_29 5 2, check_ef70b5ebcc81_29 0 0, check_ef70b5ebcc81_29 5 6) =
    (false, true, true, false, false) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第三十条　村民委员会成员出现缺额时，应当在二个月内由村民会议或者村民代表会议进行补选。
补选工作由村民选举委员会或者村民委员会主持。补选时，应当有登记参加选举的村民过半数或者三分之二以上的村民代表会议组成人员参加投票；候选人或者另选人获得参加投票的人员过半数的选票，始得当选。
经补选，仍出现缺额的，另行补选。
补选的村民委员会成员，其任职期限到本届村民委员会任期届满为止。
比例下限 · 「三分之二以上」
-/
def check_ef70b5ebcc81_30 := fractionMin 2 3
theorem rule_ef70b5ebcc81_30 (total part : Nat) :
    check_ef70b5ebcc81_30 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_ef70b5ebcc81_30 3 1, check_ef70b5ebcc81_30 3 2, check_ef70b5ebcc81_30 3 3, check_ef70b5ebcc81_30 0 0, check_ef70b5ebcc81_30 3 4) =
    (false, true, true, false, false) := by decide

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文
第三十六条　利用财政性资金设立的高等学校、科研机构等事业单位，应当建立职务科技成果赋权管理制度，在不损害国家安全、国家利益和重大社会公共利益的前提下，赋予科技成果完成人或者完成团队职务科技成果所有权或者长期使用权，并书面约定职务科技成果权属比例等事项。
鼓励高等学校、科研机构，与科技成果完成人或者完成团队，通过协议约定多种形式的职务科技成果转化方式，科技成果完成人或者完成团队可以从技术成果转化的净收入中取得不低于百分之七十的收入。
比例下限 · 「不低于百分之七十」
-/
def check_7598e0f34fdd_36 := fractionMin 70 100
theorem rule_7598e0f34fdd_36 (total part : Nat) :
    check_7598e0f34fdd_36 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_7598e0f34fdd_36 100 69, check_7598e0f34fdd_36 100 70, check_7598e0f34fdd_36 100 71, check_7598e0f34fdd_36 0 0, check_7598e0f34fdd_36 100 101) =
    (false, true, true, false, false) := by decide

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文
第十七条　水利工程的管理范围和保护范围，按照以下标准划定：
（一）水库库区：移民征地线以下为管理范围；无库区移民征地线的，库区淹没对象二年至一百年一遇设计洪水位线以下为管理范围；管理范围以外、坝址以上至第一道分水岭脊线之间为保护范围。
（二）大型水库：大坝两端以外不少于一百米（或者以山头、岗地脊线为界）、下游坝脚以外两百米至三百米内为管理范围；大坝两端管理范围外延二百米至三百米、下游坝脚管理范围外延三百米至五百米为保护范围。
（三）中型水库：大坝两端以外不少于一百米（或者以山头、岗地脊线为界）、下游坝脚以外一百五十米至二百米为管理范围；大坝两端管理范围外延一百米至二百米、下游坝脚管理范围外延二百米至三百米为保护范围。
（四）小型水库：大坝两端以外不少于五十米（或者以山头、岗地脊线为界）、下游坝脚以外五十米至一百米为管理范围；管理范围外延二十米至五十米为保护范围。
（五）水闸：大型水闸上下游河道各二百米至五百米、左右侧边墩翼墙以外各五十米至二百米为管理范围；中型水闸上下游河道各一百米至二百五十米、左右侧边墩翼墙外各二十五米至一百米为管理范围；管理范围外延二十米为保护范围。
（六）水电站：水电站及其配套设施建筑物以外二十米为管理范围；管理范围外延一百米为保护范围。
（七）堤防工程：管理范围为堤身和护堤地，一级堤防护堤地为迎水坡脚以外二十米至五十米、背水坡脚以外二十米至三十米，二、三级堤防护堤地为迎水坡脚以外二十米至五十米、背水坡脚以外十米至二十米，四、五级堤防护堤地为迎水坡脚以外十米至二十米、背水坡脚以外五米至十米（险工地段可以适当放宽）；管理范围外延五十米为保护范围。
（八）泵站：大型泵站上下游河道各二百米至五百米、左右侧边墩翼墙以外各五十米至二百米为管理范围；中型泵站上下游河道各一百米至二百五十米、左右侧边墩翼墙以外各二十五米至一百米为管理范围；管理范围外延二十米为保护范围。
数量下限 · 「不少于五十米」
-/
def check_9d12f80c5e90_17 := floorMet 50
theorem rule_9d12f80c5e90_17 (actual : Nat) : check_9d12f80c5e90_17 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_9d12f80c5e90_17 49, check_9d12f80c5e90_17 50, check_9d12f80c5e90_17 51) = (false, true, true) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文
第四十二条　违反本条例有关规定，有下列行为之一的，由县级以上地方人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，对个人并处每平方米二元以下罚款，对单位并处每平方米十元以下罚款:
（一）违反本条例第十六条第一款规定，在二十五度以上陡坡地和饮用水水源一级保护区的山坡地开垦种植农作物的；
（二）违反本条例第十七条第一款规定，进行全坡面开垦、顺坡开垦耕种等不合理开发生产活动的；
（三）违反本条例第十八条第二款规定，开垦、开发、占用和破坏植物保护带的。
违反本条例第十七条第二款规定，在水土流失重点治理区从事林业生产活动时进行皆伐和炼山整地的，由县级以上地方人民政府林业主管部门依法处罚。
罚款上限 · 「二元以下罚款」
-/
def check_2b2492101078_42 := ceilingMet 200
theorem rule_2b2492101078_42 (actual : Nat) : check_2b2492101078_42 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_2b2492101078_42 199, check_2b2492101078_42 200, check_2b2492101078_42 201) = (true, true, false) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文
第四十七条　违反本条例第三十五条规定，生产建设单位项目建设期间未按照规定开展水土保持监测工作的，由县级以上地方人民政府水行政主管部门责令限期改正，逾期未改正的，处批准水土保持监测费用额度一倍以下罚款；主体工程已完工未按照规定开展水土保持监测工作的，处批准水土保持监测费用额度一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_2b2492101078_47 := scaledBand 1 3
theorem rule_2b2492101078_47 (base paid : Nat) :
    check_2b2492101078_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2b2492101078_47 101 100, check_2b2492101078_47 101 101, check_2b2492101078_47 101 303, check_2b2492101078_47 101 304, check_2b2492101078_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文
第十一条　水政监察人员在执行公务时，不得少于两人，并应当佩戴行政执法标志，向当事人、有关人员出示行政执法证件。
水政监察人员不按前款规定执行公务的，有关单位和个人有权拒绝检查和处理。
数量下限 · 「不得少于两人」
-/
def check_5bae0adced72_11 := floorMet 2
theorem rule_5bae0adced72_11 (actual : Nat) : check_5bae0adced72_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5bae0adced72_11 1, check_5bae0adced72_11 2, check_5bae0adced72_11 3) = (false, true, true) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文
第三十三条　涉河建设项目占用、损坏水利工程设施的，建设单位应当修复、加固或者修建其他等效替代工程；对水利工程设施造成的其他损失或者增加的运行、养护、管理等成本，应当支付相应的补偿费。因工程建设确需迁建、扩建、改建、拆除原有水利工程设施的，建设单位应当承担所需费用和损失补偿。
涉河建设项目占用水域的，应当建设替代水域工程或者采取功能补救措施；无法建设替代水域工程或者采取功能补救措施的，应当支付相应的补偿费。
等效替代工程或者其他功能补救措施，应当不低于原功能、原规模、原标准，并与涉河建设项目同时设计、同时施工、同时投入使用。
涉河建设项目临时占用水利工程设施和水域的期限不得超过二年。临时占用期限届满，临时占用人应当及时恢复水利工程设施和水域原状。
涉河建设项目占用水利工程设施和水域的补偿标准，由省人民政府制定。
数量上限 · 「不得超过二年」
-/
def check_798fa7fb70fa_33 := ceilingMet 2
theorem rule_798fa7fb70fa_33 (actual : Nat) : check_798fa7fb70fa_33 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_798fa7fb70fa_33 1, check_798fa7fb70fa_33 2, check_798fa7fb70fa_33 3) = (true, true, false) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文
第三十七条　县级以上地方人民政府水行政主管部门应当根据河道采砂规划，会同国土资源和交通运输行政主管部门制定年度采砂计划，明确下年度河道采砂可采区、可采期、作业方式、作业工具以及采砂控制总量等事项，并于每年十二月上旬公告；禁采区、禁采期应当设立明显标志，并采用技术手段监测禁采区、可采区。
县级以上地方人民政府水行政主管部门对有两个以上申请人提出河道采砂申请的，应当通过招标等公平竞争的方式作出许可决定。河道采砂许可证有效期最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_798fa7fb70fa_37 := ceilingMet 1
theorem rule_798fa7fb70fa_37 (actual : Nat) : check_798fa7fb70fa_37 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_798fa7fb70fa_37 0, check_798fa7fb70fa_37 1, check_798fa7fb70fa_37 2) = (true, true, false) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第二十三条　车辆路面动态检测技术监控设备由告知设施、标志标线、道路交通安全违法行为视频取证设备、动态称重检测设备、车货外廓尺寸检测设备、交通流量调查设备、车牌识别记录设备、信息发布设备以及数据处理设备等组成。告知设施应当设置在公路醒目位置。
交通运输综合执法机构、公安机关交通管理部门利用前款设备依法实施监督管理。
投入使用车辆路面动态检测技术监控设备，设区的市、县级人民政府应当提前十五日向社会公告。公告内容包括设置地点、启用时间、配属卸载点名称、违法运输处罚机关和地址等。
提前量 · 「提前十五日」
-/
def check_a068e8f87dec_23 := leadDifference 15
theorem rule_a068e8f87dec_23 (actual : Nat) : check_a068e8f87dec_23 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_a068e8f87dec_23 14, check_a068e8f87dec_23 15, check_a068e8f87dec_23 16) = (-1, 0, 1) := by decide

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文
第二十四条　违反本条例第十三条第一款、第十四条第一款规定，有关单位或者个人未按照规划要求营造防护林的，由沿海县级以上地方人民政府林业等相关主管部门责令其限期营造；逾期不营造的，处营造所需费用一倍以上两倍以下的罚款。
倍数罚款 · 「一倍以上两倍以下的罚款」
-/
def check_dadd7591e1dd_24 := scaledBand 1 2
theorem rule_dadd7591e1dd_24 (base paid : Nat) :
    check_dadd7591e1dd_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_dadd7591e1dd_24 101 100, check_dadd7591e1dd_24 101 101, check_dadd7591e1dd_24 101 202, check_dadd7591e1dd_24 101 203, check_dadd7591e1dd_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文
第二十五条　违反本条例第十六条第一款规定的，由沿海县级以上地方人民政府林业主管部门责令停止违法行为，造成林木毁坏的，限期在原地或者其他防护林地补种毁坏林木株数一倍以上三倍以下的树木，情节严重的，处毁坏林木价值两倍以上五倍以下的罚款；造成林地毁坏的，限期恢复植被和林业生产条件，情节严重的，处恢复植被和林业生产条件所需费用一倍以上三倍以下的罚款。
违反本条例第十六条第二款规定，造成林木毁坏的，由沿海县级以上地方人民政府林业主管部门责令停止违法行为，限期在原地或者其他防护林地补种毁坏株数一倍以上三倍以下的树木。
倍数罚款 · 「两倍以上五倍以下的罚款」
-/
def check_dadd7591e1dd_25 := scaledBand 2 5
theorem rule_dadd7591e1dd_25 (base paid : Nat) :
    check_dadd7591e1dd_25 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_dadd7591e1dd_25 101 201, check_dadd7591e1dd_25 101 202, check_dadd7591e1dd_25 101 505, check_dadd7591e1dd_25 101 506, check_dadd7591e1dd_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文
第二十六条　违反本条例第十八条规定，盗伐防护林的，由沿海县级以上地方人民政府林业主管部门责令限期在原地或者其他防护林地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下的罚款。盗伐特殊保护林带的，并处盗伐林木价值十倍的罚款。
滥伐防护林的，由沿海县级以上地方人民政府林业主管部门责令限期在原地或者其他防护林地补种滥伐株数一倍以上三倍以下的树木，可以处滥伐林木价值三倍以上五倍以下的罚款。滥伐特殊保护林带的，可以处滥伐林木价值五倍的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_dadd7591e1dd_26 := scaledBand 5 10
theorem rule_dadd7591e1dd_26 (base paid : Nat) :
    check_dadd7591e1dd_26 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_dadd7591e1dd_26 101 504, check_dadd7591e1dd_26 101 505, check_dadd7591e1dd_26 101 1010, check_dadd7591e1dd_26 101 1011, check_dadd7591e1dd_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文
第十七条　鼓励单位和个人依法开发、整理荒废滩涂。开发、整理荒废滩涂从事水产养殖的，享有下列权益：
（一）获得不低于十年的滩涂水产养殖使用权，在滩涂水产养殖使用期内允许继承、发包；
（二）使用期满，在同等条件下可优先取得该滩涂的养殖使用权。
数量下限 · 「不低于十年」
-/
def check_c9b5488f0aca_17 := floorMet 10
theorem rule_c9b5488f0aca_17 (actual : Nat) : check_c9b5488f0aca_17 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_c9b5488f0aca_17 9, check_c9b5488f0aca_17 10, check_c9b5488f0aca_17 11) = (false, true, true) := by decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文
第十六条　基础测绘成果按照下列规定定期更新：
（一）省级平面控制网、高程控制网和空间定位网复测改造周期不超过十年；其他省级基础测绘成果更新周期不超过五年；
（二）设区的市、县（市、区）基础测绘成果更新周期不超过五年，其中城市建成区基础测绘成果更新周期不超过三年。
自然灾害多发地区以及经济建设、国防建设、社会发展和生态保护等急需的基础测绘成果应当及时更新。
数量上限 · 「不超过十年」
-/
def check_5ca802163610_16 := ceilingMet 10
theorem rule_5ca802163610_16 (actual : Nat) : check_5ca802163610_16 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_5ca802163610_16 9, check_5ca802163610_16 10, check_5ca802163610_16 11) = (true, true, false) := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文
第三十五条　违反本条例第二十八条规定，擅自改变用海类型和海域用途的，责令限期改正，没收违法所得，并处罚款；逾期不改正的，由批准用海的人民政府收回海域使用权，并由不动产登记机构办理注销登记。罚款按照下列规定执行：
（一）将海域用途改为填海型项目用海的，处非法改变海域用途期间内该海域面积应当缴纳的海域使用金十倍以上十五倍以下的罚款；
（二）将海域用途改为围海型项目用海的，处非法改变海域用途期间内该海域面积应当缴纳的海域使用金八倍以上十二倍以下的罚款；
（三）其他擅自改变海域用途的，处非法改变海域用途期间内该海域面积应当缴纳的海域使用金五倍以上十倍以下的罚款。
倍数罚款 · 「十倍以上十五倍以下的罚款」
-/
def check_5d90097a694d_35 := scaledBand 10 15
theorem rule_5d90097a694d_35 (base paid : Nat) :
    check_5d90097a694d_35 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 5 * base :=
  scaled_offset 10 15 base paid (by decide)
example : (check_5d90097a694d_35 101 1009, check_5d90097a694d_35 101 1010, check_5d90097a694d_35 101 1515, check_5d90097a694d_35 101 1516, check_5d90097a694d_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文
第十九条　限制开发区域与优化利用区域应当合理设置建筑后退线。未建成区建筑后退线为沿平均大潮高潮线起向陆域延伸不少于200米，经省人民政府或者沿海设区的市人民政府认定，属于自然因素所造成的特殊情况除外；已建成区的建筑后退线由沿海各设区的市人民政府确定并公布。
建筑后退线范围内，除国家重点建设项目、规划范围内的港口项目以及防灾减灾项目建设需要外，不得新建、改建、扩建其他建筑物、构筑物。已有的建筑物、构筑物应当逐步优化调整至建筑后退线外。
临海建筑物的建设应当遵循低建筑容积率、低建筑密度、高绿化率的原则，严格控制高层建筑。
数量下限 · 「不少于200米」
-/
def check_f2574a4b8563_19 := floorMet 200
theorem rule_f2574a4b8563_19 (actual : Nat) : check_f2574a4b8563_19 actual = true ↔ 200 - actual = 0 :=
  floor_gap 200 actual
example : (check_f2574a4b8563_19 199, check_f2574a4b8563_19 200, check_f2574a4b8563_19 201) = (false, true, true) := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文
第十五条　取得港口岸线使用许可的单位和个人，必须自取得港口岸线使用许可之日起三年内按项目总投资的三分之二以上投入开发建设，因特殊原因三年内投资未达到三分之二以上的，应当于期限届满三十日前申请办理续期手续，续期最长不得超过六个月。
数量上限 · 「最长不得超过六个月」
-/
def check_5ab1fd097ab2_15 := ceilingMet 6
theorem rule_5ab1fd097ab2_15 (actual : Nat) : check_5ab1fd097ab2_15 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5ab1fd097ab2_15 5, check_5ab1fd097ab2_15 6, check_5ab1fd097ab2_15 7) = (true, true, false) := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文
第四十一条　违反本条例第十条规定，不符合港口总体规划和港区控制性详细规划建设建筑物、构筑物及其他设施的，由港口行政管理部门责令限期拆除；逾期未拆除的，港口行政管理部门申请人民法院强制拆除违法建设的设施，并可处以五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_5ab1fd097ab2_41 := ceilingMet 5000000
theorem rule_5ab1fd097ab2_41 (actual : Nat) : check_5ab1fd097ab2_41 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_5ab1fd097ab2_41 4999999, check_5ab1fd097ab2_41 5000000, check_5ab1fd097ab2_41 5000001) = (true, true, false) := by decide

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文
第二条　在本省行政区域以及毗邻海域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。
数量上限 · 「不超过六米」
-/
def check_34bc449f8e32_2 := ceilingMet 6
theorem rule_34bc449f8e32_2 (actual : Nat) : check_34bc449f8e32_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_34bc449f8e32_2 5, check_34bc449f8e32_2 6, check_34bc449f8e32_2 7) = (true, true, false) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第十八条　管道燃气经营实行特许经营，特许经营期限不得超过四十年。
数量上限 · 「不得超过四十年」
-/
def check_1289ae3a3fe4_18 := ceilingMet 40
theorem rule_1289ae3a3fe4_18 (actual : Nat) : check_1289ae3a3fe4_18 actual = true ↔ actual - 40 = 0 :=
  ceiling_excess 40 actual
example : (check_1289ae3a3fe4_18 39, check_1289ae3a3fe4_18 40, check_1289ae3a3fe4_18 41) = (true, true, false) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第二十九条　管道燃气因突发事故降压供气或者停止供气，燃气经营者应当及时通知受影响的用户，并报告当地人民政府燃气管理部门。
因施工、检修等原因停止供气，应当提前四十八小时通知用户，恢复供气时间可以事先确定的，在停止供气的通知中应当告知恢复供气时间。
管道燃气经营者不得在二十一时至次日六时恢复供气，非居民用户另有约定的除外。
提前量 · 「提前四十八小时」
-/
def check_1289ae3a3fe4_29 := leadDifference 48
theorem rule_1289ae3a3fe4_29 (actual : Nat) : check_1289ae3a3fe4_29 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_1289ae3a3fe4_29 47, check_1289ae3a3fe4_29 48, check_1289ae3a3fe4_29 49) = (-1, 0, 1) := by decide

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文
第二十二条　有以下行为之一的，按下列规定给予行政处罚：
（一）违反本条例第十五条规定，拒绝参加灭老鼠、苍蝇、蚊子和蟑螂等病媒生物体及消除其孳生场所活动的单位，给予警告，情节严重的，可处以一万元以下罚款；对于有以上行为的个人，给予警告，情节严重的，可处以三百元以下罚款；
（二）违反本条例第十六条规定，经营灭鼠药物和杀灭病媒生物体药品、器械的，可没收其违法所得和药品、器械，并可处以违法所得一倍的罚款；
（三）违反本条例第十八条规定，在公共场所、公共交通工具以及未成年人集中活动的场所内吸烟的行为人，可处以十元至五十元罚款；禁烟场所所在的单位管理不力的，可处以一千元以下罚款。
以上处罚由县级以上人民政府卫生行政部门负责实施，县级以上人民政府已设立爱国卫生行政主管部门的，由该部门负责实施。
罚款上限 · 「一万元以下罚款」
-/
def check_25d68d00f837_22 := ceilingMet 1000000
theorem rule_25d68d00f837_22 (actual : Nat) : check_25d68d00f837_22 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_25d68d00f837_22 999999, check_25d68d00f837_22 1000000, check_25d68d00f837_22 1000001) = (true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第十五条　召开业主大会可以采用集体讨论的形式，也可以采用电子信息技术或者书面征求意见的形式。但应当由物业服务区域内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。提倡采用信息化技术，改进业主大会表决方式。
采用集体讨论方式的，业主可以自行或者委托代理人参加业主大会会议，也可以根据业主大会制定的议事规则推选业主代表参加业主大会会议；数人共有一个物业的，共有人可以推选其中一名共有人参加业主大会会议。
凡需投票表决的，应当由业主本人或者其书面委托的代理人签名，每一代理人接受的委托不得超过三人。
数量上限 · 「不得超过三人」
-/
def check_52156570acf2_15 := ceilingMet 3
theorem rule_52156570acf2_15 (actual : Nat) : check_52156570acf2_15 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_52156570acf2_15 2, check_52156570acf2_15 3, check_52156570acf2_15 4) = (true, true, false) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第六十三条　建设单位、物业服务企业或者其他管理人等利用物业服务区域内业主的共有部分所产生的公共收益归全体业主共有。建设单位、物业服务企业或者其他管理人等应当将公共收益以住宅小区物业服务区域为单位，单独开户设账。
前期物业服务期间，物业服务区域内公共收益在扣除物业服务企业的经营管理费用后，应当存入专项维修资金专户。经营管理费用支出不得超过公共收益的百分之三十。
业主大会成立后，可以将物业共用部位、共用设施设备委托物业服务企业进行经营管理。取得的公共收益按照前款规定扣除物业服务企业的经营管理费用后，存入业主大会或者业主委员会专用账户，经业主大会决定，可以用于抵扣业主的物业管理费用以及业主大会决定的其他事项支出。
建设单位、物业服务企业或者其他管理人等应当在每季度的首月月底前，将上一季度的公共收益收入以及使用情况在物业服务区域内醒目位置公示，公示期不少于三十日，并可以通过移动通信等电子信息方式告知全体业主。公示第四季度公共收益收支情况的，应当将该年度公共收益的收支情况一并公示。业主有权查询与公共收益相关的收支明细、合同、协议等材料。
数量下限 · 「不少于三十日」
-/
def check_52156570acf2_63 := floorMet 30
theorem rule_52156570acf2_63 (actual : Nat) : check_52156570acf2_63 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_52156570acf2_63 29, check_52156570acf2_63 30, check_52156570acf2_63 31) = (false, true, true) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第二十条　牲畜定点屠宰场点应当建立牲畜进场点查验登记制度。
牲畜定点屠宰场点应当依法查验检疫证明等文件和牲畜标识，利用信息化手段核实相关信息，如实记录屠宰牲畜的来源、数量、检疫证明号和供货者名称、地址、联系方式等内容，并保存相关凭证；对没有附具检疫证明等文件、牲畜标识不符合规定、检疫证明等文件与现场查验情况不符或者发现伪造、变造检疫证明的，不得入场点，并及时报告所在地县级人民政府农业农村主管部门。
发生动物疫情时，牲畜定点屠宰场点应当查验、记录运输车辆基本情况。记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_f61940fa982d_20 := floorMet 2
theorem rule_f61940fa982d_20 (actual : Nat) : check_f61940fa982d_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f61940fa982d_20 1, check_f61940fa982d_20 2, check_f61940fa982d_20 3) = (false, true, true) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第二十一条　牲畜定点屠宰场点接受委托屠宰的，应当与委托人签订委托屠宰协议，明确牲畜产品质量安全责任。委托屠宰协议的保存期限自协议期满后不得少于二年。
鼓励乡镇人民政府成立牲畜屠宰服务队，为边远和交通不便农村地区自宰自食的个人，提供上门屠宰便民服务。
数量下限 · 「不得少于二年」
-/
def check_f61940fa982d_21 := floorMet 2
theorem rule_f61940fa982d_21 (actual : Nat) : check_f61940fa982d_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f61940fa982d_21 1, check_f61940fa982d_21 2, check_f61940fa982d_21 3) = (false, true, true) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第二十四条　牲畜定点屠宰场点应当建立严格的肉品品质检验管理制度。肉品品质检验应当遵守牲畜屠宰肉品品质检验规程，与牲畜屠宰同步进行，并如实记录检验结果。检验结果记录保存期限不得少于二年。
经肉品品质检验合格的牲畜产品，牲畜定点屠宰场点应当加盖肉品品质检验合格验讫印章或者加施标志，附具肉品品质检验合格证。
屠宰的种猪、晚阉猪、种公羊等牲畜产品出场点时，还应当加施专用检验标志，并在肉品品质检验合格证上标明相关信息。
数量下限 · 「不得少于二年」
-/
def check_f61940fa982d_24 := floorMet 2
theorem rule_f61940fa982d_24 (actual : Nat) : check_f61940fa982d_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f61940fa982d_24 1, check_f61940fa982d_24 2, check_f61940fa982d_24 3) = (false, true, true) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第二十六条　牲畜定点屠宰场点应当建立牲畜产品出场点记录制度，如实记录牲畜产品的名称、规格、数量、检疫证明号、肉品品质检验合格证号、屠宰日期、出场点日期等信息以及购货者名称、地址、联系方式等内容。记录、凭证保存期限不得少于二年。
未经检验、检疫或者经检验、检疫不合格的牲畜产品，不得出场点。
数量下限 · 「不得少于二年」
-/
def check_f61940fa982d_26 := floorMet 2
theorem rule_f61940fa982d_26 (actual : Nat) : check_f61940fa982d_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f61940fa982d_26 1, check_f61940fa982d_26 2, check_f61940fa982d_26 3) = (false, true, true) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第二十八条　牲畜定点屠宰场点应当按照规定，对病死牲畜、病害牲畜、屠宰过程中经检验或者检疫确认为不合格的牲畜产品以及其他应当进行无害化处理的牲畜及其产品进行无害化处理，填写并保存无害化处理记录。记录、凭证保存期限不得少于二年。
牲畜定点屠宰场点委托进行无害化处理的，应当设置待处理牲畜及其产品暂存场所，相关设施设备和存储条件符合防疫和生物安全要求，能够满足暂存需要，并建立暂存转运台账记录。
牲畜定点屠宰厂（场）按照规定进行无害化处理的费用和损失，由县级以上地方人民政府结合本地实际给予适当补贴。
数量下限 · 「不得少于二年」
-/
def check_f61940fa982d_28 := floorMet 2
theorem rule_f61940fa982d_28 (actual : Nat) : check_f61940fa982d_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f61940fa982d_28 1, check_f61940fa982d_28 2, check_f61940fa982d_28 3) = (false, true, true) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第四十四条　除农村地区个人自宰自食外，违反本条例第三条规定，未经定点从事牲畜屠宰活动的，由县级以上地方人民政府农业农村主管部门责令关闭，没收牲畜、牲畜产品、屠宰工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。
违反本条例第三十条规定，冒用或者使用伪造的牲畜屠宰证书或者牲畜屠宰标志牌的，依照前款的规定处罚。牲畜定点屠宰场点出借、转让牲畜屠宰证书或者牲畜屠宰标志牌的，由发证机关依法吊销牲畜屠宰证书，并收回相应标志牌；有违法所得的，由县级以上地方人民政府农业农村主管部门没收违法所得，并处五万元以上十万元以下的罚款。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_f61940fa982d_44 := scaledBand 10 20
theorem rule_f61940fa982d_44 (base paid : Nat) :
    check_f61940fa982d_44 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_f61940fa982d_44 101 1009, check_f61940fa982d_44 101 1010, check_f61940fa982d_44 101 2020, check_f61940fa982d_44 101 2021, check_f61940fa982d_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第四十九条　牲畜定点屠宰场点依照本条例第二十七条规定应当召回牲畜产品而不召回的，由县级以上地方人民政府农业农村主管部门责令召回，停止屠宰；拒不召回或者拒不停止屠宰的，责令停业整顿，没收牲畜产品和违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由发证机关依法吊销牲畜屠宰证书，并收回相应标志牌。
委托人拒不执行召回规定的，依照前款规定处罚。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_f61940fa982d_49 := scaledBand 10 20
theorem rule_f61940fa982d_49 (base paid : Nat) :
    check_f61940fa982d_49 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_f61940fa982d_49 101 1009, check_f61940fa982d_49 101 1010, check_f61940fa982d_49 101 2020, check_f61940fa982d_49 101 2021, check_f61940fa982d_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第五十条　违反本条例第三十一条规定，牲畜定点屠宰场点、其他单位和个人对牲畜、牲畜产品注水或者注入其他物质的，由县级以上地方人民政府农业农村主管部门没收注水或者注入其他物质的牲畜、牲畜产品、注水工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对牲畜定点屠宰场点或者其他单位的直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款。注入其他物质的，还可以由公安机关依照《中华人民共和国食品安全法》的规定，对其直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
牲畜定点屠宰场点对牲畜、牲畜产品注水或者注入其他物质的，除依照前款规定处罚外，还应当由县级以上地方人民政府农业农村主管部门责令停业整顿；情节严重的，由发证机关依法吊销牲畜屠宰证书，并收回相应标志牌。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_f61940fa982d_50 := scaledBand 10 20
theorem rule_f61940fa982d_50 (base paid : Nat) :
    check_f61940fa982d_50 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_f61940fa982d_50 101 1009, check_f61940fa982d_50 101 1010, check_f61940fa982d_50 101 2020, check_f61940fa982d_50 101 2021, check_f61940fa982d_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第五十一条　违反本条例第三十一条规定，牲畜定点屠宰场点屠宰注水或者注入其他物质的牲畜的，由县级以上地方人民政府农业农村主管部门责令停业整顿，没收注水或者注入其他物质的牲畜、牲畜产品以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由发证机关依法吊销牲畜屠宰证书，并收回相应标志牌。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_f61940fa982d_51 := scaledBand 10 20
theorem rule_f61940fa982d_51 (base paid : Nat) :
    check_f61940fa982d_51 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_f61940fa982d_51 101 1009, check_f61940fa982d_51 101 1010, check_f61940fa982d_51 101 2020, check_f61940fa982d_51 101 2021, check_f61940fa982d_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文
第三十一条　收购、运输废旧电信设施的单位，应当依法向所在地县级以上地方人民政府公安机关备案。
收购、运输废旧电信设施的单位，应当查验并留存出售单位、交运单位开具的出售、交运证明，并如实登记经办人、出售人的姓名、住址、身份证号码以及物品的名称、数量、规格、新旧程度等信息。有关证明和登记资料保存期限不得少于两年。
禁止出售、运输、收购无来源证明的废旧电信设施。
数量下限 · 「不得少于两年」
-/
def check_fdf5f53d1ffe_31 := floorMet 2
theorem rule_fdf5f53d1ffe_31 (actual : Nat) : check_fdf5f53d1ffe_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fdf5f53d1ffe_31 1, check_fdf5f53d1ffe_31 2, check_fdf5f53d1ffe_31 3) = (false, true, true) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第三十三条　实行两部制电价的用户申请暂停用电，暂停期间按照原计费方式减收相应容量基本电费，但用户每次暂停时间应当多于十五日，每年累计不得超过六个月。
用户申请减容，从合同约定的生效之日起，按原计费方式减收相应容量基本电费；达不到实施两部制电价标准的，改为单一制电价。
数量上限 · 「不得超过六个月」
-/
def check_e3195043a382_33 := ceilingMet 6
theorem rule_e3195043a382_33 (actual : Nat) : check_e3195043a382_33 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e3195043a382_33 5, check_e3195043a382_33 6, check_e3195043a382_33 7) = (true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第三十九条　临时用电期限由用户与供电企业协商确定，最长不超过三年，特殊情况需要延期可另行协商。用户临时用电超过合同约定期限未办理终止用电手续，在供电企业通知期限内仍未办理的，供电企业可终止供电。
数量上限 · 「不超过三年」
-/
def check_e3195043a382_39 := ceilingMet 3
theorem rule_e3195043a382_39 (actual : Nat) : check_e3195043a382_39 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e3195043a382_39 2, check_e3195043a382_39 3, check_e3195043a382_39 4) = (true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第四十一条　供用电双方可以根据用户的用电量情况、信用状况和履约能力，协商确定电费结算和支付方式。对用电量较大的用户，供电企业可以分若干次收费，一般每月不超过三次。
数量上限 · 「不超过三次」
-/
def check_e3195043a382_41 := ceilingMet 3
theorem rule_e3195043a382_41 (actual : Nat) : check_e3195043a382_41 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e3195043a382_41 2, check_e3195043a382_41 3, check_e3195043a382_41 4) = (true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第四十六条　供电企业应当加强对用户安全用电的指导，按照国家有关规定开展用电检查，用户应当予以配合。供电企业对用户的用电安全情况进行检查时，检查人员不得少于二人，并出示有效的检查证件。用电安全检查涉及商业秘密或者个人隐私的，应当保密。
用电检查人员在检查时发现存在窃电行为、严重扰乱供用电秩序或者重大安全隐患的，应当予以制止，并可以通过录像、摄影、现场保存窃电装置等方式保存现场证据。
数量下限 · 「不得少于二人」
-/
def check_e3195043a382_46 := floorMet 2
theorem rule_e3195043a382_46 (actual : Nat) : check_e3195043a382_46 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e3195043a382_46 1, check_e3195043a382_46 2, check_e3195043a382_46 3) = (false, true, true) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第十九条　电梯使用管理单位对电梯使用安全负责，应当按照有关规定加强电梯日常使用管理，制定电梯应急救援预案，履行下列义务：
（一）对于易造成电梯损坏的建筑材料、建筑垃圾及家具电器等物品的运载，采取有效的安全防护措施或者安排人员进行现场管理；
（二）为电梯轿厢手机信号覆盖等通信网络建设提供便利条件；
（三）采取在机房安装空调等通风降温措施，保证电梯机房内温度符合相关标准要求；
（四）对配备视频监控设施的电梯运行状况实行实时监控，监控数据保存期限不得少于一个月；
（五）停止使用出现故障或者发生异常情况的电梯，设置停用标志，并立即组织修理；需要停止使用电梯超过二十四小时的，应当公告停止使用的原因和预计修复时间；
（六）对电梯轿厢进行装修的，应当采用防火、环保的材料，不得影响电梯安全性能，装修后的电梯经制造单位或者维护保养单位安全性能测试合格后方可使用；
（七）委托取得相应资质的单位进行维护保养，签订规范化维护保养合同；维护保养合同有效期届满前，应当与取得相应资质的单位重新签订维护保养合同；
（八）乘客被困在电梯轿厢时，应当立即通知维护保养单位或者专业救援队伍实施救援，并及时做好被困人员的安抚工作；
（九）按照规定建立并保存电梯安全技术档案；
（十）在电梯显著位置标明使用管理单位的名称和值班电话号码、维护保养单位的名称和救援电话号码、电梯安全使用注意事项、警示标志等，并确保电梯紧急报警装置有效使用和值班人员在岗；
（十一）按照安全技术规范的规定向特种设备检验、检测机构提出定期检验、检测的要求；
（十二）不得短接安全回路和安全保护装置，影响电梯安全运行；
（十三）按照法律法规、安全技术规范以及相关标准应当履行的其他义务。
数量下限 · 「不得少于一个月」
-/
def check_28cf3d04b0e9_19 := floorMet 1
theorem rule_28cf3d04b0e9_19 (actual : Nat) : check_28cf3d04b0e9_19 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_28cf3d04b0e9_19 0, check_28cf3d04b0e9_19 1, check_28cf3d04b0e9_19 2) = (false, true, true) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第二十五条　汽车租赁企业在办理车辆租赁业务时，应当如实登记承租人身份证件资料、联系电话等，保存相应信息不少于一年。
发现承租人利用租赁车辆进行毒品违法犯罪活动的，应当及时报告公安机关并协助调查取证。
数量下限 · 「不少于一年」
-/
def check_573f0acfc483_25 := floorMet 1
theorem rule_573f0acfc483_25 (actual : Nat) : check_573f0acfc483_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_573f0acfc483_25 0, check_573f0acfc483_25 1, check_573f0acfc483_25 2) = (false, true, true) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第四十五条　违反本条例第十九条第一款规定的，由公安机关没收用于生产制毒物品的化学原料、工具、设备和违法所得，并处非法生产制毒物品的原料货值十倍以上二十倍以下罚款；货值的二十倍不足一万元的，处一万元罚款。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_573f0acfc483_45 := scaledBand 10 20
theorem rule_573f0acfc483_45 (base paid : Nat) :
    check_573f0acfc483_45 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_573f0acfc483_45 101 1009, check_573f0acfc483_45 101 1010, check_573f0acfc483_45 101 2020, check_573f0acfc483_45 101 2021, check_573f0acfc483_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文
第八条　私营企业基层工会、联合基层工会、工会联合会的主席、副主席、委员及工会小组长，依照工会章程民主选举产生。
经民主选举产生的工会主席、副主席、委员及工会小组长，缺额时应当及时补选，空缺时间不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_1c002fee1a01_8 := ceilingMet 3
theorem rule_1c002fee1a01_8 (actual : Nat) : check_1c002fee1a01_8 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_1c002fee1a01_8 2, check_1c002fee1a01_8 3, check_1c002fee1a01_8 4) = (true, true, false) := by decide

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文
第二十二条　统计调查对象应当按照有关规定设置原始记录和统计台账，并依据统计台账报送统计资料。原始记录和统计台账的保存期限不少于两年。
县级以上地方人民政府统计机构应当指导和规范统计调查对象建立统计台账。
数量下限 · 「不少于两年」
-/
def check_94ec5413429e_22 := floorMet 2
theorem rule_94ec5413429e_22 (actual : Nat) : check_94ec5413429e_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_94ec5413429e_22 1, check_94ec5413429e_22 2, check_94ec5413429e_22 3) = (false, true, true) := by decide

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文
第二十七条　违反本条例规定，有下列违法收费行为之一的，由财政或者价格主管部门按照各自职责，责令改正，并按下列规定予以处罚：
（一）有本条例第二十五条第一、六项行为的，由财政主管部门处以违法所得金额一倍以下的罚款；
（二）有本条例第二十五条第二、三项行为的，由价格主管部门处以违法所得金额一倍以下的罚款；
（三）有本条例第二十五条第四、五项行为的，由财政主管部门按有关法律、法规予以处罚；
（四）有本条例第二十五条第七项行为的，由价格主管部门处以五万元以下的罚款。
属于本条例第二十五条第一项情形的，由省人民政府财政主管部门会同价格主管部门予以取消收费项目；属于本条例第二十五条第一至第三项情形的，其违法所得应当如数退还缴费人，无法退还的，予以没收。
违法收费单位将违法收取的款项使用开支的，由其法定代表人负责追回；无法追回的，由其法定代表人和直接责任人负责赔偿，所在单位不得以任何形式予以补偿。
罚款上限 · 「五万元以下的罚款」
-/
def check_f3d71c1a3787_27 := ceilingMet 5000000
theorem rule_f3d71c1a3787_27 (actual : Nat) : check_f3d71c1a3787_27 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f3d71c1a3787_27 4999999, check_f3d71c1a3787_27 5000000, check_f3d71c1a3787_27 5000001) = (true, true, false) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第二十八条　行政执法机关依法需要核查公民、法人和其他组织的申请的，或者对公民、法人和其他组织实施行政处罚、行政强制等行政执法行为依法需要查明事实的，应当合法、全面、客观、及时开展调查，合理使用必要、适当的措施。调查人员应当不少于二人，并主动出示执法证件。
数量下限 · 「不少于二人」
-/
def check_10af3cef6da8_28 := floorMet 2
theorem rule_10af3cef6da8_28 (actual : Nat) : check_10af3cef6da8_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_10af3cef6da8_28 1, check_10af3cef6da8_28 2, check_10af3cef6da8_28 3) = (false, true, true) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第六十五条　行政执法监督实行日常监督和专项监督相结合，可以采取下列措施：
（一）听取行政执法工作报告；
（二）查阅、复制、调取行政执法案卷和其他有关材料；
（三）询问行政执法人员、当事人和其他相关人员，并制作询问笔录；
（四）组织实地调查、勘验，或者进行必要的录音、录像、拍照、抽样等；
（五）依法委托进行鉴定、评估、检测、勘验等；
（六）组织召开听证会、专家论证会；
（七）对重点或者专项问题督促有关机关处理；
（八）暂扣行政执法证件；
（九）法律、法规、规章规定的其他措施。
采取行政执法监督措施时，行政执法监督人员不得少于两人。
数量下限 · 「不得少于两人」
-/
def check_10af3cef6da8_65 := floorMet 2
theorem rule_10af3cef6da8_65 (actual : Nat) : check_10af3cef6da8_65 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_10af3cef6da8_65 1, check_10af3cef6da8_65 2, check_10af3cef6da8_65 3) = (false, true, true) := by decide

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文
第二十二条　财政部门实施财政监督时，应当提前三日向被监督检查单位送达财政监督检查通知书；财政监督检查人员不得少于两人，并应当出示执法证件。
数量下限 · 「不得少于两人」
-/
def check_69957600e75c_22 := floorMet 2
theorem rule_69957600e75c_22 (actual : Nat) : check_69957600e75c_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_69957600e75c_22 1, check_69957600e75c_22 2, check_69957600e75c_22 3) = (false, true, true) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第十九条　公共汽车客运经营者必须按照确定的线路、站点、时间、车辆数量和服务规范运营，不得有下列行为：
（一）未经批准转让线路经营权；
（二）未经批准新增、变更、暂停、终止线路运营；
（三）不按照规定设置线路走向示意图、监督投诉电话号码；
（四）违反法律、法规的其他行为。
公共汽车客运经营者新增、变更、暂停、终止线路运营的，应当经当地道路运输管理机构批准。经批准新增、变更、暂停、终止线路运营的，道路运输管理机构应当提前五日向社会公布，客运经营者应当在相关公交站点公告调整信息。
提前量 · 「提前五日」
-/
def check_5a4237eca946_19 := leadDifference 5
theorem rule_5a4237eca946_19 (actual : Nat) : check_5a4237eca946_19 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_5a4237eca946_19 4, check_5a4237eca946_19 5, check_5a4237eca946_19 6) = (-1, 0, 1) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文
第十七条　年满十八周岁且具有完全民事行为能力的自然人可以捐献活体器官，捐献前应当有同意捐献的书面证明。捐献人捐献活体器官，应当不危害其生命安全。
自然人愿意死亡后捐献器官的，应当有同意捐献的书面证明；只有同意捐献的口头意思表示的，应当符合下列条件:
（一）有其配偶以及二名医师的书面证明；
（二）没有配偶的，有其父母或者成年子女以及二名医师的书面证明；
（三）没有配偶、父母、成年子女的，有其二名其他近亲属以及二名医师的书面证明；
（四）没有任何近亲属的，有其工作单位或者居住地的居（村）民委员会、养老机构等组织以及二名医师的书面证明。
年满周岁 · 「年满十八周岁」
-/
def check_4c08378a8bc7_17 := floorMet 18
theorem rule_4c08378a8bc7_17 (actual : Nat) : check_4c08378a8bc7_17 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_4c08378a8bc7_17 17, check_4c08378a8bc7_17 18, check_4c08378a8bc7_17 19) = (false, true, true) := by decide

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文
第五十六条　违反本条例第二十二条第二款规定，因吹填固基、整治疏浚河道航道或者建设涉水工程等活动需要涉及采砂，擅自销售所采砂石的，由县级以上地方人民政府水行政主管部门责令停止违法行为，没收违法所得，并处违法销售砂石货值金额二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_c69bb6a47609_56 := scaledBand 2 5
theorem rule_c69bb6a47609_56 (base paid : Nat) :
    check_c69bb6a47609_56 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c69bb6a47609_56 101 201, check_c69bb6a47609_56 101 202, check_c69bb6a47609_56 101 505, check_c69bb6a47609_56 101 506, check_c69bb6a47609_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第十九条　食品生产经营者应当按照食品安全国家标准使用食品添加剂，不得超范围、超限量使用防腐剂、着色剂、甜味剂等食品添加剂，禁止使用不符合安全要求的食品添加剂等化学物质。
食品生产经营者应当建立食品添加剂使用记录制度，如实记录使用食品添加剂的名称、使用范围、使用量、使用日期等事项。记录台账的保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
食品生产经营者应当建立食品添加剂保管制度，将其存放于专用存储设施，并标示“食品添加剂”字样。
数量下限 · 「不得少于二年」
-/
def check_13c31f72871c_19 := floorMet 2
theorem rule_13c31f72871c_19 (actual : Nat) : check_13c31f72871c_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_13c31f72871c_19 1, check_13c31f72871c_19 2, check_13c31f72871c_19 3) = (false, true, true) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第三十四条　产生餐厨废弃食用油脂的食品经营者、集中用餐单位应当将餐厨废弃食用油脂提供给经依法许可的收集、运输、处置单位，并建立产生和处理情况的台账，台账保存期限不得少于二年。
禁止食品生产经营者将餐厨废弃食用油脂作为食用油脂生产、销售或者使用。
地方各级人民政府应当引导和推动餐厨废弃食用油脂的无害化处理和资源化利用。
数量下限 · 「不得少于二年」
-/
def check_13c31f72871c_34 := floorMet 2
theorem rule_13c31f72871c_34 (actual : Nat) : check_13c31f72871c_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_13c31f72871c_34 1, check_13c31f72871c_34 2, check_13c31f72871c_34 3) = (false, true, true) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第三十六条　食用农产品生产企业和农民专业合作经济组织应当科学、合理使用农药、肥料、兽药、饲料和饲料添加剂等农业投入品，逐步减少农药、化肥的使用量，如实记录使用农业投入品的名称、来源、用法、用量和使用、停用的日期，记录的保存期限不得少于二年；并对其生产的食用农产品进行质量安全检测或者委托具有法定资质的检测机构进行检测，检测合格的，应当出具合格证明。
数量下限 · 「不得少于二年」
-/
def check_13c31f72871c_36 := floorMet 2
theorem rule_13c31f72871c_36 (actual : Nat) : check_13c31f72871c_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_13c31f72871c_36 1, check_13c31f72871c_36 2, check_13c31f72871c_36 3) = (false, true, true) := by decide

end LocalLaw.Supplement
