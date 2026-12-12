import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文
第九条　乡、镇人民代表大会举行会议的十日前，应当将开会时间和会议建议议程通知代表。
临时召集的乡、镇人民代表大会会议，不适用前款规定。
乡、镇人民代表大会会议，应当有三分之二以上代表出席才能举行。
比例下限 · 「三分之二以上」
-/
def check_5b8472ceeae1_9 := fractionMin 2 3
theorem rule_5b8472ceeae1_9 (total part : Nat) :
    check_5b8472ceeae1_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_5b8472ceeae1_9 3 1, check_5b8472ceeae1_9 3 2, check_5b8472ceeae1_9 3 3, check_5b8472ceeae1_9 0 0, check_5b8472ceeae1_9 3 4) =
    (false, true, true, false, false) := by decide

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文
第十七条　乡、镇人民代表大会进行选举和通过决议、决定以全体代表的过半数通过。乡、镇人民代表大会通过的决议、决定报上一级人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_5b8472ceeae1_17 := moreThanHalf
theorem rule_5b8472ceeae1_17 (total yes : Nat) :
    check_5b8472ceeae1_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5b8472ceeae1_17 6 3, check_5b8472ceeae1_17 6 4, check_5b8472ceeae1_17 5 3, check_5b8472ceeae1_17 5 6, check_5b8472ceeae1_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文
第二十七条　乡、镇人民代表大会主席团会议议定事项，以主席团成员的过半数通过。
过半数 · 「过半数」
-/
def check_5b8472ceeae1_27 := moreThanHalf
theorem rule_5b8472ceeae1_27 (total yes : Nat) :
    check_5b8472ceeae1_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5b8472ceeae1_27 6 3, check_5b8472ceeae1_27 6 4, check_5b8472ceeae1_27 5 3, check_5b8472ceeae1_27 5 6, check_5b8472ceeae1_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文
第四十五条　原选区选民三十人以上联名，可以向县级的人民代表大会常务委员会书面提出罢免自己选出的代表的要求。
罢免要求应当写明罢免理由。被提出罢免的代表有权在原选区会议上提出申辩意见，也可以书面提出申辩意见。
县级人民代表大会常务委员会应当将选民的罢免要求和被罢免代表的书面申辩意见印发原选区选民。
表决罢免要求，由县级的人民代表大会常务委员会派有关负责人主持或者委托乡、镇人民代表大会主席或者副主席主持。
罢免代表采用无记名投票的表决方式。罢免代表应经原选区选民的过半数通过。
乡、镇人民代表大会代表的职务被罢免的，由主席团予以公告，并报县级的人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_5b8472ceeae1_45 := moreThanHalf
theorem rule_5b8472ceeae1_45 (total yes : Nat) :
    check_5b8472ceeae1_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5b8472ceeae1_45 6 3, check_5b8472ceeae1_45 6 4, check_5b8472ceeae1_45 5 3, check_5b8472ceeae1_45 5 6, check_5b8472ceeae1_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文
第十八条　市人大常委会决定人事任免案，采用无记名投票或者按电子表决器的方式进行逐人表决。表决应当经市人大常委会组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9fe493ce44e8_18 := moreThanHalf
theorem rule_9fe493ce44e8_18 (total yes : Nat) :
    check_9fe493ce44e8_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9fe493ce44e8_18 6 3, check_9fe493ce44e8_18 6 4, check_9fe493ce44e8_18 5 3, check_9fe493ce44e8_18 5 6, check_9fe493ce44e8_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文
第七十二条　撤职案应当写明撤职的对象和理由，并提供有关材料。
撤职案在提请表决前，被提出撤职的人员有权在市人民代表大会常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由市人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d204bd00ac2f_72 := moreThanHalf
theorem rule_d204bd00ac2f_72 (total yes : Nat) :
    check_d204bd00ac2f_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d204bd00ac2f_72 6 3, check_d204bd00ac2f_72 6 4, check_d204bd00ac2f_72 5 3, check_d204bd00ac2f_72 5 6, check_d204bd00ac2f_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文
第十二条　市人大常委会的决议、决定，必须在常委会会议上由常委会全体组成人员的过半数通过。市人大常委会会议通过决议、决定应当采取按电子表决器或者无记名投票的方式表决。
过半数 · 「过半数」
-/
def check_3a216cf20964_12 := moreThanHalf
theorem rule_3a216cf20964_12 (total yes : Nat) :
    check_3a216cf20964_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3a216cf20964_12 6 3, check_3a216cf20964_12 6 4, check_3a216cf20964_12 5 3, check_3a216cf20964_12 5 6, check_3a216cf20964_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文
