import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文
第十八条　被授予专利权的单位转让专利权的，发明人或者设计人在同等条件下有优先受让的权利。
被授予专利权的单位与发明人或者设计人对职务发明创造的奖励和报酬有约定的，从其约定；没有约定也未在其依法制定的规章制度中规定的，按照下列规定执行：
（一）自公告授予专利权之日起三个月内发给发明人或者设计人一项发明专利最低不少于四千元的奖金，一项实用新型专利或者外观设计专利最低不少于一千五百元的奖金；
（二）由于发明人或者设计人的建议被采纳而完成发明创造的，应当从优发给奖金；
（三）将该项专利转让、许可给他人实施的，从该项专利转让净收入或者许可净收入中提取不低于百分之七十的比例；
（四）利用该项职务专利作价投资的，从该项专利形成的股份或者出资比例中提取不低于百分之七十的比例；
（五）将该项专利自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该专利的营业利润中提取不低于百分之十的比例。
比例下限 · 「不低于百分之十」
-/
def check_7c9c807c1a6a_18 := fractionMin 10 100
theorem rule_7c9c807c1a6a_18 (total part : Nat) :
    check_7c9c807c1a6a_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_7c9c807c1a6a_18 100 9, check_7c9c807c1a6a_18 100 10, check_7c9c807c1a6a_18 100 11, check_7c9c807c1a6a_18 0 0, check_7c9c807c1a6a_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文
第二十九条　县级以上人民政府财政部门依法履行对政府采购活动的监督管理职责。
负有编制部门预算职责的部门应当组织评估本部门以及所属单位政府采购项目，统筹制定面向中小微企业预留采购份额的具体方案，对适宜由中小微企业提供的采购项目和采购包，按照预留采购份额专门面向中小微企业采购，并在政府采购预算中单独列示。
向中小微企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上；其中，预留给小型、微型企业的比例不低于百分之六十。中小微企业无法提供的商品和服务除外。
政府采购不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小微企业实行差别待遇或者歧视待遇。
政府采购部门应当在政府采购监督管理部门指定的媒体及时向社会公开发布采购信息，为中小微企业获得政府采购合同提供指导和服务。
中小微企业参加政府采购活动的，除按照国家规定出具中小微企业声明函外，不得要求其提供属于中小微企业的其他身份证明文件。
比例下限 · 「不低于百分之六十」
-/
def check_5c94361fb9ef_29 := fractionMin 60 100
theorem rule_5c94361fb9ef_29 (total part : Nat) :
    check_5c94361fb9ef_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_5c94361fb9ef_29 100 59, check_5c94361fb9ef_29 100 60, check_5c94361fb9ef_29 100 61, check_5c94361fb9ef_29 0 0, check_5c94361fb9ef_29 100 101) =
    (false, true, true, false, false) := by decide

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文
第二条　乡镇人民代表大会会议一般每年举行两次，没有选举事项时，会期不少于一天；有选举事项时，会期适当增加。
乡镇人民代表大会举行会议的时候，从本级代表中选举主席团，由主席团主持会议，并负责召集下一次的本级人民代表大会会议。
主席团一般由七至十三人组成，人口特别多的乡镇不超过十五人。
主席团成员不得担任乡镇人民政府职务，如果担任，必须向乡镇人民代表大会辞去主席团成员职务。
数量下限 · 「不少于一天」
-/
def check_5e05bcc8fbce_2 := floorMet 1
theorem rule_5e05bcc8fbce_2 (actual : Nat) : check_5e05bcc8fbce_2 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_5e05bcc8fbce_2 0, check_5e05bcc8fbce_2 1, check_5e05bcc8fbce_2 2) = (false, true, true) := by decide

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文
第三十六条　产品质量检验机构未经考核合格或者超出考核的范围，使用考核合格标志的，责令改正，没收所收费用，并处所收费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_b58a1ca4ad30_36 := scaledBand 1 3
theorem rule_b58a1ca4ad30_36 (base paid : Nat) :
    check_b58a1ca4ad30_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_b58a1ca4ad30_36 101 100, check_b58a1ca4ad30_36 101 101, check_b58a1ca4ad30_36 101 303, check_b58a1ca4ad30_36 101 304, check_b58a1ca4ad30_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文
第九条　专门委员会由主任委员、副主任委员若干人和委员若干人组成。专门委员会的组成人员一般不少于九人，并有一定数量的省人民代表大会常务委员会委员。
专门委员会应当配备适当比例的本领域或者相关领域的专业人员和熟悉人民代表大会制度的人员。
数量下限 · 「不少于九人」
-/
def check_5030e1fb82bc_9 := floorMet 9
theorem rule_5030e1fb82bc_9 (actual : Nat) : check_5030e1fb82bc_9 actual = true ↔ 9 - actual = 0 :=
  floor_gap 9 actual
example : (check_5030e1fb82bc_9 8, check_5030e1fb82bc_9 9, check_5030e1fb82bc_9 10) = (false, true, true) := by decide

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文
第二十六条　专门委员会会议有专门委员会全体组成人员的过半数出席，始得举行。专门委员会组成人员因故不能出席专门委员会会议时，应当履行请假手续。
过半数 · 「过半数」
-/
def check_5030e1fb82bc_26 := moreThanHalf
theorem rule_5030e1fb82bc_26 (total yes : Nat) :
    check_5030e1fb82bc_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5030e1fb82bc_26 6 3, check_5030e1fb82bc_26 6 4, check_5030e1fb82bc_26 5 3, check_5030e1fb82bc_26 5 6, check_5030e1fb82bc_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文
第二十八条　专门委员会会议议决事项，应当经专门委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5030e1fb82bc_28 := moreThanHalf
theorem rule_5030e1fb82bc_28 (total yes : Nat) :
    check_5030e1fb82bc_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5030e1fb82bc_28 6 3, check_5030e1fb82bc_28 6 4, check_5030e1fb82bc_28 5 3, check_5030e1fb82bc_28 5 6, check_5030e1fb82bc_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文
第三十九条　省人大常委会会议表决任免案，采用表决器或者无记名投票的方式进行表决。
采用无记名投票方式进行表决，在表决前从出席会议的省人大常委会组成人员中推选两名监票人，对发票、投票、计票进行监督。
省人大常委会组成人员表决任免案时，可以表示赞成，可以表示反对，也可以表示弃权，但不得另提他人。不能委托他人代为表决。
省人大常委会会议表决任免案，以全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_a3d9d05d8c08_39 := moreThanHalf
theorem rule_a3d9d05d8c08_39 (total yes : Nat) :
    check_a3d9d05d8c08_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a3d9d05d8c08_39 6 3, check_a3d9d05d8c08_39 6 4, check_a3d9d05d8c08_39 5 3, check_a3d9d05d8c08_39 5 6, check_a3d9d05d8c08_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文
第十五条　省人大常委会关于重大事项的决议、决定，由常委会以全体组成人员的过半数通过。
省人大常委会关于重大事项的决议、决定通过后，应当及时在《河南日报》、省人大常委会公报上公布。
过半数 · 「过半数」
-/
def check_3f32698cdd79_15 := moreThanHalf
theorem rule_3f32698cdd79_15 (total yes : Nat) :
    check_3f32698cdd79_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3f32698cdd79_15 6 3, check_3f32698cdd79_15 6 4, check_3f32698cdd79_15 5 3, check_3f32698cdd79_15 5 6, check_3f32698cdd79_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文
第八条　省人大常委会会议有常委会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常委会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_eeb93629a5ec_8 := moreThanHalf
theorem rule_eeb93629a5ec_8 (total yes : Nat) :
    check_eeb93629a5ec_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eeb93629a5ec_8 6 3, check_eeb93629a5ec_8 6 4, check_eeb93629a5ec_8 5 3, check_eeb93629a5ec_8 5 6, check_eeb93629a5ec_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文
第四十六条　表决议案由常委会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_eeb93629a5ec_46 := moreThanHalf
theorem rule_eeb93629a5ec_46 (total yes : Nat) :
    check_eeb93629a5ec_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eeb93629a5ec_46 6 3, check_eeb93629a5ec_46 6 4, check_eeb93629a5ec_46 5 3, check_eeb93629a5ec_46 5 6, check_eeb93629a5ec_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文
第八条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_f58f26040028_8 := fractionMin 2 3
theorem rule_f58f26040028_8 (total part : Nat) :
    check_f58f26040028_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f58f26040028_8 3 1, check_f58f26040028_8 3 2, check_f58f26040028_8 3 3, check_f58f26040028_8 0 0, check_f58f26040028_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文
第十二条　省人民代表大会每次会议举行预备会议。预备会议由省人民代表大会常务委员会主持。每届省人民代表大会第一次会议的预备会议，由上届省人民代表大会常务委员会主持。
预备会议选举主席团和秘书长，通过会议议程和关于会议其他准备事项的决定。预备会议选举和决定事项，由全体代表的过半数通过。
每届省人民代表大会第一次会议的预备会议通过议案审查委员会名单。议案审查委员会组成人员在本届省人民代表大会会议期间实行常任制。届中需要对委员会的个别组成人员进行调整或者补充的，由省人民代表大会常务委员会提出，经省人民代表大会预备会议通过。
省人民代表大会举行预备会议之前，各代表团审议省人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案、议案审查委员会名单草案以及关于会议的其他准备事项，提出意见。省人民代表大会常务委员会主任会议根据各代表团的意见，可以提出调整意见，提请预备会议通过。
过半数 · 「过半数」
-/
def check_f58f26040028_12 := moreThanHalf
theorem rule_f58f26040028_12 (total yes : Nat) :
    check_f58f26040028_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f58f26040028_12 6 3, check_f58f26040028_12 6 4, check_f58f26040028_12 5 3, check_f58f26040028_12 5 6, check_f58f26040028_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文
第十四条　主席团主持省人民代表大会会议。
主席团会议有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_f58f26040028_14 := moreThanHalf
theorem rule_f58f26040028_14 (total yes : Nat) :
    check_f58f26040028_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f58f26040028_14 6 3, check_f58f26040028_14 6 4, check_f58f26040028_14 5 3, check_f58f26040028_14 5 6, check_f58f26040028_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文
第五十条　省人民代表大会换届选举本级国家机关领导人员、选举本省出席全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_f58f26040028_50 := floorMet 2
theorem rule_f58f26040028_50 (actual : Nat) : check_f58f26040028_50 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f58f26040028_50 1, check_f58f26040028_50 2, check_f58f26040028_50 3) = (false, true, true) := by decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文
第七十一条　大会全体会议表决议案，由全体代表的过半数通过。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_f58f26040028_71 := moreThanHalf
theorem rule_f58f26040028_71 (total yes : Nat) :
    check_f58f26040028_71 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f58f26040028_71 6 3, check_f58f26040028_71 6 4, check_f58f26040028_71 5 3, check_f58f26040028_71 5 6, check_f58f26040028_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文
第三十六条　当事人和有关人员转移、隐匿、销毁依法登记保存的财物的，处以转移、隐匿、销毁财物价值一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_36cc2c82e290_36 := scaledBand 1 3
theorem rule_36cc2c82e290_36 (base paid : Nat) :
    check_36cc2c82e290_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_36cc2c82e290_36 101 100, check_36cc2c82e290_36 101 101, check_36cc2c82e290_36 101 303, check_36cc2c82e290_36 101 304, check_36cc2c82e290_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第八条　职工方首席代表由企业工会主席担任；工会主席因故不能参加协商的,可以书面委托本方其他协商代表代理。工会主席空缺的，首席代表由工会负责人担任。职工方其他协商代表的产生，由工会提名或者组织职工提名，经职工（代表）大会通过；职工（代表）大会闭会期间，可以经职工代表团组长、专门委员会或者专门小组负责人联席会议通过。
尚未建立工会的企业，职工方协商代表的产生由上一级工会指导企业职工民主推选，并经半数以上职工同意；其首席代表从协商代表中推举产生。
职工方协商代表中一线岗位职工的代表比例不得低于三分之一。
企业女职工人数达到本企业总人数百分之十以上的，职工方协商代表中应当有相应比例的女职工代表。
企业残疾人职工人数达到本企业总人数百分之十以上的，职工方协商代表中应当有相应比例的残疾人职工代表。
职工方协商代表缺额的，应当按照本条规定进行补选。
比例下限 · 「半数以上」
-/
def check_1cd99d1303c2_8 := fractionMin 1 2
theorem rule_1cd99d1303c2_8 (total part : Nat) :
    check_1cd99d1303c2_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_1cd99d1303c2_8 2 0, check_1cd99d1303c2_8 2 1, check_1cd99d1303c2_8 2 2, check_1cd99d1303c2_8 0 0, check_1cd99d1303c2_8 2 3) =
    (false, true, true, false, false) := by decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文
第十八条　职工代表的人数应根据企业实际确定。一百至二百人的企业，职工代表人数不少于三十人；二百至一千人的企业，职工代表占职工总数百分之十五至十；一千至一万人的企业，职工代表占职工总数百分之十至三；一万人以上的企业，职工代表总数以不超过五百人为宜。
职工代表应有一线职工、专业技术人员和管理人员组成。女职工和青年职工的代表应占适当比例。
数量下限 · 「不少于三十人」
-/
def check_f0fc8ef0cdff_18 := floorMet 30
theorem rule_f0fc8ef0cdff_18 (actual : Nat) : check_f0fc8ef0cdff_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f0fc8ef0cdff_18 29, check_f0fc8ef0cdff_18 30, check_f0fc8ef0cdff_18 31) = (false, true, true) := by decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文
第十九条　职工（代表）大会每届三年或者五年，每年至少召开一次会议。遇有重大事项，可召开临时会议。
职工（代表）大会会议应当有三分之二以上的职工（代表）出席，由选举产生的主席团主持。主席团由职工代表中的一线职工、专业技术人员、管理人员组成。
企业需要提交职工（代表）大会审议、通过、决定的事项，应当在会议召开七日前告知职工（代表），并将有关材料发给职工（代表）。
比例下限 · 「三分之二以上」
-/
def check_f0fc8ef0cdff_19 := fractionMin 2 3
theorem rule_f0fc8ef0cdff_19 (total part : Nat) :
    check_f0fc8ef0cdff_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f0fc8ef0cdff_19 3 1, check_f0fc8ef0cdff_19 3 2, check_f0fc8ef0cdff_19 3 3, check_f0fc8ef0cdff_19 0 0, check_f0fc8ef0cdff_19 3 4) =
    (false, true, true, false, false) := by decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文
