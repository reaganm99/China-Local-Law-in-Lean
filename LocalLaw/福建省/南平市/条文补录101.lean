import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第三十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_650a97aa7304_30 := moreThanHalf
theorem rule_650a97aa7304_30 (total yes : Nat) :
    check_650a97aa7304_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_650a97aa7304_30 6 3, check_650a97aa7304_30 6 4, check_650a97aa7304_30 5 3, check_650a97aa7304_30 5 6, check_650a97aa7304_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第四十条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_650a97aa7304_40 := moreThanHalf
theorem rule_650a97aa7304_40 (total yes : Nat) :
    check_650a97aa7304_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_650a97aa7304_40 6 3, check_650a97aa7304_40 6 4, check_650a97aa7304_40 5 3, check_650a97aa7304_40 5 6, check_650a97aa7304_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文
第四十九条　市人民代表大会常务委员会对法规进行解释，由法制工作委员会会同有关专门委员会、常务委员会有关工作机构研究拟定法规解释草案，经主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，并按照本条例第四十四条规定的程序，报省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_650a97aa7304_49 := moreThanHalf
theorem rule_650a97aa7304_49 (total yes : Nat) :
    check_650a97aa7304_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_650a97aa7304_49 6 3, check_650a97aa7304_49 6 4, check_650a97aa7304_49 5 3, check_650a97aa7304_49 5 6, check_650a97aa7304_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第十四条　延平、建阳等城区内涝防治设计重现期不得低于30年；邵武、武夷山、建瓯、顺昌、浦城、光泽、松溪、政和等城区内涝防治设计重现期不得低于20年。
数量下限 · 「不得低于30年」
-/
def check_1d6a08926a99_14 := floorMet 30
theorem rule_1d6a08926a99_14 (actual : Nat) : check_1d6a08926a99_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1d6a08926a99_14 29, check_1d6a08926a99_14 30, check_1d6a08926a99_14 31) = (false, true, true) := by decide

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文
第二十五条　每日十三时至十五时、二十时至次日八时，在已竣工交付使用的居民住宅楼、商住综合楼内，禁止进行产生环境噪声污染的装修活动。
中考、高考等特殊期间，市、县（市、区）人民政府应当对产生环境噪声污染的建筑施工作业、装修活动时间和区域作出限制性规定，并提前七日向社会公告。
提前量 · 「提前七日」
-/
def check_f5323bec3bc2_25 := leadDifference 7
theorem rule_f5323bec3bc2_25 (actual : Nat) : check_f5323bec3bc2_25 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_f5323bec3bc2_25 6, check_f5323bec3bc2_25 7, check_f5323bec3bc2_25 8) = (-1, 0, 1) := by decide

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文
第六条　市、县级人民政府应当组织水利、自然资源、城乡规划、交通运输、林业等行政主管部门，根据河流生态空间管制的需要以及省人民政府规定的界限标准，按照生态优先、应保尽保和强化管控、应划尽划的原则，对穿越城市、镇、村庄建成区的河段，应当在河道岸线外侧划定宽度不少于五十米的区域作为河岸生态地保护范围；其他河段应当在河道岸线外侧划定宽度不少于一百米的区域作为河岸生态地保护范围。
数量下限 · 「不少于五十米」
-/
def check_bbaf48241c89_6 := floorMet 50
theorem rule_bbaf48241c89_6 (actual : Nat) : check_bbaf48241c89_6 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_bbaf48241c89_6 49, check_bbaf48241c89_6 50, check_bbaf48241c89_6 51) = (false, true, true) := by decide

end LocalLaw.Supplement