第七条　常务委员会会议有全体组成人员的过半数出席才能举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_37b178b023ed_7 := moreThanHalf
theorem rule_37b178b023ed_7 (total yes : Nat) :
    check_37b178b023ed_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_37b178b023ed_7 6 3, check_37b178b023ed_7 6 4, check_37b178b023ed_7 5 3, check_37b178b023ed_7 5 6, check_37b178b023ed_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文
第八条　代表大会会议有三分之二以上的代表出席，始得举行。
代表应当出席代表大会会议。因病或者其他特殊原因不能出席会议的，会前应当书面向常务委员会请假；会议期间应当书面向代表团请假，并由代表团书面报大会秘书处批准。
大会秘书处应当向主席团报告代表出席会议的情况和缺席的原因。
比例下限 · 「三分之二以上」
-/
def check_c1021ec9d121_8 := fractionMin 2 3
theorem rule_c1021ec9d121_8 (total part : Nat) :
    check_c1021ec9d121_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_c1021ec9d121_8 3 1, check_c1021ec9d121_8 3 2, check_c1021ec9d121_8 3 3, check_c1021ec9d121_8 0 0, check_c1021ec9d121_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文
第十五条　主席团会议有三分之二以上主席团成员出席，始得举行。
主席团第一次会议由常务委员会主任或者本次会议的秘书长召集并主持，推选主席团常务主席若干人，推选主席团成员若干人分别担任每次全体会议的执行主席，并决定下列事项：
（一）会议日程；
（二）副秘书长的人选；
（三）代表提出议案的截止时间；
（四）需要由主席团第一次会议决定的其他事项。
比例下限 · 「三分之二以上」
-/
def check_c1021ec9d121_15 := fractionMin 2 3
theorem rule_c1021ec9d121_15 (total part : Nat) :
    check_c1021ec9d121_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_c1021ec9d121_15 3 1, check_c1021ec9d121_15 3 2, check_c1021ec9d121_15 3 3, check_c1021ec9d121_15 0 0, check_c1021ec9d121_15 3 4) =
    (false, true, true, false, false) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文
