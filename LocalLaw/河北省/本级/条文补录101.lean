import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第十三条　单位被授予专利权和转化专利后，应当落实职务发明创造的发明人、设计人和对转化专利做出重要贡献的人员的奖励和报酬。奖励和报酬的方式、数额可以由单位规定或者与发明人、设计人和对转化专利做出重要贡献的人员约定；未规定也未约定的，应当按照下列标准给予奖励和报酬：
（一）自专利权公告之日起三个月内发给不低于法律、法规规定最低标准的奖金；
（二）将专利自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该专利的营业利润中提取不低于百分之五的比例；
（三）将专利许可他人实施或者转让的，从许可净收入或者转让净收入中提取不低于百分之五十的比例；
（四）利用专利作价投资的，从形成的股份或者出资比例中提取不低于百分之五十的比例。
国家设立的研究开发机构、高等院校、中等职业学校将专利许可他人实施、转让、作价投资的，应当从许可净收入、转让净收入或者形成的股份、出资比例中提取不低于百分之七十的比例，对职务发明创造的发明人、设计人和对转化专利做出重要贡献的人员给予奖励和报酬。对主要发明人、设计人和对转化专利做出重要贡献人员中的主要人员的奖励和报酬的份额不低于总额的百分之五十。
职务发明创造的发明人、设计人和对转化专利做出重要贡献的人员可以依法维护自己获得奖励和报酬的权利。
比例下限 · 「不低于百分之七十」
-/
def check_d0d27f7af7c3_13 := fractionMin 70 100
theorem rule_d0d27f7af7c3_13 (total part : Nat) :
    check_d0d27f7af7c3_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_d0d27f7af7c3_13 100 69, check_d0d27f7af7c3_13 100 70, check_d0d27f7af7c3_13 100 71, check_d0d27f7af7c3_13 0 0, check_d0d27f7af7c3_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第二十七条　管理专利工作的部门处理专利侵权纠纷案件时，可以根据当事人的意愿进行调解，当事人达成一致的，制作调解协议书；调解不成的，应当及时作出处理决定。
管理专利工作的部门处理专利侵权纠纷，应当自立案之日起三个月内结案。因案件特别复杂需要延长的，应当报部门负责人批准，但延长期限最长不得超过一个月。
处理专利侵权纠纷案件中的公告、鉴定、中止期间不计算在前款规定的处理期限之内。
数量上限 · 「最长不得超过一个月」
-/
def check_d0d27f7af7c3_27 := ceilingMet 1
theorem rule_d0d27f7af7c3_27 (actual : Nat) : check_d0d27f7af7c3_27 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_d0d27f7af7c3_27 0, check_d0d27f7af7c3_27 1, check_d0d27f7af7c3_27 2) = (true, true, false) := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第五十一条　单位和个人为明知是假冒专利行为提供资金、场所、生产设备以及运输、销售、广告、印刷等生产经营的便利条件的，由管理专利工作的部门责令改正，有违法所得的，没收违法所得。违法所得二万元以上的，可以处违法所得一倍以上三倍以下的罚款；没有违法所得或者违法所得二万元以下的，可以处五千元以上一万五千元以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_d0d27f7af7c3_51 := scaledBand 1 3
theorem rule_d0d27f7af7c3_51 (base paid : Nat) :
    check_d0d27f7af7c3_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d0d27f7af7c3_51 101 100, check_d0d27f7af7c3_51 101 101, check_d0d27f7af7c3_51 101 303, check_d0d27f7af7c3_51 101 304, check_d0d27f7af7c3_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第五十四条　违反本条例规定，不具备相应执业资质、资格而开展专利代理业务的，由省人民政府管理专利工作的部门责令停止违法行为，没收违法所得，并处违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_d0d27f7af7c3_54 := scaledBand 1 5
theorem rule_d0d27f7af7c3_54 (base paid : Nat) :
    check_d0d27f7af7c3_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_d0d27f7af7c3_54 101 100, check_d0d27f7af7c3_54 101 101, check_d0d27f7af7c3_54 101 505, check_d0d27f7af7c3_54 101 506, check_d0d27f7af7c3_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文
第三十九条　县级以上人民政府有关部门在政府采购中，应当落实国家有关中小企业政府采购的相关优惠政策，向中小企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上；其中，预留给小型微型企业的比例不低于百分之六十。中小企业无法提供的商品和服务除外。鼓励大中型企业与小型微型企业组成联合体共同参加政府采购，按照有关规定给予联合体一定比例的价格扣除。
政府采购不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行差别待遇或者歧视待遇。
政府采购部门应当在政府采购监督管理部门指定的媒体上及时向社会公开发布采购信息，为中小企业获得政府采购合同提供指导和服务。
比例下限 · 「不低于百分之六十」
-/
def check_8d41e432a84e_39 := fractionMin 60 100
theorem rule_8d41e432a84e_39 (total part : Nat) :
    check_8d41e432a84e_39 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_8d41e432a84e_39 100 59, check_8d41e432a84e_39 100 60, check_8d41e432a84e_39 100 61, check_8d41e432a84e_39 0 0, check_8d41e432a84e_39 100 101) =
    (false, true, true, false, false) := by decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文
第六条　乡镇人民代表大会会议每年至少举行一次，一般举行两次。会议召开的日期由乡镇人民代表大会主席团决定，并予以公布。
遇有特殊情况，乡镇人民代表大会主席团可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，乡镇人民代表大会主席团可以另行决定，并予以公布。
乡镇人民代表大会主席团认为必要，或者经过五分之一以上代表提议，可以临时召集乡镇人民代表大会会议。
乡镇人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「五分之一以上」
-/
def check_adb475454362_6 := fractionMin 1 5
theorem rule_adb475454362_6 (total part : Nat) :
    check_adb475454362_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_adb475454362_6 5 0, check_adb475454362_6 5 1, check_adb475454362_6 5 2, check_adb475454362_6 0 0, check_adb475454362_6 5 6) =
    (false, true, true, false, false) := by decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文
第七条　乡镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内举行，由上届人民代表大会主席团召集，会期不少于两天。
数量下限 · 「不少于两天」
-/
def check_adb475454362_7 := floorMet 2
theorem rule_adb475454362_7 (actual : Nat) : check_adb475454362_7 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_adb475454362_7 1, check_adb475454362_7 2, check_adb475454362_7 3) = (false, true, true) := by decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文
第八条　乡镇人民代表大会会议，必须有三分之二以上代表出席，方能举行。
乡镇人民代表大会进行选举和通过决议，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_adb475454362_8 := moreThanHalf
theorem rule_adb475454362_8 (total yes : Nat) :
    check_adb475454362_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_adb475454362_8 6 3, check_adb475454362_8 6 4, check_adb475454362_8 5 3, check_adb475454362_8 5 6, check_adb475454362_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文
第十五条　乡镇人民代表大会代表提出的对各方面工作的建议、批评和意见，由主席团交有关机关和组织研究办理。有关机关和组织从交办之日起一个月内，至迟不超过二个月答复代表。
乡镇人民代表大会代表的建议、批评和意见的办理情况，由主席团向乡镇人民代表大会报告，并予以公开。
数量上限 · 「不超过二个月」
-/
def check_adb475454362_15 := ceilingMet 2
theorem rule_adb475454362_15 (actual : Nat) : check_adb475454362_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_adb475454362_15 1, check_adb475454362_15 2, check_adb475454362_15 3) = (true, true, false) := by decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文
第三十五条　乡镇人民代表大会代表受原选区选民的监督。原选区选民有权罢免自己选出的代表。罢免代表必须经原选区过半数的选民通过。
过半数 · 「过半数」
-/
def check_adb475454362_35 := moreThanHalf
theorem rule_adb475454362_35 (total yes : Nat) :
    check_adb475454362_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_adb475454362_35 6 3, check_adb475454362_35 6 4, check_adb475454362_35 5 3, check_adb475454362_35 5 6, check_adb475454362_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文
第十条　代表建议、批评和意见可以由代表一人提出，也可以由代表联名提出。代表联名提出的，应当主要基于代表共同调查研究，领衔代表应当采取适当方式组织联名代表充分酝酿讨论，联名代表应当确认建议、批评和意见的内容真实表达自己的意愿，不应当在不了解建议、批评和意见内容的情况下被动联名。代表团提出建议、批评和意见，应当经代表团全体代表的过半数同意通过。
过半数 · 「过半数」
-/
def check_4a7ff8c618e2_10 := moreThanHalf
theorem rule_4a7ff8c618e2_10 (total yes : Nat) :
    check_4a7ff8c618e2_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4a7ff8c618e2_10 6 3, check_4a7ff8c618e2_10 6 4, check_4a7ff8c618e2_10 5 3, check_4a7ff8c618e2_10 5 6, check_4a7ff8c618e2_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文
第七条　常务委员会会议必须有常务委员会全体组成人员的过半数出席，方可举行。
常务委员会举行会议，常务委员会组成人员应当按时出席。有特殊原因不能出席会议的，应当按照有关规定请假。
过半数 · 「过半数」
-/
def check_f3694bfb8133_7 := moreThanHalf
theorem rule_f3694bfb8133_7 (total yes : Nat) :
    check_f3694bfb8133_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3694bfb8133_7 6 3, check_f3694bfb8133_7 6 4, check_f3694bfb8133_7 5 3, check_f3694bfb8133_7 5 6, check_f3694bfb8133_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文
第四十二条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_f3694bfb8133_42 := moreThanHalf
theorem rule_f3694bfb8133_42 (total yes : Nat) :
    check_f3694bfb8133_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3694bfb8133_42 6 3, check_f3694bfb8133_42 6 4, check_f3694bfb8133_42 5 3, check_f3694bfb8133_42 5 6, check_f3694bfb8133_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文
第七条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_e331197abdc3_7 := fractionMin 2 3
theorem rule_e331197abdc3_7 (total part : Nat) :
    check_e331197abdc3_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_e331197abdc3_7 3 1, check_e331197abdc3_7 3 2, check_e331197abdc3_7 3 3, check_e331197abdc3_7 0 0, check_e331197abdc3_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文
第十二条　省人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程和关于会议其他准备事项的决定。
预备会议由省人民代表大会常务委员会主持。每届省人民代表大会第一次会议的预备会议，由上届省人民代表大会常务委员会主持。
预备会议决定事项，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e331197abdc3_12 := moreThanHalf
theorem rule_e331197abdc3_12 (total yes : Nat) :
    check_e331197abdc3_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e331197abdc3_12 6 3, check_e331197abdc3_12 6 4, check_e331197abdc3_12 5 3, check_e331197abdc3_12 5 6, check_e331197abdc3_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文
第十五条　主席团主持省人民代表大会会议。
主席团会议应当有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_e331197abdc3_15 := moreThanHalf
theorem rule_e331197abdc3_15 (total yes : Nat) :
    check_e331197abdc3_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e331197abdc3_15 6 3, check_e331197abdc3_15 6 4, check_e331197abdc3_15 5 3, check_e331197abdc3_15 5 6, check_e331197abdc3_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文
第十八条　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
以代表团名义提出的议案、质询案、罢免案，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e331197abdc3_18 := moreThanHalf
theorem rule_e331197abdc3_18 (total yes : Nat) :
    check_e331197abdc3_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e331197abdc3_18 6 3, check_e331197abdc3_18 6 4, check_e331197abdc3_18 5 3, check_e331197abdc3_18 5 6, check_e331197abdc3_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文
第三十三条　在省人民代表大会闭会期间，向省人民代表大会提出地方性法规案，可以先向省人民代表大会常务委员会提出，经省人民代表大会常务委员会会议依照有关程序审议后，决定提请省人民代表大会审议。
省人民代表大会常务委员会对准备提请省人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_e331197abdc3_33 := floorMet 30
theorem rule_e331197abdc3_33 (actual : Nat) : check_e331197abdc3_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e331197abdc3_33 29, check_e331197abdc3_33 30, check_e331197abdc3_33 31) = (false, true, true) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文
第四十四条　省人民代表大会常务委员会主任、副主任、秘书长、委员的人选，由主席团或者三十人以上代表在代表中书面联合提名；省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的人选，由主席团或者三十人以上代表书面联合提名；本省选举的全国人民代表大会代表人选，由各政党、各人民团体联合或者单独推荐，或者由省人民代表大会代表十人以上书面联名推荐。相关人选经各代表团酝酿协商后，由主席团依法确定正式候选人名单。
代表联合提名，既可以在本代表团联合提名，也可以跨代表团联合提名。
省人民代表大会各专门委员会主任委员、副主任委员和委员的人选，由主席团在代表中提名。
省人民代表大会换届选举本级国家机关领导人员和选举全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_e331197abdc3_44 := floorMet 2
theorem rule_e331197abdc3_44 (actual : Nat) : check_e331197abdc3_44 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e331197abdc3_44 1, check_e331197abdc3_44 2, check_e331197abdc3_44 3) = (false, true, true) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文
第六十四条　大会全体会议表决议案、决议、决定及其他事项，由全体代表的过半数通过。
表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_e331197abdc3_64 := moreThanHalf
theorem rule_e331197abdc3_64 (total yes : Nat) :
    check_e331197abdc3_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e331197abdc3_64 6 3, check_e331197abdc3_64 6 4, check_e331197abdc3_64 5 3, check_e331197abdc3_64 5 6, check_e331197abdc3_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文
