import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文
第二十九条　自治条例、单行条例、地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出修改情况的汇报或者审议结果的报告和草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_07667c5b673a_29 := moreThanHalf
theorem rule_07667c5b673a_29 (total yes : Nat) :
    check_07667c5b673a_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07667c5b673a_29 6 3, check_07667c5b673a_29 6 4, check_07667c5b673a_29 5 3, check_07667c5b673a_29 5 6, check_07667c5b673a_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文
第四十六条　地方性法规草案修改稿和审议结果的报告经常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，经主任会议决定，提交本次常务委员会会议表决。地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关专门委员会进一步审议。
提请常务委员会全体会议表决的地方性法规案，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_07667c5b673a_46 := moreThanHalf
theorem rule_07667c5b673a_46 (total yes : Nat) :
    check_07667c5b673a_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07667c5b673a_46 6 3, check_07667c5b673a_46 6 4, check_07667c5b673a_46 5 3, check_07667c5b673a_46 5 6, check_07667c5b673a_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文
第五十三条　自治条例、单行条例、地方性法规解释草案由法工委拟订，报主任会议决定列入常务委员会会议议程，经过常务委员会会议审议，由法制委员会根据审议意见进行修改，提出解释草案表决稿，经常务委员会全体组成人员过半数通过，报请省人大常委会批准后，由常务委员会发布公告予以公布。
自治条例、单行条例、地方性法规解释与自治条例、单行条例、地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_07667c5b673a_53 := moreThanHalf
theorem rule_07667c5b673a_53 (total yes : Nat) :
    check_07667c5b673a_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07667c5b673a_53 6 3, check_07667c5b673a_53 6 4, check_07667c5b673a_53 5 3, check_07667c5b673a_53 5 6, check_07667c5b673a_53 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