第四十三条　代表大会选举省人民代表大会代表和换届选举市级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_c1021ec9d121_43 := floorMet 2
theorem rule_c1021ec9d121_43 (actual : Nat) : check_c1021ec9d121_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c1021ec9d121_43 1, check_c1021ec9d121_43 2, check_c1021ec9d121_43 3) = (false, true, true) := by decide

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文
第二十条　市人民代表大会常务委员会或者市人民代表大会专门委员会审议代表议案，需要先征求有关机关、组织意见再进行审议的，应当在大会闭会之日起一个月内，将代表议案交由有关机关、组织研究。有关机关、组织应当在大会闭会之日起四个月内，至迟不超过六个月，提出意见。审议代表议案时，应当邀请提出相关议案的代表列席会议，参与审议。
市人民代表大会有关专门委员会提交市人民代表大会常务委员会的议案审议结果的报告，应当包括议案的主要内容、听取和采纳有关机关、组织和提议案人意见的情况、审议意见等内容。必要时可以用附件作详细说明。
数量上限 · 「不超过六个月」
-/
def check_d7a4c312e6e7_20 := ceilingMet 6
theorem rule_d7a4c312e6e7_20 (actual : Nat) : check_d7a4c312e6e7_20 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d7a4c312e6e7_20 5, check_d7a4c312e6e7_20 6, check_d7a4c312e6e7_20 7) = (true, true, false) := by decide

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文
第二十五条　违反本条例规定，不同步修建防空地下室的，由县级以上人民政府人民防空主管部门给予警告，并责令限期修建，可以并处十万元以下的罚款；无法修建的，应当足额缴纳易地建设费。
罚款上限 · 「十万元以下的罚款」
-/
def check_487e52c86d28_25 := ceilingMet 10000000
theorem rule_487e52c86d28_25 (actual : Nat) : check_487e52c86d28_25 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_487e52c86d28_25 9999999, check_487e52c86d28_25 10000000, check_487e52c86d28_25 10000001) = (true, true, false) := by decide

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文
第二十九条　违反本条例，擅自改变人民防空工程主体结构、拆除人民防空设备设施；在危及人民防空工程安全范围内采石、取土、修建地面工程设施或埋设地下管道危害人民防空工程安全和使用效能的；由县级以上人民政府人民防空主管部门对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款，对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
罚款上限 · 「五千元以下的罚款」
-/
def check_487e52c86d28_29 := ceilingMet 500000
theorem rule_487e52c86d28_29 (actual : Nat) : check_487e52c86d28_29 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_487e52c86d28_29 499999, check_487e52c86d28_29 500000, check_487e52c86d28_29 500001) = (true, true, false) := by decide

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文
第九条　建立工会的企业，职工一方协商代表由工会确定，并经职工代表大会或代表团、组长联席会议确认，首席代表由工会主席担任或由工会主席委托职工协商代表担任。委托他人的，应签署委托书。
未建立工会的企业，职工一方协商代表由职工或上一级工会组织、指导职工推举产生，并须得到企业半数以上职工的同意。
企业一方协商代表由企业从经营管理人员中确定，其首席代表由企业法定代表人担任或者委托其他管理人员担任。委托他人的，应签署委托书。
协商双方可以聘请有关专业人员作为顾问参加集体协商。
比例下限 · 「半数以上」
-/
def check_2c095083ca06_9 := fractionMin 1 2
theorem rule_2c095083ca06_9 (total part : Nat) :
    check_2c095083ca06_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_2c095083ca06_9 2 0, check_2c095083ca06_9 2 1, check_2c095083ca06_9 2 2, check_2c095083ca06_9 0 0, check_2c095083ca06_9 2 3) =
    (false, true, true, false, false) := by decide

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文
第十四条　经协商达成一致的集体合同草案应提交职工代表大会或全体职工讨论，必须经全体代表半数以上同意方为通过。未获通过的草案，经双方协商代表重新协商修改，提交职工代表大会或全体职工再次讨论表决。
集体合同经职工代表大会或全体职工讨论通过后，应由协商双方的首席代表签字。
比例下限 · 「半数以上」
-/
def check_2c095083ca06_14 := fractionMin 1 2
theorem rule_2c095083ca06_14 (total part : Nat) :
    check_2c095083ca06_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_2c095083ca06_14 2 0, check_2c095083ca06_14 2 1, check_2c095083ca06_14 2 2, check_2c095083ca06_14 0 0, check_2c095083ca06_14 2 3) =
    (false, true, true, false, false) := by decide

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文
第十八条　集体合同期满或双方约定的终止合同条件出现，该集体合同即行终止。
集体合同期满前，双方应提前三个月进行协商，重新签订集体合同。
提前量 · 「提前三个月」
-/
def check_2c095083ca06_18 := leadDifference 3
theorem rule_2c095083ca06_18 (actual : Nat) : check_2c095083ca06_18 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_2c095083ca06_18 2, check_2c095083ca06_18 3, check_2c095083ca06_18 4) = (-1, 0, 1) := by decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文
第十九条　再生资源回收经营者收购市政公用设施时，应当向出售者索取该市政公用设施产权所有者出具的报废证明，并如实登记出售者单位名称、经办人姓名、住址、身份证号码。登记资料保存期限不得少于两年。
出售者不能提供报废证明的，不得收购。
数量下限 · 「不得少于两年」
-/
def check_b32ac3500a45_19 := floorMet 2
theorem rule_b32ac3500a45_19 (actual : Nat) : check_b32ac3500a45_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b32ac3500a45_19 1, check_b32ac3500a45_19 2, check_b32ac3500a45_19 3) = (false, true, true) := by decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文
第二十五条　再生资源回收经营者应当建立收购台账，台账保存期限不得少于两年。
再生资源回收经营者在收购生产性废旧金属时，应当查验出售单位出具的证明和清单，并如实登记。登记内容包括出售单位的名称和经办人的姓名、身份证号码以及物品的名称、数量、规格、新旧程度等。
数量下限 · 「不得少于两年」
-/
def check_b32ac3500a45_25 := floorMet 2
theorem rule_b32ac3500a45_25 (actual : Nat) : check_b32ac3500a45_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b32ac3500a45_25 1, check_b32ac3500a45_25 2, check_b32ac3500a45_25 3) = (false, true, true) := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文
第十九条　地方性法规修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_96651660d287_19 := moreThanHalf
theorem rule_96651660d287_19 (total yes : Nat) :
    check_96651660d287_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_96651660d287_19 6 3, check_96651660d287_19 6 4, check_96651660d287_19 5 3, check_96651660d287_19 5 6, check_96651660d287_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文
