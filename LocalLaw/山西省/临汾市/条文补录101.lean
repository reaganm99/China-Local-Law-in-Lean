import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文
第八条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
市人民代表大会举行会议时，市人民代表大会代表应当出席，遵守会议纪律，勤勉尽责，充分研究、认真审议各项议案和报告。
代表因健康等特殊原因不能出席会议的，应当书面向市人大常委会请假；会议期间应当书面向代表团请假，并由代表团书面报大会秘书处批准。
秘书处应当向主席团报告代表出席会议的情况和缺席的原因，并以适当方式向全体代表公布。
比例下限 · 「三分之二以上」
-/
def check_b6a7b4277352_8 := fractionMin 2 3
theorem rule_b6a7b4277352_8 (total part : Nat) :
    check_b6a7b4277352_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_b6a7b4277352_8 3 1, check_b6a7b4277352_8 3 2, check_b6a7b4277352_8 3 3, check_b6a7b4277352_8 0 0, check_b6a7b4277352_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文
第十五条　市人民代表大会会议举行前，召开预备会议。预备会议由市人民代表大会常务委员会主持。每届市人民代表大会第一次会议的预备会议，由上届市人民代表大会常务委员会主持。
预备会议选举主席团和秘书长、通过会议议程和关于会议其他准备事项的决定，由全体代表的过半数通过。
预备会议选举主席团和秘书长，实行等额选举。选举采用无记名按电子表决器方式；表决器系统无法使用的，采用举手方式。
根据需要，市人民代表大会在会议期间设立议案审查委员会。委员会由主任委员、副主任委员和委员组成，人选由市人大常委会在代表中提名，提请预备会议通过。
过半数 · 「过半数」
-/
def check_b6a7b4277352_15 := moreThanHalf
theorem rule_b6a7b4277352_15 (total yes : Nat) :
    check_b6a7b4277352_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b6a7b4277352_15 6 3, check_b6a7b4277352_15 6 4, check_b6a7b4277352_15 5 3, check_b6a7b4277352_15 5 6, check_b6a7b4277352_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文
第十八条　主席团会议应当有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
主席团第一次会议由市人大常委会主任或本次会议的秘书长召集并主持，推选主席团常务主席若干人，推选若干主席团成员分别担任每次大会全体会议的执行主席，并决定下列事项：
（一）会议日程；
（二）副秘书长的人选；
（三）代表提出议案截止时间；
（四）需要由主席团第一次会议决定的其他事项。
过半数 · 「过半数」
-/
def check_b6a7b4277352_18 := moreThanHalf
theorem rule_b6a7b4277352_18 (total yes : Nat) :
    check_b6a7b4277352_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b6a7b4277352_18 6 3, check_b6a7b4277352_18 6 4, check_b6a7b4277352_18 5 3, check_b6a7b4277352_18 5 6, check_b6a7b4277352_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文
第三十一条　在市人民代表大会闭会期间，向市人民代表大会提出法规案的，依照《临汾市地方立法条例》执行。
市人民代表大会常务委员会对准备提请会议审议的法规案，应当将法规草案向社会公布，广泛征求意见，经主任会议决定不予公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_b6a7b4277352_31 := floorMet 30
theorem rule_b6a7b4277352_31 (actual : Nat) : check_b6a7b4277352_31 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b6a7b4277352_31 29, check_b6a7b4277352_31 30, check_b6a7b4277352_31 31) = (false, true, true) := by decide

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文
第三十六条　市人民代表大会代表向市人民代表大会提出的对各方面工作的建议、批评和意见，由市人民代表大会常务委员会有关办事机构或者市人民代表大会秘书处交有关机关、组织研究办理，并负责在交办之日起三个月内予以答复。涉及面广、办理难度大的建议、批评和意见，应当自交办之日起六个月内答复。代表对答复不满意的，可以提出意见，由市人民代表大会常务委员会办事机构交由有关机关、组织再进行研究办理，并负责答复，重新办理的期限不得超过一个月。
数量上限 · 「不得超过一个月」
-/
def check_b6a7b4277352_36 := ceilingMet 1
theorem rule_b6a7b4277352_36 (actual : Nat) : check_b6a7b4277352_36 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b6a7b4277352_36 0, check_b6a7b4277352_36 1, check_b6a7b4277352_36 2) = (true, true, false) := by decide

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文
第四十五条　市人民代表大会换届选举本级国家机关领导人员、选举省人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_b6a7b4277352_45 := floorMet 2
theorem rule_b6a7b4277352_45 (actual : Nat) : check_b6a7b4277352_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b6a7b4277352_45 1, check_b6a7b4277352_45 2, check_b6a7b4277352_45 3) = (false, true, true) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文
第三十六条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出表决稿。表决稿由主席团提请大会全体会议表决。表决采用无记名方式，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_832ca0ef4d41_36 := moreThanHalf
theorem rule_832ca0ef4d41_36 (total yes : Nat) :
    check_832ca0ef4d41_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_832ca0ef4d41_36 6 3, check_832ca0ef4d41_36 6 4, check_832ca0ef4d41_36 5 3, check_832ca0ef4d41_36 5 6, check_832ca0ef4d41_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文
