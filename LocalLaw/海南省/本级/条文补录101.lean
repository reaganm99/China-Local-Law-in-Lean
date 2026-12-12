import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文
第二十条　高等院校、科研院所等事业单位专业技术人员离岗下乡创新创业，可以知识产权、资金等要素入股、参股农村集体经济项目，获取收益。鼓励基层农技人员提供农业技术增值服务并获得合理报酬。
县级以上人民政府应当创新招录机制，促进高校毕业生到乡村任教、从医。基层医疗卫生机构可以按照有关规定，落实基层卫生人才激励机制政策，实行更具有激励性的薪酬分配制度。
中小学教师、卫生等重点领域专业技术人才晋升高级职称前，应当具有累计不少于两年的基层工作服务经历。在县级以下基层推行职称定向评价、定向使用，对长期在乡村工作，为经济社会发展作出较大贡献的科技、教育、医疗、文化等人才，在职称评定和岗位聘任时，同等条件下予以优先考虑。
数量下限 · 「不少于两年」
-/
def check_06db1280a219_20 := floorMet 2
theorem rule_06db1280a219_20 (actual : Nat) : check_06db1280a219_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_06db1280a219_20 1, check_06db1280a219_20 2, check_06db1280a219_20 3) = (false, true, true) := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第十条　乡镇人民代表大会会议一般每年举行两次。会议召开的日期由乡镇人民代表大会主席团决定，并予以公布。
遇有特殊情况，乡镇人民代表大会主席团可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，乡镇人民代表大会主席团可以另行决定，并予以公布。
乡镇人民代表大会主席团认为必要，或者经五分之一以上代表提议，可以临时召集乡镇人民代表大会会议。
乡镇人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「五分之一以上」
-/
def check_3763467d367c_10 := fractionMin 1 5
theorem rule_3763467d367c_10 (total part : Nat) :
    check_3763467d367c_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_3763467d367c_10 5 0, check_3763467d367c_10 5 1, check_3763467d367c_10 5 2, check_3763467d367c_10 0 0, check_3763467d367c_10 5 6) =
    (false, true, true, false, false) := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第十一条　乡镇人民代表大会举行会议，应当合理安排会期和会议日程，提高议事质量和效率。
乡镇人民代表大会的会期不少于一天；有选举事项时，会期适当增加，保证代表有充足的时间提名、酝酿候选人。
临时召集的乡镇人民代表大会会议的会期，不受前款规定限制。
数量下限 · 「不少于一天」
-/
def check_3763467d367c_11 := floorMet 1
theorem rule_3763467d367c_11 (actual : Nat) : check_3763467d367c_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3763467d367c_11 0, check_3763467d367c_11 1, check_3763467d367c_11 2) = (false, true, true) := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第二十五条　乡镇人民代表大会主席团从本级人民代表大会代表中选出。
主席团一般由七至十一人组成；十万人以上的乡镇，主席团成员的名额可以适当增加，但不得超过十五人。
数量上限 · 「不得超过十五人」
-/
def check_3763467d367c_25 := ceilingMet 15
theorem rule_3763467d367c_25 (actual : Nat) : check_3763467d367c_25 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_3763467d367c_25 14, check_3763467d367c_25 15, check_3763467d367c_25 16) = (true, true, false) := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第二十九条　乡镇人民代表大会闭会期间，主席团会议一般每三个月召开一次；有特殊需要的时候，可以临时召集会议。
主席团会议由乡镇人民代表大会主席主持；主席因故不能主持会议时，由其委托的副主席或者其他主席团成员主持。
主席团举行会议时，可以根据会议内容，通知乡镇人民政府和有关单位负责人列席会议，可以邀请乡镇人民代表大会代表列席会议。
主席团会议作出的决定须经全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_3763467d367c_29 := moreThanHalf
theorem rule_3763467d367c_29 (total yes : Nat) :
    check_3763467d367c_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3763467d367c_29 6 3, check_3763467d367c_29 6 4, check_3763467d367c_29 5 3, check_3763467d367c_29 5 6, check_3763467d367c_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第四十一条　乡镇人民代表大会代表可以向本级人民代表大会书面提出辞职。本级人民代表大会接受辞职，须经人民代表大会过半数的代表通过。接受辞职的，应当予以公告。
过半数 · 「过半数」
-/
def check_3763467d367c_41 := moreThanHalf
theorem rule_3763467d367c_41 (total yes : Nat) :
    check_3763467d367c_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3763467d367c_41 6 3, check_3763467d367c_41 6 4, check_3763467d367c_41 5 3, check_3763467d367c_41 5 6, check_3763467d367c_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文
第八条　代表建议、批评和意见可以由代表一人提出，也可以由代表联名提出或者以代表团名义提出。
代表联名提出的，应当有一名领衔代表，参加联名的代表在确认所提建议、批评和意见的内容能够真实表达自己的意愿后，签名附议。
以代表团名义提出的，应当经本代表团过半数代表同意，并由代表团负责人签名。
过半数 · 「过半数」
-/
def check_a51730f02f87_8 := moreThanHalf
theorem rule_a51730f02f87_8 (total yes : Nat) :
    check_a51730f02f87_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a51730f02f87_8 6 3, check_a51730f02f87_8 6 4, check_a51730f02f87_8 5 3, check_a51730f02f87_8 5 6, check_a51730f02f87_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文
第二十一条　承办单位应当自代表建议、批评和意见交办之日起3个月内办理完毕并答复；对问题复杂的，经交办机关同意，并向代表说明情况，至迟不得超过6个月答复。
代表建议、批评和意见需要及时办理的，交办机关可以根据实际情况确定办理期限，承办单位应当按期答复代表。
数量上限 · 「不得超过6个月」
-/
def check_a51730f02f87_21 := ceilingMet 6
theorem rule_a51730f02f87_21 (actual : Nat) : check_a51730f02f87_21 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a51730f02f87_21 5, check_a51730f02f87_21 6, check_a51730f02f87_21 7) = (true, true, false) := by decide

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文
第十五条　省人大常委会会议表决任免案，采用无记名按表决器方式。因特殊情况不能或者不宜使用表决器的，可以采用举手方式或者无记名投票等其他方式表决。法律对表决方式有具体规定的，从其规定。
采用无记名投票方式进行表决的，在表决前从出席会议的省人大常委会组成人员中推选两名监票人，对发票、投票、计票进行监督。
省人大常委会组成人员表决任免案时，可以表示赞成，可以表示反对，也可以表示弃权，但不得另提他人。
省人大常委会组成人员应当由本人行使表决权，不能委托他人表决。
表决由省人大常委会以全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_172da9795a45_15 := moreThanHalf
theorem rule_172da9795a45_15 (total yes : Nat) :
    check_172da9795a45_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_172da9795a45_15 6 3, check_172da9795a45_15 6 4, check_172da9795a45_15 5 3, check_172da9795a45_15 5 6, check_172da9795a45_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文
第十一条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_03894ebd38e9_11 := moreThanHalf
theorem rule_03894ebd38e9_11 (total yes : Nat) :
    check_03894ebd38e9_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_03894ebd38e9_11 6 3, check_03894ebd38e9_11 6 4, check_03894ebd38e9_11 5 3, check_03894ebd38e9_11 5 6, check_03894ebd38e9_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文
第十四条　常务委员会举行会议的时候，凡年满十八周岁的中华人民共和国公民（依照法律被剥夺政治权利的除外）可以申请旁听。旁听申请办法和注意事项由常务委员会办公厅制定。
年满周岁 · 「年满十八周岁」
-/
def check_03894ebd38e9_14 := floorMet 18
theorem rule_03894ebd38e9_14 (actual : Nat) : check_03894ebd38e9_14 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_03894ebd38e9_14 17, check_03894ebd38e9_14 18, check_03894ebd38e9_14 19) = (false, true, true) := by decide

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文
第四十二条　表决议案、决议、决定及其他事项，必须有常务委员会全体组成人员的过半数赞成，才获通过。表决结果由会议主持人当场宣布。 
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_03894ebd38e9_42 := moreThanHalf
theorem rule_03894ebd38e9_42 (total yes : Nat) :
    check_03894ebd38e9_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_03894ebd38e9_42 6 3, check_03894ebd38e9_42 6 4, check_03894ebd38e9_42 5 3, check_03894ebd38e9_42 5 6, check_03894ebd38e9_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文
第六条　省人民代表大会会议必须有三分之二以上的代表出席，始得举行。
省人民代表大会举行会议的时候，省人民代表大会的代表应当按时出席会议。因病或者其他特殊原因不能出席的，会前应当向常务委员会办公厅书面请假并经批准；会议期间应当报代表团并由代表团向大会秘书处书面请假并经批准。未经批准两次不出席会议的，依法终止其代表资格。
比例下限 · 「三分之二以上」
-/
def check_0b5ffb63b6d9_6 := fractionMin 2 3
theorem rule_0b5ffb63b6d9_6 (total part : Nat) :
    check_0b5ffb63b6d9_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_0b5ffb63b6d9_6 3 1, check_0b5ffb63b6d9_6 3 2, check_0b5ffb63b6d9_6 3 3, check_0b5ffb63b6d9_6 0 0, check_0b5ffb63b6d9_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文
第十条　省人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程、大会议案审查委员会名单和关于会议其他准备事项的决定。预备会议选举和决定事项，由全体代表的过半数通过。
预备会议由常务委员会主持。每届省人民代表大会第一次会议的预备会议，由上届常务委员会主持。
省人民代表大会举行预备会议之前，各代表团应当组织代表审议常务委员会提出的主席团和秘书长名单草案、会议议程草案、大会议案审查委员会名单草案以及关于会议的其他准备事项，提出意见。
主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案、大会议案审查委员会名单草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议。
过半数 · 「过半数」
-/
def check_0b5ffb63b6d9_10 := moreThanHalf
theorem rule_0b5ffb63b6d9_10 (total yes : Nat) :
    check_0b5ffb63b6d9_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0b5ffb63b6d9_10 6 3, check_0b5ffb63b6d9_10 6 4, check_0b5ffb63b6d9_10 5 3, check_0b5ffb63b6d9_10 5 6, check_0b5ffb63b6d9_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文
第十一条　主席团主持省人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_0b5ffb63b6d9_11 := moreThanHalf
theorem rule_0b5ffb63b6d9_11 (total yes : Nat) :
    check_0b5ffb63b6d9_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0b5ffb63b6d9_11 6 3, check_0b5ffb63b6d9_11 6 4, check_0b5ffb63b6d9_11 5 3, check_0b5ffb63b6d9_11 5 6, check_0b5ffb63b6d9_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文