第二十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府人民防空主管部门对当事人给予警告，责令限期改正，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，依法赔偿：
（一）未经人民防空主管部门批准，进行人民防空工程改造的；
（二）未商得人民防空主管部门同意，在可能危及人民防空工程安全的范围内埋设管道、修建地面工程设施的；
（三）拆除人民防空工程后，未按规定补建或者未按规定缴纳拆除补偿费的；
（四）报废人民防空工程未按规定采取回填等措施予以报废处理的；
（五）侵占人民防空工程的；
（六）向人民防空工程内排入废水、废气或者倾倒废弃物的。
罚款上限 · 「五千元以下的罚款」
-/
def check_a0f76a8a81c4_24 := ceilingMet 500000
theorem rule_a0f76a8a81c4_24 (actual : Nat) : check_a0f76a8a81c4_24 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a0f76a8a81c4_24 499999, check_a0f76a8a81c4_24 500000, check_a0f76a8a81c4_24 500001) = (true, true, false) := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文
第二十一条　价格监督检查人员进行价格监督检查时，应当遵守下列规定：
（一）严格遵守执法程序，不得少于两人，并向当事人或者有关人员出示行政执法证件；
（二）不得超越检查职权或者检查范围；
（三）不得利用职务之便谋取私利；
（四）不得泄露国家秘密和被检查单位的商业秘密；
（五）与被检查单位有直接利害关系的，应当回避；
（六）不得玩忽职守、滥用职权、徇私舞弊、收受财物。
数量下限 · 「不得少于两人」
-/
def check_5c978e7381f0_21 := floorMet 2
theorem rule_5c978e7381f0_21 (actual : Nat) : check_5c978e7381f0_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5c978e7381f0_21 1, check_5c978e7381f0_21 2, check_5c978e7381f0_21 3) = (false, true, true) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文
第二十一条　职工代表大会每届任期三年至五年，每年至少召开一次会议。每次会议应当有三分之二以上的职工代表出席。
职工代表大会闭会期间，遇有企业改革、生产经营重大调整、裁员等重大事项，应当召开职工代表大会专题会议。
对重大事项的界定，由职工代表大会结合本企业实际作出决定。
职工代表大会工作制度由企业工会通过制定实施细则予以规范。
比例下限 · 「三分之二以上」
-/
def check_0137303619b7_21 := fractionMin 2 3
theorem rule_0137303619b7_21 (total part : Nat) :
    check_0137303619b7_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_0137303619b7_21 3 1, check_0137303619b7_21 3 2, check_0137303619b7_21 3 3, check_0137303619b7_21 0 0, check_0137303619b7_21 3 4) =
    (false, true, true, false, false) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文
第二十三条　职工代表大会进行选举和审议通过重大事项，采用无记名投票方式分项表决，一般事项也可以采用其他表决方式，但都应当经过全体职工代表过半数通过。
过半数 · 「过半数」
-/
def check_0137303619b7_23 := moreThanHalf
theorem rule_0137303619b7_23 (total yes : Nat) :
    check_0137303619b7_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0137303619b7_23 6 3, check_0137303619b7_23 6 4, check_0137303619b7_23 5 3, check_0137303619b7_23 5 6, check_0137303619b7_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文
第二十五条　企业职工不足一百人的，应当建立职工大会制度；一百人以上的，应当建立职工代表大会制度。职工大会与职工代表大会职责权利一致。
企业职工可以当选为职工代表。职工代表人数按照企业职工人数的百分之十左右确定，最低不少于三十人，最高一般不超过四百人。
数量下限 · 「不少于三十人」
-/
def check_0137303619b7_25 := floorMet 30
theorem rule_0137303619b7_25 (actual : Nat) : check_0137303619b7_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0137303619b7_25 29, check_0137303619b7_25 30, check_0137303619b7_25 31) = (false, true, true) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文
第二十六条　职工代表中一线职工比例应当在百分之五十以上，中、高级管理人员的比例不超过职工代表总数的百分之二十，跨地区、跨行业的大型集团型企业中、高级管理人员的比例可以适当提高，但最高不超过百分之四十。
农民工用工较多的企业，职工代表中应当有适当比例的农民工代表。
劳务派遣用工企业职工代表大会，应当有被派遣劳动者代表列席。劳务派遣用工较多的企业，职工代表中应当有适当比例的被派遣劳动者代表。
比例上限 · 「不超过百分之四十」
-/
def check_0137303619b7_26 := fractionMax 40 100
theorem rule_0137303619b7_26 (total part : Nat) :
    check_0137303619b7_26 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 40 * total = 0 :=
  fraction_max_excess 40 100 total part
example : (check_0137303619b7_26 100 39, check_0137303619b7_26 100 40, check_0137303619b7_26 100 41, check_0137303619b7_26 0 0, check_0137303619b7_26 100 101) =
    (true, true, false, false, false) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文
第三十六条　选举、罢免职工代表，应当召开选举单位职工大会或者职工代表大会，会议应有三分之二以上职工或者职工代表参加，经全体职工或者职工代表的过半数通过方为有效。
过半数 · 「过半数」
-/
def check_0137303619b7_36 := moreThanHalf
theorem rule_0137303619b7_36 (total yes : Nat) :
    check_0137303619b7_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0137303619b7_36 6 3, check_0137303619b7_36 6 4, check_0137303619b7_36 5 3, check_0137303619b7_36 5 6, check_0137303619b7_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第二十八条　集体协商双方达成一致意见的，由企业方在七日内拟定集体合同草案，并在职工代表大会或者职工大会召开七日前将集体合同草案提交职工代表或者全体职工。
集体协商未达成一致或者出现事先未预料的情况时，经双方同意，可以中止协商并商定恢复协商的时间、地点、内容，中止协商的期限最长不得超过三十日。
数量上限 · 「最长不得超过三十日」
-/
def check_2e375e61cdda_28 := ceilingMet 30
theorem rule_2e375e61cdda_28 (actual : Nat) : check_2e375e61cdda_28 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_2e375e61cdda_28 29, check_2e375e61cdda_28 30, check_2e375e61cdda_28 31) = (true, true, false) := by decide

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文
第十六条　县级以上人民政府及其有关部门应当优化经营主体注销登记的办理流程，规范办理时限，精简申请材料，建立线上注销服务专区、线下注销服务综合窗口，集中受理营业执照、税务、社会保险等各类注销业务申请，一次办结注销相关事项。对领取营业执照后未开展经营活动、申请注销登记前未发生债权债务或者债权债务清算完结的企业，登记机关可以按照简易程序办理注销登记。
经营主体因自然灾害、事故灾难、公共卫生事件、社会安全事件等造成经营困难的，可以自主决定在一定时期内歇业，歇业前向登记机关备案，歇业期限最长不得超过三年。法律、行政法规另有规定的除外。
数量上限 · 「最长不得超过三年」
-/
def check_3fa898fd068d_16 := ceilingMet 3
theorem rule_3fa898fd068d_16 (actual : Nat) : check_3fa898fd068d_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_3fa898fd068d_16 2, check_3fa898fd068d_16 3, check_3fa898fd068d_16 4) = (true, true, false) := by decide

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文
第三十一条　违反本条例规定，新建、改建、扩建水泥生产建设项目未按照散装水泥发放能力不低于百分之九十的标准进行设计和同步建设的，由县级以上人民政府散装水泥行政主管部门予以警告，责令限期改正。
比例下限 · 「不低于百分之九十」
-/
def check_9a942f8bab6c_31 := fractionMin 90 100
theorem rule_9a942f8bab6c_31 (total part : Nat) :
    check_9a942f8bab6c_31 total part = true ↔ 0 < total ∧ part ≤ total ∧ 90 * total - 100 * part = 0 :=
  fraction_min_gap 90 100 total part
example : (check_9a942f8bab6c_31 100 89, check_9a942f8bab6c_31 100 90, check_9a942f8bab6c_31 100 91, check_9a942f8bab6c_31 0 0, check_9a942f8bab6c_31 100 101) =
    (false, true, true, false, false) := by decide

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文
第四十六条　国家设立的研究开发机构、高等院校在职务科技成果转化后，应当将不低于百分之七十的现金收益或者股权，用于对完成、转化科技成果作出重要贡献的集体和个人的奖励、报酬。对研发和成果转化作出主要贡献人员的奖励份额不低于奖励总额的百分之五十。
前款中的现金收益是指以所有权转让或使用权许可方式进行科技成果转化获得的收入扣除对科技成果所进行的后续试验、开发、应用、推广和资产处置过程中发生的直接费用后折合为现金的收益。股权是指以作价入股方式进行科技成果转化获得的股权。
比例下限 · 「不低于百分之七十」
-/
def check_71bf86719977_46 := fractionMin 70 100
theorem rule_71bf86719977_46 (total part : Nat) :
    check_71bf86719977_46 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_71bf86719977_46 100 69, check_71bf86719977_46 100 70, check_71bf86719977_46 100 71, check_71bf86719977_46 0 0, check_71bf86719977_46 100 101) =
    (false, true, true, false, false) := by decide

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文
第四十八条　允许国有及国有控股企业在科技成果转化实现盈利后，连续三至五年每年提取当年不高于百分之三十的转化利润，用于奖励核心研发人员、团队成员及有重大贡献的科技管理人员。
比例上限 · 「不高于百分之三十」
-/
def check_71bf86719977_48 := fractionMax 30 100
theorem rule_71bf86719977_48 (total part : Nat) :
    check_71bf86719977_48 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 30 * total = 0 :=
  fraction_max_excess 30 100 total part
example : (check_71bf86719977_48 100 29, check_71bf86719977_48 100 30, check_71bf86719977_48 100 31, check_71bf86719977_48 0 0, check_71bf86719977_48 100 101) =
    (true, true, false, false, false) := by decide

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文
第五十四条　在科技成果转化活动中骗取用于促进科技成果转化的财政性资金的，由县级以上人民政府科学技术主管部门或者其他有关部门按照规定的职责，予以通报批评，没收违法所得，责令其退回骗取的财政性资金，并处以骗取的财政性资金数额一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_71bf86719977_54 := scaledBand 1 3
theorem rule_71bf86719977_54 (base paid : Nat) :
    check_71bf86719977_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_71bf86719977_54 101 100, check_71bf86719977_54 101 101, check_71bf86719977_54 101 303, check_71bf86719977_54 101 304, check_71bf86719977_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文
第五十五条　在科技成果转化活动中骗取奖励和报酬的，由县级以上人民政府有关部门责令改正，取消该奖励和报酬，没收违法所得，并处以骗取的奖励和报酬数额一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_71bf86719977_55 := scaledBand 1 3
theorem rule_71bf86719977_55 (base paid : Nat) :
    check_71bf86719977_55 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_71bf86719977_55 101 100, check_71bf86719977_55 101 101, check_71bf86719977_55 101 303, check_71bf86719977_55 101 304, check_71bf86719977_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文
第十七条　应聘辅警应当同时具备下列基本条件：
（一）具有中华人民共和国国籍；
2.  拥护中华人民共和国宪法，遵守法律法规，品行端正；
3.  年满十八周岁，一般在三十五周岁以下；
4.  应聘勤务辅警应当具备高中（中专）以上学历和履行岗位职责所需的工作能力，应聘文职辅警应当具备大学专科以上学历和履行岗位职责所需的专业资质或者专门技能；
（五）具有履行职责所需的身体条件和心理素质；
（六）法律法规规定的其他条件。
退役军人、退出国家综合性消防救援队伍的救援人员或者具有特殊技能、专业特长的人员应聘辅警的，可以适当放宽年龄等条件。
年满周岁 · 「年满十八周岁」
-/
def check_b4cb86695b0f_17 := floorMet 18
theorem rule_b4cb86695b0f_17 (actual : Nat) : check_b4cb86695b0f_17 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_b4cb86695b0f_17 17, check_b4cb86695b0f_17 18, check_b4cb86695b0f_17 19) = (false, true, true) := by decide

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文
第四十二条　违反本条例规定，非法制造、贩卖辅警服装、标识的，由公安机关予以没收，有违法所得的没收违法所得，并处货值金额二倍以上五倍以下罚款；非法购买、持有、使用辅警服装、标识的，由公安机关予以没收，并处警告或者一千元以下罚款；非法制造、买卖、持有、使用辅警工作证件的，依法予以处理；情节严重构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_b4cb86695b0f_42 := scaledBand 2 5
theorem rule_b4cb86695b0f_42 (base paid : Nat) :
    check_b4cb86695b0f_42 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_b4cb86695b0f_42 101 201, check_b4cb86695b0f_42 101 202, check_b4cb86695b0f_42 101 505, check_b4cb86695b0f_42 101 506, check_b4cb86695b0f_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文
第六十七条　违反本条例规定，单位或者个人采用虚报、隐瞒、伪造等手段，骗取政府养老服务补贴的，由县级以上人民政府民政部门责令退回，给予警告，并处骗取资金数额一倍以上三倍以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_12d8829bab6e_67 := scaledBand 1 3
theorem rule_12d8829bab6e_67 (base paid : Nat) :
    check_12d8829bab6e_67 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_12d8829bab6e_67 101 100, check_12d8829bab6e_67 101 101, check_12d8829bab6e_67 101 303, check_12d8829bab6e_67 101 304, check_12d8829bab6e_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第九条　机动地在以家庭承包方式承包给本集体经济组织内有承包权的新增人口之后剩余部分，应当实行公开竞价方式发包，承包期不得超过五年。