第二十条　职工（代表）大会实行民主集中制。
职工（代表）大会表决事项须经全体职工（代表）过半数通过，选举及其他重大事项的表决采取无记名投票方式。
过半数 · 「过半数」
-/
def check_f0fc8ef0cdff_20 := moreThanHalf
theorem rule_f0fc8ef0cdff_20 (total yes : Nat) :
    check_f0fc8ef0cdff_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f0fc8ef0cdff_20 6 3, check_f0fc8ef0cdff_20 6 4, check_f0fc8ef0cdff_20 5 3, check_f0fc8ef0cdff_20 5 6, check_f0fc8ef0cdff_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文
第二十八条　厂务公开的内容可以通过厂务公开栏、企业内部信息网络等进行公布，公布的时间一般不少于七天。
数量下限 · 「不少于七天」
-/
def check_f0fc8ef0cdff_28 := floorMet 7
theorem rule_f0fc8ef0cdff_28 (actual : Nat) : check_f0fc8ef0cdff_28 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_f0fc8ef0cdff_28 6, check_f0fc8ef0cdff_28 7, check_f0fc8ef0cdff_28 8) = (false, true, true) := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第十四条　经集体协商达成一致的集体合同草案，应当提交企业职工代表大会或全体职工大会讨论、表决，经全体职工代表或全体职工半数以上同意，集体合同草案即获通过。未获通过的，双方应当重新协商修改，再次提交讨论、表决。经职工代表大会或全体职工大会讨论通过的集体合同，应由集体协商双方首席代表签字。
劳动行政部门可以指导集体合同的签订。
比例下限 · 「半数以上」
-/
def check_7badb2e6bccf_14 := fractionMin 1 2
theorem rule_7badb2e6bccf_14 (total part : Nat) :
    check_7badb2e6bccf_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_7badb2e6bccf_14 2 0, check_7badb2e6bccf_14 2 1, check_7badb2e6bccf_14 2 2, check_7badb2e6bccf_14 0 0, check_7badb2e6bccf_14 2 3) =
    (false, true, true, false, false) := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第十五条　集体协商未达成一致的或出现事先未预料到的情况时，经双方同意可以中止协商，并商定下次协商的时间、地点、内容。中止协商的期限最长不得超过三十日。
双方签订集体合同的实际协商时间最长不得超过六十日。
数量上限 · 「最长不得超过三十日」
-/
def check_7badb2e6bccf_15 := ceilingMet 30
theorem rule_7badb2e6bccf_15 (actual : Nat) : check_7badb2e6bccf_15 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_7badb2e6bccf_15 29, check_7badb2e6bccf_15 30, check_7badb2e6bccf_15 31) = (true, true, false) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第十一条　住房公积金管理委员会每季度至少召开一次会议。召开会议时，应当有四分之三以上委员出席。
比例下限 · 「四分之三以上」
-/
def check_df76a975640b_11 := fractionMin 3 4
theorem rule_df76a975640b_11 (total part : Nat) :
    check_df76a975640b_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 4 * part = 0 :=
  fraction_min_gap 3 4 total part
example : (check_df76a975640b_11 4 2, check_df76a975640b_11 4 3, check_df76a975640b_11 4 4, check_df76a975640b_11 0 0, check_df76a975640b_11 4 5) =
    (false, true, true, false, false) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第十二条　住房公积金管理委员会作出决议须经全体委员三分之二以上通过，并报省辖市人民政府及上一级建设、财政、中国人民银行分支机构等部门备案。
住房公积金管理委员会所作决议应当符合法律、法规。
比例下限 · 「三分之二以上」
-/
def check_df76a975640b_12 := fractionMin 2 3
theorem rule_df76a975640b_12 (total part : Nat) :
    check_df76a975640b_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_df76a975640b_12 3 1, check_df76a975640b_12 3 2, check_df76a975640b_12 3 3, check_df76a975640b_12 0 0, check_df76a975640b_12 3 4) =
    (false, true, true, false, false) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第四十五条　供电企业采取中断供电措施，应当按照下列要求事先通知或者公告：
（一）因供电设施计划检修的，供电企业应当提前七日通知用电人或者公告；
（二）因供电设施临时检修的，供电企业应当提前二十四小时通知重要电力用户或者公告；
（三）因本条例第四十四条第（二）项至第（五）项情形的，供电企业应当提前三至七日将停电通知书送达用电人；在停电前30分钟，将停电时间再通知用电人一次，并在通知约定时间实施中断供电；
（四）因本条例第四十四条第（六）项至第（九）项情形的，供电企业可以随时中断供电。
提前量 · 「提前七日」
-/
def check_257d9f1ff3e6_45 := leadDifference 7
theorem rule_257d9f1ff3e6_45 (actual : Nat) : check_257d9f1ff3e6_45 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_257d9f1ff3e6_45 6, check_257d9f1ff3e6_45 7, check_257d9f1ff3e6_45 8) = (-1, 0, 1) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第五十九条　违反本条例第四十八条第二款第（一）至第（八）项规定的，应当补交电费，承担违约责任，造成损失的，依法承担赔偿责任；电力行政管理部门责令其停止违法行为，可并处应缴电费一倍以上五倍以下罚款；违反治安管理规定的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_257d9f1ff3e6_59 := scaledBand 1 5
theorem rule_257d9f1ff3e6_59 (base paid : Nat) :
    check_257d9f1ff3e6_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_257d9f1ff3e6_59 101 100, check_257d9f1ff3e6_59 101 101, check_257d9f1ff3e6_59 101 505, check_257d9f1ff3e6_59 101 506, check_257d9f1ff3e6_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文
第十三条　供销合作社社员（代表）大会选举或者作出决议，实行一人一票制，且应当由全体社员（代表）过半数通过。
供销合作社章程对表决权数有较高规定的，从其规定。
过半数 · 「过半数」
-/
def check_c61d383ebe2d_13 := moreThanHalf
theorem rule_c61d383ebe2d_13 (total yes : Nat) :
    check_c61d383ebe2d_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c61d383ebe2d_13 6 3, check_c61d383ebe2d_13 6 4, check_c61d383ebe2d_13 5 3, check_c61d383ebe2d_13 5 6, check_c61d383ebe2d_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文
第四十条　职务科技成果完成单位应当对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬。科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。
国家设立的研究开发机构、高等院校规定或者与科技人员约定奖励和报酬的方式和数额应当符合前款第一项至第三项规定的标准。
比例下限 · 「不低于百分之十」
-/
def check_42ea0b1b1720_40 := fractionMin 10 100
theorem rule_42ea0b1b1720_40 (total part : Nat) :
    check_42ea0b1b1720_40 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_42ea0b1b1720_40 100 9, check_42ea0b1b1720_40 100 10, check_42ea0b1b1720_40 100 11, check_42ea0b1b1720_40 0 0, check_42ea0b1b1720_40 100 101) =
    (false, true, true, false, false) := by decide

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文
第十四条　信息化工程项目实行质量保修制度。承揽信息化工程的单位应当对信息化工程承担保修责任。信息化工程的保修期自工程竣工验收合格之日起不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_87e005b3f4a7_14 := floorMet 2
theorem rule_87e005b3f4a7_14 (actual : Nat) : check_87e005b3f4a7_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_87e005b3f4a7_14 1, check_87e005b3f4a7_14 2, check_87e005b3f4a7_14 3) = (false, true, true) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第二十一条　技防系统记录的图像信息资料以及其他相关资料，留存时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_c5560bdb8e23_21 := floorMet 30
theorem rule_c5560bdb8e23_21 (actual : Nat) : check_c5560bdb8e23_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c5560bdb8e23_21 29, check_c5560bdb8e23_21 30, check_c5560bdb8e23_21 31) = (false, true, true) := by decide

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文
第十四条　公共文化设施不得擅自拆除或者挪作他用。因城乡建设确需拆除公共文化设施或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，有关人民政府应当提前三个月向社会公示，组织专家论证，听取社会公众意见。
经批准拆除公共文化设施或者改变其功能、用途的，应当坚持先建设后拆除或者建设拆除同时进行的原则。重建、改建的公共文化设施配置标准、建筑面积等不得降低。
在公共文化设施拆除与建设期间，有关人民政府应当根据实际情况安排过渡性公共文化设施，确保公共文化服务不间断。
提前量 · 「提前三个月」
-/
def check_b66457cdcfc8_14 := leadDifference 3
theorem rule_b66457cdcfc8_14 (actual : Nat) : check_b66457cdcfc8_14 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_b66457cdcfc8_14 2, check_b66457cdcfc8_14 3, check_b66457cdcfc8_14 4) = (-1, 0, 1) := by decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文
第三十一条　公路建筑控制区的范围，从公路用地外缘起向外的距离标准为：
（一）国道不少于二十米；
（二）省道不少于十五米；
（三）县道不少于十米；
（四）乡道不少于五米。
公路弯道内侧以及平交道口附近的公路建筑控制区范围，除按前款的规定确定外，还应当符合公路发展规划标准对行车视距和立体交叉的要求。
在公路建筑控制区内，除公路保护需要外，禁止修建建筑物和地面构筑物；公路建筑控制区划定前已经合法修建的不得扩建，因公路建设或者保障公路运行安全等原因需要拆除的，应当依法给予补偿。
需要在公路建筑控制区范围内修建临时性建筑设施的，应当事先征得县级以上交通运输主管部门同意。
数量下限 · 「不少于二十米」
-/
def check_23b4da955db5_31 := floorMet 20
theorem rule_23b4da955db5_31 (actual : Nat) : check_23b4da955db5_31 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_23b4da955db5_31 19, check_23b4da955db5_31 20, check_23b4da955db5_31 21) = (false, true, true) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第七十八条　建设单位违反本条例规定，未按照标准配套建设社区养老服务设施的，由县级以上人民政府确认的行政执法机关依法查处；未按要求将配套社区养老服务设施以及有关建设资料依法移交的，由县级以上人民政府民政部门责令限期改正；逾期未改正的，处配套社区养老服务设施建设工程造价二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_6c7ad6bbc85f_78 := scaledBand 2 5
theorem rule_6c7ad6bbc85f_78 (base paid : Nat) :
    check_6c7ad6bbc85f_78 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_6c7ad6bbc85f_78 101 201, check_6c7ad6bbc85f_78 101 202, check_6c7ad6bbc85f_78 101 505, check_6c7ad6bbc85f_78 101 506, check_6c7ad6bbc85f_78 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第八十二条　擅自拆除政府投资或者资助建设的养老服务设施的，由县级以上人民政府民政部门责令恢复原状，处养老服务设施造价百分之五以上百分之十以下罚款；逾期未恢复原状的，处养老服务设施工程重建造价一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_6c7ad6bbc85f_82 := scaledBand 1 2
theorem rule_6c7ad6bbc85f_82 (base paid : Nat) :
    check_6c7ad6bbc85f_82 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_6c7ad6bbc85f_82 101 100, check_6c7ad6bbc85f_82 101 101, check_6c7ad6bbc85f_82 101 202, check_6c7ad6bbc85f_82 101 203, check_6c7ad6bbc85f_82 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第八十三条　养老服务机构或者个人骗取补贴、补助、奖励的，由县级以上人民政府民政部门责令退回，并处骗取资金数额一倍以上三倍以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_6c7ad6bbc85f_83 := scaledBand 1 3
theorem rule_6c7ad6bbc85f_83 (base paid : Nat) :
    check_6c7ad6bbc85f_83 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6c7ad6bbc85f_83 101 100, check_6c7ad6bbc85f_83 101 101, check_6c7ad6bbc85f_83 101 303, check_6c7ad6bbc85f_83 101 304, check_6c7ad6bbc85f_83 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第七十八条　违反本条例第十七条第五款规定，有下列行为之一的，由交通运输主管部门责令限期改正；逾期不改正的，申请人民法院强制执行，可以处五万元以下罚款：
（一）未经批准临时使用港口岸线；
（二）在临时使用的港口岸线上建设永久性设施，或者使用期满未按照规定拆除临时性设施。
罚款上限 · 「五万元以下罚款」
-/
def check_35f68b6191dd_78 := ceilingMet 5000000
theorem rule_35f68b6191dd_78 (actual : Nat) : check_35f68b6191dd_78 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_35f68b6191dd_78 4999999, check_35f68b6191dd_78 5000000, check_35f68b6191dd_78 5000001) = (true, true, false) := by decide

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文
第三十八条　农村公路建筑控制区为：公路用地外缘和建筑物边缘间距县道不少于十米、乡道不少于五米、村道不少于三米，具体范围由县级以上人民政府依法划定并公告。
数量下限 · 「不少于十米」
-/
def check_9104310cc12f_38 := floorMet 10
theorem rule_9104310cc12f_38 (actual : Nat) : check_9104310cc12f_38 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_9104310cc12f_38 9, check_9104310cc12f_38 10, check_9104310cc12f_38 11) = (false, true, true) := by decide

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文
第二十二条　农民专业合作社召开成员大会，出席人数应当达到成员总数三分之二以上。
成员大会选举或者作出决议，应当由本社成员表决权总数过半数通过；作出修改章程或者合并、分立、解散，以及设立、加入联合社的决议应当由本社成员表决权总数的三分之二以上通过。章程对表决权数有较高规定的，从其规定。
过半数 · 「过半数」
-/
def check_7d6005b5c16f_22 := moreThanHalf
theorem rule_7d6005b5c16f_22 (total yes : Nat) :
    check_7d6005b5c16f_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7d6005b5c16f_22 6 3, check_7d6005b5c16f_22 6 4, check_7d6005b5c16f_22 5 3, check_7d6005b5c16f_22 5 6, check_7d6005b5c16f_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文
