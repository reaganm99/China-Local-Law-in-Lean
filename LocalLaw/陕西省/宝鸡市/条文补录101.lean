import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文
第二十二条　备案审查机构收到规范性文件以及对规范性文件提出的审查要求或者审查建议后，应当在三个月内提出审查意见。情况特殊的，可以适当延长审查期限，但一般不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_f87f02e04862_22 := ceilingMet 6
theorem rule_f87f02e04862_22 (actual : Nat) : check_f87f02e04862_22 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f87f02e04862_22 5, check_f87f02e04862_22 6, check_f87f02e04862_22 7) = (true, true, false) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_b74a5cc24ea3_21 := moreThanHalf
theorem rule_b74a5cc24ea3_21 (total yes : Nat) :
    check_b74a5cc24ea3_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b74a5cc24ea3_21 6 3, check_b74a5cc24ea3_21 6 4, check_b74a5cc24ea3_21 5 3, check_b74a5cc24ea3_21 5 6, check_b74a5cc24ea3_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文
第三十七条　法规草案审议稿经常务委员会会议审议后，常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_b74a5cc24ea3_37 := moreThanHalf
theorem rule_b74a5cc24ea3_37 (total yes : Nat) :
    check_b74a5cc24ea3_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b74a5cc24ea3_37 6 3, check_b74a5cc24ea3_37 6 4, check_b74a5cc24ea3_37 5 3, check_b74a5cc24ea3_37 5 6, check_b74a5cc24ea3_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文
第四十九条　市地方性法规解释草案表决稿由市人民代表大会常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并向省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_b74a5cc24ea3_49 := moreThanHalf
theorem rule_b74a5cc24ea3_49 (total yes : Nat) :
    check_b74a5cc24ea3_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b74a5cc24ea3_49 6 3, check_b74a5cc24ea3_49 6 4, check_b74a5cc24ea3_49 5 3, check_b74a5cc24ea3_49 5 6, check_b74a5cc24ea3_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文
第五十八条　市地方性法规应当明确规定施行日期。
市地方性法规涉及公民、法人和其他组织重要权益调整或者需要做必要的实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_b74a5cc24ea3_58 := floorMet 3
theorem rule_b74a5cc24ea3_58 (actual : Nat) : check_b74a5cc24ea3_58 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_b74a5cc24ea3_58 2, check_b74a5cc24ea3_58 3, check_b74a5cc24ea3_58 4) = (false, true, true) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文
第七十六条　依照本条例第七十五条规定，提请市人民代表大会常务委员会裁决的，由市人民代表大会常务委员会法制工作委员会进行审查，提出意见，经法制委员会审议提出裁决决定草案，由常务委员会主任会议决定，列入常务委员会会议议程。裁决决定草案经常务委员会会议审议，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_b74a5cc24ea3_76 := moreThanHalf
theorem rule_b74a5cc24ea3_76 (total yes : Nat) :
    check_b74a5cc24ea3_76 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b74a5cc24ea3_76 6 3, check_b74a5cc24ea3_76 6 4, check_b74a5cc24ea3_76 5 3, check_b74a5cc24ea3_76 5 6, check_b74a5cc24ea3_76 0 0) =
    (false, true, true, false, false) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文
第三十九条　违反本条例第二十三条规定，未及时补缺、修复的，由市容环卫行政主管部门责令限期改正，可处两万元以下的罚款；造成损失的予以赔偿。
罚款上限 · 「两万元以下的罚款」
-/
def check_17caea9dfeb5_39 := ceilingMet 2000000
theorem rule_17caea9dfeb5_39 (actual : Nat) : check_17caea9dfeb5_39 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_17caea9dfeb5_39 1999999, check_17caea9dfeb5_39 2000000, check_17caea9dfeb5_39 2000001) = (true, true, false) := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文
第十六条　餐厨废弃物收集、运输单位应当遵守下列规定：
（一）按照环境卫生作业标准和规范及规定的时间、地点收运餐厨废弃物。每天到餐厨废弃物产生单位收运餐厨废弃物不得少于一次；
（二）按照规定的时间、路线，将餐厨废弃物运送到指定的处置场所；
（三）收集、运输餐厨废弃物的容器和车辆，应当密闭和整洁，并喷涂统一的标识标志；
（四）建立餐厨废弃物收运台账，并保存两年以上。
数量下限 · 「不得少于一次」
-/
def check_61bfda2ad365_16 := floorMet 1
theorem rule_61bfda2ad365_16 (actual : Nat) : check_61bfda2ad365_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_61bfda2ad365_16 0, check_61bfda2ad365_16 1, check_61bfda2ad365_16 2) = (false, true, true) := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文
第二十五条　餐厨废弃物收集、运输和处置单位需停业或者歇业的，应当提前六个月向市城市管理执法主管部门报告，经同意后方可停业或者歇业。
市城市管理执法主管部门应当在餐厨废弃物收集、运输和处置单位停业或者歇业前，落实餐厨废弃物收集、运输和处置的保障措施。
提前量 · 「提前六个月」
-/
def check_61bfda2ad365_25 := leadDifference 6
theorem rule_61bfda2ad365_25 (actual : Nat) : check_61bfda2ad365_25 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_61bfda2ad365_25 5, check_61bfda2ad365_25 6, check_61bfda2ad365_25 7) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