数量上限 · 「不得超过五年」
-/
def check_178af47c225c_9 := ceilingMet 5
theorem rule_178af47c225c_9 (actual : Nat) : check_178af47c225c_9 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_178af47c225c_9 4, check_178af47c225c_9 5, check_178af47c225c_9 6) = (true, true, false) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第十条　不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，应当通过招标、拍卖、公开协商等其他方式承包，也可以将土地承包经营权折股分给本集体经济组织有承包权的人员后，再实行承包经营或者股份合作经营。
以其他方式承包农村土地，在同等条件下，本集体经济组织成员享有优先承包权。发包方将农村土地发包给本集体经济组织以外的单位或者个人承包，应当事先经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并报乡、镇人民政府批准。由本集体经济组织以外的单位或者个人承包的，发包方应当对承包方的资信情况和经营能力进行审查后，再签订承包合同。承包方应当按照承包合同约定，合理利用土地，不得擅自改变土地的农业用途。
实行招标、拍卖、公开协商等其他方式承包的，承包方案应当在本集体经济组织内公示，公示时间不少于七日。承包方案应当包括以下内容：承包土地的名称、坐落、面积、用途、承包方式、双方权利和义务、承包底价、承包期限、起止时间、承包费支付方式、违约责任以及其他应当注明的事项。
数量下限 · 「不少于七日」
-/
def check_178af47c225c_10 := floorMet 7
theorem rule_178af47c225c_10 (actual : Nat) : check_178af47c225c_10 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_178af47c225c_10 6, check_178af47c225c_10 7, check_178af47c225c_10 8) = (false, true, true) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第二十三条　当事人对转包、出租地未依法约定流转期限或者约定不明的，转出方有权自主决定收回承包地，但应当提前二个月通知受让方。承包地收回的时间应当在农作物收获期结束后或者下一个耕种期开始前。当事人另有约定或者属于林地承包经营的除外。
转出方依照前款规定收回承包地的，应当对受让方就提高土地生产能力的投入给予相应的补偿。
提前量 · 「提前二个月」
-/
def check_178af47c225c_23 := leadDifference 2
theorem rule_178af47c225c_23 (actual : Nat) : check_178af47c225c_23 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_178af47c225c_23 1, check_178af47c225c_23 2, check_178af47c225c_23 3) = (-1, 0, 1) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文
第三十一条　从事动物运输的单位、个人以及车辆，应当向所在地县级人民政府农业农村主管部门备案并建立动物运输台账。
从事动物运输的车辆应当按照国家有关规定配备卫星定位系统车载终端，定位系统相关信息记录保存期限不少于二个月。
本省支持畜禽就近就地屠宰，采用冷链物流运输动物产品，减少跨区域运输活体畜禽。
数量下限 · 「不少于二个月」
-/
def check_91cccdceef71_31 := floorMet 2
theorem rule_91cccdceef71_31 (actual : Nat) : check_91cccdceef71_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_91cccdceef71_31 1, check_91cccdceef71_31 2, check_91cccdceef71_31 3) = (false, true, true) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文
第三十四条　病死动物和病害动物产品无害化处理场所应当建立并严格执行设施设备运行管理制度、清洗消毒制度、人员防护制度、生物安全制度、安全生产和应急处理制度。
从事动物饲养、屠宰、经营、隔离以及病死动物和病害动物产品收集、无害化处理的单位和个人，应当建立台账，记录病死动物和病害动物产品的种类、数量（重量）、来源、运输车辆、交接人员和交接时间、处理方式、处理产物销售情况等信息。无害化处理场所应当安装视频监控设备，对病死动物和病害动物产品进（出）场、交接、处理和处理产物存放等进行全程监控。相关台账记录保存期限不少于两年，相关监控影像资料保存期限不少于三十天。
数量下限 · 「不少于两年」
-/
def check_91cccdceef71_34 := floorMet 2
theorem rule_91cccdceef71_34 (actual : Nat) : check_91cccdceef71_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_91cccdceef71_34 1, check_91cccdceef71_34 2, check_91cccdceef71_34 3) = (false, true, true) := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第二十五条　用人单位未与工会和劳动者协商，强迫劳动者延长工作时间或者虽经协商同意，但违反劳动法关于延长工作时间具体时限规定的，由县级以上人民政府劳动和社会保障行政部门给予警告，责令改正，按照有关规定支付劳动者延长工作时间的工资报酬，并可以按照每人每超过工作时间一小时处以一百元以下罚款。
罚款上限 · 「一百元以下罚款」
-/
def check_d625ad9909b8_25 := ceilingMet 10000
theorem rule_d625ad9909b8_25 (actual : Nat) : check_d625ad9909b8_25 actual = true ↔ actual - 10000 = 0 :=
  ceiling_excess 10000 actual
example : (check_d625ad9909b8_25 9999, check_d625ad9909b8_25 10000, check_d625ad9909b8_25 10001) = (true, true, false) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第二十七条　患者在医疗机构内死亡的，尸体应当立即移放太平间或者指定的场所，尸体存放时间一般不得超过十四日。逾期未处理的尸体，医疗机构向所在地县级人民政府卫生健康主管部门和公安机关报告后，通知殡仪馆接收尸体并按照有关规定告知其近亲属。殡仪馆接到医疗机构通知后，应当迅速安排车辆和人员到达现场，按照规定办理接收尸体手续。民政部门负责指导殡葬服务机构依法妥善处理患者尸体等工作。
数量上限 · 「不得超过十四日」
-/
def check_fe38963de0b1_27 := ceilingMet 14
theorem rule_fe38963de0b1_27 (actual : Nat) : check_fe38963de0b1_27 actual = true ↔ actual - 14 = 0 :=
  ceiling_excess 14 actual
example : (check_fe38963de0b1_27 13, check_fe38963de0b1_27 14, check_fe38963de0b1_27 15) = (true, true, false) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第二十八条　医疗纠纷发生后，医患双方选择协商解决的，应当坚持自愿、平等、合法的原则，按照下列规定进行：
（一）在专门场所进行协商，不得影响正常医疗秩序；
（二）医患双方人数较多的，应当推举代表进行协商，每方代表人数不超过五人；
（三）依法文明表达意见和要求，不得有过激或者违法行为，不得扰乱正常医疗秩序；
（四）协商确定赔付金额应当以事实为依据，防止畸高或者畸低；对分歧较大或者索赔数额较高的医疗纠纷，鼓励通过人民调解的途径解决；
（五）医患双方经协商达成一致的，应当签订书面和解协议书。
医患双方不愿协商、协商不成或者达成和解协议后反悔的，可以申请人民调解、行政调解或者向人民法院提起诉讼。
数量上限 · 「不超过五人」
-/
def check_fe38963de0b1_28 := ceilingMet 5
theorem rule_fe38963de0b1_28 (actual : Nat) : check_fe38963de0b1_28 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_fe38963de0b1_28 4, check_fe38963de0b1_28 5, check_fe38963de0b1_28 6) = (true, true, false) := by decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文
第十一条　配套工程保护范围应当遵循确保工程安全、科学合理节约用地、保护相关权益人权利的原则，并按照下列标准划定：
（一）明渠、泵站、水闸、管理站、分水口门等工程设施自管理范围边线向外延伸至三十米以内的区域；
（二）邢清、石津、保沧、廊涿干渠管道、暗涵等地下输水工程为工程设施上方地面以及自其边线向外延伸至三十米以内的区域，其他管道、暗涵等地下输水工程为设施上方地面以及自其边线向外延伸至十米以内的区域，其中穿越城镇、村庄的可以根据实际情况划定；
（三）与河流交叉的管道、暗涵等工程为工程设施上方地面以及自其边线向交叉河道上下游延伸至不少于五十米的区域。
根据国家重点建设项目、重大民生工程、国土空间规划调整等需要，设区的市人民政府在保证配套工程安全的前提下，可以对前款规定的保护范围进行调整，调整程序按照划定程序执行。
配套工程通信光缆、电力线路以及交通等设施的保护范围依照有关规定执行。
数量下限 · 「不少于五十米」
-/
def check_2d3df403292f_11 := floorMet 50
theorem rule_2d3df403292f_11 (actual : Nat) : check_2d3df403292f_11 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_2d3df403292f_11 49, check_2d3df403292f_11 50, check_2d3df403292f_11 51) = (false, true, true) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第九条　县级人民代表大会代表名额以一百四十名为基数，每五千人增加一名代表。人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名。县级人民代表大会总名额由省人民代表大会常务委员会根据上述规定确定，并报全国人民代表大会常务委员会备案。
乡级人民代表大会代表名额以四十五名为基数，每一千五百人增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的乡、民族乡、镇的代表总名额可以少于四十五名。乡级人民代表大会总名额由县级人民代表大会常务委员会根据上述规定确定，并报上一级人民代表大会常务委员会备案。
聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_8cc259167bfe_9 := ceilingMet 450
theorem rule_8cc259167bfe_9 (actual : Nat) : check_8cc259167bfe_9 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_8cc259167bfe_9 449, check_8cc259167bfe_9 450, check_8cc259167bfe_9 451) = (true, true, false) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第十三条　县乡两级人民代表大会代表应当具有广泛的代表性，应当有适当数量的基层代表，特别是工人、农民和知识分子代表；应当有适当数量的妇女代表，在代表候选人中，妇女所占比例应不低于百分之二十五，并逐步提高比例。
比例下限 · 「不低于百分之二十五」
-/
def check_8cc259167bfe_13 := fractionMin 25 100
theorem rule_8cc259167bfe_13 (total part : Nat) :
    check_8cc259167bfe_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_8cc259167bfe_13 100 24, check_8cc259167bfe_13 100 25, check_8cc259167bfe_13 100 26, check_8cc259167bfe_13 0 0, check_8cc259167bfe_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第十八条　选民登记按选区进行，经登记确认的选民资格长期有效。每次选举前对上次选民登记后新满十八周岁的、被剥夺政治权利期满后恢复政治权利的选民，予以登记。对从其他选区迁入的选民，列入新迁入选区的选民名单；对迁出本选区的、死亡的和依照法律被剥夺政治权利的人，从选民名单中除名。
年满十八周岁选民的年龄计算，应以当地选举日为截止日期。年龄以户籍登记的出生日期为准。
年满周岁 · 「年满十八周岁」
-/
def check_8cc259167bfe_18 := floorMet 18
theorem rule_8cc259167bfe_18 (actual : Nat) : check_8cc259167bfe_18 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_8cc259167bfe_18 17, check_8cc259167bfe_18 18, check_8cc259167bfe_18 19) = (false, true, true) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第二十四条　年满十八周岁的中华人民共和国公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_8cc259167bfe_24 := floorMet 18
theorem rule_8cc259167bfe_24 (actual : Nat) : check_8cc259167bfe_24 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_8cc259167bfe_24 17, check_8cc259167bfe_24 18, check_8cc259167bfe_24 19) = (false, true, true) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第三十七条　选民在选举期间外出或因故不能参加投票的，经选举委员会同意，可以通过信函、传真或其他方式委托有选举权的亲属或者其他选民代为投票，但每一选民接受的委托不得超过三人，并按照委托人的意愿代为投票。
本细则第二十七条所列人员参加选举，可以委托有选举权的亲属或者其他选民代为投票，可以在流动票箱投票。被判处拘役、受拘留处罚的人员采取哪种参选形式，由选举委员会和执行监禁、羁押、拘留的机关共同决定。
数量上限 · 「不得超过三人」
-/
def check_8cc259167bfe_37 := ceilingMet 3
theorem rule_8cc259167bfe_37 (actual : Nat) : check_8cc259167bfe_37 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8cc259167bfe_37 2, check_8cc259167bfe_37 3, check_8cc259167bfe_37 4) = (true, true, false) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第四十八条　县级人民代表大会换届选举本级国家机关领导人员时，提名酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_8cc259167bfe_48 := floorMet 2
theorem rule_8cc259167bfe_48 (actual : Nat) : check_8cc259167bfe_48 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8cc259167bfe_48 1, check_8cc259167bfe_48 2, check_8cc259167bfe_48 3) = (false, true, true) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第五十二条　县乡两级人民代表大会代表，受选民的监督。选民有权罢免自己选出的代表。对于县级人民代表大会代表，原选区选民五十人以上联名，对于乡级人民代表大会代表，原选区选民三十人以上联名，可以向县级人民代表大会常务委员会书面提出对本级人民代表大会代表的罢免要求。罢免要求应当写明罢免理由。县级人民代表大会常务委员会应当审查罢免要求的提出是否符合上述规定，根据审查结果决定是否提交原选区选民讨论。被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
县级人民代表大会常务委员会应当将罢免要求和被提出罢免代表的书面申辩意见印发原选区选民。表决罢免要求，由县级人民代表大会常务委员会派有关负责人员主持，罢免代表采用无记名投票的表决方式，罢免的决议经原选区全体选民的过半数通过，罢免县级和乡级人民代表大会代表后，应当予以公告。
过半数 · 「过半数」
-/
def check_8cc259167bfe_52 := moreThanHalf
theorem rule_8cc259167bfe_52 (total yes : Nat) :
    check_8cc259167bfe_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8cc259167bfe_52 6 3, check_8cc259167bfe_52 6 4, check_8cc259167bfe_52 5 3, check_8cc259167bfe_52 5 6, check_8cc259167bfe_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第二十九条　采取封存、扣留措施时，必须出具县级以上监督检查部门负责人批准的书面通知书。封存、扣留的期限一般不得超过三个月，重大和复杂的案件，经省级监督检查部门批准，可以延至半年。经查明封存、扣留物确实与违法行为无关的，应当立即解除封存、扣留措施，并发给当事人启封、解除扣留通知书。
对容易腐烂、变质、易燃、易爆等不易保存的物品征得当事人同意后，可以先行处理；无法找到当事人的，经县级以上监督检查部门负责人批准，也可以先行处理。
封存、扣留的财物，在依法送达后的三个月内当事人不来接受处理或者无法找到当事人的，按无主物处理，依法拍卖，变价款上缴同级财政。
监督检查部门在行使本条例所列职权时，当事人及有关的邮寄、运输、仓储等单位应当予以协助和配合。
数量上限 · 「不得超过三个月」
-/
def check_6cd6b81ec9d7_29 := ceilingMet 3
theorem rule_6cd6b81ec9d7_29 (actual : Nat) : check_6cd6b81ec9d7_29 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6cd6b81ec9d7_29 2, check_6cd6b81ec9d7_29 3, check_6cd6b81ec9d7_29 4) = (true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第三十一条　监督检查部门在监督检查不正当竞争行为时，执法人员不得少于两人，并应当出示有关执法证件。对不出示有关证件的，被检查的经营者有权拒绝接受检查。
数量下限 · 「不得少于两人」
-/
def check_6cd6b81ec9d7_31 := floorMet 2
theorem rule_6cd6b81ec9d7_31 (actual : Nat) : check_6cd6b81ec9d7_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6cd6b81ec9d7_31 1, check_6cd6b81ec9d7_31 2, check_6cd6b81ec9d7_31 3) = (false, true, true) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第三十六条　经营者违反本条例第八条、第九条、第十条规定的，没收违法所得，可并处违法所得一倍以上三倍以下罚款。
违反本条例第八条第一款规定，情节严重的，依照《中华人民共和国反不正当竞争法》的规定，可以吊销营业执照。
销售伪劣商品，构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_6cd6b81ec9d7_36 := scaledBand 1 3
theorem rule_6cd6b81ec9d7_36 (base paid : Nat) :
    check_6cd6b81ec9d7_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6cd6b81ec9d7_36 101 100, check_6cd6b81ec9d7_36 101 101, check_6cd6b81ec9d7_36 101 303, check_6cd6b81ec9d7_36 101 304, check_6cd6b81ec9d7_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第三十九条　违反本条例第十三条规定的，对政府及其所属部门的行为，上级机关责令其改正；情节严重的，由上级或者同级机关对直接责任人员给予处分。
被指定的经营者借机销售质次价高商品或者提供质次价高服务滥收费用的，监督检查部门应当没收违法所得，可并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_6cd6b81ec9d7_39 := scaledBand 1 3
theorem rule_6cd6b81ec9d7_39 (base paid : Nat) :
    check_6cd6b81ec9d7_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6cd6b81ec9d7_39 101 100, check_6cd6b81ec9d7_39 101 101, check_6cd6b81ec9d7_39 101 303, check_6cd6b81ec9d7_39 101 304, check_6cd6b81ec9d7_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十八条　经营者违反本条例第二十八条第（四）项规定的，可以根据情节处被销售、转移、调换、隐匿、销毁财物价款一倍以上三倍以下罚款。