第二十四条　农民专业合作社设理事长一名，可以设立理事会、执行监事或者监事会。农民专业合作社成员在一百五十人以下的，理事会成员一般不少于三人，至少设执行监事一人；成员在一百五十一人至五百人的，理事会成员一般不少于五人，监事会成员一般不少于三人；成员超过五百人的，理事会成员一般不少于七人，监事会成员一般不少于五人。
农民专业合作社联合社的理事长、理事应当由成员社选派的人员担任。理事长、监事长（执行监事）不得在同一成员社中产生。
数量下限 · 「不少于七人」
-/
def check_7d6005b5c16f_24 := floorMet 7
theorem rule_7d6005b5c16f_24 (actual : Nat) : check_7d6005b5c16f_24 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_7d6005b5c16f_24 6, check_7d6005b5c16f_24 7, check_7d6005b5c16f_24 8) = (false, true, true) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第十一条　劳动保障监察应当以举报专查为重点，并可采取日常检查、专项检查、年度审查等方式。
除国家另有规定以及劳动保障行政部门有理由认为用人单位存在违法行为或者违法嫌疑外，对用人单位的日常检查和专项检查每年不超过一次。
对多次或严重违反劳动和社会保障法律、法规的用人单位可以向社会予以公告。
劳动保障行政部门没有法律、法规依据或者超越职权对用人单位进行检查的，用人单位有权拒绝检查。
数量上限 · 「不超过一次」
-/
def check_693524add130_11 := ceilingMet 1
theorem rule_693524add130_11 (actual : Nat) : check_693524add130_11 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_693524add130_11 0, check_693524add130_11 1, check_693524add130_11 2) = (true, true, false) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第二十二条　用人单位未与工会和劳动者协商，强迫劳动者延长工作时间或者虽经协商同意，但违反劳动法关于延长工作时间具体时限规定的，由劳动保障行政部门给予警告，责令改正，除由用人单位按照有关规定支付劳动者延长工作时间工作报酬外，并按每人每超过工作时间一小时处以五十元以下罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_693524add130_22 := ceilingMet 5000
theorem rule_693524add130_22 (actual : Nat) : check_693524add130_22 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_693524add130_22 4999, check_693524add130_22 5000, check_693524add130_22 5001) = (true, true, false) := by decide

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文
第二十一条　省医学科学院应当创新人才评价激励机制，建立以创新能力、质量、实效、贡献为导向的人才评价体系，将科研成果取得和转化情况作为对院内科研人员评价、奖励和科研资金支持的重要依据。
省医学科学院应当深化职务科技成果赋权改革，职务科技成果转让或者许可取得的净收入用于奖励科技成果完成人的比例不低于百分之八十五；对职务科技成果资产进行单列管理，实行审慎包容监管。
比例下限 · 「不低于百分之八十五」
-/
def check_724feb0f9d73_21 := fractionMin 85 100
theorem rule_724feb0f9d73_21 (total part : Nat) :
    check_724feb0f9d73_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 85 * total - 100 * part = 0 :=
  fraction_min_gap 85 100 total part
example : (check_724feb0f9d73_21 100 84, check_724feb0f9d73_21 100 85, check_724feb0f9d73_21 100 86, check_724feb0f9d73_21 0 0, check_724feb0f9d73_21 100 101) =
    (false, true, true, false, false) := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文
第三十六条　对于提交虚假证明文件或采取其他欺诈手段骗取设立登记的，由省司法行政部门予以注销；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_d3a4547c00b5_36 := scaledBand 1 3
theorem rule_d3a4547c00b5_36 (base paid : Nat) :
    check_d3a4547c00b5_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d3a4547c00b5_36 101 100, check_d3a4547c00b5_36 101 101, check_d3a4547c00b5_36 101 303, check_d3a4547c00b5_36 101 304, check_d3a4547c00b5_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文
第三十七条　司法鉴定机构有下列情形之一的，由省司法行政部门给予警告；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款：
（一）年检中隐瞒真实情况、弄虚作假的；
（二）未按规定办理变更登记的；
（三）超出核定业务范围进行司法鉴定的。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_d3a4547c00b5_37 := scaledBand 1 3
theorem rule_d3a4547c00b5_37 (base paid : Nat) :
    check_d3a4547c00b5_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d3a4547c00b5_37 101 100, check_d3a4547c00b5_37 101 101, check_d3a4547c00b5_37 101 303, check_d3a4547c00b5_37 101 304, check_d3a4547c00b5_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文
第七条　本省各级人民代表大会常务委员会和乡（镇）人民代表大会主席团在代表集中视察开始前应制定视察方案，并提前十天通知到代表。
提前量 · 「提前十天」
-/
def check_79487aff9e8d_7 := leadDifference 10
theorem rule_79487aff9e8d_7 (actual : Nat) : check_79487aff9e8d_7 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_79487aff9e8d_7 9, check_79487aff9e8d_7 10, check_79487aff9e8d_7 11) = (-1, 0, 1) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第十八条　对规范性文件开展依职权审查，应当自备案登记之日起两个月内完成。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限不超过一个月。
相关专委、工委对分送的规范性文件应当在一个月内提出书面审查意见，并及时反馈备案审查工作机构。
数量上限 · 「不超过一个月」
-/
def check_d76a9909748f_18 := ceilingMet 1
theorem rule_d76a9909748f_18 (actual : Nat) : check_d76a9909748f_18 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_d76a9909748f_18 0, check_d76a9909748f_18 1, check_d76a9909748f_18 2) = (true, true, false) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第二十九条　备案审查工作机构经与制定机关沟通，不能达成一致意见的，应当向制定机关提出书面审查意见。制定机关根据审查意见修改、废止规范性文件的，应当在三个月内完成，最长不得超过六个月，并在完成之日起一个月内向备案审查工作机构书面报告有关情况。
数量上限 · 「最长不得超过六个月」
-/
def check_d76a9909748f_29 := ceilingMet 6
theorem rule_d76a9909748f_29 (actual : Nat) : check_d76a9909748f_29 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d76a9909748f_29 5, check_d76a9909748f_29 6, check_d76a9909748f_29 7) = (true, true, false) := by decide

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文
第十九条　土地违法案件立案后，应当及时确定承办人。承办人不得少于两人。重大、复杂的案件可组成办案小组。
案件承办人员和本级土地管理部门负责人与本案有利害关系或与本案当事人有近亲属关系，可能影响公正查处案件的，应当回避。
承办人员的回避，由本级土地管理部门负责人作出决定。本级土地管理部门负责人的回避，由上一级土地管理部门或同级人民政府决定。
数量下限 · 「不得少于两人」
-/
def check_da4667a964d0_19 := floorMet 2
theorem rule_da4667a964d0_19 (actual : Nat) : check_da4667a964d0_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_da4667a964d0_19 1, check_da4667a964d0_19 2, check_da4667a964d0_19 3) = (false, true, true) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文
第三十四条　修复施工单位转运污染土壤的，应当制定转运计划，将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等，提前五个工作日报所在地和接收地设区的市人民政府生态环境主管部门。
转运的污染土壤属于危险废物的，修复施工单位应当依照法律、法规和相关标准的要求进行处置。
提前量 · 「提前五个工作日」
-/
def check_e299141fd178_34 := leadDifference 5
theorem rule_e299141fd178_34 (actual : Nat) : check_e299141fd178_34 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_e299141fd178_34 4, check_e299141fd178_34 5, check_e299141fd178_34 6) = (-1, 0, 1) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文
第三十四条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_8f72b9c1c125_34 := moreThanHalf
theorem rule_8f72b9c1c125_34 (total yes : Nat) :
    check_8f72b9c1c125_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8f72b9c1c125_34 6 3, check_8f72b9c1c125_34 6 4, check_8f72b9c1c125_34 5 3, check_8f72b9c1c125_34 5 6, check_8f72b9c1c125_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_8f72b9c1c125_49 := floorMet 30
theorem rule_8f72b9c1c125_49 (actual : Nat) : check_8f72b9c1c125_49 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8f72b9c1c125_49 29, check_8f72b9c1c125_49 30, check_8f72b9c1c125_49 31) = (false, true, true) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文
第五十二条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_8f72b9c1c125_52 := moreThanHalf
theorem rule_8f72b9c1c125_52 (total yes : Nat) :
    check_8f72b9c1c125_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8f72b9c1c125_52 6 3, check_8f72b9c1c125_52 6 4, check_8f72b9c1c125_52 5 3, check_8f72b9c1c125_52 5 6, check_8f72b9c1c125_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文
第七十七条　报请批准的地方性法规经省人民代表大会常务委员会会议审议后，由省人民代表大会法制委员会提出是否批准的决议草案，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
对报请批准的地方性法规个别条款同宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规是否抵触争议较大的，法制委员会可以对个别条款提出是否批准的决议草案，由主任会议决定提请常务委员会全体会议表决，其程序适用本条例第五十二条有关规定。
过半数 · 「过半数」
-/
def check_8f72b9c1c125_77 := moreThanHalf
theorem rule_8f72b9c1c125_77 (total yes : Nat) :
    check_8f72b9c1c125_77 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8f72b9c1c125_77 6 3, check_8f72b9c1c125_77 6 4, check_8f72b9c1c125_77 5 3, check_8f72b9c1c125_77 5 6, check_8f72b9c1c125_77 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文
第八十三条　地方性法规解释草案表决稿由省人民代表大会常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_8f72b9c1c125_83 := moreThanHalf
theorem rule_8f72b9c1c125_83 (total yes : Nat) :
    check_8f72b9c1c125_83 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8f72b9c1c125_83 6 3, check_8f72b9c1c125_83 6 4, check_8f72b9c1c125_83 5 3, check_8f72b9c1c125_83 5 6, check_8f72b9c1c125_83 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文
第四十条　违反本条例规定，采矿权人不履行矿区生态修复义务或者未按照经批准的矿区生态修复方案进行矿区生态修复的，由县级以上人民政府自然资源主管部门责令改正，可以处矿区生态修复所需费用二倍以下罚款；拒不改正的，处矿区生态修复所需费用二倍以上五倍以下罚款，由县级以上人民政府自然资源主管部门确定有关单位代为修复，所需费用由采矿权人承担。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_c9dd69faef50_40 := scaledBand 2 5
theorem rule_c9dd69faef50_40 (base paid : Nat) :
    check_c9dd69faef50_40 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c9dd69faef50_40 101 201, check_c9dd69faef50_40 101 202, check_c9dd69faef50_40 101 505, check_c9dd69faef50_40 101 506, check_c9dd69faef50_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第三十九条　房地产开发企业未按规定向买受人提供商品房质量保证书和使用说明书的，由住房城乡建设主管部门责令限期改正；逾期不改正的，可处以五千元以下的罚款；情节严重的，由原发证机关降低资质等级或吊销资质证书。
罚款上限 · 「五千元以下的罚款」
-/
def check_05959a896a9e_39 := ceilingMet 500000
theorem rule_05959a896a9e_39 (actual : Nat) : check_05959a896a9e_39 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_05959a896a9e_39 499999, check_05959a896a9e_39 500000, check_05959a896a9e_39 500001) = (true, true, false) := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文
第四十条　依法取得的土地使用权不得提前收回。
因社会公共利益的需要或其他特殊情况，国家必须提前收回土地使用权时，应当提前六十日通知土地使用者，并对地上建筑物、其他附着物和剩余年限的土地使用权，给予相应补偿。
提前量 · 「提前六十日」
-/
def check_169e13b00238_40 := leadDifference 60
theorem rule_169e13b00238_40 (actual : Nat) : check_169e13b00238_40 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_169e13b00238_40 59, check_169e13b00238_40 60, check_169e13b00238_40 61) = (-1, 0, 1) := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文
第十八条　排水户因发生事故或者其他突发事件，排放的污水可能危及城镇排水与污水处理设施安全运行的，应当立即采取措施消除危害，并及时向所在地市、县级人民政府城镇排水与污水处理主管部门和生态环境主管部门报告。
因公共排水设施维护或者检修确需暂停排水的，市、县级人民政府城镇排水与污水处理主管部门应当提前二十四小时通知相关排水户，并采取临时排水措施，加快恢复正常排水。
对生产、生活可能造成严重影响的大范围暂停排水，市、县级人民政府城镇排水与污水处理主管部门应当报经本级人民政府批准，采取应急处理措施，并发布通告。
提前量 · 「提前二十四小时」
-/
def check_3cca5c803ff5_18 := leadDifference 24
theorem rule_3cca5c803ff5_18 (actual : Nat) : check_3cca5c803ff5_18 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_3cca5c803ff5_18 23, check_3cca5c803ff5_18 24, check_3cca5c803ff5_18 25) = (-1, 0, 1) := by decide

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文
第二十八条　违反本条例第十七条第（一）、（二）、（六）项所列行为，毁坏种植条件的，由县级以上人民政府土地行政主管部门责令限期纠正或者治理，恢复原种植条件，可以并处占用基本农田的耕地开垦费一倍以上二倍以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例第十七条第（三）、（四）、（五）项所列行为的，分别按有关法律、法规的规定处理。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_f35c2731f1ab_28 := scaledBand 1 2
theorem rule_f35c2731f1ab_28 (base paid : Nat) :
    check_f35c2731f1ab_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_f35c2731f1ab_28 101 100, check_f35c2731f1ab_28 101 101, check_f35c2731f1ab_28 101 202, check_f35c2731f1ab_28 101 203, check_f35c2731f1ab_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文
第三十条　擅自改变或破坏基本农田保护区标志的，由县级人民政府土地行政主管部门责令恢复原状，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_f35c2731f1ab_30 := ceilingMet 100000
theorem rule_f35c2731f1ab_30 (actual : Nat) : check_f35c2731f1ab_30 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_f35c2731f1ab_30 99999, check_f35c2731f1ab_30 100000, check_f35c2731f1ab_30 100001) = (true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第十八条　排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范开展自行监测。不具备监测能力的排污单位，应当委托有资质的监测机构进行监测。接受委托的监测机构，应当遵守环境保护法律、法规和相关技术规范的要求。监测数据应当按照规定的时间如实报送生态环境主管部门，并依法向社会公开。监测数据保存的时间不得少于五年。
实行排污许可重点管理的企业事业单位和其他生产经营者，应当安装、使用、维护自动监测设备，并对自动监测数据的真实性和准确性负责。自动监测设备应当与生态环境主管部门统一监控系统联网。
按照监测规范要求获取的大气污染物排放有效自动监测数据作为核定污染物排放种类、数量的依据。
数量下限 · 「不得少于五年」
-/
def check_770015c23e98_18 := floorMet 5
theorem rule_770015c23e98_18 (actual : Nat) : check_770015c23e98_18 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_770015c23e98_18 4, check_770015c23e98_18 5, check_770015c23e98_18 6) = (false, true, true) := by decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文
第十七条　失业人员失业前用人单位和本人累计缴费满一年不足五年的，领取失业保险金的期限最长为十二个月；累计缴费满五年不足十年的，领取失业保险金的期限最长为十八个月；累计缴费十年以上的，领取失业保险金的期限最长为二十四个月。重新就业后，再次失业的，缴费时间重新计算，领取失业保险金的期限与前次失业应当领取而尚未领取的失业保险金的期限合并计算，最长不超过二十四个月。
按照规定实行失业保险个人缴费制度之前的职工个人连续工龄（扣除已享受失业保险待遇的工龄），视同个人缴费时间，计发失业保险金时与实行个人缴费制度之后的实际缴费时间合并计算。
数量上限 · 「最长为十二个月」
-/
def check_7cb307de9bd4_17 := ceilingMet 12
theorem rule_7cb307de9bd4_17 (actual : Nat) : check_7cb307de9bd4_17 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_7cb307de9bd4_17 11, check_7cb307de9bd4_17 12, check_7cb307de9bd4_17 13) = (true, true, false) := by decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文
第三十九条　以欺诈、伪造证明材料或者其他手段骗取失业保险待遇或者失业保险基金支出的，由人力资源社会保障部门责令退回，处骗取金额二倍以上五倍以下的罚款；属于社会保险服务机构的，解除服务协议；直接负责的主管人员和其他直接责任人员有执业资格的，依法吊销其执业资格；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_7cb307de9bd4_39 := scaledBand 2 5
theorem rule_7cb307de9bd4_39 (base paid : Nat) :
    check_7cb307de9bd4_39 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_7cb307de9bd4_39 101 201, check_7cb307de9bd4_39 101 202, check_7cb307de9bd4_39 101 505, check_7cb307de9bd4_39 101 506, check_7cb307de9bd4_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第十四条　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸、废弃处置以及使用危险物品的数量构成重大危险源的单位从业人员在五十人以上的，应当设置具备相对独立职能的安全生产管理机构，健全安全生产管理体系，或者配备不低于从业人员百分之二的专职安全生产管理人员；从业人员不满五十人的，应当配备专职安全生产管理人员。
