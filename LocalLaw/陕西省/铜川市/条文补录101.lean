import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文
第二十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_75f8636c416e_20 := moreThanHalf
theorem rule_75f8636c416e_20 (total yes : Nat) :
    check_75f8636c416e_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75f8636c416e_20 6 3, check_75f8636c416e_20 6 4, check_75f8636c416e_20 5 3, check_75f8636c416e_20 5 6, check_75f8636c416e_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文
第三十六条　法规草案审议稿经常务委员会会议审议后，常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_75f8636c416e_36 := moreThanHalf
theorem rule_75f8636c416e_36 (total yes : Nat) :
    check_75f8636c416e_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75f8636c416e_36 6 3, check_75f8636c416e_36 6 4, check_75f8636c416e_36 5 3, check_75f8636c416e_36 5 6, check_75f8636c416e_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文
第四十七条　市地方性法规解释草案表决稿由市人民代表大会常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_75f8636c416e_47 := moreThanHalf
theorem rule_75f8636c416e_47 (total yes : Nat) :
    check_75f8636c416e_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75f8636c416e_47 6 3, check_75f8636c416e_47 6 4, check_75f8636c416e_47 5 3, check_75f8636c416e_47 5 6, check_75f8636c416e_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文
第五十七条　市地方性法规应当明确规定施行日期。
市地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_75f8636c416e_57 := floorMet 3
theorem rule_75f8636c416e_57 (actual : Nat) : check_75f8636c416e_57 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_75f8636c416e_57 2, check_75f8636c416e_57 3, check_75f8636c416e_57 4) = (false, true, true) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文
第七十二条　依照本条例第七十一条第二款规定，提请市人民代表大会常务委员会裁决的，由市人民代表大会常务委员会法制工作委员会进行审查，提出意见，经法制委员会审议提出裁决决定草案，由常务委员会主任会议决定，列入常务委员会会议议程。裁决决定草案经常务委员会会议审议，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_75f8636c416e_72 := moreThanHalf
theorem rule_75f8636c416e_72 (total yes : Nat) :
    check_75f8636c416e_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75f8636c416e_72 6 3, check_75f8636c416e_72 6 4, check_75f8636c416e_72 5 3, check_75f8636c416e_72 5 6, check_75f8636c416e_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文
第三十一条　违反本条例第十三条第四款规定，损毁核定公布为文物保护单位的照金革命旧址保护标志和界碑的，由公安机关给予警告，责令改正，可以并处二百元以下罚款；造成损失的，依法承担民事责任。
罚款上限 · 「二百元以下罚款」
-/
def check_0b59817a509b_31 := ceilingMet 20000
theorem rule_0b59817a509b_31 (actual : Nat) : check_0b59817a509b_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_0b59817a509b_31 19999, check_0b59817a509b_31 20000, check_0b59817a509b_31 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