第六十一条　常务委员会全体会议对法规草案进行表决时，以常务委员会全体组成人员的过半数通过。有修正案的，先表决修正案。修正案应当在表决前宣读。
经主任会议决定，常务委员会全体会议可以对法规草案中有重大争议的条款先行表决。
过半数 · 「过半数」
-/
def check_832ca0ef4d41_61 := moreThanHalf
theorem rule_832ca0ef4d41_61 (total yes : Nat) :
    check_832ca0ef4d41_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_832ca0ef4d41_61 6 3, check_832ca0ef4d41_61 6 4, check_832ca0ef4d41_61 5 3, check_832ca0ef4d41_61 5 6, check_832ca0ef4d41_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文
第四十七条　违反本条例规定，饲养动物干扰他人正常生活的，由公安机关予以警告；警告后拒不改正的，或者放任动物恐吓他人的，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_f2d790909ac1_47 := ceilingMet 100000
theorem rule_f2d790909ac1_47 (actual : Nat) : check_f2d790909ac1_47 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_f2d790909ac1_47 99999, check_f2d790909ac1_47 100000, check_f2d790909ac1_47 100001) = (true, true, false) := by decide

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文
第四十六条　违反本条例规定，在文物建筑内吸烟的，由文物行政主管部门处警告，可以并处五十元以下罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_ba257292c685_46 := ceilingMet 5000
theorem rule_ba257292c685_46 (actual : Nat) : check_ba257292c685_46 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_ba257292c685_46 4999, check_ba257292c685_46 5000, check_ba257292c685_46 5001) = (true, true, false) := by decide

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文
第四十八条　违反本条例规定，在晋西太德塬禁止开垦坡度以上陡坡地开垦种植农作物的，由水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦面积，可以对单位处每平方米一百元以下罚款、对个人处每平方米二十元以下罚款。
罚款上限 · 「一百元以下罚款」
-/
def check_0653bb47e2a6_48 := ceilingMet 10000
theorem rule_0653bb47e2a6_48 (actual : Nat) : check_0653bb47e2a6_48 actual = true ↔ actual - 10000 = 0 :=
  ceiling_excess 10000 actual
example : (check_0653bb47e2a6_48 9999, check_0653bb47e2a6_48 10000, check_0653bb47e2a6_48 10001) = (true, true, false) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第二十三条　电动自行车驾驶人应当年满十六周岁，且无妨碍安全驾驶的身体缺陷。
年满周岁 · 「年满十六周岁」
-/
def check_b2dfcd624314_23 := floorMet 16
theorem rule_b2dfcd624314_23 (actual : Nat) : check_b2dfcd624314_23 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_b2dfcd624314_23 15, check_b2dfcd624314_23 16, check_b2dfcd624314_23 17) = (false, true, true) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第二十五条　年满十六周岁的未成年人驾驶电动自行车不得载人；成年人驾驶电动自行车可以搭载一名十二周岁以下的未成年人，搭载六周岁以下未成年人的，应当使用固定安全儿童座椅。
年满周岁 · 「年满十六周岁」
-/
def check_b2dfcd624314_25 := floorMet 16
theorem rule_b2dfcd624314_25 (actual : Nat) : check_b2dfcd624314_25 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_b2dfcd624314_25 15, check_b2dfcd624314_25 16, check_b2dfcd624314_25 17) = (false, true, true) := by decide

end LocalLaw.Supplement