前款规定以外的其他生产经营单位，从业人员超过一百人的，应当设置安全生产管理机构或者配备专职安全生产管理人员，专职安全生产管理人员不得少于二人；从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
矿山、金属冶炼单位和危险物品的生产、储存、装卸单位应当有注册安全工程师从事安全生产管理工作。鼓励其他生产经营单位聘用注册安全工程师从事安全生产管理工作。
数量下限 · 「不得少于二人」
-/
def check_7112b0c8b543_14 := floorMet 2
theorem rule_7112b0c8b543_14 (actual : Nat) : check_7112b0c8b543_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7112b0c8b543_14 1, check_7112b0c8b543_14 2, check_7112b0c8b543_14 3) = (false, true, true) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第十八条　宗教活动场所的筹备设立期由批准机关根据申请建设规模确定，寺观教堂一般不超过五年，其他固定宗教活动处所一般不超过三年。
宗教活动场所筹备设立事项，应当在筹备设立期内完成。未在筹备设立期完成的，报经筹备设立批准机关同意可以适当延长，延长期限不得超过二年。
经批准筹备设立的宗教活动场所，在筹备设立期内不得对外开放。
数量上限 · 「不超过五年」
-/
def check_8ac7202f8442_18 := ceilingMet 5
theorem rule_8ac7202f8442_18 (actual : Nat) : check_8ac7202f8442_18 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_8ac7202f8442_18 4, check_8ac7202f8442_18 5, check_8ac7202f8442_18 6) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文
第八条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育；条件不具备的地区的儿童，经县级以上教育行政部门批准，入学年龄可以推迟到七周岁。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当提出申请，由户籍所在地乡镇人民政府或者县级教育行政部门批准。申请延缓入学、休学的期限不得超过一年，期限届满后仍需要延缓入学或者休学的，应当重新提出申请。
年满周岁 · 「年满六周岁」
-/
def check_4f5560a58513_8 := floorMet 6
theorem rule_4f5560a58513_8 (actual : Nat) : check_4f5560a58513_8 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_4f5560a58513_8 5, check_4f5560a58513_8 6, check_4f5560a58513_8 7) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文
第四十二条　省教育行政部门根据国家义务教育课程方案和经济社会发展需要，具体确定教育教学内容和课程设置。
学校应当根据素质教育的要求，按照确定的教育教学内容和课程设置开展教育教学活动，合理科学安排学生的课业，保证学生每天体育锻炼时间不少于一小时。
学校不得随意调整课程或者增加、减少课时，不得占用假期、公休日、课余时间组织学生补课，不得按照考试成绩公布学生排名，不得组织或者变相组织学生参加校外培训机构举办的补习班。
数量下限 · 「不少于一小时」
-/
def check_4f5560a58513_42 := floorMet 1
theorem rule_4f5560a58513_42 (actual : Nat) : check_4f5560a58513_42 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4f5560a58513_42 0, check_4f5560a58513_42 1, check_4f5560a58513_42 2) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文
第五十三条　各级地方税务部门应当依法足额征收教育费附加和地方教育附加，各级财政部门和教育行政部门应当按照国家和本省有关规定将其主要用于支持义务教育发展。
城市维护建设税收入不低于百分之十五的比例用于城市学校建设。
比例下限 · 「不低于百分之十五」
-/
def check_4f5560a58513_53 := fractionMin 15 100
theorem rule_4f5560a58513_53 (total part : Nat) :
    check_4f5560a58513_53 total part = true ↔ 0 < total ∧ part ≤ total ∧ 15 * total - 100 * part = 0 :=
  fraction_min_gap 15 100 total part
example : (check_4f5560a58513_53 100 14, check_4f5560a58513_53 100 15, check_4f5560a58513_53 100 16, check_4f5560a58513_53 0 0, check_4f5560a58513_53 100 101) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文
第二十三条　县级以上的地方各级人民代表大会代表在本级或者下级人民代表大会常务委员会协助下，乡、民族乡、镇的人民代表大会代表在本级人民代表大会主席团协助下，按照便于组织和开展活动的原则，根据地域、领域等组成代表小组，并推选出组长、副组长。
代表小组应当建立完善活动制度，制定活动计划，注重活动实效。省、设区的市人民代表大会代表的代表小组活动一般每年安排不少于两次。县级和乡、民族乡、镇的人民代表大会代表的代表小组活动一般每年安排不少于四次。
县级以上的地方各级人民代表大会代表，可以参加下级人民代表大会代表的代表小组活动。
数量下限 · 「不少于两次」
-/
def check_f1c7849e8b92_23 := floorMet 2
theorem rule_f1c7849e8b92_23 (actual : Nat) : check_f1c7849e8b92_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f1c7849e8b92_23 1, check_f1c7849e8b92_23 2, check_f1c7849e8b92_23 3) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第四条　中华人民共和国年满十八周岁的公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_e172c3ca7463_4 := floorMet 18
theorem rule_e172c3ca7463_4 (actual : Nat) : check_e172c3ca7463_4 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_e172c3ca7463_4 17, check_e172c3ca7463_4 18, check_e172c3ca7463_4 19) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第十三条　设区的市人民代表大会代表名额基数为二百四十名，每二万五千人可以增加一名代表；人口超过一千万的，代表总名额不得超过六百五十名。
数量上限 · 「不得超过六百五十名」
-/
def check_e172c3ca7463_13 := ceilingMet 650
theorem rule_e172c3ca7463_13 (actual : Nat) : check_e172c3ca7463_13 actual = true ↔ actual - 650 = 0 :=
  ceiling_excess 650 actual
example : (check_e172c3ca7463_13 649, check_e172c3ca7463_13 650, check_e172c3ca7463_13 651) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第十四条　不设区的市、市辖区、县人民代表大会代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名；人口居住分散的县，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_e172c3ca7463_14 := ceilingMet 450
theorem rule_e172c3ca7463_14 (actual : Nat) : check_e172c3ca7463_14 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_e172c3ca7463_14 449, check_e172c3ca7463_14 450, check_e172c3ca7463_14 451) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第十五条　乡、民族乡、镇人民代表大会代表名额基数为四十五名，每一千五百人可以增加一名代表，但是，代表总名额不得超过一百六十名；人口不足二千的乡、民族乡、镇的代表总名额可以少于四十五名；人口居住分散的乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过一百六十名」
-/
def check_e172c3ca7463_15 := ceilingMet 160
theorem rule_e172c3ca7463_15 (actual : Nat) : check_e172c3ca7463_15 actual = true ↔ actual - 160 = 0 :=
  ceiling_excess 160 actual
example : (check_e172c3ca7463_15 159, check_e172c3ca7463_15 160, check_e172c3ca7463_15 161) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第三十六条　由选民直接选举人民代表大会代表的，代表候选人由各选区选民和各政党、各人民团体提名推荐。选举委员会汇总后，将代表候选人的名单及代表候选人的基本情况在选举日的十五日以前公布，并交各该选区的选民小组讨论、协商，确定正式代表候选人名单。如果所提代表候选人的人数超过《选举法》第三十一条规定的最高差额比例，由选举委员会交各该选区的选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单；对正式代表候选人不能形成较为一致意见的，进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。各该级人民代表大会主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。如果所提代表候选人的人数符合《选举法》第三十一条规定的差额比例，直接进行投票选举。如果所提代表候选人的人数超过《选举法》第三十一条规定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法根据《选举法》确定的具体差额比例，确定正式代表候选人名单，进行投票选举。
数量下限 · 「不得少于两天」
-/
def check_e172c3ca7463_36 := floorMet 2
theorem rule_e172c3ca7463_36 (actual : Nat) : check_e172c3ca7463_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e172c3ca7463_36 1, check_e172c3ca7463_36 2, check_e172c3ca7463_36 3) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第四十七条　选民如果在选举期间外出，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_e172c3ca7463_47 := ceilingMet 3
theorem rule_e172c3ca7463_47 (actual : Nat) : check_e172c3ca7463_47 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e172c3ca7463_47 2, check_e172c3ca7463_47 3, check_e172c3ca7463_47 4) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文
第二十二条　农业技术推广机构的人员构成，应当以从事农业技术推广的专业科技人员为主，其比例不得低于百分之七十。
专业科技人员应当具有中等以上有关专业学历，或者经县级以上人民政府有关部门主持的专业考核培训，达到相应的专业技术水平。
比例下限 · 「不得低于百分之七十」
-/
def check_961dcc051eac_22 := fractionMin 70 100
theorem rule_961dcc051eac_22 (total part : Nat) :
    check_961dcc051eac_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_961dcc051eac_22 100 69, check_961dcc051eac_22 100 70, check_961dcc051eac_22 100 71, check_961dcc051eac_22 0 0, check_961dcc051eac_22 100 101) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第二十条　肥料、农药、兽药、饲料及其添加剂等农业投入品销售者应当建立农业投入品购销记录，如实记载其采购、销售农业投入品的名称、生产日期、保质期、生产企业、产品登记证号或者产品批准文号、采购日期、采购来源、采购数量以及销售时间、对象、数量等事项。
农业投入品购销记录保存期限不得少于2年。禁止伪造农业投入品购销记录。
数量下限 · 「不得少于2年」
-/
def check_b94ffa642ef2_20 := floorMet 2
theorem rule_b94ffa642ef2_20 (actual : Nat) : check_b94ffa642ef2_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b94ffa642ef2_20 1, check_b94ffa642ef2_20 2, check_b94ffa642ef2_20 3) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第十七条　铁路、公路、水上、航空的货运和邮政、快递等物流运营单位应当履行下列职责：
（一）实行运输、寄递客户身份、物品信息登记制度，登记信息的保存期限不少于十二个月；
（二）实行安全查验制度，对客户身份进行查验，依照规定对运输、寄递物品进行安全检查或者开封验视，对禁止运输、寄递，存在重大安全隐患，或者客户拒绝安全查验的物品，不得运输、寄递；
（三）按照相关规定配备安全检查员和符合国家标准或者行业标准的安全检查设备；
（四）在业务操作场所建立视频图像监控和存储系统，收寄区域视频保存期限不少于九十日。
数量下限 · 「不少于十二个月」
-/
def check_0534e4eb8b9b_17 := floorMet 12
theorem rule_0534e4eb8b9b_17 (actual : Nat) : check_0534e4eb8b9b_17 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_0534e4eb8b9b_17 11, check_0534e4eb8b9b_17 12, check_0534e4eb8b9b_17 13) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第二十五条　重点目标的管理单位应当履行下列职责：
（一）制定防范和应对处置恐怖活动的预案、措施，建立工作档案，按照相关规定组织开展反恐怖主义培训和演练；
（二）设立反恐怖主义工作专项经费，配备、更新视频监控、紧急报警、隔离防撞、安检防爆等防范和处置设备、设施，根据重点目标安全防范标准配备、更新身份识别、无人驾驶航空器反制等设备、设施；
（三）指定相关机构或者责任人员负责反恐怖主义工作，明确岗位职责，落实出入登记、值守巡逻、安全背景审查等人防管理措施，并与物防和技防设备、设施相结合；
（四）实行风险评估，实时监测安全威胁，完善内部安全管理制度，定期开展安全自查；
（五）每六个月向公安机关和有关部门报告防范措施落实情况，责任人员、机构设立变更和重大基础设施改造等情况应当及时向公安机关报告；
（六）根据国土空间规划、相关标准和实际需要，将防范恐怖袭击的技防、物防设备、设施与重点目标同步设计、同步建设、同步运行；
（七）建立公共安全视频图像信息系统值班监看、信息保存使用、运行维护等管理制度，保障相关系统正常运行，采集的视频图像信息保存期限不得少于九十日；
（八）依法应当履行的其他职责。
数量下限 · 「不得少于九十日」
-/
def check_0534e4eb8b9b_25 := floorMet 90
theorem rule_0534e4eb8b9b_25 (actual : Nat) : check_0534e4eb8b9b_25 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_0534e4eb8b9b_25 89, check_0534e4eb8b9b_25 90, check_0534e4eb8b9b_25 91) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第二十八条　散装汽油、瓶装燃气销售等业务经营者、服务提供者应当如实登记购买人的单位、身份信息、通信方式和购买数量以及用途等信息，录入相关信息管理系统。对身份不明或者拒绝查验身份的，不得销售。
成品油销售灌装单位、瓶装燃气充装单位应当确定散装汽油加油、瓶装燃气充装的设备和区域，对加油、充装作业过程全程监督。散装汽油加油区域、瓶装燃气充装区域以及其他重点部位实行二十四小时视频监控，纳入重点目标管理的单位采集视频图像信息的保存期限不得少于九十日，其他单位不得少于三十日。
数量下限 · 「不得少于九十日」
-/
def check_0534e4eb8b9b_28 := floorMet 90
theorem rule_0534e4eb8b9b_28 (actual : Nat) : check_0534e4eb8b9b_28 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_0534e4eb8b9b_28 89, check_0534e4eb8b9b_28 90, check_0534e4eb8b9b_28 91) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文
第七十一条　撤职案应当写明撤职的对象和理由，并提供有关材料。
撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_139da42093eb_71 := moreThanHalf
theorem rule_139da42093eb_71 (total yes : Nat) :
    check_139da42093eb_71 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_139da42093eb_71 6 3, check_139da42093eb_71 6 4, check_139da42093eb_71 5 3, check_139da42093eb_71 5 6, check_139da42093eb_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第三十三条　因公共利益需要，依法征收农民集体所有土地的，设区的市、县（市、区）人民政府应当发布征收土地预公告，并开展拟征收土地现状调查和社会稳定风险评估。
