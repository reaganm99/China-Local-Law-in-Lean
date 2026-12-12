import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文
第十四条　获得专利权的单位应当对职务发明创造的发明人或者设计人给予奖励；专利实施后，应当对发明人或者设计人给予相应报酬。
奖励或者报酬给付的方式和数量，单位未规定、当事人双方没有约定的，应当按照下列规定执行：
（一）自专利权公告之日起三个月内发给发明人或者设计人奖金，所发奖金不得低于《中华人民共和国专利法实施细则》规定的最低标准；
（二）实施该项专利后，应当在实施转化成功投产后连续三至五年，每年从实施该项专利的营业利润中提取不低于百分之五的比例，作为报酬给予发明人或者设计人；
（三）专利权转让或者许可他人实施的，应当在获得转让、许可收益后三个月内从转让净收入或者许可净收入中提取不低于百分之五十的比例，作为报酬给予发明人或者设计人。
奖金和报酬可以现金、股份、股权收益或者当事人双方约定的其他形式给予。
比例下限 · 「不低于百分之五十」
-/
def check_917fbf72c0e2_14 := fractionMin 50 100
theorem rule_917fbf72c0e2_14 (total part : Nat) :
    check_917fbf72c0e2_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_917fbf72c0e2_14 100 49, check_917fbf72c0e2_14 100 50, check_917fbf72c0e2_14 100 51, check_917fbf72c0e2_14 0 0, check_917fbf72c0e2_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第九条　乡镇人民代表大会会议召开的日期由主席团决定，并予以公布。
每次会议的会期不少于一天；有选举事项时，会期可以适当增加。
数量下限 · 「不少于一天」
-/
def check_adb3eff7335a_9 := floorMet 1
theorem rule_adb3eff7335a_9 (actual : Nat) : check_adb3eff7335a_9 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_adb3eff7335a_9 0, check_adb3eff7335a_9 1, check_adb3eff7335a_9 2) = (false, true, true) := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第十条　乡镇人民代表大会会议有三分之二以上的代表出席，始得举行。
乡镇人民代表大会会议举行前，代表按照选区或者根据实际需要组成代表团、代表小组。
比例下限 · 「三分之二以上」
-/
def check_adb3eff7335a_10 := fractionMin 2 3
theorem rule_adb3eff7335a_10 (total part : Nat) :
    check_adb3eff7335a_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_adb3eff7335a_10 3 1, check_adb3eff7335a_10 3 2, check_adb3eff7335a_10 3 3, check_adb3eff7335a_10 0 0, check_adb3eff7335a_10 3 4) =
    (false, true, true, false, false) := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第二十九条　乡镇人民代表大会进行选举和通过决议、决定，以全体代表的过半数通过。
乡镇人民代表大会通过的决议、决定应当公布，并报县级人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_adb3eff7335a_29 := moreThanHalf
theorem rule_adb3eff7335a_29 (total yes : Nat) :
    check_adb3eff7335a_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_adb3eff7335a_29 6 3, check_adb3eff7335a_29 6 4, check_adb3eff7335a_29 5 3, check_adb3eff7335a_29 5 6, check_adb3eff7335a_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第三十条　主席团由乡镇人民代表大会从本级代表中选举产生。
主席团一般由五至十一人组成，十万人以上的乡镇，主席团成员的名额可以适当增加，但不得超过十五人。
主席团的成员应当有一定比例的一线代表，乡镇人民代表大会主席、副主席为主席团的成员。
数量上限 · 「不得超过十五人」
-/
def check_adb3eff7335a_30 := ceilingMet 15
theorem rule_adb3eff7335a_30 (actual : Nat) : check_adb3eff7335a_30 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_adb3eff7335a_30 14, check_adb3eff7335a_30 15, check_adb3eff7335a_30 16) = (true, true, false) := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第五十一条　乡镇人民代表大会代表可以向乡镇人民代表大会书面提出辞职。乡镇人民代表大会接受辞职，须经乡镇人民代表大会过半数的代表通过。接受辞职的，应当予以公告。
过半数 · 「过半数」
-/
def check_adb3eff7335a_51 := moreThanHalf
theorem rule_adb3eff7335a_51 (total yes : Nat) :
    check_adb3eff7335a_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_adb3eff7335a_51 6 3, check_adb3eff7335a_51 6 4, check_adb3eff7335a_51 5 3, check_adb3eff7335a_51 5 6, check_adb3eff7335a_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第五十二条　对于乡镇的人民代表大会代表，原选区选民三十人以上联名，可以向县级的人民代表大会常务委员会书面提出罢免要求。罢免要求应当写明罢免理由。
被提出罢免的代表，有权在选民会议上提出申辩意见，也可以书面提出申辩意见。罢免代表采用无记名的表决方式，须经原选区过半数的选民通过。
表决罢免要求，由县级的人民代表大会常务委员会派有关负责人员主持。
过半数 · 「过半数」
-/
def check_adb3eff7335a_52 := moreThanHalf
theorem rule_adb3eff7335a_52 (total yes : Nat) :
    check_adb3eff7335a_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_adb3eff7335a_52 6 3, check_adb3eff7335a_52 6 4, check_adb3eff7335a_52 5 3, check_adb3eff7335a_52 5 6, check_adb3eff7335a_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文
第十四条　代表建议、批评和意见由代表联名提出的，应当有一名领衔代表，参加联名的代表在确认所提建议、批评和意见的内容能够真实表达自己的意愿后，签名附议；由代表团提出的，应当经该代表团半数以上代表同意，并由代表团负责人签署。
比例下限 · 「半数以上」
-/
def check_3cdd77cc9c63_14 := fractionMin 1 2
theorem rule_3cdd77cc9c63_14 (total part : Nat) :
    check_3cdd77cc9c63_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_3cdd77cc9c63_14 2 0, check_3cdd77cc9c63_14 2 1, check_3cdd77cc9c63_14 2 2, check_3cdd77cc9c63_14 0 0, check_3cdd77cc9c63_14 2 3) =
    (false, true, true, false, false) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文
第三十条　代表收到承办单位办理代表建议、批评和意见答复后，可以通过代表议案建议网络平台客观公正地作出评价。
代表对办理结果不满意的，人事代表工作委员会经研究后，认为确需重新办理的，应当督促承办单位重新办理，并向代表说明情况；重新办理的期限不得超过一个月。
数量上限 · 「不得超过一个月」
-/
def check_3cdd77cc9c63_30 := ceilingMet 1
theorem rule_3cdd77cc9c63_30 (actual : Nat) : check_3cdd77cc9c63_30 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_3cdd77cc9c63_30 0, check_3cdd77cc9c63_30 1, check_3cdd77cc9c63_30 2) = (true, true, false) := by decide

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文
第十二条　代表团提出议案，应当经代表团全体会议充分讨论，由代表团全体代表的过半数通过，并由代表团团长签署。
代表十人以上联名提出议案，领衔代表应当向参加联名的代表分别提供议案文本，联名代表认真审阅同意后，再签名附议。
过半数 · 「过半数」
-/
def check_fdab52b8d9b8_12 := moreThanHalf
theorem rule_fdab52b8d9b8_12 (total yes : Nat) :
    check_fdab52b8d9b8_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fdab52b8d9b8_12 6 3, check_fdab52b8d9b8_12 6 4, check_fdab52b8d9b8_12 5 3, check_fdab52b8d9b8_12 5 6, check_fdab52b8d9b8_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文
第二十九条　常务委员会会议表决地方性法规案、任免案和其他议案或者作出决议、决定，由常务委员会以全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_091aa65d4696_29 := moreThanHalf
theorem rule_091aa65d4696_29 (total yes : Nat) :
    check_091aa65d4696_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_091aa65d4696_29 6 3, check_091aa65d4696_29 6 4, check_091aa65d4696_29 5 3, check_091aa65d4696_29 5 6, check_091aa65d4696_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_b7c33371cae0_7 := moreThanHalf
theorem rule_b7c33371cae0_7 (total yes : Nat) :
    check_b7c33371cae0_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b7c33371cae0_7 6 3, check_b7c33371cae0_7 6 4, check_b7c33371cae0_7 5 3, check_b7c33371cae0_7 5 6, check_b7c33371cae0_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文
第二十三条　违反本条例规定，不同步修建防空地下室的，由县级以上人民政府人民防空行政主管部门给予警告，并责令限期修建，可以并处10万元以下的罚款；无法修建的，应当足额缴纳易地建设费。
罚款上限 · 「10万元以下的罚款」
-/
def check_ca579b765dad_23 := ceilingMet 10000000
theorem rule_ca579b765dad_23 (actual : Nat) : check_ca579b765dad_23 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_ca579b765dad_23 9999999, check_ca579b765dad_23 10000000, check_ca579b765dad_23 10000001) = (true, true, false) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第七条　协商双方代表人数应当对等，每方至少三人，并各确定一名首席代表。
首席代表应当从本企业或者本区域、本行业内产生。
数量下限 · 「至少三人」
-/
def check_fa111cf5f5b2_7 := floorMet 3
theorem rule_fa111cf5f5b2_7 (actual : Nat) : check_fa111cf5f5b2_7 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_fa111cf5f5b2_7 2, check_fa111cf5f5b2_7 3, check_fa111cf5f5b2_7 4) = (false, true, true) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第八条　职工方协商代表由企业工会推荐，并经职工（代表）大会或者全体职工讨论通过；企业尚未建立工会的，由上级工会指导企业职工推举，并经企业过半数职工同意通过。
区域或者行业集体协商的职工方协商代表，由区域工会或者行业工会选派；尚未建立区域、行业工会的，由上级工会指导区域、行业内的企业职工推举。
企业或者区域、行业的职工方协商代表产生后应当公示。
职工方首席代表一般由企业或者区域、行业工会的主席（负责人）担任；尚未建立工会的，职工方首席代表从职工方协商代表中推举产生。
过半数 · 「过半数」
-/
def check_fa111cf5f5b2_8 := moreThanHalf
theorem rule_fa111cf5f5b2_8 (total yes : Nat) :
    check_fa111cf5f5b2_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa111cf5f5b2_8 6 3, check_fa111cf5f5b2_8 6 4, check_fa111cf5f5b2_8 5 3, check_fa111cf5f5b2_8 5 6, check_fa111cf5f5b2_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第二十五条　工资集体合同草案应当提交职工（代表）大会或者全体职工讨论通过。
召开职工（代表）大会应当有三分之二以上职工（代表）出席。通过工资集体合同草案须经全体职工（代表）过半数同意。
讨论通过的工资集体合同由双方首席代表签字确认。
过半数 · 「过半数」
-/
def check_fa111cf5f5b2_25 := moreThanHalf
theorem rule_fa111cf5f5b2_25 (total yes : Nat) :
    check_fa111cf5f5b2_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fa111cf5f5b2_25 6 3, check_fa111cf5f5b2_25 6 4, check_fa111cf5f5b2_25 5 3, check_fa111cf5f5b2_25 5 6, check_fa111cf5f5b2_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文
第十一条　职工代表应当由职工民主选举产生，可以连选连任。
职工代表的选举，以班组（科、室）、工段或者分厂（车间）为选区进行，应当有本选区全体职工2/3以上参加。候选人获得应到会人员的过半数同意始得当选。
职工代表的选举，可以通过竞选的方式进行。竞选方案由企业工会提出，并与企业协商确定。
过半数 · 「过半数」
-/
def check_eae9ad3893a9_11 := moreThanHalf
theorem rule_eae9ad3893a9_11 (total yes : Nat) :
    check_eae9ad3893a9_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eae9ad3893a9_11 6 3, check_eae9ad3893a9_11 6 4, check_eae9ad3893a9_11 5 3, check_eae9ad3893a9_11 5 6, check_eae9ad3893a9_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文
第二十二条　由职工（代表）大会选举、表决的事项，获得应到会职工代表的过半数同意方可通过。选举或者对重要事项的表决，应当采用无记名投票的方式。
过半数 · 「过半数」
-/
def check_eae9ad3893a9_22 := moreThanHalf
theorem rule_eae9ad3893a9_22 (total yes : Nat) :
    check_eae9ad3893a9_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eae9ad3893a9_22 6 3, check_eae9ad3893a9_22 6 4, check_eae9ad3893a9_22 5 3, check_eae9ad3893a9_22 5 6, check_eae9ad3893a9_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文
第十一条　建立工会的企业，职工一方协商代表由工会确定，并经职工代表大会或代表团、组长联席会议确认，首席代表由工会主席担任或由工会主席委托职工协商代表担任。委托他人的，应签署委托书。
未建立工会的企业，职工一方协商代表由职工或上一级工会组织、指导职工推举产生，并须得到企业半数以上职工的同意。
企业有女职工的，职工协商代表中应有女代表。
企业一方协商代表由企业从经营管理人员中确定，其首席代表由企业法定代表人担任或委托其他管理人员担任。委托他人的，应签署委托书。
比例下限 · 「半数以上」
-/
def check_ba35a0ef2261_11 := fractionMin 1 2
theorem rule_ba35a0ef2261_11 (total part : Nat) :
    check_ba35a0ef2261_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_ba35a0ef2261_11 2 0, check_ba35a0ef2261_11 2 1, check_ba35a0ef2261_11 2 2, check_ba35a0ef2261_11 0 0, check_ba35a0ef2261_11 2 3) =
    (false, true, true, false, false) := by decide

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文
第十五条　经集体协商达成一致意见的集体合同草案应提交职工代表大会或全体职工讨论，并获得半数以上同意方为通过。未获通过的草案，由双方重新协商修改后，再次提交职工代表大会或全体职工讨论表决。
职工代表大会或全体职工讨论通过的集体合同，应由集体协商双方的首席代表签字。
比例下限 · 「半数以上」
-/
def check_ba35a0ef2261_15 := fractionMin 1 2
theorem rule_ba35a0ef2261_15 (total part : Nat) :
    check_ba35a0ef2261_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_ba35a0ef2261_15 2 0, check_ba35a0ef2261_15 2 1, check_ba35a0ef2261_15 2 2, check_ba35a0ef2261_15 0 0, check_ba35a0ef2261_15 2 3) =
    (false, true, true, false, false) := by decide

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文
第二十五条　集体合同期满前，双方应提前3个月经协商重新签订集体合同。
提前量 · 「提前3个月」
-/
def check_ba35a0ef2261_25 := leadDifference 3
theorem rule_ba35a0ef2261_25 (actual : Nat) : check_ba35a0ef2261_25 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_ba35a0ef2261_25 2, check_ba35a0ef2261_25 3, check_ba35a0ef2261_25 4) = (-1, 0, 1) := by decide

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文
第四十八条　公共体育场地设施应当向社会免费或者低收费开放。
公共体育场地设施全年免费或者低收费开放天数不得少于三百三十天，每周免费或者低收费开放时间不得少于三十五小时。公休日、国家法定节假日和学校寒暑假期间，每天免费或者低收费开放时间不得少于八小时。
鼓励国家机关、学校、企业事业单位对自有体育场地设施进行社会通道改造，向公众开放。学校在假期向公众开放体育场地设施的，所在地人民政府应当予以支持和保障。
数量下限 · 「不得少于三百三十天」
-/
def check_87760d182a8a_48 := floorMet 330
theorem rule_87760d182a8a_48 (actual : Nat) : check_87760d182a8a_48 actual = true ↔ 330 - actual = 0 :=
  floor_gap 330 actual
