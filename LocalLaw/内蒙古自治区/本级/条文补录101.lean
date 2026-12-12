import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文
第三条　自治区行政区域内的适龄公民，除丧失劳动能力者外，应当参加义务植树。
前款所称适龄公民，是指十八周岁至六十周岁的男性公民和十八周岁至五十五周岁的女性公民。
已满十一周岁未满十八周岁的未成年人，应当根据实际情况，有组织的参加以保护生态环境为主的绿化活动或者力所能及的义务植树。
其他公民自愿参加义务植树的，应当予以鼓励。
年满周岁 · 「已满十一周岁」
-/
def check_8070c128766c_3 := floorMet 11
theorem rule_8070c128766c_3 (actual : Nat) : check_8070c128766c_3 actual = true ↔ 11 - actual = 0 :=
  floor_gap 11 actual
example : (check_8070c128766c_3 10, check_8070c128766c_3 11, check_8070c128766c_3 12) = (false, true, true) := by decide

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文
第三十五条　违反本条例第三十二条规定，侵占人工影响天气作业场地，侵占、损毁、擅自移动人工影响天气设施、设备，扰乱实施人工影响天气作业秩序的，由旗县级以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处5万元以下的罚款；造成损失的，依法承担赔偿责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「5万元以下的罚款」
-/
def check_7472505594c4_35 := ceilingMet 5000000
theorem rule_7472505594c4_35 (actual : Nat) : check_7472505594c4_35 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_7472505594c4_35 4999999, check_7472505594c4_35 5000000, check_7472505594c4_35 5000001) = (true, true, false) := by decide

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文
第十条　代表提出建议、批评和意见，可以个人提出，也可联名提出或者以代表团名义提出。
代表联名提出的建议、批评和意见，应当有一名领衔代表，参加联名的代表应当确认所提建议、批评和意见的内容能够真实表达自己意愿。以代表团名义提出的建议、批评和意见，应当经代表团半数以上代表同意，并由该代表团负责人签署。
代表在自治区人民代表大会会议期间和闭会期间，通过自治区人大代表履职平台提交建议、批评和意见。
比例下限 · 「半数以上」
-/
def check_9fc243516b90_10 := fractionMin 1 2
theorem rule_9fc243516b90_10 (total part : Nat) :
    check_9fc243516b90_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_9fc243516b90_10 2 0, check_9fc243516b90_10 2 1, check_9fc243516b90_10 2 2, check_9fc243516b90_10 0 0, check_9fc243516b90_10 2 3) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文
第十二条　代表团提出议案，应当经过代表团全体会议充分讨论，由代表团全体代表的过半数通过，并由代表团负责人签署。
代表联名提出议案，领衔代表应当向参加联名附议的代表分别提供议案文本，经附议人审阅同意后，再签名附议。
过半数 · 「过半数」
-/
def check_6e1a6b7767d7_12 := moreThanHalf
theorem rule_6e1a6b7767d7_12 (total yes : Nat) :
    check_6e1a6b7767d7_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6e1a6b7767d7_12 6 3, check_6e1a6b7767d7_12 6 4, check_6e1a6b7767d7_12 5 3, check_6e1a6b7767d7_12 5 6, check_6e1a6b7767d7_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文
第十八条　议案审查委员会会议应当在议案截止时间后的两天内召开，会议由主任委员召集并主持，主任委员因故不能出席会议的，可以委托副主任委员召集并主持会议。
议案审查委员会会议有三分之二以上组成人员出席始得举行。议案审查委员会对代表议案的审查处理意见，需经半数以上组成人员同意。
比例下限 · 「半数以上」
-/
def check_6e1a6b7767d7_18 := fractionMin 1 2
theorem rule_6e1a6b7767d7_18 (total part : Nat) :
    check_6e1a6b7767d7_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_6e1a6b7767d7_18 2 0, check_6e1a6b7767d7_18 2 1, check_6e1a6b7767d7_18 2 2, check_6e1a6b7767d7_18 0 0, check_6e1a6b7767d7_18 2 3) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文
第二十六条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_da16ed88b4cb_26 := moreThanHalf
theorem rule_da16ed88b4cb_26 (total yes : Nat) :
    check_da16ed88b4cb_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_da16ed88b4cb_26 6 3, check_da16ed88b4cb_26 6 4, check_da16ed88b4cb_26 5 3, check_da16ed88b4cb_26 5 6, check_da16ed88b4cb_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文
第四十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_da16ed88b4cb_41 := floorMet 30
theorem rule_da16ed88b4cb_41 (actual : Nat) : check_da16ed88b4cb_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_da16ed88b4cb_41 29, check_da16ed88b4cb_41 30, check_da16ed88b4cb_41 31) = (false, true, true) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文
第四十六条　地方性法规草案表决稿和修改地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
常务委员会会议表决地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_da16ed88b4cb_46 := moreThanHalf
theorem rule_da16ed88b4cb_46 (total yes : Nat) :
    check_da16ed88b4cb_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_da16ed88b4cb_46 6 3, check_da16ed88b4cb_46 6 4, check_da16ed88b4cb_46 5 3, check_da16ed88b4cb_46 5 6, check_da16ed88b4cb_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文
第五十九条　常务委员会会议表决关于批准地方性法规、自治条例和单行条例的决议草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_da16ed88b4cb_59 := moreThanHalf
theorem rule_da16ed88b4cb_59 (total yes : Nat) :
    check_da16ed88b4cb_59 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_da16ed88b4cb_59 6 3, check_da16ed88b4cb_59 6 4, check_da16ed88b4cb_59 5 3, check_da16ed88b4cb_59 5 6, check_da16ed88b4cb_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文
第六十九条　地方性法规、自治条例和单行条例解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_da16ed88b4cb_69 := moreThanHalf
theorem rule_da16ed88b4cb_69 (total yes : Nat) :
    check_da16ed88b4cb_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_da16ed88b4cb_69 6 3, check_da16ed88b4cb_69 6 4, check_da16ed88b4cb_69 5 3, check_da16ed88b4cb_69 5 6, check_da16ed88b4cb_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文
第二十四条　常务委员会会议每两个月至少举行一次。
常务委员会会议由主任召集并主持。主任可以委托副主任主持会议。
常务委员会会议必须有常务委员会全体组成人员的过半数出席，才能举行。
过半数 · 「过半数」
-/
def check_3f6593e7d9cb_24 := moreThanHalf
theorem rule_3f6593e7d9cb_24 (total yes : Nat) :
    check_3f6593e7d9cb_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3f6593e7d9cb_24 6 3, check_3f6593e7d9cb_24 6 4, check_3f6593e7d9cb_24 5 3, check_3f6593e7d9cb_24 5 6, check_3f6593e7d9cb_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文
第三十一条　常务委员会表决议案，采用无记名方式、举手方式或者其他方式，以全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_3f6593e7d9cb_31 := moreThanHalf
theorem rule_3f6593e7d9cb_31 (total yes : Nat) :
    check_3f6593e7d9cb_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3f6593e7d9cb_31 6 3, check_3f6593e7d9cb_31 6 4, check_3f6593e7d9cb_31 5 3, check_3f6593e7d9cb_31 5 6, check_3f6593e7d9cb_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文
第六条　自治区人民代表大会会议必须有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_f3c0ede61e6b_6 := fractionMin 2 3
theorem rule_f3c0ede61e6b_6 (total part : Nat) :
    check_f3c0ede61e6b_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f3c0ede61e6b_6 3 1, check_f3c0ede61e6b_6 3 2, check_f3c0ede61e6b_6 3 3, check_f3c0ede61e6b_6 0 0, check_f3c0ede61e6b_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文
第十五条　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
以代表团名义提出的议案、质询案，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f3c0ede61e6b_15 := moreThanHalf
theorem rule_f3c0ede61e6b_15 (total yes : Nat) :
    check_f3c0ede61e6b_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3c0ede61e6b_15 6 3, check_f3c0ede61e6b_15 6 4, check_f3c0ede61e6b_15 5 3, check_f3c0ede61e6b_15 5 6, check_f3c0ede61e6b_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文
第十六条　主席团主持自治区人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_f3c0ede61e6b_16 := moreThanHalf
theorem rule_f3c0ede61e6b_16 (total yes : Nat) :
    check_f3c0ede61e6b_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3c0ede61e6b_16 6 3, check_f3c0ede61e6b_16 6 4, check_f3c0ede61e6b_16 5 3, check_f3c0ede61e6b_16 5 6, check_f3c0ede61e6b_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文
第四十六条　自治区人民代表大会常务委员会主任、秘书长，自治区主席，自治区监察委员会主任，自治区高级人民法院院长，自治区人民检察院检察长的候选人数一般应多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。自治区人民代表大会常务委员会副主任，自治区副主席的候选人数应比应选人数多一至三人，自治区人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一，进行差额选举。
自治区出席全国人民代表大会代表候选人的名额，应多于应选代表名额五分之一至二分之一，进行差额选举。
在选举自治区出席全国人民代表大会代表和自治区人民代表大会换届选举本级国家机关领导人员时，提名、酝酿候选人的时间均不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_f3c0ede61e6b_46 := floorMet 2
theorem rule_f3c0ede61e6b_46 (actual : Nat) : check_f3c0ede61e6b_46 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f3c0ede61e6b_46 1, check_f3c0ede61e6b_46 2, check_f3c0ede61e6b_46 3) = (false, true, true) := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文
第六十四条　有关机关和组织对代表提出的建议、批评和意见，应当自交办之日起三个月内，至迟不超过六个月，答复代表，并抄送自治区人民代表大会常务委员会代表工作机构。
数量上限 · 「不超过六个月」
-/
def check_f3c0ede61e6b_64 := ceilingMet 6
theorem rule_f3c0ede61e6b_64 (actual : Nat) : check_f3c0ede61e6b_64 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f3c0ede61e6b_64 5, check_f3c0ede61e6b_64 6, check_f3c0ede61e6b_64 7) = (true, true, false) := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文
第七十三条　自治区人民代表大会全体会议表决议案、罢免案，以全体代表的过半数通过。
表决结果，由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_f3c0ede61e6b_73 := moreThanHalf
theorem rule_f3c0ede61e6b_73 (total yes : Nat) :
    check_f3c0ede61e6b_73 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f3c0ede61e6b_73 6 3, check_f3c0ede61e6b_73 6 4, check_f3c0ede61e6b_73 5 3, check_f3c0ede61e6b_73 5 6, check_f3c0ede61e6b_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文
第十条　价格监督检查机构进行监督检查时，价格行政执法人员不得少于两人，并出示行政执法证件，着装规范，佩戴统一标志。
价格行政执法人员与当事人有利害关系的，应当回避。
数量下限 · 「不得少于两人」
-/
def check_b691a735d832_10 := floorMet 2
theorem rule_b691a735d832_10 (actual : Nat) : check_b691a735d832_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b691a735d832_10 1, check_b691a735d832_10 2, check_b691a735d832_10 3) = (false, true, true) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第九条　职工一方协商代表由工会提名，并经职工代表大会或者职工大会确认，也可以由工会组织职工推选，经公示后产生；未建立工会的企业，职工一方协商代表由职工或者上级工会指导职工推举产生，并须得到半数以上职工的同意；企业一方协商代表由企业法定代表人确定。
工会工作人员不得担任企业方的协商代表；企业负责人、出资人、人力资源部门负责人不得担任职工方的协商代表。
比例下限 · 「半数以上」
-/
def check_4a1dbb6d9782_9 := fractionMin 1 2
theorem rule_4a1dbb6d9782_9 (total part : Nat) :
    check_4a1dbb6d9782_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_4a1dbb6d9782_9 2 0, check_4a1dbb6d9782_9 2 1, check_4a1dbb6d9782_9 2 2, check_4a1dbb6d9782_9 0 0, check_4a1dbb6d9782_9 2 3) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第二十七条　工资集体协商双方达成一致意见后，由企业方在七日内制作工资集体合同草案。
工资集体合同草案应当提交职工代表大会或者职工大会讨论通过。讨论工资集体合同草案应当有三分之二以上职工代表或者职工出席，且须经全体职工代表半数以上或者全体职工半数以上同意方获通过。获得通过的工资集体合同，由双方首席代表签字盖章。
工资集体合同草案未获通过的，由协商双方重新协商修改后，在三十日内再次提交职工代表大会或者职工大会讨论通过。
比例下限 · 「三分之二以上」
-/
def check_4a1dbb6d9782_27 := fractionMin 2 3
theorem rule_4a1dbb6d9782_27 (total part : Nat) :
    check_4a1dbb6d9782_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_4a1dbb6d9782_27 3 1, check_4a1dbb6d9782_27 3 2, check_4a1dbb6d9782_27 3 3, check_4a1dbb6d9782_27 0 0, check_4a1dbb6d9782_27 3 4) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文
第十条　职工代表大会的代表名额，按照下列规定确定：
（一）职工不足一百人的企业召开职工代表大会的，代表名额不得少于三十名；
（二）职工一百人以上一千人以下的企业，代表名额以四十名为基数，职工每超过一百人，代表名额增加七名；
（三）职工一千人以上五千人以下的企业，代表名额以一百名为基数，职工每超过一千人，代表名额增加二十五名；
（四）职工超过五千人的企业，代表名额不得少于二百名。
在职工代表大会届期内，职工人数有明显变化的，代表名额应当按照前款规定作出调整，并由企业工会报上一级工会备案。
职工代表大会代表中，企业董事会成员、执行董事、中高级管理人员不得超过代表总名额的百分之二十；一线职工比例应当在百分之五十以上；女职工代表比例应当与女职工人数所占比例相适应；劳务派遣用工较多的，职工代表中应当有劳务派遣职工。
数量下限 · 「不得少于三十名」
-/
def check_29dc5e47fe27_10 := floorMet 30
theorem rule_29dc5e47fe27_10 (actual : Nat) : check_29dc5e47fe27_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_29dc5e47fe27_10 29, check_29dc5e47fe27_10 30, check_29dc5e47fe27_10 31) = (false, true, true) := by decide

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文
第十一条　职工代表大会每届任期为三年至五年，具体任期由职工代表大会根据本单位的实际情况确定。
职工代表大会每年至少召开一次，每次会议应当有三分之二以上职工代表出席。
比例下限 · 「三分之二以上」
-/
def check_29dc5e47fe27_11 := fractionMin 2 3
theorem rule_29dc5e47fe27_11 (total part : Nat) :
    check_29dc5e47fe27_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_29dc5e47fe27_11 3 1, check_29dc5e47fe27_11 3 2, check_29dc5e47fe27_11 3 3, check_29dc5e47fe27_11 0 0, check_29dc5e47fe27_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文
