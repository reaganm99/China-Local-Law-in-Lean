import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文
第三十条　自治条例、单行条例、地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出自治条例、单行条例、地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ce90999cf0a1_30 := moreThanHalf
theorem rule_ce90999cf0a1_30 (total yes : Nat) :
    check_ce90999cf0a1_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ce90999cf0a1_30 6 3, check_ce90999cf0a1_30 6 4, check_ce90999cf0a1_30 5 3, check_ce90999cf0a1_30 5 6, check_ce90999cf0a1_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不予公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于二十日」
-/
def check_ce90999cf0a1_42 := floorMet 20
theorem rule_ce90999cf0a1_42 (actual : Nat) : check_ce90999cf0a1_42 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_ce90999cf0a1_42 19, check_ce90999cf0a1_42 20, check_ce90999cf0a1_42 21) = (false, true, true) := by decide

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文
第四十五条　地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_ce90999cf0a1_45 := moreThanHalf
theorem rule_ce90999cf0a1_45 (total yes : Nat) :
    check_ce90999cf0a1_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ce90999cf0a1_45 6 3, check_ce90999cf0a1_45 6 4, check_ce90999cf0a1_45 5 3, check_ce90999cf0a1_45 5 6, check_ce90999cf0a1_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文
第五十一条　自治条例、单行条例、地方性法规解释草案由常务委员会法制工作委员会拟订，由主任会议决定列入常务委员会会议议程，经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出表决稿，经常务委员会全体组成人员的过半数通过，报请省人大常委会批准后，由常务委员会发布公告予以公布。
自治条例、单行条例、地方性法规解释与自治条例、单行条例、地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_ce90999cf0a1_51 := moreThanHalf
theorem rule_ce90999cf0a1_51 (total yes : Nat) :
    check_ce90999cf0a1_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ce90999cf0a1_51 6 3, check_ce90999cf0a1_51 6 4, check_ce90999cf0a1_51 5 3, check_ce90999cf0a1_51 5 6, check_ce90999cf0a1_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文
第十三条　本州集中供热期不少于6个月。各地具体供热期限由各县人民政府确定，并向社会公布。如遇异常低温等情况，县人民政府可以决定提前供热或者延长供热期限，并对提前供热或者延长供热期限发生的费用给予适当补贴。
医院、幼儿园、学校、养老院、福利院等对供热期有特殊要求的，可以与供热单位另行约定；供热单位应当按照约定予以保障。
数量下限 · 「不少于6个月」
-/
def check_9c863a61df97_13 := floorMet 6
theorem rule_9c863a61df97_13 (actual : Nat) : check_9c863a61df97_13 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_9c863a61df97_13 5, check_9c863a61df97_13 6, check_9c863a61df97_13 7) = (false, true, true) := by decide

end LocalLaw.Supplement