example : (check_87760d182a8a_48 329, check_87760d182a8a_48 330, check_87760d182a8a_48 331) = (false, true, true) := by decide

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文
第三十二条　科技成果完成单位未规定、也未与研发团队、科技人员约定奖励和报酬的方式和数额的，按照下列标准对完成和转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之七十的比例；
（二）以科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之七十的比例；
（三）将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。
在研究开发和科技成果转化中做出主要贡献的人员，获得奖励的份额不低于奖励总额的百分之七十。
利用财政资金设立的研究开发机构、高等院校规定或者与研发团队、科技人员约定奖励、报酬的方式、数额应当符合前两款规定的标准。
比例下限 · 「不低于百分之十」
-/
def check_fdba6997c789_32 := fractionMin 10 100
theorem rule_fdba6997c789_32 (total part : Nat) :
    check_fdba6997c789_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_fdba6997c789_32 100 9, check_fdba6997c789_32 100 10, check_fdba6997c789_32 100 11, check_fdba6997c789_32 0 0, check_fdba6997c789_32 100 101) =
    (false, true, true, false, false) := by decide

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文
第三十四条　在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由有关部门依照管理职责责令改正，取消该奖励和荣誉称号，没收违法所得，并处以违法所得一倍以上五倍以下的罚款；给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_fdba6997c789_34 := scaledBand 1 5
theorem rule_fdba6997c789_34 (base paid : Nat) :
    check_fdba6997c789_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_fdba6997c789_34 101 100, check_fdba6997c789_34 101 101, check_fdba6997c789_34 101 505, check_fdba6997c789_34 101 506, check_fdba6997c789_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文
第三十五条　以唆使窃取、利诱胁迫等手段侵占他人的科技成果，侵犯他人合法权益的，依法承担民事赔偿责任；有违法所得的，可以处以违法所得一倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_fdba6997c789_35 := scaledBand 1 5
theorem rule_fdba6997c789_35 (base paid : Nat) :
    check_fdba6997c789_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_fdba6997c789_35 101 100, check_fdba6997c789_35 101 101, check_fdba6997c789_35 101 505, check_fdba6997c789_35 101 506, check_fdba6997c789_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文
第十五条　县级医疗集团应当依托县级医院或者有条件的乡镇中心卫生院，开展乡村医生岗位培训。
乡村医生每年接受免费培训不少于两次，累计培训时间不少于两周。
数量下限 · 「不少于两次」
-/
def check_1f56b77b9fd0_15 := floorMet 2
theorem rule_1f56b77b9fd0_15 (actual : Nat) : check_1f56b77b9fd0_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1f56b77b9fd0_15 1, check_1f56b77b9fd0_15 2, check_1f56b77b9fd0_15 3) = (false, true, true) := by decide

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文
第十四条　信息化工程竣工后，应当按照国家和省有关规定进行验收。
信息化工程的施工单位应当对信息化工程质量承担保修责任。保修期自工程竣工验收合格之日起不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_5116096802ad_14 := floorMet 2
theorem rule_5116096802ad_14 (actual : Nat) : check_5116096802ad_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5116096802ad_14 1, check_5116096802ad_14 2, check_5116096802ad_14 3) = (false, true, true) := by decide

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文
第四十八条　违反本条例规定，新建建筑物内的电信网、广播电视网、互联网等信息管线、配线设施以及建设项目用地范围内信息管道，未纳入建设项目的设计文件，并与建设项目同时施工的，由有关主管部门责令改正，并处以该项建设所需费用一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_5116096802ad_48 := scaledBand 1 3
theorem rule_5116096802ad_48 (base paid : Nat) :
    check_5116096802ad_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5116096802ad_48 101 100, check_5116096802ad_48 101 101, check_5116096802ad_48 101 303, check_5116096802ad_48 101 304, check_5116096802ad_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文
第三十条　公共图书馆应当按照下列要求对开放时间作出安排：
（一）省级公共图书馆每周开放时间不少于六十六小时；
（二）市级公共图书馆每周开放时间不少于六十小时；
（三）县级公共图书馆每周开放时间不少于五十六小时；
（四）乡镇人民政府、街道办事处公共图书馆（室）每周开放时间不少于三十五小时。
公共图书馆在公休日应当开放，在国家法定节假日应当有开放时间，并可以根据实际情况安排开放时段、开放空间和服务范围。
鼓励公共图书馆根据公众需求和自身条件，提供错时、延时服务。
数量下限 · 「不少于六十六小时」
-/
def check_64d1420e8d2b_30 := floorMet 66
theorem rule_64d1420e8d2b_30 (actual : Nat) : check_64d1420e8d2b_30 actual = true ↔ 66 - actual = 0 :=
  floor_gap 66 actual
example : (check_64d1420e8d2b_30 65, check_64d1420e8d2b_30 66, check_64d1420e8d2b_30 67) = (false, true, true) := by decide

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文
第十五条　公共文化设施应当根据其功能、特点，按照国家有关规定，实行免费或者优惠开放。
公共文化设施在满足基本公共文化服务需要的前提下，可以开展与公共文化服务相关联的收费服务。公共文化设施开放收取费用的，每月向中小学生免费开放应当不少于四天。
公共文化设施开放或者提供服务等收取费用的，应当坚持公益属性，由县级以上人民政府发展改革、财政、文化和旅游等部门按照各自职责批准。收取的费用依法纳入监管，用于公共文化设施的维护、管理和事业发展，不得挪作他用。
数量下限 · 「不少于四天」
-/
def check_e37694a748cb_15 := floorMet 4
theorem rule_e37694a748cb_15 (actual : Nat) : check_e37694a748cb_15 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_e37694a748cb_15 3, check_e37694a748cb_15 4, check_e37694a748cb_15 5) = (false, true, true) := by decide

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文
第三十五条　违反本条例规定，公共文化设施管理单位有下列行为之一的，由其主管部门或者价格主管部门责令限期改正，没收违法所得；违法所得五千元以上的，并处违法所得两倍以上五倍以下的罚款；没有违法所得或者违法所得五千元以下的，可以处一万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）开展与公共文化设施功能、用途不符的服务活动的；
（二）对应当免费开放的公共文化设施收费或者变相收费的；
（三）收取费用未用于公共文化设施的维护、管理和事业发展，挪作他用的。
倍数罚款 · 「两倍以上五倍以下的罚款」
-/
def check_e37694a748cb_35 := scaledBand 2 5
theorem rule_e37694a748cb_35 (base paid : Nat) :
    check_e37694a748cb_35 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_e37694a748cb_35 101 201, check_e37694a748cb_35 101 202, check_e37694a748cb_35 101 505, check_e37694a748cb_35 101 506, check_e37694a748cb_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文
第十八条　农产品生产企业、农民专业合作社、农业社会化服务组织应当建立农产品生产记录。
农产品生产记录应当包括下列内容：
（一）使用农业投入品的名称、来源、对象、用法、用量和使用、停用的日期；
（二）动物疫病、农作物病虫草害的发生和防治情况；
（三）收获、屠宰或者捕捞的日期。
农产品生产记录保存期限不得少于二年。禁止伪造、变造农产品生产记录。
鼓励其他农产品生产者建立农产品生产记录。
数量下限 · 「不得少于二年」
-/
def check_9d0126ff3feb_18 := floorMet 2
theorem rule_9d0126ff3feb_18 (actual : Nat) : check_9d0126ff3feb_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9d0126ff3feb_18 1, check_9d0126ff3feb_18 2, check_9d0126ff3feb_18 3) = (false, true, true) := by decide

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文
第十一条　用人单位应当依法与招用的农民工签订书面劳动合同，如实告知并在劳动合同中明确劳动合同期限、工作内容、劳动保护和劳动条件、工作地点、职业危害、安全生产状况、职业技能培训、劳动报酬、社会保险、合同终止条件、违反合同的责任等内容。
劳动合同约定试用期的，劳动合同期限三个月以上不满一年的，试用期不得超过一个月；劳动合同期限一年以上不满三年的，试用期不得超过二个月；三年以上固定期限和无固定期限的劳动合同，试用期不得超过六个月。
用人单位与招用的农民工未以书面形式签订劳动合同的，劳动关系自用人单位用工之日起确立；用人单位自用工之日起满一年不与劳动者订立书面劳动合同的，视为用人单位与劳动者已订立无固定期限劳动合同。
数量上限 · 「不得超过一个月」
-/
def check_18d161dd8ce5_11 := ceilingMet 1
theorem rule_18d161dd8ce5_11 (actual : Nat) : check_18d161dd8ce5_11 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_18d161dd8ce5_11 0, check_18d161dd8ce5_11 1, check_18d161dd8ce5_11 2) = (true, true, false) := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第十四条　动物和动物产品检疫实行申报制度。县（市、区）人民政府农业农村主管部门应当向社会公布检疫申报途径和联系方式。
动物饲养场（户）出售或者运输动物的，应当按照规定时限向所在地承担动物检疫职责的机构申报检疫；收购贩运单位或者个人代为申报的，应当出具委托书，提供申报材料。
屠宰企业屠宰动物的，应当提前六小时向所在地承担动物检疫职责的机构申报检疫；急宰动物的，可以随时申报。
提前量 · 「提前六小时」
-/
def check_3a8f10ad27ae_14 := leadDifference 6
theorem rule_3a8f10ad27ae_14 (actual : Nat) : check_3a8f10ad27ae_14 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_3a8f10ad27ae_14 5, check_3a8f10ad27ae_14 6, check_3a8f10ad27ae_14 7) = (-1, 0, 1) := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第十七条　承担动物检疫职责的机构接到检疫申报后，符合条件的，应当及时受理，指派官方兽医实施检疫；不符合条件的，不予受理并说明理由。
县（市、区）人民政府应当对屠宰企业派驻官方兽医，实施全流程同步检疫。对年屠宰量不满两万头、两万头以上不满十五万头、十五万头以上的生猪屠宰企业，派驻官方兽医分别不少于二人、五人、十人。其他畜禽屠宰企业，派驻官方兽医数量由省人民政府农业农村主管部门规定。
屠宰企业应当配备专业人员开展肉品品质检验，并协助官方兽医实施同步检疫。
数量下限 · 「不少于二人」
-/
def check_3a8f10ad27ae_17 := floorMet 2
theorem rule_3a8f10ad27ae_17 (actual : Nat) : check_3a8f10ad27ae_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3a8f10ad27ae_17 1, check_3a8f10ad27ae_17 2, check_3a8f10ad27ae_17 3) = (false, true, true) := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第十九条　进入屠宰企业的动物应当附有动物检疫证明，并佩戴有国务院农业农村主管部门规定的畜禽标识。
屠宰企业对进入屠宰场的动物，应当查验动物检疫证明和畜禽标识。官方兽医应当填写屠宰检疫记录，回收动物检疫证明，动物检疫证明保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_3a8f10ad27ae_19 := floorMet 1
theorem rule_3a8f10ad27ae_19 (actual : Nat) : check_3a8f10ad27ae_19 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3a8f10ad27ae_19 0, check_3a8f10ad27ae_19 1, check_3a8f10ad27ae_19 2) = (false, true, true) := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第二十二条　从事动物运输的单位、个人以及车辆，应当向所在地县（市、区）人民政府农业农村主管部门备案。
从事动物运输的单位、个人应当建立健全动物运输台账，详细记录动物检疫证明编号、动物名称、动物数量、运输时间、启运地点、到达地点、运输路线、车辆清洗、消毒以及运输活动中死亡、染疫或者疑似染疫动物的处置等情况。相关信息记录保存期限不得少于半年。
运输车辆应当按照国家规定配备车辆定位跟踪系统，相关信息记录在信息管理平台的保存期限不得少于二个月。
货主或者承运人应当按照动物检疫证明填写的目的地运输，中途不得转运、销售、更换动物。
数量下限 · 「不得少于二个月」
-/
def check_3a8f10ad27ae_22 := floorMet 2
theorem rule_3a8f10ad27ae_22 (actual : Nat) : check_3a8f10ad27ae_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3a8f10ad27ae_22 1, check_3a8f10ad27ae_22 2, check_3a8f10ad27ae_22 3) = (false, true, true) := by decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文
第十四条　招用劳动者从事井下工作的，用人单位应当根据井下工作的要求，与劳动者协商确定劳动合同期限，劳动合同的期限一般不少于3年。
数量下限 · 「不少于3年」
-/
def check_7eb5d47f2ead_14 := floorMet 3
theorem rule_7eb5d47f2ead_14 (actual : Nat) : check_7eb5d47f2ead_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_7eb5d47f2ead_14 2, check_7eb5d47f2ead_14 3, check_7eb5d47f2ead_14 4) = (false, true, true) := by decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文
第二十条　用人单位对新上岗的劳动者，应当按照国家有关规定组织其参加安全生产、职业技能、劳动法律法规等培训;对从事井下工作的劳动者，培训时间不得少于120小时。
从事特种作业的，应当取得特种作业操作资格后方可上岗。
数量下限 · 「不得少于120小时」
-/
def check_7eb5d47f2ead_20 := floorMet 120
theorem rule_7eb5d47f2ead_20 (actual : Nat) : check_7eb5d47f2ead_20 actual = true ↔ 120 - actual = 0 :=
  floor_gap 120 actual