第十二条　企业工会在职工代表大会召开前，应当向职工征求议题和议案的意见，形成正式议题和议案。
职工代表大会选举和作出重要决议、决定，应当采用无记名投票方式，经全体职工代表过半数同意方可通过。
职工代表大会结束后，应当向全体职工公布审议事项和表决结果，并将落实情况纳入职工代表监督机制内容。
过半数 · 「过半数」
-/
def check_29dc5e47fe27_12 := moreThanHalf
theorem rule_29dc5e47fe27_12 (total yes : Nat) :
    check_29dc5e47fe27_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_29dc5e47fe27_12 6 3, check_29dc5e47fe27_12 6 4, check_29dc5e47fe27_12 5 3, check_29dc5e47fe27_12 5 6, check_29dc5e47fe27_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第十二条　协商代表每方为三至九名，双方人数对等，并各自确定首席代表。建立工会的企业，职工一方协商代表由工会提名，并经职工代表大会或者职工大会确认，首席代表由工会主席担任或者工会主席委托职工协商代表担任，委托他人的，应当签署委托书。
尚未建立工会的企业，职工一方协商代表由职工或者上一级工会组织指导职工推举产生，并须得到企业半数以上职工的同意。
企业中女职工和残疾职工较多的，职工协商代表中应当有女职工和残疾职工代表。
企业一方协商代表由企业确定，其首席代表由企业法定代表人担任或者委托其他管理人员担任，委托他人的，应当签署委托书。
比例下限 · 「半数以上」
-/
def check_71cb23cbecdd_12 := fractionMin 1 2
theorem rule_71cb23cbecdd_12 (total part : Nat) :
    check_71cb23cbecdd_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_71cb23cbecdd_12 2 0, check_71cb23cbecdd_12 2 1, check_71cb23cbecdd_12 2 2, check_71cb23cbecdd_12 0 0, check_71cb23cbecdd_12 2 3) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第十六条　协商达成一致意见的集体合同草案，应当提交职工代表大会或者职工大会讨论、表决，获得职工代表或者全体职工过半数同意的方为通过。获得通过的集体合同，由双方首席代表签字；未获通过的，双方代表应当重新协商修改，再次提交职工代表大会或者职工大会讨论表决。
平等协商未达成一致或者协商出现意外情形时，可以中止协商，但中止期限最长不得超过六十日。
数量上限 · 「最长不得超过六十日」
-/
def check_71cb23cbecdd_16 := ceilingMet 60
theorem rule_71cb23cbecdd_16 (actual : Nat) : check_71cb23cbecdd_16 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_71cb23cbecdd_16 59, check_71cb23cbecdd_16 60, check_71cb23cbecdd_16 61) = (true, true, false) := by decide

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文
第十五条　研究开发机构、高等院校等事业单位应当通过协议定价、在技术市场上挂牌交易、拍卖等方式确定职务科技成果转化的价格。
采用协议定价方式确定转化价格的,研究开发机构、高等院校等事业单位应当通知科技成果完成人参与协商,并于协议签订前,在本单位公示拟交易的科技成果名称和交易价格,公示期不得少于十五日。
对协议定价拟交易的事项提出异议的,单位应当按照事先公开的异议处理程序和办法进行处理。
数量下限 · 「不得少于十五日」
-/
def check_f430d07044b0_15 := floorMet 15
theorem rule_f430d07044b0_15 (actual : Nat) : check_f430d07044b0_15 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_f430d07044b0_15 14, check_f430d07044b0_15 15, check_f430d07044b0_15 16) = (false, true, true) := by decide

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文
第三十一条　研究开发机构、高等院校等事业单位组织实施科技成果转化时，应当保障成果研发团队或者完成人的知情权，成果研发团队或者完成人应当配合实施科技成果转化。
研究开发机构、高等院校等事业单位拟转让或者放弃持有的科技成果的，应当提前一个月书面通知成果研发团队或者完成人，成果研发团队或者完成人在同等条件下享有优先受让权。
提前量 · 「提前一个月」
-/
def check_f430d07044b0_31 := leadDifference 1
theorem rule_f430d07044b0_31 (actual : Nat) : check_f430d07044b0_31 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_f430d07044b0_31 0, check_f430d07044b0_31 1, check_f430d07044b0_31 2) = (-1, 0, 1) := by decide

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文
第三十二条　研究开发机构、高等院校等事业单位将成果转移转化所获收益用于奖励对完成、转化职务科技成果做出重要贡献的人员，有合同约定的，按合同约定执行。合同未约定的，按照下列标准执行：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之七十的比例用于奖励；
（二）以职务科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之七十的比例用于奖励；
（三）自行实施或者与他人合作实施职务科技成果的，在实施转化成功投产后五年内，可以每年从实施该项科技成果的营业利润中提取不低于百分之十的比例用于奖励；
（四）承担科技成果转化的技术转移机构工作人员和管理人员获得奖励的份额不低于奖励总额的百分之五。
前款所称净收入是指技术合同的实际成交额扣除交易的直接成本和税金后的余值，其中前期项目研发投入不列入成本。
比例下限 · 「不低于百分之十」
-/
def check_f430d07044b0_32 := fractionMin 10 100
theorem rule_f430d07044b0_32 (total part : Nat) :
    check_f430d07044b0_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_f430d07044b0_32 100 9, check_f430d07044b0_32 100 10, check_f430d07044b0_32 100 11, check_f430d07044b0_32 0 0, check_f430d07044b0_32 100 101) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文
第四十条　违反本条例的规定，科技成果转化专业服务机构及其从业人员故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由旗县级以上人民政府有关部门责令改正，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以十万元以下的罚款；情节严重的，由市场监督管理部门依法吊销营业执照；造成他人经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_f430d07044b0_40 := scaledBand 1 3
theorem rule_f430d07044b0_40 (base paid : Nat) :
    check_f430d07044b0_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_f430d07044b0_40 101 100, check_f430d07044b0_40 101 101, check_f430d07044b0_40 101 303, check_f430d07044b0_40 101 304, check_f430d07044b0_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文
第四十一条　违反本条例的规定，在科技成果转化活动中骗取奖励、报酬和荣誉称号、诈骗钱财、非法牟利的，由旗县级以上人民政府有关部门依照规定取消该奖励、报酬和荣誉称号，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_f430d07044b0_41 := scaledBand 1 3
theorem rule_f430d07044b0_41 (base paid : Nat) :
    check_f430d07044b0_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_f430d07044b0_41 101 100, check_f430d07044b0_41 101 101, check_f430d07044b0_41 101 303, check_f430d07044b0_41 101 304, check_f430d07044b0_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文
第四十五条　公共体育场馆设施应当免费或者低收费向社会开放。每周开放时间应当不少于35小时，全年开放时间应当不少于330天。公休日、法定节假日、学校寒暑假期间应当延长开放时间。体育场馆附属户外公共区域以及户外健身器材应当全天免费开放。
学校体育场馆课余时间应当向学生开放，公休日、法定节假日和学校寒暑假期间应当向社会开放。
体育场馆等健身场所的水、电、气、热价格按照不高于一般工业标准执行。
数量下限 · 「不少于35小时」
-/
def check_1ed447b22618_45 := floorMet 35
theorem rule_1ed447b22618_45 (actual : Nat) : check_1ed447b22618_45 actual = true ↔ 35 - actual = 0 :=
  floor_gap 35 actual
example : (check_1ed447b22618_45 34, check_1ed447b22618_45 35, check_1ed447b22618_45 36) = (false, true, true) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文
第二十条　信息主体的失信信息、风险提示信息公示期限最长不超过三年。
公示期限自涉及失信行为的行政处罚决定生效或者失信行为被认定之日起计算。
法律、法规对公共信用信息的公示期限另有规定的，从其规定。
数量上限 · 「不超过三年」
-/
def check_d3c87271b1e8_20 := ceilingMet 3
theorem rule_d3c87271b1e8_20 (actual : Nat) : check_d3c87271b1e8_20 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d3c87271b1e8_20 2, check_d3c87271b1e8_20 3, check_d3c87271b1e8_20 4) = (true, true, false) := by decide

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文
第十五条　公共图书馆每周应当开放时间：
（一）内蒙古自治区图书馆不少于72小时；
（二）盟行政公署、设区的市人民政府设立的公共图书馆不少于63小时；
（三）旗县级人民政府设立的公共图书馆不少于56小时；
（四）苏木乡镇、街道综合文化站以及嘎查村、社区图书室不少于42小时。
公共图书馆应当根据公众需求，推行错时开放。
公共图书馆在公休日和国家法定节假日应当正常开放。
数量下限 · 「不少于72小时」
-/
def check_f58708f0fc6f_15 := floorMet 72
theorem rule_f58708f0fc6f_15 (actual : Nat) : check_f58708f0fc6f_15 actual = true ↔ 72 - actual = 0 :=
  floor_gap 72 actual
example : (check_f58708f0fc6f_15 71, check_f58708f0fc6f_15 72, check_f58708f0fc6f_15 73) = (false, true, true) := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文
第二十一条　具有刑事侦查权和具有突发公共事件事故调查权的国家机关，其工作人员依法履行职务时可以查看、复制、使用技防系统采集的相关信息。查看、复制、使用采获信息时应当遵守下列规定：
(一)工作人员不得少于两人；
(二)出示单位证明和工作证件；
(三)向技防系统使用单位履行相关登记手续；
(四)获取的信息只限于执行职务需要范围，并承担保密义务。
数量下限 · 「不得少于两人」
-/
def check_6747831494dc_21 := floorMet 2
theorem rule_6747831494dc_21 (actual : Nat) : check_6747831494dc_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6747831494dc_21 1, check_6747831494dc_21 2, check_6747831494dc_21 3) = (false, true, true) := by decide

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文
第八条　职工董事、职工监事候选人可以由公司工会根据自荐、推荐情况，听取职工意见后提名，也可以由三分之一以上的职工代表或者十分之一以上的职工共同推举提名，或者由职工代表大会联席会议提名。候选人名单，由公司工会与公司经理层协商一致，报同级党组织或者上一级工会，并经不少于五个工作日的公示无异议后确定。
职工董事、职工监事经职工代表大会、职工大会或者其他形式民主选举，获得全体职工代表或者全体职工的半数以上赞成票始得当选，并报上一级工会备案，进行任前公告。
职工董事、职工监事应当以无记名投票的方式差额或者等额选举产生。
数量下限 · 「不少于五个工作日」
-/
def check_71d722be9832_8 := floorMet 5
theorem rule_71d722be9832_8 (actual : Nat) : check_71d722be9832_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_71d722be9832_8 4, check_71d722be9832_8 5, check_71d722be9832_8 6) = (false, true, true) := by decide

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文
第九条　职工董事、职工监事的任期与其他董事、监事的任期相同，任期届满，连选可以连任。
职工董事每届任期不得超过三年，职工监事每届任期为三年。
数量上限 · 「不得超过三年」
-/
def check_71d722be9832_9 := ceilingMet 3
theorem rule_71d722be9832_9 (actual : Nat) : check_71d722be9832_9 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_71d722be9832_9 2, check_71d722be9832_9 3, check_71d722be9832_9 4) = (true, true, false) := by decide

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文
第十一条　职工董事、职工监事不履行职责或者有严重过错的，经三分之一以上的职工代表或者十分之一以上的职工提议，可以通过职工代表大会、职工大会或者其他民主形式进行罢免；非经职工代表大会、职工大会或者其他民主形式的应当参加人员的过半数通过，不得罢免。
过半数 · 「过半数」
-/
def check_71d722be9832_11 := moreThanHalf
theorem rule_71d722be9832_11 (total yes : Nat) :
    check_71d722be9832_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_71d722be9832_11 6 3, check_71d722be9832_11 6 4, check_71d722be9832_11 5 3, check_71d722be9832_11 5 6, check_71d722be9832_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文
第十二条　职工董事、职工监事出缺时，由公司工会依照本条例第八条的规定及时提出替补人选，提请职工代表大会、职工大会或者其他形式民主选举产生。空缺时间一般不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_71d722be9832_12 := ceilingMet 3
theorem rule_71d722be9832_12 (actual : Nat) : check_71d722be9832_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_71d722be9832_12 2, check_71d722be9832_12 3, check_71d722be9832_12 4) = (true, true, false) := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文
第二十一条　应聘辅警应当具备下列基本条件：
（一）拥护中国共产党领导和社会主义制度，践行铸牢中华民族共同体意识，具有良好的政治素质，遵守宪法和法律法规，尊重社会公德；
（二）年满十八周岁的中华人民共和国公民；
（三）具有大学专科以上学历。对于退役军人、退出国家综合性消防救援队伍的救援人员、专门技能等特殊岗位或者特殊人员，经盟行政公署、设区的市以上人民政府批准可以放宽到高中或者中专学历；
（四）具有履行职责所需要的身心素质和工作能力；
（五）符合招聘岗位需要的其他条件。
年满周岁 · 「年满十八周岁」
-/
def check_44d81e1be872_21 := floorMet 18
theorem rule_44d81e1be872_21 (actual : Nat) : check_44d81e1be872_21 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_44d81e1be872_21 17, check_44d81e1be872_21 18, check_44d81e1be872_21 19) = (false, true, true) := by decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文
第十条　新建村镇、开发区、学校和货物集散地、大型商业网点、农贸市场等公共场所，与公路建筑控制区边界外缘的距离应当符合下列标准，并尽可能在公路一侧建设：
（一）国道、省道不少于50米；
（二）县道、乡道不少于20米。
数量下限 · 「不少于50米」
-/
def check_4efbf2d4673e_10 := floorMet 50
theorem rule_4efbf2d4673e_10 (actual : Nat) : check_4efbf2d4673e_10 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_4efbf2d4673e_10 49, check_4efbf2d4673e_10 50, check_4efbf2d4673e_10 51) = (false, true, true) := by decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文
第二十五条　公路建筑控制区的范围，自公路用地外缘起，国道不少于20米，省道不少于15米，县道不少于10米，乡道不少于5米。
数量下限 · 「不少于20米」
-/
def check_4efbf2d4673e_25 := floorMet 20
theorem rule_4efbf2d4673e_25 (actual : Nat) : check_4efbf2d4673e_25 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_4efbf2d4673e_25 19, check_4efbf2d4673e_25 20, check_4efbf2d4673e_25 21) = (false, true, true) := by decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文
第三十条　在公路上增设平面交叉道口，应当符合国家规定的技术标准，并修建自公路路面边缘起不少于30米的沥青或者混凝土路面；影响公路排水畅通的应当修建相应的排水设施。
数量下限 · 「不少于30米」
-/
def check_4efbf2d4673e_30 := floorMet 30
theorem rule_4efbf2d4673e_30 (actual : Nat) : check_4efbf2d4673e_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4efbf2d4673e_30 29, check_4efbf2d4673e_30 30, check_4efbf2d4673e_30 31) = (false, true, true) := by decide

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文
第七十五条　违反本条例第十二条第一款规定，未按照规定建设配套养老服务设施并无偿交付使用的，由旗县级以上人民政府住房和城乡建设部门责令限期改正；逾期不改正的，处配套养老服务设施建设工程造价二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_91f81fe3da07_75 := scaledBand 2 5
theorem rule_91f81fe3da07_75 (base paid : Nat) :
    check_91f81fe3da07_75 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_91f81fe3da07_75 101 201, check_91f81fe3da07_75 101 202, check_91f81fe3da07_75 101 505, check_91f81fe3da07_75 101 506, check_91f81fe3da07_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文
