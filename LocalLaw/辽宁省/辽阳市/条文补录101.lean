import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_4aa6790e2e10_25 := moreThanHalf
theorem rule_4aa6790e2e10_25 (total yes : Nat) :
    check_4aa6790e2e10_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4aa6790e2e10_25 6 3, check_4aa6790e2e10_25 6 4, check_4aa6790e2e10_25 5 3, check_4aa6790e2e10_25 5 6, check_4aa6790e2e10_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文
第四十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的采纳情况以适当形式向社会反馈。
数量下限 · 「不少于十五日」
-/
def check_4aa6790e2e10_40 := floorMet 15
theorem rule_4aa6790e2e10_40 (actual : Nat) : check_4aa6790e2e10_40 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_4aa6790e2e10_40 14, check_4aa6790e2e10_40 15, check_4aa6790e2e10_40 16) = (false, true, true) := by decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文
第四十四条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_4aa6790e2e10_44 := moreThanHalf
theorem rule_4aa6790e2e10_44 (total yes : Nat) :
    check_4aa6790e2e10_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4aa6790e2e10_44 6 3, check_4aa6790e2e10_44 6 4, check_4aa6790e2e10_44 5 3, check_4aa6790e2e10_44 5 6, check_4aa6790e2e10_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文
第五十四条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报请省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_4aa6790e2e10_54 := moreThanHalf
theorem rule_4aa6790e2e10_54 (total yes : Nat) :
    check_4aa6790e2e10_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4aa6790e2e10_54 6 3, check_4aa6790e2e10_54 6 4, check_4aa6790e2e10_54 5 3, check_4aa6790e2e10_54 5 6, check_4aa6790e2e10_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第二十二条　建设项目选址意见书有效期为一年。有效期内未取得建设项目批准、核准文件的，可以在有效期满前三十日内向原批准机关申请办理延期手续；延期只能进行一次，延长期限不得超过一年。逾期未申请延期或者延期未获批准的，建设项目选址意见书自行失效，继续申请建设项目批准、核准、备案文件的，应当重新申请办理建设项目选址意见书。
数量上限 · 「不得超过一年」
-/
def check_bfe44ea86808_22 := ceilingMet 1
theorem rule_bfe44ea86808_22 (actual : Nat) : check_bfe44ea86808_22 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bfe44ea86808_22 0, check_bfe44ea86808_22 1, check_bfe44ea86808_22 2) = (true, true, false) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第二十五条　建设用地规划许可证有效期为一年。有效期内未取得用地批准文件，可以在有效期满前三十日内向原批准机关申请办理延期手续；延期只能进行一次，延长期限不得超过一年。逾期未申请延期或者延期未获批准的，建设用地规划许可证自行失效，继续申请用地的，应当重新申请办理建设用地规划许可证。
数量上限 · 「不得超过一年」
-/
def check_bfe44ea86808_25 := ceilingMet 1
theorem rule_bfe44ea86808_25 (actual : Nat) : check_bfe44ea86808_25 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bfe44ea86808_25 0, check_bfe44ea86808_25 1, check_bfe44ea86808_25 2) = (true, true, false) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第三十二条　未取得建设工程规划许可证的建设工程，相关部门不得办理建筑工程施工许可、商品房预（销）售许可（备案）等手续,相关单位不得进行施工图设计、施工、监理、供水、供电、供气等。
建设工程规划许可证有效期为一年。有效期内未取得建筑工程施工许可证，可以在有效期满前三十日内向原核发机关申请办理延期手续；延期只能进行一次，延长期限不得超过一年。逾期未申请延期或者延期未获批准的，建设工程规划许可证自行失效。继续申请建筑工程施工许可证的，应当重新申请办理建设工程规划许可证。
数量上限 · 「不得超过一年」
-/
def check_bfe44ea86808_32 := ceilingMet 1
theorem rule_bfe44ea86808_32 (actual : Nat) : check_bfe44ea86808_32 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bfe44ea86808_32 0, check_bfe44ea86808_32 1, check_bfe44ea86808_32 2) = (true, true, false) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第三十九条　规划条件核实中，在符合规划条件以及强制性规定等情况下，单体建设工程建筑面积五千平方米（含本数）以上的，实际建筑面积与批复建筑面积的误差，不得超过百分之一；五千平方米以下的，不得超过百分之二。以出让方式取得国有建设用地使用权的建设工程，超过批复建筑面积但符合前述内容，超过的部分应当按照国家、省、市、县（市）相关规定补交土地出让金及其他相关税费。
比例上限 · 「不得超过百分之一」
-/
def check_bfe44ea86808_39 := fractionMax 1 100
theorem rule_bfe44ea86808_39 (total part : Nat) :
    check_bfe44ea86808_39 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 1 * total = 0 :=
  fraction_max_excess 1 100 total part
example : (check_bfe44ea86808_39 100 0, check_bfe44ea86808_39 100 1, check_bfe44ea86808_39 100 2, check_bfe44ea86808_39 0 0, check_bfe44ea86808_39 100 101) =
    (true, true, false, false, false) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第五十八条　违法建筑无法确定当事人的，城市管理综合执法部门应当在违法建筑现场和公共媒体发布公告，要求当事人限期依法接受处理，公告期限不少于十五日。公告期届满仍然无法确定当事人的，人民政府可以责成城市管理综合执法部门在向公证机关办理证据保全手续后依法予以强制拆除或者回填。
数量下限 · 「不少于十五日」
-/
def check_bfe44ea86808_58 := floorMet 15
theorem rule_bfe44ea86808_58 (actual : Nat) : check_bfe44ea86808_58 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_bfe44ea86808_58 14, check_bfe44ea86808_58 15, check_bfe44ea86808_58 16) = (false, true, true) := by decide

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文
第六条　市、县(市)区人民政府应当将学前教育经费纳入本级财政预算，确保一般性学前教育经费只增不减。县(市)区财政性学前教育经费在财政性教育经费中所占比例应不低于百分之五。
学前教育经费应当专款专用，任何单位和个人不得侵占、挪用。
比例下限 · 「不低于百分之五」
-/
def check_fc7537a5f477_6 := fractionMin 5 100
theorem rule_fc7537a5f477_6 (total part : Nat) :
    check_fc7537a5f477_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_fc7537a5f477_6 100 4, check_fc7537a5f477_6 100 5, check_fc7537a5f477_6 100 6, check_fc7537a5f477_6 0 0, check_fc7537a5f477_6 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
