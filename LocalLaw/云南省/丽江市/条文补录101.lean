import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文
第二十四条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ce7feb9a3e25_24 := moreThanHalf
theorem rule_ce7feb9a3e25_24 (total yes : Nat) :
    check_ce7feb9a3e25_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ce7feb9a3e25_24 6 3, check_ce7feb9a3e25_24 6 4, check_ce7feb9a3e25_24 5 3, check_ce7feb9a3e25_24 5 6, check_ce7feb9a3e25_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文
第四十二条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ce7feb9a3e25_42 := moreThanHalf
theorem rule_ce7feb9a3e25_42 (total yes : Nat) :
    check_ce7feb9a3e25_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ce7feb9a3e25_42 6 3, check_ce7feb9a3e25_42 6 4, check_ce7feb9a3e25_42 5 3, check_ce7feb9a3e25_42 5 6, check_ce7feb9a3e25_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文
第五十一条　地方性法规涉及公民、法人和其他组织重要权益或者需要做必要的实施准备工作的，从公布到施行的时间一般不少于30日，必须立即实施的除外。
数量下限 · 「不少于30日」
-/
def check_ce7feb9a3e25_51 := floorMet 30
theorem rule_ce7feb9a3e25_51 (actual : Nat) : check_ce7feb9a3e25_51 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ce7feb9a3e25_51 29, check_ce7feb9a3e25_51 30, check_ce7feb9a3e25_51 31) = (false, true, true) := by decide

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文
第五十五条　列入年度立法计划的地方性法规案，有关委员会应当通过多种形式征求市人民代表大会代表，县级人民代表大会常务委员会，有关部门、组织和专家的意见。
有关委员会应当将地方性法规草案通过网站、报刊或者其他媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
数量下限 · 「不少于30日」
-/
def check_ce7feb9a3e25_55 := floorMet 30
theorem rule_ce7feb9a3e25_55 (actual : Nat) : check_ce7feb9a3e25_55 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ce7feb9a3e25_55 29, check_ce7feb9a3e25_55 30, check_ce7feb9a3e25_55 31) = (false, true, true) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第二十九条　市、县（区）人民政府在高考、中考或者其他重大社会活动期间，可以对特定区域内可能产生环境噪声污染的建筑施工、商业经营、交通运输等活动采取临时限制措施，并提前10日向社会公告。
提前量 · 「提前10日」
-/
def check_66e083786c55_29 := leadDifference 10
theorem rule_66e083786c55_29 (actual : Nat) : check_66e083786c55_29 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_66e083786c55_29 9, check_66e083786c55_29 10, check_66e083786c55_29 11) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