第二十五条　主席团、常务委员会、专门委员会、省人民政府可以向省人民代表大会提出属于省人民代表大会职权范围内的议案，由主席团决定提交省人民代表大会会议审议，或者并交有关的专门委员会审议、提出报告，再由主席团决定提交大会表决。
一个代表团或者代表十人以上联名可以向省人民代表大会提出议案，由主席团决定是否列入会议议程，或者先交大会议案审查委员会或者有关的专门委员会审议，提出意见，由主席团决定是否列入会议议程，并将主席团通过的关于议案处理意见的报告印发会议。大会议案审查委员会或者有关专门委员会审议议案时，可以邀请提案人、有关代表和专家列席会议，发表意见。
代表团或者代表联名可以在省人民代表大会会议举行前提出议案；会议期间，应当在会议规定的提出议案截止时间前提出。
以代表团名义提出的议案以及质询、罢免案，由代表团全体代表的过半数通过，并由代表团团长签署。
过半数 · 「过半数」
-/
def check_0b5ffb63b6d9_25 := moreThanHalf
theorem rule_0b5ffb63b6d9_25 (total yes : Nat) :
    check_0b5ffb63b6d9_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0b5ffb63b6d9_25 6 3, check_0b5ffb63b6d9_25 6 4, check_0b5ffb63b6d9_25 5 3, check_0b5ffb63b6d9_25 5 6, check_0b5ffb63b6d9_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文
第三十七条　提名、推荐的候选人数符合规定的差额数的，由主席团提交代表酝酿、讨论后，进行选举；超过规定的差额数的，由主席团提交代表酝酿、讨论后，依照有关法律规定进行预选，确定正式候选人名单，进行选举。
省人民代表大会换届选举省级国家机关领导人员、选举本省出席全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
候选人的提名人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
数量下限 · 「不得少于两天」
-/
def check_0b5ffb63b6d9_37 := floorMet 2
theorem rule_0b5ffb63b6d9_37 (actual : Nat) : check_0b5ffb63b6d9_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0b5ffb63b6d9_37 1, check_0b5ffb63b6d9_37 2, check_0b5ffb63b6d9_37 3) = (false, true, true) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文
第四十条　各专门委员会的主任委员、副主任委员和委员的人选，由主席团在代表中提名，提请省人民代表大会全体会议表决，由全体代表的过半数通过。
通过专门委员会组成人员，采用无记名按表决器方式表决。因特殊情况不能或者不宜使用表决器的，可以采用举手方式或者其他方式表决。
过半数 · 「过半数」
-/
def check_0b5ffb63b6d9_40 := moreThanHalf
theorem rule_0b5ffb63b6d9_40 (total yes : Nat) :
    check_0b5ffb63b6d9_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0b5ffb63b6d9_40 6 3, check_0b5ffb63b6d9_40 6 4, check_0b5ffb63b6d9_40 5 3, check_0b5ffb63b6d9_40 5 6, check_0b5ffb63b6d9_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文
第六十条　大会全体会议表决议案、决议、决定及其他事项，由全体代表的过半数通过。
表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_0b5ffb63b6d9_60 := moreThanHalf
theorem rule_0b5ffb63b6d9_60 (total yes : Nat) :
    check_0b5ffb63b6d9_60 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0b5ffb63b6d9_60 6 3, check_0b5ffb63b6d9_60 6 4, check_0b5ffb63b6d9_60 5 3, check_0b5ffb63b6d9_60 5 6, check_0b5ffb63b6d9_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文
第十一条　职工代表大会代表由职工直接选举，可以连选连任。
选举、罢免职工代表，应当召开选举单位全体职工会议，并有三分之二以上职工出席。选举、罢免职工代表的决定，应当经全体职工的过半数通过。
选举职工代表的具体办法由企业工会提出，征求职工意见后，经与企业协商确定。
过半数 · 「过半数」
-/
def check_3d9a3046d31d_11 := moreThanHalf
theorem rule_3d9a3046d31d_11 (total yes : Nat) :
    check_3d9a3046d31d_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3d9a3046d31d_11 6 3, check_3d9a3046d31d_11 6 4, check_3d9a3046d31d_11 5 3, check_3d9a3046d31d_11 5 6, check_3d9a3046d31d_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文
第十二条　企业召开职工代表大会的，职工代表人数按照不少于全体职工人数的百分之五确定，最少不低于三十人；职工代表人数超过一百人的，超出的代表人数由企业与工会协商确定。
数量下限 · 「不低于三十人」
-/
def check_3d9a3046d31d_12 := floorMet 30
theorem rule_3d9a3046d31d_12 (actual : Nat) : check_3d9a3046d31d_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3d9a3046d31d_12 29, check_3d9a3046d31d_12 30, check_3d9a3046d31d_12 31) = (false, true, true) := by decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文
第十五条　职工代表大会每年至少召开一次。职工代表大会全体会议应当有三分之二以上的职工代表出席，方可召开。
职工代表按照基层选举单位组成代表团（组）。职工代表大会可以设主席团，主席团成员由企业工会与职工代表大会各团（组）协商提出候选人名单，经职工代表大会预备会议表决通过。主席团成员中，工人、技术人员、基层管理人员不少于百分之五十。
遇有重大事项，经企业工会、企业经营者或者三分之一以上职工代表提议，可以临时召开职工代表大会。
比例下限 · 「三分之二以上」
-/
def check_3d9a3046d31d_15 := fractionMin 2 3
theorem rule_3d9a3046d31d_15 (total part : Nat) :
    check_3d9a3046d31d_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_3d9a3046d31d_15 3 1, check_3d9a3046d31d_15 3 2, check_3d9a3046d31d_15 3 3, check_3d9a3046d31d_15 0 0, check_3d9a3046d31d_15 3 4) =
    (false, true, true, false, false) := by decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文
第十七条　职工代表大会选举和表决相关事项，采用无记名投票的方式分项表决，经全体职工代表或者全体职工的过半数通过。
过半数 · 「过半数」
-/
def check_3d9a3046d31d_17 := moreThanHalf
theorem rule_3d9a3046d31d_17 (total yes : Nat) :
    check_3d9a3046d31d_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3d9a3046d31d_17 6 3, check_3d9a3046d31d_17 6 4, check_3d9a3046d31d_17 5 3, check_3d9a3046d31d_17 5 6, check_3d9a3046d31d_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文
第二十七条　区域性、行业性职工代表大会的职工代表人数和构成，由区域、行业工会与区域、行业内企业协商确定，并根据实际设立选区，组织职工民主选举产生职工代表。
区域性、行业性职工代表大会的职工代表总数不得少于三十人，其中企业经营管理者不得超过百分之二十，一线职工不得少于百分之五十。
数量下限 · 「不得少于三十人」
-/
def check_3d9a3046d31d_27 := floorMet 30
theorem rule_3d9a3046d31d_27 (actual : Nat) : check_3d9a3046d31d_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3d9a3046d31d_27 29, check_3d9a3046d31d_27 30, check_3d9a3046d31d_27 31) = (false, true, true) := by decide

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文
第十五条　应聘辅警应当具备以下基本条件：
（一）具有中华人民共和国国籍；
（二）拥护中华人民共和国宪法，拥护中国共产党领导和社会主义制度；
（三）年满十八周岁；
（四）道德品行良好，遵守法律、法规；
（五）具有大专以上文化程度以及履行岗位职责所需的身体条件、心理素质、工作能力、专业资格或者专门技能；
（六）国家和本省规定的其他条件。
年满周岁 · 「年满十八周岁」
-/
def check_1f63e24732fc_15 := floorMet 18
theorem rule_1f63e24732fc_15 (actual : Nat) : check_1f63e24732fc_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_1f63e24732fc_15 17, check_1f63e24732fc_15 18, check_1f63e24732fc_15 19) = (false, true, true) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第三十一条　规划和新建村镇、开发区、厂矿、学校和货物集散地、大型商业网点、农贸市场等公共场所与公路用地边界外缘的距离应当符合下列标准，并避免在公路两侧对应进行，防止造成公路街道化，影响公路的运行安全与畅通：
（一）国道、省道不少于200米；
（二）县道不少于100米；
（三）乡道不少于50米。
数量下限 · 「不少于200米」
-/
def check_d41770e9370c_31 := floorMet 200
theorem rule_d41770e9370c_31 (actual : Nat) : check_d41770e9370c_31 actual = true ↔ 200 - actual = 0 :=
  floor_gap 200 actual
example : (check_d41770e9370c_31 199, check_d41770e9370c_31 200, check_d41770e9370c_31 201) = (false, true, true) := by decide

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文
第五十条　养老服务机构或者个人骗取补贴、补助、奖励的，由县级以上人民政府民政部门责令追回，并处骗取补贴、补助、奖励数额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_0fd56186d8c8_50 := scaledBand 1 3
theorem rule_0fd56186d8c8_50 (base paid : Nat) :
    check_0fd56186d8c8_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0fd56186d8c8_50 101 100, check_0fd56186d8c8_50 101 101, check_0fd56186d8c8_50 101 303, check_0fd56186d8c8_50 101 304, check_0fd56186d8c8_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十六条　违反本条例第三十八条规定，侵占、损毁或者擅自移动农作物病虫害监测设备设施的，由县级以上农业农村主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并可处五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下罚款」
-/
def check_d9e6a14006ed_66 := ceilingMet 5000000
theorem rule_d9e6a14006ed_66 (actual : Nat) : check_d9e6a14006ed_66 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_d9e6a14006ed_66 4999999, check_d9e6a14006ed_66 5000000, check_d9e6a14006ed_66 5000001) = (true, true, false) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文
第二十九条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f96c7ddec92d_29 := moreThanHalf
theorem rule_f96c7ddec92d_29 (total yes : Nat) :
    check_f96c7ddec92d_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f96c7ddec92d_29 6 3, check_f96c7ddec92d_29 6 4, check_f96c7ddec92d_29 5 3, check_f96c7ddec92d_29 5 6, check_f96c7ddec92d_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文
第四十三条　列入省人大常委会会议议程的地方性法规案，应当在常委会会议后将地方性法规草案及其起草说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当予以反馈。
数量下限 · 「不少于二十日」
-/
def check_f96c7ddec92d_43 := floorMet 20
theorem rule_f96c7ddec92d_43 (actual : Nat) : check_f96c7ddec92d_43 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_f96c7ddec92d_43 19, check_f96c7ddec92d_43 20, check_f96c7ddec92d_43 21) = (false, true, true) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文
第四十六条　地方性法规草案修改稿经省人大常委会会议审议，意见基本一致的，由法制委员会根据省人大常委会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请省人大常委会全体会议表决，由省人大常委会全体组成人员的过半数通过。
地方性法规草案表决稿交付省人大常委会全体会议表决前，主任会议根据常委会会议审议的情况，可以决定对个别意见分歧较大的重要条款进行单独表决，并根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_f96c7ddec92d_46 := moreThanHalf
theorem rule_f96c7ddec92d_46 (total yes : Nat) :
    check_f96c7ddec92d_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f96c7ddec92d_46 6 3, check_f96c7ddec92d_46 6 4, check_f96c7ddec92d_46 5 3, check_f96c7ddec92d_46 5 6, check_f96c7ddec92d_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文
第五十八条　报请批准地方性法规和自治条例、单行条例，报请批准机关应当向省人大常委会提交书面报告、法规文本及其说明和必要的参阅资料。
报请批准的地方性法规和自治条例、单行条例，由法制委员会提出审查意见并向主任会议汇报，由主任会议决定列入省人大常委会会议议程。
报请批准的地方性法规和自治条例、单行条例，经省人大常委会会议审查后，由法制委员会进行统一审议，向省人大常委会提出审查结果报告和批准或者不予批准的决定草案，由主任会议提请省人大常委会全体会议表决，由省人大常委会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_f96c7ddec92d_58 := moreThanHalf
theorem rule_f96c7ddec92d_58 (total yes : Nat) :
    check_f96c7ddec92d_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f96c7ddec92d_58 6 3, check_f96c7ddec92d_58 6 4, check_f96c7ddec92d_58 5 3, check_f96c7ddec92d_58 5 6, check_f96c7ddec92d_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文