第三十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决。表决采取按电子表决器或者无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_96651660d287_36 := moreThanHalf
theorem rule_96651660d287_36 (total yes : Nat) :
    check_96651660d287_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_96651660d287_36 6 3, check_96651660d287_36 6 4, check_96651660d287_36 5 3, check_96651660d287_36 5 6, check_96651660d287_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文
第四十五条　地方性法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过，并由常务委员会发布公告，予以公布。
市人民代表大会常务委员会对地方性法规作出的解释，在十日内报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_96651660d287_45 := moreThanHalf
theorem rule_96651660d287_45 (total yes : Nat) :
    check_96651660d287_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_96651660d287_45 6 3, check_96651660d287_45 6 4, check_96651660d287_45 5 3, check_96651660d287_45 5 6, check_96651660d287_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第二十一条　城乡规划报送审批前，组织编制机关应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。城市总体规划、镇总体规划、乡规划和村庄规划的公告时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_f61218c63b89_21 := floorMet 30
theorem rule_f61218c63b89_21 (actual : Nat) : check_f61218c63b89_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f61218c63b89_21 29, check_f61218c63b89_21 30, check_f61218c63b89_21 31) = (false, true, true) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第四十三条　选址意见书有效期为二年。需要延期的，应当在期满前三十日内向原核发机关申请延期，经批准可以延期一次，期限不得超过一年。在规定期限内未能取得建设项目批准、核准或者备案文件的，选址意见书自行失效。
未按照本条例规定取得选址意见书或者选址意见书过期的，有关部门不得批准或者核准建设项目。
数量上限 · 「不得超过一年」
-/
def check_f61218c63b89_43 := ceilingMet 1
theorem rule_f61218c63b89_43 (actual : Nat) : check_f61218c63b89_43 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f61218c63b89_43 0, check_f61218c63b89_43 1, check_f61218c63b89_43 2) = (true, true, false) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第四十七条　建设用地规划许可证有效期为二年。需要延期的，应当在期满前三十日内向核发机关申请延期，经批准可以延期一次，期限不得超过一年。未能取得延期批准或者在规定的期限内未取得批准用地文件的，建设用地规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_f61218c63b89_47 := ceilingMet 1
theorem rule_f61218c63b89_47 (actual : Nat) : check_f61218c63b89_47 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f61218c63b89_47 0, check_f61218c63b89_47 1, check_f61218c63b89_47 2) = (true, true, false) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第五十二条　建设工程规划许可证有效期为二年；需要延期的，应当在期满前三十日内向原核发机关申请延期，经批准可以延期一次，期限不得超过一年。未获得延期批准或者在规定的期限内未能取得建设工程施工许可证的，建设工程规划许可证失效。
数量上限 · 「不得超过一年」
-/
def check_f61218c63b89_52 := ceilingMet 1
theorem rule_f61218c63b89_52 (actual : Nat) : check_f61218c63b89_52 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f61218c63b89_52 0, check_f61218c63b89_52 1, check_f61218c63b89_52 2) = (true, true, false) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第七十五条　违反本条例规定，城乡规划编制单位有下列行为之一的，由项目所在地市、县人民政府城乡规划主管部门责令限期改正，处以合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，由原发证机关并处责令停业整顿、降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）超越资质等级许可的范围，承揽城乡规划编制业务的；
（二）违反国家、省有关标准编制城乡规划的；
（三）违反上位规划编制城乡规划的；
（四）违反规划条件编制修建性详细规划的。
未依法取得资质证书承揽城乡规划编制工作的，由县级以上人民政府城乡规划主管部门责令停止违法行为，依照前款规定处以罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_f61218c63b89_75 := scaledBand 1 2
theorem rule_f61218c63b89_75 (base paid : Nat) :
    check_f61218c63b89_75 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_f61218c63b89_75 101 100, check_f61218c63b89_75 101 101, check_f61218c63b89_75 101 202, check_f61218c63b89_75 101 203, check_f61218c63b89_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第七十六条　工程设计单位违反本条例规定编制建设工程设计方案和施工图的，由项目所在地城乡规划主管部门责令限期改正，处以合同约定的设计费一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_f61218c63b89_76 := scaledBand 1 2
theorem rule_f61218c63b89_76 (base paid : Nat) :
    check_f61218c63b89_76 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_f61218c63b89_76 101 100, check_f61218c63b89_76 101 101, check_f61218c63b89_76 101 202, check_f61218c63b89_76 101 203, check_f61218c63b89_76 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第二十一条　城市自来水供水企业和自建设施对外供水的企业，应当保持不间断供水，不得擅自停止供水。