财物价款按市场上的正品价格计算。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_6cd6b81ec9d7_48 := scaledBand 1 3
theorem rule_6cd6b81ec9d7_48 (base paid : Nat) :
    check_6cd6b81ec9d7_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6cd6b81ec9d7_48 101 100, check_6cd6b81ec9d7_48 101 101, check_6cd6b81ec9d7_48 101 303, check_6cd6b81ec9d7_48 101 304, check_6cd6b81ec9d7_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文
第二十八条　违反本条例第十三条第三款、第十七条规定的，由县级以上技术监督部门责令停止违法行为，对产品未售出的，处以违法产品货值金额百分之十五至百分之二十的罚款；对产品已售出的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_a64179e8574b_28 := scaledBand 1 3
theorem rule_a64179e8574b_28 (base paid : Nat) :
    check_a64179e8574b_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a64179e8574b_28 101 100, check_a64179e8574b_28 101 101, check_a64179e8574b_28 101 303, check_a64179e8574b_28 101 304, check_a64179e8574b_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文
第二十九条　违反本条例第十九条规定的，由县级以上技术监督部门、工商行政管理部门或者其他有关部门责令停止生产，没收条码印刷品，并监督销毁或者作必要的技术处理，处以该批印刷品货值金额百分之二十至百分之五十的罚款；对有关责任者处以五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_a64179e8574b_29 := ceilingMet 500000
theorem rule_a64179e8574b_29 (actual : Nat) : check_a64179e8574b_29 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a64179e8574b_29 499999, check_a64179e8574b_29 500000, check_a64179e8574b_29 500001) = (true, true, false) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文
第五十四条　违反本条例规定，治理责任人拒不治理或者不具有治理能力的，由县级以上人民政府有关部门依法委托具有治理能力的单位代为治理，所需治理费用由治理责任人承担；拒不支付费用的，由县级以上人民政府有关部门依法申请人民法院强制执行。
治理责任人不按照治理实施方案进行治理，造成国土资源环境破坏加重的，由县级以上人民政府有关部门责令停止破坏行为，可以并处治理费用一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_205d0eab00a0_54 := scaledBand 1 2
theorem rule_205d0eab00a0_54 (base paid : Nat) :
    check_205d0eab00a0_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_205d0eab00a0_54 101 100, check_205d0eab00a0_54 101 101, check_205d0eab00a0_54 101 202, check_205d0eab00a0_54 101 203, check_205d0eab00a0_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文
第五十八条　违反本条例规定，进行开垦、采石、采砂、采土和其他活动，致使林木受到毁坏的，依法赔偿损失；由县级以上人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_205d0eab00a0_58 := scaledBand 3 5
theorem rule_205d0eab00a0_58 (base paid : Nat) :
    check_205d0eab00a0_58 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_205d0eab00a0_58 101 302, check_205d0eab00a0_58 101 303, check_205d0eab00a0_58 101 505, check_205d0eab00a0_58 101 506, check_205d0eab00a0_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第三十条　拟征收农民集体所有土地的，县级以上人民政府应当采用便于农村集体经济组织及其成员知晓的方式，在拟征收土地所在的乡镇（街道）和村（社区）、村民小组范围内发布征收土地预公告，预公告时间不少于十个工作日。
自预公告发布之日起，任何单位或者个人不得在拟征收范围内抢栽抢建；违反规定抢栽抢建的，对抢栽抢建部分不予补偿。
数量下限 · 「不少于十个工作日」
-/
def check_ee9f3207d4c1_30 := floorMet 10
theorem rule_ee9f3207d4c1_30 (actual : Nat) : check_ee9f3207d4c1_30 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_ee9f3207d4c1_30 9, check_ee9f3207d4c1_30 10, check_ee9f3207d4c1_30 11) = (false, true, true) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第四十五条　建设项目施工和地质勘查等活动需要临时使用土地的，由土地所在地设区的市、县（市）人民政府自然资源主管部门批准。临时使用土地的使用者与设区的市、县（市）人民政府自然资源主管部门或者农村集体经济组织、村民委员会签订临时使用土地合同，约定用地的地类、面积、用途、使用期限、恢复标准、补偿费用及支付方式、违约责任等事项，并按照合同约定支付临时使用土地补偿费。
临时用地期限一般不超过二年。建设周期较长的能源、交通、水利等基础设施建设使用的临时用地，期限不超过四年；法律、行政法规另有规定的除外。临时用地应当尽量不占或者少占耕地,并不得修建永久性建筑物。
数量上限 · 「不超过二年」
-/
def check_ee9f3207d4c1_45 := ceilingMet 2
theorem rule_ee9f3207d4c1_45 (actual : Nat) : check_ee9f3207d4c1_45 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ee9f3207d4c1_45 1, check_ee9f3207d4c1_45 2, check_ee9f3207d4c1_45 3) = (true, true, false) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第七十条　违反本条例规定，设施农业用地不再使用后未按照规定恢复原用途的，由县级以上人民政府自然资源主管部门责令限期改正，逾期不改正的，责令缴纳复垦费，专项用于土地复垦，可以处以土地复垦费二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_ee9f3207d4c1_70 := scaledBand 2 5
theorem rule_ee9f3207d4c1_70 (base paid : Nat) :
    check_ee9f3207d4c1_70 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_ee9f3207d4c1_70 101 201, check_ee9f3207d4c1_70 101 202, check_ee9f3207d4c1_70 101 505, check_ee9f3207d4c1_70 101 506, check_ee9f3207d4c1_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第三十四条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_acb76ce5812d_34 := moreThanHalf
theorem rule_acb76ce5812d_34 (total yes : Nat) :
    check_acb76ce5812d_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_acb76ce5812d_34 6 3, check_acb76ce5812d_34 6 4, check_acb76ce5812d_34 5 3, check_acb76ce5812d_34 5 6, check_acb76ce5812d_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第四十七条　列入常务委员会会议议程的法规案，经常务委员会会议审议后，法制工作委员会应当将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_acb76ce5812d_47 := floorMet 30
theorem rule_acb76ce5812d_47 (actual : Nat) : check_acb76ce5812d_47 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_acb76ce5812d_47 29, check_acb76ce5812d_47 30, check_acb76ce5812d_47 31) = (false, true, true) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第五十一条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_acb76ce5812d_51 := moreThanHalf
theorem rule_acb76ce5812d_51 (total yes : Nat) :
    check_acb76ce5812d_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_acb76ce5812d_51 6 3, check_acb76ce5812d_51 6 4, check_acb76ce5812d_51 5 3, check_acb76ce5812d_51 5 6, check_acb76ce5812d_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第六十七条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_acb76ce5812d_67 := moreThanHalf
theorem rule_acb76ce5812d_67 (total yes : Nat) :
    check_acb76ce5812d_67 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_acb76ce5812d_67 6 3, check_acb76ce5812d_67 6 4, check_acb76ce5812d_67 5 3, check_acb76ce5812d_67 5 6, check_acb76ce5812d_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第十七条　在国务院金融管理机构批准设立的从事金融产品交易的业务以外，设立从事权益类交易、大宗商品中远期交易以及其他标准化合约交易业务的交易场所（统称为各类交易场所），应当具备下列条件：
（一）名称中有交易所字样的，一次性实缴货币资本不低于人民币五千万元；名称中没有交易所字样的，一次性实缴货币资本不低于人民币二千万元；
（二）股东（发起人）为具备行业背景的骨干企业，具备良好的诚信记录；
（三）出资人财务状况良好，主要出资人资产负债率不超过百分之七十且净资产不低于人民币五千万元；
（四）交易模式、交易品种明确；
（五）董事、监事、高级管理人员具备履行职责所需的专业能力和良好的诚信记录；
（六）有健全的业务操作规范和内部控制、风险管理制度，有适合经营要求的软件交易系统和硬件设施；
（七）法律、行政法规规定的其他条件。
申请设立各类交易场所的，应当向所在地设区的市地方金融监管机构提出申请，设区的市地方金融监管机构根据前款条件进行审查，符合条件的报本级人民政府。设区的市人民政府同意后报省人民政府批准，批准后方可进行工商注册登记。名称中有交易所字样的，省人民政府批准前应当征求国家有关部门的意见。
比例上限 · 「不超过百分之七十」
-/
def check_62e00ae2e86d_17 := fractionMax 70 100
theorem rule_62e00ae2e86d_17 (total part : Nat) :
    check_62e00ae2e86d_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 70 * total = 0 :=
  fraction_max_excess 70 100 total part
example : (check_62e00ae2e86d_17 100 69, check_62e00ae2e86d_17 100 70, check_62e00ae2e86d_17 100 71, check_62e00ae2e86d_17 0 0, check_62e00ae2e86d_17 100 101) =
    (true, true, false, false, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第二十条　地方金融控股企业应当主要针对金融机构和地方金融组织开展股权投资、企业和资产并购业务，企业名称中行业可以表述为金融控股。地方金融控股企业开展以上业务，应当具备下列条件，并经省地方金融监管机构批准：
（一）依法办理工商注册登记手续，具有法人资格；
（二）出资人为信用优良、财务稳健的企业法人或者自然人，具备较强的资本实力和风险承受能力；
（三）并表净资产在人民币十亿元以上，非金融类资产占总资产比重不超过百分之二十；
（四）董事、监事、高级管理人员具备履行职责所需的专业能力和良好的诚信记录；
（五）具有健全的公司治理、完善的内部控制和风险管理制度；
（六）法律、行政法规规定的其他条件。
比例上限 · 「不超过百分之二十」
-/
def check_62e00ae2e86d_20 := fractionMax 20 100
theorem rule_62e00ae2e86d_20 (total part : Nat) :
    check_62e00ae2e86d_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 20 * total = 0 :=
  fraction_max_excess 20 100 total part
example : (check_62e00ae2e86d_20 100 19, check_62e00ae2e86d_20 100 20, check_62e00ae2e86d_20 100 21, check_62e00ae2e86d_20 0 0, check_62e00ae2e86d_20 100 101) =
    (true, true, false, false, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第三十三条　地方金融监管机构应当对地方金融组织的业务活动及其风险状况进行监督管理，可以根据工作需要，进入地方金融组织依法实施现场检查，并采取以下措施:
（一）询问地方金融组织的工作人员；
（二）查阅、收集与检查事项相关的证据；
（三）对可能被转移、隐匿、毁损或者伪造的文件、资料，予以先行登记保存；
（四）检查地方金融组织业务数据管理系统；
（五）按照有关法律、行政法规采取其他监督管理措施。
进行现场检查，应当经地方金融监管机构负责人批准。检查人员不得少于两人，并应当出示合法证件和检查通知书。
任何单位和个人应当予以配合，不得拒绝、阻碍现场检查和调查取证。
数量下限 · 「不得少于两人」
-/
def check_62e00ae2e86d_33 := floorMet 2
theorem rule_62e00ae2e86d_33 (actual : Nat) : check_62e00ae2e86d_33 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_62e00ae2e86d_33 1, check_62e00ae2e86d_33 2, check_62e00ae2e86d_33 3) = (false, true, true) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第十八条　勘查许可证有效期最长为三年，国家有特殊规定的除外。期满后需要延期的，探矿权人应当在期满之日的三十日前，到登记管理机关办理延续登记手续。每次延续时间不得超过二年。
探矿权人应当按照国家有关规定完成最低勘查投入。
数量上限 · 「最长为三年」
-/
def check_edd9a7f1d50c_18 := ceilingMet 3
theorem rule_edd9a7f1d50c_18 (actual : Nat) : check_edd9a7f1d50c_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_edd9a7f1d50c_18 2, check_edd9a7f1d50c_18 3, check_edd9a7f1d50c_18 4) = (true, true, false) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文
第二十七条　城乡规划报送审批前，城乡规划组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。其中，控制性详细规划应当在所在地块的公共场所进行公告。公告期限不少于三十日。
城乡规划组织编制机关应当收集、整理专家和公众的意见，并在报送审批的材料中附具吸收采纳情况和理由。
数量下限 · 「不少于三十日」
-/
def check_0713ee63705a_27 := floorMet 30
theorem rule_0713ee63705a_27 (actual : Nat) : check_0713ee63705a_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0713ee63705a_27 29, check_0713ee63705a_27 30, check_0713ee63705a_27 31) = (false, true, true) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第二十九条　城市地下管线权属单位需要废弃地下管线的，应当向所在地人民政府城市地下管网综合管理部门备案，并将废弃的城市地下管线予以拆除。无法拆除的，应当将管道及其井室封填。
对权属不明的废弃城市地下管线，由所在地人民政府城市地下管网综合管理部门予以公告，公告时间不少于十五日。公告期满后仍无法确定权属单位的，由所在地人民政府城市地下管网综合管理部门组织拆除或者封填。拆除或者封填费用由本级财政解决。
数量下限 · 「不少于十五日」
-/
def check_18369956bb4f_29 := floorMet 15
theorem rule_18369956bb4f_29 (actual : Nat) : check_18369956bb4f_29 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_18369956bb4f_29 14, check_18369956bb4f_29 15, check_18369956bb4f_29 16) = (false, true, true) := by decide

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文
第二十三条　违反本条例规定，在基本农田保护区内建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物的，由县级以上人民政府土地行政主管部门责令限期治理，恢复耕种条件，并处以占用基本农田耕地开垦费一倍以上二倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_701435618c7e_23 := scaledBand 1 2
theorem rule_701435618c7e_23 (base paid : Nat) :
    check_701435618c7e_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_701435618c7e_23 101 100, check_701435618c7e_23 101 101, check_701435618c7e_23 101 202, check_701435618c7e_23 101 203, check_701435618c7e_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文