征收土地预公告应当采用便于农村集体经济组织及其成员知晓的方式，在拟征收土地所在的乡镇和村、村民小组范围内发布，预公告时间不少于十个工作日。自征收土地预公告发布之日起，任何单位和个人不得在拟征收范围内抢栽抢建；违反规定抢栽抢建的，对抢栽抢建部分不予补偿。
数量下限 · 「不少于十个工作日」
-/
def check_c587b7d92cc5_33 := floorMet 10
theorem rule_c587b7d92cc5_33 (actual : Nat) : check_c587b7d92cc5_33 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_c587b7d92cc5_33 9, check_c587b7d92cc5_33 10, check_c587b7d92cc5_33 11) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第三十四条　拟征收土地现状调查由设区的市、县（市、区）人民政府组织相关部门或者乡镇人民政府开展。拟征收土地现状调查应当调查核实拟征收土地的位置、权属、地类、面积以及农村村民住宅、其他地上附着物和青苗等的权属、种类、数量等情况，调查结果应当由拟征收土地的所有权人、使用权人予以确认。
土地现状调查结果应当在拟征收土地所在乡镇和村、村民小组范围内公示，时间不少于五个工作日。拟征收土地的所有权人、使用权人或者其他利害关系人对调查结果有异议的，应当在公示期内提出，由负责土地现状调查的部门或者乡镇人民政府实地复核。
数量下限 · 「不少于五个工作日」
-/
def check_c587b7d92cc5_34 := floorMet 5
theorem rule_c587b7d92cc5_34 (actual : Nat) : check_c587b7d92cc5_34 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c587b7d92cc5_34 4, check_c587b7d92cc5_34 5, check_c587b7d92cc5_34 6) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第三十七条　征地补偿安置方案拟定后，设区的市、县（市、区）人民政府应当在政府门户网站、拟征收土地所在的乡镇和村、村民小组范围内进行公告，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见，公告时间不少于三十日。
超过被征地农村集体经济组织全体成员半数以上认为拟定的征地补偿安置方案不符合法律、法规规定的，设区的市、县（市、区）人民政府应当组织召开听证会，如实记录被征地农村集体经济组织及其成员的意见，根据法律、法规的规定和听证会情况修改征地补偿安置方案并予以公告。
数量下限 · 「不少于三十日」
-/
def check_c587b7d92cc5_37 := floorMet 30
theorem rule_c587b7d92cc5_37 (actual : Nat) : check_c587b7d92cc5_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c587b7d92cc5_37 29, check_c587b7d92cc5_37 30, check_c587b7d92cc5_37 31) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第五十六条　农村村民申请宅基地的，应当以户为单位向所在的农村集体经济组织提出申请；没有设立农村集体经济组织的，应当向所在的村民委员会提出申请。宅基地申请依法经农村村民集体讨论通过并在本集体范围内公示，公示时间不少于七个工作日。公示无异议或者异议不成立的，报乡镇人民政府审核批准，批准程序和时限按照省人民政府的规定执行。
农村村民出卖、出租、赠与住宅后，再申请宅基地的，不予批准。
禁止在宅基地审批中向农村村民收取耕地开垦费或者占补平衡指标费。
数量下限 · 「不少于七个工作日」
-/
def check_c587b7d92cc5_56 := floorMet 7
theorem rule_c587b7d92cc5_56 (actual : Nat) : check_c587b7d92cc5_56 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_c587b7d92cc5_56 6, check_c587b7d92cc5_56 7, check_c587b7d92cc5_56 8) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第六十六条　违反本办法第二十条规定，非法占用永久基本农田的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，按照占用面积处耕地开垦费二倍以上五倍以下的罚款；破坏种植条件的，由县级以上人民政府自然资源主管部门或者农业农村主管部门处耕地开垦费五倍以上十倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_c587b7d92cc5_66 := scaledBand 2 5
theorem rule_c587b7d92cc5_66 (base paid : Nat) :
    check_c587b7d92cc5_66 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c587b7d92cc5_66 101 201, check_c587b7d92cc5_66 101 202, check_c587b7d92cc5_66 101 505, check_c587b7d92cc5_66 101 506, check_c587b7d92cc5_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第二十六条　城乡规划报送审批前，组织编制机关应当采取论证会、听证会或者其他方式征求相关单位、专家学者和公众的意见，并依法将城乡规划草案予以公告，公告的时间不得少于三十日。
组织编制机关应当充分考虑相关单位、专家学者和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
编制城乡规划，关系群众切身利益的，组织编制机关应当组织听证。听证会应当公开举行。听证会举行三十日前，组织编制机关应当向社会公告。听证会的代表应有相关政府部门、专家学者、利害关系人参加。其中，利害关系人不得少于三分之一。
数量下限 · 「不得少于三十日」
-/
def check_dfa23be1148e_26 := floorMet 30
theorem rule_dfa23be1148e_26 (actual : Nat) : check_dfa23be1148e_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_dfa23be1148e_26 29, check_dfa23be1148e_26 30, check_dfa23be1148e_26 31) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第三十八条　建设单位在取得选址意见书后十二个月内未取得建设项目批准或者核准文件的，应当在有效期届满三十日前向核发机关提出延期申请，核发机关应当在有效期届满前作出是否准予延期的决定。延长期限不得超过六个月。未提出延期申请或者核发机关决定不予延期的，选址意见书期满自行失效。
数量上限 · 「不得超过六个月」
-/
def check_dfa23be1148e_38 := ceilingMet 6
theorem rule_dfa23be1148e_38 (actual : Nat) : check_dfa23be1148e_38 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_dfa23be1148e_38 5, check_dfa23be1148e_38 6, check_dfa23be1148e_38 7) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第四十二条　建设单位在取得建设用地规划许可证后十二个月内未取得使用土地的有关权属证明文件的，应当在有效期届满三十日前向核发机关提出延期申请，核发机关应当在有效期届满前作出是否准予延期的决定。延长期限不得超过六个月。未提出延期申请或者核发机关决定不予延期的，建设用地规划许可证期满自行失效。
数量上限 · 「不得超过六个月」
-/
def check_dfa23be1148e_42 := ceilingMet 6
theorem rule_dfa23be1148e_42 (actual : Nat) : check_dfa23be1148e_42 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_dfa23be1148e_42 5, check_dfa23be1148e_42 6, check_dfa23be1148e_42 7) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第四十四条　建设单位或者个人在取得建设工程规划许可证后十二个月内未开工建设的，应当在有效期届满三十日前向核发机关提出延期申请。核发机关应当在有效期届满前作出是否准予延期的决定。延长期限不得超过六个月。未提出延期申请或者核发机关决定不予延期的，建设工程规划许可证期满自行失效。
数量上限 · 「不得超过六个月」
-/
def check_dfa23be1148e_44 := ceilingMet 6
theorem rule_dfa23be1148e_44 (actual : Nat) : check_dfa23be1148e_44 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_dfa23be1148e_44 5, check_dfa23be1148e_44 6, check_dfa23be1148e_44 7) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第五十三条　临时建设的期限一般不超过二年。确需延期的，建设单位或者个人应当在有效期届满三十日前向原批准机关申请办理延期使用手续。延长期限不得超过一年。
数量上限 · 「不超过二年」
-/
def check_dfa23be1148e_53 := ceilingMet 2
theorem rule_dfa23be1148e_53 (actual : Nat) : check_dfa23be1148e_53 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_dfa23be1148e_53 1, check_dfa23be1148e_53 2, check_dfa23be1148e_53 3) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第七十四条　设计单位未按照城乡规划或者规划条件进行设计的，由城乡规划主管部门责令改正，造成严重后果的，没收违法所得，可以并处行业标准收费一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_dfa23be1148e_74 := scaledBand 1 2
theorem rule_dfa23be1148e_74 (base paid : Nat) :
    check_dfa23be1148e_74 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_dfa23be1148e_74 101 100, check_dfa23be1148e_74 101 101, check_dfa23be1148e_74 101 202, check_dfa23be1148e_74 101 203, check_dfa23be1148e_74 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第七十五条　对违法建设项目无法确定建设单位或者所有人的，城乡规划主管部门应当通过公共媒体、违法建设现场发布公告等形式通知建设单位或者所有人依法接受处理，公告时间不少于三十日。公告期限届满仍无法确定建设单位或者所有人的，建设工程所在地县级以上人民政府可以责成有关部门予以拆除或者没收。
数量下限 · 「不少于三十日」
-/
def check_dfa23be1148e_75 := floorMet 30
theorem rule_dfa23be1148e_75 (actual : Nat) : check_dfa23be1148e_75 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_dfa23be1148e_75 29, check_dfa23be1148e_75 30, check_dfa23be1148e_75 31) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文
第十五条　年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。依照法律被剥夺政治权利的人除外。居民年龄的计算以居民身份证为依据，无居民身份证的，以户籍登记为依据。选民资格的认定有争议的，由居民选举委员会确认。
居民委员会选举前，应当对下列表示参加选举的人员进行登记：
（一）户籍在本社区的居民；
（二）户籍不在本社区但在本社区常住的居民；
户籍不在本社区，在本社区工作六个月以上，本人申请参加选举，并且经居民选举委员会确认的社区工作者。
已在户籍所在社区或者常住社区登记参加选举的居民，不得再参加其他地方居民委员会的选举。
年满周岁 · 「年满十八周岁」
-/
def check_d2dd28b37cc8_15 := floorMet 18
theorem rule_d2dd28b37cc8_15 (actual : Nat) : check_d2dd28b37cc8_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_d2dd28b37cc8_15 17, check_d2dd28b37cc8_15 18, check_d2dd28b37cc8_15 19) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文
第十八条　选举期间外出的选民，可以书面委托本社区其他选民代为投票。每一选民接受的委托不得超过三人。候选人不得接受委托投票。实行委托投票的，被委托投票人或者委托投票人应当于选举日前到居民选举委员会办理委托凭证。
采取居民代表方式选举的，应当召开选举大会，当日进行投票选举，不得设立流动票箱，不实行委托投票。
数量上限 · 「不得超过三人」
-/
def check_d2dd28b37cc8_18 := ceilingMet 3
theorem rule_d2dd28b37cc8_18 (actual : Nat) : check_d2dd28b37cc8_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d2dd28b37cc8_18 2, check_d2dd28b37cc8_18 3, check_d2dd28b37cc8_18 4) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文
第二十二条　本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表联名，可以提出罢免居民委员会成员的要求，并说明要求罢免的理由。被提出罢免的居民委员会成员有权提出申辩意见。
罢免居民委员会成员，应当按照产生时的选举方式组织进行投票，须有选民或者户的代表过半数或者超过三分之二的居民代表投票，并须经投票人员的过半数通过。
比例下限 · 「十分之一以上」
-/
def check_d2dd28b37cc8_22 := fractionMin 1 10
theorem rule_d2dd28b37cc8_22 (total part : Nat) :
    check_d2dd28b37cc8_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_d2dd28b37cc8_22 10 0, check_d2dd28b37cc8_22 10 1, check_d2dd28b37cc8_22 10 2, check_d2dd28b37cc8_22 0 0, check_d2dd28b37cc8_22 10 11) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文
第三十条　居民代表会议由居民委员会召集。召开居民代表会议，必须有三分之二以上的组成人员参加，所作决定应当经到会人员的过半数通过。
过半数 · 「过半数」
-/
def check_d2dd28b37cc8_30 := moreThanHalf
theorem rule_d2dd28b37cc8_30 (total yes : Nat) :
    check_d2dd28b37cc8_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d2dd28b37cc8_30 6 3, check_d2dd28b37cc8_30 6 4, check_d2dd28b37cc8_30 5 3, check_d2dd28b37cc8_30 5 6, check_d2dd28b37cc8_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文
第三十四条　居民委员会实行居务公开制度。居务公开事项按《中华人民共和国城市居民委员会组织法》规定执行。
一般事项至少每季度公布一次；财务往来较多的，财务收支情况应当每月公布一次；涉及居民利益的重大事项应当随时公布。
居民委员会应当设立居务公开栏，可以采用现代信息技术进行居务公开。公布的期限不得少于十五日。居民委员会应当保证公布事项的真实性，并接受居民的查询。
数量下限 · 「不得少于十五日」
-/
def check_d2dd28b37cc8_34 := floorMet 15
theorem rule_d2dd28b37cc8_34 (actual : Nat) : check_d2dd28b37cc8_34 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_d2dd28b37cc8_34 14, check_d2dd28b37cc8_34 15, check_d2dd28b37cc8_34 16) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第二十二条　招标公告的发布应当符合招标投标法第十六条的规定。
招标公告规定的报名时间、资格预审文件或者招标文件的发放时间自招标公告发布之日起不得少于四个工作日，不得规定报名限额、限量发放数额。
招标人对投标人进行资格预审的，应当在招标公告中明确。
数量下限 · 「不得少于四个工作日」
-/
def check_25a91bd07b24_22 := floorMet 4
theorem rule_25a91bd07b24_22 (actual : Nat) : check_25a91bd07b24_22 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_25a91bd07b24_22 3, check_25a91bd07b24_22 4, check_25a91bd07b24_22 5) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第十八条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
村民年龄的计算以居民身份证为依据，无居民身份证的，以户籍登记为依据。
选民资格的认定有争议的，由村民选举委员会确认。
年满周岁 · 「年满十八周岁」
-/
def check_d0c5150030bb_18 := floorMet 18
theorem rule_d0c5150030bb_18 (actual : Nat) : check_d0c5150030bb_18 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_d0c5150030bb_18 17, check_d0c5150030bb_18 18, check_d0c5150030bb_18 19) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第二十五条　选举实行无记名投票。村民选举委员会应当按照便于选举的原则，设立村民委员会中心选举会场，进行直接投票选举；人数较多或者居住分散的村，可以设立若干投票站分别投票。中心选举会场和投票站应当设立秘密写票处。
选民因故不能直接投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票，每一村民接受委托不得超过三人。村民委员会候选人不得接受委托投票。村民选举委员会应当公布委托人和受委托人的名单。
数量上限 · 「不得超过三人」
-/
def check_d0c5150030bb_25 := ceilingMet 3
theorem rule_d0c5150030bb_25 (actual : Nat) : check_d0c5150030bb_25 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d0c5150030bb_25 2, check_d0c5150030bb_25 3, check_d0c5150030bb_25 4) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第二十八条　过半数的选民参加投票选举有效。选举所收回的总票数等于或者少于发出的选票，选举有效；多于发出的选票，选举无效。
每一张选票所选人数，等于或者少于应选人数的有效，多于应选人数的无效。
书写模糊不能辨认的选票或者在选票上书写（画）选票规定以外的标识的选票为废票。
过半数 · 「过半数」
-/
def check_d0c5150030bb_28 := moreThanHalf
theorem rule_d0c5150030bb_28 (total yes : Nat) :
    check_d0c5150030bb_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d0c5150030bb_28 6 3, check_d0c5150030bb_28 6 4, check_d0c5150030bb_28 5 3, check_d0c5150030bb_28 5 6, check_d0c5150030bb_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第三十二条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以提出罢免村民委员会成员的要求，并说明要求罢免的理由。被提出罢免的村民委员会成员有权提出申辩意见。
