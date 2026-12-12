import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文
第三十三条　法规草案修改稿经各代表团审议后，由自治州人民代表大会法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e170ceb835b4_33 := moreThanHalf
theorem rule_e170ceb835b4_33 (total yes : Nat) :
    check_e170ceb835b4_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e170ceb835b4_33 6 3, check_e170ceb835b4_33 6 4, check_e170ceb835b4_33 5 3, check_e170ceb835b4_33 5 6, check_e170ceb835b4_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文
第四十五条　法规案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e170ceb835b4_45 := moreThanHalf
theorem rule_e170ceb835b4_45 (total yes : Nat) :
    check_e170ceb835b4_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e170ceb835b4_45 6 3, check_e170ceb835b4_45 6 4, check_e170ceb835b4_45 5 3, check_e170ceb835b4_45 5 6, check_e170ceb835b4_45 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
