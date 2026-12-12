import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文
第二十七条　自治条例、单行条例、地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出自治条例、单行条例、地方性法规草案修改情况的汇报和草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_210033aa5c82_27 := moreThanHalf
theorem rule_210033aa5c82_27 (total yes : Nat) :
    check_210033aa5c82_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_210033aa5c82_27 6 3, check_210033aa5c82_27 6 4, check_210033aa5c82_27 5 3, check_210033aa5c82_27 5 6, check_210033aa5c82_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议初次审议后将地方性法规草案及其说明向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见情况向社会通报。
数量下限 · 「不少于二十日」
-/
def check_210033aa5c82_39 := floorMet 20
theorem rule_210033aa5c82_39 (actual : Nat) : check_210033aa5c82_39 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_210033aa5c82_39 19, check_210033aa5c82_39 20, check_210033aa5c82_39 21) = (false, true, true) := by decide

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文
第四十二条　地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议可以根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_210033aa5c82_42 := moreThanHalf
theorem rule_210033aa5c82_42 (total yes : Nat) :
    check_210033aa5c82_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_210033aa5c82_42 6 3, check_210033aa5c82_42 6 4, check_210033aa5c82_42 5 3, check_210033aa5c82_42 5 6, check_210033aa5c82_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文
第五十条　自治条例、单行条例、地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，并报请省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_210033aa5c82_50 := moreThanHalf
theorem rule_210033aa5c82_50 (total yes : Nat) :
    check_210033aa5c82_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_210033aa5c82_50 6 3, check_210033aa5c82_50 6 4, check_210033aa5c82_50 5 3, check_210033aa5c82_50 5 6, check_210033aa5c82_50 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