第十条　县乡两级人民代表大会代表的名额，按照下列规定确定：
（一）不设区的市、市辖区、县、自治县的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名。
（二）乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
按照前款规定的不设区的市、市辖区、县、自治县、乡、镇人民代表大会的代表名额基数与按人口数增加的代表数相加即为本级人民代表大会的代表总名额。
聚居的少数民族多或者人口居住分散的县、自治县、乡、镇，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
本行政区域内总人口数按常住人口数计算。
数量上限 · 「不得超过四百五十名」
-/
def check_0c99e12c1a6d_10 := ceilingMet 450
theorem rule_0c99e12c1a6d_10 (actual : Nat) : check_0c99e12c1a6d_10 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_0c99e12c1a6d_10 449, check_0c99e12c1a6d_10 450, check_0c99e12c1a6d_10 451) = (true, true, false) := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文
第二十三条　选民登记按选区进行。年满十八周岁选民年龄的计算，以所在地区的选举日为标准。出生日期以户口簿或者居民身份证记载的时间为准。
年满周岁 · 「年满十八周岁」
-/
def check_0c99e12c1a6d_23 := floorMet 18
theorem rule_0c99e12c1a6d_23 (actual : Nat) : check_0c99e12c1a6d_23 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_0c99e12c1a6d_23 17, check_0c99e12c1a6d_23 18, check_0c99e12c1a6d_23 19) = (false, true, true) := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文
第四十四条　选民在选举期间外出，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。选民是文盲或者因残疾不能写选票的，可以委托其信任的人代写。
数量上限 · 「不得超过三人」
-/
def check_0c99e12c1a6d_44 := ceilingMet 3
theorem rule_0c99e12c1a6d_44 (actual : Nat) : check_0c99e12c1a6d_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_0c99e12c1a6d_44 2, check_0c99e12c1a6d_44 3, check_0c99e12c1a6d_44 4) = (true, true, false) := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文
第五十四条　表决罢免要求，由不设区的市、市辖区、县、自治县人民代表大会常务委员会派有关负责人员主持。
罢免县乡两级人民代表大会的代表采用无记名投票的表决方式，须经原选区过半数的选民通过。
不设区的市、市辖区、县、自治县人民代表大会的代表被罢免后，由代表资格审查委员会报本级人民代表大会常务委员会，由本级人民代表大会常务委员会予以公告；乡、镇人民代表大会的代表被罢免后，由代表资格审查委员会报本级人民代表大会主席团，由本级人民代表大会主席团予以公告。
过半数 · 「过半数」
-/
def check_0c99e12c1a6d_54 := moreThanHalf
theorem rule_0c99e12c1a6d_54 (total yes : Nat) :
    check_0c99e12c1a6d_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c99e12c1a6d_54 6 3, check_0c99e12c1a6d_54 6 4, check_0c99e12c1a6d_54 5 3, check_0c99e12c1a6d_54 5 6, check_0c99e12c1a6d_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文
第三十三条　土地权属界线核定后，符合登记要求的，自然资源和规划主管部门应当在登记申请人所在地和土地所在地的乡镇人民政府办公场所张贴公告，并告知乡镇人民政府予以确认，公告时间不得少于15日。公告地登记部门应当将公告同时在市、县、自治县人民政府指定的媒体或者政府门户网站上刊登。
公告应当包括下列内容：
（一）登记申请人的名称、地址；
（二）拟准予登记的土地权属性质、面积、核定的权属界线、四至；
（三）他人提出异议的期限、方式、事实、理由和证据；
（四）受理异议的机关；
（五）其他事项。
数量下限 · 「不得少于15日」
-/
def check_21ef2179a007_33 := floorMet 15
theorem rule_21ef2179a007_33 (actual : Nat) : check_21ef2179a007_33 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_21ef2179a007_33 14, check_21ef2179a007_33 15, check_21ef2179a007_33 16) = (false, true, true) := by decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文
第四十三条　土地权属争议经调解达不成协议的，乡镇人民政府应当自受理土地权属争议之日起6个月内提出调查处理意见或者作出处理决定；土地权属争议调处机构应当自受理土地权属争议之日起6个月内提出调查处理意见，报同级人民政府作出争议处理决定书。
在规定时间内不能提出调查处理意见或者作出处理决定的，经乡镇人民政府或者土地权属争议调处机构的主要负责人批准，可以适当延长，但延长时间最长不得超过6个月。
数量上限 · 「最长不得超过6个月」
-/
def check_21ef2179a007_43 := ceilingMet 6
theorem rule_21ef2179a007_43 (actual : Nat) : check_21ef2179a007_43 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_21ef2179a007_43 5, check_21ef2179a007_43 6, check_21ef2179a007_43 7) = (true, true, false) := by decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文
第二十七条　供水单位因工程施工、设施检修等原因确需停止供水或者降压供水的，应当经市、县、自治县人民政府水行政主管部门批准并提前二十四小时通知用户；因发生灾害或者紧急事故未能提前通知的，应当在抢修的同时通知用户，尽快恢复正常供水，并报告市、县、自治县人民政府水行政主管部门。
连续超过二十四小时不能恢复正常供水的，除通知用户外，供水单位还应当向市、县、自治县人民政府水行政主管部门报告，并采取应急供水措施，保证居民基本生活用水的需要。
提前量 · 「提前二十四小时」
-/
def check_f50b929bac03_27 := leadDifference 24
theorem rule_f50b929bac03_27 (actual : Nat) : check_f50b929bac03_27 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_f50b929bac03_27 23, check_f50b929bac03_27 24, check_f50b929bac03_27 25) = (-1, 0, 1) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第十三条　城市主要道路和公共场所上空未经依法批准不得新建架空管线设施。违反规定的，责令限期改正，可以处二万元以下的罚款。
新建、改建、扩建的道路，应当按照规划逐步将管线设施纳入地下管廊或者改为地下管道；废弃的杆、管、箱等设施，产权单位应当及时清除。
罚款上限 · 「二万元以下的罚款」
-/
def check_062b51c15ee9_13 := ceilingMet 2000000
theorem rule_062b51c15ee9_13 (actual : Nat) : check_062b51c15ee9_13 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_062b51c15ee9_13 1999999, check_062b51c15ee9_13 2000000, check_062b51c15ee9_13 2000001) = (true, true, false) := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文
第四十六条　凡违反本条例第十四条、第三十条、第四十三条规定的，责令其停止违法行为，恢复原状，并处一千元以下罚款；造成人身伤害或者财产损失的，应当依法承担赔偿责任。法律、行政法规另有规定的，从其规定。
罚款上限 · 「一千元以下罚款」
-/
def check_814bb514de71_46 := ceilingMet 100000
theorem rule_814bb514de71_46 (actual : Nat) : check_814bb514de71_46 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_814bb514de71_46 99999, check_814bb514de71_46 100000, check_814bb514de71_46 100001) = (true, true, false) := by decide

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文
第四十八条　用人单位未按时足额缴纳基本医疗保险费的，由医疗保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由医疗保险费征收机构或者医疗保障行政部门处欠缴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_42f4603e0bfc_48 := scaledBand 1 3
theorem rule_42f4603e0bfc_48 (base paid : Nat) :
    check_42f4603e0bfc_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_42f4603e0bfc_48 101 100, check_42f4603e0bfc_48 101 101, check_42f4603e0bfc_48 101 303, check_42f4603e0bfc_48 101 304, check_42f4603e0bfc_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文
第十六条　失业人员失业前所在单位和本人按规定累计缴费时间满一年不足五年的，领取失业保险金的期限最长为十二个月；累计缴费时间满五年不足十年的，领取失业保险金的期限最长为十八个月；累计缴费时间十年以上的，领取失业保险金的期限最长为二十四个月。重新就业后，再次失业的，缴费时间重新计算，领取失业保险金的期限可以与前次失业应领取而尚未领取的失业保险金的期限合并计算，但是最长不得超过二十四个月。
从业人员于1994年1月1日以前按照国家规定计算的连续工龄或者工作年限，视同缴费年限，与参加失业保险后实际缴费年限合并计算领取失业保险金的期限。
数量上限 · 「最长为十二个月」
-/
def check_5be887f8ce9a_16 := ceilingMet 12
theorem rule_5be887f8ce9a_16 (actual : Nat) : check_5be887f8ce9a_16 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_5be887f8ce9a_16 11, check_5be887f8ce9a_16 12, check_5be887f8ce9a_16 13) = (true, true, false) := by decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文
第二十七条　用人单位未按时足额缴纳失业保险费的，由社会保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由社会保险费征收机构处欠缴数额一倍以上三倍以下的罚款。
用人单位逾期拒不缴纳失业保险费、滞纳金的，由社会保险费征收机构申请人民法院强制执行。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_5be887f8ce9a_27 := scaledBand 1 3
theorem rule_5be887f8ce9a_27 (base paid : Nat) :
    check_5be887f8ce9a_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5be887f8ce9a_27 101 100, check_5be887f8ce9a_27 101 101, check_5be887f8ce9a_27 101 303, check_5be887f8ce9a_27 101 304, check_5be887f8ce9a_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文
第二十八条　以欺诈、伪造证明材料或者其他手段骗取失业保险待遇的，由社会保险行政部门责令退回所骗取的失业保险金，并处骗取金额二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_5be887f8ce9a_28 := scaledBand 2 5
theorem rule_5be887f8ce9a_28 (base paid : Nat) :
    check_5be887f8ce9a_28 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_5be887f8ce9a_28 101 201, check_5be887f8ce9a_28 101 202, check_5be887f8ce9a_28 101 505, check_5be887f8ce9a_28 101 506, check_5be887f8ce9a_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文
第二十八条　用人单位未按照本条例规定按时足额缴纳生育保险费的，由生育保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由生育保险费征收机构处欠缴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_fb8c9920aa3f_28 := scaledBand 1 3
theorem rule_fb8c9920aa3f_28 (base paid : Nat) :
    check_fb8c9920aa3f_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_fb8c9920aa3f_28 101 100, check_fb8c9920aa3f_28 101 101, check_fb8c9920aa3f_28 101 303, check_fb8c9920aa3f_28 101 304, check_fb8c9920aa3f_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第十四条　城镇总体规划应当安排与城镇性质、规模和发展需要相适应的绿化用地面积。城镇建成区绿地率不得低于百分之三十五，绿化覆盖率不得低于百分之四十，人均公园绿地面积不得低于十二平方米，城镇生产绿地面积不得低于城镇建成区总面积的百分之二。
