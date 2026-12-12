import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文
第二十条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d653614b330a_20 := moreThanHalf
theorem rule_d653614b330a_20 (total yes : Nat) :
    check_d653614b330a_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d653614b330a_20 6 3, check_d653614b330a_20 6 4, check_d653614b330a_20 5 3, check_d653614b330a_20 5 6, check_d653614b330a_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文
第四十一条　法规草案修改稿和审议结果的报告经常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见提出法规草案表决稿，由主任会议决定，提请常务委员会全体会议表决。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会全体会议单独表决。
单独表决的条款经常务委员会全体会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
提请常务委员会全体会议表决的法规草案，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d653614b330a_41 := moreThanHalf
theorem rule_d653614b330a_41 (total yes : Nat) :
    check_d653614b330a_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d653614b330a_41 6 3, check_d653614b330a_41 6 4, check_d653614b330a_41 5 3, check_d653614b330a_41 5 6, check_d653614b330a_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文
第四十六条　法规解释草案，由法制工作机构会同有关专门委员会拟订，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
市人民代表大会常务委员会的法规解释同法规具有同等的效力。
过半数 · 「过半数」
-/
def check_d653614b330a_46 := moreThanHalf
theorem rule_d653614b330a_46 (total yes : Nat) :
    check_d653614b330a_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d653614b330a_46 6 3, check_d653614b330a_46 6 4, check_d653614b330a_46 5 3, check_d653614b330a_46 5 6, check_d653614b330a_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文
第十一条　乡、镇人民政府应当将村寨规划草案予以公示，征求公众意见，公示时间不得少于30日。村寨规划草案经村民会议或者村民代表会议讨论同意后，由乡、镇人民政府报县级人民政府批准。
数量下限 · 「不得少于30日」
-/
def check_772b33a82ed0_11 := floorMet 30
theorem rule_772b33a82ed0_11 (actual : Nat) : check_772b33a82ed0_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_772b33a82ed0_11 29, check_772b33a82ed0_11 30, check_772b33a82ed0_11 31) = (false, true, true) := by decide

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文
第十六条　在村寨规划区范围内进行临时建设的，应当经县级人民政府城乡规划主管部门审查批准。
临时建筑物或者构筑物的使用期限一般不超过2年，并挂牌公示。临时建筑物或者构筑物批准期限届满，或者因经济社会发展需要征收其用地的，应当自行拆除。
数量上限 · 「不超过2年」
-/
def check_772b33a82ed0_16 := ceilingMet 2
theorem rule_772b33a82ed0_16 (actual : Nat) : check_772b33a82ed0_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_772b33a82ed0_16 1, check_772b33a82ed0_16 2, check_772b33a82ed0_16 3) = (true, true, false) := by decide

end LocalLaw.Supplement