由于工程施工、设备维修等原因确需暂停供水的，应当经城市供水行政主管部门批准，并提前24小时通知用户；因发生灾害或者紧急事故，不能提前通知的，应当在抢修的同时，通知用户、及时报告城市供水行政主管部门，并尽快恢复正常供水。
连续36小时不能恢复正常供水的，城市供水企业应当采取应急供水措施，保证居民基本生活用水。
有特殊需求不能中断用水的用户，应当自备贮水设施，并确保用水卫生安全。
提前量 · 「提前24小时」
-/
def check_5134dad0058b_21 := leadDifference 24
theorem rule_5134dad0058b_21 (actual : Nat) : check_5134dad0058b_21 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_5134dad0058b_21 23, check_5134dad0058b_21 24, check_5134dad0058b_21 25) = (-1, 0, 1) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第二十一条　热源单位、供热单位应当在供热开始前做好供热设施检修和燃料储备等准备工作；供热单位对供热设施充水试压，应当提前五日通知用户。
提前量 · 「提前五日」
-/
def check_972a537b5bc5_21 := leadDifference 5
theorem rule_972a537b5bc5_21 (actual : Nat) : check_972a537b5bc5_21 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_972a537b5bc5_21 4, check_972a537b5bc5_21 5, check_972a537b5bc5_21 6) = (-1, 0, 1) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第二十二条　供热期内，供热单位应当按照供用热合同约定，连续、保质、保量供热；向供热单位供应水、电、燃气和热能的单位，不得擅自中断供应。
由于工程施工、设备维修等原因确需暂停供热的，应当经市供热主管部门批准，并提前二日通知用户；因突发事故不能正常供热的，应当立即组织抢修并及时通知用户，同时报告市供热主管部门，并尽快恢复正常供热。
提前量 · 「提前二日」
-/
def check_972a537b5bc5_22 := leadDifference 2
theorem rule_972a537b5bc5_22 (actual : Nat) : check_972a537b5bc5_22 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_972a537b5bc5_22 1, check_972a537b5bc5_22 2, check_972a537b5bc5_22 3) = (-1, 0, 1) := by decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第十条　城市新建工程应当按照城市绿化规划安排绿化用地，绿化用地标准应当按照下列规定执行：
（一）居住区不低于百分之三十五；
（二）城市景观道路不低于百分之四十；红线宽度大于五十米的道路不低于百分之三十；红线宽度在四十至五十米的道路不低于百分之二十五；红线宽度小于四十米的道路不低于百分之二十;
（三）学校、医院、休养院、机关团体、公共文化活动场所、部队驻地等单位不低于百分之三十五；
（四）商业中心不低于百分之二十；
（五）产生有害气体及污染物的工厂不低于百分之三十，并应当按照要求设立不少于五十米的防护林带；
（六）城市内水体及铁路旁的防护林带宽度不少于三十米。
旧城改造区的绿化用地面积，按照前款第一项至第五项规定的指标可以降低百分之五。
数量下限 · 「不少于五十米」
-/
def check_5b060620975d_10 := floorMet 50
theorem rule_5b060620975d_10 (actual : Nat) : check_5b060620975d_10 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_5b060620975d_10 49, check_5b060620975d_10 50, check_5b060620975d_10 51) = (false, true, true) := by decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第十六条　新建、改建各种管线应当遵守下列规定：
（一）地下管线的外缘与行道树树干外缘的水平距离不得少于一米；
（二）架设电杆、安装消防等设施，与树干外缘的水平距离不得少于一米；
（三）高压输电线距树木的垂直距离不得少于九米。
其他新建架空线的高度以及已建成的地上地下设施未达到前款规定的，按照国土空间总体规划的要求，应当制定保护措施。
数量下限 · 「不得少于九米」
-/
def check_5b060620975d_16 := floorMet 9
theorem rule_5b060620975d_16 (actual : Nat) : check_5b060620975d_16 actual = true ↔ 9 - actual = 0 :=
  floor_gap 9 actual