比例下限 · 「不得低于百分之三十五」
-/
def check_aeadc4615c3a_14 := fractionMin 35 100
theorem rule_aeadc4615c3a_14 (total part : Nat) :
    check_aeadc4615c3a_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_aeadc4615c3a_14 100 34, check_aeadc4615c3a_14 100 35, check_aeadc4615c3a_14 100 36, check_aeadc4615c3a_14 0 0, check_aeadc4615c3a_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第十一条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。不具备监测能力的，应当委托有资质的监测机构进行监测。大气污染物的原始监测记录和管理台账保存期限不得少于五年。
生态环境监测机构、实行排污许可管理和其他负有法定监测义务的企业事业单位应当依法建立健全监测数据质量管理制度。
前款规定的监测机构和企业事业单位及其负责人应当对监测数据的真实性、准确性和完整性负责。
数量下限 · 「不得少于五年」
-/
def check_2d7c3fc23df0_11 := floorMet 5
theorem rule_2d7c3fc23df0_11 (actual : Nat) : check_2d7c3fc23df0_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_2d7c3fc23df0_11 4, check_2d7c3fc23df0_11 5, check_2d7c3fc23df0_11 6) = (false, true, true) := by decide

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文
第七条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
适龄儿童、少年、由其父母或者其他法定监护人持本人及儿童、少年的户籍证明，到户籍所在市、县（区）、自治县教育行政部门确定的学校办理入学手续。
跟随父母或者其他法定监护人在非户籍所在地居住的适龄儿童、少年，由其父母或者其他法定监护人持本人及儿童、少年的户籍、居住、就业等证明，到居住地所在市、县（区）、自治县教育行政部门确定的学校办理入学手续。
适龄儿童，少年中的流浪人员、孤儿，在未找到或者未确定监护人前，由救助、收养机构送其入学。
禁止学校以任何名义和方式收取择校费或者与人学挂钩的其他费用。
年满周岁 · 「年满六周岁」
-/
def check_ad1ec645f7f7_7 := floorMet 6
theorem rule_ad1ec645f7f7_7 (actual : Nat) : check_ad1ec645f7f7_7 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_ad1ec645f7f7_7 5, check_ad1ec645f7f7_7 6, check_ad1ec645f7f7_7 7) = (false, true, true) := by decide

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文
第三十七条　学校应当加强体育教学工作，保证学生每天体育锻炼的时间不少于1小时，每年应当组织学生进行身体健康检查，使学生达到义务教育阶段学生体质健康标准。
学校应当有计划地开展音乐、美术、书法、舞蹈等艺术教学活动，培养学生的审美情趣，提高学生的艺术鉴赏能力和艺术实践能力。
数量下限 · 「不少于1小时」
-/
def check_ad1ec645f7f7_37 := floorMet 1
theorem rule_ad1ec645f7f7_37 (actual : Nat) : check_ad1ec645f7f7_37 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ad1ec645f7f7_37 0, check_ad1ec645f7f7_37 1, check_ad1ec645f7f7_37 2) = (false, true, true) := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文
第八条　以家庭承包方式承包农村土地的期限，属于耕地的为30年，属于林地的为30年至70年。家庭承包合同约定的承包期不得少于法定期限；少于法定期限的，应当按照法定期限执行。
以其他方式承包农村土地的期限不得超过30年。
数量上限 · 「不得超过30年」
-/
def check_12f4262db827_8 := ceilingMet 30
theorem rule_12f4262db827_8 (actual : Nat) : check_12f4262db827_8 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_12f4262db827_8 29, check_12f4262db827_8 30, check_12f4262db827_8 31) = (true, true, false) := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文
第十条　下列土地应当用于调整家庭承包的土地或者承包给本集体经济组织新增人口的农户：
（一）集体经济组织依法预留的机动地；
（二）通过依法开垦等方式增加的土地；
（三）承包方依法、自愿交回的土地；
（四）发包方依法收回的土地。
前款规定的土地在未用于调整之前可以其他方式承包，承包期不得超过3年。
数量上限 · 「不得超过3年」
-/
def check_12f4262db827_10 := ceilingMet 3
theorem rule_12f4262db827_10 (actual : Nat) : check_12f4262db827_10 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_12f4262db827_10 2, check_12f4262db827_10 3, check_12f4262db827_10 4) = (true, true, false) := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文
第十四条　以其他方式承包农村土地，其承包方案应当向全体集体经济组织成员公示，公示时间不得少于15日。承包方案应当包括承包土地的名称、坐落、面积、用途及变更、承包方式、承包费用标准及调整和支付方式、承包期限及起止日期、土地承包经营权流转增值收益分配、发包方和承包方的权利义务、违约责任以及其他应当说明的事项。
发包方将农村土地发包给本集体经济组织以外的单位或者个人承包的，应当召开村民会议或者村民代表会议，由本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，并报乡（镇）人民政府批准。村民会议、村民代表会议应当有会议记录，参加会议的村民或者村民代表应当签名。
承包期满后应当依法收回土地。需要继续承包的，应当按照本条第一款和第二款规定的程序办理，本集体经济组织成员在同等条件下享有承包优先权；如再次发包给本集体经济组织以外的单位或者个人的，原承包人在同等条件下享有承包优先权。
数量下限 · 「不得少于15日」
-/
def check_12f4262db827_14 := floorMet 15
theorem rule_12f4262db827_14 (actual : Nat) : check_12f4262db827_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_12f4262db827_14 14, check_12f4262db827_14 15, check_12f4262db827_14 16) = (false, true, true) := by decide

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文
第二十五条　当事人遭受家庭暴力或者面临家庭暴力的现实危险的，可依法向人民法院申请人身安全保护令。
当事人是无民事行为能力人、限制民事行为能力人，或者因受到强制、受到威吓、年老、残疾、重病等原因无法申请人身安全保护令的，其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构可以代为申请。
人民法院受理人身安全保护令申请后，应当依法在七十二小时内作出人身安全保护令或者驳回申请；情况紧急的，应当在二十四小时内作出。
人身安全保护令的有效期不超过六个月，自作出之日起生效。人身安全保护令失效前，申请人可以向人民法院申请撤销、变更或者延长。
人民法院作出人身安全保护令后，应当送达申请人、被申请人、公安机关以及居民委员会、村民委员会等有关组织。人身安全保护令由人民法院执行，公安机关以及居民委员会、村民委员会等应当协助执行。
数量上限 · 「不超过六个月」
-/
def check_e7f397a13336_25 := ceilingMet 6
theorem rule_e7f397a13336_25 (actual : Nat) : check_e7f397a13336_25 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e7f397a13336_25 5, check_e7f397a13336_25 6, check_e7f397a13336_25 7) = (true, true, false) := by decide

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文
第三十六条　企业挪用或者未按照国家规定提取职工教育经费的，由人力资源社会保障行政部门责令改正；逾期不改正的，处以挪用或者未提取金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_b63f335a2243_36 := scaledBand 1 3
theorem rule_b63f335a2243_36 (base paid : Nat) :
    check_b63f335a2243_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_b63f335a2243_36 101 100, check_b63f335a2243_36 101 101, check_b63f335a2243_36 101 303, check_b63f335a2243_36 101 304, check_b63f335a2243_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文
第十条　工会女会员人数在十人以上的用人单位，应当建立工会女职工委员会，在同级工会领导下开展工作；女会员人数不足十人的，应当在工会委员会中设女职工委员。
女职工委员会的委员由同级工会提名，在充分协商的基础上产生，或者提交女职工会员大会或者女职工会员代表大会选举产生，经全体会员或者全体代表的过半数通过，始得当选；并报上级工会备案。
过半数 · 「过半数」
-/
def check_b30070b3e33a_10 := moreThanHalf
theorem rule_b30070b3e33a_10 (total yes : Nat) :
    check_b30070b3e33a_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b30070b3e33a_10 6 3, check_b30070b3e33a_10 6 4, check_b30070b3e33a_10 5 3, check_b30070b3e33a_10 5 6, check_b30070b3e33a_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文
第二十条　基层工会的非专职委员因参加工会会议或者从事工会工作，占用生产或者工作时间每月不超过三个工作日，其工资照发，劳动（工作）量计算及其他待遇不受影响。
数量上限 · 「不超过三个工作日」
-/
def check_b30070b3e33a_20 := ceilingMet 3
theorem rule_b30070b3e33a_20 (actual : Nat) : check_b30070b3e33a_20 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_b30070b3e33a_20 2, check_b30070b3e33a_20 3, check_b30070b3e33a_20 4) = (true, true, false) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第六条　村民委员会决定事项，应当召开村民委员会会议，经村民委员会组成人员过半数同意。
村民委员会会议由主任召集，主任因故不能参加会议时可以委托一位副主任召集。村务监督委员会成员、村民小组长可以列席村民委员会会议。
过半数 · 「过半数」
-/
def check_c0a2890281fb_6 := moreThanHalf
theorem rule_c0a2890281fb_6 (total yes : Nat) :
    check_c0a2890281fb_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c0a2890281fb_6 6 3, check_c0a2890281fb_6 6 4, check_c0a2890281fb_6 5 3, check_c0a2890281fb_6 5 6, check_c0a2890281fb_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第九条　村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前十日通知村民，公告会议议题，张贴或者印发会议有关材料；遇有特殊情况的，可以临时通知村民。
村民会议每年至少召开一次。村民居住分散、交通不便的村或者人数过多、难于集中的村，村民会议可以视情况分片召开。
召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过。
召开村民会议，根据需要可以邀请驻本村的企业、事业单位和群众组织派代表列席。
提前量 · 「提前十日」
-/
def check_c0a2890281fb_9 := leadDifference 10
theorem rule_c0a2890281fb_9 (actual : Nat) : check_c0a2890281fb_9 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_c0a2890281fb_9 9, check_c0a2890281fb_9 10, check_c0a2890281fb_9 11) = (-1, 0, 1) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第十二条　村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表的三分之一以上。新一届村民代表，应当在新一届村民选举委员会产生前推选产生。
村民代表由村民按每五户至十五户推选一人，或者由各村民小组推选若干人，不得少于二十人。按户推选村民代表的，可以自愿联户推选，也可以按住地划户推选，由村民委员会组织推选；村民小组推选村民代表的，应当召开村民小组会议推选。村民代表的具体人数及妇女村民代表的名额和推选办法，由村民会议决定。村民委员会应当将推选产生的村民代表名单公布，由乡镇人民政府颁发村民代表证书。
村民代表的任期与村民委员会成员的任期相同，可以连选连任，任何组织和个人不得指定、委派或者撤换。
村民代表应当向其推选户或者村民小组负责，接受村民监督。
数量下限 · 「不得少于二十人」
-/
def check_c0a2890281fb_12 := floorMet 20
theorem rule_c0a2890281fb_12 (actual : Nat) : check_c0a2890281fb_12 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c0a2890281fb_12 19, check_c0a2890281fb_12 20, check_c0a2890281fb_12 21) = (false, true, true) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第十四条　村民代表会议由村民委员会召集，每季度召开一次。有五分之一以上的村民代表提议的，应当召集村民代表会议。村民委员会可以根据需要召集村民代表会议。
村民委员会应当在村民代表会议召开三日前，将会议讨论的事项通知村民代表，并视情况需要予以公告。村民代表应当就会议讨论事项在会前征求所代表的村民的意见，并在村民代表会议上如实反映。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
驻本村的各级人民代表大会代表、企事业单位和农村基层组织的负责人，不是村民代表的，可以列席村民代表会议，发表意见。
过半数 · 「过半数」
-/
def check_c0a2890281fb_14 := moreThanHalf
theorem rule_c0a2890281fb_14 (total yes : Nat) :
    check_c0a2890281fb_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c0a2890281fb_14 6 3, check_c0a2890281fb_14 6 4, check_c0a2890281fb_14 5 3, check_c0a2890281fb_14 5 6, check_c0a2890281fb_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第十九条　村民小组会议由本村民小组十八周岁以上的村民组成。
