import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文
第三十三条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_5da7cfe53458_33 := moreThanHalf
theorem rule_5da7cfe53458_33 (total yes : Nat) :
    check_5da7cfe53458_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5da7cfe53458_33 6 3, check_5da7cfe53458_33 6 4, check_5da7cfe53458_33 5 3, check_5da7cfe53458_33 5 6, check_5da7cfe53458_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文
第五十八条　常务委员会全体会议对法规草案进行表决时，有修正案的，先表决修正案。修正案应当在表决前宣读。
经主任会议决定，常务委员会全体会议可以对法规草案中有重大争议的条款先行表决。
表决以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5da7cfe53458_58 := moreThanHalf
theorem rule_5da7cfe53458_58 (total yes : Nat) :
    check_5da7cfe53458_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5da7cfe53458_58 6 3, check_5da7cfe53458_58 6 4, check_5da7cfe53458_58 5 3, check_5da7cfe53458_58 5 6, check_5da7cfe53458_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文
第七十一条　法规解释草案表决稿经常务委员会全体组成人员的过半数通过，由市人民代表大会常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_5da7cfe53458_71 := moreThanHalf
theorem rule_5da7cfe53458_71 (total yes : Nat) :
    check_5da7cfe53458_71 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5da7cfe53458_71 6 3, check_5da7cfe53458_71 6 4, check_5da7cfe53458_71 5 3, check_5da7cfe53458_71 5 6, check_5da7cfe53458_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文
第十条　在关圣文化建筑群建设控制地带内修建的建筑物或者构筑物，其风格、体量、色调应当与关圣文化建筑群的历史风貌相协调。工程设计方案依法经批准后方可实施。
关圣文化建筑群的一类建设控制地带内现有的平房应当加强维护，除采用传统建筑形式外，建筑层数不得超过两层，坡屋顶屋脊最高处不得超过9米，且不能使用庑殿顶形式，屋顶、外墙贴面不得使用彩色装饰；建筑密度不得超过40%；不符合要求的建筑物、构筑物，应当采用传统建筑形式进行改造。
关圣文化建筑群的二类建设控制地带内的建筑物、构筑物不得超过三层、高度不超过12米，建筑密度不得超过50%。
数量上限 · 「不得超过9米」
-/
def check_4be78726363f_10 := ceilingMet 9
theorem rule_4be78726363f_10 (actual : Nat) : check_4be78726363f_10 actual = true ↔ actual - 9 = 0 :=
  ceiling_excess 9 actual
example : (check_4be78726363f_10 8, check_4be78726363f_10 9, check_4be78726363f_10 10) = (true, true, false) := by decide

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文
第二十条　在免费的临时停车泊位内持续停放机动车不得超过四十八小时。
数量上限 · 「不得超过四十八小时」
-/
def check_91f42dcfaf89_20 := ceilingMet 48
theorem rule_91f42dcfaf89_20 (actual : Nat) : check_91f42dcfaf89_20 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_91f42dcfaf89_20 47, check_91f42dcfaf89_20 48, check_91f42dcfaf89_20 49) = (true, true, false) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第十二条　电梯土建工程防渗漏保修期限不少于五年，自工程竣工验收合格之日起计算。
既有住宅加装电梯，土建施工应当符合工程质量要求，防渗漏保修期限应当符合前款规定。
数量下限 · 「不少于五年」
-/
def check_06d3b005f081_12 := floorMet 5
theorem rule_06d3b005f081_12 (actual : Nat) : check_06d3b005f081_12 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_06d3b005f081_12 4, check_06d3b005f081_12 5, check_06d3b005f081_12 6) = (false, true, true) := by decide

end LocalLaw.Supplement
