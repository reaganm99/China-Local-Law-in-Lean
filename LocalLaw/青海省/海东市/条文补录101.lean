import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文
第二十三条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_64a97f9c26ef_23 := moreThanHalf
theorem rule_64a97f9c26ef_23 (total yes : Nat) :
    check_64a97f9c26ef_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64a97f9c26ef_23 6 3, check_64a97f9c26ef_23 6 4, check_64a97f9c26ef_23 5 3, check_64a97f9c26ef_23 5 6, check_64a97f9c26ef_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文
第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议初次审议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
常务委员会法制工作委员会应当将地方性法规草案发送相关领域的市人民代表大会代表、各县（区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
数量下限 · 「不少于二十日」
-/
def check_64a97f9c26ef_33 := floorMet 20
theorem rule_64a97f9c26ef_33 (actual : Nat) : check_64a97f9c26ef_33 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_64a97f9c26ef_33 19, check_64a97f9c26ef_33 20, check_64a97f9c26ef_33 21) = (false, true, true) := by decide

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文
第三十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_64a97f9c26ef_37 := moreThanHalf
theorem rule_64a97f9c26ef_37 (total yes : Nat) :
    check_64a97f9c26ef_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64a97f9c26ef_37 6 3, check_64a97f9c26ef_37 6 4, check_64a97f9c26ef_37 5 3, check_64a97f9c26ef_37 5 6, check_64a97f9c26ef_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文
第四十七条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，并报省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_64a97f9c26ef_47 := moreThanHalf
theorem rule_64a97f9c26ef_47 (total yes : Nat) :
    check_64a97f9c26ef_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64a97f9c26ef_47 6 3, check_64a97f9c26ef_47 6 4, check_64a97f9c26ef_47 5 3, check_64a97f9c26ef_47 5 6, check_64a97f9c26ef_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第五十条　城市管理行政执法工作应当由具备执法资格的行政执法人员实施，不得委托其他组织和个人实施。
城市管理行政执法时，执法人员不得少于两人，应当着规定的制式服装，并主动出示执法证件。因行政执法实际需要，经城市管理主管部门负责人批准，可以着便装执法。
行政执法可以采取以下措施：
（一）以勘验、拍照、录音、摄像等方式进行现场取证；
（二）询问案件当事人、证人等；
（三）查阅、调取、复制有关文件资料等；
（四）法律法规规定的其他措施。
城市管理主管部门和有关部门在作出行政处罚决定之前，应当告知当事人作出行政处罚决定的事实、理由及依据，并告知当事人依法享有的权利。
数量下限 · 「不得少于两人」
-/
def check_acc75c4018f7_50 := floorMet 2
theorem rule_acc75c4018f7_50 (actual : Nat) : check_acc75c4018f7_50 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_acc75c4018f7_50 1, check_acc75c4018f7_50 2, check_acc75c4018f7_50 3) = (false, true, true) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第五十八条　违反本条例第二十条规定的，由城市管理主管部门责令限期改正，可以处以二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_acc75c4018f7_58 := ceilingMet 2000000
theorem rule_acc75c4018f7_58 (actual : Nat) : check_acc75c4018f7_58 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_acc75c4018f7_58 1999999, check_acc75c4018f7_58 2000000, check_acc75c4018f7_58 2000001) = (true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十条　违反本条例第二十四条规定的，由城市管理主管部门责令限期改正，可以处以二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_acc75c4018f7_60 := ceilingMet 2000000
theorem rule_acc75c4018f7_60 (actual : Nat) : check_acc75c4018f7_60 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_acc75c4018f7_60 1999999, check_acc75c4018f7_60 2000000, check_acc75c4018f7_60 2000001) = (true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十九条　违反本条例第三十六条规定的，由住房和城乡建设主管部门责令停止违法行为，限期采取治理措施，补办排水许可证，可以处以五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五十万元以下罚款」
-/
def check_acc75c4018f7_69 := ceilingMet 50000000
theorem rule_acc75c4018f7_69 (actual : Nat) : check_acc75c4018f7_69 actual = true ↔ actual - 50000000 = 0 :=
  ceiling_excess 50000000 actual
example : (check_acc75c4018f7_69 49999999, check_acc75c4018f7_69 50000000, check_acc75c4018f7_69 50000001) = (true, true, false) := by decide

end LocalLaw.Supplement