第三十二条　违反本条例第十四条规定，由旗县级以上人民政府水行政主管部门责令停止使用，限期改正，并可以处2万元以下罚款。
罚款上限 · 「2万元以下罚款」
-/
def check_39abc3102604_32 := ceilingMet 2000000
theorem rule_39abc3102604_32 (actual : Nat) : check_39abc3102604_32 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_39abc3102604_32 1999999, check_39abc3102604_32 2000000, check_39abc3102604_32 2000001) = (true, true, false) := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文
第三十条　种子生产经营者应当建立规范的生产经营档案，每一批次的种子生产经营档案保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_f5708e579131_30 := floorMet 5
theorem rule_f5708e579131_30 (actual : Nat) : check_f5708e579131_30 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f5708e579131_30 4, check_f5708e579131_30 5, check_f5708e579131_30 6) = (false, true, true) := by decide

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文
第三十三条　农村牧区公路两侧自边沟（截水沟、坡脚护坡道）外缘起不少于1米的范围为公路用地；自公路用地外缘起，按照县道不少于10米、乡道不少于5米、村道不少于3米的标准划定公路建筑控制区。
数量下限 · 「不少于1米」
-/
def check_96b796410faf_33 := floorMet 1
theorem rule_96b796410faf_33 (actual : Nat) : check_96b796410faf_33 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_96b796410faf_33 0, check_96b796410faf_33 1, check_96b796410faf_33 2) = (false, true, true) := by decide

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文
第五十七条　违反本条例第三十四条第一款第一项至第五项规定，未经同意擅自进行涉及村道施工活动的，由旗县级人民政府交通运输主管部门责令改正，可以处3万元以下的罚款。
违反本条例第三十四条第一款第六项规定，未经同意擅自进行涉及村道施工活动的，由旗县级人民政府交通运输主管部门责令限期拆除，可以处5万元以下的罚款。
违反本条例第三十四条第一款第七项规定，未经同意擅自进行涉及村道施工活动的，由旗县级人民政府交通运输主管部门责令改正，并处5万元以下的罚款。
罚款上限 · 「3万元以下的罚款」
-/
def check_96b796410faf_57 := ceilingMet 3000000
theorem rule_96b796410faf_57 (actual : Nat) : check_96b796410faf_57 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_96b796410faf_57 2999999, check_96b796410faf_57 3000000, check_96b796410faf_57 3000001) = (true, true, false) := by decide

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文
第二十条　供水单位应当定期对供水设施进行检查维修，保证供水设施正常运转。
供水单位因工程施工、设备维修等原因确需临时停止供水的，供水单位应当提前24小时向社会公告或者书面通知用户，并严格控制停水时长和范围；停止供水影响较大的，应当报经供水主管部门批准，并采取提供临时供水等措施，保障居民基本生活用水。
因自然灾害或者事故灾难等紧急情况，不能依照前款规定提前通知用户的，供水单位应当在抢修的同时通知用户，并向供水主管部门报告。
临时停止供水可能影响消防灭火救援的，供水单位应当提前通知当地消防救援机构。
提前量 · 「提前24小时」
-/
def check_0448ab8b6778_20 := leadDifference 24
theorem rule_0448ab8b6778_20 (actual : Nat) : check_0448ab8b6778_20 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_0448ab8b6778_20 23, check_0448ab8b6778_20 24, check_0448ab8b6778_20 25) = (-1, 0, 1) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第三十八条　司法鉴定意见书出具后，发现有下列情形之一的，司法鉴定机构可以进行补正：
（一）图像、谱图、表格不清晰的；
（二）签名、盖章或者编号不符合制作要求的；
（三）文字表达有瑕疵或者错别字，但是不影响鉴定意见的。
补正应当在原司法鉴定意见书上进行，由至少一名原司法鉴定人在补正处签名。必要时，可以出具司法鉴定意见补正书。
原司法鉴定人被注销登记或者变更执业机构、无法取得联系的，由司法鉴定机构书面说明情况，另行指定符合条件的司法鉴定人进行补正。
对司法鉴定意见书进行补正，不得改变司法鉴定意见的原意。
数量下限 · 「至少一名」
-/
def check_0db48b5bed72_38 := floorMet 1
theorem rule_0db48b5bed72_38 (actual : Nat) : check_0db48b5bed72_38 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_0db48b5bed72_38 0, check_0db48b5bed72_38 1, check_0db48b5bed72_38 2) = (false, true, true) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第五十二条　违反本条例规定，未经依法登记从事司法鉴定业务的，由自治区人民政府司法行政部门责令停止违法活动，没收违法所得，并处违法所得一倍以上三倍以下罚款；没有违法所得的，处3万元以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_0db48b5bed72_52 := scaledBand 1 3
theorem rule_0db48b5bed72_52 (base paid : Nat) :
    check_0db48b5bed72_52 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0db48b5bed72_52 101 100, check_0db48b5bed72_52 101 101, check_0db48b5bed72_52 101 303, check_0db48b5bed72_52 101 304, check_0db48b5bed72_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文
第十九条　法律、法规实施主管机关应当在收到执法检查报告及审议意见的两个月内，将研究处理情况由其办事机构送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见后，向常务委员会提出报告。特殊情况时，经主任会议决定，可以延长报告研究处理情况的时间，最长不得超过三个月。
数量上限 · 「最长不得超过三个月」
-/
def check_1c0ce60d7837_19 := ceilingMet 3
theorem rule_1c0ce60d7837_19 (actual : Nat) : check_1c0ce60d7837_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_1c0ce60d7837_19 2, check_1c0ce60d7837_19 3, check_1c0ce60d7837_19 4) = (true, true, false) := by decide

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文
第三十三条　由选民直接选举人民代表大会代表的，代表候选人由各选区选民和各政党、各人民团体提名推荐。选举委员会汇总后，将代表候选人名单及代表候选人的基本情况在选举日的十五日以前公布，并交各该选区的选民小组讨论、协商，确定正式代表候选人名单。如果所提代表候选人的人数超过本细则第三十二条规定的最高差额比例，由选举委员会交各该选区的选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单；对正式代表候选人不能形成较为一致意见的，进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。正式代表候选人名单以及代表候选人的基本情况应当在选举日的七日以前公布。
旗县级以上各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。各该级人民代表大会主席团将依法提出的代表候选人名单及代表候选人的基本情况印发全体代表，由全体代表酝酿、讨论。如果所提代表候选人的人数符合本细则第三十二条规定的差额比例，直接进行投票选举。如果所提代表候选人的人数超过本细则第三十二条规定的最高差额比例，进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法，根据本细则确定的具体差额比例，确定正式代表候选人名单，进行投票选举。代表候选人不限于各该级人民代表大会的代表。
数量下限 · 「不得少于两天」
-/
def check_7af522fa468a_33 := floorMet 2
theorem rule_7af522fa468a_33 (actual : Nat) : check_7af522fa468a_33 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7af522fa468a_33 1, check_7af522fa468a_33 2, check_7af522fa468a_33 3) = (false, true, true) := by decide

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文
第四十四条　选民如果在选举期间外出，经选举委员会同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_7af522fa468a_44 := ceilingMet 3
theorem rule_7af522fa468a_44 (actual : Nat) : check_7af522fa468a_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_7af522fa468a_44 2, check_7af522fa468a_44 3, check_7af522fa468a_44 4) = (true, true, false) := by decide

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文
第十八条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，旗县级以上人民政府或者其指定的相关部门对可能产生噪声影响的活动，作出时间和区域的限制性规定，并提前三日向社会公告。
如遇有抢修、抢险、应急作业等紧急情况的，应当采取有效防护措施，防止噪声污染，并向作出限制性规定的部门报告。
提前量 · 「提前三日」
-/
def check_66d365ca3cf3_18 := leadDifference 3
theorem rule_66d365ca3cf3_18 (actual : Nat) : check_66d365ca3cf3_18 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_66d365ca3cf3_18 2, check_66d365ca3cf3_18 3, check_66d365ca3cf3_18 4) = (-1, 0, 1) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文
第十一条　房屋征收范围确定后，不得在房屋征收范围内实施新建、扩建、改建房屋和改变房屋用途等不当增加补偿费用的行为，违反规定实施的，不予补偿。
房屋征收部门应当将前款所列事项书面通知住房和城乡建设、规划、国土资源、公安、工商行政管理、税务等有关部门，暂停办理相关手续。暂停办理的书面通知应当载明暂停期限，暂停期限最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_ffa789dfe62e_11 := ceilingMet 1
theorem rule_ffa789dfe62e_11 (actual : Nat) : check_ffa789dfe62e_11 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_ffa789dfe62e_11 0, check_ffa789dfe62e_11 1, check_ffa789dfe62e_11 2) = (true, true, false) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文
第十三条　房屋征收部门拟定征收补偿方案，报设区的市人民政府、旗县级人民政府。设区的市人民政府、旗县级人民政府应当组织有关部门对征收补偿方案进行论证后予以公布，并在房屋征收范围内张贴，通过政府门户网站或者报纸等媒体发布，征求公众意见，期限不得少于三十日。
征收补偿方案应当包括以下内容：
(一)房屋征收的目的、依据、范围；
(二)房屋征收补偿方式、补偿标准、安置地点、搬迁过渡方式、奖励办法等事项；
(三)搬迁期限、临时过渡期限和征收补偿签约期限；
(四)其他应当纳入补偿方案的内容。
房屋征收部门应当做好房屋征收与补偿的宣传、解释工作。
数量下限 · 「不得少于三十日」
-/
def check_ffa789dfe62e_13 := floorMet 30
theorem rule_ffa789dfe62e_13 (actual : Nat) : check_ffa789dfe62e_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ffa789dfe62e_13 29, check_ffa789dfe62e_13 30, check_ffa789dfe62e_13 31) = (false, true, true) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文
第三十二条　签订住宅房屋产权调换协议后，建设单位不得随意变更安置住房建筑面积。擅自更改面积超过补偿协议面积百分之三部分，被征收人无偿取得该面积的产权；低于补偿协议面积且不超过百分之三部分，征收部门按照征收决定公告之日类似新建商品住宅市场价格补偿被征收人；低于补偿协议面积且超过百分之三部分，征收部门按照征收决定公告之日类似新建商品住宅市场价格的二倍补偿被征收人。
类似新建商品住宅市场价格应当在产权调换协议中予以明确。
比例上限 · 「不超过百分之三」
-/
def check_ffa789dfe62e_32 := fractionMax 3 100
theorem rule_ffa789dfe62e_32 (total part : Nat) :
    check_ffa789dfe62e_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 3 * total = 0 :=
  fraction_max_excess 3 100 total part
example : (check_ffa789dfe62e_32 100 2, check_ffa789dfe62e_32 100 3, check_ffa789dfe62e_32 100 4, check_ffa789dfe62e_32 0 0, check_ffa789dfe62e_32 100 101) =
    (true, true, false, false, false) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文
第三十七条　房屋征收部门与被征收人在征收补偿方案确定的签约期限内达不成补偿协议，或者被征收房屋所有权人不明确的，由作出房屋征收决定的设区的市人民政府、旗县级人民政府按照征收补偿方案作出补偿决定，并在房屋征收范围内予以公告。补偿决定规定的搬迁期限不得少于十五日。
被征收人对补偿决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
数量下限 · 「不得少于十五日」
-/
def check_ffa789dfe62e_37 := floorMet 15
theorem rule_ffa789dfe62e_37 (actual : Nat) : check_ffa789dfe62e_37 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_ffa789dfe62e_37 14, check_ffa789dfe62e_37 15, check_ffa789dfe62e_37 16) = (false, true, true) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第十九条　自治区人民政府地方金融监督管理部门以及地方金融工作机构，依法对地方金融组织的业务活动及其风险状况实施现场检查，可以采取下列措施：
（一）询问地方金融组织的有关人员，要求对相关检查事项作出说明；
（二）调取、查阅、复制与检查事项有关的文件资料等；
（三）检查相关的数据管理系统及电子设备等；
（四）依法先行登记保存或者封存可能被转移、隐匿、灭失或者伪造的文件资料、电子设备等。
自治区人民政府地方金融监督管理部门、地方金融工作机构开展现场检查时，执法人员不得少于二人，应当出示行政执法证件和检查通知书。
地方金融组织及其工作人员应当积极配合自治区人民政府地方金融监督管理部门、地方金融工作机构的检查，如实说明有关情况并提供有关文件资料、电子设备等，不得拒绝、阻碍和隐瞒。
数量下限 · 「不得少于二人」
-/
def check_a9879d8c88d0_19 := floorMet 2
theorem rule_a9879d8c88d0_19 (actual : Nat) : check_a9879d8c88d0_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a9879d8c88d0_19 1, check_a9879d8c88d0_19 2, check_a9879d8c88d0_19 3) = (false, true, true) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第二十四条　城乡规划报送审批前，城乡规划组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告期限不得少于三十日。
城乡规划组织编制机关应当充分考虑专家和公众意见，并在报送审批的材料中附具意见采纳情况以及理由。
数量下限 · 「不得少于三十日」
-/
def check_cb61adabdd67_24 := floorMet 30
theorem rule_cb61adabdd67_24 (actual : Nat) : check_cb61adabdd67_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_cb61adabdd67_24 29, check_cb61adabdd67_24 30, check_cb61adabdd67_24 31) = (false, true, true) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第三十三条　未依法取得选址意见书或者选址意见书过期的，有关部门不得批准或者核准建设项目。
选址意见书有效期为一年。确需延期的，建设单位应当在期满前三十日内向核发机关提出申请，经批准可以延期一次，期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_cb61adabdd67_33 := ceilingMet 1
theorem rule_cb61adabdd67_33 (actual : Nat) : check_cb61adabdd67_33 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_cb61adabdd67_33 0, check_cb61adabdd67_33 1, check_cb61adabdd67_33 2) = (true, true, false) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第三十九条　规划条件书、建设用地规划许可证有效期为一年。确需延期的，建设单位应当在期满前三十日内向城乡规划主管部门提出申请，经批准可以延期一次，期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_cb61adabdd67_39 := ceilingMet 1
theorem rule_cb61adabdd67_39 (actual : Nat) : check_cb61adabdd67_39 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_cb61adabdd67_39 0, check_cb61adabdd67_39 1, check_cb61adabdd67_39 2) = (true, true, false) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第四十三条　建设工程规划许可证、乡村建设规划许可证有效期为二年。确需延期的，建设单位或者个人应当在期满前三十日内向城乡规划主管部门提出申请，经批准可以延期一次，期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_cb61adabdd67_43 := ceilingMet 1
theorem rule_cb61adabdd67_43 (actual : Nat) : check_cb61adabdd67_43 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_cb61adabdd67_43 0, check_cb61adabdd67_43 1, check_cb61adabdd67_43 2) = (true, true, false) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第四十七条　临时建设工程规划许可证的使用期限不得超过二年。确需延期的，建设单位或者个人应当在期满前三十日内向批准机关提出申请，经批准可以延期一次，期限不得超过一年。
数量上限 · 「不得超过二年」
-/
def check_cb61adabdd67_47 := ceilingMet 2
theorem rule_cb61adabdd67_47 (actual : Nat) : check_cb61adabdd67_47 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_cb61adabdd67_47 1, check_cb61adabdd67_47 2, check_cb61adabdd67_47 3) = (true, true, false) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第六十二条　城乡规划编制单位违反国家、自治区有关技术标准、规范、规定编制城乡规划或者违反规划条件编制修建性详细规划的，由所在地城市、旗县人民政府城乡规划主管部门责令限期改正，处以合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_cb61adabdd67_62 := scaledBand 1 2
theorem rule_cb61adabdd67_62 (base paid : Nat) :
    check_cb61adabdd67_62 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_cb61adabdd67_62 101 100, check_cb61adabdd67_62 101 101, check_cb61adabdd67_62 101 202, check_cb61adabdd67_62 101 203, check_cb61adabdd67_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第六十三条　工程设计单位违反规划条件编制建设工程设计方案和施工图的，由所在地城市、旗县人民政府城乡规划主管部门责令限期改正；情节严重的，处以合同约定的设计费的一倍以上二倍以下的罚款，并由原发证机关依法降低资质等级。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_cb61adabdd67_63 := scaledBand 1 2