罢免村民委员会成员，须有登记参加选举的村民过半数投票，并须经投票的村民过半数通过。
比例下限 · 「五分之一以上」
-/
def check_d0c5150030bb_32 := fractionMin 1 5
theorem rule_d0c5150030bb_32 (total part : Nat) :
    check_d0c5150030bb_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_d0c5150030bb_32 5 0, check_d0c5150030bb_32 5 1, check_d0c5150030bb_32 5 2, check_d0c5150030bb_32 0 0, check_d0c5150030bb_32 5 6) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第四十一条　村民代表会议由村民委员会召集。村民代表会议每季度召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_d0c5150030bb_41 := moreThanHalf
theorem rule_d0c5150030bb_41 (total yes : Nat) :
    check_d0c5150030bb_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d0c5150030bb_41 6 3, check_d0c5150030bb_41 6 4, check_d0c5150030bb_41 5 3, check_d0c5150030bb_41 5 6, check_d0c5150030bb_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第四十三条　村民小组在村民委员会的组织下开展活动。村民小组会议讨论决定本村民小组的重要事项。
召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
村民小组组长由村民小组会议推选。村民小组组长任期与村民委员会的任期相同，可以连选连任。
村民小组代行农村集体经济组织职能的，由村民小组会议依照有关法律的规定讨论决定属于村民小组的集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，所作决定及实施情况应当及时向本村民小组的村民公布。
过半数 · 「过半数」
-/
def check_d0c5150030bb_43 := moreThanHalf
theorem rule_d0c5150030bb_43 (total yes : Nat) :
    check_d0c5150030bb_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d0c5150030bb_43 6 3, check_d0c5150030bb_43 6 4, check_d0c5150030bb_43 5 3, check_d0c5150030bb_43 5 6, check_d0c5150030bb_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第四十六条　村民委员会实行村务公开制度。
村务公开事项按《中华人民共和国村民委员会组织法》规定执行。一般事项至少每季度公布一次；财务往来较多的，财务收支情况应当每月公布一次；涉及村民利益的重大事项应当随时公布。
村民委员会应当设立村务公开栏，可以采用现代信息技术进行村务公开。公布的期限不得少于十五日。村民委员会应当保证公布事项的真实性，并接受村民的查询。
数量下限 · 「不得少于十五日」
-/
def check_d0c5150030bb_46 := floorMet 15
theorem rule_d0c5150030bb_46 (actual : Nat) : check_d0c5150030bb_46 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_d0c5150030bb_46 14, check_d0c5150030bb_46 15, check_d0c5150030bb_46 16) = (false, true, true) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第四十八条　村应当依法建立村务监督委员会，负责村民民主理财，监督村务公开等制度的落实。其成员一般由主任、副主任和委员三人组成，人口较多的村不超过五人，由村民会议或者村民代表会议在村民中推选产生，成员中应有具备财会和管理知识的人员。村民委员会成员及其近亲属、村报账员不得担任村务监督委员会成员。村务监督委员会任期与村民委员会相同。
村务监督委员会向村民会议和村民代表会议负责，其成员可以列席村民委员会会议和村民代表会议，参与各项协商活动。
村务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的，应当向乡、民族乡、镇的人民政府或者县级人民政府和监察机关反映。
数量上限 · 「不超过五人」
-/
def check_d0c5150030bb_48 := ceilingMet 5
theorem rule_d0c5150030bb_48 (actual : Nat) : check_d0c5150030bb_48 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_d0c5150030bb_48 4, check_d0c5150030bb_48 5, check_d0c5150030bb_48 6) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文
第四十五条　破坏林木的，依法赔偿损失，由县级以上人民政府林业主管部门责令补种破坏株数一倍以上三倍以下的树木，并处以被破坏林木价值一倍以上五倍以下的罚款；违反《中华人民共和国治安管理处罚法》的，由森林公安机关依法处理；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_e22dfacb51db_45 := scaledBand 1 5
theorem rule_e22dfacb51db_45 (base paid : Nat) :
    check_e22dfacb51db_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e22dfacb51db_45 101 100, check_e22dfacb51db_45 101 101, check_e22dfacb51db_45 101 505, check_e22dfacb51db_45 101 506, check_e22dfacb51db_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文
第四十六条　在树旁焚烧秸杆、柴草及其他行为对林木造成损害的，依法赔偿损失，由县级以上人民政府林业主管部门责令补种被损毁株数一倍以上三倍以下的树木，可以并处被损毁树木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_e22dfacb51db_46 := scaledBand 1 5
theorem rule_e22dfacb51db_46 (base paid : Nat) :
    check_e22dfacb51db_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e22dfacb51db_46 101 100, check_e22dfacb51db_46 101 101, check_e22dfacb51db_46 101 505, check_e22dfacb51db_46 101 506, check_e22dfacb51db_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文
第三十六条　发生矿山事故，矿山企业必须立即组织抢救，并迅速向上级有关部门报告，最迟不得超过24小时。重伤、死亡事故，必须立即报告矿山企业主管部门和当地劳动行政主管部门等有关部门，并按规定报告人民检察院。
矿山企业主管部门和劳动行政主管部门接到事故报告后，应按照国家规定逐级上报上级部门和同级人民政府。
数量上限 · 「不得超过24小时」
-/
def check_6ecc53321c72_36 := ceilingMet 24
theorem rule_6ecc53321c72_36 (actual : Nat) : check_6ecc53321c72_36 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_6ecc53321c72_36 23, check_6ecc53321c72_36 24, check_6ecc53321c72_36 25) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文
第三十条　违反本办法第十三条规定的，由野生动物主管部门处以二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_e509b97f3bfb_30 := ceilingMet 2000000
theorem rule_e509b97f3bfb_30 (actual : Nat) : check_e509b97f3bfb_30 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e509b97f3bfb_30 1999999, check_e509b97f3bfb_30 2000000, check_e509b97f3bfb_30 2000001) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文
第三十一条　违反本办法第二十条规定，未取得人工繁育许可证或者未按照人工繁育许可证规定人工繁育省重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的，由野生动物主管部门没收违法所得，处以二千元以下罚款，并处没收野生动物、吊销人工繁育许可证。
罚款上限 · 「二千元以下罚款」
-/
def check_e509b97f3bfb_31 := ceilingMet 200000
theorem rule_e509b97f3bfb_31 (actual : Nat) : check_e509b97f3bfb_31 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_e509b97f3bfb_31 199999, check_e509b97f3bfb_31 200000, check_e509b97f3bfb_31 200001) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文
第三十三条　饭店、餐馆等饮食服务行业利用野生动物及其制品的名称或别称作菜谱招徕顾客的，由野生动物主管部门或者工商行政管理部门责令限期改正，逾期不予改正的，处以五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_e509b97f3bfb_33 := ceilingMet 500000
theorem rule_e509b97f3bfb_33 (actual : Nat) : check_e509b97f3bfb_33 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_e509b97f3bfb_33 499999, check_e509b97f3bfb_33 500000, check_e509b97f3bfb_33 500001) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文
第四十条　未经批准或者不按批准的范围、作业方式等要求在河道、水库管理范围内采砂的，按照《河南省〈水法〉实施办法》的有关规定予以处罚。个人少量自用采矿，未在指定地点进行的，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_2c856d295ec0_40 := ceilingMet 20000
theorem rule_2c856d295ec0_40 (actual : Nat) : check_2c856d295ec0_40 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_2c856d295ec0_40 19999, check_2c856d295ec0_40 20000, check_2c856d295ec0_40 20001) = (true, true, false) := by decide

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文
第四十一条　占用水库库容，在提防、护堤地挖筑坑塘的，责令停止违法行为，排除阻碍或者采取其他补救措施，根据情节轻重，处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_2c856d295ec0_41 := ceilingMet 1000000
theorem rule_2c856d295ec0_41 (actual : Nat) : check_2c856d295ec0_41 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_2c856d295ec0_41 999999, check_2c856d295ec0_41 1000000, check_2c856d295ec0_41 1000001) = (true, true, false) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第二十八条　矿区范围划定后，地质矿产管理部门在该区域内不再受理新的申请，并对采矿权申请人保留一定的期限。矿区范围保留期：大型矿山不得超过三年，中型矿山不得超过二年，小型矿山不得超过一年。申请人逾期不申办采矿登记的，视为自动放弃。
数量上限 · 「不得超过三年」
-/
def check_82a48a07c49f_28 := ceilingMet 3
theorem rule_82a48a07c49f_28 (actual : Nat) : check_82a48a07c49f_28 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_82a48a07c49f_28 2, check_82a48a07c49f_28 3, check_82a48a07c49f_28 4) = (true, true, false) := by decide

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文
第四十八条　违反本条例第十条第三款的，应停止其有关活动，由民族行政主管部门和工商、新闻出版等有关部门按照各自的权限，没收并妥善处理有关制品、责令其停业整顿、处以五千元以下罚款；对直接责任人，责令其作出补救措施，并视其情节轻重给予行政处分；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五千元以下罚款」
-/
def check_07f843d22685_48 := ceilingMet 500000
theorem rule_07f843d22685_48 (actual : Nat) : check_07f843d22685_48 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_07f843d22685_48 499999, check_07f843d22685_48 500000, check_07f843d22685_48 500001) = (true, true, false) := by decide

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文
第十四条　基层工会委员会每届任期三年或者五年。各级地方总工会委员会和产业工会委员会每届任期五年。
各级工会应当按照法定的期限换届。因故不能按期换届的，经上一级工会批准可以提前或者延期换届，提前或者延期的时间一般不超过六个月。
数量上限 · 「不超过六个月」
-/
def check_7ed7c9915be5_14 := ceilingMet 6
theorem rule_7ed7c9915be5_14 (actual : Nat) : check_7ed7c9915be5_14 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_7ed7c9915be5_14 5, check_7ed7c9915be5_14 6, check_7ed7c9915be5_14 7) = (true, true, false) := by decide

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文
第三十一条　企业、事业单位、社会组织确需裁减人员的，应当提前三十日向工会或者全体职工说明情况。工会应当调查核实，与企业、事业单位、社会组织协商，反映职工的意见和要求。企业、事业单位、社会组织对工会提出的意见和要求，应当认真研究，给予明确答复。
提前量 · 「提前三十日」
-/
def check_7ed7c9915be5_31 := leadDifference 30
theorem rule_7ed7c9915be5_31 (actual : Nat) : check_7ed7c9915be5_31 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_7ed7c9915be5_31 29, check_7ed7c9915be5_31 30, check_7ed7c9915be5_31 31) = (-1, 0, 1) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第三十二条　施工总承包单位应当对建设工程项目的用工实名制管理负总责，将工人信息在实名制管理平台进行实名登记、管理，未经实名登记不得进入现场作业。
分包单位应当配合施工总承包单位完成实名制信息化登记工作，并对本单位实名制管理工作负责。
施工总承包单位、分包单位应当建立用工管理台账，并保存至工程完工且工资全部结清后至少三年。
施工单位、监理单位的项目经理、技术负责人、施工管理负责人、总监理工程师等主要人员应当在实名制管理平台进行实名登记。
施工、监理等单位不得利用照片、指纹膜等伪造生物识别信息进行实名制考勤或者使用其他方式制造虚假实名制考勤数据。
数量下限 · 「至少三年」
-/
def check_7e283fb819b8_32 := floorMet 3
theorem rule_7e283fb819b8_32 (actual : Nat) : check_7e283fb819b8_32 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_7e283fb819b8_32 2, check_7e283fb819b8_32 3, check_7e283fb819b8_32 4) = (false, true, true) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第三十三条　发包单位与承包单位订立书面工程施工合同时，应当约定人工费用的数额或者占工程款的比例、拨付人工费用的周期和拨付日期等事项，并及时足额将人工费用拨付到承包单位农民工工资专用账户。人工费用拨付周期不得超过一个月。
数量上限 · 「不得超过一个月」
-/
def check_7e283fb819b8_33 := ceilingMet 1
theorem rule_7e283fb819b8_33 (actual : Nat) : check_7e283fb819b8_33 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_7e283fb819b8_33 0, check_7e283fb819b8_33 1, check_7e283fb819b8_33 2) = (true, true, false) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第四十三条　建设工程缺陷责任期从工程通过竣工验收之日起计算。因发包单位导致工程无法按照规定期限进行竣工验收的，在承包单位提交竣工报告九十日后，工程自动进入缺陷责任期。
缺陷责任期一般为一年，最长不超过二年，由发包单位、承包单位双方在合同中约定。到期后，发包单位应当按照约定解除担保责任，涉及保证金的，将保证金返还承包单位。
数量上限 · 「不超过二年」
-/
def check_7e283fb819b8_43 := ceilingMet 2
theorem rule_7e283fb819b8_43 (actual : Nat) : check_7e283fb819b8_43 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_7e283fb819b8_43 1, check_7e283fb819b8_43 2, check_7e283fb819b8_43 3) = (true, true, false) := by decide

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文
第二十七条　省自然资源部门应当建立开发区工业用地保障机制，新增工业用地指标应当优先支持开发区建设，加大对新产业、新业态发展用地的支持力度，适度增加混合产业用地供给；开发区内工业、仓储物流、科创研发、生产性服务业等产业用地占比应当不低于百分之六十。
开发区工业用地供应方式应当由以出让为主向租赁、出让并重转变，推广长期租赁、先租赁后出让、弹性年期出让等相结合的供地方式。
比例下限 · 「不低于百分之六十」
-/
def check_1674a4dea68b_27 := fractionMin 60 100
theorem rule_1674a4dea68b_27 (total part : Nat) :
    check_1674a4dea68b_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_1674a4dea68b_27 100 59, check_1674a4dea68b_27 100 60, check_1674a4dea68b_27 100 61, check_1674a4dea68b_27 0 0, check_1674a4dea68b_27 100 101) =
    (false, true, true, false, false) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文
