import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e2c60e2ae236_28 := moreThanHalf
theorem rule_e2c60e2ae236_28 (total yes : Nat) :
    check_e2c60e2ae236_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e2c60e2ae236_28 6 3, check_e2c60e2ae236_28 6 4, check_e2c60e2ae236_28 5 3, check_e2c60e2ae236_28 5 6, check_e2c60e2ae236_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文
第三十二条　拟提请常务委员会会议审议的法规案，应当在常务委员会会议举行的三十日前报送常务委员会，常务委员会办事机构应当及时送交有关专门委员会。未能提前三十日报送的法规案，一般不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明等相关材料发给常务委员会组成人员。
提前量 · 「提前三十日」
-/
def check_e2c60e2ae236_32 := leadDifference 30
theorem rule_e2c60e2ae236_32 (actual : Nat) : check_e2c60e2ae236_32 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_e2c60e2ae236_32 29, check_e2c60e2ae236_32 30, check_e2c60e2ae236_32 31) = (-1, 0, 1) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文
第四十六条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_e2c60e2ae236_46 := moreThanHalf
theorem rule_e2c60e2ae236_46 (total yes : Nat) :
    check_e2c60e2ae236_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e2c60e2ae236_46 6 3, check_e2c60e2ae236_46 6 4, check_e2c60e2ae236_46 5 3, check_e2c60e2ae236_46 5 6, check_e2c60e2ae236_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文
第五十七条　法规应当明确规定施行日期。对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
法规标题的题注应当载明制定、批准机关和通过、批准日期。经过修改的法规，应当依次载明修改、批准机关和修改、批准日期。
法规经批准后，常务委员会工作机构应当及时将法规文本以及发布的公告等在常务委员会公报、咸宁人大信息网和《咸宁日报》上刊登。
在常务委员会公报上刊登的法规文本为标准文本。
数量下限 · 「不得少于六十日」
-/
def check_e2c60e2ae236_57 := floorMet 60
theorem rule_e2c60e2ae236_57 (actual : Nat) : check_e2c60e2ae236_57 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_e2c60e2ae236_57 59, check_e2c60e2ae236_57 60, check_e2c60e2ae236_57 61) = (false, true, true) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文
第十四条　在山体保护规划编制过程中，林业主管部门应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见，公告的时间不得少于30日。
数量下限 · 「不得少于30日」
-/
def check_a8a6ce332521_14 := floorMet 30
theorem rule_a8a6ce332521_14 (actual : Nat) : check_a8a6ce332521_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a8a6ce332521_14 29, check_a8a6ce332521_14 30, check_a8a6ce332521_14 31) = (false, true, true) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文
第三十一条　机动车应当按照标示方向停放在停车泊位内，不得压线、跨线或者逆向停放。
在城市机动车道、非机动车道或者其他免费公共停车泊位持续停放机动车不得超过十五日；在城市住宅小区停放机动车不得妨碍通行或者损害他人合法权益。
数量上限 · 「不得超过十五日」
-/
def check_750efd66a66d_31 := ceilingMet 15
theorem rule_750efd66a66d_31 (actual : Nat) : check_750efd66a66d_31 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_750efd66a66d_31 14, check_750efd66a66d_31 15, check_750efd66a66d_31 16) = (true, true, false) := by decide

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文
第十二条　经实施主体书面提出，居（村）民委员会应当及时在拟加装电梯的住宅单元楼道口、小区公示栏等显著位置，公示加装电梯意愿征询和表决情况、加装电梯协议、加装电梯设计方案等，公示期不少于十个工作日。
公示期内，利害关系人对加装电梯有异议的，可以向居（村）民委员会实名书面提出。对利害关系人提出的异议，可以通过协商、调解、诉讼等方式解决。
公示期满，居（村）民委员会应当及时就公示和异议处理情况出具公示意见。
数量下限 · 「不少于十个工作日」
-/
def check_d9457914818a_12 := floorMet 10
theorem rule_d9457914818a_12 (actual : Nat) : check_d9457914818a_12 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_d9457914818a_12 9, check_d9457914818a_12 10, check_d9457914818a_12 11) = (false, true, true) := by decide

end LocalLaw.Supplement