example : (check_7eb5d47f2ead_20 119, check_7eb5d47f2ead_20 120, check_7eb5d47f2ead_20 121) = (false, true, true) := by decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文
第二十八条　解除或者终止劳动合同，符合法律、行政法规规定情形的，用人单位应当向劳动者支付经济补偿。
劳动者有下列情形之一，与用人单位解除或者终止劳动合同的，用人单位可以不支付经济补偿金:
（一）在试用期间被证明不符合录用条件的;
（二）严重违反用人单位劳动规章制度的;
（三）严重失职，营私舞弊，给用人单位造成重大损害的;
（四）被依法追究刑事责任的;
（五）同时与其他用人单位建立劳动关系，对完成本单位的工作任务造成严重影响，或者经用人单位提出，拒不改正的;
（六）以欺诈、胁迫等手段，使用人单位在违背真实意思的情况下订立或者变更劳动合同致使劳动合同无效的;
（七）自用工之日起1个月内经用人单位书面通知后，仍然不与用人单位订立劳动合同而终止劳动关系的;
（八）提出与用人单位协商一致解除劳动合同的;
（九）提前30日以书面形式通知用人单位解除劳动合同，或者在试用期内提前3日通知用人单位解除劳动合同的;
（十）固定期限劳动合同期满终止，用人单位维持或者提高劳动合同约定条件续订劳动合同，劳动者不同意续订的;
（十一）法律、行政法规规定的其他情形。
提前量 · 「提前3日」
-/
def check_7eb5d47f2ead_28 := leadDifference 3
theorem rule_7eb5d47f2ead_28 (actual : Nat) : check_7eb5d47f2ead_28 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_7eb5d47f2ead_28 2, check_7eb5d47f2ead_28 3, check_7eb5d47f2ead_28 4) = (-1, 0, 1) := by decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文
第三十八条　用人单位招用已享受基本养老保险待遇人员或者达到法定退休年龄人员的，以及年满16周岁的在校学生勤工助学的，当事人双方应当订立书面协议，就劳动报酬、劳动保护、劳动条件等事项进行约定，明确双方的权利和义务。
年满周岁 · 「年满16周岁」
-/
def check_7eb5d47f2ead_38 := floorMet 16
theorem rule_7eb5d47f2ead_38 (actual : Nat) : check_7eb5d47f2ead_38 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_7eb5d47f2ead_38 15, check_7eb5d47f2ead_38 16, check_7eb5d47f2ead_38 17) = (false, true, true) := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文
第十二条　设区的市和县级的人民代表大会代表的具体名额，由省人民代表大会常务委员会依照选举法的规定确定。乡级的人民代表大会代表的具体名额，由县级的人民代表大会常务委员会依照选举法的规定确定并在十日内报设区的市人民代表大会常务委员会备案，设区的市人民代表大会常务委员会在十日内报省人民代表大会常务委员会备案。
设区的市、县、不设区的市、市辖区、乡、镇人民代表大会代表的名额，按照下列规定确定后，在本届人民代表大会任期内不再变动：
（一）设区的市人民代表大会代表名额基数为二百四十名，每二万五千人可以增加一名代表；
（二）县、不设区的市、市辖区人民代表大会代表名额基数为一百四十名，每五千人可以增加一名代表；
（三）乡、镇人民代表大会代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
数量上限 · 「不得超过一百六十名」
-/
def check_4d4f4eb0ccae_12 := ceilingMet 160
theorem rule_4d4f4eb0ccae_12 (actual : Nat) : check_4d4f4eb0ccae_12 actual = true ↔ actual - 160 = 0 :=
  ceiling_excess 160 actual
example : (check_4d4f4eb0ccae_12 159, check_4d4f4eb0ccae_12 160, check_4d4f4eb0ccae_12 161) = (true, true, false) := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文
第二十八条　每一选民只能在一个选区登记。在农村或者城镇居住的选民，应当在户口所在地选区登记；机关、团体、学校、企业事业等单位的正式职工或者年满十八周岁的学生，在单位所在选区登记；非正式职工，在取得户口所在地的证明后，可在现工作单位所在选区登记。
离休退休干部、职工在户口所在地选区登记。本人要求在原工作单位所在选区登记的，在取得户口所在地选区的证明后，也可在原工作单位所在选区登记。
户口不在现居住地的选民，在取得户口所在地的证明后，也可在现居住地选区登记。
旅居国外的中华人民共和国公民，在县级以下人民代表大会代表选举期间在国内的，可以参加原籍地、现工作所在地或者出国前居住地的选举。
年满周岁 · 「年满十八周岁」
-/
def check_4d4f4eb0ccae_28 := floorMet 18
theorem rule_4d4f4eb0ccae_28 (actual : Nat) : check_4d4f4eb0ccae_28 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_4d4f4eb0ccae_28 17, check_4d4f4eb0ccae_28 18, check_4d4f4eb0ccae_28 19) = (false, true, true) := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文
第三十七条　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。各该级人民代表大会主席团将各政党、各人民团体和代表十人以上联名提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。如果所提代表候选人的人数符合本细则第三十五条规定的差额比例，直接进行投票选举。如果所提代表候选人的人数超过本细则第三十五条规定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法，根据本细则确定的具体差额比例，确定正式代表候选人名单，进行投票选举。代表候选人不限于各该级人民代表大会的代表。
数量下限 · 「不得少于两天」
-/
def check_4d4f4eb0ccae_37 := floorMet 2
theorem rule_4d4f4eb0ccae_37 (actual : Nat) : check_4d4f4eb0ccae_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4d4f4eb0ccae_37 1, check_4d4f4eb0ccae_37 2, check_4d4f4eb0ccae_37 3) = (false, true, true) := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文
第四十三条　直接选举的监票人、计票人，由选区选举工作组提名，征得多数选民同意后确定。
县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，总监票人、总计票人由主席团从代表中提名，监票人、计票人由各代表团从代表中推选，大会全体代表的过半数通过。因工作需要，计票人也可由人民代表大会主席团从工作人员中决定。
代表候选人的近亲属不得担任监票人、计票人。
过半数 · 「过半数」
-/
def check_4d4f4eb0ccae_43 := moreThanHalf
theorem rule_4d4f4eb0ccae_43 (total yes : Nat) :
    check_4d4f4eb0ccae_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4d4f4eb0ccae_43 6 3, check_4d4f4eb0ccae_43 6 4, check_4d4f4eb0ccae_43 5 3, check_4d4f4eb0ccae_43 5 6, check_4d4f4eb0ccae_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文
第四十六条　选民或者代表如果是文盲或者因残疾不能填写选票的，可以委托他信任的人代写，代写人不得违背委托人的意志。
选民在选举期间外出不能回原选区参加选举的，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
选民因病残不能到投票站或选举大会投票的，选区选举工作组可派监票人、计票人和选举工作人员，带流动票箱登门接受投票。流动票箱的投票，必须在本选区计票前完成。
少数边远山区，在选举日完成投票确有困难的，经选举委员会批准，可适当延长投票时间。
数量上限 · 「不得超过三人」
-/
def check_4d4f4eb0ccae_46 := ceilingMet 3
theorem rule_4d4f4eb0ccae_46 (actual : Nat) : check_4d4f4eb0ccae_46 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_4d4f4eb0ccae_46 2, check_4d4f4eb0ccae_46 3, check_4d4f4eb0ccae_46 4) = (true, true, false) := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第十条　房屋征收范围公布后，被征收人不得在房屋征收范围内实施新建、改建、扩建房屋和改变房屋、土地用途以及房屋转让、出租、抵押等不当增加补偿费用的行为；对违反规定实施的部分，不予补偿。
房屋征收部门应当将前款规定的事项在房屋征收范围内予以公告，并书面通知有关部门暂停办理相关手续。暂停办理的书面通知应当载明暂停原因和期限，暂停期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_26b4a3b2de48_10 := ceilingMet 1
theorem rule_26b4a3b2de48_10 (actual : Nat) : check_26b4a3b2de48_10 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_26b4a3b2de48_10 0, check_26b4a3b2de48_10 1, check_26b4a3b2de48_10 2) = (true, true, false) := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第十四条　房屋征收部门负责拟定征收补偿方案。
征收补偿方案包括：房屋征收范围、实施时间、补偿方式、补偿标准、补助和奖励、用于产权调换房屋的地点、户型和面积、选购办法、搬迁过渡方式和过渡期限等事项。
设区的市、县（市、区）人民政府应当组织有关部门和专家对征收补偿方案进行论证，在房屋征收范围内予以公布，征求公众意见，并及时公布征求意见情况和根据意见修改后的征收补偿方案，征求意见期限不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_26b4a3b2de48_14 := floorMet 30
theorem rule_26b4a3b2de48_14 (actual : Nat) : check_26b4a3b2de48_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_26b4a3b2de48_14 29, check_26b4a3b2de48_14 30, check_26b4a3b2de48_14 31) = (false, true, true) := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第二十一条　被征收人选择产权调换期房安置的，低层和多层房屋的过渡期限不得超过二十四个月，中高层和高层房屋的过渡期限不得超过三十六个月。过渡期限应当自被征收人订立补偿协议并交房之日起计算。
数量上限 · 「不得超过二十四个月」
-/
def check_26b4a3b2de48_21 := ceilingMet 24
theorem rule_26b4a3b2de48_21 (actual : Nat) : check_26b4a3b2de48_21 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_26b4a3b2de48_21 23, check_26b4a3b2de48_21 24, check_26b4a3b2de48_21 25) = (true, true, false) := by decide

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文
第十七条　项目法人根据项目设计和投资计划，组织编制土地整治项目实施方案，实施方案应当包括下列内容：
（一）土地整治的概况、目标和任务；
（二）项目区土地利用现状及权属；
（三）拟采用的土地整治标准和措施；
（四）土地整治实施计划、资金与进度安排。
土地整治项目实施方案在项目所在地进行公告，公告时间不得少于十日。
数量下限 · 「不得少于十日」
-/
def check_eda67111f45a_17 := floorMet 10
theorem rule_eda67111f45a_17 (actual : Nat) : check_eda67111f45a_17 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_eda67111f45a_17 9, check_eda67111f45a_17 10, check_eda67111f45a_17 11) = (false, true, true) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第三十三条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出表决稿。表决稿由主席团提请全体会议表决。表决采用无记名方式，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_5801dd930fe3_33 := moreThanHalf
theorem rule_5801dd930fe3_33 (total yes : Nat) :
    check_5801dd930fe3_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5801dd930fe3_33 6 3, check_5801dd930fe3_33 6 4, check_5801dd930fe3_33 5 3, check_5801dd930fe3_33 5 6, check_5801dd930fe3_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第五十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在山西人大网等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_5801dd930fe3_52 := floorMet 30
theorem rule_5801dd930fe3_52 (actual : Nat) : check_5801dd930fe3_52 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5801dd930fe3_52 29, check_5801dd930fe3_52 30, check_5801dd930fe3_52 31) = (false, true, true) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第六十条　常务委员会全体会议对法规草案进行表决时，有修正案的，先表决修正案。修正案应当在表决前宣读。
经主任会议决定，常务委员会全体会议可以对法规草案中有重大争议的条款先行表决。
表决以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5801dd930fe3_60 := moreThanHalf
theorem rule_5801dd930fe3_60 (total yes : Nat) :
    check_5801dd930fe3_60 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5801dd930fe3_60 6 3, check_5801dd930fe3_60 6 4, check_5801dd930fe3_60 5 3, check_5801dd930fe3_60 5 6, check_5801dd930fe3_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第七十二条　报请批准的法规，经省人民代表大会常务委员会会议审议后，拟决定予以批准的，由主任会议提请全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5801dd930fe3_72 := moreThanHalf
theorem rule_5801dd930fe3_72 (total yes : Nat) :
    check_5801dd930fe3_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5801dd930fe3_72 6 3, check_5801dd930fe3_72 6 4, check_5801dd930fe3_72 5 3, check_5801dd930fe3_72 5 6, check_5801dd930fe3_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第八十条　法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出表决稿。
表决稿以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5801dd930fe3_80 := moreThanHalf
theorem rule_5801dd930fe3_80 (total yes : Nat) :
    check_5801dd930fe3_80 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5801dd930fe3_80 6 3, check_5801dd930fe3_80 6 4, check_5801dd930fe3_80 5 3, check_5801dd930fe3_80 5 6, check_5801dd930fe3_80 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文
第二十三条　违反本条例规定，以欺诈、伪造证明材料或者其他手段，骗取城乡居民养老保险待遇的，由社会保险行政部门责令退回骗取的保险金，处骗取金额二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_215eb8c8f34a_23 := scaledBand 2 5
theorem rule_215eb8c8f34a_23 (base paid : Nat) :
    check_215eb8c8f34a_23 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_215eb8c8f34a_23 101 201, check_215eb8c8f34a_23 101 202, check_215eb8c8f34a_23 101 505, check_215eb8c8f34a_23 101 506, check_215eb8c8f34a_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文
第十九条　用水单位和个人应当按照国家有关规定和当事人的约定及时支付水费。用水单位和个人逾期不支付水费的，应当按照约定支付违约金。经催告用水单位和个人在六十日内仍不支付水费和违约金的，供水单位可以按照国家规定的程序中止供水。
依据前款规定采取中止供水措施的，供水单位应当提前十日通知用水单位和个人。
提前量 · 「提前十日」
-/
def check_30a492a1f802_19 := leadDifference 10
theorem rule_30a492a1f802_19 (actual : Nat) : check_30a492a1f802_19 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_30a492a1f802_19 9, check_30a492a1f802_19 10, check_30a492a1f802_19 11) = (-1, 0, 1) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文
第四十九条　违反本条例第四十一条规定，擅自从事房地产中介服务活动的，由省人民政府规定的部门责令其停止违法行为，没收违法所得，并处违法所得2倍以上5倍以下的罚款;情节严重的，吊销资格证书。
倍数罚款 · 「2倍以上5倍以下的罚款」
-/
def check_f9c337ff9d6b_49 := scaledBand 2 5
theorem rule_f9c337ff9d6b_49 (base paid : Nat) :
    check_f9c337ff9d6b_49 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_f9c337ff9d6b_49 101 201, check_f9c337ff9d6b_49 101 202, check_f9c337ff9d6b_49 101 505, check_f9c337ff9d6b_49 101 506, check_f9c337ff9d6b_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文