第十四条　每年十二月三十一日以前年满十八周岁的男性公民，都应当按照兵役机关的安排在当年进行初次兵役登记。公民初次兵役登记由其户籍所在地县（市、区）人民政府兵役机关负责。
县（市、区）人民政府兵役机关应当根据上级兵役机关的部署和要求，在每年十二月发布下一年兵役登记公告，明确兵役登记对象、时间、方式、流程等有关事项，组织机关、团体、企业事业组织和乡镇人民政府以及街道办事处，对本单位和本行政区域的适龄男性公民进行初次兵役登记。
机关、团体、企业事业组织和乡镇人民政府以及街道办事处，应当按照兵役登记公告要求，通知本单位和本行政区域的适龄男性公民按时进行初次兵役登记。
年满周岁 · 「年满十八周岁」
-/
def check_84b20201eed3_14 := floorMet 18
theorem rule_84b20201eed3_14 (actual : Nat) : check_84b20201eed3_14 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_84b20201eed3_14 17, check_84b20201eed3_14 18, check_84b20201eed3_14 19) = (false, true, true) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文
第三十二条　县（市、区）人民政府征兵办公室应当及时向社会公示拟批准服现役的应征公民名单，公示期不少于五个工作日，公示按照有关规定执行。对被举报和反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
公示期满，县（市、区）人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具应征公民入伍批准书，发给入伍通知书，并通知其户籍所在地的户口登记机关。
数量下限 · 「不少于五个工作日」
-/
def check_84b20201eed3_32 := floorMet 5
theorem rule_84b20201eed3_32 (actual : Nat) : check_84b20201eed3_32 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_84b20201eed3_32 4, check_84b20201eed3_32 5, check_84b20201eed3_32 6) = (false, true, true) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文
第三十五条　新兵到达新兵训练机构或者部队后，经检疫和复查，因其身体原因不适宜服现役或者政治情况不符合条件，在规定期限内作退回处理。作退回处理的期限，自新兵到达新兵训练机构或者部队之日起，至有批准权的军队政治工作部门批准后向原征集地的设区的市或者省人民政府征兵办公室发函之日止，不超过四十五日。
原征集地的设区的市人民政府征兵办公室应当及时核实退回原因以及有关情况，查验退回审批手续以及相关证明材料，核对新兵档案，办理退回人员及其档案交接手续，并按照国家和军队有关规定妥善保存和处置新兵档案。
原征集地的设区的市人民政府征兵办公室对退回人员身体复查结果有异议的，按照规定向指定的医学鉴定机构提出鉴定申请。经鉴定，符合退回条件的，由原征集地的设区的市人民政府征兵办公室接收，原征集地的县（市、区）人民政府征兵办公室应当注销其应征公民入伍批准书，通知其户籍所在地的户口登记机关。不符合退回条件的，依法继续服现役。
数量上限 · 「不超过四十五日」
-/
def check_84b20201eed3_35 := ceilingMet 45
theorem rule_84b20201eed3_35 (actual : Nat) : check_84b20201eed3_35 actual = true ↔ actual - 45 = 0 :=
  ceiling_excess 45 actual
example : (check_84b20201eed3_35 44, check_84b20201eed3_35 45, check_84b20201eed3_35 46) = (true, true, false) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第二十七条　审计机关对政府投资建设项目实施审计，应当在审计通知书确定的审计实施日起三个月内按照法定职权和程序出具审计报告。特殊情况确需延长审计期限的，经审计机关负责人批准，可以适当延长审计期限，但不得超过一个月。
数量上限 · 「不得超过一个月」
-/
def check_53c7c4463d2e_27 := ceilingMet 1
theorem rule_53c7c4463d2e_27 (actual : Nat) : check_53c7c4463d2e_27 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_53c7c4463d2e_27 0, check_53c7c4463d2e_27 1, check_53c7c4463d2e_27 2) = (true, true, false) := by decide

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文
第二十二条　教育督导机构应当根据本行政区域内的学校布局设立教育督导责任区，指派督学对责任区内学校的教育教学工作实施经常性督导，经常性督导每学期不得少于两次。
数量下限 · 「不得少于两次」
-/
def check_7fe741706a5f_22 := floorMet 2
theorem rule_7fe741706a5f_22 (actual : Nat) : check_7fe741706a5f_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7fe741706a5f_22 1, check_7fe741706a5f_22 2, check_7fe741706a5f_22 3) = (false, true, true) := by decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文
第六条　暂住人口拟在暂住地居住三日以上三十日以内的，应当在到达暂住地三日内到公安派出所或居（村）民委员会申报暂住登记。
暂住人口拟在暂住地暂住三十日以上的，应在到达暂住地七日内到公安派出所申领暂住证；整户暂住的，须申领暂住户口簿。
未满十六周岁的暂住人口不申领暂住证。
未满周岁 · 「未满十六周岁」
-/
def check_97a24fc89460_6 := younger 16
theorem rule_97a24fc89460_6 (actual : Nat) : check_97a24fc89460_6 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_97a24fc89460_6 15, check_97a24fc89460_6 16, check_97a24fc89460_6 17) = (true, false, false) := by decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文
第十条　暂住证应根据暂住人的申请，确定暂住时间，有效期限最长为一年。有效期满后需继续暂住的，应当在有效期满前十日内到当地公安派出所办理换证手续；变动暂住地址的，应当办理暂住登记变更手续。
数量上限 · 「最长为一年」
-/
def check_97a24fc89460_10 := ceilingMet 1
theorem rule_97a24fc89460_10 (actual : Nat) : check_97a24fc89460_10 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_97a24fc89460_10 0, check_97a24fc89460_10 1, check_97a24fc89460_10 2) = (true, true, false) := by decide

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文
第十条　未成年人的父母或者其他监护人不得实施下列行为：
（一）虐待、遗弃、非法送养未成年人或者对未成年人实施家庭暴力；
（二）放任、教唆、胁迫或者利用未成年人实施违法犯罪行为；
（三）放任、唆使、强迫未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害；
（四）放任、唆使、强迫未成年人文身、吸烟（含电子烟）、饮酒、赌博、流浪乞讨或者欺凌他人；
（五）放任、教唆未成年人进行危害身心健康的表演活动，强迫未成年人参加商业性活动；
（六）放任、迫使应当接受义务教育的未成年人失学、辍学、旷课；
（七）放任未成年人沉迷网络，接触危害或者可能影响其身心健康的图书、报刊、电影、广播电视节　目、音像制品、电子出版物和网络信息等；
（八）放任未成年人夜不归宿、离家出走或者进入营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所；
（九）允许、迫使未成年人从事国家规定以外的劳动；
（十）允许、迫使未成年人结婚或者为未成年人订立婚约；
（十一）违法处分、侵吞未成年人的财产或者利用未成年人牟取不正当利益；
（十二）因性别、身体状况、智力等歧视未成年人；
（十三）让未满八周岁或者由于身体、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护；
（十四）让未满十六周岁的未成年人脱离监护单独生活；
（十五）其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
父母对未成年的继子女、养子女、非婚生子女，应当依法履行监护职责、抚养义务和家庭教育责任，不得歧视、虐待、遗弃、非法送养或者实施家庭暴力。
未满周岁 · 「未满八周岁」
-/
def check_fdb00678f43a_10 := younger 8
theorem rule_fdb00678f43a_10 (actual : Nat) : check_fdb00678f43a_10 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_fdb00678f43a_10 7, check_fdb00678f43a_10 8, check_fdb00678f43a_10 9) = (true, false, false) := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文
第十九条　任何单位和个人，不得进行开垦、采矿、采石、采砂、取土、造墓、修筑工程设施、违反操作技术规程采脂、采种、挖笋、掘根、剥树皮、过度修枝及其他毁坏森林、林木、林地的行为。
临时使用林地进行建设项目施工和地质勘查的，必须报经县级以上人民政府林业主管部门批准后，方可按照规定办理有关手续。施工中必须采取保护林地的措施，不得造成滑坡、塌陷、水土流失。因上述行为造成林地破坏的单位和个人，应当恢复种植条件，限期植树造林，依法赔偿损失。逾期不造林的，由县级以上人民政府林业主管部门组织造林，费用由破坏林地的单位或者个人承担。
临时使用林地的期限不得超过两年。
数量上限 · 「不得超过两年」
-/
def check_d27e3fa95473_19 := ceilingMet 2
theorem rule_d27e3fa95473_19 (actual : Nat) : check_d27e3fa95473_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d27e3fa95473_19 1, check_d27e3fa95473_19 2, check_d27e3fa95473_19 3) = (true, true, false) := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文
第三十四条　违反本条例规定，在二十五度以上的陡坡和风沙危害严重的平原沙区毁坏林地开垦种植农作物的，由县级以上人民政府林业主管部门责令限期植树造林；逾期不植树造林的，处以每平方米二元以下罚款。
罚款上限 · 「二元以下罚款」
-/
def check_d27e3fa95473_34 := ceilingMet 200
theorem rule_d27e3fa95473_34 (actual : Nat) : check_d27e3fa95473_34 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_d27e3fa95473_34 199, check_d27e3fa95473_34 200, check_d27e3fa95473_34 201) = (true, true, false) := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文
第十六条　省、设区的市人民政府标准化行政主管部门应当组织专家或者委托标准化技术委员会组成专家审查组进行技术审查，专家审查组的人数应当为七人以上单数，重点对地方标准的下列事项进行审查：
（一）是否符合法律、法规规定，是否属于地方标准的制定事项范围；
（二）技术要求是否具有科学性、合理性和适用性，且不低于相关国家标准、行业标准的技术要求，是否与有关标准协调配套；
（三）是否妥善处理分歧意见；
（四）需要技术审查的其他事项。
专家审查组审查应当采取表决方式，四分之三以上成员同意方为通过。
比例下限 · 「四分之三以上」
-/
def check_e1751eec006a_16 := fractionMin 3 4
theorem rule_e1751eec006a_16 (total part : Nat) :
    check_e1751eec006a_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 4 * part = 0 :=
  fraction_min_gap 3 4 total part
example : (check_e1751eec006a_16 4 2, check_e1751eec006a_16 4 3, check_e1751eec006a_16 4 4, check_e1751eec006a_16 0 0, check_e1751eec006a_16 4 5) =
    (false, true, true, false, false) := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文
第二十一条　团体标准、企业标准的制定单位应当定期组织开展标准复审，复审周期不超过五年。
数量上限 · 「不超过五年」
-/
def check_e1751eec006a_21 := ceilingMet 5
theorem rule_e1751eec006a_21 (actual : Nat) : check_e1751eec006a_21 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_e1751eec006a_21 4, check_e1751eec006a_21 5, check_e1751eec006a_21 6) = (true, true, false) := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文
第二十七条　穿越林区的铁路、公路、电力、电信线路、石油天然气管道，其经营或者建设单位应当采取防火措施，在森林火灾危险地段设置固定的森林防火安全警示标志。
在林区经营宾馆、饭店、食品摊点、娱乐场所及各种旅游观光项目的单位和个人、以及工矿企业应当按照规定配备必要的防火设施、器材，设置森林防火宣传标语，对客人进行防火安全宣传，经常性地开展安全教育和安全隐患排查，及时消除火灾隐患。
在林区依托森林资源从事旅游观光活动的经营者，每年应当将不低于百分之五的门票收入用于本区的森林防灭火。
比例下限 · 「不低于百分之五」
-/
def check_af5eaa2da33e_27 := fractionMin 5 100
theorem rule_af5eaa2da33e_27 (total part : Nat) :
    check_af5eaa2da33e_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_af5eaa2da33e_27 100 4, check_af5eaa2da33e_27 100 5, check_af5eaa2da33e_27 100 6, check_af5eaa2da33e_27 0 0, check_af5eaa2da33e_27 100 101) =
    (false, true, true, false, false) := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文
第二十三条　从国外引进的种子、苗木及其他繁殖材料应当按负责审批的植物检疫机构的要求和确认的地点进行隔离试种。一年生植物试种期不得少于一个生育周期；多年生植物不得少于二年。试种期满，经省植物检疫机构认可，方可分散种植。
数量下限 · 「不得少于二年」
-/
def check_1dfc8830a085_23 := floorMet 2
theorem rule_1dfc8830a085_23 (actual : Nat) : check_1dfc8830a085_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1dfc8830a085_23 1, check_1dfc8830a085_23 2, check_1dfc8830a085_23 3) = (false, true, true) := by decide

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文
第三十九条　制造、销售冥币、纸扎实物等封建迷信殡葬用品的或在火葬区销售棺材等土葬用品的，由民政部门会同工商行政管理部门予以没收，可以并处制造、销售金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_64bafba1d763_39 := scaledBand 1 3
theorem rule_64bafba1d763_39 (base paid : Nat) :
    check_64bafba1d763_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_64bafba1d763_39 101 100, check_64bafba1d763_39 101 101, check_64bafba1d763_39 101 303, check_64bafba1d763_39 101 304, check_64bafba1d763_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第二十九条　从事修理、加工服务的经营者，应当按照国家规定或者双方约定提供服务，按期交货，保证质量。提供服务时，应当事先告知消费者修理、加工所需要的零部件、材料、价格、期限等情况。
经营者不得偷换零部件或者更换不需要更换的零部件，不得虚列修理项目或者谎称更换零部件。
经营者对修理的部位应当予以包修，包修责任期不得少于六十日。包修责任期自商品修复交付消费者之日起计算。
数量下限 · 「不得少于六十日」
-/
def check_c45a9b0f604d_29 := floorMet 60
theorem rule_c45a9b0f604d_29 (actual : Nat) : check_c45a9b0f604d_29 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_c45a9b0f604d_29 59, check_c45a9b0f604d_29 60, check_c45a9b0f604d_29 61) = (false, true, true) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第五十一条　经营者有下列情形之一，侵害消费者权益的，有关法律、法规有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由工商行政管理部门责令改正，可以根据情节单处或者并处警告、没收违法所得，处以违法所得一倍以上五倍以下的罚款，没有违法所得的，处以一万元以下的罚款，情节严重的，从重处罚，责令停业整顿：
（一）以合同的格式条款、通知、声明、店堂告示为据侵害消费者合法权益的；
（二）利用邮购、电视直销、互联网销售、电话销售等方式骗取价款而不提供或者不按照约定提供商品或者服务的；
（三）以预收款方式提供商品或者服务未履行约定的；
（四）租赁他人柜台或者场地的经营者不标明真实名称和标记的，经营者出租柜台或销售场地不标明位置和范围的；
（五）对存在严重缺陷的商品或者服务不立即停止销售或服务的，对已经售出的商品或提供的服务不采取召回等补救措施的；
（六）提供商品或者服务时，强制消费者提供与消费无关的个人信息，或者未经消费者同意擅自将消费者个人信息向第三人披露的；
（七）商品房经营者违反本条例第十七条规定的；
（八）公共服务行业和其他具有独占地位行业的经营者，违反本条例第十八条规定的；
（九）洗染业经营者违反第十九条规定的；
（十）装饰装修业经营者违反第二十条规定的；
（十一）汽车经营者违反第二十一条规定的；
（十二）非学历教育培训服务机构违反第二十二条第二款规定的；
（十三）旅游服务业经营者违反本条例第二十四条规定的；
（十四）食品经营者、餐饮业经营者违反第二十五条规定的；
（十五）违反本条例第二十六条规定的；
（十六）中介服务经营者违反本条例第二十八条规定的；
（十七）修理业经营者违反本条例第二十九条第二款规定的；
（十八）违反本条例第三十条规定的。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_c45a9b0f604d_51 := scaledBand 1 5
theorem rule_c45a9b0f604d_51 (base paid : Nat) :
    check_c45a9b0f604d_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c45a9b0f604d_51 101 100, check_c45a9b0f604d_51 101 101, check_c45a9b0f604d_51 101 505, check_c45a9b0f604d_51 101 506, check_c45a9b0f604d_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第三十五条　按照消防技术标准不需要设置火灾自动报警系统的养老院、福利院、寄宿制学校、幼儿园、学生校外托管机构、小旅店、小型娱乐场所以及生产、存储、经营与居住为一体不超过2人的场所，应当在容易发生火灾部位设置独立式火灾探测报警器。