theorem rule_cb61adabdd67_63 (base paid : Nat) :
    check_cb61adabdd67_63 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_cb61adabdd67_63 101 100, check_cb61adabdd67_63 101 101, check_cb61adabdd67_63 101 202, check_cb61adabdd67_63 101 203, check_cb61adabdd67_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第十四条　房地产开发项目应当建立资本金制度，资本金占项目总投资的比例不得低于百分之二十。
比例下限 · 「不得低于百分之二十」
-/
def check_d7887108c40f_14 := fractionMin 20 100
theorem rule_d7887108c40f_14 (total part : Nat) :
    check_d7887108c40f_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_d7887108c40f_14 100 19, check_d7887108c40f_14 100 20, check_d7887108c40f_14 100 21, check_d7887108c40f_14 0 0, check_d7887108c40f_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第二十一条　热源单位和供热单位在供热期内应当安全、稳定、连续、保质保量供热，不得擅自停止供热。
热源单位和供热单位进行年度供热设施检修应当避开供热期，并提前十五日通知相关热用户。
提前量 · 「提前十五日」
-/
def check_bf8296c44935_21 := leadDifference 15
theorem rule_bf8296c44935_21 (actual : Nat) : check_bf8296c44935_21 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_bf8296c44935_21 14, check_bf8296c44935_21 15, check_bf8296c44935_21 16) = (-1, 0, 1) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第五十四条　违反本条例规定，热用户有下列行为之一的，由供热行政主管部门责令限期改正；逾期未改正的，对个人处500元以下的罚款，对单位处5000元以下的罚款；造成损失的，依法承担赔偿责任：
（一）从供热设施中取用供热循环水的；
（二）未经供热单位同意，擅自增加供热面积或者改变用热性质的；
（三）在供热管道上安装管道泵等改变用热运行方式的；
（四）在停止用热期内擅自恢复用热的。
罚款上限 · 「500元以下的罚款」
-/
def check_bf8296c44935_54 := ceilingMet 50000
theorem rule_bf8296c44935_54 (actual : Nat) : check_bf8296c44935_54 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_bf8296c44935_54 49999, check_bf8296c44935_54 50000, check_bf8296c44935_54 50001) = (true, true, false) := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第五十四条　定点医疗机构、定点零售药店以欺诈、伪造证明材料或者其他手段骗取医疗保险基金的，由医疗保险行政部门责令退回骗取的医疗保险金，处以骗取金额二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_0900a18a86fb_54 := scaledBand 2 5
theorem rule_0900a18a86fb_54 (base paid : Nat) :
    check_0900a18a86fb_54 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_0900a18a86fb_54 101 201, check_0900a18a86fb_54 101 202, check_0900a18a86fb_54 101 505, check_0900a18a86fb_54 101 506, check_0900a18a86fb_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第五十六条　用人单位未按时足额缴纳医疗保险费的，由地税部门责令限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由地税部门处欠缴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_0900a18a86fb_56 := scaledBand 1 3
theorem rule_0900a18a86fb_56 (base paid : Nat) :
    check_0900a18a86fb_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0900a18a86fb_56 101 100, check_0900a18a86fb_56 101 101, check_0900a18a86fb_56 101 303, check_0900a18a86fb_56 101 304, check_0900a18a86fb_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第五十七条　参保人员有以下行为的，由医疗保险行政部门责令退回骗取的基本医疗保险基金，并处骗取金额二倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任：
（一）为他人非法获取基本医疗保险待遇提供便利；
（二）冒用他人社会保障卡或者伪造、变造社会保障卡、处方、病历等资料，非法获取基本医疗保险待遇；
（三）以牟利为目的变卖基本医疗保险基金支付的药品、医用材料等；
（四）其他骗取基本医疗保险待遇的行为。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_0900a18a86fb_57 := scaledBand 2 5
theorem rule_0900a18a86fb_57 (base paid : Nat) :
    check_0900a18a86fb_57 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_0900a18a86fb_57 101 201, check_0900a18a86fb_57 101 202, check_0900a18a86fb_57 101 505, check_0900a18a86fb_57 101 506, check_0900a18a86fb_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文
第五十三条　违反本条例规定，擅自移植城镇树木或者移植城镇树木未成活且未按要求补植树木的，责令限期改正；无法改正的，责令在规定地点补种移植株（丛）数五倍的树木，可以处所移植树木价值三倍以上五倍以下罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_06852a159302_53 := scaledBand 3 5
theorem rule_06852a159302_53 (base paid : Nat) :
    check_06852a159302_53 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_06852a159302_53 101 302, check_06852a159302_53 101 303, check_06852a159302_53 101 505, check_06852a159302_53 101 506, check_06852a159302_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文
第五十四条　违反本条例规定，擅自砍伐城镇树木的，责令停止侵害，限期在规定地点补植毁坏株（丛）数一倍以上五倍以下同等价值的树木，可以处毁坏树木价值五倍以上十倍以下罚款；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_06852a159302_54 := scaledBand 5 10
theorem rule_06852a159302_54 (base paid : Nat) :
    check_06852a159302_54 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_06852a159302_54 101 504, check_06852a159302_54 101 505, check_06852a159302_54 101 1010, check_06852a159302_54 101 1011, check_06852a159302_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文
第八条　基层综合行政执法人员应当参加资格认证统一培训，经考试合格后，取得行政执法资格。有关部门应当及时发放行政执法资格证件。
基层综合行政执法机构在进行调查或者进行检查时，除法律另有规定外，执法人员不得少于两人，并应当向当事人或者有关人员出示执法证件。
数量下限 · 「不得少于两人」
-/
def check_498c1b783817_8 := floorMet 2
theorem rule_498c1b783817_8 (actual : Nat) : check_498c1b783817_8 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_498c1b783817_8 1, check_498c1b783817_8 2, check_498c1b783817_8 3) = (false, true, true) := by decide

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文
第十六条　排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_d4b55fb3a4a9_16 := floorMet 5
theorem rule_d4b55fb3a4a9_16 (actual : Nat) : check_d4b55fb3a4a9_16 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d4b55fb3a4a9_16 4, check_d4b55fb3a4a9_16 5, check_d4b55fb3a4a9_16 6) = (false, true, true) := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第六十六条　人员密集场所违反本条例第三十七条规定的，责令限期改正，可以处5万元以下的罚款，对其直接负责的主管人员和其他直接责任人员可以处1万元以下的罚款；逾期未改正的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款上限 · 「5万元以下的罚款」
-/
def check_fafc701849f9_66 := ceilingMet 5000000
theorem rule_fafc701849f9_66 (actual : Nat) : check_fafc701849f9_66 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_fafc701849f9_66 4999999, check_fafc701849f9_66 5000000, check_fafc701849f9_66 5000001) = (true, true, false) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第二十三条　宗教活动场所的筹备设立期，由批准机关根据申请建设规模确定，寺观教堂一般不超过五年，其他固定宗教活动处所一般不超过二年。
宗教活动场所筹备设立事项，应当在筹备设立期内完成。未在筹备设立期完成的，报经筹备设立批准机关同意可以适当延长，延长期最长不得超过二年。
在筹备设立期或者经同意的延长期内未完成筹备设立事项的，筹备设立活动应当终止，并由提出申请的宗教团体负责做好善后事宜。
数量上限 · 「不超过五年」
-/
def check_2e018201071f_23 := ceilingMet 5
theorem rule_2e018201071f_23 (actual : Nat) : check_2e018201071f_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_2e018201071f_23 4, check_2e018201071f_23 5, check_2e018201071f_23 6) = (true, true, false) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第二十九条　信教公民需要进行经常性集体宗教活动，尚不具备条件申请设立宗教活动场所的，由信教公民代表向旗县级人民政府宗教事务部门提出申请，旗县级人民政府宗教事务部门征求所在地宗教团体和苏木乡镇人民政府、街道办事处意见后，可以为其指定临时活动地点。
临时活动地点有效期不得超过三年。期满后具备设立宗教活动场所条件的，应当按照本条例第二十一条至第二十四条的规定办理宗教活动场所设立审批手续。期满后仍不具备设立宗教活动场所条件且信教公民仍有进行经常性集体宗教活动需要的，应当重新申请。
在旗县级人民政府宗教事务部门指导下，所在地宗教团体和苏木乡镇人民政府、街道办事处对临时活动地点的活动进行监督管理。
数量上限 · 「不得超过三年」
-/
def check_2e018201071f_29 := ceilingMet 3
theorem rule_2e018201071f_29 (actual : Nat) : check_2e018201071f_29 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_2e018201071f_29 2, check_2e018201071f_29 3, check_2e018201071f_29 4) = (true, true, false) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第六十条　违反本条例规定，擅自设立宗教活动场所的，宗教活动场所已被撤销登记或者吊销登记证书仍然进行宗教活动的，或者擅自设立宗教院校的，由宗教事务部门会同有关部门予以取缔，有违法所得、非法财物的，没收违法所得和非法财物，违法所得无法确定的，处5万元以下的罚款；有违法房屋、构筑物的，由规划、建设等部门依法处理；有违反治安管理行为的，依法给予治安管理处罚。
违反本条例规定，非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点组织、举行宗教活动，接受宗教性捐赠的，由宗教事务部门会同公安、民政、建设、教育、文化和旅游等有关部门责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物，可以并处违法所得一倍以上三倍以下的罚款；违法所得无法确定的，处5万元以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_2e018201071f_60 := scaledBand 1 3
theorem rule_2e018201071f_60 (base paid : Nat) :
    check_2e018201071f_60 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2e018201071f_60 101 100, check_2e018201071f_60 101 101, check_2e018201071f_60 101 303, check_2e018201071f_60 101 304, check_2e018201071f_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文