召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
村民小组会议由村民小组长召集，可以邀请村民委员会成员列席。
过半数 · 「过半数」
-/
def check_c0a2890281fb_19 := moreThanHalf
theorem rule_c0a2890281fb_19 (total yes : Nat) :
    check_c0a2890281fb_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c0a2890281fb_19 6 3, check_c0a2890281fb_19 6 4, check_c0a2890281fb_19 5 3, check_c0a2890281fb_19 5 6, check_c0a2890281fb_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第二十五条　村务公开一般采用张榜公布的形式；确实难以张榜公布的，也可以采用向村民会议或者村民代表会议报告、通过有线广播或者现代信息技术手段进行公告等形式予以公开。公布的期限不得少于十五日。
公开涉及财务和费用的事项，必须采用张榜公布的形式，必要时还应当同时采取其他形式。
村民委员会应当在本村室外醒目的地方建立固定的村务公开栏。
数量下限 · 「不得少于十五日」
-/
def check_c0a2890281fb_25 := floorMet 15
theorem rule_c0a2890281fb_25 (actual : Nat) : check_c0a2890281fb_25 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_c0a2890281fb_25 14, check_c0a2890281fb_25 15, check_c0a2890281fb_25 16) = (false, true, true) := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文
第三十三条　违反本办法，在二十五度以上陡坡地和二十度以上直接面向水库集水区的荒坡地开垦种植农作物，或者在禁止开垦、开发的植物保护带内开垦、开发的，由县级以上水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，可以对个人处每平方米二元以下的罚款、对单位处每平方米十元以下的罚款。
罚款上限 · 「二元以下的罚款」
-/
def check_1a0fea2e80a9_33 := ceilingMet 200
theorem rule_1a0fea2e80a9_33 (actual : Nat) : check_1a0fea2e80a9_33 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_1a0fea2e80a9_33 199, check_1a0fea2e80a9_33 200, check_1a0fea2e80a9_33 201) = (true, true, false) := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文
第三十六条　水土保持技术服务单位违反本办法第三十条规定的，由县级以上水行政主管部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，处五万元以下的罚款；情节严重的，由水行政主管部门列入不良行为记录名单，并向社会公布。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_1a0fea2e80a9_36 := scaledBand 1 3
theorem rule_1a0fea2e80a9_36 (base paid : Nat) :
    check_1a0fea2e80a9_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1a0fea2e80a9_36 101 100, check_1a0fea2e80a9_36 101 101, check_1a0fea2e80a9_36 101 303, check_1a0fea2e80a9_36 101 304, check_1a0fea2e80a9_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文
第三十三条　违法擅自改变海域用途的，由县级以上人民政府自然资源和规划主管部门责令限期改正，没收违法所得，并按照下列规定处以罚款：
（一）擅自将非填海用途改为填海或者非围海用途改为围海的，处非法改变海域用途期间内该海域面积应缴纳的海域使用金十倍以上十五倍以下的罚款；
（二）擅自将海域用途作其他改变的，处非法改变海域用途期间内该海域面积应缴纳的海域使用金五倍以上十五倍以下的罚款。
倍数罚款 · 「十倍以上十五倍以下的罚款」
-/
def check_8cd26a304bbc_33 := scaledBand 10 15
theorem rule_8cd26a304bbc_33 (base paid : Nat) :
    check_8cd26a304bbc_33 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 5 * base :=
  scaled_offset 10 15 base paid (by decide)
example : (check_8cd26a304bbc_33 101 1009, check_8cd26a304bbc_33 101 1010, check_8cd26a304bbc_33 101 1515, check_8cd26a304bbc_33 101 1516, check_8cd26a304bbc_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文
第三十三条　经营者违反国家法律、法规和本办法，侵害消费者合法权益的，国家法律、法规对处罚机关和处罚方式有规定的，依照法律、法规的规定执行。
违反本办法第八条、第十三条规定的，由工商行政管理部门责令改正，并视情节给予警告、没收违法所得、处以违法所得1倍以上5倍以下的罚款，没有违法所得的，处以1万元以下的罚款。
倍数罚款 · 「1倍以上5倍以下的罚款」
-/
def check_f748abf5ed92_33 := scaledBand 1 5
theorem rule_f748abf5ed92_33 (base paid : Nat) :
    check_f748abf5ed92_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_f748abf5ed92_33 101 100, check_f748abf5ed92_33 101 101, check_f748abf5ed92_33 101 505, check_f748abf5ed92_33 101 506, check_f748abf5ed92_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第二十一条　国道、省道穿越城镇的路段，有条件的应当设置中心隔离设施、交通信号灯、照明、机动车与非机动车隔离栏等道路交通安全设施。
设有中心隔离设施的公路，确有需要设置缺口的，间隔不得少于500米。
数量下限 · 「不得少于500米」
-/
def check_e83476478a4d_21 := floorMet 500
theorem rule_e83476478a4d_21 (actual : Nat) : check_e83476478a4d_21 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_e83476478a4d_21 499, check_e83476478a4d_21 500, check_e83476478a4d_21 501) = (false, true, true) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第四十一条　驾驶非机动车应当遵守下列规定：
（一）自行车只准搭载1名12周岁以下的未成年人；搭载学龄前儿童的，应当使用安全座椅。
（二）12周岁以上的未成年人驾驶自行车或者16周岁以上的未成年人驾驶电动自行车，不得搭载人员。
（三）电动自行车驾驶人应当携带行驶证。
（四）电动自行车搭载人数不得超过1人。
（五）驾驶电动自行车不得故意遮挡、污损或者不按规定安装号牌。
数量上限 · 「不得超过1人」
-/
def check_e83476478a4d_41 := ceilingMet 1
theorem rule_e83476478a4d_41 (actual : Nat) : check_e83476478a4d_41 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e83476478a4d_41 0, check_e83476478a4d_41 1, check_e83476478a4d_41 2) = (true, true, false) := by decide

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文
第八条　在野生动物重要栖息地实施追逐、惊扰、随意投食、制造高分贝噪声、闪烁射灯等干扰野生动物生息繁衍行为的，由市、县、自治县人民政府野生动物保护主管部门责令停止违法行为，并处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_a98e0f40762a_8 := ceilingMet 100000
theorem rule_a98e0f40762a_8 (actual : Nat) : check_a98e0f40762a_8 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_a98e0f40762a_8 99999, check_a98e0f40762a_8 100000, check_a98e0f40762a_8 100001) = (true, true, false) := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文
第五十九条　被审计单位及其主要负责人和负有直接责任的主管人员以及其他直接责任人员违反审计法及其实施条例和本条例的规定，拒绝、拖延提供与财政收支、财务收支有关资料的，或者拒绝、阻碍审计检查的，或者提供的资料严重不真实、不完整的，或者转移、隐匿、篡改、毁弃、谎报与财政、财务收支有关的资料和数据信息的，或者未对本单位提供资料的真实性和完整性作出书面承诺的，由审计机关责令改正，通报批评，给予警告；拒不改正的，对被审计单位处以5万元以下的罚款；对被审计单位主要负责人和负有直接责任的主管人员以及其他直接责任人员处以2万元以下的罚款，并可建议有关部门和单位予以问责、给予处分；构成犯罪的，依法追究刑事责任。
罚款上限 · 「5万元以下的罚款」
-/
def check_c1ad6430e66b_59 := ceilingMet 5000000
theorem rule_c1ad6430e66b_59 (actual : Nat) : check_c1ad6430e66b_59 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c1ad6430e66b_59 4999999, check_c1ad6430e66b_59 5000000, check_c1ad6430e66b_59 5000001) = (true, true, false) := by decide

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文
第十六条　每年1月1日至9月30日为兵役登记时间。
凡每年12月31日前年满18周岁的男性公民，应当在本条例规定的时间内，携带本人居民身份证、学历证明、工作证、单位证明到户籍所在地兵役登记站依法进行兵役登记，领取公民兵役登记证。
已领取公民兵役登记证的适龄公民，应当到户籍所在地兵役登记站进行验核，或者委托家庭成员代为验核。
年满周岁 · 「年满18周岁」
-/
def check_01ae8465a5f7_16 := floorMet 18
theorem rule_01ae8465a5f7_16 (actual : Nat) : check_01ae8465a5f7_16 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_01ae8465a5f7_16 17, check_01ae8465a5f7_16 18, check_01ae8465a5f7_16 19) = (false, true, true) := by decide

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文
第二十七条　临时进境文物在海南自由贸易港内滞留时间满六个月，需要延长期限的，携运人应当在期限届满十个工作日前向文物进出境审核机构书面申请延期复出境，每次延期不得超过六个月。滞留时间每累计满二年再次申请延期复出境的，携运人应当在期限届满十个工作日前向文物进出境审核机构申请办理实物审核手续。
未按照规定申请延期复出境的临时进境文物，再次出境时依照文物出境审核标准和程序进行审核。
海南自由贸易港封关运作后，文物进境备案审核另有规定的从其规定。
数量上限 · 「不得超过六个月」
-/
def check_de2f62edfbfe_27 := ceilingMet 6
theorem rule_de2f62edfbfe_27 (actual : Nat) : check_de2f62edfbfe_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_de2f62edfbfe_27 5, check_de2f62edfbfe_27 6, check_de2f62edfbfe_27 7) = (true, true, false) := by decide

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文
第六条　任何组织或者个人发现不利于未成年人身心健康或者侵犯未成年人合法权益的情形，都有权劝阻、制止或者向公安、民政、教育等部门提出检举、控告。
国家机关、村（居）民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人遭受或者疑似遭受侵害或者面临其他危险，有下列情形之一的，应当立即向公安、民政、教育等有关部门报告：
（一）未成年人的生殖器官或者隐私部位遭受或者疑似遭受非正常损伤的；
（二）不满十四周岁的女性未成年人遭受或者疑似遭受性侵害、怀孕、流产的；
（三）十四周岁以上女性未成年人遭受或者疑似遭受性侵害，遭受或者疑似遭受性侵害所致怀孕、流产的；
（四）未成年人身体存在多处损伤、严重营养不良、意识不清，存在或者疑似存在受到家庭暴力、欺凌、虐待、殴打或者被人麻醉等情形的；
（五）未成年人因自杀、自残、工伤、中毒、被人麻醉、殴打等非正常原因导致伤残、死亡的；
（六）未成年人吸食、注射毒品的；
（七）未成年人被遗弃或者长期处于无人照料状态的；
（八）未成年人来源不明、失踪或者被拐卖、收买的；
（九）未成年人被组织乞讨的；
（十）其他未成年人遭受或者疑似遭受侵害或者面临危险情形的。
涉及未成年人检举、控告或者报告等的处理，实行首接负责制。有关部门接到检举、控告或者报告后，对属于本部门职责范围内的事项应当及时处理，属于其他部门职责范围内的应当依法及时移交，情况紧急的应当先行妥善处置。处理结果应当以适当方式告知相关单位和人员。
未满周岁 · 「不满十四周岁」
-/
def check_211c1696d7b9_6 := younger 14
theorem rule_211c1696d7b9_6 (actual : Nat) : check_211c1696d7b9_6 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_211c1696d7b9_6 13, check_211c1696d7b9_6 14, check_211c1696d7b9_6 15) = (true, false, false) := by decide

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文
第九条　未成年人的父母或者其他监护人以及其他成年人携带未满四周岁的未成年人乘坐家庭乘用车的，应当配备并正确使用儿童安全座椅；携带未满十二周岁未成年人乘车的，不得安排其乘坐在副驾驶座位。不得将未满十二周岁的未成年人单独留在车内。公安机关交通管理部门发现有违反上述规定行为的，应当责令改正。
未满周岁 · 「未满四周岁」
-/
def check_211c1696d7b9_9 := younger 4
theorem rule_211c1696d7b9_9 (actual : Nat) : check_211c1696d7b9_9 actual = true ↔ 0 < 4 - actual :=
  younger_gap 4 actual