example : (check_5b060620975d_16 8, check_5b060620975d_16 9, check_5b060620975d_16 10) = (false, true, true) := by decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第三十条　任何单位和个人不得擅自占用城市绿化用地；已占用的城市绿化用地，应当限期归还。
因建设或者其他特殊需要临时占用城市绿化用地，应当经市城市绿化主管部门同意，并按照有关规定办理临时占用绿地手续。临时占用城市绿化用地不得超过两年。临时占用绿地期满后，占用人应当按照原设计恢复绿地。
经批准临时占用绿地的，应当依法补偿；造成损失的，应当依法承担赔偿责任。
数量上限 · 「不得超过两年」
-/
def check_5b060620975d_30 := ceilingMet 2
theorem rule_5b060620975d_30 (actual : Nat) : check_5b060620975d_30 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_5b060620975d_30 1, check_5b060620975d_30 2, check_5b060620975d_30 3) = (true, true, false) := by decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第三十五条　违反本条例规定，擅自砍伐、移植或者修剪城市树木的，由城市绿化主管部门责令停止侵害，并按照下列规定处罚；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）擅自砍伐或者移植致死城市树木的，每砍伐或者移植致死一株，责令补植胸径八厘米以上的同种或者等值树木不少于十株，并视情节轻重，处砍伐或者移植致死树木价值三倍以上五倍以下罚款；
（二）擅自移植城市树木的，在原地补植胸径八厘米以上的同种或者等值树木，并视情节轻重，处每株五百元以上一千元以下罚款；
（三）擅自修剪城市树木的，处每株五百元以上一千元以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_5b060620975d_35 := scaledBand 3 5
theorem rule_5b060620975d_35 (base paid : Nat) :
    check_5b060620975d_35 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_5b060620975d_35 101 302, check_5b060620975d_35 101 303, check_5b060620975d_35 101 505, check_5b060620975d_35 101 506, check_5b060620975d_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文
第十六条　用水单位需要增加用水量和新建单位用水的，应当提前30日向市城市节约用水行政主管部门申请用水计划指标。
未取得用水计划的用水户或者建设项目，供水部门不得擅自为其供水；已用水的，其用水量按超计划用水征收累进加价水费。
提前量 · 「提前30日」
-/
def check_f0669015943f_16 := leadDifference 30
theorem rule_f0669015943f_16 (actual : Nat) : check_f0669015943f_16 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_f0669015943f_16 29, check_f0669015943f_16 30, check_f0669015943f_16 31) = (-1, 0, 1) := by decide

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文
第十四条　市人民政府生态环境主管部门负责建设本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，并统一发布本行政区域大气环境质量状况信息。
实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于五年。
实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，开展监控、自动监测，并与生态环境主管部门的监控设备联网，保证自动监测设备正常运行，保存原始监测记录。
数量下限 · 「不得少于五年」
-/
def check_6937638dab03_14 := floorMet 5
theorem rule_6937638dab03_14 (actual : Nat) : check_6937638dab03_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_6937638dab03_14 4, check_6937638dab03_14 5, check_6937638dab03_14 6) = (false, true, true) := by decide

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文
第二十一条　生产、进口、销售、使用含有挥发性有机物的原辅材料和产品的，挥发性有机物含量应当符合质量标准或者要求。政府采购应当按照国家规定优先选择低挥发性有机物含量的产品。
有机化工、装备制造、工业涂装、包装印刷、家具制造等产生挥发性有机物废气的行业，应当使用低毒、低挥发性有机物原辅材料并采取有效的污染防治措施，防止污染环境。同时，应当按照规定建立台账，台账保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_6937638dab03_21 := floorMet 5
theorem rule_6937638dab03_21 (actual : Nat) : check_6937638dab03_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_6937638dab03_21 4, check_6937638dab03_21 5, check_6937638dab03_21 6) = (false, true, true) := by decide

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文
第二十三条　建筑围护结构保温工程的保修期限不得低于五年。保温工程的保修期，自竣工验收合格之日起计算。保温工程在保修范围和保修期限内发生质量问题的，施工单位负有保修义务。
数量下限 · 「不得低于五年」
-/
def check_f8c9cf8043e2_23 := floorMet 5
theorem rule_f8c9cf8043e2_23 (actual : Nat) : check_f8c9cf8043e2_23 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f8c9cf8043e2_23 4, check_f8c9cf8043e2_23 5, check_f8c9cf8043e2_23 6) = (false, true, true) := by decide

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文
第二十三条　违反本条例规定，使用水泥总量五百吨以上的建设工程项目，散装水泥使用率未达到百分之六十以上的，由散装水泥和预拌混凝土行政主管部门责令限期改正，并可对建设单位处以三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_7eb7bb3d4109_23 := ceilingMet 3000000
theorem rule_7eb7bb3d4109_23 (actual : Nat) : check_7eb7bb3d4109_23 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_7eb7bb3d4109_23 2999999, check_7eb7bb3d4109_23 3000000, check_7eb7bb3d4109_23 3000001) = (true, true, false) := by decide

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文
第七条　下列村务事项至少一年公布一次：
（一）村年度财务收支、收益分配的计划和完成情况以及审计结果；
（二）农田、水利等基础设施建设方案及其实施情况；
（三）村集体经济组织的经营计划和收入完成情况；
（四）新农村建设规划方案及其实施情况；
（五）村办学校、村建道路等公益事业的筹资方案和使用情况；
（六）农民承担的税负收缴情况；
（七）农村土地承包和土地流转情况；
（八）宅基地的使用方案和审批、收费情况；
（九）当年人口出生名单，申请生育二孩人员的名单和条件，社会抚养费征收情况，奖励和优待政策的落实情况。
数量下限 · 「至少一年」
-/
def check_6b9f14cb7402_7 := floorMet 1
theorem rule_6b9f14cb7402_7 (actual : Nat) : check_6b9f14cb7402_7 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6b9f14cb7402_7 0, check_6b9f14cb7402_7 1, check_6b9f14cb7402_7 2) = (false, true, true) := by decide

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文
第九条　村民会议应当有本村18周岁以上村民的过半数参加，或者本村三分之二以上的户代表参加。所作决定应当经到会人员的过半数通过。
比例下限 · 「三分之二以上」
-/
def check_4fa1d4f2493f_9 := fractionMin 2 3
theorem rule_4fa1d4f2493f_9 (total part : Nat) :
    check_4fa1d4f2493f_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_4fa1d4f2493f_9 3 1, check_4fa1d4f2493f_9 3 2, check_4fa1d4f2493f_9 3 3, check_4fa1d4f2493f_9 0 0, check_4fa1d4f2493f_9 3 4) =
    (false, true, true, false, false) := by decide

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文
第十条　村民代表会议应当有三分之二以上的村民代表参加，所作决定应当经全体代表过半数通过。
过半数 · 「过半数」
-/
def check_4fa1d4f2493f_10 := moreThanHalf
theorem rule_4fa1d4f2493f_10 (total yes : Nat) :
    check_4fa1d4f2493f_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4fa1d4f2493f_10 6 3, check_4fa1d4f2493f_10 6 4, check_4fa1d4f2493f_10 5 3, check_4fa1d4f2493f_10 5 6, check_4fa1d4f2493f_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文