第三十八条　城市新建民用建筑应当修建防空地下室而不建又拒不缴纳易地建设费的，由旗县级以上人民防空主管部门对当事人给予警告，责令限期修建或者缴纳易地建设费，并处建设单位十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_1ea174deb3c7_38 := ceilingMet 10000000
theorem rule_1ea174deb3c7_38 (actual : Nat) : check_1ea174deb3c7_38 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_1ea174deb3c7_38 9999999, check_1ea174deb3c7_38 10000000, check_1ea174deb3c7_38 10000001) = (true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文
第三十九条　违反本办法规定，进行影响人民防空工程安全使用或者降低人民防空工程防护能力的采石、挖沙、取土、修建地面建筑和埋设地下管线等作业的，由人民防空主管部门对当事人给予警告，并责令限期改正；造成损失的，依法赔偿，可以对个人并处5000元以下的罚款、对单位并处1万元至5万元的罚款。
罚款上限 · 「5000元以下的罚款」
-/
def check_1ea174deb3c7_39 := ceilingMet 500000
theorem rule_1ea174deb3c7_39 (actual : Nat) : check_1ea174deb3c7_39 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_1ea174deb3c7_39 499999, check_1ea174deb3c7_39 500000, check_1ea174deb3c7_39 500001) = (true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文
第二十六条　旗县级以上的各级人民代表大会代表，在本级或者下级人民代表大会常务委员会的协助下，可以按照便于组织和开展活动的原则，根据地域、领域等组成代表小组。代表小组应当推选出组长、副组长，负责组织代表开展活动。代表至少要参加一个代表小组，代表小组应当根据工作需要有计划地开展活动，一般每年不少于两次。
旗县级以上的各级人民代表大会代表，可以参加下级人民代表大会代表的代表小组活动。
数量下限 · 「不少于两次」
-/
def check_527de15b9cc5_26 := floorMet 2
theorem rule_527de15b9cc5_26 (actual : Nat) : check_527de15b9cc5_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_527de15b9cc5_26 1, check_527de15b9cc5_26 2, check_527de15b9cc5_26 3) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文
第四十四条　代表执行代表职务占用的时间，自治区和设区的市人民代表大会代表每年应当不少于十五天，旗县级和苏木、乡、民族乡、镇的人民代表大会代表每年应当不少于十天，代表所在单位应当给予保障。
数量下限 · 「不少于十五天」
-/
def check_527de15b9cc5_44 := floorMet 15
theorem rule_527de15b9cc5_44 (actual : Nat) : check_527de15b9cc5_44 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_527de15b9cc5_44 14, check_527de15b9cc5_44 15, check_527de15b9cc5_44 16) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文
第十五条　不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，通过采取招标、拍卖、公开协商等方式承包的，发包方应当拟定承包方案，并在本集体经济组织内公示，公示时间不得少于十五日。承包方案应当明确承包土地的名称、坐落、四至、用途、面积、承包方式、承包期限以及其他应当注明的事项。
采取招标、拍卖、公开协商等方式承包农村土地的，在同等条件下，本集体经济组织成员享有优先承包权。发包给本集体经济组织以外的单位或者个人承包，应当事先经本集体经济组织成员的嘎查村民会议三分之二以上成员或者三分之二以上嘎查村民代表的同意，并报苏木乡镇人民政府批准。
采取公开协商方式承包农村土地的，其承包底价及支付方式应当经本集体经济组织成员的嘎查村民会议三分之二以上成员或者三分之二以上嘎查村民代表的同意。
数量下限 · 「不得少于十五日」
-/
def check_b4e427d19eb2_15 := floorMet 15
theorem rule_b4e427d19eb2_15 (actual : Nat) : check_b4e427d19eb2_15 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_b4e427d19eb2_15 14, check_b4e427d19eb2_15 15, check_b4e427d19eb2_15 16) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文
第二十条　下列土地应当用于依法调整承包土地或者承包给新增人口：
(一)农村牧区集体经济组织依法预留的机动地；
(二)农村牧区集体经济组织通过依法整理土地等方式增加的；
(三)承包方依法、自愿交回的；
(四)发包方依法收回的。
前款所列土地，在未用于调整之前，可采取招标、公开协商等方式进行短期发包，发包期限一般为一年，最多不得超过二年。短期承包方应当按照土地承包合同约定使用土地。
数量上限 · 「不得超过二年」
-/
def check_b4e427d19eb2_20 := ceilingMet 2
theorem rule_b4e427d19eb2_20 (actual : Nat) : check_b4e427d19eb2_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_b4e427d19eb2_20 1, check_b4e427d19eb2_20 2, check_b4e427d19eb2_20 3) = (true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文
第十七条　铁路、公路、航空的货运运营单位和邮政、快递等物流运营单位应当实行安全查验制度，并履行下列职责：
（一）配备安全检查员和符合国家标准或者行业标准的安全检查设备；
（二）在业务操作场所建立视频图像监控和存储系统，收寄区域视频图像信息的保存期限不少于九十日；
（三）实行运输、寄递客户身份、物品信息登记制度，登记信息的保存期限不少于十二个月；
（四）对客户身份进行查验，依照规定对运输、寄递物品进行安全检查或者开封验视；
（五）发现禁止运输、寄递，存在重大安全隐患，或者客户拒绝安全查验的物品，按照规定予以拒收、封存或者隔离，并及时向公安机关或者有关部门报告。
数量下限 · 「不少于九十日」
-/
def check_54f2369f4c56_17 := floorMet 90
theorem rule_54f2369f4c56_17 (actual : Nat) : check_54f2369f4c56_17 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_54f2369f4c56_17 89, check_54f2369f4c56_17 90, check_54f2369f4c56_17 91) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第二十八条　征收土地预公告应当采用多种有利于社会公众知晓的方式，在政府门户网站和拟征收土地所在的苏木乡镇、街道和嘎查村、嘎查村民小组范围内发布。预公告内容应当包括征收范围、征收目的、开展土地现状调查的安排等，时间不少于十个工作日，可以采取拍照、录像、公证等方式留存记录。
自征收土地预公告发布之日起，任何单位和个人不得在拟征收范围内抢栽抢建；违反规定抢栽抢建的部分不予补偿。
数量下限 · 「不少于十个工作日」
-/
def check_6e04ed47fe64_28 := floorMet 10
theorem rule_6e04ed47fe64_28 (actual : Nat) : check_6e04ed47fe64_28 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_6e04ed47fe64_28 9, check_6e04ed47fe64_28 10, check_6e04ed47fe64_28 11) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第三十一条　旗县级以上人民政府依据社会稳定风险评估结果和土地现状调查情况，组织自然资源、财政、林业和草原、农牧、人力资源和社会保障等有关部门拟定征地补偿安置方案。征地补偿安置方案应当包括征收范围、土地现状、征收目的、补偿方式和标准、安置对象、安置方式、社会保障等内容。
旗县级以上人民政府应当将拟定的征地补偿安置方案在政府门户网站和拟征收土地所在的苏木乡镇、街道和嘎查村、嘎查村民小组内予以公告，公告内容应当同时载明办理补偿登记的方式和期限、异议反馈渠道等内容，公告时间不少于三十日，可以采取拍照、录像、公证等方式留存记录。
数量下限 · 「不少于三十日」
-/
def check_6e04ed47fe64_31 := floorMet 30
theorem rule_6e04ed47fe64_31 (actual : Nat) : check_6e04ed47fe64_31 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6e04ed47fe64_31 29, check_6e04ed47fe64_31 30, check_6e04ed47fe64_31 31) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第五十条　临时用地应当尽量不占或者少占耕地，不得修建永久性建筑物、构筑物。临时用地确需占用永久基本农田的，应当能够恢复原种植条件。难以恢复原种植条件的不得以临时用地方式占用耕地和永久基本农田。
临时用地期限一般不超过二年；建设周期较长的能源、交通、水利等基础设施建设使用的临时用地，期限不超过四年；国家法律、法规另有规定的从其规定。
临时用地的使用人应当按照临时用地合同约定的用途使用土地，使用期满，临时用地的使用人应当自期满之日起一年内完成土地复垦，使其达到可以供利用状态，占用耕地的应当恢复种植条件，依照本办法第二十三条规定对其进行验收。因气候、灾害等不可抗力因素影响复垦的，经批准可以适当延长复垦期限。
数量上限 · 「不超过二年」
-/
def check_6e04ed47fe64_50 := ceilingMet 2
theorem rule_6e04ed47fe64_50 (actual : Nat) : check_6e04ed47fe64_50 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6e04ed47fe64_50 1, check_6e04ed47fe64_50 2, check_6e04ed47fe64_50 3) = (true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第五十五条　农村牧区农牧民申请宅基地的，应当以户为单位向嘎查村集体经济组织提出申请；没有设立嘎查村集体经济组织的，应当向所在的嘎查村民小组或者嘎查村民委员会提出申请。经嘎查村民集体讨论通过并在本集体范围内公示，公示时间不少于十日。公示结束无异议的，报苏木乡镇人民政府、街道办事处审核批准。公示有异议的，由受理申请的嘎查村进行调查，经调查异议成立的，退回申请；异议不成立的，报苏木乡镇人民政府、街道办事处审核批准。宅基地建设涉及占用农用地、未利用地的，应当依法办理转用审批手续。
农村牧区农牧民未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的，由旗县级以上人民政府农牧主管部门依法处理。
数量下限 · 「不少于十日」
-/
def check_6e04ed47fe64_55 := floorMet 10
theorem rule_6e04ed47fe64_55 (actual : Nat) : check_6e04ed47fe64_55 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_6e04ed47fe64_55 9, check_6e04ed47fe64_55 10, check_6e04ed47fe64_55 11) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文
第十六条　工会主席、副主席任期未满时，不得随意调动其工作。因工作需要调动时，应当征得本级工会委员会和上一级工会的同意。
罢免工会主席、副主席必须召开会员大会或者会员代表大会讨论，并经会员大会全体会员或者会员代表大会全体代表过半数通过。
工会主席、副主席空缺时，应当及时补选，空缺时间不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_f543a1a9dfc6_16 := ceilingMet 6
theorem rule_f543a1a9dfc6_16 (actual : Nat) : check_f543a1a9dfc6_16 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f543a1a9dfc6_16 5, check_f543a1a9dfc6_16 6, check_f543a1a9dfc6_16 7) = (true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第十七条　年满十八周岁的嘎查村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。但是，依照法律被剥夺政治权利的人除外。
计算嘎查村民年龄的时间以正式选举日为准；嘎查村民出生日期，以身份证为准；未办理身份证的，以户籍登记为准。
年满周岁 · 「年满十八周岁」
-/
def check_701d4899eb57_17 := floorMet 18
theorem rule_701d4899eb57_17 (actual : Nat) : check_701d4899eb57_17 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_701d4899eb57_17 17, check_701d4899eb57_17 18, check_701d4899eb57_17 19) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第二十三条　采取有候选人选举方式的，嘎查村民委员会主任、副主任、委员候选人，由嘎查村民选举委员会组织登记参加选举的嘎查村民直接提名，通过预选产生。提名预选时，应当至少提一名妇女为候选人；多民族居住的嘎查村，应当在人数较少的民族中至少提一名候选人。预选时应当召集过半数登记参加选举的嘎查村民，依照主任、副主任、委员的顺序分别投票，按照得票多少确定正式候选人。确定的候选人中没有妇女、人数较少的民族的，应当至少确定一名得票多的妇女和一名得票多的人数较少的民族的嘎查村民为嘎查村民委员会成员候选人。
登记参加选举的嘎查村民提名预选候选人时，在选票上填写的候选人数不得超过应选名额。
过半数 · 「过半数」
-/
def check_701d4899eb57_23 := moreThanHalf
theorem rule_701d4899eb57_23 (total yes : Nat) :
    check_701d4899eb57_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_701d4899eb57_23 6 3, check_701d4899eb57_23 6 4, check_701d4899eb57_23 5 3, check_701d4899eb57_23 5 6, check_701d4899eb57_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第二十九条　中心会场和投票站应当设立领取选票处、秘密写票处。
登记参加选举的嘎查村民凭参选证领取选票。选票由登记参加选举的嘎查村民本人填写。本人不能填写选票的，可以委托他人代写。
登记参加选举的嘎查村民，选举时已在本嘎查村的，不能委托他人投票。
登记参加选举的嘎查村民，选举期间外出不能参加投票的，可以在选举日三日前书面委托本嘎查村有选举权的近亲属代为投票。每一嘎查村民接受的委托不得超过三人。嘎查村民选举委员会应当公布委托人和受委托人的名单。
数量上限 · 「不得超过三人」
-/
def check_701d4899eb57_29 := ceilingMet 3
theorem rule_701d4899eb57_29 (actual : Nat) : check_701d4899eb57_29 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_701d4899eb57_29 2, check_701d4899eb57_29 3, check_701d4899eb57_29 4) = (true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第三十五条　嘎查村民委员会的下属委员会成员由嘎查村民委员会提名，经嘎查村民会议或者嘎查村民代表会议表决，以嘎查村民会议到会人数过半数通过，或者三分之二以上嘎查村民代表通过。嘎查村民委员会成员可以兼任下属委员会成员。
过半数 · 「过半数」
-/
def check_701d4899eb57_35 := moreThanHalf
theorem rule_701d4899eb57_35 (total yes : Nat) :
    check_701d4899eb57_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_701d4899eb57_35 6 3, check_701d4899eb57_35 6 4, check_701d4899eb57_35 5 3, check_701d4899eb57_35 5 6, check_701d4899eb57_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第四十五条　嘎查村民委员会成员要求辞去职务的，应当以书面形式向嘎查村民委员会提出，嘎查村民委员会应当召开嘎查村民会议或者嘎查村民代表会议，并经到会人员的过半数通过。
当选的嘎查村民委员会成员之间有近亲属关系的，保留职务较高的一人的职务，职务相同的则保留得票最多的一人的职务。
嘎查村民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止。
过半数 · 「过半数」
-/
def check_701d4899eb57_45 := moreThanHalf
theorem rule_701d4899eb57_45 (total yes : Nat) :
    check_701d4899eb57_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_701d4899eb57_45 6 3, check_701d4899eb57_45 6 4, check_701d4899eb57_45 5 3, check_701d4899eb57_45 5 6, check_701d4899eb57_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第四十八条　嘎查村民会议由嘎查村民委员会召集，委员会主任主持，或者由主任委托副主任主持。
有十分之一以上的嘎查村民或者有三分之一以上的嘎查村民代表提议，应当及时召集嘎查村民会议。
召开嘎查村民会议，应当有本嘎查村十八周岁以上的嘎查村民的过半数参加，或者有本嘎查村三分之二以上的户的代表参加，所作决定应当经到会人员的过半数通过。
召开嘎查村民会议，应当提前十天通知嘎查村民会议议题等。
召开嘎查村民会议，根据需要可以邀请驻本嘎查村的企业、事业单位和群众组织派代表列席。
提前量 · 「提前十天」
-/
def check_701d4899eb57_48 := leadDifference 10
theorem rule_701d4899eb57_48 (actual : Nat) : check_701d4899eb57_48 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_701d4899eb57_48 9, check_701d4899eb57_48 10, check_701d4899eb57_48 11) = (-1, 0, 1) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第五十二条　嘎查村民代表会议每季度召开一次。有五分之一以上嘎查村民代表提议，应当召集嘎查村民代表会议。嘎查村民代表会议由嘎查村民委员会召集，委员会主任主持，或者由主任委托副主任主持。
召开嘎查村民代表会议，应当有三分之二以上的组成人员参加，所作决定应当经到会人员的过半数同意。召集嘎查村民代表会议，应当至少提前二日将讨论的事项通知嘎查村民代表，嘎查村民代表应当征求所代表的嘎查村民的意见和建议，并在嘎查村民代表会议上如实反映。
过半数 · 「过半数」
-/
def check_701d4899eb57_52 := moreThanHalf
theorem rule_701d4899eb57_52 (total yes : Nat) :
    check_701d4899eb57_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_701d4899eb57_52 6 3, check_701d4899eb57_52 6 4, check_701d4899eb57_52 5 3, check_701d4899eb57_52 5 6, check_701d4899eb57_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第五十三条　召开村民小组会议，应当有本村民小组十八周岁以上的嘎查村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
村民小组组长由村民小组会议推选。村民小组组长任期与嘎查村民委员会的任期相同，可以连选连任。
属于村民小组的集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况应当及时向本村民小组的嘎查村民公布。
过半数 · 「过半数」
-/
def check_701d4899eb57_53 := moreThanHalf
theorem rule_701d4899eb57_53 (total yes : Nat) :
    check_701d4899eb57_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_701d4899eb57_53 6 3, check_701d4899eb57_53 6 4, check_701d4899eb57_53 5 3, check_701d4899eb57_53 5 6, check_701d4899eb57_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文
