import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文
第五十六条　自治州人民代表大会及其常务委员会会议表决法规案及其解释案，分别以全体代表、常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_f8464127ec6a_56 := moreThanHalf
theorem rule_f8464127ec6a_56 (total yes : Nat) :
    check_f8464127ec6a_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f8464127ec6a_56 6 3, check_f8464127ec6a_56 6 4, check_f8464127ec6a_56 5 3, check_f8464127ec6a_56 5 6, check_f8464127ec6a_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文
第五条　自治州人民代表大会会议由自治州人民代表大会常务委员会召集。每届自治州人民代表大会第一次会议，在本届人民代表大会代表选举完成后的两个月内，由上届人民代表大会常务委员会召集。
自治州人民代表大会会议有三分之二以上代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_073362df1073_5 := fractionMin 2 3
theorem rule_073362df1073_5 (total part : Nat) :
    check_073362df1073_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_073362df1073_5 3 1, check_073362df1073_5 3 2, check_073362df1073_5 3 3, check_073362df1073_5 0 0, check_073362df1073_5 3 4) =
    (false, true, true, false, false) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文
第十条　自治州人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程和会议其他准备事项的决定。预备会议由自治州人民代表大会常务委员会主持。每届自治州人民代表大会第一次会议的预备会议，由上届人民代表大会常务委员会主持。
预备会议选举和决定事项，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_073362df1073_10 := moreThanHalf
theorem rule_073362df1073_10 (total yes : Nat) :
    check_073362df1073_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_073362df1073_10 6 3, check_073362df1073_10 6 4, check_073362df1073_10 5 3, check_073362df1073_10 5 6, check_073362df1073_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文
第十二条　主席团主持自治州人民代表大会会议。
主席团的主要职责：
（一）主持自治州人民代表大会会议；
（二）领导自治州人民代表大会秘书处和各专门委员会的工作；
（三）向会议提出议案和各项决议草案；
（四）组织审议列入会议议程的议案和有关报告；
（五）依法提出自治州国家机关领导人员和出席自治区人民代表大会代表的人选；
（六）提出选举和通过表决的具体办法草案；
（七）决定会议日程；
（八）决定副秘书长的人选；
（九）决定会议期间代表提出议案的截止时间；
（十）决定议案、质询案、罢免案的审议程序和处理意见；
（十一）组织宪法宣誓；
（十二）发布公告；
（十三）其他需要由主席团决定的事项。
主席团会议有三分之二以上的主席团成员出席，始得举行；主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_073362df1073_12 := moreThanHalf
theorem rule_073362df1073_12 (total yes : Nat) :
    check_073362df1073_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_073362df1073_12 6 3, check_073362df1073_12 6 4, check_073362df1073_12 5 3, check_073362df1073_12 5 6, check_073362df1073_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文
第十四条　主席团常务主席的职责：
（一）召集并主持主席团会议；
（二）对属于主席团职权范围内的事项向主席团提出建议；
（三）根据会议进展情况对会议日程安排进行必要的调整；
（四）召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；
（五）根据主席团的授权，处理主席团职责范围内的其他事项。
主席团常务主席决定事项，由常务主席全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_073362df1073_14 := moreThanHalf
theorem rule_073362df1073_14 (total yes : Nat) :
    check_073362df1073_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_073362df1073_14 6 3, check_073362df1073_14 6 4, check_073362df1073_14 5 3, check_073362df1073_14 5 6, check_073362df1073_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文
第三十一条　自治州人民代表大会代表有权向自治州人民代表大会提出对各方面工作的建议、批评和意见。建议、批评和意见应当明确具体，注意反映实际情况和问题。
代表建议、批评和意见由自治州人民代表大会常务委员会的办事机构交有关机关、组织研究办理。承办单位应当自交办之日起三个月内，至迟不超过六个月，予以答复。代表对答复不满意的，可以提出意见，要求承办单位重新办理并书面答复。
代表提出的建议、批评和意见，有关机关和组织能够在会议期间办理的，应当即时办理答复。
数量上限 · 「不超过六个月」
-/
def check_073362df1073_31 := ceilingMet 6
theorem rule_073362df1073_31 (actual : Nat) : check_073362df1073_31 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_073362df1073_31 5, check_073362df1073_31 6, check_073362df1073_31 7) = (true, true, false) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文
第五十七条　自治州人民代表大会会议表决议案，采用无记名投票、举手表决或者其他方式。表决由全体代表的过半数通过，表决结果由会议主持人当场宣布。
预备会议、主席团会议表决的方式，适用前款规定。
自治州人民代表大会全体会议表决议案，代表可以表示赞成、反对或者弃权。
过半数 · 「过半数」
-/
def check_073362df1073_57 := moreThanHalf
theorem rule_073362df1073_57 (total yes : Nat) :
    check_073362df1073_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_073362df1073_57 6 3, check_073362df1073_57 6 4, check_073362df1073_57 5 3, check_073362df1073_57 5 6, check_073362df1073_57 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