第十四条　县（市、区）综治机构应当将拟确认为见义勇为行为人的事迹，通过报刊、广播、电视和政府网站等媒体向社会公示。公示期不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_98777e5c8912_14 := floorMet 15
theorem rule_98777e5c8912_14 (actual : Nat) : check_98777e5c8912_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_98777e5c8912_14 14, check_98777e5c8912_14 15, check_98777e5c8912_14 16) = (false, true, true) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第十八条　生产经营单位应当加强安全生产标准化建设，实现安全管理、操作行为、设备设施、作业环境的标准化，提高安全生产水平和事故防范能力，并落实下列要求：
（一）制定标准化建设规划，明确标准化建设管理部门，将标准化工作情况列入考核内容；
（二）组织创建标准化完成后应当安排不少于六个月的试运行；
（三）每年向职工大会或者职工代表大会报告标准化建设及其运行情况；
（四）将标准化建设内容纳入班组、车间、厂级定期教育培训内容；
（五）建立标准化运行质量与效果年度自评估制度，并将评估结果经内部公示后通报相应评审组织单位。
数量下限 · 「不少于六个月」
-/
def check_16c5d607e5bb_18 := floorMet 6
theorem rule_16c5d607e5bb_18 (actual : Nat) : check_16c5d607e5bb_18 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_16c5d607e5bb_18 5, check_16c5d607e5bb_18 6, check_16c5d607e5bb_18 7) = (false, true, true) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第三十三条　矿山、金属冶炼和用于生产、储存、装卸危险物品的建设项目，应当依照国家有关规定进行安全评价，其安全设施设计应当报经有关部门审查。
建设项目竣工投入生产或者使用前，建设单位必须依照有关法律、法规规定组织对安全设施进行验收，并对验收结果负责；验收合格后，方可投入生产或者使用。负有安全生产监督管理职责的部门应当加强对建设单位验收活动和验收结果的监督核查。
建设项目竣工后，根据规定需要试运行的，试运行时间应当不少于三十日，但不超过一百八十日。国家另有规定的从其规定。
数量下限 · 「不少于三十日」
-/
def check_16c5d607e5bb_33 := floorMet 30
theorem rule_16c5d607e5bb_33 (actual : Nat) : check_16c5d607e5bb_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_16c5d607e5bb_33 29, check_16c5d607e5bb_33 30, check_16c5d607e5bb_33 31) = (false, true, true) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第六十六条　擅自设立宗教活动场所的，宗教活动场所已被撤销登记或者吊销登记证书仍然进行宗教活动的，或者擅自设立宗教院校的，由宗教事务部门会同有关部门予以取缔，有违法所得、非法财物的，没收违法所得和非法财物，违法所得无法确定的，处五万元以下的罚款;有违法房屋、构筑物的，由自然资源、住房和城乡建设等部门依法处理。
罚款上限 · 「五万元以下的罚款」
-/
def check_111af4b3a8ea_66 := ceilingMet 5000000
theorem rule_111af4b3a8ea_66 (actual : Nat) : check_111af4b3a8ea_66 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_111af4b3a8ea_66 4999999, check_111af4b3a8ea_66 5000000, check_111af4b3a8ea_66 5000001) = (true, true, false) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第七十条　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点组织、举行宗教活动，接受宗教性捐赠的，由宗教事务部门会同公安、民政、住房和城乡建设、教育、文化和旅游等部门责令停止活动;有违法所得、非法财物的，没收违法所得和非法财物，可以并处违法所得一倍以上三倍以下的罚款;违法所得无法确定的，处五万元以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_111af4b3a8ea_70 := scaledBand 1 3
theorem rule_111af4b3a8ea_70 (base paid : Nat) :
    check_111af4b3a8ea_70 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_111af4b3a8ea_70 101 100, check_111af4b3a8ea_70 101 101, check_111af4b3a8ea_70 101 303, check_111af4b3a8ea_70 101 304, check_111af4b3a8ea_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第七十三条　违反本条例规定,在宗教团体、宗教院校、宗教活动场所以外的公共场所散发宗教宣传品的，由宗教事务部门责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物。
违反本条例规定,利用宗教骗取财物的，由宗教事务部门责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物，并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_111af4b3a8ea_73 := ceilingMet 1000000
theorem rule_111af4b3a8ea_73 (actual : Nat) : check_111af4b3a8ea_73 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_111af4b3a8ea_73 999999, check_111af4b3a8ea_73 1000000, check_111af4b3a8ea_73 1000001) = (true, true, false) := by decide

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文
第九条　凡年满六周岁的儿童，其父母或者其他法定监护人应当保证其入学接受并完成义务教育。条件不具备的地区的儿童，可以推迟到七周岁入学。
适龄儿童、少年需延缓入学、休学或者免予入学的，由父母或者其他监护人提出申请，并提交有关证明，经当地乡镇人民政府或者县级人民政府教育行政部门批准。
因身体原因申请免学、缓学或休学的，需出具县级人民政府教育行政部门指定医疗机构的证明。
缓学、休学期满仍不能就学的，应当重新提出申请。
年满周岁 · 「年满六周岁」
-/
def check_f9114d1f9da8_9 := floorMet 6
theorem rule_f9114d1f9da8_9 (actual : Nat) : check_f9114d1f9da8_9 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_f9114d1f9da8_9 5, check_f9114d1f9da8_9 6, check_f9114d1f9da8_9 7) = (false, true, true) := by decide

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文
第七条　农业技术推广机构中的专业技术人员占其编制数额的比例，县级以上不得低于百分之八十；乡级不得低于百分之九十。
各级人民政府应当有计划地安排农业大、中专院校毕业生到乡级农业技术推广机构工作。
比例下限 · 「不得低于百分之八十」
-/
def check_f2771b2e03d4_7 := fractionMin 80 100
theorem rule_f2771b2e03d4_7 (total part : Nat) :
    check_f2771b2e03d4_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_f2771b2e03d4_7 100 79, check_f2771b2e03d4_7 100 80, check_f2771b2e03d4_7 100 81, check_f2771b2e03d4_7 0 0, check_f2771b2e03d4_7 100 101) =
    (false, true, true, false, false) := by decide

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文
第十条　乡级人民政府和县级以上农业技术推广行政部门及农业技术推广机构，应当加强对农业技术推广人员的管理和教育，并组织其每年参加不少于三十日的农业技术培训，提高其职业道德和业务水平。
数量下限 · 「不少于三十日」
-/
def check_f2771b2e03d4_10 := floorMet 30
theorem rule_f2771b2e03d4_10 (actual : Nat) : check_f2771b2e03d4_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f2771b2e03d4_10 29, check_f2771b2e03d4_10 30, check_f2771b2e03d4_10 31) = (false, true, true) := by decide

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文
第十一条　村应当建立健全农业技术推广服务组织，每村至少配备一名农民技术员，并积极发展各类科技示范户。村集体经济组织应当给予农民技术员一定的报酬。
乡级农业技术推广机构应当组织村农民技术员参加每年不少于十日的农业技术培训。
数量下限 · 「不少于十日」
-/
def check_f2771b2e03d4_11 := floorMet 10
theorem rule_f2771b2e03d4_11 (actual : Nat) : check_f2771b2e03d4_11 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_f2771b2e03d4_11 9, check_f2771b2e03d4_11 10, check_f2771b2e03d4_11 11) = (false, true, true) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第六十三条　常务委员会对撤职案所涉及的内容进行调查期间，被提出撤职的人员是否暂停执行职务，由常务委员会决定。
对撤职案进行调查的期限不得超过六十日。有关调查的具体事项由主任会议决定。
数量上限 · 「不得超过六十日」
-/
def check_8d5e0ad5b425_63 := ceilingMet 60
theorem rule_8d5e0ad5b425_63 (actual : Nat) : check_8d5e0ad5b425_63 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_8d5e0ad5b425_63 59, check_8d5e0ad5b425_63 60, check_8d5e0ad5b425_63 61) = (true, true, false) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第六十四条　撤职案提交表决前，被提出撤职案的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
常务委员会审议撤职案时，被提请撤职人员所在机关负责人或者其他人员可以到会听取审议情况。
撤职案的表决采用无记名投票方式，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_8d5e0ad5b425_64 := moreThanHalf
theorem rule_8d5e0ad5b425_64 (total yes : Nat) :
    check_8d5e0ad5b425_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8d5e0ad5b425_64 6 3, check_8d5e0ad5b425_64 6 4, check_8d5e0ad5b425_64 5 3, check_8d5e0ad5b425_64 5 6, check_8d5e0ad5b425_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文
第四十六条　法定劳动年龄内的家庭成员均处于失业状况的城市居民家庭，可以向所在地街道办事处、乡（镇）人民政府的人力资源和社会保障工作机构申请就业援助；经核查属实的，应当为该家庭中至少一人提供适当的就业岗位。
县级以上人民政府及其有关部门对困难家庭中就业困难的高等学校毕业生，应当优先采取就业扶持、就业指导和就业援助措施。
数量下限 · 「至少一人」
-/
def check_72cbf271705b_46 := floorMet 1
theorem rule_72cbf271705b_46 (actual : Nat) : check_72cbf271705b_46 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_72cbf271705b_46 0, check_72cbf271705b_46 1, check_72cbf271705b_46 2) = (false, true, true) := by decide

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文
第五十二条　职业中介机构或者其他服务机构采取虚假手段套取政府补贴的，由县级以上人民政府人力资源和社会保障行政部门责令退回，并处套取政府补贴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_72cbf271705b_52 := scaledBand 1 3
theorem rule_72cbf271705b_52 (base paid : Nat) :
    check_72cbf271705b_52 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_72cbf271705b_52 101 100, check_72cbf271705b_52 101 101, check_72cbf271705b_52 101 303, check_72cbf271705b_52 101 304, check_72cbf271705b_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第十七条　企业濒临破产进行法定整顿期间或者生产经营状况发生严重困难，确需裁减人员的，应当提前三十日向本单位工会或者全体职工说明情况。企业制定裁员方案，应当听取工会和职工的意见。企业在向县级以上人民政府劳动行政部门报告裁员方案的同时，应当报告工会和职工的意见。
企业因生产经营发生重大变化，确需停工停产三十日以上的，其具体实施方案及停工停产期间的职工待遇，应当向工会和职工说明情况并听取意见。
企业、事业单位、社会组织发生停工、怠工事件，工会应当代表职工同企业、事业单位、社会组织或者有关方面协商，反映职工的意见和要求并提出解决意见。对于职工的合理要求，企业、事业单位、社会组织应当予以解决。工会协助企业、事业单位、社会组织做好工作，尽快恢复生产、工作秩序。
提前量 · 「提前三十日」
-/
def check_a3679e52960b_17 := leadDifference 30
theorem rule_a3679e52960b_17 (actual : Nat) : check_a3679e52960b_17 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_a3679e52960b_17 29, check_a3679e52960b_17 30, check_a3679e52960b_17 31) = (-1, 0, 1) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第三十五条　基层工会委员会召开会议或者组织职工活动，应当在生产或者工作时间以外进行，需要占用生产或者工作时间的，应当事先征得用人单位的同意。
基层工会非专职委员占用生产或者工作时间参加会议或者从事工会工作，每月不超过三个工作日，年内可以合并使用，其工资等待遇不受影响。
数量上限 · 「不超过三个工作日」
-/
def check_a3679e52960b_35 := ceilingMet 3
theorem rule_a3679e52960b_35 (actual : Nat) : check_a3679e52960b_35 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a3679e52960b_35 2, check_a3679e52960b_35 3, check_a3679e52960b_35 4) = (true, true, false) := by decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文
第二条　本办法所称未成年人，是指居住、暂住和进入本省境内的未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_49adac10ca29_2 := younger 18
theorem rule_49adac10ca29_2 (actual : Nat) : check_49adac10ca29_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_49adac10ca29_2 17, check_49adac10ca29_2 18, check_49adac10ca29_2 19) = (true, false, false) := by decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文
第十三条　禁止任何单位和个人招用未满十六周岁的未成年人。法律、法规另有规定的除外。
禁止任何单位和个人胁迫、引诱、雇用未成年人从事残忍、恐怖、色情等摧残身心健康的表演活动；不得雇用儿童做不利于其身心健康的广告。
未满周岁 · 「未满十六周岁」
-/
def check_49adac10ca29_13 := younger 16
theorem rule_49adac10ca29_13 (actual : Nat) : check_49adac10ca29_13 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_49adac10ca29_13 15, check_49adac10ca29_13 16, check_49adac10ca29_13 17) = (true, false, false) := by decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文
第二十五条　违反本办法第十一条规定的，由文化、音像行政管理部门分别按照各自的职责责令改正；拒不改正的，吊销其许可证，并处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_49adac10ca29_25 := ceilingMet 300000
theorem rule_49adac10ca29_25 (actual : Nat) : check_49adac10ca29_25 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_49adac10ca29_25 299999, check_49adac10ca29_25 300000, check_49adac10ca29_25 300001) = (true, true, false) := by decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文
第二十七条　违反国家规定，招用未满十六周岁未成年人的，由劳动行政管理部门责令退回，并依照有关规定处以罚款；情节严重，屡教不改的，加重罚款，并责令停业整顿，是个体工商户的，由工商行政管理部门吊销营业执照，是企业的，由有关部门依照有关法律处理；构成犯罪的，依法追究刑事责任。
违反本办法第十三条第二款规定的，由公安部门责令停止演出，没收非法所得，并处二百元以下罚款；情节严重的，由文化行政管理部门吊销演出经营许可证，是个体工商户的，由工商行政管理部门吊销营业执照，是企业的，由有关部门依照有关法律处理，公安部门处三千元以下罚款。
未满周岁 · 「未满十六周岁」
-/
def check_49adac10ca29_27 := younger 16
theorem rule_49adac10ca29_27 (actual : Nat) : check_49adac10ca29_27 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_49adac10ca29_27 15, check_49adac10ca29_27 16, check_49adac10ca29_27 17) = (true, false, false) := by decide

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文
第十四条　村民会议由本村十八周岁以上的村民组成。
召开村民会议，应当有本村十八周岁以上村民的过半数参加，或者有本村三分之二以上的户的代表参加，所作决定应当由到会人员过半数通过。必要的时候，可以邀请驻在本村的企业、事业单位和群众组织派代表列席村民会议。
比例下限 · 「三分之二以上」
-/
def check_63a381afcc3f_14 := fractionMin 2 3
theorem rule_63a381afcc3f_14 (total part : Nat) :
    check_63a381afcc3f_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_63a381afcc3f_14 3 1, check_63a381afcc3f_14 3 2, check_63a381afcc3f_14 3 3, check_63a381afcc3f_14 0 0, check_63a381afcc3f_14 3 4) =
    (false, true, true, false, false) := by decide

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文
第二十条　村民代表会议由村民委员会负责召集。
村民代表会议每季度至少召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的半数同意。
对提交村民代表会议讨论决定的事项，村民委员会应当在会议召开七日前告知村民代表。
比例下限 · 「五分之一以上」
-/
def check_63a381afcc3f_20 := fractionMin 1 5
theorem rule_63a381afcc3f_20 (total part : Nat) :
    check_63a381afcc3f_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_63a381afcc3f_20 5 0, check_63a381afcc3f_20 5 1, check_63a381afcc3f_20 5 2, check_63a381afcc3f_20 0 0, check_63a381afcc3f_20 5 6) =
    (false, true, true, false, false) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第三十九条　驾驶非机动车应当遵守下列规定：