学生、员工宿舍等居住场所应当设置智能型电气线路保护装置。
数量上限 · 「不超过2人」
-/
def check_c61207ddad50_35 := ceilingMet 2
theorem rule_c61207ddad50_35 (actual : Nat) : check_c61207ddad50_35 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c61207ddad50_35 1, check_c61207ddad50_35 2, check_c61207ddad50_35 3) = (true, true, false) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第四十一条　消防控制室应当按照国家标准配备值班操作人员，实行24小时值班制度，每班不少于2人。
数量下限 · 「不少于2人」
-/
def check_c61207ddad50_41 := floorMet 2
theorem rule_c61207ddad50_41 (actual : Nat) : check_c61207ddad50_41 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c61207ddad50_41 1, check_c61207ddad50_41 2, check_c61207ddad50_41 3) = (false, true, true) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第五十九条　公安机关消防机构实施消防监督检查时，检查人员不得少于两人，并出示证件。被检查单位或者个人应当如实提供情况和资料，涉及国家秘密和商业秘密的，消防监督检查人员应当保密。
实施消防监督检查时，应当填写消防监督检查记录，记载消防监督检查情况，并由被检查单位现场负责人或者陪同人员签名确认；被检查单位现场负责人或者陪同人员拒不签名的，应当在消防监督检查记录中注明。
数量下限 · 「不得少于两人」
-/
def check_c61207ddad50_59 := floorMet 2
theorem rule_c61207ddad50_59 (actual : Nat) : check_c61207ddad50_59 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c61207ddad50_59 1, check_c61207ddad50_59 2, check_c61207ddad50_59 3) = (false, true, true) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第六十五条　公安机关消防机构在消防监督检查中发现火灾隐患的，应当通知有关单位或者个人立即采取措施消除隐患；不及时消除隐患可能严重威胁公共安全的，公安机关消防机构应当依照规定对危险部位或者场所采取临时查封措施。
实施临时查封后，当事人请求进入被查封的危险部位或者场所整改火灾隐患的，应当允许。但不得在被查封的危险部位和场所从事生产经营活动。有关单位或者个人应当做好被查封期间的安全防范工作，防止事故发生。
临时查封期限不得超过一个月，但逾期未消除火灾隐患的，临时查封期限经批准可以延长。对经济和社会生活影响较大的临时查封措施，由公安机关消防机构提出意见，并由公安机关报请本级人民政府依法决定。
数量上限 · 「不得超过一个月」
-/
def check_c61207ddad50_65 := ceilingMet 1
theorem rule_c61207ddad50_65 (actual : Nat) : check_c61207ddad50_65 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c61207ddad50_65 0, check_c61207ddad50_65 1, check_c61207ddad50_65 2) = (true, true, false) := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文
第三十条　价格认定机构应当建立健全档案管理制度，对价格认定中形成的有关资料、文件、照片等及时整理归档，对有关资料、数据等应当予以保密。
价格认定档案资料的保管期限，一般案件应当不少于三十年，重大案件应当永久保存。
价格认定人员对认定过程中需要保密的事项应当予以保密。
数量下限 · 「不少于三十年」
-/
def check_7a7a9e3bc31f_30 := floorMet 30
theorem rule_7a7a9e3bc31f_30 (actual : Nat) : check_7a7a9e3bc31f_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7a7a9e3bc31f_30 29, check_7a7a9e3bc31f_30 30, check_7a7a9e3bc31f_30 31) = (false, true, true) := by decide

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文
第四十条　违反本条例第二十七条规定，明知非法生产经营烟草专卖品为其提供场所的，由烟草专卖行政主管部门处违法所得一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_c80d7d012819_40 := scaledBand 1 3
theorem rule_c80d7d012819_40 (base paid : Nat) :
    check_c80d7d012819_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c80d7d012819_40 101 100, check_c80d7d012819_40 101 101, check_c80d7d012819_40 101 303, check_c80d7d012819_40 101 304, check_c80d7d012819_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文
第四十一条　违反本条例第二十八条规定，销售非法流入境内市场的烟草制品的，由烟草专卖行政主管部门没收违法所得和涉案烟草制品，并处烟草制品货值总额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_c80d7d012819_41 := scaledBand 1 3
theorem rule_c80d7d012819_41 (base paid : Nat) :
    check_c80d7d012819_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c80d7d012819_41 101 100, check_c80d7d012819_41 101 101, check_c80d7d012819_41 101 303, check_c80d7d012819_41 101 304, check_c80d7d012819_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第二十五条　管道燃气经营企业因管道施工、检修等非突发性原因确需降压或者暂停供气的，应当提前四十八小时将降压或者暂停供气、恢复供气的时间以及影响区域予以公告或者书面通知燃气用户。居民燃气用户恢复供气的时间不得安排在二十二时至次日六时之间。
因突发性原因造成降压或者暂停供气的，管道燃气经营企业应当在组织抢修的同时及时通知燃气用户，并尽快恢复供气。
燃气经营企业停业、歇业的，应当事先对其供气范围内燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地燃气管理部门报告，经批准后方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_1132a22bf4fd_25 := leadDifference 48
theorem rule_1132a22bf4fd_25 (actual : Nat) : check_1132a22bf4fd_25 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_1132a22bf4fd_25 47, check_1132a22bf4fd_25 48, check_1132a22bf4fd_25 49) = (-1, 0, 1) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第二十三条　首次业主大会筹备组履行下列职责：
（一）确认并公示业主身份、业主人数以及所拥有的专有部分面积；
（二）确定首次业主大会会议召开的时间、地点、形式和内容；
（三）拟定业主公约或者管理规约、业主大会议事规则；
（四）拟定首次业主大会会议表决规则；
拟定业主委员会组成人员候选人产生办法，确定业主委员会组成人员候选人名单，拟定业主委员会选举办法；
（六）完成召开首次业主大会会议的其他准备工作。
前款内容应当在首次业主大会会议召开十五日前以书面形式在物业管理区域内显著位置公告，公告时间不少于七日。
数量下限 · 「不少于七日」
-/
def check_f97e84ca3def_23 := floorMet 7
theorem rule_f97e84ca3def_23 (actual : Nat) : check_f97e84ca3def_23 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_f97e84ca3def_23 6, check_f97e84ca3def_23 7, check_f97e84ca3def_23 8) = (false, true, true) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第三十七条　除业主自行管理外，物业管理区域有下列情形之一的，街道办事处、乡镇人民政府应当组建物业管理委员会,作为承担业主委员会职责的临时机构：
（一）未达到成立业主大会条件的；
达到成立业主大会条件但未能自行成立，经街道办事处、乡镇人民政府组织仍未能成立的；
未能选举产生业主委员会或者业主委员会未完成换届选举，经街道办事处、乡镇人民政府组织仍未能选举产生业主委员会或者新一届业主委员会的。
物业管理委员会应当组织业主共同决定物业管理事项，推动成立业主大会并选举产生业主委员会。物业管理委员会自业主委员会选举产生之日起自行解散。
物业管理委员会的任期一般不超过三年。期满仍未推动成立业主大会、选举产生业主委员会的，由街道办事处、乡镇人民政府重新组建物业管理委员会。
数量上限 · 「不超过三年」
-/
def check_f97e84ca3def_37 := ceilingMet 3
theorem rule_f97e84ca3def_37 (actual : Nat) : check_f97e84ca3def_37 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f97e84ca3def_37 2, check_f97e84ca3def_37 3, check_f97e84ca3def_37 4) = (true, true, false) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第五十五条　业主委员会应当在物业服务合同期限届满前九十日组织召开业主大会，决定续聘或者选聘物业服务企业。倡导业主大会采用招投标方式续聘或者选聘物业服务企业。
物业服务企业决定不再续签物业服务合同的，应当在合同期限届满前九十日书面告知业主或者业主委员会，但是合同对通知期限另有约定的除外，同时报告街道办事处、乡镇人民政府。
物业服务合同期限届满，业主大会未作出选聘或者续聘决定，物业服务企业按照原合同约定继续提供服务的，原物业服务合同继续有效，但是服务期限为不定期。当事人可以随时解除不定期物业服务合同，但应当提前六十日书面告知另一方当事人，并报街道办事处、乡镇人民政府。
提前量 · 「提前六十日」
-/
def check_f97e84ca3def_55 := leadDifference 60
theorem rule_f97e84ca3def_55 (actual : Nat) : check_f97e84ca3def_55 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_f97e84ca3def_55 59, check_f97e84ca3def_55 60, check_f97e84ca3def_55 61) = (-1, 0, 1) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第六十三条　鼓励老旧小区业主为满足日常生活需要加装电梯。加装电梯由老旧小区主管单位或者业主委员会负责组织，需经单元（栋）三分之二以上业主同意。相关业主应当配合，不得阻拦。规划、住房城乡建设、财政、国土资源、质监、环保等有关行政部门应当支持。
比例下限 · 「三分之二以上」
-/
def check_f97e84ca3def_63 := fractionMin 2 3
theorem rule_f97e84ca3def_63 (total part : Nat) :
    check_f97e84ca3def_63 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f97e84ca3def_63 3 1, check_f97e84ca3def_63 3 2, check_f97e84ca3def_63 3 3, check_f97e84ca3def_63 0 0, check_f97e84ca3def_63 3 4) =
    (false, true, true, false, false) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第三十三条　省人民政府有关部门或者省辖市人民政府发送维护国家安全、服务社会公共利益、倡导社会公序良俗、预防或者处置突发事件、提醒群众防灾避灾等公益性信息的，应当提前五个工作日向省电信管理机构提供信息发送时间、内容、范围、频次、机构等信息，由省电信管理机构协调电信业务经营者发送。
涉及自然灾害、事故灾难、公共卫生事件和社会安全事件预警和处置等应急公益性信息，情况紧急需要先行发送的，电信业务经营者应当按照有关应急预案和机制及时发送，有关部门事后应当向省电信管理机构提供相关信息。
提前量 · 「提前五个工作日」
-/
def check_c2668f00ea28_33 := leadDifference 5
theorem rule_c2668f00ea28_33 (actual : Nat) : check_c2668f00ea28_33 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_c2668f00ea28_33 4, check_c2668f00ea28_33 5, check_c2668f00ea28_33 6) = (-1, 0, 1) := by decide

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文
第十六条　盐业行政执法人员执行公务时，不得少于两人，并应主动出示执法证件，佩戴盐政执法标志。
数量下限 · 「不得少于两人」
-/
def check_8dffd0848354_16 := floorMet 2
theorem rule_8dffd0848354_16 (actual : Nat) : check_8dffd0848354_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8dffd0848354_16 1, check_8dffd0848354_16 2, check_8dffd0848354_16 3) = (false, true, true) := by decide

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文
第二十八条　违反本条例第九条、第十条、第十九条、第二十条、第二十二条、第二十三条规定的，由盐业行政主管部门责令停止违法行为，没收违法盐产品和违法所得，并处以违法盐产品价值一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_8dffd0848354_28 := scaledBand 1 3
theorem rule_8dffd0848354_28 (base paid : Nat) :
    check_8dffd0848354_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8dffd0848354_28 101 100, check_8dffd0848354_28 101 101, check_8dffd0848354_28 101 303, check_8dffd0848354_28 101 304, check_8dffd0848354_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文
第二十九条　违反本条例第十一条、第十二条、第十三条规定的，由盐业行政主管部门没收违法盐产品和违法所得，并处以违法盐产品价值或违法所得三倍以上五倍以下的罚款；情节严重的，没收其用于生产的设备、工具和原材料；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_8dffd0848354_29 := scaledBand 3 5
theorem rule_8dffd0848354_29 (base paid : Nat) :
    check_8dffd0848354_29 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_8dffd0848354_29 101 302, check_8dffd0848354_29 101 303, check_8dffd0848354_29 101 505, check_8dffd0848354_29 101 506, check_8dffd0848354_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文
第三十一条　违反本条例第二十五条规定的，由盐业行政主管部门没收违法盐产品和违法所得，并处以违法盐产品价值或违法所得三倍以上五倍以下的罚款；给用户造成损失的，依法给予赔偿；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_8dffd0848354_31 := scaledBand 3 5
theorem rule_8dffd0848354_31 (base paid : Nat) :
    check_8dffd0848354_31 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_8dffd0848354_31 101 302, check_8dffd0848354_31 101 303, check_8dffd0848354_31 101 505, check_8dffd0848354_31 101 506, check_8dffd0848354_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文
第十九条　信用主体守信信息可以长期公示。
信用主体失信信息披露期限依照有关规定执行，最长不超过五年，超过披露期限的转为档案保存。
信用主体被列入失信联合惩戒对象名单，其失信信息披露期限届满时尚未被移出名单的，失信信息披露期限延至被移出名单之日。
法律、法规对社会信用信息的披露期限另有规定的，从其规定。
数量上限 · 「不超过五年」
-/
def check_d26d6050f7b1_19 := ceilingMet 5
theorem rule_d26d6050f7b1_19 (actual : Nat) : check_d26d6050f7b1_19 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_d26d6050f7b1_19 4, check_d26d6050f7b1_19 5, check_d26d6050f7b1_19 6) = (true, true, false) := by decide

end LocalLaw.Supplement
