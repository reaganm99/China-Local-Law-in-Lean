import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
原文
第二十二条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_652c6102c8f6_22 := moreThanHalf
theorem rule_652c6102c8f6_22 (total yes : Nat) :
    check_652c6102c8f6_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_652c6102c8f6_22 6 3, check_652c6102c8f6_22 6 4, check_652c6102c8f6_22 5 3, check_652c6102c8f6_22 5 6, check_652c6102c8f6_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
原文
第三十五条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_652c6102c8f6_35 := moreThanHalf
theorem rule_652c6102c8f6_35 (total yes : Nat) :
    check_652c6102c8f6_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_652c6102c8f6_35 6 3, check_652c6102c8f6_35 6 4, check_652c6102c8f6_35 5 3, check_652c6102c8f6_35 5 6, check_652c6102c8f6_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
原文
第四十八条　列入年度立法计划的法规案，有关委员会应当通过多种形式征求自治州人民代表大会代表，县级人民代表大会常务委员会，有关部门、组织和专家的意见。
有关委员会应当将法规草案通过自治州人民代表大会常务委员会门户网站、报刊或者其他媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
拟提请审议的法规案，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
数量下限 · 「不少于30日」
-/
def check_652c6102c8f6_48 := floorMet 30
theorem rule_652c6102c8f6_48 (actual : Nat) : check_652c6102c8f6_48 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_652c6102c8f6_48 29, check_652c6102c8f6_48 30, check_652c6102c8f6_48 31) = (false, true, true) := by decide

end LocalLaw.Supplement
