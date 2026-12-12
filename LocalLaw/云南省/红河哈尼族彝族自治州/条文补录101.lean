import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文
第二十三条　法规草案修改稿经各代表团审议，地方性法规案由法制委员会，自治条例、单行条例由民族外事侨务委员会，根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9610556b394a_23 := moreThanHalf
theorem rule_9610556b394a_23 (total yes : Nat) :
    check_9610556b394a_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9610556b394a_23 6 3, check_9610556b394a_23 6 4, check_9610556b394a_23 5 3, check_9610556b394a_23 5 6, check_9610556b394a_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文
第三十五条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，向主任会议作地方性法规草案修改情况的汇报，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9610556b394a_35 := moreThanHalf
theorem rule_9610556b394a_35 (total yes : Nat) :
    check_9610556b394a_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9610556b394a_35 6 3, check_9610556b394a_35 6 4, check_9610556b394a_35 5 3, check_9610556b394a_35 5 6, check_9610556b394a_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文
第五十条　列入年度立法计划的法规案，有关委员会应当通过多种形式征求自治州人民代表大会代表、县级人民代表大会常务委员会、有关部门、组织和专家的意见。
有关委员会应当将法规草案通过红河州人大网和州级主要媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
数量下限 · 「不少于30日」
-/
def check_9610556b394a_50 := floorMet 30
theorem rule_9610556b394a_50 (actual : Nat) : check_9610556b394a_50 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9610556b394a_50 29, check_9610556b394a_50 30, check_9610556b394a_50 31) = (false, true, true) := by decide

end LocalLaw.Supplement
