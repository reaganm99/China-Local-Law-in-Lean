import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文
第二十三条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议的意见进行修改后，提出法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。经大会全体会议表决未获得通过的法规案，如果提案人认为必须制定的，可以按照本章规定的程序重新提出。
过半数 · 「过半数」
-/
def check_de809fdb6188_23 := moreThanHalf
theorem rule_de809fdb6188_23 (total yes : Nat) :
    check_de809fdb6188_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_de809fdb6188_23 6 3, check_de809fdb6188_23 6 4, check_de809fdb6188_23 5 3, check_de809fdb6188_23 5 6, check_de809fdb6188_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文
第三十八条　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，也可以分别表决。
交付常务委员会会议表决的法规案，以常务委员会全体组成人员的过半数通过。经常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定的，可以按照本章规定的程序重新提出。
过半数 · 「过半数」
-/
def check_de809fdb6188_38 := moreThanHalf
theorem rule_de809fdb6188_38 (total yes : Nat) :
    check_de809fdb6188_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_de809fdb6188_38 6 3, check_de809fdb6188_38 6 4, check_de809fdb6188_38 5 3, check_de809fdb6188_38 5 6, check_de809fdb6188_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文
第四十一条　自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例，如果条文本身需要进一步明确具体含义或者实施后出现新的情况，需要明确适用依据的，由自治州人民代表大会常务委员会负责解释。
地方性法规、自治条例和单行条例解释草案由自治州人民代表大会常务委员会有关工作机构研究拟定，报主任会议决定列入常务委员会会议议程，经过常务委员会会议审议，由法制委员会根据审议意见进行统一审议，提出解释草案表决稿，由主任会议决定交付全体会议表决，经常务委员会全体组成人员过半数通过，报自治区人民代表大会常务委员会批准。
地方性法规、自治条例、单行条例解释与地方性法规、自治条例和单行条例具有同等效力。
自治州人民代表大会常务委员会法制工作机构可以会同有关工作机构，对自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例有关具体问题的询问予以研究答复，并报自治州人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_de809fdb6188_41 := moreThanHalf
theorem rule_de809fdb6188_41 (total yes : Nat) :
    check_de809fdb6188_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_de809fdb6188_41 6 3, check_de809fdb6188_41 6 4, check_de809fdb6188_41 5 3, check_de809fdb6188_41 5 6, check_de809fdb6188_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文
第六条　自治州人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_e565cc57b887_6 := fractionMin 2 3
theorem rule_e565cc57b887_6 (total part : Nat) :
    check_e565cc57b887_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_e565cc57b887_6 3 1, check_e565cc57b887_6 3 2, check_e565cc57b887_6 3 3, check_e565cc57b887_6 0 0, check_e565cc57b887_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文
第十二条　自治州人民代表大会会议由主席团主持。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_e565cc57b887_12 := moreThanHalf
theorem rule_e565cc57b887_12 (total yes : Nat) :
    check_e565cc57b887_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e565cc57b887_12 6 3, check_e565cc57b887_12 6 4, check_e565cc57b887_12 5 3, check_e565cc57b887_12 5 6, check_e565cc57b887_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文
第四十条　自治州人民代表大会会议选举前，候选人的提名人或者推荐人，应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。主席团应当将候选人的基本情况印发代表。经各代表团酝酿协商后，由主席团根据多数代表的意见，确定正式候选人名单。
自治州人民代表大会选举自治区人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_e565cc57b887_40 := floorMet 2
theorem rule_e565cc57b887_40 (actual : Nat) : check_e565cc57b887_40 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e565cc57b887_40 1, check_e565cc57b887_40 2, check_e565cc57b887_40 3) = (false, true, true) := by decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文
第六十条　自治州人民代表大会全体会议表决议案，采用举手表决或者其他方式，由全体代表的过半数通过。代表可以表示赞成，可以表示反对，也可以表示弃权。表决结果由会议主持人当场宣布。
预备会议、主席团会议表决的方式，适用前款的规定。
过半数 · 「过半数」
-/
def check_e565cc57b887_60 := moreThanHalf
theorem rule_e565cc57b887_60 (total yes : Nat) :
    check_e565cc57b887_60 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e565cc57b887_60 6 3, check_e565cc57b887_60 6 4, check_e565cc57b887_60 5 3, check_e565cc57b887_60 5 6, check_e565cc57b887_60 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