example : (check_211c1696d7b9_9 3, check_211c1696d7b9_9 4, check_211c1696d7b9_9 5) = (true, false, false) := by decide

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文
第十条　学校应当按照国家和本省的规定开展教育教学活动，不得随意增减课程和课时；合理安排未成年学生在校作息时间，保障其休息、娱乐时间，保证未成年学生每天在校期间体育锻炼活动时间不少于一小时；不得统一要求学生在规定的上课时间前到校参加课程教学活动。
数量下限 · 「不少于一小时」
-/
def check_211c1696d7b9_10 := floorMet 1
theorem rule_211c1696d7b9_10 (actual : Nat) : check_211c1696d7b9_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_211c1696d7b9_10 0, check_211c1696d7b9_10 1, check_211c1696d7b9_10 2) = (false, true, true) := by decide

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文
第十二条　注册登记时间不超过十年且在本省申请机动车安全技术检验和排放检验的非营运小型、微型载客汽车，免于进行机动车排放定期检验。注册登记时间十年及以上的非营运小型、微型载客汽车，应当按照规定进行机动车排放定期检验。
对于符合免检条件的车辆，若在免检期限内存在排放超标记录的，应当按照规定进行机动车排放定期检验。
数量上限 · 「不超过十年」
-/
def check_020c32d3a2f5_12 := ceilingMet 10
theorem rule_020c32d3a2f5_12 (actual : Nat) : check_020c32d3a2f5_12 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_020c32d3a2f5_12 9, check_020c32d3a2f5_12 10, check_020c32d3a2f5_12 11) = (true, true, false) := by decide

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文
第十八条　违反本规定第九条第一款规定，生产、销售不符合相关标准的机动车车用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的，由县级以上人民政府市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_020c32d3a2f5_18 := scaledBand 1 5
theorem rule_020c32d3a2f5_18 (base paid : Nat) :
    check_020c32d3a2f5_18 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_020c32d3a2f5_18 101 100, check_020c32d3a2f5_18 101 101, check_020c32d3a2f5_18 101 505, check_020c32d3a2f5_18 101 506, check_020c32d3a2f5_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第四条　在选举日前年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_95be9d924bec_4 := floorMet 18
theorem rule_95be9d924bec_4 (actual : Nat) : check_95be9d924bec_4 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_95be9d924bec_4 17, check_95be9d924bec_4 18, check_95be9d924bec_4 19) = (false, true, true) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第五条　村民委员会选举工作由省人民政府统一部署，各级人民政府分级组织指导。
村民委员会的选举，在村党组织及其上一级党组织的领导下，由村民选举委员会筹备和主持。
因村范围调整需要选举新的村民委员会的，由乡镇人民政府提出，经村民会议讨论同意，报上一级人民政府批准。
村民委员会选举由于特殊原因需要提前或者延期举行的，经村民会议或者村民代表会议讨论同意，由乡镇人民政府报上一级人民政府批准。但提前或者延期选举的时间，不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_95be9d924bec_5 := ceilingMet 3
theorem rule_95be9d924bec_5 (actual : Nat) : check_95be9d924bec_5 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_95be9d924bec_5 2, check_95be9d924bec_5 3, check_95be9d924bec_5 4) = (true, true, false) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第十四条　村民选举委员会的主要职责是：
（一）开展选举的宣传发动工作，确定和培训选举工作人员；
（二）拟订本村选举实施方案，提请村民会议或者村民代表会议决定；
（三）向村民（含外出村民）公布本村选举日、投票时间和地点；
（四）组织选民登记，审查选民资格，公布选民名单，办理委托投票事项；
（五）主持候选人提名工作，审查候选人资格，依法确定、公布候选人名单；
（六）组织和主持投票选举，审核和公布选举结果；
（七）解答和受理村民提出的有关选举方面的咨询和申诉；
（八）主持村民委员会工作移交；
（九）总结和上报选举工作情况，建立选举工作档案；
（十）办理选举工作中的其他事项。
召开村民选举委员会会议，应当有过半数的村民选举委员会成员参加。村民选举委员会议事实行少数服从多数的原则。
村民选举委员会履行职责至上一届村民委员会与新一届村民委员会完成工作移交之日止。
过半数 · 「过半数」
-/
def check_95be9d924bec_14 := moreThanHalf
theorem rule_95be9d924bec_14 (total yes : Nat) :
    check_95be9d924bec_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_95be9d924bec_14 6 3, check_95be9d924bec_14 6 4, check_95be9d924bec_14 5 3, check_95be9d924bec_14 5 6, check_95be9d924bec_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第二十七条　选民以无记名的方式投票。选民对候选人可以表示赞成、反对、弃权，也可以另选他人。
选票应当由选民本人凭选民证领取和填写。选民选举期间外出不能参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票。村民选举委员会应当在选举日的三日前确认并张榜公布委托人和受托人名单，发放委托投票证。每一村民接受委托不得超过三人。候选人不得接受委托投票。接受其他选民委托代为投票的，应当在领票和投票时交验委托投票证。
因特殊原因无法填写选票的村民，可以委托其信任的人按其意愿代为填写。受委托代写人只能为三人代写。无法填写选票的村民名单由村民会议或者村民代表会议讨论决定，在选举日的三日前，与受委托代写人名单一同公布。
禁止未经委托领取、代写他人选票或者代替他人投票。
数量上限 · 「不得超过三人」
-/
def check_95be9d924bec_27 := ceilingMet 3
theorem rule_95be9d924bec_27 (actual : Nat) : check_95be9d924bec_27 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_95be9d924bec_27 2, check_95be9d924bec_27 3, check_95be9d924bec_27 4) = (true, true, false) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第四十四条　村民委员会成员由于终止职务、罢免、辞职等原因造成缺额，人数少于三人或者村民委员会主任缺额的，应当在三个月内进行补选；村民委员会成员人数已足三人，副主任或者委员缺额的，是否补选由村民会议或者村民代表会议决定；妇女成员缺额的，应当补选。
补选村民委员会成员，由村民委员会主持召开村民会议或者村民代表会议，按照本办法规定的选举程序进行。由村民代表会议补选的，应当有三分之二以上的组成人员参加投票，以获得赞成票多的当选，但获得的赞成票不得少于所投票数的二分之一。
村民委员会不主持补选的，由乡镇人民政府责令改正；逾期不改正的，由乡镇人民政府主持补选。
补选的村民委员会成员，其任期到本届村民委员会任期届满时止。
比例下限 · 「三分之二以上」
-/
def check_95be9d924bec_44 := fractionMin 2 3
theorem rule_95be9d924bec_44 (total part : Nat) :
    check_95be9d924bec_44 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_95be9d924bec_44 3 1, check_95be9d924bec_44 3 2, check_95be9d924bec_44 3 3, check_95be9d924bec_44 0 0, check_95be9d924bec_44 3 4) =
    (false, true, true, false, false) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第四十条　违反本规定第二十条，造成森林、林木受到毁坏的，由县级以上人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，并可处毁坏林木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_112288aac7f6_40 := scaledBand 1 5
theorem rule_112288aac7f6_40 (base paid : Nat) :
    check_112288aac7f6_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_112288aac7f6_40 101 100, check_112288aac7f6_40 101 101, check_112288aac7f6_40 101 505, check_112288aac7f6_40 101 506, check_112288aac7f6_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文
第二十五条　违反本规定，擅自移动或者毁坏公示牌的，由县级人民政府林业主管部门责令改正，可以处五百元以下罚款；拒不改正的，由设立单位恢复公示牌，所需费用由违法者承担。根据国家和本省规定已实施综合行政执法管理的，从其规定。
罚款上限 · 「五百元以下罚款」
-/
def check_6da3d22aaf0e_25 := ceilingMet 50000
theorem rule_6da3d22aaf0e_25 (actual : Nat) : check_6da3d22aaf0e_25 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_6da3d22aaf0e_25 49999, check_6da3d22aaf0e_25 50000, check_6da3d22aaf0e_25 50001) = (true, true, false) := by decide

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文
第十三条　强制拆除违法建筑，应当提前5个工作日在现场公告强制拆除决定，告知实施强制拆除的时间、相关依据、当事人的权利和义务等。当事人是公民的，通知本人到场；当事人是法人或者其他组织的，通知其法定代表人、主要负责人到场。当事人拒不到场的，邀请见证人到场，由见证人和行政执法人员在现场笔录上签名或者盖章。实施强制拆除的行政机关应当通知当事人清理有关物品，当事人拒不清理的，应当制作财物清单并由当事人签字确认。当事人不签字的，可以由违法建筑所在地居民委员会、村民委员会确认。实施强制拆除的行政机关应当将财物运送到指定场所，交还当事人，当事人拒绝接收的，依法办理提存。
实施强制拆除应当制作笔录并摄制录像。
提前量 · 「提前5个工作日」
-/
def check_6d3e15d1f6f2_13 := leadDifference 5
theorem rule_6d3e15d1f6f2_13 (actual : Nat) : check_6d3e15d1f6f2_13 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_6d3e15d1f6f2_13 4, check_6d3e15d1f6f2_13 5, check_6d3e15d1f6f2_13 6) = (-1, 0, 1) := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文
第六条　校外托管机构提供托管服务的场所应当符合下列要求：
（一）与危险化学品设施的距离应当符合国家有关规定，不得与生产、经营、储存、使用危险物品的场所在同一座建筑物内；
（二）严禁设置在地下（半地下）室、易燃可燃夹芯彩钢板建筑内；
（三）设有符合紧急疏散要求、标志明显、保持畅通的出口、疏散通道；
（四）门窗严禁设置影响疏散逃生的封闭金属栅栏等障碍物；确需设置防盗、防坠等功能网罩时应当确保易于从内部开启，供疏散逃生使用；
（五）设置在符合房屋结构安全标准的建筑物内；
（六）在活动区、餐饮区和食品加工操作区等安全重点区域应当设置监控设备。视频监控数据在本地或者云端保存期限不少于三十天，并指定专人负责音视频数据保管，做好学生隐私保护；
（七）男女不得混住于同一房间；
（八）其他依法应当符合的条件。
有关校外托管机构场所的楼层设置、人员密度和疏散走道等方面的具体条件由省人民政府制定。
数量下限 · 「不少于三十天」
-/
def check_07ca87ca45ce_6 := floorMet 30
theorem rule_07ca87ca45ce_6 (actual : Nat) : check_07ca87ca45ce_6 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_07ca87ca45ce_6 29, check_07ca87ca45ce_6 30, check_07ca87ca45ce_6 31) = (false, true, true) := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文
第二十七条　可能发生气象灾害时，气象灾害监测有关单位应当增加监测时次；气象主管机构所属气象台站应当组织跨区域预报会商和监测联防，并根据天气变化情况，及时发布灾害性天气警报和气象灾害预警信息。
可能发生台风等重大气象灾害时，气象主管机构应当增加预警信息播发的次数，每天不得少于四次。
数量下限 · 「不得少于四次」
-/
def check_8dff7c4621df_27 := floorMet 4
theorem rule_8dff7c4621df_27 (actual : Nat) : check_8dff7c4621df_27 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_8dff7c4621df_27 3, check_8dff7c4621df_27 4, check_8dff7c4621df_27 5) = (false, true, true) := by decide

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文
第二十九条　破坏或者擅自改变永久基本农田保护区标志的，由县级以上人民政府自然资源主管部门或者农业农村主管部门责令恢复原状，可以处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_64607af8c7d6_29 := ceilingMet 100000
theorem rule_64607af8c7d6_29 (actual : Nat) : check_64607af8c7d6_29 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_64607af8c7d6_29 99999, check_64607af8c7d6_29 100000, check_64607af8c7d6_29 100001) = (true, true, false) := by decide

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文
第三十二条　违反本规定第十五条，占用永久基本农田的单位拒不履行土地开垦义务的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处土地开垦费一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_64607af8c7d6_32 := scaledBand 1 2
theorem rule_64607af8c7d6_32 (base paid : Nat) :
    check_64607af8c7d6_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_64607af8c7d6_32 101 100, check_64607af8c7d6_32 101 101, check_64607af8c7d6_32 101 202, check_64607af8c7d6_32 101 203, check_64607af8c7d6_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第十三条　取得河道采砂权的单位或者个人，应当向县级以上人民政府水行政主管部门申请办理河道采砂许可证。
