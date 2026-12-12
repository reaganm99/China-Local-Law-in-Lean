import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文
第二十五条　自治条例、单行条例、地方性法规草案修改稿经各代表团审议，由法制委员会根据审议意见进行修改，提出自治条例、单行条例、地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_8d757626c2e2_25 := moreThanHalf
theorem rule_8d757626c2e2_25 (total yes : Nat) :
    check_8d757626c2e2_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8d757626c2e2_25 6 3, check_8d757626c2e2_25 6 4, check_8d757626c2e2_25 5 3, check_8d757626c2e2_25 5 6, check_8d757626c2e2_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文
第三十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将地方性法规草案及其起草说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于二十日」
-/
def check_8d757626c2e2_37 := floorMet 20
theorem rule_8d757626c2e2_37 (actual : Nat) : check_8d757626c2e2_37 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_8d757626c2e2_37 19, check_8d757626c2e2_37 20, check_8d757626c2e2_37 21) = (false, true, true) := by decide

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文
第四十条　地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_8d757626c2e2_40 := moreThanHalf
theorem rule_8d757626c2e2_40 (total yes : Nat) :
    check_8d757626c2e2_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8d757626c2e2_40 6 3, check_8d757626c2e2_40 6 4, check_8d757626c2e2_40 5 3, check_8d757626c2e2_40 5 6, check_8d757626c2e2_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文
第四十五条　自治条例、单行条例、地方性法规解释草案由常务委员会工作机构研究拟订，由主任会议决定列入常务委员会会议议程，经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出解释草案表决稿，经常务委员会全体组成人员的过半数通过，报请省人民代表大会常务委员会审查批准后，由常务委员会发布公告予以公布。
自治条例、单行条例、地方性法规解释与自治条例、单行条例、地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_8d757626c2e2_45 := moreThanHalf
theorem rule_8d757626c2e2_45 (total yes : Nat) :
    check_8d757626c2e2_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8d757626c2e2_45 6 3, check_8d757626c2e2_45 6 4, check_8d757626c2e2_45 5 3, check_8d757626c2e2_45 5 6, check_8d757626c2e2_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文
第九条　设置火灾自动报警系统和需要联动控制消防设备的建筑应当设置消防控制室。消防控制室应当由其管理单位实行二十四小时值班，每班不少于两人；能够通过城市消防远程监控系统，实现远程操作消防控制室所有控制功能的，每班不少于一人。
消防控制室值班操作人员应当依法取得相应等级的消防职业资格证书，掌握火警处置以及启动消防设施的方法，确保及时发现并准确处理火灾和故障报警，依法履行相关岗位职责。
数量下限 · 「不少于两人」
-/
def check_edf68f6de4a6_9 := floorMet 2
theorem rule_edf68f6de4a6_9 (actual : Nat) : check_edf68f6de4a6_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_edf68f6de4a6_9 1, check_edf68f6de4a6_9 2, check_edf68f6de4a6_9 3) = (false, true, true) := by decide

end LocalLaw.Supplement