（一）在非机动车道内顺向行驶；
（二）不得进入城市快速路和机动车专用道路；
（三）与相邻行驶的非机动车保持安全距离，车身宽度在一米以上的非机动车不得并行；
（四）在与行人混行的道路行驶或者行经人行横道时避让行人；
（五）不得在交叉路口的非机动车禁驶区内行驶或者停车；
（六）设有转向灯的，在转弯、掉头前开启转向灯；
（七）制动器失效的不得上道路行驶；
（八）自行车不得搭载已满十二周岁的人员，未满十六周岁的人员驾驶自行车不得载人；
（九）驾驶人力三轮车载人不得超过两人，残疾人机动轮椅车只能附载一名陪护人员。
年满周岁 · 「已满十二周岁」
-/
def check_50416c5d08e1_39 := floorMet 12
theorem rule_50416c5d08e1_39 (actual : Nat) : check_50416c5d08e1_39 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_50416c5d08e1_39 11, check_50416c5d08e1_39 12, check_50416c5d08e1_39 13) = (false, true, true) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第六十一条　公安机关交通管理部门应当对交通警察进行法制、业务培训和考核；离岗培训时间每年不少于二十天；经考核不合格的，不得上岗执行职务。
数量下限 · 「不少于二十天」
-/
def check_50416c5d08e1_61 := floorMet 20
theorem rule_50416c5d08e1_61 (actual : Nat) : check_50416c5d08e1_61 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_50416c5d08e1_61 19, check_50416c5d08e1_61 20, check_50416c5d08e1_61 21) = (false, true, true) := by decide

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文
第四十七条　违反本办法第二十七条规定，破坏、侵占、毁损或者擅自使用水文测站的水文设施的，责令停止违法行为，采取补救措施，可以处五万元以下的罚款；造成损坏的，依法承担民事责任；应当给予治安管理处罚的，依照治安管理处罚法的规定处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_b1dc87ef592f_47 := ceilingMet 5000000
theorem rule_b1dc87ef592f_47 (actual : Nat) : check_b1dc87ef592f_47 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_b1dc87ef592f_47 4999999, check_b1dc87ef592f_47 5000000, check_b1dc87ef592f_47 5000001) = (true, true, false) := by decide

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文
第二十八条　居家养老服务机构及其从业人员侵害老年人合法权益，造成居家老年人人身伤害或者财产损失情节严重的，由民政部门对居家养老服务机构处三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_4a5cec0e75f6_28 := ceilingMet 3000000
theorem rule_4a5cec0e75f6_28 (actual : Nat) : check_4a5cec0e75f6_28 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_4a5cec0e75f6_28 2999999, check_4a5cec0e75f6_28 3000000, check_4a5cec0e75f6_28 3000001) = (true, true, false) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文
第十三条　每年12月31日以前年满十八周岁的男性公民，都应当按照县级以上人民政府兵役机关的安排在当年进行初次兵役登记。
公民初次兵役登记由其户籍所在地县级人民政府兵役机关负责。县级人民政府兵役机关应当在每年一月份发布兵役登记公告，明确兵役登记对象、时间、方式、流程等有关事项，组织机关、团体、企业事业组织和乡镇人民政府、街道办事处，对本单位和本行政区域的适龄男性公民进行初次兵役登记。
机关、团体、企业事业组织和乡镇人民政府、街道办事处应当按照兵役登记公告要求，通知本单位和本行政区域的适龄男性公民按时进行初次兵役登记。村民委员会、居民委员会应当予以协助。
年满周岁 · 「年满十八周岁」
-/
def check_e6db9c955604_13 := floorMet 18
theorem rule_e6db9c955604_13 (actual : Nat) : check_e6db9c955604_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_e6db9c955604_13 17, check_e6db9c955604_13 18, check_e6db9c955604_13 19) = (false, true, true) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文
第三十六条　县级人民政府征兵办公室应当及时向社会公示拟批准服现役的应征公民名单，公示期不少于五个工作日。对被举报和反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
数量下限 · 「不少于五个工作日」
-/
def check_e6db9c955604_36 := floorMet 5
theorem rule_e6db9c955604_36 (actual : Nat) : check_e6db9c955604_36 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e6db9c955604_36 4, check_e6db9c955604_36 5, check_e6db9c955604_36 6) = (false, true, true) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文
第四十九条　应征公民拒绝、逃避征集服现役的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府依法强制其征集服现役，并处以本县（市、区）当年义务兵家庭优待金二倍以上五倍以下罚款；拒不改正的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_e6db9c955604_49 := scaledBand 2 5
theorem rule_e6db9c955604_49 (base paid : Nat) :
    check_e6db9c955604_49 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_e6db9c955604_49 101 201, check_e6db9c955604_49 101 202, check_e6db9c955604_49 101 505, check_e6db9c955604_49 101 506, check_e6db9c955604_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文
第五十条　新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队，被军队除名、开除军籍或者被依法追究刑事责任的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒；被军队除名的，由县级人民政府并处以入伍地当年义务兵家庭优待金二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_e6db9c955604_50 := scaledBand 2 5
theorem rule_e6db9c955604_50 (base paid : Nat) :
    check_e6db9c955604_50 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_e6db9c955604_50 101 201, check_e6db9c955604_50 101 202, check_e6db9c955604_50 101 505, check_e6db9c955604_50 101 506, check_e6db9c955604_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第十四条　辩护律师在侦查期间提出会见在押的危害国家安全犯罪、恐怖活动犯罪、特别重大贿赂犯罪案件犯罪嫌疑人，侦查机关应当依法及时审查，在三日内作出是否许可的书面决定答复辩护律师。侦查机关不予许可的，应当在书面决定中说明不予许可的理由和法律依据。有碍侦查或者可能泄露国家秘密的情形消失后，应当许可会见，并及时通知看守所和辩护律师。对特别重大贿赂犯罪，侦查终结前许可辩护律师会见犯罪嫌疑人不得少于两次，首次会见应当安排在犯罪嫌疑人被采取强制措施后一个月以内。
侦查机关不得随意解释和扩大前款所述三类案件的范围，限制律师会见。
数量下限 · 「不得少于两次」
-/
def check_bc4e25ffa328_14 := floorMet 2
theorem rule_bc4e25ffa328_14 (actual : Nat) : check_bc4e25ffa328_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bc4e25ffa328_14 1, check_bc4e25ffa328_14 2, check_bc4e25ffa328_14 3) = (false, true, true) := by decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文
第四十九条　违反本条例规定，采取威胁、侮辱、推搡等方式打击报复劝阻人、投诉人和举报人的，由公安机关责令改正，并处二百元以下罚款。
公民实施见义勇为、紧急现场救护、扶助等救助行为,被救助人及其近亲属故意隐瞒真相、捏造事实,企图牟取不正当利益,构成违反治安管理规定行为的,由公安机关依法处理。
罚款上限 · 「二百元以下罚款」
-/
def check_011995cd4a72_49 := ceilingMet 20000
theorem rule_011995cd4a72_49 (actual : Nat) : check_011995cd4a72_49 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_011995cd4a72_49 19999, check_011995cd4a72_49 20000, check_011995cd4a72_49 20001) = (true, true, false) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文
第十条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
选民的年龄以身份证或者户籍登记为准，计算年龄的时间截止到选举日。
年满周岁 · 「年满十八周岁」
-/
def check_861609c9625e_10 := floorMet 18
theorem rule_861609c9625e_10 (actual : Nat) : check_861609c9625e_10 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_861609c9625e_10 17, check_861609c9625e_10 18, check_861609c9625e_10 19) = (false, true, true) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文
第二十四条　举行选举时，一般应召开选举大会集中投票；人口较多或者居住分散的，可以设中心投票站和若干个投票分站，由选民在规定的时间内到指定的投票站投票。每个投票站的选举工作人员不得少于五人。
召开选举大会的，应当场推选唱票人、计票人和监票人；设投票站的，应在选举目前由村民代表会议推选出唱票人、计票人和监票人。
候选人及其近亲属不得担任唱票人、计票人和监票人。
数量下限 · 「不得少于五人」
-/
def check_861609c9625e_24 := floorMet 5
theorem rule_861609c9625e_24 (actual : Nat) : check_861609c9625e_24 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_861609c9625e_24 4, check_861609c9625e_24 5, check_861609c9625e_24 6) = (false, true, true) := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文
第二十二条　对基干民兵、预备役士兵的政治教育应当坚持经常，集中教育每年不少于四次；普通民兵的政治教育，主要结合组织整顿、军事训练、征兵和重大节日活动进行。
数量下限 · 「不少于四次」
-/
def check_7b8bcce6671f_22 := floorMet 4
theorem rule_7b8bcce6671f_22 (actual : Nat) : check_7b8bcce6671f_22 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_7b8bcce6671f_22 3, check_7b8bcce6671f_22 4, check_7b8bcce6671f_22 5) = (false, true, true) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第二十七条　违反本规定第十四条规定，擅自安装、改装、拆除固定的燃气设施的，由燃气管理部门责令限期改正；逾期不改正，装修人是单位的可以处十万元以下的罚款，装修人是个人的可以处一千元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_a922e41480ae_27 := ceilingMet 10000000
theorem rule_a922e41480ae_27 (actual : Nat) : check_a922e41480ae_27 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_a922e41480ae_27 9999999, check_a922e41480ae_27 10000000, check_a922e41480ae_27 10000001) = (true, true, false) := by decide

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文
第三十九条　违反本条例规定，有下列行为之一的，由有关气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）侵占、损毁或者未经批准擅自移动气象设施；
（二）在气象探测环境保护范围内从事危害气象探测环境活动。
在气象探测环境保护范围内，违法批准占用土地的，或者非法占用土地新建建筑物或者其他设施的，依照《中华人民共和国城乡规划法》或者《中华人民共和国土地管理法》的有关规定处罚。
罚款上限 · 「五万元以下的罚款」
-/
def check_e597296f2b7a_39 := ceilingMet 5000000
theorem rule_e597296f2b7a_39 (actual : Nat) : check_e597296f2b7a_39 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_e597296f2b7a_39 4999999, check_e597296f2b7a_39 5000000, check_e597296f2b7a_39 5000001) = (true, true, false) := by decide

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文
第四十条　违反本条例规定，使用不符合技术要求的气象探测设备，造成危害的，由有关气象主管机构按照权限责令改正，给予警告，可以并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_e597296f2b7a_40 := ceilingMet 5000000
theorem rule_e597296f2b7a_40 (actual : Nat) : check_e597296f2b7a_40 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_e597296f2b7a_40 4999999, check_e597296f2b7a_40 5000000, check_e597296f2b7a_40 5000001) = (true, true, false) := by decide

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文
第四十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府气象主管机构责令改正，给予警告，可以处五万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布灾害性天气警报、气象灾害预警信息的；
（二）广播、电视、报纸、电信、网络等媒体单位未按照要求播发或者刊登灾害性天气警报和气象灾害预警信息的；
（三）编造、传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
罚款上限 · 「五万元以下罚款」
-/
def check_4f4e48859405_45 := ceilingMet 5000000
theorem rule_4f4e48859405_45 (actual : Nat) : check_4f4e48859405_45 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_4f4e48859405_45 4999999, check_4f4e48859405_45 5000000, check_4f4e48859405_45 5000001) = (true, true, false) := by decide

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文
第五十五条　违反本条例规定，未经许可从事河道采砂活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取修复补救措施，没收违法所得，可以并处违法开采砂石价值二倍以上四倍以下的罚款；构成犯罪的，依法追究刑事责任。未按照许可规定从事河道采砂活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取修复补救措施，没收违法所得，可以并处违法开采砂石价值一倍以上三倍以下的罚款；逾期不采取修复补救措施的，由许可机关吊销河道采砂许可证。
倍数罚款 · 「二倍以上四倍以下的罚款」
-/
def check_35e914854612_55 := scaledBand 2 4
theorem rule_35e914854612_55 (base paid : Nat) :
    check_35e914854612_55 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 2 * base :=
  scaled_offset 2 4 base paid (by decide)
example : (check_35e914854612_55 101 201, check_35e914854612_55 101 202, check_35e914854612_55 101 404, check_35e914854612_55 101 405, check_35e914854612_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第三十一条　对违反本条例规定的出海船舶或者生产作业人员，当场不能按照法定程序作出行政处罚决定且事后难以执行的，经公安边防支队或者海警支队批准可以扣押涉案船舶。扣押船舶不得超过十日；案情复杂的，经公安边防总队批准可以延长，但是延长期限不得超过二十日。违法扣押船舶造成损失的，当事人有权申请国家赔偿。
数量上限 · 「不得超过十日」
-/
def check_5fe9abf6c46b_31 := ceilingMet 10
theorem rule_5fe9abf6c46b_31 (actual : Nat) : check_5fe9abf6c46b_31 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_5fe9abf6c46b_31 9, check_5fe9abf6c46b_31 10, check_5fe9abf6c46b_31 11) = (true, true, false) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第四十七条　受援人以欺骗或者其他不正当手段获得法律援助的，由司法行政部门责令其支付已实施法律援助的费用，并处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_78fa0e06bc4f_47 := ceilingMet 300000
theorem rule_78fa0e06bc4f_47 (actual : Nat) : check_78fa0e06bc4f_47 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_78fa0e06bc4f_47 299999, check_78fa0e06bc4f_47 300000, check_78fa0e06bc4f_47 300001) = (true, true, false) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第四十八条　冒用法律援助名义提供法律服务并谋取利益的，由司法行政部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_78fa0e06bc4f_48 := scaledBand 1 3
theorem rule_78fa0e06bc4f_48 (base paid : Nat) :
    check_78fa0e06bc4f_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_78fa0e06bc4f_48 101 100, check_78fa0e06bc4f_48 101 101, check_78fa0e06bc4f_48 101 303, check_78fa0e06bc4f_48 101 304, check_78fa0e06bc4f_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文
