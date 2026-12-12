import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_995ca5643240_28 := moreThanHalf
theorem rule_995ca5643240_28 (total yes : Nat) :
    check_995ca5643240_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_995ca5643240_28 6 3, check_995ca5643240_28 6 4, check_995ca5643240_28 5 3, check_995ca5643240_28 5 6, check_995ca5643240_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文
第五十条　交付常务委员会会议表决的法规案，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决；根据单独表决的情况，可以将法规草案表决稿交付表决，或者暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_995ca5643240_50 := moreThanHalf
theorem rule_995ca5643240_50 (total yes : Nat) :
    check_995ca5643240_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_995ca5643240_50 6 3, check_995ca5643240_50 6 4, check_995ca5643240_50 5 3, check_995ca5643240_50 5 6, check_995ca5643240_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文
第六条　自治州人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_ff1f610a09ca_6 := fractionMin 2 3
theorem rule_ff1f610a09ca_6 (total part : Nat) :
    check_ff1f610a09ca_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_ff1f610a09ca_6 3 1, check_ff1f610a09ca_6 3 2, check_ff1f610a09ca_6 3 3, check_ff1f610a09ca_6 0 0, check_ff1f610a09ca_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文
第十一条　主席团主持自治州人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_ff1f610a09ca_11 := moreThanHalf
theorem rule_ff1f610a09ca_11 (total yes : Nat) :
    check_ff1f610a09ca_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff1f610a09ca_11 6 3, check_ff1f610a09ca_11 6 4, check_ff1f610a09ca_11 5 3, check_ff1f610a09ca_11 5 6, check_ff1f610a09ca_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文
第十三条　主席团常务主席召集并主持主席团会议。主席团第一次会议第一阶段会议由自治州人民代表大会常务委员会主任召集并主持，推选主席团常务主席；第二阶段会议由推选出的主席团常务主席主持。
主席团常务主席可以对属于主席团职权范围内的事项向主席团提出建议，并可以对会议日程安排作必要的调整。
主席团常务主席决定事项，由常务主席全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_ff1f610a09ca_13 := moreThanHalf
theorem rule_ff1f610a09ca_13 (total yes : Nat) :
    check_ff1f610a09ca_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff1f610a09ca_13 6 3, check_ff1f610a09ca_13 6 4, check_ff1f610a09ca_13 5 3, check_ff1f610a09ca_13 5 6, check_ff1f610a09ca_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文
第三十三条　自治州人民代表大会代表向自治州人民代表大会提出的对各方面工作的建议、批评和意见，由自治州人民代表大会常务委员会的办事机构交由有关机关、组织研究办理。承办单位负责自交办之日起三个月内，至迟不超过六个月，予以答复。代表对答复不满意的，可以提出意见，要求承办单位重新办理并书面答复。代表提出的建议、批评和意见，有关机关和组织能够在会议期间办理的，应当即时办理答复。
数量上限 · 「不超过六个月」
-/
def check_ff1f610a09ca_33 := ceilingMet 6
theorem rule_ff1f610a09ca_33 (actual : Nat) : check_ff1f610a09ca_33 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ff1f610a09ca_33 5, check_ff1f610a09ca_33 6, check_ff1f610a09ca_33 7) = (true, true, false) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文
第五十九条　自治州人民代表大会全体会议表决议案，代表可以表示赞成，可以表示反对，也可以表示弃权。
自治州人民代表大会全体会议表决议案，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_ff1f610a09ca_59 := moreThanHalf
theorem rule_ff1f610a09ca_59 (total yes : Nat) :
    check_ff1f610a09ca_59 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff1f610a09ca_59 6 3, check_ff1f610a09ca_59 6 4, check_ff1f610a09ca_59 5 3, check_ff1f610a09ca_59 5 6, check_ff1f610a09ca_59 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
