import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文
第二十一条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_68191288a642_21 := moreThanHalf
theorem rule_68191288a642_21 (total yes : Nat) :
    check_68191288a642_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_68191288a642_21 6 3, check_68191288a642_21 6 4, check_68191288a642_21 5 3, check_68191288a642_21 5 6, check_68191288a642_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文
第三十八条　地方性法规草案表决稿和修改地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会或者常务委员会有关工作机构进一步研究。
对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，可以合并表决，也可以分别表决。
过半数 · 「过半数」
-/
def check_68191288a642_38 := moreThanHalf
theorem rule_68191288a642_38 (total yes : Nat) :
    check_68191288a642_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_68191288a642_38 6 3, check_68191288a642_38 6 4, check_68191288a642_38 5 3, check_68191288a642_38 5 6, check_68191288a642_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文
第四十七条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出解释草案表决稿，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_68191288a642_47 := moreThanHalf
theorem rule_68191288a642_47 (total yes : Nat) :
    check_68191288a642_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_68191288a642_47 6 3, check_68191288a642_47 6 4, check_68191288a642_47 5 3, check_68191288a642_47 5 6, check_68191288a642_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文
第二十一条　实行机电井打井深度控制制度，除用作人畜饮水、战略储备及应急水源外，机电井深度不得超过一百米。
数量上限 · 「不得超过一百米」
-/
def check_793c0398bb33_21 := ceilingMet 100
theorem rule_793c0398bb33_21 (actual : Nat) : check_793c0398bb33_21 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_793c0398bb33_21 99, check_793c0398bb33_21 100, check_793c0398bb33_21 101) = (true, true, false) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第三十七条　热用户有违反本条例第二十七条规定行为之一的，由市、旗县区人民政府供热主管部门责令限期改正；逾期未改正的，对个人处500元以下罚款，对单位处5000元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「500元以下罚款」
-/
def check_8cfeb20a30c7_37 := ceilingMet 50000
theorem rule_8cfeb20a30c7_37 (actual : Nat) : check_8cfeb20a30c7_37 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_8cfeb20a30c7_37 49999, check_8cfeb20a30c7_37 50000, check_8cfeb20a30c7_37 50001) = (true, true, false) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第十七条　驾驶电动自行车应当年满十六周岁；驾驶电动摩托车和低速电动车，应当年满十八周岁。
年满周岁 · 「年满十六周岁」
-/
def check_0519e3739ad1_17 := floorMet 16
theorem rule_0519e3739ad1_17 (actual : Nat) : check_0519e3739ad1_17 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_0519e3739ad1_17 15, check_0519e3739ad1_17 16, check_0519e3739ad1_17 17) = (false, true, true) := by decide

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文
第二十一条　违反本条例第十二条第三项规定，破坏、擅自移动禁牧休牧标志，损坏围封设施的，由苏木乡镇人民政府或者街道办事处责令停止违法行为，限期恢复原状；逾期不恢复的，处被破坏设施原有价值一倍以上五倍以下的罚款。
盗窃禁牧休牧标志、围封设施的，由公安机关依照有关规定处理。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_eb9d6bd10dd5_21 := scaledBand 1 5
theorem rule_eb9d6bd10dd5_21 (base paid : Nat) :
    check_eb9d6bd10dd5_21 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_eb9d6bd10dd5_21 101 100, check_eb9d6bd10dd5_21 101 101, check_eb9d6bd10dd5_21 101 505, check_eb9d6bd10dd5_21 101 506, check_eb9d6bd10dd5_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文
第二十八条　违反本条例第十八条第二项规定，擅自移动、拆除或者污损、破坏标志说明、界桩等保护设施的，由红山文化遗址群保护管理机构给予警告，可以并处200元以下的罚款。
罚款上限 · 「200元以下的罚款」
-/
def check_5bf3dd6a2f04_28 := ceilingMet 20000
theorem rule_5bf3dd6a2f04_28 (actual : Nat) : check_5bf3dd6a2f04_28 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_5bf3dd6a2f04_28 19999, check_5bf3dd6a2f04_28 20000, check_5bf3dd6a2f04_28 20001) = (true, true, false) := by decide

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文
第二十八条　违反本条例第十三条第一项至第四项规定，在遗址地表建筑上喷涂、张贴、刻划，擅自移动、拆除或者污损、破坏标志说明、界桩等保护设施，攀登城墙、在城墙上堆放柴草，违规倾倒、堆放垃圾等废弃物的，由市或者旗县区人民政府文物主管部门责令改正，处200元以下罚款；造成损失的，予以赔偿。
罚款上限 · 「200元以下罚款」
-/
def check_f4b4f5e90d3d_28 := ceilingMet 20000
theorem rule_f4b4f5e90d3d_28 (actual : Nat) : check_f4b4f5e90d3d_28 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_f4b4f5e90d3d_28 19999, check_f4b4f5e90d3d_28 20000, check_f4b4f5e90d3d_28 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