申请办理河道采砂许可证的单位和个人应当提交开采方案。开采方案包括采砂点经纬度控制点坐标、开采范围平面图与剖面图、开采量、作业时间与方式、采场平整和环境保护措施等内容。
河道采砂许可证有效期不超过一年。
县级以上税务、水务等有关部门应当严格依照有关规定征收河砂资源税费。
数量上限 · 「不超过一年」
-/
def check_b021d08ccdaf_13 := ceilingMet 1
theorem rule_b021d08ccdaf_13 (actual : Nat) : check_b021d08ccdaf_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b021d08ccdaf_13 0, check_b021d08ccdaf_13 1, check_b021d08ccdaf_13 2) = (true, true, false) := by decide

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文
第六条　省级河长、湖长负责组织对其责任范围内河湖的管理保护工作，督促实施河湖管理保护方案，推动和督促建立跨市县协调联动机制，协调和督促解决河湖管理保护中涉及跨市县的上下游、左右岸等重大问题。
省级河长、湖长每半年巡河湖不少于1次。
省级河长、湖长检查、督促负责相应河段、湖区的市县级河长、湖长履职情况。
数量下限 · 「不少于1次」
-/
def check_74a952cfd2f9_6 := floorMet 1
theorem rule_74a952cfd2f9_6 (actual : Nat) : check_74a952cfd2f9_6 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_74a952cfd2f9_6 0, check_74a952cfd2f9_6 1, check_74a952cfd2f9_6 2) = (false, true, true) := by decide

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文
第八条　市县（区）级河长、湖长负责组织对其责任范围内河湖或者河段、湖区的管理保护工作，组织实施河湖管理保护方案，组织、协调本级相关部门解决方案落实中的重大问题，推动和督促建立部门间联动协作机制，协调和督促解决河湖管理保护中涉及跨乡镇的上下游、左右岸等重大问题。
市县（区）级河长、湖长每季度巡河湖不少于1次。
市县（区）级河长、湖长检查、督促负责相应河湖或者河段、湖区的乡、镇、街道级河长、湖长履职情况。
数量下限 · 「不少于1次」
-/
def check_74a952cfd2f9_8 := floorMet 1
theorem rule_74a952cfd2f9_8 (actual : Nat) : check_74a952cfd2f9_8 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_74a952cfd2f9_8 0, check_74a952cfd2f9_8 1, check_74a952cfd2f9_8 2) = (false, true, true) := by decide

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文
第九条　乡、镇、街道级河长、湖长对其责任范围内河湖或者河段、湖区开展日常巡查，处理巡查发现的问题，组织河湖专管员或巡查员等相关人员重点排查侵占河道（湖面）、违法建筑、非法采砂、破坏航道、违法养殖、超标排污等突出问题，制止相关违法行为，并履行相关的报告职责。
乡、镇、街道级河长、湖长每月巡河湖不少于1次。
数量下限 · 「不少于1次」
-/
def check_74a952cfd2f9_9 := floorMet 1
theorem rule_74a952cfd2f9_9 (actual : Nat) : check_74a952cfd2f9_9 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_74a952cfd2f9_9 0, check_74a952cfd2f9_9 1, check_74a952cfd2f9_9 2) = (false, true, true) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第十条　年满十六周岁的未持有《中华人民共和国海员证》或者《船员服务簿》的人员出海作业的，应当向船籍港或者船舶所在地公安边防机关申领《出海船民证》。
年满周岁 · 「年满十六周岁」
-/
def check_6ac0902661c9_10 := floorMet 16
theorem rule_6ac0902661c9_10 (actual : Nat) : check_6ac0902661c9_10 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_6ac0902661c9_10 15, check_6ac0902661c9_10 16, check_6ac0902661c9_10 17) = (false, true, true) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第十五条　申领出海边防证件人员有下列情形之一的，公安边防机关不予办理：
（一）未满十六周岁的；
（二）被判处刑罚尚未执行完毕或者属于刑事案件被告人、犯罪嫌疑人的；
（三）有未了结的民事案件，人民法院决定不准出境的；
（四）因走私、偷越国（边）境等违法行为被处理未满六个月的；
（五）因走私、妨害国（边）境管理犯罪等行为被处理过，其刑罚执行完毕未满三年的；
（六）被吊销出海边防证件未满六个月的；
（七）其他依照国家有关规定不准出境、出海的人员。
已申领出海边防证件的人员在证件有效期间，出现前款情形之一的，公安边防机关应当依据职权阻止相关人员出海，并注销出海边防证件。
未满周岁 · 「未满十六周岁」
-/
def check_6ac0902661c9_15 := younger 16
theorem rule_6ac0902661c9_15 (actual : Nat) : check_6ac0902661c9_15 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_6ac0902661c9_15 15, check_6ac0902661c9_15 16, check_6ac0902661c9_15 17) = (true, false, false) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第三十九条　违反本条例规定，有下列情形之一的,
由公安边防机关对船舶所有人或者负责人及其直接责任人员给予警告，可处以500元以下罚款:
（一）未随船携带出海边防证件的；
（二）出海船舶生产作业人员发生变更未申请办理变更手续的；
（三）出海船舶进出港口、码头或者其他停泊点，未办理进出港边防签证手续的；
（四）出海船舶不在规定的区域和位置停泊、装卸货物和上下人员的。
罚款上限 · 「500元以下罚款」
-/
def check_6ac0902661c9_39 := ceilingMet 50000
theorem rule_6ac0902661c9_39 (actual : Nat) : check_6ac0902661c9_39 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_6ac0902661c9_39 49999, check_6ac0902661c9_39 50000, check_6ac0902661c9_39 50001) = (true, true, false) := by decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文
第三十三条　违反本条例第二十八条第一款规定的，由测绘地理信息主管部门给予警告，责令改正，可以并处二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二十万元以下罚款」
-/
def check_259d9aa9d1dc_33 := ceilingMet 20000000
theorem rule_259d9aa9d1dc_33 (actual : Nat) : check_259d9aa9d1dc_33 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_259d9aa9d1dc_33 19999999, check_259d9aa9d1dc_33 20000000, check_259d9aa9d1dc_33 20000001) = (true, true, false) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文
第三十四条　不正常使用海水养殖池废水处理设施，或者未经环境保护行政主管部门批准拆除、闲置废水处理设施的，由县级以上人民政府环境保护行政主管部门责令限期改正，处应缴纳排污费数额一倍以上三倍以下的罚款。
超标准排放海水养殖废水的，由县级以上人民政府环境保护行政主管部门责令限期治理，处应缴纳排污费数额二倍以上五倍以下的罚款；逾期未完成治理任务的，由县级以上人民政府责令关闭。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_cf28889c0d39_34 := scaledBand 1 3
theorem rule_cf28889c0d39_34 (base paid : Nat) :
    check_cf28889c0d39_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_cf28889c0d39_34 101 100, check_cf28889c0d39_34 101 101, check_cf28889c0d39_34 101 303, check_cf28889c0d39_34 101 304, check_cf28889c0d39_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文
第十八条　现场检查应当按照法定程序实施。执法人员应当主动出示执法证件，人民警察应当出示人民警察证，不得以其他证件代替执法证件实施行政检查。除法律另有规定外，执法人员不得少于两人。
数量下限 · 「不得少于两人」
-/
def check_ea681ae97780_18 := floorMet 2
theorem rule_ea681ae97780_18 (actual : Nat) : check_ea681ae97780_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ea681ae97780_18 1, check_ea681ae97780_18 2, check_ea681ae97780_18 3) = (false, true, true) := by decide

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文
第二条　在本省行政区域内从事湿地保护、利用、修复及相关管理等活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。本省湿地包括红树林地、森林沼泽、灌丛沼泽、沼泽草地、沿海滩涂、内陆滩涂、沼泽地、河流水面、湖泊水面、水库水面、坑塘水面、沟渠和浅海水域等湿地。
本省红树林湿地的保护和管理除适用本条例规定外，还应当依照《海南省红树林保护规定》执行。
数量上限 · 「不超过六米」
-/
def check_5ff4e28f3b90_2 := ceilingMet 6
theorem rule_5ff4e28f3b90_2 (actual : Nat) : check_5ff4e28f3b90_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5ff4e28f3b90_2 5, check_5ff4e28f3b90_2 6, check_5ff4e28f3b90_2 7) = (true, true, false) := by decide

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文
第二十四条　违反本条例第十三条第四款规定，破坏湿地保护监测设施及场地的，市、县、自治县人民政府有关部门应当责令停止违法行为，限期恢复原状，并按设施及场地实际受损价值处一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_5ff4e28f3b90_24 := scaledBand 1 3
theorem rule_5ff4e28f3b90_24 (base paid : Nat) :
    check_5ff4e28f3b90_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5ff4e28f3b90_24 101 100, check_5ff4e28f3b90_24 101 101, check_5ff4e28f3b90_24 101 303, check_5ff4e28f3b90_24 101 304, check_5ff4e28f3b90_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文