第十二条　县级以上人民政府自然资源主管部门按照国家规定，及时收集有关行政区域界线、地名地址、水系、交通、居民地、植被、电力、通信、管线等地理信息的变化情况，定期更新基础测绘成果。县级以上人民政府有关部门和单位应当对自然资源主管部门的信息收集工作予以支持和配合。
下列基础测绘成果更新周期应当不超过以下时限：
（一）平面控制网、高程控制网等空间定位网更新周期不超过五年；
（二）1∶5000、1∶10000基本比例尺地图、影像图和数字化产品，全省基础航空摄影和遥感影像资料，全省基础地理信息底图和全省公益性地图的更新周期不超过五年；
（三）1∶500、1∶1000、1∶2000基本比例尺地图、影像图和数字化产品，市级基础航空摄影和遥感影像资料，基础地理信息底图和公益性地图的更新周期不超过三年；
（四）实景三维数据更新周期不超过三年；
（五）基础地理信息时空数据库更新周期不超过一年。
自然灾害多发地区和经济发展、国防建设、社会发展、应急保障、生态保护急需的基础测绘成果应当及时更新。
数量上限 · 「不超过一年」
-/
def check_cd176c1254da_12 := ceilingMet 1
theorem rule_cd176c1254da_12 (actual : Nat) : check_cd176c1254da_12 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_cd176c1254da_12 0, check_cd176c1254da_12 1, check_cd176c1254da_12 2) = (true, true, false) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文
第五十一条　违反本条例规定，测绘单位有下列行为之一的，责令停止违法行为，没收违法所得和测绘成果，处测绘约定报酬一倍以上二倍以下的罚款，并可以责令停业整顿或者降低测绘资质等级；情节严重的，并处吊销测绘资质证书：
（一）超越测绘资质等级许可的范围从事测绘活动；
（二）以其他测绘单位的名义从事测绘活动；
（三）允许其他单位以本单位的名义从事测绘活动。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_cd176c1254da_51 := scaledBand 1 2
theorem rule_cd176c1254da_51 (base paid : Nat) :
    check_cd176c1254da_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_cd176c1254da_51 101 100, check_cd176c1254da_51 101 101, check_cd176c1254da_51 101 202, check_cd176c1254da_51 101 203, check_cd176c1254da_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文
第五十三条　违反本条例规定，有下列行为之一的，给予警告，责令改正，可以并处二十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）损毁、擅自移动永久性测量标志；
（二）侵占永久性测量标志用地；
（三）在永久性测量标志安全控制范围内从事危害测量标志安全和使用效能的活动；
（四）擅自拆迁永久性测量标志或者使永久性测量标志失去使用效能，或者拒绝支付迁建费用。
罚款上限 · 「二十万元以下的罚款」
-/
def check_cd176c1254da_53 := ceilingMet 20000000
theorem rule_cd176c1254da_53 (actual : Nat) : check_cd176c1254da_53 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_cd176c1254da_53 19999999, check_cd176c1254da_53 20000000, check_cd176c1254da_53 20000001) = (true, true, false) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文
第五十四条　违反本条例规定，编制行政区域地图收取标载费用的，由县级以上人民政府自然资源主管部门责令改正，没收违法所得，可以并处标载费用一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_cd176c1254da_54 := scaledBand 1 2
theorem rule_cd176c1254da_54 (base paid : Nat) :
    check_cd176c1254da_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_cd176c1254da_54 101 100, check_cd176c1254da_54 101 101, check_cd176c1254da_54 101 202, check_cd176c1254da_54 101 203, check_cd176c1254da_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文
第四十一条　违反本条例第十七条的规定，将同一项目化整为零，分解申报的，由县级以上人民政府海洋行政主管部门责令退还非法占用的海域，恢复海域原状，没收违法所得，并处非法占用海域期间内该海域面积应缴纳的海域使用金五倍以上十五倍以下的罚款。对将用海项目分解报批骗取批准进行围海、填海活动的，并处非法占用海域期间内该海域面积应缴纳的海域使用金十倍以上二十倍以下的罚款。
倍数罚款 · 「五倍以上十五倍以下的罚款」
-/
def check_67c069c82dd8_41 := scaledBand 5 15
theorem rule_67c069c82dd8_41 (base paid : Nat) :
    check_67c069c82dd8_41 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 10 * base :=
  scaled_offset 5 15 base paid (by decide)
example : (check_67c069c82dd8_41 101 504, check_67c069c82dd8_41 101 505, check_67c069c82dd8_41 101 1515, check_67c069c82dd8_41 101 1516, check_67c069c82dd8_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第二十六条　经营者以预收款方式提供商品或者服务的，应当遵守下列规定：
（一）消费者需要转让预付凭证的，自消费者通知经营者时生效，经营者不得收取额外费用；
（二）消费者因记名预付凭证遗失要求挂失的，经营者不得拒绝；
（三）经营者停止经营活动的，应当提前三十日告知消费者，消费者有权要求经营者承担违约责任。
提前量 · 「提前三十日」
-/
def check_e832468b6ebf_26 := leadDifference 30
theorem rule_e832468b6ebf_26 (actual : Nat) : check_e832468b6ebf_26 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_e832468b6ebf_26 29, check_e832468b6ebf_26 30, check_e832468b6ebf_26 31) = (-1, 0, 1) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第三十一条　从事住宅装饰装修的经营者，应当与消费者订立书面合同，约定装饰装修工程的项目、施工方案、标准、期限、质量、价格、室内环境检测指标、保修内容、保修期限、质量要求和质量验收方式、施工安全责任、违约责任等内容；经营者提供装饰装修材料的，还应当书面约定材料的名称、规格、价格、环保和安全指标、等级等，材料应当经消费者验收、认可。
从事住宅装饰装修的经营者，应当保证质量。因经营者的原因需要返工、重作的，经营者应当免费返工、重作。
装饰装修工程的质保期限自工程竣工验收合格之日起不少于二年，有防水要求的厨房、卫生间和外墙面等部位的防渗漏质保期限不少于五年。质保期限内因维修产生的费用由经营者承担。
数量下限 · 「不少于二年」
-/
def check_e832468b6ebf_31 := floorMet 2
theorem rule_e832468b6ebf_31 (actual : Nat) : check_e832468b6ebf_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e832468b6ebf_31 1, check_e832468b6ebf_31 2, check_e832468b6ebf_31 3) = (false, true, true) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第六十六条　违反本条例第十六条第（七）项、第（八）项规定，构成欺诈行为的，由工商行政管理部门或者其他有关行政部门责令改正，可以单处或者并处警告、没收违法所得三倍以下但最高不超过三万元的罚款，没有违法所得的，处以一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_e832468b6ebf_66 := ceilingMet 1000000
theorem rule_e832468b6ebf_66 (actual : Nat) : check_e832468b6ebf_66 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_e832468b6ebf_66 999999, check_e832468b6ebf_66 1000000, check_e832468b6ebf_66 1000001) = (true, true, false) := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第十五条　价格主管部门受理价格认定后，应当指派至少两名符合岗位条件的价格认定人员承办。
对属性特殊、专业性强的涉案财物，价格主管部门可以聘请相关专业人员为价格认定提供技术支持。
数量下限 · 「至少两名」
-/
def check_a2ba1dbb9968_15 := floorMet 2
theorem rule_a2ba1dbb9968_15 (actual : Nat) : check_a2ba1dbb9968_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a2ba1dbb9968_15 1, check_a2ba1dbb9968_15 2, check_a2ba1dbb9968_15 3) = (false, true, true) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第五十一条　违反本条例第十六条规定的，责令限期改正，逾期不改正的，处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_02a90266dee8_51 := ceilingMet 1000000
theorem rule_02a90266dee8_51 (actual : Nat) : check_02a90266dee8_51 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_02a90266dee8_51 999999, check_02a90266dee8_51 1000000, check_02a90266dee8_51 1000001) = (true, true, false) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第五十二条　违反本条例第十七条规定，非法生产水产苗种或者经营未经审定批准的水产苗种的，责令立即停止经营，没收违法所得，可以并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_02a90266dee8_52 := ceilingMet 5000000
theorem rule_02a90266dee8_52 (actual : Nat) : check_02a90266dee8_52 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_02a90266dee8_52 4999999, check_02a90266dee8_52 5000000, check_02a90266dee8_52 5000001) = (true, true, false) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第五十三条　违反本条例第二十一条规定，非法进口、出口水产苗种的，没收苗种和违法所得，并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_02a90266dee8_53 := ceilingMet 5000000
theorem rule_02a90266dee8_53 (actual : Nat) : check_02a90266dee8_53 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_02a90266dee8_53 4999999, check_02a90266dee8_53 5000000, check_02a90266dee8_53 5000001) = (true, true, false) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第五十五条　违反本条例第三十条第（二）、（三）、（四）、（五）、（六）项规定的，责令改正，可以并处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_02a90266dee8_55 := ceilingMet 500000
theorem rule_02a90266dee8_55 (actual : Nat) : check_02a90266dee8_55 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_02a90266dee8_55 499999, check_02a90266dee8_55 500000, check_02a90266dee8_55 500001) = (true, true, false) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第五十七条　违反本条例第三十九条规定，使用炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞的，违反关于禁渔区、禁渔期的规定进行捕捞的，或者使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞或者渔获物中幼鱼超过规定比例的，没收渔获物和违法所得，处五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
制造、销售禁用的渔具的，没收非法制造、销售的渔具和违法所得，并处一万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_02a90266dee8_57 := ceilingMet 5000000
theorem rule_02a90266dee8_57 (actual : Nat) : check_02a90266dee8_57 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_02a90266dee8_57 4999999, check_02a90266dee8_57 5000000, check_02a90266dee8_57 5000001) = (true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第二十一条　临时使用港口岸线的期限不得超过一年；期限届满需要续期使用的，岸线使用人应当自岸线使用有效期届满三十日前向原审批部门提出续期申请。续期期限最长不得超过一年。
临时使用的港口岸线，不得建设永久性设施。建设的临时性设施，岸线使用人应当自使用期限届满后一个月内自行拆除并恢复岸线原貌。
数量上限 · 「最长不得超过一年」
-/
def check_eec7fa385f1c_21 := ceilingMet 1
theorem rule_eec7fa385f1c_21 (actual : Nat) : check_eec7fa385f1c_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_eec7fa385f1c_21 0, check_eec7fa385f1c_21 1, check_eec7fa385f1c_21 2) = (true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第三十九条　港口经营人需要变更港口经营许可证载明事项的，应当按照国家和本省有关规定办理变更手续。
港口经营人停业或者歇业的，应当提前三十个工作日告知原许可机关；原许可机关应当收回并注销其港口经营许可证，并向社会公布。
提前量 · 「提前三十个工作日」
-/
def check_eec7fa385f1c_39 := leadDifference 30
theorem rule_eec7fa385f1c_39 (actual : Nat) : check_eec7fa385f1c_39 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_eec7fa385f1c_39 29, check_eec7fa385f1c_39 30, check_eec7fa385f1c_39 31) = (-1, 0, 1) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第六十五条　违反本条例规定，有下列行为之一的，由港口管理部门责令限期改正；逾期不改正的，由作出限期改正决定的机关申请人民法院强制拆除违法设施；可以处五万元以下罚款：
（一）违反港口规划建设港口、码头或者其他设施；
（二）未经批准，建设港口设施使用港口岸线。
罚款上限 · 「五万元以下罚款」
-/
def check_eec7fa385f1c_65 := ceilingMet 5000000
theorem rule_eec7fa385f1c_65 (actual : Nat) : check_eec7fa385f1c_65 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_eec7fa385f1c_65 4999999, check_eec7fa385f1c_65 5000000, check_eec7fa385f1c_65 5000001) = (true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第六十六条　违反本条例规定，临时使用港口岸线建设永久性设施，或者临时使用港口岸线期限届满后一个月内未自行拆除临时性设施并恢复岸线原貌的，由港口管理部门责令限期改正；逾期不改正的，依法申请人民法院强制拆除违法建设的设施，可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_eec7fa385f1c_66 := ceilingMet 5000000
theorem rule_eec7fa385f1c_66 (actual : Nat) : check_eec7fa385f1c_66 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_eec7fa385f1c_66 4999999, check_eec7fa385f1c_66 5000000, check_eec7fa385f1c_66 5000001) = (true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第七十条　违反本条例规定，在港口水域内从事养殖、种植活动的，由海事管理机构责令限期改正；逾期不改正的，依法强制拆除养殖、种植设施，拆除费用由违法行为人承担；可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_eec7fa385f1c_70 := ceilingMet 1000000
theorem rule_eec7fa385f1c_70 (actual : Nat) : check_eec7fa385f1c_70 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_eec7fa385f1c_70 999999, check_eec7fa385f1c_70 1000000, check_eec7fa385f1c_70 1000001) = (true, true, false) := by decide

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文
第二条　在本省行政区域内从事湿地的保护、修复、利用以及相关管理活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。
数量上限 · 「不超过六米」
-/
def check_a1e3bca57542_2 := ceilingMet 6
theorem rule_a1e3bca57542_2 (actual : Nat) : check_a1e3bca57542_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a1e3bca57542_2 5, check_a1e3bca57542_2 6, check_a1e3bca57542_2 7) = (true, true, false) := by decide

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文
第二十条　建设项目确需临时使用湿地的，应当依照有关法律法规的规定办理。临时使用湿地的期限一般不得超过二年，并不得在临时使用的湿地上修建永久性建筑物。
临时使用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_a1e3bca57542_20 := ceilingMet 2
theorem rule_a1e3bca57542_20 (actual : Nat) : check_a1e3bca57542_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a1e3bca57542_20 1, check_a1e3bca57542_20 2, check_a1e3bca57542_20 3) = (true, true, false) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第二十八条　管道燃气经营者因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告，或者书面通知燃气用户；因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。在施工、检修完工或者突发事件处置完成后，应当及时恢复正常供气，恢复供气时间应当事先通知燃气用户，确保用气安全。
燃气经营者停业、歇业的，应当事先对其供气范围内燃气用户的正常用气作出安排，并在九十日前向所在地燃气管理部门报告，经批准后方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_b321c6bf1871_28 := leadDifference 48
theorem rule_b321c6bf1871_28 (actual : Nat) : check_b321c6bf1871_28 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_b321c6bf1871_28 47, check_b321c6bf1871_28 48, check_b321c6bf1871_28 49) = (-1, 0, 1) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第四十三条　建设工程施工可能危及燃气设施安全的，建设单位或者个人应当提前五日书面告知燃气经营者，会同施工单位与燃气经营者共同制定燃气设施保护方案。建设单位或者个人、施工单位应当采取相应的安全保护措施。燃气经营者应当派专业人员进行现场指导。
提前量 · 「提前五日」
-/
def check_b321c6bf1871_43 := leadDifference 5
theorem rule_b321c6bf1871_43 (actual : Nat) : check_b321c6bf1871_43 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_b321c6bf1871_43 4, check_b321c6bf1871_43 5, check_b321c6bf1871_43 6) = (-1, 0, 1) := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文
第四十五条　临床用血的包装、储存、运输，不符合国家规定的卫生标准和要求的，由县级以上人民政府卫生健康主管部门责令改正，给予警告，可以并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_f605177db084_45 := ceilingMet 1000000
theorem rule_f605177db084_45 (actual : Nat) : check_f605177db084_45 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_f605177db084_45 999999, check_f605177db084_45 1000000, check_f605177db084_45 1000001) = (true, true, false) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第四十四条　排放污染物的企业事业单位和其他生产经营者应当按照国家和本省有关规定建立环境管理台账，记录防治污染设施运行管理、监测记录以及其他环境管理等信息，并对台账的真实性和完整性负责。
台账的保存期限不得少于三年，法律法规另有规定的除外。
企业事业单位和其他生产经营者应当依法真实、准确、完整、及时填报环境统计报表，不得提供不真实或者不完整的统计资料，不得拒报、迟报。
数量下限 · 「不得少于三年」
-/
def check_11bc839b1335_44 := floorMet 3
theorem rule_11bc839b1335_44 (actual : Nat) : check_11bc839b1335_44 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_11bc839b1335_44 2, check_11bc839b1335_44 3, check_11bc839b1335_44 4) = (false, true, true) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第五十七条　排放环境噪声的企业事业单位和其他生产经营者应当采取有效措施，使其排放的环境噪声符合国家和本省规定的排放标准。
在城市市区噪声敏感建筑物集中区域内，禁止夜间进行产生环境噪声污染的建筑施工作业，但抢修、抢险作业和因生产工艺上要求或者特殊需要必须连续作业的除外。因特殊需要必须连续作业的，应当有县级以上人民政府或者其有关主管部门的证明，并提前二日公告附近居民。
在高考、中考等特殊时期，各级人民政府应当采取措施，制止产生噪声污染的活动。
提前量 · 「提前二日」
-/
def check_11bc839b1335_57 := leadDifference 2
theorem rule_11bc839b1335_57 (actual : Nat) : check_11bc839b1335_57 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_11bc839b1335_57 1, check_11bc839b1335_57 2, check_11bc839b1335_57 3) = (-1, 0, 1) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第七十一条　违反本条例规定，建设单位未依法报批建设项目环境影响评价报告书、报告表，或者未依法重新报批或者报请重新审核环境影响报告书、报告表，擅自开工建设的，由生态环境主管部门责令停止建设，根据违法情节和危害后果，处建设项目总投资额百分之一以上百分之五以下的罚款，并可以责令恢复原状；对建设单位直接负责的主管人员和其他直接责任人员，依法给予处分。
建设项目环境影响报告书、报告表未经批准或者未经原审批部门重新审核同意，建设单位擅自开工建设的，依照前款的规定处罚、处分。
建设单位未依法备案建设项目环境影响登记表的，由生态环境主管部门责令备案，处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_11bc839b1335_71 := ceilingMet 5000000
theorem rule_11bc839b1335_71 (actual : Nat) : check_11bc839b1335_71 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_11bc839b1335_71 4999999, check_11bc839b1335_71 5000000, check_11bc839b1335_71 5000001) = (true, true, false) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第七十七条　违反本条例规定，重点排污单位未按照要求公开环境信息的，由生态环境主管部门责令公开，处十万元以下的罚款，并予以公告。
罚款上限 · 「十万元以下的罚款」
-/
def check_11bc839b1335_77 := ceilingMet 10000000
theorem rule_11bc839b1335_77 (actual : Nat) : check_11bc839b1335_77 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_11bc839b1335_77 9999999, check_11bc839b1335_77 10000000, check_11bc839b1335_77 10000001) = (true, true, false) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第四十六条　供电企业在发电、供电系统运行正常的情况下不得中断供电。
因供电设施计划检修需要中断供电的，应当提前七个工作日通知电力用户或者在广播、电视、报纸、互联网等媒体进行公告；因供电设施临时检修需要中断供电的，应当提前二十四小时通知重要电力用户。
因依法限电或者电力用户违法用电等需要中断供电的，供电企业应当按照国家规定的程序事先通知电力用户。
引起中断供电的原因消除后，供电企业应当及时恢复供电。对特定用户中断供电不得影响其他用户的正常用电，不得损害社会公共利益或者危害公共安全。
提前量 · 「提前七个工作日」
-/
def check_7cba8fe9d43a_46 := leadDifference 7
theorem rule_7cba8fe9d43a_46 (actual : Nat) : check_7cba8fe9d43a_46 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_7cba8fe9d43a_46 6, check_7cba8fe9d43a_46 7, check_7cba8fe9d43a_46 8) = (-1, 0, 1) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第五十九条　违反本条例规定，供电企业非因法定事由拒绝供电或者中断供电的，由县级以上人民政府电力管理部门责令改正，给予警告；情节严重的，依法对负有责任的领导人员和直接责任人员给予处分。
违反本条例规定，供电企业未按照国家规定的电能质量标准和约定安全供电，给电力用户造成损失的，应当依法承担赔偿责任。
违反本条例规定，未按照国家和本省核准的电价和用电计量装置的记录向电力用户计收电费的，由县级以上人民政府市场监管部门给予警告，责令返还违法收取的费用，可以并处违法收取费用一倍以上五倍以下的罚款；情节严重的，依法对负有责任的领导人员和直接责任人员给予处分。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_7cba8fe9d43a_59 := scaledBand 1 5
theorem rule_7cba8fe9d43a_59 (base paid : Nat) :
    check_7cba8fe9d43a_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_7cba8fe9d43a_59 101 100, check_7cba8fe9d43a_59 101 101, check_7cba8fe9d43a_59 101 505, check_7cba8fe9d43a_59 101 506, check_7cba8fe9d43a_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第六十条　违反本条例规定，电力用户有窃电行为的，由县级以上人民政府电力管理部门责令其停止违法行为，追缴电费，并处应交电费一倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_7cba8fe9d43a_60 := scaledBand 1 5