第十四条　违反本办法，有下列行为之一的，由民政部门提出警告，责令其改正。并处一千元以下罚款：
（一）对应实施火葬的死亡人员实施土葬的；
（二）在实行火葬的区域内无《运尸火化通知书》将尸体运出医院的；
（三）在实行火葬的区域内的医疗机构不如实填写《死亡医学证明书》的；
（四）在实行火葬的区域内为土葬和骨灰装棺埋葬提供棺木、车辆、墓地及其它帮助的；
（五）无《火化证》发给丧葬费，保险金的；
（六）因患传染病死亡或非正常死亡已经有关部门做出结论，未在规定时间内火葬的；
（七）在实行火葬的区域内搭灵棚、摆棺木、焚烧封建迷信用品，发丧送葬沿路抛撒纸钱及其它杂物的；
（八）办丧事请神汉、巫婆、阴阳先生搞封建迷信活动的；
（九）少数民族居（村）民死亡后，不在规定地点埋葬的；
（十）在公墓以外和禁止建造坟墓地区修建坟墓设立墓碑的。
罚款上限 · 「一千元以下罚款」
-/
def check_4282971dfe6b_14 := ceilingMet 100000
theorem rule_4282971dfe6b_14 (actual : Nat) : check_4282971dfe6b_14 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_4282971dfe6b_14 99999, check_4282971dfe6b_14 100000, check_4282971dfe6b_14 100001) = (true, true, false) := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文
第二十二条　气象台站的迁移应按照先建站后迁移的原则进行迁移。
迁移国家基本气象站的，由省气象主管机构签署意见并报送国务院气象主管机构审批；迁移国家一般气象站和区域自动气象站的，由省气象主管机构审批，并报送国务院气象机构备案。
新址与旧址之间应当进行至少一年的对比观测，对比观测期间应当做好旧址气象探测环境的保护工作。对比观测完成和新址正式投入使用后，方可改变旧址用途。
数量下限 · 「至少一年」
-/
def check_1559e72d6e75_22 := floorMet 1
theorem rule_1559e72d6e75_22 (actual : Nat) : check_1559e72d6e75_22 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1559e72d6e75_22 0, check_1559e72d6e75_22 1, check_1559e72d6e75_22 2) = (false, true, true) := by decide

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文
第二十二条　违反本条例，有下列行为之一的，由市、县（区）人民政府水行政主管部门责令停止违法行为，采取补救措施，并处以罚款：
（一）在禁止开垦坡度以上陡坡地开垦种植农作物的，按照开垦面积，可以对个人处以每平方米二元以下的罚款、对单位处以每平方米十元以下的罚款。
（二）在水土流失重点预防区和重点治理区铲草皮的，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以处以五万元以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_361576ddd06d_22 := scaledBand 1 5
theorem rule_361576ddd06d_22 (base paid : Nat) :
    check_361576ddd06d_22 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_361576ddd06d_22 101 100, check_361576ddd06d_22 101 101, check_361576ddd06d_22 101 505, check_361576ddd06d_22 101 506, check_361576ddd06d_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文
