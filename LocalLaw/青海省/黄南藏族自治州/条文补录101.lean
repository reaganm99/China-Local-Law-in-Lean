import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文
第三十条　自治条例、单行条例、地方性法规草案修改稿经各代表团审议后，由法制委员会根据审议意见进行修改，提出法规、条例草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_79f67560119f_30 := moreThanHalf
theorem rule_79f67560119f_30 (total yes : Nat) :
    check_79f67560119f_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_79f67560119f_30 6 3, check_79f67560119f_30 6 4, check_79f67560119f_30 5 3, check_79f67560119f_30 5 6, check_79f67560119f_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文
第四十三条　地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_79f67560119f_43 := moreThanHalf
theorem rule_79f67560119f_43 (total yes : Nat) :
    check_79f67560119f_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_79f67560119f_43 6 3, check_79f67560119f_43 6 4, check_79f67560119f_43 5 3, check_79f67560119f_43 5 6, check_79f67560119f_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文
第四十九条　自治条例、单行条例、地方性法规解释草案由常务委员会法制工作委员会拟订，由主任会议决定列入常务委员会会议议程，经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出解释草案表决稿，经常务委员会全体组成人员的过半数通过，报请省人大常委会批准后，由常务委员会发布公告予以公布。
自治条例、单行条例、地方性法规解释与自治条例、单行条例、地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_79f67560119f_49 := moreThanHalf
theorem rule_79f67560119f_49 (total yes : Nat) :
    check_79f67560119f_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_79f67560119f_49 6 3, check_79f67560119f_49 6 4, check_79f67560119f_49 5 3, check_79f67560119f_49 5 6, check_79f67560119f_49 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
