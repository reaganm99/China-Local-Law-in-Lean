import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6a4070e826e5_25 := moreThanHalf
theorem rule_6a4070e826e5_25 (total yes : Nat) :
    check_6a4070e826e5_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6a4070e826e5_25 6 3, check_6a4070e826e5_25 6 4, check_6a4070e826e5_25 5 3, check_6a4070e826e5_25 5 6, check_6a4070e826e5_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。
数量下限 · 「不少于二十日」
-/
def check_6a4070e826e5_39 := floorMet 20
theorem rule_6a4070e826e5_39 (actual : Nat) : check_6a4070e826e5_39 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_6a4070e826e5_39 19, check_6a4070e826e5_39 20, check_6a4070e826e5_39 21) = (false, true, true) := by decide

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文
第四十三条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_6a4070e826e5_43 := moreThanHalf
theorem rule_6a4070e826e5_43 (total yes : Nat) :
    check_6a4070e826e5_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6a4070e826e5_43 6 3, check_6a4070e826e5_43 6 4, check_6a4070e826e5_43 5 3, check_6a4070e826e5_43 5 6, check_6a4070e826e5_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文
第五十一条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_6a4070e826e5_51 := moreThanHalf
theorem rule_6a4070e826e5_51 (total yes : Nat) :
    check_6a4070e826e5_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6a4070e826e5_51 6 3, check_6a4070e826e5_51 6 4, check_6a4070e826e5_51 5 3, check_6a4070e826e5_51 5 6, check_6a4070e826e5_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经常务委员会主任会议（以下简称主任会议）决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_10f051256158_7 := moreThanHalf
theorem rule_10f051256158_7 (total yes : Nat) :
    check_10f051256158_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_10f051256158_7 6 3, check_10f051256158_7 6 4, check_10f051256158_7 5 3, check_10f051256158_7 5 6, check_10f051256158_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文
第四十条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_10f051256158_40 := moreThanHalf
theorem rule_10f051256158_40 (total yes : Nat) :
    check_10f051256158_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_10f051256158_40 6 3, check_10f051256158_40 6 4, check_10f051256158_40 5 3, check_10f051256158_40 5 6, check_10f051256158_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文
第七条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_4644d65bf309_7 := fractionMin 2 3
theorem rule_4644d65bf309_7 (total part : Nat) :
    check_4644d65bf309_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_4644d65bf309_7 3 1, check_4644d65bf309_7 3 2, check_4644d65bf309_7 3 3, check_4644d65bf309_7 0 0, check_4644d65bf309_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文
第十二条　主席团主持市人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_4644d65bf309_12 := moreThanHalf
theorem rule_4644d65bf309_12 (total yes : Nat) :
    check_4644d65bf309_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4644d65bf309_12 6 3, check_4644d65bf309_12 6 4, check_4644d65bf309_12 5 3, check_4644d65bf309_12 5 6, check_4644d65bf309_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文
第三十一条　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照有关程序审议后，决定提请市人民代表大会审议。
市人民代表大会常务委员会对准备提请市人民代表大会审议的地方性法规案，应当将地方性法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_4644d65bf309_31 := floorMet 30
theorem rule_4644d65bf309_31 (actual : Nat) : check_4644d65bf309_31 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4644d65bf309_31 29, check_4644d65bf309_31 30, check_4644d65bf309_31 31) = (false, true, true) := by decide

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文
第六十二条　大会全体会议表决，由全体代表的过半数通过。
表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_4644d65bf309_62 := moreThanHalf
theorem rule_4644d65bf309_62 (total yes : Nat) :
    check_4644d65bf309_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4644d65bf309_62 6 3, check_4644d65bf309_62 6 4, check_4644d65bf309_62 5 3, check_4644d65bf309_62 5 6, check_4644d65bf309_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文
第十二条　业主大会会议可以采用集体讨论、书面征求意见等方式召开；能够核实确认业主身份的，可以采用短信、微信、电子邮件等电子投票方式表决。
业主大会会议表决结果，应当在物业管理区域内显著位置公示，公示期不少于七日。
选票、表决票和授权委托书等相关资料应当由业主委员会妥善保管，以备查询。未选举产生业主委员会的，上述资料交物业所在地街道办事处、乡镇人民政府保管。
数量下限 · 「不少于七日」
-/
def check_e0f78c6b535f_12 := floorMet 7
theorem rule_e0f78c6b535f_12 (actual : Nat) : check_e0f78c6b535f_12 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_e0f78c6b535f_12 6, check_e0f78c6b535f_12 7, check_e0f78c6b535f_12 8) = (false, true, true) := by decide

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文
第十六条　业主大会可以委托第三方对业主共有部分的经营收益情况、业主委员会工作经费的使用情况等进行年度和换届审核。审核结果应当在物业管理区域内显著位置公示，公示期不少于七日。
数量下限 · 「不少于七日」
-/
def check_e0f78c6b535f_16 := floorMet 7
theorem rule_e0f78c6b535f_16 (actual : Nat) : check_e0f78c6b535f_16 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_e0f78c6b535f_16 6, check_e0f78c6b535f_16 7, check_e0f78c6b535f_16 8) = (false, true, true) := by decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文
第三十五条　违反本条例规定，工程建设项目附属绿化工程未按规定期限完成绿化建设的，由城市绿化行政主管部门责令限期完成；逾期未完成的，处以附属绿化工程未完成部分工程造价一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_cbc12a4c2d66_35 := scaledBand 1 3
theorem rule_cbc12a4c2d66_35 (base paid : Nat) :
    check_cbc12a4c2d66_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_cbc12a4c2d66_35 101 100, check_cbc12a4c2d66_35 101 101, check_cbc12a4c2d66_35 101 303, check_cbc12a4c2d66_35 101 304, check_cbc12a4c2d66_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文
第三十七条　违反本条例规定，擅自砍伐城市树木的，由城市绿化行政主管部门责令停止侵害，并处树木价值三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_cbc12a4c2d66_37 := scaledBand 3 5
theorem rule_cbc12a4c2d66_37 (base paid : Nat) :
    check_cbc12a4c2d66_37 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_cbc12a4c2d66_37 101 302, check_cbc12a4c2d66_37 101 303, check_cbc12a4c2d66_37 101 505, check_cbc12a4c2d66_37 101 506, check_cbc12a4c2d66_37 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
