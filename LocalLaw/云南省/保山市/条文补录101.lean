import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文
第二十一条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6ff3f224b483_21 := moreThanHalf
theorem rule_6ff3f224b483_21 (total yes : Nat) :
    check_6ff3f224b483_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6ff3f224b483_21 6 3, check_6ff3f224b483_21 6 4, check_6ff3f224b483_21 5 3, check_6ff3f224b483_21 5 6, check_6ff3f224b483_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文
第三十四条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_6ff3f224b483_34 := moreThanHalf
theorem rule_6ff3f224b483_34 (total yes : Nat) :
    check_6ff3f224b483_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6ff3f224b483_34 6 3, check_6ff3f224b483_34 6 4, check_6ff3f224b483_34 5 3, check_6ff3f224b483_34 5 6, check_6ff3f224b483_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文
第四十七条　列入年度立法计划的地方性法规案，有关委员会应当通过多种形式征求市人民代表大会代表，县级人民代表大会常务委员会，有关部门、组织和专家的意见。
有关委员会应当将地方性法规草案通过网站、报刊或者其他媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
数量下限 · 「不少于30日」
-/
def check_6ff3f224b483_47 := floorMet 30
theorem rule_6ff3f224b483_47 (actual : Nat) : check_6ff3f224b483_47 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6ff3f224b483_47 29, check_6ff3f224b483_47 30, check_6ff3f224b483_47 31) = (false, true, true) := by decide

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文
第四十条　鼓励行政事业单位、国有企业盘活资产，以委托运营、租赁等方式开展养老服务。采用租赁方式的，应当符合法律法规规定，租赁期限最长不超过20年；租赁期限届满后，经双方协商一致，可以续订租赁合同。采用委托运营方式的，运营期限由委托方和受委托方依法协商确定。
数量上限 · 「不超过20年」
-/
def check_a71f237d9f2d_40 := ceilingMet 20
theorem rule_a71f237d9f2d_40 (actual : Nat) : check_a71f237d9f2d_40 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_a71f237d9f2d_40 19, check_a71f237d9f2d_40 20, check_a71f237d9f2d_40 21) = (true, true, false) := by decide

end LocalLaw.Supplement
