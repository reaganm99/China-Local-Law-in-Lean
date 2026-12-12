import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文
第七条　自治区人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_b0c84ee8f95e_7 := fractionMin 2 3
theorem rule_b0c84ee8f95e_7 (total part : Nat) :
    check_b0c84ee8f95e_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_b0c84ee8f95e_7 3 1, check_b0c84ee8f95e_7 3 2, check_b0c84ee8f95e_7 3 3, check_b0c84ee8f95e_7 0 0, check_b0c84ee8f95e_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文
第十五条　自治区人民代表大会会议由主席团主持。
主席团会议有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_b0c84ee8f95e_15 := moreThanHalf
theorem rule_b0c84ee8f95e_15 (total yes : Nat) :
    check_b0c84ee8f95e_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b0c84ee8f95e_15 6 3, check_b0c84ee8f95e_15 6 4, check_b0c84ee8f95e_15 5 3, check_b0c84ee8f95e_15 5 6, check_b0c84ee8f95e_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文
第六十六条　大会全体会议表决各项议案或者决议、决定草案以及通过专门委员会成员人选，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_b0c84ee8f95e_66 := moreThanHalf
theorem rule_b0c84ee8f95e_66 (total yes : Nat) :
    check_b0c84ee8f95e_66 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b0c84ee8f95e_66 6 3, check_b0c84ee8f95e_66 6 4, check_b0c84ee8f95e_66 5 3, check_b0c84ee8f95e_66 5 6, check_b0c84ee8f95e_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第十八条　实行排污许可管理的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，对所排放的水污染物进行自行监测，建立监测数据台账，保存原始监测记录不得少于三年，并对监测数据的真实性和准确性负责。
数量下限 · 「不得少于三年」
-/
def check_3d2ad24e5d8b_18 := floorMet 3
theorem rule_3d2ad24e5d8b_18 (actual : Nat) : check_3d2ad24e5d8b_18 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_3d2ad24e5d8b_18 2, check_3d2ad24e5d8b_18 3, check_3d2ad24e5d8b_18 4) = (false, true, true) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0c4bde179be1_28 := moreThanHalf
theorem rule_0c4bde179be1_28 (total yes : Nat) :
    check_0c4bde179be1_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c4bde179be1_28 6 3, check_0c4bde179be1_28 6 4, check_0c4bde179be1_28 5 3, check_0c4bde179be1_28 5 6, check_0c4bde179be1_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第四十一条　对列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
数量下限 · 「不少于三十日」
-/
def check_0c4bde179be1_41 := floorMet 30
theorem rule_0c4bde179be1_41 (actual : Nat) : check_0c4bde179be1_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0c4bde179be1_41 29, check_0c4bde179be1_41 30, check_0c4bde179be1_41 31) = (false, true, true) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第四十八条　法规草案修改稿经常务委员会会议审议，法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_0c4bde179be1_48 := moreThanHalf
theorem rule_0c4bde179be1_48 (total yes : Nat) :
    check_0c4bde179be1_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c4bde179be1_48 6 3, check_0c4bde179be1_48 6 4, check_0c4bde179be1_48 5 3, check_0c4bde179be1_48 5 6, check_0c4bde179be1_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第五十五条　自治区人民代表大会常务委员会对报请批准的地方性法规，应当对其合法性进行审查，同宪法、法律、行政法规、自治区本级地方性法规不抵触的，应当在四个月内予以批准，批准决定由常务委员会全体组成人员的过半数通过；同宪法、法律、行政法规、自治区本级地方性法规相抵触的，不予批准，由报请机关处理。
报请批准的地方性法规同自治区人民政府规章相抵触，自治区人民代表大会常务委员会认为报请批准的地方性法规适当的，应当予以批准；认为报请批准的地方性法规不适当的，应当要求报请机关处理。
过半数 · 「过半数」
-/
def check_0c4bde179be1_55 := moreThanHalf
theorem rule_0c4bde179be1_55 (total yes : Nat) :
    check_0c4bde179be1_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c4bde179be1_55 6 3, check_0c4bde179be1_55 6 4, check_0c4bde179be1_55 5 3, check_0c4bde179be1_55 5 6, check_0c4bde179be1_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第六十四条　自治区人民代表大会常务委员会审议报请批准的自治条例、单行条例，主要审查其变通、补充规定的权限范围。
经审查认为，报请批准的自治条例、单行条例符合《中华人民共和国立法法》规定的，常务委员会应当予以批准，批准决定由常务委员会全体组成人员的过半数通过。
经审查认为，报请批准的自治条例、单行条例不符合《中华人民共和国立法法》规定的，不予批准，由报请机关处理。
过半数 · 「过半数」
-/
def check_0c4bde179be1_64 := moreThanHalf
theorem rule_0c4bde179be1_64 (total yes : Nat) :
    check_0c4bde179be1_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c4bde179be1_64 6 3, check_0c4bde179be1_64 6 4, check_0c4bde179be1_64 5 3, check_0c4bde179be1_64 5 6, check_0c4bde179be1_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第七十条　地方性法规、自治条例、单行条例的解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_0c4bde179be1_70 := moreThanHalf
theorem rule_0c4bde179be1_70 (total yes : Nat) :
    check_0c4bde179be1_70 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c4bde179be1_70 6 3, check_0c4bde179be1_70 6 4, check_0c4bde179be1_70 5 3, check_0c4bde179be1_70 5 6, check_0c4bde179be1_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十一条　违反本条例第二十三条第二款规定，小食杂店从事食品经营活动不符合要求的，由县级以上人民政府食品安全监督管理部门责令限期改正，给予警告；逾期不改正的，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_17b6ffb4d880_71 := ceilingMet 100000
theorem rule_17b6ffb4d880_71 (actual : Nat) : check_17b6ffb4d880_71 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_17b6ffb4d880_71 99999, check_17b6ffb4d880_71 100000, check_17b6ffb4d880_71 100001) = (true, true, false) := by decide

end LocalLaw.Supplement