第十八条　需要临时使用林地的，应当经旗县级以上人民政府林业和草原主管部门批准；临时使用林地的期限一般不超过二年，并不得在临时使用的林地上修建永久性建筑物。
临时使用林地期满后一年内，用地单位或者个人应当恢复植被和林业生产条件。
数量上限 · 「不超过二年」
-/
def check_b5fc6387a56f_18 := ceilingMet 2
theorem rule_b5fc6387a56f_18 (actual : Nat) : check_b5fc6387a56f_18 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_b5fc6387a56f_18 1, check_b5fc6387a56f_18 2, check_b5fc6387a56f_18 3) = (true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第三十一条　商品房实行质量保修制度。在正常使用条件下，屋面防水工程、有防水要求的卫生间、房间和外墙面的防渗漏保修期不低于五年。保修期限自商品房交付消费者之日起计算。
在保修期限内，发生地基下沉、房屋倾斜、墙体开裂等严重质量问题的，或者屋面、墙面、地面等部位经两次修缮仍不能正常使用的，经营者应当根据消费者的要求负责退房并赔偿损失。
保修期限内的维修费用，由经营者承担，不得使用物业维修专项资金。
数量下限 · 「不低于五年」
-/
def check_ea70e8b522a3_31 := floorMet 5
theorem rule_ea70e8b522a3_31 (actual : Nat) : check_ea70e8b522a3_31 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_ea70e8b522a3_31 4, check_ea70e8b522a3_31 5, check_ea70e8b522a3_31 6) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文
第十四条　医疗机构购进药品应当建立真实完整的药品购进记录。药品购进记录应当保存至药品有效期满后一年，但不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_a3bd5ca8520a_14 := floorMet 3
theorem rule_a3bd5ca8520a_14 (actual : Nat) : check_a3bd5ca8520a_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_a3bd5ca8520a_14 2, check_a3bd5ca8520a_14 3, check_a3bd5ca8520a_14 4) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文
第三十条　违反本办法第九条规定，执业药师或者其他依法经过资格认定的药学技术人员在两个以上药品经营企业从业的，由药品监督管理部门责令改正，给予警告，可以处5000元以下的罚款；有违法所得的，没收违法所得；情节严重的，给予停止执业三个月以下的处罚。
罚款上限 · 「5000元以下的罚款」
-/
def check_a3bd5ca8520a_30 := ceilingMet 500000
theorem rule_a3bd5ca8520a_30 (actual : Nat) : check_a3bd5ca8520a_30 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a3bd5ca8520a_30 499999, check_a3bd5ca8520a_30 500000, check_a3bd5ca8520a_30 500001) = (true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第二十条　行政复议人员履行调解、调查取证等职责时不得少于两人，并应当出示行政复议工作证件。
数量下限 · 「不得少于两人」
-/
def check_87f5d04844de_20 := floorMet 2
theorem rule_87f5d04844de_20 (actual : Nat) : check_87f5d04844de_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_87f5d04844de_20 1, check_87f5d04844de_20 2, check_87f5d04844de_20 3) = (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第十四条　客运车辆夜间行驶速度不得超过规定行驶速度的百分之八十。每名驾驶人24小时累计驾驶时间不得超过8小时，日间连续驾驶不得超过4小时，夜间连续驾驶不得超过2小时，每次停车休息时间不少于20分钟。
数量上限 · 「不得超过8小时」
-/
def check_01492ff1935c_14 := ceilingMet 8
theorem rule_01492ff1935c_14 (actual : Nat) : check_01492ff1935c_14 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_01492ff1935c_14 7, check_01492ff1935c_14 8, check_01492ff1935c_14 9) = (true, true, false) := by decide

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文
第十六条　各级人民政府应当建立健全就业援助制度，对在法定劳动年龄内、有劳动能力且有就业意愿并已进行失业登记的下列城镇常住就业困难人员予以扶持和帮助：
（一）年满四十周岁的女性或者年满五十周岁的男性失业人员；
（二）残疾人；
（三）零就业家庭成员；
（四）被依法征地后，女性年满四十周岁或者男性年满五十周岁完全失去土地的农牧民；
（五）连续失业登记一年以上，并且享受最低生活保障待遇的，女性年满三十五周岁或者男性年满四十五周岁的失业人员；
（六）毕业两年以上从未就业的高校毕业生。
各级人民政府开发的公益性岗位，应当安置符合岗位要求的就业困难人员，并给予社会保险补贴和岗位补贴，确保零就业家庭、最低生活保障家庭等困难家庭至少有一人就业。
年满周岁 · 「年满三十五周岁」
-/
def check_2f69495977ac_16 := floorMet 35
theorem rule_2f69495977ac_16 (actual : Nat) : check_2f69495977ac_16 actual = true ↔ 35 - actual = 0 :=
  floor_gap 35 actual
example : (check_2f69495977ac_16 34, check_2f69495977ac_16 35, check_2f69495977ac_16 36) = (false, true, true) := by decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文
第二十二条　旗县级以上人民政府征兵办公室应当及时向社会公示本级拟批准服现役的应征公民和候补人员名单以及排序，公示期不少于五个工作日。
对被举报和反映有问题的拟批准服现役的应征公民，有关单位应当及时予以调查核实，不符合服现役条件或者有违反廉洁征兵有关规定情形的，取消入伍资格。出现的缺额从拟批准服现役的应征公民候补人员名单中依次递补。
数量下限 · 「不少于五个工作日」
-/
def check_d6f02c8458f9_22 := floorMet 5
theorem rule_d6f02c8458f9_22 (actual : Nat) : check_d6f02c8458f9_22 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d6f02c8458f9_22 4, check_d6f02c8458f9_22 5, check_d6f02c8458f9_22 6) = (false, true, true) := by decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文
第三十八条　机关、团体、企业事业组织拒绝完成征兵任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的，由旗县级以上人民政府责令改正，并可以处以5万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，依法给予处罚。
罚款上限 · 「5万元以下罚款」
-/
def check_d6f02c8458f9_38 := ceilingMet 5000000
theorem rule_d6f02c8458f9_38 (actual : Nat) : check_d6f02c8458f9_38 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_d6f02c8458f9_38 4999999, check_d6f02c8458f9_38 5000000, check_d6f02c8458f9_38 5000001) = (true, true, false) := by decide

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文
第三十三条　学校应当按规定科学合理安排学生在校作息时间，保证学生有休息、参加文体活动和体育锻炼的机会和时间；严格落实大课间体育活动及体质健康测试制度，保证学生每天在校体育锻炼不少于1小时。
学校不得占用国家法定节假日、休息日及寒暑假组织学生集体补课，不得以集体补课等形式侵占学生休息时间。
数量下限 · 「不少于1小时」
-/
def check_b3f9693070ff_33 := floorMet 1
theorem rule_b3f9693070ff_33 (actual : Nat) : check_b3f9693070ff_33 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b3f9693070ff_33 0, check_b3f9693070ff_33 1, check_b3f9693070ff_33 2) = (false, true, true) := by decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文
第四十八条　违反本条例规定，在城市建成区的道路、居民区和其他公共区域搭设灵棚，抛撒、焚烧丧葬祭奠物品的，由城市管理综合执法部门责令改正；拒不改正的，视情节轻重，处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_65c2a0754ffb_48 := ceilingMet 100000
theorem rule_65c2a0754ffb_48 (actual : Nat) : check_65c2a0754ffb_48 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_65c2a0754ffb_48 99999, check_65c2a0754ffb_48 100000, check_65c2a0754ffb_48 100001) = (true, true, false) := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文
第六条　常务委员会会议必须有全体组成人员过半数出席，始得举行。
常务委员会举行会议时，常务委员会组成人员应当出席；因病或者其他特殊原因不能出席的，必须请假。
过半数 · 「过半数」
-/
def check_875b7914b391_6 := moreThanHalf
theorem rule_875b7914b391_6 (total yes : Nat) :
    check_875b7914b391_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_875b7914b391_6 6 3, check_875b7914b391_6 6 4, check_875b7914b391_6 5 3, check_875b7914b391_6 5 6, check_875b7914b391_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文
第三十二条　常务委员会会议表决议案，由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_875b7914b391_32 := moreThanHalf
theorem rule_875b7914b391_32 (total yes : Nat) :
    check_875b7914b391_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_875b7914b391_32 6 3, check_875b7914b391_32 6 4, check_875b7914b391_32 5 3, check_875b7914b391_32 5 6, check_875b7914b391_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文
第二条　旗县级人民代表大会会议每年至少举行一次。
遇有特殊情况，人民代表大会常务委员会可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，常务委员会或者其授权的主任会议可以另行决定，并予以公布。
人民代表大会常务委员会认为必要，或者经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。
人民代表大会会议的会期，不少于两天。
数量下限 · 「不少于两天」
-/
def check_b0bcb7d13d80_2 := floorMet 2
theorem rule_b0bcb7d13d80_2 (actual : Nat) : check_b0bcb7d13d80_2 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b0bcb7d13d80_2 1, check_b0bcb7d13d80_2 2, check_b0bcb7d13d80_2 3) = (false, true, true) := by decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文
第十一条　旗县级人民代表大会会议有三分之二以上代表出席，始得举行。
人民代表大会举行会议的时候，人民代表大会代表应当按时出席会议；因病或者其他特殊原因不能出席的，必须办理书面请假手续。
比例下限 · 「三分之二以上」
-/
def check_b0bcb7d13d80_11 := fractionMin 2 3
theorem rule_b0bcb7d13d80_11 (total part : Nat) :
    check_b0bcb7d13d80_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_b0bcb7d13d80_11 3 1, check_b0bcb7d13d80_11 3 2, check_b0bcb7d13d80_11 3 3, check_b0bcb7d13d80_11 0 0, check_b0bcb7d13d80_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文
第十三条　人民代表大会会议由主席团主持。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_b0bcb7d13d80_13 := moreThanHalf
theorem rule_b0bcb7d13d80_13 (total yes : Nat) :
    check_b0bcb7d13d80_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b0bcb7d13d80_13 6 3, check_b0bcb7d13d80_13 6 4, check_b0bcb7d13d80_13 5 3, check_b0bcb7d13d80_13 5 6, check_b0bcb7d13d80_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文
第二十二条　议案应以书面方式提出，写明提议案的理由及解决问题的办法。
代表团或者代表联名提出议案，必须在主席团决定的截止时间内提出。
以代表团名义提出议案，需经代表团全体代表的过半数通过，由代表团团长签署。
过半数 · 「过半数」
-/
def check_b0bcb7d13d80_22 := moreThanHalf
theorem rule_b0bcb7d13d80_22 (total yes : Nat) :
    check_b0bcb7d13d80_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b0bcb7d13d80_22 6 3, check_b0bcb7d13d80_22 6 4, check_b0bcb7d13d80_22 5 3, check_b0bcb7d13d80_22 5 6, check_b0bcb7d13d80_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文
第二十七条　人民代表大会举行会议的时候，本级人民代表大会代表可以对各方面工作提出建议、批评和意见，由大会秘书处交有关机关和组织研究处理。有关机关和组织应当在三个月内，至迟不超过六个月，将办理情况答复代表，并抄送常务委员会办公室。
数量上限 · 「不超过六个月」
-/
def check_b0bcb7d13d80_27 := ceilingMet 6
theorem rule_b0bcb7d13d80_27 (actual : Nat) : check_b0bcb7d13d80_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_b0bcb7d13d80_27 5, check_b0bcb7d13d80_27 6, check_b0bcb7d13d80_27 7) = (true, true, false) := by decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文
第三十五条　人民代表大会常务委员会主任、旗长、县长、市长、区长、监察委员会主任、人民法院院长、人民检察院检察长的候选人数一般应多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。人民代表大会常务委员会副主任、副旗长、副县长、副市长、副区长的候选人数应比应选人数多一至三人，人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一，出席设区的市人民代表大会代表的候选人、出席自治区人民代表大会代表的候选人数应比应选人数多五分之一至二分之一，由本级人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。如果提名的候选人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
人民代表大会换届选举本级国家机构领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_b0bcb7d13d80_35 := floorMet 2
theorem rule_b0bcb7d13d80_35 (actual : Nat) : check_b0bcb7d13d80_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b0bcb7d13d80_35 1, check_b0bcb7d13d80_35 2, check_b0bcb7d13d80_35 3) = (false, true, true) := by decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文
第五十二条　大会全体会议表决议案，由全体代表的过半数通过。表决结果，由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_b0bcb7d13d80_52 := moreThanHalf
theorem rule_b0bcb7d13d80_52 (total yes : Nat) :
    check_b0bcb7d13d80_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b0bcb7d13d80_52 6 3, check_b0bcb7d13d80_52 6 4, check_b0bcb7d13d80_52 5 3, check_b0bcb7d13d80_52 5 6, check_b0bcb7d13d80_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文
第二条　自治区行政区域内未成年人的保护，适用本条例。
本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_061993441a02_2 := younger 18
theorem rule_061993441a02_2 (actual : Nat) : check_061993441a02_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_061993441a02_2 17, check_061993441a02_2 18, check_061993441a02_2 19) = (true, false, false) := by decide

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文
第十六条　未成年人的父母或者其他监护人不得虐待、遗弃、非法送养未成年人或者对未成年人实施家庭暴力；不得放任、教唆或者利用未成年人实施违法犯罪行为；不得允许或者迫使未成年人从事国家规定以外的劳动；不得实施其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
未成年人的父母或者其他监护人不得使未满八周岁或者由于身体、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护；不得使未满十六周岁的未成年人脱离监护单独生活；不得使未成年人置身于其他危险境地。
未满周岁 · 「未满八周岁」
-/
def check_061993441a02_16 := younger 8
theorem rule_061993441a02_16 (actual : Nat) : check_061993441a02_16 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_061993441a02_16 7, check_061993441a02_16 8, check_061993441a02_16 9) = (true, false, false) := by decide

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文
第三十七条　任何组织、个人处理未成年人个人信息时，应当遵循合法、正当、必要的原则，不得非法收集、使用、加工、传输，不得非法买卖、提供或者公开未成年人的个人信息。
网络运营者、个人信息处理者应当按照其制定的专门个人信息处理规则处理不满十四周岁未成年人个人信息，处理前应当取得未成年人的父母或者其他监护人的同意。网络运营者、个人信息处理者应当对知悉的未成年人隐私和个人信息保密。
未满周岁 · 「不满十四周岁」
-/
def check_061993441a02_37 := younger 14
theorem rule_061993441a02_37 (actual : Nat) : check_061993441a02_37 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_061993441a02_37 13, check_061993441a02_37 14, check_061993441a02_37 15) = (true, false, false) := by decide

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文
第四十六条　网络产品和服务提供者应当依法履行下列未成年人保护义务：
（一）将身份确认作为未成年人用户使用产品和服务的前提条件，以显著方式提示安装未成年人网络保护软件；
（二）建立涉及未成年人的信息审查、评估机制，对产品和服务内容定期检查，发现存在可能影响、危害未成年人身心健康情形、利用网络对未成年人实施违法犯罪行为的，应当及时采取提示、删除、屏蔽、断开链接等处置措施，保存有关记录，并依法向网信、公安等部门报告；
（三）不得为未满十六周岁的未成年人提供网络直播发布者账号注册服务，为年满十六周岁的未成年人提供网络直播发布者账号注册服务时应当对其身份信息进行认证，并征得其父母或者其他监护人同意；
（四）建立健全预防未成年人沉迷网络的机制，严格落实用户实名制要求，针对未成年人使用产品和服务设置时间管理、权限管理、消费管理等功能，完善网络社区规则、用户公约、游戏规则等规范，不得向未成年人提供诱导其沉迷的产品和服务，不得在每日二十二时至次日八时向未成年人提供网络游戏服务；
（五）采取有效措施制止通过非法手段获取并公开他人隐私信息的行为，发现未成年人通过网络发布私密信息的，应当及时提示并采取必要的保护措施；
（六）建立未成年人网络欺凌、隔空猥亵预警预防机制，设立有关紧急防护功能；
（七）向未成年人提供人工智能产品和算法推荐服务的，应当便于未成年人获取有益身心健康的信息，不得推送暴力、迷信、淫秽色情、引诱自残自杀、可能引发模仿不安全行为、诱导不良嗜好、违反社会公德等影响未成年人身心健康的信息；
（八）建立便捷、合理、有效的投诉和举报渠道，公开投诉、举报方式等信息，及时受理并处理涉及未成年人的投诉、举报；
（九）法律法规规定的其他未成年人保护义务。
未满周岁 · 「未满十六周岁」
-/
def check_061993441a02_46 := younger 16
theorem rule_061993441a02_46 (actual : Nat) : check_061993441a02_46 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_061993441a02_46 15, check_061993441a02_46 16, check_061993441a02_46 17) = (true, false, false) := by decide

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文
第十二条　水行政主管部门在编制水土保持规划时，应当组织有关单位和专家进行论证，并将规划草案向社会公告，征求公众意见，公告时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_5119914f213f_12 := floorMet 30
theorem rule_5119914f213f_12 (actual : Nat) : check_5119914f213f_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5119914f213f_12 29, check_5119914f213f_12 30, check_5119914f213f_12 31) = (false, true, true) := by decide

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文
第四十一条　违反本条例第十八条第一款规定，采集发菜，或者在水土流失重点预防区和重点治理区铲草皮、挖树蔸和滥挖苁蓉、锁阳、甘草、麻黄等的，由旗县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以处5万元以下的罚款。
在草原地区有前款规定违法行为的，依照《中华人民共和国草原法》的有关规定处罚。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_5119914f213f_41 := scaledBand 1 5
theorem rule_5119914f213f_41 (base paid : Nat) :
    check_5119914f213f_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_5119914f213f_41 101 100, check_5119914f213f_41 101 101, check_5119914f213f_41 101 505, check_5119914f213f_41 101 506, check_5119914f213f_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文
