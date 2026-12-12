import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文
第二十六条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
经自治州人民代表大会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本章规定的程序重新提出，由主席团会议决定是否列入会议议程，提请自治州人民代表大会审议决定。
过半数 · 「过半数」
-/
def check_1d541eeecafa_26 := moreThanHalf
theorem rule_1d541eeecafa_26 (total yes : Nat) :
    check_1d541eeecafa_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1d541eeecafa_26 6 3, check_1d541eeecafa_26 6 4, check_1d541eeecafa_26 5 3, check_1d541eeecafa_26 5 6, check_1d541eeecafa_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文
第四十一条　常务委员会会议表决法规案，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_1d541eeecafa_41 := moreThanHalf
theorem rule_1d541eeecafa_41 (total yes : Nat) :
    check_1d541eeecafa_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1d541eeecafa_41 6 3, check_1d541eeecafa_41 6 4, check_1d541eeecafa_41 5 3, check_1d541eeecafa_41 5 6, check_1d541eeecafa_41 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
