import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文
第二十五条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c1a3abfdb4f8_25 := moreThanHalf
theorem rule_c1a3abfdb4f8_25 (total yes : Nat) :
    check_c1a3abfdb4f8_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c1a3abfdb4f8_25 6 3, check_c1a3abfdb4f8_25 6 4, check_c1a3abfdb4f8_25 5 3, check_c1a3abfdb4f8_25 5 6, check_c1a3abfdb4f8_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文
第四十四条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c1a3abfdb4f8_44 := moreThanHalf
theorem rule_c1a3abfdb4f8_44 (total yes : Nat) :
    check_c1a3abfdb4f8_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c1a3abfdb4f8_44 6 3, check_c1a3abfdb4f8_44 6 4, check_c1a3abfdb4f8_44 5 3, check_c1a3abfdb4f8_44 5 6, check_c1a3abfdb4f8_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文
第五十二条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c1a3abfdb4f8_52 := moreThanHalf
theorem rule_c1a3abfdb4f8_52 (total yes : Nat) :
    check_c1a3abfdb4f8_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c1a3abfdb4f8_52 6 3, check_c1a3abfdb4f8_52 6 4, check_c1a3abfdb4f8_52 5 3, check_c1a3abfdb4f8_52 5 6, check_c1a3abfdb4f8_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文
第二十七条　违反本条例规定，损毁、移除、拆除保护标志和界碑及其他保护设施的，由原州区文物行政主管部门责令改正，恢复原状或者赔偿损失，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_0562b9d3673a_27 := ceilingMet 20000
theorem rule_0562b9d3673a_27 (actual : Nat) : check_0562b9d3673a_27 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_0562b9d3673a_27 19999, check_0562b9d3673a_27 20000, check_0562b9d3673a_27 20001) = (true, true, false) := by decide

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文
第十一条　已公布为文物保护单位的红色文化遗址应当列入保护名录。尚未公布为文物保护单位的红色文化遗址按照下列程序列入保护名录：
（一）申报。县（区）人民政府文化行政主管部门对辖区内的红色文化遗址进行初审，提出审核意见，报市人民政府文化行政主管部门。
（二）评审。市人民政府文化行政主管部门对申报列入保护名录的红色文化遗址进行复核和评估，并向社会公示，公示期不少于三十天。
（三）认定。市人民政府对文化行政主管部门提交的红色文化遗址保护名录予以认定，向社会公布。
数量下限 · 「不少于三十天」
-/
def check_131dc940e8c6_11 := floorMet 30
theorem rule_131dc940e8c6_11 (actual : Nat) : check_131dc940e8c6_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_131dc940e8c6_11 29, check_131dc940e8c6_11 30, check_131dc940e8c6_11 31) = (false, true, true) := by decide

end LocalLaw.Supplement