第十一条　基础测绘成果实行定期更新制度。重点城市、工业发展区的基础测绘成果更新周期不超过五年，农牧业开发区的基础测绘成果更新周期不超过十年，潜在的经济发展区及农牧业区的基础测绘成果更新周期不超过十五年。经济建设和社会发展急需的基础测绘成果应当及时更新。
数量上限 · 「不超过五年」
-/
def check_4b2772e0d3f8_11 := ceilingMet 5
theorem rule_4b2772e0d3f8_11 (actual : Nat) : check_4b2772e0d3f8_11 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_4b2772e0d3f8_11 4, check_4b2772e0d3f8_11 5, check_4b2772e0d3f8_11 6) = (true, true, false) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文
第四十六条　违反本条例第二十二条规定，有下列行为之一的，由测绘行政主管部门责令停止违法行为，没收违法所得和测绘成果，处测绘约定报酬一倍以上二倍以下的罚款，并可以依法责令停业整顿或者降低测绘资质等级、吊销测绘资质证书：
（一）采用伪造、涂改及其他欺骗手段取得测绘资质证书从事测绘活动的；
（二）出租、出借测绘资质证书，允许其他单位以本单位的名义从事测绘活动或者以其他测绘单位的名义从事测绘活动的；
（三）未办理测绘资质证书变更手续或者测绘单位分立、合并后未重新申请测绘资质从事测绘活动的。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_4b2772e0d3f8_46 := scaledBand 1 2
theorem rule_4b2772e0d3f8_46 (base paid : Nat) :
    check_4b2772e0d3f8_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_4b2772e0d3f8_46 101 100, check_4b2772e0d3f8_46 101 101, check_4b2772e0d3f8_46 101 202, check_4b2772e0d3f8_46 101 203, check_4b2772e0d3f8_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文
第五十条　违反本条例第三十八条规定，未经自治区人民政府测绘行政主管部门审核，印刷、展示、登载、附绘自治区行政区域内各类地图或者制作地图产品的，由测绘行政主管部门责令停止违法行为，给予警告，没收违法地图和附着地图图形的产品，可以处10万元以下的罚款；有违法所得的，没收违法所得，并处违法所得一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_4b2772e0d3f8_50 := scaledBand 1 2
theorem rule_4b2772e0d3f8_50 (base paid : Nat) :
    check_4b2772e0d3f8_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_4b2772e0d3f8_50 101 100, check_4b2772e0d3f8_50 101 101, check_4b2772e0d3f8_50 101 202, check_4b2772e0d3f8_50 101 203, check_4b2772e0d3f8_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文
第二十条　建设项目确需临时占用湿地的，用地单位或者个人应当依法办理相关手续。
临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。临时占用湿地的审批部门应当对用地单位或者个人恢复湿地的情况进行监督。
因抢险救灾、疫情防控等紧急需要临时占用湿地的，依照有关法律、法规执行。
数量上限 · 「不得超过二年」
-/
def check_a1bf5b9fc344_20 := ceilingMet 2
theorem rule_a1bf5b9fc344_20 (actual : Nat) : check_a1bf5b9fc344_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a1bf5b9fc344_20 1, check_a1bf5b9fc344_20 2, check_a1bf5b9fc344_20 3) = (true, true, false) := by decide

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文
第四十七条　违反本条例规定，煤矿企业未履行土地复垦义务的，由旗县级以上人民政府自然资源管理部门责令限期改正；逾期不改正的，责令缴纳土地复垦费，专项用于土地复垦，并处应缴纳土地复垦费一倍以上二倍以下的罚款，由颁发采矿许可证的机关吊销采矿许可证。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_907ec407a9dd_47 := scaledBand 1 2
theorem rule_907ec407a9dd_47 (base paid : Nat) :
    check_907ec407a9dd_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_907ec407a9dd_47 101 100, check_907ec407a9dd_47 101 101, check_907ec407a9dd_47 101 202, check_907ec407a9dd_47 101 203, check_907ec407a9dd_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第二十五条　燃气经营者应当保障燃气正常供应，不得擅自停止供气、更换气种。确需停止供气、更换燃气种类的，应当报燃气管理部门批准，并对燃气用户燃气供应事宜作出妥善安排。
管道燃气经营者因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户;因突发事件影响供气的，应当采取紧急措施，及时通知燃气用户，并按照规定向燃气管理部门报告。停止供气的原因消除后，管道燃气经营者应当尽快恢复供气。恢复供气之前应当及时通知燃气用户，但不得在22时至次日6时之间向居民用户恢复供气。
燃气经营者停业或者歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地燃气管理部门报告，经批准后方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_ef5ac17367ca_25 := leadDifference 48
theorem rule_ef5ac17367ca_25 (actual : Nat) : check_ef5ac17367ca_25 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_ef5ac17367ca_25 47, check_ef5ac17367ca_25 48, check_ef5ac17367ca_25 49) = (-1, 0, 1) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第五十条　违反本条例第三十条规定，燃气用户有下列行为之一的，由旗县级以上人民政府燃气管理部门责令限期改正;逾期未改正的，对单位可以处10万元以下罚款，对个人可以处1000元以下罚款;造成损失的，依法承担赔偿责任;构成犯罪的，依法追究刑事责任：
（一）不正确使用燃气和管道燃气自闭阀、燃气气瓶减压阀等设施设备的;
（二）安装、使用不符合国家、自治区有关标准、规范的燃气气瓶、燃气燃烧器具及其连接管、燃气泄漏报警装置，或者未按照要求进行更换的;
（三）非居民用户拒绝接受燃气经营者的业务指导或者未对从事燃气设施运行、维护和安全管理的人员进行专业技术培训的。
罚款上限 · 「10万元以下罚款」
-/
def check_ef5ac17367ca_50 := ceilingMet 10000000
theorem rule_ef5ac17367ca_50 (actual : Nat) : check_ef5ac17367ca_50 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_ef5ac17367ca_50 9999999, check_ef5ac17367ca_50 10000000, check_ef5ac17367ca_50 10000001) = (true, true, false) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第五十一条　违反本条例第三十一条规定，燃气用户有下列行为之一的，由旗县级以上人民政府燃气管理部门责令改正;逾期未改正的，对单位可以处10万元以下罚款，对个人可以处1000元以下罚款;造成损失的，依法承担赔偿责任;构成犯罪的，依法追究刑事责任：
（一）在燃气输配管网上直接安装燃气燃烧器具的;
（二）在设有燃气管道设施的房间内放置炉火或者存放易燃易爆物品的;
（三）拆卸、改装、加热、摔、砸燃气气瓶，或者倒置、横卧使用燃气气瓶的;
（四）在地下室、半地下室和高层民用建筑内放置瓶装燃气设施和气瓶，使用瓶装燃气的;
（五）转灌瓶装燃气、倾倒残液的;
（六）自行涂改燃气气瓶检验标识、识别标识，或者拆修瓶阀、附件的;
（七）使用超期未检验、检验不合格或者报废燃气气瓶的;
（八）购买和使用非法充装、非法经营的瓶装燃气的。
罚款上限 · 「10万元以下罚款」
-/
def check_ef5ac17367ca_51 := ceilingMet 10000000
theorem rule_ef5ac17367ca_51 (actual : Nat) : check_ef5ac17367ca_51 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_ef5ac17367ca_51 9999999, check_ef5ac17367ca_51 10000000, check_ef5ac17367ca_51 10000001) = (true, true, false) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第四十六条　前期物业服务合同期限从物业项目交付使用之日起计算最长不得超过两年。但是，期限未满，业主委员会与物业服务人签订的物业服务合同生效的，前期物业服务合同终止；期限已满，业主大会尚未成立的，原签约双方有一方不愿续约或者已入住业主百分之五十以上对原物业服务人的服务不满意的，由物业项目所在地苏木乡镇人民政府、街道办事处组建物业管理委员会组织全体业主决定选聘物业服务人。
数量上限 · 「最长不得超过两年」
-/
def check_3a4804a65aff_46 := ceilingMet 2
theorem rule_3a4804a65aff_46 (actual : Nat) : check_3a4804a65aff_46 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_3a4804a65aff_46 1, check_3a4804a65aff_46 2, check_3a4804a65aff_46 3) = (true, true, false) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第五十六条　物业服务人退出物业服务项目的，应当提前三十日书面告知业主或者业主委员会，并按照规定和合同约定办理移交手续，同时移交下列资料：
（一）建设单位向物业服务人移交的相关资料；
（二）电梯、消防、监控等专项设施设备的技术手册、维护保养记录等相关资料；
（三）物业服务用房、业主共用的场地和设施设备资料；
（四）物业服务期间配置的固定设施设备资料；
（五）物业服务人建档保存的物业改造、维修、养护资料；
（六）利用共用部位、共用设施设备经营的相关资料；
（七）其他应当移交的资料。
物业服务人未办理交接手续，应当维持正常的物业管理秩序，不得擅自撤离物业管理区域、停止物业服务。
提前量 · 「提前三十日」
-/
def check_3a4804a65aff_56 := leadDifference 30
theorem rule_3a4804a65aff_56 (actual : Nat) : check_3a4804a65aff_56 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_3a4804a65aff_56 29, check_3a4804a65aff_56 30, check_3a4804a65aff_56 31) = (-1, 0, 1) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第二十三条　驾驶电动自行车上道路行驶，应当年满十六周岁，并遵守下列通行规定：
（一）有非机动车道的，在非机动车道内行驶，不得在人行道内行驶；没有非机动车道的，靠车行道右侧行驶；
（二）按照交通信号指示通行；遇有交通警察现场指挥时，应当按照交通警察的指挥通行；在没有交通信号的道路上，应当在确保安全、畅通的原则下通行；
（三）遇红灯时，在路口停止线以外或者待驶区、待转区内依次等候；
（四）转弯前减速慢行，注意观察，提前示意；
（五）行经人行横道时，减速行驶；遇行人正在通过人行横道的，停车让行；行经没有交通信号的道路时，遇行人横过道路，应当避让；
（六）在夜间或者遇有雨、雾、雪、沙尘等低能见度情况行驶时，应当开启照明灯光，减速慢行；
（七）法律、行政法规规定的其他通行规定。
年满周岁 · 「年满十六周岁」
-/
def check_9139632c2e46_23 := floorMet 16
theorem rule_9139632c2e46_23 (actual : Nat) : check_9139632c2e46_23 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_9139632c2e46_23 15, check_9139632c2e46_23 16, check_9139632c2e46_23 17) = (false, true, true) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第二十条　畜禽定点屠宰厂（场）应当建立畜禽产品出厂（场）记录制度，如实记录出厂（场）畜禽产品的名称、规格、数量、检疫证明号、肉品品质检验合格证号、屠宰日期、出厂（场）日期以及购货者名称、地址、联系方式等内容，并保存相关凭证。记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_d307f81e550e_20 := floorMet 2
theorem rule_d307f81e550e_20 (actual : Nat) : check_d307f81e550e_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d307f81e550e_20 1, check_d307f81e550e_20 2, check_d307f81e550e_20 3) = (false, true, true) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第三十八条　违反本条例规定，未经定点从事畜禽屠宰活动的，由旗县级以上人民政府农牧主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具和设备以及违法所得；货值金额不足1万元的，并处5万元以上10万元以下罚款；货值金额1万元以上的，并处货值金额十倍以上二十倍以下罚款。
冒用或者使用伪造的畜禽定点屠宰证书或者畜禽定点屠宰标志牌的，依照前款的规定处罚。
畜禽定点屠宰厂（场）出借、转让、出租畜禽定点屠宰证书或者畜禽定点屠宰标志牌的，由盟行政公署、设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌；有违法所得的，由旗县级以上人民政府农牧主管部门没收违法所得，并处5万元以上10万元以下罚款。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_d307f81e550e_38 := scaledBand 10 20
theorem rule_d307f81e550e_38 (base paid : Nat) :
    check_d307f81e550e_38 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_d307f81e550e_38 101 1009, check_d307f81e550e_38 101 1010, check_d307f81e550e_38 101 2020, check_d307f81e550e_38 101 2021, check_d307f81e550e_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第四十二条　违反本条例规定，畜禽定点屠宰厂（场）应当召回畜禽产品而不召回的，由旗县级以上人民政府农牧主管部门责令召回，停止屠宰；拒不召回或者拒不停止屠宰的，责令停业整顿，没收畜禽产品和违法所得；货值金额不足1万元的，并处5万元以上10万元以下罚款；货值金额1万元以上的，并处货值金额十倍以上二十倍以下罚款；对其直接负责的主管人员和其他直接责任人员处5万元以上10万元以下罚款；情节严重的，由盟行政公署、设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
