import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文
第十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_443cceb2e3e1_11 := moreThanHalf
theorem rule_443cceb2e3e1_11 (total yes : Nat) :
    check_443cceb2e3e1_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_443cceb2e3e1_11 6 3, check_443cceb2e3e1_11 6 4, check_443cceb2e3e1_11 5 3, check_443cceb2e3e1_11 5 6, check_443cceb2e3e1_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文
第二十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后，将法规草案及起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的情况应当向社会通报。
各机关、组织和公民提出的意见，由常务委员会工作机构整理并印发常务委员会会议。
数量下限 · 「不少于十五日」
-/
def check_443cceb2e3e1_22 := floorMet 15
theorem rule_443cceb2e3e1_22 (actual : Nat) : check_443cceb2e3e1_22 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_443cceb2e3e1_22 14, check_443cceb2e3e1_22 15, check_443cceb2e3e1_22 16) = (false, true, true) := by decide

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文
第二十六条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_443cceb2e3e1_26 := moreThanHalf
theorem rule_443cceb2e3e1_26 (total yes : Nat) :
    check_443cceb2e3e1_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_443cceb2e3e1_26 6 3, check_443cceb2e3e1_26 6 4, check_443cceb2e3e1_26 5 3, check_443cceb2e3e1_26 5 6, check_443cceb2e3e1_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文
第三十三条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_443cceb2e3e1_33 := moreThanHalf
theorem rule_443cceb2e3e1_33 (total yes : Nat) :
    check_443cceb2e3e1_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_443cceb2e3e1_33 6 3, check_443cceb2e3e1_33 6 4, check_443cceb2e3e1_33 5 3, check_443cceb2e3e1_33 5 6, check_443cceb2e3e1_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文
第十条　经批准的户外广告设置期限最长不超过五年。户外广告设置期限届满再次申请的，具有优先权。
数量上限 · 「不超过五年」
-/
def check_966d6c2c0b57_10 := ceilingMet 5
theorem rule_966d6c2c0b57_10 (actual : Nat) : check_966d6c2c0b57_10 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_966d6c2c0b57_10 4, check_966d6c2c0b57_10 5, check_966d6c2c0b57_10 6) = (true, true, false) := by decide

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文
第十一条　大型户外广告设置载体闲置时间不得超过三十日。逾期闲置的,应当临时以公益广告内容替代。
数量上限 · 「不得超过三十日」
-/
def check_966d6c2c0b57_11 := ceilingMet 30
theorem rule_966d6c2c0b57_11 (actual : Nat) : check_966d6c2c0b57_11 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_966d6c2c0b57_11 29, check_966d6c2c0b57_11 30, check_966d6c2c0b57_11 31) = (true, true, false) := by decide

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文
第二十四条　违反本条例第十六条规定，擅自砍伐城市树木的，由城市绿化主管部门责令停止违法行为，可以处以树木总价格五倍以上十倍以下罚款；造成损失的，应当承担赔偿责任。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_a3f9aa505df8_24 := scaledBand 5 10
theorem rule_a3f9aa505df8_24 (base paid : Nat) :
    check_a3f9aa505df8_24 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_a3f9aa505df8_24 101 504, check_a3f9aa505df8_24 101 505, check_a3f9aa505df8_24 101 1010, check_a3f9aa505df8_24 101 1011, check_a3f9aa505df8_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《白山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156
原文
第十二条　不满十四周岁的未成年人燃放烟花爆竹，应当有成年人陪同看护，并远离窨井。
未满周岁 · 「不满十四周岁」
-/
def check_847742aa417b_12 := younger 14
theorem rule_847742aa417b_12 (actual : Nat) : check_847742aa417b_12 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_847742aa417b_12 13, check_847742aa417b_12 14, check_847742aa417b_12 15) = (true, false, false) := by decide

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文
第十三条　餐厨垃圾收运、处理单位不得擅自停业、歇业。确需停业、歇业的，应当提前六个月向所在地环境卫生主管部门报告，并提交停业、歇业后餐厨垃圾的收运、处理预案，经同意后方可停业或者歇业。
收运、处理单位因设施设备检修、更换等事由需要暂停收运、处理的，应当提前十五日向环境卫生主管部门报告并提交应急处理方案。
收运、处理单位因突发事件暂停收运、处理的，应当立即向环境卫生、生态环境主管部门报告并采取应急处理措施。
提前量 · 「提前六个月」
-/
def check_807655db570e_13 := leadDifference 6
theorem rule_807655db570e_13 (actual : Nat) : check_807655db570e_13 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_807655db570e_13 5, check_807655db570e_13 6, check_807655db570e_13 7) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