第五十七条　违反本条例规定，销售不符合民用散煤质量标准的煤炭，或者在禁煤区内销售煤炭及其制品的，由县级以上人民政府市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_224eedd27f0b_57 := scaledBand 1 3
theorem rule_224eedd27f0b_57 (base paid : Nat) :
    check_224eedd27f0b_57 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_224eedd27f0b_57 101 100, check_224eedd27f0b_57 101 101, check_224eedd27f0b_57 101 303, check_224eedd27f0b_57 101 304, check_224eedd27f0b_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文
第十六条　用人单位应当给予哺乳未满一周岁婴儿的女职工下列保护：
（一）在每日劳动时间内安排一小时哺乳时间，生育多胞胎的，每多哺乳一个婴儿每日增加一小时哺乳时间，哺乳时间不包括往返路途时间；
（二）不得延长劳动时间或者安排夜班劳动；
（三）不得安排哺乳期禁忌从事的劳动。
未满周岁 · 「未满一周岁」
-/
def check_3dd6d638f74d_16 := younger 1
theorem rule_3dd6d638f74d_16 (actual : Nat) : check_3dd6d638f74d_16 actual = true ↔ 0 < 1 - actual :=
  younger_gap 1 actual
example : (check_3dd6d638f74d_16 0, check_3dd6d638f74d_16 1, check_3dd6d638f74d_16 2) = (true, false, false) := by decide

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文
第十七条　婴儿满一周岁，经用人单位指定的医疗机构确诊为体弱儿的，可以适当延长该女职工的哺乳期，但最长不超过六个月。
数量上限 · 「不超过六个月」
-/
def check_3dd6d638f74d_17 := ceilingMet 6
theorem rule_3dd6d638f74d_17 (actual : Nat) : check_3dd6d638f74d_17 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_3dd6d638f74d_17 5, check_3dd6d638f74d_17 6, check_3dd6d638f74d_17 7) = (true, true, false) := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第十四条　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位从业人员超过一百人的，应当设置安全生产管理机构，配备不少于从业人员百分之一的专职安全生产管理人员，但最低不少于两名专职安全生产管理人员；从业人员在一百人以下的，应当至少配备一名专职安全生产管理人员。
前款规定以外的其他生产经营单位，从业人员超过一百人的，应当设置安全生产管理机构或者配备专职安全生产管理人员；从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位从业人员超过一百人的，以及其他生产经营单位从业人员超过三百人的，应当设置安全总监，协助主要负责人专项分管本单位安全生产管理工作。
鼓励前款规定以外的其他生产经营单位设置安全总监。
数量下限 · 「不少于两名」
-/
def check_d5ea0dcba52e_14 := floorMet 2
theorem rule_d5ea0dcba52e_14 (actual : Nat) : check_d5ea0dcba52e_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d5ea0dcba52e_14 1, check_d5ea0dcba52e_14 2, check_d5ea0dcba52e_14 3) = (false, true, true) := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第五十条　生产经营单位不得安排未经安全生产培训合格的从业人员上岗作业；从业人员离岗一年以上或者换岗的，上岗前应当重新组织安全生产教育和培训；对劳务派遣人员、临时务工人员和学校实习学生应当组织安全生产教育和培训。
生产经营单位应当建立从业人员安全生产教育和培训档案，如实记录安全生产教育和培训的时间、内容、参加人员以及考核结果等情况，记录保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_d5ea0dcba52e_50 := floorMet 3
theorem rule_d5ea0dcba52e_50 (actual : Nat) : check_d5ea0dcba52e_50 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_d5ea0dcba52e_50 2, check_d5ea0dcba52e_50 3, check_d5ea0dcba52e_50 4) = (false, true, true) := by decide

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文
第十条　批准筹备设立宗教活动场所的，设区的市级以上宗教事务部门应当根据申请的建设规模，确定筹备设立期。
宗教活动场所筹备设立事项，应当在筹备设立期内完成；筹备设立期内未完成的，报经原批准部门同意，可以适当延长，延长期限不得超过两年。
在筹备设立期或者延长期限内未完成筹备设立事项的，筹备设立活动自行终止，并由提出申请的宗教团体做好善后事宜。
数量上限 · 「不得超过两年」
-/
def check_3db002981768_10 := ceilingMet 2
theorem rule_3db002981768_10 (actual : Nat) : check_3db002981768_10 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_3db002981768_10 1, check_3db002981768_10 2, check_3db002981768_10 3) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文
第十三条　适龄儿童、少年依法享有平等接受义务教育的权利，并履行接受义务教育的义务。
适龄儿童、少年接受义务教育免试入学。凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
学校不得采取或者变相采取考试、考核、测试等形式选拔学生，不得将各种竞赛成绩和各类考级证书作为入学的条件。
年满周岁 · 「年满六周岁」
-/
def check_2a9cad52974b_13 := floorMet 6
theorem rule_2a9cad52974b_13 (actual : Nat) : check_2a9cad52974b_13 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_2a9cad52974b_13 5, check_2a9cad52974b_13 6, check_2a9cad52974b_13 7) = (false, true, true) := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文
第二十一条　省、设区的市的人民代表大会代表应当参加原选举单位或者工作、生活所在地的代表联络站（点）活动；县、乡两级的人民代表大会代表应当参加原选区所在地的代表联络站（点）活动。
代表每年参加代表联络站（点）活动不少于一次。
数量下限 · 「不少于一次」
-/
def check_7c3410b654ad_21 := floorMet 1
theorem rule_7c3410b654ad_21 (actual : Nat) : check_7c3410b654ad_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7c3410b654ad_21 0, check_7c3410b654ad_21 1, check_7c3410b654ad_21 2) = (false, true, true) := by decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文
第十二条　下列土地应当用于调整承包土地或者承包给新增人口：
（一）集体经济组织依法预留的机动地；
（二）通过依法开垦等方式增加的土地；
（三）承包方依法、自愿交回的土地；
（四）发包方依法收回的土地。
前款所列土地的调整，应当依法经本集体经济组织成员大会通过。在未调整前，采取招标、拍卖、公开协商等方式承包，承包期不得超过五年，本集体经济组织成员在同等条件下有权优先承包。
数量上限 · 「不得超过五年」
-/
def check_75338733373c_12 := ceilingMet 5
theorem rule_75338733373c_12 (actual : Nat) : check_75338733373c_12 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_75338733373c_12 4, check_75338733373c_12 5, check_75338733373c_12 6) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文
第三十二条　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
调查委员会的组成人员不少于五人。
数量下限 · 「不少于五人」
-/
def check_3b4db355cb08_32 := floorMet 5
theorem rule_3b4db355cb08_32 (actual : Nat) : check_3b4db355cb08_32 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3b4db355cb08_32 4, check_3b4db355cb08_32 5, check_3b4db355cb08_32 6) = (false, true, true) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文
第二十五条　设区的市、县（市、区）人民政府确需征收农民集体所有土地的，应当依法发布征收土地预公告，并开展拟征收土地现状调查和社会稳定风险评估。
征收土地预公告应当包括征收目的、征收范围、开展土地现状调查的安排等内容。征收土地预公告应当采用便于社会公众知晓的方式，在拟征收土地所在的乡（镇）、街道和村、村民小组范围内发布，时间不少于十个工作日。自征收土地预公告发布之日起，任何单位和个人不得在拟征收范围内抢栽抢建；违反规定抢栽抢建的，对抢栽抢建部分不予补偿。
土地现状调查应当查明土地的位置、权属、地类、面积，以及农村村民住宅、其他地上附着物和青苗等的权属、种类、数量等情况。调查结果应当由拟征收土地的所有权人、使用权人、地上附着物和青苗的权利人予以确认。
社会稳定风险评估由拟征收土地的设区的市、县（市、区）人民政府组织开展。社会稳定风险评估应当对征收土地的社会稳定风险状况进行综合研判，确定风险点，提出风险防范措施和处置预案，形成社会稳定风险评估报告。社会稳定风险评估应当有被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人参加。评估结果应当作为申请征收土地的重要依据。
数量下限 · 「不少于十个工作日」
-/
def check_d2a70db78af1_25 := floorMet 10
theorem rule_d2a70db78af1_25 (actual : Nat) : check_d2a70db78af1_25 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_d2a70db78af1_25 9, check_d2a70db78af1_25 10, check_d2a70db78af1_25 11) = (false, true, true) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文
第二十七条　设区的市、县（市、区）人民政府应当依据社会稳定风险评估结果，结合土地现状调查情况，组织自然资源、财政、农业农村、人力资源和社会保障等部门拟定征地补偿安置方案。
征地补偿安置方案应当包括征收目的、征收范围、土地现状、补偿方式和标准、安置对象、安置方式、社会保障、补偿登记期限以及相关依据等内容，并在拟征收土地所在的乡（镇）、街道和村、村民小组范围内公告，公告时间不得少于三十日。
半数以上被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定，或者设区的市、县（市、区）人民政府认为确有必要的，设区的市、县（市、区）人民政府应当在公告期满五个工作日内组织听证，根据法律、法规的规定和听证情况修改征地补偿安置方案并公告，再次公告时间不得少于十个工作日；无需修改的，应当公布不修改的理由。
数量下限 · 「不得少于三十日」
-/
def check_d2a70db78af1_27 := floorMet 30
theorem rule_d2a70db78af1_27 (actual : Nat) : check_d2a70db78af1_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d2a70db78af1_27 29, check_d2a70db78af1_27 30, check_d2a70db78af1_27 31) = (false, true, true) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文
第三十七条　农村村民应当以户为单位向农村集体经济组织申请使用宅基地；没有设立农村集体经济组织的，应当向所在的村民小组或者村民委员会提出申请。宅基地申请依法经农村村民集体讨论通过并在本集体范围内公示后，报乡（镇）人民政府审核批准。公示时间不得少于五个工作日。
申请使用宅基地应当符合下列条件之一：
（一）因结婚等原因分户，且当前户内人均宅基地面积小于规定标准；
（二）符合政策规定迁入农村集体经济组织，落户成为正式成员且在原籍没有宅基地；
（三）因自然灾害损毁或者躲避地质灾害需要搬迁；
（四）原有宅基地被依法征收，或者因公共设施和公益事业建设被占用；
（五）现住房影响乡村建设相关规划，需要搬迁重建；
（六）法律、法规规定的其他条件。
数量下限 · 「不得少于五个工作日」
-/
def check_d2a70db78af1_37 := floorMet 5
theorem rule_d2a70db78af1_37 (actual : Nat) : check_d2a70db78af1_37 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d2a70db78af1_37 4, check_d2a70db78af1_37 5, check_d2a70db78af1_37 6) = (false, true, true) := by decide

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文
第三十四条　用人单位招录过程中，除国家规定不适合妇女的工种、岗位外，不得以性别、生育、婚姻状况等为由，拒绝录（聘）用妇女或者提高录（聘）用条件。
禁止招录未满十六周岁的女性未成年人，国家另有规定的除外。
广播、电视、报刊、网络以及其他媒体不得违反国家有关规定，传播限制妇女就业的招工、招聘信息。
未满周岁 · 「未满十六周岁」
-/
def check_fac3b17b4d69_34 := younger 16
theorem rule_fac3b17b4d69_34 (actual : Nat) : check_fac3b17b4d69_34 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_fac3b17b4d69_34 15, check_fac3b17b4d69_34 16, check_fac3b17b4d69_34 17) = (true, false, false) := by decide

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文
第十六条　基层工会委员会每届任期三年或者五年。各级总工会委员会和产业工会委员会每届任期五年。
工会委员会任期届满应当及时换届。基层工会委员会有特殊情况的，经上一级工会批准，可以提前或者延期换届，延期时间一般不超过六个月。
数量上限 · 「不超过六个月」
-/
def check_d71271ee31c6_16 := ceilingMet 6
theorem rule_d71271ee31c6_16 (actual : Nat) : check_d71271ee31c6_16 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d71271ee31c6_16 5, check_d71271ee31c6_16 6, check_d71271ee31c6_16 7) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文
第二十二条　基层工会的非专职委员占用生产或者工作时间从事工会工作，每月不超过三个工作日，当年内可以累计使用；从事工会工作时工资照发，其他待遇不受影响。
基层工会的非专职委员参加上级工会组织的业务培训或者依法从事劳动法律监督、劳动争议调解工作，不受前款规定的三个工作日的限制。
数量上限 · 「不超过三个工作日」
-/
def check_d71271ee31c6_22 := ceilingMet 3
theorem rule_d71271ee31c6_22 (actual : Nat) : check_d71271ee31c6_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d71271ee31c6_22 2, check_d71271ee31c6_22 3, check_d71271ee31c6_22 4) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第九条　村民会议由本村十八周岁以上的村民组成。
召开村民会议，应当有本村十八周岁以上的村民过半数或者本村三分之二以上户的代表参加。村民会议所作决定应当经到会人员的过半数通过.法律对召开村民会议及作出决定另有规定的，依照其规定。
比例下限 · 「三分之二以上」
-/
def check_496b186005d9_9 := fractionMin 2 3
theorem rule_496b186005d9_9 (total part : Nat) :
    check_496b186005d9_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_496b186005d9_9 3 1, check_496b186005d9_9 3 2, check_496b186005d9_9 3 3, check_496b186005d9_9 0 0, check_496b186005d9_9 3 4) =
    (false, true, true, false, false) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第十条　村民会议由村民委员会召集.有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。
