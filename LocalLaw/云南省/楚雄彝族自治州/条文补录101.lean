import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文
第二十三条　法规草案修改稿经各代表团审议后，由民族与外事侨务委员会或者法制委员会根据各代表团的审议意见进行修改，向主席团作法规草案修改情况的报告，提出法规草案表决稿，由主席团提请大会全体会议表决，以全体州人大代表的过半数通过。
过半数 · 「过半数」
-/
def check_8758a9f61eb9_23 := moreThanHalf
theorem rule_8758a9f61eb9_23 (total yes : Nat) :
    check_8758a9f61eb9_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8758a9f61eb9_23 6 3, check_8758a9f61eb9_23 6 4, check_8758a9f61eb9_23 5 3, check_8758a9f61eb9_23 5 6, check_8758a9f61eb9_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文
第三十七条　列入常务委员会会议议程的地方性法规案，有关委员会应当通过多种形式征求州人大代表、县（市）人民代表大会常务委员会、有关部门、组织和专家的意见。
有关委员会应当将地方性法规草案通过网站、报刊或者其他媒体向社会公开征求意见，主任会议决定不宜公开的除外。向社会公开征求意见的时间一般不少于30日。
数量下限 · 「不少于30日」
-/
def check_8758a9f61eb9_37 := floorMet 30
theorem rule_8758a9f61eb9_37 (actual : Nat) : check_8758a9f61eb9_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8758a9f61eb9_37 29, check_8758a9f61eb9_37 30, check_8758a9f61eb9_37 31) = (false, true, true) := by decide

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文
第四十四条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行研究，向主任会议作地方性法规草案修改情况的汇报，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_8758a9f61eb9_44 := moreThanHalf
theorem rule_8758a9f61eb9_44 (total yes : Nat) :
    check_8758a9f61eb9_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8758a9f61eb9_44 6 3, check_8758a9f61eb9_44 6 4, check_8758a9f61eb9_44 5 3, check_8758a9f61eb9_44 5 6, check_8758a9f61eb9_44 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