theorem rule_7cba8fe9d43a_60 (base paid : Nat) :
    check_7cba8fe9d43a_60 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_7cba8fe9d43a_60 101 100, check_7cba8fe9d43a_60 101 101, check_7cba8fe9d43a_60 101 505, check_7cba8fe9d43a_60 101 506, check_7cba8fe9d43a_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第二十三条　驾驶电动自行车上路行驶应当遵守下列规定：
（一）驾驶人应当年满十六周岁，没有妨碍安全驾驶的疾病；
（二）在非机动车道内行驶，没有非机动车道的靠车行道右侧行驶；
（三）驾驶人应当严格执行法律、法规规定的时速要求；
（四）文明驾驶，不得抛洒物品、垃圾和随地吐痰；
（五）驾驶电动自行车通过允许横过机动车道路段的，应当下车推行，有人行横道或者行人过街设施的，应当从人行横道或者行人过街设施下车推行通过；
（六）电动自行车载物的，应当遵守相关法律、法规规定并采取加固措施，防止发生物品散落、飘洒，载物的高度、宽度、长度不得影响道路通行安全；
（七）法律、法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_5929cc01053f_23 := floorMet 16
theorem rule_5929cc01053f_23 (actual : Nat) : check_5929cc01053f_23 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_5929cc01053f_23 15, check_5929cc01053f_23 16, check_5929cc01053f_23 17) = (false, true, true) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第二十六条　成年人驾驶电动自行车只能搭载一人。搭载六周岁以下未成年人的，应当使用具有安全保护措施的固定座椅。十六周岁以上至未满十八周岁的未成年人驾驶电动自行车不得搭载人员。
未满周岁 · 「未满十八周岁」
-/
def check_5929cc01053f_26 := younger 18
theorem rule_5929cc01053f_26 (actual : Nat) : check_5929cc01053f_26 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_5929cc01053f_26 17, check_5929cc01053f_26 18, check_5929cc01053f_26 19) = (true, false, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第十八条　畜禽定点屠宰厂（点）应当建立畜禽进厂（点）查验登记制度。
畜禽定点屠宰厂（点）应当依法查验检疫证明等文件，核实相关信息，如实记录屠宰畜禽的来源、种类、数量、动物检疫证明号和供货者名称、地址、联系方式等内容，并保存相关凭证。发现伪造、变造检疫证明的，应当及时报告县级以上人民政府农业农村主管部门。发生动物疫情时，还应当查验、记录运输车辆基本情况。相关记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_66b50374a6d6_18 := floorMet 2
theorem rule_66b50374a6d6_18 (actual : Nat) : check_66b50374a6d6_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66b50374a6d6_18 1, check_66b50374a6d6_18 2, check_66b50374a6d6_18 3) = (false, true, true) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第二十二条　畜禽定点屠宰厂（点）应当建立肉品品质检验管理制度。肉品品质检验应当遵守国家畜禽屠宰肉品品质检验规程，与畜禽屠宰同步进行。肉品品质检验包括下列内容：
（一）健康状况；
（二）传染病和寄生虫病以外的疾病;
（三）注水或者注入其他物质;
（四）有害腺体及其他有害物质;
（五）白肌肉或者黑干肉;
（六）种猪、晚阉猪;
（七）国家规定的其他检验项目。
肉品品质检验应当如实记录检验结果，检验结果记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_66b50374a6d6_22 := floorMet 2
theorem rule_66b50374a6d6_22 (actual : Nat) : check_66b50374a6d6_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66b50374a6d6_22 1, check_66b50374a6d6_22 2, check_66b50374a6d6_22 3) = (false, true, true) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第二十四条　检疫、检验不合格的畜禽以及畜禽产品，应当在兽医卫生检验人员监督下，按照国家和本省有关规定进行无害化处理，并如实记录处理情况。处理情况记录保存期限不得少于二年。
对病死畜禽和病害畜禽产品进行无害化处理的费用和损失，由县级以上人民政府结合本地实际予以适当补助。
数量下限 · 「不得少于二年」
-/
def check_66b50374a6d6_24 := floorMet 2
theorem rule_66b50374a6d6_24 (actual : Nat) : check_66b50374a6d6_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66b50374a6d6_24 1, check_66b50374a6d6_24 2, check_66b50374a6d6_24 3) = (false, true, true) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第二十六条　畜禽定点屠宰厂（点）应当建立畜禽产品出厂（点）查验记录制度，查验肉品品质检验合格验讫印章、肉品品质检验合格证、专用检验标志，如实完整记录出厂（点）畜禽产品的名称、规格、数量、动物产品检疫证明号、肉品品质检验合格证号、屠宰日期、出厂（点）日期以及购货者姓名（名称）、地址、联系方式等内容，并保存相关凭证。相关记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_66b50374a6d6_26 := floorMet 2
theorem rule_66b50374a6d6_26 (actual : Nat) : check_66b50374a6d6_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66b50374a6d6_26 1, check_66b50374a6d6_26 2, check_66b50374a6d6_26 3) = (false, true, true) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第二十九条　畜禽定点屠宰厂（点）接受委托屠宰的，应当与委托人签订委托屠宰协议，明确畜禽产品质量安全责任。委托屠宰协议自协议期满后保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_66b50374a6d6_29 := floorMet 2
theorem rule_66b50374a6d6_29 (actual : Nat) : check_66b50374a6d6_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66b50374a6d6_29 1, check_66b50374a6d6_29 2, check_66b50374a6d6_29 3) = (false, true, true) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第五十四条　违反本条例规定，畜禽定点屠宰厂（点）以及其他任何单位或者个人对畜禽、畜禽产品注水或者注入其他物质的，由县级以上人民政府农业农村主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对畜禽定点屠宰厂或者其他单位的直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款。
畜禽定点屠宰厂（点）对畜禽、畜禽产品注水或者注入其他物质的，除依照前款的规定处罚外，还应当由县级以上人民政府农业农村主管部门责令停业整顿；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_66b50374a6d6_54 := scaledBand 10 20
theorem rule_66b50374a6d6_54 (base paid : Nat) :
    check_66b50374a6d6_54 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_66b50374a6d6_54 101 1009, check_66b50374a6d6_54 101 1010, check_66b50374a6d6_54 101 2020, check_66b50374a6d6_54 101 2021, check_66b50374a6d6_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第五十五条　违反本条例规定，畜禽定点屠宰厂（点）屠宰注水或者注入其他物质畜禽的，由县级以上人民政府农业农村主管部门责令停业整顿，没收注水或者注入其他物质的畜禽、畜禽产品以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对畜禽定点屠宰厂直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_66b50374a6d6_55 := scaledBand 10 20
theorem rule_66b50374a6d6_55 (base paid : Nat) :
    check_66b50374a6d6_55 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_66b50374a6d6_55 101 1009, check_66b50374a6d6_55 101 1010, check_66b50374a6d6_55 101 2020, check_66b50374a6d6_55 101 2021, check_66b50374a6d6_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第五十八条　违反本条例规定，畜禽定点屠宰厂（点）应当召回畜禽产品而未召回的，县级以上人民政府农业农村主管部门应当责令召回，停止屠宰。拒不召回或者拒不停止屠宰的，责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对畜禽定点屠宰厂的直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
委托人拒不执行召回规定的，依照前款规定处罚。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_66b50374a6d6_58 := scaledBand 10 20
theorem rule_66b50374a6d6_58 (base paid : Nat) :
    check_66b50374a6d6_58 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_66b50374a6d6_58 101 1009, check_66b50374a6d6_58 101 1010, check_66b50374a6d6_58 101 2020, check_66b50374a6d6_58 101 2021, check_66b50374a6d6_58 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