召集村民会议，应当提前十日通知村民，并公布会议议题和议程，根据需要可以邀请驻村单位派代表列席。
提前量 · 「提前十日」
-/
def check_496b186005d9_10 := leadDifference 10
theorem rule_496b186005d9_10 (actual : Nat) : check_496b186005d9_10 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_496b186005d9_10 9, check_496b186005d9_10 10, check_496b186005d9_10 11) = (-1, 0, 1) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第十七条　村民代表会议由村民委员会召集.村民代表会议每季度召开一次.有五分之一以上的村民代表提议，应当召集村民代表会议。
村民代表会议应当有三分之二以上的组成人员参加方可召开。村民代表会议的决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_496b186005d9_17 := moreThanHalf
theorem rule_496b186005d9_17 (total yes : Nat) :
    check_496b186005d9_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_496b186005d9_17 6 3, check_496b186005d9_17 6 4, check_496b186005d9_17 5 3, check_496b186005d9_17 5 6, check_496b186005d9_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文
第四十条　违反本办法，有下列行为之一的，由县级以上林业主管部门处罚:
（一）侵占、非法利用国有、集体森林、林木、林地进行旅游开发的，责令停止违法行为，限期改正;造成森林、林木毁坏的，依法赔偿损失，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款;
（二）在幼林地、封山育林区和特种用途林内砍柴、放牧，致使森林、林木受到毁坏的，依法赔偿损失，责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木;
（三）进行开垦、采石、挖砂、采土、采种、挖苗、挖根、采松针等活动，造成林木毁坏的，责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值五倍以下的罚款；造成林地毁坏的，责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款；
（四）擅自占用林地修筑道路、架设线路、埋设管线，致使森林、林木受到毁坏的，依法赔偿损失，责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款;
（五）收购、加工、运输明知是盗伐、滥伐等非法来源的林木的，责令停止违法行为，没收违法收购、加工、运输的林木或者变卖所得，可以处违法收购、加工、运输林木价款一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_06e6f8ea9e51_40 := scaledBand 1 3
theorem rule_06e6f8ea9e51_40 (base paid : Nat) :
    check_06e6f8ea9e51_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_06e6f8ea9e51_40 101 100, check_06e6f8ea9e51_40 101 101, check_06e6f8ea9e51_40 101 303, check_06e6f8ea9e51_40 101 304, check_06e6f8ea9e51_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文
第十三条　本办法施行前由公办学校举办或者参与举办并经人民政府教育行政部门、劳动和社会保障行政部门批准的民办学校，审批机关应当自本办法施行之日起6个月内，按照民办教育促进法实施条例第六条的规定对其进行审核;经审核不符合实施条例规定的，应当责令其限期整改;逾期仍不符合规定的，吊销其办学许可证。整改期限最长不得超过1年。
举办或者参与举办民办学校的公办学校，应当聘请具有评估资格的中介机构依法对公办学校投入民办学校的国有资产进行评估，合理确定出资额和出资比例。在每个会计年度结束后，公办学校应当按照出资额和出资比例从民办学校办学结余中取得合理回报，并将其用于公办学校自身的建设和发展。
本办法施行后，对公办学校举办或者参与举办实施义务教育的民办学校的申请，审批机关不予批准。
数量上限 · 「最长不得超过1年」
-/
def check_047247a013ef_13 := ceilingMet 1
theorem rule_047247a013ef_13 (actual : Nat) : check_047247a013ef_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_047247a013ef_13 0, check_047247a013ef_13 1, check_047247a013ef_13 2) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文
第三十一条　违反本办法规定，未取得捕捞许可证或者无正当理由不能提供捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，并处五万元以下罚款；情节严重的，并可以没收渔具和渔船。
罚款上限 · 「五万元以下罚款」
-/
def check_5926530a6f55_31 := ceilingMet 5000000
theorem rule_5926530a6f55_31 (actual : Nat) : check_5926530a6f55_31 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_5926530a6f55_31 4999999, check_5926530a6f55_31 5000000, check_5926530a6f55_31 5000001) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文
第三十二条　违反本办法规定，违反捕捞许可证关于作业类型、场所、时限和渔具数量的规定进行捕捞的，没收渔获物和违法所得，可以并处二万元以下罚款；情节严重的，并可以没收渔具，吊销捕捞许可证。
罚款上限 · 「二万元以下罚款」
-/
def check_5926530a6f55_32 := ceilingMet 2000000
theorem rule_5926530a6f55_32 (actual : Nat) : check_5926530a6f55_32 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_5926530a6f55_32 1999999, check_5926530a6f55_32 2000000, check_5926530a6f55_32 2000001) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文
第三十四条　违反本办法规定，使用全民所有的水域、滩涂从事养殖生产，无正当理由使水域、滩涂荒芜满一年的，由县级以上人民政府渔业行政主管部门责令限期开发利用；逾期未开发利用的，县级以上人民政府渔业行政主管部门应当提出意见，由发放养殖证的机关吊销养殖证，渔业行政主管部门可以并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_5926530a6f55_34 := ceilingMet 1000000
theorem rule_5926530a6f55_34 (actual : Nat) : check_5926530a6f55_34 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_5926530a6f55_34 999999, check_5926530a6f55_34 1000000, check_5926530a6f55_34 1000001) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文
第三十五条　违反本办法规定，使用炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞的，违反关于禁渔区、禁渔期的规定进行捕捞的，或者使用禁用的渔具、捕捞方法和小于规定的最小网目尺寸的网具进行捕捞或者渔获物中幼鱼超过规定比例的，没收渔获物和违法所得，处三万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_5926530a6f55_35 := ceilingMet 3000000
theorem rule_5926530a6f55_35 (actual : Nat) : check_5926530a6f55_35 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_5926530a6f55_35 2999999, check_5926530a6f55_35 3000000, check_5926530a6f55_35 3000001) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文
第三十七条　违反本办法规定，偷捕、抢夺他人养殖的水产品的，或者破坏他人养殖水体、养殖设施的，责令改正，可以处二万元以下的罚款；造成他人损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_5926530a6f55_37 := ceilingMet 2000000
theorem rule_5926530a6f55_37 (actual : Nat) : check_5926530a6f55_37 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_5926530a6f55_37 1999999, check_5926530a6f55_37 2000000, check_5926530a6f55_37 2000001) = (true, true, false) := by decide

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文
第二十条　申请认定科普基地的，应当具备下列条件:
（一）有适合常年向公众开放的科普设施、器材和场所;
（二）有常设内部科普工作机构并配备有必要的专职科普工作人员;
（三）有明确的科普工作规划和年度科普工作计划;
（四）对中小学生实行优惠或者免费开放的时间每年不少于30天。
符合前款规定条件的，申请人应当向县级以上人民政府科学技术行政主管部门提出申请，经所在地设区的市人民政府科学技术行政主管部门审核后，报省人民政府科学技术行政主管部门批准，并在批准后1个月内，向同级人民政府财政、税务部门备案。
经认定的科普基地开展科普活动的门票收入，可以依法免征营业税以及享受其他税收优惠。
数量下限 · 「不少于30天」
-/
def check_af2c12cd3728_20 := floorMet 30
theorem rule_af2c12cd3728_20 (actual : Nat) : check_af2c12cd3728_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_af2c12cd3728_20 29, check_af2c12cd3728_20 30, check_af2c12cd3728_20 31) = (false, true, true) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文
第三十一条　违反野生动物保护法律法规规定，出售、购买、利用、运输、携带、寄递省重点保护野生动物及其制品的，未经批准、未取得或者未按照规定使用专用标识，或者未持有、未附有人工繁育许可证、批准文件的副本或者专用标识的，由野生动物保护主管部门或市场监督管理部门没收实物和违法所得，并处以相当于实物价值二倍以上十倍以下的罚款；情节严重的，吊销人工繁育许可证、撤销批准文件、收回专用标识；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_d9f667b498b0_31 := scaledBand 2 10
theorem rule_d9f667b498b0_31 (base paid : Nat) :
    check_d9f667b498b0_31 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_d9f667b498b0_31 101 201, check_d9f667b498b0_31 101 202, check_d9f667b498b0_31 101 1010, check_d9f667b498b0_31 101 1011, check_d9f667b498b0_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文
第十九条　居民委员会、村民委员会应当为家庭暴力受害人提供应急安置,期限一般不超过二十四小时。
居民委员会、村民委员会应当在应急安置期限内帮助家庭暴力受害人回归家庭或者转介至临时庇护场所。
数量上限 · 「不超过二十四小时」
-/
def check_81c2dab4fc19_19 := ceilingMet 24
theorem rule_81c2dab4fc19_19 (actual : Nat) : check_81c2dab4fc19_19 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_81c2dab4fc19_19 23, check_81c2dab4fc19_19 24, check_81c2dab4fc19_19 25) = (true, true, false) := by decide

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文
第二十条　设区的市、县(市、区)人民政府应当依托救助管理机构设立临时庇护场所。
临时庇护场所应当及时安置相关部门护送或者主动寻求庇护救助的家庭暴力受害人，保护其人身安全,并根据需要提供医疗救助、法律咨询、心理辅导等服务。
救助管理机构应当分区域设立家庭暴力临时庇护场所,有条件的救助管理机构可以设立独立的庇护场所。临时庇护期限一般不超过十日；确因特殊情况需要延长的，应当报主管部门批准。
临时庇护场所的设立标准、服务内容和工作规范，由省人民政府制定。
数量上限 · 「不超过十日」
-/
def check_81c2dab4fc19_20 := ceilingMet 10
theorem rule_81c2dab4fc19_20 (actual : Nat) : check_81c2dab4fc19_20 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_81c2dab4fc19_20 9, check_81c2dab4fc19_20 10, check_81c2dab4fc19_20 11) = (true, true, false) := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文
第十二条　依法必须进行招标的工程建设项目，招标文件出售时间不得少于5日，其出售价格按照省人民政府价格行政主管部门的规定执行;自招标文件发出之日到投标人提交投标文件截止之日，最短不得少于20日。
数量下限 · 「不得少于5日」
-/
def check_18b91f7b3923_12 := floorMet 5
theorem rule_18b91f7b3923_12 (actual : Nat) : check_18b91f7b3923_12 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_18b91f7b3923_12 4, check_18b91f7b3923_12 5, check_18b91f7b3923_12 6) = (false, true, true) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第三十条　建设单位与承包单位订立书面工程施工合同时，应当约定人工费用的数额或者占工程款的比例，拨付人工费用的周期和拨付日期等事项，并及时足额将人工费用拨付到承包单位农民工工资专用账户。人工费用拨付周期不得超过一个月。
数量上限 · 「不得超过一个月」
-/
def check_b7b396a2af4b_30 := ceilingMet 1
theorem rule_b7b396a2af4b_30 (actual : Nat) : check_b7b396a2af4b_30 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b7b396a2af4b_30 0, check_b7b396a2af4b_30 1, check_b7b396a2af4b_30 2) = (true, true, false) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第三十四条　缺陷责任期从工程通过竣工验收之日起计。
因承包单位导致工程无法按规定期限进行竣工验收的，缺陷责任期从实际通过竣工验收之日起计；因发包单位导致工程无法按规定期限进行竣工验收的，在承包单位提交竣工验收报告九十日后，工程自动进入缺陷责任期。
缺陷责任期一般为一年，最长不超过二年，由发包、承包双方在合同中约定。到期后，发包人应当按照约定解除担保责任；涉及保证金的，将保证金返还承包人。
数量上限 · 「不超过二年」
-/
def check_b7b396a2af4b_34 := ceilingMet 2
theorem rule_b7b396a2af4b_34 (actual : Nat) : check_b7b396a2af4b_34 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_b7b396a2af4b_34 1, check_b7b396a2af4b_34 2, check_b7b396a2af4b_34 3) = (true, true, false) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第三十九条　违反本条例规定，建设工程勘察、设计单位有下列行为之一的，责令停止违法行为，处合同约定的勘察费、设计费一倍以上二倍以下的罚款，有违法所得的，予以没收；可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书：
（一）超越资质等级许可的范围或者以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计业务的；
（二）转让、出租、出借资质证书、图签、印章或者以其他方式允许他人以本单位名义承揽建设工程勘察、设计业务的。
未取得资质证书承揽建设工程勘察、设计业务的，予以取缔，并依照前款规定予以处罚。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_b38087747f40_39 := scaledBand 1 2
theorem rule_b38087747f40_39 (base paid : Nat) :
    check_b38087747f40_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_b38087747f40_39 101 100, check_b38087747f40_39 101 101, check_b38087747f40_39 101 202, check_b38087747f40_39 101 203, check_b38087747f40_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第四十四条　违反本条例规定，建设工程勘察、设计注册执业人员和其他专业技术人员有下列行为之一的，责令停止违法行为，没收违法所得，处违法所得二倍以上五倍以下的罚款；情节严重的，可以责令停止执行业务或者吊销资格证书；给他人造成损失的，依法承担赔偿责任：
（一）未受聘于一个或者同时受聘于两个以上建设工程勘察、设计单位，从事建设工程勘察、设计活动的；
（二）注册执业人员允许他人以本人名义从事建设工程勘察、设计活动的；
（三）注册执业人员超越其注册等级规定的业务范围或者超越其所在单位资质等级许可的范围从事建设工程勘察、设计活动的。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_b38087747f40_44 := scaledBand 2 5
theorem rule_b38087747f40_44 (base paid : Nat) :
    check_b38087747f40_44 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_b38087747f40_44 101 201, check_b38087747f40_44 101 202, check_b38087747f40_44 101 505, check_b38087747f40_44 101 506, check_b38087747f40_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文