委托人拒不执行召回规定的，依照前款规定处罚。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_d307f81e550e_42 := scaledBand 10 20
theorem rule_d307f81e550e_42 (base paid : Nat) :
    check_d307f81e550e_42 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_d307f81e550e_42 101 1009, check_d307f81e550e_42 101 1010, check_d307f81e550e_42 101 2020, check_d307f81e550e_42 101 2021, check_d307f81e550e_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第四十三条　违反本条例规定，畜禽定点屠宰厂（场）、其他单位和个人对畜禽、畜禽产品注水或者注入其他物质的，由旗县级以上人民政府农牧主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得；货值金额不足1万元的，并处5万元以上10万元以下罚款；货值金额1万元以上的，并处货值金额十倍以上二十倍以下罚款；对畜禽定点屠宰厂（场）或者其他单位的直接负责的主管人员和其他直接责任人员处5万元以上10万元以下罚款。
畜禽定点屠宰厂（场）对畜禽、畜禽产品注水或者注入其他物质的，除依照前款规定处罚外，还应当由旗县级以上人民政府农牧主管部门责令停业整顿；情节严重的，由盟行政公署、设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_d307f81e550e_43 := scaledBand 10 20
theorem rule_d307f81e550e_43 (base paid : Nat) :
    check_d307f81e550e_43 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_d307f81e550e_43 101 1009, check_d307f81e550e_43 101 1010, check_d307f81e550e_43 101 2020, check_d307f81e550e_43 101 2021, check_d307f81e550e_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第四十四条　违反本条例规定，畜禽定点屠宰厂（场）屠宰注水或者注入其他物质的畜禽的，由旗县级以上人民政府农牧主管部门责令停业整顿，没收注水或者注入其他物质的畜禽、畜禽产品和违法所得；货值金额不足1万元的，并处5万元以上10万元以下罚款；货值金额1万元以上的，并处货值金额十倍以上二十倍以下罚款；对畜禽定点屠宰厂（场）直接负责的主管人员和其他直接责任人员处5万元以上10万元以下罚款；情节严重的，由盟行政公署、设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_d307f81e550e_44 := scaledBand 10 20
theorem rule_d307f81e550e_44 (base paid : Nat) :
    check_d307f81e550e_44 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_d307f81e550e_44 101 1009, check_d307f81e550e_44 101 1010, check_d307f81e550e_44 101 2020, check_d307f81e550e_44 101 2021, check_d307f81e550e_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文
第十三条　通过竞争性方式出让矿业权的，矿业权出让部门应当提前在其门户网站、公共资源交易平台等公告拟出让矿业权的基本情况、出让方式、竞争规则、保证金收取、风险提示、受让人的技术能力等条件及其权利义务等事项。公告期限不少于30个工作日。
旗县级以上人民政府及其自然资源主管部门应当创造和维护公平、有序的市场竞争环境，保障各类主体依法平等参与矿业权竞争性出让。
数量下限 · 「不少于30个工作日」
-/
def check_4b2c6d067d90_13 := floorMet 30
theorem rule_4b2c6d067d90_13 (actual : Nat) : check_4b2c6d067d90_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4b2c6d067d90_13 29, check_4b2c6d067d90_13 30, check_4b2c6d067d90_13 31) = (false, true, true) := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文
第二十八条　勘查矿产资源可以依照土地管理法律、行政法规的规定临时使用土地。
露天开采战略性矿产资源占用土地，经科学论证，具备边开采、边复垦条件的，矿业权人依法报自治区以上人民政府自然资源主管部门批准后，可以临时使用土地；涉及使用林地草地的，有关自然资源主管部门应当征求同级林业草原主管部门意见。临时使用土地应当分区、分期审批，原则上每期不超过5年。矿业权人未按照规定履行土地复垦等矿区生态修复义务的，有关自然资源主管部门不得批准其新的临时用地。
数量上限 · 「不超过5年」
-/
def check_4b2c6d067d90_28 := ceilingMet 5
theorem rule_4b2c6d067d90_28 (actual : Nat) : check_4b2c6d067d90_28 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_4b2c6d067d90_28 4, check_4b2c6d067d90_28 5, check_4b2c6d067d90_28 6) = (true, true, false) := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文
第二十二条　旗县级以上人民政府林业和草原、工业和信息化、公安机关等部门应当按照各自职责，依法开展麻黄草采集、收购、运输核查和流向监控等工作，加强麻黄草管理，具体办法由自治区人民政府制定。
麻黄草的采集许可，由自治区人民政府林业和草原行政主管部门依法实施。麻黄草的收购许可，由自治区人民政府工业和信息化主管部门依法实施。未经许可，任何组织或者个人不得采集、收购麻黄草。未经采集许可或者收购许可，任何组织或者个人不得非法运输麻黄草。
生产经营企业应当建立麻黄草收购、产品加工和销售台账，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_ebdd3694c9a4_22 := floorMet 2
theorem rule_ebdd3694c9a4_22 (actual : Nat) : check_ebdd3694c9a4_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ebdd3694c9a4_22 1, check_ebdd3694c9a4_22 2, check_ebdd3694c9a4_22 3) = (false, true, true) := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文
第五十七条　违反本条例第二十二条规定，非法采集、收购、运输麻黄草的，由旗县级人民政府林业和草原、工业和信息化、公安机关等部门按照职责依法责令停止违法行为，没收非法财物和违法所得，可以并处违法所得一倍以上五倍以下罚款；没有违法所得的，可以并处5万元以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_ebdd3694c9a4_57 := scaledBand 1 5
theorem rule_ebdd3694c9a4_57 (base paid : Nat) :
    check_ebdd3694c9a4_57 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_ebdd3694c9a4_57 101 100, check_ebdd3694c9a4_57 101 101, check_ebdd3694c9a4_57 101 505, check_ebdd3694c9a4_57 101 506, check_ebdd3694c9a4_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文
第二十四条　畜禽屠宰经营者应当如实记录畜禽来源、产品流向、肉品品质检验和无害化处理等信息，记录保存期限不得少于二年。
肉类产品加工企业应当按照国家有关规定记录生产经营等信息。
鼓励具备信息化条件的畜禽屠宰企业和肉类产品加工企业采用现代信息技术手段采集、留存生产记录、购销记录等生产经营信息。
数量下限 · 「不得少于二年」
-/
def check_8c196b277867_24 := floorMet 2
theorem rule_8c196b277867_24 (actual : Nat) : check_8c196b277867_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8c196b277867_24 1, check_8c196b277867_24 2, check_8c196b277867_24 3) = (false, true, true) := by decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文
第六十二条　违反本条例规定，建设人工草地、饲草饲料基地不符合草原保护、建设、利用规划的，由旗县级以上人民政府草原行政主管部门依据职权责令停止违法行为，限期恢复植被，没收非法财物和违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，并处5万元以下的罚款；给草原所有者或者使用者造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_0a9b6a3c3d84_62 := scaledBand 1 5
theorem rule_0a9b6a3c3d84_62 (base paid : Nat) :
    check_0a9b6a3c3d84_62 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_0a9b6a3c3d84_62 101 100, check_0a9b6a3c3d84_62 101 101, check_0a9b6a3c3d84_62 101 505, check_0a9b6a3c3d84_62 101 506, check_0a9b6a3c3d84_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文
第九条　本条例所称休牧是指在草畜平衡区实行季节性禁止放牧的措施。
旗县级人民政府应当根据当地气候条件和牧草生长规律，在每年牧草返青期组织实行休牧，休牧期不得少于四十五天。
数量下限 · 「不得少于四十五天」
-/
def check_f8399a4da9b8_9 := floorMet 45
theorem rule_f8399a4da9b8_9 (actual : Nat) : check_f8399a4da9b8_9 actual = true ↔ 45 - actual = 0 :=
  floor_gap 45 actual
example : (check_f8399a4da9b8_9 44, check_f8399a4da9b8_9 45, check_f8399a4da9b8_9 46) = (false, true, true) := by decide

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文
第三十五条　违反本条例第十三条规定，破坏、擅自移动禁牧休牧标志的，由苏木乡镇人民政府或者街道办事处责令停止违法行为，限期恢复原状；逾期不恢复的，处被破坏设施原有价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_f8399a4da9b8_35 := scaledBand 1 5
theorem rule_f8399a4da9b8_35 (base paid : Nat) :
    check_f8399a4da9b8_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_f8399a4da9b8_35 101 100, check_f8399a4da9b8_35 101 101, check_f8399a4da9b8_35 101 505, check_f8399a4da9b8_35 101 506, check_f8399a4da9b8_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文
第三十条　违反本条例规定的，由旗县级以上人民政府市场监督管理部门按照下列规定予以处罚：
（一）使用非法定计量单位的，责令改正；属出版物的，责令其停止销售，可以并处1000元以下罚款；
（二）违反本条例第十条规定，经营、安装计量器具的，责令改正，没收违法所得，可以并处违法所得百分之十至百分之五十的罚款；
（三）违反本条例第十二条第一款规定的，责令停止使用，可以并处1000元以下罚款；
（四）不按规定使用计量器具经营商品或者提供服务的，责令改正，可以并处5000元以下罚款。
罚款上限 · 「5000元以下罚款」
-/
def check_67c8054eef66_30 := ceilingMet 500000
theorem rule_67c8054eef66_30 (actual : Nat) : check_67c8054eef66_30 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_67c8054eef66_30 499999, check_67c8054eef66_30 500000, check_67c8054eef66_30 500001) = (true, true, false) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第十八条　邮政营业场所调整营业时间，应当提前五日发布公告。
提前量 · 「提前五日」
-/
def check_af706742a885_18 := leadDifference 5
theorem rule_af706742a885_18 (actual : Nat) : check_af706742a885_18 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_af706742a885_18 4, check_af706742a885_18 5, check_af706742a885_18 6) = (-1, 0, 1) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第三十五条　快递企业临时性停止经营快递业务的，应当提前七日向社会公布，并书面告知自治区邮政管理部门。对已收寄的快件，应当按照原服务承诺进行投递。
提前量 · 「提前七日」
-/
def check_af706742a885_35 := leadDifference 7
theorem rule_af706742a885_35 (actual : Nat) : check_af706742a885_35 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_af706742a885_35 6, check_af706742a885_35 7, check_af706742a885_35 8) = (-1, 0, 1) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第四十八条　自治区邮政管理部门依法行使监督检查职责时，被检查单位和个人应当予以配合，如实提供情况和有关资料，不得拒绝、拖延、阻拦；不得隐匿、销毁、转移原始资料。
自治区邮政管理部门进行监督检查时，监督检查人员不得少于二人，并应当出示自治区人民政府核发的行政执法证件；对监督检查中知悉的国家秘密、商业秘密、个人隐私负有保密义务。
数量下限 · 「不得少于二人」
-/
def check_af706742a885_48 := floorMet 2
theorem rule_af706742a885_48 (actual : Nat) : check_af706742a885_48 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_af706742a885_48 1, check_af706742a885_48 2, check_af706742a885_48 3) = (false, true, true) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第五十五条　违反本条例第三十五条规定，快递企业临时性停止经营快递业务，未书面告知自治区邮政管理部门或者对已收寄的快件未按照原服务承诺进行投递的，由自治区邮政管理部门责令限期改正；逾期未改正的，处以1万元以下的罚款。
罚款上限 · 「1万元以下的罚款」
-/
def check_af706742a885_55 := ceilingMet 1000000
theorem rule_af706742a885_55 (actual : Nat) : check_af706742a885_55 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_af706742a885_55 999999, check_af706742a885_55 1000000, check_af706742a885_55 1000001) = (true, true, false) := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文
第十四条　建立代表性项目名录，实行专家评审制度。
旗县级以上人民政府文化主管部门应当建立专家评审组和评审委员会。评审委员会应当由非物质文化遗产相关领域专家和相关业务工作人员组成。
专家评审组和评审委员会成员人数均为单数。专家评审组负责非物质文化遗产代表性项目初评工作，初评意见应当经专家评审组成员过半数通过。评审委员会负责对初评意见进行审议，提出审议意见。
评审工作应当遵循公开、公平、公正的原则。
过半数 · 「过半数」
-/
def check_6aff1fe5dfaf_14 := moreThanHalf
theorem rule_6aff1fe5dfaf_14 (total yes : Nat) :
    check_6aff1fe5dfaf_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6aff1fe5dfaf_14 6 3, check_6aff1fe5dfaf_14 6 4, check_6aff1fe5dfaf_14 5 3, check_6aff1fe5dfaf_14 5 6, check_6aff1fe5dfaf_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文
第三十六条　禁止国有文物收藏单位将馆藏革命文物赠与、出租或者出售给其他组织或者个人。
国有文物收藏单位之间借用馆藏革命文物，应当报主管的文物行政部门备案。
非国有文物收藏单位和其他单位借用国有馆藏革命文物，应当报主管的文物行政部门批准。
文物收藏单位之间借用文物的最长期限不得超过两年。
数量上限 · 「不得超过两年」
-/
def check_2076cf565ee9_36 := ceilingMet 2
theorem rule_2076cf565ee9_36 (actual : Nat) : check_2076cf565ee9_36 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2076cf565ee9_36 1, check_2076cf565ee9_36 2, check_2076cf565ee9_36 3) = (true, true, false) := by decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文
第七条　电力行政管理部门依法配备电力监督检查人员。
电力监督检查人员有权向供电企业或者电力用户了解有关执行电力法律、法规的情况，查阅有关资料，并进入现场进行检查。发现窃电行为，应当予以制止和查处。
电力监督检查人员依法进行监督检查时，不得少于二人，并应当出示由自治区人民政府统一制发的行政执法证。
数量下限 · 「不得少于二人」
-/
def check_e2c2f9f0e4c1_7 := floorMet 2
theorem rule_e2c2f9f0e4c1_7 (actual : Nat) : check_e2c2f9f0e4c1_7 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e2c2f9f0e4c1_7 1, check_e2c2f9f0e4c1_7 2, check_e2c2f9f0e4c1_7 3) = (false, true, true) := by decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文
第十条　供电企业依法配备用电安全检查人员。用电安全检查人员应当熟悉与供用电业务有关的法律、法规、政策、技术标准和供用电管理制度。
用电安全检查人员进入电力用户的用电现场依法进行用电安全检查时，不得少于二人，并应当出示有关证件。电力用户应当给予配合。
数量下限 · 「不得少于二人」
-/
def check_e2c2f9f0e4c1_10 := floorMet 2
theorem rule_e2c2f9f0e4c1_10 (actual : Nat) : check_e2c2f9f0e4c1_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e2c2f9f0e4c1_10 1, check_e2c2f9f0e4c1_10 2, check_e2c2f9f0e4c1_10 3) = (false, true, true) := by decide

end LocalLaw.Supplement