第十六条　经批准临时占用湿地的，临时占用湿地的期限一般不得超过二年，并不得修建永久性建（构）筑物，不得改变湿地生态系统的基本功能。
临时占用期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_cf50ac249548_16 := ceilingMet 2
theorem rule_cf50ac249548_16 (actual : Nat) : check_cf50ac249548_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_cf50ac249548_16 1, check_cf50ac249548_16 2, check_cf50ac249548_16 3) = (true, true, false) := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第二十一条　电动车载人载物应当遵守下列规定：
（一）年满十六周岁的未成年人驾驶电动自行车不得载人，成年人驾驶电动自行车可以搭载一名十二周岁以下儿童；
（二）电动三轮低速载货车不得载人；
（三）小型低速电动汽车载人不得超过核定的搭载人数；
（四）电动车载物应当符合核定的载质量，严禁超载，载物的长、宽、高不得违反装载要求规定，不得遗撒、飘散载运物；
（五）不得携带、牵引动物，不得拖挂载人载物等装置。
年满周岁 · 「年满十六周岁」
-/
def check_e5991f501558_21 := floorMet 16
theorem rule_e5991f501558_21 (actual : Nat) : check_e5991f501558_21 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_e5991f501558_21 15, check_e5991f501558_21 16, check_e5991f501558_21 17) = (false, true, true) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第二十一条　电梯维保单位应当履行下列安全管理职责：
（一）按照规定的维保项目、方法和周期要求，制定电梯日常维保方案，确保其维保电梯的安全技术性能；
（二）实施维保时，现场作业人员不得少于二人且至少一人持证，并做好自身安全防护；
（三）在维保作业期间采取围蔽、警示等安全防护措施，保证作业安全，防止意外发生；
（四）配备远程监测系统，真实记录维保过程和结果，由使用单位安全管理员确认签字，建立维保档案，档案保存期不少于四年；
（五）对电梯发生的故障等情况及时进行详细的记录，对电梯的维保质量进行考核检查，并做出客观记录；
（六）设立二十四小时值班电话，保证接到故障通知后及时予以排除。接到电梯困人故障报告后，维保人员应当及时抵达现场实施救援，市区内抵达时间不超过三十分钟，其他地区不超过一小时；
（七）每年至少组织一次对本单位电梯作业人员的安全教育和技能培训，安全教育和技能培训记录保存不少于两年；
（八）每年度至少进行一次自行检查。自行检查在特种设备检验检测机构进行定期检验之前进行；
（九）在维保过程中，发现事故隐患及时告知电梯使用单位，发现严重事故隐患及时向特种设备安全监督管理部门报告，并配合电梯使用单位采取有效措施处置;
（十）法律法规或者安全技术规范规定的其他职责。
数量下限 · 「不得少于二人」
-/
def check_939d1fcd30ea_21 := floorMet 2
theorem rule_939d1fcd30ea_21 (actual : Nat) : check_939d1fcd30ea_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_939d1fcd30ea_21 1, check_939d1fcd30ea_21 2, check_939d1fcd30ea_21 3) = (false, true, true) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第二十条　从事餐厨废弃物处理的单位，不得擅自停业、歇业。确需停业或者歇业的，应当提前三个月向市城市管理部门报告，并提出处置方案，经市城市管理部门批准后方可停业或者歇业。
提前量 · 「提前三个月」
-/
def check_484ceb686cc5_20 := leadDifference 3
theorem rule_484ceb686cc5_20 (actual : Nat) : check_484ceb686cc5_20 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_484ceb686cc5_20 2, check_484ceb686cc5_20 3, check_484ceb686cc5_20 4) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