第十条　县级人民政府兵役机关负责本行政区域内公民初次兵役登记工作，于每年一月份部署兵役登记工作，通过政府网站、政务新媒体、广播、电视、报刊等发布兵役登记公告，明确兵役登记对象、时间、方式、流程等事项。
县级人民政府兵役机关应当组织机关、团体、企业事业单位和乡镇人民政府、街道办事处，对本单位、本行政区域当年12月31日以前年满十八周岁的男性公民进行初次兵役登记；对参加过初次兵役登记的适龄男性公民进行信息核验更新；对未进行初次兵役登记或者登记信息不准确的，督促其配合完成登记或者信息更新。
适龄男性公民进行初次兵役登记可以采取网络登记或者到兵役登记站（点）现场登记的方式。本人因身体等特殊原因不能自主完成登记的，可以委托其亲属代为登记。
年满周岁 · 「年满十八周岁」
-/
def check_a825328a09d5_10 := floorMet 18
theorem rule_a825328a09d5_10 (actual : Nat) : check_a825328a09d5_10 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_a825328a09d5_10 17, check_a825328a09d5_10 18, check_a825328a09d5_10 19) = (false, true, true) := by decide

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文
第二十四条　县级人民政府征兵办公室应当在定兵会议结束一日内，向社会公示拟批准服现役的应征公民名单，公示时间不少于五个工作日。
对被举报和反映有问题的拟批准服现役的应征公民，经调查核实不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
数量下限 · 「不少于五个工作日」
-/
def check_a825328a09d5_24 := floorMet 5
theorem rule_a825328a09d5_24 (actual : Nat) : check_a825328a09d5_24 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a825328a09d5_24 4, check_a825328a09d5_24 5, check_a825328a09d5_24 6) = (false, true, true) := by decide

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文
第十八条　教育督导机构可以采取综合督导、专项督导、经常性督导等方式开展教育督导。
教育督导机构对本级人民政府有关部门和下级人民政府应当每五年至少实施一次综合督导，对学校应当每三年实施一次综合督导，根据需要开展专项督导。
督学对责任区学校实施经常性督导，每学期不得少于两次。
教育督导机构应当按照国家有关规定实施中小学、幼儿园主要负责人任期结束综合督导。
数量下限 · 「不得少于两次」
-/
def check_27bb3d4d71c2_18 := floorMet 2
theorem rule_27bb3d4d71c2_18 (actual : Nat) : check_27bb3d4d71c2_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_27bb3d4d71c2_18 1, check_27bb3d4d71c2_18 2, check_27bb3d4d71c2_18 3) = (false, true, true) := by decide

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文
第二十条　综合督导或者专项督导按照下列要求实施：
（一）成立由三名以上督学组成的督导组；
（二）提前十五日发出书面督导通知；
（三）被督导单位组织自评；
（四）审核被督导单位自评材料等相关材料，确定督导重点；
（五）通过听取汇报、教育活动观察、随堂听课等方式实施现场考察；
（六）采取座谈会、随机访谈、问卷调查等形式听取学生、家长、教师和其他社会公众的意见；
（七）形成初步督导意见，并进行反馈。
提前量 · 「提前十五日」
-/
def check_27bb3d4d71c2_20 := leadDifference 15
theorem rule_27bb3d4d71c2_20 (actual : Nat) : check_27bb3d4d71c2_20 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_27bb3d4d71c2_20 14, check_27bb3d4d71c2_20 15, check_27bb3d4d71c2_20 16) = (-1, 0, 1) := by decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文
第三十五条　国有文物收藏单位之间因举办展览、科学研究等需要借用馆藏文物的，应当由借出单位报主管的文物行政部门备案。借用馆藏一级文物的，应当同时报国务院文物行政部门备案，并抄报省人民政府文物行政部门；借用馆藏二级、三级文物的，应当同时报省人民政府文物行政部门备案。
非国有文物收藏单位和其他单位举办展览需借用国有馆藏文物的，借出单位应当依法履行审批程序。
文物收藏单位之间借用文物的，应当依法签订借用协议，协议约定的期限不得超过三年。
数量上限 · 「不得超过三年」
-/
def check_b8ccdbd0218a_35 := ceilingMet 3
theorem rule_b8ccdbd0218a_35 (actual : Nat) : check_b8ccdbd0218a_35 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_b8ccdbd0218a_35 2, check_b8ccdbd0218a_35 3, check_b8ccdbd0218a_35 4) = (true, true, false) := by decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文
第二十二条　旅游景区、景点应当每年从其门票收入中提取不少于百分之十的资金，在县级以上人民政府的旅游、财政、发展计划等部门的监督下，专项用于景区、景点旅游资源的宣传、保护和旅游服务设施的改善。
比例下限 · 「不少于百分之十」
-/
def check_d1eefdaebe9d_22 := fractionMin 10 100
theorem rule_d1eefdaebe9d_22 (total part : Nat) :
    check_d1eefdaebe9d_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_d1eefdaebe9d_22 100 9, check_d1eefdaebe9d_22 100 10, check_d1eefdaebe9d_22 100 11, check_d1eefdaebe9d_22 0 0, check_d1eefdaebe9d_22 100 101) =
    (false, true, true, false, false) := by decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文
第五十三条　旅游管理部门及其他有关部门进行监督检查时，执法人员不得少于二人，并应当出示行政执法证件。
监督检查不得收取费用，不得泄露旅游经营者的商业秘密。
数量下限 · 「不得少于二人」
-/
def check_d1eefdaebe9d_53 := floorMet 2
theorem rule_d1eefdaebe9d_53 (actual : Nat) : check_d1eefdaebe9d_53 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d1eefdaebe9d_53 1, check_d1eefdaebe9d_53 2, check_d1eefdaebe9d_53 3) = (false, true, true) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文
第十条　无线电频率使用许可的期限不得超过十年。
无线电频率使用许可期限届满需要继续使用的，应当在许可期限届满三十日前，按照规定向无线电管理机构提出继续使用的申请，取得无线电频率使用许可。
无线电频率在使用许可期限内需要变更或者终止使用的，应当向无线电管理机构申请办理变更或者注销手续。
数量上限 · 「不得超过十年」
-/
def check_86d81edf253f_10 := ceilingMet 10
theorem rule_86d81edf253f_10 (actual : Nat) : check_86d81edf253f_10 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_86d81edf253f_10 9, check_86d81edf253f_10 10, check_86d81edf253f_10 11) = (true, true, false) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文
第十一条　未成年人的父母或者其他监护人应当采取下列措施，防止未成年人受到交通事故等伤害：
（一）教育未成年人遵守交通法律、法规，增强交通安全意识；
（二）携带未成年人乘坐家庭乘用车的，应当为未满四周岁的未成年人配备并正确使用儿童安全座椅；不得让未满十二周岁的未成年人乘坐副驾驶座位；不得将未满十二周岁的未成年人单独留在车内；
（三）不得让未满十二周岁的未成年人在道路上驾驶自行车、三轮车；不得让未满十六周岁的未成年人在道路上驾驶电动自行车、残疾人机动轮椅车以及使用滑板车、平衡车、旱冰鞋等滑行工具。
未满周岁 · 「未满四周岁」
-/
def check_cb49d8ffcad8_11 := younger 4
theorem rule_cb49d8ffcad8_11 (actual : Nat) : check_cb49d8ffcad8_11 actual = true ↔ 0 < 4 - actual :=
  younger_gap 4 actual
example : (check_cb49d8ffcad8_11 3, check_cb49d8ffcad8_11 4, check_cb49d8ffcad8_11 5) = (true, false, false) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文
第十六条　学校不得以任何名义占用义务教育阶段未成年学生的寒暑假期、法定节假日、休息日集体补课，不得利用课后服务时间讲新课。幼儿园、校外培训机构不得对学龄前未成年人进行小学课程教育。
学校应当保障未成年学生休息、娱乐和体育锻炼的时间，保证其在校期间每天参加不少于一小时体育锻炼。
数量下限 · 「不少于一小时」
-/
def check_cb49d8ffcad8_16 := floorMet 1
theorem rule_cb49d8ffcad8_16 (actual : Nat) : check_cb49d8ffcad8_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_cb49d8ffcad8_16 0, check_cb49d8ffcad8_16 1, check_cb49d8ffcad8_16 2) = (false, true, true) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文
第十三条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。但是，依照法律被剥夺政治权利的人除外。
选民的年龄计算以本村的选举日为截止时间。选民的出生日期，以居民身份证记载的日期为准;没有居民身份证的，以户口簿记载的日期为准。
年满周岁 · 「年满十八周岁」
-/
def check_f0dd1ae32a6b_13 := floorMet 18
theorem rule_f0dd1ae32a6b_13 (actual : Nat) : check_f0dd1ae32a6b_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_f0dd1ae32a6b_13 17, check_f0dd1ae32a6b_13 18, check_f0dd1ae32a6b_13 19) = (false, true, true) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文
第三十五条　选举实行无记名投票的方式。选举大会会场和投票站应当设立秘密写票处和公共代笔人。
选票应当由选民本人填写。选民本人有正当理由不能填写选票的，可以在选举现场委托公共代笔人或者候选人、竞选人以外的直系亲属选民代为填写。代为填写选票不得违背委托人的意愿。受委托人最多只能接受三位选民的委托，并不得将选票再委托给其他选民代为填写。
选民外出或者因其他特殊原因不能参加投票的，可以在选举日的三日前以书面形式委托本村有选举权的近亲属代为投票，但每一选民接受委托不得超过三人。
村民选举委员会应当公布委托人和受委托人的名单，以及使用流动票箱投票人员的名单。
流动票箱仅限于因年老、伤病、残疾等原因不能到选举大会会场或者投票站投票的选民投票。使用流动票箱的，投票时应当有三名以上的选举工作人员在场接受投票。
数量上限 · 「不得超过三人」
-/
def check_f0dd1ae32a6b_35 := ceilingMet 3
theorem rule_f0dd1ae32a6b_35 (actual : Nat) : check_f0dd1ae32a6b_35 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f0dd1ae32a6b_35 2, check_f0dd1ae32a6b_35 3, check_f0dd1ae32a6b_35 4) = (true, true, false) := by decide

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文
第二十四条　省、设区的市人民政府标准化行政主管部门应当建立健全地方标准实施信息反馈和评估机制，根据信息反馈和评估情况对地方标准进行复审。
地方标准的复审周期一般不超过五年。复审周期届满前六个月内，省、设区的市人民政府标准化行政主管部门应当征求有关行政主管部门以及有关方面的意见，作出地方标准继续有效、修订或者废止的复审结论，并向社会公告。
修订地方标准的，按照地方标准制定程序执行。废止地方标准的，应当予以公告。
数量上限 · 「不超过五年」
-/
def check_53ed42c2849c_24 := ceilingMet 5
theorem rule_53ed42c2849c_24 (actual : Nat) : check_53ed42c2849c_24 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_53ed42c2849c_24 4, check_53ed42c2849c_24 5, check_53ed42c2849c_24 6) = (true, true, false) := by decide

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文
第二十条　县级以上人民政府及其有关部门制定涉及民营企业和个体工商户生产经营活动政策措施，应当符合下列要求：
（一）进行合法性、适当性、协调性审查；
（二）进行公平竞争审查；
（三）听取民营企业和个体工商户、协会商会的意见；
（四）设置合理过渡期，确需立即执行的除外；
（五）出台配套规定的，需要明确配套规定的制定时限，最长不得超过六个月；
（六）国家和省规定的其他要求。
政策措施设置过渡期的，政策实施主管部门应当根据民营企业和个体工商户的要求，指导其制定落实方案，帮助其在过渡期届满前符合政策要求。
数量上限 · 「最长不得超过六个月」
-/
def check_f5bc3fadea96_20 := ceilingMet 6
theorem rule_f5bc3fadea96_20 (actual : Nat) : check_f5bc3fadea96_20 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f5bc3fadea96_20 5, check_f5bc3fadea96_20 6, check_f5bc3fadea96_20 7) = (true, true, false) := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文
第二十条　经营者决定停止提供商品、服务或者迁移经营场所的，应当提前三十日在其经营场所、网站、网店首页等醒目位置作出停止提供商品、服务或者迁移经营场所的公告，公示其有效联系方式等信息，并通过电话、短信、互联网等有效方式告知已支付预付款的消费者。
提前量 · 「提前三十日」
-/
def check_1e40c6ff9d63_20 := leadDifference 30
theorem rule_1e40c6ff9d63_20 (actual : Nat) : check_1e40c6ff9d63_20 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_1e40c6ff9d63_20 29, check_1e40c6ff9d63_20 30, check_1e40c6ff9d63_20 31) = (-1, 0, 1) := by decide

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文
第二十三条　具备下列条件，可以申请设立省级湿地公园：
（一）湿地生态系统在区域范围内具有典型性，或者区域地位重要、湿地主体功能具有示范性，或者湿地生物多样性比较丰富，或者集中分布有珍贵、濒危的野生生物物种；
（二）具有重要或者特殊科学研究、宣传教育和文化价值；
（三）湿地率不低于百分之三十，并且湿地面积二十公顷以上；
（四）土地权属清晰，相关权利人同意纳入湿地公园管理；
（五）拟建湿地公园的规划范围与其他自然保护地无重叠；
（六）有明确履行管理职责的机构和健全的制度。
比例下限 · 「不低于百分之三十」
-/
def check_fc7b5e9e58a3_23 := fractionMin 30 100
theorem rule_fc7b5e9e58a3_23 (total part : Nat) :
    check_fc7b5e9e58a3_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_fc7b5e9e58a3_23 100 29, check_fc7b5e9e58a3_23 100 30, check_fc7b5e9e58a3_23 100 31, check_fc7b5e9e58a3_23 0 0, check_fc7b5e9e58a3_23 100 101) =
    (false, true, true, false, false) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第十六条　业主委员会由业主大会会议选举产生，是业主大会的执行机构，每届任期不得超过五年，可以连选连任。业主委员会成员的人数为五至十五人的单数，主任、副主任在业主委员会成员中推选产生。业主委员会任期、具体人数，成员任职条件、资格终止、增补办法等由业主大会议事规则确定。
