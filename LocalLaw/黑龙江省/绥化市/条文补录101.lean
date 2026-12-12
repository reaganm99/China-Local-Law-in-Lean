import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文
第四十二条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表过半数通过。
审议中意见较多的，经主席团决定，表决前由法制委员会在全体会议上汇报审议修改情况并提出地方性法规草案表决稿。
过半数 · 「过半数」
-/
def check_6afa2c987780_42 := moreThanHalf
theorem rule_6afa2c987780_42 (total yes : Nat) :
    check_6afa2c987780_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6afa2c987780_42 6 3, check_6afa2c987780_42 6 4, check_6afa2c987780_42 5 3, check_6afa2c987780_42 5 6, check_6afa2c987780_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文
第五十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议初次审议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于十五个工作日。
数量下限 · 「不少于十五个工作日」
-/
def check_6afa2c987780_55 := floorMet 15
theorem rule_6afa2c987780_55 (actual : Nat) : check_6afa2c987780_55 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_6afa2c987780_55 14, check_6afa2c987780_55 15, check_6afa2c987780_55 16) = (false, true, true) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文
第六十六条　常务委员会表决地方性法规案，由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_6afa2c987780_66 := moreThanHalf
theorem rule_6afa2c987780_66 (total yes : Nat) :
    check_6afa2c987780_66 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6afa2c987780_66 6 3, check_6afa2c987780_66 6 4, check_6afa2c987780_66 5 3, check_6afa2c987780_66 5 6, check_6afa2c987780_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文
第八十一条　地方性法规解释草案表决稿由常务委员会组成人员的过半数通过，并依照本条例第六章的有关规定报请省人民代表大会常务委员会批准。
地方性法规解释经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布，并向省人民代表大会常务委员会备案。
市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_6afa2c987780_81 := moreThanHalf
theorem rule_6afa2c987780_81 (total yes : Nat) :
    check_6afa2c987780_81 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6afa2c987780_81 6 3, check_6afa2c987780_81 6 4, check_6afa2c987780_81 5 3, check_6afa2c987780_81 5 6, check_6afa2c987780_81 0 0) =
    (false, true, true, false, false) := by decide

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文
第三十七条　禁止在城市供水管道及其附属设施上私接管道取水等盗用城市供水的行为。
有盗用城市供水行为的，应当补缴水费。损失水量无法认定的，按照用户入户管或者在城市供水管道及其附属设施擅自接管管径的平均流量乘以损失水时间计算。损失水日数无法认定的，按照不少于一百八十日不多于三百六十日计算；每日损失水时间，非居民用户按照每日营业时间计算，居民用户按照每日三小时计算。
数量下限 · 「不少于一百八十日」
-/
def check_d8e0969f6ada_37 := floorMet 180
theorem rule_d8e0969f6ada_37 (actual : Nat) : check_d8e0969f6ada_37 actual = true ↔ 180 - actual = 0 :=
  floor_gap 180 actual
example : (check_d8e0969f6ada_37 179, check_d8e0969f6ada_37 180, check_d8e0969f6ada_37 181) = (false, true, true) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第十七条　餐厨废弃物产生、收集、运输、处置单位应当建立台账，如实、准确记录餐厨废弃物的种类、数量、去向等内容。
台账资料的保存期限不少于两年。
数量下限 · 「不少于两年」
-/
def check_da97ba154304_17 := floorMet 2
theorem rule_da97ba154304_17 (actual : Nat) : check_da97ba154304_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_da97ba154304_17 1, check_da97ba154304_17 2, check_da97ba154304_17 3) = (false, true, true) := by decide

end LocalLaw.Supplement
