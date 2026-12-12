import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b81f696610d8_28 := moreThanHalf
theorem rule_b81f696610d8_28 (total yes : Nat) :
    check_b81f696610d8_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b81f696610d8_28 6 3, check_b81f696610d8_28 6 4, check_b81f696610d8_28 5 3, check_b81f696610d8_28 5 6, check_b81f696610d8_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第四十一条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_b81f696610d8_41 := moreThanHalf
theorem rule_b81f696610d8_41 (total yes : Nat) :
    check_b81f696610d8_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b81f696610d8_41 6 3, check_b81f696610d8_41 6 4, check_b81f696610d8_41 5 3, check_b81f696610d8_41 5 6, check_b81f696610d8_41 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