召开业主委员会会议应当有半数以上成员出席，所作决定应当经业主委员会全体成员半数以上同意。
业主委员会应当履行下列职责：
（一）召集业主大会会议，执行业主大会的决定；
（二）制定业主委员会财务、印章、会议等管理制度，并建立相关档案；
（三）拟定共有部分经营方案和共有资金使用与管理办法，并提请业主共同决定；
（四）根据业主共同决定，处理住宅专项维修资金使用的相关工作，组织住宅专项维修资金的补交、续交；
（五）拟定物业服务企业选聘、续聘、解聘方案并提请业主共同决定；
（六）根据业主共同决定，代表业主与选聘的物业服务企业签订物业服务合同，与退出的物业服务企业进行交接；
（七）听取业主、物业使用人的意见和建议，监督物业服务企业履行物业服务合同；
（八）调解因物业使用、维护和管理产生的纠纷；
（九）支持、配合居（村）民委员会依法履行职责；
（十）法律、法规规定和业主大会赋予的其他职责。
数量上限 · 「不得超过五年」
-/
def check_17b1f4937134_16 := ceilingMet 5
theorem rule_17b1f4937134_16 (actual : Nat) : check_17b1f4937134_16 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_17b1f4937134_16 4, check_17b1f4937134_16 5, check_17b1f4937134_16 6) = (true, true, false) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第二十七条　前期物业服务合同应当包括前期物业服务项目负责人、服务事项、服务频次、服务等级、服务费用的标准和收取办法、物业服务用房管理和使用、承接查验以及违约责任等内容，并作为商品房买卖合同的附件。
前期物业服务合同期限最长不超过三年，具体期限在合同中约定。期限届满前，业主、业主委员会或者物业管理委员会与新物业服务企业签订的物业服务合同生效的，前期物业服务合同终止。
数量上限 · 「不超过三年」
-/
def check_17b1f4937134_27 := ceilingMet 3
theorem rule_17b1f4937134_27 (actual : Nat) : check_17b1f4937134_27 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_17b1f4937134_27 2, check_17b1f4937134_27 3, check_17b1f4937134_27 4) = (true, true, false) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第四十二条　物业服务合同期限届满前，业主委员会或者物业管理委员会应当组织业主共同对物业服务企业的续聘、另聘以及是否实行自行管理作出决定，并将决定书面告知物业所在地的县级人民政府物业管理主管部门、街道办事处或者乡镇人民政府。决定续聘的，应当与原物业服务企业在合同期限届满前续订物业服务合同；决定另聘的，应当提前六十日书面通知物业服务企业，但是合同对通知期限另有约定的除外。
物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务企业的决定，物业服务企业继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。
物业服务企业提前解除物业服务合同或者服务期限届满不同意续聘的，应当提前九十日书面通知业主、业主委员会或者物业管理委员会，但是合同对通知期限另有约定的除外；同时书面告知物业所在地的县级人民政府物业管理主管部门、街道办事处或者乡镇人民政府，并在物业服务区域内显著位置公告。
提前量 · 「提前六十日」
-/
def check_17b1f4937134_42 := leadDifference 60
theorem rule_17b1f4937134_42 (actual : Nat) : check_17b1f4937134_42 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_17b1f4937134_42 59, check_17b1f4937134_42 60, check_17b1f4937134_42 61) = (-1, 0, 1) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第四十四条　物业服务合同终止，物业服务企业退出且尚未选聘新物业服务企业的，街道办事处或者乡镇人民政府应当组织业主委员会或者物业管理委员会确定临时物业服务企业，提供垃圾清运、电梯运行等维持业主基本生活需求的临时物业服务。临时物业服务期限一般不超过六个月，费用由全体业主承担。
临时物业服务期间，业主委员会或者物业管理委员会应当组织业主共同决定选聘新物业服务企业。
数量上限 · 「不超过六个月」
-/
def check_17b1f4937134_44 := ceilingMet 6
theorem rule_17b1f4937134_44 (actual : Nat) : check_17b1f4937134_44 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_17b1f4937134_44 5, check_17b1f4937134_44 6, check_17b1f4937134_44 7) = (true, true, false) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第五十五条　建设单位出售或者附赠车位、车库的，应当在物业服务区域内显著位置公示产权证明文件。建设单位未出售或者未附赠的车位、车库，应当优先出租给本区域内业主；业主要求承租的，建设单位不得只售不租。
拟出售、出租的车位、车库数量少于本区域要求购买、承租车位、车库业主的房屋套数时，应当通过抽签、摇号等方式确定，一户业主只能购买、承租一个车位或者车库。
在满足本区域内业主的购买和承租需要后仍有多余车位、车库的，可以出租给本区域外的使用人，但租赁期限不得超过十二个月。
数量上限 · 「不得超过十二个月」
-/
def check_17b1f4937134_55 := ceilingMet 12
theorem rule_17b1f4937134_55 (actual : Nat) : check_17b1f4937134_55 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_17b1f4937134_55 11, check_17b1f4937134_55 12, check_17b1f4937134_55 13) = (true, true, false) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第六十九条　违反本条例规定，未经业主共同决定，买卖、出租或者抵押物业服务用房的，由县级以上人民政府物业管理主管部门责令限期改正，处买卖、出租或者抵押金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_17b1f4937134_69 := scaledBand 1 3
theorem rule_17b1f4937134_69 (base paid : Nat) :
    check_17b1f4937134_69 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_17b1f4937134_69 101 100, check_17b1f4937134_69 101 101, check_17b1f4937134_69 101 303, check_17b1f4937134_69 101 304, check_17b1f4937134_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第七十一条　违反本条例规定，挪用、侵占公共收益的，由县级以上人民政府物业管理主管部门责令退还，处挪用、侵占金额一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_17b1f4937134_71 := scaledBand 1 3
theorem rule_17b1f4937134_71 (base paid : Nat) :
    check_17b1f4937134_71 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_17b1f4937134_71 101 100, check_17b1f4937134_71 101 101, check_17b1f4937134_71 101 303, check_17b1f4937134_71 101 304, check_17b1f4937134_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第七十四条　本条例规定在物业服务区域内显著位置公示、公告相关信息的，应当至少选择下列两处位置：
（一）单元门厅；
（二）电梯轿厢；
（三）物业服务区域内休闲活动场所；
（四）物业服务项目办公场所；
（五）物业服务区域主要出入口。
除前款规定的方式外，相关信息的公示、公告还应当通过短信、微信或者公众号等方式同时告知全体业主。
相关信息的公示、公告时间，除已有规定的以外，公示、公告时间不得少于七日。
数量下限 · 「不得少于七日」
-/
def check_17b1f4937134_74 := floorMet 7
theorem rule_17b1f4937134_74 (actual : Nat) : check_17b1f4937134_74 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_17b1f4937134_74 6, check_17b1f4937134_74 7, check_17b1f4937134_74 8) = (false, true, true) := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第二十一条　在电力线路保护区内从事下列活动，施工单位应当采取相应的安全作业措施，保证电力设施安全，并提前三个工作日，书面通知电力设施所有权人：
（一）驾驶吊车、水泥泵车等大型施工机械进入保护区作业；
（二）驾驶高度超过四米的车辆、机械通过保护区或者其他与架空电力导线的垂直距离小于安全距离的穿越行为；
（三）建筑工程建设、铺设管线等施工作业可能危害电力设施安全的；
（四）其他可能影响电力设施安全的活动。
电力设施所有权人接到通知后，应当根据电力设施保护要求，在施工作业前提出书面建议，或者派员到现场实施安全监护。
提前量 · 「提前三个工作日」
-/
def check_4992678c1e0e_21 := leadDifference 3
theorem rule_4992678c1e0e_21 (actual : Nat) : check_4992678c1e0e_21 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_4992678c1e0e_21 2, check_4992678c1e0e_21 3, check_4992678c1e0e_21 4) = (-1, 0, 1) := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第二十九条　从事收购电力设施器材设备的单位和个人，应当依法申领营业执照，并向公安机关备案。收购单位和个人应当如实登记出售者基本信息和电力设施器材设备的来源、规格、数量等情况，登记记录保存期限不得少于两年。
任何单位和个人不得非法出售、收购电力设施器材设备。
收购单位和个人发现有赃物嫌疑的，应当及时向所在地公安机关报告。
数量下限 · 「不得少于两年」
-/
def check_4992678c1e0e_29 := floorMet 2
theorem rule_4992678c1e0e_29 (actual : Nat) : check_4992678c1e0e_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4992678c1e0e_29 1, check_4992678c1e0e_29 2, check_4992678c1e0e_29 3) = (false, true, true) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第二十条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）驾驶人年满十六周岁；
（二）在尾部悬挂号牌并保持清晰、完整；
（三）保持双闸、鸣号装置等安全性能良好，反射器完好、清洁；
（四）在非机动车道内行驶；在没有非机动车道的道路上，靠车行道的右侧行驶；遇行人时减速避让；
（五）按照交通信号灯、交通标志、交通标线指示通行，服从交通警察指挥；
（六）成年人驾驶电动自行车只能搭载一人；搭载六周岁以下未成年人的，应当安装具有安全保护措施的固定座椅；已满十六周岁未满十八周岁的未成年人驾驶电动自行车不得载人；
（七）驾驶人和乘坐人员佩戴符合国家标准的乘员头盔；
（八）法律、法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_dadaa28b07cc_20 := floorMet 16
theorem rule_dadaa28b07cc_20 (actual : Nat) : check_dadaa28b07cc_20 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_dadaa28b07cc_20 15, check_dadaa28b07cc_20 16, check_dadaa28b07cc_20 17) = (false, true, true) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第十三条　畜禽定点屠宰厂（场）应当建立畜禽进厂（场）查验登记制度，依法查验检疫证明等文件和畜禽标识，利用信息化手段核实相关信息，如实记录屠宰畜禽的来源、数量、检疫证明号和供货者名称、地址、联系方式等内容，并保存相关凭证。没有检疫证明等文件、畜禽标识不符合规定、检疫证明等文件与现场查验情况不符或者发现伪造、变造检疫证明的，不得入厂（场），并应当及时报告县（市、区）人民政府农业农村主管部门。
发生动物疫情时，畜禽定点屠宰厂（场）应当查验、记录运输车辆基本情况。记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_0bf1c96b9d2f_13 := floorMet 2
theorem rule_0bf1c96b9d2f_13 (actual : Nat) : check_0bf1c96b9d2f_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0bf1c96b9d2f_13 1, check_0bf1c96b9d2f_13 2, check_0bf1c96b9d2f_13 3) = (false, true, true) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第十七条　畜禽定点屠宰厂（场）应当建立肉品品质检验管理制度。肉品品质检验应当遵守国家畜禽屠宰肉品品质检验规程，与畜禽屠宰同步进行。肉品品质检验包括下列内容：
（一）畜禽健康状况；
（二）传染病和寄生虫病以外的疾病；
（三）注水或者注入其他物质；
（四）有害腺体及其他有害物质；
（五）国家规定的其他检验项目。
肉品品质检验应当如实记录检验结果。检验结果记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_0bf1c96b9d2f_17 := floorMet 2
theorem rule_0bf1c96b9d2f_17 (actual : Nat) : check_0bf1c96b9d2f_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0bf1c96b9d2f_17 1, check_0bf1c96b9d2f_17 2, check_0bf1c96b9d2f_17 3) = (false, true, true) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第十八条　经肉品品质检验合格的畜禽产品，畜禽定点屠宰厂（场）应当加盖肉品品质检验合格验讫印章或者附具肉品品质检验合格标志，并出具合格证明。
未经肉品品质检验或者经检验不合格的畜禽产品不得出厂（场）。经检验不合格的畜禽产品应当按照国家和本省有关规定进行无害化处理，并如实记录处理情况，处理情况记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_0bf1c96b9d2f_18 := floorMet 2
theorem rule_0bf1c96b9d2f_18 (actual : Nat) : check_0bf1c96b9d2f_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0bf1c96b9d2f_18 1, check_0bf1c96b9d2f_18 2, check_0bf1c96b9d2f_18 3) = (false, true, true) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第十九条　畜禽定点屠宰厂（场）应当建立畜禽产品出厂（场）记录制度，查验肉品品质检验合格验讫印章或者肉品品质检验合格证，如实记录出厂（场）畜禽产品的名称、规格、数量、动物产品检疫证明号、肉品品质检验合格证号、屠宰日期、出厂（场）日期以及购货者姓名（名称）、地址、联系方式等内容，并保存相关凭证。记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_0bf1c96b9d2f_19 := floorMet 2
theorem rule_0bf1c96b9d2f_19 (actual : Nat) : check_0bf1c96b9d2f_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0bf1c96b9d2f_19 1, check_0bf1c96b9d2f_19 2, check_0bf1c96b9d2f_19 3) = (false, true, true) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第二十一条　畜禽定点屠宰厂（场）接受委托屠宰的，应当与委托人签订委托屠宰协议，明确畜禽产品质量安全责任。委托屠宰协议自协议期满后保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_0bf1c96b9d2f_21 := floorMet 2
theorem rule_0bf1c96b9d2f_21 (actual : Nat) : check_0bf1c96b9d2f_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0bf1c96b9d2f_21 1, check_0bf1c96b9d2f_21 2, check_0bf1c96b9d2f_21 3) = (false, true, true) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第二十三条　县级以上人民政府农业农村主管部门进行监督检查时，可以采取下列措施：
（一）进入畜禽屠宰等有关场所实施现场检查；
（二）向有关单位和个人了解情况；
（三）查阅、复制有关记录、票据以及其他资料；
（四）依照法律规定，查封与违法畜禽屠宰活动有关的场所、设施，扣押与违法畜禽屠宰活动有关的畜禽、畜禽产品以及屠宰工具和设备。
县级以上人民政府农业农村主管部门进行监督检查时，监督检查人员不得少于二人，并应当出示行政执法证件，被检查的单位和个人不得阻碍、拒绝检查。
数量下限 · 「不得少于二人」
-/
def check_0bf1c96b9d2f_23 := floorMet 2
theorem rule_0bf1c96b9d2f_23 (actual : Nat) : check_0bf1c96b9d2f_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0bf1c96b9d2f_23 1, check_0bf1c96b9d2f_23 2, check_0bf1c96b9d2f_23 3) = (false, true, true) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第三十一条　违反本条例规定，未取得畜禽定点屠宰证书和畜禽定点屠宰标志牌从事畜禽屠宰活动的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收畜禽产品、屠宰工具和设备以及违法所得；屠宰畜类货值金额不足一万元的，并处五万元以上十万元以下的罚款，货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；屠宰禽类的，并处货值金额十倍的罚款。
冒用或者使用伪造的畜禽定点屠宰证书或者畜禽定点屠宰标志牌的，依照前款的规定处罚。
畜禽定点屠宰厂（场）出借、出租、转让畜禽定点屠宰证书或者畜禽定点屠宰标志牌的，由设区的市人民政府吊销其畜禽定点屠宰证书，收回畜禽定点屠宰标志牌；有违法所得的，由县级以上人民政府农业农村主管部门没收违法所得，并处五万元以上十万元以下的罚款。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_0bf1c96b9d2f_31 := scaledBand 10 20
theorem rule_0bf1c96b9d2f_31 (base paid : Nat) :
    check_0bf1c96b9d2f_31 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_0bf1c96b9d2f_31 101 1009, check_0bf1c96b9d2f_31 101 1010, check_0bf1c96b9d2f_31 101 2020, check_0bf1c96b9d2f_31 101 2021, check_0bf1c96b9d2f_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第三十五条　违反本条例规定，有下列情形之一的，由县级以上人民政府农业农村主管部门责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌：