第三十五条　违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）安装、使用国家明令淘汰的燃气燃烧器具；
（二）进行危害室内燃气设施安全的装饰、装修等活动；
（三）加热、摔砸、倒卧、曝晒气瓶或者改换气瓶检验标志、漆色；
（四）倾倒燃气残液或者用气瓶相互转充；
（五）在管道燃气设施上牵挂电线、绳索或者晾晒衣物。
罚款上限 · 「十万元以下罚款」
-/
def check_1f668803a248_35 := ceilingMet 10000000
theorem rule_1f668803a248_35 (actual : Nat) : check_1f668803a248_35 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_1f668803a248_35 9999999, check_1f668803a248_35 10000000, check_1f668803a248_35 10000001) = (true, true, false) := by decide

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文
第二十一条　违反本规定，出售、购买、利用、运输、携带、寄递珊瑚礁、砗磲及其制品的，由工商行政管理部门、海洋主管部门或者渔业主管部门按照职责分工没收珊瑚礁或者砗磲及其制品和违法所得，并处珊瑚礁或者砗磲及其制品价值二倍以上十倍以下的罚款；构成犯罪的，依法追究刑事责任。
违法运输、携带、邮寄珊瑚礁、砗磲及其制品进出境的，由海关、检验检疫机构等按照法律、行政法规和国家有关规定处罚。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_d6b24cae87af_21 := scaledBand 2 10
theorem rule_d6b24cae87af_21 (base paid : Nat) :
    check_d6b24cae87af_21 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_d6b24cae87af_21 101 201, check_d6b24cae87af_21 101 202, check_d6b24cae87af_21 101 1010, check_d6b24cae87af_21 101 1011, check_d6b24cae87af_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第三十四条　违反本条例第二十六条规定，挪动、损坏或者改用警示标识的，由省电信管理机构责令改正，可以处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_9cae984094d0_34 := ceilingMet 500000
theorem rule_9cae984094d0_34 (actual : Nat) : check_9cae984094d0_34 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_9cae984094d0_34 499999, check_9cae984094d0_34 500000, check_9cae984094d0_34 500001) = (true, true, false) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第三十条　供电企业依照国家有关规定对用电情况进行检查时，用户应当配合，不得拒绝、阻碍。
供电企业用电检查人员实施现场检查时不得少于两人，并应当出示用电检查证件。检查时，不得妨碍用户的正常生产生活秩序。
供电企业用电检查人员发现用户有窃电行为的，应当予以制止，并制作用电检查笔录，保存证据。必要时，可以依法采取录像、摄影、现场封存窃电装置等方式收集有关证据。
数量下限 · 「不得少于两人」
-/
def check_b939f600d908_30 := floorMet 2
theorem rule_b939f600d908_30 (actual : Nat) : check_b939f600d908_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b939f600d908_30 1, check_b939f600d908_30 2, check_b939f600d908_30 3) = (false, true, true) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第二十四条　勘查许可证有效期最长为三年。需要延续勘查期限的，应当在勘查许可证有效期届满前六十日内向省人民政府自然资源主管部门申请延续。勘查期限可以延续两次，但因勘查取得重大突破确需延长勘查时间的，经省人民政府自然资源主管部门组织评估论证后，可以再延续一次。勘查期限每次延续不得超过两年。
数量上限 · 「最长为三年」
-/
def check_06c0be1e6aae_24 := ceilingMet 3
theorem rule_06c0be1e6aae_24 (actual : Nat) : check_06c0be1e6aae_24 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_06c0be1e6aae_24 2, check_06c0be1e6aae_24 3, check_06c0be1e6aae_24 4) = (true, true, false) := by decide

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文
第二十一条　违反本规定，在红树林自然保护地及其他水鸟重要栖息地内以鸣笛、追赶等方式惊吓野生水禽或者干扰鸟类觅食、繁殖的，由县级以上人民政府林业主管部门或者红树林自然保护地管理机构责令停止违法行为，根据情节轻重，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_81c924884f23_21 := ceilingMet 100000
theorem rule_81c924884f23_21 (actual : Nat) : check_81c924884f23_21 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_81c924884f23_21 99999, check_81c924884f23_21 100000, check_81c924884f23_21 100001) = (true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第三十八条　邮政企业、快递企业应当配备符合国家标准的安全检查设备和视频监控设备，安排具备专门技术和技能的人员对邮件、快件进行安全检查，对物品收寄和邮件、快件处理过程进行影像记录，影像记录保存时间不得少于30日。
邮政企业、快递企业应当在用户在场的情况下，当面验视交寄物品，检查是否属于国家禁止或者限制寄递的物品，以及物品的名称、类别、数量等是否与寄递详情单所填写的内容一致，禁止违反国家有关规定收寄禁止寄递物品或者限制寄递物品。
依照国家规定需要寄件人提供有关书面凭证或者出具身份证明的，邮政企业、快递企业应当要求寄件人提供凭证原件或者出示有效身份证件，核对无误后，方可收寄。
用户拒绝验视、拒不如实填写寄递详情单、拒不提供相应书面凭证或者不按照规定出示有效身份证件的，邮政企业、快递企业不予收寄。
数量下限 · 「不得少于30日」
-/
def check_54f7ec134c97_38 := floorMet 30
theorem rule_54f7ec134c97_38 (actual : Nat) : check_54f7ec134c97_38 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_54f7ec134c97_38 29, check_54f7ec134c97_38 30, check_54f7ec134c97_38 31) = (false, true, true) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十一条　建设单位违反本条例规定，未设置信报箱或者设置未达到国家标准的，由邮政管理部门责令限期改正；逾期未改正的，由邮政管理部门指定其他单位设置信报箱，所需费用由建设单位承担，并可以处所需费用1倍以上2倍以下的罚款。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_54f7ec134c97_51 := scaledBand 1 2
theorem rule_54f7ec134c97_51 (base paid : Nat) :
    check_54f7ec134c97_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_54f7ec134c97_51 101 100, check_54f7ec134c97_51 101 101, check_54f7ec134c97_51 101 202, check_54f7ec134c97_51 101 203, check_54f7ec134c97_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第七条　用人单位与职工方协商签订集体合同，双方参加协商的代表人数应当对等，每方至少三人，具体人数应当由双方协商确定，并各确定一名首席代表。
数量下限 · 「至少三人」
-/
def check_c4ae13643224_7 := floorMet 3
theorem rule_c4ae13643224_7 (actual : Nat) : check_c4ae13643224_7 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c4ae13643224_7 2, check_c4ae13643224_7 3, check_c4ae13643224_7 4) = (false, true, true) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第八条　职工方的协商代表，由本单位的工会推选并公示后产生，首席代表由工会主要负责人或由其书面委托的协商代表担任。尚未建立工会的用人单位，由单位所在地的地方工会或行业工会指导职工民主选举产生，经本单位半数以上的职工同意方可当选，首席代表由协商代表推举产生。
用人单位方的协商代表由本单位法定代表人指派，首席代表由法定代表人或由其书面委托的协商代表担任。
比例下限 · 「半数以上」
-/
def check_c4ae13643224_8 := fractionMin 1 2
theorem rule_c4ae13643224_8 (total part : Nat) :
    check_c4ae13643224_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_c4ae13643224_8 2 0, check_c4ae13643224_8 2 1, check_c4ae13643224_8 2 2, check_c4ae13643224_8 0 0, check_c4ae13643224_8 2 3) =
    (false, true, true, false, false) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第十五条　职工方协商代表有下列情形之一的，经职工方半数以上同意，可以撤销其代表资格：
（一）依法被追究刑事责任的；
（二）未经批准两次不出席协商会议的；
（三）兼任对方协商代表的；
（四）与对方当事人或第三人串通，损害被代表人利益的；
（五）不能胜任其职责或者不能履行其义务的。
用人单位的法定代表人可以依据本条例的规定更换其指派的协商代表。
协商代表空缺，应当按照本条例的规定产生新的代表，并在下一次协商会议召开的五日前通知对方。
比例下限 · 「半数以上」
-/
def check_c4ae13643224_15 := fractionMin 1 2
theorem rule_c4ae13643224_15 (total part : Nat) :
    check_c4ae13643224_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_c4ae13643224_15 2 0, check_c4ae13643224_15 2 1, check_c4ae13643224_15 2 2, check_c4ae13643224_15 0 0, check_c4ae13643224_15 2 3) =
    (false, true, true, false, false) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第二十六条　协商中出现事先未预料的情况或者协商未形成一致意见的，经双方同意可以中止协商。中止的期限一般不超过30日，但双方另有约定的除外。
前款规定的中止期限届满，双方未继续协商的，协商终止。
数量上限 · 「不超过30日」
-/
def check_c4ae13643224_26 := ceilingMet 30
theorem rule_c4ae13643224_26 (actual : Nat) : check_c4ae13643224_26 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_c4ae13643224_26 29, check_c4ae13643224_26 30, check_c4ae13643224_26 31) = (true, true, false) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第四十条　区域性、行业性集体合同草案应当提交区域、行业职工代表大会审议通过；尚未成立区域、行业职工代表大会的，应当经区域、行业三分之二以上用人单位的半数以上职工同意，方获通过。
区域性、行业性集体合同草案应当经区域、行业三分之二以上的用人单位认可。
区域性、行业性集体合同草案依照本条规定，经职工方通过和用人单位认可后，由协商双方首席代表签字，并依照本条例的规定报送劳动行政部门审查。
比例下限 · 「半数以上」
-/
def check_c4ae13643224_40 := fractionMin 1 2
theorem rule_c4ae13643224_40 (total part : Nat) :
    check_c4ae13643224_40 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_c4ae13643224_40 2 0, check_c4ae13643224_40 2 1, check_c4ae13643224_40 2 2, check_c4ae13643224_40 0 0, check_c4ae13643224_40 2 3) =
    (false, true, true, false, false) := by decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文
第十九条　符合办理船舶临时登记条件的，国际船舶登记机构审核后颁发临时证书。
临时船舶所有权登记证书、临时船舶国籍证书的有效期均为一个月。
船舶所有人可以在临时船舶所有权登记证书、临时船舶国籍证书有效期届满前向国际船舶登记机构申请延续，并提交相关证明材料。符合条件的，国际船舶登记机构应当作出准予延续的决定，延续时间最长不得超过一个月。
船舶所有人在临时船舶所有权登记证书、临时船舶国籍证书有效期内可以持国际船舶所有权取得证明材料原件和船舶注销登记证明书，申请办理国际船舶所有权登记和船舶国籍登记。完成国际船舶所有权登记和船舶国籍登记的同时，临时登记终止。
数量上限 · 「最长不得超过一个月」
-/
def check_b4a055744cc3_19 := ceilingMet 1
theorem rule_b4a055744cc3_19 (actual : Nat) : check_b4a055744cc3_19 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b4a055744cc3_19 0, check_b4a055744cc3_19 1, check_b4a055744cc3_19 2) = (true, true, false) := by decide

end LocalLaw.Supplement