（一）畜禽定点屠宰厂（场）依照本条例规定应当召回畜禽产品，拒不召回或者拒不停止屠宰的；
（二）畜禽定点屠宰厂（场）委托人依照本条例规定应当召回畜禽产品，拒不执行召回规定的。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_0bf1c96b9d2f_35 := scaledBand 10 20
theorem rule_0bf1c96b9d2f_35 (base paid : Nat) :
    check_0bf1c96b9d2f_35 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_0bf1c96b9d2f_35 101 1009, check_0bf1c96b9d2f_35 101 1010, check_0bf1c96b9d2f_35 101 2020, check_0bf1c96b9d2f_35 101 2021, check_0bf1c96b9d2f_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第三十六条　违反本条例规定，畜禽定点屠宰厂（场）、其他单位和个人对畜禽、畜禽产品注水或者注入其他物质的，由县级以上人民政府农业农村主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对畜禽定点屠宰厂（场）或者其他单位的直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款。注入其他物质的，还可以由公安机关依照《中华人民共和国食品安全法》的规定予以处罚。
畜禽定点屠宰厂（场）对畜禽、畜禽产品注水或者注入其他物质的，除依照前款规定处罚外，还应当由县级以上人民政府农业农村主管部门责令停业整顿；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_0bf1c96b9d2f_36 := scaledBand 10 20
theorem rule_0bf1c96b9d2f_36 (base paid : Nat) :
    check_0bf1c96b9d2f_36 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_0bf1c96b9d2f_36 101 1009, check_0bf1c96b9d2f_36 101 1010, check_0bf1c96b9d2f_36 101 2020, check_0bf1c96b9d2f_36 101 2021, check_0bf1c96b9d2f_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文
第十八条　矿区范围划定后，采矿登记管理机关不再受理该区域内划定矿区范围的其他申请。
矿区范围划定后至采矿权申请人提出采矿权申请之日止为矿区范围保留期。大型矿山的矿区范围保留期不超过3年，中型矿山的矿区范围保留期不超过2年，小型矿山的矿区范围保留期不超过1年。
采矿权申请人应当在矿区范围保留期内，编制可行性研究报告或者矿产资源开发利用方案;需要设立矿山企业或者申请立项的，应当根据划定矿区范围批准文件，按照国家规定办理有关手续。
采矿权申请人在矿区范围保留期内未完成前款规定工作的，可以在期满前3个月内，向采矿登记管理机关申请延长保留期，保留期延长不得超过1年。逾期不申请延长又不申请采矿权的，视为自动放弃。
数量上限 · 「不超过3年」
-/
def check_d758c040305c_18 := ceilingMet 3
theorem rule_d758c040305c_18 (actual : Nat) : check_d758c040305c_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d758c040305c_18 2, check_d758c040305c_18 3, check_d758c040305c_18 4) = (true, true, false) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文
第三十六条　违反本条例规定，未取得勘查许可证擅自勘查或者超越批准的勘查区块范围勘查的，由县级以上地质矿产主管部门责令停止违法行为，予以警告;没有违法所得的，可以并处5万元以下罚款，有违法所得的，没收违法所得，可以并处10万元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_d758c040305c_36 := ceilingMet 5000000
theorem rule_d758c040305c_36 (actual : Nat) : check_d758c040305c_36 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_d758c040305c_36 4999999, check_d758c040305c_36 5000000, check_d758c040305c_36 5000001) = (true, true, false) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文
第四十一条　违反本条例规定，未经批准擅自出租采矿权的，由县级以上地质矿产主管部门责令改正，可以并处10万元以下的罚款;拒不改正的，吊销采矿许可证。
罚款上限 · 「10万元以下的罚款」
-/
def check_d758c040305c_41 := ceilingMet 10000000
theorem rule_d758c040305c_41 (actual : Nat) : check_d758c040305c_41 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_d758c040305c_41 9999999, check_d758c040305c_41 10000000, check_d758c040305c_41 10000001) = (true, true, false) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文
第四十三条　违反本条例规定，开采矿产资源造成矿山地质环境破坏或者地质灾害而又不采取措施恢复和治理的，由县级以上地质矿产主管部门责令限期恢复和治理，赔偿损失，可以并处10万元以下的罚款;情节严重的，由原发证机关吊销采矿许可证。
罚款上限 · 「10万元以下的罚款」
-/
def check_d758c040305c_43 := ceilingMet 10000000
theorem rule_d758c040305c_43 (actual : Nat) : check_d758c040305c_43 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_d758c040305c_43 9999999, check_d758c040305c_43 10000000, check_d758c040305c_43 10000001) = (true, true, false) := by decide

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文
第三十二条　违反本条例规定，建设单位未按照规划、标准建设社区居家养老服务设施，或者建成后未交付使用的，由县级以上人民政府住房和城乡建设部门责令改正，并处社区居家养老服务设施建设工程造价一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_c63211af4537_32 := scaledBand 1 3
theorem rule_c63211af4537_32 (base paid : Nat) :
    check_c63211af4537_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c63211af4537_32 101 100, check_c63211af4537_32 101 101, check_c63211af4537_32 101 303, check_c63211af4537_32 101 304, check_c63211af4537_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文
第三十三条　违反本条例规定，擅自改变社区居家养老服务设施用途的，侵占、损害或者擅自拆除养老服务设施的，由县级以上人民政府民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处配套养老服务设施建设工程造价一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_c63211af4537_33 := scaledBand 1 5
theorem rule_c63211af4537_33 (base paid : Nat) :
    check_c63211af4537_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c63211af4537_33 101 100, check_c63211af4537_33 101 101, check_c63211af4537_33 101 505, check_c63211af4537_33 101 506, check_c63211af4537_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文
第二十七条　高等学校、研究开发机构未规定、也未与科研人员约定奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果作出重要贡献的人员给予奖励或者报酬：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之七十的比例；
（二）以科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之七十的比例；
（三）职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例；
（四）在研究开发和科技成果转化中作出主要贡献的人员，获得奖励的份额不低于奖励总额的百分之七十。
比例下限 · 「不低于百分之十」
-/
def check_e0be0ffad8fe_27 := fractionMin 10 100
theorem rule_e0be0ffad8fe_27 (total part : Nat) :
    check_e0be0ffad8fe_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_e0be0ffad8fe_27 100 9, check_e0be0ffad8fe_27 100 10, check_e0be0ffad8fe_27 100 11, check_e0be0ffad8fe_27 0 0, check_e0be0ffad8fe_27 100 101) =
    (false, true, true, false, false) := by decide

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文
第三十八条　县级以上人民政府依法实施应急征用，应当向被征用人送达突发事件应对征用令。送达突发事件应对征用令不得少于两人。
突发事件应对征用令由县级以上人民政府主要负责人签发，征用令应当明确征用人和被征用人的名称、地址、联系方式，执行人员姓名，征用用途，征用时间以及征用财产的名称、数量、型号等内容。
实施征用的人民政府应当及时返还被征用财产。财产被征用或者征用后毁损、灭失的，实施征用的人民政府应当按照国家和本省有关规定给予补偿。
数量下限 · 「不得少于两人」
-/
def check_3b529a425401_38 := floorMet 2
theorem rule_3b529a425401_38 (actual : Nat) : check_3b529a425401_38 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3b529a425401_38 1, check_3b529a425401_38 2, check_3b529a425401_38 3) = (false, true, true) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文
第二十六条　行政执法人员在行政检查、调查案件、收集证据、执行强制措施时不得少于二人。
行政执法人员调查案件确需勘查现场时，应当通知当事人或者其代理人到场；当事人或者其代理人不到场的，应当邀请当事人的邻居、所在单位或者基层组织的有关人员到场见证。勘查结果应当制作笔录，并由勘查人、当事人或者其代理人、见证人签字；当事人或者其代理人、见证人拒绝签字的，应当在笔录中说明情况，但不影响勘查结果的效力。
调查涉及专门性问题的，应当组织专家论证、评估或者由具有法定资质的机构鉴定。
数量下限 · 「不得少于二人」
-/
def check_c7eb78371378_26 := floorMet 2
theorem rule_c7eb78371378_26 (actual : Nat) : check_c7eb78371378_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c7eb78371378_26 1, check_c7eb78371378_26 2, check_c7eb78371378_26 3) = (false, true, true) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文
第三十四条　行政执法监督可以采取下列措施：
（一）听取行政执法工作报告；
（二）查阅、复制、调取行政执法案卷和其他有关材料；
（三）询问行政执法人员、当事人和其他相关人员，并制作询问笔录；
（四）组织实地调查、勘验，或者进行必要的录音、录像、拍照、抽样等；
（五）依法委托进行鉴定、评估、检测、勘验等；
（六）组织召开听证会、专家论证会；
（七）对重点或者专项问题督促有关机关处理；
（八）暂扣行政执法证件；
（九）法律、法规规定的其他措施。
行政执法监督实行日常监督和专项监督相结合。采取行政执法监督措施时，行政执法监督人员不得少于二人。
数量下限 · 「不得少于二人」
-/
def check_c7eb78371378_34 := floorMet 2
theorem rule_c7eb78371378_34 (actual : Nat) : check_c7eb78371378_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c7eb78371378_34 1, check_c7eb78371378_34 2, check_c7eb78371378_34 3) = (false, true, true) := by decide

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文
第九条　应聘辅警应当具备以下条件：
（一）具有中华人民共和国国籍；
（二）拥护宪法，遵守法律、法规，品行端正；
（三）年满十八周岁；
（四）具有大专以上学历和履行岗位职责所需的工作能力；
（五）具备履行职责的身体条件以及其他应当具备的条件。
退役士官和士兵应聘辅警的，其学历可以为高中，但是应当在聘用合同期限内取得大专以上学历；未取得的，合同期满后不予续签。
年满周岁 · 「年满十八周岁」
-/
def check_ffd170fc038b_9 := floorMet 18
theorem rule_ffd170fc038b_9 (actual : Nat) : check_ffd170fc038b_9 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_ffd170fc038b_9 17, check_ffd170fc038b_9 18, check_ffd170fc038b_9 19) = (false, true, true) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第十五条　邮政企业营业网点调整营业时间的，应当提前五个工作日发布公告。
提前量 · 「提前五个工作日」
-/
def check_0a109722ec7b_15 := leadDifference 5
theorem rule_0a109722ec7b_15 (actual : Nat) : check_0a109722ec7b_15 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_0a109722ec7b_15 4, check_0a109722ec7b_15 5, check_0a109722ec7b_15 6) = (-1, 0, 1) := by decide

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文
第三十八条　对未成年社区矫正对象，社区矫正机构应当根据其年龄、心理特点、身心发育需要、成长经历、犯罪原因和家庭监护教育条件等情况，开展针对性矫正教育。对未成年人的矫正教育，应当与成年人分别进行。
对未完成义务教育的未成年社区矫正对象，社区矫正机构应当通知并配合教育行政部门为其完成义务教育提供条件。未成年社区矫正对象的监护人应当依法保证其按时入学，接受并完成义务教育。
年满十六周岁的社区矫正对象有就业意愿的，社区矫正机构应当协调有关部门和单位为其提供职业技能培训，给予就业指导和帮助。
年满周岁 · 「年满十六周岁」
-/
def check_e2e5ce352c7f_38 := floorMet 16
theorem rule_e2e5ce352c7f_38 (actual : Nat) : check_e2e5ce352c7f_38 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_e2e5ce352c7f_38 15, check_e2e5ce352c7f_38 16, check_e2e5ce352c7f_38 17) = (false, true, true) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第十二条　食品小作坊、小经营店和小摊点从事生产经营活动，应当遵守下列规定：
（一）从业人员应当保持个人卫生，穿戴清洁的工作衣帽、口罩；
（二）用水符合国家规定的生活饮用水卫生标准；
（三）购进和使用的食品原料、食品添加剂、食品相关产品、洗涤剂、消毒剂等符合食品安全要求；
（四）购进和使用食品原料、食品添加剂和食品相关产品，应当建立查验记录制度，相关记录、票据的保存期限不得少于产品保质期满后六个月，没有明确保质期的，保存期限不得少于二年，其中小摊点的记录、票据保存期限不得少于本批次产品销售或者使用后三十日；
（五）生产加工过程中防止食品原料、半成品、成品的交叉污染；
（六）及时清理变质和超过保质期的食品。
数量下限 · 「不得少于二年」
-/
def check_e87f9fb5337d_12 := floorMet 2
theorem rule_e87f9fb5337d_12 (actual : Nat) : check_e87f9fb5337d_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e87f9fb5337d_12 1, check_e87f9fb5337d_12 2, check_e87f9fb5337d_12 3) = (false, true, true) := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文
第五十七条　违反本条例规定，故意不交或者少交车辆通行费的，由省人民政府交通运输主管部门责令改正；拒不改正的，除补交通行费外，处应交通行费费额二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_bc3d1024eb4a_57 := scaledBand 2 5
theorem rule_bc3d1024eb4a_57 (base paid : Nat) :
    check_bc3d1024eb4a_57 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_bc3d1024eb4a_57 101 201, check_bc3d1024eb4a_57 101 202, check_bc3d1024eb4a_57 101 505, check_bc3d1024eb4a_57 101 506, check_bc3d1024eb4a_57 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
